local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Death Touch"] = {
5,
},
["Suicide"] = {
7,
},
["Stun"] = {
56,
17308,
23454,
308811,
},
["Haste"] = {
13533,
21165,
28507,
44484,
44598,
74198,
74199,
107983,
107984,
107987,
107989,
109710,
109712,
109743,
109745,
109775,
109777,
109788,
109790,
109803,
109805,
144238,
165531,
245705,
},
["Invisibility"] = {
11392,
155167,
168223,
175833,
},
["Vanguard"] = {
395117,
},
["Dodge"] = {
13931,
25086,
44489,
46594,
},
["Dismember"] = {
310689,
},
["Frostbolt"] = {
13439,
144251,
},
["Polymorph"] = {
28271,
61025,
61305,
61721,
61780,
126819,
161353,
161354,
161355,
277787,
277792,
389324,
391622,
460392,
},
["Frost Nova"] = {
363355,
397236,
397237,
397238,
},
["Eye of Kilrogg"] = {
145731,
},
["Slow Fall"] = {
12438,
220485,
},
["Fireball"] = {
133,
10578,
13438,
16413,
16415,
18082,
18199,
21162,
49512,
},
["Fire Shield"] = {
11350,
},
["Corruption"] = {
13530,
16985,
17510,
18656,
},
["Defense"] = {
3220,
13635,
},
["Summon Skeleton"] = {
17490,
69206,
},
["Area Death (TEST)"] = {
265,
},
["Earth Shield"] = {
377874,
},
["Drink"] = {
430,
431,
432,
1133,
1135,
1137,
22734,
24355,
27089,
29007,
34291,
43154,
43182,
43183,
43706,
52911,
80166,
80167,
94468,
105209,
105221,
105232,
113703,
118358,
148922,
160599,
172786,
192001,
192128,
201312,
215753,
225738,
227227,
236393,
236817,
236819,
236820,
236823,
236824,
236825,
236826,
236827,
236879,
262568,
274913,
274914,
303634,
303680,
314646,
348436,
369161,
369162,
394350,
396919,
396920,
428659,
452382,
452384,
1269919,
1290929,
1291791,
1291831,
1291949,
1291950,
},
["Food"] = {
433,
434,
435,
1127,
1129,
1131,
2639,
5004,
5005,
5006,
5007,
6410,
7737,
10256,
10257,
18229,
18230,
18232,
18233,
18234,
22731,
24005,
24707,
24800,
24869,
25660,
27094,
29008,
29073,
32112,
33253,
33255,
33258,
33260,
33262,
33264,
33266,
33269,
33725,
35270,
35271,
40543,
40768,
41030,
43180,
43763,
43777,
45548,
46683,
46812,
46898,
53283,
58886,
61874,
64056,
65418,
65419,
65420,
65421,
65422,
71068,
71071,
71073,
71074,
80168,
80169,
87544,
87566,
87567,
87568,
87570,
87571,
87572,
87573,
87577,
87584,
87586,
87587,
87588,
87594,
87595,
87597,
87599,
87601,
87602,
87604,
87636,
87637,
104235,
105233,
108029,
108033,
108034,
114726,
160598,
182080,
185785,
191876,
192000,
192126,
215752,
217878,
225737,
226803,
226806,
227229,
254065,
262265,
262569,
274910,
274911,
281605,
281606,
314648,
348439,
359070,
369156,
369159,
396917,
410668,
427553,
452276,
452319,
1269922,
1286535,
1290925,
1290926,
1291822,
1291825,
1291827,
1291838,
1291839,
1291840,
1291841,
1291842,
1291843,
1291844,
1291845,
1291847,
1291848,
},
["Restore Mana"] = {
437,
438,
2023,
11903,
17530,
17531,
21395,
21396,
28499,
41617,
41618,
43186,
78990,
105709,
},
["Healing Potion"] = {
439,
440,
441,
2024,
4042,
17534,
28495,
41619,
41620,
43185,
53670,
78989,
105708,
139493,
1251230,
},
["Brown Horse"] = {
458,
},
["Gray Wolf"] = {
459,
},
["Thorns"] = {
15438,
429001,
},
["White Stallion"] = {
16083,
},
["Black Stallion"] = {
470,
},
["Pinto"] = {
472,
},
["Remove Curse"] = {
192438,
},
["Learning"] = {
483,
55884,
152461,
155868,
155870,
155872,
156520,
156521,
156522,
156523,
156524,
156769,
161384,
161386,
161387,
161388,
161389,
161390,
161391,
161392,
161787,
161788,
161825,
161854,
161855,
161856,
161857,
161996,
161997,
162001,
162002,
162003,
162005,
162006,
162007,
162008,
162009,
162010,
162012,
162013,
162014,
162015,
162016,
162017,
162018,
162019,
162020,
162021,
162022,
162023,
162024,
162025,
162030,
162031,
162032,
162033,
162034,
162035,
162036,
162037,
162038,
162039,
162040,
162041,
162042,
162043,
162044,
162045,
162046,
162047,
162048,
162049,
162050,
165730,
171206,
171210,
171211,
171212,
171213,
171214,
171215,
171216,
171217,
171218,
171219,
171220,
171544,
171546,
171547,
185609,
186228,
186230,
186231,
186232,
186233,
213820,
341427,
354484,
397825,
397826,
409007,
412282,
425955,
469627,
1295508,
},
["Dispel Magic"] = {
16908,
},
["Water Walking"] = {
11319,
391890,
},
["Black Wolf"] = {
64658,
},
["Red Wolf"] = {
16080,
},
["Timber Wolf"] = {
580,
},
["Winter Wolf"] = {
581,
},
["Fade"] = {
12685,
},
["Minor Defense"] = {
673,
},
["Shadow Bolt"] = {
7617,
7619,
13480,
14106,
18138,
18205,
18214,
18217,
29626,
69211,
69212,
144246,
144250,
144258,
144268,
144271,
144272,
144320,
},
["Summon Felhunter"] = {
691,
8176,
8712,
},
["Summon Voidwalker"] = {
697,
7728,
9221,
9222,
25112,
30208,
},
["Sleep"] = {
700,
1090,
9160,
},
["Curse of Weakness"] = {
8552,
},
["Summon Succubus"] = {
712,
8674,
9223,
9224,
},
["Poison"] = {
13518,
16400,
16401,
17330,
18077,
18197,
18208,
38615,
144248,
144265,
},
["First Aid"] = {
746,
1159,
3267,
3268,
7926,
7927,
10838,
10839,
18608,
18610,
23567,
23568,
23569,
23696,
24412,
24413,
24414,
27030,
27031,
45543,
45544,
51809,
51827,
74553,
74554,
74555,
102694,
102695,
161255,
170401,
202850,
202852,
221409,
232495,
267198,
267199,
310944,
310945,
410220,
430836,
462162,
462167,
1229384,
1293411,
},
["Rend"] = {
13318,
17153,
17504,
18078,
18200,
144263,
144264,
472175,
},
["Rejuvenation"] = {
8070,
93932,
},
["Disengage"] = {
361151,
396706,
441303,
441304,
},
["Fervor"] = {
806,
429389,
436460,
},
["Green Tea"] = {
833,
},
["Tidal Charm"] = {
835,
},
["Cleave"] = {
146136,
148233,
},
["Shield Wall"] = {
372406,
},
["Pick Pocket"] = {
192986,
},
["Sacrifice"] = {
140271,
},
["Chain Heal"] = {
1064,
},
["Summon Infernal"] = {
182831,
},
["Critical Strike"] = {
74201,
74230,
165540,
165542,
},
["Cold Eye"] = {
1139,
},
["Joe's God Mode"] = {
1234,
},
["Track Beasts"] = {
210065,
},
["Charging"] = {
1538,
},
["Flare"] = {
10113,
183685,
},
["Dazed"] = {
13496,
},
["Stealth"] = {
25083,
70456,
1224598,
},
["Vanish"] = {
131364,
361061,
397209,
397301,
397302,
441490,
441491,
},
["Rocket Blast"] = {
1940,
},
["Hellfire"] = {
376361,
397667,
397669,
397671,
},
["Blink"] = {
361137,
427053,
436455,
439081,
},
["Head Shot"] = {
201360,
},
["Heal"] = {
10577,
14053,
59195,
62352,
181867,
},
["Flamestrike"] = {
18816,
145727,
},
["Counterspell"] = {
29443,
},
["Mending"] = {
74195,
363809,
},
["Fine Leather Boots"] = {
2158,
},
["White Leather Jerkin"] = {
2163,
},
["Fine Leather Gloves"] = {
2164,
},
["Dark Leather Tunic"] = {
2169,
},
["Elixir of Lesser Agility"] = {
2333,
},
["Swiftness Potion"] = {
2335,
},
["Elixir of Tongues"] = {
2336,
},
["Lion's Strength"] = {
2367,
278819,
},
["Rejuvenation Potion"] = {
2370,
22729,
28517,
53761,
78992,
},
["Minor Agility"] = {
2374,
7779,
7867,
13419,
},
["Minor Fortitude"] = {
2378,
},
["Speed"] = {
2379,
14530,
53908,
60609,
74193,
},
["Red Linen Robe"] = {
2389,
},
["Gray Woolen Robe"] = {
2403,
},
["Find Treasure"] = {
166352,
},
["Goretusk Liver Pie"] = {
2542,
},
["Westfall Stew"] = {
2543,
},
["Cooked Crab Claw"] = {
2545,
},
["Redridge Goulash"] = {
2547,
},
["Succulent Pork Ribs"] = {
2548,
},
["Seasoned Wolf Kabob"] = {
2549,
},
["Cooking"] = {
109659,
113957,
},
["Shield Block"] = {
394809,
},
["Mining"] = {
13612,
},
["Find Minerals"] = {
2580,
},
["Shock"] = {
26415,
},
["Ghost Wolf"] = {
361620,
},
["Runed Copper Breastplate"] = {
2667,
},
["Rough Bronze Bracers"] = {
2671,
},
["Silvered Bronze Breastplate"] = {
2673,
},
["Throw"] = {
44012,
303328,
320670,
353878,
361739,
399007,
448217,
},
["Beer Basted Boar Ribs"] = {
2795,
},
["Sharpen Blade"] = {
2828,
29452,
29453,
},
["Sharpen Blade II"] = {
2829,
},
["Sharpen Blade III"] = {
2830,
},
["Apply Armor Kit"] = {
2831,
2832,
2833,
10344,
19057,
32397,
44968,
50906,
50909,
78165,
324064,
324068,
},
["Light Leather"] = {
163206,
},
["Soothe"] = {
32599,
32641,
35352,
},
["Sprint"] = {
427030,
436458,
439083,
},
["Shoot"] = {
262125,
302571,
},
["Curse of Stalvan"] = {
13524,
},
["Firebolt"] = {
9233,
13442,
18086,
18833,
23267,
},
["Enhance Blunt Weapon"] = {
3112,
34339,
},
["Enhance Blunt Weapon II"] = {
3113,
},
["Enhance Blunt Weapon III"] = {
3114,
},
["Parry"] = {
27946,
},
["Frost Breath"] = {
261558,
},
["Lesser Agility"] = {
3160,
13637,
13882,
},
["Ogre's Strength"] = {
3164,
},
["Wisdom"] = {
3166,
47899,
},
["Invulnerability"] = {
3169,
},
["Potion of Curing"] = {
3174,
},
["Limited Invulnerability Potion"] = {
3175,
},
["Strong Troll's Blood Elixir"] = {
3222,
},
["Elixir of Ogre's Strength"] = {
3188,
},
["Weak Troll's Blood"] = {
3219,
},
["Major Troll's Blood Elixir"] = {
3223,
3451,
},
["Elixir of Minor Agility"] = {
3230,
},
["Deadly Bronze Poniard"] = {
3295,
},
["Mighty Iron Hammer"] = {
3297,
},
["Copper Chain Vest"] = {
3321,
},
["Gemmed Copper Gauntlets"] = {
3325,
},
["Silvered Bronze Shoulders"] = {
3330,
},
["Green Iron Boots"] = {
3334,
},
["Green Iron Gauntlets"] = {
3336,
},
["Flame Lash"] = {
27656,
},
["Drink Potion"] = {
220939,
},
["Nether Drake"] = {
3363,
},
["Opening"] = {
3366,
6478,
6658,
8917,
39220,
39264,
45137,
54530,
91261,
103864,
117500,
144528,
171051,
178134,
181952,
208057,
227022,
229273,
231932,
242113,
242317,
242318,
242319,
242320,
242321,
242322,
243126,
243127,
243128,
243131,
243132,
243133,
243134,
243135,
246755,
246756,
246757,
246758,
246759,
246760,
246761,
246762,
249084,
249085,
249086,
249087,
249088,
249090,
249091,
252080,
253747,
253748,
254385,
254386,
257232,
257630,
257631,
257632,
257633,
257634,
257635,
257636,
257637,
257638,
257639,
263148,
263149,
263150,
263151,
263152,
263153,
263154,
263155,
263156,
263157,
291198,
303579,
307596,
308036,
310142,
318045,
328630,
328634,
328635,
329997,
334725,
340291,
344498,
351857,
355192,
356539,
358761,
361695,
361696,
361697,
361698,
361699,
361700,
361702,
361703,
361704,
361705,
361707,
361839,
361864,
363989,
368069,
368089,
368090,
368092,
368093,
368094,
368095,
368096,
368098,
368099,
368100,
368920,
368921,
376196,
376635,
376808,
393518,
393536,
398409,
405669,
405674,
405680,
405682,
405683,
405684,
405687,
409451,
412574,
412740,
426196,
426293,
432479,
438787,
439051,
440078,
440081,
445454,
457036,
465320,
467241,
467260,
1237086,
1260504,
1265461,
1268983,
1289856,
1293532,
1307536,
1308284,
1313734,
},
["Crocolisk Steak"] = {
3370,
},
["Blood Sausage"] = {
3371,
},
["Murloc Fin Soup"] = {
3372,
},
["Crocolisk Gumbo"] = {
3373,
},
["Curiously Tasty Omelet"] = {
3376,
},
["Gooey Spider Cake"] = {
3377,
},
["Big Bear Steak"] = {
3397,
},
["Hot Lion Chops"] = {
3398,
},
["Tasty Lion Steak"] = {
3399,
},
["Soothing Turtle Bisque"] = {
3400,
},
["Rune of Opening"] = {
3407,
},
["Crippling Poison"] = {
3408,
},
["Wandering Plague"] = {
184983,
},
["Shadow Oil"] = {
3449,
3594,
},
["Elixir of Fortitude"] = {
3450,
3593,
},
["Elixir of Detect Lesser Invisibility"] = {
3453,
},
["Frost Oil"] = {
3454,
3595,
55647,
},
["Hardened Iron Shortsword"] = {
3492,
},
["Jade Serpentblade"] = {
3493,
},
["Solid Iron Maul"] = {
3494,
},
["Golden Iron Destroyer"] = {
3495,
},
["Moonsteel Broadsword"] = {
3496,
},
["Frost Tiger Blade"] = {
3497,
},
["Massive Iron Axe"] = {
3498,
},
["Shadow Crescent Axe"] = {
3500,
},
["Golden Scale Coif"] = {
3503,
},
["Green Iron Shoulders"] = {
3504,
},
["Golden Scale Shoulders"] = {
3505,
},
["Golden Scale Leggings"] = {
3507,
},
["Golden Scale Cuirass"] = {
3511,
},
["Polished Steel Boots"] = {
3513,
},
["Golden Scale Boots"] = {
3515,
},
["Teleport: Stormwind"] = {
89157,
197107,
1221359,
1221360,
},
["Teleport: Orgrimmar"] = {
89158,
197104,
1221356,
1221357,
},
["Teleport: Dalaran"] = {
54406,
220989,
223352,
239570,
240913,
},
["Torch Burst"] = {
354872,
354884,
},
["Blessing of the Holy Spring"] = {
3591,
},
["Cure Ailments"] = {
3592,
},
["Searing Totem"] = {
3599,
},
["Yenniku's Release"] = {
3607,
},
["Focusing"] = {
3678,
},
["Lesser Invisibility"] = {
3680,
},
["Green Woolen Bag"] = {
3758,
},
["Hillman's Leather Vest"] = {
3762,
},
["Dark Leather Gloves"] = {
3765,
},
["Hillman's Belt"] = {
3767,
},
["Dark Leather Shoulders"] = {
3769,
},
["Barbaric Gloves"] = {
3771,
},
["Green Leather Armor"] = {
3772,
},
["Guardian Armor"] = {
3773,
},
["Guardian Belt"] = {
3775,
},
["Guardian Leather Bracers"] = {
3777,
},
["Gem-studded Leather Belt"] = {
3778,
},
["Barbaric Belt"] = {
3779,
},
["Poison Cloud"] = {
12766,
93740,
245749,
},
["Heavy Woolen Cloak"] = {
3844,
},
["Red Woolen Boots"] = {
3847,
},
["Reinforced Woolen Shoulders"] = {
3849,
},
["Phoenix Pants"] = {
3851,
},
["Azure Silk Gloves"] = {
3854,
},
["Spider Silk Slippers"] = {
3856,
},
["Enchanter's Cowl"] = {
3857,
},
["Shadow Hood"] = {
3858,
},
["Boots of the Enchanter"] = {
3860,
},
["Icy Cloak"] = {
3862,
},
["Spider Belt"] = {
3863,
},
["Star Belt"] = {
3864,
},
["Phoenix Gloves"] = {
3868,
},
["Bright Yellow Shirt"] = {
3869,
},
["Dark Silk Shirt"] = {
3870,
},
["Rich Purple Silk Shirt"] = {
3872,
},
["Black Swashbuckler's Shirt"] = {
3873,
},
["Rough Dynamite"] = {
4054,
},
["The Bone Witch's Amulet"] = {
3921,
},
["Rough Copper Bomb"] = {
4064,
},
["Mechanical Squirrel Box"] = {
3928,
},
["Coarse Dynamite"] = {
4061,
},
["Target Dummy"] = {
4071,
154490,
},
["Small Seaforium Charge"] = {
3933,
4056,
},
["Large Copper Bomb"] = {
4065,
},
["Lovingly Crafted Boomstick"] = {
3939,
},
["Shadow Goggles"] = {
3940,
},
["Small Bronze Bomb"] = {
4066,
},
["Flame Deflector"] = {
3944,
},
["Heavy Dynamite"] = {
4062,
},
["Big Bronze Bomb"] = {
4067,
},
["Minor Recombobulator"] = {
3952,
},
["Moonsight Rifle"] = {
3954,
},
["Explosive Sheep"] = {
4074,
},
["Ice Deflector"] = {
3957,
},
["Discombobulator Ray"] = {
3959,
},
["Portable Bronze Mortar"] = {
3960,
},
["Iron Grenade"] = {
4068,
},
["Advanced Target Dummy"] = {
4072,
},
["Craftsman's Monocle"] = {
3966,
},
["Big Iron Bomb"] = {
4069,
},
["Goblin Land Mine"] = {
3968,
4100,
},
["Mechanical Dragonling"] = {
3969,
4073,
},
["Gnomish Cloaking Device"] = {
3971,
253513,
},
["Large Seaforium Charge"] = {
3972,
4075,
},
["Crude Scope"] = {
3974,
},
["Standard Scope"] = {
3975,
},
["Accurate Scope"] = {
3976,
3979,
},
["Mechanical Squirrel"] = {
4055,
},
["Fire Resistance"] = {
4057,
},
["Discombobulate"] = {
4060,
},
["Guardian"] = {
4070,
},
["Frost Resistance"] = {
4077,
302357,
},
["Compact Harvest Reaper"] = {
4078,
},
["Cloaking"] = {
4079,
},
["Barbecued Buzzard Wing"] = {
4094,
},
["Raptor Hide Harness"] = {
4096,
},
["Raptor Hide Belt"] = {
4097,
},
["Banish Burning Exile"] = {
4130,
},
["Banish Cresting Exile"] = {
4131,
},
["Banish Thundering Exile"] = {
4132,
},
["Summon Myzrael"] = {
4141,
},
["Detect Elven Gems"] = {
4152,
},
["Guile of the Raptor"] = {
4318,
},
["Activating Defenses"] = {
4239,
},
["Jump Jets"] = {
4336,
},
["Immolation"] = {
21142,
144317,
211918,
},
["Discolored Healing Potion"] = {
4508,
},
["Teleport"] = {
63826,
216138,
231054,
361475,
361616,
361748,
418322,
},
["Stoneshield"] = {
4941,
},
["Lesser Stoneshield Potion"] = {
4942,
},
["Summon Dagun"] = {
4945,
},
["Break Tool"] = {
4954,
},
["Fist of Stone"] = {
258993,
},
["Create Fervor Potion (New)"] = {
4960,
},
["Cleanse Winterhoof Well"] = {
4975,
},
["Filling"] = {
4976,
6609,
6610,
6611,
6803,
16073,
16077,
18397,
25855,
41920,
},
["Cleanse Thunderhorn Well"] = {
4977,
},
["Cleanse Wildmane Well"] = {
4978,
},
["Inducing Vision"] = {
4981,
},
["Pillar Delving"] = {
4982,
},
["Stormstout"] = {
5020,
},
["Trogg Ale"] = {
5021,
},
["Flee"] = {
5024,
},
["Disruption"] = {
5099,
},
["Spore Burst"] = {
5100,
},
["Opening Booty Chest"] = {
5107,
},
["Flash Bomb"] = {
5134,
8243,
},
["Detonate"] = {
5140,
163886,
},
["Reindeer Transformation"] = {
25860,
},
["Revive Dig Rat"] = {
5161,
},
["Knockdown"] = {
1222739,
},
["Harvest Silithid Egg"] = {
5166,
},
["Wrath"] = {
18104,
454795,
},
["Plant Seeds"] = {
5206,
68355,
336256,
},
["Kodo Hide Bag"] = {
5244,
},
["Intimidating Shout"] = {
372405,
397242,
397243,
397244,
},
["Thunderbrew Lager"] = {
5257,
},
["Freeze"] = {
18799,
27867,
},
["Placing Raptor Feather"] = {
5316,
},
["Feign Death"] = {
361063,
397279,
397280,
397281,
},
["Healing Stream Totem"] = {
5394,
220170,
},
["Replenish Mana"] = {
5405,
18385,
71565,
71574,
},
["Cleave Armor"] = {
15280,
},
["Orb of Illusion"] = {
5513,
},
["Savagery"] = {
27971,
},
["Fury of the Bogling"] = {
5665,
},
["Summon Timberling"] = {
5666,
},
["Lifestone Regeneration"] = {
5707,
},
["Stunning Blow"] = {
15283,
},
["Create Scrying Bowl"] = {
5809,
9489,
},
["Fumble"] = {
5917,
},
["Summon Ghost Saber"] = {
6084,
},
["Raptor Punch"] = {
6114,
},
["Chilled"] = {
16927,
},
["Far Sight"] = {
6196,
},
["Soulstone"] = {
20707,
},
["Incineration"] = {
6234,
},
["Form of the Moonstalker"] = {
6298,
},
["Fire Cannon"] = {
17199,
},
["Torch Toss"] = {
45732,
},
["Healthstone"] = {
6262,
},
["Creeping Mold"] = {
18289,
},
["Enchant: Fiery Blaze"] = {
6296,
},
["Divining Scroll Spell"] = {
6310,
},
["Furbolg Form"] = {
6405,
},
["Kaldorei Spider Kabob"] = {
6412,
},
["Scorpid Surprise"] = {
6413,
},
["Roasted Kodo Meat"] = {
6414,
},
["Fillet of Frenzy"] = {
6415,
},
["Strider Stew"] = {
6416,
},
["Dig Rat Stew"] = {
6417,
},
["Crispy Lizard Tail"] = {
6418,
},
["Lean Venison"] = {
6419,
},
["Clam Chowder"] = {
6501,
},
["Gore Bladder"] = {
6509,
},
["Detect Lesser Invisibility"] = {
6512,
},
["Iridescent Hammer"] = {
6518,
},
["Unlocking"] = {
6527,
10738,
77533,
143917,
145690,
176342,
178964,
188889,
210002,
227316,
231495,
245414,
246394,
247060,
252694,
263315,
265685,
268310,
274612,
288658,
292445,
300415,
300464,
302865,
311333,
311806,
316387,
316390,
316391,
316392,
316393,
320139,
329044,
331656,
331657,
332171,
337509,
346000,
353227,
354767,
354851,
359911,
362293,
366949,
367879,
387538,
401840,
404320,
405269,
407192,
436324,
461223,
468888,
1294017,
},
["Net"] = {
342261,
},
["Heroic Leap"] = {
361141,
427033,
436456,
439054,
},
["Pummel"] = {
13491,
},
["Rage"] = {
6612,
67695,
194618,
236326,
},
["Great Rage"] = {
6613,
},
["Free Action"] = {
6615,
172160,
},
["Rage Potion"] = {
6617,
},
["Great Rage Potion"] = {
6618,
},
["Place Toxic Fogger"] = {
6620,
},
["Free Action Potion"] = {
6624,
},
["Set NG-5 Charge (Blue)"] = {
6626,
},
["Remote Detonate"] = {
6627,
6656,
},
["Set NG-5 Charge (Red)"] = {
6630,
},
["Chestnut Mare"] = {
6648,
},
["Dire Wolf"] = {
6653,
},
["Brown Wolf"] = {
6654,
},
["Red Firework"] = {
6668,
23066,
},
["Red Linen Bag"] = {
6686,
},
["Red Woolen Bag"] = {
6688,
},
["Robes of Arcana"] = {
6692,
},
["Green Silk Pack"] = {
6693,
},
["Black Silk Pack"] = {
6695,
},
["Murloc Scale Belt"] = {
6702,
},
["Murloc Scale Breastplate"] = {
6703,
},
["Thick Murloc Armor"] = {
6704,
},
["Murloc Scale Bracers"] = {
6705,
},
["Place Lion Carcass"] = {
6717,
},
["Light of Elune"] = {
6724,
},
["Silence"] = {
18278,
},
["Poison Mushroom"] = {
6727,
},
["Party Fever"] = {
6758,
},
["Gray Ram"] = {
6777,
},
["Mortal Coil"] = {
361064,
},
["Installing"] = {
6802,
299676,
472615,
472616,
472617,
472618,
472619,
472620,
1220584,
1220586,
1220588,
1220591,
},
["Dousing"] = {
6805,
},
["Black Ram"] = {
6896,
17461,
},
["Blue Ram"] = {
6897,
},
["White Ram"] = {
6898,
},
["Brown Ram"] = {
6899,
},
["Sneezing Fit"] = {
6902,
},
["Summon Snufflenose"] = {
6918,
},
["Faerie Fire"] = {
13424,
13752,
},
["Decayed Strength"] = {
13528,
},
["Gust of Wind"] = {
361149,
},
["Moist Towelette"] = {
7108,
},
["Fine Leather Pants"] = {
7133,
},
["Barbaric Leggings"] = {
7149,
},
["Guardian Cloak"] = {
7153,
},
["Water Breathing"] = {
7178,
11789,
44235,
48719,
},
["Devilsaur Barb"] = {
7211,
},
["Giant Clam Scorcho"] = {
7213,
},
["Mithril Spurs"] = {
9783,
9964,
},
["Iron Shield Spike"] = {
7216,
7221,
},
["Weapon Counterweight"] = {
7218,
},
["Weapon Chain"] = {
7220,
},
["Iron Counterweight"] = {
7222,
},
["Steel Weapon Chain"] = {
7224,
},
["Fire Protection"] = {
7233,
12561,
17543,
28511,
29432,
53911,
},
["Frost Protection"] = {
7239,
17544,
28512,
53913,
},
["Shadow Protection"] = {
7242,
17548,
28537,
53915,
},
["Holy Protection"] = {
7245,
17545,
28538,
},
["Nature Protection"] = {
7254,
17546,
28513,
53914,
},
["Holy Protection Potion"] = {
7255,
},
["Shadow Protection Potion"] = {
7256,
},
["Fire Protection Potion"] = {
7257,
},
["Frost Protection Potion"] = {
7258,
},
["Nature Protection Potion"] = {
7259,
},
["Grovel"] = {
407366,
},
["Blow Maraudine Horn"] = {
7285,
},
["Soul Drain"] = {
266467,
},
["Recombobulate"] = {
18805,
23064,
},
["Fire's Glow"] = {
7363,
},
["Light Torch"] = {
7364,
133564,
},
["Fishliver Oil"] = {
7396,
},
["Minor Health"] = {
7418,
7420,
},
["Minor Absorption"] = {
7426,
},
["Minor Dodge"] = {
7428,
},
["Arclight Spanner"] = {
401219,
},
["Fate Rune of Unsurpassed Vigor"] = {
7434,
},
["Minor Mana"] = {
7443,
},
["Lesser Absorption"] = {
13538,
},
["Minor Stamina"] = {
7457,
7863,
13378,
},
["Fishing"] = {
13620,
},
["Red Linen Vest"] = {
7629,
},
["Blue Linen Vest"] = {
7630,
},
["Blue Linen Robe"] = {
7633,
},
["Green Woolen Robe"] = {
7636,
},
["Blue Overalls"] = {
7639,
},
["Greater Adept's Robe"] = {
7643,
},
["Bethor's Potion"] = {
7669,
},
["Add Fire Dam - Weap 02"] = {
7711,
},
["Add Fire Dam - Weap 04"] = {
7721,
},
["Minor Impact"] = {
7745,
},
["Lesser Health"] = {
7748,
},
["Brilliant Smallfish"] = {
7751,
},
["Slitherskin Mackerel"] = {
7752,
},
["Longjaw Mud Snapper"] = {
7753,
},
["Loch Frenzy Delight"] = {
7754,
},
["Bristle Whisker Catfish"] = {
7755,
},
["Minor Versatility"] = {
7766,
},
["Minor Protection"] = {
7771,
},
["Lesser Mana"] = {
7776,
},
["Minor Strength"] = {
7782,
},
["Minor Beastslayer"] = {
7786,
},
["Minor Striking"] = {
7788,
},
["Lesser Intellect"] = {
7793,
13622,
},
["+5 Fishing"] = {
7823,
8083,
174479,
},
["+7 Fishing"] = {
7825,
},
["Rainbow Fin Albacore"] = {
7827,
},
["Rockscale Cod"] = {
7828,
},
["Swim Speed"] = {
7840,
},
["Fire Power"] = {
7844,
25078,
},
["Health"] = {
7857,
},
["Lesser Versatility"] = {
7859,
13380,
13485,
13687,
},
["Fate Rune of Nigh Invincibility"] = {
7865,
},
["Stylish Blue Shirt"] = {
7892,
},
["Stylish Green Shirt"] = {
7893,
},
["Capture Spirit"] = {
7914,
},
["Heavy Silk Bandage"] = {
7929,
},
["Anti-Venom"] = {
7932,
},
["Strong Anti-Venom"] = {
7933,
7935,
},
["Deviate Scale Cloak"] = {
7953,
},
["Deviate Scale Gloves"] = {
7954,
},
["Deviate Scale Belt"] = {
7955,
},
["Smoke Bomb"] = {
49075,
361150,
397312,
397313,
397314,
437229,
},
["Throw Dynamite"] = {
429418,
443259,
},
["Placing Pendant"] = {
8001,
},
["Deviate Fish"] = {
8063,
},
["+3 Fishing"] = {
15956,
},
["Shiny Bauble"] = {
8087,
},
["Nightcrawlers"] = {
8088,
},
["Aquadynamic Fish Attractor"] = {
8089,
},
["Bright Baubles"] = {
8090,
},
["Armor"] = {
8091,
8094,
8095,
11349,
12175,
33079,
43196,
44383,
58452,
58453,
89344,
},
["Intellect"] = {
8096,
8097,
8098,
12176,
13822,
27945,
33078,
43195,
48099,
48100,
74202,
89347,
},
["Stamina"] = {
8099,
8100,
8101,
12178,
13648,
13817,
13836,
33081,
43198,
48101,
48102,
74200,
89345,
},
["Versatility"] = {
8112,
8113,
8114,
12177,
13642,
13659,
20024,
33080,
43197,
48103,
48104,
89342,
165534,
165543,
},
["Agility"] = {
8115,
8116,
8117,
11328,
12174,
13815,
13935,
23800,
27837,
33077,
43194,
58450,
58451,
89343,
96264,
},
["Strength"] = {
8118,
8119,
8120,
12179,
13661,
13887,
23799,
33082,
43199,
58448,
58449,
89346,
},
["Grasping Vines"] = {
327827,
},
["Grounding Totem"] = {
372519,
397324,
397325,
397326,
},
["Zeal"] = {
8191,
},
["Sapta Sight"] = {
8202,
8898,
8899,
8900,
33019,
},
["Giant Growth"] = {
8212,
},
["Cooked Deviate Fish"] = {
8213,
},
["Savory Deviate Delight"] = {
8238,
},
["Elixir of Giant Growth"] = {
8240,
},
["Lightning Bolt"] = {
13527,
23592,
59199,
308688,
},
["Voodoo Hex"] = {
8277,
},
["Stealth Detection"] = {
12418,
23217,
38551,
},
["Snufflenose Command"] = {
8283,
},
["Trap"] = {
8312,
},
["Moonglow Vest"] = {
8322,
},
["Ez-Thro Dynamite"] = {
8331,
23000,
},
["EZ-Thro Dynamite"] = {
8339,
},
["Defibrillate"] = {
8342,
22999,
54732,
89022,
164729,
},
["Universal Remote"] = {
8344,
},
["Julie's Blessing"] = {
8348,
},
["Purity"] = {
335056,
},
["Ironforge Chain"] = {
8366,
},
["Ironforge Breastplate"] = {
8367,
},
["Ironforge Gauntlets"] = {
8368,
},
["Attacking"] = {
176468,
},
["Striped Frostsaber"] = {
8394,
},
["Emerald Raptor"] = {
8395,
},
["Uther's Light"] = {
8397,
},
["Opening Strongbox"] = {
8517,
},
["Aquadynamic Fish Lens"] = {
8532,
},
["Symbol of Life"] = {
8593,
},
["Enrage"] = {
12686,
},
["Vengeance"] = {
351195,
},
["Herb Baked Egg"] = {
8604,
},
["Smoked Bear Meat"] = {
8607,
},
["Skinning"] = {
13698,
253059,
262315,
},
["Hearthstone"] = {
8690,
401802,
},
["Conjure Food"] = {
8736,
},
["Swimming Speed"] = {
8747,
},
["Boots of Darkness"] = {
8778,
},
["Hands of Darkness"] = {
8780,
},
["Truefaith Gloves"] = {
8782,
},
["Green Silk Armor"] = {
8784,
},
["Azure Silk Cloak"] = {
8786,
},
["Lightning Shield"] = {
82910,
},
["Crimson Silk Cloak"] = {
8789,
},
["Crimson Silk Shoulders"] = {
8793,
},
["Azure Shoulders"] = {
8795,
},
["Earthen Silk Belt"] = {
8797,
},
["Crimson Silk Robe"] = {
8802,
},
["Bending Shinbone"] = {
8856,
},
["Goblin Rocket Boots"] = {
8892,
},
["Sacred Cleansing"] = {
8913,
82130,
},
["Fill Jennea's Flask"] = {
8919,
},
["Skeletal Horse"] = {
8980,
},
["Fill Deino's Flask"] = {
9052,
},
["Create Witherbark Totem Bundle"] = {
9055,
},
["Rugged Leather Pants"] = {
9064,
},
["Black Whelp Cloak"] = {
9070,
},
["Red Whelp Gloves"] = {
9072,
},
["Create Containment Coffer"] = {
9082,
},
["Flesh Eating Worm"] = {
9092,
},
["Cantation of Manifestation"] = {
9095,
},
["Lockpicking 5"] = {
9133,
},
["Herbalist's Gloves"] = {
9146,
},
["Earthen Leather Shoulders"] = {
9147,
},
["Pilferer's Gloves"] = {
9148,
},
["Heavy Earthen Gloves"] = {
9149,
},
["Heal Self"] = {
9163,
},
["Lift Seal"] = {
9172,
},
["Energize"] = {
9174,
59198,
70537,
},
["Running Speed"] = {
9175,
},
["Dusky Leather Leggings"] = {
9195,
},
["Green Whelp Armor"] = {
9197,
},
["Green Whelp Bracers"] = {
9202,
},
["Dusky Boots"] = {
9207,
},
["Swift Boots"] = {
9208,
},
["Replenish Mana I"] = {
9252,
},
["Replenish Mana II"] = {
9253,
},
["Gnomish Universal Remote"] = {
9269,
},
["Goblin Jumper Cables"] = {
9273,
},
["Placing Bear Trap"] = {
9437,
},
["Arcane Bubble"] = {
397038,
},
["Holy Smite"] = {
13519,
},
["Read Scroll"] = {
334036,
},
["Restore Energy"] = {
9512,
},
["Thistle Tea"] = {
9513,
220668,
},
["Summon Tracking Hound"] = {
9515,
},
["Searing Flames"] = {
318293,
},
["Uldaman Key Staff"] = {
9577,
},
["Water Sample"] = {
9583,
9584,
9586,
},
["Attach Medallion to Shaft"] = {
9594,
},
["Attach Shaft to Medallion"] = {
9595,
},
["Bladestorm"] = {
9632,
35131,
222634,
},
["Thaumaturgy Channel"] = {
9712,
},
["Freedom"] = {
9774,
429026,
444082,
},
["Proc Self Heal 22"] = {
9778,
},
["Mithril Shield Spike"] = {
9781,
9939,
},
["Blight"] = {
9796,
10011,
},
["Holy Shield"] = {
9800,
433380,
433472,
433473,
433474,
},
["Phantom Strike"] = {
9806,
},
["Barbaric Iron Shoulders"] = {
9811,
},
["Barbaric Iron Breastplate"] = {
9813,
},
["Barbaric Iron Helm"] = {
9814,
},
["Barbaric Iron Boots"] = {
9818,
},
["Barbaric Iron Gloves"] = {
9820,
},
["Sharpen Blade IV"] = {
9900,
},
["Enhance Blunt Weapon IV"] = {
9903,
},
["Heavy Mithril Pants"] = {
9933,
},
["Mithril Scale Bracers"] = {
9937,
},
["Mithril Scale Gloves"] = {
9942,
},
["Spell Reflection"] = {
361062,
397294,
397295,
397296,
},
["Ornate Mithril Pants"] = {
9945,
},
["Ornate Mithril Gloves"] = {
9950,
},
["Ornate Mithril Shoulder"] = {
9952,
},
["Orcish War Leggings"] = {
9957,
},
["Mithril Scale Shoulders"] = {
9966,
},
["Heavy Mithril Helm"] = {
9970,
},
["Ornate Mithril Breastplate"] = {
9972,
},
["Polly Eats the E.C.A.C."] = {
9976,
},
["Ornate Mithril Boots"] = {
9979,
},
["Ornate Mithril Helm"] = {
9980,
},
["Blue Glittering Axe"] = {
9995,
},
["Wicked Mithril Blade"] = {
9997,
},
["Touch of Zanzil Cure"] = {
10723,
},
["The Shatterer"] = {
10003,
},
["Dazzling Mithril Rapier"] = {
10005,
},
["Phantom Blade"] = {
10007,
},
["Runed Mithril Hammer"] = {
10009,
},
["Ebon Shiv"] = {
10013,
},
["Truesilver Champion"] = {
10015,
},
["Power Infusion"] = {
187958,
},
["Fizzule's Folly"] = {
10137,
},
["Basilisk Skin"] = {
10351,
},
["Scooby Snack Effect"] = {
10369,
},
["Lacerations"] = {
10370,
},
["Fatal Wound"] = {
10373,
16411,
21140,
454794,
},
["Sacrifice Spinneret"] = {
10459,
},
["Comfortable Leather Hat"] = {
10490,
},
["Turtle Scale Gloves"] = {
10509,
},
["Nightscape Shoulders"] = {
10516,
},
["Big Voodoo Robe"] = {
10520,
},
["Tough Scorpid Breastplate"] = {
10525,
},
["Wild Leather Shoulders"] = {
10529,
},
["Big Voodoo Mask"] = {
10531,
},
["Tough Scorpid Bracers"] = {
10533,
},
["Tough Scorpid Gloves"] = {
10542,
},
["Wild Leather Vest"] = {
10544,
},
["Wild Leather Helmet"] = {
10546,
},
["Nightscape Cloak"] = {
10550,
},
["Tough Scorpid Boots"] = {
10554,
},
["Big Voodoo Pants"] = {
10560,
},
["Big Voodoo Cloak"] = {
10562,
},
["Tough Scorpid Shoulders"] = {
10564,
},
["Wild Leather Boots"] = {
10566,
},
["Tough Scorpid Leggings"] = {
10568,
},
["Tough Scorpid Helm"] = {
10570,
},
["Wild Leather Leggings"] = {
10572,
},
["Wild Leather Cloak"] = {
10574,
},
["Release Rageclaw"] = {
10617,
},
["Elemental Protection"] = {
10618,
},
["Wolfshead Helm"] = {
17768,
},
["Rage of Ages"] = {
10667,
},
["Spirit of Boar"] = {
10668,
},
["Strike of the Scorpok"] = {
10669,
},
["Bombay Cat"] = {
10673,
},
["Cornish Rex Cat"] = {
10674,
},
["Black Tabby Cat"] = {
10675,
},
["Orange Tabby Cat"] = {
10676,
},
["Siamese Cat"] = {
10677,
},
["Silver Tabby Cat"] = {
10678,
},
["White Kitten"] = {
10679,
},
["Cockatiel"] = {
10680,
},
["Hyacinth Macaw"] = {
10682,
},
["Green Wing Macaw"] = {
10683,
},
["Senegal"] = {
10684,
},
["Ancona Chicken"] = {
10685,
},
["Undercity Cockroach"] = {
10688,
},
["Infallible Mind"] = {
10692,
},
["Spiritual Domination"] = {
10693,
},
["Dark Whelpling"] = {
10695,
},
["Azure Whelpling"] = {
10696,
},
["Crimson Whelpling"] = {
10697,
},
["Emerald Whelpling"] = {
10698,
},
["Summon Bronze Whelpling"] = {
10699,
},
["Wood Frog"] = {
10703,
},
["Tree Frog"] = {
10704,
},
["Hawk Owl"] = {
10706,
},
["Great Horned Owl"] = {
10707,
},
["Brown Prairie Dog"] = {
10709,
},
["Snowshoe Rabbit"] = {
10711,
},
["Albino Snake"] = {
10713,
},
["Black Kingsnake"] = {
10714,
},
["Brown Snake"] = {
10716,
},
["Crimson Snake"] = {
10717,
},
["Plant explosives"] = {
10772,
},
["Black Nightsaber"] = {
16055,
},
["Leopard"] = {
10788,
},
["Spotted Frostsaber"] = {
10789,
},
["Tiger"] = {
10790,
},
["Spotted Panther"] = {
10792,
},
["Striped Nightsaber"] = {
10793,
},
["Ivory Raptor"] = {
17450,
},
["Turquoise Raptor"] = {
10796,
},
["Violet Raptor"] = {
10799,
},
["Arcane Blast"] = {
20883,
227171,
},
["Mageweave Bandage"] = {
10840,
},
["Red Mechanostrider"] = {
10873,
},
["Blue Mechanostrider"] = {
10969,
},
["Weak Alcohol"] = {
11007,
42254,
42255,
42256,
42257,
42258,
42259,
42260,
42261,
42263,
42264,
43864,
43959,
43961,
305433,
},
["Standard Alcohol"] = {
11008,
236818,
305436,
305438,
},
["Strong Alcohol"] = {
11009,
46927,
279600,
305431,
305432,
},
["Summon Smithing Hammer"] = {
11209,
},
["Greater Agility"] = {
11334,
20012,
20023,
34004,
42620,
104391,
},
["Greater Armor"] = {
11348,
},
["Restoration"] = {
11359,
168935,
},
["Gift of Arthas"] = {
11371,
11466,
},
["Wildvine Potion"] = {
11387,
11458,
},
["Detect Undead"] = {
11389,
},
["Arcane Elixir"] = {
11390,
},
["Greater Intellect"] = {
11396,
20008,
60653,
74240,
},
["Shay's Bell"] = {
11402,
},
["Dream Vision"] = {
11403,
},
["Elixir of the Giants"] = {
11405,
},
["Elixir of Demonslaying"] = {
11406,
11477,
},
["Detect Demon"] = {
11407,
},
["Create Mallet of Zul'Farrak"] = {
11435,
},
["Opening Chest"] = {
11437,
},
["Cripple"] = {
18381,
},
["Shackle Undead"] = {
58251,
},
["Bone Armor"] = {
19409,
},
["Inlaid Mithril Cylinder"] = {
11454,
},
["Goblin Rocket Fuel"] = {
11456,
},
["Philosopher's Stone"] = {
11459,
},
["Invisibility Potion"] = {
11464,
},
["Elixir of Dream Vision"] = {
11468,
},
["Elixir of Giants"] = {
11472,
},
["Ghost Dye"] = {
11473,
},
["Shadow Power"] = {
11474,
25073,
},
["Elixir of Shadow Power"] = {
11476,
},
["Transmute: Iron to Gold"] = {
11479,
},
["Transmute: Mithril to Truesilver"] = {
11480,
},
["Empty Phial"] = {
11513,
},
["Charge Stave of Equinex"] = {
11537,
},
["Blue Firework"] = {
11540,
23067,
},
["Green Firework"] = {
11541,
23068,
},
["Red Streaks Firework"] = {
11542,
},
["Red, White and Blue Firework"] = {
11543,
},
["Yellow Rose Firework"] = {
11544,
},
["Drive Nimboya's Laden Pike"] = {
11547,
},
["Summon Spider God"] = {
11548,
},
["Gammerita Turtle Camera"] = {
11610,
},
["Potent Alcohol"] = {
11629,
305434,
305435,
},
["Hex"] = {
210873,
211004,
211010,
211015,
269352,
277778,
277784,
309328,
},
["Golden Scale Gauntlets"] = {
11643,
},
["Call of Sul'thraze"] = {
11654,
},
["Jang'thraze"] = {
258907,
},
["Sul'thraze"] = {
11658,
258933,
472302,
},
["Digging for Cobalt"] = {
11757,
},
["Dowsing"] = {
11758,
},
["Puncture Armor"] = {
11791,
17315,
144260,
},
["Opening Cage"] = {
11792,
},
["Electromagnetic Gigaflux Reactivator"] = {
245708,
},
["Summon Edana Hatetalon"] = {
11840,
},
["Capture Treant"] = {
11885,
},
["Capture Beast"] = {
11886,
},
["Capture Hippogryph"] = {
11887,
},
["Capture Faerie Dragon"] = {
11888,
},
["Capture Mountain Giant"] = {
11889,
},
["Repair the Blade of Heroes"] = {
11923,
},
["Detect Gahz'ridian"] = {
11992,
},
["Admiral's Hat"] = {
12022,
12081,
},
["Colorful Kilt"] = {
12047,
},
["Evocation"] = {
45052,
},
["Red Mageweave Vest"] = {
12056,
},
["Chain Lightning"] = {
16921,
21179,
144230,
144240,
},
["White Bandit Mask"] = {
12059,
},
["Red Mageweave Pants"] = {
12060,
},
["Stormcloth Pants"] = {
12062,
},
["Stormcloth Gloves"] = {
12063,
},
["Orange Martial Shirt"] = {
12064,
},
["Red Mageweave Gloves"] = {
12066,
},
["Stormcloth Vest"] = {
12068,
},
["Lavender Mageweave Shirt"] = {
12075,
},
["Red Mageweave Shoulders"] = {
12078,
},
["Pink Mageweave Shirt"] = {
12080,
},
["Stormcloth Headband"] = {
12083,
},
["Red Mageweave Headband"] = {
12084,
},
["Tuxedo Shirt"] = {
12085,
},
["Shadoweave Mask"] = {
12086,
},
["Stormcloth Shoulders"] = {
12087,
},
["Tuxedo Pants"] = {
12089,
},
["Stormcloth Boots"] = {
12090,
},
["White Wedding Dress"] = {
12091,
},
["Tuxedo Jacket"] = {
12093,
},
["Summon Echeyakee"] = {
12189,
},
["Summon Ishamuhale"] = {
12199,
},
["Mechanical Chicken"] = {
12243,
},
["Breath of Fire"] = {
12257,
},
["Silvered Bronze Leggings"] = {
12259,
},
["Xiggs Signal Flare"] = {
12283,
},
["Drawing Kit"] = {
12304,
},
["Awaken the Soulflayer"] = {
12346,
},
["Raze Attack"] = {
12347,
},
["Solid Dynamite"] = {
12419,
},
["Mithril Frag Bomb"] = {
12421,
},
["Deadly Scope"] = {
12459,
12597,
},
["Sniper Scope"] = {
12460,
12620,
},
["Flames of Retribution"] = {
12534,
},
["Hi-Explosive Bomb"] = {
12543,
},
["Frost Armor"] = {
433214,
436528,
},
["The Big One"] = {
12562,
},
["Bright-Eye Goggles"] = {
12587,
},
["Catseye Ultra Goggles"] = {
12607,
},
["Catseye Elixir"] = {
12608,
},
["Mithril Heavy-bore Rifle"] = {
12614,
},
["Spellpower Goggles Xtreme"] = {
12615,
},
["Parachute Cloak"] = {
12616,
},
["Deepdive Helmet"] = {
12617,
},
["Mithril Mechanical Dragonling"] = {
12624,
12749,
},
["Enlightenment"] = {
29601,
},
["Kadrak's Flag"] = {
12684,
},
["Drain Life"] = {
16375,
18815,
21170,
24585,
26693,
29155,
34696,
71838,
71839,
144231,
144237,
144241,
358831,
},
["Summon Screecher Spirit"] = {
12699,
},
["Collecting Fallout"] = {
12709,
},
["Goblin Mortar"] = {
13237,
},
["Mithril Insignia"] = {
12733,
},
["Fill the Egg of Hakkar"] = {
12735,
},
["Gnomish Death Ray"] = {
13278,
},
["Goblin Sapper Charge"] = {
13241,
},
["Getting Tide Pool Sample #1"] = {
12802,
},
["Getting Tide Pool Sample #2"] = {
12805,
},
["Getting Tide Pool Sample #3"] = {
12806,
},
["Getting Tide Pool Sample #4"] = {
12808,
},
["Release the Hounds"] = {
12851,
},
["Longsight"] = {
12883,
25247,
321547,
},
["Gnomish Rocket Boots"] = {
13141,
},
["Gnomish Battle Chicken"] = {
23133,
},
["Gnomish Mind Control Cap"] = {
13180,
},
["Goblin Dragon Gun"] = {
13183,
},
["Fel Curse"] = {
12938,
},
["Shatter"] = {
454609,
454683,
454684,
454685,
},
["Shrink Ray"] = {
13006,
},
["Goldthorn Tea"] = {
13028,
},
["Dragon's Call"] = {
250093,
},
["Net-o-Matic"] = {
13120,
},
["Mind Amplification Dish"] = {
67799,
},
["Harm Prevention Belt"] = {
13234,
},
["Disenchant"] = {
101985,
424039,
},
["Reckless Charge"] = {
22641,
},
["Fire Blast"] = {
29633,
},
["Greater Magic Essence"] = {
13361,
},
["Lesser Magic Essence"] = {
13362,
},
["Spirit"] = {
419273,
},
["Lesser Stamina"] = {
13501,
13631,
13644,
},
["Lesser Strength"] = {
13536,
},
["Torch"] = {
43057,
1280636,
},
["Cultivate Packet of Seeds"] = {
13399,
},
["Lesser Protection"] = {
13421,
13464,
},
["Opening Relic Coffer"] = {
13478,
},
["Wound"] = {
13486,
14126,
16405,
17407,
18107,
144244,
454667,
},
["Howling Blade"] = {
13490,
},
["Lesser Striking"] = {
13503,
},
["Lesser Impact"] = {
13529,
},
["Westfall Chicken"] = {
13548,
},
["Opening Dark Coffer"] = {
13564,
},
["Mount Speed"] = {
48776,
48777,
377117,
},
["Mana"] = {
13607,
},
["Herbalism"] = {
13617,
},
["Minor Stats"] = {
13626,
},
["Lesser Stats"] = {
13700,
},
["Scraping"] = {
13630,
},
["Greater Health"] = {
13640,
},
["Lesser Dodge"] = {
13646,
27944,
},
["Lesser Elemental Slayer"] = {
13655,
},
["Lesser Beastslayer"] = {
13653,
},
["Greater Mana"] = {
13663,
},
["Lesser Parry"] = {
13689,
},
["Striking"] = {
13693,
},
["Impact"] = {
13695,
},
["Create Samophlange Manual"] = {
13714,
14199,
},
["Blazing Emblem"] = {
13744,
},
["Greater Defense"] = {
13746,
},
["M73 Frag Grenade"] = {
13808,
},
["Stats"] = {
13941,
27905,
},
["Greater Stamina"] = {
13945,
20017,
20020,
74251,
},
["Greater Strength"] = {
13939,
20013,
},
["Advanced Mining"] = {
13841,
},
["Greater Versatility"] = {
13846,
13905,
28509,
44508,
44509,
},
["Superior Health"] = {
13858,
},
["Advanced Herbalism"] = {
13868,
},
["Minor Speed"] = {
13890,
},
["Fiery Weapon"] = {
13898,
},
["Demonslaying"] = {
13915,
},
["Superior Mana"] = {
13917,
},
["Minor Haste"] = {
13948,
},
["Greater Impact"] = {
13937,
},
["Greater Striking"] = {
13943,
},
["Riding Skill"] = {
13947,
},
["Electrostatic Charge"] = {
13959,
245739,
},
["Summon Aquementas"] = {
13978,
},
["Bael'Gar's Fiery Essence"] = {
13982,
},
["Quest Suicide"] = {
14050,
},
["Demon Slaying"] = {
14097,
14098,
18079,
18087,
18212,
37651,
37652,
},
["Opening Secret Safe"] = {
14125,
},
["Item - Purify"] = {
14134,
},
["Signing"] = {
14209,
14210,
14227,
},
["Blazerunner Dispel"] = {
14247,
},
["Capture Grark"] = {
14250,
},
["Abolish Poison"] = {
14253,
},
["Six Demon Bag"] = {
14537,
},
["Bloodpetal Zapper"] = {
14806,
},
["Throw Dark Iron Ale"] = {
14814,
},
["Drinking"] = {
74431,
206548,
206807,
},
["Searing Light"] = {
220164,
436586,
436589,
},
["Fill Nagmara's Vial"] = {
14929,
},
["Summon Ancient Spirits"] = {
15033,
},
["Pet Bombling"] = {
15048,
15628,
},
["Lil' Smoky"] = {
15049,
15633,
},
["Mechanical Patch Kit"] = {
15057,
},
["Create PX83-Enigmatron"] = {
15066,
},
["Sprite Darter Hatchling"] = {
15067,
},
["Flurry"] = {
454844,
},
["Place Threshadon Carcass"] = {
15118,
},
["Apply Seduction Gland"] = {
15119,
},
["Crystal Restore"] = {
15229,
},
["Crystal Force"] = {
15231,
},
["Crystal Ward"] = {
15233,
},
["Crystal Yield"] = {
15235,
},
["Crystal Charge"] = {
15239,
},
["Opening Bar Door"] = {
15276,
},
["Crystal Spire"] = {
15279,
},
["Dark Iron Pulverizer"] = {
15292,
},
["Dark Iron Mail"] = {
15293,
},
["Dark Iron Sunderer"] = {
15294,
},
["Dark Iron Shoulders"] = {
15295,
},
["Dark Iron Plate"] = {
15296,
},
["Lesser Arcane Amalgamation"] = {
15340,
15389,
15391,
15397,
15400,
15402,
15404,
15406,
},
["Collect Blessed Water"] = {
15491,
},
["Revive Ringo"] = {
15591,
},
["Force of Will"] = {
15594,
469932,
},
["Smoking Heart of the Mountain"] = {
15596,
},
["Hand of Justice"] = {
15600,
469927,
},
["Lord General's Sword"] = {
248278,
470639,
},
["Alembic of Infernal Power"] = {
15603,
},
["Second Wind"] = {
15604,
469930,
},
["Applying the Lure"] = {
15627,
},
["Burst of Knowledge"] = {
15646,
469925,
},
["Summon Common Kitten"] = {
15647,
},
["Corrupted Kitten"] = {
15648,
},
["Collect Corrupted Water"] = {
15649,
},
["Filling Empty Jar"] = {
15698,
15699,
15702,
},
["Whipper Root Tuber"] = {
15700,
},
["Night Dragon's Breath"] = {
15701,
},
["Linken's Boomerang"] = {
15712,
},
["Summon"] = {
1315377,
168459,
1295724,
},
["Shield Charge"] = {
177259,
},
["White Mechanostrider Mod B"] = {
15779,
},
["Green Mechanostrider"] = {
17453,
},
["Dreamless Sleep"] = {
15822,
},
["Dragonbreath Chili"] = {
15852,
15906,
},
["Lean Wolf Steak"] = {
15853,
},
["Roast Raptor"] = {
15855,
},
["Hot Wolf Ribs"] = {
15856,
},
["Impale"] = {
34580,
},
["Jungle Stew"] = {
15861,
},
["Carrion Surprise"] = {
15863,
},
["Mystery Stew"] = {
15865,
},
["Heavy Kodo Stew"] = {
15910,
},
["Spiced Chili Crab"] = {
15915,
},
["Monster Omelet"] = {
15933,
},
["Crispy Bat Wing"] = {
15935,
},
["Collect Rookery Egg"] = {
15958,
},
["Searing Golden Blade"] = {
15973,
},
["Capture Worg Pup"] = {
15998,
},
["Worg Pup"] = {
15999,
},
["Draco-Incarcinatrix 900"] = {
16007,
},
["Freeze Rookery Egg - Prototype"] = {
16028,
},
["Releasing Corrupt Ooze"] = {
16031,
},
["Dominion of Soul"] = {
16053,
},
["Ancient Frostsaber"] = {
16056,
},
["Place Unforged Seal"] = {
16057,
},
["Primal Leopard"] = {
16058,
},
["Tawny Sabercat"] = {
16059,
},
["Golden Sabercat"] = {
16060,
},
["Purify and Place Food"] = {
16072,
},
["Arctic Wolf"] = {
16081,
},
["Palomino"] = {
16082,
},
["Mottled Red Raptor"] = {
16084,
},
["Sharpen Blade V"] = {
16138,
},
["Create Knucklebone Pouch"] = {
16195,
},
["Empty Charm Pouch"] = {
16197,
},
["Juju Escape"] = {
16321,
},
["Juju Flurry"] = {
16322,
},
["Juju Power"] = {
16323,
},
["Juju Chill"] = {
16325,
},
["Juju Ember"] = {
16326,
},
["Juju Guile"] = {
16327,
},
["Juju Might"] = {
16329,
},
["Chromatic Protection"] = {
16372,
},
["Temperature Reading"] = {
16378,
},
["Greater Invisibility"] = {
203613,
},
["Frost Blast"] = {
16407,
18092,
18204,
18398,
19260,
20869,
144254,
304640,
308690,
},
["Spawn Challenge to Urok"] = {
16447,
},
["Smolderweb Hatchling"] = {
16450,
},
["Searing Blast"] = {
16454,
},
["Gift of Stone"] = {
16470,
309411,
470645,
},
["Immature Venom Sac"] = {
16537,
},
["Bonespike"] = {
16550,
},
["Felstriker"] = {
265083,
},
["Flame Wrath"] = {
248175,
470641,
},
["Noggenfogger Elixir"] = {
16589,
},
["Shahram"] = {
345875,
},
["Demonfork"] = {
16603,
},
["Demon Forged Breastplate"] = {
16611,
16667,
},
["Displacing Temporal Rift"] = {
16613,
},
["Lightning Strike"] = {
23686,
107995,
109722,
109725,
193883,
},
["Add Lightning Dam - Weap 03"] = {
16615,
},
["Lionheart"] = {
34513,
144232,
},
["Proc Self Invulnerability"] = {
16620,
},
["Enhance Blunt Weapon V"] = {
16622,
},
["Thorium Shield Spike"] = {
16623,
16651,
},
["Capture Felhound Spirit"] = {
16627,
},
["Capture Infernal Spirit"] = {
16628,
},
["Attuned Dampener"] = {
16629,
},
["Thorium Armor"] = {
16642,
},
["Thorium Belt"] = {
16643,
},
["Thorium Bracers"] = {
16644,
},
["Radiant Belt"] = {
16645,
},
["Imperial Plate Shoulders"] = {
16646,
},
["Imperial Plate Belt"] = {
16647,
},
["Radiant Breastplate"] = {
16648,
},
["Imperial Plate Bracers"] = {
16649,
},
["Wildthorn Mail"] = {
16650,
},
["Thorium Boots"] = {
16652,
},
["Thorium Helm"] = {
16653,
},
["Radiant Gloves"] = {
16654,
},
["Fiery Plate Gauntlets"] = {
16655,
},
["Radiant Boots"] = {
16656,
},
["Imperial Plate Boots"] = {
16657,
},
["Imperial Plate Helm"] = {
16658,
},
["Radiant Circlet"] = {
16659,
},
["Dawnbringer Shoulders"] = {
16660,
},
["Storm Gauntlets"] = {
16661,
},
["Thorium Leggings"] = {
16662,
},
["Imperial Plate Chest"] = {
16663,
},
["Runic Plate Shoulders"] = {
16664,
},
["Runic Plate Boots"] = {
16665,
},
["Demonic Rune"] = {
16666,
},
["Launch"] = {
351306,
},
["Whitesoul Helm"] = {
16724,
},
["Radiant Leggings"] = {
16725,
},
["Runic Plate Helm"] = {
16726,
},
["Helm of the Great Chief"] = {
16728,
},
["Lionheart Helm"] = {
16729,
},
["Imperial Plate Leggings"] = {
16730,
},
["Runic Breastplate"] = {
16731,
},
["Runic Plate Leggings"] = {
16732,
},
["Orb of Deception"] = {
16739,
},
["Stronghold Gauntlets"] = {
16741,
},
["Enchanted Thorium Helm"] = {
16742,
},
["Enchanted Thorium Leggings"] = {
16744,
},
["Enchanted Thorium Breastplate"] = {
16745,
},
["Invulnerable Mail"] = {
16746,
},
["Combining Charms"] = {
16781,
},
["Summon Shy-Rotam"] = {
16796,
},
["Flash Freeze"] = {
288164,
},
["Blaze"] = {
16898,
266949,
},
["Hurricane"] = {
74223,
89086,
},
["Strength of the Champion"] = {
16916,
144239,
},
["Armor Shatter"] = {
16928,
},
["Ancestor's Vengeance"] = {
144243,
},
["Thorium Greatsword"] = {
16960,
},
["Bleakwood Hew"] = {
16965,
},
["Inlaid Thorium Hammer"] = {
16967,
},
["Ornate Thorium Handaxe"] = {
16969,
},
["Dawn's Edge"] = {
16970,
},
["Huge Thorium Battleaxe"] = {
16971,
},
["Enchanted Battlehammer"] = {
16973,
},
["Blazing Rapier"] = {
16978,
},
["Wild Charge"] = {
441560,
441561,
},
["Rune Edge"] = {
16980,
},
["Orb of Fire"] = {
16982,
},
["Serenity"] = {
16983,
},
["Volcanic Hammer"] = {
16984,
},
["Blood Talon"] = {
16986,
},
["Darkspear"] = {
16987,
},
["Hammer of the Titans"] = {
16988,
},
["Planting Banner"] = {
16989,
},
["Arcanite Champion"] = {
16990,
},
["Annihilator"] = {
16991,
},
["Frostguard"] = {
16992,
},
["Masterwork Stormhammer"] = {
16993,
},
["Arcanite Reaper"] = {
16994,
},
["Heartseeker"] = {
16995,
},
["Incendia Powder"] = {
16996,
},
["Destroy Tent"] = {
17015,
},
["Placing Beacon Torch"] = {
17016,
},
["Winterfall Firewater"] = {
17038,
},
["Alexi's Gambit"] = {
17045,
},
["Increase Reputation"] = {
17047,
24226,
},
["Soul Claim"] = {
17048,
},
["Create Pamela's Doll"] = {
17133,
},
["Brain Hacker"] = {
17148,
},
["Arcane Might"] = {
32980,
},
["Destiny"] = {
17152,
},
["The Green Tower"] = {
18097,
},
["Sprinkling Purified Water"] = {
17155,
},
["Taking Moonwell Sample"] = {
17161,
},
["Release Umi's Yeti"] = {
17166,
},
["Shadow Shot"] = {
29632,
},
["Panther Cage Key"] = {
17176,
},
["Boon of Life"] = {
17179,
},
["Transmute: Arcanite"] = {
17187,
},
["Seeping Willow"] = {
265408,
},
["Winterspring Frostsaber"] = {
17229,
449133,
},
["Mark of the Dragon Lord"] = {
17252,
},
["Test Fetid Skull"] = {
17271,
},
["Heart of the Scale"] = {
17275,
},
["Smokey's Lighter"] = {
17283,
},
["Stratholme Holy Water"] = {
17291,
},
["Knockout"] = {
149813,
},
["Undead Slayer"] = {
17319,
},
["Fang of the Crystal Spider"] = {
17331,
},
["Argent Dawn"] = {
17350,
},
["Argent Avenger"] = {
265167,
},
["Egan's Blaster"] = {
17368,
},
["Domination"] = {
359526,
359593,
},
["Circle of Flame"] = {
17447,
470626,
},
["Testament of Hope"] = {
17448,
},
["Unpainted Mechanostrider"] = {
17454,
},
["Purple Mechanostrider"] = {
17455,
},
["Red and Blue Mechanostrider"] = {
17456,
},
["Fluorescent Green Mechanostrider"] = {
17458,
},
["Icy Blue Mechanostrider Mod A"] = {
17459,
},
["Frost Ram"] = {
17460,
},
["Red Skeletal Horse"] = {
17462,
},
["Blue Skeletal Horse"] = {
17463,
},
["Brown Skeletal Horse"] = {
17464,
},
["Green Skeletal Warhorse"] = {
17465,
},
["Unholy Aura"] = {
17625,
},
["Pet Fish"] = {
17468,
},
["Pet Stone"] = {
17469,
},
["Raise Dead"] = {
372826,
},
["Find Relic Fragment"] = {
17474,
},
["Rivendare's Deathcharger"] = {
17481,
},
["Retribution"] = {
17495,
},
["Malown's Slam"] = {
364917,
472303,
},
["Soul Breaker"] = {
472174,
},
["Mighty Rage Potion"] = {
17552,
},
["Mighty Rage"] = {
17528,
},
["Elixir of the Sages"] = {
17535,
17555,
},
["Awaken Kerlonian"] = {
17536,
},
["Elixir of Brute Force"] = {
17537,
17557,
},
["Elixir of the Mongoose"] = {
17538,
17571,
},
["Greater Arcane Elixir"] = {
17539,
17573,
},
["Greater Stoneshield"] = {
17540,
},
["Arcane Protection"] = {
17549,
28536,
53910,
},
["Purification"] = {
17550,
},
["Superior Mana Potion"] = {
17553,
},
["Elixir of Superior Defense"] = {
17554,
},
["Major Healing Potion"] = {
17556,
},
["Transmute: Air to Fire"] = {
17559,
},
["Transmute: Fire to Earth"] = {
17560,
},
["Transmute: Earth to Water"] = {
17561,
},
["Transmute: Water to Air"] = {
17562,
},
["Transmute: Undeath to Water"] = {
17563,
},
["Transmute: Water to Undeath"] = {
17564,
},
["Transmute: Life to Earth"] = {
17565,
},
["Transmute: Earth to Life"] = {
17566,
},
["Summon Blood Parrot"] = {
17567,
},
["Greater Stoneshield Potion"] = {
17570,
},
["Purification Potion"] = {
17572,
},
["Greater Fire Protection Potion"] = {
17574,
},
["Greater Frost Protection Potion"] = {
17575,
},
["Greater Nature Protection Potion"] = {
17576,
},
["Greater Arcane Protection Potion"] = {
17577,
},
["Greater Shadow Protection Potion"] = {
17578,
},
["Greater Holy Protection Potion"] = {
17579,
},
["Major Mana Potion"] = {
17580,
},
["Alchemist Stone"] = {
17619,
17632,
},
["Visions of the Past"] = {
17623,
1257698,
},
["Petrification"] = {
17624,
240888,
},
["Flask of the Titans"] = {
17626,
17635,
},
["Distilled Wisdom"] = {
17627,
},
["Supreme Power"] = {
17628,
},
["Potion of Petrification"] = {
17634,
},
["Flask of Distilled Wisdom"] = {
17636,
},
["Flask of Supreme Power"] = {
17637,
},
["Wail of the Banshee"] = {
17639,
},
["Ramstein's Lightning Bolts"] = {
17668,
},
["Argent Dawn Commission"] = {
17670,
},
["Time Out"] = {
96104,
},
["Panda Cub"] = {
17707,
},
["Mini Diablo"] = {
17708,
},
["Zergling"] = {
17709,
},
["Lifestone Healing"] = {
17712,
},
["Stealth 5"] = {
17746,
},
["Sharp Dresser"] = {
17816,
},
["Scarlet Illusion"] = {
19690,
},
["Enriched Manna Biscuit"] = {
18071,
},
["Undead Slayer 30"] = {
18074,
},
["Undead Slayer 45"] = {
18098,
},
["Blessed Sunfruit"] = {
18124,
},
["Blessed Sunfruit Juice"] = {
18140,
},
["Kodo Kombobulator"] = {
18153,
},
["Undead Slayer 66"] = {
18198,
},
["Beast Slaying 60"] = {
18207,
},
["Spotted Yellowtail"] = {
18238,
},
["Cooked Glossy Mightfish"] = {
18239,
},
["Grilled Squid"] = {
18240,
},
["Filet of Redgill"] = {
18241,
},
["Hot Smoked Bass"] = {
18242,
},
["Nightfin Soup"] = {
18243,
},
["Poached Sunscale Salmon"] = {
18244,
},
["Lobster Stew"] = {
18245,
},
["Mightfish Steak"] = {
18246,
},
["Baked Salmon"] = {
18247,
},
["Artisan Cook"] = {
19887,
},
["Headmaster's Charge"] = {
18264,
},
["Call Bone Gryphon"] = {
18277,
},
["Death by Peasant"] = {
18307,
18308,
93742,
},
["Haunted"] = {
53768,
170950,
},
["Riding Kodo"] = {
18363,
},
["Cloak of Fire"] = {
18364,
18422,
},
["Heal Pet"] = {
18386,
},
["Quick Fade"] = {
18388,
},
["Frostweave Tunic"] = {
18403,
},
["Frostweave Robe"] = {
18404,
},
["Runecloth Bag"] = {
18405,
},
["Runecloth Tunic"] = {
18407,
},
["Cindercloth Vest"] = {
18408,
},
["Frostweave Gloves"] = {
18411,
},
["Cindercloth Gloves"] = {
18412,
},
["Cindercloth Cloak"] = {
18418,
},
["Felcloth Pants"] = {
18419,
},
["Runecloth Boots"] = {
18423,
},
["Frostweave Pants"] = {
18424,
},
["Cindercloth Pants"] = {
18434,
},
["Robe of Winter Night"] = {
18436,
},
["Felcloth Boots"] = {
18437,
},
["Brightcloth Pants"] = {
18439,
},
["Mooncloth Leggings"] = {
18440,
},
["Felcloth Hood"] = {
18442,
},
["Mooncloth Bag"] = {
18445,
},
["Mooncloth Vest"] = {
18447,
},
["Mooncloth Shoulders"] = {
18448,
},
["Felcloth Robe"] = {
18451,
},
["Mooncloth Circlet"] = {
18452,
},
["Felcloth Shoulders"] = {
18453,
},
["Gloves of Spell Mastery"] = {
18454,
},
["Bottomless Bag"] = {
18455,
},
["Truefaith Vestments"] = {
18456,
},
["Robe of the Archmage"] = {
18457,
},
["Robe of the Void"] = {
18458,
},
["Demon Pick"] = {
18559,
},
["Mooncloth"] = {
18560,
},
["Weakening Disease"] = {
18633,
},
["Siphon Health"] = {
18652,
},
["Forging"] = {
18711,
},
["Hand of Iruxos"] = {
18762,
},
["Heaven's Blessing"] = {
18787,
},
["Focus"] = {
90900,
},
["Insight"] = {
18820,
},
["Savior's Sacrifice"] = {
18826,
},
["Conjure Lily Root"] = {
18831,
},
["Lily Root"] = {
18832,
},
["Create Nimboya's Laden Pike"] = {
18887,
},
["The Lion Horn of Stormwind"] = {
20847,
},
["Restore Life"] = {
18956,
18957,
},
["Summon Lunaclaw"] = {
18974,
19138,
},
["Create Relic Bundle"] = {
18987,
},
["Gray Kodo"] = {
18989,
},
["Brown Kodo"] = {
18990,
},
["Green Kodo"] = {
18991,
},
["Teal Kodo"] = {
18992,
},
["Create Coagulated Rot"] = {
19029,
},
["Heavy Scorpid Bracers"] = {
19048,
},
["Wicked Leather Gauntlets"] = {
19049,
},
["Green Dragonscale Breastplate"] = {
19050,
},
["Heavy Scorpid Vest"] = {
19051,
},
["Wicked Leather Bracers"] = {
19052,
},
["Chimeric Gloves"] = {
19053,
},
["Red Dragonscale Breastplate"] = {
19054,
},
["Runic Leather Gauntlets"] = {
19055,
},
["Volcanic Leggings"] = {
19059,
},
["Green Dragonscale Leggings"] = {
19060,
},
["Living Shoulders"] = {
19061,
},
["Ironfeather Shoulders"] = {
19062,
},
["Chimeric Boots"] = {
19063,
},
["Heavy Scorpid Gauntlets"] = {
19064,
},
["Runic Leather Bracers"] = {
19065,
},
["Frostsaber Boots"] = {
19066,
},
["Stormshroud Pants"] = {
19067,
},
["Warbear Harness"] = {
19068,
},
["Plant Magic Beans"] = {
19069,
},
["Heavy Scorpid Belt"] = {
19070,
},
["Wicked Leather Headband"] = {
19071,
},
["Runic Leather Belt"] = {
19072,
},
["Chimeric Leggings"] = {
19073,
},
["Frostsaber Leggings"] = {
19074,
},
["Heavy Scorpid Leggings"] = {
19075,
},
["Volcanic Breastplate"] = {
19076,
},
["Blue Dragonscale Breastplate"] = {
19077,
},
["Living Leggings"] = {
19078,
},
["Stormshroud Armor"] = {
19079,
},
["Warbear Woolies"] = {
19080,
},
["Chimeric Vest"] = {
19081,
},
["Runic Leather Headband"] = {
19082,
},
["Wicked Leather Pants"] = {
19083,
},
["Devilsaur Gauntlets"] = {
19084,
},
["Black Dragonscale Breastplate"] = {
19085,
},
["Ironfeather Breastplate"] = {
19086,
},
["Frostsaber Gloves"] = {
19087,
},
["Heavy Scorpid Helm"] = {
19088,
},
["Blue Dragonscale Shoulders"] = {
19089,
},
["Stormshroud Shoulders"] = {
19090,
},
["Runic Leather Pants"] = {
19091,
},
["Wicked Leather Belt"] = {
19092,
},
["Onyxia Scale Cloak"] = {
19093,
22683,
},
["Black Dragonscale Shoulders"] = {
19094,
},
["Living Breastplate"] = {
19095,
},
["Devilsaur Leggings"] = {
19097,
},
["Wicked Leather Armor"] = {
19098,
},
["Heavy Scorpid Shoulders"] = {
19100,
},
["Volcanic Shoulders"] = {
19101,
},
["Runic Leather Armor"] = {
19102,
},
["Runic Leather Shoulders"] = {
19103,
},
["Frostsaber Tunic"] = {
19104,
},
["Onyxia Scale Breastplate"] = {
19106,
},
["Black Dragonscale Leggings"] = {
19107,
},
["Precision"] = {
44488,
74232,
74236,
},
["Tea with Sugar"] = {
19199,
},
["Placing Smokey's Explosives"] = {
19250,
},
["Surefooted"] = {
27954,
},
["Summon Mechanical Yeti"] = {
19363,
},
["Beast Slaying 33"] = {
19380,
},
["Gem of the Serpent"] = {
19470,
},
["Apply Salve"] = {
19512,
62644,
220415,
},
["Tame Ice Claw Bear"] = {
19548,
},
["Draw Water Sample"] = {
19564,
19565,
},
["Place Ghost Magnet"] = {
19588,
},
["Boar's Speed"] = {
34008,
},
["Mana Rejuvenation"] = {
19634,
},
["Prismstone"] = {
19638,
},
["Silver Skeleton Key"] = {
19646,
},
["Golden Skeleton Key"] = {
19649,
},
["Truesilver Skeleton Key"] = {
19651,
},
["Arcanite Skeleton Key"] = {
20709,
},
["Tame Large Crag Boar"] = {
19674,
},
["Tame Snow Leopard"] = {
19687,
},
["Tame Adult Plainstrider"] = {
19688,
},
["Tame Prairie Stalker"] = {
19689,
},
["Tame Swoop"] = {
19692,
},
["Tame Dire Mottled Boar"] = {
19694,
},
["Tame Surf Crawler"] = {
19696,
},
["Tame Armored Scorpid"] = {
19697,
},
["Tame Webwood Lurker"] = {
19693,
},
["Tame Nightsaber Stalker"] = {
19699,
},
["Tame Strigid Screecher"] = {
19700,
},
["Beast Slaying 18"] = {
19691,
144340,
},
["Inferno"] = {
165988,
},
["Well Fed"] = {
134094,
165802,
168349,
174062,
174077,
174078,
174079,
174080,
267948,
267949,
267950,
267951,
308629,
327707,
327714,
327860,
327877,
340111,
},
["Use Bauble"] = {
19719,
},
["Combine Pendants"] = {
19720,
},
["Frightalon"] = {
19755,
},
["Thorium Grenade"] = {
19769,
19790,
},
["Lifelike Toad"] = {
19772,
},
["Inspire"] = {
325942,
},
["Dark Iron Bomb"] = {
19784,
19799,
},
["Thorium Widget"] = {
19791,
},
["Thorium Rifle"] = {
19792,
},
["Lifelike Mechanical Toad"] = {
19793,
},
["Spellpower Goggles Xtreme Plus"] = {
19794,
},
["Thorium Tube"] = {
19795,
},
["Dark Iron Rifle"] = {
19796,
},
["Tranquilizing Shot"] = {
19801,
},
["Arcanite Dragonling"] = {
19804,
19830,
},
["Masterwork Target Dummy"] = {
19805,
19814,
},
["Delicate Arcanite Converter"] = {
19815,
},
["Voice Amplification Modulator"] = {
19819,
},
["Arcane Bomb"] = {
19821,
19831,
},
["Play Dead"] = {
209997,
},
["Master Engineer's Goggles"] = {
19825,
},
["Flawless Arcanite Rifle"] = {
19833,
},
["Expert Cook"] = {
19886,
},
["Illusion: Black Dragonkin"] = {
19937,
},
["Awaken Peon"] = {
19938,
268033,
},
["Superior Strength"] = {
20010,
},
["Superior Stamina"] = {
20011,
104397,
},
["Superior Intellect"] = {
74235,
104403,
},
["Greater Stats"] = {
20025,
44616,
},
["Superior Agility"] = {
25080,
44500,
44589,
},
["Major Health"] = {
20026,
},
["Major Mana"] = {
20028,
},
["Superior Versatility"] = {
20009,
},
["Superior Defense"] = {
20015,
},
["Vitality"] = {
20016,
20885,
21593,
21595,
21596,
21599,
27948,
},
["Icy Chill"] = {
20029,
},
["Superior Impact"] = {
20030,
},
["Superior Striking"] = {
20031,
},
["Lifestealing"] = {
20032,
},
["Unholy Weapon"] = {
20033,
},
["Crusader"] = {
20034,
},
["Major Versatility"] = {
20035,
33990,
44593,
},
["Major Intellect"] = {
20036,
27968,
34001,
104445,
},
["Greater Eternal Essence"] = {
20039,
},
["Lesser Eternal Essence"] = {
20040,
},
["Lord-Commander's Nullifier"] = {
20211,
},
["Enchanted Gaea Seed"] = {
20269,
},
["Capturing Termites"] = {
20274,
},
["Bury Samuel's Remains"] = {
20364,
},
["Enchanted Resonite Crystal"] = {
20513,
},
["Bind Chapter 1"] = {
20529,
},
["Bind Chapter 2"] = {
20530,
},
["Bind Chapter 3"] = {
20531,
},
["Endurance"] = {
428914,
},
["Nature Resistance"] = {
243815,
},
["Regeneration"] = {
38325,
},
["Blood Fury"] = {
24571,
},
["Shadow Resistance"] = {
302356,
},
["Windreaper"] = {
265236,
},
["Ragged John's Neverending Cup"] = {
20587,
},
["Undermine Clam Chowder"] = {
20626,
},
["Furbolg Medicine Pouch"] = {
20631,
},
["Searing Arrow"] = {
29624,
},
["Summon Banner"] = {
20737,
},
["Triage"] = {
20804,
},
["Vampiric Aura"] = {
225130,
334547,
443855,
445046,
},
["Collect Dire Water"] = {
20814,
},
["Flarecore Mantle"] = {
20848,
},
["Flarecore Gloves"] = {
20849,
},
["Corehound Boots"] = {
20853,
},
["Molten Helm"] = {
20854,
},
["Black Dragonscale Boots"] = {
20855,
},
["Fiery Chain Girdle"] = {
20872,
},
["Fiery Chain Shoulders"] = {
20873,
},
["Dark Iron Bracers"] = {
20874,
},
["Rumsey Rum"] = {
20875,
},
["Dark Iron Leggings"] = {
20876,
},
["Thorns Dmg +1"] = {
20888,
},
["Dark Iron Reaver"] = {
20890,
},
["Dark Iron Destroyer"] = {
20897,
},
["Mithril Head Trout"] = {
20916,
},
["Anuniaq's Net"] = {
21014,
},
["Melodious Rapture"] = {
21050,
},
["Echo of Archimonde"] = {
21079,
},
["Chill"] = {
428644,
},
["Gingerbread Cookie"] = {
21143,
},
["Winter Veil Eggnog"] = {
21144,
},
["Egg Nog"] = {
21149,
},
["Gutgore Ripper"] = {
21151,
69180,
69181,
},
["Earthshaker"] = {
21152,
},
["Bonereaver's Edge"] = {
21153,
},
["Eye of Sulfuras"] = {
21160,
},
["Sulfuron Hammer"] = {
21161,
265240,
},
["Snowball"] = {
21343,
25677,
},
["Ryson's Eye in the Sky"] = {
21171,
21425,
},
["Summon Thunderstrike"] = {
21180,
},
["Summon Shadowstrike"] = {
21181,
},
["Spinal Reaper"] = {
21185,
},
["Aspect of Neptulon"] = {
21332,
},
["Planting Guse's Beacon"] = {
21355,
},
["Aqual Quintessence - Dowse Molten Core Rune"] = {
21358,
},
["Planting Jeztor's Beacon"] = {
21370,
},
["Planting Mulverick's Beacon"] = {
21371,
},
["Syndicate Tracker (MURP) DND"] = {
21391,
},
["Healing Draught"] = {
21393,
21394,
},
["Planting Ryson's Beacon"] = {
21537,
21538,
},
["Create Shredder"] = {
21544,
21565,
},
["Spore Cloud"] = {
32642,
},
["Planting Ichman's Beacon"] = {
21728,
},
["Planting Slidore's Beacon"] = {
21729,
},
["Planting Vipore's Beacon"] = {
21730,
},
["Frostwolf Muzzle"] = {
21794,
},
["Landslide"] = {
74246,
214396,
},
["Snowman"] = {
21848,
},
["Challenge Flag"] = {
21855,
},
["Alterac Ram Collar"] = {
21866,
},
["Cheaper Druid Shapeshifting"] = {
38314,
},
["Collect Orange Crystal Liquid"] = {
21884,
},
["Heal Vylestem Vine"] = {
21885,
},
["Meditation"] = {
343141,
},
["Edge of Winter"] = {
21913,
},
["Frost Power"] = {
21920,
25074,
},
["Elixir of Frost Power"] = {
21923,
},
["Winter's Might"] = {
21931,
},
["Snowmaster 9000"] = {
21935,
21940,
},
["Reindeer"] = {
25675,
},
["Gloves of the Greatfather"] = {
21943,
},
["Green Holiday Shirt"] = {
21945,
},
["Recite Words of Celebras"] = {
21950,
},
["Dispel Poison"] = {
21954,
},
["Razorlash Root"] = {
21955,
},
["Physical Protection"] = {
21956,
},
["Create Amulet of Union"] = {
21957,
},
["Manifest Spirit"] = {
21960,
},
["Mark of the Chosen"] = {
21969,
},
["Thunderfury"] = {
21992,
},
["Tender Wolf Steak"] = {
22480,
},
["Fill Amethyst Phial"] = {
22562,
},
["Recall"] = {
196079,
196080,
262100,
},
["Summon Ar'lia"] = {
22567,
},
["Glowy (Black)"] = {
22578,
},
["Flame Mantle of the Dawn"] = {
22593,
},
["Frost Mantle of the Dawn"] = {
22594,
},
["Shadow Mantle of the Dawn"] = {
22596,
},
["Nature Mantle of the Dawn"] = {
22597,
},
["Arcane Mantle of the Dawn"] = {
22598,
},
["Chromatic Mantle of the Dawn"] = {
22599,
},
["Force Reactive Disk"] = {
22618,
22620,
22797,
},
["Eskhandar's Rake"] = {
22639,
244041,
},
["Eskhandar's Rage"] = {
22640,
},
["Field Repair Bot 74A"] = {
22700,
22704,
},
["Shadowskin Gloves"] = {
22711,
},
["Black War Steed"] = {
22717,
},
["Black War Kodo"] = {
22718,
},
["Black Battlestrider"] = {
22719,
},
["Black War Ram"] = {
22720,
},
["Black War Raptor"] = {
22721,
},
["Red Skeletal Warhorse"] = {
22722,
},
["Black War Tiger"] = {
22723,
},
["Black War Wolf"] = {
22724,
},
["Core Armor Kit"] = {
22725,
22727,
},
["Major Rejuvenation Potion"] = {
22732,
},
["Gordok Ogre Suit"] = {
22736,
},
["Disarm Duration Reduction"] = {
43588,
},
["Spellpower"] = {
22749,
27917,
62959,
},
["Healing Power"] = {
22750,
23802,
25079,
28491,
36347,
},
["Fury of the Frostwolf"] = {
175618,
},
["Elemental Sharpening Stone"] = {
22756,
22757,
},
["Flarecore Wraps"] = {
22759,
},
["Runn Tum Tuber Surprise"] = {
22761,
},
["Hamstring Rage Reduction"] = {
22778,
},
["Biznicks 247x128 Accurascope"] = {
22779,
22793,
},
["Gordok Green Grog"] = {
22789,
},
["Kreeg's Stout Beatdown"] = {
22790,
},
["Plant Thornling"] = {
22792,
},
["Core Marksman Rifle"] = {
22795,
},
["Ghost Wolf Speed"] = {
22801,
},
["Greater Water Breathing"] = {
22807,
175844,
},
["Starshards"] = {
184876,
},
["Arcanum of Rapidity"] = {
22840,
},
["Arcanum of Focus"] = {
22844,
},
["Arcanum of Protection"] = {
22846,
},
["Increase Spell Dam Undead 35"] = {
22849,
},
["Increased Hunter Pet Damage"] = {
22854,
},
["Increased Imp Firebolt Damage"] = {
22855,
},
["Retaliation"] = {
52423,
},
["Belt of the Archmage"] = {
22866,
},
["Felcloth Gloves"] = {
22867,
},
["Inferno Gloves"] = {
22868,
},
["Mooncloth Gloves"] = {
22869,
},
["Cloak of Warding"] = {
22870,
},
["Undo Crowd Control Rogue"] = {
22891,
},
["Mooncloth Robe"] = {
22902,
},
["Plunging Blade into Onyxia"] = {
22906,
},
["Girdle of Insight"] = {
22921,
},
["Mongoose Boots"] = {
22922,
},
["Swift Flight Bracers"] = {
22923,
},
["Chromatic Cloak"] = {
22926,
},
["Hide of the Wild"] = {
22927,
},
["Shifting Cloak"] = {
22928,
},
["Seal Felvine Shard"] = {
22949,
},
["Smelt Enchanted Elementium"] = {
22967,
},
["Illidan's Fury"] = {
22988,
},
["The Breaking"] = {
22989,
},
["The Forming"] = {
22990,
},
["Battle Standard"] = {
23034,
23035,
23538,
23539,
170479,
170482,
},
["Gnomish Alarm-o-Bot"] = {
23096,
},
["Summon Gnomish Alarm-o-Bot"] = {
23004,
},
["Powerful Seaforium Charge"] = {
23008,
23080,
},
["Summon Orphan"] = {
23012,
23013,
282839,
283612,
1228497,
1230155,
1230183,
1230185,
},
["Crystal Prison"] = {
23015,
},
["Mana Shield Absorb Increase"] = {
23037,
144318,
144319,
},
["Call Anathema"] = {
23041,
},
["Call Benediction"] = {
23042,
},
["Mind Blast Cast Pushback Reduction"] = {
23043,
},
["Psychic Scream Duration Increase"] = {
23044,
},
["Searing Pain Cast Pushback Reduction"] = {
23046,
},
["Sprint Duration Increase"] = {
23049,
},
["Igniting Kroshius"] = {
23054,
},
["Fix Ritual Bell (DND)"] = {
23058,
},
["Fix Ritual Node"] = {
23061,
},
["Fix Ritual Candle (DND)"] = {
23062,
},
["Dense Dynamite"] = {
23063,
},
["Throw Rock"] = {
23065,
409277,
462168,
},
["EZ-Thro Dynamite II"] = {
23069,
},
["Truesilver Transformer"] = {
23071,
},
["Gyrofreeze Ice Reflector"] = {
23077,
},
["Goblin Jumper Cables XL"] = {
23078,
},
["Major Recombobulator"] = {
23079,
},
["Hyper-Radiant Flame Reflector"] = {
23081,
},
["Ultra-Flash Shadow Reflector"] = {
23082,
},
["Fire Reflector"] = {
23097,
},
["Eye of Divinity"] = {
23101,
},
["World Enlarger"] = {
23126,
23129,
},
["Death's Door"] = {
48810,
},
["Frost Reflector"] = {
23131,
},
["Shadow Reflector"] = {
23132,
172691,
},
["Goblin Bomb"] = {
23134,
},
["Heavy Leather Ball"] = {
23135,
23190,
},
["Release J'eevee"] = {
23136,
},
["Balance of Light and Shadow"] = {
23151,
},
["Summon Xorothian Dreadsteed"] = {
23152,
},
["Arcane Shot Focus Reduction"] = {
23157,
},
["Taint of Shadow"] = {
23179,
},
["Release Imp"] = {
23180,
213451,
},
["Forming Rhok'delar"] = {
23192,
},
["Place Scryer"] = {
23204,
},
["Exorcise Spirits"] = {
23208,
},
["Swift Mistsaber"] = {
23219,
},
["Swift Dawnsaber"] = {
23220,
},
["Swift Frostsaber"] = {
23221,
},
["Swift Yellow Mechanostrider"] = {
23222,
},
["Swift White Mechanostrider"] = {
23223,
},
["Swift Green Mechanostrider"] = {
23225,
},
["Swift Palomino"] = {
23227,
},
["Swift White Steed"] = {
23228,
},
["Swift Brown Steed"] = {
23229,
},
["Benediction"] = {
23236,
},
["Swift Brown Ram"] = {
23238,
},
["Swift Gray Ram"] = {
23239,
},
["Swift White Ram"] = {
23240,
},
["Swift Blue Raptor"] = {
23241,
},
["Swift Olive Raptor"] = {
23242,
},
["Swift Orange Raptor"] = {
23243,
},
["Purple Skeletal Warhorse"] = {
23246,
},
["Great White Kodo"] = {
23247,
},
["Great Gray Kodo"] = {
23248,
},
["Great Brown Kodo"] = {
23249,
},
["Swift Brown Wolf"] = {
23250,
},
["Swift Timber Wolf"] = {
23251,
},
["Swift Gray Wolf"] = {
23252,
},
["Redeeming the Soul"] = {
23254,
},
["Fiery Aura"] = {
23266,
},
["Ephemeral Power"] = {
23271,
},
["Seal of the Crusader Judgment Increase"] = {
23300,
144306,
144307,
144308,
144309,
144310,
144311,
},
["Ebon Blade Banner"] = {
23301,
},
["Swift Stormsaber"] = {
23338,
},
["Transmogrify!"] = {
23359,
},
["Barbaric Bracers"] = {
23399,
},
["Wild Magic"] = {
53909,
},
["Albino Snapjaw"] = {
23428,
},
["Loggerhead Snapjaw"] = {
23429,
},
["Olive Snapjaw"] = {
23430,
},
["Leatherback Snapjaw"] = {
23431,
},
["Hawksbill Snapjaw"] = {
23432,
},
["Everlook Transporter"] = {
23442,
},
["Gnomish Transporter"] = {
23453,
},
["Berserking"] = {
59621,
},
["Aura of Protection"] = {
23506,
},
["Snake Burst Firework"] = {
23507,
},
["Frostwolf Howler"] = {
23509,
},
["Stormpike Battle Charger"] = {
23510,
},
["Placing Message to the Wildhammer"] = {
23514,
},
["Tiny Red Dragon"] = {
23530,
},
["Tiny Green Dragon"] = {
23531,
},
["Warsong Gulch Enriched Ration"] = {
23540,
},
["Warsong Gulch Iron Ration"] = {
23541,
},
["Warsong Gulch Field Ration"] = {
23542,
},
["Subtlety"] = {
25084,
},
["Luffa"] = {
23595,
},
["Scatter Shot"] = {
191164,
},
["Reduce Threat"] = {
23604,
},
["Spell Vulnerability"] = {
23605,
},
["Heavy Timbermaw Belt"] = {
23628,
},
["Heavy Timbermaw Boots"] = {
23629,
},
["Girdle of the Dawn"] = {
23632,
},
["Gloves of the Dawn"] = {
23633,
},
["Dark Iron Helm"] = {
23636,
},
["Dark Iron Gauntlets"] = {
23637,
},
["Black Amnesty"] = {
23638,
},
["Blackfury"] = {
23639,
},
["Hourglass Sand"] = {
23645,
},
["Ebon Hand"] = {
23650,
265270,
},
["Blackguard"] = {
23652,
},
["Nightfall"] = {
23653,
213782,
},
["Wisdom of the Timbermaw"] = {
23662,
},
["Mantle of the Timbermaw"] = {
23663,
},
["Argent Boots"] = {
23664,
},
["Argent Shoulders"] = {
23665,
},
["Flarecore Robe"] = {
23666,
},
["Flarecore Leggings"] = {
23667,
},
["Beasts Deck"] = {
23677,
},
["Warlord Deck"] = {
23678,
},
["Elementals Deck"] = {
23679,
},
["Portals Deck"] = {
23680,
},
["Heroism"] = {
23689,
32955,
39200,
},
["Twisting Nether"] = {
23701,
},
["Aura of the Blue Dragon"] = {
23688,
},
["Alterac Manna Biscuit"] = {
23692,
},
["Alterac Spring Water"] = {
23698,
},
["Might of the Timbermaw"] = {
23703,
},
["Timbermaw Brawlers"] = {
23704,
},
["Dawn Treaders"] = {
23705,
},
["Golden Mantle of the Dawn"] = {
23706,
},
["Lava Belt"] = {
23707,
},
["Chromatic Gauntlets"] = {
23708,
},
["Corehound Belt"] = {
23709,
},
["Molten Belt"] = {
23710,
},
["Untamed Fury"] = {
23719,
},
["Blessing of the Black Book"] = {
23720,
},
["Arcane Infused"] = {
23721,
},
["Mind Quickening"] = {
23723,
},
["Metamorphosis Rune"] = {
23724,
},
["Gift of Life"] = {
23725,
339643,
378283,
},
["Venomous Totem"] = {
23726,
},
["Blinding Light"] = {
23733,
},
["Nature Aligned"] = {
23734,
},
["Aegis of Preservation"] = {
23780,
},
["Powerful Anti-Venom"] = {
23786,
23787,
},
["Argent Versatility"] = {
23801,
},
["Mighty Versatility"] = {
23803,
53764,
104393,
},
["Mighty Intellect"] = {
23804,
60344,
96262,
},
["Jubling"] = {
23811,
},
["Hatch Egg"] = {
23851,
},
["Jubling Cooldown"] = {
23853,
},
["Bloodthirst"] = {
183846,
},
["Seal of the Dawn"] = {
23930,
},
["Throw Liquid Fire"] = {
260728,
},
["Ancient Power"] = {
35733,
},
["Item - Minor Run Speed"] = {
23990,
},
["Damage Absorb"] = {
23991,
25746,
25747,
25750,
},
["Bounty of the Harvest"] = {
24006,
},
["Bloodvine Vest"] = {
24091,
},
["Bloodvine Leggings"] = {
24092,
},
["Bloodvine Boots"] = {
24093,
},
["Primal Batskin Jerkin"] = {
24121,
},
["Primal Batskin Gloves"] = {
24122,
},
["Primal Batskin Bracers"] = {
24123,
},
["Blood Tiger Breastplate"] = {
24124,
},
["Blood Tiger Shoulders"] = {
24125,
},
["Bloodsoul Breastplate"] = {
24136,
},
["Bloodsoul Shoulders"] = {
24137,
},
["Bloodsoul Gauntlets"] = {
24138,
},
["Darksoul Breastplate"] = {
24139,
},
["Darksoul Leggings"] = {
24140,
},
["Darksoul Shoulders"] = {
24141,
},
["Presence of Might"] = {
24149,
},
["Syncretist's Sigil"] = {
24160,
},
["Death's Embrace"] = {
24161,
334728,
},
["Falcon's Call"] = {
24162,
},
["Vodouisant's Vigilant Embrace"] = {
24163,
},
["Presence of Sight"] = {
24164,
},
["Hoodoo Hex"] = {
24165,
},
["Prophetic Aura"] = {
24167,
},
["Animist's Caress"] = {
24168,
},
["Improved Hammer of Justice"] = {
24188,
},
["Improved Power Word: Shield"] = {
24191,
},
["Uther's Tribute"] = {
24194,
},
["Grom's Tribute"] = {
24195,
},
["Increase Spell Dam Undead 48"] = {
24197,
},
["Rune of the Dawn"] = {
24198,
},
["Decapitate"] = {
25669,
},
["Swift Razzashi Raptor"] = {
24242,
},
["String Together Heads"] = {
24245,
},
["Zulian Slice"] = {
24251,
},
["Swift Zulian Tiger"] = {
24252,
},
["Serpent's Hiss"] = {
24254,
},
["Jeklik's Crushing Blow"] = {
24257,
},
["Extinguish"] = {
24264,
68283,
},
["Mar'li's Brain Boost"] = {
24268,
},
["Punctured Voodoo Doll DRU DND"] = {
24279,
},
["Punctured Voodoo Doll HUN DND"] = {
24280,
},
["Punctured Voodoo Doll ROG DND"] = {
24281,
},
["Punctured Voodoo Doll MAG DND"] = {
24282,
},
["Punctured Voodoo Doll PRT DND"] = {
24284,
},
["Punctured Voodoo Doll PAL DND"] = {
24285,
},
["Punctured Voodoo Doll SHM DND"] = {
24288,
},
["Punctured Voodoo Doll WAR DND"] = {
24289,
},
["Punctured Voodoo Doll WLK DND"] = {
24290,
},
["Dragon Slaying 48"] = {
24291,
},
["Dragon Slaying 117"] = {
24292,
},
["+14 Fishing"] = {
24301,
174481,
},
["Eternium Fishing Line"] = {
24302,
},
["Guillotine"] = {
1291728,
},
["Blood Siphon"] = {
264108,
273516,
},
["Pagle's Point Cast - Create Mudskunk Lure"] = {
24325,
},
["Corrupted Blood"] = {
253927,
},
["Mojo"] = {
24346,
43918,
},
["Master Angler"] = {
24347,
},
["Fear Resistance 4"] = {
24351,
},
["Devilsaur Fury"] = {
24352,
},
["Primal Instinct"] = {
50708,
273987,
},
["Prayer Beads Blessing"] = {
24354,
},
["Bloodvine Goggles"] = {
24356,
},
["Bloodvine Lens"] = {
24357,
},
["Greater Dreamless Sleep"] = {
24360,
},
["Mighty Troll's Blood Elixir"] = {
24361,
24368,
},
["Mageblood Elixir"] = {
24363,
24365,
},
["Living Free Action"] = {
24364,
},
["Greater Dreamless Sleep Potion"] = {
24366,
},
["Living Action Potion"] = {
24367,
},
["Spirit of Zanza"] = {
24382,
},
["Swiftness of Zanza"] = {
24383,
},
["Essence Mango"] = {
24384,
},
["Brain Damage"] = {
24388,
35409,
308776,
},
["Chaos Fire"] = {
24389,
},
["Frosty Zap"] = {
24392,
},
["Dark Iron Boots"] = {
24399,
},
["Arathi Basin Field Ration"] = {
24409,
},
["Arathi Basin Iron Ration"] = {
24410,
},
["Arathi Basin Enriched Ration"] = {
24411,
},
["Sheen of Zanza"] = {
24417,
},
["Heavy Crocolisk Stew"] = {
24418,
},
["Zandalar Signet of Serenity"] = {
24420,
},
["Zandalar Signet of Mojo"] = {
24421,
},
["Zandalar Signet of Might"] = {
24422,
},
["Diamond Flask"] = {
24427,
},
["Improved Hamstring"] = {
24428,
},
["Improved Counterspell"] = {
24429,
},
["Improved Rain of Fire/Hellfire"] = {
24430,
},
["Improved Feign Death"] = {
24432,
},
["Improved Kick"] = {
24434,
},
["Brilliant Light"] = {
24498,
},
["Energized Shield"] = {
24499,
},
["Refocus"] = {
24531,
},
["Burst of Energy"] = {
24532,
},
["Nimble Healing Touch"] = {
24542,
},
["Massive Destruction"] = {
24543,
},
["Arcane Potency"] = {
24544,
},
["Rapid Healing"] = {
24546,
},
["Brittle Armor"] = {
24574,
},
["Pagle's Broken Reel"] = {
24610,
},
["Unstable Power"] = {
24658,
},
["Restless Strength"] = {
24661,
},
["Murky"] = {
24696,
},
["Dreamscale Breastplate"] = {
24703,
},
["Toss Stink Bomb"] = {
24706,
},
["Pirate Costume"] = {
24717,
},
["Ninja Costume"] = {
24718,
},
["Leper Gnome Costume"] = {
24719,
},
["Treat"] = {
354058,
},
["Random Costume"] = {
24720,
},
["Skeleton Costume"] = {
24724,
},
["Deputize Agent of Nozdormu"] = {
24726,
},
["Bat Costume"] = {
24733,
},
["Ghost Costume"] = {
24737,
},
["Wisp Costume"] = {
24741,
},
["Twilight Cultist Disguise"] = {
1242307,
},
["Draw Ancient Glyphs"] = {
24815,
95168,
},
["Holy Mightstone"] = {
24833,
},
["Spitfire Bracers"] = {
24846,
},
["Spitfire Gauntlets"] = {
24847,
},
["Spitfire Breastplate"] = {
24848,
},
["Sandstalker Bracers"] = {
24849,
},
["Sandstalker Gauntlets"] = {
24850,
},
["Sandstalker Breastplate"] = {
24851,
},
["Mana Spring Totem"] = {
24854,
},
["Sanctified Orb"] = {
24865,
},
["Create Crest of Beckoning: Fire"] = {
24874,
},
["Earthen Sigil"] = {
24884,
},
["Create Crest of Beckoning: Air"] = {
24885,
},
["Create Crest of Beckoning: Earth"] = {
24887,
},
["Create Crest of Beckoning: Water"] = {
24888,
},
["Create Signet of Beckoning: Fire"] = {
24889,
},
["Create Signet of Beckoning: Air"] = {
24890,
},
["Create Signet of Beckoning: Earth"] = {
24891,
},
["Create Signet of Beckoning: Water"] = {
24892,
},
["Create Scepter of Beckoning: Fire"] = {
24895,
},
["Create Scepter of Beckoning: Air"] = {
24896,
},
["Create Scepter of Beckoning: Earth"] = {
24897,
},
["Create Scepter of Beckoning: Water"] = {
24898,
},
["Runed Stygian Leggings"] = {
24901,
},
["Runed Stygian Belt"] = {
24902,
},
["Runed Stygian Boots"] = {
24903,
},
["Darkrune Gauntlets"] = {
24912,
},
["Darkrune Helm"] = {
24913,
},
["Darkrune Breastplate"] = {
24914,
},
["Hallow's End Candy"] = {
24930,
},
["Black Whelp Tunic"] = {
24940,
},
["Clean Up Stink Bomb"] = {
24973,
96030,
97187,
100052,
},
["Lurky"] = {
24988,
},
["Elemental Slayer"] = {
74211,
},
["Acid Blast"] = {
24993,
},
["Healing of the Ages"] = {
24998,
},
["Spirit Totem"] = {
79614,
},
["Murki"] = {
25018,
},
["Flamethrower"] = {
65308,
76420,
78141,
273279,
417740,
472625,
},
["Rumsey Rum Light"] = {
25037,
},
["Threat"] = {
25072,
},
["Minor Wizard Oil"] = {
25117,
25124,
},
["Minor Mana Oil"] = {
25118,
25125,
},
["Lesser Wizard Oil"] = {
25119,
25126,
},
["Lesser Mana Oil"] = {
25120,
25127,
},
["Wizard Oil"] = {
25121,
25128,
},
["Brilliant Wizard Oil"] = {
25122,
25129,
},
["Brilliant Mana Oil"] = {
25123,
25130,
},
["Transmute: Elemental Fire"] = {
25146,
},
["Disgusting Oozeling"] = {
25162,
},
["Amulet of the Moon"] = {
25207,
25339,
},
["Heavy Golden Necklace of Battle"] = {
25211,
25320,
},
["Wicked Moonstone Ring"] = {
25323,
},
["Firework"] = {
25465,
},
["Pendant of the Agate Shield"] = {
25606,
25610,
},
["Jade Pendant of Blasting"] = {
25607,
25618,
},
["Citrine Pendant of Golden Healing"] = {
25608,
25622,
},
["Heavy Iron Knuckles"] = {
25612,
},
["Silver Rose Pendant"] = {
25614,
},
["Blazing Citrine Ring"] = {
25617,
},
["The Jade Eye"] = {
25619,
},
["Dirge's Kickin' Chimaerok Chops"] = {
25659,
},
["Narain!"] = {
25688,
},
["Brain Food"] = {
25690,
25691,
25692,
25693,
42309,
},
["Smoked Sagefish"] = {
25704,
},
["Bind Draconic For Dummies"] = {
25719,
},
["Place Loot"] = {
25720,
},
["Rumsey Rum Dark"] = {
25722,
},
["Primal Energy"] = {
1225835,
},
["Mystical Disjunction"] = {
25767,
},
["Place Arcanite Buoy"] = {
25783,
},
["Demon Summoning Torch"] = {
25793,
},
["Rumsey Rum Black Label"] = {
25804,
},
["Dispel"] = {
441153,
},
["Firecrackers"] = {
25822,
},
["Spotlight"] = {
25823,
467730,
},
["Baby Shark"] = {
25849,
},
["Lightheaded"] = {
25851,
},
["Empty Festive Mug"] = {
25853,
},
["Black Qiraji Battle Tank"] = {
26656,
},
["Earthstrike"] = {
25891,
},
["Grace of Earth"] = {
25892,
},
["Weapon Damage"] = {
25901,
26596,
26598,
33488,
40723,
},
["Spell Blasting"] = {
25906,
},
["Blue Qiraji Battle Tank"] = {
25953,
},
["Sagefish Delight"] = {
25954,
},
["Graccu's Mince Meat Fruitcake"] = {
25990,
},
["Mistletoe"] = {
26004,
},
["Toast"] = {
26008,
},
["Tranquil Mechanical Yeti"] = {
26010,
26011,
},
["Vindication"] = {
441092,
441093,
},
["Pursuit of Justice"] = {
441564,
441565,
441566,
},
["Windblossom Berries"] = {
26030,
},
["Tiny Snowman"] = {
26045,
},
["Red Qiraji Battle Tank"] = {
26054,
},
["Yellow Qiraji Battle Tank"] = {
26055,
},
["Green Qiraji Battle Tank"] = {
26056,
},
["Defender of the Timbermaw"] = {
26066,
},
["Summon Mechanical Greench"] = {
26067,
},
["Holiday Cheer"] = {
26074,
},
["Soul Pouch"] = {
26085,
},
["Felcloth Bag"] = {
26086,
},
["Core Felcloth Bag"] = {
26087,
},
["Glimpse of Madness"] = {
26108,
},
["Stormwind Reputation"] = {
420226,
},
["Orgrimmar Reputation"] = {
420225,
},
["Obsidian Insight"] = {
26166,
},
["Chitinous Spikes"] = {
26168,
},
["Dim Sum"] = {
26263,
},
["Create Elune Stone"] = {
26265,
},
["Greater Firepower"] = {
26276,
},
["Elixir of Greater Firepower"] = {
26277,
},
["Stormshroud Gloves"] = {
26279,
},
["Small Red Rocket"] = {
26286,
26418,
},
["Small Blue Rocket"] = {
26291,
26416,
},
["Small Green Rocket"] = {
26292,
26417,
},
["Small Purple Rocket"] = {
26293,
},
["Small White Rocket"] = {
26294,
},
["Small Yellow Rocket"] = {
26295,
},
["Firework Launcher"] = {
26298,
26442,
},
["Cluster Launcher"] = {
26299,
26443,
},
["Blue Firework Cluster"] = {
26304,
},
["Green Firework Cluster"] = {
26325,
},
["Purple Firework Cluster"] = {
26326,
},
["Red Firework Cluster"] = {
26327,
},
["White Firework Cluster"] = {
26328,
},
["Yellow Firework Cluster"] = {
26329,
},
["Large Blue Rocket"] = {
26333,
26420,
},
["Large Green Rocket"] = {
26334,
26421,
},
["Large Purple Rocket"] = {
26335,
},
["Large Red Rocket"] = {
26336,
26422,
},
["Large White Rocket"] = {
26337,
},
["Large Yellow Rocket"] = {
26338,
},
["Lunar Invitation"] = {
26373,
},
["Elune's Candle"] = {
26374,
},
["Moonglow Alcohol"] = {
26389,
},
["Tentacle Call"] = {
26391,
463301,
},
["Elune's Blessing"] = {
247066,
},
["Arcane Shroud"] = {
26400,
},
["Festival Dress"] = {
26403,
},
["Festival Suit"] = {
26407,
},
["Blue Rocket Cluster"] = {
26423,
},
["Green Rocket Cluster"] = {
26424,
},
["Red Rocket Cluster"] = {
26425,
},
["Large Blue Rocket Cluster"] = {
26426,
},
["Large Green Rocket Cluster"] = {
26427,
},
["Large Red Rocket Cluster"] = {
26428,
},
["Mercurial Shield"] = {
26463,
},
["Persistent Shield"] = {
26467,
},
["Badge of the Swarmguard"] = {
26480,
},
["Large Blue Firework Cluster"] = {
26488,
},
["Large Green Firework Cluster"] = {
26490,
},
["Large Purple Firework Cluster"] = {
26516,
},
["Large Red Firework Cluster"] = {
26517,
},
["Large White Firework Cluster"] = {
26518,
},
["Large Yellow Firework Cluster"] = {
26519,
},
["Lucky Lunar Rocket"] = {
26521,
},
["Winter Reindeer"] = {
26529,
},
["Father Winter's Helper"] = {
26533,
},
["Winter's Little Helper"] = {
26541,
},
["Jade Owl"] = {
26551,
120501,
131897,
},
["Summon Arete's Gate"] = {
26560,
},
["Aquamarine Pendant of the Warrior"] = {
26562,
},
["Golden Hare"] = {
26571,
},
["Black Pearl Panther"] = {
26576,
},
["Stealth 3"] = {
26578,
},
["Truesilver Crab"] = {
26581,
},
["Opening Scarab Coffer"] = {
26587,
},
["Opening Greater Scarab Coffer"] = {
26588,
},
["Truesilver Boar"] = {
26593,
},
["Ruby Serpent"] = {
26599,
},
["Emerald Owl"] = {
26600,
},
["Bloodcrown"] = {
26605,
},
["Black Diamond Crab"] = {
26609,
},
["Dark Iron Scorpid"] = {
26614,
},
["Cure Poison"] = {
26677,
},
["Create Heart Candy"] = {
26678,
},
["Cologne"] = {
26681,
},
["Perfume"] = {
26682,
},
["Bolt of Imbued Netherweave"] = {
26747,
},
["Imbued Netherweave Bag"] = {
26749,
},
["Bolt of Soulcloth"] = {
26750,
},
["Primal Mooncloth"] = {
26751,
},
["Spellfire Belt"] = {
26752,
},
["Spellfire Gloves"] = {
26753,
},
["Spellfire Robe"] = {
26754,
},
["Spellfire Bag"] = {
26755,
},
["Frozen Shadoweave Shoulders"] = {
26756,
},
["Frozen Shadoweave Boots"] = {
26757,
},
["Frozen Shadoweave Robe"] = {
26758,
},
["Ebon Shadowbag"] = {
26759,
},
["Primal Mooncloth Belt"] = {
26760,
},
["Primal Mooncloth Shoulders"] = {
26761,
},
["Primal Mooncloth Robe"] = {
26762,
},
["Primal Mooncloth Bag"] = {
26763,
},
["Netherweave Robe"] = {
26773,
},
["Netherweave Tunic"] = {
26774,
},
["Imbued Netherweave Pants"] = {
26775,
},
["Imbued Netherweave Boots"] = {
26776,
},
["Imbued Netherweave Robe"] = {
26777,
},
["Imbued Netherweave Tunic"] = {
26778,
},
["Soulcloth Gloves"] = {
26779,
},
["Soulcloth Shoulders"] = {
26780,
},
["Soulcloth Vest"] = {
26781,
},
["Arcanoweave Bracers"] = {
26782,
},
["Arcanoweave Boots"] = {
26783,
},
["Arcanoweave Robe"] = {
26784,
},
["Shard of the Fallen Star"] = {
26789,
},
["Picnic Blanket"] = {
26846,
},
["Figurine - Golden Hare"] = {
26873,
},
["Figurine - Black Pearl Panther"] = {
26875,
},
["Ruby Crown of Restoration"] = {
26878,
},
["Figurine - Truesilver Crab"] = {
26881,
},
["Figurine - Truesilver Boar"] = {
26882,
},
["The Aquamarine Ward"] = {
26887,
},
["Gem Studded Band"] = {
26896,
},
["Opal Necklace of Impact"] = {
26897,
},
["Heartbroken"] = {
71909,
},
["Give Friendship Bracelet"] = {
26899,
},
["Figurine - Ruby Serpent"] = {
26900,
},
["Emerald Crown of Destruction"] = {
26906,
},
["Figurine - Emerald Owl"] = {
26909,
},
["Ring of Bitter Shadows"] = {
26910,
},
["Figurine - Black Diamond Crab"] = {
26912,
},
["Figurine - Dark Iron Scorpid"] = {
26914,
},
["Necklace of the Diamond Tower"] = {
26915,
},
["Arcanite Sword Pendant"] = {
26918,
},
["Blood Crown"] = {
26920,
},
["Netherweave Bandage"] = {
27032,
},
["Heavy Netherweave Bandage"] = {
27033,
},
["Stealth +8"] = {
27037,
},
["Increased Pet Health +3%"] = {
27038,
},
["Increased Pet Crit +2%"] = {
27043,
},
["Left Piece of Lord Valthalak's Amulet"] = {
27146,
},
["Summon Mor Grayhoof DND"] = {
27184,
},
["Summon Isalien DND"] = {
27190,
},
["Summon Jarien and Sothos DND"] = {
27191,
},
["Summon Kormok DND"] = {
27201,
},
["Summon Lord Valthalak DND"] = {
27202,
},
["Summon Various DND"] = {
27203,
},
["Increased Pet Damage +3%"] = {
27206,
},
["Increased Pet Armor +10%"] = {
27225,
},
["Gurky"] = {
27241,
},
["Energy Siphon"] = {
65008,
},
["Instill Lord Valthalak's Spirit DND"] = {
27360,
},
["Ectoplasmic Distiller"] = {
27433,
},
["Summon Thelrin DND"] = {
27517,
},
["Spell Damage Reduction"] = {
27518,
},
["Mana Drain Trigger"] = {
27522,
},
["Obsidian Armor"] = {
27539,
},
["Silence Trigger"] = {
27561,
},
["Peddlefeet"] = {
27570,
},
["Cascade of Roses"] = {
27571,
},
["Heavy Obsidian Belt"] = {
27585,
},
["Jagged Obsidian Shield"] = {
27586,
},
["Thick Obsidian Breastplate"] = {
27587,
},
["Light Obsidian Belt"] = {
27588,
},
["Black Grasp of the Destroyer"] = {
27589,
},
["Obsidian Mail Tunic"] = {
27590,
},
["Extra-Dimensional Ghost Revealer"] = {
27616,
},
["Ice Block"] = {
361059,
397291,
397292,
397293,
},
["Elixir of Resistance"] = {
27652,
},
["Elixir of Dodging"] = {
27653,
},
["Enchanted Mageweave Pouch"] = {
27658,
},
["Enchanted Runecloth Bag"] = {
27659,
},
["Big Bag of Enchantment"] = {
27660,
},
["Love Fool"] = {
27661,
},
["Throw Cupid's Dart"] = {
27662,
},
["Stormwind Gift of Friendship"] = {
27664,
},
["Ironforge Gift of Friendship"] = {
27665,
},
["Darnassus Gift of Friendship"] = {
27666,
},
["Create Alliance Gift Collection"] = {
27667,
},
["Create Horde Gift Collection"] = {
27668,
},
["Orgrimmar Gift of Friendship"] = {
27669,
},
["Thunder Bluff Gift of Friendship"] = {
27670,
},
["Undercity Gift of Friendship"] = {
27671,
},
["Chromatic Infusion"] = {
27675,
},
["Create Stormwind Sack of Homemade Bread"] = {
27700,
},
["Create Stormwind Bundle of Cards"] = {
27701,
},
["Create Stormwind Pledges of Loyalty"] = {
27702,
},
["Create Ironforge Parcel of Cards"] = {
27703,
},
["Create Ironforge Pledges of Loyalty"] = {
27704,
},
["Create Ironforge Case of Homebrew"] = {
27706,
},
["Create Darnassus Box of Woodcrafts"] = {
27708,
},
["Create Darnassus Stack of Cards"] = {
27709,
},
["Create Darnassus Pledges of Loyalty"] = {
27710,
},
["Create Orgrimmar Package of Cards"] = {
27711,
},
["Create Orgrimmar Box of Fresh Pies"] = {
27712,
},
["Create Orgrimmar Pledges of Loyalty"] = {
27713,
},
["Create Thunder Bluff Basket of Flowers"] = {
27714,
},
["Create Thunder Bluff Satchel of Cards"] = {
27715,
},
["Create Thunder Bluff Pledges of Loyalty"] = {
27716,
},
["Create Undercity Book of Romantic Poetry"] = {
27717,
},
["Create Undercity Sheaf of Cards"] = {
27718,
},
["Create Undercity Pledges of Loyalty"] = {
27719,
},
["Cenarion Herb Bag"] = {
27724,
},
["Satchel of Cenarius"] = {
27725,
},
["Right Piece of Lord Valthalak's Amulet"] = {
27738,
},
["Top Piece of Lord Valthalak's Amulet"] = {
27739,
},
["Detonate Mana"] = {
92601,
},
["Titanic Leggings"] = {
27829,
},
["Persuader"] = {
27830,
},
["Sageblade"] = {
27832,
},
["Dark Rune"] = {
27869,
},
["Brawn"] = {
27899,
},
["Greater Dodge"] = {
27906,
47051,
47766,
},
["Disciplinary Rod"] = {
27907,
},
["Superior Healing"] = {
27911,
},
["Versatility Prime"] = {
27913,
33991,
},
["Fortitude"] = {
27914,
27950,
67699,
67753,
},
["[PH] Get Token"] = {
27922,
},
["Dexterity"] = {
27951,
},
["Exceptional Health"] = {
27957,
},
["Exceptional Mana"] = {
27958,
},
["Exceptional Stats"] = {
27960,
},
["Major Armor"] = {
27961,
28502,
33992,
},
["Major Striking"] = {
27967,
},
["Potency"] = {
27972,
268523,
},
["Major Spellpower"] = {
27975,
33997,
},
["Major Agility"] = {
27977,
44529,
54494,
60663,
74213,
},
["Sunfire"] = {
27981,
},
["Soulfrost"] = {
27982,
},
["Mongoose"] = {
27984,
},
["Spellsurge"] = {
28003,
},
["Battlemaster"] = {
28004,
},
["Superior Mana Oil"] = {
28013,
28016,
},
["Superior Wizard Oil"] = {
28017,
28019,
},
["Arcane Dust"] = {
28021,
},
["Large Prismatic Shard"] = {
28022,
},
["Lightning Speed"] = {
60346,
},
["Create Primal Air"] = {
28100,
},
["Create Primal Earth"] = {
28101,
},
["Create Primal Fire"] = {
28102,
},
["Create Primal Water"] = {
28103,
},
["Create Primal Shadow"] = {
28104,
},
["Create Primal Mana"] = {
28105,
},
["Create Primal Life"] = {
28106,
},
["Flash"] = {
333976,
452222,
},
["Power Surge"] = {
29271,
29308,
},
["Power of the Guardian"] = {
28142,
28143,
28144,
28145,
},
["Portal: Karazhan"] = {
28148,
},
["Savage Guard"] = {
28161,
},
["Ice Guard"] = {
28163,
},
["Shadow Guard"] = {
28165,
},
["Ascendance"] = {
28200,
458573,
463095,
},
["Glacial Gloves"] = {
28205,
},
["Glacial Vest"] = {
28207,
},
["Glacial Cloak"] = {
28208,
},
["Glacial Wrists"] = {
28209,
},
["Gaea's Embrace"] = {
28210,
},
["Polar Tunic"] = {
28219,
},
["Polar Gloves"] = {
28220,
},
["Polar Bracers"] = {
28221,
},
["Icy Scale Breastplate"] = {
28222,
},
["Icy Scale Gauntlets"] = {
28223,
},
["Icy Scale Bracers"] = {
28224,
},
["Summoning Aquantion"] = {
28226,
},
["Icebane Breastplate"] = {
28242,
},
["Icebane Gauntlets"] = {
28243,
},
["Icebane Bracers"] = {
28244,
},
["Place Infused Crystal"] = {
28247,
},
["Crunchy Spider Surprise"] = {
28267,
},
["Bloodthistle"] = {
28273,
},
["Ashbringer"] = {
28282,
265170,
},
["Forming Frame of Atiesh"] = {
28324,
},
["Steam Tonk Controller"] = {
28327,
45440,
},
["Dimensional Siphon"] = {
28347,
},
["Exorcise Atiesh"] = {
28354,
},
["Burn Mummified Troll Remains"] = {
28451,
},
["Dark Blast"] = {
215444,
},
["Ironvine Breastplate"] = {
28461,
},
["Ironvine Gloves"] = {
28462,
},
["Ironvine Belt"] = {
28463,
},
["Bramblewood Helm"] = {
28472,
},
["Bramblewood Boots"] = {
28473,
},
["Bramblewood Belt"] = {
28474,
},
["Sylvan Vest"] = {
28480,
},
["Sylvan Crown"] = {
28481,
},
["Sylvan Shoulders"] = {
28482,
},
["Scourgebane Draught"] = {
28486,
},
["Terky"] = {
28487,
},
["Scourgebane Infusion"] = {
28488,
},
["Camouflage"] = {
28489,
},
["Major Strength"] = {
28490,
33995,
96261,
},
["Sneaking"] = {
28492,
},
["Major Frost Power"] = {
28493,
},
["Insane Strength Potion"] = {
28494,
28550,
},
["Greater Stealth Detection"] = {
28496,
},
["Mighty Agility"] = {
28497,
95471,
},
["Major Firepower"] = {
28501,
},
["Major Shadow Power"] = {
28503,
},
["Major Dreamless Sleep"] = {
28504,
},
["Poley"] = {
28505,
},
["Potion of Heroes"] = {
28506,
},
["Destruction"] = {
28508,
},
["Empowerment"] = {
134870,
},
["Ironshield"] = {
28515,
},
["Sunwell Torrent"] = {
28516,
},
["Flask of Fortification"] = {
28518,
},
["Flask of Mighty Versatility"] = {
28519,
},
["Flask of Relentless Assault"] = {
28520,
},
["Flask of Blinding Light"] = {
28521,
},
["Fel Blossom"] = {
28527,
},
["Multi-Shot Damage Increase"] = {
28539,
},
["Flask of Pure Death"] = {
28540,
},
["Elixir of Camouflage"] = {
28543,
},
["Sneaking Potion"] = {
28546,
},
["Shrouding"] = {
28548,
},
["Elixir of Major Frost Power"] = {
28549,
},
["Elixir of the Searching Eye"] = {
28552,
},
["Elixir of Major Agility"] = {
28553,
},
["Shrouding Potion"] = {
28554,
},
["Super Mana Potion"] = {
28555,
},
["Elixir of Major Firepower"] = {
28556,
},
["Elixir of Major Defense"] = {
28557,
},
["Elixir of Major Shadow Power"] = {
28558,
},
["Major Dreamless Sleep Potion"] = {
28562,
},
["Heroic Potion"] = {
28563,
},
["Haste Potion"] = {
28564,
},
["Destruction Potion"] = {
28565,
},
["Transmute: Primal Air to Fire"] = {
28566,
},
["Transmute: Primal Earth to Water"] = {
28567,
},
["Transmute: Primal Fire to Earth"] = {
28568,
},
["Transmute: Primal Water to Air"] = {
28569,
},
["Elixir of Major Mageblood"] = {
28570,
},
["Major Fire Protection Potion"] = {
28571,
},
["Major Frost Protection Potion"] = {
28572,
},
["Major Nature Protection Potion"] = {
28573,
},
["Major Arcane Protection Potion"] = {
28575,
},
["Major Shadow Protection Potion"] = {
28576,
},
["Major Holy Protection Potion"] = {
28577,
},
["Elixir of Empowerment"] = {
28578,
},
["Ironshield Potion"] = {
28579,
},
["Healing Draenei Survivor"] = {
28624,
},
["Disperse Neutralizing Agent"] = {
28700,
},
["Flame Cap"] = {
28714,
},
["Nightmare Seed"] = {
28726,
},
["Speedy"] = {
28738,
},
["Mr. Wiggles"] = {
28739,
},
["Whiskers the Rat"] = {
28740,
},
["Quest - Prepare Field Duty Papers"] = {
28745,
},
["Mana Infusion"] = {
28760,
},
["Slayer's Crest"] = {
28777,
},
["Loatheb's Reflection"] = {
28778,
},
["Essence of Sapphiron"] = {
28779,
},
["The Eye of the Dead"] = {
28780,
},
["Word of Thawing"] = {
28800,
},
["Toss Fuel on Bonfire"] = {
28806,
},
["The Eye of Diminution"] = {
28862,
},
["Consumption"] = {
214837,
},
["Kiss of the Spider"] = {
28866,
},
["Undead Slayer 60"] = {
28870,
},
["Spirit of Summer"] = {
28871,
},
["Increase Spell Dam Undead 26"] = {
28876,
},
["Consecrated Weapon"] = {
28891,
37360,
},
["Blessed Wizard Oil"] = {
28898,
},
["Brilliant Blood Garnet"] = {
28903,
},
["Bold Blood Garnet"] = {
28905,
},
["Inscribed Flame Spessarite"] = {
28910,
},
["Reckless Flame Spessarite"] = {
28912,
},
["Glinting Shadow Draenite"] = {
28914,
},
["Potent Flame Spessarite"] = {
28915,
},
["Radiant Deep Peridot"] = {
28916,
},
["Jagged Deep Peridot"] = {
28917,
},
["Regal Deep Peridot"] = {
28918,
},
["Timeless Shadow Draenite"] = {
28925,
},
["Purified Shadow Draenite"] = {
28927,
},
["Shifting Shadow Draenite"] = {
28933,
},
["Sovereign Shadow Draenite"] = {
28936,
},
["Smooth Golden Draenite"] = {
28944,
},
["Subtle Golden Draenite"] = {
28947,
},
["Rigid Azure Moonstone"] = {
28948,
},
["Solid Azure Moonstone"] = {
28950,
},
["Sparkling Azure Moonstone"] = {
28953,
},
["Stormy Azure Moonstone"] = {
28955,
},
["Stoneskin"] = {
313060,
},
["Transform to Dancer"] = {
29004,
},
["Bubbly Refreshment"] = {
29006,
},
["Fizzy Energy Drink"] = {
29029,
},
["Tasty Summer Treat"] = {
29041,
},
["Deactivate Night Elf Moon Crystal"] = {
29049,
},
["Refreshing Red Apple"] = {
29055,
},
["Naxxramas Deathcharger"] = {
29059,
},
["Sovereign Rod"] = {
29070,
},
["Champion of the Dawn"] = {
29112,
29113,
},
["Toast Smorcs"] = {
29116,
},
["Eyesore Blaster"] = {
30740,
},
["Electric Discharge"] = {
29150,
},
["Stygian Grasp"] = {
29162,
},
["Purify Helboar Meat"] = {
29200,
},
["Fiery Festival Brew"] = {
47175,
},
["Shimmer Stout"] = {
29236,
217498,
},
["Enriched Lasher Root"] = {
29251,
},
["Crystallized Mana Residue"] = {
29276,
},
["Item - Place Signaling Gem DND"] = {
29279,
},
["Cleansing Vial"] = {
29297,
},
["Summon Cinder Elemental"] = {
29305,
},
["Condesned Mana Powder"] = {
29312,
},
["Quest - Healing Salve"] = {
29314,
},
["Test Sapper Charge"] = {
29324,
},
["Fire-toasted Bun"] = {
29332,
},
["Midsummer Sausage"] = {
29333,
},
["Toasted Smorc"] = {
29334,
},
["Elderberry Pie"] = {
29335,
},
["Unsummon Sanctified Crystal"] = {
29343,
},
["Goldenmist Special Brew"] = {
29348,
},
["Encapsulate Voidwalker"] = {
29364,
},
["Light Beacon"] = {
29384,
},
["Capture Female Kaliri Hatchling"] = {
29435,
},
["Saltheril's Haven Party Invitation"] = {
29451,
},
["Felsteel Shield Spike"] = {
29454,
29657,
},
["Power of the Scourge"] = {
29467,
},
["Resilience of the Scourge"] = {
29475,
},
["Fortitude of the Scourge"] = {
29480,
},
["Might of the Scourge"] = {
29483,
},
["Frost Arrow"] = {
29501,
},
["The Burrower's Shell"] = {
29506,
},
["Lesser Ward of Shielding"] = {
29507,
29728,
},
["Apothecary's Poison"] = {
29517,
},
["Inoculate Nestlewood Owlkin"] = {
29528,
},
["Fill Azure Phial"] = {
29542,
},
["Adamantite Maul"] = {
29566,
},
["Adamantite Cleaver"] = {
29568,
},
["Adamantite Dagger"] = {
29569,
},
["Adamantite Rapier"] = {
29571,
},
["Jom Gabbar"] = {
29602,
},
["Adamantite Plate Bracers"] = {
29603,
},
["Adamantite Plate Gloves"] = {
29605,
},
["Adamantite Breastplate"] = {
29606,
},
["Enchanted Adamantite Belt"] = {
29608,
},
["Enchanted Adamantite Breastplate"] = {
29610,
},
["Enchanted Adamantite Boots"] = {
29611,
},
["Enchanted Adamantite Leggings"] = {
29613,
},
["Flamebane Bracers"] = {
29614,
},
["Flamebane Helm"] = {
29615,
},
["Flamebane Gloves"] = {
29616,
},
["Flamebane Breastplate"] = {
29617,
},
["Felsteel Gloves"] = {
29619,
},
["Felsteel Leggings"] = {
29620,
},
["Felsteel Helm"] = {
29621,
},
["Gauntlets of the Iron Tower"] = {
29622,
},
["Flaming Cannonball"] = {
29625,
},
["Khorium Belt"] = {
29628,
},
["Khorium Pants"] = {
29629,
},
["Khorium Boots"] = {
29630,
},
["Quill Shot"] = {
29634,
},
["Flaming Shell"] = {
29635,
},
["Keeper's Sting"] = {
29637,
},
["Ragesteel Gloves"] = {
29642,
},
["Ragesteel Helm"] = {
29643,
},
["Ragesteel Breastplate"] = {
29645,
},
["Swiftsteel Gloves"] = {
29648,
},
["Earthpeace Breastplate"] = {
29649,
},
["Fel Sharpening Stone"] = {
194484,
},
["Adamantite Sharpening Stone"] = {
29656,
},
["Felfury Gauntlets"] = {
29658,
},
["Steelgrip Gauntlets"] = {
29662,
},
["Storm Helm"] = {
29663,
},
["Helm of the Stalwart Defender"] = {
29664,
},
["Oathkeeper's Helm"] = {
29668,
},
["Black Felsteel Bracers"] = {
29669,
},
["Bracers of the Green Fortress"] = {
29671,
},
["Blessed Bracers"] = {
29672,
},
["Transmute: Primal Might"] = {
29688,
},
["Felsteel Longblade"] = {
29692,
},
["Khorium Champion"] = {
29693,
},
["Fel Edged Battleaxe"] = {
29694,
},
["Felsteel Reaper"] = {
29695,
},
["Runic Hammer"] = {
29696,
},
["Fel Hardened Maul"] = {
29697,
},
["Eternium Runed Blade"] = {
29698,
},
["Dirge"] = {
29699,
},
["Hand of Eternity"] = {
29700,
},
["Greater Ward of Shielding"] = {
29720,
29729,
},
["Call Ancestral Spirit Wolf"] = {
29731,
},
["Avruu's Orb"] = {
29764,
},
["Plant Tree Seedling"] = {
29773,
},
["Use Mirren's Drinking Hat"] = {
29830,
},
["Intangible Presence"] = {
230080,
},
["Deathbloom"] = {
275974,
},
["Cast Fishing Net"] = {
29866,
},
["Loose Mana"] = {
230140,
},
["Elven Manacles"] = {
29909,
},
["Feed Captured Animal"] = {
29917,
},
["Gaping Maw"] = {
275968,
},
["Flame Wreath"] = {
230257,
},
["Mass Polymorph"] = {
361095,
},
["Dragon's Breath"] = {
371846,
397233,
397234,
397235,
},
["Summon Robot"] = {
30009,
},
["Summon Naias"] = {
30015,
},
["Carinda's Retribution"] = {
30077,
},
["Lesser Mark of the Dawn"] = {
30088,
},
["Mark of the Dawn"] = {
30089,
},
["Greater Mark of the Dawn"] = {
30090,
},
["Defile Uther's Tomb"] = {
30098,
},
["Tame Crazed Dragonhawk"] = {
30099,
},
["Tame Elder Springpaw"] = {
30102,
},
["Tame Mistbat"] = {
30105,
},
["Ash'ana"] = {
30152,
},
["Hippogryph Hatchling"] = {
30156,
},
["Purple Firework"] = {
30161,
},
["Red Ogre Costume"] = {
30167,
},
["Riding Turtle"] = {
30174,
},
["Burn Wickerman Effigy"] = {
30212,
},
["Fel Iron Bomb"] = {
30216,
},
["Adamantite Grenade"] = {
30217,
},
["Pure Water Sample"] = {
30226,
},
["Retrieve Fel Ember"] = {
30230,
},
["Hyper Vision"] = {
30249,
},
["Adamantite Scope"] = {
30250,
30329,
},
["Khorium Scope"] = {
30252,
30332,
},
["Stabilized Eternium Scope"] = {
30260,
30334,
},
["Summon Fighting Robot"] = {
30261,
},
["White Smoke Flare"] = {
30262,
30341,
},
["Red Smoke Flare"] = {
30263,
30342,
},
["Green Smoke Flare"] = {
30264,
30344,
},
["Blue Smoke Flare"] = {
30265,
30343,
},
["Heightened Senses"] = {
30297,
221748,
},
["Tree Disguise"] = {
30298,
},
["Adamantite Rifle"] = {
30313,
},
["Felsteel Boomstick"] = {
30314,
},
["Ornate Khorium Rifle"] = {
30315,
},
["Cogspinner Goggles"] = {
30316,
},
["Power Amplification Goggles"] = {
30317,
},
["Ultra-Spectropic Detection Goggles"] = {
30318,
},
["Hyper-Vision Goggles"] = {
30325,
},
["Crashin' Thrashin' Robot"] = {
30337,
},
["Fel Iron Toolbox"] = {
30348,
},
["Titanium Toolbox"] = {
30349,
},
["Arcane Infusion"] = {
51987,
},
["Opening Bristlelimb Cage"] = {
30406,
},
["Pouring Purest Water"] = {
30408,
},
["Reading Furbolg Language Primer"] = {
30419,
},
["Extract Gas"] = {
30427,
48929,
},
["Elemental Seaforium Charge"] = {
30434,
30547,
},
["Enlarge Critter"] = {
30435,
},
["Rocket Boots Engaged"] = {
51582,
},
["Nigh Invulnerability"] = {
30458,
},
["The Bigger One"] = {
30461,
},
["Super Sapper Charge"] = {
30486,
},
["Seer's Vision"] = {
30489,
},
["Poultryizer"] = {
30507,
},
["Foreman's Reinforced Helmet"] = {
30519,
},
["Flame Turret"] = {
30526,
},
["Zapthrottle Mote Extractor"] = {
30548,
},
["Redemption of the Fallen"] = {
30550,
228859,
},
["Healing Potion Injector"] = {
30551,
67486,
},
["Mana Potion Injector"] = {
30552,
67487,
},
["Wrath of the Titans"] = {
30557,
228916,
},
["Rocket Boots Xtreme"] = {
30556,
},
["Legacy of the Mountain King"] = {
30562,
228807,
},
["Torment of the Worgen"] = {
30567,
228849,
},
["Create Monument Rubbing"] = {
30602,
},
["Mine Crystal Sample"] = {
30611,
30612,
30617,
},
["Place Food"] = {
30635,
312271,
312272,
312273,
312274,
312275,
312276,
312277,
312278,
312279,
312280,
312281,
312282,
312283,
312284,
312285,
312286,
312287,
312288,
312289,
},
["Gas Cloud Tracking"] = {
30645,
},
["Tame Barbed Crawler"] = {
30646,
},
["Tame Greater Timberstrider"] = {
30653,
},
["Tame Nightstalker"] = {
30654,
},
["Fel Infusion"] = {
40396,
244176,
},
["Open Cage"] = {
30767,
},
["Summon Kessel's Elekk Trigger"] = {
30840,
},
["Tracker's Vitality"] = {
30845,
},
["Tracker's Insight"] = {
30847,
},
["Tracker's Ferocity"] = {
30848,
},
["Tag Murloc"] = {
30877,
},
["Summon Aspect of Keanna"] = {
30978,
},
["Place Draenei Banner"] = {
30988,
},
["Frost Absorption"] = {
30994,
232499,
},
["Fire Absorption"] = {
30997,
},
["Nature Absorption"] = {
30999,
},
["Shadow Absorption"] = {
31000,
},
["Arcane Absorption"] = {
31002,
232500,
},
["Opening Princess Stillpine's Cage"] = {
31003,
},
["Thick Felsteel Necklace"] = {
31023,
31067,
},
["Living Ruby Pendant"] = {
31024,
31068,
},
["Braided Eternium Chain"] = {
31025,
31070,
},
["Embrace of the Dawn"] = {
31026,
31072,
},
["Eye of the Night"] = {
31033,
31071,
},
["Chain of the Twilight Owl"] = {
31035,
31076,
},
["Verdant Flame"] = {
32981,
},
["Felsteel Boar"] = {
31038,
},
["Dawnstone Crab"] = {
31039,
},
["Living Ruby Serpent"] = {
31040,
},
["Talasite Owl"] = {
31045,
},
["Nightseye Panther"] = {
31047,
},
["Khorium Band of Shadows"] = {
31053,
},
["Khorium Band of Frost"] = {
31054,
},
["Khorium Inferno Band"] = {
31055,
},
["Khorium Band of Leaves"] = {
31056,
},
["Arcane Khorium Band"] = {
31057,
},
["Heavy Felsteel Ring"] = {
31058,
},
["Delicate Eternium Ring"] = {
31060,
},
["Blazing Eternium Band"] = {
31061,
},
["Pendant of Frozen Flame"] = {
31062,
},
["Pendant of Thawing"] = {
31063,
},
["Pendant of Withering"] = {
31064,
},
["Pendant of Shadow's End"] = {
31065,
},
["Pendant of the Null Rune"] = {
31066,
},
["Coronet of Verdant Flame"] = {
31077,
},
["Circlet of Arcane Might"] = {
31078,
},
["Figurine - Felsteel Boar"] = {
31079,
},
["Figurine - Dawnstone Crab"] = {
31080,
},
["Figurine - Living Ruby Serpent"] = {
31081,
},
["Figurine - Talasite Owl"] = {
31082,
},
["Figurine - Nightseye Panther"] = {
31083,
},
["Bold Living Ruby"] = {
31084,
},
["Delicate Living Ruby"] = {
31085,
},
["Brilliant Living Ruby"] = {
31088,
},
["Subtle Dawnstone"] = {
31090,
},
["Flashing Living Ruby"] = {
31091,
},
["Solid Star of Elune"] = {
31092,
},
["Stormy Star of Elune"] = {
31095,
},
["Smooth Dawnstone"] = {
31097,
},
["Rigid Star of Elune"] = {
31098,
},
["Mystic Dawnstone"] = {
31101,
},
["Sovereign Nightseye"] = {
31102,
},
["Shifting Nightseye"] = {
31103,
},
["Timeless Nightseye"] = {
31104,
},
["Inscribed Noble Topaz"] = {
31106,
},
["Potent Noble Topaz"] = {
31107,
},
["Reckless Noble Topaz"] = {
31108,
},
["Glinting Nightseye"] = {
31109,
},
["Radiant Talasite"] = {
31111,
},
["Purified Nightseye"] = {
31112,
},
["Jagged Talasite"] = {
31113,
},
["Medivh's Journal"] = {
31114,
},
["Marking Ecliptic"] = {
31118,
},
["Charting Constellations"] = {
31120,
},
["Plotting Orbits"] = {
31121,
},
["Sparkling Star of Elune"] = {
31149,
},
["Gather Light Energy"] = {
45351,
},
["Shimmering Vessel"] = {
31225,
},
["Incinerating Dragon Bones"] = {
31268,
},
["Carrion Swarm"] = {
225131,
},
["Signal Flare"] = {
31333,
77488,
163878,
195071,
},
["Netherweave Net"] = {
31367,
},
["Heavy Netherweave Net"] = {
31368,
31461,
},
["Silver Spellthread"] = {
31369,
31431,
},
["Golden Spellthread"] = {
31370,
31433,
},
["Mystic Spellthread"] = {
31371,
31430,
},
["Runic Spellthread"] = {
31372,
31432,
},
["Spellcloth"] = {
31373,
},
["Unyielding Bracers"] = {
31434,
},
["Bracers of Havok"] = {
31435,
},
["Blackstrike Bracers"] = {
31437,
},
["Cloak of the Black Void"] = {
31438,
},
["Cloak of Eternity"] = {
31440,
},
["White Remedy Cape"] = {
31441,
},
["Unyielding Girdle"] = {
31442,
},
["Girdle of Ruination"] = {
31443,
},
["Black Belt of Knowledge"] = {
31444,
},
["Resolute Cape"] = {
31448,
},
["Vengeance Wrap"] = {
31449,
},
["Manaweave Cloak"] = {
31450,
},
["Whitemend Pants"] = {
31451,
},
["Spellstrike Pants"] = {
31452,
},
["Battlecast Pants"] = {
31453,
},
["Whitemend Hood"] = {
31454,
},
["Spellstrike Hood"] = {
31455,
},
["Battlecast Hood"] = {
31456,
},
["Bag of Jewels"] = {
31459,
},
["Summon Black Morass Dragon Helper"] = {
31479,
},
["Douse Eternal Flame"] = {
31497,
},
["Bloodmyst Water Sample"] = {
31549,
},
["Stormcrow Amulet"] = {
31606,
},
["Return to Temper"] = {
31613,
},
["Deactivating Power Source"] = {
31614,
},
["Strength of Earth"] = {
273461,
},
["Anti-Magic Shell"] = {
371909,
397272,
397273,
397274,
},
["Strange Feeling"] = {
31694,
},
["Shadow Vault Decree"] = {
31696,
},
["Static Charge"] = {
136082,
443663,
443670,
},
["Ironvine Seeds"] = {
31736,
},
["Spear Throw"] = {
156304,
231976,
},
["Holy Bolt"] = {
230015,
},
["Shell of Deterrence"] = {
31771,
},
["Focused Mind"] = {
31794,
},
["Atiesh Visual"] = {
31796,
},
["Nagrand Cherry"] = {
31920,
},
["Living Fire"] = {
31927,
},
["Summon Murloc Cage"] = {
31949,
},
["Fire Bomb Trigger"] = {
31958,
},
["Fire Bomb"] = {
314806,
},
["Throw Gordawg's Boulder"] = {
32001,
},
["Expedition Flare"] = {
32027,
},
["Elune's Embrace"] = {
32028,
},
["Summon Gurok"] = {
32036,
},
["Place Feralfen Totem"] = {
32037,
},
["Bird Spirit Illusion"] = {
32038,
},
["Violet Scrying Crystal"] = {
32042,
},
["Thrallmar's Favor"] = {
32096,
},
["Honor Hold's Favor"] = {
32098,
},
["Medicinal Swamp Moss"] = {
32125,
},
["Talisman of the Horde"] = {
32140,
},
["Liquid Fire"] = {
32146,
},
["Place Mag'har Battle Standard"] = {
32205,
},
["Avoidance"] = {
32600,
146343,
},
["Golden Gryphon"] = {
32235,
},
["Ebon Gryphon"] = {
32239,
},
["Snowy Gryphon"] = {
32240,
},
["Swift Blue Gryphon"] = {
32242,
},
["Tawny Wind Rider"] = {
32243,
},
["Blue Wind Rider"] = {
32244,
},
["Green Wind Rider"] = {
32245,
},
["Swift Red Wind Rider"] = {
32246,
},
["Opening Corki's Prison"] = {
32249,
32255,
32384,
},
["Rough Stone Statue"] = {
32254,
},
["Lesser Rune of Warding"] = {
32274,
},
["Greater Rune of Warding"] = {
32282,
32285,
},
["Swift Red Gryphon"] = {
32289,
},
["Swift Green Gryphon"] = {
32290,
},
["Swift Purple Gryphon"] = {
32292,
},
["Swift Green Wind Rider"] = {
32295,
},
["Swift Yellow Wind Rider"] = {
32296,
},
["Swift Purple Wind Rider"] = {
32297,
},
["Netherwhelp"] = {
32298,
},
["Tallstalk Mushroom"] = {
32304,
},
["Toadstool Toxin"] = {
32305,
},
["Plant Warmaul Ogre Banner"] = {
32307,
},
["Plant Kil'sorrow Banner"] = {
32314,
},
["Opening Warmaul Prison"] = {
32347,
},
["Focused Power"] = {
32355,
},
["Burning Hatred"] = {
32362,
},
["Power of Prayer"] = {
32367,
},
["Vindicator's Armor Kit"] = {
32398,
32457,
},
["Magister's Armor Kit"] = {
32399,
32458,
},
["Making Smoke Signals"] = {
32408,
},
["Comfortable Insoles"] = {
32426,
32482,
},
["Neutralize Veil Shalas Defenses"] = {
32446,
},
["Knothide Leather"] = {
163205,
},
["Heavy Knothide Leather"] = {
32455,
},
["Riding Crop"] = {
32461,
47103,
},
["Stylin' Purple Hat"] = {
32485,
},
["Stylin' Adventure Hat"] = {
32487,
},
["Stylin' Crimson Hat"] = {
32488,
},
["Stylin' Jungle Hat"] = {
32489,
},
["Fel Leather Gloves"] = {
32490,
},
["Fel Leather Boots"] = {
32493,
},
["Fel Leather Leggings"] = {
32494,
},
["Heavy Clefthoof Vest"] = {
32495,
},
["Heavy Clefthoof Leggings"] = {
32496,
},
["Heavy Clefthoof Boots"] = {
32497,
},
["Felstalker Belt"] = {
32498,
},
["Felstalker Bracers"] = {
32499,
},
["Felstalker Breastplate"] = {
32500,
},
["Netherfury Belt"] = {
32501,
},
["Netherfury Leggings"] = {
32502,
},
["Netherfury Boots"] = {
32503,
},
["Arcane Bomb Schematic - Page 1 (Alliance)"] = {
32574,
},
["Arcane Bomb Schematic - Page 2 (Alliance)"] = {
32575,
},
["Arcane Bomb Schematic - Page 3 (Alliance)"] = {
32576,
},
["Arcane Bomb Schematic - Page 4 (Alliance)"] = {
32577,
},
["Gor'drek's Ointment"] = {
32578,
},
["Wicked Strong Fetish"] = {
32580,
},
["Purify Altar"] = {
32633,
},
["Scrying Spell"] = {
34717,
},
["Extract of the Afterlife"] = {
32646,
},
["Commune With The Ancestors"] = {
32649,
},
["Planting Incendiary Bomb"] = {
32744,
},
["Transmute: Earthstorm Diamond"] = {
32765,
},
["Transmute: Skyfire Diamond"] = {
32766,
},
["Coarse Stone Statue"] = {
32802,
},
["Heavy Stone Statue"] = {
32803,
},
["Solid Stone Statue"] = {
32804,
},
["Dense Stone Statue"] = {
32805,
},
["Primal Stone Statue"] = {
32806,
32810,
},
["Purple Smoke Flare"] = {
32812,
32814,
},
["Redeem Draenei Remains"] = {
32834,
},
["Mana Restore"] = {
33511,
},
["Powerful Earthstorm Diamond"] = {
32866,
},
["Bracing Earthstorm Diamond"] = {
32867,
},
["Tenacious Earthstorm Diamond"] = {
32868,
},
["Brutal Earthstorm Diamond"] = {
32869,
},
["Insightful Earthstorm Diamond"] = {
32870,
},
["Destructive Skyfire Diamond"] = {
32871,
},
["Mystical Skyfire Diamond"] = {
32872,
},
["Swift Skyfire Diamond"] = {
32873,
},
["Enigmatic Skyfire Diamond"] = {
32874,
},
["Spell Power"] = {
32956,
35337,
36432,
39201,
47816,
48875,
51984,
144130,
},
["Stoicism"] = {
32957,
},
["Shaman Shock Range Bonus"] = {
32973,
},
["Greater Planar Essence"] = {
32977,
},
["Lesser Planar Essence"] = {
32978,
},
["Ignite Horde Siege Engine"] = {
32979,
},
["Consume Essence"] = {
33012,
},
["Consume Life"] = {
33014,
},
["Shaman Lightning Shield Bonus"] = {
33020,
},
["Magical Crawdad"] = {
33050,
},
["Make a Wish"] = {
33060,
},
["Demonic Circle Cooldown Reduction"] = {
33063,
},
["Mage Fire Blast Range Bonus"] = {
33066,
},
["Ignite Alliance Siege Engine"] = {
33067,
},
["Vigilance of the Colossus"] = {
33089,
},
["Determination"] = {
411126,
},
["Lynx Steak"] = {
33276,
},
["Roasted Moongraze Tenderloin"] = {
33277,
},
["Bat Bites"] = {
33278,
},
["Buzzard Bites"] = {
33279,
},
["Ravager Dog"] = {
33284,
},
["Blackened Basilisk"] = {
33286,
},
["Roasted Clefthoof"] = {
33287,
},
["Warp Burger"] = {
33288,
},
["Talbuk Steak"] = {
33289,
},
["Blackened Trout"] = {
33290,
},
["Feltail Delight"] = {
33291,
},
["Blackened Sporefish"] = {
33292,
},
["Grilled Mudfish"] = {
33293,
},
["Poached Bluefish"] = {
33294,
},
["Golden Fish Sticks"] = {
33295,
},
["Spicy Crawdad"] = {
33296,
},
["Fungal Frenzy"] = {
33297,
},
["Master Cook"] = {
33361,
},
["Accelerated Mending"] = {
33400,
},
["Adamantine Shell"] = {
33479,
},
["Heart's Mystique"] = {
33486,
},
["Blinding Speed"] = {
33489,
},
["Health Restore"] = {
33510,
},
["Mana Restore 2"] = {
33522,
},
["Fel Cannon: Hate"] = {
33531,
},
["Fel Cannon: Fear"] = {
33532,
},
["Lightning Tether"] = {
452883,
},
["Reflection of Torment"] = {
33648,
101288,
127926,
194607,
},
["Rage of the Unraveller"] = {
60066,
},
["Dropping The Nether Modulator"] = {
33655,
},
["Swift Pink Hawkstrider"] = {
33660,
},
["Arcane Energy"] = {
33662,
144073,
144108,
},
["Ferocity"] = {
33667,
144074,
},
["Tenacity"] = {
33668,
40538,
45049,
},
["Throw Explosives"] = {
33670,
},
["Teleport: Shattrath"] = {
46149,
},
["Nekrogg's Key"] = {
33715,
},
["Onslaught Elixir"] = {
33720,
},
["Spellpower Elixir"] = {
33721,
},
["Elixir of Mastery"] = {
33726,
},
["Adept's Elixir"] = {
54452,
},
["Power Infused Mushroom"] = {
33759,
},
["Dropping Fat Gnome and Little Elf"] = {
33744,
},
["Essence Infused Mushroom"] = {
33746,
},
["Everlasting Underspore Fronds"] = {
33770,
},
["Underspore Pod"] = {
33772,
},
["Burn"] = {
206680,
302242,
428661,
},
["Abacus of Violent Odds"] = {
33807,
},
["Launching Reaver Buster"] = {
33824,
},
["Talisman of the Alliance"] = {
33828,
},
["Cyclone Range Increase"] = {
33830,
},
["Dropping Heavy Bomb"] = {
33836,
},
["Using Steam Tonk Controller"] = {
45257,
},
["Singe"] = {
345705,
},
["Essence of Life"] = {
33953,
101290,
127914,
195008,
},
["Bury Pendant"] = {
33980,
},
["Blasting"] = {
33993,
},
["Precise Strikes"] = {
33994,
48847,
},
["Assault"] = {
33996,
60606,
60616,
},
["Major Healing"] = {
33999,
34010,
},
["The Arcanist's Stone"] = {
34000,
},
["Lesser Assault"] = {
34002,
},
["PvP Power"] = {
34003,
},
["Cat's Swiftness"] = {
34007,
},
["Major Stamina"] = {
34009,
62256,
},
["Soul Mirror"] = {
34063,
95007,
},
["Doubting Mind"] = {
273559,
},
["Unyielding Courage"] = {
34106,
},
["Ember Blast"] = {
343538,
},
["Place Belmara's Tome"] = {
34140,
},
["Place Dathric's Blade"] = {
34141,
},
["Place Luminrath's Mantle"] = {
34142,
},
["Place Cohlien's Hat"] = {
34144,
},
["Coalesce"] = {
393995,
},
["Forlorn Protection"] = {
34199,
},
["Endless Blessings"] = {
34210,
},
["Recharging Battery"] = {
34219,
},
["Collapse"] = {
234142,
},
["Call of the Nexus"] = {
34320,
},
["Weight Weapon"] = {
34340,
322761,
322763,
},
["Siphon Bloodgem"] = {
34367,
},
["Speak with Archmage Vargoth"] = {
34372,
},
["Detonating Rune Stones"] = {
34387,
},
["Brown Elekk"] = {
34406,
},
["Great Elite Elekk"] = {
34407,
},
["Shadow Armor"] = {
44631,
},
["Displacement"] = {
38351,
225823,
},
["Master Tactician"] = {
92188,
},
["Valor"] = {
34511,
40724,
144300,
},
["Fear Resistance 5"] = {
34514,
},
["Fear Resistance 8"] = {
34515,
},
["Nether Protection"] = {
34518,
},
["Time's Favor"] = {
34519,
},
["Elemental Power Extractor"] = {
34520,
},
["Burn Blood Elf Equipment"] = {
34526,
},
["Drakefist Hammer"] = {
265274,
},
["Dragonmaw"] = {
265276,
},
["Thunder"] = {
445822,
},
["Deep Thunder"] = {
265278,
},
["Love Struck"] = {
34584,
},
["Romulo's Poison"] = {
34586,
},
["Delicate Blood Garnet"] = {
34590,
},
["Karazhan Caster Robe"] = {
34598,
},
["Sunfury Disguise"] = {
34603,
},
["Adamantite Weightstone"] = {
34608,
},
["Hellfire Unyielding Blow Horn"] = {
34622,
},
["Scrap Reaver X6000"] = {
34630,
},
["Activate Kirin'Var Rune"] = {
34646,
},
["Administer Antidote"] = {
34665,
269938,
},
["Shadow Sight"] = {
170183,
283372,
},
["Recurring Power"] = {
34749,
},
["Badge of the Protector"] = {
34750,
},
["Magtheridon Melee Trinket"] = {
34774,
},
["Dark War Talbuk"] = {
34790,
},
["Red Hawkstrider"] = {
34795,
},
["Arcane Flurry"] = {
273265,
},
["Triangulation Point One"] = {
34830,
},
["Triangulation Point Two"] = {
34857,
},
["Summon a Warp Rift"] = {
34888,
},
["Warp Rifts - Gather Warp Nether"] = {
34893,
},
["Challenge Veraku"] = {
34895,
},
["Cobalt War Talbuk"] = {
34896,
},
["White War Talbuk"] = {
34897,
},
["Silver War Talbuk"] = {
34898,
},
["Tan War Talbuk"] = {
34899,
},
["Create Inquisitor's Crest"] = {
34990,
},
["Summon Ekkorash"] = {
34992,
},
["Purple Hawkstrider"] = {
35018,
1250370,
},
["Blue Hawkstrider"] = {
35020,
},
["Black Hawkstrider"] = {
35022,
},
["Swift Green Hawkstrider"] = {
35025,
},
["Swift Purple Hawkstrider"] = {
35027,
},
["Swift Warstrider"] = {
35028,
},
["Summon a Warp Rift in Void Ridge"] = {
35036,
},
["Band of the Eternal Defender"] = {
35077,
},
["Band of the Eternal Champion"] = {
35080,
},
["Band of the Eternal Sage"] = {
35083,
},
["Band of the Eternal Restorer"] = {
35086,
},
["Warp Measurement"] = {
35113,
},
["Silence Resistance 20%"] = {
35126,
},
["Bloodmaul Brutebane Stout"] = {
35129,
},
["Boom"] = {
400190,
},
["Throw Boom's Doom"] = {
35139,
},
["Mana Wyrmling"] = {
35156,
},
["Blessing of the Silver Crescent"] = {
35163,
194645,
},
["Essence of the Martyr"] = {
35165,
194637,
},
["Lust for Battle"] = {
35166,
194632,
194638,
},
["Demon Slayer"] = {
35175,
},
["Bandage"] = {
72925,
372009,
},
["Heat Wave"] = {
1315083,
},
["Brown Rabbit"] = {
35239,
},
["Place Surveying Marker"] = {
35246,
},
["Fel Zapper"] = {
35282,
},
["Gushing Wound"] = {
58279,
318272,
1227291,
},
["Opening Ethereum Prison"] = {
35349,
},
["Temporal Rift"] = {
35353,
},
["Inscription of Warding"] = {
35355,
},
["Protectorate Igniter"] = {
35372,
},
["Greater Inscription of Warding"] = {
35402,
},
["Inscription of Faith"] = {
35403,
},
["Greater Inscription of Faith"] = {
35404,
},
["Inscription of Discipline"] = {
35405,
},
["Greater Inscription of Discipline"] = {
35406,
},
["Inscription of Vengeance"] = {
35407,
},
["Seed of Revitalization"] = {
35413,
},
["Greater Inscription of Vengeance"] = {
35417,
},
["Inscription of the Knight"] = {
35432,
},
["Greater Inscription of the Knight"] = {
35433,
},
["Inscription of the Oracle"] = {
35434,
},
["Greater Inscription of the Oracle"] = {
35435,
},
["Inscription of the Orb"] = {
35436,
},
["Greater Inscription of the Orb"] = {
35437,
},
["Inscription of the Blade"] = {
35438,
},
["Greater Inscription of the Blade"] = {
35439,
},
["Inscription of Endurance"] = {
35441,
},
["Fury of the Dreghood Elders"] = {
35460,
},
["Drums of Panic"] = {
35474,
35538,
},
["Drums of War"] = {
35475,
310463,
},
["Drums of Battle"] = {
35476,
35543,
},
["Drums of Speed"] = {
35477,
35544,
},
["Drums of Restoration"] = {
35478,
35539,
},
["Cobrahide Leg Armor"] = {
35488,
35549,
},
["Clefthide Leg Armor"] = {
35489,
35555,
},
["Nethercobra Leg Armor"] = {
35490,
35554,
},
["Nethercleft Leg Armor"] = {
35495,
35557,
},
["Destroy"] = {
1270421,
1289909,
},
["Enchanted Felscale Leggings"] = {
35525,
},
["Enchanted Felscale Gloves"] = {
35526,
},
["Enchanted Felscale Boots"] = {
35527,
},
["Flamescale Boots"] = {
35528,
},
["Flamescale Leggings"] = {
35529,
},
["Reinforced Mining Bag"] = {
35530,
},
["Flamescale Belt"] = {
35531,
},
["Enchanted Clefthoof Leggings"] = {
35532,
},
["Enchanted Clefthoof Gloves"] = {
35533,
},
["Enchanted Clefthoof Boots"] = {
35534,
},
["Blastguard Pants"] = {
35535,
},
["Blastguard Boots"] = {
35536,
},
["Blastguard Belt"] = {
35537,
},
["Cobrascale Hood"] = {
35558,
},
["Cobrascale Gloves"] = {
35559,
},
["Windscale Hood"] = {
35560,
},
["Hood of Primal Life"] = {
35561,
},
["Gloves of the Living Touch"] = {
35562,
},
["Windslayer Wraps"] = {
35563,
},
["Living Dragonscale Helm"] = {
35564,
},
["Earthen Netherscale Boots"] = {
35567,
},
["Windstrike Gloves"] = {
35568,
},
["Netherdrake Helm"] = {
35572,
},
["Netherdrake Gloves"] = {
35573,
},
["Thick Netherscale Breastplate"] = {
35574,
},
["Whip Terrorfiend"] = {
35673,
},
["Placing Protectorate Disruptor"] = {
35683,
},
["Electro-Shock Therapy"] = {
35685,
},
["Opening Tyralius's Prison"] = {
35707,
},
["Gray Elekk"] = {
35710,
},
["Purple Elekk"] = {
35711,
},
["Great Green Elekk"] = {
35712,
},
["Great Blue Elekk"] = {
35713,
},
["Great Purple Elekk"] = {
35714,
},
["Throw Torch"] = {
35724,
45819,
69228,
72940,
214114,
254058,
265957,
268665,
273646,
273860,
331621,
430764,
443565,
1227633,
},
["Opening Ethereum Stasis Chamber"] = {
35725,
41267,
},
["Dropping Phase Disruptor"] = {
35734,
},
["Detonate Felcannon"] = {
35738,
},
["Close Burning Legion Gate"] = {
35739,
},
["Socrethar's Stone"] = {
35745,
},
["Take Dome Generator Reading"] = {
35755,
},
["Tag Subbued Talbuk"] = {
35771,
},
["Energy Field Modulator"] = {
35772,
},
["Arcane Tempest"] = {
304471,
},
["Blue Moth"] = {
35907,
},
["Red Moth"] = {
35909,
},
["Yellow Moth"] = {
35910,
},
["White Moth"] = {
35911,
},
["Inputting the Final Code"] = {
35936,
},
["Golden Dragonhawk Hatchling"] = {
36027,
},
["Red Dragonhawk Hatchling"] = {
36028,
},
["Silver Dragonhawk Hatchling"] = {
36029,
},
["Rina's Bough"] = {
36030,
},
["Blue Dragonhawk Hatchling"] = {
36031,
},
["Firefly"] = {
36034,
},
["Heartrazor"] = {
36041,
},
["Power of the Sun King"] = {
36070,
},
["Call Totem of Spirits"] = {
36107,
},
["World Breaker"] = {
36111,
},
["Light Earthforged Blade"] = {
36125,
},
["Windforged Rapier"] = {
36131,
},
["Stoneforged Claymore"] = {
36133,
},
["Stormforged Axe"] = {
36134,
},
["Skyforged Great Axe"] = {
36135,
},
["Lavaforged Warhammer"] = {
36136,
},
["Great Earthforged Hammer"] = {
36137,
},
["Dummy"] = {
279418,
},
["Clam Bar"] = {
36210,
},
["Air Strike"] = {
244161,
},
["Stormherald"] = {
265282,
},
["Rina's Diminution Powder"] = {
36310,
},
["The Seer's Presence"] = {
36314,
},
["Belt of Blasting"] = {
36315,
},
["Belt of the Long Road"] = {
36316,
},
["Boots of Blasting"] = {
36317,
},
["Boots of the Long Road"] = {
36318,
},
["Super Rocket Launch"] = {
36342,
},
["Belt of Natural Power"] = {
36349,
},
["Belt of Deep Shadow"] = {
36351,
},
["Belt of the Black Eagle"] = {
36352,
},
["Monsoon Belt"] = {
36353,
},
["Boots of Natural Grace"] = {
36355,
},
["Boots of Utter Darkness"] = {
36357,
},
["Boots of the Crimson Hawk"] = {
36358,
},
["Hurricane Boots"] = {
36359,
},
["Phalanx"] = {
36372,
},
["Summon Smoke Beacon"] = {
36374,
},
["Belt of the Guardian"] = {
36389,
},
["Red Belt of Battle"] = {
36390,
},
["Boots of the Protector"] = {
36391,
},
["Red Havoc Boots"] = {
36392,
},
["Mortal Shots"] = {
36413,
},
["Ultra Deconsolodation Zapper"] = {
36460,
},
["Speed Infusion"] = {
36479,
},
["Mental Protection Field"] = {
36480,
},
["Arcane Barrier"] = {
36481,
378019,
},
["Armor Disruption"] = {
36482,
},
["Infernal Protection"] = {
36488,
},
["Bladespire Clan Banner"] = {
36532,
},
["Boil Bleeding Hollow Blood"] = {
36546,
},
["Opening Coilskar Chest"] = {
36548,
},
["Crystal Combine"] = {
36565,
},
["Sightless Eye"] = {
254568,
},
["Tuber Whistle"] = {
36652,
},
["Netherflame Robe"] = {
36665,
},
["Netherflame Belt"] = {
36667,
},
["Netherflame Boots"] = {
36668,
},
["Lifeblood Leggings"] = {
36669,
},
["Lifeblood Belt"] = {
36670,
},
["Lifeblood Bracers"] = {
36672,
},
["Shadowcloth"] = {
36686,
},
["Fiery Warhorse"] = {
36702,
},
["Shock Barrier"] = {
337825,
},
["Arcane Disruption"] = {
49590,
},
["Bethod's Sword Challenge"] = {
36851,
},
["Area52 Transporter"] = {
36890,
},
["Lashh'an Channeling"] = {
36904,
},
["Signing Waiver"] = {
36923,
},
["Toshley's Station Transporter"] = {
36941,
},
["Swift Nether Drake"] = {
37015,
},
["Activate Legion Communicator"] = {
37020,
},
["Destroy Legion Hold Infernals"] = {
37055,
},
["Halaani Whiskey"] = {
37058,
},
["Planting Bundle of Bloodthistle"] = {
37062,
},
["Trachela's Carcass"] = {
37065,
},
["Blood Elf Illusion"] = {
37096,
160331,
},
["Crate Disguise"] = {
37097,
},
["Overcharge"] = {
84973,
},
["Power Up"] = {
291068,
},
["Protovoltaic Magneto Collector"] = {
37136,
},
["Imbue Crystal"] = {
37172,
},
["Armor Penetration"] = {
37173,
},
["Spell Damage"] = {
37197,
},
["The Decapitator"] = {
37208,
},
["Energized"] = {
38553,
},
["Crystal Control"] = {
37221,
37320,
37322,
37323,
},
["Improved Healing Surge"] = {
298690,
},
["Uttering the Words of Damnation"] = {
37236,
},
["Regain Mana"] = {
37247,
},
["Disrupt Summoning Ritual"] = {
37285,
},
["Druid Forms Trinket"] = {
37336,
},
["Power Converter"] = {
37346,
},
["Oscillating Frequency Scanner"] = {
37390,
},
["Summon Harbinger of the Raven"] = {
37426,
},
["Improved Mana Gems"] = {
37447,
},
["Open Doctor's Strongbox"] = {
37452,
},
["Healing"] = {
1223190,
},
["Spectrecles"] = {
37468,
37495,
39841,
},
["Soul Attraction"] = {
37475,
},
["Improved Shots"] = {
37507,
},
["Improved Battle Shout"] = {
37536,
},
["Mark of Light"] = {
1250582,
},
["Temporal Phase Modulator"] = {
37573,
},
["Illdari Bane"] = {
37649,
},
["Bonus Mana Regen"] = {
37655,
49622,
},
["Lightning Capacitor"] = {
37657,
},
["Elixir of Shadows"] = {
37678,
162358,
},
["Summon Fel Guard Hound"] = {
1269298,
},
["Healing Discount"] = {
37705,
},
["Search Poo"] = {
37822,
},
["Repolarized Magneto Sphere"] = {
37830,
},
["Unbanish Azaloth"] = {
37834,
},
["Ring of Arcane Shielding"] = {
37855,
},
["Cloak of Arcane Evasion"] = {
37873,
},
["Blessing of Faith"] = {
37877,
},
["Flameheart Bracers"] = {
37882,
},
["Flameheart Gloves"] = {
37883,
},
["Flameheart Vest"] = {
37884,
},
["Parachute"] = {
55001,
},
["Spill Blood"] = {
37898,
},
["Multi-Spectrum Light Trap"] = {
37899,
},
["Plant Spear"] = {
37904,
404841,
},
["Book of Fel Names"] = {
37906,
},
["Quench Illidari-Bane Blade"] = {
37984,
},
["Fire Breath"] = {
59197,
},
["Calling Kor'kron Wind Rider"] = {
38119,
},
["Throw Key"] = {
38134,
},
["Create Overseer Disguise"] = {
38156,
},
["Overseer Disguise"] = {
38157,
},
["Unyielding Knights"] = {
38164,
},
["Spin Nether-weather Vane"] = {
38170,
},
["Summon Spirit"] = {
38173,
272707,
},
["Blackwhelp Net"] = {
38177,
},
["Heat Mold"] = {
38202,
},
["Open Heavy Iron Portcullis"] = {
38214,
},
["Calling Wildhammer Gryphon Rider"] = {
38249,
},
["Open Eclipsion Chest"] = {
38273,
},
["The Blade's Song"] = {
38282,
},
["Destiny Fulfilled"] = {
38284,
},
["Santos' Blessing"] = {
38290,
},
["HoTs on Heals"] = {
38299,
},
["The Dark of Night"] = {
38307,
},
["Forgotten Knowledge"] = {
38319,
},
["Transformation - Blackwhelp"] = {
38318,
},
["Crit Threat Reduction Melee"] = {
38326,
},
["Crit Threat Reduction Spell"] = {
38327,
},
["Blessing of Life"] = {
38332,
},
["Bangle of Endless Blessings"] = {
38334,
},
["Place Ceremonial Incense"] = {
38336,
},
["Light Bleeding Hollow Torch"] = {
38345,
},
["Crit Proc Spell Damage"] = {
38347,
},
["Tidal Surge"] = {
280402,
},
["Huffer's Whistle"] = {
38362,
},
["Siphon Essence"] = {
40291,
101140,
244330,
},
["Placing Rocknail Flayer Carcass"] = {
38439,
},
["Energize Headpiece"] = {
38444,
},
["Felsworn Gas Mask"] = {
38448,
},
["Mashing Giblets Together"] = {
38453,
},
["Wildguard Breastplate"] = {
38473,
},
["Wildguard Leggings"] = {
38475,
},
["Wildguard Helm"] = {
38476,
},
["Iceguard Breastplate"] = {
38477,
},
["Iceguard Leggings"] = {
38478,
},
["Iceguard Helm"] = {
38479,
},
["Disrupt Dark Conclave Ritual"] = {
38482,
},
["Shaman Healing Surge Crit Chance"] = {
38501,
},
["The Frozen Eye"] = {
38503,
},
["The Natural Ward"] = {
38504,
},
["Sablemane's Sleeping Powder"] = {
38510,
},
["Increased Flash of Light Crit Chance"] = {
38522,
},
["Drake Essence"] = {
38543,
},
["Coax Marmot"] = {
38544,
},
["Improved Stealth"] = {
38552,
},
["Absorb Eye of Grillok"] = {
38554,
},
["Exorcism Feather"] = {
38606,
},
["Dire Pinfeather - Create Exorcism Feather"] = {
38612,
},
["Grishnath Orb - Create Exorcism Feather"] = {
38613,
},
["Create Primal Mooncloth Sample"] = {
38614,
},
["Attuning"] = {
38707,
254714,
373966,
},
["Rod of Purification"] = {
38736,
},
["Anger Camp Key"] = {
38746,
},
["Force of Neltharaku"] = {
38762,
},
["Opening Veil Skith Cage"] = {
38779,
},
["Spirit Calling Totem"] = {
38780,
},
["Druid Signal"] = {
38782,
},
["Unlocking Zuluhed's Chains"] = {
38790,
},
["Toy RC Mortar Tank"] = {
38842,
},
["Orb Collecting Totem"] = {
38862,
},
["Mok'Nathal Shortribs"] = {
38867,
},
["Crunchy Serpent"] = {
38868,
},
["Fel Regeneration Potion"] = {
38908,
38962,
},
["Mental Interference"] = {
38915,
},
["Fel Mana"] = {
38929,
},
["Fel Strength Elixir"] = {
38954,
38960,
},
["Fel Mana Potion"] = {
38961,
},
["Challenge from the Horde"] = {
39010,
},
["Shadow Wave"] = {
215089,
},
["Open Treasure Chest"] = {
39040,
},
["Crystal of Deep Shadows"] = {
39094,
},
["Activate Nether-wraith Beacon"] = {
39105,
},
["Booterang"] = {
40742,
},
["Drop Totem"] = {
39161,
},
["[DND]Rescue Wyvern"] = {
39163,
},
["Miniwing"] = {
39181,
},
["Create Anchorite Relic"] = {
39183,
},
["Sha'tari Torch"] = {
39189,
},
["Death's Door Fel Cannon"] = {
39219,
},
["Call Rexxar"] = {
39223,
},
["Call Sablemane"] = {
39224,
},
["Evergrove Wand"] = {
39226,
},
["Argussian Compass"] = {
39228,
},
["Fumping"] = {
39238,
39246,
},
["Summon Undead Dragon"] = {
39239,
},
["Summon Zeppit"] = {
39242,
},
["Cobalt Riding Talbuk"] = {
39315,
},
["Dark Riding Talbuk"] = {
39316,
},
["Silver Riding Talbuk"] = {
39317,
},
["Tan Riding Talbuk"] = {
39318,
},
["White Riding Talbuk"] = {
39319,
},
["Prayer Beads"] = {
39371,
},
["Aura of the Crusade"] = {
39438,
39440,
},
["Aura of Wrath"] = {
39442,
},
["Aura of Vengeance"] = {
39444,
},
["Aura of Madness"] = {
39446,
},
["Pounce"] = {
374484,
},
["Veiled Shadow Draenite"] = {
39466,
},
["Deadly Flame Spessarite"] = {
39467,
},
["Veiled Nightseye"] = {
39470,
},
["Deadly Noble Topaz"] = {
39471,
},
["Call for Salandria"] = {
39478,
},
["Call for Dornaa"] = {
39479,
},
["Blessings Deck"] = {
39480,
},
["Storms Deck"] = {
39481,
},
["Furies Deck"] = {
39483,
},
["Lunacy Deck"] = {
39484,
},
["Ashtongue Ruse"] = {
39527,
},
["Elixir of Major Fortitude"] = {
39625,
},
["Earthen Elixir"] = {
39626,
39637,
},
["Elixir of Draenic Wisdom"] = {
39627,
},
["Elixir of Ironskin"] = {
39628,
39639,
},
["Opening Ethereum Stasis Chamber Alpha"] = {
39629,
},
["Opening Mana-Tombs Stasis Chamber"] = {
39640,
},
["Opening Shaffar's Stasis Chamber"] = {
39677,
},
["Summon Goblin Tonk"] = {
39681,
},
["Summon Gnomish Tonk"] = {
39684,
},
["Bold Crimson Spinel"] = {
39705,
},
["Delicate Crimson Spinel"] = {
39706,
},
["Wolpertinger"] = {
39709,
},
["Brilliant Crimson Spinel"] = {
39711,
},
["Subtle Lionseye"] = {
39713,
},
["Flashing Crimson Spinel"] = {
39714,
},
["Solid Empyrean Sapphire"] = {
39715,
},
["Sparkling Empyrean Sapphire"] = {
39716,
},
["Stormy Empyrean Sapphire"] = {
39718,
},
["Smooth Lionseye"] = {
39720,
},
["Rigid Empyrean Sapphire"] = {
39721,
},
["Mystic Lionseye"] = {
39724,
},
["Sovereign Shadowsong Amethyst"] = {
39727,
},
["Shifting Shadowsong Amethyst"] = {
39728,
},
["Timeless Shadowsong Amethyst"] = {
39731,
},
["Inscribed Pyrestone"] = {
39733,
},
["Potent Pyrestone"] = {
39734,
},
["Glinting Shadowsong Amethyst"] = {
39736,
},
["Veiled Shadowsong Amethyst"] = {
39737,
},
["Deadly Pyrestone"] = {
39738,
},
["Regal Seaspray Emerald"] = {
39739,
},
["Radiant Seaspray Emerald"] = {
39740,
},
["Purified Shadowsong Amethyst"] = {
39741,
},
["Jagged Seaspray Emerald"] = {
39742,
},
["Augment Sight"] = {
39750,
},
["Call Cenarion Sparrowhawk"] = {
39793,
},
["Green Riding Nether Ray"] = {
39798,
},
["Red Riding Nether Ray"] = {
39800,
},
["Purple Riding Nether Ray"] = {
39801,
},
["Silver Riding Nether Ray"] = {
39802,
},
["Blue Riding Nether Ray"] = {
39803,
},
["Sparrowhawk Net"] = {
39810,
},
["Skyguard Blasting Charge"] = {
39844,
},
["Fused Wiring"] = {
39895,
},
["There's No Place Like Home"] = {
39937,
},
["Hurl Spine"] = {
39948,
69466,
},
["Relentless Earthstorm Diamond"] = {
39961,
},
["Thundering Skyfire Diamond"] = {
39963,
},
["Frost Grenade"] = {
39965,
},
["Blade's Edge Ogre Brew Keg"] = {
39980,
},
["Boots of Shackled Souls"] = {
39997,
},
["Greaves of Shackled Souls"] = {
40001,
},
["Waistguard of Shackled Souls"] = {
40002,
},
["Redeemed Soul Moccasins"] = {
40003,
},
["Redeemed Soul Wristguards"] = {
40004,
},
["Redeemed Soul Legguards"] = {
40005,
},
["Redeemed Soul Cinch"] = {
40006,
},
["Soulguard Slippers"] = {
40020,
},
["Soulguard Bracers"] = {
40021,
},
["Soulguard Leggings"] = {
40023,
},
["Soulguard Girdle"] = {
40024,
},
["Shadesteel Sabots"] = {
40033,
},
["Shadesteel Bracers"] = {
40034,
},
["Shadesteel Greaves"] = {
40035,
},
["Shadesteel Girdle"] = {
40036,
},
["Introspection"] = {
307531,
},
["Night's End"] = {
40060,
},
["Summon Raven God"] = {
40098,
},
["Molten Punch"] = {
163762,
},
["Throw Bomb"] = {
40160,
71024,
89892,
},
["Summon Fetish"] = {
40164,
},
["Ashes of Al'ar"] = {
40192,
},
["Possess Demon"] = {
40309,
},
["Lucky"] = {
40319,
40405,
59125,
389402,
},
["Vim'gol's Cantation"] = {
40328,
},
["Increased Stun Resist +10%"] = {
40386,
},
["Crow Discount"] = {
40389,
},
["Embers of Azzinoth"] = {
40393,
244193,
},
["Deep Meditation"] = {
40402,
},
["Illidan Tank Shield"] = {
40407,
},
["Unbreakable"] = {
244292,
},
["Priest Tier 6 Trinket"] = {
40438,
},
["Druid Tier 6 Trinket"] = {
40442,
},
["Blessing of Cenarius"] = {
420830,
},
["Protector's Vigor"] = {
40464,
244189,
},
["Warrior Tier 6 Trinket"] = {
40458,
},
["Rogue Tier 6 Trinket"] = {
40460,
},
["Shaman Tier 6 Trinket"] = {
40463,
},
["Serving Poisoned Mutton"] = {
40468,
},
["Paladin Tier 6 Trinket"] = {
40470,
},
["Black Temple Melee Trinket"] = {
40475,
},
["Warlock Tier 6 Trinket"] = {
40478,
},
["Mage Tier 6 Trinket"] = {
40482,
},
["Hunter Tier 6 Trinket"] = {
40485,
},
["Imp in a Bottle (object)"] = {
40527,
},
["Picnic"] = {
40530,
},
["Create Charged Crystal Focus"] = {
40548,
},
["Bananas"] = {
40549,
},
["Unstable Flask of the Bandit"] = {
40567,
},
["Unstable Flask of the Elder"] = {
40568,
},
["Unstable Flask of the Beast"] = {
40572,
},
["Unstable Flask of the Physician"] = {
40573,
},
["Unstable Flask of the Soldier"] = {
40575,
},
["Unstable Flask of the Sorcerer"] = {
40576,
},
["Willy"] = {
40613,
},
["Egbert"] = {
40614,
},
["Swiftness"] = {
191644,
},
["Peanut"] = {
40634,
},
["Arcane Beam"] = {
225826,
},
["Shadow Strike"] = {
253323,
},
["Heightened Reflexes"] = {
40729,
},
["Apexis Crystal Infusion"] = {
40744,
40747,
40748,
40749,
40752,
40753,
40754,
40755,
40756,
40757,
},
["Stitch Scales"] = {
40764,
40765,
40766,
40767,
},
["Zoom In"] = {
303011,
},
["Netherwing Ally"] = {
40811,
40815,
},
["Summon Banishing Portal"] = {
40817,
},
["Wrangling Rope"] = {
40856,
},
["Call Arthorn's Sparrowhawk"] = {
40889,
},
["Jab"] = {
454883,
470696,
},
["Malister's Frost Wand"] = {
40969,
},
["Bonus Healing"] = {
40971,
},
["Feknut's Firecrackers"] = {
40978,
},
["Stinker"] = {
40990,
},
["Enriched Terocone Juice"] = {
41031,
},
["Swiftsteel Bracers"] = {
41132,
},
["Swiftsteel Shoulders"] = {
41133,
},
["Dawnsteel Bracers"] = {
41134,
},
["Dawnsteel Shoulders"] = {
41135,
},
["Bracers of Renewed Life"] = {
41156,
},
["Shoulderpads of Renewed Life"] = {
41157,
},
["Swiftstrike Bracers"] = {
41158,
},
["Swiftstrike Shoulders"] = {
41160,
},
["Bindings of Lightning Reflexes"] = {
41161,
},
["Shoulders of Lightning Reflexes"] = {
41162,
},
["Living Earth Bindings"] = {
41163,
},
["Living Earth Shoulders"] = {
41164,
},
["Shabby Arakkoa Disguise"] = {
41181,
},
["Bracers of Nimble Thought"] = {
41205,
},
["Mantle of Nimble Thought"] = {
41206,
},
["Swiftheal Wraps"] = {
41207,
},
["Swiftheal Mantle"] = {
41208,
},
["Brute Cologne"] = {
41233,
},
["Teleport: Black Temple"] = {
41234,
1248491,
},
["Charged Crystal Focus"] = {
41237,
},
["Raven Lord"] = {
41252,
},
["Aviana's Purpose"] = {
41260,
},
["Aviana's Will"] = {
41262,
},
["Soul Cannon"] = {
41291,
},
["Time-Lost Figurine"] = {
41301,
},
["Blue Brew"] = {
41304,
},
["Red Brew"] = {
41306,
},
["Release Lucille"] = {
41423,
},
["Cauldron of Major Arcane Protection"] = {
41443,
},
["Cauldron of Major Fire Protection"] = {
41494,
},
["Cauldron of Major Frost Protection"] = {
41495,
},
["Cauldron of Major Nature Protection"] = {
41497,
},
["Cauldron of Major Shadow Protection"] = {
41498,
},
["Onyx Netherwing Drake"] = {
41513,
},
["Azure Netherwing Drake"] = {
41514,
},
["Cobalt Netherwing Drake"] = {
41515,
},
["Purple Netherwing Drake"] = {
41516,
},
["Veridian Netherwing Drake"] = {
41517,
},
["Violet Netherwing Drake"] = {
41518,
},
["Mark of Vashj"] = {
320291,
},
["Supreme Power of Shattrath"] = {
41611,
},
["Mighty Restoration of Shattrath"] = {
41610,
},
["Relentless Assault of Shattrath"] = {
41608,
},
["Fortification of Shattrath"] = {
41609,
},
["Wolpertinger Net"] = {
41621,
},
["Use Filled Brewfest Stein"] = {
41921,
41943,
41944,
41945,
41946,
},
["Elekk Dispersion Ray"] = {
41985,
},
["Fists of Fury"] = {
99439,
},
["Fury of the Crashing Waves"] = {
42083,
},
["Headless Horseman - Fire Extinguish (with missile)"] = {
42114,
},
["Headless Horseman - Create Fire Node"] = {
42118,
},
["Headless Horseman - Start Fire"] = {
42132,
},
["Beer Goggles"] = {
42156,
43944,
},
["Reflective Dust"] = {
42169,
},
["Silence Resistance 10%"] = {
42184,
},
["Protection"] = {
53763,
74207,
74234,
},
["Lunch for Kyle"] = {
42222,
},
["Repaired Diving Gear"] = {
42275,
},
["Salvage Wreckage"] = {
42287,
},
["PvP Trinket"] = {
42292,
},
["Combine Grimtotem Notes"] = {
42301,
},
["Open Blackhoof Cage"] = {
42323,
},
["Capture Raptor"] = {
42325,
},
["Water Bucket"] = {
42336,
},
["Raptor Bait"] = {
42338,
},
["Throw Bucket"] = {
42340,
257171,
},
["Throw Skull"] = {
276057,
334786,
},
["Burn Direhorn Post"] = {
42356,
},
["Murloc Costume"] = {
42365,
190824,
},
["Voodoo Skull"] = {
42383,
},
["Lay Wreath"] = {
42390,
},
["Throw Booze"] = {
42391,
},
["Petrov's Cluster Bombs"] = {
42406,
},
["Brogg's Totem"] = {
42411,
},
["Redeem Remains"] = {
42418,
},
["Plant Stonemaul Banner"] = {
42425,
},
["Drink!"] = {
42436,
},
["Plant Captured Totem"] = {
42452,
},
["Cast Ooze Zap When Energized"] = {
42489,
},
["Light Witchbane Torch"] = {
42521,
},
["Has Brewfest Mug"] = {
42533,
},
["Cloak of Darkness"] = {
42546,
},
["Don Julio's Heart"] = {
42558,
},
["Ever-burning Torch"] = {
42564,
},
["Kailee's Rose"] = {
42588,
},
["Crimson Sun"] = {
42589,
},
["Falling Star"] = {
42590,
},
["Stone of Blades"] = {
42591,
},
["Blood of Amber"] = {
42592,
},
["Facet of Eternity"] = {
42593,
},
["Sinister Squashling"] = {
42609,
},
["Nat Pagle's Fish Paste"] = {
42644,
},
["Ragesteel Shoulders"] = {
42662,
},
["Adamantite Weapon Chain"] = {
42687,
42688,
},
["Steelring's Foolproof Dynamite"] = {
42703,
},
["Dark Smash"] = {
220115,
},
["Shadowprowler's Chestguard"] = {
42731,
},
["Goblin Gumbo Kettle"] = {
42753,
},
["Goblin Gumbo"] = {
42760,
},
["Fishing Chair"] = {
42766,
},
["Release Plaguehound"] = {
42769,
},
["Create Pumpkin Treats (stackable)"] = {
42775,
},
["Spectral Tiger"] = {
42776,
},
["Swift Spectral Tiger"] = {
42777,
},
["Echo of Ymiron"] = {
42786,
43466,
},
["Feed Plaguehound"] = {
42788,
},
["Burn Body"] = {
42793,
},
["The Mark of Illidari"] = {
42801,
},
["Wyrmcaller's Horn"] = {
42817,
},
["Opening Gjalerbron Cage"] = {
42822,
},
["Opening Large Gjalerbron Cage"] = {
42836,
},
["Tricky Treat"] = {
44436,
},
["Giddyup!"] = {
42924,
},
["Executioner"] = {
42974,
},
["Opening Dragonflayer Cage"] = {
42981,
},
["Dismembering Corpse"] = {
43036,
},
["Westguard Command Insignia"] = {
43042,
},
["Spyglass"] = {
43051,
401432,
},
["Mark Cannon"] = {
43076,
},
["Vrykul Scroll of Ascension"] = {
43089,
},
["Winterhoof Emblem"] = {
43102,
},
["Plague Vial"] = {
43115,
},
["Tillinghast's Plague Canister"] = {
43157,
},
["Soul Infusion"] = {
345806,
345807,
},
["Tillinghast's Plagued Meat"] = {
43172,
},
["Plant Forsaken Banner"] = {
43178,
},
["Test Horn"] = {
43189,
},
["Place Ram Meat"] = {
43209,
},
["Target Rifle"] = {
43210,
},
["Combine Ram Meat"] = {
43214,
},
["Summon Plaguehound Tracker"] = {
43232,
},
["Burn Structure"] = {
43233,
},
["Use Grick's Bonesaw"] = {
43286,
},
["Throw Bottle"] = {
51661,
382038,
},
["Find Fish"] = {
43308,
},
["Vrykul Insult"] = {
43315,
},
["Shoot Plague"] = {
43333,
},
["Lurielle's Pendant"] = {
49624,
},
["Enchanted Ice Core"] = {
43354,
},
["Worg Disguise"] = {
43369,
},
["Filling Flask"] = {
43373,
43973,
},
["Mixing Blood"] = {
43972,
},
["Mixing Vrykul Blood"] = {
43375,
},
["Plague Spray"] = {
43381,
},
["Peppy's Special Mix"] = {
43386,
},
["Assemble Abomination"] = {
43392,
},
["Orehammer's Precision Bombs"] = {
43403,
},
["Throw Spear"] = {
137660,
},
["Create Book of Runes"] = {
43490,
},
["Steady Talasite"] = {
43493,
},
["Create Darkrune"] = {
43521,
},
["Throw Ice"] = {
56099,
},
["Heavy Copper Longsword"] = {
43549,
},
["Rune of Command"] = {
49859,
},
["Deactivate Runes"] = {
43666,
},
["Amani War Bear"] = {
43688,
},
["Compare Runes"] = {
43692,
},
["Toothy"] = {
43697,
},
["Muckbreath"] = {
43698,
},
["Fishing Hat Lure"] = {
43699,
128587,
},
["Skullfish Soup"] = {
43707,
},
["Diabolic Remedy"] = {
43710,
},
["Mojo Madness"] = {
43712,
},
["Hardened Skin"] = {
43713,
71586,
},
["Call of the Berserker"] = {
43716,
},
["Kaliri Stew"] = {
43718,
},
["Enlightened"] = {
1236652,
},
["Demon Broiled Surprise"] = {
43723,
},
["Spiritual Soup"] = {
43724,
},
["Electrified"] = {
43730,
},
["Remove Amani Curse"] = {
43732,
},
["Stormchops"] = {
43758,
},
["Broiled Bloodfin"] = {
43761,
},
["Spicy Hot Talbuk"] = {
43765,
},
["Grappling Hook"] = {
268431,
291506,
458201,
},
["Pet Treat"] = {
43771,
142205,
},
["Kibler's Bits"] = {
43772,
},
["Delicious Chocolate Cake"] = {
43779,
},
["Brewfest Pony Keg"] = {
43808,
},
["Charm of the Bloodletter"] = {
43816,
},
["Charm of Mighty Mojo"] = {
43818,
},
["Charm of the Witch Doctor"] = {
43820,
},
["Charm of the Raging Defender"] = {
43822,
},
["Frostmourne"] = {
43827,
},
["Increase Health"] = {
218194,
},
["Hammer of Righteous Might"] = {
43846,
},
["Headless Horseman Laugh"] = {
43873,
},
["Scourging Crystal Controller"] = {
50133,
},
["Brewfest Ram"] = {
43899,
},
["Swift Brewfest Ram"] = {
43900,
},
["Cenarion War Hippogryph"] = {
43927,
},
["Fresh Barbfish Bait"] = {
43955,
},
["Feathered Charm"] = {
43969,
},
["Death by Voodoo Gnome"] = {
43995,
98275,
},
["Using Vrykul Harpoon Gun"] = {
44002,
},
["Boosters"] = {
316042,
},
["Starcatcher"] = {
44010,
},
["Pirate Disguise"] = {
44018,
},
["Has Ball"] = {
44021,
},
["Tremendous Fortitude"] = {
44055,
55915,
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
["Relay Race - Has Portable Keg"] = {
44066,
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
["Placing Alliance Banner"] = {
44117,
},
["Lesser Cosmic Essence"] = {
44122,
},
["Greater Cosmic Essence"] = {
44123,
},
["Rocket Launch"] = {
46567,
},
["Turbo-Charged Flying Machine"] = {
44151,
},
["Flying Machine"] = {
44153,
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
57324,
57326,
57328,
57331,
57333,
57335,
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
58067,
59227,
64354,
95197,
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
124239,
124240,
124241,
124242,
124243,
124245,
124246,
124247,
124248,
124249,
125073,
125074,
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
296453,
297042,
297043,
297044,
297045,
297050,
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
398453,
403012,
428639,
428654,
428657,
454087,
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
473166,
1219187,
1227060,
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
1232925,
1232926,
1232927,
1232928,
1269305,
},
["Jack-o'-Lanterned!"] = {
44212,
},
["Has Large Jack-o'-Lantern LOOT"] = {
44245,
},
["Breathing Tube"] = {
50002,
},
["Buoy"] = {
208890,
},
["Improved Psychic Scream"] = {
44297,
},
["Improved Crusader Strike"] = {
44300,
},
["Reduced Blink GCD"] = {
44301,
},
["Merciless Nether Drake"] = {
44744,
},
["Hawk Hunting"] = {
44323,
44407,
50019,
},
["Pint-Sized Pink Pachyderm"] = {
44369,
},
["Field Repair Bot 110G"] = {
44389,
44391,
},
["Blackout"] = {
219694,
},
["Shoveltusk Soup"] = {
44438,
},
["Tasty Reef Fish"] = {
44454,
},
["Recovery Diver's Potion"] = {
44467,
},
["Mighty Health"] = {
44492,
},
["Gatherer"] = {
44506,
},
["Exceptional Versatility"] = {
44510,
74231,
74237,
},
["Greater Assault"] = {
44513,
44575,
60763,
},
["Icebreaker"] = {
44524,
},
["Greater Fortitude"] = {
44528,
},
["Dark Iron Alcohol"] = {
44540,
},
["Exceptional Intellect"] = {
44555,
},
["Lifeward"] = {
44576,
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
},
["Greater Blasting"] = {
44612,
},
["Icewalker"] = {
60623,
},
["Giant Slayer"] = {
44621,
},
["Super Stats"] = {
44623,
},
["Armsman"] = {
44625,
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
["Flying Reindeer"] = {
44655,
},
["Place Kael's Standard"] = {
44740,
},
["Snowflakes"] = {
44755,
},
["Glove Reinforcements"] = {
44769,
},
["Chaotic Skyfire Diamond"] = {
44794,
},
["Throw Ball"] = {
110557,
465265,
},
["Eating"] = {
455289,
},
["Bash'ir Phasing Device"] = {
44856,
},
["Living Flare"] = {
44879,
},
["Charm Ravager"] = {
44881,
},
["Fel Siphon"] = {
44937,
},
["Place Pirate Flag"] = {
44942,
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
["Quest - Sunwell Daily - Crystal Ward Credit"] = {
44969,
},
["Converting Sentry"] = {
44997,
},
["Holiday Drink"] = {
45019,
45020,
},
["Hot Apple Cider"] = {
45022,
},
["Impale Emissary"] = {
45030,
},
["Legion Teleporter"] = {
45038,
},
["Power Circle"] = {
45042,
},
["Mad Alchemist's Potion"] = {
45051,
45061,
},
["Disdain"] = {
45354,
},
["Augment Pain"] = {
45054,
},
["Evasive Maneuvers"] = {
45057,
},
["Vessel of the Naaru"] = {
45059,
45064,
},
["Arcane Charges"] = {
45072,
},
["Tiny Sporebat"] = {
45082,
},
["Romantic Picnic"] = {
45094,
},
["Orb of Murloc Control"] = {
45109,
},
["Quest - Sunwell Daily - Ship Bombing Run Bomb"] = {
45115,
},
["Bag of Many Hides"] = {
45117,
},
["Rocket Chicken"] = {
45125,
},
["Dragon Kite"] = {
45127,
},
["Throw Paper Zeppelin"] = {
45129,
65357,
},
["Create Paper Airplane, Zeppelin"] = {
45131,
},
["Throw Paper Flying Machine"] = {
45133,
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
["Throw Firework"] = {
45153,
},
["Golden Pig"] = {
45174,
},
["Silver Pig"] = {
45175,
},
["Sample Ley Line Field"] = {
45191,
},
["Fireblast"] = {
60871,
},
["Shadow Blades"] = {
253263,
},
["The King's Empty Conch"] = {
45274,
},
["King Mrgl-Mrgl's Spare Suit"] = {
45278,
},
["Returning Vrykul Artifact"] = {
45323,
},
["Item - T7 Melee Trinket Base"] = {
45355,
},
["Empower"] = {
190668,
},
["Bloodberry"] = {
45373,
},
["Festival Fire Breathing"] = {
45385,
},
["Blessed Weapon Coating"] = {
45395,
},
["Righteous Weapon Coating"] = {
45397,
},
["Calculate Seismic Readings"] = {
45414,
},
["Feet of Flame"] = {
45416,
},
["Summer Flower Shower"] = {
45417,
},
["Fire Dancing"] = {
45418,
},
["Brazier of Dancing Flames"] = {
45426,
},
["Opening Arcane Prison"] = {
45441,
},
["Ragefist's Torch"] = {
45474,
},
["Light's Wrath"] = {
208011,
214858,
},
["Sunwell Exalted Caster Neck"] = {
45481,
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
["Planting Seaforium Depth Charge"] = {
45503,
},
["Free Kaskala Spirit"] = {
45504,
},
["Complete Ancestor Ritual"] = {
45536,
},
["Heavy Frostweave Bandage"] = {
45546,
},
["Succulent Orca Stew"] = {
45547,
},
["Great Feast"] = {
57301,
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
["Poached Northern Sculpin"] = {
45567,
},
["Firecracker Salmon"] = {
45568,
},
["Imperial Manta Steak"] = {
45570,
},
["Spicy Blue Nettlefish"] = {
45571,
},
["Throw Gnomish Grenade"] = {
45583,
},
["Imperean's Primal"] = {
45594,
},
["Kaganishu's Fetish"] = {
45606,
},
["Arcane Chains"] = {
45611,
},
["Shroud of the Scourge"] = {
45614,
},
["Neural Needle"] = {
45634,
},
["Place Sage Aeire's Totem"] = {
45653,
},
["Crafty's Ultra-Advanced Proto-Typical Shortening Blaster"] = {
51912,
},
["Use Tuskarr Torch"] = {
45692,
},
["Captain Rumsey's Lager"] = {
45694,
45695,
},
["Truesilver Fishing Line"] = {
45697,
},
["Call of the Ancient Mariner"] = {
45703,
},
["Throw Ground Flower"] = {
45729,
},
["Sharpened Fish Hook"] = {
45731,
},
["Plant Warsong Banner"] = {
45742,
},
["Warsong Orc Disguise"] = {
45759,
},
["Void Shatter"] = {
45765,
},
["Throw Beryl Shield Detonator"] = {
45780,
},
["Unlocking Scourge Cage"] = {
45807,
},
["Highmesa's Cleansing Seeds"] = {
45834,
},
["Bixie's Inhibiting Powder"] = {
45835,
},
["Survey Sinkholes"] = {
45853,
},
["Ride Kodo"] = {
45875,
},
["Searing Scorchling"] = {
45890,
},
["Open Gurgleboggle's Bauble"] = {
45932,
},
["Open Burblegobble's Bauble"] = {
45933,
},
["Summon Alluvius"] = {
45942,
},
["Signal Alliance"] = {
45958,
},
["Re-Cursive Transmatter Injection"] = {
45980,
},
["Collect Oil"] = {
45990,
},
["Bloodspore Ruination"] = {
45995,
46010,
},
["Darkness"] = {
361628,
397309,
397310,
397311,
},
["Summon Shake-n-Quake"] = {
46017,
},
["The Ultrasonic Screwdriver"] = {
46023,
},
["Righteous Vision"] = {
46078,
},
["Place Fake Fur"] = {
46085,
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
["Hard Khorium Battleplate"] = {
46144,
},
["Pet Biscuit"] = {
46168,
},
["Scuttle Wrecked Flying Machine"] = {
46171,
},
["X-51 Nether-Rocket"] = {
46197,
},
["X-51 Nether-Rocket X-TREME"] = {
46199,
},
["Smash Mammoth Trap"] = {
46201,
},
["Goblin Weather Machine"] = {
46203,
},
["Multiphase Goggles"] = {
46273,
},
["Take Multiphase Reading"] = {
46281,
},
["Crab Disguise"] = {
46337,
},
["Summon Jenny"] = {
46338,
},
["Smelt Hardened Khorium"] = {
46353,
},
["Reinforced Net"] = {
46361,
},
["Blow Cenarion Horn"] = {
46368,
},
["Plant Windsoul Totem"] = {
46379,
},
["Cure Caribou Hide"] = {
46387,
},
["Quick Dawnstone"] = {
46403,
},
["Forceful Talasite"] = {
46405,
},
["Power of the Storm"] = {
46432,
},
["Snarly"] = {
46425,
},
["Chuck"] = {
46426,
},
["The Greatmother's Soulcatcher"] = {
46485,
},
["Activate Interdimensional Refabricator"] = {
46547,
},
["Burn Grain"] = {
46574,
},
["Deathfrost"] = {
46578,
},
["Ninja Grenade [PH]"] = {
46590,
},
["Eternal Earthstorm Diamond"] = {
46597,
},
["Phoenix Hatchling"] = {
46599,
},
["Ember Skyfire Diamond"] = {
46601,
},
["Drake Harpoon"] = {
46607,
},
["Swift White Hawkstrider"] = {
46628,
},
["Frostscythe"] = {
46643,
372331,
},
["Huge Snowball"] = {
46661,
},
["Charred Bear Kabobs"] = {
46684,
},
["Juicy Bear Burger"] = {
46688,
},
["Rocket Boots Xtreme Lite"] = {
46697,
},
["Requires No Ammo"] = {
46699,
},
["Breaking"] = {
46700,
},
["Fling torch"] = {
46747,
},
["Open Arcane Prison"] = {
46760,
},
["Liquid Fire of Elune"] = {
46770,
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
},
["Activate Power Focus"] = {
46793,
},
["Quest - Borean Tundra - Set Explosives Cart"] = {
46797,
},
["Regal Talasite"] = {
46803,
},
["Wrath of Elune"] = {
202911,
202916,
},
["Pure Death of Shattrath"] = {
46837,
},
["Blinding Light of Shattrath"] = {
46839,
},
["Raelorasz' Flare"] = {
46849,
},
["Red Firework Rocket"] = {
47004,
},
["Throw Boulder"] = {
47005,
},
["Reconstruct Journal"] = {
47039,
},
["Assemble Cage"] = {
47042,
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
["Runic Keystone"] = {
47058,
},
["Surge Needle Teleporter"] = {
47097,
},
["Summon Drakuru's Image"] = {
47110,
},
["Totemic Beacon"] = {
47129,
},
["Deploy Seismograph"] = {
47130,
},
["Tu'u'gwar's Bait"] = {
47159,
},
["Converting Harvest Collector"] = {
47166,
},
["Impale Leviroth"] = {
47170,
},
["Burninate"] = {
47207,
},
["Runic Infusion"] = {
47215,
48846,
},
["Foaming Rage"] = {
47217,
},
["Fizzcrank Practice Parachute"] = {
47228,
},
["Burning Letter"] = {
47256,
},
["Summon Lurid"] = {
47276,
},
["Collecting Black Blood of Yogg-Saron"] = {
47291,
},
["Warsong Battle Standard"] = {
47304,
},
["Potent Explosive Charge"] = {
47305,
},
["Has Dark Brewmaiden's Brew"] = {
47331,
},
["Dark Brewmaiden's Brew"] = {
47371,
},
["Ley Line Focus Control Ring"] = {
47374,
},
["Kurun's Blessing"] = {
47394,
},
["Unlocking Anub'ar Prison"] = {
47412,
},
["Call Kor'kron War Rider"] = {
47423,
},
["Undigestible"] = {
47430,
},
["Capture Jormungar Spawn"] = {
47431,
},
["Scrape Corrosive Spit"] = {
47435,
},
["Summon Tuskarr Tribesman"] = {
47455,
},
["Ley Line Focus Control Amulet"] = {
47469,
},
["Summon Mole Machine"] = {
265404,
},
["Sense Demons"] = {
47524,
},
["Bark of the Walkers"] = {
47530,
},
["Draw Power"] = {
47542,
},
["Dispersion"] = {
373016,
397275,
397276,
397278,
},
["Gavrock's Runebreaker"] = {
47604,
},
["Wildlife Inoculation"] = {
47627,
},
["Ley Line Focus Control Talisman"] = {
47634,
},
["Mighty Stamina"] = {
47672,
},
["Bang Gongs"] = {
47701,
},
["Unholy Union"] = {
47702,
},
["Frost Draw"] = {
47722,
},
["Gravity Well"] = {
89496,
},
["Roll Dice"] = {
47770,
},
["Roll 'dem Bones"] = {
47776,
95214,
},
["Blow Snow"] = {
47778,
},
["Summon War Golem"] = {
47794,
},
["Towering Rage"] = {
47806,
},
["Healing Focus"] = {
47807,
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
["Exceptional Mana Oil"] = {
47904,
},
["Summon Charged War Golem"] = {
47910,
},
["Call Xink's Shredder"] = {
47919,
},
["Stunned"] = {
1222735,
},
["Destroy Power Core"] = {
47935,
},
["Blood of Loguhn"] = {
47970,
},
["Magic Broom"] = {
47977,
},
["Open Dun Argol Cage"] = {
47978,
},
["Ley Line Attunement Crystal"] = {
48021,
},
["Headless Horseman's Mount"] = {
48025,
},
["Black War Elekk"] = {
48027,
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
},
["Use Camera"] = {
48046,
},
["Imbue Offering"] = {
48052,
},
["Place Offering"] = {
50564,
121172,
},
["Summon Offering Bunny"] = {
48061,
},
["Iron Rune Overseer Disguise"] = {
48064,
},
["Scroll of Recall"] = {
48129,
60320,
60321,
},
["Blessing of the Light"] = {
220058,
},
["Flask of Blight"] = {
48188,
},
["Sampling Energy"] = {
48218,
},
["Rogues Deck"] = {
48221,
48234,
48235,
},
["Swords Deck"] = {
48239,
48240,
48242,
48244,
},
["Prototype Neural Needle"] = {
48252,
},
["Death's Advance"] = {
441751,
441752,
},
["Container of Rats"] = {
48268,
},
["Onslaught Riding Crop"] = {
48290,
},
["Summon Grom'thar the Thunderbringer"] = {
48328,
},
["Going Ape!"] = {
48332,
},
["Siegesmith Bombs"] = {
48345,
},
["Tua'kea's Breathing Bladder"] = {
48359,
},
["Call Wintergarde Gryphon"] = {
48388,
},
["Carrot on a Stick"] = {
48401,
},
["Spirit of Competition"] = {
48406,
},
["Essence of Competition"] = {
48408,
},
["Levine Family Termites"] = {
48427,
},
["Apothecary's Burning Water"] = {
48455,
},
["Verdant Torch"] = {
48481,
},
["Ashes of Vordrassil"] = {
48549,
},
["High Executor's Branding Iron"] = {
48603,
},
["Overclock"] = {
446764,
},
["Collecting Strange Ore"] = {
48625,
},
["Banshee's Magic Mirror"] = {
48679,
},
["Pet Toy - Fetch Ball - Throw Ball"] = {
48650,
173368,
173388,
173409,
},
["Imbue Power"] = {
300968,
},
["Destructive Ward"] = {
48711,
},
["Rod of Compulsion"] = {
48712,
},
["Rope Pet Leash"] = {
48722,
},
["Quarterflash's Homing Bot"] = {
48731,
},
["Winterfin First Responder"] = {
48739,
},
["Planting Wintergarde Mine Bomb"] = {
48741,
},
["Neltharion's Flame"] = {
48790,
},
["Cast Net"] = {
48794,
},
["Runic Healing Injector"] = {
48807,
67489,
},
["Renew Skirmisher"] = {
48812,
},
["Kill Credit"] = {
156630,
228175,
314808,
319926,
331854,
345728,
369381,
369383,
372732,
},
["Renew Infantry"] = {
48845,
},
["Feral Fury"] = {
48848,
},
["Healing Purity"] = {
48855,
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
["Swift Zhevra"] = {
48954,
49322,
},
["Call of the Duskbringer"] = {
140453,
},
["Burn Corpse"] = {
48974,
58515,
85555,
136711,
},
["Sparkling Smile"] = {
49007,
},
["Out of Body Experience"] = {
49097,
},
["Raise Ghoul"] = {
217050,
},
["Tranquilizer Dart"] = {
49134,
286378,
465183,
474272,
1217095,
},
["Perpetual Instability"] = {
49163,
},
["Vengeful Nether Drake"] = {
49193,
},
["Create Eternal Air"] = {
49234,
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
["Dangle Wild Carrot"] = {
49266,
},
["Scare Highland Mustang"] = {
49319,
},
["Call Emerald Drake"] = {
49345,
},
["Planting Ruby Acorn"] = {
49349,
},
["Crashin' Thrashin' Racer Controller"] = {
49352,
},
["Brewfest Riding Kodo"] = {
49378,
},
["Great Brewfest Kodo"] = {
49379,
},
["Call Amber Drake"] = {
49461,
},
["Call Ruby Drake"] = {
49462,
},
["Sober Up"] = {
177784,
},
["Eagle Eyes"] = {
49546,
},
["Skytalon Molts"] = {
49566,
},
["Death Grip"] = {
361126,
397224,
397225,
397226,
},
["Seeds of Nature's Wrath"] = {
49587,
},
["Brave's Flare"] = {
49625,
},
["Sergeant's Flare"] = {
49634,
},
["Onslaught Gryphon Reins"] = {
49642,
},
["Dress Shoes"] = {
49677,
},
["Experimental Mixture"] = {
49736,
},
["Rocket-Propelled Goblin Grenade"] = {
49761,
},
["Zelig's Vision"] = {
49817,
},
["Using Direbrew's Remote"] = {
49844,
},
["Slimed!"] = {
433647,
},
["Hourglass of Eternity"] = {
49890,
60808,
},
["Ethereal Soul-Trader"] = {
49964,
},
["Blood Oath"] = {
50141,
},
["Fancy Sunglasses"] = {
50009,
},
["Drop Mummy"] = {
50032,
},
["Summon Pumpkin Soldiers"] = {
50070,
177944,
},
["Awakening Rod"] = {
50165,
},
["Worg's Blood"] = {
50166,
},
["Mycah's Botanical Bag"] = {
50194,
},
["Cosmetic - Right Hand Sparkle"] = {
50200,
},
["Path of Illidan"] = {
50247,
},
["Blood Draw"] = {
50251,
},
["Nimble Fingers"] = {
50261,
},
["Quickness of the Sailor"] = {
50263,
},
["Throw Relic"] = {
50282,
},
["Summon Disco Ball"] = {
50317,
},
["Vrykul Harpoon Control"] = {
50331,
},
["Combine Golem Schematics"] = {
50342,
},
["Ethereal Liqueur"] = {
50369,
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
["Anti-Magic Zone"] = {
361629,
397306,
397307,
397308,
},
["Ethereal Essence Sphere"] = {
50477,
},
["Tether to the Plane of Water"] = {
50632,
},
["Haliscan Jacket"] = {
50644,
},
["Haliscan Pantaloons"] = {
50647,
},
["Resuscitate"] = {
50662,
},
["Modified Mojo"] = {
50706,
},
["Apple Crush"] = {
50749,
},
["Fate Rune of Primal Energy"] = {
50781,
},
["Murliver Oil"] = {
50809,
},
["Blood Boil"] = {
229102,
},
["Zul'Drak Rat"] = {
50894,
},
["Jormungar Leg Armor"] = {
50901,
},
["Nerubian Leg Armor"] = {
50902,
},
["Wyrmscale Leg Armor"] = {
50913,
},
["Beast Protection"] = {
50929,
},
["Frosthide Leg Armor"] = {
60581,
},
["Icescale Leg Armor"] = {
60582,
},
["Trapper's Traveling Pack"] = {
50970,
},
["Mammoth Mining Bag"] = {
50971,
},
["Grizzled Hat"] = {
55248,
},
["Cap of the North"] = {
55247,
},
["The Rugged Marksman"] = {
55245,
},
["Scared Softknuckle"] = {
50979,
},
["Sulfuron Slammer"] = {
50986,
},
["Dark Matter"] = {
65025,
},
["Milling"] = {
210219,
295356,
},
["Dire Brew"] = {
51010,
},
["Throw Ingredient"] = {
1276072,
},
["Have Knotroot"] = {
51047,
},
["Have Pickled Eagle Egg"] = {
51056,
},
["Have Speckled Guano"] = {
51058,
},
["Have Withered Batwing"] = {
51060,
},
["Have Seasoned Slider Cider"] = {
51063,
},
["Have Pulverized Gargoyle Teeth"] = {
51065,
},
["Have Muddy Mire Maggot"] = {
51068,
},
["Have Spiky Spider Egg"] = {
51070,
},
["Shadow Barrage"] = {
395758,
397673,
397675,
397677,
},
["Have Hairy Herring Head"] = {
51075,
},
["Have Putrid Pirate Perspiration"] = {
51078,
},
["Have Icecrown Bottled Water"] = {
51080,
},
["Have Wasp's Wings"] = {
51082,
},
["Have Prismatic Mojo"] = {
51084,
},
["Have Raptor Claw"] = {
51086,
},
["Have Amberseed"] = {
51088,
},
["Have Burning Ice"] = {
51090,
},
["Have Shrunken Dragon's Claw"] = {
51092,
},
["Have Chilled Serpent Mucus"] = {
51094,
},
["Have Crystallized Hogsnot"] = {
51096,
},
["Have Crushed Basilisk Crystals"] = {
51098,
},
["Have Trollbane"] = {
51101,
},
["Have Frozen Spider Ichor"] = {
51104,
},
["Summon Coyote Spirit"] = {
51149,
},
["Place Skyreach Crystals"] = {
51151,
},
["Tangled Skein Thrower"] = {
51165,
},
["Summon Goregek the Bristlepine Hunter"] = {
51186,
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
["Use Soo-rahm's Incense"] = {
51210,
},
["Place Banner"] = {
51247,
156222,
},
["Incinerate Corpse"] = {
51276,
},
["Sandfern Disguise"] = {
51319,
},
["Shoot RJR"] = {
51330,
},
["Dig For Treasure"] = {
51333,
},
["Venture Company Beatdown!"] = {
51346,
51352,
},
["Venture Company Beatdown"] = {
51349,
51359,
},
["Harpoon Launcher"] = {
51355,
},
["Sledding"] = {
51358,
},
["Toss Grenade"] = {
51381,
},
["Ritual Crystal Key"] = {
51404,
},
["Big Battle Bear"] = {
51412,
},
["Venomous Breath Aura"] = {
51414,
},
["Thunderstorm"] = {
372532,
397265,
397266,
397267,
},
["Party G.R.E.N.A.D.E."] = {
51510,
},
["Dark Arctic Leggings"] = {
51569,
},
["Dark Arctic Chestpiece"] = {
51570,
},
["Taunt Flag Targeting"] = {
51640,
},
["Apply Harness"] = {
51659,
},
["Nether Ray Fry"] = {
51716,
},
["Emblazon Runeblade"] = {
51737,
51769,
},
["Screams of the Dead"] = {
214798,
214817,
},
["Static Discharge"] = {
245745,
},
["Lost Soul"] = {
333801,
},
["Complete Tenris Mirkblood Quest (ITEM)"] = {
51812,
},
["Typhoon"] = {
91341,
144205,
371793,
},
["Freya's Ward"] = {
51845,
},
["Vampiric Batling"] = {
51851,
},
["Kick Nass"] = {
51866,
},
["Whisker of Har'koa"] = {
51895,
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
["Offer Jungle Punch"] = {
51962,
},
["Tormentor's Incense"] = {
51964,
},
["Scourge Disguise"] = {
51966,
},
["Jormungar Slime"] = {
51978,
},
["Far-Seeing Eyes"] = {
51985,
},
["Ethereal Mutagen"] = {
52009,
},
["Summon Bowl"] = {
52023,
},
["The Etymidian's Call"] = {
52066,
},
["Ahunae's Knife"] = {
52090,
},
["Darkmoon Eye"] = {
132789,
},
["Bat Net"] = {
52151,
},
["Don Carlos' Famous Hat"] = {
52172,
},
["Squish"] = {
313033,
},
["Dilute Blight Cauldron"] = {
52227,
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
["Summon Kartak"] = {
52276,
},
["Take Sputum Sample"] = {
52308,
},
["Place Charges"] = {
52315,
},
["Summon Soo-holu"] = {
52333,
},
["Hurl Boulder"] = {
55818,
},
["Quetz'lun's Ritual"] = {
52366,
},
["Place Seaforium Charge"] = {
52410,
},
["Carrying Seaforium"] = {
52418,
66271,
},
["Deflection"] = {
52420,
},
["Gift of the Harvester"] = {
52481,
},
["Medallion of Mam'toth"] = {
52596,
},
["Frosty"] = {
52615,
170225,
170293,
},
["Void Shield"] = {
177268,
},
["Tiki Hex Remover"] = {
52655,
},
["Yara's Sword"] = {
52668,
},
["Tiki Dervish Ceremony"] = {
52669,
},
["Drek'Maz's Tiki"] = {
52673,
},
["Tiri's Magical Incantation"] = {
52674,
},
["Teleporter Scepter Aura"] = {
52678,
},
["Noth's Special Brew"] = {
52697,
},
["Lightning Charged"] = {
202887,
},
["Bracers of Shackled Souls"] = {
52733,
},
["Darkmender's Tincture"] = {
52741,
},
["Persuasive Strike"] = {
52781,
},
["Key of Warlord Zol'Maz"] = {
52815,
},
["Victory"] = {
96908,
97121,
},
["Song of Wind and Water"] = {
52892,
},
["Song of Cleansing"] = {
52941,
},
["Prophet of Akali Convocation"] = {
52956,
},
["Gather Suntouched Water"] = {
52963,
},
["Create Suntouched Heartblood"] = {
52967,
},
["Blood Rejek's Sword"] = {
52992,
},
["Duel Flag"] = {
1269623,
},
["Horn of Fecundity"] = {
53020,
},
["Crusader Parachute"] = {
53031,
},
["Didgeridoo of Contemplation"] = {
53038,
},
["Kungaloosh"] = {
53056,
},
["Cover"] = {
53061,
},
["Spike Bomb"] = {
53075,
},
["Volatile Trap"] = {
53079,
},
["Ensnaring Trap"] = {
53078,
},
["Mini Tyrael"] = {
53082,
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
["Call of the Frostbrood"] = {
53173,
},
["Apocalypse"] = {
202618,
214839,
},
["Saronite Grenade"] = {
54466,
},
["Crystal of the Frozen Grip"] = {
53279,
},
["Crystal of the Violent Storm"] = {
53286,
},
["Crystal of Unstable Energy"] = {
53287,
},
["Ghostly Skull"] = {
53316,
},
["Throw Wolf Bait"] = {
53326,
},
["Strength of the Frenzyheart"] = {
53355,
},
["Power of the Great Ones"] = {
53371,
},
["Thunderbrew's Hard Ale"] = {
53373,
},
["Mix Secret Strength of the Frenzyheart"] = {
53392,
},
["Energize Polished Crystal"] = {
53416,
},
["Arcanite Ripper"] = {
53440,
},
["WotLK Prologue Frozen Shade Summon Aura"] = {
53459,
},
["Dart"] = {
259758,
},
["Wrath Elixir"] = {
53746,
},
["Elixir of Versatility"] = {
53747,
},
["Mighty Strength"] = {
53748,
74254,
},
["Guru's Elixir"] = {
53749,
},
["Crazy Alchemist's Potion"] = {
53750,
},
["Elixir of Mighty Fortitude"] = {
53751,
},
["Lesser Flask of Toughness"] = {
53752,
},
["Nightmare Slumber"] = {
53753,
},
["Flask of the Frost Wyrm"] = {
53755,
},
["Flask of Stoneblood"] = {
53758,
},
["Flask of Endless Rage"] = {
53760,
},
["Indestructible"] = {
53762,
},
["Pygmy Oil"] = {
53808,
},
["Bold Scarlet Ruby"] = {
53830,
},
["Mystic Sun Crystal"] = {
53857,
},
["Mysterious Shadow Crystal"] = {
53865,
},
["Defender's Shadow Crystal"] = {
53869,
},
["Resplendent Huge Citrine"] = {
53875,
},
["Deadly Huge Citrine"] = {
53877,
},
["Lucent Huge Citrine"] = {
53879,
},
["Willful Huge Citrine"] = {
53884,
},
["Reckless Huge Citrine"] = {
53885,
},
["Nimble Dark Jade"] = {
53917,
},
["Steady Dark Jade"] = {
53919,
},
["Purified Shadow Crystal"] = {
53921,
},
["Turbid Dark Jade"] = {
53924,
},
["Radiant Dark Jade"] = {
53932,
},
["Shattered Dark Jade"] = {
53933,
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
["Fierce Monarch Topaz"] = {
54019,
},
["Resolute Monarch Topaz"] = {
54023,
},
["Light Lamp"] = {
60535,
},
["Monster Slayer's Kit"] = {
54092,
},
["Clockwork Rocket Bot"] = {
54187,
},
["Lifeblood Siphon"] = {
54191,
},
["Cold Weather Flying"] = {
54197,
},
["Flask of Pure Mojo"] = {
54212,
},
["Water Blast"] = {
77571,
450908,
},
["WotLK Prologue Dual-plagued Brain Summon Aura"] = {
54295,
},
["Summon Warbear Matriarch"] = {
54301,
56345,
},
["Summon Argent Knight"] = {
54308,
},
["Argent Dawn Banner"] = {
54329,
},
["Explosive Decoy"] = {
54359,
},
["Scourgestone"] = {
54403,
},
["Argent Tome Bunny Spawn"] = {
54418,
},
["Lesser Armor"] = {
54497,
},
["Shroud of Darkness"] = {
220110,
},
["Improved Land Mine"] = {
54536,
},
["Opening Scarlet Onslaught Trunk"] = {
54544,
},
["Throw U.D.E.D."] = {
54577,
},
["Unstable Explosive"] = {
54584,
},
["Steam-Powered Auctioneer"] = {
54614,
},
["Unlocking Soul Prison"] = {
54669,
},
["Item - Death Knight's Anguish Base"] = {
54695,
},
["Track Mechanicals"] = {
229533,
},
["Sonic Awareness (DND)"] = {
54707,
},
["MOLL-E"] = {
54710,
},
["Scrapbot"] = {
54711,
},
["Winged Steed of the Ebon Blade"] = {
54729,
},
["EMP Generator"] = {
54736,
},
["Star of Light"] = {
54738,
},
["White Polar Bear"] = {
54753,
},
["Force Reaction Frost Vrykul"] = {
54784,
},
["Sonic Shield"] = {
54808,
},
["Purified Spirit"] = {
54838,
},
["Thunder Capacitor"] = {
54841,
},
["X-Ray Specs"] = {
54844,
},
["Nitro Boosts"] = {
55016,
},
["Mark of the Orca"] = {
54872,
},
["Mechanical Suit ZX-5103"] = {
54903,
},
["Hyldnir Harpoon"] = {
54933,
},
["Ticking Bomb"] = {
175631,
},
["Teleporter Power Cell"] = {
54963,
},
["Summon and Mount Frosthound"] = {
54964,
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
["Flexweave Underlay"] = {
55002,
},
["Fire Extinguisher"] = {
55037,
},
["Contact Brann"] = {
61122,
},
["Gnomish Lightning Generator"] = {
55039,
},
["Mr. Chilly"] = {
55068,
},
["Sun Scope"] = {
55076,
},
["Unlock Shackle"] = {
55083,
103878,
103879,
103880,
},
["Luminous Charger"] = {
55115,
},
["Heartseeker Scope"] = {
55135,
},
["Retrieve Data"] = {
55161,
},
["Combine Disk Fragments"] = {
55165,
},
["Charged Disk"] = {
55197,
},
["Avalanche"] = {
74197,
},
["Comfy Racoonskin Hat"] = {
55246,
},
["Drink Wine"] = {
55296,
},
["Dark Jade Focusing Lens"] = {
55346,
},
["Siphon Power"] = {
299104,
},
["Summon Stefan"] = {
55368,
},
["Shielded Skyflare Diamond"] = {
55384,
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
["Revitalizing Skyflare Diamond"] = {
55407,
},
["Dalaran Firework"] = {
55420,
},
["Summon Flower"] = {
61818,
},
["Call of Earth"] = {
299393,
},
["Place Explosive Bundle"] = {
55522,
},
["Blowing Up Gymer's Lock"] = {
55525,
},
["Mechano-Hog"] = {
55531,
60866,
433865,
},
["Frostweave Net"] = {
55536,
},
["Clean"] = {
55592,
},
["Shining Spellthread"] = {
55630,
},
["Brilliant Spellthread"] = {
55631,
56009,
},
["Azure Spellthread"] = {
55632,
},
["Sapphire Spellthread"] = {
55634,
56011,
},
["Eternal Belt Buckle"] = {
55655,
},
["Mine Enchanted Earth"] = {
55705,
},
["Chilled Shot"] = {
55735,
},
["Argent Fury"] = {
55747,
},
["Chilling Blow"] = {
55755,
},
["Telluric Poultice"] = {
55797,
},
["Titanium Weapon Chain"] = {
55836,
},
["Vortex"] = {
398870,
},
["Force Reaction Sons of Hodir"] = {
55953,
},
["Lay to Rest"] = {
55983,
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
["Wispcloak"] = {
56016,
},
["Deathchill Cloak"] = {
56017,
},
["Hat of Wintry Doom"] = {
56018,
},
["Silky Iceshard Boots"] = {
56019,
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
["Disciplining Rod"] = {
56033,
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
["Bold Dragon's Eye"] = {
56049,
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
["Mystic Dragon's Eye"] = {
56079,
},
["Precise Dragon's Eye"] = {
56081,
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
["Ruby Hare"] = {
56121,
},
["Ale - Drink Tracker"] = {
56128,
},
["Twilight Serpent"] = {
56184,
},
["Sapphire Owl"] = {
56186,
},
["Emerald Boar"] = {
56188,
},
["Sound War Horn"] = {
56189,
},
["Shadow Crystal Focusing Lens"] = {
56190,
},
["Shadow Jade Focusing Lens"] = {
56191,
},
["Unlocking Jotunheim Cage"] = {
56192,
},
["Salvage Corpse"] = {
56227,
},
["Chocolate Celebration Cake"] = {
56245,
},
["Lovely Cake"] = {
56255,
},
["Big Berry Pie"] = {
56261,
},
["Bouldercrag's Bomb"] = {
56275,
},
["Read Pronouncement"] = {
56278,
},
["Felguard"] = {
56285,
},
["Summon Ethereal Worg"] = {
56313,
},
["Saronite Bomb"] = {
56350,
},
["Titanium Shield Spike"] = {
56353,
},
["Feed Stormcrest Eagle"] = {
56393,
},
["Runic Mana Injector"] = {
56403,
67490,
},
["The Earthen Oath"] = {
56409,
},
["Blind Faith"] = {
355893,
364828,
},
["Storm Hammer"] = {
56448,
},
["Cobalt Frag Bomb"] = {
67769,
},
["Global Thermal Sapper Charge"] = {
56488,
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
["Activate Mobile Databank"] = {
56510,
},
["Carve Bear Flank"] = {
56562,
},
["Lure Jorcuttar"] = {
56573,
},
["Wild Clucker Eggs"] = {
56576,
},
["Crittermorph"] = {
56599,
},
["Spear of Hodir"] = {
56671,
},
["Argent Champion"] = {
57819,
},
["Arngrim's Tooth"] = {
56727,
},
["Drink Alcohol"] = {
91292,
},
["Plant Chieftain's Totem"] = {
56765,
},
["Place Stolen Eggs"] = {
56788,
},
["Detection"] = {
210108,
},
["Gale"] = {
452221,
},
["Become Stormhoof"] = {
56863,
},
["Horn of Elemental Fury"] = {
56893,
},
["Summon Darkmoon Fortune Teller"] = {
56894,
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
["Horn of Winter"] = {
224678,
},
["Darkmoon Card: Greatness"] = {
57345,
},
["Retrieving"] = {
441033,
},
["Carrying an RP-GG"] = {
57348,
},
["Illusionary Barrier"] = {
57350,
},
["Berserker!"] = {
57351,
},
["Darkmoon Card: Death"] = {
57352,
},
["Heirloom Experience Bonus +10%"] = {
57353,
},
["Land Mines"] = {
57375,
},
["Carrying ILMs"] = {
57378,
},
["Critter Bite"] = {
57388,
},
["Fish Feast"] = {
57423,
57426,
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
["Arcane Storm"] = {
387111,
397654,
397656,
397658,
},
["The Naked Bomb"] = {
57489,
},
["Escape Voltarus"] = {
57553,
},
["Dalaran Apple Bowl"] = {
57653,
},
["Fate Rune of Baneful Intent"] = {
57672,
},
["Infused Mushroom Meatloaf"] = {
57686,
},
["Sated"] = {
375330,
},
["Fate Rune of Fleet Feet"] = {
57727,
},
["Wine and Cheese Platter"] = {
57729,
},
["Mustard Dog Basket"] = {
57760,
},
["Vegetable Stew"] = {
57768,
},
["Control Crystal Activation"] = {
57804,
},
["Sprinkle Holy Water"] = {
57806,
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
["Darkwater Clam"] = {
57844,
},
["Master Summoner's Staff"] = {
57853,
},
["Lesser Proportion"] = {
58188,
},
["War Horn of Acherus"] = {
57906,
},
["Stain Cloth"] = {
57908,
},
["Attune Lorehammer"] = {
57939,
},
["Place Death's Gaze Orb"] = {
57957,
},
["Plant Blessed Banner"] = {
58013,
},
["Blood Jade Amulet"] = {
58069,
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
["Smelt Jagged Shards"] = {
58085,
},
["Beautiful Chalcedony Necklace"] = {
58115,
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
["The Ursol Chameleon"] = {
58158,
},
["Jaggal Clam"] = {
58160,
},
["Big-Mouth Clam"] = {
58165,
},
["Thick Shell Clam"] = {
58168,
},
["Small Barnacled Clam"] = {
58172,
},
["Winged Vengeance"] = {
58244,
},
["Fire From the Heavens"] = {
58247,
},
["Spectral Wolf"] = {
58261,
92232,
},
["Soulwell"] = {
58275,
},
["Mighty Victory"] = {
58281,
},
["Snowfall Lager"] = {
58441,
},
["Airy Pale Ale"] = {
58442,
},
["Worg Tooth Oatmeal Stout"] = {
58444,
},
["Drakefire Chile Ale"] = {
58454,
},
["Gigantic Feast"] = {
58465,
58527,
},
["Small Feast"] = {
58474,
58528,
},
["Savage Titanium Ring"] = {
58492,
},
["Mohawked!"] = {
58493,
},
["Sad"] = {
58496,
},
["Happy"] = {
58499,
438543,
},
["Angry"] = {
58500,
},
["Iron Boot Flask"] = {
58501,
},
["Scared"] = {
58502,
},
["Savage Titanium Band"] = {
58507,
},
["Tasty Cupcake"] = {
58512,
},
["Last Week's Mammoth"] = {
58521,
},
["Bad Clams"] = {
58523,
},
["Haunted Herring"] = {
58525,
},
["Watcher's Corpse"] = {
58539,
},
["Brutal Nether Drake"] = {
58615,
},
["Olakin's Torch"] = {
58641,
},
["Geist"] = {
58707,
},
["Foul Menagerie"] = {
58723,
},
["Pure Awesome"] = {
58783,
},
["Reanimate Crusader Olakin"] = {
58856,
},
["Spirit Walk"] = {
441577,
441578,
},
["Tears of Anguish"] = {
58901,
},
["Titanium Frostguard Ring"] = {
58954,
},
["Big Blizzard Bear"] = {
58983,
},
["Summon Dummy"] = {
59036,
},
["Broken Wrath Elixir"] = {
59042,
},
["The Darkest Night"] = {
59043,
},
["Broken Spellpower Elixir"] = {
59066,
},
["Broken Noggenfogger Elixir"] = {
59070,
},
["Happy Pet Snack"] = {
59090,
},
["+1000 Fishing"] = {
59188,
},
["Kingly"] = {
59191,
},
["Clever"] = {
59202,
},
["Giant Sewer Rat"] = {
59250,
},
["Teleporting"] = {
59317,
},
["Chagrin"] = {
59345,
},
["Certificate of Ownership"] = {
59387,
},
["Cloth Scavenging"] = {
59390,
},
["Titanium Skeleton Key"] = {
59403,
},
["Cobalt Skeleton Key"] = {
59404,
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
["Accuracy"] = {
59619,
60340,
104398,
},
["Anti-Air Rocket"] = {
459838,
},
["Black Magic"] = {
59625,
},
["Underbelly Elixir"] = {
59640,
},
["Create Pustulent Spinal Fluid"] = {
59648,
},
["Black Drake"] = {
59650,
},
["Neutralize Plague"] = {
59655,
},
["Argent Valor"] = {
59657,
},
["Argent Heroism"] = {
59658,
},
["+13 Fishing"] = {
59731,
},
["Frenzyheart Fury"] = {
59755,
59818,
},
["Figurine - Monarch Crab"] = {
59757,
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
["Black War Mammoth"] = {
59785,
59788,
},
["Oracle Ablutions"] = {
59787,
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
61469,
61470,
},
["Thrash Blade"] = {
182395,
},
["Swift Hand of Justice"] = {
59906,
},
["Discerning Eye of the Beast"] = {
59915,
},
["Construct Barricade"] = {
59925,
},
["Borean Leather"] = {
59926,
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
["Greater Inscription of the Crag"] = {
59936,
},
["Greater Inscription of the Storm"] = {
59937,
},
["Greater Inscription of the Pinnacle"] = {
59941,
},
["Mages Deck"] = {
59953,
59956,
59957,
59958,
59959,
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
},
["Black Proto-Drake"] = {
59976,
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
["Violet Proto-Drake"] = {
60024,
},
["Albino Drake"] = {
60025,
},
["Rune of Distortion"] = {
60036,
},
["Valor Medal of the First War"] = {
60054,
194625,
},
["Head in the Clouds"] = {
60060,
},
["Flow of Time"] = {
60061,
},
["Now is the Time!"] = {
60063,
101292,
127924,
194626,
},
["Fire SGM-3"] = {
60079,
},
["Fire Dart Gun"] = {
60100,
},
["Old Spices"] = {
60106,
},
["Loaned Gryphon"] = {
64749,
},
["Armored Brown Bear"] = {
60114,
60116,
},
["Black War Bear"] = {
60118,
60119,
},
["Baby Spice"] = {
60122,
},
["Resolute"] = {
60180,
234793,
},
["Seal of the Pantheon"] = {
60214,
},
["Lavanthor's Talisman"] = {
60215,
},
["Essence of Gossamer"] = {
60221,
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
["Defender's Code"] = {
60286,
},
["Incisor Fragment"] = {
60299,
},
["Meteorite Whetstone"] = {
60301,
},
["Combine Essence"] = {
60304,
},
["Heart of a Dragon"] = {
60305,
},
["Vestige of Haldor"] = {
60306,
},
["Throw Writhing Mass"] = {
60310,
},
["Dark Discernment"] = {
60311,
},
["Fury of the Five Flights"] = {
60313,
},
["Signet of Edward the Odd"] = {
60317,
},
["Mark of Norgannon"] = {
60319,
256827,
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
["Mekgineer's Chopper"] = {
60424,
60867,
},
["Volatile Acid"] = {
60428,
},
["Grim Toll"] = {
60436,
},
["Loatheb's Shadow"] = {
60439,
},
["Bandit's Insignia"] = {
60442,
},
["Toss Your Luck!"] = {
60458,
},
["Ascension"] = {
455394,
455482,
},
["Tome of Arcane Phenomena"] = {
60471,
},
["Forge Ember"] = {
60473,
},
["Mark of the War Prisoner"] = {
60480,
},
["Pendulum of Telluric Currents"] = {
60482,
},
["Illustration of the Dragon Soul"] = {
60485,
},
["Extract of Necromatic Power"] = {
60487,
},
["Embrace of the Spider"] = {
60490,
},
["Dying Curse"] = {
60493,
},
["Soul Preserver"] = {
60510,
},
["Talisman of Troll Divinity"] = {
60517,
},
["Spark of Life"] = {
60519,
},
["Winged Talisman"] = {
60521,
},
["Majestic Dragon Figurine"] = {
60524,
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
},
["Soul of the Dead"] = {
60537,
},
["Greater Potency"] = {
60621,
},
["Crusher"] = {
60668,
188235,
},
["Create Thesis"] = {
60679,
60680,
60681,
},
["Massacre"] = {
60691,
},
["Powerful Stats"] = {
60692,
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
["Eviscerator's Legguards"] = {
60711,
},
["Eviscerator's Treads"] = {
60712,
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
["Create Alumeth's Remains"] = {
60820,
60822,
60823,
60824,
},
["Alumeth's Remains"] = {
60831,
},
["Grindgear Toy Gorilla"] = {
60832,
},
["Trusty Copper Racer"] = {
60838,
},
["Smolder"] = {
219594,
},
["Flying Carpet"] = {
61451,
},
["Magnificent Flying Carpet"] = {
61309,
},
["Bright Flare"] = {
60983,
},
["Medallion of Heroism"] = {
60986,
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
["Icy Scale Boots"] = {
61002,
},
["Zippy Copper Racer"] = {
61021,
},
["Heavy Copper Racer"] = {
61022,
},
["Toy Train Set"] = {
61031,
},
["Aged Dalaran Sharp Wheel"] = {
61033,
},
["Dalaran Swiss Wheel"] = {
61035,
},
["Fresh Dalaran Bread"] = {
61038,
},
["Bottle of Dalaran Red"] = {
61045,
},
["Bottle of Dalaran White"] = {
61047,
},
["Bottle of Aged Dalaran Red"] = {
61050,
},
["Cask of Dalaran White"] = {
61052,
},
["Cask of Dalaran Red"] = {
61053,
},
["Cask of Aged Dalaran Red"] = {
61057,
},
["Bottle of Peaked Dalaran Red"] = {
61063,
},
["Cask of Peaked Dalaran Red"] = {
61067,
},
["Cultist Hood"] = {
61131,
},
["Extinguish Fire"] = {
78369,
119443,
},
["Armored Snowy Gryphon"] = {
61229,
},
["Armored Blue Wind Rider"] = {
61230,
},
["Intravenous Healing Potion"] = {
61247,
},
["Maim Damage"] = {
61252,
},
["Trap Cooldown Reduction"] = {
61255,
},
["Mission Complete"] = {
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
192693,
192697,
192698,
192700,
192704,
192707,
192712,
198172,
200877,
201170,
202733,
203855,
204553,
},
["Borrowed Broom"] = {
61289,
},
["Green Proto-Drake"] = {
61294,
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
["Frenzyheart Brew"] = {
61340,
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
["Pengu"] = {
61357,
},
["Cascade of Ebon Petals"] = {
61415,
},
["Smelting"] = {
312692,
332413,
},
["Traveler's Tundra Mammoth"] = {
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
1250552,
1250717,
1250750,
1250751,
1250753,
1250757,
1250760,
1257586,
},
["Kirin Tor Familiar"] = {
61472,
},
["Grand Black War Mammoth"] = {
61465,
61467,
},
["Diamond-cut Refractor Scope"] = {
61468,
},
["Increased Frost Resist 20"] = {
61477,
},
["Warm Glow"] = {
61617,
},
["Tentacles"] = {
61618,
},
["Bleeding Heart"] = {
61620,
},
["Aspect of the Chameleon"] = {
61648,
},
["Blossoming Branch"] = {
61717,
},
["Spring Rabbit"] = {
61725,
},
["Noblegarden Bunny"] = {
227113,
},
["Create Dream Shard"] = {
61755,
},
["Plump Turkey"] = {
61773,
},
["Scything Talons"] = {
61778,
},
["Turkey Feathers"] = {
61781,
},
["Egg Rush!"] = {
61810,
},
["Sprung!"] = {
61815,
},
["Manabonked!"] = {
61819,
},
["Brightly Colored Egg"] = {
61820,
1216789,
},
["Baby Blizzard Bear"] = {
61855,
},
["Red Ribbon Pet Leash"] = {
61856,
},
["Shoot Air Rifle"] = {
67533,
},
["[PH] Squirt Gun"] = {
61868,
},
["Overwhelming Power"] = {
266180,
},
["Soft-Shelled Clam"] = {
61898,
},
["Elegant Dress"] = {
61980,
},
["Little Fawn"] = {
61991,
},
["Blue Dragonhawk"] = {
61996,
},
["Red Dragonhawk"] = {
61997,
},
["Turkey Caller"] = {
62012,
},
["Biting Cold"] = {
334678,
},
["Tiny Green Ragdoll"] = {
62040,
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
["Festive Holiday Mount"] = {
62061,
},
["Brewfestive Holiday Mount"] = {
62062,
},
["Summon Faithful Mule"] = {
62067,
},
["Pack Mule"] = {
62076,
},
["Frenzied Cyclone Bracers"] = {
62081,
},
["Infiltrator's Guile"] = {
62088,
},
["Create Blessed Herb Bundle"] = {
62090,
},
["Blessed Herb Bundle"] = {
62092,
},
["To'kini's Blowgun"] = {
62105,
},
["Flow of Knowledge"] = {
62114,
},
["Strength of the Titans"] = {
62115,
},
["Stars"] = {
62134,
},
["Unlocking Animal Cage"] = {
62143,
},
["Windripper Boots"] = {
62176,
},
["Windripper Leggings"] = {
62177,
},
["Titanium Plating"] = {
62201,
62202,
},
["Titanguard"] = {
62257,
},
["Raelorasz' Spark"] = {
62272,
},
["Worg Tartare"] = {
62350,
},
["Brittle"] = {
436578,
436582,
},
["Greater Inscription of the Gladiator"] = {
62384,
},
["Ethereal Oil"] = {
62408,
},
["Fan the Flames"] = {
102522,
},
["Absorb Fire"] = {
62430,
},
["Earthen Leg Armor"] = {
62447,
},
["Chains of Ice Runic Power"] = {
62459,
},
["Snowdrift"] = {
398721,
398735,
398737,
398739,
433364,
433373,
433374,
433375,
},
["Throw Grenade"] = {
181987,
255011,
255248,
},
["Teldrassil Sproutling"] = {
62491,
},
["Bottle of Wildfire"] = {
62506,
},
["Dun Morogh Cub"] = {
62508,
},
["Tirisfal Batling"] = {
62510,
},
["Durotar Scorpion"] = {
62513,
},
["Alarming Clockbot"] = {
62514,
},
["Elwynn Lamb"] = {
62516,
},
["Elune's Presence"] = {
62517,
},
["Mulgore Hatchling"] = {
62542,
},
["Strand Crawler"] = {
62561,
},
["Ammen Vale Lashling"] = {
62562,
},
["Enchanted Broom"] = {
62564,
},
["Warts-B-Gone Lip Balm"] = {
62574,
},
["Nature's Fury"] = {
65455,
354161,
364931,
},
["Dryad Spear"] = {
62599,
},
["Torch Shatterspear Supplies"] = {
62624,
},
["Present Offering"] = {
62629,
},
["Shackle"] = {
88797,
},
["Lightning Lash"] = {
78460,
},
["Mechanopeep"] = {
62674,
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
["Break Curse of Ice"] = {
62767,
},
["Summon Gorat's Spirit"] = {
62772,
},
["Summon Tournament Charger"] = {
62774,
},
["Throw Javelin"] = {
311792,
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
["Starlight"] = {
1238333,
},
["Forming Val'anyr, Hammer of Ancient Kings"] = {
62812,
},
["Cloak of Cenarius"] = {
62817,
},
["Unlocking Torturer Cage"] = {
62820,
},
["Lance Equipped"] = {
62853,
},
["Sandbox Tiger"] = {
62857,
107926,
135007,
135008,
135009,
},
["Wind-Up Train Wrecker"] = {
62949,
},
["ON GUARD!"] = {
62972,
},
["Foam Sword Attack"] = {
62973,
},
["Unbathed Concoction"] = {
62981,
},
["Foam Sword Rack"] = {
62985,
},
["Chop Tree"] = {
62990,
64605,
},
["Investigate Grave"] = {
63070,
},
["Incapacitate Maloric"] = {
63124,
},
["Apply Enchanted Bridle"] = {
63163,
},
["Tailoring Mastery"] = {
63166,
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
["Stormwind Steed"] = {
63232,
},
["Summon Trusty Stormwind Charger"] = {
63234,
},
["Glory of the Jouster"] = {
63251,
},
["Hook"] = {
212355,
},
["Murkimus the Gladiator"] = {
63318,
},
["Goblin Chisel"] = {
63381,
},
["Siphon Fel Fire"] = {
63565,
},
["Gnarl's Bough"] = {
63578,
},
["Epic Purple Shirt Flex"] = {
63604,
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
["Summon Tournament Argent Charger"] = {
63663,
},
["Summon Tournament Deathcharger"] = {
63664,
},
["Combining Untainted Spirits"] = {
63682,
},
["Gathering the Forest Heart"] = {
63697,
},
["Sen'jin Fetish"] = {
63712,
},
["Minor Accuracy"] = {
63729,
},
["Lesser Accuracy"] = {
63746,
},
["Pretty"] = {
63751,
},
["Mimiron's Head"] = {
63796,
},
["Throw Blood"] = {
63797,
},
["Setting a Slobberfang Trap"] = {
63828,
},
["Throw Signal Powder"] = {
63829,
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
["Argent Hippogryph"] = {
63844,
},
["Disguise"] = {
63899,
},
["Emerald Bag"] = {
63924,
},
["Crimson Banish"] = {
63943,
},
["Ironbound Proto-Drake"] = {
63956,
},
["Rusted Proto-Drake"] = {
63963,
},
["Quest Phase 1"] = {
64000,
},
["New Moon"] = {
64046,
64047,
64048,
64049,
64052,
214842,
419393,
},
["Rituals of the New Moon"] = {
64051,
},
["Throw Accursed Ore"] = {
64074,
},
["In the Maws of the Old God"] = {
64184,
},
["Giant Darkwater Clam"] = {
64202,
},
["Quest Phase 2"] = {
64504,
},
["Call Withered Ent"] = {
64306,
},
["Book of Glyph Mastery"] = {
64323,
},
["Combined Efforts"] = {
64347,
},
["XS-001 Constructor Bot"] = {
64351,
},
["Phantom Ghostfish"] = {
64366,
},
["Spinning"] = {
64385,
290247,
290267,
308596,
},
["Glow Worm"] = {
64401,
},
["Val'anyr Hammer of Ancient Kings - Equip Effect"] = {
64415,
},
["Magnetic Core"] = {
64444,
},
["Blade Ward"] = {
64441,
},
["Platinum Disks of Battle"] = {
64524,
},
["Platinum Disks of Sorcery"] = {
64525,
},
["Platinum Disks of Swiftness"] = {
64527,
},
["Throw Bucket of Water"] = {
64558,
113949,
},
["Blood Draining"] = {
64579,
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
["Loaned Wind Rider"] = {
64762,
},
["Scale of Fates"] = {
64707,
},
["Living Flame"] = {
64712,
},
["Flame of the Heavens"] = {
64714,
},
["Sea Turtle"] = {
64731,
},
["Show of Faith"] = {
64738,
},
["Pandora's Plea"] = {
64742,
},
["Heart of Iron"] = {
64763,
},
["The General's Heart"] = {
64764,
},
["Comet's Trail"] = {
64786,
},
["Blood of the Old God"] = {
64792,
},
["Wrathstone"] = {
64800,
},
["Deadly Gladiator's Frost Wyrm"] = {
64927,
},
["Black Skeletal Horse"] = {
64977,
},
["Summon Random Vanquished Tentacle"] = {
64981,
282131,
},
["Meteoric Inspiration"] = {
64999,
},
["Orc-hair Braid"] = {
65001,
},
["Sif's Remembrance"] = {
65002,
},
["Alacrity of the Elements"] = {
65005,
},
["Eye of the Broodmother"] = {
65007,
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
},
["Mjolnir Runestone"] = {
65020,
},
["[DND] Tournament Brew Aura"] = {
65041,
},
["Withers"] = {
65046,
},
["Gift of the Earth"] = {
65115,
},
["Capturing"] = {
332571,
1231088,
1280652,
},
["Summon Venomhide Hatchling"] = {
65183,
},
["Darkshore Protection"] = {
65188,
},
["Create Mystlash Oil"] = {
65196,
},
["Feed Venomhide Hatchling"] = {
65200,
65258,
65265,
},
["Disrupting the Artifact"] = {
65207,
},
["Extinguish Flames"] = {
74359,
103160,
},
["Really Well Fed"] = {
65247,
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
["Constructing"] = {
65273,
},
["Ping for Artifact"] = {
65300,
},
["Call for Oracle Orphan"] = {
65352,
},
["Call for Wolvar Orphan"] = {
65353,
},
["Calico Cat"] = {
65358,
},
["Summon Energized Soothing Totem"] = {
65361,
},
["Curious Oracle Hatchling"] = {
65381,
},
["Curious Wolvar Pup"] = {
65382,
},
["Flowers of the Dead"] = {
65393,
},
["On the Prowl"] = {
65426,
},
["Throw Tweedle's Explosive"] = {
65433,
},
["Rebuild Artifact"] = {
65435,
},
["Furious Gladiator's Frost Wyrm"] = {
65439,
},
["Using MiniZep Controller"] = {
65451,
},
["Bread of the Dead"] = {
65454,
},
["Spirit Candle"] = {
65460,
},
["Throw Explosive"] = {
117631,
},
["Cleanse Elune's Tear"] = {
65514,
},
["Summon Sentinel Huntress"] = {
65517,
},
["Playing Possum"] = {
65535,
},
["Grol'dom Net"] = {
65580,
},
["Summon Hogtied Razormane"] = {
65595,
},
["Synthebrew Goggles"] = {
65607,
},
["Dartol's Rod"] = {
65622,
65752,
},
["Sunny"] = {
333570,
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
["Blue War Fuel"] = {
65673,
},
["Warbot"] = {
65682,
},
["Red War Fuel"] = {
65683,
},
["The Last Stand: Quest Complete"] = {
65731,
},
["Jinx's Elf Detection Ray"] = {
65739,
},
["Place Bloodtooth Banner"] = {
65740,
},
["Path of Cenarius"] = {
65745,
},
["Summon Tonga's Guide"] = {
65751,
},
["Pink Gumball"] = {
65780,
},
["Ogre Pinata"] = {
65783,
},
["Unleashed Light"] = {
177264,
334447,
},
["Plant Horde Banner"] = {
248105,
},
["Plant Fungal Culture"] = {
65849,
},
["Moonlight"] = {
299283,
},
["Magic Rooster"] = {
65917,
},
["Summon Gilnean Bloodhound"] = {
65953,
},
["Experience"] = {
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
},
["Grunty"] = {
66030,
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
},
["Plant Limpet Mine"] = {
66165,
},
["Macabre Marionette"] = {
66175,
},
["Blow Pirate Signal Horn"] = {
66204,
},
["Frostwolf Insignia"] = {
66214,
},
["Teleport: Argent Tournament"] = {
66238,
},
["Argent Crusader's Banner"] = {
66241,
},
["Place Seaforium Bomb"] = {
66268,
},
["Pwacing Waptor Twap"] = {
66280,
},
["Pilgrim Costume"] = {
66303,
},
["Pilgrim's Hat"] = {
66304,
},
["Regal Eye of Zul"] = {
66338,
},
["Read Last Rites"] = {
66390,
},
["Rolling with my Homies: Summon Hot Rod"] = {
66393,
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
["Throw Net"] = {
66474,
298559,
343565,
385850,
},
["Bountiful Feast"] = {
66476,
66486,
},
["Feast"] = {
290464,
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
["Pound Drum"] = {
66512,
},
["Jade Tiger"] = {
66520,
},
["Open Black Cage"] = {
66531,
},
["Incendiary Rocket"] = {
246445,
273728,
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
},
["Summon the Mistcaller"] = {
66621,
},
["Kvaldir War Horn"] = {
66642,
},
["Display Captured Banner"] = {
66661,
},
["Place Huge Seaforium Bomb"] = {
66674,
},
["Blessing of Peace"] = {
66719,
},
["Chum the Water"] = {
66741,
},
["Ochre Skeletal Warhorse"] = {
66846,
},
["Striped Dawnsaber"] = {
66847,
},
["Radiance"] = {
455393,
},
["Argent Charger"] = {
66906,
},
["Argent Warhorse"] = {
67466,
},
["Bubbly"] = {
301975,
},
["Fireworks"] = {
127933,
},
["Apply Argent Pony"] = {
67056,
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
["Goblin Beam Welder"] = {
67324,
},
["Relentless Gladiator's Frost Wyrm"] = {
67336,
},
["Refleshification"] = {
67362,
},
["Squeeze Melons"] = {
67402,
},
["Summon Wispy Vortex"] = {
67410,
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
["Hobart's Ingenious Cap of Mook Foolery"] = {
67435,
},
["Summon Raging Vortex"] = {
67501,
},
["Onyx Panther"] = {
67527,
},
["Restore Ammo"] = {
67538,
},
["Chef's Hat"] = {
67556,
},
["Summon Goblin Surveyor"] = {
67569,
},
["Coliseum 5 Tank Trinket"] = {
67653,
},
["Coliseum 5 Healer Trinket"] = {
67667,
},
["Elusive Power"] = {
71579,
},
["Coliseum 5 CasterTrinket"] = {
67670,
},
["Coliseum 5 Melee Trinket"] = {
67672,
},
["Kablooey Bombs"] = {
67682,
},
["Celerity"] = {
67683,
91173,
166354,
340087,
},
["Hospitality"] = {
67684,
},
["Defensive Tactics"] = {
67694,
},
["Item - Coliseum 25 Normal Healer Trinket"] = {
67698,
},
["Item - Coliseum 25 Normal Melee Trinket"] = {
67702,
},
["Item - Coliseum 25 Normal Caster Trinket"] = {
67712,
},
["Escalating Power"] = {
67726,
67740,
},
["Hardening Armor"] = {
67728,
67742,
},
["Offer Sacrifice"] = {
67733,
},
["Volatile Power"] = {
67736,
67744,
},
["Rising Fury"] = {
67738,
67747,
},
["Item - Coliseum 25 Heroic Healer Trinket"] = {
67752,
},
["Item - Coliseum 25 Heroic Caster Trinket"] = {
67758,
},
["Item - Coliseum 25 Heroic Melee Trinket"] = {
67771,
},
["Elune's Ritual of War"] = {
67785,
},
["Summon Gilnean Mastiff"] = {
67807,
},
["Jeeves"] = {
67826,
68067,
},
["Summoning Ritual"] = {
67829,
74793,
},
["Wormhole"] = {
67833,
163830,
},
["Place Swoop Egg"] = {
94215,
},
["Nitro-Potassium Bananas"] = {
67917,
},
["Summon Arcane Charge"] = {
67922,
},
["Target Mortar Barrage"] = {
67923,
},
["Airdrop a Priest"] = {
68007,
},
["Swift Horde Wolf"] = {
68056,
},
["Swift Alliance Steed"] = {
68057,
},
["Naga Disguise"] = {
68167,
},
["Thunder Strike"] = {
68163,
},
["Slitherblade Trident Aura"] = {
68171,
},
["Slitherblade Staff Aura"] = {
68181,
},
["Crusader's White Warhorse"] = {
68187,
},
["Crusader's Black Warhorse"] = {
68188,
},
["Create Neptulon's Tablet"] = {
68201,
},
["Weed Whacker"] = {
68211,
},
["Nightmare Tear"] = {
68253,
},
["KTC Snapflash"] = {
68280,
},
["Leech Infestation"] = {
68290,
},
["Summon Kodo Concoction"] = {
68304,
},
["Infrared Heat Focals"] = {
69303,
77396,
78049,
},
["Carrying Huge Seaforium"] = {
68377,
},
["Spongy!"] = {
68413,
},
["Wrapping Paper - Dummy Spell"] = {
68417,
},
["Empty Wrapper - Dummy Spell"] = {
68418,
},
["Summon Scalding Water Lord"] = {
68422,
},
["Drunken Evasiveness"] = {
68443,
101293,
127967,
},
["Destroy Defiled Relics"] = {
68490,
},
["Dominate Demon"] = {
68524,
213463,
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
["Rocket Pack"] = {
68645,
73077,
77814,
},
["Call Attack Mastiffs"] = {
68682,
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
["Summon Reclaimed Thunderstrike"] = {
68787,
},
["Spectral Tiger Cub"] = {
68810,
},
["Wailing Souls"] = {
242609,
},
["Summon Night Elf Mohawk"] = {
68887,
},
["Onyxian Whelpling"] = {
69002,
},
["Explosive Barrage"] = {
432333,
433361,
},
["Ambassador Disguise"] = {
69054,
},
["Bone Spike Graveyard"] = {
273088,
},
["Toss Keg"] = {
69094,
},
["Cryomatic 16 Freeze Lens"] = {
69230,
},
["Unlocking Twilight Cage"] = {
69217,
},
["Gob Squad Flare"] = {
69310,
},
["Summon Eagle Spirit"] = {
69340,
},
["Love Boat"] = {
227150,
},
["Summon Wolf Spirit"] = {
69390,
},
["Onyxian Drake"] = {
69395,
},
["Summon Reinforced Thunderstrike"] = {
69419,
},
["Heart of Arkkoroc"] = {
69437,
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
["Chocolate Sample"] = {
69489,
},
["Charm Collector"] = {
69510,
},
["Create Lovely Charm Bracelet"] = {
69531,
},
["Gryphon Hatchling"] = {
69535,
},
["Wind Rider Cub"] = {
69536,
},
["Zipao Tiger"] = {
69539,
},
["Pandaren Monk"] = {
69541,
},
["Cologne Spritz"] = {
69563,
},
["Hurl Spear"] = {
71466,
},
["Summon Airborne Priest"] = {
69624,
},
["Claim Beach Side Real Estate"] = {
69648,
},
["Burning Pitch"] = {
71030,
},
["Lil' K.T."] = {
69677,
},
["SFG"] = {
69743,
},
["Stealth Field Generator"] = {
69744,
},
["Sons of Hodir Commendation Badge"] = {
69757,
},
["Create Perpetual Purple Firework"] = {
69773,
},
["Create Carved Ogre Idol"] = {
69777,
},
["Re-forge Quel'Delar"] = {
69838,
},
["Heal Wounded Mountaineer"] = {
69855,
},
["Koroth's Banner Swiped"] = {
69858,
},
["Throw Priceless Artifact"] = {
434661,
},
["Temper Quel'Delar"] = {
69922,
},
["Summon Basalt Rockling"] = {
69947,
},
["\"VICTORY\" Perfume"] = {
70233,
},
["Brilliance"] = {
429007,
444109,
},
["Quel'Delar's Compulsion"] = {
70013,
},
["Blow Horn of Challenge"] = {
70155,
},
["Fragrant Air Analysis"] = {
70192,
},
["\"Enchantress\" Perfume"] = {
70234,
},
["\"Forever\" Perfume"] = {
70235,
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
["Snagglebolt's Cloak"] = {
70287,
},
["Caught!"] = {
370823,
424061,
},
["Braincage"] = {
70313,
},
["Precious's Ribbon"] = {
72968,
},
["Soothing Seeds"] = {
70458,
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
201134,
},
["Horde Banner"] = {
133801,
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
["Light's Vengeance"] = {
1253867,
1253868,
1253869,
1253870,
},
["Perky Pug"] = {
70613,
},
["Swing Torch"] = {
70631,
424546,
},
["Deliverance"] = {
441165,
441166,
},
["Lovely Card"] = {
70771,
70774,
70777,
70779,
},
["Belysra's Talisman"] = {
70797,
},
["Dismembering"] = {
70813,
},
["Bloodtalon Whistle"] = {
70874,
},
["Pet School"] = {
70884,
},
["Hook Shot"] = {
70885,
87937,
},
["Raptor Rope"] = {
70927,
},
["Horn of Tal'doren"] = {
71061,
},
["Lovely Rose"] = {
71087,
},
["Unsated Craving"] = {
71168,
},
["Remote Control Fireworks"] = {
71170,
},
["Frozen Orb"] = {
361372,
397646,
397710,
397712,
},
["X-45 Heartbreaker"] = {
71342,
},
["Capture Lasher Seed"] = {
71349,
},
["Heirloom Experience Bonus +5%"] = {
71354,
},
["Rapier of the Gilnean Patriots"] = {
71388,
},
["Item - Icecrown 25 Emblem Melee Trinket"] = {
71397,
},
["Item - Icecrown 10 Normal Melee Trinket"] = {
71402,
},
["Item - Icecrown Dungeon Melee Trinket"] = {
71404,
},
["Anger Capacitor"] = {
71406,
71545,
348249,
},
["Crack Coconut"] = {
71421,
},
["+10 Fishing"] = {
71435,
},
["Teleport: Booty Bay"] = {
71436,
},
["Item - Icecrown 25 Normal Melee Trinket"] = {
71519,
},
["Item - Icecrown 10 Heroic Melee Trinket"] = {
71540,
},
["Item - Icecrown 25 Heroic Melee Trinket"] = {
71562,
},
["Deadly Precision"] = {
71563,
},
["Item - Icecrown Dungeon Healer Trinket"] = {
71567,
},
["Urgency"] = {
71568,
},
["Increased Fortitude"] = {
71569,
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
["Item - Icecrown 25 Emblem Healer Trinket"] = {
71585,
},
["Item - Icecrown 25 Normal Caster Trinket 1 Base"] = {
71602,
},
["Item - Icecrown 25 Normal Caster Trinket 2"] = {
71606,
},
["Release of Light"] = {
71607,
71646,
},
["Item - Icecrown 25 Normal Healer Trinket 2"] = {
71611,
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
},
["Icecrown - Reputation Ring - Melee Path"] = {
71650,
},
["Icecrown - Reputation Ring - Tank Path"] = {
71653,
},
["Icecrown - Reputation Ring - Healer Path"] = {
71655,
},
["Fossil Finder 3000"] = {
71684,
},
["Angler"] = {
71692,
},
["Dig Up Enormous Dinosaur Bone"] = {
71697,
},
["Crafty Bomb"] = {
71755,
},
["Light's Blessing"] = {
241712,
},
["Throw Meat"] = {
71775,
},
["Wrathful Gladiator's Frost Wyrm"] = {
71810,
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
["Bilgewater Cartel Banner"] = {
1218159,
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
["Item - Icecrown 25 Normal Dagger Proc"] = {
71880,
},
["Item - Icecrown 25 Heroic Dagger Proc"] = {
71892,
},
["Funeral Offering"] = {
71898,
},
["Item - Shadowmourne Legendary"] = {
71903,
},
["Irresistible Pool Pony"] = {
71914,
},
["Gas Mask Visual (Purple)"] = {
71947,
},
["Scrape Sticky Tar"] = {
71969,
71978,
},
["Vile Fumes"] = {
71988,
},
["Whiteout"] = {
278541,
},
["Place Territorial Fetish"] = {
72070,
},
["Invincible"] = {
72286,
},
["Item - Icecrown Reputation Ring Melee"] = {
72413,
},
["Item - Icecrown Reputation Ring Tank Trigger"] = {
72415,
},
["Item - Icecrown Reputation Ring Caster Trigger"] = {
72417,
},
["Item - Icecrown Reputation Ring Healer Trigger"] = {
72419,
},
["Life Infusion"] = {
72424,
},
["Throw Burning Rum"] = {
72520,
},
["Call Megs"] = {
72547,
},
["Body And Soul: Yngwie's Body - Master"] = {
72652,
},
["Throw Hyena Chunk"] = {
72659,
},
["Scent of Blood"] = {
213887,
277679,
},
["Abracadaver!"] = {
72770,
},
["Transforming"] = {
418584,
},
["Icebound Frostbrood Vanquisher"] = {
72807,
},
["Bloodbathed Frostbrood Vanquisher"] = {
72808,
},
["Place Blessed Offerings"] = {
72853,
},
["Super Booster Rocket Boots"] = {
72891,
},
["Rockin' Powder Infused Rocket Boots"] = {
72971,
},
["Refurbished Ogre Suit"] = {
72984,
},
["Bootzooka"] = {
73066,
},
["Throw Morsel"] = {
73068,
},
["Deploy Radiageigatron"] = {
73082,
},
["Murloc Leash"] = {
73108,
95847,
},
["Bramblestaff"] = {
73141,
},
["Vigilance"] = {
454679,
},
["Flashing Carnelian"] = {
73224,
},
["Stormy Zephyrite"] = {
73229,
},
["Subtle Alicite"] = {
73231,
},
["Defender's Nightstone"] = {
73242,
},
["Guardian's Nightstone"] = {
73244,
},
["Purified Nightstone"] = {
73245,
},
["Retaliating Nightstone"] = {
73248,
},
["Polished Hessonite"] = {
73258,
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
["Fine Hessonite"] = {
73269,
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
["Zen Jasper"] = {
73280,
},
["Place Candle of Beckoning"] = {
73287,
},
["Crimson Deathcharger"] = {
73313,
},
["Frostborn Illusion"] = {
73320,
},
["Portal: Dalaran"] = {
73324,
},
["Leap of Faith"] = {
384975,
441471,
441472,
},
["Tabard of the Lightbringer"] = {
73326,
},
["Lament of the Highborne"] = {
73331,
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
["Clap 'em in Irons"] = {
73387,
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
["Satchel of Grenades"] = {
73417,
},
["Tame Vampiric Duskbat"] = {
73461,
},
["Tame Plagued Bruin"] = {
73462,
},
["Tame Vicious Night Web Spider"] = {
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
["Band of Blades"] = {
73498,
},
["Abyssal Clam"] = {
73500,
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
["Elementium Destroyer's Ring"] = {
73520,
},
["Brazen Elementium Medallion"] = {
73521,
},
["King of Boars"] = {
73522,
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
["Spirit Bomb"] = {
191332,
},
["Kaja'Cola Zero-One"] = {
73583,
},
["Stardust"] = {
73619,
229110,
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
["Stardust No. 2"] = {
73667,
},
["Poison Extraction Totem"] = {
73673,
},
["Blastshadow's Soulstone"] = {
73702,
},
["Thonk's Spyglass"] = {
73817,
},
["Firestorm"] = {
333097,
},
["Motivate"] = {
74035,
},
["Icecrown - Reputation Ring - Strength Path"] = {
73961,
},
["Mental Training"] = {
73984,
},
["Place Poster"] = {
74033,
74098,
},
["Burning Incense"] = {
74075,
},
["Summon Spirit of Lo'Gosh"] = {
74475,
},
["Summon Spirit of Goldrinn"] = {
74474,
},
["Knock Out Recruit"] = {
74087,
},
["Mastery"] = {
74132,
74226,
74238,
104338,
165485,
165535,
},
["Summon Spawn of Smolderos"] = {
74138,
},
["Feed Spawn of Smolderos"] = {
74142,
},
["Perform Speech"] = {
74148,
74222,
},
["Blow Bubble"] = {
74151,
77825,
},
["Deploy Butcherbot"] = {
74175,
},
["Twilight Firelance Equipped"] = {
74180,
},
["Flap"] = {
164862,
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
["Mighty Stats"] = {
74191,
},
["Lesser Power"] = {
74192,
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
74225,
},
["Power Torrent"] = {
74242,
},
["Windwalk"] = {
74244,
},
["Greater Critical Strike"] = {
74247,
74248,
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
["Cult Disguise"] = {
74267,
},
["Seal Dream Portal"] = {
74409,
},
["Capture Gordok Soul"] = {
74415,
},
["Doomsday Messenger"] = {
74491,
},
["Savage Leather"] = {
74493,
},
["Feed Berries"] = {
74513,
},
["Identity Crisis"] = {
74589,
},
["Rescuing"] = {
254276,
},
["Rally Wild Hippogryff"] = {
74674,
},
["Rally Wild Wisp"] = {
74738,
},
["Rally Wild Treant"] = {
74756,
},
["Bottle of Grog"] = {
75541,
75542,
},
["Subjugate"] = {
74763,
},
["Paint Bomb"] = {
74797,
},
["Summon Verinias"] = {
74804,
},
["Gnomeregan Overcloak"] = {
74842,
},
["Blazing Hippogryph"] = {
74856,
},
["Instant Statue"] = {
74890,
},
["Attune"] = {
74903,
},
["Wooly White Rhino"] = {
74918,
},
["Frigid Frostling"] = {
74932,
},
["Inspiration"] = {
227098,
},
["Ping"] = {
294447,
},
["Frogs Away!"] = {
74977,
},
["Place Modified Earthbind Totem"] = {
74994,
},
["Subdue Naga"] = {
75005,
},
["Vol'jin's War Drums"] = {
75102,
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
["Blue Crashin' Thrashin' Racer Controller"] = {
75111,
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
["Embersilk Net"] = {
75148,
},
["Ghostly Spellthread"] = {
75149,
},
["Powerful Ghostly Spellthread"] = {
75150,
75310,
},
["Enchanted Spellthread"] = {
75151,
},
["Powerful Enchanted Spellthread"] = {
75152,
75309,
},
["Mount Sea Turtle"] = {
75189,
},
["Weakening"] = {
75192,
},
["Flamebreaker"] = {
75206,
},
["Vashj'ir Seahorse"] = {
75207,
},
["Black Embersilk Gown"] = {
75288,
},
["High Society Top Hat"] = {
75289,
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
89183,
},
["Toshe's Hunting Spear"] = {
75342,
},
["Inflate Air Balloon"] = {
75346,
},
["Fisticuffs"] = {
394019,
},
["Shark Bait"] = {
75400,
},
["Rally"] = {
433115,
},
["Item - Chamber of Aspects 25 Melee Trinket"] = {
75455,
},
["Item - Chamber of Aspects 25 Heroic Melee Trinket"] = {
75457,
},
["Item - Chamber of Aspects 25 Nuker Trinket"] = {
75465,
},
["Item - Chamber of Aspects 25 Heroic Nuker Trinket"] = {
75474,
},
["Item - Chamber of Aspects 25 Tank Trinket"] = {
75475,
},
["Item - Chamber of Aspects 25 Heroic Tank Trinket"] = {
75481,
},
["Eyes of Twilight"] = {
75490,
75495,
},
["Sticky Webbing"] = {
341750,
},
["Gnomeregan Pride"] = {
75531,
},
["Darkspear Pride"] = {
75532,
},
["Drop Bait"] = {
75535,
},
["Flame Ascendancy"] = {
75554,
},
["Throw Watery Orb"] = {
75564,
},
["Break Lodestone"] = {
75594,
},
["Frosty Flying Carpet"] = {
75596,
75597,
},
["Celestial Dragon"] = {
75613,
},
["Celestial Steed"] = {
75614,
},
["Speedbarge Diving Helm"] = {
75651,
},
["Ping Guard"] = {
75682,
},
["Pirate's Crowbar"] = {
75689,
},
["Darkspear Overcloak"] = {
75693,
},
["Seeds of Discord"] = {
75724,
},
["Rampant Growth"] = {
278515,
},
["River Boat"] = {
76203,
},
["Anemone Chemical Extraction"] = {
75868,
},
["Lil' XT"] = {
75906,
},
["X-53 Touring Rocket"] = {
75973,
},
["Emergency Rocket Pack"] = {
162896,
},
["Flourish"] = {
184879,
},
["Apply Anemone Chemicals"] = {
76033,
},
["Burning Wound"] = {
346279,
},
["Carrying a Bear"] = {
76119,
},
["Fire Powered"] = {
76139,
},
["Earth Powered"] = {
76142,
},
["Wind Powered"] = {
76145,
},
["Water Powered"] = {
76148,
},
["Ebonsteel Belt Buckle"] = {
76168,
76439,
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
["Fury of the Wolf"] = {
76201,
97498,
97605,
},
["Summon Emerald Flameweaver"] = {
76212,
},
["Destroying Core"] = {
76241,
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
["Stormforged Bracers"] = {
76280,
},
["Stormforged Gauntlets"] = {
76281,
},
["Stormforged Belt"] = {
76283,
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
["Spiralung"] = {
76350,
},
["Bait Orca"] = {
76382,
},
["Water Jet"] = {
213385,
},
["Horn of Cenarius"] = {
76421,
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
92437,
},
["Elementium Shield Spike"] = {
76441,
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
["Fake Treasure"] = {
76488,
},
["Throw Keg"] = {
434376,
},
["Create Enchanted Sea Snack"] = {
76536,
},
["Throw Sea Snack"] = {
76550,
},
["Place Drake Skull"] = {
76559,
},
["Crab Entrails"] = {
76581,
},
["Drums of the Turtle God"] = {
76607,
},
["Create La-La's Medallion"] = {
76644,
},
["Release Bait"] = {
76694,
},
["Offering"] = {
76724,
},
["Opening Horde Cage"] = {
76734,
},
["Calling Blaithe"] = {
76759,
},
["Opening Huntress Illiona's Cage"] = {
76762,
},
["Fastening Chain"] = {
76795,
},
["Soul Stick"] = {
76873,
},
["Dissolve Ore"] = {
76958,
},
["Incendicite Scraper"] = {
77020,
},
["Disrupt Ritual"] = {
87026,
87142,
},
["Pry Armor"] = {
77231,
},
["Pound Pewter"] = {
77275,
},
["Blade of the Naz'jar Battlemaiden"] = {
77292,
},
["Crude Rubbing Kit"] = {
77295,
},
["Highborne Prison"] = {
77306,
},
["Restock Ammo"] = {
77313,
},
["Burn Constriction Totem"] = {
77314,
},
["Splithoof Brand"] = {
77327,
},
["Signal Rocket"] = {
77346,
},
["Examining"] = {
214263,
},
["Scrying"] = {
86382,
},
["Stone Knife"] = {
77380,
},
["Stone Throw"] = {
163085,
185980,
},
["Setup an Oil Drilling Rig"] = {
77390,
},
["A Prayer for Aviana"] = {
77394,
},
["Planting Dynamite Bundle"] = {
77416,
},
["Collecting Charred Granite"] = {
77420,
},
["Throw Alliance Weapon Crate"] = {
77526,
},
["Blood Ritual"] = {
187395,
},
["Pump Overload"] = {
77585,
},
["Thal'darah's Hippogryph Whistle"] = {
77631,
},
["Ping Bunny"] = {
122816,
},
["Throw Rope"] = {
77664,
398591,
},
["Fire Whirl"] = {
361451,
397207,
397715,
397717,
431777,
432746,
432748,
432750,
},
["Breathstone"] = {
77671,
},
["Hurl Net"] = {
77682,
},
["Rescue Flare"] = {
77741,
},
["Stampeding Roar"] = {
441497,
441498,
},
["Tortolla's Shell"] = {
77770,
},
["Give Rune of Return"] = {
77819,
},
["Dig for Artifacts"] = {
77821,
},
["Alliance Standard"] = {
77935,
},
["Horde Standard"] = {
77951,
},
["Arming Land Mine"] = {
77976,
},
["Lure"] = {
78047,
81945,
},
["Tracking"] = {
474095,
},
["Heavy Savage Armor Kit"] = {
78166,
78437,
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
["Absolute Zero"] = {
334692,
},
["Summon Eel-splosive Device"] = {
78277,
78514,
},
["Dominate Creature"] = {
78287,
},
["Whip 'Em"] = {
78315,
},
["Voodoo Power"] = {
78336,
},
["Blow Kobold War Horn"] = {
78341,
},
["Natural Gas Bomb"] = {
78348,
},
["Firefighting Gear"] = {
78363,
},
["Erunak's Confinement Totem"] = {
78365,
},
["Savage Cloak"] = {
78380,
},
["Mini Thor"] = {
78381,
},
["Tsunami Bracers"] = {
78388,
},
["Plant Ironforge Banner"] = {
78395,
},
["Tsunami Belt"] = {
78396,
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
["Iron Hammer Bomb"] = {
78499,
},
["Extract Oil"] = {
78547,
},
["Toss Torch"] = {
85600,
},
["Seahorse Lasso"] = {
78612,
},
["Deepstone Oil"] = {
78640,
},
["Arrest"] = {
78628,
},
["Blue Mini Jouster"] = {
78683,
},
["Gold Mini Jouster"] = {
78685,
},
["Mysterious Potion"] = {
78778,
},
["Buttonwillow's Hand Grenade"] = {
78811,
},
["Projectile Vomit"] = {
78830,
},
["Enohar's Explosive Arrow"] = {
78838,
},
["Summon Goblin Nurse"] = {
78922,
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
["Concentration"] = {
78993,
},
["Attuned Runestone of Binding"] = {
79045,
},
["Valoren's Shrinkage Totem"] = {
79127,
},
["Boom Boots"] = {
79160,
},
["Spiritwalker's Grace"] = {
441619,
441620,
},
["Sandbag Visual [DND]"] = {
79252,
},
["Summon Lou's House"] = {
79262,
},
["Summon Shadowy Figure"] = {
167449,
},
["Revantusk Drums"] = {
79402,
},
["Wake Harvest Golem"] = {
79436,
},
["Offer Westfall Stew"] = {
79450,
},
["Full Belly"] = {
377087,
},
["Ghost Elixir"] = {
79468,
},
["Flask of Steelskin"] = {
79469,
},
["Flask of the Draconic Mind"] = {
79470,
},
["Flask of the Winds"] = {
79471,
},
["Flask of Titanic Strength"] = {
79472,
},
["Elixir of the Naga"] = {
79474,
},
["Earthen Armor"] = {
79475,
},
["Volcanic Power"] = {
79476,
},
["Elixir of the Cobra"] = {
79477,
},
["Elixir of Deep Earth"] = {
79480,
},
["Impossible Accuracy"] = {
79481,
},
["Control Akil'darah"] = {
79500,
},
["Tiki Torch"] = {
79513,
},
["Potion of Shrouding"] = {
79528,
},
["Spear"] = {
79572,
},
["Vision of the Past"] = {
79586,
},
["Deathblood Venom"] = {
79625,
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
},
["A Lashtail Hatchling: Summon Questgiver Hatchling"] = {
79648,
},
["Elementium Grapple Line"] = {
79688,
},
["Earthen Ring Proclamation"] = {
79715,
},
["Destroy Mechano-Tank"] = {
79751,
},
["Blind Sentry"] = {
79781,
},
["Shoe Shine"] = {
192930,
},
["Target"] = {
80101,
},
["Burning Twig"] = {
80108,
},
["Gurubashi Skull"] = {
80114,
},
["Water Hose"] = {
430811,
},
["Spray Water"] = {
80199,
},
["Raptor Food Pouch"] = {
80210,
},
["Horn of the Ancients"] = {
80230,
},
["Teleport: Deepholm"] = {
80256,
},
["Potion of Treasure Finding"] = {
80263,
},
["Potion of Illusion"] = {
80265,
},
["Smash Chain"] = {
80351,
},
["Illusion"] = {
131784,
},
["Explosive Bonding Compound"] = {
80413,
},
["Jade Crystal Composite"] = {
80462,
},
["Ritual of Shadra"] = {
80469,
},
["Prismatic Elixir"] = {
134873,
},
["Mythical Healing Potion"] = {
80498,
},
["Summon Jade Crystal Composte"] = {
80524,
},
["Armor Piercing"] = {
80532,
},
["Worm Bait"] = {
80534,
1250232,
},
["Summon Gurubashi Challenger"] = {
80598,
82594,
},
["Fillet Royal Monkfish"] = {
80615,
},
["Stonefather's Boon: Stonefather's Banner - Cover"] = {
80670,
},
["Rockslide Reagent"] = {
80675,
},
["Control Ettin"] = {
80704,
},
["Westfall Mud Pie"] = {
80760,
},
["Feed Trained Razorbeak"] = {
80782,
},
["Stag Eye Bait"] = {
80868,
},
["Freeing Danforth"] = {
80887,
},
["Razgar's Fillet Knife"] = {
80948,
},
["Kill Golden Stonefish"] = {
80962,
},
["Chabal's Fetish"] = {
80985,
},
["Deepvein's Patch Kit"] = {
80987,
},
["Rally Wild Faerie Dragon"] = {
80989,
},
["Rally Wild Mountain Giant"] = {
80995,
},
["Ironfur"] = {
426512,
},
["Efflorescence"] = {
220184,
},
["Bravo Company Field Kit"] = {
82580,
82587,
},
["Cold Hearted"] = {
288424,
},
["Our Mortal Enemies: Summon Dead-Eye"] = {
81490,
},
["Opening Blackrock Holding Pen"] = {
81515,
},
["Unlocking Ward of Ilgalar"] = {
81776,
},
["Summon Hippogryph"] = {
311750,
},
["Update Interactions"] = {
81882,
107829,
161006,
},
["Gnomish X-Ray Scope"] = {
81932,
},
["R19 Threatfinder"] = {
81933,
},
["Safety Catch Removal Kit"] = {
81934,
},
["Personal World Destroyer"] = {
81937,
},
["Call Stalvan"] = {
82029,
},
["Goldmine's Fire Totem"] = {
82044,
},
["Harris's Ampule"] = {
82058,
},
["De-Weaponized Mechanical Companion"] = {
82173,
},
["Soothing Incense Cloud"] = {
82194,
},
["Jr. Engineer"] = {
82204,
},
["Explosive Bolts"] = {
82207,
},
["Update Phase Shift"] = {
82238,
},
["Strike Resonating Crystal"] = {
82260,
},
["Summon Emerine"] = {
82269,
},
["Happiness"] = {
291561,
},
["Maywiki's Fetish"] = {
82540,
},
["Carve Meat"] = {
82563,
},
["Elementium Dragonling"] = {
82645,
},
["Teleport With Error"] = {
82674,
},
["The Axe of Earthly Sundering"] = {
82747,
},
["Clever Plant Disguise"] = {
82788,
},
["Potent Murloc Pheromone"] = {
82799,
},
["Break"] = {
434651,
},
["Lightning Rod"] = {
443471,
443498,
},
["Hand Grenade"] = {
83108,
},
["Place Dithers' Drum"] = {
83176,
},
["Steam Vent"] = {
452882,
},
["Freeing Slave"] = {
83522,
},
["Draconic Evocation"] = {
83660,
},
["Trogg Crate"] = {
83699,
},
["Fill a Bag of Verlok Miracle-grow"] = {
83792,
},
["Place Basilisk Meat"] = {
83851,
},
["Disrupt Gate"] = {
83883,
},
["Release Diseased Mutant Bush Chicken"] = {
83902,
},
["Place Earthen Ring Banner"] = {
83934,
},
["Dancing Flames"] = {
246654,
},
["Release Ebon Gargoyle"] = {
84009,
},
["Call to Arms"] = {
356684,
364858,
},
["Summon Depleted Totem"] = {
84169,
},
["Deck of Trades"] = {
84193,
},
["Glyph of Deflection"] = {
84212,
},
["Gnome Ingenuity"] = {
84213,
194543,
},
["Crawling Claw"] = {
84263,
},
["Volatile Seaforium Blastpack"] = {
84340,
},
["Loot-A-Rang"] = {
84342,
225762,
},
["Relationship Ray"] = {
84343,
},
["Crackling Flames"] = {
219832,
},
["Holy Thurible"] = {
84375,
},
["Uther's Blessing"] = {
85752,
},
["Cardboard Assassin"] = {
84425,
},
["Heat-Treated Spinning Lure"] = {
95244,
},
["Create Shaft of the Stars"] = {
84446,
},
["Pebble"] = {
84492,
243631,
},
["Barrel of Explosive Ale"] = {
84514,
},
["Zealotry"] = {
278615,
},
["Fossilized Raptor"] = {
84751,
},
["Fossilized Hatchling"] = {
84752,
},
["Shield Mastery"] = {
184927,
},
["Darkmaul"] = {
354358,
},
["Shu'halo Artifacts"] = {
84925,
},
["Rayne's Seed"] = {
84964,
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
["Surge of Conquest"] = {
85011,
92221,
99718,
99749,
102440,
105136,
126708,
182060,
190028,
},
["Surge of Dominance"] = {
85024,
92219,
99720,
99743,
102436,
105138,
126706,
182058,
190030,
},
["Surge of Victory"] = {
85034,
92217,
99722,
99747,
102433,
105140,
126702,
182063,
190029,
},
["Death Cultist Disguise"] = {
85141,
},
["Gather Liquid Sample"] = {
85144,
},
["Bury Blade"] = {
85252,
},
["Trial of the Crypt"] = {
85308,
},
["Summon Portal"] = {
389588,
},
["Landro's Gift Box Surprise"] = {
85325,
},
["Destroy Thresh'jin's Body"] = {
85327,
},
["Puffer Breath"] = {
91722,
},
["Planting Ruby Seed"] = {
85389,
},
["Duskwing's Flare"] = {
85431,
},
["Artillery Flare"] = {
85478,
85481,
},
["Summon Smothering Overgrowth"] = {
85551,
},
["Summon Argent Lightwell"] = {
85590,
},
["Gidwin's Hearthstone"] = {
85609,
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
["Sapphire Sight"] = {
85697,
},
["Attack Signal"] = {
85720,
},
["Summon Heth'Jatar"] = {
85784,
},
["Volcanic Deck"] = {
86043,
},
["Open"] = {
355776,
356030,
368867,
383606,
404574,
421833,
421860,
421862,
},
["Soothing Breeze"] = {
184907,
},
["Hurricane Deck"] = {
86217,
},
["Earthquake Deck"] = {
86229,
},
["Tsunami Deck"] = {
86241,
},
["Activate Teleport Beacon"] = {
86264,
},
["Deconstructing"] = {
86416,
},
["Billy Goat Blast"] = {
86425,
},
["The Elementium Axe"] = {
86466,
},
["Water of Life"] = {
86499,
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
89188,
},
["Read King's Proclamation"] = {
86767,
},
["Wild Energy"] = {
1225834,
},
["Arrest Cultist"] = {
86839,
87355,
},
["Inscription of Unbreakable Quartz"] = {
86847,
},
["Greater Inscription of Unbreakable Quartz"] = {
86854,
},
["Collecting"] = {
218934,
262151,
301161,
1315312,
1315317,
1315318,
1315319,
},
["Fire Portal Controller"] = {
86873,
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
86909,
},
["Greater Inscription of Shattered Crystal"] = {
86907,
},
["Read Journal"] = {
86939,
},
["Ritual of Portals"] = {
86986,
87149,
},
["Summon Holographic Projector"] = {
87020,
},
["Goblin Trike"] = {
87090,
},
["Goblin Turbo-Trike"] = {
87091,
},
["Read Warchief's Proclamation"] = {
87140,
},
["Alliance Banner"] = {
133808,
},
["Douse Fire"] = {
87250,
161761,
},
["Has Water Bucket"] = {
87268,
},
["Marked for Retrieval"] = {
87293,
87296,
},
["Horn of Ramkahen"] = {
87298,
},
["Lil' Deathwing"] = {
87344,
},
["Mech Control Scrambler"] = {
87368,
},
["Create Titan Activation Device"] = {
87585,
},
["Activate Guardian"] = {
87623,
},
["Fortune Cookie"] = {
88019,
},
["Broiled Dragon Feast"] = {
87643,
88011,
},
["Seafood Magnifique Feast"] = {
87644,
88036,
},
["Feathered Lure"] = {
87646,
88017,
},
["Starfire Espresso"] = {
87648,
88045,
},
["Satisfied"] = {
87649,
},
["Storm Totem"] = {
304673,
},
["Eat the Egg"] = {
87863,
},
["Goblin Barbecue Feast"] = {
87915,
},
["Fire LPAC"] = {
87996,
},
["Baked Rockfish"] = {
88003,
},
["Basilisk Liverdog"] = {
88004,
},
["Beer-Basted Crocolisk"] = {
88005,
},
["Silversnap Swim Tonic"] = {
88026,
},
["Broiled Mountain Trout"] = {
88012,
},
["Chocolate Cookie"] = {
88013,
},
["Crocolisk Au Gratin"] = {
88014,
},
["Delicious Sagefish Tail"] = {
88016,
},
["Fish Fry"] = {
88018,
},
["Grilled Dragon"] = {
88020,
},
["Hearty Seafood Soup"] = {
88021,
},
["Highland Spirits"] = {
88022,
},
["Lavascale Fillet"] = {
88024,
},
["Lavascale Minestrone"] = {
88025,
},
["Lightly Fried Lurker"] = {
88028,
},
["Lurker Lunch"] = {
88030,
},
["Mushroom Sauce Mudfish"] = {
88031,
},
["Pickled Guppy"] = {
88033,
},
["Blackbelly Sushi"] = {
88034,
},
["Salted Eye"] = {
88035,
},
["Seasoned Crab"] = {
88037,
},
["Severed Sagefish Head"] = {
88039,
},
["Skewered Eel"] = {
88042,
},
["South Island Iced Tea"] = {
88044,
},
["Tender Baked Turtle"] = {
88046,
},
["Whitecrest Gumbo"] = {
88047,
},
["Refurbished Trooper Uniform"] = {
88236,
},
["Swipe Honey"] = {
88254,
},
["Create Twilight Tripetricine"] = {
88259,
},
["Enchanted Imp Sack"] = {
88354,
},
["Volcanic Stone Drake"] = {
88331,
},
["Drake of the East Wind"] = {
88335,
},
["Teleport: Tol Barad"] = {
89597,
89598,
},
["Fill Furnace Flask"] = {
88418,
},
["Magnetized Scrap Collector"] = {
88434,
},
["Shifted"] = {
88438,
},
["Scraps"] = {
240064,
},
["Baiting"] = {
88449,
123799,
},
["I-Scream Cryocannon"] = {
88452,
},
["Freezing the Pipes: I-Scream Cryocannon Backpack"] = {
88454,
},
["Harvest"] = {
474631,
},
["Consecrated Tripetricine"] = {
88547,
},
["Unlocking Twilight Caravan Chest"] = {
88553,
},
["Burn Hay"] = {
88646,
},
["Slash of Tichondrius"] = {
88697,
},
["Herbouflage"] = {
88728,
},
["Phosphorescent Stone Drake"] = {
88718,
},
["Drake of the West Wind"] = {
88741,
},
["Drake of the North Wind"] = {
88742,
},
["Drake of the South Wind"] = {
88744,
},
["Vitreous Stone Drake"] = {
88746,
},
["Wild Mushroom"] = {
361724,
},
["Brown Riding Camel"] = {
88748,
},
["Tan Riding Camel"] = {
88749,
},
["Grey Riding Camel"] = {
88750,
},
["Bulwark Disguise"] = {
88796,
},
["Draining Venom"] = {
88882,
},
["Wyrmhunter Hooks"] = {
88914,
},
["Elemental Nullifier"] = {
88928,
},
["Spirit Realm"] = {
188023,
},
["Purifying Light"] = {
88983,
},
["Dark Phoenix"] = {
88990,
},
["Mother's Flame"] = {
89008,
},
["Dark Phoenix Hatchling"] = {
89039,
},
["Alexstrasza's Tear"] = {
89040,
},
["Tol Barad Searchlight"] = {
89054,
},
["Baradin Healing Potion"] = {
89078,
},
["Baradin Mana Potion"] = {
89083,
},
["Volcano"] = {
89088,
},
["Shovel"] = {
89089,
},
["Guild Bank 7th Slot"] = {
89145,
},
["Guild Bank 8th Slot"] = {
89146,
},
["Sindweller Blindfold"] = {
89151,
},
["Mighty Earthquake"] = {
89181,
},
["Blackrock Disguise"] = {
89261,
},
["Satiated"] = {
1239149,
},
["Show Eartag"] = {
89297,
},
["Orb of the Stars"] = {
89314,
},
["Restore Vellum"] = {
89375,
},
["Fill Vial"] = {
89402,
427351,
427628,
427630,
427631,
427632,
427633,
},
["Pour Moonwell Water"] = {
89406,
},
["Mallet!"] = {
89431,
},
["Razor-Sharp Scorpid Barb"] = {
89447,
},
["Rustberg Seagull"] = {
89472,
},
["Horn of the Callers"] = {
89477,
},
["Guild Battle Standard"] = {
89479,
90626,
90628,
90631,
90632,
90633,
},
["Shoulder-Mounted Drake-Dropper"] = {
89557,
},
["Blackrock Cudgel of Discipline"] = {
89562,
},
["Tol Barad Bandage"] = {
89595,
},
["Summon Rainbow"] = {
89622,
132610,
},
["Big Daddy"] = {
89637,
},
["Armadillo Pup"] = {
89670,
},
["Lit Candle"] = {
1280853,
1281709,
},
["Collect Specimen"] = {
89752,
},
["Worgsaw"] = {
89776,
},
["Burn Twilight Book"] = {
89777,
},
["Meteor Shard"] = {
245729,
265353,
},
["Megaflare"] = {
89809,
},
["Helcular's Rod"] = {
89821,
},
["Grab Oil Balloon"] = {
89822,
},
["Oil Shredder"] = {
89828,
},
["Baradin's Wardens Commendation"] = {
89835,
},
["Hellscream's Reach Commendation"] = {
89836,
},
["Breath of Cenarius"] = {
89914,
},
["Indomitable"] = {
108007,
109785,
109786,
},
["Call of the Red Dragonflight"] = {
90079,
},
["Capture Wisp"] = {
90114,
90156,
},
["Shroud of the Makers"] = {
90139,
},
["Bloom"] = {
176160,
},
["Send Event 27246"] = {
90283,
},
["Free Fireguard"] = {
90292,
},
["Destroy Weapon"] = {
90332,
},
["Poison Grain Supplies"] = {
90417,
},
["Surging Tides"] = {
278713,
},
["Clockwork Gnome"] = {
90523,
},
["Golden King"] = {
90621,
},
["Fox Kit"] = {
90637,
},
["Duskingdawn's Blessing"] = {
90679,
},
["Baradin's Wardens Battle Standard"] = {
90687,
},
["Hellscream's Reach Battle Standard"] = {
90688,
},
["Mindfletcher"] = {
90842,
},
["Item - Proc Spell Power"] = {
90848,
90897,
90990,
90993,
91048,
},
["Item - Stacking Spell Power"] = {
90855,
},
["Call of the Banshee"] = {
90976,
},
["Item - Proc Haste Rating"] = {
90886,
91142,
91822,
92044,
92125,
92343,
92350,
},
["Witching Hourglass"] = {
90888,
},
["Fury of the Earthen"] = {
90889,
},
["Item - Proc Crit Rating"] = {
90892,
92054,
92127,
92353,
144202,
},
["Kiss of Death"] = {
336133,
},
["Tendrils of Darkness"] = {
90899,
},
["Item - Proc Stacking Spell Power"] = {
90943,
91031,
92326,
},
["Dead Winds"] = {
90986,
},
["Arrival of the Naaru"] = {
91752,
},
["Crescendo of Suffering"] = {
91003,
},
["Song of Sorrow"] = {
90998,
},
["Item - Proc Spell Power On Dmg"] = {
91011,
92319,
},
["Soul Power"] = {
91019,
},
["Item - Proc Mastery"] = {
91025,
92322,
177085,
177098,
},
["Heart's Judgment"] = {
91041,
92328,
},
["Summon Mau'ari"] = {
91073,
},
["Item - Proc Wandering DoT"] = {
91080,
},
["Place Goblin Pocket-Nuke"] = {
91085,
},
["Leviathan"] = {
91135,
179830,
},
["Leviathan's Wisdom"] = {
91136,
},
["Item - Proc Versatility On Crit"] = {
91137,
},
["Cleansing Tears"] = {
91140,
},
["Rainsong"] = {
91144,
},
["Item - Proc Versatility"] = {
91148,
91150,
91186,
92333,
146316,
},
["Expansive Soul"] = {
91155,
},
["Item - Proc Intellect"] = {
91193,
126268,
138896,
146183,
},
["The Innkeeper's Daughter"] = {
94719,
},
["Ramkahen Badge of Valor"] = {
91290,
},
["Egg Shell"] = {
91296,
91308,
},
["Item - Proc Stacking Versatility"] = {
91321,
92330,
},
["Blind Spot"] = {
91322,
92331,
},
["Heavy Lifting"] = {
91336,
},
["Item - Proc Stacking Strength"] = {
91339,
91811,
138758,
},
["Tidehunter's Blessing"] = {
91340,
},
["Tiny Shale Spider"] = {
91343,
},
["Battle!"] = {
91344,
},
["Favored"] = {
91345,
},
["Polarization"] = {
91351,
91352,
},
["Item - Proc Haste On Crit"] = {
91353,
92056,
},
["Item - Proc Strength"] = {
91361,
91817,
92346,
126583,
138701,
138871,
146247,
146251,
148901,
},
["Heartened"] = {
91365,
},
["Item - Proc Strength On Crit"] = {
91366,
91369,
},
["Battle Prowess"] = {
91374,
91376,
},
["Offer Water"] = {
91400,
},
["Totem Overcharge"] = {
91647,
},
["Fountain of Knowledge"] = {
91743,
},
["Wind Chime"] = {
91749,
},
["Receive the Blessing of the Old God"] = {
91754,
},
["Whisper"] = {
91756,
},
["Endure the Transformation"] = {
91760,
},
["Wisp Form"] = {
91771,
},
["Place Flintlocke's Explosives"] = {
91787,
},
["Thrill of Victory"] = {
91828,
},
["Item - Proc Stacking Activator (5)"] = {
91833,
},
["Forged Fury"] = {
91836,
},
["Ping Signal Flare"] = {
91957,
},
["Place Ticker's Explosives"] = {
91976,
},
["Cancel Trap Aura"] = {
92028,
},
["Power of Focus"] = {
92045,
},
["Final Key"] = {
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
226990,
},
["Nimble"] = {
92071,
},
["Grace"] = {
92090,
},
["Item - Proc Stacking Agility"] = {
92086,
92105,
138757,
},
["Grace of the Herald"] = {
92088,
},
["Item - Proc Agility On Crit"] = {
92095,
92097,
},
["Speed of Thought"] = {
92098,
92099,
},
["Item - Proc Increased Attack Power"] = {
92114,
},
["Enigma"] = {
92123,
},
["Fiery Slash"] = {
1249338,
},
["Scarab Storm"] = {
92146,
},
["Ultramarine Qiraji Battle Tank"] = {
92155,
},
["Mentally Prepared"] = {
92162,
},
["Item - Proc Mastery Rating"] = {
92164,
95878,
144204,
},
["Hardened Shell"] = {
129787,
},
["Great Fortitude"] = {
92172,
},
["Carcinized Adaptation"] = {
92175,
},
["Lead Plating"] = {
92185,
},
["Item - Proc Armor"] = {
92180,
126237,
126534,
},
["Amazing Fortitude"] = {
92186,
92187,
1256126,
},
["Blademaster"] = {
92199,
92200,
},
["Duelist"] = {
92207,
},
["Item - Proc Dodge"] = {
92209,
},
["Memory of Invincibility"] = {
92213,
92357,
},
["Image of Immortality"] = {
92222,
},
["Spectral Steed"] = {
92231,
},
["Item - Proc Dodge Below 35%"] = {
92234,
},
["Item - Proc Mastery Below 35%"] = {
92236,
92356,
},
["Blast Tape"] = {
92245,
},
["Item - Collecting Mana"] = {
92272,
},
["Emergency Pool Pony"] = {
92317,
},
["Summon Fallen Footman"] = {
92336,
},
["Summon Fallen Grunt"] = {
92337,
},
["Guild Page"] = {
92395,
92396,
},
["Guild Herald"] = {
92397,
92398,
},
["Cauldron of Battle"] = {
92643,
92649,
},
["Big Cauldron of Battle"] = {
92688,
92712,
},
["Flask of Battle"] = {
92679,
},
["Place Ricket's Ticker"] = {
92786,
},
["Burgy Blackheart's Handsome Hat"] = {
93095,
},
["Light's Embrace"] = {
95216,
},
["Tilt at Windmills"] = {
93225,
},
["Dying Breath"] = {
93229,
},
["Horn of the Traitor"] = {
93248,
},
["Sandstone Drake"] = {
93326,
},
["Vial of the Sands"] = {
93328,
},
["Champion of Ramkahen"] = {
93337,
},
["Champion of the Earthen Ring"] = {
93339,
},
["Champion of the Guardians of Hyjal"] = {
93341,
},
["Champion of Therazane"] = {
93347,
},
["Champion of the Wildhammer Clan"] = {
93368,
},
["Close Tesseract"] = {
93392,
},
["Update Zone Auras"] = {
93425,
305124,
344479,
},
["Haleh Back"] = {
93445,
},
["Landro's Lil' XT"] = {
93624,
},
["Stay of Execution"] = {
96988,
97145,
},
["Sands of Time"] = {
225124,
246822,
246874,
},
["Mottled Drake"] = {
93623,
},
["Grim Campfire"] = {
93636,
},
["Kor'kron Annihilator"] = {
93644,
},
["Mr. Grubbs"] = {
93739,
},
["Lunk's Kudos"] = {
93749,
},
["Sullah's Pygmy Pen"] = {
93753,
},
["Hyena Bait"] = {
93770,
},
["Equalize Viewpoint"] = {
93773,
},
["Pilla"] = {
93791,
},
["Stormwind Champion"] = {
93795,
},
["Ironforge Champion"] = {
93805,
},
["Darnassus Champion"] = {
93806,
},
["Rainbow Generator"] = {
203534,
},
["Exodar Champion"] = {
93811,
},
["Tiny Flamefly"] = {
93813,
},
["Bubbles"] = {
93815,
437600,
},
["Gilneas Champion"] = {
93816,
},
["Scooter the Snail"] = {
93817,
},
["Lizzy"] = {
93818,
},
["Gnomeregan Champion"] = {
93821,
},
["Singing Sunflower"] = {
93823,
},
["Orgrimmar Champion"] = {
93825,
},
["Darkspear Champion"] = {
93827,
},
["Silvermoon Champion"] = {
93828,
},
["Bilgewater Champion"] = {
93830,
},
["Enchanted Lantern"] = {
93836,
93841,
},
["Magic Lamp"] = {
93837,
93843,
},
["Elementium Geode"] = {
93838,
},
["Dummy Self"] = {
294870,
},
["Bees!"] = {
441135,
},
["Deathy"] = {
94070,
},
["Champion of the Dragonmaw Clan"] = {
94158,
},
["Flask of Flowing Water"] = {
94160,
},
["Shackle Camel"] = {
94428,
},
["Undercity Champion"] = {
94462,
},
["Thunder Bluff Champion"] = {
94463,
},
["Electrostatic Condenser"] = {
94559,
},
["Sword Dance"] = {
94690,
},
["Elementium Gutslicer"] = {
94718,
},
["Forged Elementium Mindcrusher"] = {
94732,
},
["Firelord's Draught"] = {
94826,
},
["Egg Disguise"] = {
95035,
},
["Sight Beyond Sight"] = {
95061,
},
["Rhea's Child"] = {
95185,
},
["Tosselwrench's Shrinker"] = {
95227,
},
["+3 Mining"] = {
95521,
},
["Increased Fear Break Threshold"] = {
95677,
},
["The Deepest Night"] = {
95678,
127890,
},
["Willful Ember Topaz"] = {
95754,
},
["Lucent Ember Topaz"] = {
95755,
},
["Resplendent Ember Topaz"] = {
95756,
},
["Moonkin Hatchling"] = {
95786,
95909,
247429,
},
["Lil' Ragnaros"] = {
95787,
},
["Candy Cleanser"] = {
95853,
},
["Opening Sunken Horde Chest"] = {
95864,
},
["Lightning in a Bottle"] = {
95870,
},
["Meteor Magnet"] = {
95871,
},
["Undying Flames"] = {
95872,
},
["Searing Words"] = {
95874,
235007,
},
["Heartsparked"] = {
95875,
},
["La-La's Song"] = {
95877,
},
["Devourer's Stomach"] = {
95879,
},
["Emissary's Watch"] = {
95880,
},
["Omarion's Gift"] = {
95881,
},
["Underlord's Mandible"] = {
95882,
},
["Cancel See Invis"] = {
99648,
},
["Dousing Agent"] = {
95964,
96022,
},
["Feed Wintersaber Cub"] = {
95968,
95994,
},
["Summon Winterspring Cub"] = {
95971,
},
["+12 Fishing"] = {
96043,
},
["Assemble Wintersaber Toy"] = {
96048,
},
["Throw Wintersaber Toy"] = {
96059,
},
["Fed"] = {
96087,
123803,
},
["Siphon Oil"] = {
96107,
},
["Deploy Lifesaving Device"] = {
96125,
},
["Scalding Murglesnout"] = {
96133,
},
["Roots Range Increase"] = {
96148,
},
["Corrupted Egg Shell"] = {
96173,
},
["Vivid Dream Emerald"] = {
96226,
},
["Greater Inscription of Vicious Intellect"] = {
96249,
},
["Greater Inscription of Vicious Strength"] = {
96250,
},
["Greater Inscription of Vicious Agility"] = {
96251,
},
["Agile Shadowspirit Diamond"] = {
96255,
},
["Reverberating Shadowspirit Diamond"] = {
96256,
},
["Burning Shadowspirit Diamond"] = {
96257,
},
["+1 Fishing"] = {
96285,
},
["Reinforced Fishing Line"] = {
96286,
},
["Kalytha's Haunted Locket"] = {
96312,
},
["Hero's Hearthstone"] = {
96333,
},
["Veteran's Hearthstone"] = {
96334,
},
["Summon Firebeak Enabler"] = {
96352,
},
["Fireproof Reins"] = {
96354,
},
["Armored Razzashi Raptor"] = {
96491,
},
["Swift Zulian Panther"] = {
96499,
},
["Amani Dragonhawk"] = {
96503,
},
["Snake Eyes"] = {
275846,
},
["Panther Cub"] = {
96571,
},
["Spirit World"] = {
155161,
},
["Wildfire"] = {
288755,
398872,
432445,
433356,
},
["Throw Poison"] = {
196039,
},
["Landro's Lichling"] = {
96817,
},
["Nightsaber Cub"] = {
96819,
},
["Use Dragon Kite 2-pack"] = {
96864,
97584,
},
["Focused Fire"] = {
278531,
},
["Weight of a Feather"] = {
96879,
97117,
},
["Tipping of the Scales"] = {
96880,
},
["Variable Pulse Lightning Capacitor"] = {
96887,
97119,
},
["Hungerer"] = {
96910,
97126,
},
["Tooga's Shell"] = {
96919,
},
["Apparatus of Khaz'goroth"] = {
96924,
},
["Blessing of Khaz'goroth"] = {
96934,
97127,
},
["Loom of Fate"] = {
96947,
97130,
},
["Necromantic Focus"] = {
96963,
97132,
},
["Eye of Blazing Power"] = {
96967,
97137,
},
["Matrix Restabilizer"] = {
96976,
97138,
},
["Vessel of Acceleration"] = {
96981,
97143,
},
["Mark of the Firelord"] = {
97007,
97146,
},
["Fiery Quintessence"] = {
97008,
97176,
},
["Ancient Petrified Seed"] = {
97009,
97177,
},
["Essence of the Eternal Flame"] = {
97010,
97179,
},
["Guardian's Staff"] = {
97012,
},
["Eat Cone of Cold"] = {
97020,
97602,
},
["Blood Elf Female Mask"] = {
97026,
},
["Blood Elf Male Mask"] = {
97030,
},
["Draenei Female Mask"] = {
97033,
},
["Draenei Male Mask"] = {
97034,
},
["Dwarf Female Mask"] = {
97035,
},
["Dwarf Male Mask"] = {
97054,
},
["Gnome Female Mask"] = {
97055,
},
["Gnome Male Mask"] = {
97056,
},
["Goblin Female Mask"] = {
97057,
},
["Goblin Male Mask"] = {
97058,
},
["Human Female Mask"] = {
97059,
},
["Human Male Mask"] = {
97061,
},
["Night Elf Female Mask"] = {
97062,
},
["Night Elf Male Mask"] = {
97063,
},
["Orc Female Mask"] = {
97096,
},
["Orc Male Mask"] = {
97097,
},
["Tauren Female Mask"] = {
97107,
},
["Tauren Male Mask"] = {
97108,
},
["Troll Female Mask"] = {
97109,
},
["Troll Male Mask"] = {
97111,
},
["Undead Female Mask"] = {
97112,
},
["Undead Male Mask"] = {
97113,
},
["Worgen Female Mask"] = {
97115,
},
["Worgen Male Mask"] = {
97116,
},
["Murloc Female Mask"] = {
97150,
},
["Murloc Male Mask"] = {
97159,
},
["Naga Female Mask"] = {
97162,
},
["Naga Male Mask"] = {
97163,
},
["Ogre Female Mask"] = {
97165,
},
["Ogre Male Mask"] = {
97166,
},
["Vrykul Female Mask"] = {
97167,
},
["Vrykul Male Mask"] = {
97169,
},
["Quill of the Bird-Queen"] = {
97241,
97324,
},
["Guild Champion"] = {
97340,
97341,
},
["HMC - Test Spell"] = {
97343,
},
["Flameward Hippogryph"] = {
97359,
},
["War Party Hitching Post"] = {
97394,
},
["Pureblood Fire Hawk"] = {
97493,
},
["Felfire Hawk"] = {
97501,
},
["Blessing of Aessina"] = {
97517,
},
["Fool's Gold"] = {
97555,
},
["Corrupted Fire Hawk"] = {
97560,
},
["Savage Raptor"] = {
97581,
},
["Winterspring Cub"] = {
97638,
},
["Enchanted Salve"] = {
97670,
},
["Timeless Eye"] = {
97708,
},
["Lashtail Hatchling"] = {
97779,
},
["Flare Gun"] = {
230007,
230342,
268951,
},
["Void-Touched"] = {
1264426,
},
["[DND] Ring Master"] = {
97866,
},
["Legs"] = {
98079,
},
["Throw Rat"] = {
98181,
},
["Amani Battle Bear"] = {
98204,
},
["Has Rat"] = {
98208,
},
["The Bitter Pill"] = {
98261,
},
["Burning Hunger"] = {
364454,
},
["[DND] Has Direhammer's Boots"] = {
98356,
},
["Severed Azurefin Head"] = {
98414,
},
["Vrykul Drinking Horn"] = {
98444,
},
["Trapped in Amber"] = {
98445,
},
["Haunted War Drum"] = {
98447,
},
["Tholo's Thermometer"] = {
98511,
},
["Pterrordax Hatchling"] = {
98571,
},
["Voodoo Figurine"] = {
98587,
},
["Gather Netherwing Essence"] = {
98592,
},
["Burd Sticker"] = {
98628,
},
["Fire Hawk Egg"] = {
98638,
},
["Chirping Box"] = {
98681,
},
["Subdued Seahorse"] = {
98718,
},
["Winged Guardian"] = {
98727,
},
["Guardian Cub"] = {
98736,
},
["Glass Fishing Bobber"] = {
98849,
},
["Punisher's Band"] = {
98921,
},
["Summon Green Balloon"] = {
99104,
},
["Cauterizing Flame"] = {
405068,
405098,
},
["Summon Yellow Balloon"] = {
99159,
},
["Druid of the Flames"] = {
99245,
99246,
},
["Molten Boulder"] = {
402380,
402436,
402442,
402449,
},
["Feed Silkworm"] = {
99294,
},
["Offer Ribs"] = {
99307,
},
["Cook Ribs"] = {
99309,
},
["Corpse Worm Bait"] = {
99315,
},
["Fillet Giant Catfish"] = {
99334,
},
["Twilight Restoration"] = {
339547,
},
["Display Young Ironjaw"] = {
99429,
},
["Feed Squirky"] = {
99431,
},
["Burnout"] = {
220280,
303899,
},
["Grimnur's Bait"] = {
99435,
},
["Fillet Blind Cavefish"] = {
99438,
},
["Eternal Elementium Handguards"] = {
99440,
},
["Holy Flame Gauntlets"] = {
99441,
},
["Dragonfire Gloves"] = {
99443,
},
["Gloves of Unforgiving Flame"] = {
99445,
},
["Clutches of Evil"] = {
99446,
},
["Heavenly Gloves of the Moon"] = {
99447,
},
["Grips of Altered Reality"] = {
99448,
},
["Don Tayo's Inferno Mittens"] = {
99449,
},
["Warboots of Mighty Lords"] = {
99452,
},
["Mirrored Boots"] = {
99453,
},
["Emberforged Elementium Boots"] = {
99454,
},
["Earthen Scale Sabatons"] = {
99455,
},
["Footwraps of Quenched Fire"] = {
99456,
},
["Treads of the Craft"] = {
99457,
},
["Ethereal Footfalls"] = {
99458,
},
["Endless Dream Walkers"] = {
99459,
},
["Boots of the Black Flame"] = {
99460,
},
["Create Gnomish Bait-o-Matic"] = {
99474,
},
["Offer Rations"] = {
99479,
},
["Open Mulgore Pine Cone"] = {
99500,
},
["Throw Frog"] = {
99508,
},
["Simulate Alliance Presence"] = {
99511,
},
["Bake Mulgore Spice Bread"] = {
99512,
},
["Cenarion Hatchling"] = {
99578,
},
["Flintlocke's Woodchucker"] = {
99623,
100587,
},
["Brainsplinter"] = {
99652,
},
["Masterwork Elementium Spellblade"] = {
99653,
},
["Lightforged Elementium Hammer"] = {
99654,
},
["Elementium-Edged Scalper"] = {
99655,
},
["Pyrium Spellward"] = {
99656,
},
["Unbreakable Guardian"] = {
99657,
},
["Masterwork Elementium Deathblade"] = {
99658,
},
["Mushroom Chair"] = {
99659,
},
["Witch-Hunter's Harvester"] = {
99660,
},
["Hyjal Bear Cub"] = {
99663,
},
["Crimson Lasher"] = {
99668,
},
["Dinner Time"] = {
335105,
},
["Mylune's Call"] = {
99732,
},
["Little Wickerman"] = {
99767,
},
["Caber Toss"] = {
99915,
193346,
203689,
400788,
},
["Squashling Costume"] = {
99976,
},
["Baneling"] = {
131650,
},
["Trampoline"] = {
99985,
},
["Pumped Up Aura"] = {
100309,
},
["Feline Familiar"] = {
100330,
},
["Vicious War Steed"] = {
100332,
},
["Vicious War Wolf"] = {
100333,
},
["Festive Song"] = {
100343,
},
["Bountiful Food"] = {
100365,
100374,
100376,
100379,
},
["Summon Moonwell"] = {
100612,
},
["Dull Pyreshell Focus"] = {
100463,
},
["Dull Rhyolite Focus"] = {
100464,
},
["Dull Chitinous Focus"] = {
100465,
},
["Dull Emberstone Focus"] = {
100466,
},
["Place Dull Rhyolite Focus"] = {
100475,
},
["Place Dull Emberstone Focus"] = {
100488,
},
["Place Dull Chitinous Focus"] = {
100489,
},
["Place Dull Pyreshell Focus"] = {
100491,
},
["Open Fire Portal"] = {
100528,
101067,
101068,
101069,
},
["Lil' Tarecgosa"] = {
100576,
},
["Royal Scribe's Satchel"] = {
100583,
},
["Luxurious Silk Gem Bag"] = {
100585,
},
["Triple-Reinforced Mining Bag"] = {
100586,
},
["Feeding Frenzy"] = {
278529,
},
["Creepy Crate"] = {
100684,
},
["Extreme-Impact Hole Puncher"] = {
100687,
},
["Weapon Pickup Credit"] = {
100706,
},
["Main Hand Weapon Equipped Credit"] = {
100707,
},
["Gilneas Commendation Writ"] = {
100764,
},
["Bilgewater Commendation Writ"] = {
100765,
},
["Trophy Collector"] = {
100775,
},
["Master Whisper Aura"] = {
100785,
},
["Master Whisper Aura II"] = {
100873,
},
["WoW's 8th Anniversary"] = {
100951,
},
["Keg Pony"] = {
100959,
},
["Nuts"] = {
100970,
},
["Wrath of Tarecgosa"] = {
101056,
},
["Master Whisper Aura FINAL"] = {
101151,
},
["Leyara's Locket"] = {
101184,
},
["Vicious Gladiator's Twilight Drake"] = {
101282,
},
["Flag Quest"] = {
431124,
431126,
431127,
},
["Brilliant Kaliri"] = {
101424,
},
["Summon Splashing Waters"] = {
101492,
},
["Purple Puffer"] = {
101493,
},
["Throwing Starfish"] = {
101498,
},
["Create Throwing Starfish"] = {
101500,
},
["Charged Blows"] = {
101515,
},
["Flametalon of Alysrazor"] = {
101542,
},
["Flying Serpent Kick"] = {
373231,
397680,
397683,
397686,
},
["Swift Shorestrider"] = {
101573,
},
["Enjoying A Cold One"] = {
101582,
},
["Trampoline MII"] = {
101586,
},
["Drakehide Leg Armor"] = {
101598,
101599,
},
["Murkablo"] = {
101606,
},
["Whack-a-Gnoll!"] = {
101612,
},
["Tarecgosa's Visage"] = {
101641,
407555,
},
["Ring Toss"] = {
102058,
},
["Darkmoon Monkey"] = {
101733,
},
["Rigid Deepholm Iolite"] = {
101735,
},
["Stormy Deepholm Iolite"] = {
101740,
},
["Sparkling Deepholm Iolite"] = {
101741,
},
["Solid Deepholm Iolite"] = {
101742,
},
["Misty Elven Peridot"] = {
101743,
},
["Piercing Elven Peridot"] = {
101744,
},
["Lightning Elven Peridot"] = {
101745,
},
["Sensei's Elven Peridot"] = {
101746,
},
["Infused Elven Peridot"] = {
101747,
},
["Zen Elven Peridot"] = {
101748,
},
["Balanced Elven Peridot"] = {
101749,
},
["Vivid Elven Peridot"] = {
101750,
},
["Turbid Elven Peridot"] = {
101751,
},
["Radiant Elven Peridot"] = {
101752,
},
["Shattered Elven Peridot"] = {
101753,
},
["Energized Elven Peridot"] = {
101754,
},
["Jagged Elven Peridot"] = {
101755,
},
["Regal Elven Peridot"] = {
101756,
},
["Forceful Elven Peridot"] = {
101757,
},
["Nimble Elven Peridot"] = {
101758,
},
["Puissant Elven Peridot"] = {
101759,
},
["Steady Elven Peridot"] = {
101760,
},
["Deadly Lava Coral"] = {
101761,
},
["Crafty Lava Coral"] = {
101762,
},
["Potent Lava Coral"] = {
101763,
},
["Inscribed Lava Coral"] = {
101764,
},
["Polished Lava Coral"] = {
101765,
},
["Resolute Lava Coral"] = {
101766,
},
["Stalwart Lava Coral"] = {
101767,
},
["Champion's Lava Coral"] = {
101768,
},
["Deft Lava Coral"] = {
101769,
},
["Wicked Lava Coral"] = {
101770,
},
["Reckless Lava Coral"] = {
101771,
},
["Fierce Lava Coral"] = {
101772,
},
["Adept Lava Coral"] = {
101773,
},
["Keen Lava Coral"] = {
101774,
},
["Artful Lava Coral"] = {
101775,
},
["Fine Lava Coral"] = {
101776,
},
["Skillful Lava Coral"] = {
101777,
},
["Lucent Lava Coral"] = {
101778,
},
["Tenuous Lava Coral"] = {
101779,
},
["Willful Lava Coral"] = {
101780,
},
["Splendid Lava Coral"] = {
101781,
},
["Resplendent Lava Coral"] = {
101782,
},
["Glinting Shadow Spinel"] = {
101783,
},
["Accurate Shadow Spinel"] = {
101784,
},
["Veiled Shadow Spinel"] = {
101785,
},
["Retaliating Shadow Spinel"] = {
101786,
},
["Etched Shadow Spinel"] = {
101787,
},
["Mysterious Shadow Spinel"] = {
101788,
},
["Purified Shadow Spinel"] = {
101789,
},
["Shifting Shadow Spinel"] = {
101790,
},
["Guardian's Shadow Spinel"] = {
101791,
},
["Timeless Shadow Spinel"] = {
101792,
},
["Defender's Shadow Spinel"] = {
101793,
},
["Sovereign Shadow Spinel"] = {
101794,
},
["Delicate Queen's Garnet"] = {
101795,
},
["Precise Queen's Garnet"] = {
101796,
},
["Brilliant Queen's Garnet"] = {
101797,
},
["Flashing Queen's Garnet"] = {
101798,
},
["Bold Queen's Garnet"] = {
101799,
},
["Smooth Lightstone"] = {
101800,
},
["Subtle Lightstone"] = {
101801,
},
["Quick Lightstone"] = {
101802,
},
["Fractured Lightstone"] = {
101803,
},
["Mystic Lightstone"] = {
101804,
},
["Tome of Discovery"] = {
101805,
},
["Ruthless Gladiator's Twilight Drake"] = {
101821,
},
["Repair Damaged Tonk"] = {
101838,
},
["Create Horseshoe"] = {
101845,
},
["Shoe Baby"] = {
101847,
},
["Mill Exotic Herbs"] = {
101863,
},
["Inscribe Sayge's Fortune"] = {
101868,
},
["Craft Darkmoon Prize"] = {
101874,
},
["Heal Injured Carnie"] = {
101883,
},
["World Mender's Pants"] = {
101920,
},
["Lavaquake Legwraps"] = {
101921,
},
["Dreamwraps of the Light"] = {
101922,
},
["Bracers of Unconquered Power"] = {
101923,
},
["Pyrium Legplates of Purified Evil"] = {
101924,
},
["Unstoppable Destroyer's Legplates"] = {
101925,
},
["Foundations of Courage"] = {
101928,
},
["Soul Redeemer Bracers"] = {
101929,
},
["Bracers of Destructive Strength"] = {
101931,
},
["Titanguard Wristplates"] = {
101932,
},
["Leggings of Nature's Champion"] = {
101933,
},
["Deathscale Leggings"] = {
101934,
},
["Bladeshadow Leggings"] = {
101935,
},
["Rended Earth Leggings"] = {
101936,
},
["Bracers of Flowing Serenity"] = {
101937,
},
["Thundering Deathscale Wristguards"] = {
101939,
},
["Bladeshadow Wristguards"] = {
101940,
},
["Bracers of the Hunter-Killer"] = {
101941,
},
["Alliance Balloon"] = {
101986,
},
["Mix Moonberry Fizz"] = {
101988,
},
["Horde Balloon"] = {
101989,
},
["Put up Darkmoon Banner"] = {
101992,
},
["Craft Darkmoon Banner"] = {
101993,
},
["Bread Frogs"] = {
102050,
},
["Cook Crunchy Frog"] = {
102053,
},
["Summon Living Air"] = {
106299,
},
["Craft Sparkling 'Gemstone'"] = {
102221,
},
["Electric Shock"] = {
450902,
},
["Gregarious Grell"] = {
102317,
},
["Marked!"] = {
264919,
},
["Swift Forest Strider"] = {
102346,
},
["Swift Springstrider"] = {
102349,
},
["Swift Lovebird"] = {
102350,
},
["Sand Scarab"] = {
102353,
},
["Red Ogre Mage Costume"] = {
102362,
},
["Spurious Sarcophagus"] = {
102365,
},
["Mist-Touched Leather"] = {
102366,
},
["Spit Cider"] = {
102375,
},
["White Riding Camel"] = {
102488,
},
["Corrupted Hippogryph"] = {
102514,
},
["Arrow of Time"] = {
102658,
},
["Rosary of Light"] = {
102661,
110008,
203691,
},
["Foul Gift"] = {
102663,
109908,
},
["Varo'then's Brooch"] = {
102665,
},
["Veil of Lies"] = {
102666,
},
["Strength of Courage"] = {
102775,
},
["Avoidance of the Snake"] = {
102778,
},
["Mastery of Nimbleness"] = {
102776,
},
["Agility of the Tiger"] = {
102743,
},
["Haste of the Mongoose"] = {
102745,
102777,
},
["Spirit of Wisdom"] = {
102780,
},
["Intellect of the Sage"] = {
102779,
},
["Deathwing's Corruption"] = {
102797,
},
["In the Rumpus"] = {
102953,
},
["Darkmoon Turtle"] = {
103074,
},
["Darkmoon Balloon"] = {
103076,
140218,
},
["Darkmoon Dancing Bear"] = {
103081,
},
["Coax the Water Spirit"] = {
103116,
},
["Lumpy"] = {
103125,
},
["Filling Barrel"] = {
103126,
},
["Mountain Horse"] = {
103195,
},
["Swift Mountain Horse"] = {
103196,
},
["Summon Makeshift Dynamite"] = {
103205,
},
["Update Zone Auras, Phase Shift, and Interactions"] = {
103261,
},
["Activate Drone Dispenser"] = {
103366,
},
["Darkmoon Tonk"] = {
103544,
},
["Darkmoon Zeppelin"] = {
103549,
},
["Sea Pony"] = {
103588,
},
["Purified"] = {
310362,
},
["Magistrike"] = {
109888,
},
["Darkmoon Firework"] = {
103740,
},
["Twilight"] = {
243499,
},
["Create Ethereal Shard"] = {
103850,
},
["Cranial Cooktop"] = {
103977,
},
["Lunar Lantern"] = {
104047,
},
["Festival Lantern"] = {
104049,
},
["Throw Kiryn's Poison"] = {
104238,
},
["Sobering Herb Effect"] = {
104244,
},
["Charbroiled Tiger Steak"] = {
104298,
},
["Eternal Blossom Fish"] = {
104299,
},
["Black Pepper Ribs and Shrimp"] = {
104300,
},
["Sauteed Carrots"] = {
104301,
},
["Valley Stir Fry"] = {
104302,
},
["Sea Mist Rice Noodles"] = {
104303,
},
["Swirling Mist Soup"] = {
104304,
},
["Braised Turtle"] = {
104305,
},
["Mogu Fish Stew"] = {
104306,
},
["Shrimp Dumplings"] = {
104307,
},
["Fire Spirit Salmon"] = {
104308,
},
["Steamed Crab Surprise"] = {
104309,
},
["Wildfowl Roast"] = {
104310,
},
["Twin Fish Platter"] = {
104311,
},
["Chun Tian Spring Rolls"] = {
104312,
},
["Major Dodge"] = {
104385,
},
["Super Intellect"] = {
104389,
},
["Super Armor"] = {
104392,
},
["Glorious Stats"] = {
104395,
},
["Greater Protection"] = {
104401,
},
["Superior Critical Strike"] = {
104404,
},
["Greater Precision"] = {
104408,
},
["Blurred Speed"] = {
104409,
},
["Pandaren's Step"] = {
104414,
},
["Superior Haste"] = {
104417,
},
["Super Strength"] = {
104419,
},
["Superior Mastery"] = {
104420,
},
["Windsong"] = {
104425,
},
["Jade Spirit"] = {
104427,
},
["Elemental Force"] = {
104430,
},
["Dancing Steel"] = {
104434,
},
["Colossus"] = {
104440,
},
["River's Song"] = {
104442,
},
["Decrypting"] = {
104581,
},
["Call of the Spiritsage"] = {
104596,
},
["Throw Spirit Bottle"] = {
104737,
},
["Vile Brew"] = {
104895,
},
["Pandaren Banquet"] = {
104958,
105190,
},
["Meditate"] = {
104973,
},
["Red Panda Lasso"] = {
104962,
},
["Summon Elemental"] = {
267535,
},
["Seething Hate"] = {
444410,
},
["Darkmoon Cub"] = {
105122,
},
["Mirror of Truesight"] = {
105147,
},
["Great Pandaren Banquet"] = {
105193,
105194,
},
["Imbibe"] = {
105222,
},
["Green Balloon"] = {
105228,
},
["Yellow Balloon"] = {
105229,
},
["Frozen Tempest"] = {
278487,
},
["Rancher's Lariat"] = {
105355,
},
["Lightning Conduit"] = {
275388,
},
["Orchid Cleansing"] = {
105383,
},
["Electrified Oil"] = {
105406,
},
["Place Trap"] = {
105447,
189038,
},
["Open Box"] = {
105518,
},
["Deliver Lotus Seeds"] = {
105553,
},
["Zen Alchemist Stone"] = {
105574,
},
["Alchemist's Flask"] = {
105617,
},
["Fetish Shaman"] = {
105633,
},
["Mantid Elixir"] = {
105681,
},
["Mad Hozen Elixir"] = {
105682,
},
["Elixir of Weaponry"] = {
105683,
},
["Elixir of the Rapids"] = {
105684,
},
["Elixir of Peace"] = {
105685,
},
["Elixir of Perfection"] = {
105686,
},
["Elixir of Mirrors"] = {
105687,
},
["Monk's Elixir"] = {
105688,
},
["Flask of Spring Blossoms"] = {
105689,
},
["Flask of the Warm Sun"] = {
105691,
},
["Flask of Falling Leaves"] = {
105693,
},
["Flask of the Earth"] = {
105694,
},
["Flask of Winter's Bite"] = {
105696,
},
["Virmen's Bite"] = {
105697,
},
["Potion of the Mountains"] = {
105698,
},
["Potion of Focus"] = {
105701,
},
["Potion of the Jade Serpent"] = {
105702,
},
["Alchemist's Rejuvenation"] = {
105704,
},
["Potion of Mogu Power"] = {
105706,
},
["Darkwater Potion"] = {
105707,
},
["Shear Wings"] = {
105759,
},
["Stolen Time"] = {
246834,
247006,
247007,
},
["Mist Heart"] = {
105815,
},
["Signal Flare Initialize"] = {
105960,
},
["Throw Goblin Fisher"] = {
105999,
},
["Nazgrim's Grog"] = {
106243,
},
["Throw Orange-Painted Turnip"] = {
106263,
},
["Li Li's Day Off: Summon Li Li"] = {
106276,
},
["Gathering Muddy Water"] = {
106318,
},
["Looming Darkness"] = {
1253327,
},
["Brew Explosion"] = {
239177,
},
["Embrace of the Destroyer"] = {
107082,
},
["Tyrael's Charger"] = {
107203,
},
["Siphon Energy"] = {
406981,
},
["Roll"] = {
361138,
427026,
436457,
439082,
},
["Spectral Gryphon"] = {
107516,
},
["Spectral Wind Rider"] = {
107517,
},
["Agile Primal Diamond"] = {
107753,
},
["Austere Primal Diamond"] = {
107754,
},
["Burning Primal Diamond"] = {
107756,
},
["Destructive Primal Diamond"] = {
107757,
},
["Effulgent Primal Diamond"] = {
107758,
},
["Ember Primal Diamond"] = {
107759,
},
["Enigmatic Primal Diamond"] = {
107760,
},
["Eternal Primal Diamond"] = {
107762,
},
["Fleet Primal Diamond"] = {
107763,
},
["Forlorn Primal Diamond"] = {
107764,
},
["Impassive Primal Diamond"] = {
107765,
},
["Powerful Primal Diamond"] = {
107766,
},
["Reverberating Primal Diamond"] = {
107767,
},
["Revitalizing Primal Diamond"] = {
107768,
},
["Launch Firework"] = {
336211,
},
["Item - Dragon Soul - Proc - Agi Melee 1H Axe"] = {
107786,
},
["Item - Dragon Soul - Proc - Int Versatile Staff"] = {
107805,
},
["Item - Dragon Soul - Proc - Str Melee 2H Sword"] = {
107810,
},
["Item - Dragon Soul - Proc - Agi Ranged Gun"] = {
107822,
},
["Item - Dragon Soul - Proc - Agi Melee Polearm"] = {
107824,
},
["Item - Dragon Soul - Proc - Int Hit Dagger"] = {
107832,
},
["Item - Dragon Soul - Proc - Int Spirit Mace 1H"] = {
107836,
},
["Blazing Drake"] = {
107842,
},
["Twilight Harbinger"] = {
107844,
},
["Life-Binder's Handmaiden"] = {
107845,
},
["Item - Dragon Soul - Proc - Str Tank Sword"] = {
107895,
},
["Shadow"] = {
107905,
246105,
},
["Agile"] = {
107947,
109714,
109715,
},
["Ultimate Power"] = {
107948,
109791,
109792,
},
["Titanic Strength"] = {
107949,
109746,
109747,
},
["Elusive"] = {
107951,
109778,
109779,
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
["Item - Dragon Soul Stacking Strength Trinket"] = {
107967,
109749,
109751,
},
["Item - Dragon Soul Stacking Dodge Trinket"] = {
107969,
109781,
109783,
},
["Item - Dragon Soul Stacking Caster Trinket"] = {
107971,
109794,
109796,
},
["Velocity"] = {
126599,
},
["Whirling Maw"] = {
107998,
109753,
109755,
},
["Nick of Time"] = {
108002,
109823,
109826,
},
["Shadowbolt Volley"] = {
108006,
109799,
109801,
},
["Harpoon"] = {
377081,
},
["Enchant Weapon - Ninja (TEST VERSION)"] = {
108115,
},
["Water Plants"] = {
108129,
},
["Gorefiend's Grasp"] = {
374050,
397268,
397269,
397270,
},
["Dark Pact"] = {
441744,
441745,
},
["Free Mothfighter"] = {
108811,
},
["Throw Mantra"] = {
108863,
},
["Alter Time"] = {
361147,
397315,
397316,
397317,
},
["Pandaren Dragonling"] = {
109078,
},
["Lord Blastington's Scope of Doom"] = {
109086,
},
["Mirror Scope"] = {
109093,
},
["Locksmith's Powderkeg"] = {
109094,
},
["G91 Landshark"] = {
124199,
},
["Off Hand Weapon Equipped Credit"] = {
109239,
},
["Mask of Doubt"] = {
109705,
148365,
},
["Item - Dragon Soul - Proc - Str Tank Sword LFR"] = {
109829,
},
["Item - Dragon Soul - Proc - Str Tank Sword Heroic"] = {
109832,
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
["Darkmoon Firewater"] = {
109933,
185562,
},
["Crystalline Geode"] = {
109946,
},
["Elementium-Coated Geode"] = {
109947,
},
["Perfect Geode"] = {
109948,
},
["Reveal the Shadows"] = {
109954,
},
["Master Pit Fighter"] = {
109996,
},
["Pit Fighter"] = {
109995,
},
["Flame of Zhu's Watch"] = {
110027,
},
["Soul of the Aspects"] = {
110029,
},
["Experiment 12-B"] = {
110039,
},
["Heart of the Aspects"] = {
110051,
},
["Apply Mask"] = {
110169,
110697,
115092,
},
["Silken Rope"] = {
110171,
},
["Weighted Blades"] = {
110211,
},
["Mysterious Seed (DND)"] = {
110366,
},
["Create Osprey Brush"] = {
110434,
},
["Bassgut Breathing"] = {
110450,
},
["Feed Hatchling"] = {
110455,
},
["Create Saltback Meat"] = {
110456,
},
["Snap"] = {
345669,
},
["Whimsical Skull Mask"] = {
110648,
},
["Plant Green Cabbage"] = {
111102,
},
["Rusty Watering Can"] = {
111108,
251780,
},
["Frigid Grasp"] = {
278542,
},
["Ice Wall"] = {
352278,
397239,
397240,
397241,
},
["Revive Stoneplow Envoy"] = {
111446,
},
["Shadowy"] = {
316646,
},
["Demonic Gateway"] = {
113902,
},
["Give Gift"] = {
1249821,
},
["Refreshing Food"] = {
111842,
},
["Tiger Deck"] = {
111860,
},
["Ox Deck"] = {
111868,
},
["Crane Deck"] = {
111876,
},
["Serpent Deck"] = {
111884,
},
["Pomharvest Firework"] = {
111915,
},
["Heavens"] = {
112660,
},
["Hawk Feast"] = {
112792,
},
["Burning Anger"] = {
112793,
},
["Eye of the Legion"] = {
112994,
},
["Throw Bucket of Meaty Dog Food"] = {
113029,
},
["Secret Serpent Pearl Inscription"] = {
113044,
},
["Secret Crane Wing Inscription"] = {
113045,
},
["Secret Tiger Claw Inscription"] = {
113046,
},
["Secret Tiger Fang Inscription"] = {
113047,
},
["Secret Ox Horn Inscription"] = {
113048,
},
["Demon Hunter's Aspect"] = {
113095,
},
["Feldrake"] = {
113120,
},
["Jade Cloud Serpent"] = {
113199,
},
["Combining Scraps"] = {
113282,
},
["Dit Da Jow"] = {
113285,
},
["Flash Bang"] = {
219679,
},
["Place Fireworks"] = {
113897,
},
["Quilen Statuette"] = {
130486,
},
["Anatomical Dummy"] = {
130505,
},
["Qu Mo Mask"] = {
114033,
},
["Gumweed"] = {
114060,
},
["Flag Tracking Quest"] = {
346867,
},
["Darkmoon Rabbit"] = {
114090,
},
["Studying"] = {
353692,
371146,
375086,
375750,
375805,
375806,
375813,
375819,
375827,
375835,
376061,
376067,
376068,
377674,
377675,
377677,
377678,
377682,
377683,
377684,
377685,
377686,
377688,
384364,
384369,
384370,
384371,
384372,
384373,
384375,
384418,
384421,
384422,
384423,
384424,
384426,
384427,
384428,
384891,
385483,
386533,
386534,
386535,
391591,
392923,
393123,
393125,
393129,
393133,
393135,
393141,
393144,
393153,
393154,
393155,
393156,
393157,
393158,
393159,
393160,
393161,
393162,
393163,
393224,
393225,
393226,
393227,
393228,
393229,
393230,
393231,
393232,
393233,
393234,
393235,
393236,
393237,
393238,
393239,
393240,
393241,
393242,
393243,
393244,
393245,
393328,
394217,
394221,
394222,
394223,
394224,
394225,
394226,
394227,
394228,
394229,
394230,
394232,
394233,
394234,
409559,
409561,
409562,
409563,
409566,
409567,
409568,
409570,
409571,
409573,
409575,
410035,
410036,
410037,
410038,
410039,
410040,
410041,
410042,
410043,
410044,
410045,
410046,
410047,
410048,
410049,
410050,
410051,
410052,
410053,
410054,
410055,
410056,
450698,
450793,
450818,
450819,
450821,
450824,
450827,
450828,
450835,
450836,
450840,
452259,
452260,
453371,
453372,
453440,
453443,
453444,
453447,
453448,
453450,
453452,
453453,
453454,
453455,
453456,
453880,
454023,
454355,
454358,
457715,
457717,
457718,
457719,
457720,
457721,
457722,
457723,
457724,
457725,
457726,
458432,
458477,
458681,
458690,
458719,
458722,
458726,
458728,
458729,
458731,
458733,
458734,
458738,
459885,
459886,
459887,
459888,
459889,
459890,
459891,
459892,
459893,
459894,
459895,
459896,
459897,
459898,
459899,
459900,
459901,
459902,
459903,
459904,
459905,
459906,
459907,
459908,
459909,
459910,
459911,
459912,
459913,
459914,
459915,
459916,
459917,
460234,
460240,
460258,
462138,
462141,
462142,
462143,
462144,
462146,
462902,
462903,
462904,
462905,
462906,
462907,
462908,
462909,
462910,
462911,
462912,
462913,
462914,
462915,
462916,
462917,
463199,
463200,
463201,
463202,
463203,
463204,
463205,
470728,
470729,
470730,
470731,
470732,
470733,
470735,
470736,
470737,
470738,
470739,
1215496,
1218643,
1218644,
1218645,
1218646,
1218647,
1218648,
1218649,
1218650,
1218651,
1218652,
1218653,
1223243,
1223324,
1225342,
1225344,
1225358,
1225644,
1225646,
1225652,
1225655,
1225656,
1225658,
1225660,
1225662,
1225666,
1225667,
1225668,
1225669,
1241733,
1241734,
1241735,
1241736,
1241737,
1241738,
1241739,
1241740,
1241741,
1241742,
1241743,
1241745,
1241747,
1241748,
1241749,
1241751,
1250888,
1251165,
1251166,
1251168,
1251672,
1251673,
1251674,
1251675,
1261784,
1261829,
1263262,
1263265,
1264572,
1264601,
1264602,
1264604,
1264607,
1264608,
1264609,
1264610,
1269210,
1269211,
1269212,
1270530,
1270531,
1270532,
1270533,
1270534,
1270535,
1270536,
1270537,
1270538,
1270539,
1270540,
1280988,
1280992,
1282284,
1282300,
1282301,
1282302,
1282303,
1282304,
1282305,
1282306,
1282307,
1282308,
1282309,
1294335,
1294806,
1294808,
1294809,
1294810,
1294812,
1294813,
1294818,
1294819,
1309200,
1309202,
},
["Placing Heirloom"] = {
114245,
},
["Call Dog"] = {
124927,
},
["Treant Form"] = {
114282,
},
["Pure Energy"] = {
114297,
},
["Void Tendrils"] = {
189421,
},
["Plant Spores"] = {
114430,
},
["Cure Tummy Trouble"] = {
114450,
},
["The Burlap Blessing"] = {
128081,
},
["The Master's Flame"] = {
114610,
},
["Jasmine Incense"] = {
114612,
},
["Silversage Incense"] = {
114619,
127771,
},
["Forest Remedy"] = {
114648,
},
["New Holy Hand Grenade of the Resistance"] = {
114706,
},
["Desecrated Oil"] = {
127563,
},
["Nature's Wrath"] = {
423862,
},
["Pristine Crane Egg"] = {
115027,
},
["Tap Oil"] = {
115029,
},
["Mount Form"] = {
210053,
},
["Ling-Ting's Herbal Journey"] = {
115037,
},
["Kill Credit - Pristine Crane Egg"] = {
115044,
},
["Burning Courage"] = {
115079,
},
["Lay Egg"] = {
340188,
},
["Guard"] = {
385212,
},
["Plant EZ-Gro Green Cabbage"] = {
115347,
},
["Mischief"] = {
225761,
},
["Spear Fish"] = {
115369,
},
["Place Explosives"] = {
115437,
},
["Vintage Bug Sprayer"] = {
115481,
},
["Explosives Barrel"] = {
115550,
},
["Barrels of Fun: Wear Barrel Visual"] = {
115553,
},
["Unlock Brew Tap"] = {
115732,
},
["Wisdom of the Four Winds"] = {
115913,
},
["Goblin Fishing Bomb"] = {
116111,
},
["Throw Green Cabbage Seeds"] = {
116356,
},
["Master Plow"] = {
116357,
},
["Singing Cricket Medallion"] = {
117652,
},
["Grove Viper Medallion"] = {
117653,
},
["Coral Adder Medallion"] = {
117654,
},
["Flamelager Medallion"] = {
117655,
},
["Amberfly Idol"] = {
117656,
},
["Silkbead Emblem"] = {
117657,
},
["Mirror Strider Emblem"] = {
117658,
},
["Shoots of Life"] = {
117660,
},
["Misty Jade Idol"] = {
117661,
},
["The Golden Banana"] = {
116484,
},
["Poke Riverblade Trap"] = {
116500,
},
["Push Daisy Aura"] = {
116684,
},
["Scavenger's Medallion"] = {
116763,
},
["Scavenger's Emblem"] = {
116764,
},
["Scavenger's Medal"] = {
116765,
},
["Scavenger's Insignia"] = {
116766,
},
["Scavenger's Badge"] = {
116767,
},
["Regaining Honor: Carrying Zhen's Banner"] = {
116800,
},
["Kafa Rush"] = {
117164,
},
["Advanced Deepdive Helm"] = {
117053,
},
["Dojani Eel Zap"] = {
117434,
},
["Pandaren Healing Draught"] = {
117472,
},
["Greenpaw Idol"] = {
117659,
},
["Eat"] = {
213306,
213392,
276030,
},
["Plant Banner"] = {
272019,
292178,
375846,
1218068,
},
["Azure Water Strider"] = {
118089,
},
["Set Fire"] = {
118103,
},
["Snow Lily Incense"] = {
127772,
},
["Digging"] = {
259523,
},
["Throw Pearl"] = {
118222,
},
["Grandy"] = {
118276,
},
["Place Totem of Harmony"] = {
118330,
118527,
},
["Porcupette"] = {
118414,
},
["Freezing Winds"] = {
327364,
},
["Throw Coin"] = {
138170,
173930,
},
["Evil Eye"] = {
161940,
},
["Flesh to Stone"] = {
127249,
},
["Mist Incarnation Medallion"] = {
118616,
},
["Bluetip Medallion"] = {
118617,
},
["Badger Medallion"] = {
118618,
},
["Mauler Medallion"] = {
118619,
},
["Glade Singer Medallion"] = {
118620,
},
["Silkspawn Carving"] = {
118621,
},
["Archivist's Emblem"] = {
118622,
},
["Carp Hunter Feather"] = {
118623,
},
["Glade Pincher Feather"] = {
118624,
},
["Jungle Huntress Idol"] = {
118625,
},
["Pandaren Kite"] = {
118737,
130985,
},
["Faded Forest Medallion"] = {
118762,
},
["Faded Forest Emblem"] = {
118763,
},
["Faded Forest Medal"] = {
118764,
},
["Faded Forest Insignia"] = {
118765,
},
["Faded Forest Badge"] = {
118766,
},
["Lucky Springtail Foot"] = {
118876,
},
["Maizer Leaf"] = {
118877,
},
["Shadow Fox Tail"] = {
118878,
},
["Mushan Horn"] = {
118879,
},
["Longfang Tooth"] = {
118880,
},
["Silkspawn Wing"] = {
118881,
},
["Plainshawk Feather"] = {
118882,
},
["Lucky \"Rabbit's\" Foot"] = {
118883,
},
["Viseclaw Carapace"] = {
118884,
},
["Tawnyhide Antler"] = {
118885,
},
["Capacitor Totem"] = {
362919,
397230,
397231,
397232,
},
["Spirit Talking"] = {
118927,
},
["Blind Rage Trap"] = {
118938,
},
["Gunpowder Cask"] = {
119033,
},
["Fel Meteor"] = {
214054,
214057,
},
["Challenger's Torch"] = {
119303,
},
["Shado-Pan Flare"] = {
119431,
123193,
},
["It Takes A Village Quest Credit"] = {
119636,
},
["Pot of Fire"] = {
119743,
},
["Yak's Milk"] = {
119892,
},
["Pool of Life"] = {
119920,
119921,
},
["Summon Ruthers"] = {
120108,
},
["Jeweled Onyx Panther"] = {
120043,
120045,
},
["Yak Lasso"] = {
120084,
},
["Ancient Teleport: Dalaran"] = {
120145,
},
["Ancient Portal: Dalaran"] = {
120146,
},
["Coin of Blessings"] = {
120181,
},
["Coin of Serendipity"] = {
120182,
},
["Coin of Luck"] = {
120183,
},
["Coin of Good Fortune"] = {
120184,
},
["Luckydo Coin"] = {
120185,
},
["Lorewalker's Mark"] = {
120186,
},
["Lorewalker's Emblem"] = {
120187,
},
["Lorewalker's Sigil"] = {
120188,
},
["Lorewalker's Medallion"] = {
120189,
},
["Lorewalker's Insignia"] = {
120190,
},
["Mountainscaler Mark"] = {
120259,
},
["Mountainscaler Medal"] = {
120260,
},
["Mountainscaler Emblem"] = {
120261,
},
["Mountainscaler Insignia"] = {
120262,
},
["Mountainscaler Badge"] = {
120263,
},
["Green Dragon Turtle"] = {
120395,
},
["Throw Volatile Orb"] = {
128225,
},
["Sapphire Cub"] = {
120507,
131898,
},
["Cleansing"] = {
190608,
},
["Cintron-Infused Bandage"] = {
120573,
},
["Bronze"] = {
1254431,
},
["Shado-Pan Dragon Gun"] = {
120754,
129115,
},
["Amplification"] = {
146051,
},
["Relentless"] = {
336128,
},
["Great Red Dragon Turtle"] = {
120822,
},
["Sha"] = {
148071,
},
["Contemplation"] = {
121183,
},
["Greater Tiger Fang Inscription"] = {
121192,
},
["Greater Tiger Claw Inscription"] = {
121193,
},
["Greater Ox Horn Inscription"] = {
121194,
},
["Greater Crane Wing Inscription"] = {
121195,
},
["Klaxxi Tuning Fork"] = {
121527,
122779,
126372,
},
["Socks"] = {
121717,
},
["Obsidian Nightwing"] = {
121820,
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
["Amber Prison"] = {
127266,
},
["Mug Collected"] = {
121906,
},
["Beach Bomb"] = {
122080,
},
["Bamboozled"] = {
122099,
},
["Cannon Flare"] = {
122101,
},
["Support of Rikkitun"] = {
122153,
},
["Steel Claws"] = {
122157,
},
["Pandaren Brewpack"] = {
122159,
},
["Ancient Hozen Remedy"] = {
122190,
},
["Wasteland Relic"] = {
122273,
},
["Wasteland Sigil"] = {
122274,
},
["Wasteland Emblem"] = {
122275,
},
["Wasteland Insignia"] = {
122276,
},
["Wasteland Badge"] = {
122277,
},
["Mark of the Catacombs"] = {
122319,
},
["Sigil of the Catacombs"] = {
122320,
},
["Emblem of the Catacombs"] = {
122321,
},
["Medallion of the Catacombs"] = {
122322,
},
["Symbol of the Catacombs"] = {
122323,
},
["Sigil of Compassion"] = {
122324,
},
["Sigil of Fidelity"] = {
122325,
},
["Sigil of Grace"] = {
122326,
},
["Sigil of Patience"] = {
122327,
},
["Sigil of Devotion"] = {
122328,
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
["Greater Cerulean Spellthread"] = {
122392,
125555,
},
["Greater Pearlescent Spellthread"] = {
122393,
125554,
},
["Fling"] = {
359951,
},
["Burn Mantid Corpse"] = {
122523,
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
130100,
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
["Fearwurm Relic"] = {
122696,
},
["Charm of Ten Songs"] = {
122697,
},
["Braid of Ten Songs"] = {
122698,
},
["Knot of Ten Songs"] = {
122699,
},
["Fearwurm Badge"] = {
122700,
},
["Relic of Kypari Zar"] = {
122701,
},
["Sigil of Kypari Zar"] = {
122702,
},
["Emblem of Kypari Zar"] = {
122703,
},
["Insignia of Kypari Zar"] = {
122704,
},
["Badge of Kypari Zar"] = {
122705,
},
["Grand Expedition Yak"] = {
122708,
},
["Jade Raccoon Despawn Aura - HW"] = {
122732,
},
["Fishy"] = {
122748,
},
["Shado-Pan Bandage"] = {
122829,
},
["Skittering Relic"] = {
122901,
},
["Skittering Sigil"] = {
122902,
},
["Skittering Emblem"] = {
122903,
},
["Skittering Insignia"] = {
122904,
},
["Skittering Badge"] = {
122905,
},
["Golden Dream Relic"] = {
122922,
},
["Golden Dream Sigil"] = {
122923,
},
["Golden Dream Emblem"] = {
122924,
},
["Golden Dream Insignia"] = {
122925,
},
["Golden Dream Badge"] = {
122926,
},
["Arcane Linguist"] = {
210086,
},
["Dreadbrew"] = {
123145,
},
["Crimson Riding Crane"] = {
123160,
},
["Kafa Yak"] = {
123182,
},
["Toss Explosive Barrel"] = {
123199,
},
["Ruining Fork"] = {
123226,
},
["Burn Shao-Tien Banner"] = {
123301,
},
["Uncage Pet"] = {
123302,
},
["Cancel Aura"] = {
272922,
},
["Plant Juicycrunch Carrot"] = {
123361,
},
["Throw Juicycrunch Carrot Seeds"] = {
123362,
},
["Plant Scallions"] = {
123388,
},
["Throw Scallion Seeds"] = {
123389,
},
["Test"] = {
210215,
},
["Plant Mogu Pumpkin"] = {
123485,
},
["Throw Mogu Pumpkin Seeds"] = {
123486,
},
["Living Amber"] = {
123498,
291556,
},
["Windburst"] = {
214812,
},
["Plant Red Blossom Leek"] = {
123535,
},
["Throw Red Blossom Leek Seeds"] = {
123537,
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
["Plant Snakeroot Seed"] = {
123773,
},
["Plant Enigma Seed"] = {
123774,
},
["Plant Magebulb Seed"] = {
123775,
},
["Plant Ominous Seed"] = {
123777,
},
["Terrible Turnip"] = {
123778,
},
["Blazing Trail"] = {
123780,
},
["Plant Autumn Blossom Tree"] = {
123782,
},
["Red Cricket"] = {
123784,
},
["Burn Ashweb Spider Pods"] = {
123873,
},
["Amber Scorpion"] = {
123886,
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
["Plant Winter Blossom Sapling"] = {
123894,
},
["Face-Eating Snake Trap"] = {
123913,
},
["Lazy Fume Trap"] = {
123917,
},
["Feeding"] = {
255363,
280093,
359936,
367764,
377990,
},
["Azure Cloud Serpent"] = {
123992,
},
["Golden Cloud Serpent"] = {
123993,
},
["Crackling Tiger Lightning"] = {
125932,
},
["Tiny Goldfish"] = {
124000,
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
["Anglers Fishing Raft"] = {
124036,
},
["Sha Armor Kit"] = {
124091,
},
["Toughened Leg Armor"] = {
124116,
},
["Sha-Touched Leg Armor"] = {
124118,
},
["Brutal Leg Armor"] = {
124119,
},
["Feral Vermling"] = {
124152,
},
["Burn Shao-Tien Tent"] = {
124174,
},
["Unlocking Shao-Tien Cage"] = {
124178,
},
["+4 Skinning"] = {
124181,
},
["Store Transformation"] = {
124281,
},
["Drink Vial"] = {
124282,
124298,
124299,
},
["Place Gas Bomb"] = {
124301,
},
["Gather Eye"] = {
124323,
},
["+4 Mining Skill"] = {
124349,
},
["+4 Herbalism"] = {
124353,
},
["Thundering Jade Cloud Serpent"] = {
124408,
},
["Douse Brazier Fires"] = {
124528,
},
["Cataclysmic Gladiator's Twilight Drake"] = {
124550,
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
["Potion of Mazu's Breath"] = {
124657,
},
["Imperial Quilen"] = {
124659,
},
["Lucky Quilen Cub"] = {
124660,
},
["Amber Extract"] = {
124679,
},
["Sonic Emission"] = {
124729,
},
["Barrel of Fireworks"] = {
443465,
},
["Douse Roof Fire"] = {
124907,
},
["Pandaren Brew"] = {
124950,
131798,
},
["Mist-Hopper Emergency Buoy"] = {
124960,
},
["Fetch"] = {
125050,
},
["Pull Thresher Teeth"] = {
125055,
},
["Net Launcher"] = {
172775,
},
["Spicy Salmon"] = {
125120,
},
["Spicy Vegetable Chips"] = {
125123,
},
["Banquet of the Grill"] = {
125141,
126492,
},
["Great Banquet of the Grill"] = {
125142,
126494,
},
["Rising Tiger Kick"] = {
125152,
},
["Ancient Pandaren Fishing Charm"] = {
125167,
},
["Kafa Boost"] = {
125282,
450669,
1289374,
},
["Revive Battle Pets"] = {
133994,
},
["Spirit Fragment"] = {
221873,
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
["Pearlescent Spellthread"] = {
131863,
},
["Cerulean Spellthread"] = {
131862,
},
["Royal Satchel"] = {
125556,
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
["Banquet of the Wok"] = {
125594,
126495,
},
["Great Banquet of the Wok"] = {
125595,
126496,
},
["Banquet of the Pot"] = {
125596,
126497,
},
["Great Banquet of the Pot"] = {
125597,
126498,
},
["Banquet of the Steamer"] = {
125598,
126499,
},
["Great Banquet of the Steamer"] = {
125599,
126500,
},
["Banquet of the Oven"] = {
125600,
126501,
},
["Great Banquet of the Oven"] = {
125601,
126502,
},
["Banquet of the Brew"] = {
125602,
126503,
},
["Great Banquet of the Brew"] = {
125603,
126504,
},
["Call for Nomi"] = {
125634,
},
["Summon Kovok"] = {
125989,
},
["Banana Infused Rum"] = {
125686,
126655,
},
["Cho's Fireworks"] = {
125700,
125923,
},
["Playing Dead"] = {
279843,
1222737,
},
["Honor"] = {
125739,
},
["Sheep Disguise"] = {
125748,
},
["test"] = {
127469,
},
["Fighting Pose"] = {
125874,
},
["Fresh Bread"] = {
125879,
},
["Zen Flight"] = {
125883,
},
["Apprentice Cookbook"] = {
125889,
},
["Manipulator's Wrath"] = {
128853,
},
["Delicious Filet!"] = {
126058,
},
["Distracting Coin"] = {
126109,
},
["Dart of Lethargy"] = {
126118,
},
["Confession"] = {
126123,
},
["Four Senses Brew"] = {
126144,
126654,
},
["Fuse Skyshards"] = {
126180,
},
["Remove Protections"] = {
126182,
},
["Hammer of Ten Thunders"] = {
126207,
},
["Jade Infused Blade"] = {
126208,
},
["Yaungol Fire"] = {
126212,
},
["Hopling"] = {
126247,
},
["Aqua Strider"] = {
126249,
},
["Grinder"] = {
126251,
},
["Heart of Fire"] = {
126260,
},
["Vial of Ichorous Blood"] = {
126270,
},
["Quest - Townlong Steppes - Flag Wu Kao Loot Tracking Quest"] = {
126286,
},
["Goblin Dragon Gun, Mark II"] = {
126294,
},
["Horn Blast"] = {
126318,
197828,
},
["Master Forager"] = {
126342,
},
["Goblin Glider"] = {
126389,
},
["Tushui Champion"] = {
126434,
},
["Huojin Champion"] = {
126436,
},
["Breath of the Black Prince"] = {
126448,
},
["Mist-Piercing"] = {
126457,
},
["Blingtron 4000"] = {
126459,
},
["Thermal Anvil"] = {
126462,
},
["Price of Progress - Item - Proc Mana Energize"] = {
126468,
},
["Predation"] = {
126473,
},
["Flashfreeze"] = {
126478,
},
["Item - Attacks Proc Haste"] = {
126482,
165821,
},
["Flashing Steel"] = {
126484,
245998,
},
["Item - Attack Crits Proc Agi"] = {
126490,
250075,
},
["Depleted-Kyparium Rocket"] = {
126507,
},
["Geosynchronous World Spinner"] = {
126508,
},
["Item - Attacks Proc Crit"] = {
126516,
},
["Lessons of the Darkmaster"] = {
126519,
250047,
},
["Perpetual Leftovers"] = {
126547,
},
["Yaungol Wind Chime"] = {
126555,
},
["Summon Arcane Familiar"] = {
126589,
},
["Summon Fiery Familiar"] = {
126587,
},
["Summon Icy Familiar"] = {
126586,
},
["Conjure Familiar"] = {
126578,
},
["Item - Periodics Proc Int"] = {
126579,
},
["Item - Heals Proc Int"] = {
126590,
146315,
148912,
},
["Jade Warlord Figurine"] = {
126597,
},
["Blossom"] = {
126605,
},
["Scroll of Revered Ancestors"] = {
126606,
},
["Item - Heals Proc Versatility"] = {
126641,
},
["Untouchable"] = {
295277,
},
["Item - Hits Proc Dodge"] = {
126647,
},
["Item - Hits Proc Critical Strike"] = {
126650,
},
["Item - Hits Proc Haste"] = {
126658,
146295,
},
["Item - Spell Hits Proc Haste"] = {
126660,
138704,
},
["The Val'kyr"] = {
126695,
},
["Wormhole: Pandaria"] = {
126755,
},
["Blades of the Anointed"] = {
126787,
126843,
},
["Shadowy Friends"] = {
126797,
},
["Dampening Field"] = {
407428,
},
["Sonic Disruption"] = {
126825,
},
["Sample Shek'zeer Sap"] = {
126845,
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
["Mechanical Pandaren Dragonling"] = {
126885,
},
["Ancient Teachings of the Monastery"] = {
337172,
},
["Crate Restored Artifact"] = {
126935,
196451,
196452,
},
["Lorewalker's Lodestone"] = {
126956,
},
["Lorewalker's Map"] = {
126957,
},
["Ella's Brew"] = {
126987,
127141,
},
["Origami Crane"] = {
130918,
},
["Origami Frog"] = {
130957,
},
["Yu'lon Kite"] = {
127006,
},
["Chi-Ji Kite"] = {
127008,
},
["Ox Horn Inscription"] = {
127012,
},
["Crane Wing Inscription"] = {
127013,
},
["Tiger Claw Inscription"] = {
127014,
},
["Tiger Fang Inscription"] = {
127015,
},
["Bundle Groceries"] = {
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
127042,
127043,
127044,
127045,
127046,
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
127062,
},
["Honorary Brewmaster Keg"] = {
127145,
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
["Unlocking Ancient Guo-Lai Cache"] = {
127173,
},
["Azure Riding Crane"] = {
127174,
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
["Memory of Mr. Smite"] = {
127207,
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
["Summon Terracotta Warrior"] = {
127247,
},
["Stonebinding"] = {
127261,
},
["Ancient Ritual"] = {
129861,
},
["Summon Whirlwind of Blades"] = {
127265,
},
["Everlasting Frenzy"] = {
127269,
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
["Golden Water Strider"] = {
127278,
},
["Unleash Tornado"] = {
127282,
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
["Watersight"] = {
127292,
},
["Great Green Dragon Turtle"] = {
127293,
},
["Great Black Dragon Turtle"] = {
127295,
},
["Great Blue Dragon Turtle"] = {
127302,
},
["Great Brown Dragon Turtle"] = {
127308,
},
["Great Purple Dragon Turtle"] = {
127310,
},
["Skymirror Image"] = {
129803,
},
["Gentle Breeze"] = {
127318,
},
["Magic Banana"] = {
127320,
},
["Offering of Peace"] = {
127322,
},
["Beach Bum"] = {
127323,
},
["Summon Helpful Wikky"] = {
127325,
},
["Summon Feverbite Hatchlings"] = {
127326,
},
["Corpse Exploder"] = {
127344,
},
["Stone of the Water Strider"] = {
127354,
},
["Unstable Serum"] = {
170336,
},
["Makeshift Explosives"] = {
264955,
468988,
},
["Summon Martar"] = {
127464,
},
["Incarnadine Ink"] = {
127475,
},
["Korven's Experimental Grenade"] = {
127506,
},
["Munificence"] = {
127549,
},
["Gleaming"] = {
127569,
},
["Whisper of Spirits"] = {
127570,
177592,
},
["Item - Healing Proc Spellpower"] = {
127573,
},
["Perfection"] = {
127575,
},
["Final Word"] = {
127577,
},
["Watermelon Bomb"] = {
127721,
128520,
},
["Charm Woodland Creature"] = {
127757,
},
["Webbed"] = {
127763,
},
["Keenbean Kafa Boost"] = {
127770,
},
["Grummlecake"] = {
127843,
},
["Flamelager's Summer Keg"] = {
127789,
},
["Alerage's Reserve Keg"] = {
127793,
},
["Turnip Punching Bag"] = {
127800,
},
["Turnip Paint Gun"] = {
127803,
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
["Painted Turnip"] = {
127819,
128522,
},
["Puntable Marmot"] = {
127829,
},
["Thaumaturgist's Aura"] = {
127850,
},
["Explosive Barrel"] = {
127858,
},
["Kickable Keg"] = {
127864,
},
["Shushen's Spittoon"] = {
127874,
},
["Squirmy Delight"] = {
127882,
},
["Searing Gaze of the Dook"] = {
128018,
},
["Stinky"] = {
331462,
},
["Groundbreaker"] = {
389113,
},
["Surgical Alterations"] = {
129023,
},
["Gokk'lok Shell"] = {
128150,
},
["Totem of Harmony"] = {
128180,
},
["Nurong's Gun Blast"] = {
128191,
},
["Serpent's Heart Firework"] = {
128227,
128262,
},
["Grand Celebration Firework"] = {
128228,
128261,
},
["Celestial Firework"] = {
128229,
128260,
1246888,
},
["Explosive Keg"] = {
128274,
},
["Cremate"] = {
128275,
},
["Living Steel Weapon Chain"] = {
128286,
131929,
},
["Pandaren Picnic"] = {
128321,
},
["Wicked Wikket"] = {
128290,
},
["Triple-Distilled Brew"] = {
128295,
},
["Jin Warmkeg's Brew"] = {
128320,
},
["Bubbling Beverage"] = {
128307,
},
["Sparkling Water"] = {
128308,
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
["Cup of Kafa"] = {
128337,
},
["Void Energy"] = {
1225836,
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
["Mantid Poison"] = {
128387,
},
["Vegetron 4000"] = {
128507,
},
["Sunshiney Day"] = {
128396,
},
["Spitfire"] = {
373272,
397625,
397626,
397627,
},
["Relic of Xuen"] = {
128445,
128989,
},
["Sugar Rush"] = {
306453,
},
["Mothallus' Spinneret"] = {
128525,
},
["Flamelager Kegwell Despawn Aura"] = {
128529,
},
["Achievement Credit"] = {
171631,
},
["Looted Supplies"] = {
438517,
},
["Flip It"] = {
129339,
},
["Summon Foxicopter"] = {
128797,
},
["Swarmkeeper's Speed"] = {
128887,
},
["Bloodseeker's Fury"] = {
128896,
},
["Opening Ancient Vault"] = {
128908,
},
["Tigersblood Tincture"] = {
128940,
},
["Flame Bearer"] = {
419127,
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
["Measure Sha Level"] = {
129089,
},
["Jump Through Hoop"] = {
129312,
},
["Summon Race Flag"] = {
129336,
129435,
},
["Summon Race Finish Line"] = {
129337,
129436,
},
["Place Honey"] = {
129350,
},
["Create Spirit of Harmony"] = {
129352,
},
["Place Wu Kao Explosive"] = {
129362,
},
["Chain Pet Leash"] = {
129417,
},
["Restorative Amber"] = {
129498,
},
["Crimson Pandaren Phoenix"] = {
129552,
},
["Mogu Rune of Paralysis"] = {
129554,
},
["Level Up!"] = {
173490,
},
["Fireworks Launcher"] = {
129586,
},
["Plant Windshear Cactus Seed"] = {
129623,
},
["Theramore Banner"] = {
129624,
},
["Plant Raptorleaf Seed"] = {
129628,
},
["Mini Mana Bomb"] = {
129635,
},
["Summon Firework Launcher"] = {
129694,
},
["Golden Fleece Main"] = {
129737,
},
["Hunger"] = {
129812,
},
["Panflute Melody"] = {
129836,
},
["Plant Songbell Seed"] = {
129863,
},
["Salyin Distraction"] = {
129864,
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
["Thundering August Cloud Serpent"] = {
129918,
},
["Green Shado-Pan Riding Tiger"] = {
129932,
},
["Blue Shado-Pan Riding Tiger"] = {
129934,
},
["Red Shado-Pan Riding Tiger"] = {
129935,
},
["Plant Witchberries"] = {
129974,
},
["Plant Jade Squash"] = {
129976,
},
["Plant Striped Melon"] = {
129978,
},
["Terracotta Warrior Despawn Aura"] = {
130067,
},
["Whirlwind of Blades Despawn Aura"] = {
130070,
},
["Brown Riding Goat"] = {
130086,
},
["Red Flying Cloud"] = {
130092,
},
["Martar Despawn Aura"] = {
130108,
},
["Feverbite Despawn Aura"] = {
130112,
},
["Kidnapped Puppies Despawn Aura"] = {
130119,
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
["+10 Pandaria Cooking"] = {
130145,
130147,
},
["Summon Tranquil Sprout"] = {
130146,
},
["Tranquil Sprout Despawn Aura"] = {
130156,
},
["Plant Spring Blossom Sapling"] = {
130170,
},
["Call In Airstrike"] = {
130373,
},
["Paint Target"] = {
170526,
466882,
},
["Pick"] = {
370545,
},
["Nazgrim's Flare Gun"] = {
130415,
130871,
},
["Sully's Flaregun"] = {
130469,
130546,
},
["Quilen Statuette Despawn Aura"] = {
130484,
},
["Life Spirit"] = {
130649,
},
["Water Spirit"] = {
130650,
},
["Unruly Behemoth"] = {
130678,
},
["Jade Tentacle"] = {
130726,
},
["Kafa-Crazed Goat"] = {
130730,
},
["Trying to Equip Bag"] = {
130747,
},
["Exceptional Strength (Scaling)"] = {
130749,
},
["Greater Parry"] = {
130758,
},
["Venus"] = {
130759,
},
["Douse Flames"] = {
258814,
},
["Rampaging Yak"] = {
130895,
},
["Son of Galleon"] = {
130965,
},
["Holding Vintage Bug Sprayer"] = {
131063,
},
["Holding Watering Can"] = {
131064,
},
["Holding Plow"] = {
131065,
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
["Blood Crazed"] = {
268605,
},
["Mark of the Cheetah"] = {
131151,
},
["Pandaren Scarecrow"] = {
131171,
},
["Clear Crop"] = {
131187,
},
["Holding Shovel"] = {
131188,
},
["Jade Blossom Firework"] = {
131200,
131258,
},
["Autumn Flower Firework"] = {
131210,
131256,
},
["Collect Thousand-Year Water"] = {
131230,
},
["Into the Shadows"] = {
183666,
},
["Magical Mini-Treat"] = {
131307,
},
["Alliance Firework"] = {
131317,
171072,
},
["Horde Firework"] = {
131318,
171073,
},
["Ghost Iron Shield Spike"] = {
131464,
131928,
},
["B.F.F."] = {
131493,
},
["Uncontrolled Banish"] = {
131510,
},
["Slap n' Chop"] = {
131585,
},
["Clamshell Band"] = {
131582,
},
["Summon the Clawlord"] = {
131583,
},
["Pandaren Water Spirit"] = {
131590,
},
["Serpent's Eye"] = {
131776,
},
["Brewhelm"] = {
131785,
},
["Windswept"] = {
235019,
288391,
},
["Thundering Ruby Cloud Serpent"] = {
132036,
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
["Relic of Guo-Lai"] = {
132278,
},
["Relic of the Thunder King"] = {
132279,
},
["Sun-Lute's Song"] = {
132452,
},
["Throw Pigskin"] = {
132480,
},
["Kick Foot Ball"] = {
132563,
1221338,
},
["Blow Darkmoon Whistle"] = {
132568,
},
["Imperial Moth"] = {
132574,
},
["Imperial Silkworm"] = {
132580,
},
["Increased PVP Power (2H PVP Weapon Budget)"] = {
132586,
},
["Sha-dowfiend"] = {
132602,
},
["Rotten Fruit"] = {
132690,
},
["WoW's 9th Anniversary"] = {
132700,
},
["Spectral Cub"] = {
132759,
},
["Darkmoon Hatchling"] = {
132762,
},
["Sharpened Blades"] = {
272911,
},
["Darkmoon Glowfly"] = {
132785,
},
["Summon Ogudei"] = {
132826,
},
["Sticky Bomb"] = {
220931,
},
["Jade Pandaren Kite"] = {
133023,
},
["Snap Root Tuber"] = {
133024,
},
["Plant Unstable Portal Shard"] = {
133036,
},
["Orgrimmar Portal Shard"] = {
136259,
},
["Stormwind Portal Shard"] = {
136258,
},
["Thunder Bluff Portal Shard"] = {
136257,
},
["Undercity Portal Shard"] = {
136256,
},
["Silvermoon Portal Shard"] = {
136253,
},
["Ironforge Portal Shard"] = {
136255,
},
["Darnassus Portal Shard"] = {
136254,
},
["Exodar Portal Shard"] = {
136252,
},
["Summon Stackable Stag"] = {
133371,
},
["Power Overwhelming"] = {
329831,
},
["Well Supplied"] = {
134104,
},
["Burn Supplies"] = {
133406,
},
["Overriden Excavationbot"] = {
133476,
},
["The Bilgewater Molotov"] = {
133505,
},
["Place Sentry"] = {
344266,
464277,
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
["Fuel Portal: Sparkrocket Outpost"] = {
133584,
},
["Fuel Portal: Orgrimmar"] = {
133585,
},
["Fuel Portal: Shrine of Two Moons"] = {
133586,
},
["Domination Point Banquet"] = {
133590,
},
["Item - Attacks Proc Mastery"] = {
133631,
146313,
165825,
},
["Manual Labor"] = {
133632,
},
["Hire Guards"] = {
133695,
133696,
133697,
133698,
134404,
134405,
},
["Lion's Landing Banquet"] = {
133791,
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
["Unlock Tome"] = {
133806,
},
["\"New\" and \"Improved\" Infrared Heat Focals"] = {
133937,
},
["Universal Remote-Explode"] = {
133955,
},
["Memory of Shadowmoon"] = {
134013,
140217,
},
["Memory of Blade's Edge"] = {
134023,
140216,
},
["Vol'jin's Hearthstone"] = {
134026,
},
["Gaze"] = {
195503,
},
["Memory of Netherstorm"] = {
134039,
140215,
},
["Horde Banners"] = {
134141,
},
["Rodent Crate"] = {
134142,
134148,
},
["Obelisk of Deception"] = {
134143,
134149,
},
["Mind Vision Altar"] = {
134144,
134150,
},
["Overridden Excavationbots"] = {
134146,
134151,
},
["Alliance Banners"] = {
134147,
},
["Loaded for Bear"] = {
134155,
},
["Open Chest"] = {
332582,
},
["Sky Golem"] = {
134359,
139192,
},
["Down Draft"] = {
214340,
},
["Flawless Elemental Battle-Stone"] = {
134448,
},
["Flawless Beast Battle-Stone"] = {
134482,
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
["Slippy"] = {
280619,
},
["Cinder Kitten"] = {
134538,
},
["Swift Windsteed"] = {
134573,
},
["Filling Keg"] = {
134641,
},
["Flawless Battle-Stone"] = {
134644,
},
["Scanning"] = {
381410,
},
["Supply Cauldron"] = {
134673,
134684,
134923,
},
["Create Kor'kron Disguise"] = {
134731,
},
["Kor'kron Disguise"] = {
134734,
141886,
},
["Polished Critter Battle-Stone"] = {
134761,
},
["Drain"] = {
322065,
},
["Iron Fisted"] = {
134832,
},
["Memory Wine Scene: Init"] = {
134868,
},
["Grummle Disguise"] = {
134886,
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
["Footman's Resolve"] = {
134944,
},
["SI:7 Training"] = {
134945,
},
["Supremacy of the Alliance"] = {
134946,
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
["Cleverly Disguised Bug"] = {
134970,
},
["Potion of Brawler's Might"] = {
134986,
},
["Potion of Brawler's Cunning"] = {
134987,
},
["Potion of Brawler's Deftness"] = {
134989,
},
["Decoding"] = {
134993,
167981,
303556,
},
["Brawler's Healing Potion"] = {
134998,
},
["Incomplete Incorporeality Initiator"] = {
135002,
},
["Helix's Acceleration Chemical Kafa Solution"] = {
135011,
},
["Throw Rotten Fruit"] = {
135014,
},
["Carousel Dragon"] = {
135022,
},
["Carousel Gryphon"] = {
135023,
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
["Brawler's Mega-Potent Healing Potion"] = {
135081,
},
["Friendly Favor"] = {
135082,
},
["Attack Prediction Algorithm Generator"] = {
135088,
},
["Thunderstruck"] = {
376238,
},
["External Combustion Engine"] = {
135149,
},
["Clock'em"] = {
135156,
},
["Stealth Field"] = {
156136,
},
["Handy-Dandy Bug Off Sprayer"] = {
135224,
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
["Tear of the Sin'dorei"] = {
135330,
},
["Bottled"] = {
135376,
},
["Enchanted Sleeping Dust"] = {
135388,
},
["Grand Armored Gryphon"] = {
135416,
},
["Grand Armored Wyvern"] = {
135418,
},
["Re-Configured Remote Shock"] = {
135422,
},
["Throw Rotten Apple"] = {
135445,
},
["Throw Rotten Watermelon"] = {
135446,
},
["Throw Rotten Banana"] = {
135447,
},
["Throwing Unstable Explosive"] = {
135458,
},
["Lightning Bomb"] = {
257531,
},
["Pierre"] = {
138824,
139196,
},
["Anglers Grand Commendation"] = {
135704,
},
["Laborer's Tool Boss Emote"] = {
135708,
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
["Klaxxi Grand Commendation"] = {
135719,
},
["Battle Rations Boss Emote"] = {
135721,
},
["Brittle Roots Boss Emote"] = {
135724,
},
["Jungle Hops Boss Emote"] = {
135729,
},
["Krasari Iron Boss Emote"] = {
135736,
},
["Liquid Fire Boss Emote"] = {
135740,
},
["Meaty Haunch Boss Emote"] = {
135744,
},
["Misplaced Keg Boss Emote"] = {
135747,
},
["Snake Oil Boss Emote"] = {
135751,
},
["Spirit-Kissed Water Boss Emote"] = {
135756,
},
["Unexploded Cannonball Boss Emote"] = {
135761,
},
["Adorned Sceptre Boss Emote"] = {
135765,
},
["Soggy Journal Boss Emote"] = {
135768,
},
["Summon Fennie"] = {
135912,
},
["Ella's Critter Snack"] = {
135935,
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
175633,
},
["Arcane Sight"] = {
136089,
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
["Blood-Soaked Invitation"] = {
136149,
},
["Grand Gryphon"] = {
136163,
},
["Grand Wyvern"] = {
136164,
},
["Wrathion - OCL - Add Prismatic Socket Effect"] = {
136213,
},
["Armored Skyscreamer"] = {
136400,
},
["Polymorph: Goat"] = {
136426,
},
["Spawn of Horridon"] = {
136471,
},
["Calling the Beast"] = {
136483,
},
["Gusting Grimoire"] = {
136484,
},
["Ghastly Charger"] = {
136505,
},
["Dark Portal"] = {
136508,
},
["Darkmoon Top Hat"] = {
136583,
},
["Darkmoon Fishing Cap"] = {
136600,
},
["Arcane Emancipation"] = {
136798,
},
["Incantation of Gura"] = {
136909,
},
["Toss the Creeper"] = {
136950,
},
["Resonance Siphon"] = {
136970,
},
["Focused Lightning"] = {
215630,
},
["Spirit Mask"] = {
245469,
},
["Charged Moganite"] = {
137257,
},
["Red Panda"] = {
137568,
},
["Complete Quest"] = {
295644,
},
["Living Sandling"] = {
137977,
},
["Perform Ritual"] = {
423935,
423936,
423937,
},
["Crystal Siphon"] = {
138072,
},
["Sunreaver Micro-Sentry"] = {
138082,
},
["Zandalari Kneebiter"] = {
138087,
},
["Incantation of Haqin"] = {
138110,
},
["Son of Animus"] = {
138161,
},
["Survivor's Bag"] = {
138215,
},
["Purifier"] = {
300990,
},
["Spectral Porcupette"] = {
138285,
},
["Stunted Direhorn"] = {
138287,
},
["Alter Item Test"] = {
138369,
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
["Ancient Zandalari Knowledge"] = {
138430,
},
["Seesaw"] = {
144399,
},
["Incantation of Deng"] = {
138487,
},
["Rare Drop Tracking Quest"] = {
138545,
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
315393,
},
["Lightning Steel Ingot"] = {
138646,
},
["Rare Ritual Stone Flagquest, OnLoot"] = {
138670,
},
["Direhorn Disguise"] = {
138686,
},
["Acceleration"] = {
214120,
},
["Lifeblood"] = {
138724,
295078,
295165,
},
["Change of Tactics"] = {
138728,
},
["Item - Proc Stacking Intellect"] = {
138790,
},
["Pygmy Direhorn"] = {
138825,
},
["Item - Proc Mana Per Time"] = {
138849,
},
["Item - Proc Mastery On Dodge"] = {
138865,
},
["The Planar Edge, Reborn"] = {
138876,
},
["Lunar Crescent, Reborn"] = {
138877,
},
["Drakefist Hammer, Reborn"] = {
138882,
},
["Thunder, Reborn"] = {
138883,
},
["Fireguard, Reborn"] = {
138888,
},
["Lionheart Blade, Reborn"] = {
138889,
},
["Item - Proc Haste"] = {
138894,
177090,
177104,
},
["Spawn of G'nathus"] = {
138913,
},
["Item - Proc Absorb"] = {
138924,
},
["Zandalari Warding"] = {
138925,
},
["Burning Essence"] = {
138927,
},
["Item - Attacks Proc Agility and Voodoo Gnomes"] = {
138939,
},
["Item - Proc Charges For Strength Transform"] = {
138957,
},
["Item - Spell Damage Proc 100% Critical Strike"] = {
138964,
},
["Item - Proc Charges For Use Absorb"] = {
138968,
},
["Item - Proc Heal Below 35%"] = {
138972,
},
["Soul Barrier"] = {
138979,
},
["Item - Attacks Proc Highest Rating"] = {
139116,
},
["Item - Crits Proc Intellect"] = {
139134,
},
["Ji-Kun Hatchling"] = {
139148,
},
["Direhorn Runt"] = {
139153,
},
["Item - Crits Proc Stacking Crit"] = {
139171,
},
["Jard's Peculiar Energy Source"] = {
139176,
143743,
},
["Eternal Banishment"] = {
228196,
},
["Item - Proc Charges For Smart Heal"] = {
139190,
},
["Advanced Refrigeration Unit"] = {
139197,
},
["Gatekeeper's Orb"] = {
139274,
},
["Rot"] = {
1245051,
1245055,
1253222,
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
["Tiny White Carp"] = {
139365,
},
["Malevolent Gladiator's Cloud Serpent"] = {
139407,
},
["Teleport: Brawl'gar Arena"] = {
139432,
},
["Teleport: Bizmo's Brewpub"] = {
139437,
},
["Thundering Cobalt Cloud Serpent"] = {
139442,
},
["Meteor Storm"] = {
432402,
433358,
},
["Clutch of Ji-Kun"] = {
139448,
},
["Arcane Propellant"] = {
139459,
},
["Sleep Dust"] = {
139488,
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
["Skumblade Spear Fishing"] = {
139505,
},
["Armored Bloodwing"] = {
139595,
},
["Destroy Sunreaver Mana Collector"] = {
139603,
},
["Enchant Weapon - Glorious Tyranny"] = {
139631,
},
["Incantation of Vu"] = {
139657,
},
["Destroy Kirin Tor Mana Focus"] = {
139736,
},
["Opening Stormy Chest"] = {
139770,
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
["Throw Raptorleaf Seeds"] = {
139986,
},
["Magnificence of Leather"] = {
140040,
},
["Magnificence of Scales"] = {
140041,
},
["Serpent's Heart"] = {
140050,
},
["Primal Diamond"] = {
140060,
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
["Shado-Pan Assault Insignia"] = {
140152,
},
["Unlocking Lei Shen's Burial Trove"] = {
140156,
},
["Summon Image of Wrathion"] = {
140195,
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
["Golden Primal Direhorn"] = {
140249,
},
["Crimson Primal Direhorn"] = {
140250,
},
["Kirin Tor Beacon"] = {
140295,
},
["Sunreaver Beacon"] = {
140300,
},
["Brew Barrel"] = {
422465,
},
["Kirin Tor Offensive Banner"] = {
140365,
},
["Sunreaver Onslaught Banner"] = {
140370,
},
["High Winds"] = {
327384,
},
["Create Ghost Iron Ore"] = {
141363,
},
["Create Kyparite"] = {
141406,
},
["Lil' Bad Wolf"] = {
141433,
},
["Menagerie Custodian"] = {
141434,
},
["Netherspace Abyssal"] = {
141435,
},
["Tideskipper"] = {
141436,
},
["Tainted Waveling"] = {
141437,
},
["Coilfang Stalker"] = {
141446,
},
["Pocket Reaver"] = {
141447,
},
["Lesser Voidcaller"] = {
141448,
},
["Phoenix Hawk Hatchling"] = {
141449,
},
["Tito"] = {
141450,
},
["Fiendish Imp"] = {
141451,
},
["Weapon"] = {
423956,
423957,
423958,
423959,
423960,
},
["Create Green Tea Leaf"] = {
141656,
},
["Create Rain Poppy"] = {
141657,
},
["Create Silkweed"] = {
141658,
},
["Create Snow Lily"] = {
141659,
},
["Create Fool's Cap"] = {
141660,
},
["Create Desecrated Herb"] = {
141661,
},
["Primal Rage"] = {
289520,
},
["Gahz'rooki"] = {
141789,
},
["Infuse Armor - Belt"] = {
141843,
},
["Mad Scientist"] = {
433079,
},
["Infuse Armor - Breastplate"] = {
141861,
},
["Infuse Armor - Boots"] = {
141863,
},
["Infuse Armor - Gloves"] = {
141864,
},
["Infuse Armor - Helm"] = {
141865,
},
["Infuse Armor - Leggings"] = {
141866,
},
["Infuse Armor - Shoulders"] = {
141867,
},
["Whole-Body Shrinka'"] = {
141917,
},
["Color-Seein'"] = {
141930,
},
["Sen'jin Spirit Drums"] = {
141970,
},
["Living Fluid"] = {
142028,
},
["Viscous Horror"] = {
142029,
},
["Filthling"] = {
142030,
},
["Hearthsteed"] = {
142073,
},
["5.3 Heroic Scenario Loot"] = {
142116,
},
["Lesser Pet Treat"] = {
142204,
},
["Brawling Champion"] = {
143625,
},
["Unborn Val'kyr"] = {
1294046,
},
["Armored Red Dragonhawk"] = {
142266,
},
["Moneybrau Bloat"] = {
142278,
},
["Shado-Pan Geyser Gun"] = {
142325,
},
["Control Jerry"] = {
142372,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Enchant Weapon - Bloody Dancing Steel"] = {
142468,
},
["Enchant Weapon - Spirit of Conquest"] = {
142469,
},
["Armored Blue Dragonhawk"] = {
142478,
},
["Hearthkeeper's Wandering Caravan"] = {
142515,
},
["Brawler's Burly Mushan Beast"] = {
142641,
},
["Pulse"] = {
215264,
},
["Nova"] = {
1272755,
},
["Enchanted Fey Dragon"] = {
142878,
},
["Blossoming Ancient"] = {
142880,
},
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Iron Hitching Post"] = {
142905,
},
["Ironbound Wraithcharger"] = {
142910,
},
["Darkspear Battle Standard"] = {
142915,
},
["Xan'tish's Flute"] = {
142917,
},
["Rainstick"] = {
142920,
},
["Place Supply Crate"] = {
142933,
},
["Plant Frostwolf Banner"] = {
143414,
151088,
},
["Celestial Cloth and Its Uses"] = {
143626,
},
["Summon Zeradar"] = {
143637,
},
["Hardened Magnificent Hide and Its Uses"] = {
143644,
},
["Balanced Trillium Ingot and Its Uses"] = {
143646,
},
["Throwing Wild Flame Torch"] = {
143654,
},
["Rascal-Bot"] = {
143703,
143714,
},
["Crafty"] = {
143732,
},
["Funeral Pyre"] = {
447565,
447567,
},
["Readiness"] = {
145955,
146019,
146025,
},
["Thunderlord Cache Quest Credit"] = {
143926,
},
["Pride"] = {
166361,
},
["Mark of Arrogance"] = {
429241,
436461,
},
["Quest - Default Interact Objective Placement Visual State"] = {
144373,
},
["Reckless Defense"] = {
335582,
},
["Moon Moon"] = {
144761,
},
["Moonfang Shroud"] = {
144787,
},
["Noodle Soup"] = {
149026,
},
["Deluxe Noodle Soup"] = {
144959,
},
["Pandaren Treasure Noodle Soup"] = {
144960,
},
["Noodle Cart Kit"] = {
145038,
},
["Deluxe Noodle Cart Kit"] = {
145061,
},
["Pandaren Treasure Noodle Cart Kit"] = {
145062,
},
["Noodle Cart"] = {
145166,
},
["Deluxe Noodle Cart"] = {
145169,
},
["Pandaren Treasure Noodle Cart"] = {
145196,
},
["Moonfang"] = {
145133,
},
["Scout"] = {
374678,
},
["Grand Noodle Cart Kit"] = {
145167,
},
["Grand Deluxe Noodle Cart Kit"] = {
145170,
},
["Grand Pandaren Treasure Noodle Cart Kit"] = {
145197,
},
["Aspect of Moonfang"] = {
145255,
},
["Windstorm"] = {
433256,
433263,
433264,
433265,
},
["Seasoned Pomfruit Slices"] = {
145305,
},
["Spiced Blossom Soup"] = {
145307,
},
["Mango Ice"] = {
145308,
},
["Farmer's Delight"] = {
145309,
},
["Stuffed Lushrooms"] = {
145310,
},
["Fluffy Silkfeather Omelet"] = {
145311,
},
["Gather Brew"] = {
145333,
},
["Call of the Mists"] = {
145430,
},
["Xu-Fu, Cub of Xuen"] = {
145696,
},
["Chi-Chi, Hatchling of Chi-Ji"] = {
145697,
},
["Yu'la, Broodling of Yu'lon"] = {
145698,
},
["Zao, Calfling of Niuzao"] = {
145699,
},
["Glyph of Angels"] = {
148275,
},
["Scroll of Resurrection"] = {
442201,
},
["Arrogance"] = {
234113,
},
["Item - Attacks Proc Intellect"] = {
146047,
148898,
148907,
},
["Endurance of Niuzao"] = {
146193,
},
["Flurry of Xuen"] = {
146195,
},
["Essence of Yu'lon"] = {
146197,
440836,
},
["Spirit of Chi-Ji"] = {
146199,
},
["Item - Spells Proc Crit"] = {
146219,
},
["Create Belt"] = {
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
},
["Create Boots"] = {
146237,
146260,
146269,
146277,
252884,
254624,
254625,
254626,
254780,
400678,
421756,
469460,
},
["Create Chestpiece"] = {
146238,
146261,
146270,
400668,
421761,
},
["Create Gloves"] = {
146239,
146263,
146271,
146279,
400682,
421758,
},
["Create Helm"] = {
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
400665,
421763,
},
["Create Leggings"] = {
146241,
146265,
146273,
146281,
400671,
421764,
},
["Create Shoulders"] = {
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
},
["Create Bracer"] = {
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
242842,
252890,
254617,
254622,
254623,
254776,
294418,
},
["Create Ring"] = {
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
252883,
254781,
400686,
421773,
},
["Create Cloak"] = {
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
},
["Create Robes"] = {
146278,
},
["Item - Proc Critical Strike"] = {
146286,
177071,
},
["Inward Contemplation"] = {
146323,
},
["Defensive Maneuvers"] = {
146344,
},
["Catch Grain"] = {
146349,
},
["Tactician"] = {
146395,
},
["Essence of Wrathion"] = {
146428,
},
["Drums of Rage"] = {
146555,
146613,
},
["Skeleton Key"] = {
146589,
},
["Arcing Blast"] = {
389082,
},
["Shadowmoonwell: Quest Completion"] = {
146611,
},
["Vicious Kaldorei Warsaber"] = {
146615,
},
["Vicious Skeletal Warhorse"] = {
146622,
},
["Crafted Malevolent Gladiator's Medallion of Tenacity"] = {
146638,
},
["Glyph of the Skeleton"] = {
148266,
},
["Glyph of Evaporation"] = {
148271,
},
["Void Totem"] = {
176274,
},
["Gul'dan's Soul Trap"] = {
146915,
},
["Enduring Elixir of Wisdom"] = {
146939,
},
["Glyph of Pillar of Light"] = {
148274,
},
["Glyph of the Weaponmaster"] = {
148292,
},
["Glyph of the Unbound Elemental"] = {
148270,
},
["Forging Gul'dan's Soul Trap"] = {
147002,
},
["Singing Crystal"] = {
147055,
},
["Glyph of Inspired Hymns"] = {
148278,
},
["Lil' Bling"] = {
147124,
},
["Book of the Ages"] = {
147226,
},
["Wisdom of the Ages"] = {
243877,
},
["Spirit Ward"] = {
1294330,
},
["Fortitude of Niuzao"] = {
440838,
},
["Issuing a Challenge"] = {
147286,
},
["Windfeather"] = {
148521,
},
["Burden of Eternity"] = {
147343,
},
["Weaponmaster"] = {
148114,
},
["Elixir of Wandering Spirits"] = {
147412,
},
["One with Nature"] = {
147420,
},
["Create Class Helm"] = {
147433,
147434,
147435,
},
["Dew of Eternal Morning"] = {
147476,
},
["Destroying"] = {
347129,
},
["Stormcrow"] = {
147595,
},
["Unlock Armor Cache"] = {
147597,
148099,
148103,
148104,
},
["Pouch of Timeless Coins"] = {
147598,
},
["Bouncer"] = {
446434,
},
["Unlocking Sunken Treasure"] = {
147604,
},
["Cursed Swabby Helmet"] = {
147643,
},
["Rain of Frogs"] = {
147709,
},
["Severed Crimsonscale Head"] = {
147728,
},
["Glyph of the Sha"] = {
148276,
},
["Glyph of Spirit Raptors"] = {
148281,
},
["Glyph of Lingering Ancestors"] = {
148282,
},
["Activating"] = {
302513,
302624,
309460,
312743,
335664,
351760,
386198,
390961,
},
["Skeleton"] = {
147963,
},
["Unbound Elemental"] = {
147970,
},
["Evaporation"] = {
147971,
},
["Pillar of Light"] = {
147974,
},
["Curious Bronze Timepiece"] = {
147985,
147988,
},
["Summon Dread Ship Vazuvius"] = {
148026,
},
["Ashleaft Spriteling"] = {
148046,
},
["Azure Crane Chick"] = {
148047,
},
["Blackfuse Bombling"] = {
148049,
},
["Ruby Droplet"] = {
148050,
},
["Dandelion Frolicker"] = {
148051,
},
["Death Adder Hatchling"] = {
148052,
},
["Droplet of Y'Shaarj"] = {
148058,
},
["Gooey Sha-ling"] = {
148059,
},
["Jademist Dancer"] = {
148060,
},
["Kovok"] = {
148061,
},
["Ominous Flame"] = {
148062,
},
["Skunky Alemental"] = {
148063,
},
["Spineclaw Crab"] = {
148066,
},
["Gulp Froglet"] = {
148067,
},
["Inspired Hymns"] = {
148074,
},
["Spirit Raptors"] = {
148079,
},
["Lingering Ancestors"] = {
148080,
},
["Summon Elemental Familiar"] = {
148118,
},
["\"Dapper Gentleman\""] = {
148206,
},
["Consume Ogre Queasine"] = {
148238,
},
["\"Little Princess\""] = {
148244,
},
["\"Dread Pirate\""] = {
148245,
},
["Big Pink Bow"] = {
148246,
},
["Mask of Anger"] = {
148361,
},
["Mask of Fear"] = {
148366,
},
["Mask of Hatred"] = {
148367,
},
["Mask of Violence"] = {
148368,
},
["Celestial Defender"] = {
149228,
},
["Bonkers"] = {
148373,
},
["Censer of Eternal Agony"] = {
148385,
},
["Black Ash"] = {
148386,
},
["White Ash"] = {
148388,
},
["Spawn of Galakras"] = {
148392,
},
["Kor'kron War Wolf"] = {
148396,
},
["Kor'kron Juggernaut"] = {
148417,
},
["Vengeful Porcupette"] = {
148427,
},
["Ashhide Mushan Beast"] = {
148428,
},
["Fire-Watcher's Oath"] = {
148429,
},
["Winds of Time"] = {
148446,
},
["Thundering Onyx Cloud Serpent"] = {
148476,
},
["Jade Mist"] = {
148523,
},
["Faintly-Glowing Herb"] = {
148525,
},
["Sticky Silk"] = {
148526,
},
["Gu'chi Swarmling"] = {
148527,
},
["Scuttler's Shell"] = {
148528,
},
["Rime of the Time-Lost Mariner"] = {
148529,
},
["Harmonious Porcupette"] = {
148530,
},
["Molten Word of Ordos"] = {
148533,
},
["Ordon Death Chime"] = {
148534,
},
["Falling Flame"] = {
148537,
},
["Blackflame Daggers"] = {
148538,
},
["Rain Stone"] = {
148547,
},
["Blizzard Stone"] = {
148548,
},
["Ashen Stone"] = {
148549,
},
["Sunset Stone"] = {
148550,
},
["Jadefire Spirit"] = {
148552,
},
["Eternal Kiln"] = {
148553,
},
["Strange Spores"] = {
148554,
},
["Golden Moss"] = {
148558,
},
["Spectral Grog"] = {
148565,
},
["Rotten Little Helper"] = {
148567,
},
["Using Flyer Controller"] = {
148577,
},
["Going Undercover: Force Reaction"] = {
148593,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Summon Crew of the Barnacle"] = {
148597,
},
["Tyrannical Gladiator's Cloud Serpent"] = {
148618,
},
["Grievous Gladiator's Cloud Serpent"] = {
148619,
},
["Prideful Gladiator's Cloud Serpent"] = {
148620,
},
["Cauterizing Core"] = {
148623,
},
["Furious Ashhide Mushan"] = {
148626,
},
["Warning Sign"] = {
148627,
},
["Sky Lantern"] = {
148684,
},
["Summon Spectral Brewmaster"] = {
148732,
},
["Summon Spectral Windwalker"] = {
148733,
},
["Summon Spectral Mistweaver"] = {
148734,
},
["Create Lavalliere"] = {
148740,
},
["Strength in Numbers"] = {
271546,
},
["Create Curio"] = {
148746,
},
["Golden Glider"] = {
148773,
},
["Force Cast - Journal 1 Response"] = {
148863,
},
["Force Cast - Journal 2 Response"] = {
148864,
},
["Force Cast - Journal 3 Response"] = {
148866,
},
["Sparkles"] = {
219574,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Courage"] = {
345743,
},
["Drink Funky Monkey Brew"] = {
305441,
},
["Danger Detector Jump"] = {
149013,
},
["Danger Dash"] = {
149018,
},
["Dragon P.I.E."] = {
149023,
},
["Summoning the Heart of Fernus"] = {
149073,
},
["Create Sha Crystal"] = {
149087,
},
["Draw"] = {
170978,
},
["Pouch of Enduring Wisdom"] = {
149222,
},
["Oversized Pouch of Enduring Wisdom"] = {
149223,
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
["Blackrock Blasting Powder"] = {
149511,
},
["Sabotage Cannon"] = {
149517,
},
["Alterac Brew-Pup"] = {
149787,
},
["D'kaan's Flare"] = {
149791,
},
["Murkalot"] = {
149792,
},
["Garloc's Axe"] = {
149797,
},
["Emerald Hippogryph"] = {
149801,
},
["Treasure Goblin"] = {
149810,
},
["Jog"] = {
149821,
},
["Water Wings"] = {
149855,
},
["Kroga's Blade"] = {
149882,
},
["Rakish's Hammer"] = {
149926,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Far From Invulnerable: Garloc's Axe Picked Up"] = {
150065,
},
["Far From Invulnerable: Kroga's Blade Picked Up"] = {
150066,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Thunderlord Grapple"] = {
150258,
},
["Sigil of Karabor"] = {
150317,
},
["OnDamage Proc Detector"] = {
150355,
},
["Firefury Spirit"] = {
150806,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Void Prison"] = {
181098,
},
["Dig"] = {
370349,
},
["Boar Rage Spray"] = {
150916,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Mellosite Crystal Beam"] = {
151050,
151536,
151724,
},
["WoW's 10th Anniversary"] = {
150986,
},
["Void Tear"] = {
472696,
472852,
472859,
472866,
},
["Binding Talismans"] = {
151085,
},
["Empty Egg"] = {
456505,
},
["Elemental Binding"] = {
399242,
400128,
},
["Teleport: Bloodmaul Slag Mines"] = {
151895,
},
["Adaptation"] = {
336135,
},
["Sabotage War Machine"] = {
152324,
},
["Bipsi's Bobbing Berg"] = {
152421,
},
["Iron Horde Weapons"] = {
152666,
152675,
},
["Death Throes"] = {
278659,
},
["Send Event"] = {
222304,
222429,
222435,
225475,
225483,
225490,
228544,
234832,
},
["Trigger"] = {
210696,
},
["Hijack Iron Gronn"] = {
152823,
},
["Lasso Powerup"] = {
316043,
},
["Gazlowe's Solution"] = {
152958,
},
["Last Rites"] = {
304129,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Deathspike"] = {
354731,
364926,
},
["Summon Ancestors"] = {
1264356,
},
["Aura"] = {
425472,
},
["Iron Skyreaver"] = {
153489,
},
["Harden Armor"] = {
153674,
},
["Create Draenic Iron Ore"] = {
153702,
},
["Create Silver Ore"] = {
153811,
},
["Create Tin Ore"] = {
153812,
},
["Create Gold Ore"] = {
153813,
},
["Create Iron Ore"] = {
153814,
},
["Create Thorium Ore"] = {
153815,
},
["Create Truesilver Ore"] = {
153816,
},
["Create Mithril Ore"] = {
153817,
},
["Create Fel Iron Ore"] = {
153818,
},
["Create Adamantite Ore"] = {
153819,
},
["Create Eternium Ore"] = {
153820,
},
["Create Khorium Ore"] = {
153821,
},
["Create Cobalt Ore"] = {
153822,
},
["Create Saronite Ore"] = {
153823,
},
["Create Obsidium Ore"] = {
153824,
},
["Create Elementium Ore"] = {
153825,
},
["Create Pyrite Ore"] = {
153826,
},
["Sticky Grenade"] = {
168655,
},
["Create Adder's Tongue"] = {
153838,
},
["Create Ancient Lichen"] = {
153839,
},
["Create Azshara's Veil"] = {
153841,
},
["Create Blindweed"] = {
153842,
},
["Create Briarthorn"] = {
153843,
},
["Create Bruiseweed"] = {
153844,
},
["Create Cinderbloom"] = {
153845,
},
["Create Deadnettle"] = {
153846,
},
["Create Dragon's Teeth"] = {
153847,
},
["Create Dreamfoil"] = {
153848,
},
["Create Dreaming Glory"] = {
153849,
},
["Create Earthroot"] = {
153850,
},
["Create Fadeleaf"] = {
153851,
},
["Create Felweed"] = {
153852,
},
["Create Fire Leaf"] = {
153853,
},
["Create Firebloom"] = {
153854,
},
["Create Ghost Mushroom"] = {
153855,
},
["Create Goldclover"] = {
153856,
},
["Create Golden Sansam"] = {
153857,
},
["Create Goldthorn"] = {
153858,
},
["Create Grave Moss"] = {
153859,
},
["Create Gromsblood"] = {
153860,
},
["Create Heartblossom"] = {
153861,
},
["Create Icecap"] = {
153862,
},
["Create Icethorn"] = {
153863,
},
["Create Khadgar's Whisker"] = {
153864,
},
["Create Kingsblood"] = {
153865,
},
["Create Lichbloom"] = {
153866,
},
["Create Liferoot"] = {
153867,
},
["Create Mageroyal"] = {
153868,
},
["Create Mana Thistle"] = {
153869,
},
["Create Mountain Silversage"] = {
153870,
},
["Create Netherbloom"] = {
153871,
},
["Create Nightmare Vine"] = {
153872,
},
["Create Purple Lotus"] = {
153873,
},
["Create Ragveil"] = {
153874,
},
["Create Sorrowmoss"] = {
153875,
},
["Create Stormvine"] = {
153876,
},
["Create Stranglekelp"] = {
153877,
},
["Create Sungrass"] = {
153878,
},
["Create Swiftthistle"] = {
153879,
},
["Create Talandra's Rose"] = {
153880,
},
["Create Terocone"] = {
153881,
},
["Create Tiger Lily"] = {
153882,
},
["Create Twilight Jasmine"] = {
153883,
},
["Create Whiptail"] = {
153884,
},
["Create Wild Steelbloom"] = {
153885,
},
["Create Titanium Ore"] = {
153890,
},
["Debug - Garrison - Spellbar- Parent"] = {
153915,
},
["Mechanical Tallstrider"] = {
153982,
},
["Call Thaelin Darkanvil"] = {
154042,
},
["Create Draenic Steel Ingot"] = {
154161,
},
["Inspecting"] = {
1245439,
1246358,
},
["Learn Garrison Specialization: Recall Portal"] = {
154471,
},
["Warmth"] = {
441110,
441115,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Follower: Weaponsmith Na'Shra"] = {
154672,
},
["Crashin' Thrashin' Roller"] = {
154694,
},
["Crashin' Thrashin' Killdozer"] = {
154696,
},
["Crashin' Thrashin' Cannon"] = {
154697,
},
["Crashin' Thrashin' Mortar"] = {
154698,
},
["Crashin' Thrashin' Flamer"] = {
154699,
},
["Create Inferno Tonk"] = {
154701,
},
["Deeprock Salt"] = {
154807,
},
["Administering Antidote"] = {
154883,
},
["Summon Mini Dark Portal"] = {
154919,
},
["Unlocking Chest"] = {
155038,
168128,
170675,
411436,
},
["Arena Master's War Horn"] = {
155042,
},
["Freeing"] = {
340096,
},
["Personal Hologram"] = {
155111,
162214,
},
["Loading"] = {
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Douse"] = {
279531,
},
["Burning Body"] = {
194067,
},
["Refine Meteorite"] = {
155445,
},
["Armored Elekk Tusk"] = {
155447,
},
["Mushroom of Destiny"] = {
155449,
},
["Soul Ignition"] = {
345214,
345251,
423611,
},
["Void-Boiled Squirrel"] = {
155485,
},
["Rejuvenating Serum"] = {
326376,
},
["enchant gloves - test"] = {
155692,
},
["Dread Raven"] = {
155741,
},
["Dread Hatchling"] = {
155748,
},
["Iron Starlette"] = {
155838,
},
["Frogskin Diving Cap"] = {
155853,
},
["Iron Horde Trip Mine"] = {
155918,
},
["Enkindle"] = {
432442,
433362,
},
["Oglethorpe's Missile Splitter"] = {
156050,
162202,
},
["Megawatt Filament"] = {
156061,
162203,
},
["Greater Draenic Agility Flask"] = {
156064,
156569,
},
["Draenor Versatility Flask"] = {
156067,
156072,
},
["Draenor Haste Flask"] = {
156069,
},
["Draenic Intellect Flask"] = {
156070,
156563,
},
["Draenic Strength Flask"] = {
156071,
156564,
},
["Draenic Agility Flask"] = {
156073,
156561,
},
["Draenor Armor Flask"] = {
156074,
156567,
},
["Thaelin's Quick Fix"] = {
156075,
},
["Draenic Stamina Flask"] = {
156077,
156568,
},
["Greater Draenor Haste Flask"] = {
156078,
},
["Greater Draenic Intellect Flask"] = {
156079,
156571,
},
["Greater Draenic Strength Flask"] = {
156080,
156572,
},
["Greater Draenor Versatility Flask"] = {
156081,
},
["Greater Draenor Spirit Flask"] = {
156082,
},
["UNUSED"] = {
156083,
156481,
156562,
156565,
156566,
156570,
156573,
156574,
156575,
},
["Greater Draenic Stamina Flask"] = {
156084,
156576,
},
["Tarbomb Burst"] = {
156101,
},
["Convulsive Shadows"] = {
176874,
},
["World Shrinker"] = {
156132,
162206,
},
["Lava Shock"] = {
273448,
},
["Draenic Agility Potion"] = {
156423,
156577,
},
["Draenic Intellect Potion"] = {
156426,
156578,
},
["Draenic Strength Potion"] = {
156428,
156579,
},
["Draenic Versatility Potion"] = {
156430,
156580,
},
["Draenic Channeled Mana Potion"] = {
156432,
156581,
},
["Draenic Mana Potion"] = {
156436,
156582,
},
["Healing Tonic"] = {
156438,
172540,
},
["Draenic Rejuvenation Potion"] = {
156445,
156584,
},
["Dark Star"] = {
327377,
369774,
397632,
397634,
397636,
},
["Draenic Philosopher's Stone"] = {
156560,
157136,
},
["Crescent Oil"] = {
156585,
},
["Alchemist's Cauldron"] = {
160434,
},
["Alchemical Catalyst"] = {
156587,
},
["Alchemical Catalyst - Fireweed"] = {
156588,
},
["Alchemical Catalyst - Flytrap"] = {
156589,
},
["Alchemical Catalyst - Starflower"] = {
156590,
},
["Primal Alchemy"] = {
156591,
},
["Alchemical Catalyst - Orchid"] = {
156592,
},
["Alchemical Catalyst - Lotus"] = {
156593,
},
["A Treatise on the Alchemy of Draenor"] = {
156614,
},
["Summon Hostile"] = {
353031,
},
["Mutation Serum"] = {
156624,
},
["Frostwolf Veteran's Keepsake"] = {
156654,
},
["GUMM-E"] = {
156756,
},
["Neural Silencer"] = {
156779,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Break Seal"] = {
356221,
},
["template"] = {
157016,
},
["Broken Frostweed Stem"] = {
157022,
},
["Broken Fireweed Stem"] = {
157023,
},
["Gorgrond Flytrap Ichor"] = {
157024,
},
["Starflower Petal"] = {
157025,
},
["Nagrand Arrowbloom Petal"] = {
157027,
},
["Talador Orchid Petal"] = {
157028,
},
["Final Verdict"] = {
337247,
},
["Walter"] = {
157066,
},
["Blackrock Seaforium"] = {
157067,
},
["Wormhole Teleport"] = {
250796,
299083,
299084,
324031,
},
["Blackrock Fragment"] = {
157516,
},
["True Iron Nugget"] = {
157517,
},
["Mesmerizing Fruit Hat"] = {
157737,
},
["Rat Bait"] = {
157933,
},
["Soulgrinder"] = {
176602,
},
["Jawless Skulker Bait"] = {
158031,
},
["Taking Temperature"] = {
158033,
},
["Fat Sleeper Bait"] = {
158034,
},
["Blind Lake Sturgeon Bait"] = {
158035,
},
["Fire Ammonite Bait"] = {
158036,
},
["Sea Scorpion Bait"] = {
158037,
},
["Abyssal Gulper Eel Bait"] = {
158038,
},
["Blackwater Whiptail Bait"] = {
158039,
},
["Weebomination"] = {
158261,
},
["Purify the Soul"] = {
158278,
},
["Item - Dummy - 6.0 Ilvl Example Aura"] = {
158316,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Savage Safari Hat"] = {
158474,
},
["Celebration Enforcement"] = {
158483,
},
["Goblin Hot Potato"] = {
158484,
},
["Safari Hat"] = {
158486,
},
["Goblin Body-Building Competition"] = {
158490,
},
["Leather Beach Ball"] = {
158515,
},
["Polar Bear Surprise"] = {
158526,
},
["Ambush Dragonfly"] = {
158533,
},
["Mind Controller"] = {
158581,
},
["Arcane Dissipation"] = {
158647,
},
["Release the Flames"] = {
158653,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Fish Pheromones"] = {
158693,
},
["Breath of Critical Strike"] = {
158877,
158880,
158892,
158907,
},
["Breath of Haste"] = {
158878,
158893,
158895,
158908,
},
["Breath of Mastery"] = {
158879,
158894,
158909,
158910,
},
["Breath of Versatility"] = {
158881,
158896,
158911,
},
["Gift of Critical Strike"] = {
158884,
158887,
158899,
158914,
},
["Gift of Haste"] = {
158885,
158900,
158902,
158915,
},
["Gift of Mastery"] = {
158886,
158901,
158916,
158917,
},
["Gift of Versatility"] = {
158889,
158903,
158918,
},
["Raw Beast Hide Scraps"] = {
159069,
},
["Hunt"] = {
1245050,
1245054,
1253219,
},
["Mark of the Thunderlord"] = {
159235,
},
["Mark of the Shattered Hand"] = {
159236,
},
["Lil' Leftovers"] = {
159296,
},
["Ride the Wind"] = {
390783,
},
["Crazy Carrot"] = {
159581,
},
["Insatiable Hunger"] = {
353699,
364752,
},
["Mark of Warsong"] = {
159671,
},
["Mark of the Frostwolf"] = {
159672,
},
["Mark of Shadowmoon"] = {
159673,
},
["Mark of Blackrock"] = {
159674,
},
["Frostflurry"] = {
159904,
},
["Treasure Map: Frostfire Ridge"] = {
159960,
},
["Mysterious Flowers"] = {
160093,
},
["Follower: Lokra"] = {
160096,
},
["Summon Shredder"] = {
265293,
},
["Summon Dwarven Mortar Team"] = {
160178,
},
["A Treatise on Mining in Draenor"] = {
160315,
},
["A Compendium of the Herbs of Draenor"] = {
160319,
},
["A Guide to Skinning in Draenor"] = {
160321,
},
["Fishing Guide to Draenor"] = {
160326,
},
["Introduction to Cooking in Draenor"] = {
160360,
},
["Maddening Whispers"] = {
222046,
},
["Mechanical Axebeak"] = {
160403,
162209,
},
["Tormented Soul"] = {
1306916,
},
["Unstable Flames"] = {
279899,
},
["Smoldering Boots"] = {
160688,
},
["Lash of the Void"] = {
317290,
},
["Garrison - Event - Roll Random Event, Stage 1 (Force Alternate Stage 1 Attack)"] = {
160713,
},
["Feast of Blood"] = {
160740,
173978,
},
["Exceptional Alcohol"] = {
160748,
},
["Item - Attacks Proc Critical Strike"] = {
160819,
165835,
},
["Garrison Attack - Debug Event - Begin"] = {
160870,
},
["Garrison Attack - Debug Event - Start Stage 1"] = {
160871,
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
["Feast of the Waters"] = {
160914,
173979,
},
["Hearty Elekk Steak"] = {
160958,
},
["Blackrock Ham"] = {
160962,
},
["Pan-Seared Talbuk"] = {
160966,
},
["Braised Riverbeast"] = {
160968,
},
["Rylak Crepes"] = {
160969,
},
["Clefthoof Sausages"] = {
160971,
},
["Steamed Scorpion"] = {
160973,
},
["Grilled Gulper"] = {
160978,
},
["Sturgeon Stew"] = {
160979,
},
["Fat Sleeper Cakes"] = {
160981,
},
["Fiery Calamari"] = {
160982,
},
["Skulker Chowder"] = {
160983,
},
["Talador Surf and Turf"] = {
160984,
},
["Blackrock Barbecue"] = {
160986,
},
["Frosty Stew"] = {
160987,
},
["Sleeper Surprise"] = {
160989,
},
["Calamari Crepes"] = {
160999,
},
["Gorgrond Chowder"] = {
161000,
},
["Small Crescent Saberfish"] = {
161131,
},
["Clarity Elixir"] = {
161135,
},
["Crescent Saberfish"] = {
161225,
},
["Enormous Crescent Saberfish"] = {
161226,
},
["Small Jawless Skulker"] = {
161230,
},
["Small Blind Lake Sturgeon"] = {
161231,
},
["Small Fat Sleeper"] = {
161232,
},
["Small Fire Ammonite"] = {
161234,
},
["Small Sea Scorpion"] = {
161237,
},
["Small Abyssal Gulper Eel"] = {
161241,
},
["Small Blackwater Whiptail"] = {
161261,
},
["Blackwater Whiptail"] = {
161266,
},
["Abyssal Gulper Eel"] = {
161267,
},
["Sea Scorpion"] = {
161269,
},
["Fire Ammonite"] = {
161270,
},
["Blind Lake Sturgeon"] = {
161272,
},
["Fat Sleeper"] = {
161273,
},
["Jawless Skulker"] = {
161274,
},
["Enormous Blackwater Whiptail"] = {
161275,
},
["Enormous Abyssal Gulper Eel"] = {
161276,
},
["Enormous Sea Scorpion"] = {
161277,
},
["Enormous Fire Ammonite"] = {
161279,
},
["Enormous Blind Lake Sturgeon"] = {
161281,
},
["Enormous Fat Sleeper"] = {
161283,
},
["Enormous Jawless Skulker"] = {
161284,
},
["S.N.U.R.F. Gun"] = {
161398,
},
["Swap"] = {
161399,
},
["Blingtron 5000"] = {
161414,
162218,
},
["Star Root Tuber"] = {
161495,
},
["Royal Peachick"] = {
161643,
},
["Goren Gas Extractor"] = {
161775,
},
["A Treatise on the Inscription of Draenor"] = {
161789,
},
["Engineering Supplies"] = {
161836,
},
["Weapon Visual"] = {
377318,
},
["Guide: Disengage"] = {
162116,
},
["Lifelike Mechanical Frostboar"] = {
162135,
162210,
},
["Cybergenetic Mechshades"] = {
162195,
},
["Night-Vision Mechshades"] = {
162196,
},
["Plasma Mechshades"] = {
162197,
},
["Razorguard Mechshades"] = {
162198,
},
["Shrediron's Shredder"] = {
162199,
},
["Goblin Glider Kit"] = {
162204,
},
["Findle's Loot-a-Rang"] = {
162205,
},
["Stealthman 54"] = {
162207,
},
["Ultimate Gnomish Army Knife"] = {
162208,
},
["Wormhole Centrifuge"] = {
162216,
},
["Swapblaster"] = {
162217,
},
["Searing Armor"] = {
334456,
},
["Snowstorm"] = {
341821,
},
["Transmorphed"] = {
162313,
},
["Smoke Grenade"] = {
162334,
},
["Convert to Garrison Resources"] = {
162367,
170888,
175836,
176549,
189386,
},
["Shiny Pearl"] = {
162402,
},
["Transmorphic Tincture"] = {
162403,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["Samedi Fetish"] = {
162495,
},
["Learn Garrison Specialization: Fish Shipment"] = {
162527,
},
["Major Elixir of Shadows"] = {
162565,
},
["Scroll of Mass Teleportation"] = {
162568,
164202,
164203,
},
["Amputating"] = {
162618,
},
["Training Battle-Stone of Testing"] = {
162784,
},
["Iron Deck"] = {
162887,
},
["Moon Deck"] = {
162889,
},
["War Deck"] = {
162890,
},
["Visions Deck"] = {
162891,
},
["Enchanted Dust"] = {
162906,
},
["Winged Hourglass"] = {
162914,
},
["Skull of War"] = {
162916,
},
["Knight's Badge"] = {
162918,
},
["Sandman's Pouch"] = {
162920,
},
["Nightmarish Hitching Post"] = {
162979,
},
["Beast Battle-Training Stone"] = {
162984,
},
["Warforged Nightmare"] = {
163024,
},
["Grinning Reaver"] = {
163025,
},
["Blackened Dragonscale"] = {
163164,
},
["Deepsea Scale"] = {
163168,
},
["Prismatic Scale"] = {
163171,
},
["Icy Dragonscale"] = {
163179,
},
["Nerubian Chitin"] = {
163186,
214492,
},
["Jormungar Scale"] = {
163188,
},
["Thick Clefthoof Leather"] = {
163190,
},
["Crystal-Infused Leather"] = {
163191,
},
["Fel Scales"] = {
163193,
},
["Fel Hide"] = {
163195,
},
["Nether Dragonscales"] = {
163202,
},
["Cobra Scales"] = {
163203,
},
["Wind Scales"] = {
163204,
},
["Taking Notes"] = {
314224,
},
["Reflecting Prism"] = {
163219,
170731,
},
["Darkmoon Card of Draenor"] = {
163294,
},
["Lighting Pyre"] = {
163349,
},
["Opening the Door"] = {
163381,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Prismatic Focusing Lens"] = {
163441,
170732,
},
["Stinky Gloom Bomb"] = {
163522,
},
["Play Harp"] = {
346012,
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
["Learn Garrison Specialization: Fishing for Bait"] = {
163738,
},
["Learn Garrison Specialization: Cavedweller"] = {
163739,
},
["Cold Bite"] = {
163759,
},
["Rimefrost Guardian"] = {
163764,
},
["Toss Fish"] = {
163769,
},
["Bandaging"] = {
258650,
267467,
297415,
303713,
354656,
401534,
436889,
},
["C5"] = {
163879,
},
["Glimmer Beam"] = {
163909,
},
["QR58 Flame Blaster"] = {
163949,
},
["G-14 Buster Rocket"] = {
164197,
},
["Teroclaw Hatchling"] = {
164212,
},
["Hire Ka'la of the Frostwolves"] = {
164268,
},
["Hire Daleera Moonfang"] = {
164316,
},
["Create Sargerei Disguise"] = {
164321,
},
["Commune With Drek'Thar"] = {
164326,
},
["Goren Disguise"] = {
172033,
175832,
},
["Sargerei Disguise"] = {
164352,
176567,
},
["Summon Vexin"] = {
164433,
},
["Start Conversation"] = {
262222,
262258,
},
["Sharpened Claws"] = {
268517,
},
["Summon Demon"] = {
180284,
463942,
},
["Stolen Breath"] = {
169291,
},
["Ring of Thorns"] = {
164987,
},
["Place Illusion Effigies"] = {
165110,
},
["Goren Suit"] = {
165120,
},
["Bloodclaw Charm"] = {
165185,
},
["Stone Breaker"] = {
405075,
},
["Commune With Nobundo"] = {
165306,
},
["Summon Rexxar"] = {
460306,
},
["Arcane Aegis"] = {
1234424,
1234425,
1234426,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Learn Garrison Specialization: Mine Guards"] = {
165728,
},
["Rune of Endless Ravening"] = {
165787,
},
["Warmaster's Firestick"] = {
165804,
},
["Upgrade Armor"] = {
225158,
225160,
225161,
239242,
},
["Item - Attacks Proc Versatility"] = {
165840,
},
["Learn Garrison Specialization: Mining Carts"] = {
165930,
},
["Repair Item"] = {
166030,
166153,
166156,
166460,
166481,
166487,
166507,
166509,
166513,
166520,
166526,
166529,
166531,
166574,
166578,
166582,
166586,
166589,
166593,
166599,
166600,
166606,
166611,
166619,
166739,
166744,
166764,
166770,
166788,
166796,
166800,
166801,
166900,
166905,
166909,
166915,
166980,
166985,
167089,
167096,
},
["Treasure Map: Shadowmoon Valley"] = {
170681,
},
["Treasure Map: Gorgrond"] = {
170682,
},
["Treasure Map: Talador"] = {
170683,
},
["Treasure Map: Spires of Arak"] = {
170684,
},
["Elekk Plushie"] = {
166071,
168849,
},
["Placing Beacon"] = {
166074,
},
["Butcher"] = {
200554,
},
["Rabid Bite"] = {
328273,
},
["Ice Stone"] = {
166301,
},
["Void Lurker"] = {
408063,
},
["Learn Garrison Specialization: Rock Crusher"] = {
166323,
},
["Soulstealer"] = {
166353,
},
["Powertap"] = {
166355,
},
["Crystalfire Spellstaff"] = {
166356,
},
["Ogreblood"] = {
166357,
},
["Etched-Blade Warstaff"] = {
166359,
},
["Shadowtome"] = {
166363,
},
["Weapon Crystal"] = {
166366,
},
["Inscribed Crystal"] = {
166430,
},
["Volatile Crystal"] = {
166432,
},
["Launch Rocket"] = {
273417,
},
["Flip Card"] = {
166550,
},
["Vindicator's Armor Polish Kit"] = {
166592,
},
["Summon Belly Frog"] = {
166717,
},
["Ghostogrifier 12000"] = {
166806,
},
["Shackle Key"] = {
167020,
},
["Burn Ancient Corpse"] = {
169216,
},
["Ashes of A'kumbo"] = {
167253,
},
["Obsidian Frostwolf Petroglyph"] = {
167262,
},
["Ba'ruun's Bountiful Bloom"] = {
167268,
},
["Whispers of Rai'Vosh"] = {
167273,
},
["Spirit of Shinri"] = {
174004,
},
["Lobstrokomancy"] = {
167326,
},
["Windfang Bite"] = {
167329,
},
["Zomstrok"] = {
167336,
},
["Tiny Iron Star"] = {
167362,
},
["Autumnal Sproutling"] = {
167389,
},
["Forest Sproutling"] = {
167390,
},
["Kelp Sproutling"] = {
167392,
},
["Nightshade Sproutling"] = {
167394,
},
["Sassy Sproutling"] = {
167395,
},
["Sun Sproutling"] = {
167397,
},
["Smoldering"] = {
335099,
},
["Make Like A Tree"] = {
167399,
},
["Wracking Poison"] = {
167569,
},
["Iron Trap"] = {
180609,
},
["Ghastly Kid"] = {
167731,
},
["Hypnotize Critter"] = {
167839,
},
["Moan of Murmur"] = {
167865,
},
["Research: Warbinder's Ink"] = {
167948,
},
["Delicious Brew"] = {
167982,
},
["Excavation"] = {
455799,
},
["Create Glove"] = {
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
},
["Didi's Delicate Assembly"] = {
168121,
169078,
},
["Charge!"] = {
1259633,
},
["Set Level"] = {
168143,
168150,
168151,
168242,
168243,
168244,
168389,
},
["Increase Level"] = {
168154,
168155,
168157,
168235,
168236,
168238,
189387,
},
["Salvage"] = {
168178,
168179,
168180,
174798,
220971,
220972,
220973,
},
["XD-57 \"Bullseye\" Guided Rocket"] = {
168207,
378089,
},
["Preserved Discombobulator Ray"] = {
168224,
},
["Summon Disposable Pocket Flying Machine"] = {
168232,
170407,
},
["Elemental Bellows"] = {
184919,
},
["Craft Trinket"] = {
168339,
},
["\"Skyterror\" Personal Delivery System"] = {
168343,
},
["GG-117 Micro-Jetpack"] = {
168362,
378090,
},
["Caught Fish"] = {
1239108,
},
["Robo-Rooster"] = {
168407,
},
["Icespine Stinger Bait"] = {
168448,
},
["Sentry Turrets"] = {
168551,
},
["Pneumatic Power Gauntlet"] = {
168555,
168653,
},
["Hire Ulna Thresher"] = {
168643,
},
["Hire Bruma Swiftstone"] = {
168645,
},
["Bubble Wand"] = {
168657,
},
["Meadowstomper Calfling"] = {
168668,
},
["Create Weapon"] = {
168677,
168700,
168713,
168726,
168739,
168752,
181733,
185222,
187910,
400693,
421776,
},
["Create Trinket"] = {
168678,
168701,
168714,
168727,
168740,
168753,
181732,
185220,
240421,
242864,
252882,
254782,
400691,
421775,
},
["Create Neck"] = {
168680,
168703,
168716,
168729,
168742,
168755,
181729,
185218,
187908,
240419,
242861,
252894,
254784,
},
["Create Legs"] = {
168684,
168707,
168720,
168733,
168746,
168759,
181726,
185214,
187904,
187916,
187924,
187932,
240415,
242860,
252886,
254628,
254629,
254630,
254779,
294414,
469457,
},
["Create Boot"] = {
168687,
168710,
168723,
168736,
168749,
168762,
181720,
185210,
187901,
187913,
187921,
187929,
240413,
242855,
294416,
},
["Create Chest"] = {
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
},
["Rooby Reat"] = {
168697,
},
["Trigger Conversation"] = {
294854,
},
["Sigil of Death Grip"] = {
168793,
},
["Tome of Blink"] = {
168795,
},
["Book of Flight Form"] = {
168796,
},
["Scroll of Touch of Fatality"] = {
168797,
},
["Pickpocketer's Handbook"] = {
168798,
},
["Tablet of Ghost Wolf"] = {
168799,
},
["Grimoire of Convert Demon"] = {
168800,
},
["Manual of Heroic Leap"] = {
168801,
},
["The Jailer's Libram"] = {
168802,
},
["Codex of Ascension"] = {
168803,
},
["Hexweave Cloth"] = {
168835,
},
["Hexweave Embroidery"] = {
168836,
168864,
},
["Hexweave Mantle"] = {
168837,
},
["Hexweave Cowl"] = {
168838,
},
["Hexweave Leggings"] = {
168839,
},
["Hexweave Gloves"] = {
168840,
},
["Hexweave Robe"] = {
168841,
},
["Hexweave Bracers"] = {
168842,
},
["Hexweave Slippers"] = {
168843,
},
["Hexweave Belt"] = {
168844,
},
["Powerful Hexweave Cloak"] = {
168845,
},
["Nimble Hexweave Cloak"] = {
168846,
},
["Brilliant Hexweave Cloak"] = {
168847,
},
["Hexweave Bag"] = {
168848,
},
["Creeping Carpet"] = {
168850,
169952,
},
["Miniature Flying Carpet"] = {
168851,
},
["Sumptuous Cowl"] = {
168852,
},
["Sumptuous Robes"] = {
168853,
},
["Sumptuous Leggings"] = {
168854,
},
["Hexweave Essence"] = {
168855,
},
["Moonshell Claw Bait"] = {
168868,
},
["Sea Calf"] = {
168977,
},
["Prototype Mekgineer's Chopper"] = {
169029,
},
["Prototype Mechano-Hog"] = {
169037,
},
["Linkgrease Locksprocket"] = {
169076,
},
["Gearspring Parts"] = {
169080,
},
["Luminous Shard"] = {
169091,
},
["Temporal Crystal"] = {
169092,
},
["Font of Life"] = {
279875,
},
["Deathwatch Hatchling"] = {
169220,
},
["Flag Tanaan Boots"] = {
169254,
},
["Flag Tanaan Ring"] = {
169255,
},
["Flag Tanaan Hands"] = {
169256,
},
["Flag Tanaan Wrist"] = {
169257,
},
["Salvage Armor"] = {
169335,
},
["Pure Songflower Serenade"] = {
169356,
},
["REUSE"] = {
256010,
},
["Improved Iron Trap"] = {
180610,
},
["Deadly Iron Trap"] = {
180606,
},
["Burning Legion Missive"] = {
169464,
},
["Star Chart"] = {
177938,
},
["Goblin Rocket Pack"] = {
169489,
},
["Imbue Cloth"] = {
169508,
170566,
},
["Disrupt Frost Enchant"] = {
169515,
},
["Draenei Micro Defender"] = {
169666,
},
["Whole Pot-Roasted Elekk"] = {
169692,
},
["Molten Corgi"] = {
169695,
},
["Marinated Elekk Steak"] = {
169697,
},
["Seasoned Elekk Ribeye"] = {
169701,
},
["Unlocking Alliance Supply Chest"] = {
169760,
},
["Unlocking Horde Supply Chest"] = {
169761,
},
["Draenor Blacksmithing"] = {
169923,
},
["Draenor Tailoring"] = {
169924,
},
["Draenor Leatherworking"] = {
169925,
},
["Draenor Jewelcrafting"] = {
169926,
},
["Disrupt Time Enchant Target"] = {
169973,
},
["Elemental Fragment"] = {
170221,
},
["Hogs"] = {
170267,
},
["Hatespark the Tiny"] = {
170268,
},
["Netherspawn, Spawn of Netherspawn"] = {
170269,
},
["Ikky"] = {
170270,
},
["Sky Fry"] = {
170271,
},
["Dread Dandelion"] = {
170272,
},
["Hydraling"] = {
170273,
},
["Frostwolf Ghostpup"] = {
170274,
},
["Eye of Observation"] = {
170275,
},
["Soul of the Forge"] = {
170276,
177169,
},
["Son of Sethe"] = {
170277,
},
["Servant of Demidos"] = {
170278,
},
["Puddle Terror"] = {
170279,
},
["Ore Eater"] = {
170280,
},
["Frostwolf Pup"] = {
170281,
},
["Stonegrinder"] = {
170282,
},
["Veilwatcher Hatchling"] = {
170283,
},
["Fruit Hunter"] = {
170285,
},
["Bone Wasp"] = {
170286,
},
["Albino River Calf"] = {
170287,
},
["Mechanical Scorpid"] = {
170288,
176732,
},
["Stormwing"] = {
170289,
},
["Firewing"] = {
170291,
},
["Sky-Bo"] = {
170292,
},
["Displaced"] = {
170295,
170298,
},
["Create Boombox"] = {
170296,
},
["Core Hound"] = {
170347,
},
["Rapid Adaptation"] = {
170397,
182073,
},
["Kowalski's Music Box"] = {
170398,
},
["Ashran Health Potion"] = {
170403,
},
["Personal Rocket Courier"] = {
170406,
},
["Treessassin's Guise"] = {
170425,
},
["Create Luminous Shard"] = {
170440,
},
["Create Temporal Crystal"] = {
170443,
},
["LeBlanc's Recorder"] = {
170453,
178408,
},
["Combine Elemental Runes"] = {
170470,
},
["Honorbound"] = {
170493,
},
["Swift Riding Crop"] = {
170495,
},
["Flimsy X-Ray Goggles"] = {
170522,
},
["Swirling Ashran Potion"] = {
170530,
},
["Krixel's Wonder Serum"] = {
170554,
},
["Penny's Flare"] = {
170555,
},
["S.O.S. Flare"] = {
226748,
285052,
},
["Summon Peons/Lumberjacks Master"] = {
170612,
},
["Glory of the Thunderlord"] = {
170627,
},
["Glory of the Shadowmoon"] = {
170628,
},
["Glory of the Blackrock"] = {
170629,
},
["Glory of the Warsong"] = {
170630,
},
["Glory of the Frostwolf"] = {
170631,
},
["Breaking Apart"] = {
170648,
},
["Taladite Recrystalizer"] = {
170701,
173016,
},
["Taladite Amplifier"] = {
170702,
},
["Glowing Iron Band"] = {
170704,
},
["Shifting Iron Band"] = {
170705,
},
["Whispering Iron Band"] = {
170706,
},
["Glowing Iron Choker"] = {
170707,
},
["Shifting Iron Choker"] = {
170708,
},
["Whispering Iron Choker"] = {
170709,
},
["Glowing Blackrock Band"] = {
170710,
},
["Shifting Blackrock Band"] = {
170711,
},
["Whispering Blackrock Band"] = {
170712,
},
["Glowing Taladite Ring"] = {
170713,
},
["Shifting Taladite Ring"] = {
170714,
},
["Whispering Taladite Ring"] = {
170715,
},
["Glowing Taladite Pendant"] = {
170716,
},
["Shifting Taladite Pendant"] = {
170717,
},
["Whispering Taladite Pendant"] = {
170718,
},
["Critical Strike Taladite"] = {
170719,
},
["Haste Taladite"] = {
170720,
},
["Mastery Taladite"] = {
170721,
},
["Versatility Taladite"] = {
170723,
},
["Stamina Taladite"] = {
170724,
},
["Greater Critical Strike Taladite"] = {
170725,
},
["Greater Haste Taladite"] = {
170726,
},
["Greater Mastery Taladite"] = {
170727,
},
["Greater Versatility Taladite"] = {
170729,
},
["Greater Stamina Taladite"] = {
170730,
},
["Magma Crawler Disguise"] = {
170755,
},
["Syd the Squid"] = {
170774,
},
["Ring of Broken Promises"] = {
170788,
},
["Zorkra's Paranoia"] = {
170830,
},
["Breath of Talador"] = {
170833,
},
["Magma Crawler Illusion"] = {
170839,
},
["Blazing Wings"] = {
170869,
},
["Blazegrease"] = {
170876,
},
["Rook's Lucky Fishing Line"] = {
170886,
},
["Ango'rosh Sorcerer Stone"] = {
170895,
},
["Food & Drink"] = {
192002,
195472,
257427,
257428,
279739,
308429,
308433,
360640,
369166,
396921,
452389,
460938,
462179,
470480,
1290927,
1290928,
1291851,
1291855,
1291857,
1291859,
},
["Tasty Talador Lunch"] = {
170908,
},
["All Wrapped Up"] = {
170932,
},
["Talador Venom"] = {
170935,
},
["Saberon Cat-Sip"] = {
170937,
},
["Snake Firework"] = {
171074,
171083,
},
["Water Globe"] = {
225183,
},
["Lovebird Hatchling"] = {
171118,
},
["Red Wooden Sled"] = {
171164,
192060,
},
["Perky Blaster"] = {
171182,
},
["Remove Hide"] = {
171204,
},
["Mystical Spring Bouquet"] = {
171222,
},
["Scroll of Storytelling"] = {
171234,
},
["Scroll of Invisibility"] = {
171245,
},
["Scroll of Town Portal"] = {
171247,
259731,
278212,
1263901,
},
["Scroll of Protection"] = {
171249,
},
["Scroll of Speed"] = {
171250,
},
["Garrison Hearthstone"] = {
171253,
},
["Journeying Helm"] = {
171260,
},
["Journeying Robes"] = {
171261,
},
["Journeying Slacks"] = {
171262,
},
["Traveling Helm"] = {
171263,
},
["Traveling Tunic"] = {
171264,
},
["Traveling Leggings"] = {
171265,
},
["Leather Refurbishing Kit"] = {
171266,
173362,
},
["Powerful Burnished Cloak"] = {
171267,
},
["Nimble Burnished Cloak"] = {
171268,
},
["Brilliant Burnished Cloak"] = {
171269,
},
["Supple Shoulderguards"] = {
171270,
},
["Supple Helm"] = {
171271,
},
["Supple Leggings"] = {
171272,
},
["Supple Gloves"] = {
171273,
},
["Supple Vest"] = {
171274,
},
["Supple Bracers"] = {
171275,
},
["Supple Boots"] = {
171276,
},
["Supple Waistguard"] = {
171277,
},
["Wayfaring Shoulderguards"] = {
171278,
},
["Wayfaring Helm"] = {
171279,
},
["Wayfaring Leggings"] = {
171280,
},
["Wayfaring Gloves"] = {
171281,
},
["Wayfaring Tunic"] = {
171282,
},
["Wayfaring Bracers"] = {
171283,
},
["Wayfaring Boots"] = {
171284,
},
["Wayfaring Belt"] = {
171285,
},
["Burnished Essence"] = {
171286,
},
["Burnished Leather Bag"] = {
171288,
},
["Burnished Mining Bag"] = {
171289,
},
["Burnished Inscription Bag"] = {
171290,
},
["Riding Harness"] = {
171291,
},
["Molten Path"] = {
171352,
},
["Painted Egg"] = {
171361,
171363,
171376,
},
["Arcane Prison"] = {
171366,
},
["Booty Bomb"] = {
171439,
},
["Gorestrider Gronnling"] = {
171436,
},
["\"Mad Alchemist\" Costume"] = {
171470,
},
["\"Lil' Starlet\" Costume"] = {
171479,
},
["Bush Chicken"] = {
171500,
},
["6.0 Pet Battles - Pet Supplies"] = {
171513,
178508,
},
["Aquatic Battle-Training Stone"] = {
171515,
},
["Dragonkin Battle-Training Stone"] = {
171516,
},
["Humanoid Battle-Training Stone"] = {
171517,
},
["Flying Battle-Training Stone"] = {
171518,
},
["Undead Battle-Training Stone"] = {
171519,
},
["Critter Battle-Training Stone"] = {
171520,
},
["Magic Battle-Training Stone"] = {
171521,
},
["Elemental Battle-Training Stone"] = {
171522,
},
["Mechanical Battle-Training Stone"] = {
171523,
},
["Flawless Battle-Training Stone"] = {
171525,
},
["Cozy Bonfire"] = {
171549,
},
["Blazing Cindercrawler"] = {
171552,
},
["Burning Defender"] = {
171554,
},
["Spirit of Vengeance"] = {
171567,
},
["Spring-loaded Spike Trap"] = {
171571,
},
["Spirit of Sorrow"] = {
171573,
},
["Spirit of Peace"] = {
171574,
},
["Spirit of Anxiety"] = {
171575,
},
["Rapid Disassembly"] = {
171604,
},
["Love Ray"] = {
171607,
},
["Lovely Fireworks"] = {
171615,
},
["Witherhide Cliffstomper"] = {
171616,
},
["Trained Icehoof"] = {
171617,
},
["Ancient Leatherhide"] = {
171618,
},
["Tundra Icehoof"] = {
171619,
},
["Bloodhoof Bull"] = {
171620,
},
["Ironhoof Destroyer"] = {
171621,
},
["Mottled Meadowstomper"] = {
171622,
},
["Trained Meadowstomper"] = {
171623,
},
["Shadowhide Pearltusk"] = {
171624,
},
["Dusty Rockhide"] = {
171625,
},
["Armored Irontusk"] = {
171626,
},
["Blacksteel Battleboar"] = {
171627,
},
["Rocktusk Battleboar"] = {
171628,
},
["Armored Frostboar"] = {
171629,
},
["Armored Razorback"] = {
171630,
},
["Frostplains Battleboar"] = {
171632,
},
["Wild Goretusk"] = {
171633,
},
["Domesticated Razorback"] = {
171634,
},
["Giant Coldsnout"] = {
171635,
},
["Great Greytusk"] = {
171636,
},
["Trained Rocktusk"] = {
171637,
},
["Trained Riverwallow"] = {
171638,
},
["Smoldering Helm"] = {
171691,
},
["Smoldering Breastplate"] = {
171692,
},
["Smoldering Greaves"] = {
171693,
},
["Steelforged Greataxe"] = {
171694,
},
["Steelforged Saber"] = {
171695,
},
["Steelforged Dagger"] = {
171696,
},
["Steelforged Hammer"] = {
171697,
},
["Steelforged Shield"] = {
171698,
},
["Truesteel Grinder"] = {
171699,
173347,
},
["Truesteel Pauldrons"] = {
171700,
},
["Truesteel Helm"] = {
171701,
},
["Truesteel Greaves"] = {
171702,
},
["Truesteel Gauntlets"] = {
171703,
},
["Truesteel Breastplate"] = {
171704,
},
["Truesteel Armguards"] = {
171705,
},
["Truesteel Boots"] = {
171706,
},
["Truesteel Waistguard"] = {
171707,
},
["Truesteel Essence"] = {
171708,
},
["Steelforged Essence"] = {
171710,
},
["Wand of Neutralization"] = {
171722,
},
["Wand of Mana Stealing"] = {
171723,
},
["Wand of Lightning Shield"] = {
171725,
},
["Nat's Hookshot Bait"] = {
171740,
},
["Stout Alemental"] = {
171758,
},
["Steamworks Sausage Grill"] = {
171760,
},
["Brewfest Banner"] = {
171761,
},
["Reading"] = {
172694,
303993,
343890,
353824,
354222,
356203,
356208,
356214,
356215,
356216,
356258,
356373,
356615,
359657,
359658,
359706,
366983,
383901,
383902,
383903,
383904,
383905,
383906,
383907,
383908,
383909,
383910,
383911,
450934,
450935,
450936,
450937,
450938,
450940,
450942,
450943,
450944,
450945,
450947,
470494,
1259300,
1259301,
1259302,
1259303,
1259305,
1259306,
1259307,
1259308,
1259309,
1259310,
1259313,
},
["Blixthraz Cannon"] = {
171772,
},
["Pineapple Lounge Cushion"] = {
171775,
},
["Fuzzy Green Lounge Cushion"] = {
171776,
},
["Zhevra Lounge Cushion"] = {
171779,
},
["Safari Lounge Cushion"] = {
171780,
},
["Crashin' Thrashin' Shredder Controller"] = {
171782,
},
["Positive"] = {
171804,
},
["Sapphire Riverbeast"] = {
171824,
},
["Mosshide Riverwallow"] = {
171825,
},
["Mudback Riverbeast"] = {
171826,
},
["Hellfire Infernal"] = {
171827,
},
["Solar Spirehawk"] = {
171828,
},
["Shadowmane Charger"] = {
171829,
},
["Swift Breezestrider"] = {
171830,
},
["Trained Silverpelt"] = {
171831,
},
["Breezestrider Stallion"] = {
171832,
},
["Pale Thorngrazer"] = {
171833,
},
["Vicious War Ram"] = {
171834,
},
["Vicious War Raptor"] = {
171835,
},
["Garn Steelmaw"] = {
171836,
},
["Warsong Direfang"] = {
171837,
},
["Armored Frostwolf"] = {
171838,
},
["Ironside Warwolf"] = {
171839,
},
["Coldflame Infernal"] = {
171840,
},
["Trained Snarler"] = {
171841,
},
["Swift Frostwolf"] = {
171842,
},
["Smoky Direwolf"] = {
171843,
},
["Dustmane Direwolf"] = {
171844,
},
["Warlord's Deathwheel"] = {
171845,
},
["Champion's Treadblade"] = {
171846,
},
["Cindermane Charger"] = {
171847,
},
["Challenger's War Yeti"] = {
171848,
},
["Sunhide Gronnling"] = {
171849,
},
["Llothien Prowler"] = {
171850,
},
["Garn Nighthowl"] = {
171851,
},
["The Sun"] = {
171891,
},
["Cursed Birman"] = {
171912,
},
["Widget the Departed"] = {
171915,
},
["\"Yipp-Saron\" Costume"] = {
171930,
},
["Learn Blueprints"] = {
171936,
},
["Finalize Buildings"] = {
171942,
},
["Exquisite Lich King Costume"] = {
171958,
},
["Slime Costume"] = {
172004,
},
["Ghoul Costume"] = {
172006,
},
["Abomination Costume"] = {
172009,
},
["Geist Costume"] = {
172017,
},
["Stingtail Venom"] = {
172023,
},
["Spider Costume"] = {
172022,
},
["Blooming Rose"] = {
172027,
},
["Purple Phantom"] = {
172047,
},
["Santo's Sun"] = {
172049,
},
["Night Demon"] = {
172052,
},
["Snowy Owl"] = {
172053,
},
["Boomstick Boom"] = {
172074,
},
["Peon's Mining Pick"] = {
172100,
},
["Activate Ziri'ak"] = {
172102,
},
["Gorepetal's Gentle Grasp"] = {
172107,
},
["Void Shards"] = {
176875,
},
["Eye of Anzu"] = {
172318,
172665,
},
["Furious Winds"] = {
184920,
},
["Blackwater Anti-Venom"] = {
172368,
172541,
},
["Fire Ammonite Oil"] = {
172376,
172542,
},
["Handbook: Vanish"] = {
172399,
},
["Void Infused"] = {
220335,
},
["Pitch Tent"] = {
172413,
172501,
172502,
172503,
172504,
172505,
172507,
172508,
172509,
172510,
172511,
172512,
172513,
172514,
172515,
172516,
172517,
172518,
172519,
172520,
172521,
172522,
172523,
},
["Frost Wyrm Egg"] = {
172445,
},
["Ancient Nest Guardian"] = {
172632,
},
["Scroll of Replenishment"] = {
172548,
},
["Subversive Infestation"] = {
172609,
},
["Wand of Death"] = {
172641,
},
["Draenor Archaeologist's Lodestone"] = {
172644,
},
["Draenor Archaeologist's Map"] = {
172645,
},
["Serrated Edge"] = {
344311,
},
["Frostfire Reflector"] = {
172693,
},
["Land Shark"] = {
172695,
},
["Pepe"] = {
181943,
242014,
},
["Ignite Bonfire"] = {
172809,
},
["Relic of Rukhmar"] = {
172929,
},
["Lanticore Spawnling"] = {
172998,
},
["Bees! BEES! BEEEEEEEEEEES!"] = {
173102,
},
["Frost Storm"] = {
173120,
363535,
364544,
},
["AUGH"] = {
173125,
},
["Rumbling Tremors"] = {
278709,
},
["Kill Credit to Player Only"] = {
345526,
},
["Shieldtronic Shield"] = {
173260,
173309,
},
["Zap!"] = {
456414,
},
["Mecha-Blast Rocket"] = {
173266,
173308,
},
["Hemet's Heartseeker"] = {
173287,
173289,
},
["Mark of Bleeding Hollow"] = {
173323,
},
["Truesteel Reshaper"] = {
173353,
173355,
},
["Ice Bomb"] = {
173357,
214584,
},
["Scary Ogre"] = {
173359,
},
["Pet Toy - Fetch Ball - Throw Ball (Murloc Plush)"] = {
173397,
},
["Small Football"] = {
173416,
},
["Watch Commander Branson's Lapel"] = {
173520,
},
["Zangar Spore"] = {
173532,
},
["Crimson Spore"] = {
173542,
},
["Umbrafen Spore"] = {
173543,
},
["Seaborne Spore"] = {
173544,
},
["Brilliant Spore"] = {
173547,
},
["Lasso"] = {
173686,
174070,
1218551,
},
["Fearsome Battle Standard"] = {
173703,
175087,
},
["Illusion: Agility"] = {
173716,
},
["Illusion: Battlemaster"] = {
173717,
},
["Illusion: Berserking"] = {
173718,
},
["Illusion: Greater Spellpower"] = {
173719,
},
["Illusion: Crusader"] = {
173720,
},
["Illusion: Elemental Force"] = {
173721,
},
["Illusion: Executioner"] = {
173722,
217253,
},
["Illusion: Fiery Weapon"] = {
173723,
},
["Illusion: Hidden"] = {
173724,
},
["Illusion: Landslide"] = {
173725,
},
["Illusion: Lifestealing"] = {
173726,
},
["Illusion: Mongoose"] = {
173727,
217255,
},
["Illusion: Poisoned"] = {
173728,
217768,
},
["Illusion: Power Torrent"] = {
173729,
217263,
},
["Illusion: Spellsurge"] = {
173730,
},
["Illusion: Striking"] = {
173731,
},
["Illusion: Unholy"] = {
173732,
},
["Activate"] = {
352830,
},
["Aluneth Scroll Text 01"] = {
173767,
},
["Aluneth Scroll Text 02"] = {
173774,
},
["Aluneth Scroll Text 03"] = {
173775,
},
["Aluneth Scroll Text 04"] = {
173776,
},
["Aluneth Scroll Text 05"] = {
173777,
},
["Poison Cask"] = {
173793,
},
["ROLKOR SMASH"] = {
173835,
},
["Book of Garrison Blueprints"] = {
173838,
},
["Burning Blade"] = {
189363,
},
["Petrify Critter"] = {
173893,
},
["Spirit of Bashiok"] = {
173895,
},
["Ogre Brewing Kit"] = {
173910,
},
["Smashalupagus"] = {
173914,
},
["Iron Horde Pirate Costume"] = {
173956,
},
["Call of the Wolfmother"] = {
173982,
},
["Void Shard"] = {
174014,
},
["Pale Vision Potion"] = {
174018,
},
["Echoing Betrayal"] = {
174021,
},
["Raven Mother Offering"] = {
174031,
},
["Summon Snarler-In-Training"] = {
174216,
},
["Summon Icehoof-In-Training"] = {
174218,
},
["Summon Meadowstomper-In-Training"] = {
174219,
},
["Summon Riverwallow-In-Training"] = {
174220,
},
["Summon Rocktusk-In-Training"] = {
174221,
},
["Summon Silverpelt-In-Training"] = {
174222,
},
["Retrain Follower"] = {
174254,
},
["Deadshot"] = {
272935,
},
["Combine Arcane Crystal Module"] = {
174418,
},
["Worm Supreme"] = {
174471,
},
["Combine Auction Control Module"] = {
174513,
},
["Meld Universal Language Module"] = {
174515,
},
["Meld Super Cooling Module"] = {
174521,
},
["Meld Cyclical Power Module"] = {
174522,
},
["Awesome!"] = {
174524,
},
["Griefer"] = {
174528,
},
["Fish Roe"] = {
174551,
},
["Rouse Trader"] = {
174569,
},
["Nesingwary's Lost Horn"] = {
174650,
},
["Scroll of Invoke Yu'lon, the Jade Serpent"] = {
174662,
},
["Legion Chili"] = {
174707,
},
["Signal Horn"] = {
174760,
},
["Learn to Dance"] = {
174828,
},
["Hearthstone Pro"] = {
174829,
},
["Thank you!"] = {
174841,
},
["Raw Savage Piranha"] = {
174862,
},
["Power Up!"] = {
174914,
},
["Illusion: Blood Draining"] = {
174979,
217262,
},
["Test Flask"] = {
175021,
},
["Reclaiming"] = {
303591,
},
["Bop"] = {
446024,
},
["Illusion: Jade Spirit"] = {
175070,
217266,
},
["Illusion: Frostbrand"] = {
175071,
217448,
},
["Illusion: Flametongue"] = {
175072,
217447,
},
["Illusion: Windfury"] = {
175074,
217450,
},
["Illusion: Earthliving"] = {
175076,
217446,
},
["Illusion: Rockbiter"] = {
175078,
217449,
},
["Illusion: Mending"] = {
175085,
217264,
},
["Illusion: River's Song"] = {
175086,
},
["Illusion: Flames of Ragnaros"] = {
217451,
},
["Savage Feast"] = {
175215,
},
["Nat's Allure"] = {
175369,
},
["Stout Augmentation"] = {
175439,
},
["Hyper Augmentation"] = {
175456,
},
["Focus Augmentation"] = {
175457,
},
["Autographed Hearthstone Card"] = {
175513,
},
["Ascend to Bladespire"] = {
175604,
},
["Ascend to Karabor"] = {
175608,
},
["Valor of the Council"] = {
175623,
},
["Claw of the Outcasts"] = {
175630,
},
["Mocking Skull"] = {
175632,
},
["Inspiring Battle Standard"] = {
175637,
176300,
},
["Emerald Drake"] = {
175700,
},
["Item - 6.0 Reputation - Frostwolf Orcs - Honored - Trinket Proc Summon Guardian"] = {
175724,
},
["Item - 6.0 Reputation - Council of Exarchs - Honored - Trinket Proc Summon Guardian"] = {
175732,
},
["Item - 6.0 Reputation - Outcast Arakkoa - Honored - Trinket Proc Summon Guardian"] = {
175734,
},
["Item - 6.0 Reputation - Steamwheedle Preservation Society - Honored - Trinket Proc Summon Guardian"] = {
175736,
},
["Item - 6.0 Reputation - Laughing Skull Orcs - Honored - Trinket Proc Summon Guardian"] = {
175738,
},
["Item - 6.0 Reputation - Sha'tari Defense - Honored - Trinket Proc Summon Guardian"] = {
175740,
},
["Mr. Pinchy's Wild Ride"] = {
175754,
},
["Ticking Sound"] = {
175759,
},
["Arakkoa Idol"] = {
175761,
},
["Draenor Cartographer's Notes"] = {
175764,
},
["6.0 Pet Battles - Pet Supplies (Bulging)"] = {
175767,
},
["Wings of the Outcasts"] = {
175771,
},
["Colossal Slam"] = {
225132,
},
["Draenic Swiftness Potion"] = {
175790,
},
["Draenic Living Action Potion"] = {
175817,
},
["Pure Rage"] = {
175821,
},
["Draenic Water Walking"] = {
175841,
},
["Bloodthief"] = {
175877,
},
["Secrets of Draenor Alchemy"] = {
175880,
},
["Acquire Treasure Map: Frostfire"] = {
175887,
},
["Acquire Treasure Map: Shadowmoon Valley"] = {
175894,
},
["Acquire Treasure Map: Gorgrond"] = {
175895,
},
["Acquire Treasure Map: Talador"] = {
175896,
},
["Acquire Treasure Map: Spires of Arak"] = {
175897,
},
["Acquire Treasure Map: Nagrand"] = {
175898,
},
["Captain's Whistle"] = {
175914,
},
["Venomous Fangs"] = {
274590,
},
["Book of Rebirth"] = {
176021,
},
["Invisible"] = {
250873,
307195,
},
["Miner's Coffee"] = {
176049,
},
["Grob's Fancy Brew"] = {
176057,
},
["Secrets of Draenor Tailoring"] = {
176058,
},
["Unleashed Mania"] = {
176059,
},
["Preserved Mining Pick"] = {
176061,
},
["Sinister Spores"] = {
176064,
},
["Secrets of Draenor Jewelcrafting"] = {
176087,
},
["Secrets of Draenor Leatherworking"] = {
176089,
},
["Secrets of Draenor Blacksmithing"] = {
176090,
},
["Brawler's Draenic Agility Potion"] = {
176107,
},
["Brawler's Draenic Intellect Potion"] = {
176108,
},
["Brawler's Draenic Strength Potion"] = {
176109,
},
["Brawler's Healing Tonic"] = {
176114,
230038,
},
["Everbloom Peachick"] = {
176137,
},
["Sentinel's Companion"] = {
176140,
},
["Whispers of Insanity"] = {
176151,
},
["Summon Voidcaller"] = {
176166,
},
["Voidcaller Despawn Aura"] = {
176168,
},
["Gamon's Heroic Spirit"] = {
176179,
},
["Duplicate Millhouse"] = {
176180,
},
["Mystery Keg"] = {
176212,
},
["Aviana's Feather"] = {
176282,
},
["Lilian's Warning Sign"] = {
176310,
},
["Has Foggy Noggin Elixir"] = {
176372,
},
["Drink Foggy Noggin Brew"] = {
176378,
},
["[DND]Upgrade Ring"] = {
176394,
176906,
177059,
177068,
177072,
177073,
178030,
178031,
178032,
178033,
178034,
178035,
178036,
178037,
178038,
},
["Moroes' Famous Polish"] = {
176438,
},
["Throw Apple"] = {
176457,
},
["Kyb's Foolish Perseverance"] = {
176460,
},
["Combine"] = {
176482,
176483,
176484,
176485,
176486,
176487,
176488,
176489,
176490,
176491,
176934,
1276358,
},
["From the Shadows"] = {
184918,
},
["Crushing Assault"] = {
278751,
},
["Touch of the Naaru"] = {
176594,
},
["Firefury Totem"] = {
176595,
},
["Happy Fun Skull"] = {
176665,
},
["Tickle Totem"] = {
176669,
},
["Soul Inhale"] = {
176681,
},
["Summon Shattrath Defense Crystal"] = {
176706,
},
["Black Whirlwind"] = {
176750,
},
["Goren \"Log\" Roller"] = {
176759,
},
["Iron Star Roller"] = {
176762,
},
["Risky Recall"] = {
176766,
},
["Soulsaver"] = {
176785,
},
["Turnbuckle Terror"] = {
176873,
},
["Vision of the Cyclops"] = {
176876,
},
["Lub-Dub"] = {
176878,
},
["Caustic Healing"] = {
176879,
},
["Turbulent Emblem"] = {
176881,
},
["Turbulent Focusing Crystal"] = {
176882,
},
["Turbulent Vial of Toxin"] = {
176883,
},
["Turbulent Relic of Mendacity"] = {
176884,
},
["Turbulent Seal of Defiance"] = {
176885,
},
["Angry Brewfest Letter"] = {
176887,
},
["Hearthstone Board"] = {
176888,
},
["Golden Hearthstone Card: Lord Jaraxxus"] = {
176889,
},
["Winning Hand"] = {
176890,
},
["Summon Spike"] = {
176893,
},
["Farondis' Journal"] = {
176894,
},
["Warlord's Flag of Victory"] = {
176897,
},
["Gnomebulation"] = {
176898,
},
["Gladiator's Banner"] = {
176899,
176900,
},
["Item - Attacks Proc Mastery [Fizzlebang's Folly]"] = {
176904,
},
["Super Sticky Glitter Bomb"] = {
176905,
},
["Item - Attacks Proc Strength [Bajheric Bangle]"] = {
176913,
},
["Item - Attacks Proc Haste [Everblooming Thorny Hibiscus]"] = {
176915,
},
["Item - Attacks Proc Agility [Pajeet-Nov's Perpetual Puzzle]"] = {
176918,
},
["Item - Attacks Proc Versatility [Bronzed Elekk Statue]"] = {
176930,
},
["Item - Attacks Proc Mastery [Formidable Fang]"] = {
176936,
},
["Item - Attacks Proc Haste [Formidable Relic of Blood]"] = {
176938,
},
["Item - Attacks Proc Mastery [Formidable Jar of Doom]"] = {
176940,
},
["Item - Attacks Proc Mastery [Formidable Orb of Putrescence]"] = {
176942,
},
["Item - Attacks Proc Haste [Formidable Censer of Faith]"] = {
176944,
},
["Delvar Ironfist"] = {
176948,
},
["Ranger Kaalya"] = {
176949,
},
["Rangari Chel"] = {
176950,
},
["Roona"] = {
176951,
},
["Arificer Romuul"] = {
176952,
},
["Vindicator Onaala"] = {
176953,
},
["Artificer Andren"] = {
176954,
},
["Shelly Hamby"] = {
176955,
},
["Qiana Moonshadow"] = {
176956,
},
["Daleera Moonfang"] = {
176957,
},
["Rulkan"] = {
176958,
},
["Fiona"] = {
176959,
},
["Admiral Taylor"] = {
176960,
},
["Defender Illona"] = {
176961,
},
["Meatball"] = {
176962,
},
["Dagg"] = {
176963,
},
["Nat Pagle"] = {
176964,
},
["Archmage Vargoth"] = {
176965,
},
["Phylarch the Evergreen"] = {
176966,
},
["Aknor Steelbringer"] = {
176967,
},
["Tormmok"] = {
176969,
},
["Blook"] = {
176970,
},
["Milhouse Manastorm"] = {
176971,
},
["Lantresor of the Blade"] = {
176972,
},
["Goldmane"] = {
176973,
},
["Abu'gar"] = {
176975,
},
["Item - Attacks Proc Versatility [Mote of the Mountain]"] = {
176976,
},
["Croman"] = {
176977,
},
["Item - Attacks Proc Critical Strike [Immaculate Living Mushroom]"] = {
176979,
},
["Item - Attacks Proc Haste [Heart of the Fury]"] = {
176981,
},
["Item - Attacks Proc Critical Strike [Stoneheart Idol]"] = {
176983,
},
["Kimzee Pinchwhistle"] = {
176985,
},
["Kurekk"] = {
176986,
},
["Item - Attacks Proc Haste [Blackheart Enforcer's Medallion]"] = {
176987,
},
["Talonpriest Ishaal"] = {
176988,
},
["Ziri'ak"] = {
176990,
},
["Leorajh"] = {
176991,
},
["Pleasure-Bot 8000"] = {
176992,
},
["Soulbinder Tuulani"] = {
176993,
},
["Ahm"] = {
176994,
},
["Leeroy Jenkins"] = {
176996,
},
["Choluna"] = {
176997,
},
["Thisalee Crow"] = {
176998,
},
["Alexi Barov"] = {
176999,
},
["Weldon Barov"] = {
177000,
},
["Penny Clobberbottom"] = {
177002,
},
["Glirin"] = {
177003,
},
["Bruto"] = {
177004,
},
["Pitfighter Vaandaam"] = {
177005,
},
["Spirit of Bony Xuk"] = {
177006,
},
["Rangari Erdanii"] = {
177007,
},
["Cleric Maluuf"] = {
177008,
},
["Karg Bloodfury"] = {
177009,
},
["Professor Felblast"] = {
177010,
},
["Dawnseeker Rukaryx"] = {
177011,
},
["Cacklebone"] = {
177012,
},
["Vindicator Heluun"] = {
177013,
},
["Dark Ranger Velonara"] = {
177014,
},
["Hulda Shadowblade"] = {
177015,
},
["Magister Krelas"] = {
177017,
},
["Magister Serena"] = {
177018,
},
["Vivianne"] = {
177019,
},
["Lokra"] = {
177020,
},
["Blademaster Na'Shra"] = {
177021,
},
["Gronnstalker Rokash"] = {
177022,
},
["Mulverick"] = {
177024,
},
["Ka'la"] = {
177025,
},
["Olin Umberhide"] = {
177027,
},
["Shadow Hunter Rala"] = {
177028,
},
["Kaz the Shrieker"] = {
177029,
},
["Benjamin Gibb"] = {
177030,
},
["Aeda Brightdawn"] = {
177031,
},
["Item - Attacks Proc Haste [Meaty Dragonspine Trophy]"] = {
177036,
},
["Item - Attacks Proc Mastery [Balanced Fate]"] = {
177039,
},
["Item - Attacks Proc Critical Strike [Tectus' Beating Heart]"] = {
177041,
},
["Secrets of Draenor Enchanting"] = {
177043,
},
["Item - Attacks Proc Mastery [Screaming Spirits]"] = {
177044,
},
["Secrets of Draenor Inscription"] = {
177045,
},
["Item - Attacks Proc Critical Strike [Howling Soul]"] = {
177047,
},
["Item - Attacks Proc Haste [Instability]"] = {
177052,
},
["Secrets of Draenor Engineering"] = {
177054,
},
["Item - Attacks Proc Versatility [Gazing Eye]"] = {
177055,
},
["Blast Furnace"] = {
188252,
},
["Item - Attacks Proc Mastery [Blast Furnace]"] = {
177057,
},
["Item - Attacks Proc Spirit [Squeak Squeak]"] = {
177062,
},
["Item - Attacks Proc Critical Strike [Elemental Shield]"] = {
177064,
},
["Detonating"] = {
189134,
},
["Savage Remedy"] = {
177154,
},
["Item - Attacks Proc Archmage's Incandescence"] = {
177163,
},
["Item - Attacks Proc Archmage's Greater Incandescence"] = {
177171,
},
["Sword Technique"] = {
177189,
},
["Morketh Bladehowl"] = {
177190,
},
["Miall"] = {
177191,
},
["Sha'tari Defender's Medallion"] = {
177192,
},
["Path of the Void"] = {
177206,
},
["Botani Camouflague"] = {
177207,
},
["Albino Chimaeraling"] = {
177212,
},
["Path of Flame"] = {
177214,
},
["Kaliri Hatchling"] = {
177215,
},
["Pygmy Cow"] = {
177216,
},
["Snapper"] = {
177217,
},
["Young Talbuk"] = {
177218,
},
["Littlehoof"] = {
177219,
},
["Mischievous Zephyr"] = {
177221,
},
["Playful Frostkin"] = {
177222,
},
["Slithershock Elver"] = {
177223,
},
["Laughing Stonekin"] = {
177224,
},
["Giggling Flame"] = {
177225,
},
["Thistlebrush Bud"] = {
177226,
},
["Sunfire Kaliri"] = {
177227,
},
["Deathsting Scorpid"] = {
177228,
},
["Sandshell Chitterer"] = {
177229,
},
["Tinder Pup"] = {
177230,
},
["False Knucklebump"] = {
177231,
},
["Argi"] = {
177232,
},
["Trunks"] = {
177233,
},
["Grommloc"] = {
177234,
},
["Craghoof Kid"] = {
177235,
},
["Kindleweb Spiderling"] = {
177236,
},
["Sparkleshell Sandcrawler"] = {
177237,
},
["Bone Serpent"] = {
177238,
},
["Inky"] = {
177239,
},
["Octopode Fry"] = {
177240,
},
["Poro"] = {
177241,
},
["Barnaby"] = {
177242,
},
["Captain Nibs"] = {
177243,
},
["Scuttle"] = {
177244,
},
["Overcharged Siege Engine"] = {
177246,
},
["Overcharged Demolisher"] = {
177247,
},
["Gut Punch"] = {
177248,
},
["Training Shoes"] = {
177250,
},
["Training Wheels"] = {
177257,
},
["Giant Ogre Head"] = {
177258,
},
["Horrible Acid"] = {
177260,
},
["Magical Misdirection"] = {
177261,
},
["Soulsever"] = {
177262,
},
["Soulweaving"] = {
177263,
},
["Arakkoa's Agility"] = {
177265,
},
["Improved Backstab"] = {
177266,
},
["Heroic Proclamation"] = {
177267,
},
["Trueshot"] = {
177269,
},
["Everbloom"] = {
177270,
},
["Limbcleaver"] = {
177271,
},
["Titanic Defense"] = {
177272,
},
["Fling Dagger"] = {
177273,
},
["Use Effigy"] = {
177301,
},
["Create Effigy"] = {
177302,
},
["Shadowberry Juice"] = {
177304,
},
["Void Lantern"] = {
177305,
},
["Anti-Critter Cannon"] = {
177309,
},
["True Iron Trigger"] = {
177363,
},
["Sudden Clarity"] = {
177594,
},
["\"Lucky\" Flip"] = {
177597,
},
["Kor'kron Warrior's Guise"] = {
177655,
},
["Flag of Victory"] = {
177739,
177759,
},
["Insignia of Vol'jin's Spear"] = {
177780,
},
["Insignia of Wrynn's Vanguard"] = {
177781,
},
["Opening Rusty Vault Door"] = {
177956,
},
["Accumulated Power"] = {
178122,
},
["Burst of Experience"] = {
178188,
223985,
227183,
227184,
227186,
227187,
227188,
227189,
227190,
227191,
227192,
227193,
227194,
227196,
227197,
227198,
227199,
227200,
233567,
241413,
286218,
287057,
1303631,
},
["Drums of Fury"] = {
178207,
178208,
},
["Chest of Iron"] = {
178209,
178217,
178225,
178227,
},
["Legs of Iron"] = {
178210,
178218,
178221,
178228,
},
["Gloves of Iron"] = {
178211,
178219,
178222,
178229,
},
["Helm of Iron"] = {
178212,
178216,
178224,
178226,
},
["Shoulders of Iron"] = {
178213,
178220,
178223,
178230,
},
["Steelforged Axe"] = {
178243,
},
["Steelforged Aegis"] = {
178245,
},
["Ensorcelled Tarot"] = {
178248,
},
["Spirit Shuffle"] = {
178251,
178252,
178253,
178254,
},
["Warsong Orc Costume"] = {
178305,
},
["Illusion: Glorious Tyranny"] = {
217454,
},
["Illusion: Primal Victory"] = {
217455,
},
["What Must Be Done: Collect Remains Item Pickup Kill Credit"] = {
178397,
},
["Lukewarm Yak Roast Broth"] = {
178398,
},
["Create Armor Enhancement"] = {
178444,
212000,
240860,
},
["Create Weapon Boost"] = {
178445,
},
["Nether Energy"] = {
224153,
},
["Upgrade Follower"] = {
178473,
},
["Fighter Chow"] = {
193399,
201514,
201541,
201561,
},
["Guide: Sharpshooting"] = {
178545,
},
["Enchanted Crystal of Freezing"] = {
178651,
},
["Enchanted Crystal of Replenishment"] = {
178653,
},
["Enduring Vial of Swiftness"] = {
178660,
},
["Soul Gem"] = {
178787,
},
["Summon Barrel of Bandanas"] = {
179001,
},
["Pile of Weapons"] = {
179071,
281937,
},
["Nar'thalas Academy Robes"] = {
179186,
},
["Nar'thalas Academy Hat"] = {
179187,
},
["Nar'thalas Academy Wand"] = {
179188,
},
["Nar'thalas Academy Book"] = {
179189,
},
["Pinchwhistle \"Nitro Fuel\""] = {
179198,
},
["Summon Chauffeur"] = {
179244,
179245,
},
["Credit"] = {
179340,
179708,
179722,
179723,
179726,
179728,
179729,
179730,
179736,
179754,
179757,
179759,
179789,
179931,
179932,
179933,
179940,
180027,
180095,
180096,
180097,
},
["Hailstorm"] = {
436565,
436571,
},
["Voidtalon of the Dark Star"] = {
179478,
},
["Sealing the Rift"] = {
179501,
},
["Ashes to Ashes"] = {
179546,
363677,
364370,
},
["Replace Unarmed Attack"] = {
189023,
},
["Grotesque"] = {
179811,
},
["Abyssius"] = {
179831,
},
["Fragment of Anger"] = {
179832,
},
["Fragment of Suffering"] = {
179833,
},
["Fragment of Desire"] = {
179834,
},
["Sister of Temptation"] = {
179835,
},
["Stinkrot"] = {
179836,
},
["Hyjal Wisp"] = {
179837,
},
["Sunblade Micro-Defender"] = {
179838,
},
["Chaos Pup"] = {
179839,
},
["Wretched Servant"] = {
179840,
},
["K'ute"] = {
179841,
},
["Cancel Backup Aura"] = {
179856,
},
["Gaze of the Darkmoon"] = {
179869,
},
["Twice-Cursed Arakkoa Feather"] = {
179872,
},
["Darkmoon Gazer"] = {
179873,
},
["Fling Rings"] = {
179880,
},
["Crashin' Thrashin' Tonk Controller"] = {
179892,
},
["Greatmother Geyah"] = {
179922,
},
["Kal'gor the Honorable"] = {
179923,
},
["Bruma Swiftstone"] = {
179925,
},
["Attraction Sign"] = {
179942,
},
["Fire-Eater's Vial"] = {
179950,
},
["Race MiniZep"] = {
179954,
},
["Checkered Flag"] = {
179969,
},
["Darkmoon Cannon"] = {
179971,
},
["Sun-Touched Feather of Rukhmar"] = {
180420,
},
["Rukhmar's Sacred Memory"] = {
180441,
},
["Resuscitating"] = {
426874,
},
["Mystic Runesaber"] = {
180545,
},
["Combat Stim"] = {
180550,
},
["Aggramar's Blessing"] = {
197102,
},
["Bodyguard Miniaturization Device"] = {
181642,
},
["Unlock \"Legends of Azeroth\""] = {
180698,
},
["Retrain Follower Ability"] = {
180702,
},
["Retrain Follower Trait"] = {
180703,
},
["Unlock \"The Burning Legion\""] = {
180706,
},
["Slick Ice"] = {
327508,
},
["Upgrade"] = {
180733,
180734,
180735,
180736,
246711,
247249,
247251,
293779,
293780,
361234,
361235,
404501,
404504,
},
["Lost Mission Orders"] = {
180744,
},
["Salty Squid Roll"] = {
180757,
},
["Pickled Eel"] = {
180758,
},
["Jumbo Sea Dog"] = {
180759,
},
["Whiptail Fillet"] = {
180760,
},
["Buttered Sturgeon"] = {
180761,
},
["Sleeper Sushi"] = {
180762,
},
["Garrison Scout Report"] = {
180833,
},
["Retrieving the Ashbringer"] = {
180850,
225110,
},
["Rush Order: Barn"] = {
180905,
},
["Rush Order: Lumber Mill"] = {
180906,
},
["Malinoth's Blood"] = {
180953,
},
["Increased Healing Received"] = {
180959,
},
["Increased Health"] = {
180960,
},
["Increased Healing Regeneration"] = {
180961,
},
["Increased Critical Strike Chance"] = {
180962,
},
["Increased Haste"] = {
180963,
},
["Increased Critical Strike Damage"] = {
180964,
},
["Increased Run Speed"] = {
180965,
},
["Reduced Physical Damage Taken"] = {
180966,
},
["Reduced CC"] = {
180967,
},
["Increased Periodic Damage"] = {
180968,
},
["Increased Pet Damage"] = {
180969,
},
["Increased Power"] = {
180970,
},
["Ultimate Battle-Training"] = {
181062,
},
["Draining"] = {
181068,
352909,
365614,
},
["Reshad's Volatile Concoction"] = {
181071,
},
["Heart of Oak"] = {
181072,
},
["Runed Greatstone"] = {
181083,
},
["Bloodied Iron Horde Banner"] = {
181084,
},
["Graves"] = {
181086,
},
["Legion Beacon"] = {
181088,
},
["Arcane Highmaul Relic"] = {
181095,
},
["Rush Order: Dwarven Bunker"] = {
181215,
},
["Rush Order: War Mill"] = {
181217,
},
["Rush Order: Garden Shipment"] = {
181219,
181220,
},
["Rush Order: Mine Shipment"] = {
181221,
181222,
},
["Rush Order: Alchemy Lab"] = {
181228,
181229,
181507,
},
["Rush Order: The Forge"] = {
181230,
181231,
181520,
},
["Rush Order: Enchanter's Study"] = {
181232,
181233,
181524,
},
["Rush Order: Engineering Works"] = {
181234,
181235,
181525,
},
["Rush Order: Scribe's Quarters"] = {
181236,
181237,
181519,
},
["Rush Order: Gem Boutique"] = {
181238,
181239,
181522,
},
["Rush Order: The Tannery"] = {
181240,
181241,
181518,
},
["Rush Order: Tailoring Emporium"] = {
181242,
181243,
181521,
},
["Rush Order: Gladiator's Sanctum"] = {
181244,
},
["Rush Order: Trading Post"] = {
181245,
181246,
},
["Rush Order: Gnomish Gearworks"] = {
181249,
},
["Rush Order: Goblin Workshop"] = {
181250,
},
["Mission Completion Orders"] = {
181253,
},
["Unlock \"Wrath of the Lich King\""] = {
181277,
},
["Unlock \"The Shattering\""] = {
181280,
},
["6.1 Pet Battles - Pet Supplies (Traveler's)"] = {
181405,
},
["Learn Ogre Buddy"] = {
181523,
},
["Learn Bird Watcher"] = {
181529,
},
["Learn Wildling"] = {
181530,
},
["Learn Bird Mechano Afficionado"] = {
181531,
},
["Unlock \"Heart of Pandaria\""] = {
181570,
},
["Unlock \"A Siege of Worlds\""] = {
181575,
},
["Unlock \"Stormwind\""] = {
181576,
},
["Unlock \"High Seas\""] = {
181577,
},
["Unlock \"Ironforge\""] = {
181578,
},
["Unlock \"Cold Mountain\""] = {
181579,
},
["Unlock \"Night Song\""] = {
181580,
},
["Unlock \"Gnomeregan\""] = {
181581,
},
["Unlock \"Tinkertown\""] = {
181583,
},
["Unlock \"Exodar\""] = {
181584,
},
["Unlock \"Curse of the Worgen\""] = {
181585,
},
["Unlock \"Orgrimmar\""] = {
181586,
},
["Unlock \"War March\""] = {
181587,
},
["Unlock \"Undercity\""] = {
181588,
},
["Unlock \"Thunder Bluff\""] = {
181589,
},
["Unlock \"Mulgore Plains\""] = {
181590,
},
["Unlock \"Zul'Gurub Voodoo\""] = {
181591,
},
["Unlock \"The Zandalari\""] = {
181592,
},
["Unlock \"Silvermoon\""] = {
181596,
},
["Unlock \"Rescue the Warchief\""] = {
181598,
},
["Unlock \"Way of the Monk\""] = {
181599,
},
["Unlock \"Song of Liu Lang\""] = {
181600,
},
["Unlock \"Angelic\""] = {
181601,
},
["Unlock \"Ghost\""] = {
181602,
},
["Unlock \"Mountains\""] = {
181603,
},
["Unlock \"Magic\""] = {
181604,
},
["Unlock \"The Black Temple\""] = {
181605,
},
["Unlock \"Invincible\""] = {
181607,
},
["Unlock \"Karazhan Opera House\""] = {
181609,
},
["Unlock \"The Argent Tournament\""] = {
181611,
},
["Summon Blood Spirit"] = {
181626,
},
["Tome of Sorcerous Elements"] = {
181638,
},
["Transmute: Savage Blood"] = {
181643,
},
["Tome of the Elemental Stones"] = {
181651,
},
["Exploration Mission"] = {
181652,
},
["Unlock \"Lament of the Highborne\""] = {
181654,
},
["Unlock \"Faerie Dragon\""] = {
181655,
},
["Unlock \"Totems of the Grizzlemaw\""] = {
181656,
},
["Unlock \"Mountains of Thunder\""] = {
181657,
},
["Unlock \"Darkmoon Carousel\""] = {
181658,
},
["Unlock \"Shalandis Isle\""] = {
181659,
},
["Kvaldir Disguise"] = {
193226,
},
["Savage Fortitude"] = {
181706,
},
["S.E.L.F.I.E. Camera"] = {
181765,
},
["Helira's Lantern"] = {
181790,
},
["S.E.L.F.I.E. Lens Upgrade Kit"] = {
181883,
},
["S.E.L.F.I.E. Camera MkII"] = {
181884,
},
["Spawn Portable Audiophone"] = {
182015,
},
["Elothir's Blessing"] = {
182111,
},
["Riddle of Truesteel"] = {
182116,
},
["Primal Welding"] = {
182120,
},
["Spiritual Leathercraft"] = {
182121,
},
["Primal Weaving"] = {
182123,
},
["The Spirit of War"] = {
182125,
},
["Primal Gemcutting"] = {
182127,
},
["Temporal Binding"] = {
182129,
},
["Fel Pup"] = {
184480,
},
["Bladebone Hook"] = {
182226,
},
["Unbreakable Will"] = {
335629,
},
["Deep Murloc"] = {
182284,
},
["Piccolo of the Flaming Fire"] = {
182346,
},
["Photo B.O.M.B."] = {
182512,
},
["Ravenbear Disguise"] = {
192999,
},
["Moonwell Water"] = {
182536,
},
["Call of Odyn"] = {
182568,
},
["Aspect of Ursol"] = {
182665,
},
["Aspect of Shakama"] = {
182723,
},
["Aspect of Elune"] = {
182724,
},
["_JKL Test Item In Spell Cast"] = {
182810,
},
["Felsteel Annihilator"] = {
182912,
},
["Leystone Armguards"] = {
182928,
182962,
182970,
},
["Leystone Waistguard"] = {
182929,
182963,
182971,
},
["Leystone Pauldrons"] = {
182930,
182964,
182972,
},
["Leystone Greaves"] = {
182931,
182965,
191931,
},
["Leystone Helm"] = {
182932,
182966,
191929,
},
["Leystone Gauntlets"] = {
182933,
182967,
191930,
},
["Leystone Boots"] = {
182934,
182968,
191928,
},
["Leystone Breastplate"] = {
182935,
182969,
182973,
},
["7.0 Vignette PH Fake Rares"] = {
182939,
},
["Demonsteel Armguards"] = {
182944,
182974,
182982,
},
["Demonsteel Waistguard"] = {
182945,
182975,
182983,
},
["Demonsteel Pauldrons"] = {
182946,
182976,
182984,
},
["Demonsteel Greaves"] = {
182947,
182977,
182985,
},
["Demonsteel Helm"] = {
182948,
182978,
182986,
},
["Demonsteel Gauntlets"] = {
182949,
182979,
182987,
},
["Demonsteel Boots"] = {
182950,
182980,
182988,
},
["Demonsteel Breastplate"] = {
182951,
182981,
182989,
},
["Treasures of Stormheim"] = {
182957,
},
["Treasures of Azsuna"] = {
182958,
},
["Leystone Hoofplates"] = {
182993,
182999,
},
["Corrupted Dreadwing"] = {
183117,
},
["Use Forge"] = {
183149,
},
["Leystone Armor Set"] = {
183359,
},
["Orb of Destruction"] = {
225133,
},
["Elemental Infusion"] = {
218295,
},
["Dispelling"] = {
265007,
},
["Luring the Direwing Alpha"] = {
183546,
},
["Runed Scroll"] = {
183614,
},
["Rage of Eredar"] = {
183617,
},
["Ward of Sargeras"] = {
183650,
},
["Imbue Fel Effects"] = {
183659,
},
["Throw Water"] = {
401112,
},
["Desecrated Shadowmoon Insignia"] = {
183775,
},
["Quench"] = {
1247244,
},
["Vicious War Mechanostrider"] = {
183889,
},
["Challenging the Blackfang!"] = {
183918,
183973,
183975,
},
["Malicious Censer"] = {
183927,
},
["Sudden Intuition"] = {
183929,
},
["Anzu's Cursed Plume"] = {
183932,
},
["Unending Hunger"] = {
183942,
242536,
},
["Sethe's Harsh Gaze"] = {
183951,
},
["Moonwater Vial"] = {
183959,
},
["Destroy Totem"] = {
211828,
},
["Prophecy of Fear"] = {
184066,
},
["Howling Madness"] = {
184249,
},
["Pit Lord Blood Spray"] = {
184257,
},
["Burning Mirror"] = {
184270,
},
["Soul Capacitor"] = {
184291,
},
["Demonsteel Bar"] = {
184442,
},
["Leystone Deposit"] = {
184454,
184456,
184457,
},
["Lost Netherpup"] = {
184481,
},
["Cinder Pup"] = {
184482,
},
["Leystone Seam"] = {
184484,
184485,
184486,
},
["Living Leystone"] = {
184488,
184489,
184490,
},
["Felslate Deposit"] = {
184492,
184493,
184494,
},
["Felslate Seam"] = {
184496,
184497,
184498,
},
["Living Felslate"] = {
184500,
184501,
184502,
},
["Infernal Brimstone"] = {
184504,
184505,
},
["Planting"] = {
430927,
},
["Coalesce Spirits"] = {
184618,
},
["Shadowfel Emission"] = {
184670,
},
["Vial of Fel Cleansing"] = {
184727,
},
["Fill Barrel"] = {
396616,
396698,
396699,
},
["Kilrogg's Dead Eye"] = {
184762,
},
["Tyrant's Decree"] = {
184767,
},
["Wildcat Celerity"] = {
184877,
},
["Stalwart Guardian"] = {
184878,
},
["Unholy Coil"] = {
184897,
},
["Frozen Obliteration"] = {
184898,
},
["Beastlord"] = {
184900,
},
["Longview"] = {
184901,
},
["Blackness"] = {
184902,
},
["Wild Arcanist"] = {
184903,
},
["Pyrosurge"] = {
184904,
},
["Shatterlance"] = {
184905,
},
["Eluding Movements"] = {
184906,
},
["Furious Sun"] = {
184908,
},
["Magnifying Light"] = {
184909,
},
["Savior's Boon"] = {
184910,
},
["Focus of Vengeance"] = {
184911,
},
["Naaru's Discipline"] = {
184912,
},
["Complete Healing"] = {
184914,
},
["Mental Fatigue"] = {
184915,
},
["Toxic Mutilator"] = {
184916,
},
["Eviscerating Blade"] = {
184917,
},
["Low Tide"] = {
184921,
},
["Epidemic"] = {
184922,
},
["Swarm of Gul'dan"] = {
184923,
},
["Flamelicked"] = {
184924,
},
["Tactical Surge"] = {
184925,
},
["Berserker's Fury"] = {
184926,
},
["Vicious War Kodo"] = {
185052,
},
["Nightmare Bell"] = {
185055,
},
["Lit Torch"] = {
185109,
1281488,
1281490,
1281518,
1299520,
1299521,
},
["Create Shoulder"] = {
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
469456,
},
["Crimson Vial"] = {
212198,
224557,
},
["Darkmoon Adventurer"] = {
185381,
},
["Inky Blackness"] = {
185394,
},
["Nitro-Electric Jolt"] = {
185443,
},
["Supremacy Draught"] = {
185464,
},
["Supremacy Tincture"] = {
185470,
},
["Flexibility Draught"] = {
185471,
},
["Flexibility Tincture"] = {
185472,
},
["Deflection Draught"] = {
185474,
},
["Deflection Tincture"] = {
185475,
},
["Deftness Tincture"] = {
185476,
},
["Deftness Draught"] = {
185477,
},
["Defense Draught"] = {
185478,
},
["Defense Tincture"] = {
185479,
},
["Divergence Draught"] = {
185480,
},
["Divergence Tincture"] = {
185481,
},
["Alacrity Draught"] = {
185482,
},
["Alacrity Tincture"] = {
185483,
},
["Precision Draught"] = {
185484,
},
["Precision Tincture"] = {
185485,
},
["Darkmoon Healing Tonic"] = {
185490,
},
["Gladiator's Healing Potion"] = {
185491,
},
["Day-Old Darkmoon Doughnut"] = {
185587,
},
["Ghostshell Crab"] = {
185591,
},
["Blorp"] = {
185601,
},
["Build Destroyer"] = {
185603,
189658,
},
["Bilge Pump"] = {
185606,
},
["Big Red Rocket"] = {
185696,
},
["Lemon Herb Filet"] = {
185703,
185704,
},
["Fancy Darkmoon Feast"] = {
185705,
185706,
},
["Sugar-Crusted Fish Feast"] = {
185708,
185709,
},
["Seafarer's Slidewhistle"] = {
185712,
},
["Treasures of Val'sharah"] = {
185719,
},
["Build Submarine"] = {
185842,
189660,
},
["Silkweave Bracers"] = {
185934,
185942,
},
["Silkweave Cinch"] = {
185935,
185943,
},
["Silkweave Epaulets"] = {
185936,
185944,
},
["Silkweave Pantaloons"] = {
185937,
208353,
},
["Silkweave Hood"] = {
185938,
208351,
},
["Silkweave Gloves"] = {
185939,
208350,
},
["Silkweave Slippers"] = {
185940,
208352,
},
["Silkweave Robe"] = {
185941,
185945,
},
["Imbued Silkweave Bracers"] = {
185946,
185954,
},
["Imbued Silkweave Cinch"] = {
185927,
185947,
185955,
},
["Imbued Silkweave Epaulets"] = {
185928,
185948,
185956,
},
["Imbued Silkweave Pantaloons"] = {
185929,
185949,
185957,
},
["Imbued Silkweave Hood"] = {
185930,
185950,
185958,
},
["Imbued Silkweave Gloves"] = {
185931,
185951,
185959,
},
["Imbued Silkweave Slippers"] = {
185932,
185952,
185960,
},
["Imbued Silkweave Robe"] = {
185933,
185953,
185961,
},
["Marking Target"] = {
186052,
300618,
416112,
},
["Silkweave Shade"] = {
186091,
},
["Silkweave Flourish"] = {
186094,
},
["Silkweave Cover"] = {
186097,
},
["Silkweave Drape"] = {
186100,
},
["Imbued Silkweave Shade"] = {
186106,
186107,
186108,
},
["Imbued Silkweave Flourish"] = {
186109,
186110,
186111,
},
["Imbued Silkweave Cover"] = {
186112,
186113,
186114,
},
["Imbued Silkweave Drape"] = {
186115,
186116,
186117,
},
["The Blades of the Fallen Prince"] = {
190435,
},
["Build Battleship"] = {
186222,
189659,
},
["Build Transport"] = {
186223,
},
["Build Carrier"] = {
186225,
},
["Grumpy"] = {
186299,
},
["Infernal Direwolf"] = {
186305,
},
["Arena Grand Master"] = {
186318,
},
["Champion's Fortitude"] = {
186323,
},
["Champion's Diligence"] = {
186325,
},
["Silkweave Satchel"] = {
186388,
},
["Silkweave Set"] = {
186514,
},
["Rickety Glider"] = {
186530,
},
["Burning Plague Cache"] = {
186745,
},
["Conversation"] = {
363492,
},
["Primal Gladiator's Felblood Gronnling"] = {
186828,
},
["Pry"] = {
186839,
339586,
},
["Refining Crystal"] = {
186840,
},
["Podling Disguise"] = {
186842,
},
["Mark Target"] = {
186851,
252103,
},
["Holy Might"] = {
186987,
},
["High Intensity Fog Lights"] = {
187001,
},
["Trained Shark Tank"] = {
187002,
},
["Tome of Secrets"] = {
187146,
},
["Jewel of Hellfire"] = {
187150,
},
["Spirit Shroud"] = {
187349,
},
["Signalling Cannons"] = {
187352,
},
["Mystic Image"] = {
187356,
},
["Glowing Sporebat"] = {
187376,
},
["Odyn's Horn - \"Defeat the Gatekeeper:Awaken the Gatekeeper\""] = {
187378,
},
["Dusty Sporewing"] = {
187383,
},
["Bloodthorn Hatchling"] = {
187384,
},
["Indestructible Bone"] = {
187399,
},
["Skull of the Mad Chief"] = {
187451,
},
["Mighty Burnished Essence"] = {
187489,
},
["Mighty Steelforged Essence"] = {
187490,
},
["Mighty Truesteel Essence"] = {
187491,
},
["Mighty Hexweave Essence"] = {
187492,
},
["Mighty Taladite Amplifier"] = {
187493,
},
["Mighty Weapon Crystal"] = {
187494,
},
["Mighty Ensorcelled Tarot"] = {
187495,
},
["Advanced Muzzlesprocket"] = {
187496,
},
["Bi-Directional Fizzle Reducer"] = {
187497,
},
["Savage Burnished Essence"] = {
187513,
},
["Savage Steelforged Essence"] = {
187514,
},
["Savage Truesteel Essence"] = {
187515,
},
["Savage Hexweave Essence"] = {
187516,
},
["Savage Taladite Amplifier"] = {
187517,
},
["Savage Weapon Crystal"] = {
187518,
},
["Savage Ensorcelled Tarot"] = {
187519,
},
["Taladite Firing Pin"] = {
187520,
},
["Infrablue-Blocker Lenses"] = {
187521,
},
["Discovery"] = {
319244,
319246,
319247,
},
["Corrupted Nest Guardian"] = {
187532,
},
["6.2 Pet Battles - Pet Supplies (Fel-Touched)"] = {
187534,
},
["Planting Explosives"] = {
187547,
},
["Periwinkle Calf"] = {
187555,
},
["Fel-Touched Battle-Training Stone"] = {
187567,
},
["Maalus"] = {
187605,
187615,
},
["Nithramus"] = {
187607,
187611,
},
["Thorasus"] = {
187608,
187614,
},
["Sanctus"] = {
187609,
187613,
},
["Etheralus"] = {
187610,
187612,
},
["Immaculate Critical Strike Taladite"] = {
187750,
},
["Immaculate Haste Taladite"] = {
187754,
},
["Immaculate Mastery Taladite"] = {
187755,
},
["Immaculate Stamina Taladite"] = {
187757,
},
["Bomb Collected Credit"] = {
187657,
},
["The Perfect Blossom"] = {
187676,
},
["Fel Petal"] = {
187681,
},
["Carve"] = {
272502,
},
["Brazier of Awakening"] = {
187748,
},
["Dazzling Bolt"] = {
187892,
},
["Dazzling Rod"] = {
187935,
},
["Ancient Healing Potion"] = {
188016,
188297,
188299,
188300,
},
["Ancient Mana Potion"] = {
188017,
188301,
188302,
188303,
},
["Ancient Rejuvenation Potion"] = {
188018,
188304,
188305,
188306,
},
["Draught of Raw Magic"] = {
188019,
188307,
188308,
188309,
},
["Sylvan Elixir"] = {
188020,
188310,
188311,
188312,
},
["Avalanche Elixir"] = {
188021,
188313,
188314,
188315,
},
["Skystep Potion"] = {
188024,
188319,
188320,
188321,
},
["Infernal Alchemist Stone"] = {
188026,
188322,
188323,
188324,
},
["Potion of Deadly Grace"] = {
188027,
188325,
188326,
188327,
},
["Potion of the Old War"] = {
188028,
188328,
188329,
188330,
},
["Unbending Potion"] = {
188029,
188331,
188332,
188333,
},
["Leytorrent Potion"] = {
188030,
188334,
188335,
188336,
},
["Flask of the Whispered Pact"] = {
188031,
188337,
188338,
188339,
},
["Flask of the Seventh Demon"] = {
188033,
188340,
188341,
188342,
},
["Flask of the Countless Armies"] = {
188034,
188343,
188344,
188345,
},
["Flask of Ten Thousand Scars"] = {
188035,
188346,
188347,
188348,
},
["Spirit Cauldron"] = {
188036,
188349,
188350,
188351,
},
["Left Shark"] = {
188084,
},
["Spirit Flask"] = {
188116,
},
["Build"] = {
190713,
191189,
191190,
191191,
},
["Personal Spotlight"] = {
188172,
},
["Clue 3"] = {
188193,
},
["Cave Mushroom Chair"] = {
188194,
},
["A Tiny Viking Helmet"] = {
188226,
},
["Ironbeard's Hat"] = {
188228,
},
["A Tiny Ninja Shroud"] = {
188230,
},
["Sword of Truth"] = {
188232,
},
["A Tiny Plated Helm"] = {
188239,
},
["A Tiny Pirate Hat"] = {
188241,
},
["Ammo Reserves"] = {
188250,
},
["Automated Sky Scanner"] = {
188251,
},
["Extra Quarters"] = {
188253,
},
["Felsmoke Launcher"] = {
188254,
},
["Food Storage Bay"] = {
188255,
},
["Ghostly Spyglass"] = {
188256,
},
["Gyroscopic Internal Stabilizer"] = {
188257,
},
["Ice Cutter"] = {
188258,
},
["Nitro Fuel Tanks"] = {
188259,
},
["Q-43 Noisemaker Mines"] = {
188260,
},
["Salty Crew"] = {
188261,
},
["Sonic Amplification Field"] = {
188262,
},
["True Iron Rudder"] = {
188263,
},
["Tuskarr Fishing Net"] = {
188264,
},
["Unsinkable"] = {
188265,
},
["Wreckage Recovery Module"] = {
188266,
},
["Skaggldrynk"] = {
188316,
188317,
188318,
},
["Felflame Campfire"] = {
188401,
},
["Chest of Hellfire"] = {
188421,
},
["Gloves of Hellfire"] = {
188422,
},
["Helm of Hellfire"] = {
188423,
},
["Legs of Hellfire"] = {
188425,
},
["Shoulders of Hellfire"] = {
188426,
},
["Badge of Hellfire"] = {
188427,
},
["WoW's 11th Anniversary"] = {
188454,
},
["Bug Sprayer"] = {
188466,
},
["Rancid Maw"] = {
215404,
},
["Toughness"] = {
194286,
},
["Eternal Hunger"] = {
208985,
},
["Bat Musk"] = {
188696,
},
["Deathly Shadows"] = {
340092,
},
["Summoning Imp"] = {
188728,
},
["Treasures of Highmountain"] = {
188741,
},
["Distilled Essence of Zanzil"] = {
188756,
},
["Candle Taker"] = {
188769,
},
["Wild Transmutation"] = {
188800,
188801,
188802,
},
["Treasurefinding"] = {
188843,
},
["Empowering Item"] = {
188845,
},
["Felmouth Frenzy Bait"] = {
188904,
},
["Secret of the Ooze"] = {
189016,
},
["Wild Gladiator's Felblood Gronnling"] = {
189043,
},
["Warmongering Gladiator's Felblood Gronnling"] = {
189044,
},
["Crystalline Swords"] = {
214838,
},
["Trade Agreement: Arakkoa Outcasts"] = {
189205,
},
["Havi's Horn"] = {
189244,
},
["Corrupted Primal Obelisk"] = {
189269,
},
["Shard of Cyrukh"] = {
189357,
},
["Coalfist Gronnling"] = {
189364,
},
["Medallion of the Legion"] = {
189389,
},
["Convert to Oil"] = {
189419,
},
["Summon Captain's Skiff"] = {
189439,
},
["The Twinblades of the Deceiver"] = {
189916,
},
["Skoller's Bag of Squirrel Treats"] = {
189561,
},
["Leyflame Burner"] = {
189624,
},
["Magic Acorn"] = {
189664,
},
["You Took Candle"] = {
189807,
},
["Teleport to Shipyard"] = {
189838,
},
["Memory of the Mother Tree"] = {
339064,
},
["Rush Order: Shipyard"] = {
189962,
},
["Illidari Felstalker"] = {
189998,
},
["Grove Warden"] = {
189999,
},
["Nibbles"] = {
190020,
},
["Summon Brightpaw"] = {
190035,
},
["Summon Murkidan"] = {
190036,
},
["Acquire Treasure Map: Tanaan Jungle"] = {
190180,
},
["Summon Rescued Hatchling"] = {
190288,
},
["Helbrim's Special"] = {
190337,
},
["Mass Mill Frostweed"] = {
190381,
},
["Mass Mill Fireweed"] = {
190382,
},
["Mass Mill Gorgrond Flytrap"] = {
190383,
},
["Mass Mill Starflower"] = {
190384,
},
["Mass Mill Nagrand Arrowbloom"] = {
190385,
},
["Mass Mill Talador Orchid"] = {
190386,
},
["Potion of Bubbling Pustules"] = {
190532,
},
["Pallas"] = {
190583,
},
["Dowser Goodwell"] = {
190584,
},
["Solar Priest Vayx"] = {
190585,
},
["Build Oil Rig"] = {
190606,
},
["Creating Bundle"] = {
190626,
},
["Dowser Bigspark"] = {
190631,
},
["Trailblazer"] = {
441348,
441355,
441357,
},
["Saberon Teachings: Trailblazer"] = {
190633,
},
["Vol'jin's Headhunters Standard"] = {
190634,
},
["Hand of the Prophet Standard"] = {
190639,
},
["Saberstalkers Standard"] = {
190640,
},
["Order of the Awakened Standard"] = {
190641,
},
["Ceremonial Karabor Guise"] = {
190653,
},
["Frostwolf Grunt's Battlegear"] = {
190655,
},
["Blazing Firehawk"] = {
190681,
},
["Savage Cub"] = {
190682,
},
["Bristling Hellboar"] = {
190690,
},
["Ashbringer Credit"] = {
190777,
},
["Fel Eggs and Ham"] = {
190788,
190829,
},
["Seek Prey"] = {
190809,
190810,
299843,
},
["Gnoll Costume"] = {
190826,
},
["Inflatable Thunderfury"] = {
190831,
},
["Exquisite VanCleef Costume"] = {
190837,
},
["Word of Critical Strike"] = {
190866,
190992,
191009,
},
["Word of Haste"] = {
190867,
190993,
191010,
},
["Word of Mastery"] = {
190868,
190994,
191011,
},
["Word of Versatility"] = {
190869,
190995,
191012,
211546,
},
["Binding of Critical Strike"] = {
190870,
190996,
191013,
},
["Binding of Haste"] = {
190871,
190997,
191014,
},
["Binding of Mastery"] = {
190872,
190998,
191015,
},
["Binding of Versatility"] = {
190873,
190999,
191016,
},
["Word of Strength"] = {
190874,
191000,
191017,
},
["Word of Agility"] = {
190875,
191001,
191018,
},
["Word of Intellect"] = {
190876,
191002,
191019,
},
["Binding of Strength"] = {
190877,
191003,
191020,
},
["Binding of Agility"] = {
190878,
191004,
191021,
},
["Binding of Intellect"] = {
190879,
191005,
191022,
},
["Mark of the Claw"] = {
190892,
191006,
191023,
},
["Mark of the Distant Army"] = {
190893,
191007,
191024,
},
["Mark of the Hidden Satyr"] = {
190894,
191008,
191025,
},
["Boon of the Scavenger"] = {
190954,
},
["Boon of the Gemfinder"] = {
190955,
},
["Boon of the Harvester"] = {
190956,
},
["Boon of the Butcher"] = {
190957,
},
["Mysterious Brew"] = {
190968,
},
["Deathtusk Felboar"] = {
190977,
},
["Legion Herbalism"] = {
190988,
},
["Legion Mining"] = {
190989,
},
["Legion Skinning"] = {
190990,
},
["Legion Surveying"] = {
190991,
},
["Enchanted Cauldron"] = {
191071,
191074,
},
["Enchanted Torch"] = {
191072,
191075,
},
["Enchanted Pen"] = {
191073,
191076,
},
["Leylight Brazier"] = {
191078,
223297,
},
["Savage Snowball"] = {
191135,
},
["Endothermic Blaster"] = {
191176,
},
["Exquisite Deathwing Costume"] = {
191194,
},
["Gargoyle Costume"] = {
191204,
},
["Nerubian Costume"] = {
191205,
},
["Wight Costume"] = {
191206,
},
["Fizzy Apple Cider"] = {
191212,
},
["Yellow Snowball"] = {
191214,
},
["Illusion: Winter's Grasp"] = {
217452,
},
["\"Merry Munchkin\""] = {
191219,
},
["Catching"] = {
317224,
},
["Activate Festive Fighters"] = {
191300,
},
["Activate Hallow's Glow"] = {
191301,
},
["Activate Ghastly Guests"] = {
191302,
},
["Activate Witch's Brew"] = {
191303,
},
["Activate Creepy Crawlers"] = {
191304,
},
["Light 'er Up Party Package"] = {
191305,
},
["Trees and Presents"] = {
191306,
},
["Sleigh and Snowfighters"] = {
191307,
},
["Guards and Criswold"] = {
191308,
},
["Mistletoe and Stockings"] = {
191309,
},
["Minion of Grumpus"] = {
191314,
},
["Royal Summons"] = {
191405,
191467,
},
["Deadliest Coil"] = {
334949,
},
["Ashmaw Cub"] = {
191425,
},
["Vantus Rune: Ursoc"] = {
191464,
192808,
192860,
192891,
},
["Dominion Deck"] = {
191563,
191654,
},
["Hellfire Deck"] = {
191611,
191655,
},
["Promises Deck"] = {
191623,
191656,
},
["Immortality Deck"] = {
191632,
191657,
},
["Soaring Skyterror"] = {
191633,
},
["Stormkeeper"] = {
214864,
},
["Draenor Pathfinder"] = {
191645,
},
["Darkmoon Card of the Legion"] = {
192859,
192890,
},
["Shuffle Aura"] = {
191661,
},
["Memorial Flower"] = {
191846,
},
["Ronos' Pick"] = {
191910,
},
["Candy Cane"] = {
191920,
},
["Darkstrikes"] = {
215658,
},
["Grumpling"] = {
191967,
},
["Returning Spirit"] = {
191993,
},
["Spear of Light"] = {
214203,
},
["Expel Light"] = {
214198,
},
["Eat Rations"] = {
192119,
},
["Sack of Spiders"] = {
192165,
},
["Sack of Spectral Spiders"] = {
192166,
},
["Releasing"] = {
254830,
},
["Coin of Many Faces"] = {
192225,
},
["Potion of Fel Protection"] = {
192233,
},
["Stalker's Mark"] = {
195696,
},
["Tag"] = {
192411,
},
["A Tiny Scarecrow Costume"] = {
192472,
},
["Rotten Flank"] = {
192475,
},
["Fixing"] = {
333725,
},
["Surging Waters"] = {
289885,
},
["Elune's Light"] = {
215648,
},
["Scroll of Forgotten Knowledge"] = {
192729,
192802,
},
["Convincing Critter Disguise"] = {
195427,
},
["Kingsbane"] = {
214320,
},
["Vantus Rune: Nythendra"] = {
192761,
192809,
192861,
192892,
},
["Vantus Rune: Il'gynoth, The Heart of Corruption"] = {
192762,
192810,
192862,
192893,
},
["Vantus Rune: Dragons of Nightmare"] = {
192763,
192811,
192863,
192894,
},
["Vantus Rune: Xavius"] = {
192764,
192812,
192864,
192895,
},
["Vantus Rune: Elerethe Renferal"] = {
192765,
192813,
192865,
192896,
},
["Vantus Rune: Cenarius"] = {
192766,
192814,
192866,
192897,
},
["Vantus Rune: Skorpyron"] = {
192767,
192815,
192867,
192898,
},
["Vantus Rune: Chronomatic Anomaly"] = {
192768,
192816,
192868,
192899,
},
["Vantus Rune: Trilliax"] = {
192769,
192817,
192869,
192900,
},
["Vantus Rune: Spellblade Aluriel"] = {
192770,
192818,
192870,
192901,
},
["Vantus Rune: Tichondrius"] = {
192771,
192819,
192871,
192902,
},
["Vantus Rune: High Botanist Tel'arn"] = {
192772,
192820,
192872,
192903,
},
["Vantus Rune: Krosus"] = {
192773,
192821,
192873,
192904,
},
["Vantus Rune: Star Augur Etraeus"] = {
192774,
192822,
192874,
192905,
},
["Vantus Rune: Grand Magistrix Elisande"] = {
192775,
192823,
192875,
192906,
},
["Vantus Rune: Gul'dan"] = {
192776,
192824,
192876,
192907,
},
["Steamy Romance Novel Kit"] = {
211981,
},
["Glyph of Ghostly Fade"] = {
192838,
},
["Grimoire of the Fel Imp"] = {
192839,
219425,
},
["Glyph of Sparkles"] = {
192840,
},
["Glyph of Blackout"] = {
192841,
},
["Glyph of the Sentinel"] = {
192842,
},
["Glyph of Crackling Crane Lightning"] = {
192843,
},
["Glyph of the Spectral Raptor"] = {
192844,
},
["Glyph of Stellar Flare"] = {
192845,
},
["Glyph of the Queen"] = {
192846,
},
["Glyph of Fel Touched Souls"] = {
192849,
},
["Glyph of Crackling Flames"] = {
192850,
},
["Glyph of Fallow Wings"] = {
192851,
},
["Glyph of Tattered Wings"] = {
192852,
},
["Prophecy Tarot"] = {
192855,
192856,
},
["10 Ancient Mana"] = {
192922,
},
["Sign the Contract"] = {
192924,
},
["Throw Frisbee"] = {
192968,
},
["Grove Defiler"] = {
193007,
},
["Dressing Wounds"] = {
193077,
},
["30 Ancient Mana"] = {
193080,
},
["70 Ancient Mana"] = {
193081,
},
["TBC Timewalking Marker"] = {
196969,
},
["WLK Timewalking Marker"] = {
196970,
},
["7.0 Item - Vignette - Stormheim - Wolf Pack Proc"] = {
193179,
},
["Credit - Shard Collected"] = {
193253,
},
["Son of Goredome"] = {
193279,
},
["Visage of the Vrykul"] = {
193287,
},
["7.0 Stormheim - Vignette Reward - Head Squid - BJI"] = {
193291,
},
["Throw Vykrul Toy Boat"] = {
193310,
},
["Call Vethir"] = {
193327,
},
["Helheim Spirit Memory"] = {
193333,
},
["Fenri's Bite"] = {
193339,
},
["Barnacle-Encrusted Gem"] = {
193345,
},
["Absorbing"] = {
280636,
290822,
291566,
},
["Crispin"] = {
193368,
},
["Emmigosa"] = {
193388,
},
["Player Tether"] = {
193407,
},
["Bleakwater Jelly"] = {
193434,
},
["Gaze of the Legion"] = {
193456,
},
["Eternal Call to the Void"] = {
336214,
},
["Fel Bombardment"] = {
337775,
},
["Stormborne Whelpling"] = {
193514,
},
["Fel Crystal Infusion"] = {
193547,
},
["Energized Manafiend"] = {
193572,
},
["Empowered Manafiend"] = {
193588,
},
["Empyreal Manafiend"] = {
193589,
},
["Basic Dimensional Rifting"] = {
193669,
},
["Whitewater Tsunami"] = {
193679,
},
["Skyhorn Nestling"] = {
193680,
},
["Summon Sand Piper"] = {
193687,
},
["Prestigious War Steed"] = {
193695,
},
["Retrieving the Doomhammer"] = {
193749,
},
["Teleport: Hall of the Guardian"] = {
193759,
},
["Plant Aethril"] = {
193795,
},
["Plant Dreamleaf"] = {
193797,
},
["Plant Foxflower"] = {
193798,
},
["Plant Fjarnskaggl"] = {
193799,
},
["Plant Starlight Rose"] = {
193800,
},
["Plant Felwort"] = {
193801,
},
["Spike-Toed Booterang"] = {
193832,
},
["Odd Feeling"] = {
193841,
},
["Broot"] = {
193943,
},
["Create Static Field Trap"] = {
193945,
},
["Kvaldir Bear Trap"] = {
193958,
},
["Potion of Cowardly Flight"] = {
194076,
},
["Unbroken Tooth"] = {
194170,
},
["Unbroken Claw"] = {
194171,
},
["Legion Butchery"] = {
194173,
},
["Legion Gutting"] = {
194203,
},
["Time-Lost Mirror"] = {
194812,
},
["Fel Piglet"] = {
194294,
},
["Plump Jelly"] = {
194330,
},
["Nursery Spider"] = {
194357,
},
["Infusing"] = {
329328,
329337,
},
["Nightwatch Swooper"] = {
194393,
},
["Saylanna's Infusion"] = {
194418,
},
["Eclipse Dragonhawk"] = {
194464,
},
["Mark of the Ashtongue"] = {
194481,
},
["Will of Northrend"] = {
194544,
},
["Commendation of the Kirin Tor"] = {
194553,
},
["Commendation of the Ebon Blade"] = {
194558,
},
["Commendation of the Argent Crusade"] = {
194559,
},
["Commendation of the Sons of Hodir"] = {
194561,
},
["Commendation of the Wyrmrest Accord"] = {
194562,
},
["Love Seat"] = {
194623,
},
["Commendation of the Consortium"] = {
194568,
},
["Commendation of The Sha'tar"] = {
194569,
},
["Commendation of Thrallmar"] = {
194570,
},
["Commendation of Honor Hold"] = {
194574,
},
["Commendation of the Cenarion Expedition"] = {
194575,
},
["Commendation of the Keepers of Time"] = {
194576,
},
["Commendation of Lower City"] = {
194578,
},
["Item - Hourglass of Eternity Summon"] = {
194579,
},
["Taint of the Sea"] = {
215670,
},
["Spear of Anguish"] = {
242605,
},
["Commendation of the Horde Expedition"] = {
194609,
},
["Commendation of the Alliance Vanguard"] = {
194613,
},
["Spirit Journey"] = {
256697,
},
["Warhide Bindings"] = {
194703,
194711,
},
["Warhide Belt"] = {
194704,
194716,
},
["Warhide Shoulderguard"] = {
194705,
194717,
},
["Warhide Pants"] = {
194706,
194712,
},
["Warhide Mask"] = {
194707,
194713,
},
["Warhide Gloves"] = {
194708,
194714,
},
["Warhide Footpads"] = {
194709,
194715,
},
["Warhide Jerkin"] = {
194710,
194718,
},
["Dreadleather Bindings"] = {
194719,
194727,
194787,
},
["Dreadleather Belt"] = {
194720,
194728,
194788,
},
["Dreadleather Shoulderguard"] = {
194721,
194729,
194789,
},
["Dreadleather Pants"] = {
194722,
194730,
194786,
},
["Dreadleather Mask"] = {
194723,
194731,
194784,
},
["Dreadleather Gloves"] = {
194724,
194732,
194790,
},
["Dreadleather Footpads"] = {
194725,
194733,
194785,
},
["Dreadleather Jerkin"] = {
194726,
194734,
194791,
},
["Battlebound Armbands"] = {
194743,
194751,
},
["Battlebound Girdle"] = {
194744,
194756,
},
["Battlebound Spaulders"] = {
194745,
194757,
},
["Battlebound Leggings"] = {
194746,
194752,
},
["Battlebound Warhelm"] = {
194739,
194747,
194753,
},
["Battlebound Grips"] = {
194748,
194754,
},
["Battlebound Treads"] = {
194741,
194749,
194755,
},
["Battlebound Hauberk"] = {
194750,
194758,
},
["Gravenscale Armbands"] = {
194759,
194767,
194796,
},
["Gravenscale Girdle"] = {
194760,
194768,
194797,
},
["Gravenscale Spaulders"] = {
194761,
194769,
194798,
},
["Gravenscale Leggings"] = {
194762,
194770,
194792,
},
["Gravenscale Warhelm"] = {
194763,
194771,
194794,
},
["Gravenscale Grips"] = {
194764,
194772,
194799,
},
["Gravenscale Treads"] = {
194765,
194773,
194793,
},
["Gravenscale Hauberk"] = {
194766,
194774,
194795,
},
["Flaming Hoop"] = {
194775,
213325,
},
["Leather Pet Bed"] = {
194776,
},
["Leather Pet Leash"] = {
194778,
213314,
},
["Leather Love Seat"] = {
194779,
},
["Elderhorn Riding Harness"] = {
194780,
},
["Grizzlesnout's Fang"] = {
194807,
},
["Gathering Storm"] = {
273409,
},
["Create Leatherworking Recipe"] = {
195093,
},
["Repairing Core"] = {
195130,
},
["Push Item - Hide of Icehowl"] = {
195157,
},
["Push Item - Hide of Occu'thar"] = {
195158,
},
["Push Item - Hide of Horridon"] = {
195159,
},
["Push Item - Hide of Fenryr"] = {
195160,
},
["Push Item - Scale of Drakol'nir"] = {
195161,
},
["Push Item - Scale of Netherspite"] = {
195162,
},
["Push Item - Scale of Sartharion"] = {
195163,
},
["Push Item - Scale of Garalon"] = {
195164,
},
["Push Item - Scale of Serpentrix"] = {
195165,
},
["Push Item - Enormous Hippogryph Scale"] = {
195166,
},
["Speak with Shipwrecked Captive"] = {
195183,
},
["Mother's Skinning Knife"] = {
195258,
},
["Archmage Modera's Summons"] = {
195264,
},
["Reinforced Armor"] = {
253084,
},
["Nightwell Energy"] = {
214571,
214577,
},
["Raging Fury"] = {
222266,
},
["Fetid Waveling"] = {
195368,
},
["Thistleleaf Adventurer"] = {
195369,
},
["Risen Saber Kitten"] = {
195370,
},
["Leylight Binder"] = {
195379,
},
["Tournament Favor"] = {
195386,
},
["Mercenary PvP Trinket"] = {
195405,
},
["Syxsehnz Rod Effects"] = {
195461,
},
["Deploy Trapped Chest"] = {
195470,
},
["Silver Gilnean Brooch"] = {
195498,
},
["Thistleleaf Disguise"] = {
195509,
},
["Mini Nightmare Totem"] = {
195545,
},
["Open Legion Portal"] = {
195604,
},
["Deploy Never Ending Treasure"] = {
195692,
},
["Vision of the Green Aspect"] = {
195708,
},
["Summon Worn Doll"] = {
195753,
},
["Summon Moonfeather Statue"] = {
195782,
},
["Waywatcher's Boon"] = {
195806,
},
["Jeweled Lockpick"] = {
195809,
},
["Deadly Deep Amber"] = {
195848,
},
["Quick Azsunite"] = {
195849,
},
["Masterful Queen's Opal"] = {
195851,
},
["Deadly Eye of Prophecy"] = {
195852,
},
["Quick Dawnlight"] = {
195853,
},
["Masterful Shadowruby"] = {
195855,
},
["Deep Amber Loop"] = {
195856,
195902,
195923,
},
["Skystone Loop"] = {
195857,
195903,
195924,
},
["Azsunite Loop"] = {
195858,
195904,
195925,
},
["Deep Amber Pendant"] = {
195859,
195905,
195926,
},
["Skystone Pendant"] = {
195860,
195906,
195927,
},
["Azsunite Pendant"] = {
195861,
195907,
195928,
},
["Prophetic Band"] = {
195862,
195908,
195929,
},
["Maelstrom Band"] = {
195863,
195909,
195930,
},
["Dawnlight Band"] = {
195864,
195910,
195931,
},
["Sorcerous Shadowruby Pendant"] = {
195865,
195911,
195932,
},
["Blessed Dawnlight Medallion"] = {
195866,
195912,
195933,
},
["Twisted Pandemonite Choker"] = {
195867,
195913,
195934,
},
["Subtle Shadowruby Pendant"] = {
195868,
195914,
195935,
},
["Tranquil Necklace of Prophecy"] = {
195869,
195915,
195936,
},
["Vindictive Pandemonite Choker"] = {
195870,
195916,
195937,
},
["Sylvan Maelstrom Amulet"] = {
195871,
195917,
195938,
},
["Intrepid Necklace of Prophecy"] = {
195872,
195918,
195939,
},
["Ancient Maelstrom Amulet"] = {
195873,
195919,
195940,
},
["Righteous Dawnlight Medallion"] = {
195874,
195920,
195941,
},
["Raging Furystone Gorget"] = {
195875,
195921,
195942,
},
["Grim Furystone Gorget"] = {
195876,
195922,
195943,
},
["Saber's Eye"] = {
195877,
},
["Saber's Eye of Strength"] = {
195878,
},
["Saber's Eye of Agility"] = {
195879,
},
["Saber's Eye of Intellect"] = {
195880,
},
["JewelCraft"] = {
196067,
},
["Path of Elothir"] = {
195949,
},
["Pocket Friend"] = {
195991,
},
["Pocket Friended"] = {
195994,
},
["True Rogue"] = {
196000,
},
["Felo'melorn"] = {
196023,
},
["Purify Soul"] = {
323436,
},
["Assuming Control"] = {
196184,
},
["Unholy Vigor"] = {
428921,
},
["Roiling Storm"] = {
278719,
},
["Zanzil's Embrace"] = {
196342,
},
["Stonehide Leather Barding"] = {
196648,
208705,
},
["Divine Miracle"] = {
226277,
},
["Light in the Darkness"] = {
196415,
},
["Remove Tracking"] = {
196417,
},
["Sunstriding"] = {
196420,
},
["Eternal Sacrifice"] = {
196423,
},
["Remove Tomes"] = {
196431,
196433,
196435,
196436,
},
["Bladefist"] = {
196446,
},
["Silver Squire Horn"] = {
196454,
},
["Pierce Sashj'tar Bubble"] = {
196494,
},
["Starlight Beacon"] = {
196535,
},
["Volatile Magic"] = {
215857,
},
["Crystalline Eye of Undravius"] = {
196583,
},
["Dimensional Rift"] = {
214869,
},
["Strikethrough"] = {
315277,
315281,
315282,
},
["Purging Corruption"] = {
196669,
},
["Spirit of Eche'ro"] = {
196681,
},
["Divine Image"] = {
336400,
},
["Craft Skyhorn Kite"] = {
196757,
},
["Derelict Skyhorn Kite"] = {
196759,
},
["Rocfeather Skyhorn Kite"] = {
196768,
},
["Crystal Growth"] = {
196783,
},
["Imp Generator"] = {
196777,
},
["Place Carp"] = {
196792,
},
["Shattered Soul"] = {
218886,
},
["Majesty of the Elderhorn"] = {
196847,
},
["Demonstone Aura"] = {
196904,
},
["Critter Shot"] = {
196974,
},
["Launch Mardum Scenario"] = {
197118,
},
["Send Rune Game Event and Destroy"] = {
197136,
},
["Gutripper"] = {
266937,
},
["Crowbar"] = {
197257,
},
["Hati's Bond"] = {
197344,
},
["Thunder Special"] = {
197373,
},
["Honed Weaponry"] = {
197382,
},
["Finality"] = {
340089,
},
["Strength of Soul"] = {
309525,
},
["Doomsayer"] = {
205755,
},
["7.0 Artifacts - All Weapons - General Weapon Equipped Passive (CSA)"] = {
197886,
},
["Brutal Haymaker"] = {
214168,
},
["Necrotic Bolt"] = {
329041,
},
["Stance of the Mountain"] = {
214423,
},
["Grand Feast of Valhallas"] = {
198643,
},
["Poison Spear"] = {
205736,
},
["Blink-Trigger Headgun"] = {
198991,
199005,
},
["Tactical Headgun"] = {
198992,
199006,
},
["Bolt-Action Headgun"] = {
198993,
199007,
},
["Reinforced Headgun"] = {
198994,
199008,
},
["Semi-Automagic Cranial Cannon"] = {
198968,
198995,
199009,
},
["Sawed-Off Cranial Cannon"] = {
198969,
198996,
199010,
},
["Double-Barreled Cranial Cannon"] = {
198970,
198997,
199011,
},
["Ironsight Cranial Cannon"] = {
198971,
198998,
199012,
},
["Deployable Bullet Dispenser"] = {
198999,
199013,
200271,
},
["Gunpowder Charge"] = {
199000,
199014,
200285,
202039,
},
["Pump-Action Bandage Gun"] = {
199001,
199015,
200287,
},
["Gunpack"] = {
199002,
199016,
199059,
},
["Auto-Hammer"] = {
199003,
199017,
199109,
},
["Failure Detection Pylon"] = {
199004,
199018,
199115,
},
["Gunshoes"] = {
202844,
},
["Intra-Dalaran Wormhole Generator"] = {
198979,
},
["Blingtron's Circuit Design Tutorial"] = {
198980,
200015,
},
["Reaves Module: Wormhole Generator Mode"] = {
198983,
200149,
},
["Reaves Module: Repair Mode"] = {
198984,
200087,
},
["Reaves Module: Failure Detection Mode"] = {
198985,
200106,
},
["Reaves Module: Fireworks Display Mode"] = {
200144,
},
["Reaves Module: Snack Distribution Mode"] = {
200145,
},
["Reaves Module: Bling Mode"] = {
198989,
200146,
},
["Reaves Module: Piloted Combat Mode"] = {
200148,
},
["Toryl's Scepter"] = {
199200,
},
["Greater Moonstone"] = {
199296,
},
["Create Greater Legion Portal Stone"] = {
199300,
},
["Activate Greater Portal"] = {
222032,
},
["Summon Whirlwind"] = {
199307,
},
["Absorb Charge"] = {
199404,
},
["Treasures of Suramar"] = {
199416,
},
["Wrath of Consumption"] = {
337128,
},
["Al'burq"] = {
199502,
},
["Parley"] = {
471798,
},
["[DNT] Literally Jurassic Ping"] = {
199763,
},
["Retrieving the Weapons of Storm"] = {
199859,
},
["Retrieving the Claws of Ursoc"] = {
199963,
},
["Intra-Dalaran Wormhole"] = {
199978,
},
["Eye of Azzorok"] = {
200060,
},
["Summon Reaves"] = {
200061,
},
["Blood"] = {
1245001,
1245053,
1253221,
},
["Maw of the Damned"] = {
200152,
},
["First Arcanist's Token"] = {
200170,
},
["Feed on the Weak"] = {
214224,
},
["Thas'dorah"] = {
200279,
},
["Legion Healthstone"] = {
200452,
},
["Gut Hare"] = {
200454,
},
["Sonic Environment Enhancer"] = {
200466,
210563,
},
["Recalibrating"] = {
303521,
},
["Tyr's Deliverance"] = {
200652,
214855,
},
["Star Shower"] = {
327374,
},
["Commendation of the Avengers of Hyjal"] = {
200706,
},
["Commendation of the Dragonmaw Clan"] = {
200708,
},
["Commendation of the Guardians of Hyjal"] = {
200709,
},
["Commendation of the Ramkahen"] = {
200711,
},
["Commendation of The Earthen Ring"] = {
200712,
},
["Commendation of Therazane"] = {
200713,
},
["Commendation of the Wildhammer Clan"] = {
200714,
},
["Cata Timewalking Marker"] = {
200812,
},
["Twin Moonfire"] = {
200818,
},
["Rage of the Valarjar"] = {
200845,
},
["Rage of the Sleeper"] = {
214844,
},
["Overcharge Shield"] = {
200858,
},
["Bloodcraze"] = {
273420,
},
["Deathstone"] = {
324346,
324365,
},
["Extracting Samples"] = {
201044,
},
["Gurboggle's Gleaming Bauble"] = {
201072,
},
["Infinite Timereaver"] = {
201098,
},
["Follower: Ritssyn Flamescowl"] = {
201163,
},
["Follower: Lulubelle Fizzlebang"] = {
201166,
},
["Deathwing Simulator"] = {
201179,
},
["Sealed Letter"] = {
201253,
},
["Dignified"] = {
201314,
},
["Brutarg's Sword Tip"] = {
201348,
},
["Hearty Feast"] = {
201351,
201515,
201542,
201562,
},
["Lavish Suramar Feast"] = {
201352,
201516,
201543,
201563,
},
["Planting Seed"] = {
201353,
},
["Divine Judgment"] = {
201371,
},
["Demonbane"] = {
201404,
201407,
},
["Voidsight"] = {
201409,
},
["Salt and Pepper Shank"] = {
201413,
201524,
201544,
},
["Bulwark of Purity"] = {
201414,
},
["Inner Demons"] = {
337548,
},
["Deep-Fried Mossgill"] = {
201496,
201525,
201545,
},
["Pickled Stormray"] = {
201497,
201526,
201546,
},
["Faronaar Fizz"] = {
201498,
201527,
201547,
},
["Spiced Rib Roast"] = {
201499,
201528,
201548,
},
["Leybeque Ribs"] = {
201500,
201529,
201549,
},
["Suramar Surf and Turf"] = {
201501,
201530,
201550,
},
["Barracuda Mrglgagh"] = {
201502,
201531,
201551,
},
["Koi-Scented Stormray"] = {
201503,
201532,
201552,
},
["Drogbar-Style Salmon"] = {
201504,
201533,
201553,
},
["The Hungry Magister"] = {
201505,
201534,
201554,
},
["Azshari Salad"] = {
201506,
201535,
201555,
},
["Nightborne Delicacy Platter"] = {
201507,
201536,
201556,
},
["Seed-Battered Fish Plate"] = {
201508,
201537,
201557,
},
["Fishbrul Special"] = {
201511,
201538,
201558,
},
["Dried Mackerel Strips"] = {
201512,
201539,
201559,
},
["Bear Tartare"] = {
201513,
201540,
201560,
},
["Applying Leafwind's Salve"] = {
201583,
},
["Bacon"] = {
201676,
},
["Crispy Bacon"] = {
201683,
201684,
201685,
},
["Relearn Mining Quests"] = {
201696,
280519,
},
["Legion Archaeology"] = {
201709,
},
["Keys to the Academy"] = {
201712,
},
["Undersea Explorer Gear"] = {
201721,
},
["Tugboat Bobber"] = {
201741,
231338,
},
["Blade of the Black Empire"] = {
201780,
},
["Shortstalk Mushroom"] = {
201798,
},
["Giantcap Mushroom"] = {
201799,
},
["Stoneshroom"] = {
201800,
},
["Wormstalk Mushroom"] = {
201801,
},
["Floaty Fungus"] = {
201803,
},
["Skrog Toenail"] = {
201804,
},
["Aromatic Murloc Slime"] = {
201805,
},
["Pearlescent Conch"] = {
201806,
},
["Rusty Queenfish Brooch"] = {
201807,
},
["Rotten Fishbone"] = {
201808,
},
["The Cat's Meow"] = {
201809,
},
["Nightmare Nightcrawler"] = {
201810,
},
["Drowned Thistleleaf"] = {
201811,
},
["Funky Sea Snail"] = {
201812,
},
["Salmon Lure"] = {
201813,
},
["Swollen Murloc Egg"] = {
201814,
},
["Frost Worm"] = {
201815,
},
["Moosehorn Hook"] = {
201816,
},
["Silverscale Minnow"] = {
201817,
},
["Ancient Vrykul Ring"] = {
201818,
},
["Soggy Drakescale"] = {
201819,
},
["Enchanted Lure"] = {
201820,
},
["Slap Sleeping Murloc"] = {
201821,
},
["Demonic Detritus"] = {
201822,
},
["Axefish Lure"] = {
201823,
},
["Stunned, Angry Shark"] = {
201824,
},
["Decayed Whale Blubber"] = {
201825,
},
["Throw Back"] = {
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
["Bug Spray"] = {
201854,
},
["Call of the Deep"] = {
290183,
},
["Surface Tension"] = {
1303626,
},
["Fresh Mound of Flesh"] = {
201958,
},
["Flintlocke's Headgun Prototype"] = {
201963,
},
["Reactivation"] = {
201976,
},
["Fishing Skill"] = {
456078,
1258847,
1258989,
1269417,
1290196,
},
["The Dreadblades"] = {
232684,
},
["Fel Rip"] = {
202610,
},
["Ravenous Flyfishing"] = {
202131,
},
["Fearsome Metamorphosis"] = {
202135,
},
["Stellar Flare"] = {
212463,
},
["Mighty Ox Kick"] = {
361618,
397248,
397249,
397250,
},
["Eat Popcorn"] = {
202432,
},
["Retrieving Sheilun, Staff of the Mists"] = {
202435,
},
["Masquerade"] = {
202477,
},
["Telemancy Beacon"] = {
202489,
230914,
298713,
},
["Summon Nomi"] = {
202510,
},
["Treasure Map"] = {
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
["Charge Crystal"] = {
202594,
},
["Jailer's Cage"] = {
357363,
},
["Vampyr's Kiss"] = {
215206,
},
["Curse of the Dreadblades"] = {
214862,
},
["Prototype Pump-Action Bandage Gun - Cover"] = {
202686,
},
["Cursed Fortitude"] = {
202745,
},
["Banshee's Blight"] = {
202762,
357595,
359180,
},
["Ooker Dooker"] = {
202811,
},
["Velvety Cadavernet"] = {
202838,
},
["Stellagosa's Breath"] = {
202840,
},
["Nether Drake Impulse"] = {
202847,
},
["Prototype Gunshoes"] = {
202851,
},
["Desperation"] = {
202863,
},
["Summon Rageshard"] = {
202868,
},
["Ley Surge"] = {
202874,
},
["Stormbreaker's Bulwark"] = {
202889,
},
["Uriah's Blessing"] = {
202898,
},
["Navarrogg's Guidance"] = {
202904,
},
["Rivermane Purification"] = {
202909,
},
["Infested Ground"] = {
221803,
},
["Destroy Fragments"] = {
203051,
},
["Summon Wyrmtongue Collector"] = {
203101,
},
["Throw Vial"] = {
203104,
},
["Fury of the Eagle"] = {
214848,
},
["Heavy Drog"] = {
203441,
},
["Mammoth Milk"] = {
203443,
},
["Create Disguise"] = {
203449,
},
["Blue Drog"] = {
203451,
},
["Summon Drinking Buddy"] = {
203472,
},
["Key Collected"] = {
203475,
},
["DrogLite"] = {
203491,
},
["Jug of Drog"] = {
203501,
},
["Neltharion's Fury"] = {
214872,
},
["Black Icey Bling"] = {
203533,
},
["Heart of the Swarm"] = {
364152,
},
["Chaotic Energy"] = {
214829,
},
["Noble's Elementium Signet Bling"] = {
203657,
},
["Rocket Man"] = {
203711,
},
["Dispel Illusions"] = {
230392,
},
["Honorable Pennant"] = {
203808,
},
["Rabbit out of a Hat"] = {
239560,
},
["Eternal Black Diamond Ring"] = {
203820,
},
["Prestigious Pennant"] = {
203843,
},
["Elite Pennant"] = {
203844,
},
["Esteemed Pennant"] = {
203845,
},
["Prototype F"] = {
383668,
},
["Talonclaw Debuff Driver"] = {
203919,
},
["Blessed Hammer"] = {
362914,
397661,
397663,
397665,
},
["Baby Winston"] = {
204148,
},
["Prestigious War Wolf"] = {
204166,
},
["Summon Trap Rune"] = {
204192,
},
["Follower: Mog'dorg the Wizened"] = {
204547,
},
["Follower: The Great Akazamzarak"] = {
204570,
},
["Crackling Shards"] = {
217611,
},
["Ulthalesh"] = {
204819,
},
["Combine Pages"] = {
204888,
},
["Combine Chapters"] = {
204890,
},
["Doom Winds"] = {
214284,
335902,
},
["Unlocking Sashj'tar Cache"] = {
204992,
},
["Void Torrent"] = {
214860,
},
["Discovering"] = {
205253,
216767,
},
["Remove Control"] = {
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
["Archavon's Heavy Hand"] = {
205144,
},
["Mecha-Bond Imprint Matrix"] = {
205154,
209646,
},
["Watcher"] = {
382416,
},
["Wake of Ashes"] = {
209122,
214083,
},
["Strike of the Windlord"] = {
214854,
},
["Scale of the Earthwarden"] = {
208571,
},
["Summon Guardian - Luron"] = {
205381,
},
["Scythe of Elune"] = {
205387,
},
["Sheilun's Gift"] = {
214483,
},
["Warswords of Valor"] = {
205443,
},
["Relearn Skinning Quests"] = {
205500,
280520,
},
["Relearn Herbalism Quests"] = {
205501,
280517,
},
["Relearn Alchemy Quests"] = {
205502,
},
["Relearn Blacksmithing Quests"] = {
205503,
},
["Relearn Enchanting Quests"] = {
205504,
},
["Relearn Engineering Quests"] = {
205505,
},
["Relearn Inscription Quests"] = {
205507,
},
["Relearn Jewelcrafting Quests"] = {
205508,
},
["Relearn Leatherworking Quests"] = {
205509,
},
["Relearn Tailoring Quests"] = {
205510,
},
["Field Dressing"] = {
205522,
},
["Odyn's Fury"] = {
214871,
},
["Talonclaw"] = {
208602,
},
["Toravon's Whiteout Bindings"] = {
205658,
},
["Alythess's Pyrogenics"] = {
205678,
},
["Feretory of Souls"] = {
205702,
},
["Fiery Soul"] = {
337547,
},
["Recurrent Ritual"] = {
205721,
},
["\"Sir Pugsington\""] = {
205751,
},
["Power Cord of Lethtendris"] = {
205753,
},
["Hood of Eternal Disdain"] = {
205797,
},
["Ultra-Dense Energy Bar"] = {
205798,
},
["Rattlegore Bone Legplates"] = {
205816,
},
["Well Buffed"] = {
205929,
},
["Drowsey"] = {
427044,
},
["Disarming"] = {
278927,
},
["Call of the Wild"] = {
206332,
336742,
},
["Chain of Thrayn"] = {
206338,
},
["Tyr's Hand of Faith"] = {
206380,
},
["Zann'esu Journey"] = {
206397,
},
["The Warbreaker"] = {
206429,
},
["Phial of Anaesthetic Gas"] = {
206494,
},
["Darkening Soul"] = {
222207,
},
["Essence Sever"] = {
278501,
},
["Loot Corrupted G'Hanir"] = {
206859,
},
["Ullr's Featherweight Snowshoes"] = {
206889,
},
["Petrichor Lagniappe"] = {
206902,
},
["TEST - Color Grading Aura"] = {
206926,
},
["Void Eruption"] = {
1310208,
},
["The Dark Titan's Advice"] = {
207271,
},
["Belo'vir's Final Stand"] = {
207277,
},
["Roar of the Seven Lions"] = {
207280,
},
["Temporal Shift"] = {
225138,
},
["Spellstone of Kel'danath"] = {
207862,
},
["Soul Carver"] = {
214740,
},
["Xavaric's Magnum Opus"] = {
207428,
},
["Aggramar's Stride"] = {
207438,
1221407,
},
["Chatoyant Signet"] = {
207523,
},
["Darckli's Dragonfire Diadem"] = {
207547,
},
["An'juna's Trance"] = {
207555,
},
["Uther's Guard"] = {
207558,
},
["G'Hanir, the Mother Tree"] = {
207560,
},
["Increase Artifact Knowledge"] = {
207586,
236302,
},
["Ilterendi, Crown Jewel of Silvermoon"] = {
207587,
},
["Heathcliff's Immortality"] = {
207599,
},
["Ferren Marcus's Strength"] = {
207614,
},
["Gift of the Golden Val'kyr"] = {
207628,
},
["Whisper of the Nathrezim"] = {
207633,
},
["Cinidaria, the Symbiote"] = {
207692,
},
["Can of Worms Bobber"] = {
207695,
231291,
},
["Toy Cat Head Bobber"] = {
207696,
231319,
},
["Duck Bobber"] = {
207698,
231341,
},
["Murloc Bobber"] = {
207699,
231349,
},
["Oversized Bobber"] = {
207700,
},
["Mangaza's Madness"] = {
207701,
},
["Bloodstone"] = {
207757,
209984,
1218128,
},
["Increase Item Level"] = {
208142,
211996,
211997,
240855,
240857,
240858,
},
["The Twins' Painful Touch"] = {
207721,
},
["Key of Kalyndras"] = {
207745,
},
["Ayala's Stone Heart"] = {
207767,
},
["Fujieda's Fury"] = {
207775,
},
["Ceann-Ar Rage"] = {
207779,
},
["Ritual of Winds"] = {
207781,
},
["Flask of the Solemn Night"] = {
215224,
},
["Kakushan's Stormscale Gauntlets"] = {
207841,
},
["Burning Intensity"] = {
215813,
},
["Tearstone of Elune"] = {
207932,
},
["Edraith, Bonds of Aglaya"] = {
207943,
},
["Controlling"] = {
251385,
263791,
272689,
},
["Sacrolash's Dark Strike"] = {
207952,
337111,
},
["Shard of the Exodar"] = {
207970,
},
["Eye of the Twisting Nether"] = {
207994,
},
["Katsuo's Eclipse"] = {
208045,
},
["Sephuz's Secret"] = {
208051,
234867,
},
["Rhonin's Assaulting Armwraps"] = {
208080,
},
["Timeless Strategem"] = {
208091,
},
["Image of Kalec"] = {
208097,
},
["Koralon's Burning Touch"] = {
208099,
},
["Lady Vashj's Grasp"] = {
208146,
},
["Draugr, Girdle of the Everlasting King"] = {
208161,
},
["Weight of the Earth"] = {
208177,
},
["The Emerald Dreamcatcher"] = {
208190,
},
["Essence of Infusion"] = {
208191,
},
["Manipulated Fel Energy"] = {
208199,
},
["Intact Nazjatar Molting"] = {
208207,
},
["Ailuro Pouncers"] = {
208209,
},
["Norgannon's Foresight"] = {
236373,
1221409,
},
["Skysec's Hold"] = {
208219,
},
["Aman'Thul's Wisdom"] = {
208220,
},
["Dual Determination"] = {
208228,
},
["Essence of G'Hanir"] = {
214845,
},
["Promise of Elune, the Moon Goddess"] = {
208283,
},
["The Aldrachi Warblades"] = {
225107,
},
["The Wildshaper's Clutch"] = {
208319,
},
["Elize's Everlasting Encasement"] = {
208342,
},
["Will of Valeera"] = {
208402,
},
["Liadrin's Fury Unleashed"] = {
208408,
},
["Shadow Satyr's Walk"] = {
208436,
},
["Summon Boat"] = {
258829,
},
["Push Item - Hide of Dresaron"] = {
208677,
},
["Luffa Wrappings"] = {
208681,
},
["Gladiator's Medallion"] = {
277179,
336126,
},
["The Dreadlord's Deceit"] = {
208692,
},
["Al'Akir's Acrimony"] = {
208699,
},
["Service of Gorefiend"] = {
208706,
},
["Lesson of Razuvious"] = {
208713,
},
["Echoes of the Great Sundering"] = {
208722,
},
["Emalon 's Charged Core"] = {
208741,
},
["Nobundo's Redemption"] = {
208763,
},
["Elemental Rebalancers"] = {
208776,
},
["Koltira's Newfound Will"] = {
208782,
},
["Uvanimor, the Unbeautiful"] = {
208786,
},
["Enchanted Party Mask"] = {
208824,
},
["Streten's Insanity"] = {
208821,
},
["Mo'arg Bionic Stabilizers"] = {
208826,
},
["Anger of the Half-Giants"] = {
208827,
},
["Gai Plin's Imperial Brew"] = {
208837,
},
["Read"] = {
278436,
},
["Cenedril, Reflector of Hatred"] = {
208842,
},
["Sin'dorei Spite"] = {
208868,
},
["Fundamental Observation"] = {
208878,
},
["Gift of Veri'thas"] = {
208881,
},
["Cleanse Petrification"] = {
208883,
},
["The Shadow Hunter's Voodoo Mask"] = {
208884,
},
["Create Dust of Betrayal"] = {
208889,
},
["Denial of the Half-Giants"] = {
208892,
},
["Duskwalker Footpads"] = {
208895,
},
["Mannoroth's Bloodletting Manacles"] = {
208908,
},
["Sentinel's Sight"] = {
208912,
},
["Roots of Shaladrassil"] = {
233665,
},
["Loramus Thalipedes' Sacrifice"] = {
209002,
},
["Insignia of Ravenholdt"] = {
209041,
},
["Thal'kiel's Consumption"] = {
209046,
},
["Fast Time"] = {
361428,
},
["Eye of Tyr"] = {
209202,
214856,
},
["Shackles of Bryndaor"] = {
209228,
},
["Drinking Horn Cover"] = {
209256,
},
["Mystic Kilt of the Rune Master"] = {
209280,
},
["Cord of Infinity"] = {
209311,
281263,
},
["Purchase the Book Credit"] = {
209321,
},
["Delusions of Grandeur"] = {
209354,
},
["Oneth's Intuition"] = {
209405,
},
["Rivermane Remedy"] = {
209418,
},
["Greenskin's Waterlogged Wristcuffs"] = {
209420,
},
["Marquee Bindings of the Sun King"] = {
209450,
},
["Terrorspike"] = {
209496,
},
["Gleaming Iron Spike"] = {
209497,
},
["Consecrated Spike"] = {
209498,
},
["Flamespike"] = {
209499,
},
["\"The Felic\""] = {
209501,
},
["Shockinator"] = {
209502,
},
["Soul Fibril"] = {
209507,
},
["Immaculate Fibril"] = {
209509,
},
["Aqual Mark"] = {
209510,
},
["Straszan Mark"] = {
209511,
},
["Demonsteel Stirrups"] = {
209563,
209564,
},
["Warbreaker"] = {
214870,
},
["Queen's Opal Loop"] = {
209603,
209606,
209609,
},
["Queen's Opal Pendant"] = {
209604,
209607,
209610,
},
["Shadowruby Band"] = {
209605,
209608,
209611,
},
["Leystone Buoy"] = {
209645,
},
["Slicing Maelstrom"] = {
214980,
},
["Sharas'dal, Scepter of the Tides"] = {
209684,
},
["Fangs of the Devourer"] = {
209816,
},
["Cell Door Key"] = {
210097,
},
["Truthguard"] = {
210132,
},
["Vanish Glyph"] = {
210212,
},
["Mixing Pigment"] = {
210267,
},
["Locklimb Powder"] = {
210276,
},
["Glyph of the Feral Chameleon"] = {
225532,
},
["The Feral Chameleon"] = {
210334,
},
["Autumnal Bloom"] = {
210343,
},
["Follow Me, Sweet Wee Creature"] = {
210390,
},
["Ysera's Dream Draught"] = {
210427,
},
["Holy Paladin Temp Libram Passive"] = {
210510,
},
["Energize Guardian"] = {
210523,
},
["Praetorian's Tidecallers"] = {
210604,
},
["Focuser of Jonat, the Elder"] = {
210606,
},
["Songs of Battle"] = {
210608,
210653,
},
["Songs of Peace"] = {
210626,
210654,
},
["Songs of the Legion"] = {
210628,
210656,
},
["Muze's Unwavering Will"] = {
210632,
},
["Hunter's Call"] = {
210642,
},
["Northern Hawk Owl"] = {
210665,
},
["Ekowraith, Creator of Worlds"] = {
210667,
},
["Fledgling Warden Owl"] = {
210669,
},
["Extinguished Eye"] = {
210671,
},
["Hateful Eye"] = {
210672,
},
["Eye of Inquisition"] = {
210673,
},
["Dream Whelpling"] = {
210674,
},
["Nightmare Whelpling"] = {
210675,
},
["Sewer-Pipe Jelly"] = {
210677,
},
["Ridgeback Piglet"] = {
210678,
},
["Brown Piglet"] = {
210679,
},
["Black Piglet"] = {
210680,
},
["Thaumaturgical Piglet"] = {
210681,
},
["Alarm-o-Bot"] = {
210682,
},
["Knockoff Blingtron"] = {
210683,
},
["Red Broodling"] = {
210690,
},
["Leyline Broodling"] = {
210691,
},
["Baby Elderhorn"] = {
210694,
},
["Sunborne Val'kyr"] = {
210695,
},
["Wyrmy Tunkins"] = {
210697,
},
["Celestial Calf"] = {
210698,
},
["Felbat Pup"] = {
210699,
},
["Corgi Pup"] = {
210701,
},
["Ashamane's Frenzy"] = {
214843,
},
["Mark of Aluneth"] = {
214849,
},
["T'uure"] = {
210733,
},
["Nightmare Pod"] = {
210766,
},
["Razelikh's Defilement"] = {
210840,
337544,
},
["Acherus Drapes"] = {
210852,
},
["Vol'jin's Serpent Ward"] = {
210858,
},
["Runemaster's Pauldrons"] = {
210867,
},
["Kirel Narak"] = {
210970,
},
["Obsidian Stone Spaulders"] = {
210992,
},
["Mask of Mirror Image"] = {
211006,
},
["Faerie Dust"] = {
323695,
},
["50 Ancient Mana"] = {
211161,
222929,
},
["Glass of Arcwine"] = {
211171,
},
["Archbishop Benedictus' Restitution"] = {
211317,
},
["Al'maiesh, the Cord of Hope"] = {
211435,
},
["Solitude"] = {
221837,
},
["Justice Gaze"] = {
211557,
},
["Enchanted Firecrackers"] = {
211613,
},
["Void"] = {
1244254,
1245052,
1253220,
},
["Retrieving the Skull of the Man'ari"] = {
211766,
},
["Chaos Blades"] = {
214796,
},
["Mixing Ink"] = {
211808,
},
["Glyph of the Blazing Savior"] = {
225560,
},
["Blazing Savior"] = {
211830,
},
["Silver Hand"] = {
211838,
},
["Glyph of the Inquisitor's Eye"] = {
225554,
},
["Inquisitor's Eye"] = {
211900,
},
["Demon Eye"] = {
211911,
},
["Aluneth"] = {
211954,
},
["Brewers Kit"] = {
211972,
},
["Titanstrike"] = {
212009,
},
["Unison"] = {
212123,
},
["March of the Legion"] = {
212132,
},
["Odr, Shawl of the Ymirjar"] = {
212172,
337163,
},
["Seal of Necrofantasia"] = {
212216,
},
["Incubating"] = {
318542,
},
["Qa'pla, Eredun War Order"] = {
212278,
336830,
},
["The Apex Predator's Claw"] = {
212329,
},
["Glyph of the Trident"] = {
225543,
},
["Trident"] = {
212343,
},
["Glyph of the Hook"] = {
225541,
},
["Hiro Brew"] = {
212400,
},
["Glyph of Arachnophobia"] = {
225535,
},
["Arachnophobia"] = {
212408,
},
["Glyph of Nesingwary's Nemeses"] = {
225536,
},
["Nesingwary's Nemeses"] = {
212411,
},
["Glyph of the Goblin Anti-Grav Flare"] = {
225539,
},
["Goblin Anti-Grav Flare"] = {
212452,
},
["Create Empyrean Fel Rune"] = {
212510,
},
["Glyph of Cracked Ice"] = {
225522,
},
["Cracked Ice"] = {
212525,
},
["Dry Ice"] = {
212527,
},
["Thraxi's Tricksy Treads"] = {
212539,
},
["Nesingwary's Trapping Treads"] = {
212574,
},
["Spectral Raptor"] = {
212633,
},
["Pebbles"] = {
212634,
},
["Glyph of Pebbles"] = {
225552,
},
["Glyph of Flickering"] = {
225551,
},
["Flickering"] = {
212637,
},
["Queen"] = {
212643,
},
["Dalaran Brilliance"] = {
212660,
292849,
},
["Zoom"] = {
212749,
},
["Slay Courier"] = {
212750,
},
["Offer Wine"] = {
212781,
},
["Clone Grenade"] = {
212849,
},
["Immaculate Critter Battle-Stone"] = {
212856,
},
["Immaculate Elemental Battle-Stone"] = {
212857,
},
["Immaculate Magic Battle-Stone"] = {
212858,
},
["Immaculate Dragonkin Battle-Stone"] = {
212859,
},
["Immaculate Flying Battle-Stone"] = {
212860,
},
["Immaculate Mechanical Battle-Stone"] = {
212861,
},
["Immaculate Beast Battle-Stone"] = {
212862,
},
["Immaculate Aquatic Battle-Stone"] = {
212863,
},
["Immaculate Undead Battle-Stone"] = {
212864,
},
["Immaculate Humanoid Battle-Stone"] = {
212866,
},
["Fiery Red Maimers"] = {
212875,
},
["Shimmerfield"] = {
212908,
},
["Sal'salabim's Strength"] = {
212935,
},
["Mark for Assassination"] = {
212952,
},
["Lanathel's Lament"] = {
212974,
},
["Retrieving the Fangs of Ashamane"] = {
212994,
},
["Varo'then's Restraint"] = {
213014,
},
["Clothes Chest: Dalaran Citizens"] = {
213031,
213035,
},
["Clothes Chest: Molten Core"] = {
213032,
213037,
},
["Clothes Chest: Karazhan Opera House"] = {
213033,
213036,
},
["Hidden Master's Forbidden Touch"] = {
213112,
},
["Bloodfang Widow"] = {
213115,
},
["Felblaze Infernal"] = {
213134,
},
["Helbrine, Rope of the Mist Marauder"] = {
213154,
},
["Predatory Bloodgazer"] = {
213158,
},
["Snowfeather Hunter"] = {
213163,
},
["Brilliant Direbeak"] = {
213164,
},
["Viridian Sharptalon"] = {
213165,
},
["Steelbound Devourer"] = {
213209,
},
["Empyrean Society Recruit"] = {
213226,
},
["Unstable Riftstone"] = {
213258,
},
["Chopping"] = {
258657,
289597,
},
["Pet Bed"] = {
213337,
},
["Great Northern Elderhorn"] = {
213339,
},
["Flarecore Infernal"] = {
213349,
},
["Frostshard Infernal"] = {
213350,
},
["Akainu's Absolute Justice"] = {
213359,
},
["Food Poisoning"] = {
213416,
217846,
},
["Throw Web Gland"] = {
213481,
},
["Create Lockpicks"] = {
213485,
},
["Immaculate Battle-Stone"] = {
213521,
},
["Nimble Brew"] = {
213664,
224551,
},
["Careful Swing"] = {
213712,
},
["Create Blue Juggernaut"] = {
213792,
},
["Create Teal Juggernaut"] = {
213799,
},
["Create Green Juggernaut"] = {
213800,
},
["Create Grey Juggernaut"] = {
213802,
},
["Summon Blue Juggernaut"] = {
213810,
},
["Summon Green Juggernaut"] = {
213812,
},
["Summon Teal Juggernaut"] = {
213813,
},
["Summon Grey Juggernaut"] = {
213814,
},
["Fel Core Hound Harness"] = {
213916,
},
["Blood Offering"] = {
213918,
},
["Portal Unlock"] = {
214008,
214009,
214010,
214011,
214012,
214013,
},
["Demonic Command"] = {
214038,
},
["Pest-Be-Gone Bomb"] = {
214066,
},
["Coded Message"] = {
214079,
218892,
},
["The Deceiver's Blood Pact"] = {
214131,
},
["Nether Anti-Toxin"] = {
214140,
},
["Vortex Bomb"] = {
224158,
},
["Spiritual Journey"] = {
214147,
},
["Kazaak's Final Curse"] = {
214225,
},
["Storm Tempests"] = {
214260,
},
["Wilfred's Sigil of Superior Summoning"] = {
214345,
337020,
},
["Nightmare Essence"] = {
214349,
},
["Crystalline Body"] = {
214366,
},
["Magtheridon's Might"] = {
214403,
},
["Choking Flames"] = {
214449,
},
["Radiant Ley Crystal"] = {
214482,
},
["Cord of Maiev, Priestess of the Moon"] = {
214484,
},
["Zodyck Family Training Shackles"] = {
214569,
},
["Skjoldr, Sanctuary of Ivagont"] = {
214576,
},
["Xalan the Feared's Clench"] = {
214620,
},
["Warlord's Fortitude"] = {
214622,
},
["Dejahna's Inspiration"] = {
214633,
281456,
},
["Ebonbolt"] = {
214851,
},
["Blessed Bandage"] = {
214689,
259483,
},
["Phyrix's Embrace"] = {
234689,
},
["Ebonchill"] = {
214775,
},
["Brinedeep Bottom-Feeder"] = {
214791,
},
["Sparklepony XL"] = {
214814,
},
["Flaming Keg"] = {
214852,
},
["Dummy Tooltip and General Passive"] = {
214859,
214863,
214866,
214867,
},
["Rite of Unbinding"] = {
214953,
},
["Sheathed in Frost"] = {
214962,
},
["Gaseous Bubble"] = {
214971,
},
["Magical Remnants"] = {
215043,
},
["The Walls Fell"] = {
215057,
},
["Tak'theritrix's Command"] = {
215068,
},
["Destiny Driver"] = {
215090,
},
["Naj'entus's Vertebrae"] = {
215096,
},
["The Kingslayers"] = {
215112,
},
["Congealing Goo"] = {
215120,
},
["Fetid Regurgitation"] = {
215127,
},
["Stabilizing"] = {
247414,
435393,
},
["Raddon's Cascading Eyes"] = {
215149,
},
["Long-Forgotten Hippogryph"] = {
215159,
},
["Thundergod's Vigor"] = {
215176,
},
["Strange Gem"] = {
215193,
},
["Phased Webbing"] = {
215196,
},
["Gathering Arcane Water"] = {
215207,
},
["Anund's Last Breath"] = {
215209,
},
["Shroud of the Naglfar"] = {
215247,
},
["Mother Shahraz's Seduction"] = {
236523,
},
["Fragile Echoes"] = {
215266,
},
["Raging Storm"] = {
215293,
215296,
},
["Applying"] = {
298668,
},
["Inconspicuous Crate"] = {
215329,
},
["Collapsing Shadow"] = {
215467,
},
["Ensemble: Brutal Gladiator's Plate Armor"] = {
215490,
238953,
},
["Draenor Challenger's Armaments"] = {
215536,
},
["Mastercraft Gravewing"] = {
215545,
},
["Ratstallion"] = {
215558,
},
["Pygmy Owl"] = {
215560,
},
["Create Arcane Amplifier"] = {
215740,
},
["Spawn of Serpentrix"] = {
215745,
},
["Siphoning"] = {
255110,
255112,
1244510,
1245248,
},
["Particle Arranger"] = {
215751,
},
["Petey"] = {
215757,
},
["Flamescale"] = {
215767,
},
["Rising Tides"] = {
242458,
},
["Matron of Imps - Build Random Imp"] = {
215892,
},
["Volatile Energy"] = {
230236,
},
["Iresoul's Healthstone"] = {
215909,
},
["Khadgar's Wand v2"] = {
215910,
},
["Boots of Efficiency"] = {
215915,
},
["Emergency Pirate Outfit"] = {
215916,
},
["Slightly Chewed Insult Book"] = {
215935,
},
["Soul Sap"] = {
215936,
},
["Valarjar's Path"] = {
215956,
},
["Xaviers Curiosity"] = {
215957,
},
["Item Aura"] = {
216042,
},
["Ensemble: Chain of the Scarlet Crusade"] = {
216045,
},
["Ensemble: Scale of the Scarlet Crusade"] = {
216046,
},
["Perseverance of the Ebon Martyr"] = {
216059,
},
["Mechanical Bomb Squirrel"] = {
216085,
},
["Ritual Focus"] = {
346447,
},
["Nightborne Soulstone"] = {
233621,
},
["The Silver Hand"] = {
216318,
},
["Potato Stew"] = {
216333,
},
["Rack of Ribs"] = {
216347,
},
["Arcane Bombardment"] = {
332892,
},
["\"Third Wind\""] = {
216431,
},
["Saltwater Potion"] = {
216468,
},
["The Black Flame's Gamble"] = {
216506,
},
["Synthebrew Goggles XL"] = {
216526,
},
["Waterspeaker's Blessing"] = {
216528,
},
["Ensemble: Warmongering Gladiator's Plate Set"] = {
216541,
216542,
},
["Ensemble: Warmongering Gladiator's Dreadplate Set"] = {
216543,
216544,
},
["Ensemble: Warmongering Gladiator's Scaled Set"] = {
216545,
216546,
},
["Ensemble: Warmongering Gladiator's Ringmail Armor"] = {
216547,
216548,
},
["Ensemble: Warmongering Gladiator's Chain Armor"] = {
216549,
216550,
},
["Ensemble: Warmongering Gladiator's Dragonhide Armor"] = {
216551,
216552,
},
["Ensemble: Warmongering Gladiator's Ironskin Armor"] = {
216553,
216554,
},
["Ensemble: Warmongering Gladiator's Leather Armor"] = {
216555,
216556,
},
["Ensemble: Warmongering Gladiator's Silk Armor"] = {
216557,
216558,
},
["Ensemble: Warmongering Gladiator's Satin Armor"] = {
216559,
216560,
},
["Ensemble: Warmongering Gladiator's Felweave Armor"] = {
216561,
216562,
},
["Ensemble: Primal Combatant's Chain Armor"] = {
216565,
216566,
},
["Ensemble: Primal Combatant's Dragonhide Armor"] = {
216567,
216568,
},
["Ensemble: Primal Combatant's Dreadplate Set"] = {
216569,
216570,
},
["Ensemble: Primal Combatant's Felweave Armor"] = {
216571,
216572,
},
["Ensemble: Primal Combatant's Ironskin Armor"] = {
216573,
216574,
},
["Ensemble: Primal Combatant's Leather Armor"] = {
216575,
216576,
},
["Ensemble: Primal Combatant's Plate Set"] = {
216577,
216578,
},
["Ensemble: Primal Combatant's Ringmail Armor"] = {
216579,
216580,
},
["Ensemble: Primal Combatant's Satin Armor"] = {
216581,
216582,
},
["Ensemble: Primal Combatant's Scaled Set"] = {
216583,
216584,
},
["Ensemble: Primal Combatant's Silk Armor"] = {
216585,
216586,
},
["Ensemble: Primal Gladiator's Chain Armor"] = {
216587,
216588,
},
["Ensemble: Primal Gladiator's Dragonhide Armor"] = {
216589,
216590,
},
["Ensemble: Primal Gladiator's Dreadplate Set"] = {
216591,
216592,
},
["Ensemble: Primal Gladiator's Felweave Armor"] = {
216593,
216594,
},
["Ensemble: Primal Gladiator's Ironskin Armor"] = {
216595,
216596,
},
["Ensemble: Primal Gladiator's Leather Armor"] = {
216597,
216598,
},
["Ensemble: Primal Gladiator's Plate Set"] = {
216599,
216600,
},
["Ensemble: Primal Gladiator's Ringmail Armor"] = {
216601,
216602,
},
["Ensemble: Primal Gladiator's Satin Armor"] = {
216603,
216604,
},
["Ensemble: Primal Gladiator's Scaled Set"] = {
216605,
216606,
},
["Ensemble: Primal Gladiator's Silk Armor"] = {
216607,
216608,
},
["Ensemble: Warmongering Combatant's Chain Armor"] = {
216610,
216611,
},
["Ensemble: Warmongering Combatant's Dragonhide Armor"] = {
216612,
216613,
},
["Ensemble: Warmongering Combatant's Dreadplate Set"] = {
216614,
216615,
},
["Ensemble: Warmongering Combatant's Felweave Armor"] = {
216616,
216617,
},
["Ensemble: Warmongering Combatant's Ironskin Armor"] = {
216618,
216619,
},
["Ensemble: Warmongering Combatant's Leather Armor"] = {
216620,
216621,
},
["Ensemble: Warmongering Combatant's Plate Set"] = {
216622,
216623,
},
["Ensemble: Warmongering Combatant's Ringmail Armor"] = {
216624,
216625,
},
["Ensemble: Warmongering Combatant's Satin Armor"] = {
216626,
216627,
},
["Ensemble: Warmongering Combatant's Scaled Set"] = {
216628,
216629,
},
["Ensemble: Warmongering Combatant's Silk Armor"] = {
216630,
216631,
},
["Ensemble: Wild Combatant's Chain Armor"] = {
216632,
216633,
},
["Ensemble: Wild Combatant's Dragonhide Armor"] = {
216634,
216635,
},
["Ensemble: Wild Combatant's Dreadplate Set"] = {
216636,
216637,
},
["Ensemble: Wild Combatant's Felweave Armor"] = {
216638,
216639,
},
["Ensemble: Wild Combatant's Ironskin Armor"] = {
216640,
216641,
},
["Ensemble: Wild Combatant's Leather Armor"] = {
216642,
216643,
},
["Ensemble: Wild Combatant's Plate Set"] = {
216644,
216645,
},
["Ensemble: Wild Combatant's Ringmail Armor"] = {
216646,
216647,
},
["Ensemble: Wild Combatant's Satin Armor"] = {
216648,
216649,
},
["Ensemble: Wild Combatant's Scaled Set"] = {
216650,
216651,
},
["Ensemble: Wild Combatant's Silk Armor"] = {
216652,
216653,
},
["Ensemble: Wild Gladiator's Chain Armor"] = {
216654,
216655,
},
["Ensemble: Wild Gladiator's Dragonhide Armor"] = {
216656,
216657,
},
["Ensemble: Wild Gladiator's Dreadplate Set"] = {
216658,
216659,
},
["Ensemble: Wild Gladiator's Felweave Armor"] = {
216660,
216661,
},
["Ensemble: Wild Gladiator's Ironskin Armor"] = {
216662,
216663,
},
["Ensemble: Wild Gladiator's Leather Armor"] = {
216664,
216665,
},
["Ensemble: Wild Gladiator's Plate Set"] = {
216666,
216667,
},
["Ensemble: Wild Gladiator's Ringmail Armor"] = {
216668,
216669,
},
["Ensemble: Wild Gladiator's Satin Armor"] = {
216670,
216671,
},
["Ensemble: Wild Gladiator's Scaled Set"] = {
216672,
216673,
},
["Ensemble: Wild Gladiator's Silk Armor"] = {
216674,
216675,
},
["Arsenal: Primal Combatant's Weapons"] = {
216729,
216730,
},
["Arsenal: Warmongering Combatant's Weapons"] = {
216731,
216732,
},
["Arsenal: Wild Combatant's Weapons"] = {
216733,
216734,
},
["Arsenal: Primal Gladiator's Weapons"] = {
216735,
216736,
},
["Arsenal: Wild Gladiator's Weapons"] = {
216738,
216739,
},
["Arsenal: Warmongering Gladiator's Weapons"] = {
216740,
216741,
},
["Specter"] = {
468317,
},
["Potion of Defiance"] = {
216802,
},
["Potion of Trivial Invisibility"] = {
216805,
},
["Potion of Heightened Senses"] = {
216810,
},
["Bushel of Apples"] = {
216827,
},
["Temporal Sedative"] = {
216867,
},
["Kel'danath's Manaflask"] = {
216918,
},
["Internal Only - Create Warlock Troops"] = {
216989,
},
["Tome of Illusions - Azeroth"] = {
217151,
},
["Lunar Glide"] = {
217153,
281521,
},
["Disentangle"] = {
217165,
},
["Tome of Illusions - Outland"] = {
217171,
},
["Tome of Illusions - Northrend"] = {
217172,
},
["Tome of Illusions - Cataclysm"] = {
217173,
},
["Tome of Illusions - Elemental Lords"] = {
217174,
},
["Tome of Illusions - Pandaria"] = {
217175,
},
["Tome of Illusions - Secrets of the Shado-Pan"] = {
217177,
},
["Tome of Illusions - Draenor"] = {
217180,
},
["Sting Ray Pup"] = {
217218,
},
["Illusion: Sunfire"] = {
217257,
},
["Illusion: Soulfrost"] = {
217258,
},
["Illusion: Blade Ward"] = {
217261,
},
["Illusion: Colossus"] = {
217265,
},
["Illusion: Mark of Shadowmoon"] = {
217267,
},
["Illusion: Mark of the Shattered Hand"] = {
217269,
},
["Illusion: Mark of the Bleeding Hollow"] = {
217270,
},
["Illusion: Mark of Blackrock"] = {
217271,
},
["Illusion: Nightmare"] = {
217435,
},
["Illusion: Chronos"] = {
217440,
},
["Illusion: Deathfrost"] = {
217453,
},
["Spirit Spirits"] = {
217461,
},
["Collidus the Warp-Watcher's Gaze"] = {
217473,
},
["Storming Saison"] = {
217481,
},
["Gordok Bock"] = {
217489,
},
["Fragment of the Betrayer's Prison"] = {
217496,
},
["Mannoroth's Blood Red Ale"] = {
217504,
},
["Pillars of the Dark Portal"] = {
217519,
337065,
},
["Mystical Frosh Hat"] = {
217597,
},
["Crystal Grinding"] = {
217613,
},
["Ovyd's Winter Wrap"] = {
217634,
},
["Tome of Illusions: Secrets of the Shado-Pan"] = {
217651,
},
["Tome of Illusions: Draenor"] = {
217655,
},
["Request the Master Call on You"] = {
217668,
},
["Empowering"] = {
278427,
},
["Throw Sausage"] = {
217685,
},
["Meryl's Conjured Refreshment"] = {
217687,
},
["Gravil Goldbraid's Famous Sausage Hat"] = {
217708,
},
["Cloak of Fel Flames"] = {
217735,
},
["Illusion: Rune of Razorice"] = {
217776,
},
["Retrieving Fu Zan"] = {
217814,
},
["Hypermagnetic Lure"] = {
217835,
},
["Auriphagic Sardine"] = {
217836,
},
["Glob of Really Sticky Glue"] = {
217837,
},
["Micro-Vortex Generator"] = {
217838,
},
["Wish Crystal"] = {
217839,
},
["Alchemical Bonding Agent"] = {
217840,
},
["Wand of Siphoning"] = {
217841,
},
["Starfish on a String"] = {
217842,
},
["Tiny Little Grabbing Apparatus"] = {
217844,
},
["Exquisite Grommash Costume"] = {
217917,
},
["Pocket Pet Portal"] = {
218078,
},
["Banshee Costume"] = {
218131,
},
["Solar Collapse"] = {
225134,
},
["Withered Berserker Unlock"] = {
218195,
},
["Drain Energy"] = {
293024,
},
["Soothing Leystone Shard"] = {
218252,
},
["Band of Calming Whispers"] = {
218254,
},
["Mana-Rager Unlock"] = {
218259,
},
["Spellseer Unlock"] = {
218270,
},
["Starcaller Unlock"] = {
218271,
},
["Ominous Pet Treat"] = {
218279,
},
["Attaching Buoy"] = {
218377,
},
["Contained"] = {
406069,
},
["Recursive Strikes"] = {
225135,
},
["Spirit of the Eagle"] = {
218513,
},
["Anvil Strike"] = {
401306,
},
["I Have A Claw!"] = {
218538,
},
["I Have A Shell!"] = {
218540,
},
["I Have An Oil!"] = {
218541,
},
["I Have A Sand!"] = {
218542,
},
["Ensemble: Felforged Plate Armor"] = {
218766,
},
["Ensemble: Fel-Chain Mail Armor"] = {
218767,
},
["Ensemble: Felshroud Leather Armor"] = {
218768,
},
["Ensemble: Fel-Infused Cloth Armor"] = {
218769,
},
["Fel-Forging"] = {
218772,
},
["Starlance Vigil"] = {
218844,
},
["Arcane Lure"] = {
218861,
},
["Barrel Roll"] = {
431883,
},
["Glyph of the Crimson Shell"] = {
225525,
},
["Crimson Shell"] = {
218983,
},
["Glyph of the Chilled Shell"] = {
225524,
},
["Chilled Shell"] = {
218991,
},
["Mark of the Sentinel"] = {
219064,
},
["Glyph of the Forest Path"] = {
225533,
},
["The Forest Path"] = {
219094,
},
["WoW's 12th Anniversary"] = {
219159,
},
["Glyph of the Dire Stable"] = {
225538,
},
["Dire Stable"] = {
219184,
},
["Glyph of Critterhex"] = {
225550,
},
["Critterhex"] = {
219214,
},
["Eagle Dive"] = {
390241,
},
["Grimoire of the Shivarra"] = {
219437,
225556,
},
["Grimoire of the Voidlord"] = {
219446,
225558,
},
["Grimoire of the Abyssal"] = {
219460,
225553,
},
["Grimoire of the Wrathguard"] = {
219468,
225559,
},
["Crackling Ox Lightning"] = {
219511,
},
["Glyph of Crackling Ox Lightning"] = {
232274,
},
["Crackling Crane Lightning"] = {
219514,
},
["Valarjar Insignia"] = {
219527,
228617,
240032,
241226,
1249738,
},
["Dreamweaver Insignia"] = {
219528,
228614,
240033,
241223,
1249744,
},
["Court of Farondis Insignia"] = {
219529,
228613,
240034,
241222,
1249745,
},
["Highmountain Tribe Insignia"] = {
219530,
228615,
240035,
241224,
1249742,
},
["Warden Insignia"] = {
219531,
228618,
240036,
241221,
1249736,
},
["Nightfallen Insignia"] = {
219532,
228616,
240037,
241225,
1249739,
},
["Glyph of Yu'lon's Grace"] = {
225547,
},
["Yu'lon's Grace"] = {
219558,
},
["Glyph of Smolder"] = {
225546,
},
["Glyph of Polymorphic Proportions"] = {
225545,
},
["Polymorphic Proportions"] = {
219632,
},
["Ghostly Fade"] = {
219670,
},
["Glyph of Flash Bang"] = {
225549,
},
["Demon's Skull"] = {
219708,
},
["Fel Touched Souls"] = {
219714,
},
["Glyph of Mana Touched Souls"] = {
225529,
},
["Mana Touched Souls"] = {
219746,
},
["Crystallized Bough Cover Spell"] = {
219773,
},
["Scepter of Sargeras"] = {
219839,
},
["A'dals Light"] = {
219840,
},
["Fel Focusing Crystal"] = {
219871,
},
["Plant Dream Seed"] = {
224471,
},
["Underbelly Banquet"] = {
220021,
},
["Ratstallion Harness"] = {
220123,
},
["Fallow Wings"] = {
220158,
},
["Golden Bananas"] = {
220181,
},
["Summon Lightspawn"] = {
220193,
},
["Master Plan"] = {
220195,
},
["Ratstallion Harnesses"] = {
220229,
},
["Glyph of Fel Wings"] = {
225527,
},
["Fel Wings"] = {
220230,
},
["Tattered Wings"] = {
220231,
},
["Young Mutant Warturtles"] = {
220236,
},
["Fel Chum"] = {
220237,
},
["Glyph of Fel-Enemies"] = {
225528,
},
["Fel-Enemies"] = {
220241,
},
["Glyph of Shadow-Enemies"] = {
225530,
},
["Shadow-Enemies"] = {
220245,
},
["Croc Flusher"] = {
220253,
},
["Screecher Whistle"] = {
220260,
},
["Imp-Binding Contract"] = {
220265,
},
["Widowsister Contract"] = {
220266,
},
["Wild Mana Wand"] = {
220273,
},
["Glyph of Burnout"] = {
225548,
},
["Summon Faceless One"] = {
220287,
},
["Essence of the Light"] = {
220356,
},
["Lure Jorhuttam"] = {
220497,
},
["7.0 DK Order Hall Mount Dummy"] = {
220499,
},
["7.0 Paladin Order Hall Mount Dummy"] = {
220508,
},
["Bloodtotem Saddle Blanket"] = {
220510,
220511,
},
["Emanation of the Winds"] = {
220584,
},
["Twisting Anima of Souls"] = {
220645,
},
["Runes of the Darkening"] = {
220651,
},
["The Bonereaper's Hook"] = {
220655,
},
["Guise of the Deathwalker"] = {
220658,
},
["Bulwark of the Iron Warden"] = {
220662,
},
["The Sunbloom"] = {
220663,
},
["Slick Shoes"] = {
220664,
},
["Smoke Powder"] = {
220665,
},
["Feather of the Moonspirit"] = {
220670,
},
["Mark of the Glade Guardian"] = {
220676,
},
["Acorn of the Endless"] = {
220679,
},
["Designs of the Grand Architect"] = {
220681,
},
["Debilitating Knives"] = {
220682,
},
["Syriel Crescentfall's Notes: Ravenguard"] = {
220683,
},
["Last Breath of the Forest"] = {
220684,
},
["The Woolomancer's Charge"] = {
220688,
},
["The Stars' Design"] = {
220690,
},
["Everburning Crystal"] = {
220691,
},
["Legend of the Monkey King"] = {
220692,
},
["Breath of the Undying Serpent"] = {
220693,
},
["The Stormfist"] = {
220694,
},
["Lost Secrets of the Watcher"] = {
220696,
},
["Spark of the Fallen Exarch"] = {
220699,
},
["Heart of Corruption"] = {
220701,
},
["Writings of the End"] = {
220703,
},
["Staff of the Lightborn"] = {
220705,
224310,
},
["Claw of N'Zoth"] = {
220706,
},
["The Cypher of Broken Bone"] = {
220708,
},
["Tome of Otherworldly Venoms"] = {
220709,
},
["Lost Codex of the Amani"] = {
220710,
},
["The Warmace of Shirvallah"] = {
220712,
},
["Coil of the Drowned Queen"] = {
220715,
},
["Rite of the Executioner"] = {
220718,
},
["Visage of the First Wakener"] = {
220724,
},
["Aponi's Journal Page"] = {
220726,
},
["The Burning Jewel of Sargeras"] = {
220729,
},
["Strom'kar, the Bladebreaker"] = {
220731,
},
["The Dragonslayers"] = {
220732,
228132,
},
["Burning Blood of the Worldbreaker"] = {
220734,
},
["Scroll of Teleport: Ravenholdt"] = {
220746,
},
["Teleport: Niskara"] = {
220767,
},
["Suspicious Crate"] = {
220856,
},
["Flag Rogue Vault Looted Quest"] = {
220965,
221763,
221765,
},
["Reforming"] = {
260384,
},
["Summon Timolain"] = {
221259,
},
["A Tiny Pair of Goggles"] = {
221346,
},
["Underlight"] = {
221477,
},
["Scream of the Dead - Build Random Troop"] = {
221518,
},
["Swiftpad Brew"] = {
221526,
},
["Skysinger Brew"] = {
221543,
},
["Stoutheart Brew"] = {
221544,
},
["Bubblebelly Brew"] = {
221545,
},
["Lungfiller Brew"] = {
221547,
},
["Seastrider Brew"] = {
221548,
},
["Featherfoot Brew"] = {
221549,
},
["Tumblerun Brew"] = {
221550,
},
["Badgercharm Brew"] = {
221558,
},
["Emerald Winds"] = {
221585,
},
["Incanting"] = {
221628,
},
["Horde Fanatic"] = {
221683,
},
["Alliance Enthusiast"] = {
221684,
},
["Silvery Salve"] = {
221690,
},
["Wild God's Fury"] = {
221695,
},
["Fleshrending"] = {
221767,
},
["Writing a Legend"] = {
221777,
},
["Bloodthirsty Instinct"] = {
221786,
},
["Plague Swarm"] = {
221811,
},
["Delivery"] = {
311517,
},
["Tormenting Cyclone"] = {
221845,
},
["Cleansing Wisp"] = {
221992,
},
["Transmutant"] = {
221906,
},
["Untethered Wyrmling"] = {
221907,
},
["Lurking Owl Kitten"] = {
221908,
},
["7.0 Follower Equipment - All - Green - Order Hall Resources"] = {
221914,
},
["7.0 Follower Equipment - All - Blue - Order Hall Resources"] = {
221915,
},
["7.0 Follower Equipment - All - Purple - Order Hall Resources"] = {
221916,
},
["7.0 Follower Equipment - All - Green - World Quest Gold"] = {
221917,
},
["7.0 Follower Equipment - All - Blue - World Quest Gold"] = {
221918,
},
["7.0 Follower Equipment - All - Purple - World Quest Gold"] = {
221919,
},
["7.0 Follower Equipment - All - Green - Mission Duration"] = {
221920,
},
["7.0 Follower Equipment - All - Blue - Mission Duration"] = {
221921,
},
["7.0 Follower Equipment - All - Purple - Mission Duration"] = {
221922,
},
["7.0 Follower Equipment - All - Green - Success Chance"] = {
221923,
},
["7.0 Follower Equipment - All - Blue - Success Chance"] = {
221924,
},
["7.0 Follower Equipment - All - Purple - Success Chance"] = {
221925,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources World Quest Gold"] = {
221926,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Mission Duration"] = {
221927,
},
["7.0 Follower Equipment - All - Legendary - Order Hall Resources Success Chance"] = {
221928,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
221929,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Mission Duration"] = {
221930,
},
["7.0 Follower Equipment - All - Legendary - World Quest Gold Success Chance"] = {
221931,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Order Hall Resources"] = {
221932,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration World Quest Gold"] = {
221933,
},
["7.0 Follower Equipment - All - Legendary - Mission Duration Success Chance"] = {
221934,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Order Hall Resources"] = {
221935,
},
["7.0 Follower Equipment - All - Legendary - Success Chance World Quest Gold"] = {
221936,
},
["7.0 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
221937,
},
["7.0 Follower Equipment - Rogue - Green - Troop Affinity A"] = {
221938,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity A"] = {
221939,
},
["7.0 Follower Equipment - Rogue - Blue - Troop Affinity B"] = {
221940,
},
["7.0 Follower Equipment - Rogue - Purple - Troop Affinity B"] = {
221941,
},
["7.0 Follower Equipment - Demon Hunter - Green - Troop Affinity A"] = {
221942,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity A"] = {
221943,
},
["7.0 Follower Equipment - Demon Hunter - Blue - Troop Affinity B"] = {
221944,
},
["7.0 Follower Equipment - Demon Hunter - Purple - Troop Affinity B"] = {
221945,
},
["7.0 Follower Equipment - Shaman - Green - Troop Affinity A"] = {
221946,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity A"] = {
221947,
},
["7.0 Follower Equipment - Shaman - Blue - Troop Affinity B"] = {
221948,
},
["7.0 Follower Equipment - Shaman - Purple - Troop Affinity B"] = {
221949,
},
["7.0 Follower Equipment - Mage - Green - Troop Affinity A"] = {
221950,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity A"] = {
221951,
},
["7.0 Follower Equipment - Mage - Blue - Troop Affinity B"] = {
221952,
},
["7.0 Follower Equipment - Mage - Purple - Troop Affinity B"] = {
221953,
},
["7.0 Follower Equipment - Hunter - Green - Troop Affinity A"] = {
221954,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity A"] = {
221955,
},
["7.0 Follower Equipment - Hunter - Blue - Troop Affinity B"] = {
221956,
},
["7.0 Follower Equipment - Hunter - Purple - Troop Affinity B"] = {
221957,
},
["7.0 Follower Equipment - Warrior - Green - Troop Affinity A"] = {
221958,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity A"] = {
221959,
},
["7.0 Follower Equipment - Warrior - Blue - Troop Affinity B"] = {
221960,
},
["7.0 Follower Equipment - Warrior - Purple - Troop Affinity B"] = {
221961,
},
["7.0 Follower Equipment - Warlock - Green - Troop Affinity A"] = {
221962,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity A"] = {
221963,
},
["7.0 Follower Equipment - Warlock - Blue - Troop Affinity B"] = {
221964,
},
["7.0 Follower Equipment - Warlock - Purple - Troop Affinity B"] = {
221965,
},
["7.0 Follower Equipment - Monk - Green - Troop Affinity A"] = {
221966,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity A"] = {
221968,
},
["7.0 Follower Equipment - Monk - Blue - Troop Affinity B"] = {
221969,
},
["7.0 Follower Equipment - Monk - Purple - Troop Affinity B"] = {
221970,
},
["7.0 Follower Equipment - Druid - Green - Troop Affinity A"] = {
221971,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity A"] = {
221972,
},
["7.0 Follower Equipment - Druid - Blue - Troop Affinity B"] = {
221973,
},
["7.0 Follower Equipment - Druid - Purple - Troop Affinity B"] = {
221974,
},
["7.0 Follower Equipment - Paladin - Green - Troop Affinity A"] = {
221975,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity A"] = {
221976,
},
["7.0 Follower Equipment - Paladin - Blue - Troop Affinity B"] = {
221977,
},
["7.0 Follower Equipment - Paladin - Purple - Troop Affinity B"] = {
221978,
},
["7.0 Follower Equipment - Priest - Green - Troop Affinity A"] = {
221979,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity A"] = {
221981,
},
["7.0 Follower Equipment - Priest - Blue - Troop Affinity B"] = {
221982,
},
["7.0 Follower Equipment - Priest - Purple - Troop Affinity B"] = {
221983,
},
["7.0 Follower Equipment - Death Knight - Green - Troop Affinity A"] = {
221984,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity A"] = {
221985,
},
["7.0 Follower Equipment - Death Knight - Blue - Troop Affinity B"] = {
221986,
},
["7.0 Follower Equipment - Death Knight - Purple - Troop Affinity B"] = {
221987,
},
["Snort"] = {
280333,
},
["Nightmarish Ichor"] = {
222015,
},
["Intrepid"] = {
222040,
},
["Horrific Appendages"] = {
222167,
},
["Volatile Ichor"] = {
222187,
},
["Prestigious Bronze Courser"] = {
222202,
},
["Playing with Matches"] = {
222206,
},
["Prestigious Royal Courser"] = {
222236,
},
["Prestigious Forest Courser"] = {
222237,
},
["Prestigious Ivory Courser"] = {
222238,
},
["Prestigious Azure Courser"] = {
222240,
},
["Prestigious Midnight Courser"] = {
222241,
},
["Grim Resolve"] = {
222267,
},
["Dawnlight Righteousness"] = {
222268,
},
["Maelstrom's Guidance"] = {
222269,
},
["Sylvan Walker"] = {
222270,
},
["Vindictiveness"] = {
222271,
},
["Tranquil Presence"] = {
222272,
},
["Subtle Advantage"] = {
222273,
},
["Utterly Twisted"] = {
222274,
},
["Blessing"] = {
222275,
},
["Wanton Sorcery"] = {
222276,
},
["Ancient Mana Crystal"] = {
222333,
233126,
},
["Ancient Mana Fragments"] = {
222334,
},
["Ancient Mana Gem"] = {
222335,
222336,
},
["Clothes Chest: Disposable Holiday Outfits"] = {
222367,
},
["Unwritten Legend"] = {
222408,
},
["Shadowy Reflection"] = {
222478,
},
["Allies of Nature"] = {
222512,
},
["7.0 - Class Hall - Monk - Troop Unlock - Ox Initiate - Destroy Item Creator"] = {
222539,
},
["7.0 - Class Hall - Rogue - Troop Unlock - Lonika Stillblade - Destroy Item Creator"] = {
222551,
},
["7.0 - Class Hall - Demon Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
222553,
},
["7.0 - Class Hall - Shaman - Troop Unlock - Elementals - Destroy Item Creator"] = {
222555,
},
["7.0 - Class Hall - Shaman - Tech Tree Unlock - Destroy Item Creator"] = {
222556,
227784,
},
["7.0 - Class Hall - Mage - Troop Unlock - Archmage Omniara - Destroy Item Creator"] = {
222557,
},
["7.0 - Class Hall - Mage - Tech Tree Unlock - Destroy Item Creator"] = {
222558,
},
["7.0 - Class Hall - Hunter - Troop Unlock - Troop A - Destroy Item Creator"] = {
222559,
},
["7.0 - Class Hall - Warrior - Troop Unlock - Troop A - Destroy Item Creator"] = {
222560,
},
["7.0 - Class Hall - Warrior - Tech Tree Unlock - Destroy Item Creator"] = {
222561,
},
["7.0 - Class Hall - Druid - Troop Unlock - Troop A - Destroy Item Creator"] = {
222562,
},
["7.0 - Class Hall - Druid - Tech Tree Unlock - Destroy Item Creator"] = {
222563,
},
["7.0 - Class Hall - Paladin - Troop Unlock - Troop A - Destroy Item Creator"] = {
222564,
},
["7.0 - Class Hall - Paladin - Tech Tree Unlock - Destroy Item Creator"] = {
222565,
},
["7.0 - Class Hall - Priest - Troop Unlock - Troop A - Destroy Item Creator"] = {
222566,
},
["7.0 - Class Hall - Priest - Tech Tree Unlock - Destroy Item Creator"] = {
222567,
},
["7.0 - Class Hall - Death Knight - Troop Unlock - Troop A - Destroy Item Creator"] = {
222568,
},
["7.0 - Class Hall - Death Knight - Tech Tree Unlock - Destroy Item Creator"] = {
222569,
},
["Blessing of the Order"] = {
222578,
},
["Stormforged Vrykul Horn"] = {
222630,
},
["Thal'kiel Main Area Talk Buff"] = {
222649,
},
["Exploding Cask"] = {
222667,
},
["Dalaran Hearthstone"] = {
222695,
450410,
1245828,
},
["Poisoned Dreams"] = {
222705,
},
["Gotta Ketchum"] = {
222898,
},
["Boon of the Salvager"] = {
222851,
},
["Boon of the Manaseeker"] = {
222852,
},
["Boon of the Bloodhunter"] = {
222853,
},
["Narcissa's Mirror"] = {
222907,
},
["100 Ancient Mana"] = {
222942,
},
["300 Ancient Mana"] = {
222945,
},
["150 Ancient Mana"] = {
222947,
},
["200 Ancient Mana"] = {
222950,
},
["Advanced Telemancy Beacon"] = {
222978,
},
["Fathom Dweller"] = {
223018,
},
["Hungering Claw"] = {
223027,
},
["Arcane Remnant of Falanaar"] = {
223041,
241232,
},
["River Calf"] = {
223110,
},
["Prismatic Bauble"] = {
223143,
},
["7.0 - Class Hall - Warrior - Loyalty of the Valarjar Troop Grant"] = {
223224,
},
["Crab Shank"] = {
223303,
},
["Firebat Pup"] = {
223339,
},
["Vicious Gilnean Warhorse"] = {
223341,
},
["Vicious War Trike"] = {
223354,
},
["Corgnelius"] = {
223359,
},
["Vicious Warstrider"] = {
223363,
},
["Lagan"] = {
223409,
},
["Mobile Telemancy Beacon Return"] = {
223444,
},
["Home-Made Party Mask"] = {
223446,
},
["Windfall Totem"] = {
223493,
},
["Skyhorn War Harness"] = {
223497,
},
["Rivermane War Harness"] = {
223498,
},
["Bloodtotem War Harness"] = {
223499,
},
["Highmountain War Harness"] = {
223500,
},
["Brulfist Idol"] = {
223594,
},
["Throw Arcflame"] = {
223549,
},
["Spirit Berries"] = {
223573,
},
["Vicious War Elekk"] = {
223578,
},
["Sunfruit"] = {
223595,
},
["Dreamberries"] = {
223602,
},
["Pocket Fel Spreader"] = {
223639,
},
["Stylish Spy Glasses"] = {
223665,
},
["Thornstalk"] = {
223667,
},
["G'Hanir's Blossom"] = {
223670,
},
["Perfect Dreamgrove Blossom"] = {
223676,
},
["75 Ancient Mana"] = {
223677,
},
["Sunblossom Pollen"] = {
223722,
},
["Ancient Branch"] = {
223733,
},
["Increase Damage"] = {
223740,
},
["Crest of Heroism"] = {
223753,
223756,
},
["Crest of Carnage"] = {
223754,
223757,
},
["Crest of Devastation"] = {
223755,
223758,
},
["Advanced Dimensional Rifting"] = {
223805,
},
["Mechanized Lumber Extractor"] = {
223814,
},
["Pet Rock"] = {
223839,
},
["Call Assassins"] = {
223874,
},
["Songs of the Horde"] = {
223937,
223940,
},
["Songs of the Alliance"] = {
223938,
223941,
},
["7.0 Follower Equipment - All - Blue - Short Duration"] = {
223959,
},
["7.0 Follower Equipment - All - Green - Short Duration"] = {
223960,
},
["7.0 Follower Equipment - All - Purple - Short Duration"] = {
223961,
},
["7.0 Follower Equipment - All - Green - Long Duration"] = {
223978,
},
["7.0 Follower Equipment - All - Blue - Long Duration"] = {
223979,
},
["7.0 Follower Equipment - All - Purple - Long Duration"] = {
223980,
},
["Defiled Augmentation"] = {
224001,
284307,
},
["7.0 - Class Hall - Hunter - Tech Tree Unlock - Destroy Item Creator"] = {
224034,
},
["7.0 - Class Hall - Warlock - Tech Tree Unlock - Destroy Item Creator"] = {
224038,
},
["Devilsaur's Stampede"] = {
224059,
},
["Candle Light"] = {
441994,
},
["Devilsaur's Bite"] = {
224073,
},
["Devilsaur Shock Leash"] = {
224076,
},
["Mark of the Doe"] = {
224123,
},
["Ettin's Brawn"] = {
224164,
},
["Huntmaster's Infusion"] = {
224169,
},
["Ley Shatter"] = {
224199,
},
["Owen Test"] = {
224300,
},
["Sunbloom"] = {
224301,
},
["Push Item - Pestilential Hide of Nythendra"] = {
224308,
},
["Unfinished Totem"] = {
224309,
},
["Enchanted Burial Urn"] = {
224379,
},
["Krytos's Research Notes"] = {
224380,
},
["Volatile Leyline Crystal"] = {
224381,
},
["Infinite Stone"] = {
224382,
},
["Stuffed Elekk Souvenir"] = {
224397,
},
["Stuffed Raptor Souvenir"] = {
224401,
},
["Court Scribe"] = {
224403,
},
["Devilsaur Lunch"] = {
224412,
},
["Firestone Walker's Vintage Brew"] = {
224489,
},
["1 Ancient Mana"] = {
224531,
224533,
},
["3 Ancient Mana"] = {
224534,
},
["5 Ancient Mana"] = {
224535,
},
["Nightmare Lasher"] = {
224536,
},
["Create Armaments"] = {
224540,
},
["Zevrim's Hunger"] = {
224550,
},
["Lava Fountain"] = {
224702,
},
["Analyze"] = {
370874,
},
["The Sea!"] = {
224753,
},
["+15 Fishing"] = {
224781,
},
["Nightmare Treant"] = {
224786,
},
["Libram of Truth"] = {
224791,
},
["Pile of Bones and Bits - Build Abberation"] = {
224813,
},
["Pristine Proto-Scale Girdle"] = {
224837,
},
["Credit - Essence of the Executioner"] = {
224875,
},
["Falanaar Echo"] = {
224989,
},
["Projection of a Future Fal'dorei"] = {
224992,
},
["Iridi's Empowerment"] = {
224999,
},
["Spider Toss"] = {
225000,
},
["See What You Want To"] = {
225021,
},
["Bug Zapping"] = {
225022,
},
["Living Carapace"] = {
225033,
},
["Aegisjalmur, the Armguards of Awe"] = {
225036,
},
["Crystalline Shockwave"] = {
225123,
},
["Accelerando"] = {
225125,
},
["Delicious Cake!"] = {
225126,
},
["Arcane Swipe"] = {
225127,
},
["Nightwell Tranquility"] = {
225128,
229670,
},
["Triumvirate"] = {
225129,
},
["Constellations"] = {
225136,
},
["Star Gate"] = {
225137,
},
["Prescience"] = {
225139,
},
["Infernal Contract"] = {
225140,
},
["Fel-Crazed Rage"] = {
225141,
},
["Nefarious Pact"] = {
225142,
},
["See What You Don't Want To"] = {
225151,
},
["Frizzo's Fingertrap"] = {
225155,
281262,
},
["Imp Pact"] = {
225167,
},
["Ghoul Tombstone"] = {
225173,
},
["Ashtongue Beacon"] = {
225179,
},
["Enchanted Bark"] = {
225181,
},
["Bowmen's Orders"] = {
225182,
},
["Ox Initiate's Pledge"] = {
225185,
},
["Squire's Oath"] = {
225186,
},
["Acolyte's Vows"] = {
225187,
},
["Bandit Wanted Poster"] = {
225188,
},
["Earthen Mark"] = {
225189,
},
["Runed Aspirant's Band"] = {
225190,
},
["Benax"] = {
225200,
},
["Food Fusion"] = {
225405,
225406,
},
["Town Portal: Shala'nir"] = {
225428,
},
["Town Portal: Sashj'tar"] = {
225434,
},
["Town Portal: Kal'delar"] = {
225435,
},
["Town Portal: Faronaar"] = {
225436,
},
["Town Portal: Lian'tril"] = {
225440,
},
["Extract Blood of Sargeras"] = {
225443,
},
["Charge Spellbomb"] = {
225513,
},
["Glyph of the Doe"] = {
225531,
},
["Glyph of Autumnal Bloom"] = {
225534,
},
["Badge of Honor"] = {
225567,
},
["Thal'kiel's Chatter - Skull Summon"] = {
225633,
225634,
225636,
225639,
225640,
225641,
},
["Squirky"] = {
225663,
1294165,
},
["Improved Quality"] = {
225669,
},
["Promises of N'ero"] = {
225683,
},
["Stuffed Murloc Souvenir"] = {
225688,
},
["Leyfeather Hippogryph"] = {
225765,
},
["Extra Thick Mojo"] = {
225798,
},
["Create Mana Basin"] = {
225819,
},
["Create Arcano-Shower"] = {
225821,
},
["Deploy Light Globe"] = {
225824,
},
["Opening Powder Box"] = {
225828,
},
["Nightglow Wisp"] = {
225832,
},
["Waking Dream"] = {
278513,
},
["Mass Prospect Leystone"] = {
225902,
},
["Mass Prospect Felslate"] = {
225904,
},
["Angry Post"] = {
226040,
},
["Shivarran Symmetry"] = {
226045,
},
["Happy Post"] = {
226047,
},
["Thoughtful Post"] = {
226048,
},
["Vial of Green Goo"] = {
226175,
},
["Codex of the Tranquil Mind"] = {
226241,
226248,
227239,
227240,
},
["Mighty Mess Remover"] = {
226267,
},
["Lost Research Notes"] = {
226297,
},
["Powered Module"] = {
226310,
},
["Soul Flame of Fortification"] = {
226322,
},
["Soul Flame of Alacrity"] = {
226325,
},
["Soul Flame of Insight"] = {
226326,
},
["Soul Flame of Rejuvenation"] = {
226327,
},
["Soul Flame of Castigation"] = {
226329,
},
["Wondrous Wisdomball"] = {
226682,
},
["Downfall"] = {
226812,
},
["Rescued Fawn"] = {
226813,
},
["Magnetized Blasting Cap Launcher"] = {
226841,
},
["Ley Spark"] = {
231941,
},
["Neutralize Anomalous Energies"] = {
227039,
},
["Tome of the Tranquil Mind"] = {
227043,
},
["Legionnaire Murky"] = {
227051,
},
["Knight-Captain Murky"] = {
227052,
},
["Charged Spellbomb"] = {
227092,
},
["Snowfang"] = {
227093,
},
["Flight Master's Whistle"] = {
248906,
253937,
},
["Opening Hand"] = {
227388,
233428,
},
["New Growth"] = {
227409,
},
["Love Potion No. 13"] = {
227412,
},
["Mana Infuse"] = {
227414,
},
["Flame Gale"] = {
231952,
},
["Tome of the Clear Mind"] = {
227561,
},
["Codex of the Clear Mind"] = {
227562,
227564,
},
["Mana Divining Stone"] = {
227723,
},
["Shimmering Ancient Mana Cluster"] = {
227729,
},
["Thunder Ritual"] = {
230222,
},
["Six-Feather Fan"] = {
227868,
},
["Gjallar's Horn"] = {
227953,
},
["Arcadian War Turtle"] = {
227956,
},
["Igneous Flameling"] = {
227964,
},
["Vindictive Gladiator's Storm Dragon"] = {
227986,
},
["Fearless Gladiator's Storm Dragon"] = {
227988,
},
["Cruel Gladiator's Storm Dragon"] = {
227989,
},
["Ferocious Gladiator's Storm Dragon"] = {
227991,
},
["Fierce Gladiator's Storm Dragon"] = {
227994,
},
["Dominant Gladiator's Storm Dragon"] = {
227995,
},
["Boon of the Nether"] = {
228139,
},
["Observing the Cosmos"] = {
228140,
},
["Marfisi's Giant Censer"] = {
228141,
},
["Arcane Tablet of Falanaar"] = {
228211,
241228,
},
["Solving Puzzle"] = {
228214,
},
["Collecting Sample"] = {
228271,
},
["Personal Egg"] = {
228290,
},
["Krota's Shield"] = {
228323,
},
["Glyph of Falling Thunder"] = {
228381,
},
["Falling Thunder"] = {
228379,
},
["Mark of the Heavy Hide"] = {
228402,
228403,
228404,
},
["Mark of the Ancient Priestess"] = {
228408,
228409,
228410,
},
["Mark of the Trained Soldier"] = {
228405,
228406,
228407,
},
["Access to the Ruins of Falanaar"] = {
228411,
},
["Stabilized Energy"] = {
228450,
},
["Taste of Mana"] = {
228461,
},
["Signet of Melandrus"] = {
228462,
},
["Brysngamen, Torc of Helheim"] = {
228463,
},
["Shards of Power"] = {
228467,
228468,
},
["Flaming Demonheart"] = {
228483,
},
["Shadowy Demonheart"] = {
228484,
},
["Coercive Demonheart"] = {
228485,
},
["Whispering Demonheart"] = {
228486,
},
["Immense Demonheart"] = {
228487,
},
["Display Sigil"] = {
228886,
},
["Darkwater Skate"] = {
228919,
},
["Aargoss Talking Head"] = {
229016,
},
["Imbued Silkweave Bag"] = {
229041,
229043,
229045,
},
["Dreadmaw"] = {
229090,
},
["Snobold Runt"] = {
229091,
},
["Nerubian Swarmer"] = {
229092,
},
["Magma Rageling"] = {
229093,
},
["Ironbound Proto-Whelp"] = {
229094,
},
["Runeforged Servitor"] = {
229095,
},
["Sanctum Cub"] = {
229096,
},
["Winter Rageling"] = {
229097,
},
["Snaplasher"] = {
229098,
},
["G0-R41-0N Ultratonk"] = {
229099,
},
["Creeping Tentacle"] = {
229100,
},
["Boneshard"] = {
229101,
},
["Blightbreath"] = {
229103,
},
["Soulbroken Whelpling"] = {
229104,
},
["Drudge Ghoul"] = {
229105,
},
["Wicked Soul"] = {
229106,
},
["High Noon"] = {
278505,
},
["Planting Ward"] = {
229170,
},
["Vantus Rune: Odyn"] = {
229174,
229177,
229180,
229183,
},
["Vantus Rune: Guarm"] = {
229175,
229178,
229181,
229184,
},
["Vantus Rune: Helya"] = {
229176,
229179,
229182,
229185,
},
["Potion of Prolonged Power"] = {
229206,
229217,
229218,
229220,
},
["Throw Telemancy Orb"] = {
229213,
230839,
231094,
},
["Grant Order Resources (200)"] = {
229238,
},
["Wyrmtongue Disguise"] = {
229332,
231046,
},
["7.1 - Class Hall - Build Troop - Moroes - Random Dinner Guest"] = {
229338,
},
["Ban-Lu, Grandmaster's Companion"] = {
229385,
},
["Huntmaster's Loyal Wolfhawk"] = {
229386,
},
["Deathlord's Vilebrood Vanquisher"] = {
229387,
},
["Battlelord's Bloodthirsty War Wyrm"] = {
229388,
},
["Arm Rebellious Citizen"] = {
233234,
},
["Huntmaster's Fierce Wolfhawk"] = {
229438,
},
["Huntmaster's Dire Wolfhawk"] = {
229439,
},
["Vicious War Bear"] = {
229486,
229487,
},
["Royalty"] = {
303348,
},
["Midnight"] = {
229499,
},
["Vicious War Lion"] = {
229512,
},
["Lighting"] = {
291372,
},
["Extend Hatchling Duration"] = {
229709,
},
["Arcane Nullification"] = {
229751,
},
["Activate Arachnodrone"] = {
229833,
},
["Oil-Stained"] = {
229868,
},
["Drudge Fluid"] = {
229836,
},
["Big Red Rays"] = {
229837,
},
["Ensemble: Blackened Defias Armor"] = {
229863,
},
["Rumble Card: Grief Warden"] = {
229936,
},
["Rumble Card: Penguin Stampede"] = {
229955,
},
["Rumble Card: Battle of the Brew"] = {
229956,
},
["Rumble Card: Senya"] = {
229957,
},
["Rumble Card: Rumble 05"] = {
229959,
},
["Rumble Card: Rumble 06"] = {
229960,
},
["Rumble Card: Rumble 07"] = {
229962,
},
["Rumble Card: Rumble 08"] = {
229963,
},
["Helya's Horn"] = {
229991,
},
["Cruel Garrote"] = {
230011,
},
["Brawler's Potion of Prolonged Power"] = {
230039,
},
["Spiced Falcosaur Omelet"] = {
230046,
},
["Feathered Luffa"] = {
230047,
},
["Luffa Scrub"] = {
230048,
},
["Falcosaur Frenzy"] = {
230400,
},
["Dinner Bell"] = {
230101,
239990,
},
["Guardian's Familiar"] = {
230121,
},
["Legion's Gaze"] = {
230150,
},
["Initiating Test"] = {
230193,
230492,
},
["Create Blackrock Ruby"] = {
230264,
},
["Lava Skin"] = {
230286,
},
["Blazing Ember Bling"] = {
230295,
},
["Ivory Talon"] = {
230357,
},
["Mark of Prey"] = {
230381,
},
["Hunted"] = {
1235030,
},
["Build Nest"] = {
230387,
},
["Regurgitated Leaf"] = {
230396,
},
["Ivory Feather"] = {
230398,
},
["Ivory Hawkstrider"] = {
230401,
},
["Dutiful Squire"] = {
230443,
},
["Dutiful Gruntling"] = {
230444,
},
["Break Down Darkspear"] = {
230467,
},
["Tracking Quest"] = {
1221476,
},
["Brawler's Burly Basilisk"] = {
230844,
},
["Drums of the Mountain"] = {
230935,
230936,
230954,
230955,
},
["Arcanist's Manasaber"] = {
230987,
},
["Vicious War Scorpion"] = {
230988,
},
["Leysight Spectacles"] = {
230998,
},
["Torn Sack of Pet Supplies"] = {
231015,
},
["Albino Buzzard"] = {
231017,
},
["Purple Blossom"] = {
231129,
},
["Tiny Pack"] = {
231142,
},
["Dirty Spoon"] = {
231143,
},
["Fake Teeth"] = {
231144,
},
["Command Withered"] = {
231207,
},
["Sun Darter Hatchling"] = {
231215,
},
["Summon Memory Cube"] = {
231375,
},
["Small Charm of Life"] = {
231415,
1239923,
},
["Small Charm of Inertia"] = {
231422,
1239918,
},
["Charm of Strength"] = {
231423,
1239916,
},
["Charm of Dexterity"] = {
231424,
1239914,
},
["Smoldering Ember Wyrm"] = {
231428,
},
["Shadowblade's Murderous Omen"] = {
231434,
},
["Highlord's Golden Charger"] = {
231435,
},
["Archdruid's Lunarwing Form"] = {
231437,
},
["Farseer's Raging Tempest"] = {
231442,
},
["Class Hall - Brawlers - Fight 01 - Overmax Reward Credit"] = {
231494,
},
["Serpent's Grand Charm"] = {
231502,
1239911,
},
["Stalwart's Grand Charm"] = {
231503,
1239905,
},
["Town Portal"] = {
231504,
231505,
350944,
471236,
1277185,
},
["Charm of Venom"] = {
231510,
},
["Shadowblade's Lethal Omen"] = {
231523,
},
["Shadowblade's Baneful Omen"] = {
231524,
},
["Shadowblade's Crimson Omen"] = {
231525,
},
["Highlord's Vengeful Charger"] = {
231587,
},
["Highlord's Vigilant Charger"] = {
231588,
},
["Highlord's Valorous Charger"] = {
231589,
},
["Chest Armor Bonus"] = {
231626,
},
["Horn of the Frostwyrm"] = {
363344,
},
["Ensemble: Vestment of the Chosen Dead"] = {
231638,
231671,
231672,
231673,
},
["Simulate Life"] = {
231649,
},
["Ensemble: Garb of the Chosen Dead"] = {
231674,
231675,
231676,
231677,
1218722,
1218723,
1218724,
1218725,
},
["Ensemble: Chains of the Chosen Dead"] = {
231678,
231679,
231680,
231681,
1218726,
1218727,
1218728,
1218729,
},
["Ensemble: Funerary Plate of the Chosen Dead"] = {
231683,
231684,
231685,
231686,
1218730,
1218731,
1218732,
1218733,
},
["Crown Co. \"Kure-Everything\" Tonic"] = {
231784,
},
["Mana Spark"] = {
231939,
},
["Fluctuating Arc Capacitor"] = {
231943,
},
["Chest of the Foreseen"] = {
231953,
},
["Gloves of the Foreseen"] = {
231954,
},
["Helm of the Foreseen"] = {
231955,
},
["Leggings of the Foreseen"] = {
231956,
},
["Shoulders of the Foreseen"] = {
231957,
},
["Cloak of the Foreseen"] = {
231958,
},
["Class Hall - Brawlers - Fight 02 - Overmax Reward Credit"] = {
231979,
},
["Class Hall - Brawlers - Fight 03 - Overmax Reward Credit"] = {
231991,
},
["Glyph of the Trusted Steed"] = {
232275,
},
["Trusted Steed"] = {
231997,
},
["Class Hall - Brawlers - Fight 04 - Overmax Reward Credit"] = {
232002,
},
["Class Hall - Brawlers - Intro - Reward Credit"] = {
232010,
},
["Heroic Resolve"] = {
232043,
},
["Give Fruit"] = {
232112,
},
["Strange Ball of Energy"] = {
232195,
},
["Burying"] = {
463196,
},
["Twelve-String Guitar"] = {
232592,
},
["Binding Diabolic Tome"] = {
232323,
},
["Primal Flamesaber"] = {
232405,
},
["Sound the Mrgrglhjorn"] = {
232454,
},
["Time Ripple"] = {
232491,
},
["Flame Absorption"] = {
232498,
},
["Abyss Worm"] = {
232519,
},
["Vicious War Turtle"] = {
232523,
232525,
},
["Soul Prism of the Illidari"] = {
232607,
},
["Wooden Pepe Bobber"] = {
232613,
},
["Rodent of Usual Size"] = {
232648,
},
["Crackers"] = {
232867,
},
["Pinky Out"] = {
233027,
},
["Corpse Containment"] = {
233029,
},
["Champion's Salute"] = {
233069,
},
["Uncertain Reminder"] = {
234814,
},
["Leyscale Koi"] = {
233232,
},
["Glyph of Twilight Bloom"] = {
233278,
},
["Twilight Bloom"] = {
233277,
},
["Damp Pet Supplies"] = {
233325,
},
["Everliving Spore"] = {
233331,
},
["Cavern Moccasin"] = {
233333,
},
["Young Venomfang"] = {
233335,
},
["Leywoven Flying Carpet"] = {
233364,
},
["Apply Counteragent"] = {
233438,
},
["Mists Timewalking Marker"] = {
233495,
},
["Ensemble: Dreadful Gladiator's Chain Armor"] = {
233578,
},
["Ensemble: Dreadful Gladiator's Dragonhide Armor"] = {
233580,
},
["Ensemble: Dreadful Gladiator's Dreadplate Set"] = {
233588,
},
["Red Dragon Head Costume"] = {
233594,
},
["Red Dragon Body Costume"] = {
233598,
},
["Red Dragon Tail Costume"] = {
233599,
},
["Ensemble: Dreadful Gladiator's Felweave Armor"] = {
233602,
},
["Ensemble: Dreadful Gladiator's Ironskin Armor"] = {
233603,
},
["Ensemble: Dreadful Gladiator's Leather Armor"] = {
233604,
},
["Ensemble: Dreadful Gladiator's Plate Set"] = {
233605,
},
["Ensemble: Dreadful Gladiator's Ringmail Armor"] = {
233606,
},
["Ensemble: Dreadful Gladiator's Satin Armor"] = {
233607,
},
["Ensemble: Dreadful Gladiator's Scaled Set"] = {
233608,
},
["Ensemble: Dreadful Gladiator's Silk Armor"] = {
233609,
},
["Ensemble: Grievous Gladiator's Chain Armor"] = {
233610,
233611,
},
["Ensemble: Grievous Gladiator's Dragonhide Armor"] = {
233612,
233651,
},
["Ensemble: Grievous Gladiator's Dreadplate Set"] = {
233613,
233653,
},
["Ensemble: Grievous Gladiator's Felweave Armor"] = {
233615,
233654,
},
["Ensemble: Grievous Gladiator's Ironskin Armor"] = {
233617,
233655,
},
["Ensemble: Grievous Gladiator's Leather Armor"] = {
233618,
233656,
},
["Ensemble: Grievous Gladiator's Plate Set"] = {
233624,
233657,
},
["Ensemble: Grievous Gladiator's Ringmail Armor"] = {
233625,
233658,
},
["Ensemble: Grievous Gladiator's Satin Armor"] = {
233628,
233659,
},
["Ensemble: Grievous Gladiator's Scaled Set"] = {
233630,
233660,
},
["Ensemble: Grievous Gladiator's Silk Armor"] = {
233632,
233662,
},
["Dibbler"] = {
233647,
},
["Naxxy"] = {
233649,
},
["Hearthy"] = {
233650,
},
["Trashy"] = {
233805,
},
["Horde War Effort Credit"] = {
233814,
},
["Coilskar Brute - Build Troop"] = {
233865,
},
["Grimtotem Warrior - Build Troop"] = {
233875,
},
["Lucky Rabbits Foot"] = {
233893,
},
["Kam Xi'raff"] = {
233978,
281457,
},
["Fel Expulsion"] = {
234003,
},
["Throw Abyssal Crest"] = {
234024,
},
["Unbound Chaos"] = {
275144,
},
["Barbed Rebuke"] = {
234106,
},
["Shame"] = {
234109,
},
["Swelter"] = {
234110,
},
["Twilight Cultist Robe"] = {
234182,
},
["Twilight Cultist Cowl"] = {
234184,
},
["Twilight Cultist Mantle"] = {
234185,
},
["Open Legion Cage"] = {
234410,
},
["Boating"] = {
234449,
},
["Commendation of The Klaxxi"] = {
234502,
},
["Commendation of the Shado-Pan"] = {
234503,
},
["Commendation of the Golden Lotus"] = {
234504,
},
["Commendation of The August Celestials"] = {
234505,
},
["Commendation of the Sunreaver Onslaught"] = {
234506,
},
["Commendation of the Kirin Tor Offensive"] = {
234507,
},
["Commendation of The Tillers"] = {
234509,
},
["Commendation of the Order of the Cloud Serpent"] = {
234510,
},
["Commendation of the Dominance Offensive"] = {
234511,
},
["Commendation of Operation: Shieldwall"] = {
234512,
},
["Commendation of the Shado-Pan Assault"] = {
234513,
},
["Commendation of The Anglers"] = {
234514,
},
["Commendation of Emperor Shaohao"] = {
234515,
},
["Infinite Hatchling"] = {
234555,
},
["Paradox Spirit"] = {
234556,
},
["Shipwrighting"] = {
234647,
},
["Saruan's Resolve"] = {
234653,
},
["Rammal's Ulterior Motive"] = {
234710,
},
["Ensemble: Prideful Gladiator's Chain Armor"] = {
234729,
234753,
},
["Ensemble: Prideful Gladiator's Dragonhide Armor"] = {
234732,
234754,
},
["Ensemble: Prideful Gladiator's Dreadplate Set"] = {
234733,
234757,
},
["Ensemble: Prideful Gladiator's Felweave Armor"] = {
234735,
234759,
},
["Ensemble: Prideful Gladiator's Ironskin Armor"] = {
234738,
234760,
},
["Ensemble: Prideful Gladiator's Leather Armor"] = {
234739,
234766,
},
["Ensemble: Prideful Gladiator's Plate Set"] = {
234748,
234767,
},
["Ensemble: Prideful Gladiator's Ringmail Armor"] = {
234749,
234768,
},
["Ensemble: Prideful Gladiator's Satin Armor"] = {
234750,
234769,
},
["Ensemble: Prideful Gladiator's Scaled Set"] = {
234751,
234770,
},
["Ensemble: Prideful Gladiator's Silk Armor"] = {
234752,
234771,
},
["Imbuing"] = {
417962,
},
["Dino Mojo"] = {
234781,
},
["Maraad's Dying Breath"] = {
234848,
340458,
},
["Ensemble: Tyrannical Gladiator's Chain Armor"] = {
234883,
234924,
},
["Ensemble: Tyrannical Gladiator's Dragonhide Armor"] = {
234887,
234925,
},
["Ensemble: Tyrannical Gladiator's Dreadplate Set"] = {
234907,
234926,
},
["Ensemble: Tyrannical Gladiator's Felweave Armor"] = {
234909,
234927,
},
["Ensemble: Tyrannical Gladiator's Satin Armor"] = {
234910,
234934,
},
["Ensemble: Tyrannical Gladiator's Ironskin Armor"] = {
234911,
234928,
},
["Ensemble: Tyrannical Gladiator's Leather Armor"] = {
234912,
234930,
},
["Ensemble: Tyrannical Gladiator's Plate Set"] = {
234918,
234932,
},
["Ensemble: Tyrannical Gladiator's Ringmail Armor"] = {
234919,
234933,
},
["Ensemble: Tyrannical Gladiator's Scaled Set"] = {
234921,
234935,
},
["Ensemble: Tyrannical Gladiator's Silk Armor"] = {
234923,
234936,
},
["Ensemble: Malevolent Gladiator's Silk Armor"] = {
234940,
},
["Ensemble: Malevolent Gladiator's Scaled Set"] = {
234942,
},
["Ensemble: Malevolent Gladiator's Plate Set"] = {
234943,
},
["Ensemble: Malevolent Gladiator's Ironskin Armor"] = {
234945,
},
["Ensemble: Malevolent Gladiator's Leather Armor"] = {
234948,
},
["Ensemble: Malevolent Gladiator's Dragonhide Armor"] = {
234949,
},
["Ensemble: Malevolent Gladiator's Satin Armor"] = {
234950,
},
["Ensemble: Malevolent Gladiator's Felweave Armor"] = {
234951,
},
["Ensemble: Malevolent Gladiator's Ringmail Armor"] = {
234952,
},
["Ensemble: Malevolent Gladiator's Dreadplate Set"] = {
234953,
},
["Ensemble: Malevolent Gladiator's Chain Armor"] = {
234954,
},
["Wand of Dispelling"] = {
234966,
},
["Iron Protection"] = {
235003,
},
["Price of Progress"] = {
235011,
},
["Melon-choly"] = {
235015,
},
["Fermenting Furuncle"] = {
235017,
},
["Master Assassin's Initiative"] = {
235022,
},
["X'oni's Caress"] = {
235039,
},
["The Emperor's Capacitor"] = {
235053,
},
["Arsenal: Malevolent Gladiator's Weapons"] = {
235129,
},
["Arsenal: Tyrannical Gladiator's Weapons"] = {
235134,
235135,
},
["Arsenal: Prideful Gladiator's Weapons"] = {
235137,
235141,
},
["Arsenal: Grievous Gladiator's Weapons"] = {
235142,
235144,
},
["Archimonde's Hatred Reborn"] = {
235169,
},
["Ice Time"] = {
235227,
},
["Sporeggium"] = {
235258,
},
["Pungent Truffle"] = {
235260,
1232260,
},
["Fungal Lifestalk"] = {
235265,
},
["Rimecap"] = {
235269,
},
["Gravity Spiral"] = {
235273,
},
["Sack of Healing Spores"] = {
235292,
},
["Anvil & Stave"] = {
235300,
},
["Summon Shelly"] = {
364255,
},
["Spirit of the Darkness Flame"] = {
235524,
337541,
},
["Death March"] = {
235556,
},
["Skullflower's Haemostasis"] = {
235558,
},
["Ride Brute"] = {
235570,
},
["Chilled Heart"] = {
235592,
},
["Consort's Cold Core"] = {
235605,
},
["Key"] = {
235627,
},
["MKII Gyroscopic Stabilizer"] = {
235691,
},
["Mark of the Master"] = {
235695,
235699,
235703,
},
["Mark of the Versatile"] = {
235696,
235700,
235704,
},
["Mark of the Quick"] = {
235697,
235701,
235705,
},
["Mark of the Deadly"] = {
235698,
235702,
235706,
},
["Shelter of Rin"] = {
235719,
281301,
},
["The Mantle of Command"] = {
235721,
},
["Boon of the Builder"] = {
235731,
},
["Tailored Skullblasters"] = {
235753,
},
["Rugged Skullblasters"] = {
235754,
},
["Chain Skullblasters"] = {
235755,
},
["Heavy Skullblasters"] = {
235756,
},
["Sturdy Love Fool"] = {
235759,
},
["Darkspore Mana Ray"] = {
235764,
},
["Rechargeable Reaves Battery"] = {
235775,
},
["Boon of the Zookeeper"] = {
235794,
},
["Pyrotex Ignition Cloth"] = {
235940,
},
["Velen's Future Sight"] = {
235966,
},
["Kil'jaeden's Burning Wish"] = {
235991,
236062,
},
["Ashes to Dust"] = {
236106,
},
["Reap and Sow"] = {
236114,
281494,
},
["Lessons of Space-Time"] = {
236174,
281496,
},
["Wakener's Loyalty"] = {
236199,
281495,
},
["Soul Rot"] = {
440348,
},
["Portable Yak Wash"] = {
236284,
},
["Tylarr Gronnden"] = {
236285,
},
["Butcher's Bone Apron"] = {
236447,
},
["Oakheart's Puny Quods"] = {
236478,
},
["Discover A Tale of Odyn"] = {
236495,
},
["Discover A Tale of the Valarjar"] = {
236508,
},
["Zeks Exterminatus"] = {
236545,
},
["7.2 Class Hall - Maximillian - Aqcuisition - Kickoff - Pickup Item"] = {
236779,
},
["Returning"] = {
292764,
},
["Bloodbrood Whelpling"] = {
237250,
},
["Frostbrood Whelpling"] = {
237251,
},
["Vilebrood Whelpling"] = {
237252,
},
["Dune Scavenger"] = {
237286,
},
["Alabaster Hyena"] = {
237287,
},
["Reins of the Onyx War Hyena"] = {
237288,
},
["Flicker"] = {
1272852,
},
["Ensemble: Vindictive Combatant's Silk Armor"] = {
237402,
237404,
},
["Ensemble: Vindictive Combatant's Scaled Set"] = {
237405,
237406,
},
["Ensemble: Vindictive Combatant's Satin Armor"] = {
237407,
237408,
},
["Ensemble: Vindictive Combatant's Ringmail Armor"] = {
237409,
237410,
},
["Ensemble: Vindictive Combatant's Plate Set"] = {
237411,
237412,
},
["Ensemble: Vindictive Combatant's Leather Armor"] = {
237413,
237414,
},
["Ensemble: Vindictive Combatant's Ironskin Armor"] = {
237415,
237416,
},
["Ensemble: Vindictive Combatant's Felweave Armor"] = {
237417,
237418,
},
["Ensemble: Vindictive Combatant's Dreadplate Set"] = {
237419,
237420,
},
["Ensemble: Vindictive Combatant's Dragonhide Armor"] = {
237421,
237422,
},
["Ensemble: Vindictive Combatant's Chain Armor"] = {
237423,
237424,
},
["Ensemble: Vindictive Gladiator's Felweave Armor"] = {
237425,
237426,
},
["Ensemble: Vindictive Gladiator's Satin Armor"] = {
237427,
237428,
},
["Ensemble: Vindictive Gladiator's Silk Armor"] = {
237429,
237430,
},
["Ensemble: Vindictive Gladiator's Leather Armor"] = {
237431,
237432,
},
["Ensemble: Vindictive Gladiator's Ironskin Armor"] = {
237433,
237434,
},
["Ensemble: Vindictive Gladiator's Dragonhide Armor"] = {
237435,
237436,
},
["Ensemble: Vindictive Gladiator's Chain Armor"] = {
237437,
237438,
},
["Ensemble: Vindictive Gladiator's Ringmail Armor"] = {
237439,
237440,
},
["Ensemble: Vindictive Gladiator's Scaled Set"] = {
237441,
237442,
},
["Ensemble: Vindictive Gladiator's Dreadplate Set"] = {
237443,
237444,
},
["Ensemble: Vindictive Gladiator's Plate Set"] = {
237445,
237446,
},
["Ensemble: Fearless Combatant's Cloth Armor"] = {
237451,
237452,
},
["Ensemble: Fearless Combatant's Plate Set"] = {
237455,
237456,
},
["Ensemble: Fearless Combatant's Leather Armor"] = {
237457,
237458,
},
["Ensemble: Fearless Combatant's Mail Armor"] = {
237467,
237468,
},
["Ensemble: Fearless Gladiator's Felweave Armor"] = {
237469,
237470,
},
["Ensemble: Fearless Gladiator's Satin Armor"] = {
237471,
237472,
},
["Ensemble: Fearless Gladiator's Silk Armor"] = {
237473,
237474,
},
["Ensemble: Fearless Gladiator's Leather Armor"] = {
237475,
237476,
},
["Ensemble: Fearless Gladiator's Ironskin Armor"] = {
237477,
237478,
},
["Ensemble: Fearless Gladiator's Dragonhide Armor"] = {
237479,
237480,
},
["Ensemble: Fearless Gladiator's Chain Armor"] = {
237481,
237482,
},
["Ensemble: Fearless Gladiator's Ringmail Armor"] = {
237483,
237484,
},
["Ensemble: Fearless Gladiator's Scaled Set"] = {
237485,
237486,
},
["Ensemble: Fearless Gladiator's Dreadplate Set"] = {
237487,
237488,
},
["Ensemble: Fearless Gladiator's Plate Set"] = {
237489,
237490,
},
["Ensemble: Elite Fearless Gladiator's Felweave Armor"] = {
237491,
237492,
},
["Ensemble: Elite Fearless Gladiator's Satin Armor"] = {
237493,
237494,
},
["Ensemble: Elite Fearless Gladiator's Silk Armor"] = {
237495,
237496,
},
["Ensemble: Elite Fearless Gladiator's Leather Armor"] = {
237497,
237498,
},
["Ensemble: Elite Fearless Gladiator's Ironskin Armor"] = {
237499,
237500,
},
["Ensemble: Elite Fearless Gladiator's Dragonhide Armor"] = {
237501,
237502,
},
["Ensemble: Elite Fearless Gladiator's Chain Armor"] = {
237503,
237504,
},
["Ensemble: Elite Fearless Gladiator's Ringmail Armor"] = {
237505,
237506,
},
["Ensemble: Elite Fearless Gladiator's Scaled Set"] = {
237507,
237508,
},
["Ensemble: Elite Fearless Gladiator's Dreadplate Set"] = {
237509,
237510,
},
["Ensemble: Elite Fearless Gladiator's Plate Set"] = {
237511,
237512,
},
["Ensemble: Elite Fearless Gladiator's Felskin Armor"] = {
237513,
237514,
},
["Ensemble: Elite Vindictive Gladiator's Felweave Armor"] = {
237515,
237516,
},
["Ensemble: Elite Vindictive Gladiator's Satin Armor"] = {
237517,
237518,
},
["Ensemble: Elite Vindictive Gladiator's Silk Armor"] = {
237519,
237520,
},
["Ensemble: Elite Vindictive Gladiator's Leather Armor"] = {
237521,
237522,
},
["Ensemble: Elite Vindictive Gladiator's Ironskin Armor"] = {
237523,
237524,
},
["Ensemble: Elite Vindictive Gladiator's Dragonhide Armor"] = {
237525,
237526,
},
["Ensemble: Elite Vindictive Gladiator's Chain Armor"] = {
237527,
237528,
},
["Ensemble: Elite Vindictive Gladiator's Ringmail Armor"] = {
237529,
237530,
},
["Ensemble: Elite Vindictive Gladiator's Scaled Set"] = {
237531,
237532,
},
["Ensemble: Elite Vindictive Gladiator's Dreadplate Set"] = {
237533,
237534,
},
["Ensemble: Elite Vindictive Gladiator's Plate Set"] = {
237535,
237536,
},
["Ensemble: Elite Vindictive Gladiator's Felskin Armor"] = {
237537,
237538,
},
["Ensemble: Vindictive Combatant's Felskin Armor"] = {
237539,
237540,
},
["Ensemble: Vindictive Gladiator's Felskin Armor"] = {
237541,
237542,
},
["Ensemble: Fearless Gladiator's Felskin Armor"] = {
237545,
237546,
},
["Vantus Rune: Fallen Avatar"] = {
237820,
},
["Vantus Rune: Goroth"] = {
237821,
},
["Vantus Rune: Sisters of the Moon"] = {
237822,
},
["Vantus Rune: Maiden of Vigilance"] = {
237823,
},
["Vantus Rune: Harjatan"] = {
237824,
},
["Vantus Rune: Kil'jaeden"] = {
237825,
},
["Vantus Rune: Mistress Sassz'ine"] = {
237826,
},
["Vantus Rune: The Desolate Host"] = {
237827,
},
["Vantus Rune: Demonic Inquisition"] = {
237828,
},
["Valorous Healing Potion"] = {
237875,
},
["Valorous Potion of Armor"] = {
237876,
},
["Executioner's Precision"] = {
272866,
},
["Create Item"] = {
238151,
238153,
238154,
238155,
238156,
238157,
238158,
238159,
238160,
238161,
238162,
238163,
238164,
238165,
238166,
238167,
238168,
238169,
238170,
238171,
238172,
238173,
238174,
238175,
238176,
238177,
238178,
238179,
238180,
238181,
238182,
238183,
238184,
238185,
238186,
238187,
238188,
238189,
238190,
238191,
238192,
238193,
238194,
238195,
238196,
238197,
238198,
238199,
238200,
238201,
238202,
238203,
238204,
238205,
238206,
238207,
238208,
238209,
238210,
238211,
238212,
238213,
238214,
238219,
238220,
238221,
238222,
238227,
238228,
238229,
238230,
238231,
238232,
238236,
238237,
238238,
238239,
238242,
238243,
238254,
238255,
238256,
238257,
238258,
238259,
238260,
238261,
238262,
238263,
238264,
238265,
238266,
238267,
238268,
238269,
238270,
238271,
238272,
238273,
238274,
238275,
238276,
238277,
238279,
238281,
238282,
238283,
238284,
238285,
238286,
238287,
238288,
238289,
238292,
238296,
238297,
238298,
239581,
239583,
239584,
239586,
239587,
239589,
239590,
239591,
239592,
239596,
239597,
239598,
239599,
239600,
239601,
239602,
239603,
239604,
239605,
239606,
239607,
239608,
239609,
239610,
239611,
239612,
239613,
239614,
239615,
239616,
239617,
239618,
239619,
239620,
239621,
239622,
243727,
243728,
243729,
243730,
243731,
243732,
243733,
243734,
243735,
243736,
243738,
243740,
243741,
243742,
243743,
243744,
243745,
243746,
244352,
244353,
244354,
244355,
244356,
244357,
244358,
244359,
244360,
244363,
244365,
244367,
244369,
244370,
244372,
244374,
244375,
244376,
244377,
244378,
244379,
244423,
244424,
244425,
244426,
244427,
244428,
244429,
244430,
244431,
244432,
244434,
244435,
244436,
244437,
244438,
449788,
},
["Test Insignia"] = {
238308,
},
["Netherlord's Brimstone Wrathsteed"] = {
238452,
},
["Netherlord's Accursed Wrathsteed"] = {
238454,
},
["Dreadstone"] = {
238498,
},
["Fel Barbs"] = {
238524,
},
["Grease the Gears"] = {
238534,
},
["Vantus Rune: Tomb of Sargeras"] = {
238555,
238577,
238578,
238579,
},
["IAQ Looting"] = {
238640,
},
["Ensemble: Cataclysmic Gladiator's Felweave Armor"] = {
238704,
},
["Ensemble: Cataclysmic Gladiator's Satin Armor"] = {
238706,
},
["Ensemble: Cataclysmic Gladiator's Silk Armor"] = {
238708,
},
["Ensemble: Cataclysmic Gladiator's Leather Armor"] = {
238710,
},
["Ensemble: Cataclysmic Gladiator's Dragonhide Armor"] = {
238712,
},
["Ensemble: Cataclysmic Gladiator's Chain Armor"] = {
238714,
},
["Ensemble: Cataclysmic Gladiator's Ringmail Armor"] = {
238716,
},
["Ensemble: Cataclysmic Gladiator's Scaled Set"] = {
238718,
},
["Ensemble: Cataclysmic Gladiator's Dreadplate Set"] = {
238720,
},
["Ensemble: Cataclysmic Gladiator's Plate Set"] = {
238722,
},
["Ensemble: Elite Cataclysmic Gladiator's Felweave Armor"] = {
238724,
},
["Ensemble: Elite Cataclysmic Gladiator's Satin Armor"] = {
238726,
},
["Ensemble: Elite Cataclysmic Gladiator's Silk Armor"] = {
238728,
},
["Ensemble: Elite Cataclysmic Gladiator's Leather Armor"] = {
238730,
},
["Ensemble: Elite Cataclysmic Gladiator's Dragonhide Armor"] = {
238732,
},
["Ensemble: Elite Cataclysmic Gladiator's Chain Armor"] = {
238734,
},
["Ensemble: Elite Cataclysmic Gladiator's Ringmail Armor"] = {
238736,
},
["Ensemble: Elite Cataclysmic Gladiator's Scaled Set"] = {
238738,
},
["Ensemble: Elite Cataclysmic Gladiator's Dreadplate Set"] = {
238740,
},
["Ensemble: Elite Cataclysmic Gladiator's Plate Set"] = {
238742,
},
["Ensemble: Ruthless Gladiator's Felweave Armor"] = {
238744,
},
["Ensemble: Ruthless Gladiator's Satin Armor"] = {
238746,
},
["Ensemble: Ruthless Gladiator's Silk Armor"] = {
238748,
},
["Ensemble: Ruthless Gladiator's Leather Armor"] = {
238750,
},
["Ensemble: Ruthless Gladiator's Dragonhide Armor"] = {
238752,
},
["Ensemble: Ruthless Gladiator's Chain Armor"] = {
238754,
},
["Ensemble: Ruthless Gladiator's Ringmail Armor"] = {
238756,
},
["Ensemble: Ruthless Gladiator's Scaled Set"] = {
238758,
},
["Ensemble: Ruthless Gladiator's Dreadplate Set"] = {
238760,
},
["Ensemble: Ruthless Gladiator's Plate Set"] = {
238762,
},
["Ensemble: Elite Ruthless Gladiator's Felweave Armor"] = {
238764,
},
["Ensemble: Elite Ruthless Gladiator's Satin Armor"] = {
238766,
},
["Ensemble: Elite Ruthless Gladiator's Silk Armor"] = {
238768,
},
["Ensemble: Elite Ruthless Gladiator's Leather Armor"] = {
238770,
},
["Ensemble: Elite Ruthless Gladiator's Dragonhide Armor"] = {
238772,
},
["Ensemble: Elite Ruthless Gladiator's Chain Armor"] = {
238774,
},
["Ensemble: Elite Ruthless Gladiator's Ringmail Armor"] = {
238776,
},
["Ensemble: Elite Ruthless Gladiator's Scaled Set"] = {
238778,
},
["Ensemble: Elite Ruthless Gladiator's Dreadplate Set"] = {
238780,
},
["Ensemble: Elite Ruthless Gladiator's Plate Set"] = {
238782,
},
["Ensemble: Vicious Gladiator's Felweave Armor"] = {
238784,
},
["Ensemble: Vicious Gladiator's Satin Armor"] = {
238786,
},
["Ensemble: Vicious Gladiator's Silk Armor"] = {
238788,
},
["Ensemble: Vicious Gladiator's Leather Armor"] = {
238790,
},
["Ensemble: Vicious Gladiator's Dragonhide Armor"] = {
238792,
},
["Ensemble: Vicious Gladiator's Chain Armor"] = {
238794,
},
["Ensemble: Vicious Gladiator's Ringmail Armor"] = {
238796,
},
["Ensemble: Vicious Gladiator's Scaled Set"] = {
238798,
},
["Ensemble: Vicious Gladiator's Dreadplate Set"] = {
238800,
},
["Ensemble: Vicious Gladiator's Plate Set"] = {
238802,
},
["Ensemble: Bloodthirsty Gladiator's Felweave Armor"] = {
238804,
},
["Ensemble: Bloodthirsty Gladiator's Satin Armor"] = {
238806,
},
["Ensemble: Bloodthirsty Gladiator's Silk Armor"] = {
238808,
},
["Ensemble: Bloodthirsty Gladiator's Leather Armor"] = {
238810,
},
["Ensemble: Bloodthirsty Gladiator's Dragonhide Armor"] = {
238812,
},
["Ensemble: Bloodthirsty Gladiator's Chain Armor"] = {
238814,
},
["Ensemble: Bloodthirsty Gladiator's Ringmail Armor"] = {
238816,
},
["Ensemble: Bloodthirsty Gladiator's Scaled Set"] = {
238818,
},
["Ensemble: Bloodthirsty Gladiator's Dreadplate Set"] = {
238820,
},
["Ensemble: Bloodthirsty Gladiator's Plate Set"] = {
238822,
},
["Ensemble: Wrathful Gladiator's Felweave Armor"] = {
238824,
},
["Ensemble: Wrathful Gladiator's Satin Armor"] = {
238826,
},
["Ensemble: Wrathful Gladiator's Silk Armor"] = {
238828,
},
["Ensemble: Wrathful Gladiator's Leather Armor"] = {
238830,
},
["Ensemble: Wrathful Gladiator's Dragonhide Armor"] = {
238832,
},
["Ensemble: Wrathful Gladiator's Chain Armor"] = {
238834,
},
["Ensemble: Wrathful Gladiator's Ringmail Armor"] = {
238836,
},
["Ensemble: Wrathful Gladiator's Scaled Armor"] = {
238838,
},
["Ensemble: Wrathful Gladiator's Dreadplate Armor"] = {
238840,
},
["Ensemble: Wrathful Gladiator's Plate Armor"] = {
238842,
},
["Ensemble: Relentless Gladiator's Felweave Armor"] = {
238844,
},
["Ensemble: Relentless Gladiator's Satin Armor"] = {
238846,
},
["Ensemble: Relentless Gladiator's Silk Armor"] = {
238848,
},
["Ensemble: Relentless Gladiator's Leather Armor"] = {
238850,
},
["Ensemble: Relentless Gladiator's Dragonhide Armor"] = {
238852,
},
["Ensemble: Relentless Gladiator's Chain Armor"] = {
238854,
},
["Ensemble: Relentless Gladiator's Ringmail Armor"] = {
238856,
},
["Ensemble: Relentless Gladiator's Scaled Armor"] = {
238858,
},
["Ensemble: Relentless Gladiator's Dreadplate Armor"] = {
238860,
},
["Ensemble: Relentless Gladiator's Plate Armor"] = {
238862,
},
["Ensemble: Furious Gladiator's Felweave Armor"] = {
238864,
},
["Ensemble: Furious Gladiator's Satin Armor"] = {
238866,
},
["Ensemble: Furious Gladiator's Silk Armor"] = {
238868,
},
["Ensemble: Furious Gladiator's Leather Armor"] = {
238870,
},
["Ensemble: Furious Gladiator's Dragonhide Armor"] = {
238872,
},
["Ensemble: Furious Gladiator's Chain Armor"] = {
238874,
},
["Ensemble: Furious Gladiator's Ringmail Armor"] = {
238876,
},
["Ensemble: Furious Gladiator's Scaled Armor"] = {
238878,
},
["Ensemble: Furious Gladiator's Dreadplate Armor"] = {
238880,
},
["Ensemble: Furious Gladiator's Plate Armor"] = {
238882,
},
["Ensemble: Deadly Gladiator's Felweave Armor"] = {
238884,
},
["Ensemble: Deadly Gladiator's Satin Armor"] = {
238886,
},
["Ensemble: Deadly Gladiator's Silk Armor"] = {
238888,
},
["Ensemble: Deadly Gladiator's Leather Armor"] = {
238890,
},
["Ensemble: Deadly Gladiator's Dragonhide Armor"] = {
238892,
},
["Ensemble: Deadly Gladiator's Chain Armor"] = {
238894,
},
["Ensemble: Deadly Gladiator's Ringmail Armor"] = {
238896,
},
["Ensemble: Deadly Gladiator's Scaled Armor"] = {
238898,
},
["Ensemble: Deadly Gladiator's Dreadplate Armor"] = {
238900,
},
["Ensemble: Deadly Gladiator's Plate Armor"] = {
238902,
},
["Ensemble: Hateful Gladiator's Felweave Armor"] = {
238904,
},
["Ensemble: Hateful Gladiator's Satin Armor"] = {
238906,
},
["Ensemble: Hateful Gladiator's Silk Armor"] = {
238908,
},
["Ensemble: Hateful Gladiator's Leather Armor"] = {
238910,
},
["Ensemble: Hateful Gladiator's Dragonhide Armor"] = {
238912,
},
["Ensemble: Hateful Gladiator's Chain Armor"] = {
238914,
},
["Ensemble: Hateful Gladiator's Ringmail Armor"] = {
238916,
},
["Ensemble: Hateful Gladiator's Scaled Armor"] = {
238918,
},
["Ensemble: Hateful Gladiator's Dreadplate Armor"] = {
238920,
},
["Ensemble: Hateful Gladiator's Plate Armor"] = {
238922,
},
["Ensemble: Savage Gladiator's Felweave Armor"] = {
238924,
},
["Ensemble: Savage Gladiator's Satin Armor"] = {
238926,
},
["Ensemble: Savage Gladiator's Silk Armor"] = {
238928,
},
["Ensemble: Savage Gladiator's Leather Armor"] = {
238930,
},
["Ensemble: Savage Gladiator's Dragonhide Armor"] = {
238932,
},
["Ensemble: Savage Gladiator's Chain Armor"] = {
238934,
},
["Ensemble: Savage Gladiator's Ringmail Armor"] = {
238936,
},
["Ensemble: Savage Gladiator's Scaled Armor"] = {
238938,
},
["Ensemble: Savage Gladiator's Dreadplate Armor"] = {
238940,
},
["Ensemble: Savage Gladiator's Plate Armor"] = {
238942,
},
["Ensemble: Brutal Gladiator's Felweave Armor"] = {
238944,
},
["Ensemble: Brutal Gladiator's Satin Armor"] = {
238945,
},
["Ensemble: Brutal Gladiator's Silk Armor"] = {
238946,
},
["Ensemble: Brutal Gladiator's Leather Armor"] = {
238947,
},
["Ensemble: Brutal Gladiator's Dragonhide Armor"] = {
238948,
},
["Ensemble: Brutal Gladiator's Chain Armor"] = {
238949,
},
["Ensemble: Brutal Gladiator's Ringmail Armor"] = {
238950,
},
["Ensemble: Brutal Gladiator's Scaled Armor"] = {
238951,
},
["Ensemble: Brutal Gladiator's Dreadplate Armor"] = {
238952,
},
["Ensemble: Vengeful Gladiator's Felweave Armor"] = {
238954,
},
["Ensemble: Vengeful Gladiator's Satin Armor"] = {
238955,
},
["Ensemble: Vengeful Gladiator's Silk Armor"] = {
238956,
},
["Ensemble: Vengeful Gladiator's Leather Armor"] = {
238957,
},
["Ensemble: Vengeful Gladiator's Dragonhide Armor"] = {
238958,
},
["Ensemble: Vengeful Gladiator's Chain Armor"] = {
238959,
},
["Ensemble: Vengeful Gladiator's Ringmail Armor"] = {
238960,
},
["Ensemble: Vengeful Gladiator's Scaled Armor"] = {
238961,
},
["Ensemble: Vengeful Gladiator's Dreadplate Armor"] = {
238962,
},
["Ensemble: Vengeful Gladiator's Plate Armor"] = {
238963,
},
["Ensemble: Merciless Gladiator's Felweave Armor"] = {
238964,
},
["Ensemble: Merciless Gladiator's Satin Armor"] = {
238965,
},
["Ensemble: Merciless Gladiator's Silk Armor"] = {
238966,
},
["Ensemble: Merciless Gladiator's Leather Armor"] = {
238967,
},
["Ensemble: Merciless Gladiator's Dragonhide Armor"] = {
238968,
},
["Ensemble: Merciless Gladiator's Chain Armor"] = {
238969,
},
["Ensemble: Merciless Gladiator's Ringmail Armor"] = {
238970,
},
["Ensemble: Merciless Gladiator's Scaled Armor"] = {
238971,
},
["Ensemble: Merciless Gladiator's Dreadplate Armor"] = {
238972,
},
["Ensemble: Merciless Gladiator's Plate Armor"] = {
238973,
},
["Ensemble: Gladiator's Felweave Armor"] = {
238974,
},
["Ensemble: Gladiator's Satin Armor"] = {
238975,
},
["Ensemble: Gladiator's Silk Armor"] = {
238976,
},
["Ensemble: Gladiator's Leather Armor"] = {
238977,
},
["Ensemble: Gladiator's Dragonhide Armor"] = {
238978,
},
["Ensemble: Gladiator's Chain Armor"] = {
238979,
},
["Ensemble: Gladiator's Ringmail Armor"] = {
238980,
},
["Ensemble: Gladiator's Scaled Armor"] = {
238981,
},
["Ensemble: Gladiator's Dreadplate Armor"] = {
238982,
},
["Ensemble: Gladiator's Plate Armor"] = {
238983,
},
["Lightforged Warframe"] = {
239013,
},
["Arsenal: Gladiator's Weapons"] = {
239038,
},
["Arsenal: Merciless Gladiator's Weapons"] = {
239039,
},
["Arsenal: Vengeful Gladiator's Weapons"] = {
239040,
},
["Arsenal: Brutal Gladiator's Weapons"] = {
239041,
},
["Arsenal: Savage Gladiator's Weapons"] = {
239043,
},
["Obsidian Krolusk"] = {
239049,
},
["Extracting"] = {
239181,
239183,
239195,
407051,
407054,
},
["Unstitching"] = {
239184,
239186,
},
["Dyeing"] = {
239185,
},
["Repairing"] = {
239187,
239189,
250209,
316364,
316372,
316373,
316374,
316375,
333306,
404322,
},
["Polishing"] = {
239188,
258630,
},
["Disassembling"] = {
239190,
239194,
303378,
304000,
},
["Hammersmithing"] = {
239191,
239192,
239193,
},
["Oiling"] = {
239196,
},
["Re-Stitching"] = {
239197,
},
["The Sentinel's Eternal Refuge"] = {
241331,
},
["Vigilance Perch"] = {
241332,
},
["Rethu's Incessant Courage"] = {
241330,
},
["Conjure Vision Guide"] = {
239466,
},
["Release Your Spirit"] = {
239475,
},
["Prepared Ingredients"] = {
239550,
},
["Something's Fishy"] = {
433650,
},
["Blue Qiraji War Tank"] = {
239766,
},
["Red Qiraji War Tank"] = {
239767,
},
["Tattered Felbat Wings"] = {
239826,
},
["Hozen Vaulting Staff"] = {
239905,
},
["Legionfall  Insignia"] = {
240039,
},
["Create Starweave and Shadowcloth"] = {
240094,
},
["Domination Portal"] = {
240123,
},
["Mending Wounds"] = {
240165,
342600,
},
["Create Wisp-Touched Elderhide"] = {
240220,
},
["Capture Owl"] = {
240257,
},
["Orb of the Fel Temptress"] = {
240268,
},
["Grimoire of the Shadow Succubus"] = {
240271,
240272,
},
["Captured Spirit of the Father of Owls"] = {
240284,
},
["Greater Domination Portal"] = {
240297,
},
["Summon Than'otalion"] = {
240298,
},
["Firestorm Portal"] = {
240299,
},
["Greater Firestorm Portal"] = {
240300,
},
["Summon Skulguloth"] = {
240301,
},
["Carnage Portal"] = {
240302,
},
["Greater Carnage Portal"] = {
240303,
},
["Summon General Xillious"] = {
240304,
},
["Warbeast Portal"] = {
240305,
},
["Greater Warbeast Portal"] = {
240306,
},
["Summon An'thyna"] = {
240307,
},
["Engineering Portal"] = {
240308,
},
["Greater Engineering Portal"] = {
240309,
},
["Summon Fel Obliterator"] = {
240310,
},
["Torment Portal"] = {
240311,
},
["Greater Torment Portal"] = {
240312,
},
["Summon Illisthyndria"] = {
240313,
},
["Create Hammer of Forgotten Heroes"] = {
240353,
},
["Create Prime Wardenscale"] = {
240386,
},
["Sparkling"] = {
245987,
},
["Identify Legendary"] = {
240485,
240487,
240508,
240509,
240510,
240511,
240512,
240513,
240514,
240515,
240516,
240518,
},
["Smelly's Luckydo"] = {
240713,
},
["Chest of the Foregone"] = {
240716,
},
["Gloves of the Foregone"] = {
240717,
},
["Helm of the Foregone"] = {
240718,
},
["Leggings of the Foregone"] = {
240719,
},
["Shoulders of the Foregone"] = {
240720,
},
["Cloak of the Foregone"] = {
240721,
},
["Ban-Fu, Cub of Ban-Lu"] = {
240794,
},
["Enchanted Bobber"] = {
240800,
},
["Demon Noggin"] = {
240801,
},
["Floating Totem"] = {
240802,
},
["Carved Wooden Helm"] = {
240803,
},
["Replica Gondola"] = {
240804,
},
["Face of the Forest"] = {
240806,
},
["Flail Applicator"] = {
240856,
240863,
},
["Fel Growth"] = {
240924,
},
["Bloodstrike"] = {
240936,
},
["The Night's Dichotomy"] = {
241334,
},
["7.2 Broken Shore - Buildings - Command Center - Buff - Follower Token - Tracking Quest"] = {
241421,
},
["To Argus!"] = {
241454,
},
["Arsenal: Cataclysmic Gladiator's Weapons"] = {
241527,
},
["Arsenal: Deadly Gladiator's Weapons"] = {
241528,
},
["Arsenal: Furious Gladiator's Weapons"] = {
241529,
},
["Arsenal: Hateful Gladiator's Weapons"] = {
241530,
},
["Arsenal: Relentless Gladiator's Weapons"] = {
241531,
},
["Arsenal: Ruthless  Gladiator's Weapons"] = {
241532,
},
["Arsenal: Vicious Gladiator's Weapons"] = {
241533,
},
["Arsenal: Wrathful Gladiator's Weapons"] = {
241534,
},
["Absorb Ancient Knowledge"] = {
241567,
},
["Water Stone"] = {
241710,
},
["Using Legion Invasion Simulator"] = {
241968,
},
["Cremation Torch"] = {
241992,
250353,
},
["Son of Skum"] = {
242047,
},
["7.2 Follower Equipment - All - Legendary - Order Hall Resources Artifact Power"] = {
242121,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Hazard"] = {
242122,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Minions"] = {
242123,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Bonus vs Spells"] = {
242124,
},
["7.2 Follower Equipment - All - Legendary - Success Chance Mission Duration"] = {
242125,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Artifact Power"] = {
242126,
},
["7.2 Follower Equipment - All - Legendary - World Quest Gold Order Hall Resources"] = {
242128,
},
["7.2 Follower Equipment - Warrior - Purple - Troop Affinity C"] = {
242131,
},
["7.2 Follower Equipment - Warlock - Purple - Troop Affinity C"] = {
242132,
},
["7.2 Follower Equipment - Shaman - Purple - Troop Affinity C"] = {
242133,
},
["7.2 Follower Equipment - Rogue - Purple - Troop Affinity C"] = {
242134,
},
["7.2 Follower Equipment - Priest - Purple - Troop Affinity C"] = {
242135,
},
["7.2 Follower Equipment - Paladin - Purple - Troop Affinity C"] = {
242136,
},
["7.2 Follower Equipment - Monk - Purple - Troop Affinity C"] = {
242137,
},
["7.2 Follower Equipment - Mage - Purple - Troop Affinity C"] = {
242138,
},
["7.2 Follower Equipment - Hunter - Purple - Troop Affinity C"] = {
242139,
},
["7.2 Follower Equipment - Druid - Purple - Troop Affinity C"] = {
242140,
},
["7.2 Follower Equipment - Demon Hunter - Purple - Troop Affinity C"] = {
242141,
},
["7.2 Follower Equipment - Death Knight - Purple - Troop Affinity C"] = {
242142,
},
["_JKL - Movement Test - Watcher"] = {
242150,
},
["Hybrid Kinship"] = {
242155,
},
["Infernal Skin"] = {
242207,
},
["Infernal Cinders"] = {
242215,
},
["Sable Ruinstrider"] = {
242305,
},
["Guilty Conscience"] = {
242325,
},
["Ensemble: Elite Cruel Gladiator's Dreadplate Set"] = {
242408,
242409,
},
["Ensemble: Cruel Gladiator's Dreadplate Set"] = {
242410,
242411,
},
["Ensemble: Elite Cruel Gladiator's Felskin Armor"] = {
242412,
242413,
},
["Ensemble: Cruel Gladiator's Felskin Armor"] = {
242414,
242415,
},
["Ensemble: Elite Cruel Gladiator's Dragonhide Armor"] = {
242416,
242417,
},
["Ensemble: Cruel Gladiator's Dragonhide Armor"] = {
242418,
242419,
},
["Ensemble: Elite Cruel Gladiator's Chain Armor"] = {
242420,
242421,
},
["Ensemble: Cruel Gladiator's Chain Armor"] = {
242422,
242423,
},
["Ensemble: Elite Cruel Gladiator's Silk Armor"] = {
242424,
242425,
},
["Ensemble: Cruel Gladiator's Silk Armor"] = {
242426,
242427,
},
["Ensemble: Elite Cruel Gladiator's Ironskin Armor"] = {
242428,
242429,
},
["Ensemble: Cruel Gladiator's Ironskin Armor"] = {
242430,
242431,
},
["Ensemble: Elite Cruel Gladiator's Scaled Set"] = {
242432,
242433,
},
["Ensemble: Cruel Gladiator's Scaled Set"] = {
242434,
242435,
},
["Ensemble: Elite Cruel Gladiator's Satin Armor"] = {
242436,
242437,
},
["Ensemble: Cruel Gladiator's Satin Armor"] = {
242438,
242439,
},
["Ensemble: Elite Cruel Gladiator's Leather Armor"] = {
242440,
242441,
},
["Ensemble: Cruel Gladiator's Leather Armor"] = {
242442,
242443,
},
["Ensemble: Elite Cruel Gladiator's Ringmail Armor"] = {
242444,
242445,
},
["Ensemble: Cruel Gladiator's Ringmail Armor"] = {
242446,
242447,
},
["Ensemble: Elite Cruel Gladiator's Felweave Armor"] = {
242448,
242449,
},
["Ensemble: Cruel Gladiator's Felweave Armor"] = {
242450,
242451,
},
["Ensemble: Elite Cruel Gladiator's Plate Set"] = {
242452,
242453,
},
["Ensemble: Cruel Gladiator's Plate Set"] = {
242454,
242455,
},
["Ocean's Embrace"] = {
242459,
},
["Animal Biscuit"] = {
242473,
},
["Ceaseless Toxin"] = {
242497,
},
["Ensemble: Cruel Combatant's Dreadplate Set"] = {
242498,
242499,
},
["Ensemble: Cruel Combatant's Felskin Armor"] = {
242500,
242501,
},
["Ensemble: Cruel Combatant's Dragonhide Armor"] = {
242502,
242503,
},
["Ensemble: Cruel Combatant's Chain Armor"] = {
242504,
242505,
},
["Ensemble: Cruel Combatant's Silk Armor"] = {
242506,
242507,
},
["Ensemble: Cruel Combatant's Ironskin Armor"] = {
242508,
242509,
},
["Ensemble: Cruel Combatant's Scaled Set"] = {
242510,
242511,
},
["Ensemble: Cruel Combatant's Satin Armor"] = {
242512,
242513,
},
["Ensemble: Cruel Combatant's Leather Armor"] = {
242514,
242515,
},
["Ensemble: Cruel Combatant's Ringmail Armor"] = {
242516,
242517,
},
["Ensemble: Cruel Combatant's Felweave Armor"] = {
242518,
242519,
},
["Ensemble: Cruel Combatant's Plate Set"] = {
242520,
242521,
},
["Terror From Below"] = {
242524,
},
["Rescue Puppies"] = {
242727,
},
["Void Meld"] = {
242538,
},
["Chalice of Moonlight"] = {
242541,
},
["Fel Focus"] = {
242551,
},
["Umbral Glaive Storm"] = {
242553,
242561,
364271,
},
["Partial World Shift"] = {
242569,
},
["Spectral Owl"] = {
242570,
},
["Nethercluster"] = {
242598,
242627,
},
["Greater Legionfall Insignia"] = {
242603,
},
["Demonic Vigor"] = {
242611,
},
["Grace of the Creators"] = {
242616,
},
["Cleansing Matrix"] = {
242619,
},
["Guiding Hand"] = {
242622,
248747,
},
["Cunning of the Deceiver"] = {
242628,
242629,
},
["Strength of Will"] = {
242640,
},
["Dispel Manifestation"] = {
242689,
},
["Illusion: Demonic Tyranny"] = {
242806,
},
["Highmountain Elderhorn"] = {
242874,
},
["Wild Dreamrunner"] = {
242875,
},
["Cloudwing Hippogryph"] = {
242881,
},
["Valarjar Stormwing"] = {
242882,
},
["Vicious War Fox"] = {
242896,
242897,
},
["Deviate Spores"] = {
242916,
},
["Disguised"] = {
294043,
306920,
397488,
},
["Magical Saucer"] = {
242975,
},
["Riddler's Mind-Worm"] = {
243025,
},
["Salt-Hardened Shell"] = {
243055,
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
["Orphaned Felbat"] = {
243136,
},
["Warden Guise"] = {
243139,
},
["Demonic Gladiator's Storm Dragon"] = {
243201,
},
["Crescent Moonstone"] = {
243208,
},
["Pilfered Sweeper"] = {
243209,
},
["Elixir of Greatest Demonslaying"] = {
243227,
},
["Fel Meteorite"] = {
243232,
},
["Legionfall Banner"] = {
243240,
},
["Strange Dimensional Shard"] = {
243246,
},
["Summon Barrel of Eyepatches"] = {
243248,
},
["Doom Stone"] = {
243265,
},
["WoW's 13th Anniversary"] = {
243305,
},
["Trogg Costume"] = {
243317,
},
["Quilboar Costume"] = {
243319,
},
["Tranquil Mechanical Yeti Costume"] = {
243321,
},
["Sharpen Weapon"] = {
322749,
322762,
},
["Throw Token"] = {
243325,
},
["War Rally"] = {
243327,
},
["Portal: Forward Command"] = {
243338,
},
["Attack Beacon"] = {
243345,
243350,
243351,
243352,
243353,
},
["Arsenal: Armaments of the Ebon Blade"] = {
243366,
},
["Arsenal: Armaments of the Silver Hand"] = {
243367,
},
["Test Spell 1"] = {
243394,
},
["Summon Direhorn Hatchling"] = {
274348,
},
["Luminous Starseeker"] = {
243512,
},
["Shackled Ur'zul"] = {
243651,
},
["Vile Fiend"] = {
243652,
},
["Angels"] = {
243677,
},
["Understand Moonkin"] = {
243697,
},
["Arsenal: The Warglaives of Azzinoth"] = {
243721,
},
["Leaping Veinseeker"] = {
243795,
},
["Feeding..."] = {
243833,
},
["Dreadtick Larva"] = {
243902,
},
["REUSE ME"] = {
307198,
},
["Insidious Corruption"] = {
243941,
},
["Tome of Unraveling Sanity"] = {
243952,
250998,
},
["A Mighty Pirate"] = {
243955,
},
["Blazefury Medallion"] = {
243988,
},
["Empyrean Demolisher"] = {
243994,
},
["Calming Wave Override"] = {
243997,
},
["Green Dance Sticks"] = {
244014,
246229,
},
["Purple Dance Sticks"] = {
244015,
246228,
},
["Prophet's Guidestone"] = {
244018,
},
["Emerald Shadowfang"] = {
244034,
},
["Create Equipment"] = {
244052,
285433,
},
["Madness of the Betrayer"] = {
244066,
},
["Memento of Tyrande"] = {
244134,
},
["Air Drop"] = {
244174,
},
["Feed Moonkin Hatchling"] = {
244188,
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
["Grant Order Resources (4000)"] = {
244301,
},
["Throw Toy"] = {
296983,
},
["Pocket Cannon"] = {
244345,
},
["Blessing of Karabor"] = {
244381,
},
["Tricorne"] = {
244440,
},
["Pet Reaper 50"] = {
244466,
},
["Moonkissed Antidote"] = {
244493,
244495,
244496,
},
["Q: 47248 Chipped Urn"] = {
244566,
},
["Q: 47248 Weathered"] = {
244567,
},
["Apply Balm"] = {
244636,
},
["Spectral Pterrorwing"] = {
244712,
},
["TBC Timewalking RAID Marker"] = {
244735,
},
["Blazing Torch"] = {
244846,
},
["Felshield"] = {
253277,
256055,
},
["Slippery Peel"] = {
245012,
},
["Soul of the Shadowblade"] = {
245011,
247509,
},
["Withering Fire"] = {
353513,
},
["Portal: Black Temple"] = {
245173,
},
["Releasing Spirit"] = {
245096,
},
["Q: 47248 Battered"] = {
245214,
},
["Q: 47248 Broken Urn"] = {
245217,
},
["Q: 47248 Dusty Urn"] = {
245220,
},
["Q: 47248 Waterlogged"] = {
245223,
},
["Soulbound - Gee'dae"] = {
245233,
},
["Harvesting..."] = {
291485,
},
["Q: 47248 Ancient Urn"] = {
245313,
},
["Growing Despair"] = {
336182,
},
["Collect Glowfly"] = {
246096,
},
["Ship Signal"] = {
245437,
},
["Forge Soul Crystal"] = {
245537,
},
["Coins of Air"] = {
245616,
},
["Ensemble: Mana-Etched Regalia"] = {
245680,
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
["Stormwind Skychaser"] = {
245723,
},
["Orgrimmar Interceptor"] = {
245725,
},
["Fashion Emergency"] = {
245730,
},
["Nomi Snacks"] = {
245760,
},
["Voidcallers' Scroll"] = {
245805,
},
["Nightmare-Catcher"] = {
245863,
245865,
},
["Dispel Illusion"] = {
351205,
},
["Shining Vigorously"] = {
245988,
},
["Applying Salve"] = {
246085,
376906,
1226636,
},
["Felslate Anchor"] = {
246098,
247700,
},
["Goldtusk Visions"] = {
263442,
},
["Resonating Death Notes"] = {
246193,
},
["Performance Echo"] = {
246216,
},
["Exquisite Xavius Costume"] = {
246237,
},
["Horse Tail Costume"] = {
246241,
},
["Horse Head Costume"] = {
246242,
},
["Wave Grog"] = {
246282,
},
["Hearthstation"] = {
246289,
246351,
},
["Everlasting Dance Sticks"] = {
246327,
},
["Rakera's Journal Page"] = {
246378,
},
["Toy Weapon Set"] = {
246407,
246413,
},
["Fel Heart Bond"] = {
248011,
},
["The Perfect Gift"] = {
246422,
},
["Throw Drumstick"] = {
246438,
},
["Summon Dread Reflection"] = {
246461,
},
["Dread Reflections"] = {
246466,
},
["Music"] = {
246479,
246750,
246767,
},
["Experimental Alchemy Reagent"] = {
246551,
},
["Lightning Absorption Capsule"] = {
246554,
},
["Military Explosives"] = {
246556,
},
["Light's Judgment"] = {
247427,
},
["Something Potent"] = {
246710,
},
["Cora's Rocket Pack"] = {
246716,
},
["Throw Sphere"] = {
246809,
363403,
},
["Chromie Reputation"] = {
246819,
246827,
246828,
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
["Glyph of Floating Shards"] = {
246984,
},
["Glyph of Ember Shards"] = {
246982,
},
["Ember Shards"] = {
246981,
},
["Floating Shards"] = {
246983,
},
["Glyph of Fel-Touched Shards"] = {
246999,
},
["Fel-Touched Shards"] = {
246998,
},
["Brimstone Beacon"] = {
247063,
},
["Sneaky Marmot"] = {
247123,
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
["Pressure Point"] = {
278577,
},
["Opening..."] = {
382212,
},
["Lucid Nightmare"] = {
247402,
},
["Darkmoon Dirigible"] = {
247448,
},
["Mining Monkey"] = {
247452,
},
["Dig Rat"] = {
247474,
},
["Soul of the Archdruid"] = {
247503,
247505,
247506,
247507,
247508,
},
["Soul of the Deathlord"] = {
247518,
247523,
247524,
247525,
},
["Soul of the Slayer"] = {
247520,
247521,
247786,
},
["Soul of the Huntmaster"] = {
247529,
247530,
247531,
247533,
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
["Soul of the Highlord"] = {
247566,
247578,
247579,
247580,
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
["Ashvane Disguise"] = {
247642,
247648,
},
["Tears of the Naaru"] = {
247686,
247688,
247690,
247691,
},
["Astral Alchemist Stone"] = {
247694,
247695,
247696,
},
["Transmute: Primal Sargerite"] = {
247701,
},
["Empyrial Breastplate"] = {
247710,
247713,
247714,
},
["Gravitational Reduction Slippers"] = {
247717,
247732,
},
["Wormhole Generator: Argus"] = {
247744,
},
["Empyrial Cosmic Crown"] = {
247751,
247754,
247755,
},
["Empyrial Deep Crown"] = {
247756,
247757,
247758,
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
["Lightweave Breeches"] = {
247807,
247808,
247809,
},
["Mass Mill Astral Glory"] = {
247861,
},
["Assemble Cooking Recipe"] = {
247875,
},
["Crab Trap"] = {
247876,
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
["Summon Bronze Proto-Whelp"] = {
248025,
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
["Stormstout's Last Gasp"] = {
248044,
},
["Soulflayer's Corruption"] = {
248066,
},
["Chaos Theory"] = {
248072,
337551,
},
["Oblivion's Embrace"] = {
248074,
},
["Behemoth Headdress"] = {
248081,
},
["Fury of Nature"] = {
248083,
},
["Parsel's Tongue"] = {
248084,
},
["Celerity of the Windrunners"] = {
248087,
281297,
},
["Unseen Predator's Cloak"] = {
248089,
},
["Arcane Barrage Procs Arcane Orb"] = {
248098,
},
["Contained Infernal Core"] = {
248099,
},
["Shattered Fragments of Sindragosa"] = {
248100,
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
},
["The Empty Crown"] = {
248106,
281492,
},
["The Curse of Restlessness"] = {
248107,
281493,
},
["The First of the Dead"] = {
248110,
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
["Valarjar Berserkers"] = {
248120,
},
["Summon Ridgestalkers"] = {
248136,
},
["Radiant Moonlight"] = {
248163,
},
["Force of Magma"] = {
248168,
470647,
},
["Smoldering Claw"] = {
248171,
},
["Drakefang Butcher"] = {
248173,
},
["Scroll of Inferno"] = {
248193,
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
["Houndmaster's Weapons"] = {
248218,
470629,
},
["Heart of the Void"] = {
248296,
},
["Jump Pad"] = {
361937,
},
["Summon Ageless Bronze Drake"] = {
248240,
},
["Firebreather"] = {
248256,
},
["Bloodfist"] = {
248257,
470637,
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
["Summon Lightforged Warframe"] = {
250436,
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
["The Alabaster Lady"] = {
248295,
},
["Talisman of the Prophet"] = {
248345,
252295,
},
["Set Item Level"] = {
248384,
248385,
248386,
248387,
254483,
},
["Scroll of Illusion"] = {
248495,
},
["Shape of Gral"] = {
248527,
},
["Song of the Sea"] = {
289971,
1249457,
},
["Shroud of Arcane Echoes"] = {
248779,
},
["Call to the Light"] = {
248851,
},
["Prototype Gravitational Reduction Slippers - Cover"] = {
248872,
},
["Empowerment Potion"] = {
248921,
},
["Enstraa's Tanning Oil"] = {
248914,
},
["Argus Troop - Recruit Felbroken"] = {
248970,
},
["Argus Troop - Recruit Voidbroken"] = {
248972,
},
["Argus Troop - Recruit Army of the Light"] = {
248974,
},
["Weak Dispell"] = {
249115,
},
["Micronax"] = {
249870,
},
["Counter Spell Charm"] = {
250023,
},
["Arsenal: Lightforged Weapons"] = {
250032,
},
["Cannonball Runner"] = {
250091,
},
["Book of the Dead"] = {
250092,
},
["Touch of Krag'wa"] = {
250127,
},
["Azerite Grenade"] = {
282553,
282894,
383675,
},
["Scroll of Illusion: Scamp"] = {
250337,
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
["Earthbreaker"] = {
375685,
397639,
397641,
397643,
435018,
435021,
435023,
435025,
},
["Summon Lightforged"] = {
250531,
},
["Chieftain's Salve"] = {
250647,
},
["Animate Sphere"] = {
255732,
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
["Leeching Void"] = {
250765,
250896,
},
["Whispers of L'ura"] = {
250768,
},
["Use Matrix Uplink"] = {
250779,
},
["Void Tendril"] = {
250846,
},
["Coastal Healing Potion"] = {
250870,
252384,
},
["Coastal Mana Potion"] = {
250871,
252387,
},
["Coastal Rejuvenation Potion"] = {
250872,
252390,
},
["Lightfoot Potion"] = {
250878,
252396,
},
["Call of the Void Stalker"] = {
250908,
250966,
},
["Potion of Concealment"] = {
250956,
252402,
},
["Cloak of the Antoran"] = {
251104,
},
["Chest of the Antoran"] = {
251105,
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
["Sea Mist Potion"] = {
251143,
252399,
},
["Ghost Shark"] = {
251191,
},
["Trawler Totem"] = {
251211,
},
["Steelskin Potion"] = {
251231,
252336,
},
["Feast of the Fishes"] = {
251254,
251258,
},
["Alpaca Feeding Whistle"] = {
251267,
},
["Sezahjin's Trusty Vulture Bow"] = {
251288,
},
["Summon Corbyn"] = {
251291,
},
["Underlight Emerald"] = {
251315,
},
["Potion of Bursting Blood"] = {
251316,
252343,
},
["Staff of the Frosty Cavedweller"] = {
253085,
},
["Ensemble: Burnished Triumvirate Armor"] = {
251449,
},
["Ensemble: Light-Woven Triumvirate Regalia"] = {
251451,
},
["Ensemble: Sterling Triumvirate Chainmail"] = {
251453,
},
["Ensemble: Venerated Triumvirate Battleplate"] = {
251454,
},
["Infuse Light"] = {
251479,
},
["Absorbing Lifeforce"] = {
268180,
},
["Sur'jan's Grappling Hook"] = {
251559,
},
["Burn Totem"] = {
251584,
},
["Infuse Shadow"] = {
251587,
},
["Astral Healing Potion"] = {
251645,
251646,
251651,
251658,
},
["Loti's Totem"] = {
251685,
},
["Insignia of the Grand Army"] = {
251977,
},
["Blood Troll Disguise"] = {
251811,
},
["Flask of the Currents"] = {
251836,
252350,
},
["Flask of Endless Fathoms"] = {
251837,
252353,
},
["Flask of the Vast Horizon"] = {
251838,
252356,
},
["Flask of the Undertow"] = {
251839,
252359,
},
["Shoot Bola"] = {
251902,
},
["Unstable Portals"] = {
251925,
},
["Chilling Nova"] = {
251940,
},
["Bulwark of Flame"] = {
251946,
255587,
},
["Hammer-Forged"] = {
251949,
251952,
},
["Eye of the Hounds"] = {
251963,
255768,
255769,
},
["Carrying Azerite Cannonball"] = {
251982,
},
["Swap Hounds"] = {
252075,
255770,
255771,
},
["Cleansing Fire"] = {
252066,
},
["Craft Quintet"] = {
252089,
},
["Chaos Shatter"] = {
252106,
},
["Create Blood Troll Disguise"] = {
252296,
},
["Potion of Replenishment"] = {
252340,
252753,
},
["Potion of Rising Death"] = {
252346,
269853,
},
["Endless Tincture of Renewed Combat"] = {
252363,
265477,
},
["Siren's Alchemist Stone"] = {
252370,
},
["Endless Tincture of Fractional Power"] = {
252378,
},
["Surging Alchemist Stone"] = {
252381,
},
["Demitri's Draught of Deception"] = {
252393,
},
["Filling Canteen"] = {
252541,
276940,
},
["Burn Skeletal Mound"] = {
252718,
},
["Sumber's Totem"] = {
252754,
},
["Weaken Voodoo"] = {
252804,
},
["Radiant Focus"] = {
454558,
463108,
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
["Desecrate Shrine"] = {
253029,
},
["Inevitability"] = {
278683,
},
["Maddened Chaosrunner"] = {
253058,
},
["Antoran Gloomhound"] = {
253087,
},
["Antoran Charhound"] = {
253088,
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
267558,
286016,
},
["Monel-Hardened Stirrups"] = {
267560,
},
["Stormsteel Shield"] = {
253118,
},
["Reinforced Girdle"] = {
253119,
332618,
},
["Honorable Combatant's Spellblade"] = {
253144,
253149,
},
["Khaz'gorian Smithing Hammer"] = {
253145,
},
["Precision Attitude Adjuster"] = {
253152,
},
["Stormsteel Dagger"] = {
253158,
},
["Stormsteel Spear"] = {
253161,
},
["Imbued Stormsteel Legguards"] = {
253187,
},
["Emblazoned Stormsteel Legguards"] = {
253188,
},
["Imbued Stormsteel Girdle"] = {
253191,
},
["Emblazoned Stormsteel Girdle"] = {
253192,
},
["Gnomish Telebomb"] = {
253200,
},
["Khaz'gorian Hammer - Repair"] = {
253201,
},
["Khaz'gorian Hammer - Aura (DNT)"] = {
253205,
},
["Prototype Personnel Decimator"] = {
253242,
},
["Legion Bombardment"] = {
255724,
256325,
},
["Reverberating Vitality"] = {
253258,
},
["Cycle of the Legion"] = {
253259,
},
["Feedback Loop"] = {
253268,
},
["Tarratus Keystone"] = {
255924,
},
["Refreshing Agony"] = {
253284,
255980,
},
["Highfather's Timekeeping"] = {
253285,
255932,
},
["Corruption of Shatug"] = {
253304,
},
["Flames of F'harg"] = {
253305,
},
["Lightning Jolt"] = {
256067,
},
["Fire Mines"] = {
253310,
253322,
},
["Echo of Gorshalach"] = {
253326,
},
["Build Redrock Dam"] = {
253373,
},
["Violet Spellwing"] = {
253639,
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
["Pond Nettle"] = {
253711,
},
["Wyrmtongue Collector Disguise"] = {
253784,
},
["Tinytron"] = {
253788,
},
["Discarded Experiment"] = {
253790,
},
["Voidclaw"] = {
253793,
},
["Rattlejaw"] = {
253799,
},
["Void Hunter"] = {
253802,
},
["Twilight Clutch-Sister"] = {
253805,
},
["Void's Embrace"] = {
253807,
},
["Bound Stream"] = {
253809,
},
["Faceless Minion"] = {
253813,
},
["Zephyrian Prince"] = {
253816,
},
["Drafty"] = {
253818,
},
["Umbral Shift"] = {
1290152,
},
["Searing Zap"] = {
269891,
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
["Battlehorn of the Mountain"] = {
253855,
},
["Repair Portal Generator"] = {
253871,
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
["Blazehound"] = {
253916,
},
["Cinderweb Recluse"] = {
253918,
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
["Argussian Krokul Signal"] = {
253938,
},
["Unstable Portal Emitter"] = {
253977,
},
["Feed King Munchi-Munchi"] = {
253998,
},
["Poisoned Stab"] = {
254011,
},
["Whittle Vrykul Toy Boat"] = {
254050,
},
["Glorious Felcrusher"] = {
254069,
},
["Flask of Poisoned Mojo"] = {
254104,
},
["Create Disgusting Feast"] = {
254105,
},
["Box of Void-Tainted Entities"] = {
254107,
},
["Place Disgusting Feast"] = {
254108,
},
["Agent of the All-Seer"] = {
254174,
},
["Scroll of Combustion"] = {
254180,
},
["Scroll of Purging"] = {
254185,
},
["Cross Gazer"] = {
254196,
},
["Orphaned Marsuul"] = {
254197,
},
["Lightspawn"] = {
254226,
},
["Glyph of the Lightspawn"] = {
254227,
},
["Voidling"] = {
254230,
254234,
},
["Glyph of the Voidling"] = {
254231,
},
["Glyph of Dark Absolution"] = {
254238,
},
["Dark Absolution"] = {
254237,
},
["Crystalline Campfire"] = {
254240,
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
["Fel Lasher"] = {
254271,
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
["Demon's Soulstone"] = {
254344,
},
["Nathrezim Tome of Manipulation"] = {
254346,
},
["Cracked Radinax Control Gem"] = {
254365,
},
["Spire of Spite"] = {
254376,
},
["Scroll of Eternal Return"] = {
254396,
},
["Felburst Micro-Artillery"] = {
254397,
},
["Cube of Discovery"] = {
254405,
},
["Man'ari Training Amulet"] = {
254409,
},
["Valorous Charger's Bridle"] = {
254466,
},
["Vengeful Charger's Bridle"] = {
254468,
},
["Vigilant Charger's Bridle"] = {
254470,
},
["Golden Charger's Bridle"] = {
254476,
},
["Red Rune of Power"] = {
254481,
},
["Blue Rune of Power"] = {
254485,
},
["Yellow Rune of Power"] = {
254486,
},
["Throw Lightsphere"] = {
254503,
},
["Barrier Generator"] = {
254513,
},
["All-Seer's Vision"] = {
254533,
},
["Greater Blessed Bandage"] = {
254535,
},
["Shattered Lightsword"] = {
254537,
},
["Sunglow"] = {
254544,
},
["Turbo Talbuk"] = {
254545,
},
["Boon of the Steadfast"] = {
254584,
},
["Ancient Fishing Line"] = {
254607,
},
["Portal to Observer's Locus"] = {
254667,
},
["Squished Demon Eye"] = {
254670,
},
["Boon of the Lightbearer"] = {
254706,
},
["Fresh Talbuk Meat"] = {
254742,
},
["Rebellious Imp"] = {
254749,
},
["S.F.E. Interceptor"] = {
254752,
},
["Legion Communication Orb"] = {
254756,
},
["Uuna"] = {
254763,
},
["Krokul Mining Pick"] = {
254767,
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
["Irontide Recruit"] = {
254873,
},
["Burning Effigy"] = {
255030,
},
["Kul Tiran Herbalism"] = {
255035,
},
["Kul Tiran Mining"] = {
255040,
},
["Kul Tiran Skinning"] = {
255065,
},
["Kul Tiran Surveying"] = {
255066,
},
["Swift Hearthing"] = {
255068,
267495,
},
["Kul Tiran Crafting"] = {
255070,
},
["Seal of Critical Strike"] = {
255071,
255094,
},
["Seal of Haste"] = {
255072,
255095,
},
["Seal of Mastery"] = {
255073,
255096,
},
["Seal of Versatility"] = {
255074,
255097,
},
["Pact of Critical Strike"] = {
255075,
255098,
},
["Pact of Haste"] = {
255076,
255099,
},
["Pact of Mastery"] = {
255077,
255100,
},
["Pact of Versatility"] = {
255078,
255101,
},
["Coastal Surge"] = {
255103,
255105,
},
["Torrent of Elements"] = {
255129,
255131,
},
["Gale-Force Striking"] = {
255141,
255143,
},
["F.R.I.E.D."] = {
255252,
255394,
},
["Draining Essence"] = {
1224458,
},
["Accelerated Plague Spreader"] = {
255319,
},
["Ferriny's Rocket Pack"] = {
255388,
},
["Thermo-Accelerated Plague Spreader"] = {
255397,
},
["Organic Discombobulation Grenade"] = {
255409,
},
["Finely-Tuned Stormsteel Destroyer"] = {
255459,
},
["Interdimensional Companion Repository"] = {
255473,
256084,
},
["XA-1000 Surface Skimmer"] = {
255491,
256075,
},
["Administer Tonic"] = {
255525,
},
["Rastari Skull Whistle"] = {
255588,
},
["Condensed Thunder"] = {
255631,
},
["Seabraid Stallion"] = {
255695,
},
["Gilded Ravasaur"] = {
255696,
},
["Tottle"] = {
255702,
},
["Elemental Vision"] = {
255825,
},
["Nullification Totem"] = {
255876,
},
["Banish Void"] = {
255879,
},
["Shackling"] = {
255898,
},
["Use antidote"] = {
255911,
},
["Belt Enchant: Holographic Horror Projector"] = {
255936,
},
["Belt Enchant: Personal Space Amplifier"] = {
255940,
},
["Bloodhunter Poison"] = {
256003,
},
["Electroshock Mount Motivator"] = {
256008,
256072,
},
["Xiwyllag ATV"] = {
256123,
},
["Super-Charged Engine"] = {
256132,
},
["Potion of Specter Swiftness"] = {
307501,
},
["Potion of Soul Purity"] = {
307199,
},
["Deployable Attire Rearranger"] = {
256153,
256156,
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
["Codex of the Quiet Mind"] = {
256230,
256234,
},
["Tome of the Quiet Mind"] = {
256237,
},
["Darkmoon Card of War"] = {
256246,
},
["Inscribed Vessel of Mysticism"] = {
256249,
},
["Laribole Staff of Alacrity"] = {
256257,
},
["Scarlet Diamond Staff of Intuition"] = {
256260,
},
["Contract: Proudmoore Admiralty"] = {
256276,
256277,
256434,
},
["Contract: Order of Embers"] = {
256279,
256280,
256451,
},
["Contract: Storm's Wake"] = {
256282,
256283,
256452,
},
["Contract: Zandalari Empire"] = {
256285,
256286,
256453,
},
["Contract: Talanji's Expedition"] = {
256288,
256289,
256455,
},
["Contract: Voldunai"] = {
256291,
256293,
256456,
},
["Contract: Tortollan Seekers"] = {
256295,
256296,
256459,
},
["Contract: Champions of Azeroth"] = {
256298,
256299,
256460,
},
["Vantus Rune: Uldir"] = {
256302,
256303,
256304,
256305,
},
["Scroll of Capsizing"] = {
256310,
},
["Shaving"] = {
256323,
},
["Sample Blood"] = {
256411,
},
["Tether Shot"] = {
256465,
262101,
},
["Amberblaze Loop"] = {
256515,
},
["Owlseye Loop"] = {
256517,
},
["Tidal Amethyst Loop"] = {
256519,
},
["Royal Quartz Loop"] = {
256521,
},
["Soulcatcher Totem"] = {
256659,
},
["Jewelhammer's Focus"] = {
256703,
},
["Poking"] = {
256738,
279508,
},
["Coarse Leather Barding"] = {
256739,
286019,
286021,
},
["Drums of the Maelstrom"] = {
256740,
},
["Shimmerscale Diving Suit"] = {
256742,
},
["Shimmerscale Diving Helmet"] = {
256745,
},
["Imbued Tempest Boots"] = {
256766,
},
["Emblazoned Tempest Boots"] = {
256767,
},
["Imbued Tempest Leggings"] = {
256769,
},
["Emblazoned Tempest Leggings"] = {
256770,
},
["Imbued Mistscale Boots"] = {
256772,
},
["Emblazoned Mistscale Boots"] = {
256773,
},
["Imbued Mistscale Leggings"] = {
256775,
},
["Emblazoned Mistscale Leggings"] = {
256776,
},
["Mistscale Knuckles"] = {
256781,
},
["Hardened Tempest Knuckles"] = {
256784,
},
["Recurve Bow of the Strands"] = {
256789,
},
["Mark of the Pantheon"] = {
256814,
},
["Mark of Aggramar"] = {
256815,
},
["Mark of Aman'thul"] = {
256817,
},
["Mark of Golganneth"] = {
256819,
},
["Mark of Eonar"] = {
256822,
},
["Mark of Khaz'goroth"] = {
256825,
},
["Ruinous Bolt"] = {
273150,
},
["Scroll of the Missing"] = {
256886,
},
["Feed Krolusk"] = {
256943,
},
["Cut Out Stomach"] = {
257035,
},
["Embroidered Deep Sea Cloak"] = {
257116,
},
["Imbued Deep Sea Gloves"] = {
257120,
},
["Emblazoned Deep Sea Gloves"] = {
257121,
},
["Imbued Deep Sea Breeches"] = {
257123,
},
["Emblazoned Deep Sea Breeches"] = {
257124,
},
["Deep Sea Bag"] = {
257127,
},
["Embroidered Deep Sea Bag"] = {
257128,
257129,
257130,
},
["Battle Flag: Spirit of Freedom"] = {
257133,
274827,
},
["Battle Flag: Phalanx Defense"] = {
257136,
274836,
},
["Battle Flag: Rallying Swiftness"] = {
257139,
},
["Feed Macaw"] = {
257294,
},
["Awoken Essence"] = {
257327,
},
["Soulguard"] = {
274458,
},
["Charged Spear Throw"] = {
257490,
},
["Perculia's Peculiar Parrot"] = {
257603,
},
["Loaned S.E.L.F.I.E. Camera"] = {
257750,
262333,
},
["Chanting"] = {
257795,
},
["Lightforged Felcrusher"] = {
258022,
},
["Handsomified"] = {
258053,
},
["Highmountain Thunderhoof"] = {
258060,
},
["Sleeping Quill Dart"] = {
258235,
},
["Here, Boy!"] = {
258242,
},
["Quillbomb"] = {
258257,
},
["Viscous Quill Repellent"] = {
258278,
},
["Summon Lil' Tika"] = {
274202,
},
["Kill Credit (DNT)"] = {
1227765,
1238464,
1243907,
1243954,
},
["Icy  Snowball"] = {
258342,
},
["_JKL - SQL - Difficulty"] = {
258407,
},
["Primordium Key"] = {
258417,
},
["Imbued Tidewater"] = {
258638,
},
["Military Whistle"] = {
258737,
},
["Nightborne Manasaber"] = {
258845,
},
["Gahz'rilla's Fang"] = {
258885,
},
["Bite of Serra'kis"] = {
258896,
},
["Eggy"] = {
258904,
},
["The Hand of Antu'sul"] = {
258942,
},
["Ripsaw"] = {
258946,
},
["Darkwater Talwar"] = {
258954,
},
["Glutton's Cleaver"] = {
258969,
},
["Stinging Viper"] = {
258972,
},
["Diabolic Skiver"] = {
258976,
},
["Bloodcursed Felblade"] = {
258981,
},
["Special Duty Assignment"] = {
258982,
259025,
259077,
259079,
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
["Place Jangalar's Voodoo Totem"] = {
259041,
},
["Forlorn Toll"] = {
259044,
259575,
270149,
279223,
},
["Grabbing"] = {
278104,
},
["Igniting..."] = {
275677,
},
["Shrinking..."] = {
259144,
},
["Absorbing Fire Mojo"] = {
259194,
},
["Starcursed Voidstrider"] = {
259202,
},
["Admiralty Stallion"] = {
259213,
},
["Camoflauge"] = {
259332,
},
["Proudmoore Battle Standard"] = {
259357,
},
["Sanguine Feather Quill of Lana'thel - Inventory Buff"] = {
259358,
},
["Vanquished Clutches of Yogg-Saron"] = {
259384,
282121,
},
["Shu-Zen, the Divine Sentinel"] = {
259395,
},
["Galley Banquet"] = {
259409,
259420,
},
["Bountiful Captain's Feast"] = {
259410,
259422,
259423,
},
["Kul Tiramisu"] = {
259413,
},
["Honey-Glazed Haunches"] = {
259416,
},
["Ravenberry Tarts"] = {
259426,
},
["Swamp Fish 'n Chips"] = {
259429,
},
["Grilled Catfish"] = {
259432,
},
["Seasoned Loins"] = {
259435,
},
["Loa Loaf"] = {
259438,
},
["Sailor's Pie"] = {
259441,
},
["Mon'Dazi"] = {
259444,
},
["Spiced Snapper"] = {
259447,
},
["Tidal Kris"] = {
265333,
},
["Abyssal Beacon"] = {
264859,
},
["Present Regalia"] = {
259502,
278549,
},
["Sealing"] = {
259527,
},
["Offering..."] = {
259546,
},
["Writ of Sacrifice"] = {
259612,
},
["Avatar of Sacrifice"] = {
259664,
},
["Toss Fruit"] = {
356403,
},
["Green Marsh Hopper"] = {
259740,
},
["Honeyback Harvester"] = {
259741,
},
["Vulpera Fireflask"] = {
259806,
},
["Summon Sweeper"] = {
263033,
},
["Mixing"] = {
259929,
},
["Summon Winston"] = {
259937,
},
["SI:7 Intelligence Report"] = {
260012,
},
["Dreadtick Gasser"] = {
260060,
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
["M.O.J.O. Madness"] = {
260277,
},
["Tip of the Spear"] = {
381653,
},
["Buster Shot"] = {
289391,
},
["Silas' Sphere of Transmutation (DNT)"] = {
260385,
},
["Silas' Sphere of Transmutation"] = {
260403,
},
["Primal Instincts"] = {
279806,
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
["That's Not Azerite!"] = {
260490,
},
["Zandalari Effigy Amulet"] = {
260593,
},
["Despawn Globe"] = {
260774,
},
["Hide Bush"] = {
260776,
},
["Swarm of Bees"] = {
260787,
},
["Sprinkling - Cover Spell"] = {
260851,
},
["Mailemental"] = {
260887,
},
["Credit - Chest Looted"] = {
267259,
},
["The Hivemind"] = {
261395,
},
["Bag of Transmutation Stones"] = {
261416,
261594,
},
["Spiritual Rejuvenation Potion"] = {
307194,
354568,
},
["Vicious War Basilisk"] = {
261433,
261434,
},
["Mecha-Mogul Mk2"] = {
261437,
274621,
},
["Witchrend"] = {
261479,
},
["Clutch"] = {
335962,
},
["Collect Slime"] = {
335123,
},
["Collect Slime Activation"] = {
261546,
},
["Coalesced Essence"] = {
278224,
},
["Stampwhistle"] = {
261602,
},
["Honey Buzzed"] = {
261620,
},
["Throw Smoke Grenade"] = {
261695,
},
["Silithid Mini-Tank"] = {
261755,
},
["Throw Trap"] = {
377852,
},
["Enraging with voodoo..."] = {
261926,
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
["Crawg Poison"] = {
261951,
},
["Spitzy"] = {
261981,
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
["Credit - Gun Looted"] = {
262037,
},
["Rich Illusion Dust"] = {
262119,
},
["Light Illusion Dust"] = {
262120,
},
["Scroll of Healing"] = {
262194,
},
["Boots of Speed"] = {
262195,
},
["Teleport to Seeker's Outpost"] = {
262312,
},
["Part-Time Storm Caller"] = {
262324,
},
["Earthen Thumper"] = {
262420,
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
["Bug Zapper"] = {
269305,
},
["Purge Corruption"] = {
262558,
},
["Synthesize Legendary"] = {
262946,
},
["Bilewing Kiss"] = {
262960,
},
["Blood Barrier"] = {
329840,
329852,
},
["Azerite-Infused Dynamite"] = {
262990,
},
["Burning Torch"] = {
268808,
},
["Titan Manipulator"] = {
263088,
},
["Falconry"] = {
263343,
},
["Firestick"] = {
263401,
},
["Collect Ink"] = {
263538,
},
["Restoring Skycaller Gem"] = {
263619,
},
["Zandalari Direhorn"] = {
263707,
},
["Inoculation Dart"] = {
263762,
},
["Intimidating Presence"] = {
288641,
},
["Obsidian Skin"] = {
316651,
},
["Azerite-Dusted Blade"] = {
263909,
},
["Elemental Whirl"] = {
263984,
},
["Heed My Call"] = {
263987,
},
["Francois"] = {
264001,
},
["Stabilize Magma Elemental"] = {
264046,
},
["Mighty Caravan Brutosaur"] = {
264058,
},
["Mysterious Scroll"] = {
265708,
},
["Overtuned Corgi Goggles"] = {
264091,
},
["Scroll of Recording"] = {
264149,
},
["In The Rhythm"] = {
264198,
},
["Weakening Potion"] = {
264217,
},
["Potion of Combat Acumen"] = {
264276,
},
["Equipoise"] = {
286027,
},
["Poison Dart"] = {
264402,
},
["Feed Baby"] = {
264559,
},
["Adapt"] = {
274072,
},
["War-Scroll of Intellect"] = {
264760,
},
["War-Scroll of Battle Shout"] = {
264761,
},
["Incendiary Ammunition"] = {
264762,
265099,
},
["War-Scroll of Fortitude"] = {
264764,
},
["Ensemble: Sha'tari Defender's Plate"] = {
264826,
},
["Ensemble: Battlegear of the Frostwolves"] = {
264835,
},
["Ensemble: Ceremonial Karabor Finery"] = {
264837,
},
["Crow's Nest Scope"] = {
264877,
264962,
},
["Magnet Coin Collector"] = {
264894,
},
["Trigger Raimond Conversation"] = {
264914,
},
["Talanji's Vision Mojo"] = {
264922,
},
["Monelite Scope of Alacrity"] = {
264959,
264967,
},
["Fiery War Axe"] = {
265000,
},
["Duskwood Staff"] = {
265003,
},
["Archeus"] = {
265025,
},
["Phytoblade"] = {
265027,
},
["Runic Darkblade"] = {
265034,
},
["Claw of the Shadowmancer"] = {
265036,
},
["Bleeding Crescent"] = {
265057,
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
["Shoni's Disarming Tool"] = {
265078,
},
["Gryphon Rider's Stormhammer"] = {
265079,
},
["Linken's Sword of Mastery"] = {
265082,
},
["Frost-Laced Ammunition"] = {
265095,
265102,
},
["Enchanter's Sorcerous Scepter"] = {
265112,
},
["Unstable Temporal Time Shifter"] = {
265116,
283915,
283916,
},
["Earl-E Investigate Mode"] = {
265141,
},
["Doombringer"] = {
265162,
},
["Darrowspike"] = {
265174,
},
["Bonechill Hammer"] = {
265176,
},
["Use Remedy"] = {
265199,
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
["Quel'Serrar"] = {
265255,
},
["Sprinter's Sword"] = {
265266,
},
["Infinity Blade"] = {
265285,
},
["Singed Vis'kag the Bloodletter"] = {
265310,
},
["Gleaming Quel'Serrar"] = {
265317,
},
["Burnished Quel'Serrar"] = {
265327,
},
["Tempered Vis'kag the Bloodletter"] = {
265331,
},
["Ritual Sacrifice"] = {
279966,
},
["Petrified Willow"] = {
292824,
},
["Blackhand Doomcutter"] = {
292975,
},
["Blackhand Doomsaw"] = {
265416,
},
["Bleakblade of Shahram"] = {
292991,
},
["Dripping Willow"] = {
265421,
},
["Tincture of Fractional Power"] = {
265440,
},
["Snake Charming"] = {
265447,
},
["Credit - Ring Looted"] = {
265457,
},
["Caustic Rage Vapors"] = {
265508,
},
["Administer Antivenom"] = {
265510,
},
["Target Painter"] = {
265593,
},
["Unlock Makeshift Cage"] = {
265784,
},
["Zandalari Herbalism"] = {
267458,
},
["Zandalari Mining"] = {
267482,
},
["Zandalari Skinning"] = {
267486,
},
["Create Xiwyllag ATV"] = {
265935,
},
["Monelite Reinforced Chassis"] = {
265937,
},
["Ritual Wraps"] = {
265946,
},
["Touch of Gold"] = {
265954,
},
["Touch of the Voodoo"] = {
266018,
},
["Motivating Howl"] = {
266047,
},
["Tomb Stalker"] = {
266058,
},
["Zany Zombified Raptor"] = {
266229,
},
["Bilgewater Patented Flamethrower"] = {
266310,
},
["Siltwing Albatross"] = {
266925,
},
["Azerite Globules"] = {
266936,
},
["Scent Vial"] = {
266966,
},
["Tides Deck"] = {
267081,
276135,
},
["Squalls Deck"] = {
267083,
276123,
},
["Fathoms Deck"] = {
267085,
276176,
},
["Blockades Deck"] = {
267087,
276202,
},
["Tiny Elemental in a Jar"] = {
267177,
},
["Exploding Red Barrel"] = {
267193,
},
["Calming Charm"] = {
267224,
},
["Kua'fon"] = {
267270,
},
["Jani Whisper"] = {
267272,
},
["Mag'har Direwolf"] = {
267274,
},
["Sweete's Sweet Dice"] = {
274835,
},
["Zuldazar Hearthstone"] = {
267381,
},
["Noxious Venom Gland"] = {
267402,
},
["Zandalari Surveying"] = {
267490,
},
["Zandalari Crafting"] = {
267498,
},
["Give Weapon"] = {
267594,
326069,
},
["Rejuvenating"] = {
330615,
},
["Teleport: Silithus"] = {
267619,
},
["Lifespeed"] = {
267665,
},
["Winds of War"] = {
267671,
},
["Azerite Veins"] = {
267683,
},
["Set Keystone Map: Darkheart Thicket"] = {
267835,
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
["On My Way"] = {
267879,
},
["Woundbinder"] = {
267880,
},
["Concentrated Mending"] = {
267882,
},
["Savior"] = {
267883,
441150,
441151,
},
["Bracing Chill"] = {
267884,
},
["Ephemeral Recovery"] = {
267886,
},
["Blessed Portents"] = {
267889,
},
["Synergistic Growth"] = {
267892,
},
["Toss Dynamite"] = {
267895,
273385,
},
["Heart of Azeroth"] = {
267913,
268338,
277253,
301991,
302908,
},
["Lingering Spore Pods"] = {
268035,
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
["Add Keystone Affix: Bolstering"] = {
268049,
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
["X-P100D"] = {
268128,
},
["Briny Barnacle"] = {
268191,
},
["Witness Vision of the Past"] = {
268209,
268370,
},
["Galecaller's Boon"] = {
268314,
281651,
},
["Sandfishing"] = {
268395,
},
["Resonating Elemental Heart"] = {
268441,
},
["Volatile Potion"] = {
284059,
},
["Elder's Stormseed"] = {
268503,
},
["Tea Time!"] = {
268504,
},
["Galewind Chimes"] = {
268506,
},
["Bargain For Power"] = {
268507,
},
["Relic of the Makers"] = {
268508,
},
["Mud Dive"] = {
268526,
},
["Siren's Melody"] = {
268512,
},
["Civil Servant"] = {
268514,
},
["Dread Spore"] = {
268516,
},
["Primalist's Kelpling"] = {
325687,
},
["Sound Barrier"] = {
268531,
},
["Want For Nothing"] = {
268533,
},
["Best In Show"] = {
268535,
},
["Bottled Lightning"] = {
268544,
},
["Exposure"] = {
268546,
},
["Gryphon's Pride"] = {
268550,
},
["Living Oil Canister"] = {
268553,
},
["Luminous Honey Jar"] = {
268557,
},
["Rikal's Ritual Beads"] = {
268566,
},
["Bulwark of the Masses"] = {
268595,
},
["Master's Sight"] = {
268603,
},
["PH Crit Buff - Nazmir"] = {
268608,
},
["Potency Manipulator"] = {
268610,
},
["Swell of Voodoo"] = {
268617,
},
["Diemetradon Frenzy"] = {
268620,
},
["PH Verse Buff - Zuldazar"] = {
268621,
},
["Shark's Bite"] = {
268624,
},
["Offer Treat"] = {
417648,
},
["Dead Ahead"] = {
268758,
},
["Dread Captain's Spyglass"] = {
268771,
},
["Blood of My Enemies"] = {
268828,
},
["Collecting Milk"] = {
268830,
},
["Versatile Navigation"] = {
268852,
268879,
},
["Quick Navigation"] = {
268894,
268897,
},
["Masterful Navigation"] = {
268901,
268903,
},
["Deadly Navigation"] = {
268907,
268909,
},
["Stalwart Navigation"] = {
268913,
268915,
},
["Quaking Leap"] = {
435454,
435510,
435729,
435757,
},
["Tidespray Linen Net"] = {
268965,
},
["Hooked Deep Sea Net"] = {
268966,
},
["Meatification Potion"] = {
268985,
},
["Balefire Branch"] = {
268999,
},
["Monelite Skeleton Key"] = {
269062,
},
["Scroll of Unlocking"] = {
280493,
},
["Bomb-samdi Mojo Bomb"] = {
269068,
},
["Belt Enchant: Miniaturized Plasma Shield"] = {
269123,
},
["Smoldering Star Moss"] = {
269229,
271196,
},
["Honorable Combatant's Plate Gauntlets"] = {
269422,
269423,
},
["Honorable Combatant's Plate Boots"] = {
269425,
269426,
},
["Honorable Combatant's Plate Greaves"] = {
269446,
269447,
},
["Honorable Combatant's Plate Waistguard"] = {
269449,
269450,
},
["Honorable Combatant's Plate Armguards"] = {
269452,
269453,
},
["Honorable Combatant's Shield"] = {
269459,
269460,
},
["Honorable Combatant's Cutlass"] = {
269465,
269466,
},
["Honorable Combatant's Deckpounder"] = {
269471,
269472,
},
["Honorable Combatant's Shanker"] = {
269477,
269478,
},
["Honorable Combatant's Polearm"] = {
269480,
269481,
},
["Flutterby Catcher"] = {
277396,
},
["Polymorph: Plant"] = {
269485,
271013,
},
["Honorable Combatant's Leather Treads"] = {
269517,
269518,
},
["Honorable Combatant's Leather Gauntlets"] = {
269520,
269521,
},
["Honorable Combatant's Leather Leggings"] = {
269523,
269524,
},
["Honorable Combatant's Leather Waistguard"] = {
269526,
269527,
},
["Honorable Combatant's Leather Armguards"] = {
269529,
269530,
},
["Honorable Combatant's Mail Treads"] = {
269532,
269533,
},
["Honorable Combatant's Mail Gauntlets"] = {
269535,
269536,
},
["Honorable Combatant's Mail Leggings"] = {
269538,
269539,
},
["Honorable Combatant's Mail Waistguard"] = {
269541,
269542,
},
["Honorable Combatant's Mail Armguards"] = {
269544,
269545,
},
["Honorable Combatant's Bow"] = {
269553,
269554,
},
["Feathery Spellthread"] = {
269558,
},
["Honorable Combatant's Satin Cloak"] = {
269597,
269598,
},
["Honorable Combatant's Satin Boots"] = {
269600,
269601,
},
["Honorable Combatant's Satin Mittens"] = {
269603,
269604,
},
["Honorable Combatant's Satin Pants"] = {
269606,
269607,
},
["Honorable Combatant's Satin Belt"] = {
269609,
269610,
},
["Honorable Combatant's Satin Bracers"] = {
269612,
269613,
},
["Invigorating Brew"] = {
269621,
},
["Ping Golems"] = {
269705,
},
["Honorable Combatant's Sorcerous Scepter"] = {
269716,
269719,
},
["PH Crit Buff - Zuldazar 2"] = {
269718,
},
["Honorable Combatant's Discombobulator"] = {
269725,
269726,
},
["Honorable Combatant's Stormsteel Destroyer"] = {
269728,
269729,
},
["Honorable Combatant's Intuitive Staff"] = {
269735,
269736,
},
["Honorable Combatant's Etched Vessel"] = {
269741,
269742,
},
["Cleaning"] = {
303509,
355046,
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
["Unbound Power of Zem'lan"] = {
269884,
},
["Residual Viciousness"] = {
269886,
},
["Boiling Time"] = {
269888,
},
["Hut C Credit"] = {
269962,
},
["Assemble Telescope"] = {
269971,
},
["Flour Bomb"] = {
270020,
},
["Battle-Scarred Augmentation"] = {
270058,
317065,
},
["Unpack Rats"] = {
270163,
},
["Miniaturizer"] = {
428792,
},
["Pineapple Pizza"] = {
270372,
},
["Thornberry"] = {
270395,
},
["Dark Mirror"] = {
270413,
},
["Arcane Mirror"] = {
270417,
},
["Vicious War Clefthoof"] = {
270560,
},
["Champion of Azeroth"] = {
280710,
},
["Plant Akunda's Bite Sapling"] = {
270585,
},
["Storm's Wake"] = {
289354,
},
["Terror from Below"] = {
1234398,
1234399,
1234400,
1234401,
},
["Arcane Pummeling"] = {
270669,
},
["Teleport to Xibala"] = {
270721,
},
["Webweaver's Soul Gem"] = {
270809,
},
["Hadal's Nautilus"] = {
270921,
},
["R.A.D.A.R."] = {
270949,
},
["Bot Cluster Bomb"] = {
271011,
},
["Blightcaller's Easy Death"] = {
271012,
279403,
},
["Conch of Dark Whispers"] = {
271072,
},
["Butcher's Eye"] = {
271104,
},
["Golden Luster"] = {
271107,
},
["Ignition Mage's Fuse"] = {
271117,
},
["Kul Tiran Cannonball Runner"] = {
271190,
},
["Master Hex"] = {
271249,
},
["Safe Hearthing"] = {
271366,
},
["Razdunk's Big Red Button"] = {
271374,
286603,
358833,
},
["Cooled Hearthing"] = {
271433,
},
["Rotcrusted Voodoo Doll"] = {
271462,
},
["Shoot Hand Cannon"] = {
271480,
},
["Crystalline Carapace"] = {
271536,
},
["Ablative Shielding"] = {
271540,
},
["Shimmering Haven"] = {
271557,
},
["Lady Waycrest's Music Box"] = {
271631,
271683,
},
["Dark Iron Core Hound"] = {
271646,
},
["The Glaive of Vol'jin"] = {
271795,
275713,
},
["Smelt Storm Silver"] = {
271802,
},
["AZ3-R1-T3 Synthetic Specs"] = {
272057,
272058,
},
["AZ3-R1-T3 Gearspun Goggles"] = {
272060,
272061,
},
["AZ3-R1-T3 Bionic Bifocals"] = {
272063,
272064,
},
["AZ3-R1-T3 Orthogonal Optics"] = {
272066,
272067,
},
["Roar of Rezan"] = {
272071,
},
["Magical Intrusion Dampener"] = {
272126,
},
["Oblivion Sphere"] = {
435313,
435854,
436724,
},
["Unlock"] = {
363810,
},
["Tongo's Head"] = {
272310,
},
["Seal of Implacable Fate"] = {
363804,
},
["Zul's Ire"] = {
363806,
},
["Douse Flame"] = {
272332,
},
["Throw Onion"] = {
272442,
},
["Undercity Plaguebat"] = {
272472,
},
["Scroll of Purification"] = {
272476,
},
["Vicious War Riverbeast"] = {
272481,
},
["Deep Cuts"] = {
272684,
},
["Serrated Jaws"] = {
272717,
},
["Icy Citadel"] = {
272718,
},
["Festering Doom"] = {
272738,
},
["Wildfire Cluster"] = {
272742,
336895,
},
["The Dreadwake"] = {
272770,
},
["Summon Whomper"] = {
272771,
},
["Summon Cap'n Crackers"] = {
272772,
},
["Moment of Repose"] = {
272775,
},
["Permeating Glow"] = {
272780,
},
["Searing Dialogue"] = {
272788,
},
["Boiling Brew"] = {
272792,
},
["Fungal Essence"] = {
272802,
},
["Iron Fists"] = {
272804,
},
["Deafening Crash"] = {
272824,
},
["Trample the Weak"] = {
272836,
},
["Streaking Stars"] = {
272871,
},
["Wracking Brilliance"] = {
272891,
},
["Avenger's Might"] = {
272898,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Ping Slain Hunter"] = {
272926,
},
["Flames of Alacrity"] = {
272932,
},
["Shadow's Bite"] = {
272944,
},
["Accelerant"] = {
272955,
},
["Packed Ice"] = {
272968,
},
["Bulwark of Light"] = {
272976,
},
["Volcanic Lightning"] = {
272978,
},
["Revel in Pain"] = {
272983,
},
["Soothing Waters"] = {
272989,
},
["Primal Primer"] = {
272992,
},
["Double Dose"] = {
273007,
},
["Martyr's Breath"] = {
273027,
},
["Latent Chill"] = {
273093,
},
["Horrid Experimentation"] = {
273095,
},
["Rezan's Fury"] = {
273790,
429228,
},
["Summon Spawn of Merektha"] = {
273159,
},
["Summon Filthy Slime"] = {
273184,
},
["Summon Poda"] = {
273195,
},
["Summon Smoochums"] = {
273215,
},
["Furious Gaze"] = {
273231,
},
["Infernal Armor"] = {
273236,
},
["Bubbling Totem"] = {
273256,
},
["Analyzing"] = {
1288474,
},
["Val'kyr Horn"] = {
273258,
},
["Haze of Rage"] = {
273262,
},
["Latent Poison"] = {
273283,
},
["Sunrise Technique"] = {
273291,
},
["Aromatic Fish Oil"] = {
273293,
},
["Weal and Woe"] = {
273307,
},
["Blessed Sanctuary"] = {
273313,
},
["Thought Harvester"] = {
273319,
288340,
},
["Brain Storm"] = {
273326,
},
["Overflowing Mists"] = {
273328,
},
["Preheat"] = {
273331,
},
["Untamed Ferocity"] = {
273338,
},
["Masterful Instincts"] = {
273344,
},
["Winter's Reach"] = {
273346,
},
["Power of the Moon"] = {
273367,
},
["Night's Vengeance"] = {
273418,
},
["Storm of Steel"] = {
273452,
},
["Staggering Strikes"] = {
273464,
},
["Expurgation"] = {
273473,
},
["Summon Frogs"] = {
273478,
},
["Twist the Knife"] = {
273488,
},
["Summon Dancing Witch"] = {
273491,
},
["Moment of Compassion"] = {
273513,
},
["Inevitable Demise"] = {
273521,
},
["Umbral Blaze"] = {
273523,
},
["Underrot Crawg"] = {
273541,
},
["Dauntless Divinity"] = {
273553,
},
["Ebb and Flow"] = {
273597,
},
["Summon Guardian Cobra Hatchling"] = {
273839,
},
["Corpse"] = {
388370,
},
["Summon Crawg"] = {
274790,
},
["Meticulous Scheming"] = {
273682,
},
["Teleport: Boralus"] = {
289284,
},
["Maokka's Carving"] = {
273799,
},
["Blightborne Infusion"] = {
273823,
},
["Secrets of the Deep"] = {
273829,
},
["Filthy Transfusion"] = {
273834,
},
["Summon Vengeful Chicken"] = {
273869,
},
["True North"] = {
273935,
},
["Bolstered Spirits"] = {
273942,
},
["Spyglass Sight"] = {
273955,
},
["Will of the Loa"] = {
273975,
},
["Speed of the Spirits"] = {
273991,
},
["Marrowblood"] = {
274057,
},
["Glacial Contagion"] = {
274070,
},
["Festermight"] = {
274081,
},
["Glompmaw's Ring"] = {
274086,
},
["Consume Whole"] = {
274106,
},
["Summon Swainbeak"] = {
274145,
},
["Direhorn Studded Belt"] = {
274155,
},
["Void Ritual"] = {
318286,
318479,
318480,
1227314,
},
["Summon Taptaf"] = {
274353,
},
["Marie's Fresh Baked Cookies"] = {
276214,
},
["Summon Restored Revenant"] = {
274380,
},
["Sunblaze"] = {
274397,
},
["Jungle Fury"] = {
274424,
},
["Incessantly Ticking Clock"] = {
274429,
},
["Autumn Leaves"] = {
274432,
},
["Dance of Death"] = {
274441,
},
["Unerring Vision"] = {
274444,
},
["Berserker's Frenzy"] = {
274472,
},
["Summon Skeletal Raptor"] = {
274477,
},
["Kaja-fied Banana"] = {
274484,
},
["Quest Launch"] = {
274509,
275199,
275431,
275648,
275697,
276227,
276927,
277228,
277455,
277684,
277998,
278264,
278481,
278945,
279019,
279026,
279179,
279248,
279445,
279446,
279477,
279497,
279521,
285877,
285965,
286356,
286414,
286670,
286757,
287033,
287115,
},
["Arcane Pressure"] = {
274594,
},
["Blaster Master"] = {
274596,
},
["Teldrassil Hippogryph"] = {
274610,
},
["Inspir-A-Geneering"] = {
274644,
},
["Barrel Buster Bomb"] = {
274754,
},
["Summon Enchanted Tiki Mask"] = {
274760,
},
["Summon Mummy"] = {
274776,
},
["Rallying Swiftness"] = {
274847,
},
["Resilient Spellthread"] = {
274973,
},
["Zeth'jir Tidespear"] = {
275042,
},
["Ultra-Safe Electrified Alpaca Lasso"] = {
275066,
},
["Gem of Acquiescence"] = {
275089,
},
["Combine Abyssal Fragments"] = {
275121,
},
["Invisibility Flask"] = {
275122,
},
["Untangling"] = {
303515,
428913,
428974,
428977,
428979,
},
["Cast into the Void"] = {
275265,
},
["Dissolving"] = {
335910,
},
["Rigid Carapace"] = {
275350,
},
["A Tiny Voodoo Mask"] = {
275369,
},
["Cascading Calamity"] = {
275372,
},
["Echo of the Elementals"] = {
275381,
},
["Explosive Potential"] = {
275395,
},
["Flashpoint"] = {
275425,
},
["A Tiny Diving Helmet"] = {
275446,
},
["Divine Revelations"] = {
275463,
},
["Inner Light"] = {
275477,
},
["Swelling Stream"] = {
275488,
},
["Indomitable Justice"] = {
275496,
},
["Test of Might"] = {
275529,
},
["Depth of the Shadows"] = {
275541,
},
["Prayerful Litany"] = {
275602,
},
["Nazjatar Blood Serpent"] = {
275623,
},
["Pulverizing Blows"] = {
275632,
},
["Whispers of the Damned"] = {
275722,
},
["Portable Revealing Occular"] = {
275755,
},
["Cobalt Pterrordax"] = {
275837,
},
["Captured Swampstalker"] = {
275838,
},
["Voldunai Dunescraper"] = {
275840,
},
["Expedition Bloodswarmer"] = {
275841,
},
["Dusky Waycrest Gryphon"] = {
275859,
},
["Reinforced Plating"] = {
275860,
},
["Stormsong Coastwatcher"] = {
275866,
},
["Proudmoore Sea Scout"] = {
275868,
},
["Fit to Burst"] = {
275892,
},
["Blade In The Shadows"] = {
275896,
},
["Pig Snout"] = {
275903,
},
["Twisted Claws"] = {
275906,
},
["Echoing Howl"] = {
275917,
},
["Embrace of the Darkfallen"] = {
275924,
},
["Harrowing Decay"] = {
275929,
},
["Seething Power"] = {
275934,
},
["Misty Peaks"] = {
275975,
},
["Iron Jaws"] = {
276021,
},
["Violet Truffle"] = {
276024,
},
["Delicious Truffle"] = {
276041,
},
["Mark of the Dolphin"] = {
276058,
},
["Glyph of the Dolphin"] = {
276059,
},
["Poisoned Wire"] = {
276072,
},
["Mark  of the Tideskipper"] = {
276087,
},
["Glyph of the Tideskipper"] = {
276088,
},
["Mark of the Humble Flyer"] = {
276120,
},
["Glyph of the Humble Flyer"] = {
276121,
},
["Dawning Sun"] = {
276152,
},
["Craggy Bark"] = {
276155,
},
["Apply Equipment"] = {
276177,
276178,
276179,
276180,
276181,
276182,
276183,
276184,
276185,
276186,
276228,
276230,
285840,
285842,
},
["Blessing of the Waters"] = {
276226,
},
["Potion of Restoration"] = {
276263,
},
["Kelsey's Jump Boots"] = {
276421,
},
["Kelsey's Water Walking Boots"] = {
276442,
},
["Remove Abyssal Residue"] = {
276654,
},
["Gather Storm"] = {
276674,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["Creating Void Rift"] = {
276689,
},
["Demolish Barrier"] = {
276769,
},
["Mystical Flask"] = {
276970,
},
["Mystical Cauldron"] = {
276972,
276976,
276977,
},
["Offer Abhorrent Essence"] = {
277122,
},
["Scouting Report"] = {
277149,
277151,
277152,
277153,
277154,
277157,
277158,
278587,
278589,
278591,
278607,
278610,
278612,
},
["Gladiator's Insignia"] = {
277182,
345229,
},
["Gladiator's Badge"] = {
277185,
345228,
},
["Gladiator's Emblem"] = {
277187,
345231,
357596,
},
["Personal Anchor"] = {
277425,
},
["Baa'l"] = {
277461,
},
["Administer Remedy"] = {
277546,
},
["Ensemble: Vestments of the Tidesages"] = {
277554,
311272,
},
["Haw'li's Chili"] = {
277572,
},
["Brace for Impact"] = {
277636,
},
["Infinite Fury"] = {
277638,
},
["Seismic Wave"] = {
277639,
},
["Crashing Chaos"] = {
277644,
},
["Steady Aim"] = {
277651,
},
["Blur of Talons"] = {
277653,
},
["Trailing Embers"] = {
277656,
},
["Overflowing Shores"] = {
277658,
},
["Tunnel of Ice"] = {
277663,
},
["Niuzao's Blessing"] = {
277665,
},
["Ancestral Resonance"] = {
277666,
},
["Burst of Life"] = {
277667,
},
["Swift Roundhouse"] = {
277669,
},
["Synapse Shock"] = {
277671,
},
["Perforate"] = {
277673,
},
["Radiant Incandescence"] = {
277674,
},
["Judicious Defense"] = {
277675,
},
["Brigand's Blitz"] = {
277676,
},
["Divine Right"] = {
277678,
},
["Gift of Forgiveness"] = {
277680,
},
["Everlasting Light"] = {
277681,
},
["Spiteful Apparitions"] = {
277682,
},
["Grubby"] = {
334145,
},
["WoW's 14th Anniversary"] = {
277952,
},
["Toy Armor Set"] = {
277955,
277956,
},
["Holding a Harpoon"] = {
277962,
},
["Bloodshaping"] = {
278053,
},
["Rocket Boots"] = {
456028,
},
["Titanic Momentum"] = {
278067,
},
["Mutating Antibodies Inoculation"] = {
278081,
},
["Critical Prowess"] = {
278109,
},
["Syringe of Bloodborne Infirmity"] = {
278112,
},
["Stormsteel Saber"] = {
278133,
},
["Frenetic Corpuscle"] = {
278140,
},
["Systematic Regression"] = {
278152,
},
["Lingering Power"] = {
278154,
},
["Xalzaix's Gaze"] = {
278158,
},
["Vanquished Tendril of G'huun"] = {
278161,
},
["Barkspines"] = {
278227,
},
["Fury of the Forest Lord"] = {
278231,
},
["The Bitten Apple"] = {
278234,
},
["Greatfather Winter's Hearthstone"] = {
278244,
},
["Razorleaf Tempest"] = {
278248,
},
["Avian Tempest"] = {
278251,
},
["Vibro Enhanced"] = {
278260,
},
["Wisdom of the Forest Lord"] = {
278267,
},
["Kraulok's Strength"] = {
278287,
},
["Rotten Apple"] = {
317252,
},
["Doom's Wake"] = {
278317,
},
["Blood Hatred"] = {
278356,
},
["Bristling Fury"] = {
278364,
},
["Pitch-Soaked Torch"] = {
278367,
},
["Re-Sharpened"] = {
278376,
},
["Augmented Ruthlessness"] = {
278831,
},
["Dark Intensity"] = {
278378,
},
["Seaborne Tempest"] = {
278382,
},
["Ruffling Tempest"] = {
278383,
},
["Gale Call"] = {
278385,
},
["Cold-Hearted Instincts"] = {
278389,
},
["Makeshift Azerite Detector"] = {
278411,
},
["Eternal Rune Weapon"] = {
278479,
},
["Killer Frost"] = {
278480,
},
["Cankerous Wounds"] = {
278482,
},
["Bones of the Damned"] = {
278484,
},
["Last Surprise"] = {
278489,
},
["Thirsting Blades"] = {
278493,
},
["Storm Glider"] = {
278499,
},
["Eyes of Rage"] = {
278500,
},
["Cycle of Binding"] = {
278502,
},
["Lunar Shrapnel"] = {
278507,
},
["Gushing Lacerations"] = {
278509,
},
["Gory Regeneration"] = {
278510,
},
["Guardian's Wrath"] = {
278511,
},
["Midnight Salmon"] = {
278512,
},
["Pack Alpha"] = {
278528,
},
["Rapid Reload"] = {
278530,
},
["Wilderness Survival"] = {
278532,
},
["Up Close And Personal"] = {
278533,
},
["Galvanizing Spark"] = {
278536,
},
["Explosive Echo"] = {
278537,
},
["Duplicative Incineration"] = {
278538,
},
["Firemind"] = {
278539,
},
["Headless Horseman's Hearthstone"] = {
278559,
},
["Training of Niuzao"] = {
278569,
},
["Elusive Footwork"] = {
278571,
},
["Uplifted Spirits"] = {
278576,
},
["Meridian Strikes"] = {
278580,
},
["Grace of the Justicar"] = {
278593,
},
["Breaking Dawn"] = {
278594,
},
["Soaring Shield"] = {
278605,
},
["Inspiring Vanguard"] = {
278609,
},
["Relentless Inquisitor"] = {
278617,
337297,
},
["Contemptuous Homily"] = {
278629,
},
["Enduring Luminescence"] = {
278643,
},
["Word of Mending"] = {
278645,
},
["Sacred Flame"] = {
278655,
},
["Spectral Phoenix"] = {
278656,
},
["Chorus of Insanity"] = {
278661,
},
["Shrouded Suffocation"] = {
278666,
},
["Paradise Lost"] = {
278675,
},
["Ace Up Your Sleeve"] = {
278676,
},
["The First Dance"] = {
278681,
},
["Natural Harmony"] = {
278697,
},
["Call of Wa'mundi"] = {
278712,
},
["Spouting Spirits"] = {
278715,
},
["Sudden Onset"] = {
278721,
},
["Dreadful Calling"] = {
278727,
},
["Demonic Meteor"] = {
278737,
},
["Forbidden Knowledge"] = {
278738,
},
["Rolling Havoc"] = {
278747,
},
["Chaotic Inferno"] = {
278748,
},
["Lord of War"] = {
278752,
},
["Simmering Rage"] = {
278757,
},
["Reckless Flurry"] = {
278758,
},
["Callous Reprisal"] = {
278760,
},
["Iron Fortress"] = {
278765,
},
["Looted Treasure"] = {
433659,
436108,
436238,
436250,
},
["Great Sea Ray"] = {
278803,
},
["Lion's Guile"] = {
278806,
},
["Lion's Grace"] = {
278815,
},
["Chill of the Runes"] = {
278859,
},
["Turbo-Chaged"] = {
278864,
},
["Wind-Up Utility Pylon"] = {
278869,
},
["Throw Tiki Tumbler"] = {
278872,
278879,
},
["Spectral Veil"] = {
278873,
},
["Conductive Antennae"] = {
278874,
},
["Venomous Tentacle"] = {
278876,
},
["Humming Dew"] = {
278878,
},
["Razorpetal"] = {
278880,
},
["Bottled Squall"] = {
278897,
},
["Glowfly Abdomen"] = {
278903,
},
["Stonebreaker Scale"] = {
278907,
},
["Trueflight Fletching"] = {
278908,
},
["Finely Serrated Tooth"] = {
278911,
},
["Throw Glowing Puffer"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Shimmerdust"] = {
278917,
},
["Fiery Hearthsteed"] = {
278966,
},
["Surf Jelly"] = {
278979,
},
["Cursed Vision"] = {
279058,
},
["Gnoll Targetting Barrel"] = {
279063,
},
["Ghostly Pet Biscuit"] = {
279065,
},
["Weary Spirit Binding Return"] = {
279066,
},
["Summon Party Totem"] = {
279072,
},
["Disco Jellyfish"] = {
279073,
},
["Akunda Firepit"] = {
279076,
},
["Cleansing Swing"] = {
279078,
},
["Traveler's Skull"] = {
279083,
},
["Critter Combustion"] = {
279092,
},
["Throw Explosive Device"] = {
279100,
},
["Rooter"] = {
279129,
},
["Battle Potion of Intellect"] = {
279151,
279164,
},
["Battle Potion of Agility"] = {
279152,
279161,
},
["Battle Potion of Strength"] = {
279153,
279170,
},
["Battle Potion of Stamina"] = {
279154,
279167,
},
["Brutus"] = {
279171,
},
["Bloodsport"] = {
279172,
},
["Abyssal Eel"] = {
279205,
},
["Seabreeze Bumblebee"] = {
279206,
},
["Corlain Falcon"] = {
279207,
},
["Drustvar Piglet"] = {
279208,
},
["Frenzied Cottontail"] = {
279209,
},
["Bilefang Skitterer"] = {
279210,
},
["Greatwing Macaw"] = {
279211,
},
["Mechanical Prairie Dog"] = {
279212,
},
["Wicker Pup"] = {
279213,
},
["Tiny Direhorn"] = {
279214,
},
["Zandalari Shinchomper"] = {
279215,
},
["Bloodfeaster Larva"] = {
279216,
},
["Tragg the Curious"] = {
279217,
},
["Lil' Ben'fon"] = {
279218,
},
["Ranishu Runt"] = {
279219,
},
["Child of Jani"] = {
279220,
},
["Swamp Toad"] = {
279221,
},
["Accursed Hexxer"] = {
279224,
},
["Saurolisk Hatchling"] = {
279225,
},
["Blue Flitter"] = {
279226,
},
["Freshwater Pincher"] = {
279227,
},
["Crimson Frog"] = {
279228,
},
["Barnacled Hermit Crab"] = {
279230,
},
["Sandstinger Wasp"] = {
279231,
},
["Cou'pa"] = {
279232,
},
["Carnivorous Lasher"] = {
279233,
},
["Azeriti"] = {
279234,
},
["Silver Sides"] = {
279266,
},
["Jawed"] = {
279268,
},
["Charming"] = {
279270,
},
["[DNT] Kill Credit"] = {
315139,
320384,
321418,
321730,
321733,
385080,
432324,
432325,
433943,
446511,
459811,
460383,
460413,
463245,
463261,
464466,
464625,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
468705,
474280,
1246148,
1273041,
1311702,
},
["[DNT] Cancel Aura"] = {
1235598,
},
["Feed Brutosaur a Fruitcake"] = {
279312,
},
["+20 Kul Tiran Engineering"] = {
279347,
},
["Digitized Assistant"] = {
279359,
},
["Finicky Gauntlet"] = {
279361,
},
["Sporonite Bomb"] = {
279367,
},
["Drop of Azerite"] = {
279365,
},
["Enthralling"] = {
279366,
},
["Mechanized Gulper"] = {
279368,
},
["Gigan Tarantula"] = {
279371,
},
["Queen Cobra"] = {
279372,
},
["Vulpera Scrapper's Armor"] = {
279407,
},
["Voldunai Battle Banner"] = {
279408,
},
["Butcher Cut"] = {
279426,
},
["Lost Platysaur"] = {
279433,
},
["Baby Crawg"] = {
279435,
},
["Conqueror's Scythemaw"] = {
279454,
},
["Highland Mustang"] = {
279456,
},
["Broken Highland Mustang"] = {
279457,
},
["Twilight Avenger"] = {
279466,
},
["Craghorn Chasm-Leaper"] = {
279467,
},
["Qinsho's Eternal Hound"] = {
279469,
},
["Palehide Direhorn"] = {
279474,
},
["Flashback"] = {
279486,
},
["Net-o-Matic 5000"] = {
279490,
},
["Gut"] = {
1251228,
},
["Blood Mist"] = {
279524,
},
["Wild Fleshrending"] = {
279527,
},
["Layered Mane"] = {
279552,
},
["Swift Albino Raptor"] = {
279569,
},
["Dreadtick Leecher"] = {
279576,
},
["Revolving Blades"] = {
279581,
},
["Lil' Donkey"] = {
279608,
},
["Skullripper"] = {
279611,
},
["Fuzzy Creepling"] = {
279631,
},
["Aldrusian Sproutling"] = {
279638,
},
["Lively Spirit"] = {
279642,
},
["Voidwiggler"] = {
279643,
},
["Teeny Titan Orb"] = {
279657,
},
["Scabby"] = {
279686,
},
["Laser Pointer"] = {
279704,
},
["Ragepeep"] = {
279723,
},
["Foulfeather"] = {
279724,
},
["Essence of Summoning"] = {
279740,
279758,
279764,
279792,
},
["Scroll of Luxurious Recall"] = {
279741,
},
["Inner Truth"] = {
279742,
},
["Robot Mouse"] = {
279765,
},
["Grove Tending"] = {
279778,
},
["Bone Throw"] = {
279786,
},
["Igneous Potential"] = {
279829,
},
["Glacial Assault"] = {
279854,
},
["Anomalous Impact"] = {
279867,
},
["Witherbark Direwing"] = {
279868,
},
["Supreme Commander"] = {
279878,
},
["Torga's Swiftness"] = {
279882,
},
["Bursting Flare"] = {
279909,
},
["Open Palm Strikes"] = {
279918,
},
["Earthlink"] = {
279926,
},
["Fozling"] = {
279929,
},
["Squawkling"] = {
279930,
},
["Brazier Cap"] = {
279934,
},
["Foul Belly"] = {
279963,
},
["Spectral Visage"] = {
279977,
},
["Syndicate Mask"] = {
279983,
},
["Throw Magic Fun Rock"] = {
279989,
},
["Heartsbane Curse"] = {
279997,
},
["Drust Soulcatcher"] = {
280007,
},
["Feed Brutosaur a Primitive Watermelon"] = {
280050,
},
["Feed Brutosaur Snake on a Stick"] = {
280051,
},
["Coldrage's Cooler"] = {
280053,
},
["Deepforged Plating"] = {
280058,
},
["Blackrock Plating"] = {
280059,
},
["Ratwhisker Luckydo"] = {
280064,
},
["Rabbit's Charm"] = {
280065,
},
["Springstep Cola"] = {
280070,
},
["Clashgrain Bar"] = {
280071,
},
["Spear-Mint Gum"] = {
280073,
},
["\"Healthy\" Chips"] = {
280074,
},
["Unforged Armor"] = {
280080,
},
["Witherbark Gong"] = {
280084,
},
["Engineered Spyglass"] = {
280091,
},
["Tracking Flag"] = {
280114,
},
["Kovork Kostume"] = {
280121,
},
["Molok Morion"] = {
280133,
},
["Flashfire Brew"] = {
280134,
},
["Bumbles"] = {
280157,
},
["Lil' Siege Tower"] = {
280185,
},
["Lil' War Machine"] = {
280188,
},
["Toy Siege Tower"] = {
280190,
},
["Toy War Machine"] = {
280196,
},
["Hexwurst"] = {
280276,
},
["Heartsbane Hexwurst"] = {
280282,
},
["Dagger in the Back"] = {
280284,
},
["Oomgut Ritual Drum"] = {
280308,
},
["Craft Wicker Pup"] = {
280310,
},
["Sunscale Hatchling"] = {
280331,
},
["Bloodstone Tunneler"] = {
280332,
},
["Muskflank Calfling"] = {
280334,
},
["Juvenile Brineshell"] = {
280335,
},
["Kunchong Hatchling"] = {
280336,
},
["Coldlight Surfrunner"] = {
280337,
},
["Voru'kar Leecher"] = {
280338,
},
["Thunderous Blast"] = {
280380,
},
["Blood Rite"] = {
280407,
},
["Incite the Pack"] = {
280410,
},
["Swirling Sands"] = {
280429,
},
["Archive of the Titans"] = {
280555,
},
["Laser Matrix"] = {
280559,
},
["Glory in Battle"] = {
280577,
},
["Retaliatory Fury"] = {
280579,
},
["Combined Might"] = {
280580,
},
["Collective Will"] = {
280581,
},
["Battlefield Focus"] = {
280582,
},
["Sylvanas' Resolve"] = {
280598,
},
["Check Uniqueness"] = {
280608,
352230,
},
["Gearspring Hopper"] = {
280617,
},
["Bloated Bloodfeaster"] = {
280618,
},
["Liberator's Might"] = {
280623,
},
["Last Gift"] = {
280624,
},
["Stronger Together"] = {
280625,
},
["Stand As One"] = {
280626,
},
["Battlefield Precision"] = {
280627,
},
["Anduin's Dedication"] = {
280628,
},
["Whiskerwax Candle"] = {
280632,
},
["Bucketshell"] = {
280727,
},
["Sir Snips"] = {
280728,
},
["Frenzied Feltalon"] = {
280729,
},
["Pureheart Courser"] = {
280730,
},
["Legion Legendary - Increase Damage Done"] = {
280737,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Orgrimmar Hero's War Banner"] = {
280827,
},
["Stormwind Champion's War Banner"] = {
280828,
},
["Prestigious Bloodforged Courser"] = {
281044,
},
["Glorious Pennant"] = {
281194,
},
["Ogre Ambassador"] = {
281266,
},
["Trogg Disguise"] = {
281298,
},
["Hozen Around"] = {
281302,
},
["Skeletal Monkey Mask"] = {
281303,
},
["Admirer"] = {
281372,
},
["Teleport: Dazar'alor"] = {
289283,
},
["Binding"] = {
281423,
},
["Process Improvement"] = {
281543,
281797,
},
["Landoi's Scrutiny"] = {
281544,
},
["Leyshock's Grand Compilation"] = {
281547,
},
["Meat Wagon"] = {
281554,
},
["Adding"] = {
456535,
456550,
456551,
456552,
456553,
456554,
456555,
456556,
456557,
456558,
456559,
456560,
456561,
456957,
456958,
456959,
456960,
456962,
456963,
456965,
456966,
456967,
456969,
456970,
456971,
456972,
456979,
456980,
456981,
456982,
456983,
456984,
456987,
456988,
456989,
456990,
456991,
456993,
456994,
456995,
456996,
456997,
456998,
456999,
457001,
457002,
457003,
457004,
457005,
457006,
457007,
457008,
464659,
464725,
464726,
464727,
474559,
474561,
474562,
474563,
474572,
474573,
474574,
474576,
474577,
474578,
474579,
474580,
474581,
474582,
474583,
474584,
474585,
474586,
474587,
474588,
474589,
474590,
474591,
474592,
474593,
474594,
474595,
474596,
474599,
474600,
474601,
474605,
474606,
474607,
474608,
474609,
474610,
474611,
474612,
474613,
474614,
474615,
474616,
474617,
474618,
474619,
474620,
474621,
474622,
474623,
474624,
474625,
474626,
474627,
474628,
474629,
1224959,
1224961,
1224962,
1224963,
1224964,
1224965,
1224967,
1224968,
1224970,
1224972,
1224973,
1224974,
1224978,
1224979,
1224981,
1224982,
1224983,
1224985,
1224988,
1224989,
1224990,
1224991,
1224993,
1224994,
1224995,
1224996,
1224998,
1225000,
1225001,
1225061,
1225062,
1225063,
1225064,
1225065,
1225066,
1225067,
1225068,
1225069,
1225070,
1225072,
1225073,
1225076,
1225077,
1225079,
1225080,
1225081,
1225082,
1225083,
1225084,
1225085,
1225087,
1225088,
1225089,
1225090,
1225091,
1225092,
1225093,
1248523,
1248525,
1248526,
1248527,
1248529,
1248531,
1248532,
1248551,
1248552,
1248553,
1248554,
1248555,
1248556,
1248557,
1248558,
1248559,
1248560,
1248561,
1248562,
1248564,
1248565,
1248566,
1248577,
1248578,
1248579,
1248580,
1248581,
1248582,
1248583,
1248584,
1248585,
1248586,
1248587,
1248588,
1248589,
1248590,
1248591,
1248592,
1248593,
1248594,
1261812,
1261816,
1261817,
1261818,
1262069,
1262070,
1262071,
1262072,
1262113,
1262186,
1262188,
1262189,
1262268,
1262270,
1262271,
1262272,
1288603,
1288604,
1288605,
1288606,
1288609,
1288610,
1288611,
1288612,
1288613,
1288614,
1288615,
1288616,
1288617,
1288618,
1288619,
1288620,
1314571,
1314982,
1315161,
1315163,
1315173,
1315184,
1315186,
1315188,
},
["The Topless Tower"] = {
281613,
},
["Cut of Death"] = {
281712,
},
["Vile Bile"] = {
281720,
},
["Seabreeze"] = {
281723,
},
["Captain's Dustfinders"] = {
281725,
},
["Anchor Chain Girdle"] = {
281726,
},
["Restlessness"] = {
281735,
},
["Tradewinds"] = {
281841,
},
["Test Pet"] = {
281878,
},
["Vicious Black Warsaber"] = {
281887,
},
["Vicious White Warsaber"] = {
281888,
},
["Vicious White Bonesteed"] = {
281889,
},
["Vicious Black Bonesteed"] = {
281890,
},
["Secret Fish"] = {
281910,
},
["BOOM-O-MATIC 9000"] = {
377680,
},
["Gift of Wind"] = {
288304,
},
["Infiltrating"] = {
282119,
},
["Sinister Combatant's Satin Bracers"] = {
282165,
282166,
},
["Sinister Combatant's Satin Belt"] = {
282169,
282170,
},
["Sinister Combatant's Satin Pants"] = {
282176,
282177,
},
["Sinister Combatant's Satin Mittens"] = {
282192,
282193,
},
["Sinister Combatant's Satin Boots"] = {
282195,
282196,
},
["Sinister Combatant's Satin Cloak"] = {
282275,
282276,
},
["Sinister Combatant's Bow"] = {
282278,
282281,
},
["Sinister Combatant's Mail Armguards"] = {
282288,
282289,
},
["Sinister Combatant's Mail Waistguard"] = {
282291,
282292,
},
["Sinister Combatant's Mail Leggings"] = {
282303,
282305,
},
["Sinister Combatant's Mail Gauntlets"] = {
282307,
282308,
},
["Sinister Combatant's Mail Treads"] = {
282310,
282311,
},
["Sinister Combatant's Leather Armguards"] = {
282313,
282314,
},
["Sinister Combatant's Leather Waistguard"] = {
282319,
282320,
},
["Sinister Combatant's Leather Leggings"] = {
282322,
282323,
},
["Sinister Combatant's Leather Gauntlets"] = {
282325,
282326,
},
["Sinister Combatant's Leather Treads"] = {
282328,
282329,
},
["Sinister Combatant's Intuitive Staff"] = {
282344,
282345,
},
["Summon Short-Fused Bomb Bots"] = {
282460,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Mending Time"] = {
282473,
},
["Summon Ub3r-Improved Target Dummy"] = {
282485,
},
["Summon Ub3r S3ntry Mk. X8.0"] = {
282519,
},
["Invent!"] = {
298196,
298221,
},
["Kul Tiran Charger"] = {
282682,
},
["Umbral Shell"] = {
295271,
},
["Iwen's Enchanting Rod"] = {
282748,
287494,
},
["Custody of the Deep"] = {
292650,
},
["Oceanic Embrace"] = {
282788,
},
["Naga Hide"] = {
298441,
298442,
300789,
},
["Platinum Plating"] = {
299869,
},
["Sinister Combatant's Etched Vessel"] = {
282804,
282805,
},
["Sinister Combatant's Discombobulator"] = {
282807,
282808,
},
["Sinister Combatant's Stormsteel Destroyer"] = {
282810,
282811,
},
["Sinister Combatant's Sorcerous Scepter"] = {
282855,
282857,
},
["Sinister Combatant's Polearm"] = {
282860,
282861,
},
["Sinister Combatant's Shanker"] = {
282863,
282864,
},
["Sinister Combatant's Spellblade"] = {
282866,
282867,
},
["Sinister Combatant's Deckpounder"] = {
282869,
282870,
},
["Sinister Combatant's Cutlass"] = {
282872,
282873,
},
["Sinister Combatant's Shield"] = {
282878,
282879,
},
["Sinister Combatant's Plate Armguards"] = {
283237,
283238,
},
["Example"] = {
282930,
},
["Ub3r-Module: Training Dummy"] = {
283094,
},
["Ub3r-Module: Short-Fused Bomb Bots"] = {
283098,
},
["Ub3r-Module: S3ntry MK X8.0"] = {
283100,
},
["Trident Head"] = {
283101,
},
["Trident Haft"] = {
283102,
},
["Reading Scroll"] = {
430024,
},
["Sinister Combatant's Plate Waistguard"] = {
283240,
283241,
},
["Sinister Combatant's Plate Greaves"] = {
283243,
283244,
},
["Sinister Combatant's Plate Gauntlets"] = {
283247,
283248,
},
["Sinister Combatant's Plate Boots"] = {
283250,
283251,
},
["Summon Sign"] = {
283455,
291486,
},
["Throw Amberseed Bun"] = {
283511,
},
["Horse Balloon"] = {
283740,
},
["Murloc Balloon"] = {
283741,
},
["Wolf Balloon"] = {
283744,
},
["Rhan'ka's Escape Plan"] = {
283910,
},
["Wine Glass"] = {
1264653,
},
["Bwonsamdi's Bargain"] = {
288186,
},
["Contract: 7th Legion"] = {
284275,
284293,
284294,
},
["Contract: The Honorbound"] = {
284277,
284296,
284297,
},
["Words of Akunda"] = {
284357,
},
["Collect Souls"] = {
284447,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Reclaim Outpost"] = {
284919,
284920,
284921,
284922,
284923,
284924,
284925,
284926,
284927,
284928,
284929,
284930,
284932,
},
["Gift of N'Zoth"] = {
295689,
},
["Fortified Deep Sea Breeches"] = {
285085,
},
["Fortified Deep Sea Gloves"] = {
285086,
},
["Fortified Mistscale Boots"] = {
285087,
},
["Fortified Mistscale Greaves"] = {
285088,
},
["Fortified Stormsteel Girdle"] = {
285089,
},
["Fortified Stormsteel Legguards"] = {
285090,
},
["Fortified Tempest Boots"] = {
285091,
},
["Fortified Tempest Leggings"] = {
285092,
},
["Tempered Deep Sea Breeches"] = {
285093,
},
["Tempered Deep Sea Gloves"] = {
285094,
},
["Tempered Mistscale Boots"] = {
285095,
},
["Tempered Mistscale Greaves"] = {
285096,
},
["Tempered Stormsteel Girdle"] = {
285097,
},
["Tempered Stormsteel Legguards"] = {
285098,
},
["Tempered Tempest Boots"] = {
285099,
},
["Tempered Tempest Leggings"] = {
285100,
},
["Humanizing Potion"] = {
285343,
},
["T-Shirt Enthusiast"] = {
285357,
},
["Lunar Elder's Hearthstone"] = {
285362,
},
["Peddlefeet's Lovely Hearthstone"] = {
285424,
},
["Thunder Jolt"] = {
285469,
},
["Frozen Flow"] = {
285471,
},
["Kaja'mite Surge"] = {
285475,
},
["Ferocity of the Skrog"] = {
285482,
},
["Might of the Blackmaw"] = {
285489,
},
["Moon Touched"] = {
285495,
},
["Gurubashi Pride"] = {
285499,
},
["Blue Dragon Head Costume"] = {
285519,
},
["Green Dragon Head Costume"] = {
285520,
},
["Blue Dragon Body Costume"] = {
285521,
},
["Green Dragon Body Costume"] = {
285522,
},
["Blue Dragon Tail Costume"] = {
285523,
},
["Green Dragon Tail Costume"] = {
285524,
},
["Corrosive Bile"] = {
1292185,
},
["Vantus Rune: Battle of Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Enchanted Tiki Mask"] = {
285644,
},
["Scarlet Herring Lure"] = {
285706,
},
["Shard of Vesara"] = {
285730,
},
["Revealing"] = {
331998,
},
["Redridge Tarantula"] = {
285843,
},
["Outpost Upgrade"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Vantus Rune: Crucible of Storms"] = {
285902,
285925,
285926,
285927,
},
["Straight, No Chaser"] = {
285958,
},
["Noble Gardener's Hearthstone"] = {
286031,
},
["Sanguinated Feast"] = {
286050,
287110,
287112,
},
["Replicating Shadows"] = {
286121,
},
["Calibrating"] = {
286178,
},
["Light's Decree"] = {
286229,
},
["Worn Cloak"] = {
286277,
},
["Fire Eater's Hearthstone"] = {
286331,
},
["Gladiator's Safeguard"] = {
286341,
},
["Gladiator's Maledict"] = {
286349,
305251,
305252,
},
["Brewfest Reveler's Hearthstone"] = {
286353,
},
["Empyrean Power"] = {
286390,
},
["Interdimensional Pet Portal"] = {
286438,
},
["Mechantula"] = {
286472,
286478,
286514,
},
["Feathers"] = {
286474,
},
["Thunder Lizard Runt"] = {
286482,
},
["Child of Pa'ku"] = {
286483,
},
["Spawn of Krag'wa"] = {
286484,
},
["Embiggining"] = {
286559,
},
["Nothing Personal"] = {
286573,
},
["Mechanical Cockroach"] = {
286574,
},
["Leper Rat"] = {
286576,
},
["Alarm-O-Dog"] = {
286582,
},
["Dance of Chi-Ji"] = {
286585,
},
["Mini Spider Tank"] = {
286790,
},
["Helchains"] = {
286832,
},
["Wicker Wraith"] = {
286837,
},
["Resonant Focus"] = {
374543,
},
["SP1-R1-73D Bionic Bifocals"] = {
286865,
},
["Charged SP1-R1-73D Bionic Bifocals"] = {
286866,
},
["SP1-R1-73D Gearspun Goggles"] = {
286868,
},
["Charged SP1-R1-73D Gearspun Goggles"] = {
286869,
},
["SP1-R1-73D Orthogonal Optics"] = {
286871,
},
["Charged SP1-R1-73D Orthogonal Optics"] = {
286872,
},
["SP1-R1-73D Synthetic Specs"] = {
286874,
},
["Charged SP1-R1-73D Synthetic Specs"] = {
286875,
},
["Spirited Alchemist Stone"] = {
286922,
},
["Eternal Alchemist Stone"] = {
286923,
},
["Tectonic Thunder"] = {
286949,
},
["Smuggler"] = {
287028,
287113,
},
["Re-Discombobulator"] = {
287052,
},
["Fury of Xuen"] = {
287055,
440837,
},
["Baleful Invocation"] = {
287059,
},
["Citizens Brigade Whistle"] = {
287080,
},
["Dire Consequences"] = {
287093,
},
["Emergency Repairs"] = {
291077,
},
["Righteous Conviction"] = {
287126,
},
["Early Harvest"] = {
287251,
},
["Glimmer of Light"] = {
287268,
},
["Frostwhelp's Indignation"] = {
287283,
},
["Mana Crystal Collected"] = {
287287,
},
["Turn of the Tide"] = {
287300,
},
["Promise of Deliverance"] = {
287336,
},
["Sudden Revelation"] = {
287355,
},
["Bastion of Might"] = {
287377,
},
["Potion of the Unveiling Eye"] = {
287443,
287448,
287449,
},
["Shadow of Elune"] = {
287467,
},
["Explosives Pack"] = {
290190,
},
["Enveloping Protection"] = {
287568,
287603,
},
["Ancients' Bulwark"] = {
287604,
},
["Azerite Vacuumizer"] = {
287634,
},
["Apothecary's Concoctions"] = {
287631,
},
["Chaos Shards"] = {
287637,
},
["Echoing Blades"] = {
287649,
},
["Endless Hunger"] = {
287662,
},
["For da Blood God!"] = {
287688,
},
["Superior Stratagem"] = {
287699,
},
["Surging Shots"] = {
287707,
336867,
},
["Death Denied"] = {
287717,
},
["Empyreal Ward"] = {
287729,
},
["Thunderaan's Fury"] = {
287768,
},
["Arcanic Pulsar"] = {
287773,
},
["Ancient Ankh Talisman"] = {
287774,
},
["Switch Hitter"] = {
287803,
},
["Use Jury-Rigged Hand Cannon"] = {
287816,
},
["Fight or Flight"] = {
287818,
},
["Terror of the Mind"] = {
287822,
},
["Secret Infusion"] = {
287829,
},
["Bwonsamdi's Pact"] = {
364915,
},
["V.I.G.O.R. Engaged"] = {
287915,
},
["Oscillating Overload"] = {
287917,
},
["Nature's Salve"] = {
287938,
},
["Dasher"] = {
287997,
},
["Mirror of Entwined Fate"] = {
287999,
},
["Trecker"] = {
288006,
},
["Tanzil"] = {
288009,
},
["Diamond Barrier"] = {
288034,
},
["Wild Berry Bread"] = {
288029,
},
["Seasoned Steak and Potatoes"] = {
288033,
},
["Surging Elemental"] = {
288046,
},
["Proper Parrot"] = {
288054,
},
["Unbridled Ferocity"] = {
288056,
},
["Lying In Wait"] = {
288079,
},
["Cold Steel, Hot Blood"] = {
288080,
},
["Quick Thinking"] = {
288121,
},
["R.A.G.E."] = {
288173,
},
["Set Keystone Level: 14"] = {
288227,
},
["Set Keystone Level: 13"] = {
288228,
},
["Set Keystone Level: 12"] = {
288229,
},
["Set Keystone Level: 11"] = {
288230,
},
["Set Keystone Level: 10"] = {
288231,
},
["Set Keystone Map: Atal'dazar"] = {
288235,
},
["Set Keystone Map: Freehold"] = {
288237,
},
["Set Keystone Map: Kings' Rest"] = {
288239,
},
["Set Keystone Map: Shrine of the Storm"] = {
288241,
},
["Set Keystone Map: Siege of Boralus"] = {
288242,
},
["Set Keystone Map: Temple of Sethraliss"] = {
288243,
},
["Set Keystone Map: The MOTHERLODE!!"] = {
288244,
},
["Set Keystone Map: The Underrot"] = {
288246,
},
["Set Keystone Map: Tol Dagor"] = {
288247,
},
["Set Keystone Map: Waycrest Manor"] = {
288248,
},
["Add Keystone Affix: Infested"] = {
288250,
},
["Invocation of Yu'lon"] = {
289521,
},
["Kimbul's Razor Claw"] = {
288328,
},
["Magus of the Dead"] = {
288417,
},
["Blackpaw"] = {
288438,
},
["Striking the Anvil"] = {
288452,
},
["Darkshore Sentinel"] = {
288486,
},
["Ashenvale Chimaera"] = {
288495,
},
["Frightened Kodo"] = {
288499,
},
["Umber Nightsaber"] = {
288503,
},
["Kaldorei Nightsaber"] = {
288505,
},
["Sandy Nightsaber"] = {
288506,
},
["Ravasaur Food"] = {
288515,
},
["Magical Life"] = {
288555,
},
["Primeval Intuition"] = {
288570,
},
["Gust of Cyclarus"] = {
288582,
},
["Blue Marsh Hopper"] = {
288587,
},
["Yellow Marsh Hopper"] = {
288589,
},
["Detective Ray"] = {
288592,
},
["Hydrath Water Droplet"] = {
288595,
},
["Everburning Treant"] = {
288597,
},
["Void Jelly"] = {
288598,
},
["Zur'aj the Depleted"] = {
288600,
},
["7th Legion Scouting Map"] = {
288601,
},
["Honorbound Scouting Map"] = {
288602,
},
["Glory of the Dawn"] = {
288634,
},
["Saltwater Seahorse"] = {
288711,
},
["Stonehide Elderhorn"] = {
288712,
},
["Bloodthirsty Dreadwing"] = {
288714,
},
["Bloodgorged Hunter"] = {
288720,
},
["Island Thunderscale"] = {
288721,
},
["Risen Mare"] = {
288722,
},
["Rubyshell Krolusk"] = {
288735,
},
["Azureshell Krolusk"] = {
288736,
},
["Priestess' Moonsaber"] = {
288740,
},
["Seductive Power"] = {
288749,
},
["Chaotic Transformation"] = {
288754,
},
["Gnarlwood Waveboard"] = {
288758,
},
["Bonded Souls"] = {
288802,
},
["Bloody Runeblade"] = {
289339,
},
["Meerah's Jukebox"] = {
288851,
},
["Baby Stonehide"] = {
288867,
},
["Leatherwing Screecher"] = {
288868,
},
["Rotting Ghoul"] = {
288870,
},
["Needleback Pup"] = {
288875,
},
["Hour of Reaping"] = {
288878,
},
["Shadefeather Hatchling"] = {
288889,
},
["Albino Duskwatcher"] = {
288890,
},
["Firesting Buzzer"] = {
288895,
},
["Lord Woofington"] = {
288901,
},
["Tonguelasher"] = {
288910,
},
["Scritches"] = {
288914,
},
["Thunderscale Whelpling"] = {
288916,
},
["Crimson Octopode"] = {
288919,
},
["Treacherous Covenant"] = {
288953,
},
["Blood-Soaked Tome of Dark Whispers"] = {
288956,
},
["Thrive in Chaos"] = {
288973,
},
["Keep Your Wits About You"] = {
288979,
},
["G.M.O.D."] = {
289083,
},
["Dazar'alor Windreaver"] = {
289101,
},
["Imbued Kraken's Eye Loop"] = {
289174,
},
["Emblazoned Kraken's Eye Loop"] = {
289175,
},
["Spirited Kraken's Eye Loop"] = {
289180,
},
["Eternal Kraken's Eye Loop"] = {
289181,
},
["Dark Ranger's Spare Cowl"] = {
291148,
},
["Kelp'thar Gas"] = {
289209,
},
["Spirit Healer: Brynja"] = {
289277,
},
["RPPM Debug 1"] = {
289281,
},
["RPPM Debug 2"] = {
289285,
},
["RPPM Debug 3"] = {
289287,
},
["RPPM Debug 4"] = {
289289,
},
["Glyph of the Tides"] = {
289312,
289313,
},
["Burst of Savagery"] = {
289314,
},
["Exit Strategy"] = {
289322,
},
["Cranky Crab"] = {
289330,
},
["Hand Anchor"] = {
289337,
},
["Glyph of Storm's Wake"] = {
289356,
},
["Nightwreathed Watcher"] = {
289359,
},
["Pandemic Invocation"] = {
289364,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Echo of Elune"] = {
289474,
},
["Incandescent Luster"] = {
289522,
},
["Everchill"] = {
289525,
},
["Proudmoore Music Box"] = {
289531,
},
["Goldtusk Breakfast Buffet"] = {
289533,
},
["Bowl of Glowing Pufferfish"] = {
289536,
},
["Glacial Tidestorm"] = {
289555,
},
["Rebuilt Gorilla Bot"] = {
289604,
},
["Rebuilt Mechanical Spider"] = {
289605,
},
["Albatross Hatchling"] = {
289606,
},
["Crimson Bat Pup"] = {
289622,
},
["Cobalt Raven"] = {
289629,
},
["Violet Abyssal Eel"] = {
289633,
},
["Bruce"] = {
289639,
},
["Craft Mechanical Spider"] = {
289815,
},
["Craft Mechanical Gorilla"] = {
289816,
},
["Spirit Walking"] = {
289849,
},
["Blight Bomber"] = {
289887,
},
["Glaive Tosser"] = {
289888,
},
["Draught of Ten Lands"] = {
289982,
},
["Primal Enchantment"] = {
290028,
},
["Gloaming Powder"] = {
290031,
},
["Hymn of Zeal"] = {
290032,
},
["Bolstering Bellow"] = {
290033,
},
["Ink Siphon"] = {
290118,
},
["Extract Jewel"] = {
290119,
},
["Focus Light"] = {
290120,
},
["Ub3r-Construction"] = {
290121,
},
["Sylverian Dreamer"] = {
290132,
},
["Vulpine Familiar"] = {
290133,
},
["Hogrus, Swine of Good Fortune"] = {
290134,
},
["Horde's Might Firework"] = {
290151,
},
["Lion's Pride Firework"] = {
290152,
},
["Ethereal Transmorpher"] = {
290154,
},
["Capturing Soul"] = {
290219,
},
["Detoxified Blight Grenade"] = {
290225,
},
["Coin Stamp"] = {
290234,
},
["High Tinker's Expertise"] = {
290240,
},
["Gilded Path"] = {
290243,
},
["Light of the Sea"] = {
290249,
},
["Mech-Jockey"] = {
290255,
},
["Highborne Memento"] = {
290280,
},
["Wonderwing 2.0"] = {
290328,
},
["Pry Gem"] = {
290333,
},
["Taste of Victory"] = {
292137,
},
["Sunset Amber"] = {
290364,
},
["Sapphire of Brilliance"] = {
290365,
},
["Emerald of Vigor"] = {
290367,
},
["Diamond of Sustenance"] = {
290370,
},
["Star Topaz"] = {
290371,
},
["Crackling Tourmaline"] = {
290372,
},
["Boralus Blood Sausage"] = {
290472,
290473,
},
["Bewitching Tea Set"] = {
290483,
},
["Master Shell Game"] = {
290618,
},
["Azerite Firework Launcher"] = {
290627,
},
["Receive Sword"] = {
292237,
},
["Rallying War Banner"] = {
290636,
},
["Golden Glow"] = {
455486,
},
["Aerial Unit R-21/X"] = {
290718,
},
["Carving"] = {
296625,
},
["Imbued Alchemist Stone"] = {
291085,
},
["Emblazoned Alchemist Stone"] = {
291086,
},
["Emblazoned Synthetic Specs"] = {
291090,
},
["Emblazoned Gearspun Goggles"] = {
291092,
},
["Emblazoned Bionic Bifocals"] = {
291094,
},
["Emblazoned Orthogonal Optics"] = {
291096,
},
["Mr. Crabs"] = {
291203,
},
["Beakbert"] = {
291214,
},
["Froglet"] = {
291215,
},
["Scaley"] = {
291223,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Fiery Brinestone"] = {
291301,
},
["Amber Brinestone"] = {
291304,
},
["Jade Brinestone"] = {
291305,
},
["Azure Brinestone"] = {
291309,
},
["Violet Brinestone"] = {
291310,
},
["Spiritwalker's Hallowed Vessel"] = {
291371,
},
["Warlords Timewalking Marker"] = {
295950,
},
["Rusty Mechanocrawler"] = {
291492,
},
["Stoneclaw"] = {
291513,
},
["Tossing"] = {
291514,
291624,
291784,
291786,
295851,
298979,
324357,
},
["Wayward Spirit"] = {
291515,
},
["Comet"] = {
291517,
},
["Scrap Trap"] = {
291552,
378041,
},
["Baoh-Xi"] = {
291533,
},
["Azure Windseeker"] = {
291537,
},
["Unshackled Waveray"] = {
291538,
},
["Spirit of the Spring"] = {
291547,
},
["Kor'thik Swarmling"] = {
291548,
},
["Amberglow Stinger"] = {
291549,
},
["Spawn of Garalon"] = {
291553,
},
["Ravenous Prideling"] = {
291560,
},
["Re-enchanting"] = {
291620,
},
["Recalibrate"] = {
363152,
},
["Unlock Shackles"] = {
291851,
},
["Throw Mechano-Treat"] = {
291863,
},
["EMP Blast"] = {
291961,
},
["Ultrasafe Transporter: Mechagon"] = {
291981,
},
["Grease Trap"] = {
292061,
},
["Tiger Kelp"] = {
292187,
},
["Ankoan Waveray"] = {
292407,
},
["Rock Blossom"] = {
292408,
},
["Serpent's Kiss"] = {
292409,
},
["King's Bloom"] = {
292410,
},
["Azshari Bloatray"] = {
292419,
},
["Mud Root"] = {
292423,
},
["Sea Leaf"] = {
292424,
},
["Tideflower"] = {
292425,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Storm Nimbus"] = {
295812,
},
["Mallet of Thunderous Skins"] = {
292677,
292686,
293076,
},
["A Stitch in Time - Delormi's Synchronous Thread"] = {
292767,
},
["Synchronous Thread"] = {
292946,
},
["Dread"] = {
341492,
},
["Azeroth's Undying Gift"] = {
294951,
298278,
298279,
298280,
},
["Obleron Endurance"] = {
293025,
298370,
298383,
},
["Obleron Endurance x2"] = {
293026,
},
["Unwavering Ward"] = {
299538,
299539,
299540,
299541,
},
["Life-Binder's Invocation"] = {
299510,
299511,
299512,
299513,
},
["Judgment of Mechagon"] = {
301013,
},
["Prismatic Hypnosis"] = {
293404,
},
["Fishy Stench"] = {
293511,
},
["Silas' Stone of Transportation"] = {
293642,
},
["Secret Fish Goggles"] = {
293671,
},
["Silas' Vial of Continuous Curing"] = {
293795,
},
["Glyph of Dalaran Brilliance"] = {
293801,
},
["Silas' Potion of Prosperity"] = {
293945,
293946,
},
["Seeker's Music Box"] = {
294001,
},
["Royal Snapdragon"] = {
294038,
},
["Snapback Scuttler"] = {
294039,
},
["Stone of Elements"] = {
294117,
},
["X-995 Mechanocat"] = {
294143,
},
["Obsidian Worldbreaker"] = {
294197,
},
["Detoxifying Vial"] = {
294202,
},
["Lil' Nefarian"] = {
294206,
},
["Jingles"] = {
294211,
},
["Dottie"] = {
294231,
},
["Jolt Jerky"] = {
294253,
},
["Charged Sparkstone"] = {
294254,
},
["Ironspine Protocol"] = {
294255,
},
["Rubber Ball"] = {
294256,
},
["Voltweave Fez"] = {
294257,
},
["Slimy Sea Slug"] = {
294274,
},
["Slimy Otter"] = {
294275,
},
["Slimy Octopode"] = {
294276,
},
["Slimy Fangtooth"] = {
294277,
},
["Slimy Eel"] = {
294278,
},
["Slimy Darkhunter"] = {
294279,
},
["Slimy Hermit Crab"] = {
294280,
},
["Secret Spices"] = {
295694,
298397,
},
["Submerge Shards"] = {
294350,
},
["Ancient Tauren Talisman"] = {
294378,
},
["Alliance Glider"] = {
294383,
},
["Horde Glider"] = {
294384,
},
["G99.99 Landshark"] = {
302861,
},
["Bloating Fodder"] = {
294422,
298372,
},
["Diving Deterioration"] = {
294462,
},
["Sawblade Equipped"] = {
294703,
},
["Ensemble: Brawler's Garb"] = {
294522,
294523,
},
["Beastlord's Irontusk"] = {
294568,
},
["Beastlord's Warwolf"] = {
294569,
},
["Obleron Spikes"] = {
294578,
298363,
298379,
},
["Obleron Spikes x2"] = {
294587,
},
["Obleron Spikes x3"] = {
294588,
},
["Obleron Winds"] = {
294592,
298368,
298381,
},
["Obleron Winds x2"] = {
294593,
},
["Obleron Winds x3"] = {
294594,
},
["Obleron Talisman"] = {
294597,
298369,
298382,
},
["Obleron Talisman x2"] = {
294600,
},
["Obleron Talisman x3"] = {
294601,
},
["Obleron Ephemera"] = {
294602,
298371,
298384,
},
["Obleron Ephemera x2"] = {
294603,
},
["Obleron Venom"] = {
294609,
298365,
298380,
},
["Obleron Venom x2"] = {
294610,
},
["Brawler's Coastal Healing Potion"] = {
294622,
},
["Brawler's Battle Potion of Agility"] = {
294625,
},
["Brawler's Battle Potion of Strength"] = {
294626,
},
["Brawler's Battle Potion of Intellect"] = {
294627,
},
["Avatar of Bloodshed"] = {
294632,
},
["Avatar of Oblivion"] = {
294633,
},
["Avatar of the Bloodguard"] = {
294634,
},
["Commendation of the Arakkoa Outcasts"] = {
294666,
},
["Commendation of the Order of the Awakened"] = {
294671,
},
["Commendation of the Steamwheedle Preservation Society"] = {
294675,
},
["Commendation of the Saberstalkers"] = {
294678,
},
["Commendation of the Frostwolf Orcs"] = {
294680,
},
["Make Clean Murloc Sock"] = {
294692,
},
["Commendation of the Council of Exarchs"] = {
294702,
},
["Commendation of the Laughing Skull Orcs"] = {
294704,
},
["Commendation of the Sha'tari Defense"] = {
294705,
},
["Fart"] = {
294717,
},
["Infuse Heart of Azeroth"] = {
300948,
},
["Notorious Combatant's Plate Boots"] = {
294749,
294750,
},
["Notorious Combatant's Plate Gauntlets"] = {
294752,
294753,
},
["Notorious Combatant's Plate Greaves"] = {
294755,
294756,
},
["Notorious Combatant's Shield"] = {
294758,
294759,
},
["Notorious Combatant's Plate Waistguard"] = {
294761,
294762,
},
["Notorious Combatant's Plate Armguards"] = {
294764,
294765,
},
["Notorious Combatant's Cutlass"] = {
294767,
294768,
},
["Notorious Combatant's Deckpounder"] = {
294770,
294771,
},
["Notorious Combatant's Spellblade"] = {
294773,
294774,
},
["Notorious Combatant's Shanker"] = {
294776,
294777,
},
["Notorious Combatant's Polearm"] = {
294779,
294780,
},
["Notorious Combatant's Sorcerous Scepter"] = {
294782,
294783,
},
["Notorious Combatant's Discombobulator"] = {
294785,
294786,
},
["Notorious Combatant's Stormsteel Destroyer"] = {
294788,
294789,
},
["Notorious Combatant's Etched Vessel"] = {
294791,
294792,
},
["Notorious Combatant's Intuitive Staff"] = {
294794,
294795,
},
["Notorious Combatant's Leather Treads"] = {
294797,
294798,
},
["Notorious Combatant's Leather Gauntlets"] = {
294800,
294801,
},
["Notorious Combatant's Leather Leggings"] = {
294803,
294804,
},
["Notorious Combatant's Leather Waistguard"] = {
294806,
294807,
},
["Notorious Combatant's Leather Armguards"] = {
294809,
294810,
},
["Notorious Combatant's Mail Treads"] = {
294812,
294813,
},
["Notorious Combatant's Mail Gauntlets"] = {
294815,
294816,
},
["Notorious Combatant's Mail Leggings"] = {
294818,
294819,
},
["Notorious Combatant's Mail Waistguard"] = {
294821,
294822,
},
["Notorious Combatant's Mail Armguards"] = {
294824,
294825,
},
["Notorious Combatant's Bow"] = {
294827,
294828,
},
["Notorious Combatant's Satin Cloak"] = {
294830,
294831,
},
["Notorious Combatant's Satin Boots"] = {
294833,
294834,
},
["Notorious Combatant's Satin Mittens"] = {
294836,
294837,
},
["Notorious Combatant's Satin Pants"] = {
294839,
294840,
},
["Notorious Combatant's Satin Belt"] = {
294842,
294843,
},
["Notorious Combatant's Satin Bracers"] = {
294845,
294846,
},
["Sphere of Suppression"] = {
298292,
298418,
298419,
298420,
},
["Unstable Manapearl"] = {
294930,
},
["Submersible Propulsion Device"] = {
294985,
},
["Jelly Jam"] = {
294994,
},
["Apexis Focusing Shard"] = {
295017,
},
["Banner of the Burning Blade"] = {
295037,
},
["Fel-tainted Vessel"] = {
295042,
},
["Summon Hyper-Compressed Ocean"] = {
295044,
},
["Touch of the Everlasting"] = {
298412,
298414,
298415,
298416,
},
["Increased Phantasma"] = {
295070,
},
["Significant Phantasma"] = {
295071,
},
["Commendation of Vol'jin's Headhunters"] = {
295101,
},
["Commendation of the Hand of the Prophet"] = {
295102,
},
["Dredged Vitality"] = {
295131,
},
["Scouring Wake"] = {
295133,
},
["Deepstrider"] = {
295154,
},
["Worldvein Resonance"] = {
295160,
295186,
295208,
295209,
298606,
298607,
298609,
298611,
},
["Void Embrace"] = {
295174,
},
["Spiteful Binding"] = {
295175,
},
["Mawrat Harness"] = {
342780,
},
["Undying Pact"] = {
295193,
295198,
},
["Essence of the Focusing Iris"] = {
298618,
298620,
298621,
298623,
},
["Drowning Tide"] = {
295254,
},
["Scrap Grenade"] = {
295294,
},
["Purification Protocol"] = {
299316,
299317,
299318,
299320,
},
["Shattered Psyche"] = {
344662,
},
["Ironclad Frostclaw"] = {
295386,
},
["Bloodflank Charger"] = {
295387,
},
["Oblivion Spear"] = {
295391,
},
["Unagi Skewer"] = {
295402,
303788,
},
["Insidious Gift"] = {
295501,
295508,
295513,
},
["Mariner's Ward"] = {
295411,
296456,
},
["Unbound Anguish"] = {
295427,
},
["Ephemeral Vigor"] = {
295430,
},
["Indiscriminate Consumption"] = {
295440,
295962,
},
["Phantom Pain"] = {
295446,
},
["Ensemble: Amaranthine Path Armor"] = {
295447,
},
["Ensemble: Chainmail of the Timeless Hunt"] = {
295464,
},
["Ensemble: Restless Dreambound Battlegear"] = {
295471,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Hati Wipe"] = {
295523,
},
["Ensemble: Tranquil Spiritbind Regalia"] = {
295589,
},
["Deepcoral Pod"] = {
295610,
},
["Equip Shield"] = {
295646,
},
["Equip Gloves"] = {
295662,
},
["Golden Idol"] = {
295732,
},
["Chum"] = {
377850,
},
["Condensed Life-Force"] = {
299312,
299313,
299314,
299315,
},
["Molted Shell"] = {
295858,
},
["Farseer's Lesson"] = {
295948,
},
["Crumbling Aegis"] = {
295963,
298391,
},
["Curious Miasma"] = {
295965,
298393,
},
["Echo of Azeroth"] = {
295978,
},
["Kill Credit: Chum collected"] = {
295996,
},
["The Ever-Rising Tide"] = {
299514,
299515,
299516,
299517,
},
["Artifice of Time"] = {
299506,
299507,
299508,
299509,
},
["Emerald Empowerment"] = {
296126,
},
["The Well of Existence"] = {
299524,
299526,
299527,
299528,
},
["Rare Metal Collector"] = {
296137,
},
["Osmenite Seam"] = {
296144,
},
["Osmenite Deposit"] = {
296148,
},
["Throw Berry"] = {
1249627,
},
["Angel Scale Shimmer"] = {
296206,
},
["Vitality Conduit"] = {
299550,
299551,
299552,
299554,
},
["Prismatic Chip"] = {
296307,
},
["Prismatic Soul"] = {
296309,
},
["Plundered Anima Cell"] = {
296316,
},
["Vision of Perfection"] = {
298084,
299296,
299297,
299298,
299299,
},
["High Priest's Legacy"] = {
296485,
},
["Shadowblade's Legacy"] = {
296499,
},
["Highlord's Legacy"] = {
296502,
},
["Battlelord's Legacy"] = {
296503,
},
["Slayer's Legacy"] = {
296504,
},
["Deathlord's Legacy"] = {
296507,
},
["BAWLD-371"] = {
296597,
},
["Master Key"] = {
1237238,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
297205,
},
["Fathom Hook"] = {
296623,
},
["Assembling"] = {
296635,
298060,
299619,
307281,
359607,
359716,
366956,
370298,
401085,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
},
["Time Displacement"] = {
299894,
},
["Disassemble fish"] = {
296750,
},
["Suntouched Falcon"] = {
296759,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mechacycle Model W"] = {
296788,
},
["Inflatable Mount Shoes"] = {
299971,
},
["Ramkahen Battle Standard"] = {
296806,
},
["Comfortable Rider's Barding"] = {
300027,
},
["Latent Arcana"] = {
296971,
305190,
},
["Conductive Ink"] = {
296963,
},
["Chain of Suffering"] = {
297104,
305188,
},
["Famine Evaluator And Snack Table"] = {
297048,
297106,
297107,
},
["Eye of Theras"] = {
297061,
},
["Fragrant Kakavia"] = {
297074,
},
["Mech-Dowel's \"Big Mech\""] = {
297080,
},
["Baked Port Tato"] = {
297083,
},
["Abyssal-Fried Rissole"] = {
297086,
},
["Bil'Tong"] = {
297089,
},
["Saddlechute"] = {
300031,
},
["Blood of the Enemy"] = {
297969,
297970,
297971,
299039,
},
["Junkheap Drifter"] = {
297157,
},
["Anima of Life and Death"] = {
297365,
298286,
298287,
298288,
},
["Spirit of Preservation"] = {
297961,
297964,
297965,
299149,
},
["Nullification Dynamo"] = {
297384,
298281,
298282,
298284,
},
["Child of Torcali"] = {
297560,
},
["Deferred Sentence"] = {
302645,
},
["Light-Step Hoofplates"] = {
299712,
},
["Rustbolt Rocketpack"] = {
1299345,
},
["Anglers' Water Striders"] = {
299583,
},
["Crystallum Orbis"] = {
297849,
},
["Clobberbottom's Boomer"] = {
297860,
},
["Swim Jet"] = {
297891,
},
["Sponge Toss"] = {
297894,
},
["Wand of Delugion"] = {
297977,
},
["Accord of Haste"] = {
297989,
298016,
},
["Accord of Versatility"] = {
297993,
297999,
},
["Accord of Mastery"] = {
297995,
298002,
},
["Accord of Critical Strike"] = {
298009,
298011,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Holographic Digitalization Hearthstone"] = {
298068,
},
["Benthic Sealant"] = {
298109,
},
["Emergency Rocket Chicken"] = {
299099,
},
["Rustbolt Resistance Insignia"] = {
298151,
420222,
},
["Zin'anthid"] = {
298143,
},
["Superior Battle Potion of Agility"] = {
298146,
298731,
},
["Superior Battle Potion of Intellect"] = {
298152,
298743,
},
["Superior Battle Potion of Stamina"] = {
298153,
298749,
},
["Superior Battle Potion of Strength"] = {
298154,
298752,
},
["Superior Steelskin Potion"] = {
298155,
298736,
},
["Potion of Reconstitution"] = {
298157,
298740,
},
["Aegis of the Deep"] = {
299237,
299238,
299239,
299240,
},
["Ub3r-Module: P.O.G.O"] = {
298188,
},
["Ub3r-Module: Ub3r-Coil"] = {
298189,
298257,
},
["Ub3r-Module: Scrap Cannon"] = {
298191,
298256,
},
["Transfer Protocol"] = {
298208,
},
["Throw Venom"] = {
298209,
},
["Compress Venom"] = {
298210,
},
["Potion of Empowered Proximity"] = {
298225,
298728,
},
["Ub3r-Module: P.O.G.O."] = {
298255,
},
["Potion of Focused Resolve"] = {
298317,
298746,
},
["Memory of Lucid Dreams"] = {
299300,
299302,
299304,
299305,
},
["Bioluminescent Light"] = {
298358,
},
["Mollie"] = {
298367,
},
["Add Keystone Affix: Reaping"] = {
298378,
},
["Living Sap"] = {
298429,
},
["Machinist's Brilliance"] = {
298431,
298433,
300770,
},
["Oceanic Restoration"] = {
298438,
298515,
},
["Force Multiplier"] = {
298439,
298440,
300788,
},
["The Unbound Force"] = {
299321,
299322,
299323,
299324,
},
["Lingering Reverberations"] = {
298561,
},
["Cracking Fissure"] = {
298562,
},
["Violent Tremors"] = {
298563,
},
["Might of the Worldsplitter"] = {
298564,
},
["Repel"] = {
435286,
435292,
435296,
435298,
},
["The Crucible of Flame"] = {
298601,
298603,
298604,
298605,
},
["Vantus Rune: The Eternal Palace"] = {
298625,
298639,
298647,
298648,
},
["Hymn of Battle"] = {
298717,
},
["Invigorating Bellow"] = {
298719,
},
["Twilight Powder"] = {
298721,
},
["Tidal Enchantment"] = {
298722,
},
["Greater Flask of the Currents"] = {
298836,
298845,
},
["Greater Flask of Endless Fathoms"] = {
298837,
298848,
},
["Greater Flask of the Vast Horizon"] = {
298839,
298852,
},
["Greater Flask of the Undertow"] = {
298841,
298855,
},
["Greater Mystical Flask"] = {
298859,
},
["Greater Mystical Cauldron"] = {
298861,
298864,
},
["Ocean Simulator"] = {
298869,
},
["Farseer's Gift"] = {
298884,
},
["All-Consuming Blaze"] = {
298891,
},
["Necrotic Guise"] = {
306095,
},
["Blingtron 7000"] = {
298926,
298930,
},
["Budget K'thir Disguise"] = {
298948,
},
["Ignan Oblation"] = {
298952,
},
["Rift Diver"] = {
298955,
},
["Crushing Alchemist Stone"] = {
298996,
},
["Ascended Alchemist Stone"] = {
298997,
},
["Reinforced Osmenite Legguards"] = {
298999,
},
["Banded Osmenite Legguards"] = {
299000,
},
["Reinforced Osmenite Girdle"] = {
299002,
},
["Banded Osmenite Girdle"] = {
299003,
},
["A5C-3N-D3D Synthetic Specs"] = {
299005,
},
["Charged A5C-3N-D3D Synthetic Specs"] = {
299006,
},
["A5C-3N-D3D Gearspun Goggles"] = {
299008,
},
["Charged A5C-3N-D3D Gearspun Goggles"] = {
299009,
},
["A5C-3N-D3D Bionic Bifocals"] = {
299011,
},
["Charged A5C-3N-D3D Bionic Bifocals"] = {
299012,
},
["A5C-3N-D3D Orthogonal Optics"] = {
299014,
},
["Charged A5C-3N-D3D Orthogonal Optics"] = {
299015,
},
["Crushing Leviathan's Eye Loop"] = {
299017,
},
["Ascended Leviathan's Eye Loop"] = {
299018,
},
["Reinforced Dredged Boots"] = {
299020,
},
["Banded Dredged Boots"] = {
299021,
},
["Reinforced Dredged Leggings"] = {
299023,
},
["Banded Dredged Leggings"] = {
299024,
},
["Reinforced Cragscale Boots"] = {
299026,
},
["Banded Cragscale Boots"] = {
299027,
},
["Reinforced Cragscale Greaves"] = {
299029,
},
["Banded Cragscale Greaves"] = {
299030,
},
["Reinforced Seaweave Gloves"] = {
299032,
},
["Banded Seaweave Gloves"] = {
299033,
},
["Reinforced Seaweave Breeches"] = {
299035,
},
["Banded Seaweave Breeches"] = {
299036,
},
["Shockingly Effective"] = {
299087,
},
["Wand of Absorption"] = {
299101,
},
["Encrypted Black Market Radio"] = {
299127,
},
["Scan Databanks"] = {
299140,
},
["Mechagon Peacekeeper"] = {
299158,
},
["Scrapforged Mechaspider"] = {
299159,
},
["Rustbolt Resistor"] = {
299170,
},
["Ripple in Space"] = {
299306,
299307,
299309,
299310,
},
["Galvanizing Nimbus"] = {
299388,
},
["Call of Fire"] = {
299391,
},
["Call of Lightning"] = {
299392,
},
["Beeholder's Goggles"] = {
299445,
},
["Scroll of Bursting Power"] = {
300366,
300384,
},
["Contract: Ankoan"] = {
299661,
299665,
},
["Contract: Unshackled"] = {
299662,
299668,
},
["Contract: Rustbolt Resistance"] = {
299664,
299671,
},
["Contract: Rajani"] = {
299672,
308188,
},
["Contract: Uldum Accord"] = {
299673,
308189,
},
["Rustbolt Banner"] = {
299846,
},
["Jelly Magnet"] = {
299858,
},
["Fusion Burn"] = {
299906,
},
["Logic Loop of Maintenance"] = {
299909,
},
["Rebooting Bit Band"] = {
299910,
},
["Switch"] = {
299945,
},
["Air Filled Bladder"] = {
303326,
},
["Acid Resistance"] = {
300025,
},
["Mountebank's Colorful Cloak"] = {
300047,
},
["Alliance War Banner"] = {
300104,
},
["Alliance War Standard"] = {
300108,
},
["Logic Loop of Synergy"] = {
300123,
},
["Logic Loop of Division"] = {
300124,
},
["Logic Loop of Recursion"] = {
300125,
},
["Overclocking Bit Band"] = {
300126,
},
["Shorting Bit Band"] = {
300127,
},
["Protecting Bit Band"] = {
300128,
},
["Trashmaster"] = {
300134,
},
["Scrying Stone"] = {
300539,
},
["Anodized Deflectors"] = {
300140,
},
["Horde War Standard"] = {
300141,
},
["Hyperthread Wristwraps"] = {
300142,
301564,
},
["Gold-Coated Superconductors"] = {
300143,
},
["Horde War Banner"] = {
300144,
},
["Electrostatic Induction"] = {
300145,
},
["Snapdragon Kelpstalker"] = {
300146,
},
["Deepcoral Snapdragon"] = {
300147,
},
["Silent Glider"] = {
300149,
},
["Fabious"] = {
300150,
},
["Inkscale Deepseeker"] = {
300151,
},
["Crimson Tidestallion"] = {
300153,
},
["Silver Tidestallion"] = {
300154,
},
["Utility Mechanoclaw"] = {
301054,
},
["Microbot XD"] = {
301055,
},
["Anti-Gravity Pack"] = {
302677,
},
["Rustbolt Pocket Turret"] = {
302841,
},
["Annoy-o-Tron Gang"] = {
302882,
378032,
},
["Ghostly Whelpling"] = {
300367,
},
["Travel to Tiragarde"] = {
300372,
},
["Minimancer"] = {
300387,
},
["Reinforcing"] = {
336010,
},
["Shroud of Resolve"] = {
300470,
317388,
317389,
317407,
317408,
317409,
317410,
317411,
317412,
317413,
317414,
317415,
317416,
317417,
317418,
317419,
},
["Enhance Synapses"] = {
300612,
},
["Create Rising Glory"] = {
300692,
},
["Resilient Soul"] = {
300695,
},
["Potion of Unbridled Fury"] = {
300714,
300751,
},
["Door of Shadows"] = {
441570,
441571,
},
["Potion of Wild Mending"] = {
300741,
300754,
},
["Create Marrowroot"] = {
300798,
},
["Swirling Tides"] = {
300805,
},
["Mystical Bulwark"] = {
300813,
},
["Highborne Compendium of Sundering"] = {
300830,
},
["Oozing Power"] = {
300835,
},
["Highborne Compendium of Storms"] = {
300913,
},
["Adventurous Hopling"] = {
300934,
},
["Rusty"] = {
408106,
},
["Ingenious Mana Battery"] = {
300969,
},
["Zanj'ir Poker"] = {
301015,
},
["Kelpfin"] = {
301020,
},
["Glittering Diamondshell"] = {
301021,
},
["Sandclaw Nestseeker"] = {
301022,
},
["Pearlescent Glimmershell"] = {
301023,
},
["Lustrous Glimmershell"] = {
301024,
},
["Brilliant Glimmershell"] = {
301025,
},
["Chitterspine Needler"] = {
301026,
},
["Caverndark Nightmare"] = {
301027,
},
["Chitterspine Devourer"] = {
301028,
},
["Lightless Ambusher"] = {
301029,
},
["Spawn of Nalaada"] = {
301030,
},
["Mindlost Bloodfrenzy"] = {
301031,
},
["Daggertooth Frenzy"] = {
301032,
},
["Nameless Octopode"] = {
301033,
},
["Amethyst Softshell"] = {
301034,
},
["Prismatic Softshell"] = {
301035,
},
["Damplight Slug"] = {
301036,
},
["Wriggler"] = {
301037,
},
["Seafury"] = {
301038,
},
["Stormwrath"] = {
301039,
},
["Sandkeep"] = {
301040,
},
["Scalebrood Hydra"] = {
301041,
},
["Murgle"] = {
301042,
},
["Necrofin Tadpole"] = {
301043,
},
["Brinestone Algan"] = {
301044,
},
["Budding Algan"] = {
301045,
},
["Coral Lashling"] = {
301046,
},
["Skittering Eel"] = {
301047,
},
["Drowned Hatchling"] = {
301048,
},
["Golden Snorf"] = {
301049,
},
["Snowsoft Nibbler"] = {
301050,
},
["Mustyfur Snooter"] = {
301051,
},
["OOX-35/MG"] = {
301052,
},
["Lost Robogrip"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Bonebiter"] = {
301136,
},
["Arachnoid Skitterbot"] = {
301137,
},
["Summit Zephyr"] = {
301157,
},
["Echoing Oozeling"] = {
301162,
},
["XP - Hunter Akana"] = {
301205,
},
["XP - Farseer Ori"] = {
301206,
},
["XP - Bladesman Inowari"] = {
301207,
},
["Fill"] = {
301275,
339799,
},
["Abyssal Healing Potion"] = {
301308,
301312,
},
["Jagged Metal Rusty-O"] = {
301358,
},
["Seabreeze Saddle Blanket"] = {
301367,
},
["Mecha-Bytes"] = {
301392,
},
["Piercing Barb"] = {
379983,
},
["Claim Charged Scale"] = {
301522,
},
["Shiver Venom"] = {
301576,
},
["Spiritual Healing Potion"] = {
307192,
},
["Relic of the Black Empire"] = {
301628,
},
["Gladiatorial Echoes"] = {
301641,
},
["Soul Tether"] = {
444666,
444667,
},
["Spiritual Mana Potion"] = {
307193,
},
["Tessellated Lightning"] = {
301753,
},
["Venomous Shivers"] = {
301834,
},
["Paintbot Orange"] = {
301892,
},
["Paintbot Blue"] = {
301893,
},
["Paintbot Green"] = {
301894,
},
["Potion of Mental Clarity"] = {
301981,
},
["Water Filled Bladder"] = {
301984,
},
["Gruesome Belcher"] = {
301985,
},
["Ziggy"] = {
301992,
},
["Crypt Fiend"] = {
301996,
},
["Shrieker"] = {
302003,
},
["Dredged Leather"] = {
302010,
},
["Cragscale"] = {
302015,
},
["BOOM-TASTIC 3000"] = {
302021,
},
["Uncorrupted Voidwing"] = {
302143,
},
["Zem'lan's Lost Treasure Map"] = {
302150,
302933,
},
["Highborne Compendium of Swirling Tides"] = {
302187,
},
["Salvaged Mekacycle Shielding"] = {
302258,
},
["Queen's Gift"] = {
374546,
},
["Heart of a Champion"] = {
302273,
},
["Remote Guidance Device"] = {
302307,
302308,
},
["Perfection-Enhancing Gearbox"] = {
302348,
},
["Fishy Fiends"] = {
302358,
},
["Sea Floor Acrobatics"] = {
302359,
},
["Inter-Ocean Navigation"] = {
302360,
},
["Alabaster Stormtalon"] = {
302361,
},
["Alabaster Thunderwing"] = {
302362,
},
["Maw of the Void"] = {
1235531,
},
["Trader's Stock"] = {
302380,
},
["Elemental Instincts"] = {
302381,
},
["Damage to Aberrations"] = {
302382,
},
["Seabed Runner"] = {
302383,
},
["Resurrect Health"] = {
302385,
},
["Azeroth Mini: Izira Gearsworn"] = {
303052,
},
["Azeroth Mini: Bondo Bigblock"] = {
303058,
},
["Azeroth Mini: Wrenchbot"] = {
303144,
},
["Azeroth Mini: Roadtrogg"] = {
303035,
},
["Azeroth Mini Display Base: Mechagon"] = {
302445,
},
["Azeroth Mini: Overspark"] = {
303054,
},
["Azeroth Mini: Gazlowe"] = {
303053,
},
["Azeroth Mini: HK-8"] = {
303057,
},
["Azeroth Mini: King Mechagon"] = {
303055,
},
["Azeroth Mini: Erazmin"] = {
303056,
},
["Azeroth Mini: Cork Stuttguard"] = {
303060,
},
["Azeroth Mini: Cogstar"] = {
303062,
},
["Swimmer's Legs"] = {
302459,
},
["Intra-Ocean Navigation"] = {
302467,
},
["Rummaging"] = {
304621,
},
["Quasi-Faceted Scanner"] = {
302476,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Aqueous Reliquary"] = {
304545,
},
["Coalescing Blood of the Vanquished"] = {
302498,
},
["Benthic Environmentalist"] = {
302502,
},
["Azeroth Mini: Naeno Megacrash"] = {
303059,
},
["Surging Flood"] = {
302579,
306146,
},
["Azeroth Mini: Blastatron"] = {
303061,
},
["Void Negotiation"] = {
302696,
},
["Brewfest Chowdown Trophy"] = {
362988,
},
["Leviathan Chomp"] = {
302773,
},
["Luminous Algae"] = {
302776,
},
["Azeroth Mini: Sapphronetta"] = {
303063,
},
["Alluring Bloom"] = {
302906,
},
["Summon Zoatroid"] = {
302918,
},
["Siphon"] = {
324003,
},
["Prodigy's Potency"] = {
302986,
302988,
},
["Unstable Regeneration"] = {
302987,
},
["Irradiated Undercoat"] = {
303003,
},
["Arcane Heart"] = {
303006,
},
["Loyal to the End"] = {
303007,
},
["Undulating Tides"] = {
303008,
},
["Budding Deepcoral"] = {
303020,
},
["Spraybot 0D"] = {
303023,
},
["Declare Edict"] = {
303028,
},
["Edicts of the Faithless"] = {
303036,
},
["Expand Spare Parts"] = {
303112,
},
["Exploding Pufferfish"] = {
303133,
},
["Hunter of Nightmares"] = {
303134,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Azeroth Mini: Pascal-K1N6"] = {
303169,
},
["Azeroth Mini: Beastbot"] = {
303172,
},
["Vision of Demise"] = {
303277,
303455,
},
["Ceremonial Ankoan Scabbard"] = {
303325,
},
["Vibrant Sea Blossom"] = {
303334,
},
["Dapper"] = {
303346,
},
["Paralytic Spines"] = {
303350,
305191,
},
["Fez"] = {
303352,
},
["Bioelectric Charge"] = {
303353,
},
["Delirious Frenzy"] = {
303356,
},
["Venomous Bolt"] = {
303358,
},
["Shivering Lance"] = {
303361,
},
["Unshackled Guardians Experience"] = {
303362,
},
["Ankoan Guardians Experience"] = {
303426,
},
["Faceless Mask of the Daredevil"] = {
303459,
},
["Bloodthirsty Coral"] = {
303499,
444435,
444455,
},
["Recognizing"] = {
303522,
},
["Stalked"] = {
1305858,
1306258,
1306275,
},
["Unusually Wise Hermit Crab"] = {
303541,
},
["Razor Coral"] = {
303564,
303573,
304877,
},
["Faceless Mask of the Pained"] = {
303600,
},
["Irradiated Elementaling"] = {
303608,
},
["Flag Tracking Quest [DNT]"] = {
455457,
455458,
455459,
455460,
455462,
455463,
1255976,
1305952,
},
["Filling..."] = {
303688,
},
["Luminous Jellyweed"] = {
303696,
},
["Storm of the Eternal"] = {
303718,
303732,
303733,
303734,
303735,
},
["Honeyback Drone"] = {
303766,
},
["Honeyback Hivemother"] = {
303767,
},
["Armored Vaultbot"] = {
303784,
},
["Conflict and Strife"] = {
303834,
303835,
303836,
303837,
},
["Cursed Lover's Ring"] = {
303854,
304922,
},
["Abyssal Conch"] = {
303856,
303857,
},
["Hatred of Her Court"] = {
303872,
},
["Bought Rare Reward"] = {
303882,
},
["Carnivore of the Deep"] = {
303893,
},
["Eel-ectrified Defenses"] = {
303919,
},
["Enthraller's Influence"] = {
303937,
},
["Shockbitten"] = {
303953,
},
["Map to the Last Worldvein"] = {
303988,
303989,
},
["A Tiny Clockwork Key"] = {
303990,
},
["Illuminating"] = {
303992,
},
["Book of the Unshackled"] = {
303994,
},
["Carved Ankoan Charm"] = {
303995,
},
["Sieving"] = {
303998,
},
["Glyph of the Dark Depths"] = {
304029,
304030,
},
["Glyph of Steaming Fury"] = {
304032,
304033,
},
["Glyph of the Cold Waves"] = {
304035,
304036,
},
["Fermented Deviate Fish"] = {
304037,
},
["Glyph of Dire Bees"] = {
304042,
},
["Dire Bees"] = {
304041,
},
["Paint Filled Bladder"] = {
304102,
},
["Seasbane"] = {
304108,
},
["Battle-Born Vigor"] = {
304109,
},
["Rusty Scrap"] = {
304110,
},
["Spark of the Elements"] = {
304112,
},
["Gangrenous Spores"] = {
304114,
},
["Mist to Muscle"] = {
304115,
},
["Fight-or-Flight"] = {
304116,
},
["Poisoned Whetstone"] = {
304117,
},
["Enhanced Mining Drill"] = {
304118,
},
["Gardbrace"] = {
304119,
},
["Liquid Speed"] = {
304120,
},
["Natural Culling"] = {
304122,
},
["Balancing Nature"] = {
304124,
},
["Herbal Medicine"] = {
304126,
},
["Pandaria Defender"] = {
304134,
},
["Nature's Rest"] = {
304139,
},
["Mage-Hunter's Badge"] = {
304146,
},
["Spell Turning"] = {
304151,
},
["Memento of the Deeps"] = {
304550,
},
["Uncanny Combatant's Plate Boots"] = {
306086,
306087,
},
["Uncanny Combatant's Plate Gauntlets"] = {
306084,
306085,
},
["Uncanny Combatant's Plate Greaves"] = {
306082,
306083,
},
["Uncanny Combatant's Shield"] = {
306310,
306312,
},
["Uncanny Combatant's Plate Waistguard"] = {
306080,
306081,
},
["Uncanny Combatant's Plate Armguards"] = {
306078,
306079,
},
["Uncanny Combatant's Cutlass"] = {
305852,
305853,
},
["Uncanny Combatant's Deckpounder"] = {
305850,
305851,
},
["Uncanny Combatant's Spellblade"] = {
305848,
305849,
},
["Uncanny Combatant's Shanker"] = {
305846,
305847,
},
["Uncanny Combatant's Polearm"] = {
305844,
305845,
},
["Sunwarmed Sand"] = {
304369,
},
["Shadescale"] = {
304370,
},
["Symbol of Gral"] = {
304372,
},
["Eternal Palace Dining Set"] = {
304373,
},
["Uncanny Combatant's Leather Treads"] = {
304413,
304414,
},
["Uncanny Combatant's Leather Gauntlets"] = {
304416,
304417,
},
["Uncanny Combatant's Leather Leggings"] = {
304419,
304420,
},
["Uncanny Combatant's Leather Waistguard"] = {
304422,
304423,
},
["Uncanny Combatant's Leather Armguards"] = {
304425,
304426,
},
["Uncanny Combatant's Mail Treads"] = {
304428,
304429,
},
["Uncanny Combatant's Mail Gauntlets"] = {
304431,
304432,
},
["Uncanny Combatant's Mail Leggings"] = {
304434,
304435,
},
["Uncanny Combatant's Mail Waistguard"] = {
304437,
304438,
},
["Uncanny Combatant's Mail Armguards"] = {
304440,
304441,
},
["Uncanny Combatant's Bow"] = {
304443,
304444,
},
["Flopping Fish"] = {
304502,
},
["Zanj'ir Weapon Rack"] = {
304504,
},
["Shirakess Warning Sign"] = {
304505,
},
["Kill Credit: Third Page Found"] = {
304518,
},
["Kill Credit: Second Page Found"] = {
304519,
},
["Kill Credit: First Page Found"] = {
304520,
},
["Unsettling Seaweave Gloves"] = {
304559,
},
["Maddening Seaweave Gloves"] = {
304560,
},
["Eldritch Seaweave Gloves"] = {
304561,
},
["Unsettling Seaweave Breeches"] = {
304562,
},
["Maddening Seaweave Breeches"] = {
304563,
},
["Eldritch Seaweave Breeches"] = {
304564,
},
["Uncanny Combatant's Satin Cloak"] = {
304566,
304567,
},
["Uncanny Combatant's Satin Boots"] = {
304569,
304570,
},
["Uncanny Combatant's Satin Mittens"] = {
304572,
304573,
},
["Uncanny Combatant's Satin Pants"] = {
304575,
304576,
},
["Uncanny Combatant's Satin Belt"] = {
304578,
304579,
},
["Uncanny Combatant's Satin Bracers"] = {
304581,
304582,
},
["Underlight Sealamp"] = {
304620,
},
["Waveblade Discipline"] = {
304628,
},
["Fathom Hunter"] = {
304637,
},
["Use Elevator: Level 05"] = {
304641,
},
["Elevator Key: Level 10"] = {
304642,
},
["Elevator Key: Level 15"] = {
304643,
},
["Elevator Key: Level 20"] = {
304644,
},
["Brightspine Shell"] = {
304660,
},
["Mudwrap"] = {
304662,
},
["Muck Slime"] = {
304663,
},
["Voltscale Shield"] = {
304665,
},
["Tidal Guard"] = {
304668,
},
["Sea Totem"] = {
304672,
},
["Seastorm Totem"] = {
304675,
},
["Snapdragon Scent Gland"] = {
304692,
},
["Alpha Fin"] = {
304696,
},
["Conch Strike"] = {
304697,
},
["Abyss Pearl"] = {
304699,
},
["Razorshell"] = {
304701,
},
["Sharp Fins"] = {
304711,
},
["Tidal Droplet"] = {
304715,
305271,
},
["Ravenous Anima Cell"] = {
304898,
},
["Deadsoul Hound Harness"] = {
343635,
},
["Divine Toll"] = {
440337,
},
["Trans-mogu-rifier"] = {
305123,
},
["Sanity Restoration Orb"] = {
307870,
},
["Uncanny Combatant's Intuitive Staff"] = {
305170,
305171,
},
["Black Serpent of N'Zoth"] = {
305182,
},
["Track Soul"] = {
305453,
},
["Create Widowbloom"] = {
305580,
},
["Mechagon Mechanostrider"] = {
305592,
},
["Re-Sizing"] = {
305716,
325346,
},
["Create Vigil's Torch"] = {
305761,
},
["Create Death Blossom"] = {
305764,
},
["Maddening Dredged Leather Boots"] = {
305795,
},
["Unsettling Dredged Leather Boots"] = {
305796,
},
["Maddening Dredged Leather Leggings"] = {
305798,
},
["Eldritch Dredged Leather Leggings"] = {
305799,
},
["Unsettling Cragscale Greaves"] = {
305800,
},
["Eldritch Cragscale Boots"] = {
305801,
},
["Maddening Cragscale Boots"] = {
305802,
},
["Unsettling Cragscale Boots"] = {
305803,
},
["Unsettling Dredged Leather Leggings"] = {
305804,
},
["Eldritch Dredged Leather Boots"] = {
305805,
},
["Maddening Cragscale Greaves"] = {
305806,
},
["Eldritch Cragscale Greaves"] = {
305807,
},
["Necrotic Deathward"] = {
305824,
306200,
},
["Eldritch Osmenite Girdle"] = {
305838,
},
["Maddening Osmenite Girdle"] = {
305839,
},
["Unsettling Osmenite Girdle"] = {
305840,
},
["Eldritch Osmenite Legguards"] = {
305841,
},
["Maddening Osmenite Legguards"] = {
305842,
},
["Unsettling Osmenite Legguards"] = {
305843,
},
["Uncanny Combatant's Stormsteel Destroyer"] = {
305858,
305859,
},
["Uncanny Combatant's Discombobulator"] = {
305861,
305862,
},
["Uncanny Combatant's Sorcerous Scepter"] = {
305937,
305938,
},
["Paramount Gearspun Goggles"] = {
305940,
},
["Superior Gearspun Goggles"] = {
305941,
},
["A-N0M-A-L0U5 Gearspun Goggles"] = {
305942,
},
["Paramount Synthetic Specs"] = {
305943,
},
["Superior Synthetic Specs"] = {
305944,
},
["A-N0M-A-L0U5 Synthetic Specs"] = {
305945,
},
["Paramount Orthogonal Optics"] = {
305946,
},
["Superior Orthogonal Optics"] = {
305947,
},
["A-N0M-A-L0U5 Orthogonal Optics"] = {
305948,
},
["Paramount Bionic Bifocals"] = {
305949,
},
["Superior Bionic Bifocals"] = {
305950,
},
["A-N0M-A-L0U5 Bionic Bifocals"] = {
305951,
},
["Uncanny Combatant's Etched Vessel"] = {
305953,
305954,
},
["Peerless Leviathan's Eye Loop"] = {
305980,
},
["Awakened Leviathan's Eye Loop"] = {
305981,
},
["Unbound Leviathan's Eye Loop"] = {
305982,
},
["Peerless Alchemist Stone"] = {
305992,
},
["Awakened Alchemist Stone"] = {
305993,
},
["Unbound Alchemist Stone"] = {
305994,
},
["Reading Sinstone"] = {
306069,
},
["X-52 Personnel Armor"] = {
306131,
313633,
},
["Ani-Matter Orb"] = {
306318,
},
["Frostwolf Snarler"] = {
306421,
},
["Caravan Hyena"] = {
306423,
},
["[DNT] Start Conversation"] = {
331128,
331135,
331137,
331139,
},
["Ethereal Candy"] = {
306426,
},
["Ookerdooker Elixir"] = {
306464,
},
["Vantus Rune: Ny'alotha, the Waking City"] = {
306481,
306482,
306483,
306506,
},
["Frothing Frenzy"] = {
306548,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["Elysian Decree"] = {
440341,
},
["Drain Anima"] = {
310984,
},
["Empower Ashjra'kamas"] = {
307026,
},
["Eternal Cauldron"] = {
307087,
307151,
307153,
307154,
307157,
},
["Potion of Spectral Agility"] = {
307159,
},
["Potion of Hardened Shadows"] = {
307160,
},
["Potion of Spiritual Clarity"] = {
307161,
},
["Potion of Spectral Intellect"] = {
307162,
},
["Potion of Spectral Stamina"] = {
307163,
},
["Potion of Spectral Strength"] = {
307164,
},
["Spiritual Anti-Venom"] = {
307165,
},
["Spectral Flask of Power"] = {
307185,
},
["Shadowcore Oil"] = {
320798,
},
["Embalmer's Oil"] = {
321389,
},
["Learning N'Zoth's Secrets"] = {
315104,
},
["Shadestone"] = {
307143,
},
["Stones to Ore"] = {
307144,
},
["Eternal Flask"] = {
307166,
},
["Spectral Stamina Flask"] = {
307187,
},
["Potion of Shadow Sight"] = {
307196,
},
["Echoing Void"] = {
318280,
318485,
318486,
1225880,
},
["Explorer's Jungle Hopper"] = {
307256,
},
["Explorer's Dunetrekker"] = {
307263,
},
["Rikki"] = {
307264,
},
["Enlarging Totem"] = {
307378,
},
["Potion of Empowered Exorcisms"] = {
307494,
},
["Potion of Phantom Fire"] = {
307495,
},
["Potion of Divine Awakening"] = {
307496,
},
["Potion of Deathly Fixation"] = {
307497,
},
["Assemble Tonal Mallet"] = {
307426,
},
["Radiant Spark"] = {
440336,
},
["Clear Chime"] = {
307486,
},
["Gillvanas"] = {
307654,
},
["Finduin"] = {
307655,
},
["Laestrite Skeleton Key"] = {
346245,
},
["Servant of N'Zoth"] = {
313172,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Spear of Bastion"] = {
440331,
},
["Ensorcelled Everwyrm"] = {
307932,
},
["Ensemble: Battlegear of Valor"] = {
308006,
},
["Ensemble: Dreadmist Raiment"] = {
308007,
},
["Ensemble: The Elements"] = {
308008,
},
["Ensemble: Shadowcraft Armor"] = {
308009,
},
["Ensemble: Vestments of the Devout"] = {
308010,
},
["Ensemble: Lightforge Armor"] = {
308011,
},
["Ensemble: Magister's Regalia"] = {
308012,
},
["Ensemble: Beaststalker Armor"] = {
308013,
},
["Ensemble: Wildheart Raiment"] = {
308014,
},
["Captured Documents"] = {
308022,
},
["Resonance Locator"] = {
308023,
},
["Anima Wyrmling"] = {
308067,
},
["Scattering Spores"] = {
308071,
},
["Squeakers, the Trickster"] = {
308078,
},
["Lucky Yun"] = {
308087,
},
["Celebration Firework"] = {
308211,
},
["WoW's 15th Anniversary"] = {
308212,
},
["Red Anniversary Balloons"] = {
308217,
},
["Blue Anniversary Balloons"] = {
308218,
},
["Sharpened Pin"] = {
308219,
},
["Stormpike Battle Ram"] = {
308250,
},
["Daisy"] = {
308369,
},
["Surprisingly Palatable Feast"] = {
308458,
},
["Feast of Gluttonous Hedonism"] = {
308403,
308462,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Illusion: Stinging Sands"] = {
308594,
},
["Illusion: Wraithchill"] = {
308706,
},
["Eternal Traveler's Hearthstone"] = {
308742,
},
["Ny'alotha Allseer"] = {
308814,
},
["Bee in a Bottle"] = {
308817,
},
["Hearth to Tranquillien"] = {
308841,
},
["Add Keystone Affix: Beguiling"] = {
308844,
},
["Forming Construct"] = {
308879,
},
["Heavy Callous Hide"] = {
308897,
},
["[DNT]"] = {
1271534,
1271535,
},
["Therazane's Touch"] = {
308911,
},
["Ice Lord's Touch"] = {
308912,
},
["Fiery Arcana"] = {
308913,
},
["Shadow Force"] = {
308914,
},
["Touch of the Arcane"] = {
308915,
},
["Lei of the Lifegiver"] = {
308917,
},
["Crashin' Thrashin' Juggernaught"] = {
308921,
},
["Crashin' Thrashin' Battleship"] = {
308922,
},
["Wild Holly"] = {
308923,
},
["Anima Bomb"] = {
329037,
},
["Drums of Deathly Ferocity"] = {
309658,
},
["Loosened Belt"] = {
309222,
},
["Applying Clay"] = {
309343,
},
["Sticky Fingers"] = {
309429,
},
["Glyph of Lavish Servings"] = {
309443,
},
["Lavish Servings"] = {
309441,
},
["Papi"] = {
309516,
},
["Sunsoaked Flitter"] = {
309519,
},
["Crimson Skipper"] = {
309522,
},
["Shadowlands Gathering"] = {
309524,
},
["Eternal Strength"] = {
309526,
},
["Fortified Speed"] = {
309528,
},
["Fortified Avoidance"] = {
309530,
},
["Fortified Leech"] = {
309531,
},
["Agile Soulwalker"] = {
309532,
},
["Eternal Agility"] = {
309534,
},
["Eternal Bulwark"] = {
309535,
},
["Black Bruise"] = {
309563,
},
["Illuminated Soul"] = {
309608,
},
["Eternal Intellect"] = {
309609,
},
["Shaded Hearthing"] = {
309610,
},
["Bargain of Critical Strike"] = {
309612,
},
["Bargain of Haste"] = {
309613,
},
["Bargain of Mastery"] = {
309614,
},
["Bargain of Versatility"] = {
309615,
},
["Tenet of Critical Strike"] = {
309616,
},
["Tenet of Haste"] = {
309617,
},
["Tenet of Mastery"] = {
309618,
},
["Tenet of Versatility"] = {
309619,
},
["Lightless Force"] = {
309620,
},
["Eternal Grace"] = {
309621,
},
["Ascended Vigor"] = {
309622,
},
["Sinful Revelation"] = {
309623,
},
["Celestial Guidance"] = {
309627,
},
["Enchanted Elethium Bar"] = {
309636,
},
["Sacred Shard"] = {
309644,
},
["Enable Additional Choice"] = {
309670,
},
["Playing Pipes"] = {
309678,
},
["Faceless Mask of the Burned Bridge"] = {
310007,
},
["Faceless Mask of the Long Night"] = {
310008,
},
["Faceless Mask of the Dark Imagination"] = {
310010,
},
["Spine Eruption"] = {
313113,
},
["Turning a Profit: Plus 200"] = {
310089,
},
["Gormherd Branch"] = {
310105,
311721,
},
["Psychic Shell"] = {
314585,
314621,
},
["Soulshape"] = {
441764,
441765,
},
["Darksight"] = {
310195,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Turning a Profit: Plus 100"] = {
310242,
},
["Turning a Profit: Plus 50"] = {
310243,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Conversation - Get Notcied"] = {
310318,
},
["D'yet Disquise"] = {
310339,
},
["Weapons of Order"] = {
440345,
},
["Nutcracker Grenade"] = {
321271,
},
["Shadow Land Mine"] = {
321283,
},
["Momentum Redistributor Boots"] = {
330914,
},
["50UL-TR4P"] = {
330338,
},
["Necrostatic Micro Capacitor"] = {
332979,
332992,
},
["Optical Target Embiggener"] = {
321536,
},
["Infra-green Reflex Sight"] = {
321535,
},
["Wormhole Generator: Shadowlands"] = {
310535,
},
["Lost Sole Bait"] = {
331688,
},
["Iridescent Amberjack Bait"] = {
331692,
},
["Silvergill Pike Bait"] = {
331690,
},
["Pocked Bonefish Bait"] = {
331695,
},
["Spinefin Piranha Bait"] = {
331699,
},
["Elysian Thade Bait"] = {
331698,
},
["The Brokers Angle'r - Bait Aura"] = {
310674,
},
["Sprinkle Faerie Dust"] = {
310677,
},
["Strip Anima"] = {
310724,
},
["Vial of Caustic Goo"] = {
310763,
},
["Kyrian Ritual Vestments"] = {
310863,
314669,
},
["Shadowlace Cloak"] = {
310898,
},
["Craftsman's Pouch"] = {
332684,
},
["Twigin's Wings"] = {
341685,
},
["Breath of the Dying"] = {
311185,
311186,
311187,
311188,
},
["Elysian Might"] = {
357996,
364930,
},
["Spark of Inspiration"] = {
311214,
311215,
311216,
311217,
},
["Vial of Self Preservation"] = {
311248,
},
["Explorer's Certification"] = {
311270,
},
["Strength of the Warden"] = {
311308,
311309,
311310,
311311,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Throw Puffpetal Powder"] = {
311385,
},
["Contract: The Ascended"] = {
311409,
311458,
},
["Contract: The Wild Hunt"] = {
311410,
311459,
},
["Contract: The Undying Army"] = {
311411,
311460,
},
["Contract: Court of Harvesters"] = {
311412,
311457,
},
["Writ of Grave Robbing"] = {
311649,
},
["Codex of the Still Mind"] = {
311424,
324029,
},
["Indomitable Deck"] = {
311444,
},
["Vantus Rune: Castle Nathria"] = {
311453,
311685,
},
["Writ of Otherworldly Fortitude"] = {
311461,
},
["Writ of Otherworldly Battle Shouts"] = {
311462,
},
["Coalescing Visions"] = {
311600,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Repose Deck"] = {
311625,
},
["Create Indomitable Deck"] = {
311626,
},
["Create Voracity Deck"] = {
311628,
},
["Putrescence Deck"] = {
311629,
},
["Hearth to Faol's Rest"] = {
311643,
},
["Rajani Insignia"] = {
311646,
},
["Uldum Accord Insignia"] = {
311647,
},
["Purify Stone"] = {
311651,
},
["Plagueborn Slime"] = {
312833,
},
["Nexus Teleport Scroll"] = {
311678,
},
["Tirisfal Camp Scroll"] = {
311681,
},
["Caer Darrow Scroll"] = {
311703,
},
["Duskwood Scroll"] = {
311704,
311709,
},
["Hearth to Booty Bay"] = {
311705,
},
["Blasted Lands Scroll"] = {
311711,
311800,
},
["Elwynn Forest Scroll"] = {
311712,
},
["Battlefield Commendation"] = {
311724,
},
["Hearth to Uther's Tomb"] = {
311749,
},
["Dumping Maggots"] = {
311786,
},
["Karazhan Scroll"] = {
311798,
},
["Purity Jug"] = {
311850,
},
["Granary Jug"] = {
311857,
},
["Jade Jug"] = {
311861,
},
["Revitalizing Jewel Doublet"] = {
311870,
},
["Hearth to Moonglade"] = {
311897,
},
["Void-Scarred Toad"] = {
312029,
},
["Void-Scarred Pup"] = {
312030,
},
["Nomi's Vintage"] = {
312049,
},
["Cancel Aura [DNT]"] = {
454716,
},
["Kernel of E-Steam"] = {
312169,
},
["Maleficent Transformation"] = {
312455,
},
["Revel in Violence"] = {
312643,
},
["Ravenous Swarm"] = {
444301,
},
["The Formless Void"] = {
312793,
312794,
312795,
312796,
},
["Clutch of Ha-Li"] = {
312751,
},
["Hopecrusher Gargon"] = {
312753,
},
["Battle Gargon Vrednic"] = {
312754,
},
["Dreamlight Runestag"] = {
312759,
},
["Enchanted Dreamlight Runestag"] = {
312761,
},
["Mawsworn Soulhunter"] = {
312762,
},
["Darkwarren Hardshell"] = {
312763,
},
["Sundancer"] = {
312765,
},
["Swift Gloomhoof"] = {
312767,
},
["Gilded Prowler"] = {
342334,
},
["Chittering Animite"] = {
312776,
},
["Silvertip Dredwing"] = {
312777,
},
["Selfless Sacrifice"] = {
312813,
},
["Echoing Reprimand"] = {
440333,
},
["Faerie Wings"] = {
331311,
},
["Anima Lure"] = {
313058,
},
["Torment in a Jar"] = {
313087,
},
["Obsidian Claw"] = {
313148,
313194,
},
["Glittering Abyssal Conch"] = {
313157,
313158,
},
["Spontaneous Fury"] = {
313168,
},
["Masochistic"] = {
313211,
},
["Overconfident"] = {
313216,
},
["Last Grasp"] = {
313246,
},
["Thing From Beyond"] = {
313301,
},
["Face the Truth"] = {
313377,
},
["Purifying Draught"] = {
313397,
},
["Hoarfrost Immunity"] = {
317426,
},
["Bell Chime"] = {
313480,
},
["Glimmerdust"] = {
313483,
},
["Chime of Celerity"] = {
313506,
},
["Chains of Regret"] = {
313512,
},
["Mesmerizing"] = {
313532,
},
["Dragon's Flight - Cover"] = {
313568,
},
["Psyche Shredder"] = {
313640,
},
["Scattering Alinth Powder"] = {
313712,
},
["[DNT] Dummy"] = {
1256799,
},
["Manifesto of Madness: Chapter One"] = {
313948,
},
["Smash Door"] = {
313978,
},
["Manifesto of Madness"] = {
314042,
},
["Send Event [DNT]"] = {
403036,
},
["Oozing Coagulum"] = {
314070,
},
["Shatter Phylactery"] = {
314080,
},
["Disassembly Flag"] = {
314081,
},
["Death Lotus Powder"] = {
314360,
315150,
},
["Pact of the Soulstalkers"] = {
356262,
364739,
},
["Languishing Soul Detritus"] = {
356254,
364937,
},
["Avarice's Protection"] = {
314359,
},
["Cancel Scene Auras"] = {
314407,
},
["Tasty Bone"] = {
314497,
},
["Gladiator's Breach"] = {
314572,
314576,
},
["Anger Grimmerfly"] = {
314605,
},
["Ny'alothan Void Ritual"] = {
314631,
},
["Spark of Unwavering Strength"] = {
314671,
},
["Breath of Everlasting Spirit"] = {
314689,
},
["Harmonious Windchime"] = {
314737,
},
["Shifting Power"] = {
440344,
},
["Drain Anima Core"] = {
314924,
},
["Attuning Heart"] = {
314940,
},
["Echo of Aeons"] = {
314988,
},
["Ivory Cloud Serpent"] = {
315014,
},
["Gargantuan Grrloc"] = {
315132,
},
["Infuse the Eternal Flame"] = {
315152,
},
["Eye of Corruption"] = {
315270,
},
["Muar"] = {
315221,
},
["Void-Scarred Anubisath"] = {
315225,
},
["Aqir Hivespawn"] = {
315229,
},
["Ra'kim"] = {
315231,
},
["Peeling Back"] = {
315240,
},
["Gloop"] = {
315285,
},
["Add Keystone Affix: Awakened"] = {
315287,
},
["C'Thuffer"] = {
315290,
},
["Void-Scarred Hare"] = {
315297,
},
["Void-Scarred Cat"] = {
315298,
},
["Void-Scarred Rat"] = {
315301,
},
["Anomalus"] = {
315302,
},
["Void-Scarred Beetle"] = {
315303,
},
["Reek"] = {
315304,
},
["Spectral Bridle"] = {
315315,
},
["K'uddly"] = {
315339,
},
["Corrupted Tentacle"] = {
315353,
},
["Rotbreath"] = {
315355,
},
["Aqir Tunneler"] = {
315360,
},
["Gladiator's Spite"] = {
315362,
316008,
},
["Pygmy Camel"] = {
315363,
},
["Cursed Dune Watcher"] = {
315367,
},
["Wicked Lurker"] = {
315370,
},
["Jade Defender"] = {
315371,
},
["Windfeather Chick"] = {
315372,
},
["Rajani Warserpent"] = {
315427,
},
["Tome of Unspeakable Delicacies"] = {
316389,
},
["Abomination Limb"] = {
440346,
},
["Masterful"] = {
315529,
315530,
315531,
},
["Expedient"] = {
315544,
315545,
315546,
},
["Versatile"] = {
315549,
315552,
315553,
},
["Severe"] = {
315554,
315557,
315558,
},
["Glimpse of Clarity"] = {
315574,
318239,
},
["Vita Charged"] = {
315586,
},
["Siphoner"] = {
315590,
315591,
315592,
},
["Avoidant"] = {
315607,
315608,
315609,
},
["Tear of Azeroth"] = {
315613,
315629,
},
["Ornate Voldunai Jewelry"] = {
315616,
},
["Exotically Spiced Carrot"] = {
315623,
},
["Proudmoore War Copper"] = {
315627,
},
["Tide-Speaker's Tome"] = {
315628,
},
["Fallen Soldier's Insignia"] = {
315638,
315649,
},
["Jani Figurine"] = {
315663,
},
["Verdant Hills of Chokingvine"] = {
315682,
},
["Void Charged"] = {
315736,
},
["Transmute Crystal"] = {
315756,
},
["Drake of the Four Winds"] = {
315847,
},
["Mail Muncher"] = {
315987,
},
["Bell of Remembrance"] = {
315988,
},
["Set Keystone Map: Operation: Mechagon - Junkyard"] = {
316052,
},
["Set Keystone Map: Operation: Mechagon - Workshop"] = {
316053,
},
["Waste Marauder"] = {
316275,
},
["Wastewander Skyterror"] = {
316276,
},
["Dangle Juicy Nibbler"] = {
316317,
},
["Malevolent Drone"] = {
316337,
},
["Shadowbarb Drone"] = {
316339,
},
["Wicked Swarmer"] = {
316340,
},
["Wriggling Parasite"] = {
316343,
},
["Elusive Quickhoof"] = {
316493,
},
["Devour Vitality"] = {
318294,
},
["Wailing Lasher"] = {
316627,
},
["Tinyclaw"] = {
316628,
},
["Experiment 13"] = {
316629,
},
["Awakened Mindborer"] = {
316637,
},
["Collapsed Fusion Core"] = {
316706,
},
["Flash of Insight"] = {
318299,
},
["Ren's Stalwart Hound"] = {
316722,
},
["Xinlao"] = {
316723,
},
["R'frshmnt"] = {
316736,
316738,
316739,
316740,
316741,
},
["Whispered Truths"] = {
316780,
},
["Ineffable Truth"] = {
318303,
318484,
},
["Springfur Alpaca"] = {
316802,
},
["Twisted Appendage"] = {
318481,
318482,
318483,
1227297,
},
["Sound the Call"] = {
316914,
},
["Mayhem Mind Melder"] = {
316937,
},
["A Tiny Winter Hat"] = {
316934,
},
["Draconic Descent"] = {
316944,
},
["Gouged Eye of N'Zoth"] = {
316985,
},
["Obelisk of the Sun"] = {
316991,
},
["Quick Strike"] = {
429373,
436463,
},
["Recruit Veteran Ramkahen Lancers"] = {
317057,
},
["Recruit Veteran Rajani Sparkcallers"] = {
317059,
},
["8.3 Missions - Uldum Accord - Troops Unlocked"] = {
317063,
},
["8.3 Missions - Rajani  - Troops Unlocked"] = {
317064,
},
["Twilight Devastation"] = {
318276,
318477,
318478,
1225045,
},
["Sunwarmed Furline"] = {
317177,
},
["Coifcurl's Close Shave Kit"] = {
317204,
},
["Void-Touched Skull"] = {
317210,
318407,
},
["Duskmire Elixir"] = {
317216,
},
["Void-Touched Souvenir Totem"] = {
317938,
},
["Void Tendril Pet Leash"] = {
317219,
},
["Overly Sensitive Void Spectacles"] = {
317222,
},
["Infinite Stars"] = {
318274,
318487,
318488,
1227211,
},
["Illusion: Void Edge"] = {
317273,
},
["Summoning Voidwalker"] = {
317536,
},
["Insidious Venom"] = {
1302568,
},
["Easeflower"] = {
317741,
},
["Ripe Juicycrunch"] = {
317742,
},
["Draconic Empowerment"] = {
317860,
},
["Cypher of Extrication"] = {
317978,
},
["Silky Shimmermoth"] = {
318051,
},
["Deathbringer's Flayedwing"] = {
318052,
},
["Vesper of Veilflight"] = {
318107,
},
["Slay"] = {
429378,
436464,
},
["Bug Dissolver"] = {
318164,
331009,
331015,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Surging Vitality"] = {
318270,
318495,
318499,
},
["Honed Mind"] = {
318269,
318494,
318498,
},
["Deadly Momentum"] = {
318268,
318493,
318497,
},
["Racing Pulse"] = {
318266,
318492,
318496,
},
["Begin Conversation"] = {
323934,
},
["Shadowbarb Hatchling"] = {
318300,
318321,
318333,
},
["Steadfast Resolve"] = {
318378,
},
["Recruit Veteran Melee Troop"] = {
318427,
},
["Recruit Veteran Ranged Troop"] = {
318428,
},
["Recruit Veteran Mounted Troop"] = {
318429,
},
["Recruit Veteran Waterborne Troop"] = {
318430,
},
["Aqir Egg Cluster"] = {
318453,
},
["Private Showing"] = {
318593,
},
["All-Seeing Eyes"] = {
318571,
},
["Renny"] = {
318876,
},
["Create Sealed Scroll of Soul Rot"] = {
319035,
},
["Combining"] = {
319109,
420286,
463482,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Field of Blossoms"] = {
319191,
},
["Fractured Anima Crystal"] = {
319892,
},
["Wasteland Propriety"] = {
319983,
},
["Slime Siphon"] = {
320616,
},
["Niya's Tools: Burrs"] = {
320659,
},
["Niya's Tools: Poison"] = {
320660,
},
["Shake Vigorously"] = {
320669,
},
["Painbreaker Psalm"] = {
336165,
},
["Grisly Icicle"] = {
333393,
},
["Triune Ward"] = {
333373,
},
["Claw of Endereth"] = {
337038,
},
["Bomb Bola"] = {
321295,
},
["RSVP: Baroness Vashj"] = {
321317,
321546,
},
["Harvesting Hook"] = {
330485,
},
["Temel's Party Planning Book"] = {
321443,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
},
["RSVP: Lady Moonberry"] = {
321484,
321551,
},
["RSVP: The Countess"] = {
321485,
321584,
},
["RSVP: Mikanikos"] = {
321486,
321555,
},
["RSVP: Honor 5"] = {
321487,
},
["RSVP: Honor 6"] = {
321488,
},
["Trickster Vision"] = {
321578,
},
["RSVP: Alexandros Mograine"] = {
321586,
},
["RSVP: Hunt-Captain Korayn"] = {
321589,
},
["RSVP: Polemarch Adrestes"] = {
321591,
},
["RSVP: Rendle and Cudgelface"] = {
321593,
},
["RSVP: Choofa"] = {
321597,
},
["RSVP: Cryptkeeper Kassir"] = {
321599,
},
["RSVP: Droman Aliothe"] = {
321601,
},
["RSVP: Grandmaster Vole"] = {
321603,
},
["RSVP: Kleia and Pelagos"] = {
321605,
},
["RSVP: Plague Deviser Marileth"] = {
321607,
},
["RSVP: Sika"] = {
321609,
},
["Contract: Traditional Decorations"] = {
321611,
},
["Contract: Mystery Mirrors"] = {
321613,
},
["Contract: Mortal Reminders"] = {
321615,
},
["Contract: Decoration 4"] = {
321617,
},
["Contract: Atoning Rituals"] = {
321619,
},
["Contract: Glimpse of the Wilds"] = {
321621,
},
["[DNT] First Letter"] = {
321623,
},
["[DNT] Second Letter"] = {
321624,
},
["[DNT] Third Letter"] = {
321625,
},
["[DNT] Fourth Letter"] = {
321626,
},
["Contract: Lost Chalice Band"] = {
321637,
},
["Contract: Entertainment 4"] = {
321639,
},
["Contract: Tubbins's Tea Party"] = {
321641,
},
["Contract: Divine Desserts"] = {
321643,
},
["Contract: Mushroom Surprise!"] = {
321645,
},
["Contract: Refreshment 4"] = {
321647,
},
["Contract: Venthyr Volunteers"] = {
321649,
},
["Contract: Stoneborn Reserves"] = {
321651,
},
["Contract: Maldraxxian Army"] = {
321656,
},
["Contract: Security 4"] = {
321658,
},
["Anima Stake"] = {
326980,
},
["Obscuring Essence Potion"] = {
321899,
},
["Empyreal Ordnance"] = {
345539,
345542,
345543,
},
["Blinding Smoke"] = {
321985,
},
["Disguise: Mawrat"] = {
322006,
},
["Fleeting Frenzy"] = {
322013,
},
["Potion of Sacrificial Anima"] = {
322302,
},
["Placing Anima Bloom"] = {
322325,
},
["Shadowsteel Helm"] = {
322590,
},
["Shadowsteel Pauldrons"] = {
322593,
},
["Grove Invigoration"] = {
322721,
},
["Craven Strategem"] = {
336747,
},
["Infuse Catalyst"] = {
323169,
},
["Perk: Anima-Infused Water"] = {
323208,
},
["Perk: Crown of Honor"] = {
323289,
},
["Perk: Bewitched Wardrobe"] = {
323290,
},
["Perk: Bounding Shrooms"] = {
323291,
},
["Perk: Rally Bell"] = {
323293,
},
["Perk: Tubbins's Lucky Teapot"] = {
323294,
},
["Perk: Dog Bone's Bone"] = {
323295,
},
["Perk: Dredger Pool Party"] = {
323296,
},
["Perk: Perk 9"] = {
323297,
},
["Perk: Racing Permit"] = {
323298,
},
["Perk: Perk 11"] = {
323299,
},
["Perk: Perk 14"] = {
323300,
},
["Perk: Perk 13"] = {
323301,
},
["Perk: Perk 12"] = {
323302,
},
["Perk: Perk 15"] = {
323303,
},
["Floor 6 Key"] = {
323596,
},
["Floor 11 Key"] = {
323598,
},
["Floor 16 Key"] = {
323600,
},
["Floor 21 Key"] = {
323601,
},
["Cleaning Hands"] = {
323602,
},
["Soul Treads"] = {
323609,
},
["Infuse Spirit"] = {
323617,
},
["The Hunt"] = {
440340,
},
["Flagellation"] = {
440334,
},
["Mindgames"] = {
440339,
},
["Soul Vitality"] = {
323755,
},
["Eternal Skirmish"] = {
323760,
},
["Eternal Bounds"] = {
323761,
},
["Sacred Stats"] = {
323762,
},
["Convoke the Spirits"] = {
440335,
},
["Ravenous Slime"] = {
323826,
},
["Spreading Powder"] = {
323836,
},
["Wingpierce Javelin"] = {
323925,
},
["Remove Head"] = {
323959,
},
["Flask of Team Spirit"] = {
324038,
},
["Heavy Desolate Armor Kit"] = {
324088,
},
["Floor 26 Key"] = {
324179,
},
["Floor 31 Key"] = {
324180,
},
["Floor 36 Key"] = {
324181,
},
["Floor 41 Key"] = {
324182,
},
["Collect Eternal Flame"] = {
324280,
},
["Kill Credit [DNT]"] = {
345283,
345284,
371173,
379042,
382910,
383711,
383720,
383721,
398425,
401143,
404863,
404886,
453108,
463341,
1237190,
1270789,
1286182,
},
["Alchemical Longevity"] = {
324375,
},
["Culinary Longevity"] = {
324376,
},
["Desolate Leather Barding"] = {
324454,
},
["Glimmerfles on Strings"] = {
343958,
},
["Corruption - Deadly Momentum 1"] = {
324680,
},
["Eternal Stats"] = {
324773,
},
["Dismiss [DNT]"] = {
358933,
},
["Death Chakram"] = {
440343,
},
["Wild Hunt Tactics"] = {
325066,
},
["Anointing Chime"] = {
325142,
},
["Iron Spikes"] = {
351867,
},
["250 Stygia"] = {
325275,
},
["3 Freed Souls"] = {
325318,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Cypher of Relocation"] = {
325624,
},
["Archonic Resonator"] = {
325651,
},
["Soothe Silkstrider"] = {
325722,
326008,
},
["Adaptive Swarm"] = {
440342,
},
["Army of the Darkness Insignia"] = {
325776,
},
["Leave Offering"] = {
325786,
},
["Glory"] = {
353577,
364934,
},
["Primordial Wave"] = {
440347,
},
["Ardenweald Hearthstone"] = {
326064,
},
["Dominating"] = {
326260,
345180,
},
["Baron's Warhorn"] = {
326315,
},
["Steamscale Incinerator"] = {
326390,
},
["WoW's 16th Anniversary"] = {
326396,
},
["Stitched Surprise Cake"] = {
326411,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Throw Wreath"] = {
326457,
},
["Call Chordy"] = {
326525,
},
["Heirmir's Arsenal: Marrowed Gemstone"] = {
326572,
},
["Kein's Runeblade"] = {
326741,
},
["Bag of Creepy Crawlies"] = {
326750,
},
["Kyrian Armaments"] = {
326813,
},
["Maldraxxian Armaments"] = {
326814,
},
["Fae Armaments"] = {
326815,
},
["Venthyr Armaments"] = {
326816,
},
["Intricate Fae Groveweave"] = {
326818,
},
["Venerable Kyrian Defender"] = {
326819,
},
["Storied Maldraxxian Boneblade"] = {
326820,
},
["Ancient Venthyr Relic"] = {
326821,
},
["Thorny Loop"] = {
338388,
},
["Call Flytrap"] = {
327002,
},
["Restore Construct"] = {
329065,
},
["Abominable Backup"] = {
331389,
},
["Faeline Stomp"] = {
440196,
},
["Catching Dreams"] = {
327166,
},
["Call Atticus"] = {
327203,
},
["Toss Gormling"] = {
327259,
339634,
346010,
},
["Anima Trap"] = {
327271,
},
["Elemental Redirection"] = {
327273,
},
["Cold Front"] = {
327284,
436573,
436577,
},
["RSVP: Stonehead"] = {
327299,
},
["RSVP: VIP 17"] = {
327303,
},
["RSVP: VIP 18"] = {
327308,
},
["RSVP: VIP 19"] = {
327313,
},
["RSVP: VIP 20"] = {
327318,
},
["Temporal Warp"] = {
327351,
},
["Summon Corpsehound"] = {
327360,
},
["Disciplinary Command"] = {
327365,
},
["Trinary Efflux"] = {
327372,
},
["Chase the Sun"] = {
327376,
},
["Steel Leaves"] = {
327378,
},
["Ethereal Shape"] = {
327379,
},
["Personal Growth"] = {
327380,
},
["Master of Shapes"] = {
327381,
},
["Continuing Stampede"] = {
327382,
},
["Controlled Affinity"] = {
327383,
},
["Colossal Slaughterclaw"] = {
327405,
},
["Vicious War Spider"] = {
327407,
327408,
},
["Expanded Potential"] = {
327489,
},
["Glacial Fragments"] = {
327492,
},
["Call Marz"] = {
327556,
},
["Call Roseboil"] = {
327580,
},
["Whistling"] = {
327618,
},
["Decree: Baroness Vashj's Favor"] = {
327766,
},
["Decree: Baroness Vashj's Esteem"] = {
327767,
},
["Decree: Baroness Vashj's Boon"] = {
327769,
},
["Unwavering Resolve"] = {
327782,
327783,
327785,
},
["Treant Sprout"] = {
327824,
},
["Death Pepper Decay"] = {
327829,
},
["Rejuvenating Sprig"] = {
343656,
},
["Entangling Mephiles"] = {
327923,
},
["Sightless Vision"] = {
328141,
},
["Hollowed Dredbat Horn"] = {
328192,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Let Go of the Past"] = {
328257,
},
["Combat Meditation"] = {
328266,
},
["Holy Restoration"] = {
328301,
},
["Sepsis"] = {
440332,
},
["Venomfang"] = {
402124,
1291718,
},
["Offer Sinstone"] = {
328524,
},
["Slicing Winds"] = {
433082,
433184,
433185,
433186,
},
["Endmire Leeching"] = {
328603,
},
["Darkmoon Deck: Indomitable"] = {
328741,
},
["A Gilded Perspective"] = {
328891,
},
["Burgeoning Ambition"] = {
328902,
},
["Envious Glimmer"] = {
328906,
},
["Summon Spriggan Flower 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["Prideful Sins"] = {
329012,
},
["Extracting Memory"] = {
336571,
336679,
337132,
337365,
337487,
339388,
339569,
339821,
340373,
340386,
},
["Extra Sticky Spidey Webs"] = {
329023,
},
["Limited Holy Resistance"] = {
329028,
},
["Luxurious Feather"] = {
329049,
},
["Shadowy Rabbit's Paw"] = {
329058,
},
["Gutting Hydra"] = {
329074,
},
["Hydrodynamic Accelerator"] = {
329169,
},
["Spidies!"] = {
329177,
},
["Misshapen Mirror"] = {
335253,
},
["Music of Bastion"] = {
329289,
344873,
344912,
},
["Signet of Tormented Kings"] = {
335266,
},
["Darkmoon Deck: Voracity"] = {
329446,
},
["Slumberwood Band"] = {
329490,
},
["Rotbriar Sprout"] = {
329536,
},
["Throw Fragment"] = {
329582,
},
["Brewfest Pretzel Bowl"] = {
329585,
},
["Brewfest Beer Pretzel"] = {
329593,
},
["Combine Motes"] = {
329634,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Draka's Battlehorn"] = {
329690,
350532,
},
["Gravimetric Scrambler"] = {
330744,
},
["Crimson Chorus"] = {
344806,
},
["Caustic Liquid"] = {
329756,
},
["Chains of Devastation"] = {
336735,
},
["Pointed Courage"] = {
329778,
},
["Deeptremor Stone"] = {
336739,
},
["Shadowgrasp Totem"] = {
329878,
331523,
},
["Glimr"] = {
329900,
},
["+20 Shadowlands Engineering"] = {
329998,
},
["Mistcaller Ocarina"] = {
330067,
332299,
332300,
332301,
332304,
332305,
332306,
332307,
},
["Unbound Changeling"] = {
330080,
330733,
330734,
330747,
330765,
},
["Left Eye"] = {
330127,
},
["Right Eye"] = {
330128,
},
["Lunar Rice Cake"] = {
330129,
},
["Inscrutable Quantum Device"] = {
330323,
348098,
},
["Place Anima Equalizer"] = {
330548,
},
["Death God Mask"] = {
330596,
},
["Oribobber"] = {
330634,
},
["Ensemble: Dread Aspirant's Cloth Armor"] = {
330794,
330798,
},
["Ensemble: Dread Aspirant's Leather Armor"] = {
330801,
330802,
},
["Ensemble: Dread Aspirant's Mail Armor"] = {
330803,
330805,
},
["Ensemble: Dread Aspirant's Plate Armor"] = {
330806,
330807,
},
["Ensemble: Sinister Aspirant's Plate Armor"] = {
330823,
330824,
},
["Ensemble: Sinister Aspirant's Mail Armor"] = {
330825,
330826,
},
["Ensemble: Sinister Aspirant's Leather Armor"] = {
330827,
330828,
},
["Ensemble: Sinister Aspirant's Cloth Armor"] = {
330829,
330830,
},
["Ensemble: Notorious Aspirant's Plate Armor"] = {
330835,
330836,
},
["Ensemble: Notorious Aspirant's Mail Armor"] = {
330837,
330838,
},
["Ensemble: Notorious Aspirant's Leather Armor"] = {
330839,
330840,
},
["Ensemble: Notorious Aspirant's Cloth Armor"] = {
330841,
330842,
},
["Activate Soulkeeper"] = {
330929,
},
["Ensemble: Corrupted Gladiator's Plate Armor"] = {
330932,
},
["Ensemble: Corrupted Gladiator's Mail Armor"] = {
330933,
},
["Ensemble: Corrupted Gladiator's Leather Armor"] = {
330934,
},
["Ensemble: Corrupted Gladiator's Cloth Armor"] = {
330935,
},
["PHA7-YNX"] = {
330997,
331007,
},
["Poxstorm"] = {
331011,
},
["Root Bomb"] = {
331150,
},
["Soulforge Embers"] = {
336745,
},
["Stone Fiend Tracker"] = {
331263,
},
["Ambassador's Reserve"] = {
331354,
},
["Lil' Eddie"] = {
331427,
},
["Construct Disguise"] = {
331630,
},
["Darkest Hour"] = {
337539,
},
["Exacting Preparation"] = {
331580,
},
["Dauntless Duelist"] = {
331584,
},
["Thrill Seeker"] = {
331586,
},
["Voracious Hunger"] = {
331624,
},
["Destroy Soulforged Core"] = {
331674,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["Night Fae Insignia"] = {
331869,
},
["Superstrain"] = {
334974,
},
["Amalgamation of Sin"] = {
331938,
331940,
331941,
331943,
331944,
331945,
331948,
331949,
331950,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332122,
},
["Soulful Healing Potion"] = {
331974,
},
["Soulful Mana Potion"] = {
331978,
},
["Call of the Shadows"] = {
331993,
},
["Holy Block"] = {
332121,
},
["Crumbling Sinstone"] = {
332134,
},
["Exile's Reach Gear"] = {
332194,
},
["Phearomones"] = {
335177,
},
["Rusty Gargon Chain"] = {
332211,
},
["Glimmering Facial Cream"] = {
332214,
},
["Squeak!"] = {
332235,
},
["Shadeleaf Runestag"] = {
332243,
},
["Wakener's Runestag"] = {
332244,
},
["Winterborn Runestag"] = {
332245,
},
["Enchanted Shadeleaf Runestag"] = {
332246,
},
["Enchanted Wakener's Runestag"] = {
332247,
},
["Enchanted Winterborn Runestag"] = {
332248,
},
["Shimmermist Runner"] = {
332252,
},
["Duskflutter Ardenmoth"] = {
332256,
},
["Skystrider Glider"] = {
332308,
},
["Sinful Gladiator's Soul Eater"] = {
332400,
},
["War-Bred Tauralus"] = {
332455,
},
["Plaguerot Tauralus"] = {
332456,
},
["Bonehoof Tauralus"] = {
332457,
},
["Chosen Tauralus"] = {
332460,
},
["Armored War-Bred Tauralus"] = {
332462,
},
["Armored Plaguerot Tauralus"] = {
332464,
},
["Armored Bonehoof Tauralus"] = {
332466,
},
["Armored Chosen Tauralus"] = {
332467,
},
["Blisterback Bloodtusk"] = {
332478,
},
["Gorespine"] = {
332480,
},
["Bonecleaver's Skullboar"] = {
332482,
},
["Lurid Bloodtusk"] = {
332484,
},
["Bron's Call to Action"] = {
333950,
},
["Sin Stones"] = {
332563,
},
["Rigged Chest"] = {
437334,
},
["Arcane Harmony"] = {
332769,
},
["Power Cleaning"] = {
332770,
},
["Resonate"] = {
351340,
},
["Horrid Dredwing"] = {
332882,
},
["Rampart Screecher"] = {
332903,
},
["Harvester's Dredwing"] = {
332904,
},
["Endmire Flyer"] = {
332905,
},
["Inquisition Gargon"] = {
332923,
},
["Sinfall Gargon"] = {
332927,
},
["Siphon Storm"] = {
332928,
},
["Crypt Gargon"] = {
332932,
},
["Desire's Battle Gargon"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Gravestone Battle Gargon"] = {
333021,
},
["Battle Gargon Silessa"] = {
333023,
},
["Loyal Gorger"] = {
333027,
},
["Fevered Incantation"] = {
333030,
},
["Contained Perpetual Explosion"] = {
356259,
364938,
},
["Of Dusk and Dawn"] = {
337746,
},
["Molten Skyfall"] = {
333167,
},
["Hurl Potion"] = {
333213,
},
["Charm of Fortitude"] = {
337260,
},
["Undying Rage"] = {
355297,
},
["Learn Blueprint"] = {
335623,
},
["Sun King's Blessing"] = {
333313,
},
["Seeds of Rampant Growth"] = {
356218,
364735,
},
["Elemental Conduit"] = {
356250,
364734,
},
["House Iremoore Disguise"] = {
333367,
},
["Invigorating Shadowdust"] = {
340080,
},
["Possessed Disguise"] = {
333625,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333658,
333659,
333660,
},
["Fixing Up"] = {
333690,
},
["Darkmoon Deck: Repose"] = {
333721,
},
["Web of Repose"] = {
333734,
},
["Blushing Spiderling"] = {
333794,
},
["Wrathling"] = {
333795,
},
["Bound Lightspawn"] = {
333796,
},
["Animated Tome"] = {
333797,
},
["Primordial Bogling"] = {
333799,
},
["Burdened Soul"] = {
333800,
},
["Raw Emotion"] = {
333802,
},
["Trapped Stonefiend"] = {
333803,
},
["Court Messenger"] = {
333804,
},
["Dal"] = {
333819,
},
["Crimson Dredwing Pup"] = {
333865,
},
["Violet Dredwing Pup"] = {
333868,
},
["Darkmoon Deck: Putrescence"] = {
333885,
},
["Putrid Burst"] = {
347047,
},
["A Dark Song"] = {
334080,
},
["9.0 PvP Power"] = {
334108,
},
["Tranquil Wader"] = {
334138,
},
["Pearlwing Heron"] = {
334139,
},
["Devouring Animite"] = {
334141,
},
["Gorm Harrier"] = {
334142,
},
["Gorm Needler"] = {
334143,
},
["Gorm Rootstinger"] = {
334144,
},
["Gloober, as G'huun"] = {
334146,
},
["Hungry Burrower"] = {
334149,
},
["Willowbreeze"] = {
334150,
},
["Starry Dreamfoal"] = {
334151,
},
["Fuzzy Shimmermoth"] = {
334153,
},
["Dusty Sporeflutterer"] = {
334154,
},
["Amber Glitterwing"] = {
334155,
},
["Floofa"] = {
334156,
},
["Cloudfeather Fledgling"] = {
334157,
},
["Chirpy Valeshrieker"] = {
334158,
},
["Rocky"] = {
334159,
},
["Dodger"] = {
334160,
},
["Build Fae Dreamcatcher"] = {
334176,
},
["Crystallized Ichor"] = {
334271,
},
["Witherlight"] = {
334292,
},
["Soul Siphoning"] = {
334295,
},
["Imperfect Polymorph"] = {
334307,
},
["Affliction Most Foul"] = {
334311,
},
["Hurrumpf!"] = {
334340,
},
["Confident"] = {
334341,
},
["Limited Martial Prowess"] = {
334343,
},
["Extensive Martial Prowess"] = {
334345,
},
["Peck Acorn"] = {
334348,
},
["Reading Journal"] = {
334349,
336076,
336077,
336078,
336079,
336080,
336082,
336083,
336084,
336085,
336086,
336087,
336088,
},
["Wildseed Cradle"] = {
334352,
},
["Spinemaw Gladechewer"] = {
334364,
},
["Pale Acidmaw"] = {
334365,
},
["Wild Glimmerfur Prowler"] = {
334366,
},
["Phalynx of Loyalty"] = {
334382,
},
["Phalynx of Humility"] = {
334386,
},
["Phalynx of Courage"] = {
334391,
},
["Combine Tools"] = {
334397,
},
["Phalynx of Purity"] = {
334398,
},
["Eternal Phalynx of Purity"] = {
334403,
},
["Eternal Phalynx of Courage"] = {
334406,
},
["Noble Bearing"] = {
334407,
},
["Eternal Phalynx of Loyalty"] = {
334408,
},
["Eternal Phalynx of Humility"] = {
334409,
},
["Red Noggin Candle"] = {
334413,
},
["Guardian's Barrier"] = {
334428,
},
["Sentinel's Barrier"] = {
334431,
},
["Soul Sliver"] = {
334432,
},
["Silverwind Larion"] = {
334433,
},
["Potion of Unusual Strength"] = {
334436,
},
["'Borrowed' Soulstone"] = {
334438,
},
["Anima Residue"] = {
334443,
},
["Endmire Salve"] = {
334448,
},
["Unbound Shriek"] = {
334452,
},
["Field Repair"] = {
334453,
},
["Pocket Embers"] = {
334458,
},
["Restoration Deathwalker"] = {
334482,
},
["Pink Party Hat"] = {
334499,
},
["Bryndaor's Might"] = {
334501,
},
["Huntsman's Bond"] = {
344384,
344400,
},
["Slimy Consumptive Organ"] = {
334512,
},
["Crimson Rune Weapon"] = {
334525,
},
["Fae Revel Masque"] = {
334537,
},
["Crown of the Righteous"] = {
334548,
},
["Gorefiend's Domination"] = {
334580,
},
["Koltira's Favor"] = {
334583,
},
["Ash Cloud"] = {
334647,
},
["Obscuring Ash"] = {
334667,
},
["Toss Soul Stalker Trap"] = {
334670,
},
["Cyclonic Chronicles"] = {
334680,
},
["Grip of the Everlasting"] = {
334724,
},
["Tome of Power"] = {
334768,
386859,
},
["Wing Cohesion"] = {
334776,
},
["Golden Cloudfeather"] = {
334789,
},
["Summon Silver Teroclaw"] = {
334793,
},
["Sable"] = {
334796,
},
["Brightscale Hatchling"] = {
334798,
},
["Inspirewing Presence"] = {
334802,
},
["Enriched Fiber"] = {
334833,
},
["Reanimated Shambler"] = {
334836,
},
["Gargon Training"] = {
334850,
},
["Caustic Muck"] = {
334863,
},
["Sticky Muck"] = {
347411,
},
["Call of War"] = {
334885,
},
["Despairing Reflection"] = {
334886,
},
["Frenzied Monstrosity"] = {
334888,
},
["Death's Certainty"] = {
334898,
},
["Brimming with Wrath"] = {
334935,
},
["Flames of Courage"] = {
334962,
},
["Summon Blue Glimmerfly"] = {
334982,
},
["Summon Blue Etherwyrm"] = {
334985,
},
["Helpful Glimmerfly"] = {
334987,
},
["Summon Pink Glimmerfly"] = {
334989,
},
["Summon Olive Dragon Turtle"] = {
334991,
},
["Summon Silvershell Snapper"] = {
335050,
},
["Goldenpaw Kit"] = {
335053,
},
["Summon Orange Vulpin"] = {
335060,
},
["Summon Red Vulpin"] = {
335062,
},
["Gilded Wader"] = {
335076,
},
["Summon Silver Crane"] = {
335080,
},
["Devoured Wader"] = {
335083,
},
["Indigo"] = {
335085,
},
["Spirited Skyfoal"] = {
335087,
},
["Impressionable Gorger"] = {
335102,
},
["Leaper"] = {
335214,
},
["Riding Hook"] = {
335216,
},
["Thunderlord"] = {
335229,
},
["The Wall"] = {
335239,
},
["Battlelord"] = {
335274,
},
["Tithe Collector"] = {
335276,
},
["Unhinged"] = {
335282,
},
["Eonian Lyre"] = {
335437,
},
["Exploiter"] = {
335451,
},
["Enduring Blow"] = {
335458,
},
["Bat Visage"] = {
335484,
},
["Cadence of Fujieda"] = {
335555,
},
["Bag of Munitions"] = {
356264,
364741,
},
["Deathmaker"] = {
335567,
},
["Vesper of Clarity"] = {
356503,
},
["Charm of Alacrity"] = {
338127,
1239929,
},
["Will of the Berserker"] = {
335594,
},
["Charm of Persistence"] = {
338075,
},
["Charm of Discord"] = {
338130,
},
["Charm of Buff 5"] = {
335624,
},
["Charm of Focus"] = {
335845,
},
["Scroll of Teleport: Theater of Pain"] = {
335671,
},
["Oonar's Arm"] = {
335698,
},
["Sigil of Haunting Memories"] = {
335700,
},
["Harmonic Convergence"] = {
335714,
},
["Reprisal"] = {
335718,
},
["Corpulent Bonetusk"] = {
335753,
},
["Pernicious Bonetusk"] = {
335755,
},
["Seismic Reverberation"] = {
335758,
},
["Luminous Webspinner"] = {
335762,
},
["Boneweave Hatchling"] = {
335764,
},
["Skittering Venomspitter"] = {
335765,
},
["Search for Darion"] = {
335785,
},
["Sorrowbane"] = {
335840,
},
["Charm of Buff 7"] = {
335852,
},
["Oil of Ethereal Force"] = {
335861,
},
["Destroy Sinstone"] = {
335862,
},
["Earthen Harmony"] = {
335886,
},
["Primal Tide Core"] = {
335889,
},
["Spiritwalker's Tidal Totem"] = {
335891,
},
["Jonat's Natural Focus"] = {
335893,
},
["Primal Lava Actuators"] = {
335895,
},
["Witch Doctor's Wolf Bones"] = {
335897,
},
["Legacy of the Frost Witch"] = {
335899,
},
["Bubbling Pustule"] = {
335966,
},
["Shy Melvin"] = {
335969,
},
["Plaguelouse Larva"] = {
335972,
},
["Corpselouse Larva"] = {
335974,
},
["Feasting Larva"] = {
335977,
},
["Writhing Spine"] = {
335979,
},
["Backbone"] = {
335980,
},
["The Penitent One"] = {
336011,
},
["Micromancer"] = {
336020,
},
["Invertebrate Oil"] = {
336021,
},
["Sludge Feeler"] = {
336022,
},
["Toenail"] = {
336024,
},
["Mu'dud"] = {
336030,
},
["Foulwing Buzzer"] = {
336031,
},
["Marrowfang"] = {
336036,
},
["Callow Flayedwing"] = {
336038,
},
["Gruesome Flayedwing"] = {
336039,
},
["Bonesewn Fleshroc"] = {
336041,
},
["Hulking Deathroc"] = {
336042,
},
["Predatory Plagueroc"] = {
336045,
},
["Survival Skills"] = {
336055,
},
["Windspeaker's Lava Resurgence"] = {
336063,
},
["Dauntless Duskrunner"] = {
336064,
},
["Clarity of Mind"] = {
336067,
},
["Reflective Cloud"] = {
336069,
},
["Shadowflame Prism"] = {
336143,
},
["Swift Carrier"] = {
336159,
},
["Collaborator's Robes"] = {
336178,
},
["Echoes of Great Sundering"] = {
336215,
},
["Dueling Form"] = {
336219,
},
["Spreading Gossip"] = {
336238,
},
["Soothing Shade"] = {
336239,
},
["Refined Palate"] = {
336243,
},
["Slime Toss"] = {
336253,
},
["Flash Concentration"] = {
336266,
},
["Bloodfeaster Spiderling"] = {
336311,
},
["Harmonious Apparatus"] = {
336314,
},
["Deposit Anima"] = {
336327,
336456,
345706,
347555,
},
["Cauterizing Shadows"] = {
336370,
},
["Critical Resistance"] = {
336371,
},
["Pulsating Light Shield"] = {
336465,
},
["Vault of Heavens"] = {
336470,
},
["Filling Up"] = {
336506,
},
["Crystalline Reflection"] = {
336507,
},
["Perk: Vanity Mirror"] = {
336527,
},
["Perk: Training Dummies"] = {
336528,
},
["Perk: Perk 18"] = {
336529,
},
["Perk: Perk 19"] = {
336530,
},
["Perk: Slips"] = {
336531,
},
["Perk: Perk 21"] = {
336532,
},
["Visions of Sire Denathrius"] = {
336533,
},
["Perk: The Party Herald's Party Hat"] = {
336534,
},
["Perk: Perk 24"] = {
336535,
},
["Perk: Perk 25"] = {
336536,
},
["Perk: Perk 26"] = {
336537,
},
["Perk: Perk 27"] = {
336538,
},
["Perk: Perk 28"] = {
336539,
},
["Perk: Perk 29"] = {
336540,
},
["Perk: Perk 30"] = {
336541,
},
["Withergrove Shardling"] = {
336586,
},
["Wakener's Frond"] = {
336588,
},
["Queensguard's Vigil"] = {
336592,
},
["Soulsifter Root"] = {
336606,
},
["Elemental Equilibrium"] = {
336730,
},
["Skybreaker's Fiery Demise"] = {
336734,
},
["Deeply Rooted Elements"] = {
336738,
},
["Ancestral Reminder"] = {
336741,
},
["Nesingwary's Trapping Apparatus"] = {
336743,
},
["Deathspeaker's Key"] = {
336784,
},
["Dire Command"] = {
336819,
},
["Flamewaker's Cobra Sting"] = {
336822,
},
["Flame of Battle"] = {
336841,
346746,
},
["Rylakstalker's Piercing Fangs"] = {
336844,
},
["Eagletalon's True Focus"] = {
336849,
},
["Beating Abomination Core"] = {
336865,
},
["Ember Focus"] = {
336866,
},
["Serpentstalker's Trickery"] = {
336870,
},
["Secrets of the Unblinking Vigil"] = {
336878,
},
["Twins of the Sun Priestess"] = {
336897,
},
["Rylakstalker's Confounding Strikes"] = {
336901,
},
["Latent Poison Injectors"] = {
336902,
},
["Butcher's Bone Fragments"] = {
336907,
},
["Building: Dredger Pool"] = {
336912,
},
["Building: Guardhouse"] = {
336913,
347294,
},
["Staff: Dredger Decorators"] = {
336914,
},
["Staff: Stage Crew"] = {
336916,
},
["Staff: Ambassador"] = {
336918,
336937,
339146,
339147,
},
["Staff: Waiters"] = {
336925,
},
["Staff: Bouncers"] = {
336932,
},
["Perk: Greeters"] = {
336980,
},
["Perk: Appetizers"] = {
336981,
},
["Perk: Anima Tasting"] = {
336982,
},
["Perk: Comfy Chairs"] = {
336983,
},
["Upgrade: Guest List"] = {
336986,
336987,
336988,
},
["Sinheart"] = {
337031,
},
["Gaining Knowledge"] = {
337039,
},
["Relic of Demonic Synergy"] = {
337057,
},
["Decree: Mikanikos's Boon"] = {
337086,
},
["Decree: Mikanikos's Esteem"] = {
337088,
},
["Decree: Mikanikos's Favor"] = {
337089,
},
["Decree: Moonberry's Boon"] = {
337103,
},
["Decree: Moonberry's Esteem"] = {
337104,
},
["Decree: Moonberry's Favor"] = {
337105,
},
["Perpetual Agony of Azj'Aqir"] = {
337106,
},
["Malefic Wrath"] = {
337122,
},
["Implosive Potential"] = {
337135,
},
["Grim Inquisitor's Dread Calling"] = {
337141,
},
["Forces of the Horned Nightmare"] = {
337146,
},
["Decree: The Countess's Boon"] = {
337151,
},
["Decree: The Countess's Esteem"] = {
337152,
},
["Decree: The Countess's Favor"] = {
337153,
},
["Balespider's Burning Core"] = {
337159,
},
["Cinders of the Azj'Aqir"] = {
337166,
},
["Madness of the Azj'Aqir"] = {
337169,
},
["Yu'lon's Whisper"] = {
337225,
},
["Tempest of the Lightbringer"] = {
337257,
},
["Embers of the Diabolic Raiment"] = {
337272,
},
["Stormstout's Last Keg"] = {
337288,
},
["Mighty Pour"] = {
337290,
},
["Last Emperor's Capacitor"] = {
337292,
},
["Roll Out"] = {
337294,
},
["Fatal Touch"] = {
337296,
},
["Invoker's Delight"] = {
337298,
},
["Gorm Protein Burst"] = {
337317,
},
["Gorm Quishe Platter"] = {
337319,
},
["Masterful Tactics"] = {
337322,
337323,
337324,
},
["Fluorescence"] = {
337327,
},
["Irradiated Slime"] = {
337328,
},
["Hyper-Reactive Slime"] = {
337329,
},
["Keefer's Skyreach"] = {
337334,
},
["Clouded Focus"] = {
337343,
},
["Tear of Morning"] = {
337473,
},
["X'anshi, Return of Archbishop Benedictus"] = {
337477,
},
["Xuen's Battlegear"] = {
337481,
},
["Jade Ignition"] = {
337483,
},
["Orophean Dirge"] = {
337486,
},
["Collective Anguish"] = {
337504,
},
["Half-Giant Empowerment"] = {
337532,
},
["Darkglare Boon"] = {
337534,
},
["Fel Flame Fortification"] = {
337545,
},
["Shaohao's Might"] = {
337570,
},
["The Mad Paragon"] = {
337594,
},
["Uther's Devotion"] = {
337600,
},
["Vanguard's Momentum"] = {
337638,
},
["The Magistrate's Judgment"] = {
337681,
},
["Erratic Fel Core"] = {
337685,
},
["Butler Contract"] = {
337694,
},
["Fiery Brimstone"] = {
345154,
},
["Charm of Quickness"] = {
337766,
},
["Inflorescence of the Sunwell"] = {
337777,
},
["Shadowbreaker, Dawn of the Sun"] = {
337812,
},
["Holy Avenger's Engraved Sigil"] = {
337831,
},
["Set Keystone Map: The Necrotic Wake"] = {
337836,
},
["The Ardent Protector's Sanctum"] = {
337838,
},
["Set Keystone Map: Plaguefall"] = {
337839,
},
["Set Keystone Map: Mists of Tirna Scithe"] = {
337840,
},
["Set Keystone Map: Halls of Atonement"] = {
337841,
},
["Set Keystone Map: Spires of Ascension"] = {
337843,
},
["Set Keystone Map: Theater of Pain"] = {
337844,
},
["Set Keystone Map: De Other Side"] = {
337845,
},
["Set Keystone Map: Sanguine Depths"] = {
337846,
},
["Bulwark of Righteous Fury"] = {
337847,
},
["Reign of Endless Kings"] = {
337850,
},
["Slaycation"] = {
337921,
},
["Charred Passions"] = {
338138,
},
["Health Potion"] = {
388620,
},
["Strength of Blood"] = {
338385,
},
["Steward Service: Reagent Deposit"] = {
338386,
},
["Play the Pipes"] = {
338397,
339737,
},
["Vanity Mirror"] = {
338414,
338585,
},
["Soul Refreshment"] = {
338447,
358523,
},
["Echo of Eonar"] = {
338477,
},
["Brightspark's Bottled Blaze"] = {
338502,
},
["Symbiotic Relationship"] = {
338506,
338507,
},
["Illusion: Sinwrath"] = {
338542,
},
["Illusion: Sinsedge"] = {
338554,
},
["Oath of the Elder Druid"] = {
338608,
},
["Circle of Life and Death"] = {
338657,
},
["Draught of Deep Focus"] = {
338658,
},
["Oneth's Clear Vision"] = {
338661,
},
["Primordial Arcanic Pulsar"] = {
338668,
},
["Letter of Note, Premier Party Planner"] = {
338674,
},
["Kaja'Mind!"] = {
338715,
},
["A Little Fizzy Spice"] = {
338736,
},
["Promoting the Local Band"] = {
338740,
},
["Vitality Sacrifice"] = {
338743,
},
["Assassin's Soulcloak"] = {
338784,
},
["Verdant Infusion"] = {
338829,
},
["The Dark Titan's Lesson"] = {
338831,
},
["Vision of Unending Growth"] = {
338832,
},
["Create Domination's Calling"] = {
339047,
},
["Ursoc's Fury Remembered"] = {
339056,
},
["Third Eye of the Jailer"] = {
339058,
},
["Luffa-Infused Embrace"] = {
339060,
},
["Legacy of the Sleeper"] = {
339062,
},
["The Natural Order's Will"] = {
339063,
},
["Apex Predator's Craving"] = {
339139,
},
["Eye of Fearful Symmetry"] = {
339141,
},
["Cat-Eye Curio"] = {
339144,
},
["Flask of Vile Resistance"] = {
339227,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["Everchill Brambles"] = {
339303,
},
["Restoring"] = {
353590,
353650,
357775,
375361,
399324,
},
["Norgannon's Sagacity"] = {
339340,
},
["Murmurs in the Dark"] = {
339343,
},
["Judgment of the Arbiter"] = {
339344,
},
["Sephuz's Proclamation"] = {
339348,
},
["Stable Phantasma Lure"] = {
339351,
},
["Call Sabrina"] = {
339451,
},
["Glimmering Dust"] = {
339517,
346438,
},
["Dominion's Calling"] = {
339536,
},
["Sinrunner Blanchy"] = {
339588,
},
["Stoneskin Dredwing Pup"] = {
339590,
},
["Lost Quill"] = {
339593,
},
["Arboreal Gulper"] = {
339632,
},
["The Count"] = {
339668,
},
["Sinfall Screecher"] = {
339670,
},
["Battie"] = {
339671,
},
["Stony"] = {
339674,
},
["Bloodlouse Larva"] = {
339677,
},
["Glimmering Light"] = {
339700,
},
["Star Lantern"] = {
339723,
},
["Dreamer's Mending"] = {
339735,
},
["Balance of All Things"] = {
339942,
},
["Timeworn Dreambinder"] = {
339949,
},
["Larion Treat"] = {
339950,
},
["Mawsworn Charger"] = {
339956,
},
["Hand of Hrestimorak"] = {
339957,
},
["Dominant Roar"] = {
339960,
},
["Fun Guss"] = {
339976,
},
["Booksmart"] = {
339979,
},
["Leafadore"] = {
339981,
},
["Trootie"] = {
339982,
},
["Stemmins"] = {
339983,
},
["Runelight Leaper"] = {
339997,
},
["Misty Leaper"] = {
339998,
},
["Shimmerbough Hoarder"] = {
339999,
},
["Sir Reginald"] = {
340002,
},
["Cypher of Obfuscation"] = {
340046,
},
["Frenzyband"] = {
340053,
},
["Lycara's Fleeting Glimpse"] = {
340059,
},
["Tweet!"] = {
340067,
},
["Sintouched Deathwalker"] = {
340068,
},
["Mark of the Master Assassin"] = {
340076,
},
["Hearty Dragon Plume"] = {
340077,
},
["Tiny Toxic Blade"] = {
340078,
},
["Essence of Bloodfang"] = {
340079,
},
["Dashing Scoundrel"] = {
340081,
},
["Doomblade"] = {
340082,
},
["Zoldyck Insignia"] = {
340083,
},
["Duskwalker's Patch"] = {
340084,
},
["Greenskin's Wickers"] = {
340085,
},
["Guile Charm"] = {
340086,
},
["Concealed Blunderbuss"] = {
340088,
},
["Akaari's Soul Fragment"] = {
340090,
},
["The Rotten"] = {
340091,
},
["The Necronom-i-nom"] = {
340110,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Belt Repair Kit"] = {
340145,
344041,
},
["Regurgitated Kyrian Wings"] = {
340153,
},
["Exanimating Wound"] = {
340190,
},
["Maw Rattle"] = {
340197,
},
["Necrolord Hearthstone"] = {
340200,
},
["Muckpool Cookpot"] = {
340241,
},
["Rapid Recitation"] = {
340276,
},
["Cypher of Dampening"] = {
340284,
},
["Call Iron Phillip"] = {
340340,
},
["Call Toothpick"] = {
340465,
},
["Allaying"] = {
340484,
},
["Umbral Scythehorn"] = {
340503,
},
["Tormentor's Rod"] = {
340554,
},
["Char"] = {
340710,
},
["Lend Me a Hand"] = {
340714,
},
["Carpal"] = {
340717,
},
["Tower Deathroach"] = {
340721,
},
["Hissing Deathroach"] = {
340722,
},
["Severs"] = {
340723,
},
["Death's Cloak"] = {
340766,
},
["Chromie's Teleportation Scroll"] = {
341154,
341259,
},
["Simple Tome of Bone-Binding"] = {
340825,
},
["How to School Your Serpent"] = {
340826,
},
["Call Guillotine"] = {
340839,
},
["Call Naxx"] = {
340841,
},
["Stygic Grapnel"] = {
340845,
},
["Illusion: Hunt's Favor"] = {
340881,
},
["Call Gas Bag"] = {
340882,
},
["Summon the Fallen"] = {
340883,
},
["Incindiary Mawrat"] = {
341081,
},
["Animaflow Stabilizer"] = {
341097,
},
["Stygic Magma"] = {
341155,
},
["Discarded Grimoire"] = {
341169,
},
["Acolyte's Guise"] = {
341175,
},
["Call The Professor"] = {
341181,
},
["Mawsworn Crossbow"] = {
341220,
},
["Nidore Ocularis"] = {
341228,
},
["Shadeweaver Incantation"] = {
341267,
},
["Illusion: Undying Spirit"] = {
341276,
},
["Oublion Cipher"] = {
341286,
},
["Maw Crawler"] = {
341289,
},
["Ashen Chomper"] = {
341292,
},
["Frenzied Mawrat"] = {
341293,
},
["Maw Stalker"] = {
341295,
},
["Torghast Lurker"] = {
341298,
},
["Lavender Nibbler"] = {
341301,
},
["Will of Remornia"] = {
341302,
},
["Sorcerer's Blade"] = {
341420,
},
["Twinned Souls"] = {
341423,
},
["Ritualist's Mantle"] = {
341424,
},
["Amethystine Dye"] = {
341428,
},
["Undying Deathroach"] = {
341493,
},
["Decaying Mawrat"] = {
341494,
},
["Sharpclaw"] = {
341495,
},
["Ensemble: Stitched Authority of Maldraxxus"] = {
341496,
},
["Death Seeker"] = {
341497,
},
["Ensemble: Stitched Alacrity of Maldraxxus"] = {
341499,
},
["Ensemble: Stitched Guile of Maldraxxus"] = {
341501,
},
["Ensemble: Stitched Rationale of Maldraxxus"] = {
341503,
},
["A Reunited Pair"] = {
341505,
341506,
341507,
341508,
},
["Ruffle"] = {
341515,
},
["Jiggles"] = {
341516,
},
["Spinemaw Gormling"] = {
341519,
},
["Illusion: Unbreakable Resolve"] = {
341598,
},
["The Countess's Parasol"] = {
341624,
},
["Iridescent Ooze"] = {
341635,
},
["Court Sinrunner"] = {
341639,
},
["Page 76 of the Necronom-i-nom"] = {
341641,
},
["Infuse Catalyst Seed"] = {
341670,
},
["Miniaturized Phylactery"] = {
341674,
},
["Stylish Black Parasol"] = {
341678,
},
["Weathered Purple Parasol"] = {
341682,
},
["Tossable Head"] = {
341698,
},
["Rage of the Frozen Champion"] = {
341724,
},
["Warstitched Darkhound"] = {
341766,
},
["Accursed"] = {
341767,
},
["Ancient Message"] = {
341773,
},
["Highwind Darkmane"] = {
341776,
},
["Measured Contemplation"] = {
341804,
},
["Putrid Geist"] = {
341825,
},
["Illusion: Transcendent Soul"] = {
341842,
},
["Illusion: Wild Soul"] = {
341849,
},
["Ashen Ink"] = {
341908,
},
["Mucosal Pigment"] = {
341909,
},
["Jagged Bonesaw"] = {
341911,
},
["Plague Doctor's Mask"] = {
341912,
},
["Sp-eye-glass"] = {
342032,
},
["Restoring Memory"] = {
342040,
367716,
},
["Venthyr Sinstone"] = {
342122,
},
["Lead by Example"] = {
342156,
},
["Extra Gooey Gorm Gunk"] = {
342216,
},
["Toss Nectar"] = {
342279,
},
["Extract Stygia"] = {
342285,
347666,
347667,
347669,
},
["Eternal Insight"] = {
342316,
},
["Ascended Skymane"] = {
342335,
},
["Foraging for Fungus"] = {
342337,
},
["Talbadar's Stratagem"] = {
342415,
},
["Splash of Anima-Charged Wind"] = {
342427,
},
["Lingering Sunmote"] = {
342432,
342433,
},
["Stygic Dampener"] = {
342478,
},
["Platter Master Stue"] = {
342487,
},
["Empyrean Refreshment"] = {
342520,
},
["Shifting Catalyst"] = {
342634,
},
["Amber Ardenmoth"] = {
342666,
},
["Vibrant Flutterwing"] = {
342667,
},
["Desertwing Hunter"] = {
342668,
},
["Pale Regal Cervid"] = {
342671,
},
["Vespoid Flutterer"] = {
342678,
},
["Deepstar Aurelid"] = {
342680,
},
["Add Keystone Affix: Prideful"] = {
342699,
},
["Stygic Coercion"] = {
342725,
},
["Margrave Krexus Tribute"] = {
342785,
},
["Shadowlands Mini: Grandmaster Vole"] = {
342791,
},
["Construct's Best Friend"] = {
342811,
},
["Possibility Matrix"] = {
342815,
},
["Unhindered Passing"] = {
342890,
},
["Emergency Flare"] = {
342909,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["Crafter's Mark III"] = {
343102,
343186,
343192,
343201,
343677,
},
["Strength of Fire"] = {
343191,
},
["Escape from Reality"] = {
343250,
},
["Dictating Letter"] = {
343305,
},
["Overflowing Anima Cage"] = {
343385,
343387,
},
["Tear Anima"] = {
343393,
343397,
},
["Heart of a Gargoyle"] = {
343399,
343401,
},
["Sinvyr Tea Set"] = {
343403,
},
["Unleash the Bonestorm"] = {
343411,
},
["Faintly Glowing Seed"] = {
343441,
},
["Battle-Hardened Aquilon"] = {
343550,
},
["Carefully Bottled Holy Water"] = {
343562,
},
["The Avowed"] = {
343563,
},
["Collecting Pristine Water"] = {
343579,
},
["Mawseeker Harness"] = {
343632,
},
["Add Keystone Affix: Storming"] = {
343700,
},
["Add Keystone Affix: Spiteful"] = {
343701,
},
["Add Keystone Affix: Inspiring"] = {
343702,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Stonehead's Best Bud"] = {
343719,
},
["Invitation: Choofa"] = {
343780,
},
["Invitation: Grandmaster Vole"] = {
343781,
},
["Focused Life Anima"] = {
343816,
},
["Charm of Eternal Winter"] = {
343817,
},
["Smelly Jelly"] = {
343827,
},
["Sinstone Bond"] = {
343960,
},
["Val'kyr Bond"] = {
343963,
},
["Gluttonous Spike"] = {
344063,
},
["Synaptic Feedback"] = {
344117,
},
["Counterfeit Luckydo"] = {
344177,
},
["Consumptive Infusion"] = {
344221,
},
["Battle-Bound Warhound"] = {
344228,
},
["Sanguine Vintage"] = {
344231,
},
["Manabound Mirror"] = {
344243,
344245,
},
["Potion of the Psychopomp's Speed"] = {
344314,
},
["[DNT] Animacones Collected"] = {
344326,
},
["Glyph of the Swift Chameleon"] = {
344335,
},
["The Swift Chameleon"] = {
344337,
},
["Glyph of the Aquatic Chameleon"] = {
344340,
},
["The Aquatic Chameleon"] = {
344339,
},
["Glyph of the Aerial Chameleon"] = {
344341,
},
["The Aerial Chameleon"] = {
344343,
},
["Spare Heart"] = {
344508,
},
["Spare Brain"] = {
344509,
},
["Spare Eye"] = {
344511,
},
["Spare Foot"] = {
344512,
},
["Spare Stomach"] = {
344513,
},
["Ensemble: Winterborn Warbark"] = {
344518,
},
["Ensemble: Winterborn Guise"] = {
344519,
},
["Ensemble: Winterborn Raiment"] = {
344520,
},
["Ensemble: Winterborn Regalia"] = {
344521,
},
["Ensemble: Conservator's Warbark"] = {
344522,
},
["Ensemble: Conservator's Guise"] = {
344523,
},
["Ensemble: Conservator's Raiment"] = {
344524,
},
["Ensemble: Conservator's Regalia"] = {
344525,
},
["Arsenal: Winterborn Weapons"] = {
344526,
},
["Polymorphic Polyhedron"] = {
344531,
},
["Bulbous Necroray"] = {
344574,
},
["Pestilent Necroray"] = {
344575,
},
["Infested Necroray"] = {
344576,
},
["Bound Shadehound"] = {
344577,
},
["Corridor Creeper"] = {
344578,
},
["Racing Wheelbarrow"] = {
344646,
},
["Voracious Gorger"] = {
344659,
},
["Stone Legionnaire"] = {
344686,
},
["Dreadfire Vessel"] = {
349857,
},
["Moon-Touched Netherwhelp"] = {
344755,
},
["Vulgarity Arbiter"] = {
344785,
},
["Sinstone Acquisition"] = {
344791,
},
["Archivist's Quill"] = {
344792,
},
["Sinstone Outsourcing"] = {
344793,
},
["Helm of the Dominated"] = {
344795,
},
["Angelic Guile"] = {
344802,
},
["Splintered Heart of Al'ar"] = {
344900,
},
["Tuft of Smoldering Plumage"] = {
344915,
344916,
},
["Skulking Predator"] = {
345019,
345113,
},
["Toss a Coin"] = {
345053,
},
["Arsenal: Stitchmasters' Weapons"] = {
345098,
},
["Disposable Spectrophasic Reanimator"] = {
345130,
},
["Tribute to Krexus"] = {
345256,
},
["Traverse to the Root Cellar"] = {
345294,
},
["Traverse to the Distant Grotto"] = {
345295,
},
["Traverse to the Faraway Pools"] = {
345296,
},
["Traverse to Arkelios' Solace"] = {
345297,
},
["Traverse to the Forgotten Retreat."] = {
345298,
},
["Traverse to the Underweald"] = {
345299,
345300,
345301,
},
["Glyph of Assimilation"] = {
345319,
345500,
},
["Hateful Chain"] = {
345357,
},
["Illusion: Devoted Spirit"] = {
345392,
},
["Kyrian Hearthstone"] = {
345393,
},
["Blood Waltz"] = {
345431,
345432,
},
["Phial of Putrefaction"] = {
345465,
},
["Boon of the Archon"] = {
345474,
345502,
},
["Unbound Reality"] = {
345482,
},
["Spatial Realignment Apparatus"] = {
345487,
},
["Infinitely Divisible Ooze"] = {
345490,
},
["Overcharged Anima Battery"] = {
345530,
},
["Anima Field Emitter"] = {
345533,
},
["Flayedwing Toxin"] = {
345545,
345547,
},
["Spare Meat Hook"] = {
345548,
},
["Charged Phylactery"] = {
345549,
},
["Churning Phylactery"] = {
345551,
},
["Stygian Shield"] = {
413760,
},
["Satchel of Misbegotten Minions"] = {
345567,
},
["Voracity"] = {
345595,
},
["Vial of Spectral Essence"] = {
345695,
},
["Viscera of Coalesced Hatred"] = {
345697,
},
["Spectral Scythe"] = {
345739,
},
["Steward Featherling"] = {
345740,
},
["Lost Featherling"] = {
345741,
},
["Larion Pouncer"] = {
345742,
},
["Larion Cub"] = {
345744,
},
["Ever-Abundant Hearth"] = {
345745,
},
["Deploy Stretcher"] = {
345753,
},
["Peering"] = {
345780,
},
["Ensemble: Dread Gladiator's Cloth Armor"] = {
345794,
345796,
},
["Ensemble: Dread Gladiator's Leather Armor"] = {
345797,
345798,
},
["[DNT] Summon Soothing Vesper"] = {
345799,
},
["Ensemble: Dread Gladiator's Mail Armor"] = {
345800,
345831,
},
["Soulletting Ruby"] = {
345801,
},
["Grim Codex"] = {
345877,
},
["Ensemble: Dread Gladiator's Plate Armor"] = {
345833,
345835,
},
["Ensemble: Sinister Gladiator's Plate Armor"] = {
345836,
345838,
},
["Call Steward"] = {
345837,
},
["Ensemble: Sinister Gladiator's Mail Armor"] = {
345840,
345841,
},
["Ensemble: Sinister Gladiator's Leather Armor"] = {
345842,
345843,
},
["Ensemble: Sinister Gladiator's Cloth Armor"] = {
345844,
345845,
},
["Ensemble: Notorious Gladiator's Plate Armor"] = {
345846,
345847,
},
["Ensemble: Notorious Gladiator's Mail Armor"] = {
345849,
345850,
},
["Ensemble: Notorious Gladiator's Leather Armor"] = {
345851,
345852,
},
["Ensemble: Notorious Gladiator's Cloth Armor"] = {
345853,
345854,
},
["Mark of Purity"] = {
345863,
},
["Jiggles's Favorite Toy"] = {
345897,
},
["Kevin's Party Supplies"] = {
345899,
},
["Vesper of Calling"] = {
345912,
},
["Regenerating Slime Vial"] = {
345939,
},
["Arsenal: Doubt's Weapon Cache"] = {
345956,
},
["Arsenal: Wisdom's Weapon Cache"] = {
345958,
},
["Essence Extractor"] = {
345981,
},
["Mawforged Weapons"] = {
354538,
},
["Play Pipes"] = {
346059,
},
["[DNT] Place Egg"] = {
346120,
},
["Ensemble: Vestments of the Discordant"] = {
346126,
},
["Ensemble: Garb of the Discordant"] = {
346128,
},
["Ensemble: Chain of the Discordant"] = {
346129,
},
["Ensemble: Warplate of the Discordant"] = {
346131,
},
["Viridian Phase-Hunter"] = {
346136,
},
["Attendant's Pocket Portal: Bastion"] = {
346167,
},
["Attendant's Pocket Portal: Oribos"] = {
346168,
},
["Attendant's Pocket Portal: Ardenweald"] = {
346170,
},
["Attendant's Pocket Portal: Maldraxxus"] = {
346171,
},
["Attendant's Pocket Portal: Revendreth"] = {
346173,
},
["\"Adorable Ascended\""] = {
346181,
},
["\"Flying Faerie\""] = {
346182,
},
["Lucy"] = {
346192,
},
["Mawsworn Pet Leash"] = {
346226,
},
["Spriggan Trickster"] = {
346236,
},
["Winterleaf Spriggan"] = {
346260,
},
["Darker Nature"] = {
346264,
},
["Dummy (DNT)"] = {
347299,
},
["Containment Orb"] = {
346276,
},
["Tazavesh Gearglider"] = {
346554,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenade"] = {
346719,
},
["Place Sky Chains"] = {
346772,
},
["Soul-Stabilizing Talisman"] = {
346917,
},
["Sigil of the Unseen"] = {
347020,
},
["Tighter Stitching"] = {
347050,
},
["Encased Riftwalker Essence"] = {
347080,
},
["Word of Recall"] = {
355318,
357919,
},
["Extradimensional Pockets"] = {
347107,
},
["Bangle of Seniority"] = {
347108,
},
["Loupe of Unusual Charm"] = {
347109,
},
["Rank Insignia: Acquisitionist"] = {
347110,
},
["Vessel of Unfortunate Spirits"] = {
347111,
},
["Ritual Prism of Fortune"] = {
347113,
},
["Extra Sugary Fish Feast"] = {
347175,
347176,
},
["Caroling"] = {
347182,
},
["Elder's Sacrifice"] = {
347193,
},
["Mawrat of Unusual Velocity"] = {
347231,
},
["Maw-Touched Miasma"] = {
347232,
},
["Phantasmic Infuser"] = {
347233,
},
["Animated Levitating Chain"] = {
347241,
},
["Lord of the Corpseflies"] = {
347250,
},
["Soaring Razorwing"] = {
347251,
},
["Vicious War Croaker"] = {
347255,
347256,
},
["Sticky-Fingered Skeletal Hand"] = {
347378,
},
["Search for Lost Memories"] = {
347413,
},
["Arsenal: Dread Gladiator's Weapons"] = {
347437,
347438,
},
["Arsenal: Dread Aspirant's Weapons"] = {
347439,
347440,
},
["Arsenal: Sinister Aspirant's Weapons"] = {
347441,
347442,
},
["Arsenal: Sinister Gladiator's Weapons"] = {
347443,
347444,
},
["Arsenal: Notorious Aspirant's Weapons"] = {
347445,
347446,
},
["Arsenal: Notorious Gladiator's Weapons"] = {
347447,
347448,
},
["Arsenal: Corrupted Aspirant's Weapons"] = {
347449,
347450,
},
["Arsenal: Corrupted Gladiator's Weapons"] = {
347451,
347452,
},
["Extra Lemony Herb Filet"] = {
347455,
347457,
},
["Extra Fancy Darkmoon Feast"] = {
347509,
347510,
},
["Tamed Mauler"] = {
347536,
},
["Sentry Neutralizer"] = {
347596,
},
["Infused Ruby Tracking"] = {
347600,
347601,
},
["Denathrius' Privilege"] = {
347649,
},
["Relic of the First Ones"] = {
347760,
},
["Beryl Shardhide"] = {
347810,
},
["Sapphire Skyblazer"] = {
347812,
},
["Veiled Augmentation"] = {
347901,
},
["Hymnal of the Path"] = {
348135,
},
["Lyre of Sacred Purpose"] = {
348136,
348137,
},
["Instructor's Divine Bell"] = {
367896,
},
["Wandering Ancient"] = {
348162,
},
["Grummlepouch"] = {
348560,
},
["Squibbles"] = {
348561,
},
["Stygia Dowsing"] = {
348628,
},
["Siphon Stygia"] = {
348633,
},
["Soul Ignition (Test)"] = {
348718,
},
["Vicious War Gorm"] = {
348769,
348770,
},
["Necrotic Cohesion"] = {
348867,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Confirmation Check [DNT]"] = {
348992,
349002,
349003,
349005,
349006,
349007,
349008,
349009,
349010,
349011,
},
["Broker Traversal Enhancer"] = {
349397,
},
["Vicious Warstalker"] = {
349823,
349824,
},
["Noble Bruffalon"] = {
349935,
},
["Amber Skitterfly"] = {
349943,
},
["Insert Page"] = {
349982,
349983,
349984,
},
["Precognition"] = {
377360,
},
["Return Phantasma"] = {
350266,
},
["Magmashell"] = {
350219,
},
["Liquid Hot Magma Slug"] = {
350220,
},
["Putrification Potion"] = {
350233,
},
["Summon Feral Shadehound"] = {
350274,
},
["Detect Deception"] = {
350591,
},
["Empowered Chains"] = {
350702,
},
["Codex of Renewed Vigor"] = {
351138,
},
["Trueheart Spear"] = {
351170,
356552,
},
["Enraged!"] = {
351211,
},
["First Technique"] = {
351308,
},
["Bestowed Thunderspine Packleader"] = {
351408,
},
["WoW's 17th Anniversary"] = {
351490,
},
["Preternatural Charge"] = {
351527,
},
["Moonberry's Trick"] = {
352729,
},
["[DNT] Use Item"] = {
351627,
351882,
351883,
351884,
351885,
351886,
351887,
351888,
351889,
},
["Flawless Amethyst Baubleworm"] = {
351636,
},
["Volatile Satchel"] = {
351679,
367901,
},
["Party Favors"] = {
359040,
},
["Matrix Beacon (DNT)"] = {
387759,
},
["Long Tail Dynarats"] = {
351847,
},
["Leeching Strikes"] = {
351871,
},
["Korayn's Spear"] = {
351878,
},
["Temporal Rush"] = {
351896,
},
["Spiked Skin"] = {
351897,
},
["So'leah's Secret Technique"] = {
351926,
351927,
368509,
368513,
},
["Fraudulent Credentials"] = {
351986,
},
["Push Cash"] = {
352058,
},
["Passable Credentials"] = {
352081,
},
["Flimsy Disguise"] = {
352115,
},
["Stale Bread"] = {
1280854,
},
["Shadowlands Flying"] = {
352177,
},
["First Class Healing"] = {
352270,
},
["Choofa's Call"] = {
352289,
},
["Hand of Bahmethra"] = {
352309,
},
["Links of Bahmeht"] = {
352310,
},
["Grieving"] = {
352426,
},
["Miniscule Mailemental in an Envelope"] = {
352429,
},
["Wild Hunt Legsplitter"] = {
352441,
},
["Niya's Staff"] = {
352583,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Charge the Runeblade"] = {
352696,
},
["Undying Darkhound"] = {
352742,
},
["Unbalanced Riftstone"] = {
352795,
352915,
},
["Skyskin Hornstrider"] = {
352926,
},
["Unchained Gladiator's Soul Eater"] = {
353036,
},
["Arcanosphere"] = {
361382,
397622,
397623,
397624,
},
["Shoplifter"] = {
353208,
},
["Lil'Abom"] = {
353204,
},
["Lil' Abom"] = {
353206,
},
["Infused Etherwyrm"] = {
353230,
},
["Cartel Master's Gearglider"] = {
353263,
},
["Xy Trustee's Gearglider"] = {
353264,
},
["Vandal's Gearglider"] = {
353265,
},
["The Mad Duke's Tea"] = {
353266,
354016,
354017,
354018,
},
["Moonberry's Trick: Snail"] = {
353333,
},
["Sly"] = {
353450,
},
["Timeless Mechanical Dragonling"] = {
353442,
},
["Abomination's Frenzy"] = {
353447,
364754,
},
["Copperback Etherwyrm"] = {
353451,
},
["Ruby Baubleworm"] = {
353456,
},
["Turquoise Baubleworm"] = {
353457,
},
["Topaz Baubleworm"] = {
353458,
},
["Gurgl"] = {
353460,
},
["Sadistic Glee"] = {
359168,
},
["Forbidden Necromantic Tome"] = {
353492,
356351,
},
["Banshee's Lament"] = {
353511,
},
["Gizmo"] = {
353525,
386356,
},
["Rarity"] = {
353528,
},
["Fodder"] = {
353529,
},
["Invasive Buzzer"] = {
353569,
},
["Amaranthine Stinger"] = {
353570,
},
["Grappling Gauntlet"] = {
353638,
},
["Irongrasp"] = {
353639,
},
["Golden Eye"] = {
353644,
},
["Chompy"] = {
353645,
},
["Eye of Allseeing"] = {
353648,
},
["Eye of Extermination"] = {
353649,
},
["Gilded Darknight"] = {
353656,
},
["Mawsworn Minion"] = {
353658,
},
["Mord'al Eveningstar"] = {
353659,
},
["Rook"] = {
353661,
},
["Korthian Specimen"] = {
353663,
},
["Mosscoated Gromit"] = {
353664,
},
["Domestic Aunian"] = {
353665,
},
["Gnashtooth"] = {
353666,
},
["Reforging"] = {
354232,
},
["Lava Flecks"] = {
353713,
},
["Vault Anima Tracking"] = {
353737,
},
["Final Sentence"] = {
353822,
364748,
},
["Wisps of Memory"] = {
353852,
},
["A Tiny Winter Staff"] = {
353855,
},
["Ardenweald Wilderling"] = {
353856,
},
["Autumnal Wilderling"] = {
353857,
},
["Winter Wilderling"] = {
353858,
},
["Summer Wilderling"] = {
353859,
},
["Spring Wilderling"] = {
353860,
},
["Obsidian Gravewing"] = {
353866,
},
["Sinfall Gravewing"] = {
353872,
},
["Pale Gravewing"] = {
353873,
},
["Elysian Aquilon"] = {
353875,
},
["Forsworn Aquilon"] = {
353877,
},
["Ascendant's Aquilon"] = {
353880,
},
["Rampant Transference"] = {
353882,
364755,
},
["Maldraxxian Corpsefly"] = {
353883,
},
["Regal Corpsefly"] = {
353884,
},
["Battlefield Swarmer"] = {
353885,
},
["Ensemble: Garb of Pure Spirit"] = {
353899,
},
["Ensemble: Garb of the Twilight Grove"] = {
353901,
},
["Ensemble: Garb of Fall's Promise"] = {
353902,
},
["Ensemble: Garb of the Azure Dusk"] = {
353903,
},
["Doomwalker Trophy Stand"] = {
353904,
},
["Ensemble: Marileth's Assistant Vestments"] = {
353907,
},
["Ensemble: Initiate's Necromantle Vestments"] = {
353909,
},
["Ensemble: Frontline Necromancer's Vestments"] = {
353910,
},
["Ensemble: Rogue Necromancer's Vestments"] = {
353912,
},
["Ensemble: Harvester's Court Attire"] = {
353914,
},
["Ensemble: Court Inquisitor's Vestments"] = {
353915,
},
["Ensemble: Sinful Venthyr Attire"] = {
353916,
},
["Ensemble: Sinful Inquisitor's Vestments"] = {
353917,
},
["Ensemble: Renathal's Battlefield Attire"] = {
353918,
},
["Ensemble: Renathal's Field Inquisitor's Vestments"] = {
353920,
},
["Ensemble: Radiant Court Attire"] = {
353921,
},
["Ensemble: Redeemed Inquisitor's Vestments"] = {
353922,
},
["Ensemble: Aspiring Aspirant's Regalia"] = {
353923,
},
["Ensemble: Devoted Aspirant's Regalia"] = {
353924,
},
["Ensemble: Battlefield Messenger's Regalia"] = {
353925,
},
["Ensemble: Forsworn Aspirant's Regalia"] = {
353926,
},
["Create Essential Stuff"] = {
353944,
442459,
},
["Grant Renown"] = {
353960,
},
["Grant Conduits"] = {
353962,
},
["Contract: Death's Advance"] = {
353999,
354000,
},
["A Tiny Vial of Slime"] = {
354019,
},
["Sinful Indulgence"] = {
364816,
},
["Kindred Affinity"] = {
364815,
},
["Celestial Spirits"] = {
364819,
},
["Unbridled Swarm"] = {
364818,
},
["Sinful Surge"] = {
354131,
364933,
},
["Angry Needler Nest"] = {
354171,
},
["Harmonic Echo"] = {
354186,
364853,
},
["A Tiny Sinstone"] = {
354188,
},
["A Tiny Pair of Wings"] = {
354214,
},
["Free Phantasm"] = {
354282,
},
["Death's Fathom"] = {
354294,
364855,
},
["Conjure Twin"] = {
354305,
},
["Sinful Delight"] = {
354333,
364854,
},
["Mawrat Brood"] = {
354336,
},
["Sanctum Gloomcharger"] = {
354351,
},
["Soulbound Gloomcharger"] = {
354352,
},
["Fallen Charger"] = {
354353,
},
["Hand of Nilganihmaht"] = {
354354,
},
["Hand of Salaranga"] = {
354355,
},
["Amber Shardhide"] = {
354356,
},
["Crimson Shardhide"] = {
354357,
},
["Fierce Razorwing"] = {
354359,
},
["Garnet Razorwing"] = {
354360,
},
["Dusklight Razorwing"] = {
354361,
},
["Wandering Arden Doe"] = {
354362,
},
["Vantus Rune: Sanctum of Domination"] = {
354383,
354394,
},
["Ephemeral Wings"] = {
354411,
},
["Toxic Onslaught"] = {
354473,
364928,
},
["Rune of Domination"] = {
354544,
},
["Anima Hoard"] = {
354965,
},
["Memories of Brighter Times"] = {
354583,
},
["Consult the Bones"] = {
354603,
},
["Splintered Elements"] = {
354647,
364736,
},
["Blossom Burst"] = {
354681,
354885,
},
["Pallid Bone Flute"] = {
354692,
354800,
},
["Obedience"] = {
354703,
364927,
},
["Blinky"] = {
354743,
},
["Porous Rock Candy"] = {
354759,
354768,
},
["Twilight Tea"] = {
354764,
},
["Bonemeal Bread"] = {
354766,
},
["Shadowlands Relic Hunter"] = {
354790,
},
["Anima Eye"] = {
354792,
},
["Repaired Riftstone"] = {
354795,
},
["Pallid Oracle Bones"] = {
354797,
},
["Resounding Clarity"] = {
354837,
364925,
},
["Widow Burst"] = {
354873,
354882,
},
["Glory Burst"] = {
354875,
354881,
},
["Marrow Burst"] = {
354877,
354880,
},
["Anima-ted Leash"] = {
354888,
355184,
},
["Spark of Insight"] = {
355023,
},
["Auditory Suppression"] = {
355065,
},
["Fine Razorwing Quill"] = {
355085,
},
["Divine Resonance"] = {
364724,
},
["Duty-Bound Gavel"] = {
364719,
},
["Seasons of Plenty"] = {
364715,
},
["Porous Stone Statue"] = {
355159,
355187,
},
["Shaded Stone Statue"] = {
355175,
355189,
},
["Shrouded Hand Towel"] = {
355183,
},
["Elusive Pet Treat"] = {
355215,
355354,
},
["Endless Duty"] = {
355298,
},
["Relic of the Frozen Wastes"] = {
355301,
},
["Frostlord's Call"] = {
355303,
},
["Spectral Feline"] = {
355304,
},
["Intrusive Foresight"] = {
355305,
},
["Unwind Fate"] = {
368205,
},
["Forbidden Necromancy"] = {
356212,
},
["Titanic Ocular Gland"] = {
355313,
},
["Annhylde's Aegis"] = {
358712,
359152,
},
["A Voice In The Darkness"] = {
355319,
},
["Tormented Insight"] = {
355321,
356334,
},
["Decanter of Endless Howling"] = {
355323,
},
["Tormentor's Rack Fragment"] = {
355324,
},
["Ebonsoul Vise"] = {
355327,
357558,
},
["Reactive Defense Matrix"] = {
355329,
},
["Salvaged Fusion Amplifier"] = {
355333,
},
["Mawsworn Shackles"] = {
355441,
},
["Radiant Embers"] = {
364722,
},
["Forgotten Feather"] = {
355582,
},
["Box of Rattling Chains"] = {
355760,
},
["Agony Gaze"] = {
355886,
364827,
},
["Blazing Slaughter"] = {
355890,
364825,
},
["Personal Ball and Chain"] = {
355953,
},
["Demonic Oath"] = {
355996,
364826,
},
["Find-A-Spy"] = {
356054,
},
["Rift Portal"] = {
356497,
},
["Ring of Duplicity"] = {
356199,
},
["Stygia Scavenger"] = {
356226,
},
["Ancient Korthian Runes"] = {
356229,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Binding from Beyond"] = {
356248,
},
["Guise of the Changeling"] = {
356284,
},
["Dangle Tasty Mawshroom"] = {
356287,
},
["Shard of Annihilation"] = {
356344,
364936,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Senses Synchronized"] = {
356354,
},
["Sword of Severing"] = {
356360,
},
["Decaying Soul Satchel"] = {
356362,
364935,
},
["Fragments of the Elder Antlers"] = {
356375,
364742,
},
["Pallid Command"] = {
364916,
},
["Shadow Word: Manipulation"] = {
364914,
},
["Spheres' Harmony"] = {
364913,
},
["Judge Soul"] = {
356419,
},
["Toss Tentacle"] = {
356439,
},
["Vesper of Harmony"] = {
356451,
},
["Toss Toy"] = {
356487,
},
["Sarge's Tale"] = {
356488,
},
["Toss Glow Stick"] = {
356496,
},
["Rampaging Mauler"] = {
356501,
},
["Vesper of Faith"] = {
356505,
},
["Imposter"] = {
356516,
},
["Shackles of Malediction"] = {
356565,
356566,
},
["Bountiful Brew"] = {
356592,
364860,
},
["Unraveling Energy"] = {
356593,
},
["Alloy-Warping Facetor"] = {
356613,
},
["Pouch of Razor Fragments"] = {
356618,
364740,
},
["Grant Power: Calculated Assault"] = {
356628,
},
["Grant Power: Refractive Shield"] = {
356672,
},
["Zovaal's Dark Carafe"] = {
356688,
},
["Faeline Harmony"] = {
356705,
364861,
},
["Questionable Mawshrooms"] = {
356708,
},
["Adjust Weapon"] = {
356750,
},
["Raging Vesper Vortex"] = {
356789,
364733,
},
["Sinister Teachings"] = {
356818,
364859,
},
["Heart of the Fae"] = {
356877,
364856,
},
["Deliver Relic"] = {
356933,
356934,
356936,
356938,
356939,
356940,
},
["High Pitched Whistle"] = {
357012,
},
["Preparing Offering Kit"] = {
357020,
},
["Warmed Heart"] = {
357044,
},
["Spill the Tea"] = {
357079,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Tome of Monstrous Constructions"] = {
357169,
},
["Satchel of Security"] = {
357287,
},
["Spirit of Ka-Sha"] = {
357293,
},
["Jailer's Deluxe Cell"] = {
357381,
},
["Evolved Mawshrooms"] = {
357433,
},
["Steward's First Feather"] = {
357437,
},
["Maw-Ocular View"] = {
357459,
},
["Ashen Liniment"] = {
357489,
},
["Racer Customizer 19.9.3"] = {
357546,
},
["Render Tribute"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Burden of Divinity"] = {
357773,
359003,
},
["Sleeping Armaments"] = {
357590,
},
["Torturous Might"] = {
357672,
},
["Swagsnout Gromit"] = {
357998,
},
["Bound Blizzard"] = {
358072,
},
["Tome of Small Sins"] = {
358092,
},
["Theotar's Favorite Tea"] = {
358111,
},
["Tapping"] = {
358165,
},
["Add Keystone Affix: Tormented"] = {
358284,
},
["Soultwisted Deathwalker"] = {
358319,
},
["Extract Shard"] = {
358498,
},
["Harsh Tutelage"] = {
358562,
358565,
358567,
358569,
358571,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["Jaithys, the Prison Blade"] = {
358682,
},
["Self-Replication"] = {
358714,
},
["Nightborne Guard's Vigilance"] = {
358927,
},
["Wraithwisp Sinew"] = {
358958,
},
["Ethereal Fletching"] = {
358959,
},
["Val'sharah Hippogryph"] = {
359013,
},
["Firim's Motivator"] = {
359037,
359089,
},
["Legion Timewalking Marker"] = {
359069,
363386,
},
["Heartlight Vombata"] = {
359229,
},
["Curious Crystalsniffer"] = {
359230,
},
["Darkened Vombata"] = {
359231,
},
["Adorned Vombata"] = {
359232,
},
["Anointed Protostag"] = {
359276,
},
["Sundered Zerethsteed"] = {
359277,
},
["Deathrunner"] = {
359278,
},
["Navarro's Backpack"] = {
359307,
},
["Wen Lo, the River's Edge"] = {
359317,
},
["Soaring Spelltome"] = {
359318,
},
["Empty Kettle of Stone Soup"] = {
359333,
},
["Prepare Kettle of Stone Soup"] = {
359336,
},
["Bronzewing Vespoid"] = {
359364,
},
["Buzz"] = {
359366,
},
["Forged Spiteflyer"] = {
359367,
},
["Mawdapted Raptora"] = {
359372,
},
["Raptora Swooper"] = {
359373,
},
["Bronze Helicid"] = {
359376,
},
["Unsuccessful Prototype Fleetpod"] = {
359377,
},
["Scarlet Helicid"] = {
359378,
},
["Shimmering Aurelid"] = {
359379,
},
["Depthstalker"] = {
359380,
},
["Cryptic Aurelid"] = {
359381,
},
["Genesis Crawler"] = {
359401,
},
["Tarachnid Creeper"] = {
359402,
},
["Ineffable Skitterer"] = {
359403,
},
["Wastewarped Deathwalker"] = {
359407,
},
["Divine Kiss of Ohn'ahra"] = {
359408,
},
["Iskaara Trader's Ottuk"] = {
359409,
},
["Goldplate Bufonid"] = {
359413,
},
["Containment Trap"] = {
359426,
359717,
1218997,
},
["Dancing Machine"] = {
359464,
},
["Stygian Binding"] = {
359493,
},
["Decloakifier"] = {
359507,
},
["WoW's 18th Anniversary"] = {
359530,
},
["Carcinized Zerethsteed"] = {
359545,
},
["Precursor Placoderm Bait"] = {
359558,
},
["Summon Archetype of Focus"] = {
359559,
},
["Summon Resonant Echo"] = {
359604,
},
["Summon Omnipotential Core"] = {
359605,
},
["Summon Geordy"] = {
359606,
},
["Liberated Slyvern"] = {
359622,
},
["Contract: The Enlightened"] = {
359731,
},
["[DNT] Kill Credit to Player"] = {
466468,
},
["Summon Archetype of Discovery"] = {
359760,
},
["Contract: Enlightened Brokers"] = {
359786,
},
["Murkastrasza"] = {
359805,
},
["Summon Tunneling Vombata"] = {
359813,
},
["Tangled Dreamweaver"] = {
359843,
},
["Drakks"] = {
359855,
},
["Summon Archetype of Motion"] = {
359863,
},
["Cosmic Healing Potion"] = {
359867,
},
["Vantus Rune: Sepulcher of the First Ones"] = {
359889,
359890,
},
["Summon Archetype of Animation"] = {
359898,
},
["Reveal Truth"] = {
359944,
},
["Squishing Together"] = {
359977,
},
["Magically Regulated Automa Core"] = {
360007,
360072,
},
["Cosmic Protoweave"] = {
360013,
361020,
},
["Infusion: Corpse Purification"] = {
360014,
360046,
},
["Aealic Harmonizing Stone"] = {
360016,
},
["Pure-Air Sail Extensions"] = {
360088,
360367,
360975,
},
["Tormented Banner of the Opportune"] = {
360123,
},
["Erratic Genesis Matrix"] = {
360126,
360370,
361287,
},
["Sparkle Wings"] = {
360184,
},
["Devourer Essence Stone"] = {
360317,
360980,
368212,
},
["Sustaining Armor Polish"] = {
360318,
361118,
},
["Summon Archetype of Serenity"] = {
360389,
},
["Mortis Mover"] = {
360463,
},
["Magical Seeds"] = {
360464,
},
["Spiked Protomesh"] = {
360508,
},
["Accelerating Tendons"] = {
360511,
},
["Evolved Exo-mucus"] = {
360514,
},
["Shadowlands Scouting Map"] = {
360518,
},
["Broken Isles Scouting Map"] = {
360532,
},
["Mark of the Twilight Runestag"] = {
360539,
360541,
},
["Mark of the Gloomstalker Dredbat"] = {
360542,
360543,
},
["Mark of the Shimmering Ardenmoth"] = {
360547,
},
["Draenor Scouting Map"] = {
360578,
},
["Pandaria Scouting Map"] = {
360579,
},
["Cataclysm Scouting Map"] = {
360581,
},
["Northrend Scouting Map"] = {
360582,
},
["Outland Scouting Map"] = {
360583,
},
["Zandalar and Kul Tiras Scouting Map"] = {
360593,
},
["Kalimdor Scouting Map"] = {
360598,
},
["Eastern Kingdoms Scouting Map"] = {
360599,
},
["Apprentice Slimemancer's Boots"] = {
360686,
},
["Summon Archetype of Multiplicity"] = {
360691,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Summon Archetype of Metamorphosis"] = {
360800,
},
["Mark of the Regal Dredbat"] = {
360880,
360881,
},
["Mark of the Duskwing Raven"] = {
360882,
360883,
},
["Mark of the Midnight Runestag"] = {
360885,
360895,
},
["Mark of the Sable Ardenmoth"] = {
360899,
360900,
},
["Use Fae Net"] = {
360936,
},
["Highland Drake"] = {
360954,
},
["Summon Archetype of Predation"] = {
360986,
},
["Encrypted Banner of the Opportune"] = {
361085,
},
["Shrouded Banner of the Opportune"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Summon Archetype of Survival"] = {
361157,
},
["Call Bounding Bufonid"] = {
361171,
},
["Punisher Mine"] = {
367999,
},
["Fishing Portal"] = {
361264,
},
["Perceptialic"] = {
361356,
},
["Rigialic"] = {
361357,
},
["Alacrialic"] = {
361358,
},
["Summon Archetype of Cunning"] = {
361400,
},
["Summon Archetype of Malice"] = {
361572,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Fists of Earthen Fury"] = {
361622,
398378,
398383,
398389,
},
["Kill Credit: E'rnee"] = {
361725,
},
["Infusion of Renown"] = {
361734,
370359,
},
["Disintegration Halo"] = {
367236,
368794,
368943,
369322,
},
["Portal Initiator"] = {
361754,
},
["10 Grateful Offerings"] = {
361886,
},
["1000 Anima"] = {
361952,
},
["Ensemble: Ravencrest's Battleplate"] = {
362169,
},
["Shield Potion"] = {
372010,
},
["pscar test trinket"] = {
362332,
},
["Greatsword of Forlorn Visions"] = {
362616,
},
["World Boss"] = {
1298539,
1298541,
},
["Revenger"] = {
362629,
},
["Summon Archetype of Satisfaction"] = {
362640,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Mystic Sheen"] = {
362867,
},
["Lightless Tormentor"] = {
363086,
},
["Gladiator's Fastidious Resolve"] = {
363117,
},
["Gladiator's Echoing Resolve"] = {
363121,
},
["Colossal Ebonclaw Mawrat"] = {
363136,
},
["Colossal Umbrahide Mawrat"] = {
363178,
},
["Colossal Soulshredder Mawrat"] = {
363297,
},
["Wrangling"] = {
365846,
},
["Dimensional Translators"] = {
363327,
363328,
},
["Raw Speed"] = {
363329,
},
["Autorecreation"] = {
363330,
},
["Dapper Pocopoc"] = {
366698,
},
["Vacuuming"] = {
363374,
},
["Arctic Assault"] = {
363411,
364383,
},
["Living Shadow"] = {
363469,
},
["Gladiator's Resonator"] = {
363481,
},
["Til Dawn"] = {
363494,
},
["Ephemeral Incarnation"] = {
363495,
},
["Architect's Aligner"] = {
363496,
},
["Umbral Infusion"] = {
363497,
},
["Sickle of the Lion"] = {
363498,
},
["Fiery Rush"] = {
363500,
364476,
},
["Gladiator's Eternal Aegis"] = {
363522,
},
["Gladiator's Devouring Malediction"] = {
363532,
},
["The Lion's Roar"] = {
363557,
363572,
},
["Harvest Time"] = {
363560,
364392,
},
["Endless Rune Waltz"] = {
363590,
364399,
},
["Grudge Match"] = {
363591,
364667,
},
["Tornado Trigger"] = {
363592,
364555,
},
["Cypher Attunement"] = {
363655,
},
["Killing Frenzy"] = {
363665,
364492,
},
["Focused Trickery"] = {
363666,
364491,
},
["Mad Bombardier"] = {
363667,
364490,
},
["Stormspirit"] = {
363668,
364473,
},
["Fireheart"] = {
363671,
364472,
},
["Heal the Soul"] = {
363672,
364470,
},
["Dawn Will Come"] = {
363674,
364468,
},
["Glorious Purpose"] = {
363675,
364304,
},
["Arcane Lucidity"] = {
363682,
364539,
},
["Patient Bufonid"] = {
363701,
},
["Prototype Leaper"] = {
363703,
},
["Russet Bufonid"] = {
363706,
},
["Tea of the Grand Upwelling"] = {
363733,
},
["Primordial Potential"] = {
363734,
},
["Deadly Dance"] = {
363736,
364438,
},
["Rapacious Hunger"] = {
363737,
},
["Frenzied Destruction"] = {
363738,
364554,
},
["Dominated Hearthstone"] = {
363799,
},
["Pile On"] = {
363913,
364553,
},
["Immortal Technique"] = {
363949,
364557,
},
["Avatar of Destruction"] = {
363950,
},
["Malicious Imp-Pact"] = {
363951,
},
["Calamitous Crescendo"] = {
363953,
},
["Outburst"] = {
364002,
364639,
},
["Strip Advantage"] = {
364086,
},
["Cosmic Boom"] = {
364087,
},
["Summon Ambystan Darter"] = {
364174,
},
["Summon Fierce Scarabid"] = {
364176,
},
["Summon Violent Poultrid"] = {
364178,
},
["Summon Multichicken"] = {
364181,
},
["Summon Stabilized Geomental"] = {
364182,
},
["Summon Terror Jelly"] = {
364184,
},
["[DNT] Kill Credit: Orb Picked Up"] = {
364186,
},
["Summon Prototickles"] = {
364193,
},
["Summon Leaping Leporid"] = {
364251,
},
["Summon Microlicid"] = {
364252,
},
["Summon Archetype of Vigilance"] = {
364254,
},
["Summon Viperid Menace"] = {
364256,
},
["Summon Archetype of Renewal"] = {
364259,
},
["Ritual of Ruin"] = {
364433,
},
["Architect's Design"] = {
364362,
},
["Renewing Bloom"] = {
364365,
},
["Breath of the Cosmos"] = {
364415,
},
["Heart of the Lion"] = {
364416,
},
["Grandiose Font"] = {
364417,
},
["Fists of Primordium"] = {
364418,
},
["Celestial Pillar"] = {
364423,
},
["Darkened Mind"] = {
364424,
},
["Knowledge"] = {
364427,
},
["From Dusk"] = {
364428,
},
["Ripped From the Portal"] = {
364436,
},
["Deliberate Malice"] = {
364437,
},
["Gnomelia Gearheart"] = {
364451,
},
["Pocopoc Resonance"] = {
364477,
},
["Treasurefinder"] = {
364478,
},
["Zereth Vision"] = {
364480,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Unity"] = {
364642,
364738,
364743,
364758,
364814,
364824,
364852,
364857,
364911,
364922,
364929,
364939,
387431,
},
["Throwing"] = {
364685,
},
["Reveal Anomaly"] = {
364871,
},
["Deciphering"] = {
373854,
380552,
380553,
380554,
380555,
380556,
380558,
380559,
380560,
380561,
380562,
380563,
380564,
380565,
380566,
380567,
380568,
380569,
380570,
380571,
380572,
380573,
380574,
380575,
380576,
380577,
380578,
380579,
380580,
380581,
380582,
380583,
380584,
380585,
380586,
380587,
380588,
380589,
380590,
380591,
380592,
380593,
380594,
380595,
380596,
380597,
380598,
380599,
380600,
380601,
380602,
380603,
380604,
380605,
380606,
380607,
380608,
380609,
380610,
380611,
380612,
380613,
380614,
380615,
380683,
380684,
380686,
380687,
380688,
380689,
380690,
380691,
380692,
380693,
380694,
380695,
380696,
380697,
380698,
380699,
380700,
380701,
380702,
380703,
380704,
380705,
380706,
380707,
380708,
380709,
380710,
380711,
380712,
380713,
380714,
380715,
380716,
380718,
380719,
380720,
380721,
380722,
380723,
380724,
380725,
380726,
380727,
380728,
380729,
380731,
380732,
380733,
380734,
380735,
380736,
380737,
380738,
380739,
380740,
380741,
380742,
380743,
380744,
380745,
380746,
380747,
380748,
380749,
380750,
380752,
380943,
380944,
380945,
380946,
380947,
380948,
380949,
380950,
380951,
380952,
380953,
380954,
380955,
380956,
380957,
380958,
380959,
380960,
380961,
380962,
380963,
380964,
380965,
380966,
380967,
380968,
380969,
380970,
380971,
380972,
380973,
380974,
380975,
380976,
380977,
380978,
380979,
380980,
380981,
380982,
380983,
380984,
380985,
380986,
380987,
380988,
380989,
380990,
380991,
380992,
380993,
380994,
380995,
380996,
380997,
380998,
380999,
381000,
381001,
381002,
381003,
381004,
381005,
381176,
381177,
381178,
381179,
381180,
381181,
381182,
381183,
381184,
381185,
381186,
381187,
381188,
381189,
381190,
381191,
381192,
381193,
381194,
381195,
381196,
381197,
381198,
381199,
381200,
381201,
381202,
381203,
381204,
381205,
381206,
381207,
381208,
381209,
381210,
381211,
381212,
381213,
381214,
381215,
381216,
381217,
381218,
381219,
381220,
381221,
381222,
381223,
381224,
381225,
381226,
381227,
381228,
381229,
381233,
381234,
381235,
394780,
394789,
398365,
398368,
398369,
398371,
398372,
398374,
398375,
399865,
399866,
399867,
399868,
399869,
399870,
399871,
399872,
399873,
399874,
399875,
399876,
399877,
399878,
399879,
399880,
399881,
399882,
399883,
399884,
399885,
399886,
399887,
399888,
399889,
399890,
399891,
399892,
399893,
399894,
399895,
399896,
399897,
399898,
399899,
399900,
399901,
399902,
399903,
399904,
399905,
399906,
399907,
399908,
399909,
399910,
399911,
399912,
399913,
399914,
399915,
399916,
399917,
399918,
399919,
399920,
399921,
399922,
399924,
399925,
399926,
399927,
399928,
399929,
399930,
399931,
399932,
409482,
410722,
410775,
417096,
417097,
417098,
417099,
417100,
417101,
417102,
417103,
417104,
417105,
417106,
417107,
417108,
417110,
417111,
417112,
417113,
417114,
417115,
417116,
417117,
417118,
417119,
417877,
417879,
417880,
417882,
417883,
418518,
419941,
420460,
420708,
421623,
421628,
425647,
425815,
425817,
425835,
425844,
425845,
425862,
425863,
425865,
425866,
425868,
425869,
425870,
426085,
426087,
429005,
429027,
430348,
430506,
431005,
434849,
437075,
451741,
},
["Crystallized"] = {
364999,
},
["Chef Pocopoc"] = {
366694,
},
["Admiral Pocopoc"] = {
366699,
},
["Summon E'rnee"] = {
366069,
},
["Ephemera Harmonizing Stone"] = {
365457,
},
["Osmosialic"] = {
365522,
},
["Flexialic"] = {
365524,
},
["Focialic"] = {
365527,
},
["Velocialic"] = {
365528,
},
["Obscurialic"] = {
365539,
},
["Potentialic"] = {
365540,
},
["Constialic"] = {
365541,
},
["Healialic"] = {
365542,
},
["Toxicialic"] = {
365543,
},
["Deflectialic"] = {
365544,
},
["Absorptialic"] = {
365545,
},
["Reflectialic"] = {
365546,
},
["Extractialic"] = {
365547,
},
["Fortialic"] = {
365548,
},
["Robustialic"] = {
365549,
},
["Relialic"] = {
365550,
},
["Efficialic"] = {
365551,
},
["Cosmic Gladiator's Soul Eater"] = {
365559,
},
["Set Keystone Level: 31"] = {
365654,
},
["Set Keystone Level: 32"] = {
365656,
},
["Set Keystone Level: 33"] = {
365658,
},
["Set Keystone Level: 34"] = {
365659,
},
["Set Keystone Level: 35"] = {
365660,
},
["Add Keystone Affix: Infernal"] = {
365664,
},
["Primal Molten Warglaive"] = {
365729,
},
["Primal Molten Shortblade"] = {
365730,
},
["Primal Molten Spellblade"] = {
365731,
},
["Primal Molten Greataxe"] = {
365734,
},
["Pirate Pocopoc"] = {
366696,
},
["Tame Prime: Orixal"] = {
365881,
},
["Tame Prime: Hadeon the Stonebreaker"] = {
365941,
},
["Tame Prime: Garudeon"] = {
365956,
},
["Sepulcher's Savior"] = {
366057,
366061,
},
["Wicked Pocopoc"] = {
366700,
},
["Peaceful Pocopoc"] = {
366695,
},
["Purify (Cast)"] = {
366386,
},
["Pocopoc's Bronze and Gold Body"] = {
366270,
},
["Pocopoc's Beryllium and Silver Body"] = {
366280,
},
["Pocopoc's Cobalt and Copper Body"] = {
366281,
},
["Pocopoc's Ruby and Platinum Body"] = {
366282,
},
["Pocopoc's Gold and Ruby Components"] = {
366283,
},
["Cataloger's Camera"] = {
372822,
406237,
1221728,
},
["Pocopoc's Silver and Beryllium Components"] = {
366291,
},
["Pocopoc's Copper and Cobalt Components"] = {
366292,
},
["Pocopoc's Diamond Vambraces"] = {
366293,
},
["Pocopoc's Face Decoration"] = {
366298,
},
["Pocopoc's Shielded Core"] = {
366299,
},
["Pocopoc's Upgraded Core"] = {
366300,
},
["Pocopoc's Platinum and Emerald Components"] = {
366301,
},
["Random Sayaad"] = {
366330,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Genesis Lathe"] = {
366436,
},
["Add Keystone Affix: Shrouded"] = {
366563,
},
["Ensemble: Fel-Automaton Exoplate"] = {
366626,
},
["Magenta Cloud Serpent"] = {
366647,
},
["Pre-Fabricated Assistant"] = {
366656,
},
["Adventurous Pocopoc"] = {
366697,
},
["Pocobold"] = {
366718,
},
["Ensemble: Vestment of the Honored Valarjar"] = {
366715,
},
["Pepepec"] = {
366735,
},
["Arsenal: Dark Iron Armaments"] = {
366756,
},
["Arsenal: Blades of Elune"] = {
366786,
},
["Ensemble: Twisted Arcanum Regalia"] = {
366787,
},
["Ensemble: Vagabond's Midnight Threads"] = {
366788,
},
["Crusty Crawler"] = {
366789,
},
["Quawks"] = {
366790,
},
["Jigglesworth Sr."] = {
366791,
},
["Keg of the Heavens"] = {
366792,
},
["Lil' Maka'jin"] = {
366833,
},
["Pippin"] = {
366841,
},
["Drazka'zet the Wrathful"] = {
366842,
},
["Sphere of Enlightened Cogitation"] = {
366861,
},
["Lovely Regal Pocopoc"] = {
366883,
},
["Incense of Infinity"] = {
366882,
},
["Enlightened Hearthstone"] = {
366945,
},
["Ash'adar, Harbinger of Dawn"] = {
366962,
},
["Broker Translocation Matrix"] = {
367013,
},
["Xy'rath's Booby-Trapped Cache"] = {
367021,
},
["Xy'rath's Spare Outfit"] = {
367036,
},
["Red Velvet Delicacy"] = {
367052,
},
["Create Awakened Earth"] = {
367152,
},
["Perception!"] = {
367155,
},
["Resourceful!"] = {
367158,
},
["Create Awakened Fire"] = {
367161,
},
["Using Device"] = {
367162,
},
["Create Awakened Order"] = {
367163,
},
["Create Awakened Air"] = {
367165,
},
["Create Awakened Frost"] = {
367166,
},
["Create Awakened Decay"] = {
367167,
},
["Helpful Workshop Bot"] = {
367189,
},
["Xy'rath's Signature Saber"] = {
367191,
},
["Jiro Musical Circle"] = {
367202,
},
["The First Sigil"] = {
367241,
},
["Elegy of the Eternals"] = {
367246,
},
["Offering to the First Ones"] = {
367293,
},
["Architect's Ingenuity"] = {
367307,
368203,
},
["Prismatic Brilliance"] = {
367325,
},
["Pocket Protoforge"] = {
367333,
},
["Brood of the Endless Feast"] = {
367336,
},
["Ensemble: Wanderer's Midnight Trappings"] = {
367350,
},
["Pocopoc"] = {
367376,
},
["Glyph of the Spectral Lupine"] = {
367389,
},
["Spectral Lupine"] = {
367388,
},
["Glyph of the Spectral Vulpine"] = {
367393,
},
["Spectral Vulpine"] = {
367392,
},
["Eternal Augmentation"] = {
367405,
},
["Conduits for Free"] = {
367421,
},
["Lucky Flip"] = {
367464,
},
["Protector's Diffusion Implement"] = {
367470,
},
["Create Awakened Ire"] = {
367567,
},
["Protopological Transformation"] = {
367568,
},
["Ensemble: Darkmoon Harlequin's Bells"] = {
367579,
},
["Ensemble: Vagabond's Violet Threads"] = {
367582,
},
["Ensemble: Wanderer's Violet Trappings"] = {
367583,
},
["Primal Molten Longsword"] = {
367585,
},
["Primal Molten Mace"] = {
367586,
},
["Obsidian Seared Hexsword"] = {
367587,
},
["Obsidian Seared Halberd"] = {
367588,
},
["Obsidian Seared Facesmasher"] = {
367589,
},
["Obsidian Seared Claymore"] = {
367590,
},
["Obsidian Seared Crusher"] = {
367591,
},
["Obsidian Seared Invoker"] = {
367592,
},
["Obsidian Seared Slicer"] = {
367593,
},
["Obsidian Seared Runeaxe"] = {
367594,
},
["Primal Molten Vambraces"] = {
367601,
},
["Primal Molten Greatbelt"] = {
367602,
},
["Primal Molten Pauldrons"] = {
367603,
},
["Primal Molten Legplates"] = {
367604,
},
["Primal Molten Helm"] = {
367605,
},
["Primal Molten Gauntlets"] = {
367606,
},
["Primal Molten Sabatons"] = {
367607,
},
["Primal Molten Breastplate"] = {
367608,
},
["Allied Wristguard of Companionship"] = {
367614,
},
["Allied Chestplate of Generosity"] = {
367615,
},
["Infurious Warboots of Impunity"] = {
367616,
},
["Infurious Helm of Vengeance"] = {
367617,
},
["Unstable Frostfire Belt"] = {
367618,
},
["Frostfire Legguards of Preparation"] = {
367619,
},
["Coral-Stalker Waveray"] = {
367620,
},
["Primal Molten Defender"] = {
367622,
},
["Shield of the Hearth"] = {
367623,
372031,
},
["Ensemble: Trapper's Munitions"] = {
367627,
},
["Ensemble: Chains of the Honored Valarjar"] = {
367633,
},
["Ensemble: Wanderer's Azure Trappings"] = {
367637,
},
["Ensemble: Vagabond's Azure Threads"] = {
367638,
},
["Heartbond Lupine"] = {
367673,
},
["Nether-Gorged Greatwyrm"] = {
367676,
},
["Vombata's Headbutt"] = {
367682,
},
["Ichabod"] = {
367696,
},
["Set Keystone Map: Tazavesh: So'leah's Gambit"] = {
367697,
},
["Set Keystone Map: Tazavesh: Streets of Wonder"] = {
367698,
},
["Lil' Ursoc"] = {
367702,
},
["Obsidian Seared Alloy"] = {
367713,
},
["Infurious Alloy"] = {
367714,
},
["Lupine's Slash"] = {
367722,
},
["Egbob"] = {
367732,
},
["Raptora's Wisdom"] = {
367733,
},
["Buzzworth"] = {
367748,
},
["Garrlok"] = {
367768,
},
["Crushhoof"] = {
367778,
},
["Watcher of the Huntress"] = {
367800,
},
["Pulsating Riftshard"] = {
367802,
368775,
},
["Cache of Acquired Treasures"] = {
367804,
367805,
},
["Earthbreaker's Impact"] = {
367808,
},
["Savage Green Battle Turtle"] = {
367826,
},
["Reclaimer's Intensity Core"] = {
367835,
368894,
},
["Armored Siege Kodo"] = {
367875,
},
["Intrusive Thoughtcage"] = {
367885,
},
["Out of Xy'ght"] = {
367891,
},
["Font of Ephemeral Power"] = {
367894,
},
["Vessel of Profound Possibilities"] = {
367898,
},
["Resonant Rage"] = {
367937,
},
["Resonant Gossamer"] = {
367938,
},
["Resonant Carapace"] = {
367939,
},
["Resonant Mucus"] = {
367940,
},
["Resonant Regrowth"] = {
367941,
},
["Grim Eclipse"] = {
367924,
},
["Scars of Fraternal Strife"] = {
367929,
367930,
},
["Chains of Domination"] = {
367931,
},
["Lion's Hope"] = {
367950,
},
["Remnant's Despair"] = {
367951,
},
["Singularity Supreme"] = {
367952,
},
["Twisted Judgment"] = {
367953,
369238,
},
["Ensemble: Battlewraps of the Honored Valarjar"] = {
367967,
},
["Prodigious Sands"] = {
367973,
},
["Override Security"] = {
367983,
},
["Bouncing Bufonid"] = {
368029,
},
["Provis Wax"] = {
368038,
},
["Automa Integration"] = {
368050,
},
["Firim's Specimen Container"] = {
368121,
},
["Colossal Plaguespew Mawrat"] = {
368105,
},
["Armored Golden Pterrordax"] = {
368126,
},
["Colossal Wraithbound Mawrat"] = {
368128,
},
["Zereth Overseer"] = {
368158,
},
["Ensemble: Barkbinds of the Archdruid's Nightmare"] = {
368236,
},
["Ensemble: Slumbering Caldera Regalia"] = {
368248,
},
["Ensemble: Bones of the Bloodhunter"] = {
368249,
},
["Ensemble: Swashbuckling Buccaneer's Slops"] = {
368250,
},
["Ensemble: Wanderer's Crimson Trappings"] = {
368270,
},
["Ensemble: Vagabond's Crimson Threads"] = {
368272,
},
["Bushel of Mysterious Fruit"] = {
368278,
},
["Ensemble: Battleplate of the Honored Valarjar"] = {
368301,
},
["Ensemble: Wanderer's Snowy Trappings"] = {
368305,
},
["Ensemble: Vagabond's Snowy Threads"] = {
368306,
},
["Ensemble: Dashing Buccaneer's Slops"] = {
368307,
},
["Arsenal: Ruby Felfire Armaments"] = {
368312,
},
["Buttercup"] = {
368314,
},
["Infested Automa Core"] = {
368316,
},
["Add Keystone Affix: Encrypted"] = {
368328,
},
["Teachings of the Elders"] = {
368389,
},
["Decanter of Untapped Potential"] = {
368491,
},
["Sepulcher Shoulder Module"] = {
368663,
},
["Sepulcher Chest Module"] = {
368664,
},
["Sepulcher Helm Module"] = {
368665,
},
["Sepulcher Leg Module"] = {
368666,
},
["Sepulcher Hand Module"] = {
368667,
},
["Im-PECK-able Screechflight Disguise"] = {
368743,
},
["Hearth to Brill"] = {
368788,
},
["Winding Slitherdrake"] = {
368893,
},
["Renewed Proto-Drake"] = {
368896,
},
["Windborne Velocidrake"] = {
368899,
},
["Cliffside Wylderdrake"] = {
368901,
},
["Infusion Diffusion"] = {
369106,
},
["Create Treasure Map"] = {
369177,
375917,
375923,
375927,
},
["Essence of Awakening"] = {
369277,
},
["Call Obsidian Shadewing"] = {
369293,
},
["Winds of Ohn'ahra"] = {
381996,
},
["Earthen Ward"] = {
375270,
},
["Treasure Map: Ohn'ahran Plains"] = {
369403,
378946,
},
["Jade, Bright Foreseer"] = {
369451,
},
["Amalgam of Rage"] = {
369476,
},
["Cerulean Marsh Hopper"] = {
369480,
},
["Grimhowl"] = {
369666,
},
["Experience Potion"] = {
369707,
},
["Jeweled Onyx Whelpling"] = {
369723,
374514,
},
["Versatile Longnet"] = {
369814,
},
["Ornithological Medicine"] = {
369991,
},
["Reset Race"] = {
370007,
},
["Treasure Hunting"] = {
370090,
370304,
},
["Combine Parts"] = {
370098,
},
["Pluck Feathers"] = {
370150,
},
["[Daon Test]Ultimate Battle-Training"] = {
370183,
},
["Throwing Parachute"] = {
374817,
},
["[Daon Test]Beast Battle-Training Stone"] = {
370240,
},
["[Daon Test]Immaculate Elemental Battle-Stone"] = {
370241,
},
["Fire Panning"] = {
370274,
},
["Eternal Gladiator's Soul Eater"] = {
370346,
},
["Tribute to the Enlightened"] = {
370356,
},
["Tools"] = {
370384,
},
["Companionship"] = {
370433,
},
["Phial of the Eye in the Storm"] = {
370438,
371354,
},
["Phial of Still Air"] = {
370453,
371204,
},
["Phial of Icy Preservation"] = {
370456,
370653,
370661,
370662,
},
["Iced Phial of Corrupting Rage"] = {
370457,
374000,
},
["Phial of Charged Isolation"] = {
370460,
371386,
},
["Phial of Glacial Fury"] = {
370462,
373257,
},
["Phial of Static Empowerment"] = {
370463,
370652,
},
["Phial of Tepid Versatility"] = {
370465,
371172,
},
["Aerated Phial of Deftness"] = {
370472,
371458,
393712,
393713,
},
["Steaming Phial of Finesse"] = {
370473,
371457,
393719,
393721,
},
["Charged Phial of Alacrity"] = {
370476,
371186,
},
["Potion of Frozen Fatality"] = {
370478,
371646,
371651,
371653,
},
["Crystalline Phial of Perception"] = {
370483,
371454,
393715,
393716,
},
["Phial of Elemental Chaos"] = {
370504,
371339,
},
["Refreshing Healing Potion"] = {
370511,
370539,
},
["Bottled Putrescence"] = {
370521,
372046,
},
["Potion of Frozen Focus"] = {
370524,
371033,
},
["Potion of Chilled Clarity"] = {
370525,
371149,
371151,
371152,
},
["Potion of Withering Vitality"] = {
370528,
371039,
},
["Residual Neural Channeling Agent"] = {
370533,
371622,
},
["Delicate Suspension of Spores"] = {
370536,
371055,
},
["Elemental Potion of Ultimate Power"] = {
370543,
371028,
},
["Aerated Mana Potion"] = {
370547,
370607,
},
["Elemental Potion of Power"] = {
370551,
371024,
},
["Potion of the Hushed Zephyr"] = {
370556,
371125,
371133,
371134,
},
["Potion of Gusts"] = {
370558,
371164,
371166,
371167,
},
["Potion of Shocking Disclosure"] = {
370561,
},
["Earpieces of Tranquil Focus"] = {
370568,
},
["Throw Pie"] = {
370616,
370937,
},
["Elusive Emerald Hawkstrider"] = {
370620,
},
["Potion Cauldron of Power"] = {
370668,
371515,
371519,
371521,
},
["Potion Cauldron of Ultimate Power"] = {
370672,
},
["Cauldron of the Pooka"] = {
370673,
},
["Sustaining Alchemist Stone"] = {
370676,
375844,
},
["Alacritous Alchemist Stone"] = {
370677,
375626,
},
["Ensemble: Blood Knight's Dedication"] = {
370686,
},
["Expedition Metal Detector"] = {
370687,
},
["Transmute: Awakened Fire"] = {
370707,
},
["Transmute: Awakened Frost"] = {
370708,
},
["Transmute: Awakened Earth"] = {
370710,
},
["Transmute: Awakened Air"] = {
370711,
},
["Transmute: Decay to Elements"] = {
370714,
},
["Transmute: Order to Elements"] = {
370715,
},
["Primal Convergent"] = {
370717,
},
["Omnium Draconis"] = {
370722,
},
["Sagacious Incense"] = {
370723,
371233,
371282,
371283,
},
["Somniferous Incense"] = {
370724,
371239,
371299,
371301,
},
["Exultant Incense"] = {
370725,
371467,
371493,
371494,
371497,
371500,
},
["Fervid Incense"] = {
370728,
},
["Stable Fluidic Draconium"] = {
370729,
},
["Brood Salt"] = {
370730,
},
["Writhefire Oil"] = {
370731,
},
["Agitating Potion Augmentation"] = {
370732,
},
["Reactive Phial Embellishment"] = {
370733,
},
["Illustrious Insight"] = {
370735,
},
["Potion Absorption Inhibitor"] = {
370738,
371700,
},
["Basic Potion Experimentation"] = {
370743,
},
["Advanced Potion Experimentation"] = {
370745,
},
["Basic Phial Experimentation"] = {
370746,
},
["Advanced Phial Experimentation"] = {
370747,
},
["Tuskarr Shoreglider"] = {
370770,
},
["Unstable Frostfire"] = {
370788,
},
["Shocking Disclosure"] = {
370816,
},
["Ensemble: Dark Ranger's Attire"] = {
370822,
},
["Toxin Antidote"] = {
371045,
407187,
},
["Motion Sick Peon's Magical Elixir"] = {
371050,
},
["Im-PECK-able Screechflight Disguise v2"] = {
371103,
},
["Flag Tracking"] = {
1298345,
1320592,
},
["Subterranean Magmammoth"] = {
371176,
},
["Melt Down Draconium"] = {
371224,
},
["Melt Down Serevite"] = {
371225,
},
["Bottle of Briny Seawater"] = {
371279,
371323,
},
["Chirpsnide Auto-Excre-Collect Tank"] = {
371300,
},
["Attach Line"] = {
371303,
},
["Armor Spikes"] = {
371349,
372528,
396581,
},
["Khaz'gorite Sickle"] = {
371365,
},
["Khaz'gorite Pickaxe"] = {
371366,
},
["Khaz'gorite Skinning Knife"] = {
371367,
},
["Khaz'gorite Needle Set"] = {
371368,
},
["Khaz'gorite Leatherworker's Knife"] = {
371369,
},
["Khaz'gorite Leatherworker's Toolset"] = {
371371,
},
["Black Dragon Touched Hammer"] = {
371372,
},
["Khaz'gorite Blacksmith's Toolbox"] = {
371374,
},
["Serevite Skeleton Key"] = {
371394,
371811,
},
["Serevite Repair Hammer"] = {
371768,
},
["Alvin the Anvil"] = {
371403,
378738,
},
["Khaz'gorite Blacksmith's Hammer"] = {
371412,
},
["Professor Chirpsnide's Im-PECK-able Harpy Disguise"] = {
371470,
},
["Decrypting Ancient Cyphers"] = {
371525,
371574,
},
["Shaggy"] = {
371534,
},
["Prepare Potion Cauldron of Ultimate Power"] = {
406963,
406964,
406965,
},
["Suspiciously Fuzzy Drink"] = {
371541,
371546,
371547,
},
["[DNT] Summon Brena's Totem"] = {
371593,
},
["Wakyn"] = {
371594,
},
["Hammer and Nail"] = {
371603,
},
["Summon Violet Violence"] = {
371621,
},
["Summon Secretive Frogduck"] = {
371636,
},
["R.A.D."] = {
371637,
},
["Primal Enhanced Tool"] = {
371641,
371680,
371681,
},
["Primal Whetstone"] = {
371650,
},
["Summon Crystalline Mini-Monster"] = {
371655,
},
["Private Conversation [DNT]"] = {
411154,
},
["Primal Weightstone"] = {
371674,
},
["Summon Mister Muskoxeles"] = {
371675,
},
["Primal Weighted Weapon"] = {
371676,
371677,
371678,
},
["Primal Razorstone"] = {
371682,
},
["Ley Scepter"] = {
371689,
},
["Searching Through Bag"] = {
371831,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Prepare Cauldron of the Pooka"] = {
371723,
371724,
371725,
},
["Infurious Vengeance"] = {
371886,
},
["Summon Yipper"] = {
371925,
},
["Time-Lost Slyvern"] = {
371930,
},
["R.A.D.D.E.R."] = {
372084,
},
["Renewed Proto-Drake: Red Scales"] = {
372091,
},
["Star Flinger"] = {
372092,
},
["Alchemical Flavor Pocket"] = {
372120,
},
["Throw Fishing Net"] = {
393734,
},
["Star Slam 2"] = {
372282,
},
["Tournament Banner"] = {
372403,
},
["Rapid Retreat"] = {
372409,
},
["Temporal Destabilizing Beam"] = {
372959,
373029,
},
["Ruby Spear"] = {
372533,
},
["Element-Infused Rocket Helmet"] = {
372573,
382371,
},
["Azure Frillfish"] = {
372585,
},
["Charge Lure"] = {
372666,
390568,
},
["Summon Jean's Lucky Fish"] = {
372750,
},
["Use Depleted Azure Crystal"] = {
372762,
},
["Equipped Item Totem Tracker"] = {
372848,
},
["Empowering Azure Defender"] = {
373031,
},
["R.A.D.D.E.R.E.R"] = {
373061,
},
["Rope Lash"] = {
373112,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Absorb Elements"] = {
373160,
},
["Stored Wisdom Device"] = {
373230,
},
["Holy Dragon Punch"] = {
373235,
397648,
397650,
397652,
},
["Icebind"] = {
373239,
397258,
397261,
397262,
},
["Fated Potential"] = {
373264,
},
["Fated Destiny"] = {
373266,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Malfunctioning Stealthman 54"] = {
373351,
},
["Concentrated Essence of Water"] = {
373463,
},
["Fusing Flame Fragments"] = {
373564,
},
["Drain Temporal Mote"] = {
373569,
},
["Borrowed Breath"] = {
373629,
},
["Loyal Magmammoth"] = {
373859,
},
["Tyr's Blessing"] = {
394716,
},
["Tamed Skitterfly"] = {
374032,
},
["Azure Skitterfly"] = {
374034,
},
["Verdant Skitterfly"] = {
374048,
},
["Bestowed Sandskimmer"] = {
374071,
},
["Ancient Salamanther"] = {
374090,
},
["Coralscale Salamanther"] = {
374097,
},
["Stormhide Salamanther"] = {
374098,
},
["Seething Slug"] = {
374138,
},
["Shellack"] = {
374155,
},
["Gooey Snailemental"] = {
374157,
},
["Scrappy Worldsnail"] = {
374162,
},
["Bestowed Trawling Mammoth"] = {
374172,
},
["Mossy Mammoth"] = {
374194,
},
["Plainswalker Bearer"] = {
374196,
},
["Rejuvenating Draught"] = {
374203,
375881,
},
["Explorer's Stonehide Packbeast"] = {
374204,
},
["Chill of the Depths"] = {
374233,
},
["Tyr's Purification"] = {
374243,
},
["Lizi, Thunderspine Tramper"] = {
374247,
},
["Restless Hornstrider"] = {
374263,
},
["Raging Magmammoth"] = {
374275,
},
["Renewed Magmammoth"] = {
374278,
},
["Crafty Queen's Ruby"] = {
374437,
},
["Zen Mystic Sapphire"] = {
374438,
},
["Energized Vibrant Emerald"] = {
374439,
},
["Sensei's Sundered Onyx"] = {
374440,
},
["Solid Eternity Amber"] = {
374441,
},
["Crafty Alexstraszite"] = {
374442,
},
["Sensei's Alexstraszite"] = {
374443,
},
["Radiant Alexstraszite"] = {
374444,
},
["Deadly Alexstraszite"] = {
374445,
},
["Radiant Malygite"] = {
374446,
},
["Energized Malygite"] = {
374447,
},
["Zen Malygite"] = {
374448,
},
["Stormy Malygite"] = {
374449,
},
["Crafty Ysemerald"] = {
374450,
},
["Keen Ysemerald"] = {
374453,
},
["Energized Ysemerald"] = {
374454,
},
["Quick Ysemerald"] = {
374455,
},
["Sensei's Neltharite"] = {
374456,
},
["Keen Neltharite"] = {
374457,
},
["Zen Neltharite"] = {
374458,
},
["Fractured Neltharite"] = {
374459,
},
["Jagged Nozdorite"] = {
374460,
},
["Forceful Nozdorite"] = {
374461,
},
["Puissant Nozdorite"] = {
374462,
},
["Steady Nozdorite"] = {
374463,
},
["Inscribed Illimited Diamond"] = {
374465,
},
["Fierce Illimited Diamond"] = {
374467,
},
["Skillful Illimited Diamond"] = {
374468,
},
["Test the Orb of Primal Stone"] = {
374469,
},
["Resplendent Illimited Diamond"] = {
374470,
},
["Tiered Medallion Setting"] = {
374472,
},
["Shimmering Clasp"] = {
374475,
},
["Draconic Vial"] = {
374477,
},
["Frameless Lens"] = {
374478,
},
["Glossy Stone"] = {
374480,
},
["Blotting Sand"] = {
374483,
},
["Idol of the Life-Binder"] = {
374486,
376642,
},
["Idol of the Spell-Weaver"] = {
374488,
376640,
},
["Idol of the Dreamer"] = {
374490,
376638,
},
["Idol of the Earth-Warder"] = {
374493,
376636,
},
["Pendant of Impending Perils"] = {
374494,
},
["Crimson Combatant's Jeweled Amulet"] = {
374495,
},
["Crimson Combatant's Jeweled Signet"] = {
374496,
},
["Signet of Titanic Insight"] = {
374497,
},
["Ring-Bound Hourglass"] = {
374498,
376300,
},
["Elemental Lariat"] = {
374499,
375323,
},
["Choker of Shielding"] = {
374501,
375218,
},
["Narcissist's Sculpture"] = {
374502,
376585,
},
["Revitalizing Red Carving"] = {
374506,
376020,
},
["Statue of Tyr's Herald"] = {
374508,
376955,
},
["Djaradin's \"Pinata\""] = {
374509,
376953,
377084,
377085,
},
["Jeweled Ruby Whelpling"] = {
374510,
375711,
},
["Jeweled Emerald Whelpling"] = {
374511,
375712,
},
["Jeweled Sapphire Whelpling"] = {
374512,
375709,
},
["Jeweled Amber Whelpling"] = {
374516,
375710,
},
["Projection Prism"] = {
374518,
374957,
},
["Jeweled Offering"] = {
374522,
},
["Convergent Prism"] = {
374525,
376088,
},
["Bold-Print Bifocals"] = {
374530,
},
["Left-Handed Magnifying Glass"] = {
374531,
},
["Sundered Onyx Loupe"] = {
374532,
},
["Chromatic Focus"] = {
374537,
},
["Fine-Print Trifocals"] = {
374538,
},
["Magnificent Margin Magnifier"] = {
374540,
},
["Alexstraszite Loupes"] = {
374542,
},
["Dreamer's Vision"] = {
374547,
},
["Keeper's Glory"] = {
374548,
},
["Earthwarden's Prize"] = {
374549,
},
["Timewatcher's Patience"] = {
374550,
},
["Jeweled Dragon's Heart"] = {
374551,
},
["Elemental Harmony"] = {
374553,
},
["Chestnut"] = {
374600,
},
["Smoke Diffuser"] = {
374604,
},
["Create Tablet Rubbing"] = {
374629,
},
["Time-Lost Treeflitter"] = {
374710,
},
["Pistachio"] = {
374734,
},
["Tide Spirit"] = {
374751,
},
["Dust Spirit"] = {
374755,
},
["Blaze Spirit"] = {
374840,
},
["Gale Spirit"] = {
374883,
},
["Cubbly"] = {
374887,
},
["Whiskuk"] = {
374889,
},
["Most Prized Possession"] = {
374893,
},
["Luvvy"] = {
374895,
},
["Enamored"] = {
374906,
},
["Set Keystone Map: Iron Docks"] = {
374925,
},
["Set Keystone Map: Grimrail Depot"] = {
374926,
},
["Forgestorm"] = {
381698,
},
["Mister Toots"] = {
374998,
},
["Ghostflame"] = {
375035,
},
["Troubled Tome"] = {
375036,
},
["Pinkie"] = {
375043,
},
["Bunbo"] = {
375045,
},
["Scruffles"] = {
375047,
},
["\"Rhinestone\" Sunglasses"] = {
375063,
},
["Phoenix Wishwing"] = {
375084,
},
["Ashenwing"] = {
375085,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
},
["Crimson Combatant's Resilient Mask"] = {
375126,
},
["Crimson Combatant's Resilient Chestpiece"] = {
375127,
},
["Crimson Combatant's Resilient Trousers"] = {
375128,
},
["Crimson Combatant's Resilient Shoulderpads"] = {
375129,
},
["Crimson Combatant's Resilient Gloves"] = {
375130,
},
["Crimson Combatant's Resilient Boots"] = {
375131,
},
["Crimson Combatant's Resilient Wristwraps"] = {
375132,
},
["Crimson Combatant's Resilient Belt"] = {
375133,
},
["Crimson Combatant's Adamant Cowl"] = {
375134,
},
["Crimson Combatant's Adamant Chainmail"] = {
375135,
},
["Crimson Combatant's Adamant Leggings"] = {
375136,
},
["Crimson Combatant's Adamant Epaulets"] = {
375137,
},
["Crimson Combatant's Adamant Gauntlets"] = {
375138,
},
["Crimson Combatant's Adamant Treads"] = {
375139,
},
["Crimson Combatant's Adamant Cuffs"] = {
375140,
},
["Crimson Combatant's Adamant Girdle"] = {
375141,
},
["Slimy Expulsion Boots"] = {
375142,
},
["Toxic Thorn Footwraps"] = {
375143,
},
["Allied Heartwarming Fur Coat"] = {
375144,
},
["Old Spirit's Wristwraps"] = {
375145,
},
["Snowball Makers"] = {
375146,
},
["String of Spiritual Knick-Knacks"] = {
375147,
},
["Infurious Spirit's Hood"] = {
375148,
},
["Infurious Footwraps of Indemnity"] = {
375149,
},
["Venom-Steeped Stompers"] = {
375150,
},
["Acidic Hailstone Treads"] = {
375151,
},
["Wind Spirit's Lasso"] = {
375152,
},
["Ancestor's Dew Drippers"] = {
375153,
},
["Scale Rein Grips"] = {
375154,
},
["Infurious Boots of Reprieve"] = {
375155,
},
["Infurious Chainhelm Protector"] = {
375156,
},
["Allied Legguards of Sansok Khan"] = {
375157,
},
["Fang Adornments"] = {
377708,
},
["Frosted Armor Kit"] = {
375161,
},
["Fierce Armor Kit"] = {
375162,
},
["Gnoll Tent"] = {
375171,
},
["Tuskarr Beanbag"] = {
375172,
376751,
},
["Infurious Hide"] = {
375176,
},
["Infurious Scales"] = {
375180,
},
["Lavish Floral Pack"] = {
375189,
},
["Reinforced Pack"] = {
375190,
},
["Expert Skinner's Cap"] = {
375191,
},
["Resplendent Cover"] = {
375192,
},
["Shockproof Gloves"] = {
375193,
},
["Masterwork Smock"] = {
375194,
},
["Flameproof Apron"] = {
375195,
},
["Expert Alchemist's Hat"] = {
375196,
},
["Flaring Cowl"] = {
381424,
},
["Petal"] = {
375223,
},
["Time-Lost Salamanther"] = {
375235,
},
["Pink Salamanther"] = {
375242,
},
["Pilot"] = {
375266,
},
["Engraved Edge"] = {
375293,
},
["Water Flask"] = {
375295,
},
["Blacktalon Wingpack"] = {
375298,
},
["Mallard Duckling"] = {
375312,
},
["Quack-E"] = {
375321,
382332,
},
["Viridescent Duck"] = {
375344,
},
["Time-Lost Duck"] = {
375355,
},
["Timewalker's Hearthstone"] = {
375357,
},
["Groundshaker"] = {
375366,
},
["Marvelous Mood Ring"] = {
375369,
},
["Hoofhelper"] = {
375378,
},
["Med Kit"] = {
375381,
},
["Blackfeather Nester"] = {
375413,
},
["Brightfeather"] = {
375448,
},
["Backswimmer Timbertooth"] = {
375473,
},
["Somnius"] = {
414994,
},
["Enchanted Winds"] = {
375497,
},
["Buckie"] = {
375499,
},
["Emmah"] = {
375511,
},
["Patos"] = {
375536,
},
["Berylmane"] = {
375553,
},
["Time-Lost Vorquin Foal"] = {
375567,
},
["Throw Rake"] = {
375570,
},
["Pallibrius"] = {
414979,
},
["Seething Blue Magic"] = {
375607,
},
["Kobaldt"] = {
375642,
},
["Spyragos"] = {
375707,
},
["Primal Stormling"] = {
375713,
},
["Scalebelly Mackerel Lure"] = {
375779,
},
["Thousandbite Piranha Lure"] = {
375781,
},
["Temporal Dragonhead Lure"] = {
375784,
},
["Cerulean Spinefish Lure"] = {
375785,
},
["Crystalline Lapis"] = {
375845,
},
["Keshki's Bug Jar"] = {
375855,
},
["Treasure Map: The Waking Shores"] = {
375918,
},
["Treasure Map: Thaldraszus"] = {
375920,
},
["Treasure Map: The Azure Span"] = {
375926,
},
["Bottled Pheromones"] = {
375935,
},
["Band of New Beginnings"] = {
376233,
},
["Summon Lord Basilton"] = {
376302,
},
["Mighty Hunter's Horn"] = {
376438,
},
["Open Garrision Tree [DNT]"] = {
376443,
378853,
},
["Hood of Surging Time"] = {
376492,
},
["Amice of the Blue"] = {
376493,
387144,
},
["Infurious Binding of Gesticulation"] = {
376494,
},
["Infurious Legwraps of Possibility"] = {
376495,
387307,
},
["Blue Dragon Soles"] = {
376496,
383200,
},
["Allied Wristguards of Time Dilation"] = {
376497,
},
["Azureweave Slippers"] = {
376501,
},
["Chronocloth Sash"] = {
376505,
},
["Crimson Combatant's Wildercloth Cloak"] = {
376519,
},
["Crimson Combatant's Wildercloth Tunic"] = {
376520,
},
["Crimson Combatant's Wildercloth Treads"] = {
376521,
},
["Crimson Combatant's Wildercloth Gloves"] = {
376522,
},
["Crimson Combatant's Wildercloth Hood"] = {
376523,
},
["Crimson Combatant's Wildercloth Leggings"] = {
376524,
},
["Crimson Combatant's Wildercloth Shoulderpads"] = {
376525,
},
["Crimson Combatant's Wildercloth Sash"] = {
376526,
},
["Crimson Combatant's Wildercloth Bands"] = {
376527,
},
["Azureweave Expedition Pack"] = {
376529,
},
["Explorer's Banner of Herbology"] = {
376531,
387218,
387255,
387257,
},
["Explorer's Banner of Geology"] = {
376532,
387911,
387935,
387937,
},
["Vibrant Polishing Cloth"] = {
376534,
},
["Chromatic Embroidery Thread"] = {
376536,
},
["Shimmering Embroidery Thread"] = {
376537,
},
["Vibrant Spellthread"] = {
387284,
387285,
387286,
},
["Frozen Spellthread"] = {
376539,
387291,
387293,
387294,
},
["Temporal Spellthread"] = {
376540,
387295,
387296,
387298,
},
["Blue Silken Lining"] = {
376541,
387335,
},
["Bronzed Grip Wrappings"] = {
376542,
396442,
},
["Master's Wildercloth Alchemist's Robe"] = {
376544,
},
["Master's Wildercloth Chef's Hat"] = {
376548,
},
["Master's Wildercloth Enchanter's Hat"] = {
376550,
},
["Master's Wildercloth Fishing Cap"] = {
376552,
},
["Master's Wildercloth Gardening Hat"] = {
376554,
},
["Infurious Wildercloth Bolt"] = {
376559,
},
["Chronocloth Reagent Bag"] = {
376561,
},
["Fiddle with Draconium Fabric Cutters"] = {
376563,
},
["Fiddle with Khaz'gorite Fabric Cutters"] = {
376564,
},
["Duck-Stuffed Duck Lovie"] = {
376565,
},
["Forlorn Funeral Pall"] = {
376566,
383503,
},
["Cushion of Time Travel"] = {
376567,
387288,
},
["Cold Cushion"] = {
376568,
387381,
},
["Dragonscale Expedition's Expedition Tent"] = {
376570,
},
["Straddling Illimited Diamond"] = {
376582,
},
["Arcanobomb"] = {
376600,
},
["Crimson Combatant's Draconium Armguards"] = {
376617,
},
["Crimson Combatant's Draconium Breastplate"] = {
376618,
},
["Crimson Combatant's Draconium Gauntlets"] = {
376619,
},
["Crimson Combatant's Draconium Greaves"] = {
376620,
},
["Crimson Combatant's Draconium Helm"] = {
376621,
},
["Crimson Combatant's Draconium Pauldrons"] = {
376622,
},
["Crimson Combatant's Draconium Sabatons"] = {
376623,
},
["Crimson Combatant's Draconium Waistguard"] = {
376624,
},
["Sour Apple"] = {
376662,
},
["Ohuna Perch"] = {
376664,
},
["Magma Shield"] = {
379420,
},
["Ekrazathal's Colored Fang"] = {
376801,
},
["Liquid Courage"] = {
376814,
},
["Apply Frosted Armor Kit"] = {
376819,
376845,
376847,
},
["Apply Fierce Armor Kit"] = {
376822,
376844,
376848,
},
["Apply Reinforced Armor Kit"] = {
376839,
376843,
376849,
},
["Spread Soil"] = {
376868,
},
["Otto"] = {
376873,
},
["Brown Scouting Ottuk"] = {
376875,
},
["Elemental Soul Cage"] = {
376878,
},
["Ivory Trader's Ottuk"] = {
376879,
},
["Yellow Scouting Ottuk"] = {
376880,
},
["Bestowed Ottuk Vanguard"] = {
376898,
},
["Brown War Ottuk"] = {
376910,
},
["Otterworldly Ottuk Carrier"] = {
376912,
},
["Yellow War Ottuk"] = {
376913,
},
["Magic Snowball"] = {
393620,
},
["Throw Bottled Water Elemental"] = {
376948,
},
["Activate Map: Apex Canopy"] = {
376949,
},
["Crimson Gladiator's Drake"] = {
377071,
},
["Horizon Strider's Swiftness"] = {
393762,
},
["Dragon Lift"] = {
377178,
421948,
},
["Restored Respite"] = {
377229,
},
["Prototype Regal Barding Framework"] = {
377280,
},
["Prototype Explorer's Barding Framework"] = {
377281,
},
["Nokhud Armorer's Notes"] = {
377327,
},
["Snowclaw Cub"] = {
377361,
},
["Bugbiter Tortoise"] = {
377392,
},
["Sapphire Crab"] = {
377407,
},
["Striped Snakebiter"] = {
377417,
},
["Roseate Hopper"] = {
377423,
},
["Decoration of Flame"] = {
377449,
394393,
},
["Conjured Chillglobe"] = {
377450,
396391,
},
["Whispering Incarnate Icon"] = {
377452,
},
["Storm-Eater's Boon"] = {
377453,
382092,
},
["Rumbling Ruby"] = {
377454,
},
["Iceblood Deathsnare"] = {
377455,
},
["Way of Controlled Currents"] = {
377456,
},
["All-Totem of the Master"] = {
377457,
},
["Broodkeeper's Promise"] = {
377462,
382280,
},
["Manic Grieftorch"] = {
377463,
394954,
},
["Desperate Invocation"] = {
377464,
377465,
},
["Spiteful Storm"] = {
377466,
},
["Ludicrously Luxurious Lucky Loop"] = {
377638,
},
["Place Duck Trap"] = {
377679,
},
["Recycled Crawler Mine"] = {
377690,
},
["Build Trap"] = {
377752,
},
["Time Compression"] = {
377781,
},
["Feed Wild Bushfruit"] = {
377869,
},
["Recently Fed"] = {
1282987,
},
["Kalu'ak Figurine"] = {
377804,
377823,
378091,
378092,
},
["Freeze Lava"] = {
377892,
},
["Gulchak's Pointer"] = {
377953,
},
["Split-Lens Specs"] = {
377960,
},
["Arcane Hook"] = {
378061,
},
["Pocket Chocolate"] = {
378093,
},
["Rallied to Victory"] = {
378134,
},
["Stolen Rocket Hop"] = {
378171,
},
["Toxified"] = {
378758,
},
["Elder Spirit's Aid"] = {
378225,
},
["Basran's Tenacity"] = {
378233,
398064,
},
["Try Again"] = {
378452,
},
["Ooey-Gooey Chocolate"] = {
378302,
},
["Savage Inspiration"] = {
378315,
},
["Tome-Wrought Rot"] = {
378391,
},
["Coated in Slime"] = {
378423,
379011,
},
["Worldbreaker's Boon"] = {
378461,
},
["Titan Bolt"] = {
378733,
},
["Wrangle Proto-Drake"] = {
378778,
},
["Lucid Dreaming"] = {
378935,
},
["Finely Aged Draconic Brew"] = {
379076,
},
["Thriving Thorns"] = {
379396,
379422,
},
["Pulverizing"] = {
379492,
},
["Potent Venom"] = {
379985,
380148,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Vault Shoulder Forgestone"] = {
380183,
},
["Vault Chest Forgestone"] = {
380184,
},
["Vault Hand Forgestone"] = {
380185,
},
["Vault Leg Forgestone"] = {
380186,
},
["Vault Helm Forgestone"] = {
380187,
},
["Deep Chill"] = {
380717,
381064,
},
["Scroll of Sales"] = {
381258,
384486,
384487,
385197,
},
["Artisan's Sign"] = {
381262,
381547,
},
["Aerated Phial of Quick Hands"] = {
381264,
381270,
393689,
393692,
},
["Deathrip's Curled Claw"] = {
381274,
},
["Feral Hide Drums"] = {
381301,
},
["Waters of the Falls"] = {
381304,
},
["Harness Energy"] = {
381319,
},
["Pebbled Rock Salts"] = {
381363,
},
["Assorted Exotic Spices"] = {
381364,
},
["Twice-Baked Potato"] = {
381365,
},
["Cheese and Quackers"] = {
381367,
},
["Mackerel Snackerel"] = {
381368,
},
["Probably Protein"] = {
381369,
},
["Sweet and Sour Clam Chowder"] = {
381370,
},
["Breakfast of Draconic Champions"] = {
381371,
},
["Salad on the Side"] = {
381373,
},
["Impossibly Sharp Cutting Knife"] = {
381375,
},
["Snow in a Cone"] = {
381376,
382729,
},
["Blubbery Muffin"] = {
381377,
382761,
},
["Celebratory Cake"] = {
381378,
382880,
},
["Tasty Hatchling's Treat"] = {
381380,
382909,
},
["Zesty Water"] = {
381381,
},
["Delicious Dragon Spittle"] = {
381382,
},
["Churnbelly Tea"] = {
381383,
},
["Charred Hornswog Steaks"] = {
381385,
},
["Scrambled Basilisk Eggs"] = {
381386,
},
["Thrice-Spiced Mammoth Kabob"] = {
381388,
},
["Hopefully Healthy"] = {
381389,
},
["Timely Demise"] = {
381391,
},
["Filet of Fangs"] = {
381392,
},
["Seamoth Surprise"] = {
381393,
},
["Salt-Baked Fishcake"] = {
381395,
},
["Feisty Fish Sticks"] = {
381396,
},
["Aromatic Seafood Platter"] = {
381397,
},
["Sizzling Seafood Medley"] = {
381398,
},
["Revenge, Served Cold"] = {
381399,
},
["Thousandbone Tongueslicer"] = {
381400,
},
["Great Cerulean Sea"] = {
381402,
},
["Braised Bruffalon Brisket"] = {
381403,
},
["Riverside Picnic"] = {
381404,
},
["Roast Duck Delight"] = {
381407,
},
["Salted Meat Mash"] = {
381411,
},
["Fated Fortune Cookie"] = {
381412,
},
["Yusa's Hearty Stew"] = {
381413,
382423,
},
["Gral's Reverence"] = {
381415,
},
["Gral's Veneration"] = {
381417,
},
["Gral's Devotion"] = {
381418,
},
["Hoard of Draconic Delicacies"] = {
381420,
},
["Erupting Spear Fragment"] = {
381471,
381484,
},
["Telix the Stormhorn"] = {
381529,
},
["Pocketwatch Acceleration"] = {
381609,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Mutated Magmammoth Scale"] = {
381705,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Cool Hat"] = {
381716,
},
["Ancestral Protector's Stone"] = {
381734,
},
["Whelps on Strings"] = {
381736,
},
["Spoils of Neltharus"] = {
381766,
381768,
},
["Finished Prototype Regal Barding"] = {
381848,
},
["Finished Prototype Explorer's Barding"] = {
381849,
},
["Murglasses"] = {
381856,
},
["Loss of Inhibition"] = {
381879,
},
["Biscuit Giver"] = {
381902,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Zapthrottle Soul Inhaler"] = {
381924,
387246,
},
["Pest Fogger"] = {
392625,
},
["Brimming Life-Pod"] = {
382108,
},
["Idol of Pure Decay"] = {
388603,
},
["Frenzying Signoll Flare"] = {
382119,
},
["Diamond Deathsnare"] = {
382132,
},
["Elusive Creature Bait"] = {
382134,
},
["Homeland Raid Horn"] = {
382139,
387777,
},
["Inferno Deck"] = {
382147,
},
["Call Appreciative Critter"] = {
382159,
},
["Caregiver's Watch"] = {
382161,
},
["Arcanocrystalized"] = {
382307,
},
["Overengineered Sleeve Extenders"] = {
382317,
},
["Needlessly Complex Wristguards"] = {
382318,
},
["Complicated Cuffs"] = {
382319,
},
["Difficult Wrist Protectors"] = {
382320,
},
["Ol' Smoky"] = {
382321,
},
["Primal Deconstruction Charge"] = {
382322,
384382,
},
["Grease Grenade"] = {
382323,
384141,
392612,
392613,
},
["Tinker: Breath of Neltharion"] = {
382324,
},
["Projectile Propulsion Pinion"] = {
382325,
385775,
},
["High Intensity Thermal Scanner"] = {
382326,
386152,
386153,
386154,
},
["Bundle of Fireworks"] = {
382327,
},
["S.A.V.I.O.R."] = {
382328,
},
["Khaz'gorite Fisherfriend"] = {
382329,
},
["Creature Combustion Canister"] = {
382330,
386690,
386835,
386837,
},
["D.U.C.K.O.Y."] = {
382331,
386279,
},
["Sticky Warp Grenade"] = {
382333,
384534,
384607,
384608,
},
["Tinker: Alarm-O-Turret"] = {
382334,
},
["Green Fireflight"] = {
382335,
383731,
},
["H.E.L.P."] = {
382336,
},
["Portable Tinker's Workbench"] = {
382337,
384908,
},
["Portable Alchemist's Lab Bench"] = {
382338,
384907,
},
["Bottomless Mireslush Ore Satchel"] = {
382339,
},
["Spring-Loaded Khaz'gorite Fabric Cutters"] = {
382340,
},
["Khaz'gorite Delver's Helmet"] = {
382341,
},
["Lapidary's Khaz'gorite Clamps"] = {
382342,
},
["Gravitational Displacer"] = {
382343,
384495,
384515,
384518,
},
["Tinker: Grounded Circuitry"] = {
382344,
},
["Haphazardly Tethered Wires"] = {
382346,
},
["Overcharged Overclocker"] = {
382348,
},
["Critical Failure Prevention Unit"] = {
382349,
384341,
},
["Calibrated Safety Switch"] = {
382350,
},
["Magazine of Healing Darts"] = {
382351,
415446,
},
["I.W.I.N. Button Mk10"] = {
382353,
384068,
},
["Suspiciously Ticking Crate"] = {
382354,
},
["EZ-Thro Creature Combustion Canister"] = {
382355,
386839,
386841,
386843,
},
["EZ-Thro Gravitational Displacer"] = {
382356,
386582,
386585,
386588,
},
["EZ-Thro Primal Deconstruction Charge"] = {
382357,
386521,
},
["Suspiciously Silent Crate"] = {
382358,
},
["Tinker: Supercollide-O-Tron"] = {
382359,
},
["Razor-Sharp Gear"] = {
382361,
},
["Rapidly Ticking Gear"] = {
382362,
},
["Meticulously-Tuned Gear"] = {
382363,
},
["One-Size-Fits-All Gear"] = {
382364,
},
["Completely Safe Rockets"] = {
382365,
386243,
386245,
386246,
},
["Endless Stack of Needles"] = {
382366,
386252,
386254,
386255,
},
["Wyrmhole Generator: Dragon Isles"] = {
382367,
},
["Centralized Precipitation Emitter"] = {
382368,
},
["Environmental Emulator"] = {
382369,
},
["Giggle Goggles"] = {
382370,
384585,
},
["Quality-Assured Optics"] = {
382383,
},
["Milestone Magnifiers"] = {
382384,
},
["Deadline Deadeyes"] = {
382385,
},
["Sentry's Stabilized Specs"] = {
382386,
},
["P.E.W. x2"] = {
382387,
},
["Lightweight Ocular Lenses"] = {
382388,
},
["Peripheral Vision Projectors"] = {
382389,
},
["Oscillating Wilderness Opticals"] = {
382390,
},
["Battle-Ready Binoculars"] = {
382391,
},
["Draconium Delver's Helmet"] = {
382392,
},
["Bottomless Stonecrust Ore Satchel"] = {
382393,
},
["Draconium Fisherfriend"] = {
382394,
},
["Lapidary's Draconium Clamps"] = {
382395,
},
["Spring-Loaded Draconium Fabric Cutters"] = {
382396,
},
["Draconium Encased Samophlange"] = {
382397,
},
["Draconium Brainwave Amplifier"] = {
382398,
},
["Khaz'gorite Encased Samophlange"] = {
382399,
},
["Khaz'gorite Brainwave Amplifier"] = {
382400,
},
["Tinker: Plane Displacer"] = {
382401,
},
["Gyroscopic Kaleidoscope"] = {
382402,
},
["Blue Fireflight"] = {
382403,
383728,
},
["Red Fireflight"] = {
382404,
383730,
},
["Draconic Gunshoes"] = {
382405,
},
["Neural Silencer Mk3"] = {
382407,
384129,
},
["Atomic Recalibrator"] = {
382408,
384911,
},
["Awakened Chill"] = {
382414,
},
["Refreshing Dance"] = {
382415,
384615,
},
["Grand Banquet of the Kalu'ak"] = {
382427,
},
["Jar of Excess Slime"] = {
382452,
},
["Smoldering Inferno"] = {
382455,
},
["[DNT] Kill Credit Artisan's Flyer 1"] = {
382724,
},
["[DNT] Kill Credit Artisan's Flyer 2"] = {
382725,
},
["[DNT] Kill Credit Artisan's Flyer 3"] = {
382726,
},
["Dragon Fruit Energy"] = {
392721,
},
["Shiverweb Broodling"] = {
382811,
},
["Titanic Overload"] = {
382822,
},
["Bronzescale Deckbox"] = {
382913,
},
["Darkmoon Deck: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Dull Spined Clam"] = {
383026,
},
["Darkmoon Booster Pack"] = {
383058,
},
["Prepare Growing Hoard of Draconic Delicacies"] = {
383063,
},
["Snoozing with Duckie"] = {
383065,
},
["Grant Row Abiltiies"] = {
383077,
},
["Maruuk Cooking Pot"] = {
383081,
},
["Aileron Seamoth Lure"] = {
383093,
},
["Islefin Dorado Lure"] = {
383095,
},
["Azure Arcanic Amplifier"] = {
383166,
},
["Lucky Horseshoe"] = {
383169,
},
["Personal Shell"] = {
383188,
},
["\"Refreshment\""] = {
383213,
},
["Tuskarr Dinghy"] = {
383268,
},
["Darkmoon Deck Box: Inferno"] = {
383325,
},
["Emberscale Deckbox"] = {
383333,
},
["Azurescale Deckbox"] = {
383336,
},
["Jetscale Deckbox"] = {
383337,
},
["Sagescale Deckbox"] = {
383339,
},
["Bogthwottle's Shrinky-Do"] = {
383416,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Wild Truffle"] = {
392749,
},
["Bundle O' Cards: Dragon Isles"] = {
383512,
},
["Draconic Treatise on Herbalism"] = {
383515,
},
["Draconic Treatise on Mining"] = {
383516,
},
["Draconic Treatise on Blacksmithing"] = {
383517,
},
["Draconic Treatise on Leatherworking"] = {
383519,
},
["Draconic Treatise on Tailoring"] = {
383520,
},
["Draconic Treatise on Alchemy"] = {
383522,
},
["Draconic Treatise on Enchanting"] = {
383523,
},
["Draconic Treatise on Jewelcrafting"] = {
383524,
},
["Chirping Rune"] = {
383525,
385330,
396147,
396148,
},
["Buzzing Rune"] = {
383527,
385325,
385326,
385327,
},
["Howling Rune"] = {
383529,
385575,
385576,
385577,
},
["Runed Writhebark"] = {
383530,
},
["Chilled Rune"] = {
383531,
},
["Azurescale Sigil"] = {
383533,
},
["Sagescale Sigil"] = {
383534,
},
["Emberscale Sigil"] = {
383535,
},
["Bronzescale Sigil"] = {
383536,
},
["Jetscale Sigil"] = {
383538,
},
["Core Explorer's Compendium"] = {
383539,
},
["Crackling Codex of the Isles"] = {
383540,
},
["Illuminating Pillar of the Isles"] = {
383541,
},
["Kinetic Pillar of the Isles"] = {
383542,
},
["Overseer's Writhebark Stave"] = {
383543,
},
["Pioneer's Writhebark Stave"] = {
383544,
},
["Weathered Explorer's Stave"] = {
383545,
},
["Vantus Rune: Vault of the Incarnates"] = {
383546,
384154,
384248,
384306,
},
["Scribe's Fastened Quill"] = {
383547,
},
["Scribe's Resplendent Quill"] = {
383548,
},
["Alchemist's Sturdy Mixing Rod"] = {
383549,
},
["Alchemist's Brilliant Mixing Rod"] = {
383550,
},
["Chef's Smooth Rolling Pin"] = {
383551,
},
["Chef's Splendid Rolling Pin"] = {
383552,
},
["Draconic Missive of the Aurora"] = {
383554,
},
["Draconic Missive of the Feverflare"] = {
383555,
},
["Draconic Missive of the Fireflash"] = {
383556,
},
["Draconic Missive of the Harmonious"] = {
383560,
},
["Draconic Missive of the Peerless"] = {
383561,
},
["Draconic Missive of the Quickblade"] = {
383562,
},
["Blazing Fortune"] = {
383563,
},
["Illusion Parchment: Magma Missile"] = {
383565,
},
["Illusion Parchment: Aqua Torrent"] = {
383567,
},
["Illusion Parchment: Whirling Breeze"] = {
383569,
},
["Illusion Parchment: Arcane Burst"] = {
383570,
},
["Illusion Parchment: Chilling Wind"] = {
383571,
},
["Illusion Parchment: Spell Shield"] = {
383572,
},
["Illusion Parchment: Shadow Orb"] = {
383573,
},
["Cliffside Wylderdrake: Conical Head"] = {
383574,
},
["Cliffside Wylderdrake: Red Hair"] = {
383575,
},
["Cliffside Wylderdrake: Triple Head Horns"] = {
383576,
},
["Highland Drake: Black Hair"] = {
383577,
},
["Highland Drake: Spined Head"] = {
383578,
},
["Highland Drake: Spined Neck"] = {
383579,
},
["Renewed Proto-Drake: Predator Pattern"] = {
383580,
},
["Renewed Proto Drake: Bovine Horns"] = {
383581,
},
["Renewed Proto-Drake: Spined Crest"] = {
383582,
},
["Windborne Velocidrake: Black Fur"] = {
383583,
},
["Windborne Velocidrake: Spined Head"] = {
383584,
},
["Windborne Velocidrake: Windswept Pattern"] = {
383585,
},
["Renewed Proto-Drake: Silver and Blue Armor"] = {
383586,
},
["Renewed Proto-Drake: Steel and Yellow Armor"] = {
383587,
},
["Contract: Iskaara Tuskarr"] = {
383588,
},
["Contract: Valdrakken Accord"] = {
383590,
},
["Contract: Maruuk Centaur"] = {
383591,
},
["Contract: Artisan's Consortium"] = {
383592,
384317,
384320,
384321,
},
["Contract: Dragonscale Expedition"] = {
383593,
384468,
384469,
384470,
},
["RIP SPINE"] = {
383611,
},
["Artist's Easel"] = {
384131,
},
["Bottle of Spiraling Winds"] = {
383751,
},
["Draconic Treatise on Inscription"] = {
383759,
},
["Unleashed Lifeflame"] = {
383761,
},
["Darkmoon Deck Box: Rime"] = {
383767,
},
["Darkmoon Deck Box: Dance"] = {
383770,
},
["Darkmoon Deck Box: Watcher"] = {
383772,
},
["Algeth'ar Puzzle"] = {
383781,
},
["Blazing Ink"] = {
383786,
},
["Flourishing Ink"] = {
383787,
},
["Serene Ink"] = {
383788,
},
["Windscale Glider"] = {
383789,
},
["Cosmic Ink"] = {
383790,
},
["Burnished Ink"] = {
383791,
},
["Emerald Coach's Whistle"] = {
383798,
398396,
},
["Ruby Whelp Shell"] = {
383812,
389843,
},
["Dreamscape Prism"] = {
383815,
},
["Bushwhacker's Compass"] = {
383817,
},
["Draconic Treatise on Engineering"] = {
383844,
},
["Furious Ragefeather"] = {
383920,
},
["Bound by Fire and Blaze"] = {
383926,
},
["Wayfarer's Iron Torch"] = {
383929,
},
["Globe of Jagged Ice"] = {
383931,
388931,
433824,
},
["Water's Beating Heart"] = {
383934,
432692,
},
["Crumbling Power"] = {
383941,
},
["Dragon Games Equipment"] = {
383950,
386692,
},
["Raw Zandali Chilis"] = {
384009,
},
["Supercollide-O-Tron"] = {
384044,
454749,
},
["Plane Displacer"] = {
384081,
454748,
},
["Alarm-O-Turret"] = {
384098,
454747,
},
["The Cartographer's Calipers"] = {
384112,
},
["Stormslash"] = {
384113,
},
["Strike Twice"] = {
384157,
},
["Breath of the Plains"] = {
384163,
},
["Shikaari Huntress' Arrowhead"] = {
384191,
},
["Emerald Grief"] = {
384270,
},
["Black Fireflight"] = {
384310,
384313,
},
["Bronze Fireflight"] = {
384311,
384314,
},
["Tinker Safety Fuses"] = {
384338,
},
["Contract: Tuskarr"] = {
384459,
384460,
384461,
},
["Contract: Valdrakken"] = {
384462,
384463,
384464,
},
["Contract: Centaur"] = {
384465,
384466,
384467,
},
["Spring-Loaded Capacitor Casing"] = {
384489,
384491,
},
["Watcher's Blessing"] = {
384532,
},
["Taivan's Trumpet"] = {
384539,
},
["Deathly Gusts"] = {
384580,
},
["Blood of the Khanguard"] = {
384594,
},
["Ornate Dragon Statue"] = {
384614,
},
["Consume Pods"] = {
384636,
},
["Kyrakka's Searing Embers"] = {
384649,
},
["Granyth's Enduring Scale"] = {
384661,
433000,
434064,
},
["Illusory Spell Shield"] = {
384710,
},
["Illusory Spell Scroll: Magma Missile"] = {
384711,
},
["Throw Catnip"] = {
384825,
},
["Bottomless Reliquary Satchel"] = {
384849,
},
["Dusting Off"] = {
384855,
},
["Illusion Parchment: Love Charm"] = {
384869,
},
["Soft Purple Pillow"] = {
384870,
},
["Skinny Reliquary Pillow"] = {
384871,
},
["Small Triangular Pillow"] = {
384872,
},
["Gray Marmoni"] = {
384874,
},
["Explorers' League Banner"] = {
384875,
},
["Reliquary Banner"] = {
384876,
},
["Ensemble: Renowned Expeditioner's Cloth Armor"] = {
384877,
},
["Ensemble: Renowned Expeditioner's Leather Armor"] = {
384878,
},
["Ensemble: Renowned Expeditioner's Mail Armor"] = {
384879,
},
["Ensemble: Renowned Expeditioner's Plate Armor"] = {
384880,
},
["I.O.U."] = {
384890,
},
["Convincingly Realistic Jumper Cables"] = {
384895,
384902,
384903,
},
["Flourishing Fortune"] = {
384948,
},
["Serene Fortune"] = {
384949,
},
["Guardian Vorquin"] = {
384963,
},
["Filling Vial"] = {
385010,
},
["Camp-Schooled"] = {
385071,
},
["Summon Environmental Emulator"] = {
385085,
},
["Majestic Armored Vorquin"] = {
385115,
},
["Armored Vorquin Leystrider"] = {
385131,
},
["Swift Armored Vorquin"] = {
385134,
},
["Bestowed Ohuna Spotter"] = {
385260,
},
["Duskwing Ohuna"] = {
385262,
},
["Zenet Hatchling"] = {
385266,
},
["Magical Snow Sled"] = {
385297,
},
["Room for Dessert"] = {
385336,
},
["Arclight Vital Correctors"] = {
385404,
},
["Breaker's Frenzy"] = {
385420,
},
["Create Map: Ohn'ahran Plains"] = {
385500,
},
["Breath of Neltharion"] = {
385520,
},
["Illusory Spell Scroll: Chilling Wind"] = {
385584,
},
["Illusory Spell Scroll: Arcane Burst"] = {
385585,
},
["Fire Signal Flare"] = {
385602,
},
["Illusory Spell Scroll: Whirling Breeze"] = {
385615,
},
["Create Map: Thaldraszus"] = {
385708,
386308,
386311,
},
["Temperamental Skyclaw"] = {
385738,
},
["Create Map: The Waking Shores"] = {
385763,
386262,
386268,
391957,
},
["Apply Gyroscopic Kaleidoscope"] = {
385766,
385768,
385770,
},
["Apply Projectile Propulsion Pinion"] = {
385772,
385773,
},
["Summon Centralized Precipitation Emitter"] = {
385792,
},
["Hunting Bow"] = {
385804,
},
["Summon S.A.V.I.O.R."] = {
385809,
385968,
385969,
},
["Illusory Spell Scroll: Love Charm"] = {
385822,
},
["Illusory Spell Scroll: Shadow Orb"] = {
385823,
},
["Time-Breaching Talon"] = {
385884,
},
["Umbrelskul's Fractured Heart"] = {
385902,
432699,
},
["Escorting Lucky Duck"] = {
385941,
},
["Revealing Dragon's Eye"] = {
385996,
},
["Inexorable Resonance"] = {
386000,
},
["Inexorable Resonator"] = {
432995,
},
["Idol of Trampling Hooves"] = {
386175,
},
["Grind into Incense"] = {
386212,
},
["Salted Fish Scraps"] = {
386267,
},
["Create Map: The Azure Span"] = {
386300,
386303,
386307,
},
["Generate Wyrmhole"] = {
386379,
},
["Spicy Fish"] = {
386413,
},
["Assorted Kelp"] = {
386414,
},
["Hunk o' Blubber"] = {
386415,
},
["Nappa's Famous Tea"] = {
386416,
},
["Piping-Hot Orca Milk"] = {
386417,
},
["Ancheevies"] = {
386418,
},
["Tiny Leviathan Bone"] = {
386419,
},
["Frostbrood Proto-Wyrm"] = {
386452,
},
["Deck of Fate"] = {
386497,
},
["Mechanical Maestro Duck"] = {
386508,
},
["Maestro Duck's Orchestrion"] = {
386522,
},
["Fated Matter Fractalizer"] = {
386528,
},
["Weathered Explorer's Stave Proc"] = {
386572,
},
["Lubbins"] = {
386575,
},
["Ash Feather Amulet"] = {
386599,
},
["Awakening Rime"] = {
386624,
},
["Illusory Spell Scroll: Aqua Torrent"] = {
386638,
},
["Tinker: Polarity Amplifier"] = {
386667,
},
["EZ-Thro Grease Grenade"] = {
386670,
387903,
392614,
392615,
},
["Tips of Penitent Steel"] = {
388400,
},
["Fractured Soulsight"] = {
388403,
},
["Condemned Queen's Grip"] = {
388408,
},
["Worldbreaker Membership"] = {
386848,
},
["Manasucker"] = {
386886,
},
["Iceback Sculpin"] = {
386888,
},
["Grungle"] = {
386889,
},
["Clubfish"] = {
386890,
},
["Lakkamuk Blenny"] = {
386891,
},
["Empty the Box"] = {
386906,
},
["Chip"] = {
386985,
},
["Bag of Furious Winds"] = {
387068,
},
["Rotten Rimefin Tuna"] = {
387136,
},
["Woven Chronocloth"] = {
393818,
},
["Hailstorm Armoredon"] = {
387231,
},
["Dragon Isles Draconic Cloth Scavenger"] = {
387313,
},
["S.E.A.T."] = {
387447,
},
["Versatile Storm Lure"] = {
387459,
},
["Cloak of Many Faces"] = {
387661,
},
["Storm Hunter's Insignia"] = {
387671,
},
["Bronze Racing Enthusiast"] = {
387685,
},
["Steria's Spell of Obscurity"] = {
387686,
},
["Unstable Elemental Confluence"] = {
387690,
388242,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Azureweave Vestments"] = {
393768,
},
["Ensemble: Crimson Valdrakken Clothing"] = {
388075,
},
["Ensemble: Azure Valdrakken Clothing"] = {
388076,
},
["Ensemble: Black Valdrakken Clothing"] = {
388077,
},
["Ensemble: Green Valdrakken Clothing"] = {
388079,
},
["Ensemble: Bronze Valdrakken Clothing"] = {
388080,
},
["Magic Nibbler"] = {
388085,
},
["Crimson Proto-Whelp"] = {
388086,
},
["Red Dragon Banner"] = {
388088,
},
["Black Dragon Banner"] = {
388089,
},
["Blue Dragon Banner"] = {
388090,
},
["Bronze Dragon Banner"] = {
388091,
},
["Green Dragon Banner"] = {
388092,
},
["[DNT] Start Conversation Page 1"] = {
388124,
},
["[DNT] Start Conversation Page 2"] = {
388130,
},
["[DNT] Start Conversation Page 3"] = {
388136,
},
["[DNT] Start Conversation Page 4"] = {
388138,
},
["[DNT] Start Conversation Page 5"] = {
388139,
},
["[DNT] Start Conversation Page 6"] = {
388140,
},
["[DNT] Start Conversation Page 7"] = {
388141,
},
["Shrub of Concealment"] = {
388214,
},
["Tuskarr Training Dummy"] = {
388229,
},
["Ensemble: Tuskarr Trader's Leather Armor"] = {
388257,
},
["Tuskarr Traveling Soup Pot"] = {
388258,
},
["Fisherman's Folly"] = {
388259,
},
["Rubbery Fish Head"] = {
388261,
},
["Blue-Covered Beanbag"] = {
388262,
},
["Second Hand Survey Tools"] = {
388267,
},
["Black Skitterbug"] = {
388268,
},
["Wayfinder's Compass"] = {
388275,
},
["Sturdy Expedition Shovel"] = {
388279,
},
["Tinderbox"] = {
388319,
},
["Flamethrower Torch"] = {
388465,
},
["Treemouth's Festering Splinter"] = {
395175,
},
["Tome of Unstable Power"] = {
388559,
391290,
432777,
},
["Throw Riddle \"Treat\""] = {
388590,
},
["Mixing Riddle \"Treat\""] = {
388591,
},
["Frosted Rimefin Tuna"] = {
388640,
},
["Greater Mrgrglhjorn"] = {
396963,
},
["Miniature Singing Stone"] = {
388881,
396588,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Stormie"] = {
388913,
},
["Writ of Critical Strike"] = {
388930,
},
["Everlasting Horn of Lavaswimming"] = {
388966,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Beginner's Luck"] = {
389051,
},
["A Collection of Me"] = {
389072,
},
["Generous Goblin Grenade"] = {
389074,
},
["Zombified"] = {
389075,
},
["Unbearable Odor"] = {
389090,
},
["Razorwind Talisman"] = {
389116,
},
["Shearing"] = {
389123,
},
["Writ of Haste"] = {
389135,
},
["Writ of Mastery"] = {
389136,
},
["Primalist Prison"] = {
389140,
},
["Echo of the Cave"] = {
389143,
},
["Blazing Torment"] = {
389144,
},
["Writ of Versatility"] = {
389151,
},
["Create Nokhud Battlegear"] = {
389162,
397802,
397803,
},
["Nokhud Martial"] = {
389168,
},
["Firebreather's Cowl"] = {
389171,
},
["Blazing Essence"] = {
389175,
},
["Gorloc Crystals"] = {
389199,
},
["White Bell Pigment"] = {
389200,
},
["Mechano-Hog Keys"] = {
389290,
},
["Devotion of Critical Strike"] = {
389292,
},
["Devotion of Haste"] = {
389293,
},
["Devotion of Mastery"] = {
389294,
},
["Devotion of Versatility"] = {
389295,
},
["Writ of Avoidance"] = {
389297,
389397,
},
["Writ of Leech"] = {
389298,
389398,
},
["Writ of Speed"] = {
389300,
389400,
},
["Devotion of Avoidance"] = {
389301,
},
["Memory of Nulltheria"] = {
389302,
},
["Devotion of Leech"] = {
389303,
},
["Devotion of Speed"] = {
389304,
},
["Echo of the Inferno"] = {
389363,
},
["Echo of the Depths"] = {
389378,
},
["Echo of the Heights"] = {
389384,
},
["Graceful Avoidance"] = {
389403,
},
["Regenerative Leech"] = {
389404,
},
["Homebound Speed"] = {
389405,
},
["Waking Stats"] = {
389410,
},
["Accelerated Agility"] = {
389416,
},
["Reserve of Intellect"] = {
389417,
},
["Sustained Strength"] = {
389419,
},
["Ohuna Companion"] = {
389429,
},
["Create Spark of Ingenuity"] = {
391331,
},
["Attuning the Power Core"] = {
389437,
},
["Plainsrunner's Breeze"] = {
389479,
},
["Rider's Reassurance"] = {
389480,
},
["Watcher's Loam"] = {
389484,
},
["Spark of the Primals"] = {
389498,
},
["Dragonscale Expedition Insignia"] = {
389500,
389664,
395658,
396830,
},
["Iskaara Tuskarr Insignia"] = {
389502,
389667,
395659,
396832,
},
["Bakar Companion"] = {
389503,
},
["Maruuk Centaur Insignia"] = {
389504,
389668,
395660,
396835,
},
["Valdrakken Accord Insignia"] = {
389506,
389669,
395661,
396834,
},
["Draconic Deftness"] = {
389508,
},
["Draconic Finesse"] = {
389513,
},
["Draconic Ingenuity"] = {
389519,
},
["Draconic Perception"] = {
389525,
},
["Draconic Resourcefulness"] = {
389530,
},
["Burning Writ"] = {
389537,
},
["Earthen Writ"] = {
389540,
},
["Sophic Writ"] = {
389542,
},
["Frozen Writ"] = {
389543,
},
["Wafting Writ"] = {
389546,
},
["Burning Devotion"] = {
389547,
},
["Earthen Devotion"] = {
389549,
},
["Sophic Devotion"] = {
389550,
},
["Frozen Devotion"] = {
389551,
},
["Wafting Devotion"] = {
389558,
},
["Relaxed"] = {
415842,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["[DNT] Flag Quest"] = {
389746,
389747,
389749,
389750,
389751,
389752,
389753,
389754,
389755,
},
["Illusion: Primal Mastery"] = {
389768,
390839,
},
["Disenchant Player"] = {
389769,
},
["Illusory Adornment: Fire"] = {
390951,
},
["Private Event"] = {
389793,
},
["Sophic Amalgamation"] = {
389801,
},
["Primal Power"] = {
389987,
},
["+4 Blacksmithing"] = {
390067,
},
["Scepter of Spectacle: Fire"] = {
390124,
},
["Scepter of Spectacle: Frost"] = {
390235,
},
["Eagle Training"] = {
390240,
},
["Resting with your Eagle"] = {
390282,
},
["Breezy Companion"] = {
390363,
},
["Restored Titan Artifact"] = {
390420,
},
["Very Comfortable Pelt"] = {
390444,
},
["Comfortable Pile of Pelts"] = {
390453,
},
["Torrent Wielder"] = {
390458,
},
["Panthis Nectar"] = {
390466,
},
["Oily Dropcap Head"] = {
390467,
},
["Inferno Seeds"] = {
390468,
},
["Goblin Landmine"] = {
390580,
},
["Monarch's Ritual Stone"] = {
390643,
390764,
},
["Meaty Stem"] = {
390703,
},
["Hydro Life Seed"] = {
390704,
},
["Draconic Missive of Ingenuity"] = {
390847,
},
["Draconic Missive of Resourcefulness"] = {
390848,
},
["Draconic Missive of Multicraft"] = {
390849,
},
["Draconic Missive of Crafting Speed"] = {
390850,
},
["Draconic Missive of Finesse"] = {
390851,
},
["Draconic Missive of Perception"] = {
390852,
},
["Draconic Missive of Deftness"] = {
390853,
},
["Opening Satchel"] = {
390875,
},
["Throw Bouquet"] = {
390907,
427700,
},
["Primal Invocation"] = {
390975,
391075,
391076,
391122,
},
["Somewhat-Stabilized Arcana"] = {
391023,
},
["Ohn'ir Windsage's Hearthstone"] = {
391042,
},
["Happy Tuskarr Palooza"] = {
391048,
},
["Obsidian Egg Clutch"] = {
391148,
},
["Time Breaching Claw"] = {
391293,
},
["Set Keystone Level: 36"] = {
391388,
},
["Set Keystone Level: 37"] = {
391390,
},
["Set Keystone Level: 38"] = {
391391,
},
["Set Keystone Level: 39"] = {
391392,
},
["Set Keystone Level: 40"] = {
391393,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Algeti's Gaping Maw"] = {
391525,
},
["Coal-Fired Rib Rack"] = {
391589,
},
["Charred Porter"] = {
391590,
},
["Lemon Silverleaf Tea"] = {
391594,
},
["Cinna-Cinderbloom Tea"] = {
391596,
},
["Aruunem Berrytart"] = {
391603,
},
["Create Concentrated Primal Infusion"] = {
391609,
},
["Static Buildup"] = {
391612,
},
["Stonetalon Bloom Skewer"] = {
391615,
},
["Druidic Dreamsalad"] = {
391618,
},
["Dragonfruit Punch"] = {
391619,
},
["Azsunian Poached Lobster"] = {
391620,
},
["Ancient Poison Cloud"] = {
391621,
},
["Rare Vintage Arcwine"] = {
391624,
},
["Captain's Caramelized Catfish"] = {
391626,
},
["Mantis Shrimp Cocktail"] = {
391628,
},
["Venrik's Goat Milk"] = {
391635,
},
["Essence of Solethus's Shade"] = {
391637,
},
["Seared Sea Mist Noodles"] = {
391641,
},
["Fried Emperor Wraps"] = {
391643,
},
["Roquefort-Stuffed Peppers"] = {
391645,
},
["Picante Pomfruit Cake"] = {
391653,
},
["Ravenberry Panacotta Delight"] = {
391657,
},
["Moira's Choice Espresso"] = {
391664,
},
["Enchanted Compass"] = {
391679,
},
["Create Primal Infusion"] = {
391682,
},
["Fine Taladorian Cheese Platter"] = {
391693,
},
["Ritherem Petals"] = {
391747,
},
["Claw Thistle Barbs"] = {
391748,
},
["Gift of the Grove"] = {
391749,
},
["Terata Leaves"] = {
391750,
},
["River Bell Bulbs"] = {
391751,
},
["Fangtooth Petals"] = {
391752,
},
["Winter Berries"] = {
391753,
},
["Blightshroom"] = {
391754,
},
["Ley Orb"] = {
391756,
},
["Milkweed Fibers"] = {
391758,
},
["Cuppressa Berries"] = {
391759,
},
["Titian Extract"] = {
391763,
},
["Magenta Titian Extract"] = {
391764,
},
["Vine Flower Fibers"] = {
391766,
},
["Gratona Seed"] = {
391767,
},
["Thaldraszus Root"] = {
391768,
},
["Armoire of Endless Cloaks"] = {
391776,
},
["Scepter of Spectacle: Air"] = {
393356,
},
["Scepter of Spectacle: Earth"] = {
393370,
},
["Scepter of Spectacle: Order"] = {
393375,
},
["Illusory Adornment: Frost"] = {
391809,
},
["Illusory Adornment: Air"] = {
391810,
},
["Illusory Adornment: Earth"] = {
391811,
},
["Illusory Adornment: Order"] = {
391812,
},
["Illusion: Primal Air"] = {
391813,
392448,
},
["Illusion: Primal Earth"] = {
391814,
392469,
},
["Illusion: Primal Fire"] = {
391815,
392473,
},
["Illusion: Primal Frost"] = {
391816,
392475,
},
["Windborne Velocidrake: Silver and Blue Armor"] = {
391832,
},
["Highland Drake: Silver and Blue Armor"] = {
391834,
},
["Cliffside Wylderdrake: Silver and Blue Armor"] = {
391836,
},
["Highland Drake: Steel and Yellow Armor"] = {
391845,
},
["Cliffside Wylderdrake: Steel and Yellow Armor"] = {
391846,
},
["Windborne Velocidrake: Steel and Orange Armor"] = {
391848,
},
["Magically Magical Faerie Flower"] = {
391949,
},
["Throw Water Trap"] = {
392244,
},
["Pipspark's Prestigious Pendant of Protection"] = {
391968,
},
["Gruffy's Dented Horn"] = {
392008,
},
["Unstable Arcane Cell"] = {
392090,
},
["Highly Spiced Haunch"] = {
392123,
},
["Talisman of Sargha"] = {
392210,
},
["Plume of the Forgotten"] = {
392208,
},
["[DNT] Duckling"] = {
392219,
},
["Seasoned Hunter's Trophy"] = {
392237,
},
["Looking for Lunkers"] = {
392270,
},
["Pulling Sled"] = {
392311,
},
["Cataclysmic Punch"] = {
392359,
},
["Ohn Lite Drinking"] = {
392343,
},
["Living Mud Mask"] = {
392351,
},
["Lady Feathersworth"] = {
392380,
},
["Wind-Sealed Mana Capsule"] = {
392409,
},
["Wheeled Floaty Boaty Controller"] = {
392427,
},
["Ensemble: Glorious Dragonrider's Mail"] = {
392450,
},
["Ensemble: Corrupted Runelord's Regalia"] = {
392499,
},
["Ensemble: Val'sharah Protector's Battleplate"] = {
392500,
},
["Ensemble: Sylvan Stalker's Leathers"] = {
392502,
},
["Ensemble: Tidecaller's Chainmail"] = {
392522,
},
["Ensemble: Void-Bound Raiment"] = {
392526,
},
["Ensemble: Void-Bound Battlegear"] = {
392551,
},
["Ensemble: Solemn Watchman's Garb"] = {
392601,
},
["Compendium of Love"] = {
392603,
},
["Everglow Nectar"] = {
392647,
},
["Djaradin's Trophy Mask"] = {
392690,
},
["Seed of Renewed Souls"] = {
392700,
},
["Ensemble: Obsidian Dracthyr Battlegear Mail Armor"] = {
392707,
},
["Ensemble: Sabellian's Vestments Cloth Armor"] = {
392747,
},
["Elemental Shatter: Air"] = {
392761,
},
["Elemental Shatter: Earth"] = {
392812,
},
["Elemental Shatter: Fire"] = {
392819,
},
["Elemental Shatter: Frost"] = {
392820,
},
["Elemental Shatter: Order"] = {
392821,
},
["Super Shellkhan Gang"] = {
392825,
},
["Ensemble: Void-Bound Chains"] = {
392850,
},
["Ensemble: Void-Bound Warplate"] = {
392868,
},
["Draconic Treatise on Skinning"] = {
392944,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["Spicy Bait"] = {
392978,
},
["Arcanostabilized Provisions"] = {
392998,
},
["Ensemble: Kvaldir Scout Leathers"] = {
393028,
},
["Ensemble: Helarjar Berserker Warplate"] = {
393032,
},
["Upgrade PvP Gear"] = {
393073,
},
["Obsidian Proto-Whelp"] = {
393330,
},
["Draconic Augmentation"] = {
393438,
},
["Emerald Dreamtime"] = {
393455,
},
["Set Keystone Map: Upper Blackrock Spire"] = {
393481,
},
["Set Keystone Map: The Everbloom"] = {
393482,
},
["Set Keystone Map: Shadowmoon Burial Grounds"] = {
393483,
},
["Set Keystone Map: Auchindoun"] = {
393484,
},
["Set Keystone Map: Bloodmaul Slag Mines"] = {
393485,
},
["Set Keystone Map: Skyreach"] = {
393486,
},
["Set Keystone Map: Temple of the Jade Serpent"] = {
393487,
},
["Set Keystone Map: Stormstout Brewery"] = {
393488,
},
["Set Keystone Map: Gate of the Setting Sun"] = {
393489,
},
["Set Keystone Map: Shado-Pan Monastery"] = {
393490,
},
["Set Keystone Map: Siege of Niuzao Temple"] = {
393491,
},
["Set Keystone Map: Mogu'shan Palace"] = {
393492,
},
["Set Keystone Map: Scholomance"] = {
393493,
},
["Set Keystone Map: Scarlet Halls"] = {
393494,
},
["Set Keystone Map: Scarlet Monastery"] = {
393495,
},
["Set Keystone Map: Algeth'ar Academy"] = {
393496,
},
["Set Keystone Map: Halls of Infusion"] = {
393497,
},
["Set Keystone Map: Brackenhide Hollow"] = {
393498,
},
["Set Keystone Map: The Azure Vault"] = {
393499,
},
["Set Keystone Map: The Nokhud Offensive"] = {
393500,
},
["Set Keystone Map: Neltharus"] = {
393501,
},
["Set Keystone Map: Ruby Life Pools"] = {
393502,
},
["Set Keystone Map: Uldaman: Legacy of Tyr"] = {
393503,
},
["Molten Pour"] = {
409091,
},
["Primal Inspiration"] = {
393549,
},
["Master's Hammer"] = {
393583,
455533,
1224093,
},
["Death Knight Blood Class Set 2pc"] = {
393621,
},
["Death Knight Blood Class Set 4pc"] = {
393622,
},
["Death Knight Frost Class Set 2pc"] = {
393623,
},
["Death Knight Frost Class Set 4pc"] = {
393624,
},
["Death Knight Unholy Class Set 2pc"] = {
393626,
},
["Death Knight Unholy Class Set 4pc"] = {
393627,
},
["Demon Hunter Havoc Class Set 2pc"] = {
393628,
},
["Demon Hunter Havoc Class Set 4pc"] = {
393629,
},
["Demon Hunter Vengeance Class Set 2pc"] = {
393630,
},
["Demon Hunter Vengeance Class Set 4pc"] = {
393631,
},
["Druid Balance Class Set 2pc"] = {
393632,
},
["Druid Balance Class Set 4pc"] = {
393633,
},
["Druid Feral Class Set 2pc"] = {
393635,
},
["Druid Feral Class Set 4pc"] = {
393636,
},
["Druid Guardian Class Set 2pc"] = {
393637,
},
["Druid Guardian Class Set 4pc"] = {
393638,
},
["Druid Restoration Class Set 2pc"] = {
393639,
},
["Druid Restoration Class Set 4pc"] = {
393641,
},
["Evoker Devastation Class Set 2pc"] = {
393642,
},
["Evoker Devastation Class Set 4pc"] = {
393643,
},
["Evoker Preservation Class Set 2pc"] = {
393644,
},
["Evoker Preservation Class Set 4pc"] = {
393645,
},
["Hunter Beast Mastery Class Set 2pc"] = {
393646,
},
["Hunter Beast Mastery Class Set 4pc"] = {
393647,
},
["Hunter Marksmanship Class Set 2pc"] = {
393648,
},
["Hunter Marksmanship Class Set 4pc"] = {
393649,
},
["Hunter Survival Class Set 2pc"] = {
393650,
},
["Hunter Survival Class Set 4pc"] = {
393652,
},
["Mage Arcane Class Set 2pc"] = {
393653,
},
["Mage Arcane Class Set 4pc"] = {
393654,
},
["Mage Fire Class Set 2pc"] = {
393655,
},
["Mage Fire Class Set 4pc"] = {
393656,
},
["Mage Frost Class Set 2pc"] = {
393657,
},
["Mage Frost Class Set 4pc"] = {
393658,
},
["Monk Brewmaster Class Set 2pc"] = {
393659,
},
["Monk Brewmaster Class Set 4pc"] = {
393660,
},
["Monk Mistweaver Class Set 2pc"] = {
393661,
},
["Monk Mistweaver Class Set 4pc"] = {
393663,
},
["Monk Windwalker Class Set 2pc"] = {
393666,
},
["Monk Windwalker Class Set 4pc"] = {
393668,
},
["Paladin Holy Class Set 2pc"] = {
393670,
},
["Paladin Holy Class Set 4pc"] = {
393672,
},
["Paladin Protection Class Set 2pc"] = {
393673,
},
["Paladin Protection Class Set 4pc"] = {
393674,
},
["Paladin Retribution Class Set 2pc"] = {
393675,
},
["Paladin Retribution Class Set 4pc"] = {
393677,
},
["Priest Discipline Class Set 2pc"] = {
393679,
},
["Priest Discipline Class Set 4pc"] = {
393681,
},
["Priest Holy Class Set 2pc"] = {
393682,
},
["Priest Holy Class Set 4pc"] = {
393683,
},
["Priest Shadow Class Set 2pc"] = {
393684,
},
["Priest Shadow Class Set 4pc"] = {
393685,
},
["Shaman Elemental Class Set 2pc"] = {
393688,
},
["Shaman Elemental Class Set 4pc"] = {
393690,
},
["Shaman Enhancement Class Set 2pc"] = {
393691,
},
["Shaman Enhancement Class Set 4pc"] = {
393693,
},
["Shaman Restoration Class Set 2pc"] = {
393695,
},
["Shaman Restoration Class Set 4pc"] = {
393697,
},
["Warlock Affliction Class Set 2pc"] = {
393698,
},
["Warlock Affliction Class Set 4pc"] = {
393699,
},
["Warlock Demonology Class Set 2pc"] = {
393701,
},
["Warlock Demonology Class Set 4pc"] = {
393702,
},
["Warlock Destruction Class Set 2pc"] = {
393703,
},
["Warlock Destruction Class Set 4pc"] = {
393704,
},
["Warrior Arms Set 2pc"] = {
393705,
},
["Warrior Fury Set 2pc"] = {
393708,
},
["Warrior Fury Set 4pc"] = {
393709,
},
["Warrior Protection Class Set 2pc"] = {
393710,
},
["Warrior Protection Class Set 4pc"] = {
393711,
},
["Rogue Assassination Class Set 2pc"] = {
393724,
},
["Rogue Assassination Class Set 4pc"] = {
393725,
},
["Rogue Outlaw Class Set 2pc"] = {
393727,
},
["Rogue Outlaw Class Set 4pc"] = {
393728,
},
["Rogue Subtlety Class Set 2pc"] = {
393729,
},
["Rogue Subtlety Class Set 4pc"] = {
393730,
},
["Qalashi Wingshredder"] = {
393839,
},
["Orb of the Obsidian Scale"] = {
393866,
},
["Hallowed Helm"] = {
393900,
},
["Fleeting Sands"] = {
393977,
},
["Quicksilver Sands"] = {
393979,
},
["Shuffling Sands"] = {
393985,
},
["Temporally-Locked Sands"] = {
393989,
},
["Weary Sands"] = {
393994,
},
["Flesh Parachute"] = {
394041,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Plant Dragon Isles Seed"] = {
394170,
},
["Bivigosa's Blood Sausage"] = {
394174,
},
["Craft Creche Crowler"] = {
394197,
},
["Plant Decayed Dragon Isles Seed"] = {
394188,
},
["Plant Propagating Dragon Isles Seed"] = {
394208,
},
["Crimson Vorquin"] = {
394216,
},
["Sapphire Vorquin"] = {
394218,
},
["Bronze Vorquin"] = {
394219,
},
["Obsidian Vorquin"] = {
394220,
},
["Plant Agitated Dragon Isles Seed"] = {
394273,
},
["Create Rousing Earth"] = {
394276,
},
["Create Rousing Fire"] = {
394277,
},
["Create Rousing Air"] = {
394278,
},
["Create Rousing Order"] = {
394280,
},
["Create Rousing Frost"] = {
394284,
},
["Create Rousing Decay"] = {
394285,
},
["Create Rousing Ire"] = {
394286,
},
["Whale Bone Tea Set"] = {
394317,
},
["Dragon Tea Set"] = {
394318,
},
["Expedition Explosives"] = {
394322,
},
["Broodkeeper's Blaze"] = {
394452,
},
["Broodkeeper's Barrier"] = {
394455,
},
["Elemental Codex of Ultimate Power"] = {
394505,
},
["Merithra's Blessing"] = {
394704,
},
["Memory of Tyr"] = {
394713,
},
["Tutaqan's Commendation"] = {
394718,
},
["Vicious Sabertooth"] = {
394737,
394738,
},
["How to Train a Dragonkin"] = {
394788,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Light of Creation"] = {
394927,
},
["Heaven's Nemesis"] = {
394928,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["Vanguard Sword"] = {
395014,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Set All Profession Skills to 100"] = {
395235,
450951,
1260024,
},
["Thundering Orb"] = {
436789,
436794,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Add Keystone Affix: Thundering"] = {
395388,
},
["Blacksmithing Tool Equipped (DNT)"] = {
395392,
},
["Leatherworking Tool Equipped (DNT)"] = {
395393,
},
["Alchemy Tool Equipped (DNT)"] = {
395394,
},
["Cooking Tool Equipped (DNT)"] = {
395395,
},
["Tailoring Tool Equipped (DNT)"] = {
395396,
},
["Engineering Tool Equipped (DNT)"] = {
395397,
},
["Enchanting Tool Equipped (DNT)"] = {
395398,
},
["Jewelcrafting Tool Equipped (DNT)"] = {
395399,
},
["Inscription Tool Equipped (DNT)"] = {
395400,
},
["Grand Theft Mammoth"] = {
395425,
},
["Inscription Gear Equipped (DNT)"] = {
395467,
},
["Jewelcrafting Gear Equipped (DNT)"] = {
395468,
},
["Enchanting Gear Equipped (DNT)"] = {
395469,
},
["Engineering Gear Equipped (DNT)"] = {
395470,
},
["Tailoring Gear Equipped (DNT)"] = {
395471,
},
["Cooking Gear Equipped (DNT)"] = {
395472,
},
["Alchemy Gear Equipped (DNT)"] = {
395473,
},
["Leatherworking Gear Equipped (DNT)"] = {
395474,
},
["Blacksmithing Gear Equipped (DNT)"] = {
395475,
},
["Fishing Gear Equipped (DNT)"] = {
395476,
},
["Skinning Gear Equipped (DNT)"] = {
395477,
},
["Herbalism Gear Equipped (DNT)"] = {
395478,
},
["Ensemble: Cosmic Aspirant's Plate Armor"] = {
395515,
},
["Ensemble: Cosmic Aspirant's Mail Armor"] = {
395520,
},
["Ensemble: Cosmic Aspirant's Leather Armor"] = {
395522,
},
["Ensemble: Cosmic Aspirant's Cloth Armor"] = {
395523,
},
["Ensemble: Cosmic Gladiator's Warrior Armor"] = {
395524,
},
["Ensemble: Cosmic Gladiator's Warlock Armor"] = {
395525,
},
["Ensemble: Cosmic Gladiator's Shaman Armor"] = {
395526,
},
["Ensemble: Cosmic Gladiator's Rogue Armor"] = {
395527,
},
["Ensemble: Cosmic Gladiator's Priest Armor"] = {
395528,
},
["Ensemble: Cosmic Gladiator's Paladin Armor"] = {
395529,
},
["Ensemble: Cosmic Gladiator's Monk Armor"] = {
395530,
},
["Ensemble: Cosmic Gladiator's Mage Armor"] = {
395533,
},
["Ensemble: Cosmic Gladiator's Hunter Armor"] = {
395534,
},
["Ensemble: Cosmic Gladiator's Druid Armor"] = {
395536,
},
["Ensemble: Cosmic Gladiator's Demon Hunter Armor"] = {
395537,
},
["Ensemble: Cosmic Gladiator's Death Knight Armor"] = {
395538,
},
["Ensemble: Unchained Aspirant's Plate Armor"] = {
395539,
},
["Ensemble: Unchained Aspirant's Mail Armor"] = {
395575,
},
["Ensemble: Unchained Aspirant's Leather Armor"] = {
395576,
},
["Ensemble: Unchained Aspirant's Cloth Armor"] = {
395577,
},
["Ensemble: Unchained Gladiator's Plate Armor"] = {
395579,
},
["Ensemble: Unchained Gladiator's Mail Armor"] = {
395580,
},
["Ensemble: Unchained Gladiator's Leather Armor"] = {
395581,
},
["Ensemble: Unchained Gladiator's Cloth Armor"] = {
395583,
},
["Ensemble: Sinful Aspirant's Plate Armor"] = {
395585,
},
["Ensemble: Sinful Aspirant's Mail Armor"] = {
395587,
},
["Ensemble: Sinful Aspirant's Leather Armor"] = {
395588,
},
["Ensemble: Sinful Aspirant's Cloth Armor"] = {
395589,
},
["Ensemble: Sinful Gladiator's Plate Armor"] = {
395590,
},
["Ensemble: Sinful Gladiator's Mail Armor"] = {
395591,
},
["Ensemble: Sinful Gladiator's Leather Armor"] = {
395592,
},
["Ensemble: Sinful Gladiator's Cloth Armor"] = {
395593,
},
["Arsenal: Cosmic Gladiator's Weapons"] = {
395595,
},
["Prepared Time"] = {
395601,
},
["Arsenal: Cosmic Aspirant's Weapons"] = {
395614,
},
["Arsenal: Unchained Gladiator's Weapons"] = {
395615,
},
["Arsenal: Unchained Aspirant's Weapons"] = {
395616,
},
["Arsenal: Sinful Aspirant's Weapons"] = {
395617,
},
["Arsenal: Sinful Gladiator's Revendreth Weapons"] = {
395618,
},
["Arsenal: Sinful Gladiator's Maldraxxus Weapons"] = {
395619,
},
["Arsenal: Sinful Gladiator's Bastion Weapons"] = {
395620,
},
["Arsenal: Sinful Gladiator's Ardenweald Weapons"] = {
395621,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["Assorted Arcanocrystals"] = {
395705,
},
["Arclight Cannon"] = {
395724,
},
["Anim Replacement Set"] = {
395731,
395733,
395748,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Arclight Gear"] = {
395770,
},
["Prospect Runic Core"] = {
395772,
},
["Thrall's Hearthstone"] = {
395792,
},
["Allied Wristgaurds of Companionship"] = {
395959,
},
["Twisted Heart"] = {
396046,
},
["Breaker's Flag of Victory"] = {
396058,
},
["Self-Heating Rations"] = {
396133,
},
["Primal Sharpened Weapon"] = {
396155,
396156,
396157,
},
["Fake It 'Til You Make It"] = {
396172,
},
["Sands of Temporal Perfection"] = {
396176,
},
["Chasing Storm"] = {
396219,
},
["Yennu's Kite"] = {
396236,
},
["Pocket Factory"] = {
1216352,
},
["Cooler Than You"] = {
396358,
},
["Slippery Salmon"] = {
396381,
},
["Ludicrous Speed Potion"] = {
396457,
},
["Primordial Bandage Scrap"] = {
396481,
},
["Deoxygenated Experience"] = {
396509,
},
["Misplaced Coin Pouch"] = {
396543,
},
["Warbanner of Ire"] = {
396555,
},
["Teleport: Jeweled Coast"] = {
396591,
},
["Echoes of the Storm"] = {
396597,
},
["Flopping Tilapia"] = {
396621,
},
["Search Bag of Helpful Goods"] = {
396627,
},
["Offensive Alacrity Capsule"] = {
396700,
},
["Offer Barrel"] = {
396703,
},
["Remove Tinker"] = {
396767,
},
["Powerful Flask of Renewal"] = {
396776,
},
["Plenary Transposition Drive"] = {
396781,
},
["Shattering Armaments of the Scale"] = {
396896,
},
["Bouncing Bass"] = {
397012,
},
["Aligning Matter"] = {
397035,
},
["Corporeal Tear"] = {
397040,
},
["Ensemble: Wanderer's Rosy Trappings"] = {
397368,
},
["Ensemble: Vagabond's Rosy Threads"] = {
397371,
},
["Voidmender's Shadowgem"] = {
397399,
},
["Bonemaw's Big Toe"] = {
397400,
},
["Wondrous Wavewhisker"] = {
397406,
},
["Ensemble: Wanderer's Carrot Trappings"] = {
397413,
},
["Ensemble: Vagabond's Carrot Threads"] = {
397414,
},
["Spray Acid"] = {
397455,
},
["Celestial Transocular"] = {
397719,
},
["Storm-Charged Manipulator"] = {
397767,
},
["Oversized Bobbers"] = {
397827,
},
["Impressive Steelforged Essence"] = {
397853,
},
["Remarkable Steelforged Essence"] = {
397855,
},
["Impressive Truesteel Essence"] = {
397856,
},
["Remarkable Truesteel Essence"] = {
397857,
},
["Impressive Linkgrease Locksprocket"] = {
397858,
},
["Remarkable Linkgrease Locksprocket"] = {
397859,
},
["Impressive True Iron Trigger"] = {
397860,
},
["Remarkable True Iron Trigger"] = {
397861,
},
["Impressive Burnished Essence"] = {
397862,
},
["Remarkable Burnished Essence"] = {
397863,
},
["Impressive Hexweave Essence"] = {
397864,
},
["Remarkable Hexweave Essence"] = {
397865,
},
["Impressive Weapon Crystal"] = {
397866,
},
["Remarkable Weapon Crystal"] = {
397867,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Technoscryers"] = {
398013,
417726,
},
["Winterpelt Furbolg Form"] = {
398168,
},
["Place Gnoll Tent"] = {
398159,
},
["Driftling"] = {
398170,
},
["Summon Convo NPC [DNT]"] = {
398405,
},
["Defender of the Winterpelts"] = {
398250,
},
["Winterpelt Totem"] = {
398292,
398322,
},
["Place Market Tent"] = {
398329,
},
["Place Dragonscale Expedition's Expedition Tent"] = {
398334,
},
["Toss Gold Coins"] = {
398341,
},
["Mending Totem Bash"] = {
398393,
},
["Overcorrected"] = {
398404,
},
["+10 Classic Skinning"] = {
398413,
},
["+10 Cataclysm Skinning"] = {
398414,
},
["+10 Draenor Skinning"] = {
398416,
},
["+5 Classic Mining"] = {
398424,
},
["+4 Pandaria Mining"] = {
398426,
},
["+10 Northrend Gathering"] = {
398432,
},
["+10 Draenor Gathering"] = {
398434,
},
["+5 Classic Herbalism"] = {
398436,
},
["Firewater Sorbet"] = {
398438,
},
["Throw Toy 01 T1"] = {
398485,
},
["Throw Toy 01 T2"] = {
398489,
},
["Throw Toy 01 T3"] = {
398490,
},
["Throw Toy 02 T1"] = {
398491,
},
["Throw Toy 02 T2"] = {
398492,
},
["Throw Toy 02 T3"] = {
398493,
},
["Rusziona is Near"] = {
398502,
},
["Defective Doomsday Device"] = {
398572,
},
["Throw Doomsday Device"] = {
398573,
},
["Carrying Doomsday Device"] = {
398576,
},
["Echolocator"] = {
398593,
},
["Get New Toy"] = {
398642,
},
["\"Fishing\""] = {
398703,
},
["Arc Device"] = {
398714,
},
["+15 Dragon Isles Fishing"] = {
398763,
},
["Food..."] = {
398851,
},
["Zalethgos is Near"] = {
398866,
},
["Flow"] = {
398871,
},
["Tremblor"] = {
398873,
},
["Darkmoon Dice"] = {
398932,
},
["Aberrant Corrupting Fluid"] = {
398948,
},
["Aberrant Cooling Fluid"] = {
398949,
},
["Aberrant Melting Fluid"] = {
398950,
},
["Aberrant Mixing Fluid"] = {
398951,
},
["Aberrant Ventilation Fluid"] = {
398952,
},
["Zhusadormu is Near"] = {
398967,
},
["Posidriss is Near"] = {
398993,
},
["Belastrasza is Near"] = {
398995,
},
["Lost Compass"] = {
399041,
},
["Pet Toy - Rubber Fish - Throw Ball"] = {
399046,
},
["Detoxifying Charge"] = {
399084,
},
["Throw Toy 03 T1"] = {
399232,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["Throw Toy 04 T1"] = {
399247,
},
["Throw Toy 04 T2"] = {
399260,
},
["Throw Toy 04 T3"] = {
399261,
},
["Throw Toy 05 T1"] = {
399262,
},
["Throw Toy 05 T2"] = {
399263,
},
["Throw Toy 05 T3"] = {
399264,
},
["Throw Toy 06 T1"] = {
399265,
},
["Throw Toy 06 T2"] = {
399266,
},
["Throw Toy 06 T3"] = {
399267,
},
["Throw Toy 07 T1"] = {
399268,
},
["Throw Toy 07 T2"] = {
399269,
},
["Throw Toy 07 T3"] = {
399270,
},
["Mender's Signal"] = {
399300,
},
["Lasso Snail"] = {
399344,
},
["Deep Sniff"] = {
399500,
},
["Throw Fish Food"] = {
399695,
},
["Stormfused Salamanther"] = {
399708,
},
["Lion's Heritage"] = {
399729,
399730,
399731,
},
["Heritage of Draenor"] = {
399732,
399734,
399735,
},
["Crimson Combatant's Medallion"] = {
400026,
},
["Crimson Combatant's Insignia of Alacrity"] = {
400027,
},
["Crimson Combatant's Emblem"] = {
400028,
},
["Diplomatic Discussion"] = {
400115,
},
["Draconic Suppression Powder"] = {
400270,
},
["Crystal Tuning Fork"] = {
400812,
},
["Sparkling Spice Pouch"] = {
400807,
},
["Glowing Crystal Bookmark"] = {
400809,
},
["Reinforced Pristine Leather"] = {
400814,
},
["Arcane Dispelling Rune"] = {
400811,
},
["Ancient Ceremonial Trident"] = {
400808,
},
["Gnomish Voicebox"] = {
400810,
},
["Chronologically Reallocated Rations"] = {
400379,
},
["Traditional Morqut Kite"] = {
400815,
},
["Break Scroll Seal"] = {
400399,
400401,
400402,
400403,
},
["Molten Furnace"] = {
469813,
},
["Plant Banners"] = {
407453,
},
["Purifying Potion"] = {
400537,
},
["Heat Source"] = {
400568,
},
["Create Spaulders"] = {
400673,
421765,
},
["Create Bracers"] = {
400674,
421760,
},
["Create Necklace"] = {
400690,
421772,
},
["Griftah's All-Purpose Embellishing Powder"] = {
400698,
463429,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["Armaments of the Scale"] = {
400722,
},
["Rocket Shredder 9001"] = {
400733,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Time Friction"] = {
400813,
},
["Silver Timepiece"] = {
400913,
},
["Borrowed Potion of Invisibility"] = {
400915,
},
["Zaqali Chaos Grapnel"] = {
400955,
},
["Impaling Grapnel"] = {
400956,
},
["Enduring Dreadplate"] = {
400962,
},
["Gleaming Moonbeast"] = {
400976,
},
["Hellsteel Plating"] = {
400986,
},
["Ensemble: Dust Devil Armor"] = {
401039,
},
["Ensemble: Cyclonic Battlegear"] = {
401041,
},
["Ensemble: Cloudburst Regalia"] = {
401042,
},
["Ensemble: Firestorm Armor"] = {
401044,
},
["Stone Dissolver"] = {
401093,
},
["Storm Overload"] = {
401100,
443772,
443834,
},
["Summon Slick"] = {
401118,
},
["Rashok's Molten Heart"] = {
401183,
},
["Dragonfire Bomb Dispenser"] = {
408667,
408671,
},
["Writhing Ward"] = {
401238,
},
["Ward of Faceless Ire"] = {
401239,
},
["Oozing Gold"] = {
401246,
},
["Thundering Banner of the Aspects"] = {
401253,
},
["Elementium Pocket Anvil"] = {
401303,
},
["Blitzfire Revolver"] = {
401321,
},
["Experimental Dragon Pack"] = {
401375,
},
["Vessel of Searing Shadow"] = {
401395,
},
["Screaming Flight"] = {
401468,
},
["Vial of Flames"] = {
401470,
},
["Snailcatcher Net"] = {
401485,
},
["Glimmering Chromatic Orb"] = {
401513,
},
["Chromatic Resonance"] = {
401515,
},
["Completely Safe Rocket"] = {
401538,
},
["Snow Ball"] = {
401751,
},
["Restore Hakkari Bijou"] = {
401544,
},
["Keys to the Gyrochoppa"] = {
401654,
},
["Brazier of Madness"] = {
401672,
},
["Wind Sculpted Stone"] = {
401678,
},
["Glyph of the Chosen Glaive"] = {
408277,
},
["Chosen Glaive"] = {
401758,
},
["Heaved Armament"] = {
401772,
},
["Glyph of the Heaved Armament"] = {
408273,
},
["Gurubashi Headplate"] = {
402118,
},
["Gurubashi Carver"] = {
402123,
},
["Gurubashi Poker"] = {
402125,
},
["Gurubashi Grinder"] = {
402126,
},
["Gurubashi Hexxer"] = {
402128,
},
["Sceptre of Hexing"] = {
402129,
},
["Gurubashi Crusher"] = {
402130,
},
["Pitchfork of Mojo Madness"] = {
402131,
},
["Venomreaver"] = {
402133,
},
["Bloodherald"] = {
402134,
},
["Bloodlord's Reaver"] = {
402135,
},
["Fiery Vengeance"] = {
402136,
},
["Warblades of the Hakkari, Reborn"] = {
402137,
},
["Gurubashi Slicer"] = {
402138,
},
["Mindslave's Reach"] = {
402139,
},
["Gurubashi Hoodoo Stick"] = {
402140,
},
["Judgment of the Gurubashi"] = {
402141,
},
["Gurubashi Ceremonial Staff"] = {
402142,
},
["Animist's Footwraps"] = {
402143,
},
["Animist's Legguards"] = {
402144,
},
["Gloves of the Tormentor"] = {
402146,
},
["Junglefury Gauntlets"] = {
402147,
},
["Junglefury Leggings"] = {
402148,
},
["Gurubashi's Grasp"] = {
402150,
},
["Bloodlord's Embrace"] = {
402151,
},
["Gurubashi Tigerhide Cloak"] = {
402152,
},
["Gurubashi Headdress"] = {
402155,
},
["Ritualistic Legwarmers"] = {
402156,
},
["Gold Ore Nugget"] = {
402218,
},
["Urn of Knowledge"] = {
402238,
},
["An'shuul, the Cosmic Wanderer"] = {
402574,
402583,
},
["Cord of Shriveled Heads"] = {
402615,
},
["Ensemble: Zandalar Haruspec"] = {
402640,
},
["Spore-bound Essence"] = {
402642,
},
["Ensemble: Zandalar Predator"] = {
402650,
},
["Ensemble: Zandalar Illusionist"] = {
402651,
},
["Ensemble: Zandalar Freethinker"] = {
402652,
},
["Ensemble: Zandalar Confessor"] = {
402653,
},
["Ensemble: Zandalar Madcap"] = {
402654,
},
["Ensemble: Zandalar Augur"] = {
402655,
},
["Ensemble: Zandalar Demoniac"] = {
402656,
},
["Ensemble: Zandalar Vindicator"] = {
402657,
},
["Ensemble: Bloodtinged Cloth"] = {
402658,
},
["Ensemble: Blooddrenched Leather"] = {
402659,
},
["Ensemble: Bloodstained Mail"] = {
402660,
},
["Ensemble: Bloodsoaked Plate"] = {
402661,
},
["Smoldering Lava Puffer"] = {
402666,
},
["Volcanic Heartburn"] = {
402685,
},
["Igneous Tidestone"] = {
402813,
},
["Crystal Focus"] = {
403011,
},
["Deviously Deviled Eggs"] = {
403018,
},
["Gilded Mechafrog"] = {
403072,
},
["Clan Banner"] = {
403127,
},
["Obsidian Combatant's Jeweled Amulet"] = {
403131,
},
["Obsidian Combatant's Jeweled Signet"] = {
403132,
},
["Obsidian Combatant's Resilient Mask"] = {
403133,
},
["Obsidian Combatant's Resilient Chestpiece"] = {
403134,
},
["Obsidian Combatant's Resilient Trousers"] = {
403135,
},
["Obsidian Combatant's Resilient Shoulderpads"] = {
403136,
},
["Obsidian Combatant's Resilient Gloves"] = {
403137,
},
["Obsidian Combatant's Resilient Boots"] = {
403138,
},
["Obsidian Combatant's Resilient Wristwraps"] = {
403139,
},
["Obsidian Combatant's Resilient Belt"] = {
403140,
},
["Obsidian Combatant's Adamant Cowl"] = {
403141,
},
["Obsidian Combatant's Adamant Chainmail"] = {
403142,
},
["Obsidian Combatant's Adamant Leggings"] = {
403143,
},
["Obsidian Combatant's Adamant Epaulets"] = {
403144,
},
["Obsidian Combatant's Adamant Gauntlets"] = {
403145,
},
["Obsidian Combatant's Adamant Treads"] = {
403146,
},
["Obsidian Combatant's Adamant Cuffs"] = {
403147,
},
["Obsidian Combatant's Adamant Girdle"] = {
403148,
},
["Obsidian Combatant's Wildercloth Cloak"] = {
403149,
},
["Obsidian Combatant's Wildercloth Tunic"] = {
403150,
},
["Obsidian Combatant's Wildercloth Treads"] = {
403151,
},
["Obsidian Combatant's Wildercloth Gloves"] = {
403152,
},
["Obsidian Combatant's Wildercloth Hood"] = {
403153,
},
["Obsidian Combatant's Wildercloth Leggings"] = {
403154,
},
["Obsidian Combatant's Wildercloth Shoulderpads"] = {
403155,
},
["Obsidian Combatant's Wildercloth Sash"] = {
403156,
},
["Obsidian Combatant's Wildercloth Bands"] = {
403157,
},
["Obsidian Combatant's Draconium Armguards"] = {
403158,
},
["Obsidian Combatant's Draconium Breastplate"] = {
403159,
},
["Obsidian Combatant's Draconium Gauntlets"] = {
403160,
},
["Obsidian Combatant's Draconium Greaves"] = {
403161,
},
["Obsidian Combatant's Draconium Helm"] = {
403162,
},
["Obsidian Combatant's Draconium Pauldrons"] = {
403163,
},
["Obsidian Combatant's Draconium Sabatons"] = {
403164,
},
["Obsidian Combatant's Draconium Waistguard"] = {
403165,
},
["Obsidian Combatant's Medallion"] = {
403166,
},
["Obsidian Combatant's Insignia of Alacrity"] = {
403167,
},
["Obsidian Combatant's Emblem"] = {
403168,
},
["Volatile Self-Driving Toolbox"] = {
403243,
},
["Summon Monster [DNT]"] = {
403294,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Neltharion's Call to Chaos"] = {
403366,
},
["Neltharion's Call to Dominance"] = {
403368,
},
["Neltharion's Call to Suffering"] = {
403385,
},
["Scroll Collection"] = {
403400,
},
["Primordial Pulverizing"] = {
403464,
},
["Insight of Nasz'uro"] = {
405061,
},
["Unstable Elementium"] = {
403483,
},
["Hraxian's Unbreakable Will"] = {
403491,
},
["Prismatic Punch Card"] = {
403541,
},
["Elder Flame"] = {
403545,
408821,
},
["Taking Glyphs"] = {
403610,
},
["Prepare Draconic Phial Cauldron"] = {
403613,
406000,
406001,
},
["Summon Clockwork Azshara"] = {
403635,
},
["Soulsipper's Shadow Magic"] = {
403620,
},
["Soulsipper's Spirit Magic"] = {
403637,
},
["Soulsipper's Ferocity Magic"] = {
403638,
},
["The Scarlet Queen"] = {
403711,
},
["The Lady of Dreams"] = {
403733,
},
["The Timeless One"] = {
403770,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Blacktalon Napalm"] = {
403906,
},
["Ruby Whelp Treat"] = {
404012,
},
["Black-Furred Bakar"] = {
404018,
},
["Thousandbite Piranha Collar"] = {
404089,
},
["Lunker Bits"] = {
404090,
},
["Skrog Liver Oil"] = {
404091,
},
["Norukk's \"All-Purpose\" Fish Powder"] = {
404092,
},
["Fermented Mackerel Paste"] = {
404093,
},
["Deepsquid Ink"] = {
404094,
},
["Island Crab Jerky"] = {
404095,
},
["Eye of Bass"] = {
404096,
},
["Seven Spices Bruffalon"] = {
404097,
},
["Dragonflame Argali"] = {
404098,
},
["Thrice-Charred Mammoth Ribs"] = {
404099,
},
["\"Volcano\" Duck"] = {
404100,
},
["Greenberry"] = {
404101,
},
["Fresh Dragon Fruit"] = {
404102,
},
["Juicy Bushfruit"] = {
404103,
},
["Dried Coldsnap Sagittate"] = {
404104,
},
["Exquisite Ohn'ahran Potato"] = {
404105,
},
["Flaky Pastry Dough"] = {
404106,
},
["Dark Thaldraszian Cocoa Powder"] = {
404107,
},
["Four-Cheese Blend"] = {
404108,
},
["Rations: Scorpid Surprise"] = {
404109,
},
["Rations: Undermine Clam Chowder"] = {
404110,
},
["Rations: Westfall Stew"] = {
404111,
},
["Rations: Dragonbreath Chili"] = {
404112,
},
["Base Weapon"] = {
404459,
},
["Primordial Stones"] = {
404518,
404864,
404865,
404866,
404867,
404868,
404869,
404870,
404871,
404872,
404873,
404874,
404875,
404876,
404877,
404878,
404879,
404880,
404881,
404882,
404883,
404884,
404885,
},
["Questionable Jerky"] = {
404578,
},
["Negotiate"] = {
404583,
},
["Combine Recipe Scraps"] = {
404592,
407373,
},
["Loot Foil, Outdoor"] = {
404641,
},
["Siphon Elemental Power"] = {
404696,
},
["Unroll Silver Foil"] = {
404670,
},
["Combine Slime"] = {
404680,
},
["Destroy [DNT]"] = {
1213650,
1235837,
1235838,
1235839,
},
["Stinky Bright Potion"] = {
404840,
405832,
},
["Spore Tender"] = {
404859,
},
["Darkened Elemental Core"] = {
405064,
},
["Buzzing Orb Core"] = {
405066,
},
["Shadowflame Wreathe"] = {
405076,
},
["Restorative Water"] = {
405097,
},
["Pocket Elemental Core"] = {
405165,
},
["Stuffed Bear"] = {
405203,
},
["Square Holders"] = {
405205,
},
["Sporeadic Adaptability"] = {
405226,
},
["Strengthen Primordial Stone"] = {
405335,
},
["Azuregos's Staff"] = {
405346,
},
["Emerald Infusion"] = {
405351,
},
["Black Dragonflight's Vestments"] = {
405356,
},
["Crimson Infusion"] = {
405420,
},
["Siphon Elements"] = {
405424,
},
["Temporal Infusion"] = {
405444,
},
["Prismatic Infusion"] = {
405449,
},
["Primordial Infusion"] = {
405452,
},
["Stone Infusion"] = {
405454,
},
["Death Knight Blood 10.1 Class Set 2pc"] = {
405499,
},
["Death Knight Blood 10.1 Class Set 4pc"] = {
405500,
},
["Death Knight Frost 10.1 Class Set 2pc"] = {
405501,
},
["Death Knight Frost 10.1 Class Set 4pc"] = {
405502,
},
["Death Knight Unholy 10.1 Class Set 2pc"] = {
405503,
},
["Death Knight Unholy 10.1 Class Set 4pc"] = {
405504,
},
["Demon Hunter Havoc 10.1 Class Set 2pc"] = {
405505,
},
["Demon Hunter Havoc 10.1 Class Set 4pc"] = {
405507,
},
["Demon Hunter Vengeance 10.1 Class Set 2pc"] = {
405508,
},
["Demon Hunter Vengeance 10.1 Class Set 4pc"] = {
405509,
},
["Druid Balance 10.1 Class Set 2pc"] = {
405510,
},
["Druid Balance 10.1 Class Set 4pc"] = {
405511,
},
["Druid Feral 10.1 Class Set 2pc"] = {
405512,
},
["Druid Feral 10.1 Class Set 4pc"] = {
405513,
},
["Druid Guardian 10.1 Class Set 2pc"] = {
405514,
},
["Druid Guardian 10.1 Class Set 4pc"] = {
405515,
},
["Druid Restoration 10.1 Class Set 2pc"] = {
405516,
},
["Druid Restoration 10.1 Class Set 4pc"] = {
405517,
},
["Evoker Devastation 10.1 Class Set 2pc"] = {
405518,
},
["Evoker Devastation 10.1 Class Set 4pc"] = {
405519,
},
["Evoker Preservation 10.1 Class Set 2pc"] = {
405520,
},
["Morqut Hearth Totem"] = {
405521,
},
["Evoker Preservation 10.1 Class Set 4pc"] = {
405522,
},
["Hunter Beast Mastery 10.1 Class Set 2pc"] = {
405524,
},
["Hunter Beast Mastery 10.1 Class Set 4pc"] = {
405525,
},
["Hunter Marksmanship 10.1 Class Set 2pc"] = {
405526,
},
["Hunter Marksmanship 10.1 Class Set 4pc"] = {
405527,
},
["Hunter Survival 10.1 Class Set 2pc"] = {
405528,
},
["Hunter Survival 10.1 Class Set 4pc"] = {
405530,
},
["Mage Arcane 10.1 Class Set 2pc"] = {
405532,
},
["Mage Arcane 10.1 Class Set 4pc"] = {
405533,
},
["Mage Fire 10.1 Class Set 2pc"] = {
405534,
},
["Mage Fire 10.1 Class Set 4pc"] = {
405535,
},
["Mage Frost 10.1 Class Set 2pc"] = {
405536,
},
["Mage Frost 10.1 Class Set 4pc"] = {
405538,
},
["Monk Brewmaster 10.1 Class Set 2pc"] = {
405539,
},
["Monk Brewmaster 10.1 Class Set 4pc"] = {
405540,
},
["Monk Mistweaver 10.1 Class Set 2pc"] = {
405541,
},
["Monk Mistweaver 10.1 Class Set 4pc"] = {
405542,
},
["Monk Windwalker 10.1 Class Set 2pc"] = {
405543,
},
["Monk Windwalker 10.1 Class Set 4pc"] = {
411375,
},
["Paladin Holy 10.1 Class Set 2pc"] = {
405545,
},
["Paladin Holy 10.1 Class Set 4pc"] = {
405546,
},
["Paladin Protection 10.1 Class Set 2pc"] = {
405547,
},
["Paladin Protection 10.1 Class Set 4pc"] = {
405548,
},
["Paladin Retribution 10.1 Class Set 2pc"] = {
405549,
},
["Paladin Retribution 10.1 Class Set 4pc"] = {
405550,
},
["Priest Discipline 10.1 Class Set 2pc"] = {
405551,
},
["Priest Discipline 10.1 Class Set 4pc"] = {
405553,
},
["Priest Holy 10.1 Class Set 2pc"] = {
405554,
},
["Priest Holy 10.1 Class Set 4pc"] = {
405556,
},
["Priest Shadow 10.1 Class Set 2pc"] = {
405557,
},
["Priest Shadow 10.1 Class Set 4pc"] = {
405558,
},
["Rogue Assassination 10.1 Class Set 2pc"] = {
405559,
},
["Rogue Assassination 10.1 Class Set 4pc"] = {
405560,
},
["Rogue Outlaw 10.1 Class Set 2pc"] = {
405561,
},
["Rogue Outlaw 10.1 Class Set 4pc"] = {
405562,
},
["Rogue Subtlety 10.1 Class Set 2pc"] = {
405563,
},
["Rogue Subtlety 10.1 Class Set 4pc"] = {
405564,
},
["Shaman Elemental 10.1 Class Set 2pc"] = {
405565,
},
["Shaman Elemental 10.1 Class Set 4pc"] = {
405566,
},
["Shaman Enhancement 10.1 Class Set 2pc"] = {
405567,
},
["Shaman Enhancement 10.1 Class Set 4pc"] = {
405568,
},
["Shaman Restoration 10.1 Class Set 2pc"] = {
405569,
},
["Shaman Restoration 10.1 Class Set 4pc"] = {
405570,
},
["Warlock Affliction 10.1 Class Set 2pc"] = {
405571,
},
["Warlock Affliction 10.1 Class Set 4pc"] = {
405572,
},
["Warlock Demonology 10.1 Class Set 2pc"] = {
405573,
},
["Warlock Demonology 10.1 Class Set 4pc"] = {
405574,
},
["Warlock Destruction 10.1 Class Set 2pc"] = {
405575,
},
["Warlock Destruction 10.1 Class Set 4pc"] = {
405576,
},
["Warrior Arms 10.1 Class Set 2pc"] = {
405577,
},
["Warrior Arms 10.1 Class Set 4pc"] = {
405578,
},
["Warrior Fury 10.1 Class Set 2pc"] = {
405579,
},
["Warrior Fury 10.1 Class Set 4pc"] = {
405580,
},
["Warrior Protection 10.1 Class Set 2pc"] = {
405581,
},
["Warrior Protection 10.1 Class Set 4pc"] = {
405582,
},
["Dragonriding Egg-cellence"] = {
405634,
},
["Reliquary Scroll of Perception"] = {
405637,
},
["Essence of Divination"] = {
405638,
},
["Azure Scrying Crystal"] = {
405639,
},
["Illusory Adornment: Spores"] = {
405650,
},
["Create Test Ring Test"] = {
405667,
},
["Reversing Petrification"] = {
405737,
},
["Enchanting Egg"] = {
405747,
},
["Hatching Egg"] = {
405750,
},
["Rapidly Aging"] = {
405783,
},
["Waking Mammoth"] = {
405795,
},
["Spore Keeper's Baton"] = {
405803,
},
["Transmute: Dracothyst"] = {
405847,
},
["Gain First Foil"] = {
405852,
},
["Cauldron of Extracted Putrescence"] = {
405879,
405892,
},
["Titan Training Matrix V"] = {
405937,
},
["Seething Descent"] = {
405940,
},
["Paw-Made Winterpelt Reagent Bag"] = {
405974,
},
["Obsidian Battle Horn"] = {
406077,
},
["[DNT] Consume Buff"] = {
406099,
},
["Draconic Phial Cauldron"] = {
406106,
},
["Enchanted Whelpling's Shadowflame Crest"] = {
406108,
},
["Lambent Armor Kit"] = {
406214,
},
["Adaptive Stonescales"] = {
406219,
406928,
},
["Arfus"] = {
406225,
},
["Ever-Decaying Spores"] = {
406244,
},
["Roiling Shadowflame"] = {
406254,
},
["Spore Colony Shoulderguards"] = {
406266,
},
["Adaptive Dracothyst Armguards"] = {
406267,
},
["Shadowflame-Tempered Armor Patch"] = {
406275,
},
["Apply Lambent Armor Kit"] = {
406295,
406298,
406299,
},
["Create Spark of Shadowflame"] = {
406381,
},
["Public Objective Reward Tracker"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Enchanted Wyrm's Shadowflame Crest"] = {
406413,
},
["Enchanted Aspect's Shadowflame Crest"] = {
406418,
},
["Satchel of Healing Spores"] = {
406448,
406823,
},
["Censing Friendship"] = {
406459,
},
["Friendship Censer"] = {
406477,
},
["Djaradin Boasting Tablets"] = {
406610,
},
["Inferno Armoredon"] = {
406637,
},
["Scroll of Teleport: Zskera Vaults"] = {
406714,
},
["Suspended Sulfuric Droplet"] = {
406743,
},
["Mallard Mortar"] = {
406870,
408230,
},
["Polarity Bomb"] = {
406905,
407005,
},
["EZ-Thro Polarity Bomb"] = {
407019,
},
["Rocks on the Rocks"] = {
407063,
407066,
},
["Charitable Cheddar"] = {
407089,
407100,
},
["Ensemble: Waveborne Diplomat's Regalia"] = {
407401,
},
["Titan Mining Tool"] = {
407410,
},
["Titan Control Card"] = {
407418,
},
["Boulder Breakdown"] = {
407422,
},
["Unstable Embershard"] = {
407431,
},
["Fire Dampening"] = {
407434,
},
["Binding Rings"] = {
407440,
},
["Tempered Embershard"] = {
407446,
},
["Roland"] = {
407492,
},
["Heatbound Release"] = {
407512,
},
["Firecaller's Focus"] = {
407523,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["Eric's Camera"] = {
407886,
},
["Drogbar Rocks"] = {
407895,
},
["Drogbar Stones"] = {
407903,
},
["Might of the Drogbar"] = {
407939,
},
["Blaise"] = {
407918,
},
["Ambre"] = {
407921,
},
["Azure Swoglet"] = {
407926,
},
["Emerald Swoglet"] = {
407930,
},
["Annuna"] = {
407932,
},
["Crimson Swoglet"] = {
407933,
},
["Bronze Swoglet"] = {
407935,
},
["Lettuce"] = {
407946,
},
["Shadowflame Rockets"] = {
407949,
454750,
},
["Byrn"] = {
407955,
},
["Jade Skitterbug"] = {
408023,
},
["Lord Stantley"] = {
408027,
},
["Savage Lobstrok"] = {
408032,
},
["Cheddar"] = {
408036,
},
["Devourer Lobstrok"] = {
408039,
},
["Abyssal Lurker"] = {
408048,
},
["Tinker: Shadowflame Rockets"] = {
408052,
},
["[DNT] Update Interactions"] = {
408061,
429044,
},
["Snapjaw Lurker"] = {
408062,
},
["B.B.F. Fist"] = {
408067,
408231,
},
["Paulie"] = {
408081,
},
["Rango"] = {
408088,
},
["Miloh"] = {
408100,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Jerrie"] = {
408130,
},
["Diamondshell"] = {
408150,
},
["Bashful"] = {
408153,
},
["Thimblerig"] = {
408158,
},
["Tricky"] = {
408161,
},
["Roseshell"] = {
408163,
},
["Brulee"] = {
408165,
},
["Winding Slitherdrake: Blue and Silver Armor"] = {
408218,
},
["Winding Slitherdrake: Yellow and Silver Armor"] = {
408220,
},
["Winding Slitherdrake: White Hair"] = {
408221,
},
["Winding Slitherdrake: Curved Chin Horn"] = {
408222,
},
["Winding Slitherdrake: Small Finned Throat"] = {
408223,
},
["Bestow Weyrnstone"] = {
410504,
},
["Activate Weyrnstone"] = {
408234,
},
["Ridged Shalewing"] = {
408251,
},
["Soot-Stained Shalewing"] = {
408252,
},
["Ravenous Shalewing"] = {
408253,
},
["Shalewing Devourer"] = {
408254,
},
["Salverun"] = {
408257,
},
["Skaarn"] = {
408264,
},
["Jade Cragviper"] = {
408265,
},
["Hissing Rune"] = {
408271,
409654,
409659,
409660,
},
["Vantus Rune: Aberrus, the Shadowed Crucible"] = {
408272,
409611,
410290,
410291,
},
["Contract: Loamm Niffen"] = {
408278,
409664,
409665,
409666,
},
["Shadowed Alloy"] = {
408282,
},
["Shadowed Razing Annihilator"] = {
408283,
408711,
},
["Shadowed Belt Clasp"] = {
408288,
},
["Heat-Resistant Rescue Ring"] = {
408299,
},
["Reserve Parachute"] = {
408304,
409838,
},
["Aquapo"] = {
408308,
},
["Heartseeker Moth"] = {
408311,
},
["Big Slick in the City"] = {
408313,
},
["Undermoth"] = {
408314,
},
["Teardrop Moth"] = {
408317,
},
["Undulating Sporecloak"] = {
408318,
410230,
},
["Rithro"] = {
408323,
},
["Nelthara"] = {
408325,
},
["Shadowed Impact Buckler"] = {
408326,
408392,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Kromos"] = {
408332,
},
["Statuette of Foreseen Power"] = {
408397,
},
["Figurine of the Gathering Storm"] = {
408398,
},
["Niffen Nabber"] = {
408467,
},
["Rescue Ring"] = {
409286,
},
["Combine Dracothyst Shards"] = {
408595,
},
["Underlight Globe"] = {
408607,
},
["Volatile Crystal Shard"] = {
408609,
},
["Sturdy Deepflayer Scute"] = {
408612,
},
["Fractured Crystalspine Quill"] = {
408625,
},
["Igneous Shalewing"] = {
408627,
},
["Drakeforged Magma Charm"] = {
408631,
},
["Stirring Twilight Ember"] = {
408641,
408644,
},
["Cobalt Shalewing"] = {
408647,
},
["Calescent Shalewing"] = {
408648,
},
["Shadowflame Shalewing"] = {
408649,
},
["Cataloged Shalewing"] = {
408651,
},
["Smoldering Howl"] = {
408652,
},
["Boulder Hauler"] = {
408653,
},
["Sandy Shalewing"] = {
408654,
},
["Morsel Sniffer"] = {
408655,
},
["Ashkandur, Fall of the Brotherhood"] = {
408790,
},
["Elder Magma Lure"] = {
408913,
},
["Magma Lure"] = {
408915,
},
["Roggy"] = {
408949,
},
["Obsidian Gladiator's Slitherdrake"] = {
408977,
},
["Vicious War Snail"] = {
409032,
409034,
},
["Loamm Niffen Valuable"] = {
409074,
},
["Momento of Rekindled Bonds"] = {
409092,
},
["Honorary Explorer's Compass"] = {
409125,
},
["Niffen Diggin' Mitts"] = {
409147,
},
["Bestow Ancient Memories"] = {
409218,
},
["Magmaclaw Lure"] = {
409265,
409269,
},
["Extinction Blast"] = {
419278,
419282,
},
["Deepflayer Lure"] = {
409308,
409309,
},
["Obsidian Combatant's Cloth Goggles"] = {
409351,
},
["Obsidian Combatant's Leather Goggles"] = {
409353,
},
["Obsidian Combatant's Mail Goggles"] = {
409355,
},
["Obsidian Combatant's Plate Goggles"] = {
409356,
},
["The Silent Star"] = {
409434,
},
["Afflicted Soul"] = {
1306913,
},
["Convo [DNT]"] = {
409484,
409485,
},
["Loamm Niffen Insignia"] = {
409490,
409643,
411580,
425591,
},
["Ensemble: Ornate Black Dragon Labwear"] = {
409603,
},
["Medical Wrap Kit"] = {
409839,
409923,
},
["Blazing Shadowflame Cinder"] = {
409891,
},
["Dinn's Drum"] = {
410127,
},
["Researchers Wheel Barrow"] = {
410132,
},
["Lost Dragonscale"] = {
410137,
410148,
},
["Molten Ritual"] = {
410172,
},
["Agonizing Refreshment"] = {
410267,
},
["Clacking Claw"] = {
410288,
},
["Glutinous Glitterscale Glob"] = {
410322,
},
["Mettle"] = {
410530,
},
["Molten Lava Pack"] = {
410610,
},
["Tremors of the Earth"] = {
410792,
},
["Vibrant Clacking Claw"] = {
410931,
},
["Madam Shadow's Soulstone"] = {
412234,
},
["Invoke Wisdom of Senegos"] = {
410944,
},
["Add Keystone Affix: Entangling"] = {
411013,
},
["Add Keystone Affix: Afflicted"] = {
411014,
},
["Add Keystone Affix: Incorporeal"] = {
411015,
},
["New Niffen No-Sniffin' Tonic"] = {
411060,
},
["Newsy"] = {
411110,
},
["Examine Device"] = {
411137,
},
["Ensemble: Azure Renewal Finery"] = {
411139,
},
["Sniffin' Salts"] = {
411211,
},
["Ysergle"] = {
411448,
},
["Defusing Elements"] = {
411472,
},
["Discard  Pebble"] = {
411474,
},
["Give Myrrit the Map"] = {
411553,
414403,
},
["Felcrystal Scorpion"] = {
411565,
},
["Symbol of Friendship"] = {
411602,
},
["Set Keystone Map: The Vortex Pinnacle"] = {
411613,
},
["Volcanic Sculptor"] = {
411634,
},
["Nightmare Banner"] = {
411653,
},
["Recover Designs"] = {
411656,
411665,
411662,
411663,
},
["Baa'lial"] = {
411791,
},
["Form Salverun"] = {
411706,
},
["Ensemble: Enmity Hood and Cloak"] = {
411727,
},
["Combine Fragments"] = {
411729,
},
["True Sight"] = {
420845,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Flamin' Ring of Flashiness"] = {
411794,
},
["Mote of Nasz'uro"] = {
411800,
},
["Fyrakk's Frenzy"] = {
411812,
},
["Apply Shadowed Belt Clasp"] = {
411897,
411898,
411899,
},
["Obsidian Pennant"] = {
412015,
},
["Grotto Netherwing Drake"] = {
412088,
},
["Add Keystone Affix: Shielding"] = {
412150,
},
["Empowered Temporal Gossamer"] = {
412350,
},
["Blub"] = {
412389,
},
["Obsidian Legend's Pennant"] = {
412530,
},
["Path of the Naaru"] = {
412555,
},
["Ethereal Transmogrifier"] = {
412643,
},
["Five Whelpling Shadowflame Crests"] = {
412767,
},
["Ten Whelpling Shadowflame Crests"] = {
412773,
},
["Fifteen Whelpling Shadowflame Crests"] = {
412776,
},
["Ten Drake Shadowflame Crests"] = {
412779,
},
["Five Drake Shadowflame Crests"] = {
412780,
},
["Fifteen Drake Shadowflame Crests"] = {
412786,
},
["Charm of Intelligence"] = {
412909,
1239890,
},
["Crimson Legend's Pennant"] = {
412912,
},
["Ensemble: Vagabond's Sunny Threads"] = {
412949,
},
["Ensemble: Vagabond's Aquatic Threads"] = {
412950,
},
["Ensemble: Vagabond's Plum Threads"] = {
412951,
},
["Ensemble: Vagabond's Faded Threads"] = {
412952,
},
["Ensemble: Vagabond's Brick Threads"] = {
412953,
},
["Ensemble: Vagabond's Camo Threads"] = {
412954,
},
["Ensemble: Vagabond's Deep Threads"] = {
412955,
},
["Ensemble: Vagabond's Cloudy Threads"] = {
412956,
},
["Ensemble: Vagabond's Grassy Threads"] = {
412957,
},
["Ensemble: Vagabond's Lively Threads"] = {
412958,
},
["Ensemble: Vagabond's Sepia Threads"] = {
412960,
},
["Ensemble: Wanderer's Sunny Trappings"] = {
412966,
},
["Ensemble: Wanderer's Aquatic Trappings"] = {
412967,
},
["Ensemble: Wanderer's Plum Trappings"] = {
412968,
},
["Ensemble: Wanderer's Faded Trappings"] = {
412969,
},
["Ensemble: Wanderer's Brick Trappings"] = {
412970,
},
["Ensemble: Wanderer's Camo Trappings"] = {
412971,
},
["Ensemble: Wanderer's Deep Trappings"] = {
412973,
},
["Ensemble: Wanderer's Cloudy Trappings"] = {
412974,
},
["Ensemble: Wanderer's Grassy Trappings"] = {
412975,
},
["Ensemble: Wanderer's Lively Trappings"] = {
412976,
},
["Ensemble: Wanderer's Sepia Trappings"] = {
412977,
},
["Mannequin Charm"] = {
413025,
},
["Combine Flame"] = {
413033,
},
["Sentinel's Whistle"] = {
413061,
},
["Empower Spectral Essence"] = {
413086,
},
["Time Trap!"] = {
413111,
},
["Performing a Ritual"] = {
413113,
417799,
},
["Repair Argent Dawn Commission"] = {
413253,
},
["Destroy Ward of Naxxramas"] = {
413328,
},
["[DNT] Say to Player"] = {
413359,
},
["Glyph of the Shath'Yar"] = {
416125,
416137,
},
["Heart of Thunder"] = {
413419,
},
["Glacial Chapeau"] = {
413490,
},
["Glacial Epaulets"] = {
413491,
},
["Glacial Tether"] = {
413492,
},
["Glacial Leggings"] = {
413494,
},
["Glacial Footwear"] = {
413495,
},
["Polar Helm"] = {
413496,
},
["Polar Spaulders"] = {
413497,
},
["Polar Belt"] = {
413498,
},
["Polar Leggings"] = {
413499,
},
["Polar Footwarmers"] = {
413500,
},
["Icy Scale Crown"] = {
413501,
},
["Icy Scale Shoulderpads"] = {
413502,
},
["Icy Scale Waistwrap"] = {
413503,
},
["Icy Scale Leggings"] = {
413504,
},
["Icy Scale Stompers"] = {
413505,
},
["Icebane Coif"] = {
413506,
},
["Icebane Mantle"] = {
413507,
},
["Icebane Waistguard"] = {
413508,
},
["Icebane Leggings"] = {
413509,
},
["Icebane Trudgers"] = {
413510,
},
["Warsword of Caer Darrow"] = {
413511,
},
["Darrowdirk"] = {
413512,
},
["Darrowshire Protector"] = {
413513,
},
["Mirah's Lullaby"] = {
413514,
},
["Shifting Sliver"] = {
413515,
},
["Helm of Lingering Power"] = {
413516,
},
["Skyfury Headdress"] = {
413517,
},
["Strength of Menethil"] = {
413518,
},
["Soulscryer"] = {
413519,
},
["Midnight's Graze"] = {
413520,
},
["Weaver's Fang"] = {
413521,
},
["Widow's Weep"] = {
413522,
},
["Shade's Blade"] = {
413523,
},
["Edict of the Redeemed Crusader"] = {
413524,
},
["Create Grappling Hook"] = {
413666,
},
["Store Grappling Hook"] = {
413668,
},
["Paracausal Fragment of Seschenal"] = {
413711,
418896,
},
["Distribute Equipment"] = {
413724,
},
["Nerubian Persuader"] = {
413738,
},
["Blade of Unholy Might"] = {
413739,
},
["Axe of Sundered Bone"] = {
413740,
},
["The Plague Belcher"] = {
413741,
},
["Bracers of Vengeance"] = {
413742,
},
["Gem of the Nerubians"] = {
413743,
},
["The Final Dream"] = {
413744,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
