local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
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
141361,
},
["Create Ghost Iron Ore"] = {
141363,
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
["Frost Totem"] = {
141386,
},
["Shotgun Ammo"] = {
141389,
149310,
},
["Out of Ammo"] = {
141390,
149311,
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
["Freezing Wind"] = {
141397,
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
["Create Kyparite"] = {
141406,
},
["Summon Fire Patch"] = {
141408,
},
["Freeze Solid Summon"] = {
141409,
},
["Artillery Strike"] = {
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
["Ripped Books"] = {
141412,
},
["Buddied Up"] = {
141414,
},
["Spell Shatter"] = {
141421,
},
["Hekima's Wisdom"] = {
141423,
},
["Poison Squirt"] = {
141427,
},
["Bonechilling Blizzard"] = {
141428,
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
["Hex Dem Good"] = {
141444,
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
141469,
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
141487,
},
["Summon Fiery Anger"] = {
141488,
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
1266473,
},
["Assassins-Grade Flash Powder"] = {
141508,
141509,
141516,
},
["Reign of Fire"] = {
141510,
141511,
141512,
141513,
142017,
142348,
143603,
143604,
},
["Orange Barrel"] = {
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
["Molten Hatred"] = {
141612,
141614,
143400,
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
423956,
423957,
423958,
423959,
423960,
},
["Frostbolt Blast"] = {
141621,
},
["Fiery Retort"] = {
141624,
},
["Torch Scorch"] = {
141627,
},
["Cooldown"] = {
141639,
141649,
246735,
298624,
353098,
374398,
436186,
436193,
436194,
},
["Gather Explosives"] = {
141640,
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
141663,
204276,
243818,
244812,
264667,
272678,
275200,
288267,
288269,
289520,
357650,
1242159,
},
["Dark Blood"] = {
141665,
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
141672,
231619,
},
["Blindfold Image"] = {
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
["Orb of Healing"] = {
141688,
},
["Orb of Healing (Creature Visual)"] = {
141689,
},
["Orb of Healing (Create Area Trigger)"] = {
141691,
},
["Presence of the Dragonborn"] = {
141696,
141705,
142487,
},
["Summon Healing Orb A (DNT)"] = {
141702,
},
["Really Sticky Glue"] = {
141708,
},
["Molten Brimstone"] = {
141709,
141710,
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
["Viletongue Balm"] = {
141746,
},
["Add Summon Visual Wrapper"] = {
141747,
},
["Venom Cloud"] = {
141750,
142561,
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
141769,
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
["Gahz'rooki"] = {
141789,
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
["Wear Blindfold"] = {
141805,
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
["Infuse Armor - Belt"] = {
141843,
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
433079,
},
["Ingenious"] = {
141858,
148653,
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
208248,
1217260,
1234440,
},
["Spewing Yolk"] = {
141912,
},
["Shatter Earth"] = {
141913,
141916,
149945,
149956,
149963,
150292,
150294,
150295,
150296,
150322,
150323,
150324,
150325,
150344,
},
["Egg Yolk"] = {
141914,
},
["Path of the Last Emperor: Climbing Rope"] = {
141915,
},
["Whole-Body Shrinka'"] = {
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
["Growing Pains"] = {
141928,
},
["Power Word: Arrrr"] = {
141929,
141959,
},
["Color-Seein'"] = {
141930,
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
142060,
},
["Clean up Adds"] = {
141963,
},
["Set Self On Fire"] = {
141964,
},
["Pirate's Boon"] = {
141968,
},
["Sen'jin Spirit Drums"] = {
141970,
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
385634,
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
["Living Fluid"] = {
142028,
},
["Viscous Horror"] = {
142029,
},
["Filthling"] = {
142030,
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
["Burnin'"] = {
142043,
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
["Roll Cursed Dice"] = {
142061,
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
["Hearthsteed"] = {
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
["Crushing Embers"] = {
142091,
142092,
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
["5.3 Heroic Scenario Loot"] = {
142116,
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
["Pirate's Life"] = {
142140,
142143,
},
["Elaglo Arrives"] = {
142141,
},
["Rocket Swarm"] = {
142142,
142144,
142146,
142147,
},
["Path of the Last Emperor: GT 2 to Rope Bunny"] = {
142145,
},
["Howl of Horror"] = {
142152,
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
["Riding Sea Turtles"] = {
142187,
},
["Amber Globule Detonation"] = {
142191,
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
142202,
142203,
142840,
},
["Lesser Pet Treat"] = {
142204,
},
["Summon Uncle Bob Intro Controller"] = {
142206,
},
["Despawn Wrathion"] = {
142207,
},
["Airborne Toxin"] = {
142208,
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
1296220,
1297854,
1297869,
1297876,
1298632,
1298633,
1307573,
},
["\"Gathering Intelligence\" - Riko Tracking Flagged"] = {
142223,
},
["\"Gathering Intelligence\" - Zaela Tracking Flagged"] = {
142224,
},
["Shark Hunt"] = {
142225,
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
160157,
163786,
173021,
173022,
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
143625,
},
["Disable Spec Swap"] = {
142236,
},
["Summon Whale Shark"] = {
142237,
},
["Heal Illusion"] = {
142238,
142336,
},
["Test Reputation Set"] = {
142250,
},
["Unborn Ressurection"] = {
142255,
},
["Unborn Val'kyr"] = {
142256,
1294046,
},
["Unborn Val'kyr Focus"] = {
142258,
},
["Summon Master Gadrin"] = {
142259,
},
["Armored Red Dragonhawk"] = {
142266,
},
["Barrens Toughness"] = {
142271,
},
["Moneybrau Belch"] = {
142274,
142275,
},
["Moneybrau Bloat"] = {
142278,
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
["Evenomed Shuriken"] = {
142295,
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
["Diseased Slash"] = {
142303,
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
142311,
142316,
},
["Summon Wrathion (Xuen Completion)"] = {
142312,
},
["Cloaking Chicken Cloak"] = {
142313,
},
["Caustic Blood"] = {
142315,
235679,
235681,
374327,
1283687,
1283690,
},
["Demons of the Past"] = {
142319,
142390,
},
["Ricochet Axe"] = {
142324,
},
["Shado-Pan Geyser Gun"] = {
142325,
},
["Soak"] = {
142326,
},
["Crackling Fury"] = {
142327,
1269215,
},
["Electrified Ground"] = {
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
["Open Doors"] = {
142337,
300793,
},
["Poison Bolt Totem"] = {
142339,
142341,
145549,
},
["Unstable Magma Totem"] = {
142340,
142342,
142344,
142346,
},
["Chaotic Barrier"] = {
142343,
},
["Ride Seesaw"] = {
142347,
},
["Eyes of the Destroyer"] = {
142349,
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
["Control Jerry"] = {
142372,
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
["Ominous Bolt"] = {
142382,
},
["Dark Twister"] = {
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
["Calculation"] = {
142386,
142517,
},
["Molten Arc"] = {
142387,
},
["Tiny Hitbox"] = {
142394,
},
["5.3 Scenario - Heroic - Push Loot"] = {
142397,
},
["Tornado Stalker Area Trigger"] = {
142399,
},
["Smoldering Heat"] = {
142400,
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
["Pool of Embers"] = {
142413,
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
["Clear Dice Debuff"] = {
142467,
},
["Enchant Weapon - Bloody Dancing Steel"] = {
142468,
},
["Enchant Weapon - Spirit of Conquest"] = {
142469,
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
["Armored Blue Dragonhawk"] = {
142478,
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
145747,
145748,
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
["Hearthkeeper's Wandering Caravan"] = {
142515,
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
["Bloody Dancing Steel"] = {
142530,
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
["Spirit of Conquest"] = {
142535,
},
["Spirit of Conquest (Passive)"] = {
142536,
},
["Spotter Smoke"] = {
142537,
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
["Complete Heal"] = {
142621,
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
142629,
142639,
},
["Butcher Cleave"] = {
142634,
},
["Empowered by Y'Shaarj"] = {
142635,
},
["Brawler's Burly Mushan Beast"] = {
142641,
},
["Phoenix Hawk Hatchling Passive"] = {
142642,
},
["Phoenix Hawk Breath"] = {
142643,
},
["Ignite Blood"] = {
142646,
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
1307117,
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
["Summon Belligerent Blossom"] = {
142670,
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
["Control Kunchong"] = {
142702,
144305,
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
["Shimmerweed"] = {
142714,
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
["Reaction: Blue"] = {
142735,
},
["Reaction: Red"] = {
142736,
},
["Reaction: Yellow"] = {
142737,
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
["Cloak Complete"] = {
142767,
},
["Stasis Beam"] = {
142769,
142776,
356031,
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
142775,
149277,
206794,
242396,
1232136,
1232145,
1272755,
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
["Noxious Vapors"] = {
142797,
},
["Explosive Ring"] = {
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
["Fiery Edge"] = {
142808,
142809,
142811,
},
["Eerie Fog"] = {
142812,
142813,
142945,
148095,
148110,
272539,
277105,
},
["Breath of Y'Shaarj"] = {
142816,
142842,
},
["kramer state kit beam test"] = {
142817,
},
["Frigid Gust"] = {
142819,
},
["Frost Shards"] = {
142825,
159032,
178520,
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
["Y'Shaarj Corruption"] = {
142848,
},
["Path of the Last Emperor: Zephyr Boss Emote"] = {
142860,
},
["Ancient Miasma"] = {
142861,
142906,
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
["Ghost Pirate Cosmetic"] = {
142873,
},
["Brawler's Guild Unit Frame"] = {
142875,
},
["Cosmetic - Flies (All Over the Place)"] = {
142876,
},
["Volatile Poultice"] = {
142877,
142897,
},
["Enchanted Fey Dragon"] = {
142878,
},
["Blossoming Ancient"] = {
142880,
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
["5.3 Scenario - Heroic - Push Loot (Guaranteed Loot)"] = {
142901,
},
["Blossoming Ancient Passive"] = {
142903,
},
["Blossoming Ancient Passive Effect"] = {
142904,
},
["Iron Hitching Post"] = {
142905,
},
["Use Iron Hitching Post"] = {
142908,
},
["Summon Iron Warhorse"] = {
142909,
},
["Ironbound Wraithcharger"] = {
142910,
},
["Throw Gold (Visual)"] = {
142911,
},
["Displaced Energy"] = {
142913,
142928,
},
["Cosmetic - Sleep Zzz Breakable 3x"] = {
142914,
},
["Darkspear Battle Standard"] = {
142915,
142916,
},
["Xan'tish's Flute"] = {
142917,
},
["Razor Sharp Blades"] = {
142918,
142922,
142930,
},
["Rainstick"] = {
142920,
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
["Place Supply Crate"] = {
142933,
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
145514,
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
142986,
142987,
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
["Detonate!"] = {
143002,
144026,
149146,
},
["Challenge Accepted Skip"] = {
143003,
},
["Corruption Kick"] = {
143007,
143009,
143010,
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
["Jeremy's Test Visual"] = {
143052,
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
320248,
},
["Seeping Sha"] = {
143281,
143286,
},
["Sha Splash"] = {
143297,
143298,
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
143412,
143413,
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
143339,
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
143375,
206970,
374776,
},
["Glass Shard"] = {
143380,
},
["Ominous Glow"] = {
143382,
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
143414,
151088,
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
["Sha Sear"] = {
143423,
143424,
},
["Roasting Spit"] = {
143429,
},
["Unstable Blink"] = {
143433,
143471,
243245,
385081,
385082,
395730,
},
["Shadow Word: Bane"] = {
143434,
143438,
143443,
143446,
143879,
},
["Corrosive Blast"] = {
143436,
143437,
143447,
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
143460,
143461,
143462,
},
["Reform"] = {
143469,
361282,
361442,
448718,
462126,
},
["Empowered Chain Heal"] = {
143473,
145555,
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
["Deactivated Spawn Handler"] = {
143486,
},
["Magnetic Crush"] = {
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
["Erupting Sha"] = {
143498,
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
270197,
289575,
298017,
},
["Ga'nar Intro"] = {
143518,
},
["Ga'nar Intro - Teleport"] = {
143519,
},
["Purified Residue"] = {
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
["Hammer of Fiery Wrath"] = {
143534,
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
143559,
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
["Meditative Field"] = {
143564,
},
["Summon Activated Turret Placeholder"] = {
143565,
},
["Desiccation"] = {
143566,
211156,
267626,
},
["Sand Beam"] = {
143569,
},
["Canned Heat"] = {
143570,
143572,
143575,
143576,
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
["Meditation Spike"] = {
143599,
143600,
143602,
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
["Celestial Cloth and Its Uses"] = {
143626,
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
["Summon Zeradar"] = {
143637,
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
["Hardened Magnificent Hide and Its Uses"] = {
143644,
},
["Balanced Trillium Ingot and Its Uses"] = {
143646,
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
["Throwing Wild Flame Torch"] = {
143654,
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
143666,
215891,
233830,
233831,
233832,
239928,
264899,
402972,
1270852,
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
["Rascal-Bot"] = {
143703,
143714,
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
["Targetting"] = {
143717,
143720,
149469,
149470,
},
["Builder Confirmation"] = {
143718,
},
["Summon Rifleman"] = {
143721,
},
["Spirit Bound"] = {
143723,
143724,
144038,
},
["Crafty"] = {
143732,
},
["Hurl Amber"] = {
143733,
143759,
143761,
143966,
},
["Caustic Amber"] = {
143735,
143740,
312211,
312213,
312222,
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
361017,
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
143791,
143795,
144072,
145855,
454813,
454816,
464446,
},
["Cannon Shot"] = {
143796,
143802,
151045,
153124,
154178,
164207,
171044,
171046,
171418,
178615,
178616,
180844,
180846,
249596,
255435,
255437,
255438,
255488,
261591,
261592,
262365,
262366,
265561,
265562,
267181,
267789,
268388,
271743,
271744,
271746,
272036,
276255,
277239,
279717,
279718,
280382,
280387,
282364,
283215,
283218,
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
286518,
286521,
286531,
294984,
295162,
403005,
430636,
430967,
457570,
458846,
1298923,
},
["Icy Blood"] = {
143800,
143801,
},
["Mark of Anguish"] = {
143808,
143812,
143822,
143840,
143842,
144365,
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
447565,
447566,
447567,
447571,
},
["Twisted Corruption"] = {
143826,
},
["Locked On"] = {
143828,
303152,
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
["Essence of Y'Shaarj"] = {
143846,
143848,
143850,
143857,
143902,
143908,
143913,
},
["Tower Size"] = {
143849,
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
["Wave Buff"] = {
143868,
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
143897,
284783,
},
["Summon Magic"] = {
143898,
},
["Summon Snare"] = {
143899,
1227028,
},
["Breach"] = {
143901,
203952,
203954,
274570,
274571,
390362,
},
["Drop Bundle"] = {
143903,
},
["Worm Bile"] = {
143905,
143907,
143918,
143920,
143921,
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
["Multistrike"] = {
143911,
143912,
146059,
146176,
146177,
146178,
},
["Readiness"] = {
143914,
145955,
146019,
146025,
389865,
},
["Scorpar Young Aura"] = {
143915,
},
["Eradicate"] = {
143916,
184590,
184592,
246593,
356302,
411755,
1225826,
1225827,
1226033,
1239524,
1245707,
1245711,
1245722,
1245723,
1245724,
1245726,
1245743,
1279200,
},
["Leech"] = {
143924,
194887,
194888,
198207,
202230,
202231,
215638,
215639,
},
["Force Cast - Toss Torch"] = {
143925,
},
["Thunderlord Cache Quest Credit"] = {
143926,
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
143958,
144018,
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
143987,
163292,
163293,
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
144017,
144019,
},
["Residual Burn"] = {
144007,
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
["Water of Purity"] = {
144013,
},
["Fire of the Spirits"] = {
144014,
},
["Scenario: _Crafty"] = {
144015,
},
["Akolik's Incantation"] = {
144016,
},
["Across the Dunes: Taxi - Begin Ride"] = {
144022,
},
["Toxic Tornado"] = {
144029,
144030,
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
["Spawn Dragon Turtle Boss"] = {
144055,
},
["Spirit Strangle"] = {
144057,
144059,
},
["Foulness"] = {
144064,
144066,
},
["Ashen Wall"] = {
144070,
144071,
},
["Crackling Jade Thunderstorm"] = {
144076,
144077,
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
["Foul Stream"] = {
144090,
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
["Focused Chi Burst"] = {
144103,
199284,
},
["Ice Cauldron"] = {
144104,
},
["Poison Cauldron"] = {
144105,
},
["Wing Blast"] = {
144106,
275987,
335853,
396350,
399047,
},
["Toxicity"] = {
144107,
169219,
},
["Thunderlord Leap"] = {
144109,
153921,
},
["Calculated Heal"] = {
144111,
149553,
},
["Thin the Herd"] = {
144114,
},
["Flame Coating"] = {
144115,
144116,
},
["Restorative Waters"] = {
144117,
144118,
150020,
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
144148,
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
146843,
146854,
146857,
271244,
271245,
271246,
277632,
286364,
},
["Demolisher Cannons"] = {
144154,
148839,
148840,
148841,
148858,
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
1293233,
1293235,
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
144182,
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
298932,
298949,
298953,
},
["Borer Drill"] = {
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
["Automatic Repair Beam"] = {
144212,
144213,
145701,
},
["Froststorm Bolt"] = {
144214,
},
["Froststorm Strike"] = {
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
["Scenario Progression"] = {
144253,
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
["Matter Purification Beam"] = {
144335,
},
["Pride"] = {
144343,
166361,
173488,
305539,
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
["Gift of the Titans"] = {
144359,
144363,
146594,
146595,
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
144373,
404406,
},
["Invoke Lava"] = {
144374,
144376,
144377,
145402,
145404,
145405,
},
["Mocking Blast"] = {
144379,
},
["Ego Boost"] = {
144380,
},
["Lava Burns"] = {
144383,
145403,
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
["Swelling Pride"] = {
144400,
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
["Sticky Sap"] = {
144424,
211496,
},
["Terokk's Legacy"] = {
144425,
},
["Scenario: Celestial Tournament"] = {
144432,
},
["Dislocation Rift"] = {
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
360380,
361019,
363746,
363748,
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
144443,
147444,
273309,
273335,
411163,
},
["Talon Sweep"] = {
144445,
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
144458,
144460,
},
["Laser Burn"] = {
144459,
291365,
},
["[DND] Shadowy Ghost Visual"] = {
144465,
180343,
203036,
},
["Ignite Armor"] = {
144467,
},
["Inspiring Song"] = {
144468,
426651,
},
["Blazing Song"] = {
144471,
144472,
426653,
},
["Beacon of Hope"] = {
144473,
144474,
144475,
362702,
365823,
365872,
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
144482,
207042,
207114,
207116,
207129,
207133,
207134,
207135,
},
["Seismic Activity"] = {
144483,
144484,
144557,
},
["Shock Pulse"] = {
144485,
149296,
292270,
292279,
453848,
453852,
},
["Reveal Family"] = {
144486,
},
["Explosive Tar"] = {
144492,
144496,
144497,
144498,
144525,
146191,
},
["Blazing Nova"] = {
144493,
144494,
192003,
436897,
436899,
436964,
},
["Reckless Defense"] = {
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
["Manifest Desperation"] = {
144504,
},
["Horrific Howl"] = {
144506,
},
["Burst of Corruption"] = {
144507,
144654,
203646,
394803,
},
["Instakill Vehicle"] = {
144508,
1223004,
},
["Turret Explosion"] = {
144510,
1223179,
},
["Monkey Guru - Costume"] = {
144511,
},
["Strike Behind"] = {
144512,
},
["Lingering Corruption"] = {
144514,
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
["Jadefire Breath"] = {
144530,
218035,
296782,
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
147454,
},
["Jadefire Wall"] = {
144533,
144539,
},
["Jadefire Blaze"] = {
144537,
144538,
},
["Shadowy Cove"] = {
144549,
},
["Corrupted Prison"] = {
144550,
144552,
144559,
144574,
144615,
144636,
144683,
144684,
},
["Shield Guard"] = {
144551,
},
["Mortar Barrage"] = {
144553,
144554,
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
["Dreadful Howl"] = {
144564,
},
["Wildfire Magus"] = {
144565,
},
["Item - Paladin T16 Protection 4P Bonus"] = {
144566,
},
["Flame Streak"] = {
144571,
144572,
},
["Cutter Laser"] = {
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
["Moonfang's Tears"] = {
144579,
144702,
},
["Item - Paladin T16 Protection 2P Bonus"] = {
144580,
},
["Blessing of the Guardians"] = {
144581,
},
["Ancestral Chain Heal"] = {
144583,
},
["Ancestral Fury"] = {
144585,
269976,
},
["Item - Paladin T16 Retribution 2P Bonus"] = {
144586,
},
["Warrior of the Light"] = {
144587,
},
["Moonfang's Curse"] = {
144590,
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
["Obsidian Cage"] = {
144598,
144603,
144620,
144621,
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
195832,
279736,
},
["Item - Paladin T16 Holy 4P Bonus"] = {
144613,
},
["Power Iron Star"] = {
144616,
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
["Unyielding Faith"] = {
144624,
},
["Item - Paladin T16 Holy 2P Bonus"] = {
144625,
},
["Titanic Smash"] = {
144628,
223130,
394876,
400461,
},
["Jadeflame Buffet"] = {
144630,
},
["Crackling Lightning"] = {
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
["Spectral Swipe"] = {
144638,
144652,
189150,
444333,
},
["Item - Hunter T16 4P Bonus"] = {
144641,
},
["Chi Barrage"] = {
144642,
144643,
144644,
},
["Iron Star Impact"] = {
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
["Explosive Expert"] = {
144648,
},
["Hurl Corruption"] = {
144649,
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
144669,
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
144678,
144679,
144680,
144681,
},
["Ordos Cosmetic State"] = {
144682,
},
["Magma Crush"] = {
144688,
374735,
374741,
374753,
},
["Ancient Flame"] = {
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
["Pool of Fire"] = {
144692,
144693,
144694,
254802,
},
["Eternal Agony"] = {
144696,
144697,
208598,
390268,
},
["Fangs of the Moon"] = {
144700,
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
144718,
144732,
144753,
144754,
144755,
157867,
157884,
},
["Essence of Corruption"] = {
144733,
148452,
205294,
205297,
205298,
},
["Chrono Spark"] = {
144734,
144779,
144840,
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
144748,
144758,
183743,
185590,
317547,
345007,
345008,
365576,
365905,
365912,
368277,
368280,
1232346,
1234559,
1234689,
1234698,
},
["Empowered Desecrate"] = {
144749,
144816,
145829,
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
["Moon Moon"] = {
144761,
},
["Desecrated"] = {
144762,
144817,
},
["[DND] Moon Moon Dance"] = {
144764,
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
["Temporal Dysplasia"] = {
144780,
},
["Ghostly Rune"] = {
144783,
144806,
},
["Self-Reflection"] = {
144784,
144788,
144800,
243159,
},
["Moonfang Shroud"] = {
144787,
},
["Engulfed Explosion"] = {
144791,
},
["Exploding Iron Star"] = {
144798,
177438,
280095,
},
["Thunder Spear"] = {
144805,
144807,
144811,
144812,
144987,
144988,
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
144820,
},
["Unleashed"] = {
144832,
144836,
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
["Skunky Ale Crash"] = {
144882,
146590,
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
323146,
},
["Item - Death Knight T16 DPS 4P Bonus"] = {
144907,
},
["Item - Death Knight T16 DPS 4P Bonus (Hidden)"] = {
144909,
},
["Bursting Pride"] = {
144910,
144911,
329652,
329655,
329662,
},
["Tar Explosion"] = {
144919,
271624,
},
["Y'Shaarj's Protection"] = {
144920,
144945,
},
["Harden Flesh"] = {
144922,
145218,
},
["Earthen Shard"] = {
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
["Absorb Energy"] = {
144946,
},
["Growing Power"] = {
144947,
146999,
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
149026,
},
["Deluxe Noodle Soup"] = {
144959,
},
["Pandaren Treasure Noodle Soup"] = {
144960,
},
["Item - Shaman T16 Enhancement 2P Bonus"] = {
144962,
},
["Burning Heat Breath"] = {
144963,
},
["Flow of the Elements"] = {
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
["Biting Frost Breath"] = {
144995,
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
306656,
306661,
306678,
306679,
429487,
429521,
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
145021,
},
["Item - Monk T16 Windwalker 4P Bonus"] = {
145022,
},
["Empowered Whirling Corruption"] = {
145023,
145033,
145037,
145833,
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
145038,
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
["Empowering Corruption"] = {
145043,
147564,
149536,
},
["Item - Monk T16 Brewmaster 2P Bonus"] = {
145049,
},
["Protection of Niuzao"] = {
145051,
},
["Corrupt"] = {
145052,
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
419144,
421922,
421923,
430443,
451395,
451396,
451397,
},
["Consuming Pride"] = {
145053,
},
["Item - Monk T16 Brewmaster 4P Bonus"] = {
145055,
},
["Purified Healing"] = {
145056,
},
["Deluxe Noodle Cart Kit"] = {
145061,
149110,
},
["Pandaren Treasure Noodle Cart Kit"] = {
145062,
149113,
},
["Noodle Cart"] = {
145063,
145166,
146931,
146933,
146936,
},
["Touch of Y'Shaarj"] = {
145065,
145071,
145096,
145599,
149524,
},
["Portal Keeper Hasabel"] = {
145069,
},
["Item - Warlock T16 2P Bonus"] = {
145072,
},
["Residual Corruption"] = {
145073,
145074,
},
["Empowered Grasp"] = {
145082,
},
["Deluxe Noodle Cart"] = {
145083,
145169,
146934,
146937,
},
["Pandaren Treasure Noodle Cart"] = {
145084,
145196,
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
["Reactive Poison"] = {
145092,
145093,
145094,
145095,
},
["Lightning Dance"] = {
145101,
145102,
145104,
145105,
},
["Ysera's Gift"] = {
145108,
145109,
145110,
452978,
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
145679,
},
["Kill Credit: Goren Wave"] = {
145130,
},
["Chronometeor"] = {
145131,
},
["Moonfang"] = {
145133,
213630,
213645,
},
["Razor Leaf"] = {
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
374678,
},
["Draka Exposition 1"] = {
145150,
},
["Bloodtalons"] = {
145152,
319439,
},
["Dream of Cenarius"] = {
145153,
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
["Dark Refund"] = {
145159,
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
["Grand Noodle Cart Kit"] = {
145167,
},
["Lavalisk State"] = {
145168,
},
["Grand Deluxe Noodle Cart Kit"] = {
145170,
},
["Empowered Touch of Y'Shaarj"] = {
145171,
145175,
145710,
145832,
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
145182,
145184,
145186,
145187,
145189,
},
["Gripping Despair"] = {
145183,
145207,
},
["Item - Rogue T16 2P Bonus"] = {
145185,
},
["Silent Blades"] = {
145193,
},
["Empowered Gripping Despair"] = {
145195,
145831,
149252,
},
["Grand Pandaren Treasure Noodle Cart Kit"] = {
145197,
},
["Illusionary Hive-Singer"] = {
145198,
},
["Explosive Despair"] = {
145199,
145213,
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
["Forbidden Magic"] = {
145230,
145240,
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
["Aspect of Moonfang"] = {
145255,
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
["Frigid Blast"] = {
145264,
297208,
329158,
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
["Embodied Doubt"] = {
145275,
149347,
},
["Embodied Despair"] = {
145276,
},
["Molten Hammer"] = {
145277,
145287,
},
["Windstorm"] = {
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
["Matter Scramble"] = {
145288,
145369,
145393,
},
["Time Field: Haste"] = {
145293,
},
["Orb of Light"] = {
145299,
145345,
145705,
149008,
},
["Seasoned Pomfruit Slices"] = {
145305,
},
["Item - Priest T16 Healer 2P Bonus"] = {
145306,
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
["Bronze Whelp"] = {
145319,
},
["Razor Hill - 5.4 - Shaman Heal Trigger"] = {
145321,
145326,
},
["Draka's Totem"] = {
145322,
},
["Devout Faith"] = {
145327,
},
["Pious Healer"] = {
145330,
},
["Weak Minded"] = {
145331,
148440,
},
["Gather Brew"] = {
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
["Razor Hill - 5.4 - Attack Training Dummy"] = {
145364,
},
["Draka Exposition 2"] = {
145368,
},
["Razor Hill - 5.4 - Attack Archery Dummy"] = {
145372,
},
["Resolute Spirit"] = {
145374,
},
["Wind Strike"] = {
145375,
262117,
},
["Erupting Water"] = {
145377,
},
["Item - Shaman T16 Restoration 2P Bonus"] = {
145378,
},
["Nature's Barrier"] = {
145379,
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
198156,
373861,
373862,
377826,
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
["Call Speedy"] = {
145412,
},
["Call of the Mists"] = {
145430,
},
["Item - Monk T16 Mistweaver 2P Bonus"] = {
145439,
},
["Yu'lon's Barrier"] = {
145441,
},
["Mage Armor"] = {
145442,
164309,
183079,
},
["Item - Monk T16 Mistweaver 4P Bonus"] = {
145449,
},
["Mist Wave"] = {
145450,
149112,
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
145458,
145460,
145461,
255475,
255476,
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
145517,
},
["Ancient Boulder"] = {
145521,
},
["Animated Strike"] = {
145523,
250490,
1238293,
},
["Minor Portal"] = {
145524,
145531,
149564,
},
["Bribe"] = {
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
["Ready to Go!"] = {
145580,
},
["Mote of Fire Infusion"] = {
145582,
},
["Burning Knuckles"] = {
145583,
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
152809,
163111,
163112,
375397,
392217,
392225,
},
["Free Goblin"] = {
145623,
},
["Corruption Chain"] = {
145631,
145653,
},
["Enter Quarantine"] = {
145633,
},
["Burning Lava"] = {
145636,
145673,
353247,
384449,
},
["Magma Sweep"] = {
145642,
155961,
464379,
470165,
},
["Control Powerful Demon"] = {
145646,
},
["Cobra Shot"] = {
145654,
193455,
213829,
240950,
262838,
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
["Prophetic Nova"] = {
145686,
},
["Magma Belch"] = {
145693,
145695,
398461,
398462,
398463,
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
["Draka Exposition 3"] = {
145703,
},
["Gusting Bomb"] = {
145712,
145714,
145715,
145716,
145717,
145718,
},
["Overcharged Laser Fire"] = {
145721,
},
["Glyph of Angels"] = {
145722,
145724,
148275,
},
["Meet Us at Starfall Outpost: Quest Accept Client-Side Scene"] = {
145723,
},
["Scroll of Resurrection"] = {
145728,
442201,
},
["Resistance Totem"] = {
145729,
145730,
145732,
},
["Icy Fear"] = {
145733,
145735,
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
["Spike Mine Detonation"] = {
145752,
145770,
145772,
148506,
148664,
154269,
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
["Vanguard Storm"] = {
145767,
145771,
},
["Quarantine Safety Measures"] = {
145773,
145776,
145779,
},
["Earthen Barrier"] = {
145778,
158708,
171647,
365214,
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
323548,
323549,
324659,
333423,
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
145888,
},
["Overconfidence"] = {
145891,
145893,
145894,
145895,
145897,
361992,
},
["Summon Void Creature"] = {
145901,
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
234113,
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
243111,
243113,
243114,
314309,
},
["Strength of the Stone"] = {
145998,
},
["Deteriorate"] = {
145999,
241549,
243387,
1226272,
},
["Dread Howl"] = {
146002,
},
["BURN"] = {
146006,
},
["Spawn Dead"] = {
146007,
},
["Impending Overconfidence"] = {
146009,
},
["Cosmetic - Chains (Above Base -> Left Hand, Thinner, Straight)"] = {
146013,
},
["Cosmetic - Chains (Above Base -> Right Hand, Thinner, Straight)"] = {
146014,
},
["Fireball of Doom"] = {
146018,
},
["Break Chains"] = {
146026,
149340,
192495,
201375,
222017,
360047,
363186,
},
["Molten Slug"] = {
146028,
147073,
147160,
257641,
284184,
463811,
},
["Forger Crafting"] = {
146030,
},
["Da Bomb"] = {
146033,
},
["Expanded Mind"] = {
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
["Gorehowl"] = {
146058,
},
["Summon Amalgamated Hubris"] = {
146062,
146084,
146086,
146087,
146088,
},
["Blade of the Hundred Steps"] = {
146068,
146081,
},
["Get over here!"] = {
146078,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 2 - 10p Spawn"] = {
146079,
},
["5.4 Tradeskills - Cooking Noodle Cart - Tier 3 - 10p Spawn"] = {
146080,
},
["Hemet's Happy Hunting Grounds: Hemet's Chair & Base Anim Kit"] = {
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
["Staff of Resonating Water"] = {
146098,
146099,
146582,
146679,
},
["Magnetic Stomp"] = {
146107,
},
["The First Axe"] = {
146108,
},
["Catching His Eye: Cordana Felsong at Crossroads Area Trigger Client-Side Scene"] = {
146109,
},
["Summon Essence of Exurotus"] = {
146112,
},
["After Them!: Summon Lokra"] = {
146114,
},
["Summon Essence of Exurotus - Missile"] = {
146115,
},
["Missile Strike"] = {
146119,
},
["Magnetic Crush Visual"] = {
146123,
},
["Self Doubt"] = {
146124,
},
["Catching His Eye: Cordana Felsong at Cave Entrance Area Trigger Client-Side Scene"] = {
146129,
},
["Cosmetic - Fel Fire Channeling Omni"] = {
146130,
},
["Claw of Burning Anger"] = {
146141,
146142,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Grenade Launcher"] = {
146151,
},
["Leafling Crystal"] = {
146156,
146212,
},
["Fel-Cursed"] = {
146161,
146164,
147629,
},
["Umbral Tempest"] = {
146163,
146167,
146170,
},
["Catching His Eye: Event to Khadgar Aura Spacer"] = {
146165,
},
["Unleashing the Fury"] = {
146168,
},
["Frayed"] = {
146179,
},
["Gusting Crane Kick"] = {
146180,
146182,
146185,
},
["Launch Task: Lighting the Way"] = {
146181,
},
["Wrath of the Darkspear"] = {
146184,
},
["Bestial Pride"] = {
146187,
},
["Eminence"] = {
146189,
146190,
216255,
228729,
353584,
},
["Ominous Portents: Vial of Moonwater Blocking Aura"] = {
146192,
},
["Endurance of Niuzao"] = {
146193,
148010,
148958,
},
["Flurry of Xuen"] = {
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
["Essence of Yu'lon"] = {
146197,
146198,
148008,
148954,
440835,
440836,
},
["Spirit of Chi-Ji"] = {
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
["Yu'lon's Bite"] = {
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
1270702,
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
454310,
469460,
1270713,
},
["Create Chestpiece"] = {
146238,
146261,
146270,
289093,
289094,
289095,
289145,
289146,
289147,
400668,
421761,
424326,
1270715,
},
["Create Gloves"] = {
146239,
146263,
146271,
146279,
400682,
421758,
1270712,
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
["Create Leggings"] = {
146241,
146265,
146273,
146281,
400671,
421764,
1270708,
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
240433,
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
243301,
252883,
254781,
400686,
421773,
1270706,
},
["Outrage"] = {
146245,
253385,
261777,
261778,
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
1270714,
},
["Overcharged Missile Death"] = {
146248,
},
["Path of Blossoms"] = {
146253,
146255,
146256,
146257,
},
["Fatal Strikes"] = {
146254,
},
["Moving Target: Summon Lokra"] = {
146258,
},
["Create Robes"] = {
146278,
230490,
},
["Poison Pollen"] = {
146284,
170901,
},
["Cruelty"] = {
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
["Mass Paralysis"] = {
146289,
},
["Caustic Pollen"] = {
146290,
146291,
},
["Cruel"] = {
146293,
},
["Celestial Celerity"] = {
146296,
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
["Dextrous"] = {
146308,
},
["Restless Agility"] = {
146310,
},
["Celestial Master"] = {
146312,
},
["Titanic Restoration"] = {
146314,
},
["Just War"] = {
146319,
},
["Inward Contemplation"] = {
146323,
},
["Cutter Laser Target"] = {
146325,
},
["Soporific Pollen"] = {
146328,
},
["Void Creature Summon Periodic Visual Effect"] = {
146334,
146336,
146337,
},
["Paralytic Pollen"] = {
146335,
},
["Mesmerizing Pollen"] = {
146340,
},
["Superheated Crawler Mine"] = {
146342,
},
["Defensive Maneuvers"] = {
146344,
},
["Catch Grain"] = {
146349,
},
["Hallucinogenic Pollen"] = {
146350,
146353,
},
["Void Weapon"] = {
146351,
},
["Carrying Grain"] = {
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
["Deathdealer"] = {
146373,
146374,
146375,
146376,
146377,
200846,
},
["Deathdealer Turret Control Periodic"] = {
146378,
},
["Summon Deactivated Deathdealer Turret"] = {
146381,
},
["Demon Interrogation"] = {
146382,
188048,
189730,
},
["5.4 - Cooking - Noodle Cart - Lin Chao-Wei - Spawn Spell"] = {
146383,
},
["Timeless Nutriment"] = {
146385,
146426,
146492,
146493,
},
["Emote State - Bow"] = {
146388,
},
["Tactician"] = {
146395,
184783,
199854,
},
["Wait on Customer"] = {
146396,
147457,
},
["Legendary Finale"] = {
146397,
146816,
},
["Select Seat"] = {
146398,
},
["Seat Available"] = {
146399,
},
["Set Up Game"] = {
146403,
},
["Spawn Seat"] = {
146405,
},
["Disintegration"] = {
146406,
166002,
285060,
352833,
1251649,
},
["Summon Goretusk"] = {
146407,
},
["Elekk Crush"] = {
146410,
151110,
},
["Thunderfall: Summon Lokra Guardian"] = {
146412,
},
["Thunderfall: Lokra Guardian"] = {
146413,
},
["Kata Strike"] = {
146415,
146416,
},
["Summon Activated Deathdealer Turret"] = {
146418,
},
["Vial of Moon Water"] = {
146419,
},
["Scripture of Elune"] = {
146420,
},
["Make Noodle Soup"] = {
146421,
442972,
442973,
},
["Make Dragon's Nest Noodle Soup"] = {
146422,
442974,
442975,
},
["Make Pandaren Treasures Noodle Soup"] = {
146423,
442976,
442977,
},
["Noodle Stand"] = {
146424,
},
["Start Working"] = {
146425,
147574,
},
["Essence of Wrathion"] = {
146428,
},
["Battle Pet - Spectral"] = {
146429,
},
["Get In Line"] = {
146434,
},
["Ominous Portents: Moon Water Stacks"] = {
146435,
},
["Ominous Portents: Scripture Activator"] = {
146439,
},
["Dragon's Nest Noodle Soup"] = {
146441,
},
["Pandaren Treasures Noodle Soup"] = {
146442,
},
["Drill-hand Visual"] = {
146447,
173111,
},
["Waiting for Food"] = {
146448,
147408,
},
["Deliver Soup"] = {
146449,
},
["Resonating Amber"] = {
146452,
146454,
146455,
146499,
146502,
},
["Drill Charge"] = {
146456,
146459,
146460,
146461,
},
["Clear Queue"] = {
146467,
},
["Ominous Portents: Master Aura"] = {
146468,
},
["Drillstorm"] = {
146469,
146470,
146476,
146479,
},
["Eating Noodle Soup"] = {
146472,
},
["Eating Dragon's Nest Noodle Soup"] = {
146473,
},
["Eating Pandaren Treasures Noodle Soup"] = {
146474,
},
["Dark Ascendancy"] = {
146480,
},
["Fissure Shock"] = {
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
["Siege Gate"] = {
146487,
},
["Anti-Air Cannon"] = {
146488,
147514,
276150,
276151,
276248,
451006,
451781,
},
["Smoldering Spores"] = {
146494,
},
["Sprite Ward"] = {
146495,
146496,
},
["Impatient"] = {
146497,
422415,
422417,
422430,
422432,
},
["Amber Growth"] = {
146501,
},
["Annihilation"] = {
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
1232651,
},
["Waiting in Line"] = {
146506,
147401,
},
["Return From Darkness"] = {
146510,
244676,
},
["Amber Blast"] = {
146511,
312095,
312257,
},
["Score Me"] = {
146514,
},
["Tally Score"] = {
146515,
},
["De-Select Customers"] = {
146519,
},
["Clear Food"] = {
146521,
},
["Fel Vomit"] = {
146523,
198446,
198499,
198502,
},
["Karabor Preparation Client Scene"] = {
146524,
},
["Ominous Portents: Scripture 5"] = {
146525,
},
["Indigestion"] = {
146526,
200913,
200914,
200958,
260793,
315215,
},
["Noodle Time"] = {
146528,
},
["Vivisection"] = {
146534,
},
["Obliterating Strike"] = {
146537,
},
["Dark Ascendance"] = {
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
["Moon Phase"] = {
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
["Drums of Rage"] = {
146555,
146613,
},
["Pierce"] = {
146556,
153563,
158560,
191524,
259983,
318813,
319465,
326718,
328285,
341151,
344984,
384134,
429531,
429746,
1221850,
1240912,
1325763,
},
["Frozen Thoughts"] = {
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
["Leafling Blade"] = {
146567,
},
["Reverse Cast 1 Damage"] = {
146568,
146569,
158906,
},
["Wave"] = {
146570,
146575,
146664,
148944,
213333,
241841,
402534,
454364,
454368,
454369,
1228429,
},
["Cook"] = {
146571,
146576,
},
["Launch Quest - Frostfire Ridge - Kill Guttra Wolfchew (JP3)"] = {
146579,
},
["Kor'kron Cosmetic (Dead)"] = {
146587,
},
["Skeleton Key"] = {
146589,
148153,
},
["Voidsphere"] = {
146591,
154081,
},
["Void Glaive"] = {
146593,
},
["Sweeping Shadows"] = {
146598,
403528,
403781,
403833,
403846,
407699,
},
["Void Blade"] = {
146601,
455195,
},
["Void Slice"] = {
146602,
146603,
165674,
165677,
458090,
1229037,
},
["Leaking Wheat Ale"] = {
146604,
},
["Arcing Blast"] = {
146607,
146609,
146612,
146637,
389082,
389097,
390597,
},
["Catching His Eye: Quest Abandon"] = {
146608,
},
["Void Daggers"] = {
146610,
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
["Essence of Wrathion (Aura)"] = {
146624,
},
["Void Spike"] = {
146626,
146627,
147113,
373279,
383896,
396895,
420495,
1246215,
},
["Summon Void Wraith"] = {
146630,
212870,
309544,
},
["Empower Void Wraith"] = {
146632,
},
["Shadowdance"] = {
146636,
},
["Crafted Malevolent Gladiator's Medallion of Tenacity"] = {
146638,
},
["Shadowmoonwell: Moonwell State Visual"] = {
146647,
},
["Glyph of the Skeleton"] = {
146652,
148266,
},
["Cosmetic - Chains to Draenor Wolf (Above Base -> Below Chest Blood Front)"] = {
146658,
},
["Glyph of Evaporation"] = {
146662,
148271,
},
["Void Totem"] = {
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
["Void Lash"] = {
146676,
147110,
201680,
265231,
265264,
265268,
267963,
309698,
309702,
309713,
312690,
1252436,
1252437,
1252438,
1282665,
1287943,
1287944,
1287945,
1287946,
},
["Kron'mar: Karg Torturer Dies"] = {
146678,
},
["Throw Spike Mine"] = {
146681,
},
["Laser Gun Targetting"] = {
146683,
146684,
},
["Restart Scenario"] = {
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
["Fly-by Attack"] = {
146689,
},
["Unstable Spark"] = {
146696,
146803,
146820,
146824,
},
["Bottomless Pit"] = {
146701,
146703,
146705,
146793,
},
["Disheartening Laugh"] = {
146707,
},
["Void Crash"] = {
146713,
146714,
153296,
153297,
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
418318,
418350,
1251754,
1258838,
1260207,
},
["Lokra's Axe Throw"] = {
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
["War Banner"] = {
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
},
["Void Wolf Aura"] = {
146737,
},
["Sniped!"] = {
146743,
},
["Shoot Me!"] = {
146745,
},
["Monument Clean Up"] = {
146746,
},
["Thunderfall: Summon Karg Rescued Actor"] = {
146749,
},
["Electric Pulse"] = {
146759,
154335,
154345,
},
["Thunderfall: Summon Karg Guardian"] = {
146766,
},
["Crusher's Call"] = {
146769,
146775,
146778,
146780,
},
["Thunderfall: Karg Guardian"] = {
146777,
},
["Summon Shadow Terror"] = {
146796,
155850,
},
["Skull Cracker"] = {
146797,
146848,
398749,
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
["Aura of Pride"] = {
146817,
146818,
},
["Lightning Spark"] = {
146821,
470092,
},
["Cursed Wolf: On Death or Combat Return"] = {
146838,
},
["Ogre holding Wolf ( JP3)"] = {
146841,
},
["Shattering Cleave"] = {
146849,
},
["Kron'mar: Dead w/ Throwing Axe"] = {
146851,
},
["Kron'mar: See Karg Torturer Dead"] = {
146858,
},
["Bloody Slash"] = {
146863,
147262,
147263,
147264,
147265,
184382,
465213,
},
["Shadow Stalk"] = {
146864,
150470,
171126,
232060,
259632,
},
["Shadow Assault"] = {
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
["Feral Rage"] = {
146874,
273623,
286357,
286358,
1249661,
},
["Kick Flour"] = {
146886,
},
["Immature"] = {
146887,
},
["Summon Immature Kunchong"] = {
146890,
},
["Summon Hungry Kunchong"] = {
146891,
},
["Soul Shards of Summoning: Light Beam"] = {
146894,
},
["Flour Explosion"] = {
146895,
},
["Adam's Ribbon Bug"] = {
146900,
},
["Poison-Tipped Blades"] = {
146902,
},
["Telescope"] = {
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
["Slow and Steady"] = {
146908,
},
["Cosmetic - Chains v2 (Base --> Special 1)"] = {
146914,
},
["Gul'dan's Soul Trap"] = {
146915,
},
["See Celestials at Tree"] = {
146917,
},
["Dash of Spice"] = {
146918,
146919,
147146,
},
["Spawn"] = {
146920,
157767,
158131,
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
227298,
236170,
236172,
236193,
236215,
237834,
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
272000,
272048,
272943,
273011,
274184,
276853,
278885,
279780,
279784,
281864,
281865,
284396,
288500,
289567,
291603,
292146,
303204,
319739,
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
336565,
336589,
337226,
338326,
339337,
339611,
340614,
342642,
343544,
343545,
344586,
345664,
349790,
350519,
350613,
350662,
350663,
350664,
350666,
350668,
350669,
350670,
350807,
351191,
351347,
351592,
351610,
351616,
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
369511,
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
447109,
450171,
458024,
462125,
471283,
473382,
1219465,
1225048,
1225049,
1225052,
1225053,
1231121,
1232899,
1234346,
1237370,
1237821,
1237982,
1238820,
1238823,
1253944,
1257108,
1282597,
1282926,
1283765,
1283768,
1292394,
1294259,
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
1331350,
1331352,
},
["Accelerated Balanced Trillium Ingot"] = {
146921,
},
["Accelerated Hardened Magnificent Hide"] = {
146923,
},
["Accelerated Celestial Cloth"] = {
146925,
},
["Echo of Y'shaarj"] = {
146926,
},
["Stack of Books"] = {
146928,
},
["Enduring Elixir of Wisdom"] = {
146929,
146939,
},
["Skunky Froth"] = {
146940,
},
["Frostfire Ridge - Grimfrost Garrison - Wounded Ogre - JP3"] = {
146942,
},
["Ooze Spawn"] = {
146944,
146949,
147141,
147166,
302536,
},
["Light's Revocation"] = {
146956,
},
["Glyph of Pillar of Light"] = {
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
["Glyph of the Weaponmaster"] = {
146974,
148292,
},
["Glyph of the Unbound Elemental"] = {
146976,
148270,
},
["Echo of Y'Shaarj: Clean Up"] = {
146980,
},
["The Klaxxi Paragons"] = {
146983,
},
["Enter Realm of Garrosh"] = {
146984,
146985,
},
["Phase Four Transform"] = {
146987,
},
["Instakill Ooze"] = {
146990,
},
["Flames of Galakrond"] = {
146991,
146992,
147029,
147068,
148778,
},
["Serrated Cleave"] = {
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
["Forging Gul'dan's Soul Trap"] = {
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
["Manifest Rage"] = {
147011,
},
["Manifestation of Rage"] = {
147013,
147035,
},
["Cave-in: Summon Canh Silentsky"] = {
147016,
},
["Canh's Treasure"] = {
147020,
},
["Rushing Waters"] = {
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
["Rocket Rampage"] = {
147026,
147027,
147030,
147031,
},
["Leafy Explosion"] = {
147037,
},
["Berzerker Blaze"] = {
147038,
147588,
},
["Pulsing Flames"] = {
147042,
147043,
370410,
437965,
},
["Tomb Summon"] = {
147044,
},
["Dark Communion"] = {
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
["Fire Unstable Iron Star"] = {
147047,
},
["Iron Star Crater"] = {
147048,
},
["Wind Lash"] = {
147051,
},
["Fire Iron Star"] = {
147053,
},
["Singing Crystal"] = {
147055,
},
["Stormblast"] = {
147056,
319930,
390287,
470466,
},
["Glyph of Inspired Hymns"] = {
147065,
147072,
148278,
},
["Rushing Streams"] = {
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
["Burst of Anger"] = {
147082,
},
["Lesser Sha Residue"] = {
147083,
},
["Massive Weapon"] = {
147085,
147086,
},
["Void Shock"] = {
147089,
165702,
1246862,
},
["Living Clay Bolt"] = {
147092,
149170,
},
["Start Siege Engineer Wing Intro"] = {
147094,
148571,
},
["Magma Crash"] = {
147097,
147101,
151386,
151387,
},
["Centrifuge NYI"] = {
147098,
147099,
},
["Earth Slash"] = {
147103,
174769,
184027,
},
["Stonebolt"] = {
147104,
149368,
149369,
151018,
151019,
219091,
300439,
411958,
412285,
416254,
416256,
416257,
416258,
},
["Imperial Order"] = {
147106,
},
["Stone Shield"] = {
147107,
175163,
175164,
424893,
},
["The Dark is Rising"] = {
147108,
},
["Complete Quest - Frostfire Ridge - Kill [Named Leader] (JP3)"] = {
147109,
},
["Break Bottle"] = {
147111,
},
["Stone Shield Shatter"] = {
147112,
},
["Bottle Break"] = {
147114,
},
["Lava Pillar"] = {
147115,
147116,
},
["Brawling"] = {
147117,
401573,
},
["Primal Bloodlust"] = {
147118,
173526,
174561,
},
["Face"] = {
147119,
},
["Call Bombardment"] = {
147120,
},
["Ping Bottle"] = {
147121,
},
["Lil' Bling"] = {
147124,
},
["Summon Sylene"] = {
147128,
},
["Dread Ship Cosmetic"] = {
147137,
},
["Launch Quest Free the Frostwolves (JP3)"] = {
147142,
},
["Breaking Chain"] = {
147145,
},
["Unstable Iron Star"] = {
147148,
147173,
147177,
147179,
},
["Wrathion Scream"] = {
147149,
},
["Shadowmoon Glider Blaster Test"] = {
147150,
147151,
},
["Dsah of Spice"] = {
147152,
},
["Lesser Purified Residue"] = {
147155,
},
["Hungry Like The Wolf"] = {
147159,
},
["Health Watcher"] = {
147163,
},
["Why Do We Fight?"] = {
147165,
},
["See Wrathion Tantrum"] = {
147168,
},
["Crashing Waves"] = {
147169,
186540,
186543,
228853,
228869,
302622,
302623,
417365,
1253090,
},
["Piercing Song"] = {
147170,
},
["Playful Water Toss"] = {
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
["Swirl Zone"] = {
147184,
},
["Rift of Corruption"] = {
147186,
147199,
147205,
147210,
147211,
},
["Call Gunship"] = {
147187,
},
["Swirl Zone SE"] = {
147189,
},
["Swirl Zone SW"] = {
147191,
},
["Noodle Time Intro"] = {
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
["Book of the Ages"] = {
147226,
},
["Wisdom of the Ages"] = {
147227,
147228,
243877,
},
["Enable Unit Frame"] = {
147233,
177629,
177630,
177631,
178310,
178311,
220669,
},
["Malicious Blast"] = {
147235,
},
["Malicious Energy"] = {
147236,
},
["Cloudstrike"] = {
147277,
},
["Cloudstrike Family Helm"] = {
147278,
},
["Spirit Ward"] = {
147279,
1294330,
1306737,
},
["Time-Lost Wisdom"] = {
147280,
},
["Fortitude of Niuzao"] = {
147281,
440832,
440838,
},
["Wisdom of Yu'lon"] = {
147282,
},
["Chi-Ji's Hope"] = {
147283,
},
["Xuen's Strength"] = {
147284,
},
["Ordos' Burning Sacrifice"] = {
147285,
},
["Issuing a Challenge"] = {
147286,
},
["Volatile Amber Globule"] = {
147287,
147292,
},
["Huge Fangs"] = {
147288,
147291,
},
["Huge Fang"] = {
147289,
147290,
167429,
},
["Summon Fading Breath"] = {
147295,
147296,
},
["Wastes Rockworm: Submerge Aura"] = {
147298,
},
["Comsetic - Attack Unarmed w/Breath Blood Impact"] = {
147299,
},
["Blood Frenzied"] = {
147300,
149336,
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
["Windfeather"] = {
147306,
148521,
},
["Healing Song"] = {
147309,
},
["Lava Shot"] = {
147311,
},
["Strip See Invis - TONG"] = {
147315,
},
["Blaze of Glory Explosion"] = {
147316,
149332,
},
["In a Tower"] = {
147317,
},
["Ping Tong"] = {
147318,
},
["Crushing Fear"] = {
147319,
147320,
147324,
147325,
147326,
147327,
257930,
},
["Selection Box"] = {
147330,
},
["Cosmetic - Green Cat Mark State"] = {
147334,
},
["Furious Splash"] = {
147335,
},
["Ultimate Despair"] = {
147341,
147342,
},
["Burden of Eternity"] = {
147343,
},
["Rain of Skunky Ale"] = {
147346,
147347,
147348,
},
["Corrupted Water"] = {
147351,
},
["Timeless Agility"] = {
147355,
},
["Ping Tong 02"] = {
147356,
},
["Timeless Intellect"] = {
147357,
},
["Water Elemental Glyph Transform"] = {
147358,
},
["Timeless Strength"] = {
147359,
},
["Tray Flip"] = {
147360,
},
["Timeless Stamina"] = {
147361,
},
["Reverse Mirror Image Aura"] = {
147366,
},
["Weaponmaster"] = {
147367,
148114,
193536,
193537,
},
["Iron Fur"] = {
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
["Debilitation"] = {
147383,
172140,
},
["Collapsing Rift"] = {
147388,
210688,
210750,
306987,
},
["The Sleeper Has Awakened: Ground Rumble Controller"] = {
147397,
},
["The Sleeper Has Awakened: Ground Rumble Effect"] = {
147399,
},
["Bite Morsel"] = {
147400,
},
["Elixir of Wandering Spirits"] = {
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
["Naaru's Glory"] = {
147414,
147428,
147432,
147443,
147491,
147504,
149805,
},
["One with Nature"] = {
147420,
},
["Create Class Helm"] = {
147433,
147434,
147435,
},
["Eye Need That: Ogzor's Soul Ribbons"] = {
147436,
},
["Blood of Y'Shaarj"] = {
147437,
147554,
},
["Bubble Popper"] = {
147445,
},
["Spiritfire Bolt"] = {
147446,
},
["Bale Strike"] = {
147447,
261823,
},
["Spiritflame Strike"] = {
147448,
},
["The Crumble Bundle"] = {
147453,
},
["The Crumble Bundle - Clean-Up"] = {
147455,
},
["Jadeflame Strike"] = {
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
["Dew of Eternal Morning"] = {
147476,
147482,
},
["Giant-felling Cleave"] = {
147477,
},
["Destroying"] = {
147478,
167955,
167956,
176407,
180381,
180382,
181151,
189251,
190350,
192511,
194107,
194308,
195216,
195481,
198739,
198740,
198741,
209778,
209779,
217794,
217795,
219041,
219058,
219970,
220087,
221586,
228208,
229717,
229864,
229880,
230493,
231204,
231458,
232668,
232677,
232678,
232680,
232682,
232683,
233643,
233644,
233965,
234038,
234076,
234077,
234078,
234528,
235714,
235817,
236562,
236719,
237142,
237548,
239431,
240091,
240774,
246188,
246276,
247868,
247869,
247873,
248308,
248311,
248314,
248478,
248483,
250484,
250491,
251290,
252470,
252662,
253071,
253090,
253514,
253515,
254279,
254380,
258780,
259064,
259486,
260602,
263347,
264369,
266506,
268505,
272460,
272632,
272633,
274044,
274326,
274349,
275044,
277912,
278167,
278226,
282184,
282365,
282565,
282719,
284905,
287689,
291891,
294724,
295296,
297265,
298865,
298867,
300057,
301671,
306394,
307631,
308099,
308651,
309013,
311262,
312039,
312040,
312044,
313200,
313201,
313203,
314067,
315618,
316625,
319397,
320647,
321523,
322210,
322750,
323779,
325833,
326556,
326930,
326938,
328201,
330544,
330598,
330600,
330602,
332275,
332576,
332594,
333141,
333146,
333148,
334309,
334661,
335237,
335404,
335480,
336155,
341398,
341697,
341787,
344159,
345351,
346374,
347129,
350392,
353974,
354733,
360200,
360216,
364084,
364189,
366204,
367661,
369260,
369607,
370683,
371378,
371784,
373153,
373287,
373699,
375268,
375297,
375302,
375337,
376008,
376066,
376980,
377611,
398740,
398742,
400139,
401171,
407379,
407486,
408589,
410868,
412224,
412268,
412438,
412559,
414650,
417539,
417611,
418298,
419544,
426472,
428224,
428452,
430919,
433835,
434520,
438327,
438472,
442385,
443795,
444481,
444482,
452511,
453284,
458912,
459345,
461229,
463207,
1213200,
1219026,
1221139,
1223358,
1223360,
1226057,
1226819,
1226820,
1233177,
1233920,
1236850,
1237359,
1242167,
1242170,
1244179,
1246720,
1247988,
1250939,
1252430,
1253092,
1254741,
1258815,
1261372,
1262699,
1265897,
1271947,
1272315,
1279786,
1285962,
1286543,
1286601,
1286618,
1289573,
1291665,
1292548,
1294650,
1294873,
1295766,
1295791,
1296740,
1297019,
1302053,
},
["Gul'var Chain Victim: Fel Chain to Left Hand"] = {
147480,
},
["Healing Rain Visual"] = {
147490,
290646,
383343,
383345,
},
["Ghostly Void"] = {
147495,
},
["Trial Success"] = {
147499,
207918,
},
["Cosmetic - Burrow Earth Brown Missile V2 State"] = {
147505,
},
["Frostwolf Battle Standard"] = {
147507,
148884,
},
["The Sleeper Has Awakened: Cho'gall Area Trigger 2 Dummy to Cho'gall"] = {
147508,
},
["Tumble"] = {
147518,
363966,
364069,
},
["Magma Torrent"] = {
147524,
147755,
147774,
},
["Depth Charge"] = {
147529,
147594,
147599,
182706,
182707,
182708,
182709,
207002,
207003,
207040,
289036,
309021,
},
["Goren Fang"] = {
147530,
},
["Fang Strike"] = {
147533,
1301405,
},
["Teleport Corpse"] = {
147534,
147536,
340847,
345378,
},
["Summon Vindicator Erryl"] = {
147548,
},
["Binding of the Earth"] = {
147549,
},
["Test Flak Cannon"] = {
147550,
},
["Puke"] = {
147551,
148252,
156411,
260200,
287030,
},
["Y'Shaarj Touched"] = {
147553,
},
["Great Wrath"] = {
147562,
},
["Sun Worship"] = {
147565,
},
["Summon Blood of Y'Shaarj"] = {
147566,
147567,
},
["Felling Strike"] = {
147580,
},
["Ping Self 02"] = {
147593,
},
["Stormcrow"] = {
147595,
},
["Shadowmoon Intro: Rope Visual"] = {
147596,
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
147602,
243596,
244202,
446434,
1218468,
1219499,
1254486,
},
["Unlocking Sunken Treasure"] = {
147604,
},
["Wrecking Ball"] = {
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
432457,
1213845,
1213848,
},
["Berzerker Blaze Explosion"] = {
147611,
},
["Makeshift Harpoon Gun"] = {
147612,
},
["Runnin' Sucks"] = {
147614,
147615,
},
["Mod Speed -80%"] = {
147616,
},
["Mod Damage Done 100%"] = {
147617,
},
["Frozen Power"] = {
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
["Pressure Plate"] = {
147626,
147639,
193274,
197157,
},
["Gwarrr!"] = {
147628,
},
["Giantslayer's Trophy"] = {
147630,
147750,
147751,
147753,
},
["Cursed Diving Helmet"] = {
147636,
},
["Ogre Ragebrew"] = {
147637,
147663,
},
["Reaping Whirlwind"] = {
147642,
},
["Cursed Swabby Helmet"] = {
147643,
},
["Reaper"] = {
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
["Rending Swipe"] = {
147646,
158453,
244835,
251794,
340619,
373947,
},
["Grasp of Y'Shaarj"] = {
147647,
147648,
},
["Defensive Leap"] = {
147650,
218953,
},
["Greater Swipe"] = {
147652,
147653,
174776,
},
["Toxic Skin"] = {
147654,
},
["Gulp Frog Toxin"] = {
147655,
147656,
},
["Arkonite Crystal On"] = {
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
["Eternity's Embrace"] = {
147676,
147677,
147678,
147686,
147687,
},
["All is Revealed: Play Scene"] = {
147679,
},
["Release Lever Locked"] = {
147680,
},
["Oath of Guardianship"] = {
147682,
},
["Defensive Shield"] = {
147689,
201319,
},
["Release Lever Unlocked"] = {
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
["Blazing Cleave"] = {
147702,
},
["Fiery Charge"] = {
147704,
157347,
157402,
175377,
},
["Rain of Frogs"] = {
147709,
147745,
},
["Cloak Reveal - Xuen"] = {
147710,
},
["Curse of Venom"] = {
147711,
},
["Blackflame Fury"] = {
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
["Falling Flames"] = {
147723,
147724,
147725,
147726,
},
["Crunches"] = {
147727,
},
["Severed Crimsonscale Head"] = {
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
["Frostbrand"] = {
147732,
295576,
295577,
},
["Malicious Energy Explosion"] = {
147733,
},
["All is Revealed: Client-Side Scene Complete 01"] = {
147734,
},
["Memory Stone"] = {
147737,
147738,
147742,
147743,
166944,
166950,
166958,
166960,
},
["Bound Y'Shaarj Power"] = {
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
["Renewing Mists"] = {
147769,
},
["Cloak Reveal"] = {
147771,
},
["Break the Circle: Task Launcher"] = {
147773,
},
["Glyph of the Sha"] = {
147776,
148276,
},
["Timeless Rapids"] = {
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
["Glyph of Spirit Raptors"] = {
147783,
148281,
},
["Glyph of Lingering Ancestors"] = {
147784,
148282,
},
["See Wrathion's Flunkies in Tavern"] = {
147793,
},
["See Wrathion's Looted Hoard in Tavern"] = {
147795,
},
["Dummy Trap Spell"] = {
147796,
},
["Frosty State"] = {
147801,
},
["Murky Cloud"] = {
147805,
147807,
},
["Time Rift"] = {
147812,
147840,
409045,
},
["Time Lock"] = {
147813,
147841,
203957,
232636,
375500,
375604,
375616,
417866,
419163,
424609,
},
["Activating"] = {
147814,
158367,
163966,
170517,
170734,
179491,
179537,
192644,
203356,
207281,
207791,
207792,
220037,
229027,
229032,
229813,
234165,
234869,
235221,
236325,
240423,
243531,
243533,
243534,
245358,
245757,
246792,
246843,
250718,
251359,
253052,
256667,
260036,
263971,
266245,
266252,
266253,
266256,
266257,
271301,
276857,
277995,
291222,
291368,
292385,
292581,
292633,
292636,
292958,
296627,
296687,
301073,
302513,
302624,
306020,
308315,
308707,
308964,
309460,
312743,
313352,
313387,
313389,
315131,
315622,
315633,
321865,
324649,
325341,
327895,
327912,
334267,
335664,
337259,
337529,
339419,
341317,
341330,
341392,
343768,
344627,
344632,
346385,
346386,
346395,
349172,
349180,
349190,
349332,
351059,
351391,
351760,
353449,
355419,
355676,
359228,
359244,
359930,
360910,
361753,
362219,
362525,
368633,
368777,
370576,
374417,
374591,
374913,
376735,
383510,
383526,
383893,
383894,
384448,
386198,
389353,
390961,
392577,
398709,
400982,
401363,
401475,
411397,
429955,
432034,
432094,
434044,
441376,
443459,
446145,
461425,
464046,
466709,
466718,
466726,
470918,
472247,
1219620,
1221144,
1223730,
1224803,
1224806,
1224807,
1227524,
1230146,
1230147,
1230150,
1230154,
1233198,
1239563,
1239586,
1239588,
1239591,
1239592,
1239625,
1239626,
1239627,
1239628,
1239633,
1240767,
1240768,
1247655,
1249106,
1250409,
1250416,
1253199,
1276940,
1281880,
1281881,
1281882,
1286596,
1288951,
1289427,
1297586,
1310572,
},
["Muzzle Spray"] = {
147823,
147824,
147825,
147830,
},
["Storm Blossom"] = {
147827,
147828,
147829,
},
["Attack Thrall"] = {
147831,
},
["Watery Asphyxiation"] = {
147834,
},
["Burn Frostwolf Bodies (Self)"] = {
147835,
},
["Gushing Maw"] = {
147843,
147844,
},
["The Master of Disguise: Hat 1"] = {
147860,
},
["Karabor Scene - Draenei Attack Tank 01"] = {
147862,
},
["Adrenaline Bomb"] = {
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
["White-Hot"] = {
147885,
},
["End Area Aura"] = {
147890,
},
["Attack Garrosh"] = {
147892,
},
["Ruby Bolt"] = {
147896,
},
["The Most Complicated Bomb in the World"] = {
147897,
147916,
},
["Glyph of Shifted Appearances"] = {
147898,
},
["Defend Against Thrall"] = {
147899,
},
["Raptor Transform"] = {
147908,
224845,
},
["Ancestor Visual"] = {
147943,
},
["Wrecking Ball Visual"] = {
147946,
},
["Skeleton"] = {
147963,
306811,
306813,
},
["Got the Bomb"] = {
147966,
},
["Unbound Elemental"] = {
147970,
},
["Evaporation"] = {
147971,
},
["Pillar of Light"] = {
147974,
381291,
1258597,
1273074,
},
["Vampiric Frenzy"] = {
147977,
147978,
147980,
147981,
},
["Despawn Spirit Cat"] = {
147982,
},
["Rune of Ascendancy"] = {
147983,
},
["Curious Bronze Timepiece"] = {
147985,
147988,
},
["Pull Lever"] = {
147986,
195273,
353090,
},
["Lightning Chain"] = {
147987,
1258400,
1258504,
},
["Riot"] = {
147989,
},
["Rifle Shot"] = {
147990,
148309,
153974,
159085,
170121,
174412,
},
["Boom Shot"] = {
147991,
279507,
280473,
280476,
},
["Room is Upset"] = {
147992,
},
["Room is Less Upset"] = {
147993,
},
["Kill Jailers"] = {
147994,
},
["Interrupt Channeling"] = {
147995,
},
["Conjure Flarecore Golem"] = {
148001,
},
["Greater Pyroblast"] = {
148002,
203286,
255998,
295231,
450421,
},
["Blazing Blow"] = {
148003,
},
["Conjure Eternal Kiln"] = {
148004,
},
["Kilnfire"] = {
148005,
},
["Dragon's Cleave"] = {
148025,
},
["Summon Dread Ship Vazuvius"] = {
148026,
},
["Albatross Charge"] = {
148027,
},
["Albatross Ride Trigger"] = {
148028,
},
["Screeching Howl"] = {
148029,
236594,
260409,
265534,
},
["Knocked Over"] = {
148030,
},
["Barrier of Faith"] = {
148039,
388536,
395180,
},
["Sacred Shield Overridde (Holy)"] = {
148040,
},
["Banter"] = {
148041,
148042,
188368,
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
["Holding a Rat"] = {
148057,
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
148551,
},
["Skunky Alemental"] = {
148063,
},
["Skywisp Moth"] = {
148065,
},
["Spineclaw Crab"] = {
148066,
},
["Gulp Froglet"] = {
148067,
},
["Ashwing Moth"] = {
148068,
},
["Flamering Moth"] = {
148069,
},
["Malnourished"] = {
148072,
},
["Inspired Hymns"] = {
148074,
},
["Cursed Grave"] = {
148078,
},
["Spirit Raptors"] = {
148079,
},
["Lingering Ancestors"] = {
148080,
},
["Healing Spray"] = {
148085,
},
["Ghost Skeleton Pirate"] = {
148086,
},
["Wolf Pup Leash"] = {
148089,
},
["Summon Genest Visual"] = {
148093,
},
["Cosmetic - Flies (Base, Forward/Up 0.5 yds)"] = {
148094,
},
["Elemental Familiar"] = {
148098,
148101,
},
["Ogre Carrying Logs"] = {
148102,
},
["Summon Elemental Familiar"] = {
148118,
},
["Tower Strength"] = {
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
["Axed"] = {
148127,
148436,
149676,
149677,
},
["A Timeless Question Kill Credit"] = {
148129,
},
["Crushing Swipe"] = {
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
239453,
239944,
243347,
244538,
297309,
310302,
337389,
},
["Envenomed Shadowstep"] = {
148141,
},
["Ashwing Moth Visual (DNT)"] = {
148142,
},
["Player Farm - Reverse Cast Summon Squatting Virmen"] = {
148151,
},
["Lava Extrusion"] = {
148160,
148161,
207296,
207298,
},
["Lingering Essence of the Crane"] = {
148162,
},
["Marcio's Test Live Update [DNL]"] = {
148163,
},
["Skull Eyes"] = {
148167,
},
["Slag Bolt"] = {
148169,
207315,
},
["Ghost Pirate"] = {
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
["Cancel Taxi"] = {
148194,
},
["Karabor Scene - Elekk Stampede 01"] = {
148195,
},
["Lava Explosion"] = {
148205,
152832,
406161,
407636,
408855,
},
["\"Dapper Gentleman\""] = {
148206,
},
["Ordon Cosmetic Aura"] = {
148209,
},
["Orc Carrying Crate"] = {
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
["Desecrated Arrows"] = {
148231,
148239,
},
["Throw Crate"] = {
148236,
148237,
148358,
152169,
163691,
163697,
171193,
171569,
171570,
175435,
183459,
183460,
183464,
211959,
240088,
286786,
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
["Queasiness"] = {
148247,
},
["Effective Team"] = {
148248,
148249,
},
["Cry! Cry! Cry!"] = {
148251,
},
["Frostfire Ridge - Grimfrost Hill - Ogre Wolf Spawn (JP3)"] = {
148297,
},
["Event - AO - Big Jump Aura"] = {
148306,
},
["Bashing"] = {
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
["Mega Snail vs. Giant Dinosaur"] = {
148348,
148353,
148355,
},
["Punish Slave"] = {
148349,
},
["Drakefire"] = {
148351,
148352,
148560,
},
["Bloody"] = {
148354,
150103,
167741,
167746,
},
["Bloodsplat"] = {
148356,
},
["Orc Carrying Rock"] = {
148357,
},
["Cosmetic - Druid Morph w/ Cast"] = {
148360,
},
["Mask of Anger"] = {
148361,
},
["Cosmetic Missile"] = {
148364,
160886,
},
["Mask of Fear"] = {
148366,
270455,
270456,
},
["Mask of Hatred"] = {
148367,
},
["Mask of Violence"] = {
148368,
},
["Celestial Defender"] = {
148369,
149228,
149229,
},
["Windreaver Technique"] = {
148370,
148371,
},
["Bonkers"] = {
148373,
},
["Battle Pet - Bonkers"] = {
148374,
},
["Brutal Hemorrhage"] = {
148375,
},
["Censer of Eternal Agony"] = {
148385,
},
["Black Ash"] = {
148386,
},
["Fire-Keeper's Oath"] = {
148387,
},
["White Ash"] = {
148388,
},
["Throw Wolf Dummy Spell (Jp3)"] = {
148389,
},
["Premeditated Slaughter"] = {
148391,
148397,
148423,
148426,
},
["Spawn of Galakras"] = {
148392,
},
["Kor'kron War Wolf"] = {
148396,
},
["Censure of Eternal Agony"] = {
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
["Aid"] = {
148414,
},
["Leave Party"] = {
148416,
},
["Kor'kron Juggernaut"] = {
148417,
},
["Next Hat"] = {
148419,
},
["Cosmetic - Chain Breaking"] = {
148420,
152335,
},
["Next Chestpiece"] = {
148421,
},
["Next Pants"] = {
148422,
},
["Launch Defense of Karabor"] = {
148425,
160532,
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
["Summon Void Howlers"] = {
148442,
154001,
},
["Living Clay Weapon"] = {
148443,
148444,
},
["Carry Rock"] = {
148445,
149867,
344657,
},
["Winds of Time"] = {
148446,
148447,
},
["Alchemical Mastery"] = {
148448,
148451,
148456,
},
["The Master of Disguise: Credit"] = {
148454,
},
["Iron Juggernaut Death"] = {
148459,
},
["Obsidian Embrace"] = {
148461,
},
["Raging Soul"] = {
148463,
},
["Summon Slag Elemental"] = {
148464,
},
["Slag Elemental Spawn"] = {
148465,
},
["Thundering Onyx Cloud Serpent"] = {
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
["Shattered Armor"] = {
148510,
},
["Win"] = {
148512,
302285,
304097,
404560,
423796,
1221275,
246910,
247202,
298477,
298566,
298596,
298597,
298656,
298658,
298660,
298662,
298664,
298666,
300497,
300861,
300928,
},
["Molten Fist"] = {
148517,
148518,
},
["Jade Mist"] = {
148523,
240761,
},
["Flak Cannon"] = {
148524,
},
["Faintly-Glowing Herb"] = {
148525,
},
["Sticky Silk"] = {
148526,
1226913,
1226915,
1227035,
1227036,
1231692,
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
["Land Trigger"] = {
148531,
148532,
},
["Molten Word of Ordos"] = {
148533,
},
["Ordon Death Chime"] = {
148534,
148535,
148536,
},
["Falling Flame"] = {
148537,
},
["Blackflame Daggers"] = {
148538,
},
["Rain Storm"] = {
148539,
148543,
272538,
385909,
434285,
434288,
434289,
1250268,
},
["Snow Storm"] = {
148540,
148544,
385914,
},
["Sunset"] = {
148541,
148546,
232549,
},
["Ash Storm"] = {
148542,
148545,
422142,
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
["Golden Moss Effect 3"] = {
148555,
},
["Golden Moss Effect 2"] = {
148556,
},
["Golden Moss Effect"] = {
148557,
},
["Golden Moss"] = {
148558,
},
["Golden Moss Effect 4"] = {
148559,
},
["Spectral Grog"] = {
148563,
148564,
148565,
},
["Remove Saurfang RP Axe"] = {
148566,
},
["Rotten Little Helper"] = {
148567,
},
["Shredding Blast"] = {
148572,
148575,
148576,
},
["Heartbeat Sound"] = {
148574,
148591,
},
["Using Flyer Controller"] = {
148577,
},
["Afterburners"] = {
148579,
},
["_JKL Blink Trail Missile Test"] = {
148580,
},
["Rocket Attack"] = {
148581,
283905,
298427,
298754,
298763,
302234,
302235,
456725,
},
["Jade Tempest"] = {
148582,
148583,
},
["Skunky Suds"] = {
148584,
148585,
148586,
},
["Faulty Mutation"] = {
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
["Opening Shredder Crate"] = {
148595,
},
["Barnacle Crew Despawn Aura"] = {
148596,
},
["Summon Crew of the Barnacle"] = {
148597,
},
["Kovok Swarm"] = {
148598,
},
["Barnacle Crew Despawn"] = {
148599,
},
["Shadowmoon Orc Disguise"] = {
148600,
148601,
150455,
150456,
},
["Summon Void Wolf"] = {
148602,
159125,
159138,
178707,
},
["Hammer Aura"] = {
148603,
},
["We Ride For Vengeance"] = {
148604,
},
["Dis Hammer"] = {
148606,
148802,
},
["Mount Shredder"] = {
148607,
149284,
},
["Dat Hammer"] = {
148609,
148800,
},
["Da Fif Hammer"] = {
148613,
148757,
148758,
148759,
290485,
290486,
290488,
290489,
},
["Deliver Thurg's Report"] = {
148614,
},
["Start Corrupted Vale Intro"] = {
148615,
},
["Melee Controller"] = {
148617,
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
["Corrupted Vale Cutscene Phase"] = {
148621,
},
["Corrupted Vale Return to Normal Phase"] = {
148622,
},
["Cauterizing Core"] = {
148623,
},
["Use Core"] = {
148624,
},
["Furious Ashhide Mushan"] = {
148626,
},
["Warning Sign"] = {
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
["Shadowmoon Courier"] = {
148659,
},
["Grab Hammers"] = {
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
["Throw Hammers Away"] = {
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
["Sky Lantern"] = {
148684,
},
["We Ride For Vengeance: Begin Intro - Timer"] = {
148686,
},
["We Ride For Vengeance: Begin Intro - Event"] = {
148687,
},
["Summon Kuruna"] = {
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
["Fire Pit"] = {
148718,
},
["Catching His Eye: Cordana Felsong's Warden Chain"] = {
148719,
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
["All is Revealed: Client-Side Scene Complete 02"] = {
148735,
},
["Have a Heart: Chain to Fernus - Left Hand"] = {
148737,
},
["Have a Heart: Chain to Fernus - Right Hand"] = {
148738,
},
["Create Lavalliere"] = {
148740,
},
["Strength in Numbers"] = {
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
["Create Curio"] = {
148746,
},
["Ominous Portents: Play Scene"] = {
148754,
},
["Pheromone Cloud"] = {
148760,
148762,
},
["Complete \"Taking Back What's Ours\" Clean Up"] = {
148766,
},
["Abandon  \"Taking Back What's Ours\" Clean Up"] = {
148769,
},
["Helping Kuruna"] = {
148771,
},
["Golden Glider"] = {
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
["Chaining Cooking"] = {
148791,
},
["Kill Credit: Enter Foreling Forest Kill Credit"] = {
148792,
},
["Chaining Seating"] = {
148793,
},
["Chaining Delivering"] = {
148794,
},
["Dummy to Foreman/Kill Credit for \"A Light In the Dark\""] = {
148796,
},
["War Horn"] = {
148797,
157965,
170909,
178385,
},
["Explosive Lava"] = {
148798,
151579,
305143,
},
["Unholy Shackles"] = {
148799,
326618,
},
["Orc Aggro Trigger"] = {
148801,
},
["Rampaging Strike"] = {
148805,
1251830,
1251893,
1251950,
},
["33% Health"] = {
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
["Shadow Binding"] = {
148816,
172181,
},
["Shadow Chains"] = {
148820,
148821,
158714,
158721,
175292,
},
["Item Dispaly Bug"] = {
148822,
},
["Penalty (Food Went Bad)"] = {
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
["Penalty"] = {
148835,
},
["New Spears"] = {
148836,
},
["Moonstone"] = {
148843,
},
["Chen's Festival Brew"] = {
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
["Shadowy Apparition"] = {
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
["Apple Bucket"] = {
148885,
148886,
302192,
},
["Acrid Storm"] = {
148888,
148889,
148890,
148891,
},
["Using"] = {
148892,
407754,
457472,
},
["Sparkles"] = {
148893,
219574,
284432,
322812,
1237894,
},
["Telescope Scene"] = {
148894,
},
["Extravagant Visions"] = {
148897,
},
["Tenacious"] = {
148899,
474456,
},
["Boulderbolt"] = {
148900,
148902,
148929,
149061,
},
["Vicious"] = {
148903,
},
["Boulderbolt Ride"] = {
148905,
},
["Toxic Power"] = {
148906,
1292200,
1298955,
},
["Mark of Salvation"] = {
148908,
},
["Item - Heals Proc Intellect"] = {
148909,
},
["Soothing Power"] = {
148911,
},
["The Fel Crystals: Southern Fel Crystal"] = {
148913,
},
["Delayed Pipe Rejection Jump"] = {
148920,
},
["Thresher Control"] = {
148921,
},
["Launch Task: Free Karabor Citizens"] = {
148924,
},
["The Fel Crystals: Central Fel Crystal"] = {
148925,
},
["3 Charges"] = {
148927,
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
["Empowering Blood"] = {
148938,
148940,
},
["Thresher Shrapnel"] = {
148941,
},
["Freeze Ray"] = {
148942,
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
["Fel Protection"] = {
148951,
208775,
210762,
229336,
},
["Remove Leifling Guardian (Jp3)"] = {
148953,
},
["Drink Pandaren Brew"] = {
148961,
305428,
},
["Door Explode"] = {
148964,
},
["Tractor to Dest"] = {
148973,
},
["Foul Link"] = {
148974,
149189,
},
["Hazard Immunity"] = {
148975,
},
["Courage"] = {
148980,
148982,
148983,
345743,
},
["Energized Defensive Matrix"] = {
148990,
},
["Faith"] = {
148991,
148992,
148994,
},
["Summon Distraction Dummy NE"] = {
148993,
},
["Drink Bitter Brew"] = {
148995,
},
["Drink Stormstout Brew"] = {
148996,
},
["Drink Unga Brew"] = {
148997,
},
["Funky Monkey Brew"] = {
148999,
},
["Drink Funky Monkey Brew"] = {
149000,
305441,
},
["Entangling Roots Trap"] = {
149001,
},
["Hope"] = {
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
["Drink Boomer Brew"] = {
149006,
},
["Freeing Critter"] = {
149007,
},
["Drink Greenstone Brew"] = {
149009,
},
["Launch Quest Captured Critters (JP3)"] = {
149010,
},
["Consumed Courage"] = {
149011,
},
["Drink Amber-Brew"] = {
149012,
},
["Danger Detector Jump"] = {
149013,
},
["Medium Leap (Front)"] = {
149015,
},
["Danger Dash"] = {
149018,
149496,
},
["Summon Critter Buddy"] = {
149019,
},
["Dragon P.I.E."] = {
149023,
},
["Drink Blazing Brew"] = {
149024,
},
["Ethereal Corruption"] = {
149027,
149031,
1289867,
},
["The Fel Crystals: Northern Fel Crystal"] = {
149029,
},
["Danger Detector Jump (in water)"] = {
149030,
},
["Consumed Hope"] = {
149032,
},
["Consumed Faith"] = {
149033,
},
["Summoning the Heart of Fernus"] = {
149036,
149073,
},
["Bubble Tea"] = {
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
["Boulderbolt Backfire"] = {
149058,
},
["Quest Launch: Kill Orcs"] = {
149063,
},
["Race Canceled"] = {
149066,
},
["Shockwave Destruction Visual"] = {
149069,
},
["Shado-Pan Onslaught"] = {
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
["Create Sha Crystal"] = {
149087,
},
["Ogre Stomp"] = {
149090,
149095,
},
["Crawler Mine Holiday Visual"] = {
149091,
},
["Investigating"] = {
149096,
164132,
167424,
167430,
167446,
167455,
167456,
167457,
181532,
183626,
243657,
244078,
253366,
256564,
283285,
286512,
293042,
293057,
314470,
314471,
314472,
315056,
315062,
315063,
326915,
326923,
330099,
330472,
342106,
342107,
342113,
342116,
350689,
352672,
356277,
357689,
370560,
372291,
372319,
374011,
374894,
382035,
383989,
384743,
384798,
403462,
403469,
406433,
410344,
411050,
412937,
432246,
433617,
435847,
451809,
456209,
459727,
469021,
473022,
473269,
1224502,
1226973,
1231283,
1231285,
1231286,
1241194,
1241196,
1241199,
1241200,
1241813,
1244868,
1245467,
1271450,
1271526,
1271808,
1286593,
1286594,
1286595,
1286597,
1286598,
1286600,
1286973,
1288807,
1291907,
1294529,
1297364,
1303236,
},
["Speak with Ligra"] = {
149103,
},
["Flag Tom Bone Apart Tracking"] = {
149109,
},
["Shadowmoon Valley - Foreling Forest - Friend talks about Squirrel- (JP3)"] = {
149111,
},
["Summon Catapault Dragon"] = {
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
["Prophetic Vision"] = {
149119,
160941,
},
["To Catch a Shadow: Gul'dan's Repulsor Foot Drag"] = {
149120,
},
["Flag Intro Tracking - Tom Bone Apart"] = {
149122,
},
["Time Blast"] = {
149123,
149206,
149224,
149257,
149258,
149261,
149265,
149266,
149267,
149271,
149272,
149273,
149380,
149381,
149382,
149431,
149432,
149923,
149924,
149936,
150463,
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
["Yrel Guardian"] = {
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
["Celestial Beam"] = {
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
["In Celestial Arena"] = {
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
["Picking Up Skull"] = {
149173,
},
["Crippling Bash"] = {
149174,
},
["Summon Spell"] = {
149177,
},
["Concuss"] = {
149179,
},
["Big Metal Boot"] = {
149181,
},
["Ignored By Smart Heals"] = {
149182,
},
["Headcrusher"] = {
149183,
},
["Skull Rattle"] = {
149184,
},
["Contusion"] = {
149185,
},
["Bonecrushing Blow"] = {
149186,
},
["Powerup Bunny onSpawn - Jump"] = {
149193,
},
["Draw"] = {
149194,
170978,
186693,
186694,
271626,
271630,
284630,
358494,
},
["Stalwart Shield"] = {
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
["Grievous Shield Bash"] = {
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
["Calls for Aid"] = {
149218,
},
["Pouch of Enduring Wisdom"] = {
149222,
},
["Oversized Pouch of Enduring Wisdom"] = {
149223,
},
["Cosmetic - Wearable Warsong Banner"] = {
149226,
},
["Cosmetic - Wearable Blackrock Banner"] = {
149227,
},
["Not In Line"] = {
149234,
},
["Darkrush"] = {
149236,
149237,
149238,
149239,
149240,
160476,
160481,
160498,
},
["Summon Ga'nar's Wolf"] = {
149244,
},
["Squirrel Polymorph"] = {
149246,
},
["GJC Dummy Effect 1"] = {
149251,
},
["Podling Vines"] = {
149253,
},
["Bunker Buster"] = {
149268,
},
["Sacrificed to Ordos"] = {
149274,
149275,
149624,
},
["Crimson Acid"] = {
149280,
},
["Pet Roar (Zao)"] = {
149281,
149282,
},
["Summon Korga"] = {
149286,
150153,
151716,
155269,
},
["Flaming Operative"] = {
149287,
},
["Grab Axe"] = {
149288,
},
["Summon Frostwolf Lieutenant"] = {
149289,
150587,
},
["Rapid Blast"] = {
149292,
},
["Powerup - Area Trigger - Generic - OnSpawn"] = {
149293,
},
["Powerup - Generic Effect"] = {
149294,
},
["Tank Smash"] = {
149295,
},
["Mount Hijack Shredder"] = {
149299,
},
["Destroy Spider Tank"] = {
149300,
},
["Celestials Push Loot Nth time"] = {
149304,
},
["Celestial Spawn"] = {
149307,
},
["Freeze Kick"] = {
149318,
},
["Celestial Winds"] = {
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
["Flameheart Shawl"] = {
149333,
},
["Flameheart"] = {
149335,
149339,
},
["Smackdown"] = {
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
["Riverspeaker's Trident"] = {
149345,
},
["Rivercall"] = {
149346,
},
["Snowclaw"] = {
149349,
},
["Snowdrift Tiger Talons"] = {
149350,
},
["Melee"] = {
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
1258511,
1258512,
1259109,
1260755,
1261315,
1265509,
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
["Summon Ginni"] = {
149357,
},
["Thunderlord Camouflage"] = {
149358,
},
["Ping Ginni: Correct"] = {
149359,
},
["Cry of Vengeance"] = {
149360,
149362,
},
["Naaru's Vision"] = {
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
["Burn!!"] = {
149378,
},
["Rain of Flames"] = {
149386,
149387,
149389,
149396,
153617,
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
["Help"] = {
149392,
337326,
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
["Podling Pollen"] = {
149404,
},
["Curse of the Sea"] = {
149406,
149408,
149409,
},
["Teleport to Vault of Y'Shaarj"] = {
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
["Bound Gronn"] = {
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
["Burn Propaganda"] = {
149439,
},
["Release Gronn"] = {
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
["Frost Cloud"] = {
149453,
149454,
},
["Black Skies"] = {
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
["Summon Brazen"] = {
149461,
},
["Launch Task: Propaganda Tactics"] = {
149462,
},
["Eating Creature"] = {
149471,
},
["Archer"] = {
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
["Whirlwind Axe"] = {
149479,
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
["Big Bop"] = {
149499,
149500,
},
["Send Event: Boss Battle Intro"] = {
149504,
},
["Marking"] = {
149505,
149506,
149507,
149508,
149509,
336132,
},
["Send Event: Thrall Speak"] = {
149510,
},
["Blackrock Blasting Powder"] = {
149511,
},
["Marked"] = {
149512,
189502,
245410,
251136,
252602,
276244,
299813,
400275,
},
["Out of Sight: Summon Vehicle"] = {
149514,
},
["Cancel Telescope"] = {
149515,
},
["Sabotage Cannon"] = {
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
["A Helping Hand"] = {
149539,
},
["Grotto of the Gronn"] = {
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
["Powerup Visual - Shield"] = {
149554,
},
["Big Leap (Front, Large)"] = {
149559,
423911,
},
["Blade Charge"] = {
149561,
},
["Start Trial"] = {
149562,
},
["Teleport to Docks"] = {
149563,
},
["Cancel Powerup Visual"] = {
149566,
},
["Hall of the Hunter - Initialize Aura"] = {
149568,
},
["To the Garrison"] = {
149573,
150624,
},
["Dummy - Ping Ga'nar"] = {
149574,
},
["Blue Timer"] = {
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
["End Timer"] = {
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
["Crushing Smash"] = {
149599,
169736,
169737,
186777,
186779,
186780,
372730,
382592,
382593,
382723,
384400,
1305213,
},
["Shadowmoon Valley - Foreling Forest - Free Drainei event - (Jp3)"] = {
149604,
},
["Trigger Toss Frostwolf"] = {
149607,
149608,
},
["Grab Frostwolf"] = {
149609,
149613,
},
["Throw Frostwolf"] = {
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
["Summon Ligra"] = {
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
["Fury of the Pack"] = {
149628,
222495,
260069,
},
["Start Trial, Marker 1 (blue), Long"] = {
149630,
},
["Terrifying Snarl"] = {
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
["Strongarm"] = {
149643,
149651,
},
["Freeing Aklana"] = {
149644,
},
["Rolling Boulder Smash"] = {
149645,
149649,
150876,
},
["Dodg'em Area Trigger"] = {
149646,
},
["Strongarm Summon"] = {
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
["Elekk Charge"] = {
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
["Goren Corpses"] = {
149659,
},
["Whomp"] = {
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
["2 Charges"] = {
149667,
},
["Racing"] = {
149669,
369968,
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
["1 Charge"] = {
149675,
},
["Naaru's Urgency"] = {
149678,
},
["Naaru's Urgency UNUSED"] = {
149679,
},
["Naaru's Might"] = {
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
["Elekk Dash"] = {
149690,
},
["Free Captive Orc"] = {
149697,
},
["Cosmetic - Chains (Breath to Chest)"] = {
149698,
},
["K'ara's Benevolence"] = {
149699,
},
["Naaru's Benevolence"] = {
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
["Blackrock Smash"] = {
149719,
149721,
},
["Powerup - Area Trigger - Marker"] = {
149720,
},
["Hit Marker Area Effect"] = {
149724,
},
["Blackrock Shockwave"] = {
149726,
149728,
149730,
149731,
},
["Communing with the Spirits - Complete"] = {
149733,
},
["Sit and Eat"] = {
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
["Summon Ghostfur"] = {
149740,
150162,
151535,
},
["Ride Ghostfur"] = {
149741,
150176,
},
["Charges Remaining: Client-Side Fire Controller at Train A"] = {
149742,
},
["Place Satchel Charge"] = {
149743,
151591,
},
["Blackrock Bash"] = {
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
["Frosty Glow"] = {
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
["Avatar of Fire"] = {
149786,
},
["Alterac Brew-Pup"] = {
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
["D'kaan's Flare"] = {
149791,
},
["Murkalot"] = {
149792,
},
["Strange Mushroom"] = {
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
["Garloc's Axe"] = {
149797,
},
["Summon Kara"] = {
149798,
},
["Teleport to Karabor"] = {
149800,
},
["Emerald Hippogryph"] = {
149801,
},
["Blackfathom Deeps - Entrance - Wounded (Cosmetic)"] = {
149802,
},
["Blackrock Rumble"] = {
149803,
150075,
150079,
150080,
},
["Summon Draka"] = {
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
["Treasure Goblin"] = {
149810,
},
["Lavalisk Death"] = {
149815,
149816,
},
["Charges Remaining: Client Scene Train A"] = {
149817,
},
["Reviving"] = {
149819,
203168,
229086,
250084,
280574,
302508,
307183,
307214,
310682,
376369,
376869,
386076,
386258,
386269,
386317,
1250009,
1250193,
},
["Earth Channeling"] = {
149820,
},
["Jog"] = {
149821,
},
["Summon Drek'Thar"] = {
149823,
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
["Makar's Heal"] = {
149833,
},
["Smack Down"] = {
149834,
149835,
},
["Crawler Mine Immunity"] = {
149836,
},
["Concealment"] = {
149838,
},
["Putrid Funk"] = {
149839,
152136,
},
["Ambush Trigger"] = {
149840,
},
["Concealed"] = {
149843,
338030,
},
["Tummy Ache"] = {
149851,
151547,
},
["Event - AO - Northshire Sprint Official"] = {
149853,
},
["Winded"] = {
149854,
166227,
239775,
374425,
},
["Water Wings"] = {
149855,
},
["Ravenous Bite"] = {
149856,
199185,
211877,
271782,
368514,
},
["Water Wings (Under Water)"] = {
149857,
},
["Blackrock Explosives"] = {
149858,
},
["Shell Shocker"] = {
149861,
149865,
149866,
149868,
149869,
149875,
151718,
},
["Big Leap (Front, Large) Water Wings"] = {
149863,
},
["Draka and Drek'Thar are near - Clean Up"] = {
149872,
},
["Water Wings Jump Buildup UNUSED"] = {
149876,
},
["Kroga's Blade"] = {
149882,
},
["Foul Tempest"] = {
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
["Molten Binding"] = {
149891,
151566,
},
["Maw of Death"] = {
149893,
149894,
152456,
},
["Protective Barrier"] = {
149895,
152973,
152975,
309054,
309300,
},
["Bloodsplat no bones"] = {
149899,
},
["Summon Tick"] = {
149900,
},
["Time Portal Traversed"] = {
149901,
},
["Jump Forward - Land - Stun"] = {
149902,
},
["Embrace of Shadows"] = {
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
["Unnatural Strength"] = {
150220,
},
["Charges Remaining: PC Satchel Charge Controller"] = {
149906,
},
["Far From Invulnerable: Kroga's Blade 02"] = {
149907,
},
["Catch of the Day"] = {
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
["Fillet of Flesh"] = {
149913,
},
["Shattering Song"] = {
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
["Rakish's Hammer"] = {
149926,
},
["Yrel Has A Plan: Quest Accept Spacer to Maraad 01"] = {
149928,
},
["Summon Ogres"] = {
149929,
149931,
149932,
149953,
149954,
149958,
149986,
149987,
150009,
150462,
},
["Goc's Revenge: See Goc's Gifts Aura"] = {
149930,
},
["Roiling Plague"] = {
149933,
149934,
151923,
},
["Damage Absorber - Gives Speed Boost"] = {
149935,
},
["Damage Absorbed - Speed Boost"] = {
149940,
},
["Rough Smash"] = {
149941,
},
["Stone Heart"] = {
149942,
225947,
},
["Executioner's Strike"] = {
149943,
152550,
152592,
},
["Breath of Madness"] = {
149944,
},
["Ritual Summoning"] = {
149946,
},
["Poison Weapon"] = {
149947,
},
["Cave Poison"] = {
149949,
},
["Devouring Blackness"] = {
149955,
},
["Shatter Earth NE"] = {
149959,
},
["Arbiter's Hammer"] = {
149962,
154218,
157796,
157797,
},
["Summon Draenei Survivor"] = {
149966,
},
["Shatter Earth NW"] = {
149968,
},
["Shatter Earth SE"] = {
149969,
},
["Shatter Earth SW"] = {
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
["Taunt Skeletons"] = {
149981,
1297413,
},
["Far From Invulnerable: Rakish's Hammer 02"] = {
149985,
},
["Renewing Life"] = {
149988,
},
["Slave Counter"] = {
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
["Magma Barrage"] = {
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
["Thrall Vision"] = {
150012,
150109,
},
["Treasure Goblin Death"] = {
150013,
153317,
},
["Summon Blazing Servitor"] = {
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
["Slag Smash"] = {
150023,
},
["Restorative Waters Summon"] = {
150024,
},
["Watery Burst"] = {
150025,
150027,
},
["Frisking Toga"] = {
150026,
},
["Time-Warped"] = {
150028,
},
["Free Captive Wolf"] = {
150029,
},
["Rifling Pockets"] = {
150031,
150731,
},
["Withering Flames"] = {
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
["Shaking Out Loincloth"] = {
150033,
},
["Choking Ashes"] = {
150034,
},
["Healing Absorption"] = {
150035,
},
["Molten Impact"] = {
150038,
150045,
152170,
},
["Melee Attack"] = {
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
["Summon Illusion"] = {
150046,
150057,
150058,
411499,
},
["Volcanic Tantrum"] = {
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
["Summon Earth Guardian"] = {
150061,
},
["Summon Flame Guardian"] = {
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
["Web Strand"] = {
150070,
150072,
150074,
214451,
1225339,
},
["Goc's Revenge: Summon Yrel at Quest Accept"] = {
150073,
},
["Throw Earth"] = {
150076,
},
["Throw Flame"] = {
150078,
},
["Make Powerup Near Mineral Nodes"] = {
150081,
},
["Plagued Bite"] = {
150082,
},
["Veteran's Favor"] = {
150083,
},
["Harnessing the Fury"] = {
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
257852,
359877,
},
["Far From Invulnerable: Rakish's Hammer Picked Up"] = {
150093,
},
["Flag Tracking Quest - Barrier Destroyed"] = {
150095,
},
["Cosmetic - Stun (Permanent)  No swirl above head"] = {
150099,
},
["Powerup Visual - Rocket"] = {
150104,
},
["Poisonous Bite"] = {
150106,
174840,
270997,
1251368,
1287032,
1287036,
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
["Bursting Pustule"] = {
150118,
152229,
},
["Battle Boar"] = {
150130,
},
["Summon Phlox 002A"] = {
150131,
},
["Emote Work Axe"] = {
150135,
},
["Webslinger Web"] = {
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
["Forge Binding"] = {
150157,
},
["Summon Gor'thogg"] = {
150158,
},
["Shield Bash Melee"] = {
150159,
},
["Summon Frostwolf Rider"] = {
150163,
150164,
150165,
},
["Goren Emerge"] = {
150166,
175911,
175912,
},
["Ping Morkra 01"] = {
150167,
},
["Charges Remaining: Client-Side Fire Controller at Train C"] = {
150168,
},
["Summon Snowfury"] = {
150170,
153577,
},
["Ride Snowfury"] = {
150173,
},
["Ride Wolves"] = {
150175,
},
["Ride Icefang"] = {
150177,
},
["Drek'Thar, Heal me!"] = {
150179,
},
["Draka's Fury"] = {
150182,
339014,
339017,
339022,
},
["Splinters"] = {
150184,
150185,
1308853,
1312363,
1312853,
1312868,
1313394,
},
["Beam to Target, green lightning"] = {
150186,
},
["Deranged"] = {
150187,
160522,
},
["Smokebelcher Depot: Area Trigger Flavor - D'kaan to Maraad Spacer"] = {
150188,
},
["Crystalfire Totem"] = {
150194,
150214,
150221,
153525,
153526,
},
["Erupting Strike"] = {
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
["Alpha Howl"] = {
150207,
},
["Hammer"] = {
150208,
175798,
259728,
281796,
363352,
375560,
375562,
},
["Camera Shake - Huge"] = {
150209,
166769,
},
["Power Unending"] = {
150210,
151255,
},
["Random Threat"] = {
150211,
150212,
},
["Karabor Scene - Chronalis Crash"] = {
150213,
},
["Heat Shards"] = {
150215,
150217,
},
["Explosive Death"] = {
150218,
},
["Summon Borisari 001"] = {
150224,
},
["Hide Weapon"] = {
150225,
},
["Child of the Fury"] = {
150226,
},
["Bubonic Plague"] = {
150229,
150230,
},
["Crystalfire Discharge"] = {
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
305788,
436634,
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
["Catapult Vision"] = {
150253,
150254,
150255,
},
["Air Defense Crystal Scene"] = {
150257,
},
["Thunderlord Grapple"] = {
150258,
},
["Save Wolf Home: Thunderlord Banner - Male Orc"] = {
150260,
},
["Smokebelcher Depot: Area Trigger Flavor - Maraad to Hansel Spacer"] = {
150266,
},
["Submerged in Ice"] = {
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
["Fire Support: Black Skies"] = {
150273,
160743,
160929,
},
["Wind Turbine"] = {
150275,
},
["Blazing Shot"] = {
150278,
150279,
151630,
472750,
},
["Save Wolf Home: Thunderlord Banner - Female Orc"] = {
150282,
},
["Tractor Beam Pull"] = {
150285,
},
["Nature Barrage"] = {
150286,
},
["Tractor Beam Root"] = {
150287,
},
["Vine Line"] = {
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
["Child of Fury"] = {
150305,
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
["Sigil of Karabor"] = {
150317,
},
["Create Sigil of Karabor"] = {
150318,
},
["Cosmetic - Anthricyst-Style Fire (with Sound)"] = {
150321,
},
["Solarshard Totem"] = {
150326,
150329,
153528,
153530,
},
["Disrupting Dash"] = {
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
["Summon Firelish"] = {
150346,
},
["Total Land Speed"] = {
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
["Solarshard Beam"] = {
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
["Taalo Run Back"] = {
150363,
},
["Giral Run Back"] = {
150364,
},
["So Fast!"] = {
150369,
152297,
},
["Infected Claws"] = {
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
["Power Shot"] = {
150378,
150379,
150381,
150384,
264574,
273907,
},
["Coalescing Shadow"] = {
150383,
150385,
150386,
150388,
},
["Foul Taint"] = {
150387,
},
["Stone Impact"] = {
150389,
150390,
},
["Bile Strike"] = {
150394,
215810,
},
["Ogre Barricade Death Event: Dust Explosion Effect"] = {
150395,
},
["Ogre Barricade Death Event: Dust Explosion Trigger"] = {
150396,
},
["Befouled"] = {
150397,
179711,
189030,
189031,
189032,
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
["Molten Pool"] = {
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
["Flamethrower Facing"] = {
150403,
},
["Maddening Resolve"] = {
150404,
},
["Freedom Rally"] = {
150406,
},
["Shadowmoon Valley 6.0 - Iron Horde - Taxi - (JP3)"] = {
150409,
},
["Frostfire Shock"] = {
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
["Illusory Bolt"] = {
150421,
160375,
},
["Spineling Knockback 15 (Self)"] = {
150422,
},
["Time Limit: 99"] = {
150423,
},
["Supplies on Fire"] = {
150426,
},
["Cosmetic - Combat Attack Slam (ignore target requirements, impact)"] = {
150427,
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
["Razor Spin"] = {
150438,
150442,
},
["Chaos Volley"] = {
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
},
["Flamethrower Fixate"] = {
150444,
},
["[DND] Shadowy Ghost Visual (Light)"] = {
150445,
},
["Damage Self 100%"] = {
150446,
},
["Illusory Charge"] = {
150448,
150457,
150458,
},
["Summon Lokra"] = {
150449,
150450,
},
["Corpse Spew"] = {
150451,
150453,
},
["Plant Explosive"] = {
150459,
},
["Frenzied Strikes Cooldown Trigger"] = {
150460,
150461,
},
["Freeing Copter"] = {
150467,
},
["Powerup Hover"] = {
150468,
},
["Lava Flood"] = {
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
["Tooth and Nail"] = {
150479,
},
["Crawler Jump"] = {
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
["Transition"] = {
150505,
153399,
252569,
1312091,
},
["Rip Tide"] = {
150507,
150509,
152500,
302157,
},
["[DND] Maxima Jets"] = {
150512,
},
["Venom Nova"] = {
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
["Fel Rocket Drop"] = {
150515,
150523,
},
["Fel Rocket Takeoff"] = {
150516,
},
["Summon Exploding Copter"] = {
150518,
},
["Beam to Target, green lightning, 2 seconds High impact"] = {
150519,
},
["Summon Green Lightning Bunny"] = {
150520,
},
["Wrangle"] = {
150525,
150530,
},
["Summon Thaelin's Bomb 002"] = {
150526,
},
["Summon Exploding Copter 002"] = {
150527,
},
["Empower Arachnid"] = {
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
["Investigating Ogre Corpses"] = {
150539,
},
["Reshape"] = {
150540,
428269,
},
["Summon Random Favorite Mount"] = {
150544,
},
["Random Powerup"] = {
150545,
},
["Harnessed Stone"] = {
150546,
},
["Powerup Visual - Random"] = {
150547,
},
["Crushing Singularity"] = {
150548,
150549,
},
["Summon Powerup -  Dash"] = {
150552,
},
["Summon Voidwalker Stalker"] = {
150553,
},
["Restorative Pulse"] = {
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
["Frostwolf Rope"] = {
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
["Jump Charge"] = {
150574,
153625,
154188,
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
1213925,
1213926,
1254111,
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
["Quilboar Warrior"] = {
150591,
150592,
150593,
},
["Arrow Barrage"] = {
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
178189,
178215,
178231,
178232,
178255,
178260,
178261,
178264,
178265,
},
["Archery Fire"] = {
150607,
150609,
},
["Cast Spell After Delay: Trap"] = {
150617,
},
["Glimpse of the Void"] = {
150619,
},
["Dragonform"] = {
150621,
150622,
152718,
294505,
294875,
},
["Powerup Visual - Back Jump"] = {
150623,
},
["Blessing of Mighty Kings"] = {
150629,
},
["Summon Burning Bunny Cannon"] = {
150632,
},
["Summon Rider"] = {
150633,
},
["Leviathan's Grip"] = {
150634,
150638,
},
["Cosmetic Souls"] = {
150635,
150636,
},
["Summon Amnennar"] = {
150637,
150882,
},
["Attached Flora"] = {
150640,
},
["Vine Web"] = {
150641,
150711,
150712,
},
["Teron'gor Alliance Rep"] = {
150647,
},
["Femoral Tear"] = {
150648,
},
["Teron'gor Horde Rep"] = {
150649,
},
["Create Selfie Cam Mk I"] = {
150653,
},
["Vine Burst"] = {
150655,
150658,
151849,
},
["Calling Down the Dark God"] = {
150662,
},
["Redeemed Soil"] = {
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
["Pick Gargantuan Seat"] = {
150668,
},
["Get Gargantuan Flora Buff"] = {
150669,
},
["Siege Break Scene"] = {
150671,
},
["Checking Between Toes"] = {
150675,
},
["Molten Core"] = {
150678,
159609,
205007,
378172,
378281,
378282,
378301,
378311,
},
["Timewalking"] = {
150683,
},
["Summon Fel Imps"] = {
150684,
150686,
150687,
230888,
230889,
230890,
232260,
},
["Luck"] = {
150689,
1233389,
1233573,
1296680,
},
["Time Anomaly"] = {
150690,
150691,
210805,
383243,
},
["Summon Hallucination"] = {
150692,
},
["Time-Warped Lava"] = {
150698,
150699,
},
["Roll Boulder"] = {
150701,
150758,
150760,
},
["Frost Comet"] = {
150703,
150704,
},
["Shadow Arc"] = {
150706,
},
["Overwhelmed"] = {
150707,
152791,
314630,
429099,
445836,
451896,
1227181,
1240101,
1266468,
},
["Supplies"] = {
150708,
287421,
},
["Force Conclusion Scene"] = {
150713,
},
["Summon Gnome on Claw Copter"] = {
150718,
},
["Wings of Time"] = {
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
["Siphon Flames"] = {
150732,
},
["Unleashed Flames"] = {
150734,
151575,
},
["Venomous Discharge Crystal"] = {
150735,
},
["Ping - Player is <= 10% Health"] = {
150742,
},
["Tidal Tempest Crystal"] = {
150744,
},
["Blue Coloration"] = {
150747,
},
["Kraul Vines"] = {
150748,
151510,
151783,
154047,
},
["Void Fragment"] = {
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
151352,
250187,
250188,
251117,
251118,
},
["Wild Slam"] = {
150753,
},
["Flung Powerup - Find Multiplayer Target"] = {
150754,
},
["Summon Unstable Slag"] = {
150755,
},
["Enslave Slag"] = {
150756,
},
["Ferocious Yell"] = {
150759,
204990,
223503,
},
["Unleashed Magma"] = {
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
["Ritual Drain"] = {
150765,
154183,
},
["Ground Slap"] = {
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
["Woven Elements"] = {
150774,
},
["Raise the Miners"] = {
150775,
150779,
150780,
150801,
},
["Void Portal"] = {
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
["Firefury Spirit"] = {
150789,
150806,
},
["Rope Trap"] = {
150792,
150809,
151818,
},
["Nether Fire"] = {
150798,
},
["Blackrock Blademaster"] = {
150800,
},
["Traumatic Strike"] = {
150807,
151092,
},
["QA Test Spell -  [DNT]"] = {
150808,
},
["Shrink Effect"] = {
150810,
},
["Weakened Will"] = {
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
["Rise of the Miners"] = {
150816,
},
["Summon War Hound"] = {
150817,
},
["Dodg'em Boulder Vehicle Base"] = {
150819,
150821,
},
["Void Prison"] = {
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
["Rune Weapon Fixate"] = {
150846,
},
["Subjugated"] = {
150847,
387244,
},
["Bleak Strike"] = {
150848,
},
["Poisoned Arrow Volley"] = {
150849,
},
["Rope Ladder Climb"] = {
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
["Dig"] = {
150861,
215331,
274327,
274523,
370349,
370383,
370385,
370386,
370387,
400143,
415469,
441635,
465469,
471001,
},
["Dodg'em Boulder Player Trigger"] = {
150862,
},
["Trap - Wander Cloud - Dest Area"] = {
150863,
},
["Diggin'"] = {
150864,
369997,
369998,
},
["Coiled Rope Usable"] = {
150866,
},
["Eat Mushroom"] = {
150867,
},
["Summon Scene"] = {
150870,
160226,
187468,
189997,
207598,
207657,
437149,
},
["Air Space"] = {
150871,
},
["Airspace"] = {
150872,
},
["Hold"] = {
150877,
304945,
304947,
330845,
},
["Amnennar Phylactery Cosmetics"] = {
150878,
},
["Hurl Boulders"] = {
150885,
336945,
336946,
336947,
456778,
},
["Trigger Devour Ogre"] = {
150890,
},
["Devour Ogre"] = {
150891,
},
["Devoured Effect"] = {
150892,
151330,
},
["Pick Up Grimfrost Drudge"] = {
150895,
},
["Alliance Map Table"] = {
150900,
},
["Queue for Islands (Normal Difficulty)"] = {
150901,
268366,
},
["Kill Cultists"] = {
150902,
231822,
},
["Garrosh"] = {
150903,
},
["Void Beam"] = {
150905,
153259,
156920,
169905,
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
1242831,
1242832,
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
["Tear Asunder"] = {
150911,
150920,
150923,
1239414,
},
["Dark Sacrifice"] = {
150913,
195069,
},
["Boar Rage Spray"] = {
150916,
150953,
},
["Dark Sacrifice Hover"] = {
150919,
150922,
},
["Torn Asunder"] = {
150924,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire"] = {
150925,
},
["Crystal Spines"] = {
150927,
150963,
},
["Power Lobber Missile - Tripwire"] = {
150929,
},
["Void Touched"] = {
150930,
159078,
166166,
200921,
203500,
294623,
300743,
303898,
443893,
443922,
1226720,
1264167,
},
["Mellosite Crystal Beam"] = {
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
["Boar Gore"] = {
150967,
150968,
},
["Cancel Carrying Aura"] = {
150980,
},
["Devour Player"] = {
150984,
},
["WoW's 10th Anniversary"] = {
150986,
},
["Random Loot - Wheel of Fortune USE WHEN THERE'S MORE LOOT"] = {
150987,
},
["Random Powerup - Picked up Visual - Dash"] = {
150988,
},
["Digesting"] = {
150989,
312814,
},
["Quilboar Battle Cry"] = {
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
["Mighty Leap"] = {
150996,
151002,
151067,
167069,
167070,
},
["Void Tear"] = {
151004,
151005,
151013,
244621,
244667,
245086,
245592,
251478,
254620,
305142,
310832,
317588,
430696,
430828,
450594,
451407,
472696,
472726,
472759,
472852,
472856,
472859,
472861,
472863,
472866,
1244621,
1245638,
1245646,
1248133,
1248171,
1248424,
1248430,
1265823,
1270906,
},
["Feeding Area"] = {
151007,
151190,
},
["Slashing Whirl"] = {
151008,
},
["Random Powerup - Picked up Visual - Wander Cloud"] = {
151009,
},
["Random Powerup - Picked up Visual - Back Jump"] = {
151011,
},
["Massive Slam"] = {
151012,
151014,
151015,
168083,
183791,
253523,
365870,
365907,
404472,
407011,
407733,
412117,
434252,
1214754,
1331716,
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
["Iron Gronn"] = {
151032,
154136,
},
["Powerup - Area Trigger - Generic TRAP - Tripwire Zap Visual"] = {
151034,
},
["Adam's - Test Chain Cast"] = {
151036,
},
["Loot Bag"] = {
151037,
272789,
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
["Random Loot - Base Visual"] = {
151055,
},
["Ritual Strength"] = {
151056,
},
["Kill Credit: Portal Destroyed"] = {
151057,
151544,
151727,
},
["Flame Orb"] = {
151058,
194461,
226754,
226755,
232632,
232635,
232770,
232771,
232772,
429936,
},
["Lava Burst (Left Hand)"] = {
151060,
},
["Fresh Carcass"] = {
151064,
151121,
},
["Fire Splash"] = {
151066,
},
["Rakosh Arrival"] = {
151069,
},
["Trophy Bones"] = {
151073,
151078,
},
["Save Auchenai: Interaction Spell"] = {
151074,
},
["Invert Gravity"] = {
151076,
},
["Void Merge"] = {
151081,
},
["Necklace of Forbidden Love"] = {
151084,
},
["Binding Talismans"] = {
151085,
},
["Void Pulse"] = {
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
["Summon Fel Pool"] = {
151089,
151095,
151096,
151177,
151178,
151179,
},
["Summon Crystalline Aberration"] = {
151090,
},
["Summon Crystalline Shard"] = {
151091,
},
["Crystalline Shard"] = {
151093,
},
["Constricting Grasp"] = {
151094,
151097,
151133,
151146,
152226,
152227,
152243,
},
["Fearguard Aura"] = {
151099,
},
["Climb the Chain"] = {
151102,
},
["Spooked"] = {
151104,
169790,
},
["Crystalline Aberration"] = {
151105,
},
["Pet Reassuringly"] = {
151106,
},
["Ride Elekk"] = {
151111,
},
["Fel Beam"] = {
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
["Summon Elekk"] = {
151115,
},
["Create"] = {
151120,
273381,
273382,
445276,
},
["Cancel Timers - turn in lasso"] = {
151123,
},
["Earthshards"] = {
151124,
},
["Earthshard"] = {
151125,
151135,
151139,
},
["Break the Barricade"] = {
151126,
151147,
151148,
},
["Update Nearby Powerup Area Triggers"] = {
151129,
},
["Elevator Crush"] = {
151130,
},
["Flame Channel"] = {
151131,
1293448,
1296446,
},
["Combat Ready"] = {
151132,
345984,
393463,
},
["Counter Aura Removed - ping powerup"] = {
151138,
},
["Cancel Flames"] = {
151145,
},
["Drive Powerup"] = {
151150,
},
["Wallbreaker Shot"] = {
151155,
151244,
151256,
152014,
164206,
},
["Overgrowth"] = {
151156,
167237,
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
1301989,
},
["Darkness Calls"] = {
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
["Cyclone Fodder"] = {
151162,
},
["Cyclone Stalker Area Trigger 2"] = {
151167,
},
["Summon Image of Grandmaster Vorpil"] = {
151168,
151296,
},
["Cyclone Stalker Area Trigger 1"] = {
151169,
},
["Looting"] = {
151171,
171161,
175673,
179185,
181399,
203719,
345071,
408738,
410251,
415678,
415679,
415680,
415681,
415682,
415683,
415684,
415685,
439757,
449121,
452956,
452957,
452958,
452959,
452960,
452961,
452962,
454516,
454517,
454518,
465774,
1218106,
1282123,
},
["Terrifying Flames"] = {
151173,
151578,
},
["Spew Gutstone"] = {
151180,
},
["Death's Maw"] = {
151182,
},
["Summon Unstable Felblood"] = {
151183,
151184,
151185,
},
["Crafty Spell"] = {
151186,
},
["Demonic Resin"] = {
151188,
},
["Wall of Lights"] = {
151189,
},
["Place Cyclone Totem"] = {
151192,
},
["Cylone Totem"] = {
151193,
151197,
},
["Ogre Stampede"] = {
151201,
},
["Cosmetic - Green Cat Mark State (5.00)"] = {
151205,
},
["Magma Reflux"] = {
151207,
151208,
151209,
},
["Shadowmoon Scene - Orc Cluster Explosions"] = {
151212,
},
["Gastric Juices"] = {
151215,
},
["Broken Link"] = {
151218,
},
["Pierce Soul"] = {
151220,
338609,
348024,
350475,
},
["Quilboar Spirit"] = {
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
["Summon Rommul"] = {
151237,
},
["Summon Zipfizzle"] = {
151238,
},
["Gorr'thogh Death"] = {
151243,
},
["Drops of Void"] = {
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
["Carrying Grimfrost Drudge"] = {
151262,
},
["Toxic Bile"] = {
151267,
151268,
151269,
272167,
466808,
},
["Collect Mask"] = {
151271,
152249,
},
["Wheel of Pain Knockback"] = {
151272,
},
["Venom"] = {
151275,
231509,
255023,
391428,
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
["Blow Up Supplies"] = {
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
["Collect Satchel Charge"] = {
151295,
},
["Satchel Charges: Throw Satchel to Thaelin"] = {
151297,
},
["Disengage Hook"] = {
151298,
},
["Chain Vehicle Exit Teleport"] = {
151299,
},
["Molten Spittle"] = {
151300,
151301,
402989,
402992,
402994,
404721,
407023,
411119,
411417,
411692,
411693,
411695,
411697,
},
["Satchel Charges: Thaelin Satchel Controller"] = {
151302,
},
["Tearing the Void"] = {
151303,
151304,
151305,
151306,
},
["Gruesome Message"] = {
151308,
},
["Frostwolf Valor"] = {
151310,
},
["Spirit Axe"] = {
151312,
151323,
},
["Terror Maw"] = {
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
["Dark Mind"] = {
151326,
},
["Cancel Dark Mind"] = {
151328,
},
["Sap Magic"] = {
151329,
},
["Gorgrond - Rock Forest - Spineling - Area Trigger Knockback (JP3)"] = {
151331,
},
["Limbflayer Has Gone Crazy...er"] = {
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
["Forge Blast"] = {
151342,
151344,
151373,
151395,
151492,
151495,
151497,
151498,
},
["Checking Pulse"] = {
151343,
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
["Summon Lorgosh"] = {
151354,
151714,
},
["Summon Gol'kosh"] = {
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
["Totem Camo"] = {
151379,
},
["Conversation Trigger to Liadrin"] = {
151382,
151383,
},
["Bloodfury"] = {
151388,
},
["Jump to Powerup (Get Target) - Fork, Long, Widest"] = {
151394,
},
["The Big Cannon: Big Cannon Button Pushed 02"] = {
151402,
},
["Face Jump"] = {
151417,
151418,
151458,
151474,
151476,
},
["Summon Primal Fume"] = {
151420,
},
["Ride"] = {
151421,
182572,
274475,
346949,
431926,
445987,
1215857,
1215859,
1216125,
1216127,
1226798,
1228045,
1228098,
1228111,
1234720,
},
["Summon Primal Oilmental"] = {
151422,
},
["Summon Primal Blackrock"] = {
151423,
},
["Cancel Vehicle"] = {
151426,
287975,
},
["Jump Forward (Flying) - Powerup"] = {
151428,
},
["Thaelin Darkanvil"] = {
151430,
},
["Kill Credit - Camp 001"] = {
151433,
},
["Fanning Flames"] = {
151451,
151452,
151455,
151457,
},
["The Big Cannon: Cosmetic Cannon Fire"] = {
151453,
},
["Powerup Rotating Effect -JumpForkWander"] = {
151460,
},
["Searing Web"] = {
151461,
},
["Creeping Web"] = {
151471,
},
["Tanks: Cosmetic Cannon Fire"] = {
151477,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 002 (JP3)"] = {
151479,
},
["Bat Idle"] = {
151485,
151500,
},
["Conclusion Scene"] = {
151486,
},
["Summon Corrupt Deathweb Jumper"] = {
151488,
},
["Velen's Reaction"] = {
151494,
151496,
},
["Summon Jagahari (Jp3)"] = {
151504,
},
["Scouting Clues: Quest Accept Dummy to D'kaan"] = {
151508,
},
["Summon Stormreaver Disciple"] = {
151515,
},
["Empty Egg"] = {
151516,
456505,
},
["Summon Deathweb Jumper"] = {
151518,
},
["Wildfire Patch"] = {
151523,
152185,
152187,
152349,
},
["Sonic Wall"] = {
151525,
},
["Controlled Burn"] = {
151530,
205033,
280450,
421971,
421972,
421973,
422091,
424719,
},
["The Big Cannon: Big Cannon Button Pushed 01"] = {
151533,
},
["Crystalline Command"] = {
151534,
152035,
152090,
},
["Altar of Blood (Cosmetic)"] = {
151538,
},
["Molten Inferno Crystal"] = {
151539,
},
["Cosmetic Scale"] = {
151540,
},
["Lumbering Leap"] = {
151541,
151542,
},
["Frightening Roar"] = {
151545,
152235,
171155,
},
["Barrier Repulse"] = {
151546,
},
["Crystalline Totem"] = {
151549,
151554,
151555,
},
["Summon Rokk"] = {
151550,
},
["Dominate Slave"] = {
151553,
},
["Tidal Tempest"] = {
151560,
151562,
151564,
},
["Venomous Discharge"] = {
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
["Destroy Barrier"] = {
151572,
},
["Elemental Binding"] = {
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
["Suppression Field"] = {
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
["Summon Telmor Refugee"] = {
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
["Weak"] = {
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
["Blast of Iron"] = {
151621,
151628,
151692,
},
["Pillar of Flames"] = {
151623,
151626,
164546,
},
["Meaty Giblets"] = {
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
["Summon Stormreaver Looter"] = {
151653,
},
["Frostfire Intro - Client-Side Flavor"] = {
151654,
},
["Kill Credit - Gorgrond - Spineling Spires - Burning Effect House 003 (JP3)"] = {
151655,
},
["Fire Support: Blackest Skies"] = {
151659,
},
["Blackest Skies"] = {
151661,
151694,
},
["Limbs Akimbo"] = {
151665,
},
["Kill Credit - Gorgrond - Spineling Spires - Jagahari the Protector Quest - Kill Credit (JP3)"] = {
151671,
},
["3 Satchels"] = {
151674,
},
["2 Satchels"] = {
151677,
},
["1 Satchel"] = {
151678,
},
["Armor Dent"] = {
151685,
},
["Summon Frostwolves"] = {
151688,
},
["Scouting Clues: Quest Accept"] = {
151695,
},
["Follow The Tracks: Quest Accept"] = {
151696,
},
["Summon Igrimar"] = {
151713,
},
["Kill Credit - Gorgrond - Spineling Spires - Muddy Waters Quest - Kill Credit (JP3)"] = {
151717,
},
["Lava Arc"] = {
151720,
},
["War Machine Fire"] = {
151721,
},
["Conversation Area Trigger"] = {
151723,
174817,
},
["Summon Frostwolf Lieutenants"] = {
151728,
},
["Reaver Fire"] = {
151730,
},
["Battlehoofed!"] = {
151733,
},
["Gas Explosion"] = {
151735,
},
["Jagahari joins the group"] = {
151736,
},
["Gathering Gas"] = {
151738,
},
["Summon Spell Focus"] = {
151739,
},
["Chain Range"] = {
151740,
},
["Summon Frost Wolf Taxi"] = {
151741,
151743,
154276,
154277,
162072,
},
["Gripping Chains"] = {
151749,
},
["Gears"] = {
151753,
155375,
},
["Telmor: Summon Nitrin Guardian"] = {
151754,
},
["Telmor: Maintain Summon - Nitrin Guardian"] = {
151759,
},
["Smouldering Blackrock"] = {
151760,
151762,
151773,
},
["Ogre Rockthrow"] = {
151768,
151770,
},
["Charged Blackrock"] = {
151769,
},
["Summon Charged Blackrock"] = {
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
["Cleansing Ward"] = {
151782,
151784,
151785,
},
["Chainstorm"] = {
151786,
151799,
},
["Send General Trigger 99"] = {
151787,
152398,
155117,
},
["Aku'mai's Boon"] = {
151792,
},
["Jagahari Responds: Quest accepted Bully Beatdown (JP3)"] = {
151793,
},
["Jagahari Responds: Objective Completed- Spikey Shield (JP3)"] = {
151798,
},
["Monstrosity"] = {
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
["Pulling Chain"] = {
151806,
316057,
316059,
325882,
},
["Incinerating Corpse"] = {
151807,
},
["Leaping Smash"] = {
151809,
151811,
175450,
175451,
183700,
203945,
203946,
203947,
1245157,
},
["Frozen Bomb"] = {
151810,
152190,
152267,
},
["Medium Leap (Front, Short)"] = {
151812,
},
["Piercing Rain"] = {
151813,
151814,
151815,
152884,
424969,
424972,
425001,
},
["Leaping Pull"] = {
151817,
},
["Post Jump-to Slowfall"] = {
151819,
},
["Summon Draenei Spirits"] = {
151823,
151825,
},
["Hammer of Flames"] = {
151827,
151830,
151846,
151873,
151882,
},
["Bound Souls"] = {
151831,
284291,
1295909,
1295910,
1295911,
},
["Hammer of Flame"] = {
151832,
151833,
151834,
151850,
},
["Kraul Blast"] = {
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
["Jagahari Responds: Objective Completed- Jagahari's Charm (JP3)"] = {
151853,
},
["Danger Detector Claxon"] = {
151855,
},
["Pulling Strike"] = {
151856,
},
["Catapults 'n' Clefthoof"] = {
151857,
},
["Fiery Link"] = {
151859,
151867,
154961,
162308,
},
["Fishing Line"] = {
151865,
166855,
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
200258,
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
["Morph Powerup: Generic"] = {
151885,
},
["Torrent of Flame"] = {
151887,
151889,
151890,
151892,
},
["Teleport: Bloodmaul Slag Mines"] = {
151895,
169762,
},
["Dominance Display"] = {
151896,
},
["Desummon Minions"] = {
151901,
},
["See Outcast Chat Bubbles"] = {
151902,
},
["Blazing Ember Pit"] = {
151907,
},
["Flaming Curl"] = {
151911,
151922,
151981,
151982,
151983,
},
["Drive Powerup - Autotarget"] = {
151912,
},
["Detonate Visual"] = {
151919,
},
["Ride Frost Wolf"] = {
151920,
},
["Durotan Cosmetic Prevention Aura"] = {
151921,
},
["Detonate Aftermath"] = {
151926,
},
["Burning Slag"] = {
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
["Disgusting Slime"] = {
151928,
151929,
},
["Search for Kaz Clean-Up"] = {
151930,
},
["Prepared Meal"] = {
151931,
},
["Focus on Player"] = {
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
["Carrying Meat"] = {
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
["Crystalmancy"] = {
151955,
151958,
},
["Ogre Drag"] = {
151959,
},
["Slaver's Rage"] = {
151965,
},
["What the Draenei Found: Summon Outro"] = {
151967,
},
["Arrive at Outcast Camp"] = {
151969,
},
["Eye of Mordresh"] = {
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
["Chain Grip"] = {
151990,
151991,
152000,
152024,
156173,
156174,
156175,
},
["Slag Spines"] = {
151992,
},
["Festering Poison"] = {
151998,
151999,
},
["Charges Remaining: Summon Satchel Charge C"] = {
152002,
},
["Obsidian Spines"] = {
152015,
152037,
152065,
152066,
},
["Mud Effect"] = {
152017,
},
["Bloodmaul Supplies"] = {
152022,
152034,
152036,
},
["Mulled Alterac Brandy"] = {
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
["Carry Orcs"] = {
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
["Shock Bola"] = {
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
["Empowered Flames"] = {
152091,
152092,
},
["Flung Trap Root"] = {
152093,
},
["Freezing Gaze"] = {
152094,
152095,
152096,
},
["Summon Icebrood Pup"] = {
152097,
152098,
152099,
152102,
},
["I just threw Wander Clouds"] = {
152100,
},
["Acidic Spittle"] = {
152101,
152133,
347273,
},
["Summon Aku'mai Venom"] = {
152103,
152104,
152105,
152106,
},
["Grimoire of Supremacy"] = {
152107,
},
["Fire Bombardment"] = {
152113,
},
["Clarity of Will"] = {
152118,
},
["Sparkle Marker"] = {
152125,
},
["Squeal"] = {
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
["Play Cyclone Scene"] = {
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
["Venom Rush"] = {
152152,
256522,
298543,
298544,
298545,
},
["Floating Dagger"] = {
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
["Shadow Ritual"] = {
152158,
160603,
425172,
435471,
1238244,
},
["What the Draenei Found: Summon Darktalon B"] = {
152159,
},
["Bile Cloud"] = {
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
["Floating Dead"] = {
152171,
160467,
178094,
},
["Harness Crystals"] = {
152172,
153162,
},
["Whirling Dragon Punch"] = {
152175,
158221,
196742,
451767,
},
["Kiln Kick"] = {
152177,
},
["Kiln Fire"] = {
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
["Rooter joins the group"] = {
152206,
},
["Kill Credit - Gorgrond - Stray Animal -  Rooter the Ravenous Quest - Kill Credit (JP3)"] = {
152207,
},
["Constrictor Vine"] = {
152210,
152218,
152224,
152231,
152232,
152233,
152287,
},
["Bodyguard"] = {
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
["Murloc Slop"] = {
152214,
152215,
152303,
},
["Fiery Flourish"] = {
152216,
417772,
426524,
427506,
427507,
},
["Summon Rooter (Jp3)"] = {
152219,
},
["Euphoria"] = {
152222,
331937,
338838,
},
["Wrought Iron Havoc: Iron Horde Crate - Open"] = {
152228,
},
["Crystal Harvesting"] = {
152230,
152345,
152346,
},
["Healing Hydration"] = {
152241,
152242,
},
["Adaptation"] = {
152244,
195756,
195845,
195885,
195895,
214027,
234756,
235757,
273890,
273933,
336135,
336136,
336145,
336146,
},
["Grapeshot Blast"] = {
152247,
152248,
158695,
158696,
},
["Spike Shot"] = {
152251,
},
["Clean Up Throne Room Auras"] = {
152260,
},
["Empowered Seals"] = {
152263,
172319,
},
["Climb the Chain Cancel"] = {
152264,
},
["Needle Punch"] = {
152265,
},
["Puncturing Pummel"] = {
152266,
},
["Setup"] = {
152271,
361996,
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
["Anger Management"] = {
152278,
},
["Breath of Sindragosa"] = {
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
["Vine Strike"] = {
152282,
},
["Summon Darktalon A"] = {
152285,
},
["Summon Darktalon B"] = {
152286,
},
["Crumble"] = {
152289,
152322,
152323,
171028,
171032,
374013,
1293909,
},
["Cinder Splash"] = {
152298,
152299,
},
["Murloc Squished"] = {
152300,
},
["Sacrificial Ritual"] = {
152308,
156708,
162584,
1306962,
1306965,
},
["Purple Shadowy"] = {
152311,
},
["Area Trigger - Baby Centipede"] = {
152321,
},
["Sabotage War Machine"] = {
152324,
155930,
},
["Get the Ogre: Summon Cosmetic Slavemaster Ok'mok"] = {
152326,
},
["Crumbling Charge"] = {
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
["Out of Bounds (6.0 BlizzCon Horde Leash)"] = {
152344,
},
["Flight of the Phoenix"] = {
152348,
},
["Medium Fire"] = {
152352,
159946,
},
["Sawing Chop"] = {
152354,
},
["Frag Grenade"] = {
152358,
152359,
},
["Spear Flurry"] = {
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
["Obliterator Barrage"] = {
152368,
152371,
152372,
152409,
},
["Obliterator Charge"] = {
152373,
},
["Kill Credit - Gorgrond - Giant Cauldronl -  Live Centipede Quest - Kill Credit (JP3)"] = {
152377,
},
["Out of Bounds (6.0 BlizzCon Alliance Leash)"] = {
152381,
},
["Obliterator Armor"] = {
152387,
},
["Shadowy Ghost Visual (Purple)"] = {
152388,
250609,
278810,
284675,
295711,
},
["Irrepressible Rage"] = {
152393,
152400,
152413,
152415,
152416,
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
["Bipsi's Bobbing Berg"] = {
152421,
},
["Rafting Visual (Ice)"] = {
152422,
},
["Send General Trigger 41"] = {
152424,
},
["Fill Progress Bar"] = {
152435,
152465,
},
["Summon Iron Horde"] = {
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
["Cancel Progress Bar"] = {
152438,
},
["Bastion Rise: Nuke Client-Side Scene"] = {
152444,
},
["Bastion Rise: Client-Side Fire Scene Controller"] = {
152445,
},
["Hammer Crater"] = {
152446,
152449,
152458,
152472,
},
["Obscured Vision"] = {
152447,
152448,
152452,
173640,
268283,
},
["Forcecast Summon Iron Horde Wave 2"] = {
152451,
},
["Healing Light"] = {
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
["Firefury Trial"] = {
152475,
152604,
152664,
178626,
178627,
},
["Visual Bunny"] = {
152477,
152482,
},
["Clear Nearby Blocks"] = {
152479,
},
["Big Lightning Visual"] = {
152483,
},
["Lightning Finale"] = {
152485,
},
["Clear Elekk Lake Visual Bunny"] = {
152487,
},
["Forcecast Clear Elekk Lake Visual Bunny"] = {
152488,
},
["Spew Oil"] = {
152490,
459666,
459669,
459671,
459674,
459678,
468545,
},
["Cosmetic - Smoke Transform"] = {
152491,
},
["Bomb Satchel"] = {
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
["Gronnstalker's Trophy"] = {
152510,
152512,
152513,
152514,
},
["Withdraw"] = {
152511,
268752,
312622,
},
["Black Powder"] = {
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
["Supplies Burned"] = {
152525,
},
["Camp Burned"] = {
152527,
},
["Withdraw Eligible Ping"] = {
152529,
},
["Head Bang"] = {
152530,
},
["Flick Match"] = {
152536,
152537,
152596,
},
["Oil Pot"] = {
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
["Oil Covered Feet"] = {
152553,
},
["Y'kish Responds: Greatscar Intro- (JP3)"] = {
152554,
},
["Shadow Ritual 2"] = {
152557,
},
["Black Energy Hole"] = {
152558,
152588,
},
["Barricade Fire"] = {
152559,
},
["Tracking Quest Complete - Greatscar Intro"] = {
152565,
},
["Refugee Concerns"] = {
152567,
152595,
},
["Marcio's Test Aura [DNL]"] = {
152570,
},
["Search Karabor Defender"] = {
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
["Slip and Fall"] = {
152583,
},
["Time Left"] = {
152585,
},
["Cinderling Squish"] = {
152586,
},
["Pedal to the Metal"] = {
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
["Molten Breath"] = {
152613,
152614,
152615,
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
["Farmhand Warning"] = {
152641,
},
["Plant Attackers"] = {
152646,
},
["Cosmetic - Kick"] = {
152648,
},
["Caged Critter"] = {
152651,
152653,
},
["Self Destruction: Play Scene"] = {
152652,
},
["Self Destruction: Thaelin's Cower - QZ-S 1 Aura Vision Rq'd"] = {
152655,
},
["Gun Shield"] = {
152656,
},
["Dorogg Encounter Secondary Condition Aura"] = {
152659,
},
["Shield Blast"] = {
152660,
152716,
312872,
},
["Iron Horde Weapons"] = {
152666,
152675,
},
["Summon Clefthoof"] = {
152667,
},
["Tusk Sweep"] = {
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
["Shield Blast Kick"] = {
152677,
},
["Smash Fence Post"] = {
152678,
},
["Backhand Smash"] = {
152679,
},
["Chain Gronn"] = {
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
["Shadow Rune"] = {
152688,
152690,
152696,
164698,
164699,
164700,
170039,
170041,
170042,
227438,
},
["Shadow Rune 2"] = {
152691,
170036,
},
["Jump to Safety"] = {
152692,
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
269565,
},
["Release the Gronn"] = {
152706,
},
["Under Attack"] = {
152714,
268428,
},
["Sabotage Gronn Gear"] = {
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
["Lacerating Strike"] = {
152724,
1288485,
1288486,
},
["Jump To Powerup"] = {
152725,
},
["Summon Iron Oiler"] = {
152729,
},
["Forcecast Summon Iron Oiler"] = {
152730,
},
["Ride Vehicle (Pacify)"] = {
152731,
},
["Magnevoid"] = {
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
["Frozen Pulse"] = {
152746,
153173,
194909,
195750,
},
["Iron Charge"] = {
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
["Bonded Mount"] = {
152751,
152936,
152957,
},
["Powerup Visual - Pitstop - Powermonger Basic"] = {
152756,
},
["Armored Peon"] = {
152758,
},
["Death Throes"] = {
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
["[UNUSED]Fog of War Machines: Quest Complete/Abandon"] = {
152761,
},
["DISABLED"] = {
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
["Sah'rhee Ghost Form"] = {
152767,
},
["Feeding Time"] = {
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
["Gronnade"] = {
152777,
152778,
},
["Greeting"] = {
152779,
152780,
152892,
307890,
},
["Aspect of the Guardian"] = {
152782,
},
["Summon Talbuk"] = {
152783,
},
["Scale Gronn"] = {
152784,
},
["Summon Gronn Rider"] = {
152788,
},
["Mod Scale 65-80%"] = {
152790,
},
["Hijack Gronn"] = {
152793,
},
["Overwhelming"] = {
152794,
358347,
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
214745,
214943,
215091,
215574,
215577,
215579,
221386,
222304,
222429,
222435,
223328,
223452,
224020,
224021,
224058,
224160,
224262,
224361,
225475,
225483,
225490,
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
261650,
262352,
262353,
262354,
262355,
262356,
262452,
262453,
263354,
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
270300,
270301,
272141,
272328,
272335,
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
291780,
292497,
297926,
298560,
301732,
301733,
302541,
305568,
306450,
307045,
307522,
307921,
314781,
315816,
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
349639,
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
198981,
203723,
210696,
262078,
263870,
281335,
312650,
364257,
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
["Void Vortex"] = {
152800,
152801,
316754,
316755,
},
["Free Yrel: Unarmed"] = {
152805,
},
["Unstable Magma"] = {
152806,
},
["Slavemaster Ok'mok"] = {
152807,
153168,
155875,
},
["Rattling Bones"] = {
152816,
192557,
274036,
},
["Shadow Word: Frailty"] = {
152819,
},
["Rescue Talbuk: Interaction Spell"] = {
152820,
},
["Hijack Iron Gronn"] = {
152823,
},
["Round Up"] = {
152825,
207413,
210112,
245298,
245305,
247989,
},
["Mod Scale 20-30%"] = {
152827,
},
["Forgetful"] = {
152828,
},
["Corrupted Healing Totem Summon"] = {
152830,
},
["Corrupted Healing Totem Aura"] = {
152833,
},
["Corrupted Healing Totem Heal"] = {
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
["Raven's Shadow"] = {
152862,
},
["Magma Explosion Supreme"] = {
152864,
178676,
},
["Danger Detector"] = {
152874,
},
["Danger Zone"] = {
152875,
},
["Jump Forward to Humanoid2 (Get Target)"] = {
152877,
},
["Talbuk Roundup"] = {
152879,
},
["Auto-Detecting Parachute (Grounded)"] = {
152882,
},
["Auto-Detecting Parachute (Check)"] = {
152886,
},
["Self-Wrapping Glider"] = {
152887,
},
["Auto-Detecting Parachute (Parent)"] = {
152889,
},
["Saberon Stealth"] = {
152891,
},
["Solar Heal"] = {
152893,
},
["Throw Y'kish Potion (JP3)"] = {
152895,
},
["Free Yrel: Force Reaction Controller"] = {
152898,
},
["Slave Disguise"] = {
152899,
},
["Send Sah'rhee Spawn Event"] = {
152900,
},
["Self-wrapping Glider Initial"] = {
152901,
},
["Summon Decommissioned Iron Shredder"] = {
152903,
152904,
161488,
161489,
},
["Craft Air Trinket"] = {
152906,
},
["Post Turn Update"] = {
152907,
},
["Auto-Detecting Parachute - Can Use"] = {
152909,
},
["Mass Dispel All"] = {
152910,
},
["Auto-Detecting Parachute - Can Use Cooldown"] = {
152915,
},
["Summon Beldos"] = {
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
["Molten Reach"] = {
152941,
},
["Reinvoke Powerup"] = {
152942,
},
["Lasso Powerup"] = {
152943,
315643,
316043,
},
["Sanctified Strike"] = {
152954,
163559,
163583,
165064,
165065,
169705,
},
["Greatscar Raven Attack"] = {
152956,
},
["Gazlowe's Solution"] = {
152958,
},
["You Can Summon Gazlowe's Solution"] = {
152959,
177843,
},
["Soul Distortion"] = {
152960,
},
["Falling Debris"] = {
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
["Explosive Gaseous Nova"] = {
152968,
},
["Explosion Wind Impact"] = {
152969,
},
["Snare"] = {
152970,
},
["Biting Flurry"] = {
152971,
152972,
},
["Unorthodox Existence"] = {
152976,
},
["Jailor Quest: Accept"] = {
152977,
},
["You Can't Summon Gazlowe's Solution"] = {
152980,
152981,
},
["Saboteur"] = {
152983,
},
["Autocannon Ready"] = {
152984,
},
["Overwrite"] = {
152985,
},
["Explosion Wind Impact + Vertical Plume"] = {
152986,
154943,
},
["Storm of the Destroyer"] = {
152987,
161121,
167819,
167935,
177380,
},
["Last Rites"] = {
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
["Summon Defender (Male)"] = {
152994,
152996,
},
["Summon Defender (Female)"] = {
152995,
152997,
},
["Throw Cudgel"] = {
153003,
},
["Spellbar Cast Visual"] = {
153004,
},
["Consecrated Light"] = {
153006,
153024,
156746,
},
["Regain Your Soul"] = {
153007,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit (JP3)"] = {
153017,
},
["Falling Dust"] = {
153019,
288603,
456177,
},
["Draenei Spirit"] = {
153020,
153021,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 02 (JP3)"] = {
153022,
},
["Kill Credit - Gorgrond - Gaint Cauldron -  Quest: Free Bird - Kill Credit 03 (JP3)"] = {
153023,
},
["Powerup Stored"] = {
153025,
},
["Auchindoun Defense Construct"] = {
153030,
156885,
156887,
156890,
156893,
},
["Thurible State"] = {
153031,
},
["Returned Soul"] = {
153033,
},
["Falling Dust w/ Rocks"] = {
153036,
},
["Target: Maximum Firepower"] = {
153050,
153078,
153081,
153083,
},
["UNUSED RJH"] = {
153054,
153056,
},
["Burn and Pillage"] = {
153055,
},
["Break Wall"] = {
153059,
},
["You're Not Worthy"] = {
153060,
},
["RRP Test Spell"] = {
153061,
193616,
},
["Break Rock"] = {
153062,
},
["You're Worthy"] = {
153063,
},
["Powerup Visual - Jump, Grabbed"] = {
153065,
},
["Steam Power"] = {
153066,
},
["Void Devastation"] = {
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
["Summon Functional Iron Shredder"] = {
153073,
153074,
},
["Powerup Visual - Shield, Grabbed"] = {
153075,
},
["Enter Thurible"] = {
153076,
},
["Rustling Bushes"] = {
153077,
153102,
153103,
},
["Deathspike"] = {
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
["Through the Looking Glass"] = {
153088,
},
["Powerup Visual - Drive, Grabbed"] = {
153090,
},
["Trigger Elekk Attacks"] = {
153091,
},
["Whispers of the Dark Star"] = {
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
["Spinning Blade"] = {
153114,
153123,
153125,
153130,
153131,
153132,
153535,
153536,
153537,
153538,
153544,
153582,
153583,
153584,
153585,
153586,
153587,
153588,
153589,
158190,
175627,
175629,
175638,
175643,
175644,
319689,
324041,
324049,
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
["Purple Shadowy Drown"] = {
153136,
},
["Four Winds"] = {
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
["Oily"] = {
153146,
},
["Quest Complete - Punishing the Pride -  Y'kish Paths to Final postion (Jp3)"] = {
153148,
},
["Summon Clickable Quest Box"] = {
153149,
153150,
153151,
248548,
248549,
},
["Train Depot/Pipeworks Choice"] = {
153152,
153156,
},
["Tracking Quest Complete - Saberon Servent Snip Scene."] = {
153155,
},
["Retreat!"] = {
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
["Ripping Claws"] = {
153161,
153163,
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
["Y'kish joins the group"] = {
153171,
},
["Kill Credit - Gorgrond - Giant Cauldron - Y'kish the Wingless Quest - Kill Credit (JP3)"] = {
153172,
},
["Summon Swiftshadow Taxi (Jp3)"] = {
153174,
},
["Burning Shrapnel"] = {
153175,
153176,
153180,
153181,
153208,
153211,
153249,
170804,
188893,
460391,
460407,
460415,
460416,
460624,
460625,
},
["Torn Feathers"] = {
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
153183,
153184,
1264356,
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
["Summon Low Born Arakkoa"] = {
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
["Overseer"] = {
153195,
154368,
},
["Mine Node"] = {
153196,
153198,
155079,
},
["Oversee"] = {
153197,
171420,
},
["Arcane Zone"] = {
153199,
157852,
},
["Daggerfall"] = {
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
["Vertical Line"] = {
153205,
},
["Horizontal Line"] = {
153206,
},
["Line Triggered"] = {
153207,
},
["Demolisher Missile"] = {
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
["Summon Stealth Dust"] = {
153218,
},
["Cosmetic - Mini Dark Portal Shader"] = {
153219,
},
["Summon Orc"] = {
153220,
153221,
153222,
},
["Dark Portal Toy Summon Logic"] = {
153223,
},
["Shadow Burn"] = {
153224,
153233,
186889,
},
["Deep Bite"] = {
153226,
},
["Fel Lash"] = {
153234,
174872,
177120,
177121,
188011,
188125,
188505,
188512,
213447,
230403,
240914,
247604,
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
["Search and Rescue: Interaction Spell"] = {
153252,
},
["Free Yrel: Tracking Her Down - Quest Accept 01"] = {
153254,
},
["Free Yrel: Tracking Her Down - Quest Accept 02"] = {
153255,
},
["Beldos' Valor"] = {
153258,
},
["Honed Crystal"] = {
153260,
},
["Muura's Blessing"] = {
153261,
},
["Polished Crystal"] = {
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
["Harmonic Crystal"] = {
153265,
},
["Ground Zero"] = {
153267,
153273,
},
["Exhume the Crypts"] = {
153268,
153275,
153276,
},
["Squishy"] = {
153270,
1251020,
},
["Destroy Object"] = {
153274,
175001,
383138,
},
["Slain Boss Cosmetic (Dead)"] = {
153277,
},
["Path of Light"] = {
153278,
},
["Mining Blackiron Rock"] = {
153279,
},
["Free Yrel: Tracking Her Down - Crate Delivered to Killstripe Completed 01"] = {
153283,
},
["Illona's Cunning"] = {
153284,
},
["Grant Steam Power"] = {
153290,
},
["Summon Foreboding Image"] = {
153291,
153321,
},
["Void Replenishment"] = {
153295,
},
["Free Yrel: Tracking Her Down - Speak with Hagrin Completed 01"] = {
153298,
},
["Quiet Suicide (Arcane)"] = {
153678,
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
["Dazing Shot"] = {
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
},
["Chain Post"] = {
153313,
},
["Pit of Sacrifice"] = {
153316,
153318,
153333,
153334,
153353,
153382,
153384,
},
["Drop Coin"] = {
153319,
178986,
231012,
274572,
},
["Loose Coins"] = {
153322,
},
["Aggro Trigger"] = {
153325,
167892,
},
["Crystal Barrier"] = {
153326,
},
["Throw High-Explosive Torch"] = {
153327,
},
["Cudgel Thump"] = {
153331,
},
["Void-Protected"] = {
153332,
},
["Dethrolled"] = {
153336,
153340,
},
["Goo Flow State Purple"] = {
153338,
},
["Iron Hammer"] = {
153341,
},
["Iron Musket"] = {
153342,
},
["Free Yrel: PC Chain to Ok'mok"] = {
153345,
},
["Cancel Parachute"] = {
153347,
339157,
},
["Harmonic Energy"] = {
153348,
153349,
},
["Free Yrel: Tracking Her Down - Quest Abandon"] = {
153350,
},
["Summon Broom"] = {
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
["Ring Gong"] = {
153376,
},
["Yrel"] = {
153377,
154197,
},
["Summon Attack Centipedes"] = {
153378,
},
["Summon Yrel"] = {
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
["Strange Crimson Energy"] = {
153383,
153388,
},
["Racing Reagents"] = {
153385,
153387,
},
["Summon Ostrich Attack (Jp3)"] = {
153390,
},
["Curtain of Flame"] = {
153392,
153396,
153400,
213448,
213449,
213450,
},
["Jump To Hazard"] = {
153397,
},
["Debug - Garrison - Create Townie, Female"] = {
153402,
},
["Free Yrel: Tracking Her Down - Cancel PC Chain to Ok'mok"] = {
153408,
},
["Bomb Timer"] = {
153409,
1299973,
},
["Test Shadow Bolt Volley"] = {
153410,
},
["Shadow Ward"] = {
153415,
177763,
301676,
},
["Clear Steam Power"] = {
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
["Guardian Eggs Sparkles"] = {
153429,
},
["Sanctified Ground"] = {
153430,
161457,
289655,
289657,
357481,
387479,
387480,
387486,
387795,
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
["Skullcracker"] = {
153470,
160690,
211810,
300296,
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
["Soul Vessel"] = {
153477,
153888,
154187,
155327,
177549,
177550,
},
["Cosmetic Shadow Channel (Right Hand)"] = {
153479,
},
["Cosmetic Soul Missiles 01"] = {
153482,
},
["Dungeon Completed"] = {
153483,
},
["Cosmetic Soul Missiles 02"] = {
153484,
},
["Fetid Spit"] = {
153485,
153496,
153680,
153681,
1306381,
1308862,
},
["Reclaiming Soul"] = {
153486,
154921,
154925,
},
["Reclaim Soul"] = {
153487,
362091,
},
["Iron Skyreaver"] = {
153489,
},
["Lava Thrower Backpack"] = {
153490,
},
["Slaver's Skeleton Key"] = {
153491,
},
["Vengeance is Mine"] = {
153492,
},
["Malevolent Crash"] = {
153499,
},
["Fel Pool"] = {
153500,
153616,
183141,
183142,
184235,
184242,
184246,
184626,
186290,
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
["Summon Aggrobots"] = {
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
["Craft Sun Trinket"] = {
153521,
},
["Craft Cyclone Trinket"] = {
153522,
},
["Plague Spit"] = {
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
["Tribal Stone"] = {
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
["Arrows"] = {
153579,
153580,
286081,
286082,
286089,
},
["Glowstep"] = {
153592,
},
["Comet Storm"] = {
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
["Thundering Smash"] = {
153599,
},
["Targeted by D'kaan"] = {
153601,
},
["Summon Iron Rider"] = {
153603,
},
["Purge of Grommar: Black Powder Keg - Explosion - Scalable 6.0"] = {
153615,
},
["Wind Ramp A"] = {
153622,
},
["Void Chains"] = {
153624,
153980,
},
["Bolt of Steel"] = {
153642,
166996,
169414,
},
["Cure Winterwasp Poison"] = {
153669,
154882,
154884,
154887,
},
["Stone Storm"] = {
153670,
153671,
153672,
153708,
153720,
1261266,
1261267,
1261268,
1261303,
},
["Shake the Earth"] = {
153673,
265709,
},
["Harden Armor"] = {
153674,
201055,
},
["Rocketeer"] = {
153675,
179252,
},
["Spellbar - Powermonger, Tallstrider"] = {
153676,
},
["Earth Crush"] = {
153679,
153732,
153735,
167246,
167514,
},
["Send Trigger"] = {
153683,
234064,
},
["Soul Missile Visual"] = {
153684,
},
["Necrotic Pitch"] = {
153689,
153690,
153691,
153692,
},
["Thunderfall Gronn Chains (Left Hand)"] = {
153695,
},
["Thunderfall Gronn Chains (Right Hand)"] = {
153696,
},
["Water Rush"] = {
153699,
},
["Thunderfall Gronn Struggle"] = {
153700,
},
["Create Draenic Iron Ore"] = {
153702,
},
["Summon Frost Wolf"] = {
153703,
153830,
},
["Boulder Cosmetic"] = {
153704,
},
["Shadowmoon - MRN Test"] = {
153711,
},
["Thunderfall Gronn Break Free"] = {
153712,
},
["Volatile"] = {
153714,
180456,
180603,
181362,
203027,
217705,
220156,
229971,
237720,
246892,
378125,
388631,
1273104,
1273124,
1273302,
1273303,
1296702,
1303019,
1303027,
1303031,
},
["The Light of Their Love"] = {
153715,
},
["Serene"] = {
153716,
},
["Tremor"] = {
153717,
153786,
153793,
153808,
179632,
228801,
261984,
334872,
334874,
362336,
369660,
369662,
369663,
369664,
369665,
369725,
391147,
455622,
1218266,
1218487,
},
["Racing Strider"] = {
153722,
179283,
179750,
},
["Fel Spark"] = {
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
["Pain Wrencher"] = {
153730,
},
["Cosmetic Throw"] = {
153734,
400832,
},
["Spear Strike"] = {
153737,
},
["Farmhand Sobbing"] = {
153738,
154520,
},
["Escaping Refugee"] = {
153740,
153744,
154525,
},
["Pulsing Battery"] = {
153741,
153751,
},
["Create Area Trigger"] = {
153745,
180949,
180951,
244385,
266929,
292439,
302808,
446897,
},
["Shocking Lash"] = {
153748,
153750,
},
["Racer, Basic"] = {
153756,
},
["Attack Warning"] = {
153758,
},
["Shipyard"] = {
153760,
},
["Claws of Argus"] = {
153762,
153764,
153772,
},
["Summon Karmaan"] = {
153763,
},
["Strong Bite"] = {
153769,
153770,
167945,
},
["Blackrock Crucible"] = {
153771,
154111,
},
["Charging Buffet"] = {
153774,
},
["Demonic Intrusion"] = {
153775,
153777,
164127,
164128,
},
["Mokrik Bombs"] = {
153776,
},
["Rallying Banner"] = {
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
["Pierced Armor"] = {
153795,
167615,
},
["Event Controller Stack Wave 0"] = {
153796,
165332,
},
["Summon Solar Flare"] = {
153810,
153827,
160964,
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
["Create Adder's Tongue"] = {
153838,
},
["Create Ancient Lichen"] = {
153839,
},
["Create Arthas' Tears"] = {
153840,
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
["Debug - Garrison - Create Townie, Male"] = {
153893,
},
["Debug - Garrison - Create Townie, Spread, Male"] = {
153894,
},
["Rending Cleave"] = {
153897,
167815,
272273,
341827,
341833,
412505,
},
["Summon Susanna"] = {
153900,
153951,
},
["Mill Lifebloom Orchids"] = {
153901,
},
["Lifebloom Orchid"] = {
153902,
},
["Dervish"] = {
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
["Excite"] = {
153923,
},
["Emblazoned Explosion"] = {
153924,
},
["Giving Draenei Weapon"] = {
153925,
},
["Debug - Garrison - Create Object, Signpost"] = {
153927,
},
["Add Riverbeast Heart"] = {
153928,
},
["Heart Added"] = {
153930,
},
["Splatter Shot"] = {
153931,
},
["Add Sporebat Venom"] = {
153932,
},
["Venom Added"] = {
153933,
},
["Add Poisonvine Frond"] = {
153934,
},
["Frond Added"] = {
153935,
},
["Shrapnel Storm"] = {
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
["Shackled Soul"] = {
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
["Summon Podling"] = {
153953,
153975,
},
["Cast Down"] = {
153954,
153955,
156789,
165845,
1253998,
},
["Give Weapon Item"] = {
153956,
},
["Frond Chosen"] = {
153957,
},
["Pollinating"] = {
153958,
153965,
153968,
327334,
367181,
},
["Venom Chosen"] = {
153959,
},
["Herb Chosen"] = {
153960,
},
["Mokrik Explodes"] = {
153963,
154091,
},
["Save Wolf Home: Cosmetic Combat Attack Slam"] = {
153966,
},
["Heart Chosen"] = {
153969,
},
["Add Moonlit Herb"] = {
153970,
},
["Teleport to 5"] = {
153972,
},
["Herb Added"] = {
153973,
},
["Debug - Garrison - Create Townie, Blacksmith"] = {
153976,
},
["Staff of Souls"] = {
153978,
154038,
155848,
},
["Debug - Garrison - Create Object, Blacksmith, Anvil"] = {
153979,
},
["Incendiary Shell"] = {
153981,
},
["Mechanical Tallstrider"] = {
153982,
},
["Torn Spirits"] = {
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
199289,
200206,
201232,
204950,
206527,
208624,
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
232588,
262221,
263335,
324873,
345012,
345016,
345017,
345018,
345101,
415411,
},
["Bone Crusher"] = {
153998,
167107,
259532,
394869,
394886,
},
["Debug - Garrison - Activate Object - Custom 1"] = {
154003,
},
["Give Item - Iron Horde Weapons"] = {
154007,
},
["Drowned"] = {
154010,
262262,
},
["Blackrock Rabies"] = {
154017,
},
["No Escape"] = {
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
["Bloody Chop"] = {
154023,
},
["Being Strangled"] = {
154026,
},
["Defender"] = {
154027,
154051,
402500,
402678,
},
["Arbiter"] = {
154028,
154050,
},
["Lens Flare"] = {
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
["Rebellious Spirit"] = {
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
["Frantic Mauling"] = {
154039,
154041,
},
["Call Thaelin Darkanvil"] = {
154040,
154042,
},
["Blazing Ground"] = {
154043,
236842,
},
["Shadow Channel"] = {
154045,
155680,
161748,
163286,
234289,
1308656,
},
["Teleport to 3"] = {
154046,
},
["Teleport to 9"] = {
154048,
},
["Call Adds"] = {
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
["Shielding"] = {
154055,
158641,
168264,
169075,
365639,
369019,
412132,
412133,
412134,
412146,
412147,
412148,
412149,
434394,
},
["Teleport Logic"] = {
154057,
},
["Debug - Garrison - Create Object, Blacksmith, Forge"] = {
154061,
},
["Debug - Garrison - Create Object, Blacksmith, Trough"] = {
154062,
},
["Anchorite"] = {
154065,
154082,
},
["Ride Black Iron Cannon Base"] = {
154071,
},
["Beam"] = {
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
376763,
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
["Hologram-ify"] = {
154084,
154806,
155059,
167131,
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
["The Eldest - Reset"] = {
154089,
},
["Shotgun Blast"] = {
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
["Pale Trap"] = {
154094,
},
["Save Wolf Home: Zhakta Slain Step Complete 01"] = {
154095,
},
["Save Wolf Home: Zhakta Slain Step Complete 02"] = {
154096,
},
["Summon Trap"] = {
154097,
},
["Save Wolf Home: Trokar Slain Step Complete 01"] = {
154098,
},
["Save Wolf Home: Trokar Slain Step Complete 02"] = {
154099,
},
["Blackrock Crucibles and Their Uses"] = {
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
["Summon Blackrock Elemental"] = {
154106,
},
["The Farseer: Warleader Gargrak Slain Step Complete 01"] = {
154107,
},
["The Farseer: Warleader Gargrak Slain Step Complete 02"] = {
154108,
},
["Fiery Smash"] = {
154110,
154113,
154115,
154132,
},
["Summon Pale"] = {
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
["Iron Barrage"] = {
154145,
154153,
154154,
154155,
167856,
167857,
169311,
169312,
},
["Escape Button"] = {
154148,
},
["Light Ray"] = {
154150,
1287905,
},
["Summon Rok'nar"] = {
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
215877,
216536,
217479,
217510,
217675,
217872,
223407,
223455,
224455,
225255,
228441,
228499,
228530,
228574,
232765,
251300,
262011,
262079,
324719,
},
["Debug - Garrison - Job - Infirmary - Operating Table, Heal"] = {
154158,
},
["Molten Steel"] = {
154160,
385273,
385281,
385292,
398086,
398096,
},
["Create Draenic Steel Ingot"] = {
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
["Disposition"] = {
154172,
157953,
},
["Mature Kaliri"] = {
154180,
},
["Empower Warbird"] = {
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
["Call to Arms Alert Sentry"] = {
154190,
},
["Crash of Darkness"] = {
154191,
154192,
},
["Spotlight Visual"] = {
154198,
},
["Remove Banner Summons"] = {
154199,
},
["Tidal Crash"] = {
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
["Summon Thunderhoof"] = {
154204,
},
["Summon Roka"] = {
154205,
},
["Sentry Death"] = {
154209,
},
["Pale Cave: Maintain Summon - Roka Guardian"] = {
154211,
},
["Sentry Inactive"] = {
154213,
},
["Call to Arms Alert"] = {
154215,
},
["Solar Healing Nova"] = {
154216,
},
["Return Roka"] = {
154220,
},
["Felblast"] = {
154221,
167092,
178837,
209017,
222156,
239635,
239636,
},
["Whip Splash"] = {
154224,
167439,
188281,
},
["Overseen no more"] = {
154225,
},
["Rune Glow"] = {
154226,
},
["Debug - Garrison - Create Townie, Infirm Follower"] = {
154229,
},
["Debug - Garrison - Hover"] = {
154230,
},
["Sticky Spores"] = {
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
["Slimey"] = {
154241,
},
["Cosmetic - Drink On Ground State"] = {
154242,
},
["Durotan Area Trigger"] = {
154245,
},
["Debug - Garrison - Create Object, Blacksmith, Ingot"] = {
154246,
},
["Shamanstone: Blessing of the Wolf"] = {
154253,
154274,
},
["Blessing of the Wolf"] = {
154255,
154256,
},
["Debug - Garrison - Dowse At Trough"] = {
154258,
},
["Shamanstone: Spirit of the Wolf"] = {
154259,
154275,
155347,
},
["Radiant Fury"] = {
154261,
154262,
154264,
154301,
155525,
157786,
157787,
157788,
157789,
299093,
},
["Warden's Chain"] = {
154263,
154639,
154683,
154831,
},
["Unharnessed Power"] = {
154265,
},
["Ride Roots"] = {
154278,
},
["Ner'zhul's Ritual"] = {
154281,
154966,
154979,
154985,
154995,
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
["Power Conduit"] = {
154294,
154315,
166168,
177587,
},
["Very Well Fed"] = {
154295,
},
["Disrupting Conduit"] = {
154296,
},
["Ner'zhul Finale Skybox"] = {
154297,
},
["Totally Generic Chains"] = {
154298,
},
["Suicide, Always"] = {
154299,
},
["Debug - Garrison - Create Object, Infirmary, Cloth Bolt"] = {
154300,
},
["Seal Conduit"] = {
154302,
154900,
154901,
},
["Bound Revenant"] = {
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
["Stagnant Wheeze"] = {
154311,
154377,
154379,
},
["Gasping Maw"] = {
154312,
},
["Bashing Skull"] = {
154313,
},
["Heaving Craw"] = {
154314,
},
["Debug - Garrison - Create Object, Infirmary, IV"] = {
154316,
},
["Regenerating"] = {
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
["Summon Drek'thar"] = {
154322,
154323,
154562,
154563,
154651,
154652,
},
["Unleashed Soul"] = {
154329,
1305631,
},
["Summon Tess Greymane"] = {
154330,
154344,
},
["Decaying Glob"] = {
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
["Summon Kadus"] = {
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
["Omen of Death"] = {
154350,
154351,
154352,
154353,
175988,
177691,
},
["Psychic Terrors"] = {
154354,
154356,
154359,
154362,
154382,
},
["Heal Passengers 100%"] = {
154358,
},
["Administering Potion"] = {
154361,
},
["Moving Target: Summon Iron Wolf"] = {
154378,
},
["Summon Hemma"] = {
154380,
},
["Ride Rockhoof"] = {
154385,
154389,
},
["Inspecting"] = {
154390,
220521,
243391,
254961,
254964,
254965,
254969,
261760,
272150,
305145,
324122,
324123,
324515,
324604,
324762,
330057,
330059,
330774,
331913,
360275,
364503,
364546,
367384,
372637,
373505,
373506,
373507,
373508,
389418,
407514,
410145,
414269,
414276,
425209,
434291,
443244,
465561,
471327,
472790,
1213851,
1226498,
1226691,
1229291,
1229748,
1235090,
1235093,
1235095,
1240410,
1245378,
1245439,
1246358,
1264570,
1264617,
1280536,
1286960,
1293906,
},
["Void Barrage"] = {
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
["Solar Blast"] = {
154396,
165473,
275344,
312987,
312988,
312990,
},
["Summon Hemma and Kadus"] = {
154401,
154402,
},
["Give Item - Ritual Remains"] = {
154407,
},
["Wet Heat"] = {
154409,
},
["Iron Wolf Spear Toss"] = {
154412,
},
["Speared"] = {
154413,
353868,
404847,
},
["Blades of Steel"] = {
154417,
},
["Light Beams"] = {
154420,
158556,
158557,
198737,
233143,
241623,
241627,
},
["Debug - Garrison - Advert - Converse with passerby"] = {
154422,
},
["Ancestors' Might"] = {
154423,
154424,
154425,
154426,
155055,
},
["Debug - Garrison - Advert - Converse with passerby (target self)"] = {
154427,
},
["Lodestone Spike"] = {
154428,
154435,
},
["PvP Test Buff 6.0"] = {
154429,
},
["Naaru's Retribution"] = {
154430,
},
["Debug - Garrison - Create Object, Bench"] = {
154432,
},
["Intreraction Spell - Greblin Sparkshift"] = {
154434,
},
["Summon Scarwing"] = {
154437,
},
["Shadowy Ghost Cosmetic Spawn Spell Purple"] = {
154441,
},
["Thunderfall: Torash and Karg 01"] = {
154443,
},
["Play Ga'nar Scene"] = {
154446,
},
["Shrapnel Nova"] = {
154448,
},
["Soulbinder"] = {
154452,
},
["Child of Fury - Credit"] = {
154456,
},
["Gland Overload"] = {
154460,
154473,
},
["Ancestral Healing Wave"] = {
154461,
},
["Ritual of Bones"] = {
154462,
154468,
154469,
154559,
154671,
156312,
160445,
160537,
168639,
},
["Debug - Garrison - Create Townie, cat"] = {
154463,
},
["Debug - Garrison - Spellbar - NPCs 2"] = {
154464,
},
["Ride Boarmother"] = {
154465,
},
["Eject from Boarmother"] = {
154466,
},
["Permanent Feign Death (Flies)"] = {
154470,
235678,
321196,
365932,
},
["Learn Garrison Specialization: Recall Portal"] = {
154471,
},
["Light of the Crystal"] = {
154472,
154492,
},
["Giving Weapon"] = {
154475,
154485,
},
["Summon Zanky Rottenfist"] = {
154476,
},
["Spawn Broodling"] = {
154479,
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
["Puncturing Horns"] = {
154489,
},
["Bravery"] = {
154493,
434037,
},
["Spawn Ghosts Visual"] = {
154494,
},
["Soul Well"] = {
154507,
154509,
154510,
167291,
167296,
167305,
308427,
335542,
},
["Toxic Swill"] = {
154508,
},
["Warmth"] = {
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
["Soul Well Summon"] = {
154512,
},
["Mushroom"] = {
154515,
154517,
154595,
179123,
179125,
1327493,
1327496,
1327497,
},
["Leeching Mushrooms"] = {
154519,
},
["Death Gasp"] = {
154522,
154523,
154533,
},
["Bend Will"] = {
154527,
},
["Leeching Spores"] = {
154536,
154541,
},
["Debug - Garrison - Create Townie, Guard"] = {
154539,
},
["Work, Work"] = {
154542,
},
["Squealing Terror"] = {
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
["Clusterpult Shot"] = {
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
["Mushroom Growth"] = {
154560,
154561,
174532,
174533,
174534,
178951,
},
["Weezer Ability Timer"] = {
154564,
},
["Guard Breaker"] = {
154568,
154585,
154589,
154596,
154597,
154598,
},
["Spew"] = {
154569,
154570,
154576,
},
["Exploding Mushroom"] = {
154571,
163777,
163796,
163813,
163815,
},
["Soul Reaper Visual"] = {
154572,
},
["Summon Thrall, Drek'thar, and Wise-ear"] = {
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
["Kilrogg Portal"] = {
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
["Bio Spores"] = {
154611,
},
["Secrets of the Mushroom"] = {
154614,
},
["Shattering"] = {
154617,
330508,
375922,
375928,
375931,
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
["Full of Spores"] = {
154621,
},
["Ping Leafreader"] = {
154622,
},
["Void Mending"] = {
154623,
165031,
},
["Throw Machine Parts"] = {
154624,
},
["Debug - Garrison - Align Facing with Closest Garrison Bunny"] = {
154627,
},
["Eat Spore"] = {
154629,
},
["Sporefull"] = {
154630,
},
["Massive Swing"] = {
154632,
},
["Play Scene: Ga'nar Arrives at Beach"] = {
154634,
},
["Summon Wise-Ear"] = {
154637,
154638,
},
["SmeltCraft Scene"] = {
154640,
},
["Summon Iron Reinforcements"] = {
154643,
154644,
154645,
},
["Debug - Garrison - Populate, Increase"] = {
154649,
},
["Summon Drek'Thar, Thrall"] = {
154650,
},
["Debug - Garrison - Population, Remove People"] = {
154653,
},
["SmeltCraft - Ping"] = {
154654,
},
["Activate Turret"] = {
154659,
},
["Dark Prophecy"] = {
154660,
154687,
154689,
154690,
154691,
154692,
154716,
347106,
461126,
461128,
},
["Place Land Mine"] = {
154664,
},
["Update Player Phase/Auras After 0.5 Sec"] = {
154665,
},
["Follower: Weaponsmith Na'Shra"] = {
154672,
},
["Summon Durotan and Thrall"] = {
154673,
},
["Summon Ghost Iron Deposit"] = {
154675,
},
["Summon Trillium Deposit"] = {
154676,
},
["Summon Living Steel Deposit"] = {
154677,
},
["Dust Cosmetic"] = {
154678,
},
["Weezy"] = {
154685,
},
["Blackrock Spire Scenario"] = {
154686,
},
["Debug - Garrison - Noodle Cart"] = {
154688,
},
["Debug - Garrison - Create Bunny, Noodle Cart"] = {
154693,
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
["Debug - Garrison - Create Bunny, Noodle Cart Vendor Station"] = {
154714,
},
["Debug - Garrison - Noodle Cart, Loiter Bunny"] = {
154717,
},
["Arm Tuurem Refugees: Interaction Spell"] = {
154721,
},
["Armed"] = {
154722,
165949,
179670,
192444,
196769,
265491,
267489,
278786,
291154,
291557,
350079,
396653,
441767,
453441,
472815,
1294731,
1294843,
},
["Soul Geyser"] = {
154724,
154727,
154737,
154739,
},
["Debug - Garrison - Push Advert to Self - Vendor"] = {
154726,
},
["Warden's Hammer"] = {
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
["Ritual of Destruction"] = {
154733,
154734,
154735,
154805,
154822,
154823,
154974,
171717,
},
["Arcane Acuity"] = {
154742,
},
["Touch of Elune"] = {
154748,
},
["Earthpounder"] = {
154749,
154757,
154764,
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
["Spirit of the Frostwolves"] = {
154760,
},
["Weak Immune System"] = {
154761,
},
["Summon Ancient Soul"] = {
154763,
},
["Summon Spores"] = {
154765,
},
["Wake Up"] = {
154767,
203829,
210000,
257330,
262040,
348916,
},
["Bringing Down the Canyon"] = {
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
["Ancient Suffering"] = {
154781,
},
["Jagahari's Shield"] = {
154782,
},
["Summon Spirit Binder"] = {
154784,
},
["Debug - Garrison - Smelting"] = {
154786,
},
["Take the Plunge"] = {
154787,
},
["Fail Safe Immunity"] = {
154788,
},
["Spirit Binder"] = {
154789,
},
["Soul Wave"] = {
154790,
154794,
},
["Jagahari's Charm"] = {
154791,
154792,
},
["Spirit Bind"] = {
154793,
154809,
307786,
},
["Stealth Animation"] = {
154795,
},
["Touch of Elune - Day"] = {
154796,
},
["Touch of Elune - Night"] = {
154797,
},
["Kill Credit - Gorgrond - Forgotten Caves - Invite Greblin - Kill Credit (JP3)"] = {
154804,
},
["Deeprock Salt"] = {
154807,
},
["Ride Vine"] = {
154812,
},
["Summon Frost Lotus"] = {
154816,
},
["State Applicator"] = {
154818,
},
["Test Interact Spell"] = {
154819,
},
["Spore Bomb"] = {
154824,
154825,
154826,
231456,
231463,
231465,
231466,
231468,
},
["Healing Vine"] = {
154829,
154830,
},
["Gol'kosh Cosmetic Sustain Aura"] = {
154832,
},
["Throw Charm"] = {
154833,
},
["Split Soul"] = {
154834,
224364,
224373,
},
["Soul Split"] = {
154835,
322557,
340707,
1306147,
},
["Spirit Wave"] = {
154836,
1305638,
},
["Unshackle Souls"] = {
154837,
154839,
},
["Rat Pack"] = {
154838,
230240,
270208,
},
["Void Stasis"] = {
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
["Summon Corpses"] = {
154862,
155461,
},
["Debug - Garrison - Target Says - Guard 01b"] = {
154869,
},
["Award - Frightened Volen"] = {
154871,
},
["Send Durotan Cheer Event"] = {
154872,
},
["Divination"] = {
154873,
1227628,
},
["Check Vault"] = {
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
["Administering Antidote"] = {
154883,
154888,
1256543,
1256557,
},
["Recalibrating Targetting Mechanism"] = {
154886,
},
["Jumping Smash"] = {
154889,
154891,
},
["Debug - Garrison - Create Object, Tombstone"] = {
154893,
},
["Safety Protocols"] = {
154894,
},
["Summon Velen"] = {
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
["Boarmother Kuu'rat"] = {
154897,
},
["Thunder Cacophony"] = {
154899,
},
["Debug - Garrison - Create Object, Look at Me Object"] = {
154902,
},
["Argus Hologram"] = {
154903,
},
["Fury of Frostfire: Summon Conversation Stalker"] = {
154905,
},
["Summon Kil'jaeden Expert"] = {
154908,
},
["Summon Velen Expert"] = {
154909,
},
["Summon Naaru Expert"] = {
154910,
},
["Summon Crash Expert"] = {
154911,
},
["Summon Argus Expert"] = {
154912,
},
["Ga'nar's Fury"] = {
154913,
},
["Lava Slash"] = {
154914,
154915,
155297,
155314,
155318,
155357,
247084,
},
["Craft Defense Prism"] = {
154917,
154918,
},
["Summon Mini Dark Portal"] = {
154919,
},
["Soul Aura"] = {
154920,
351471,
},
["Life-Pact"] = {
154923,
154924,
159308,
159309,
159317,
159320,
159353,
},
["Summon Life-Pact Familiar"] = {
154926,
},
["Life-Pact: Sacrifice"] = {
154927,
159310,
},
["Dark Tempest"] = {
154928,
154929,
154930,
154931,
},
["Molten Torrent"] = {
154932,
154938,
155402,
155847,
155849,
155852,
155890,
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
208879,
},
["Soulless"] = {
154947,
319539,
},
["Pin Down"] = {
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
["Summon Soul Crystal"] = {
154958,
},
["Soulnado"] = {
154967,
154971,
154973,
154976,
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
["Inferno Breath"] = {
154988,
154989,
154991,
154997,
154998,
155026,
392284,
},
["Reap"] = {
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
434412,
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
1261679,
1295749,
1301136,
1301137,
1301138,
1301139,
1301140,
1311839,
1311840,
1311841,
},
["Engulfing Fire"] = {
154996,
155025,
155029,
155031,
155056,
},
["Summon Ormus"] = {
155001,
},
["Summon Redemption"] = {
155002,
250859,
},
["Shadow Torrent"] = {
155014,
155015,
155016,
155018,
},
["Skull Eater Cosmetic"] = {
155021,
},
["Enslave Chains"] = {
155024,
},
["Searing Fangs"] = {
155028,
411730,
},
["Seared Flesh"] = {
155030,
318565,
},
["Monstrous Claws"] = {
155032,
},
["Monstrous Swipe"] = {
155033,
283091,
},
["Frostfire Finale Scenario - Attack Boss"] = {
155034,
},
["Summon Orac"] = {
155035,
},
["Soul Bomb"] = {
155036,
346592,
346593,
346594,
346596,
346597,
346598,
346622,
346623,
},
["Unlocking Chest"] = {
155038,
168128,
170675,
356265,
411436,
},
["Power of Fortification"] = {
155040,
158012,
},
["Arena Master's War Horn"] = {
155042,
155043,
},
["Debug - Garrison - Push Advert to Self - Infirmary Cot"] = {
155044,
},
["Summon Frostwolf Pup"] = {
155045,
},
["Interact Spell"] = {
155046,
155071,
},
["Cosmetic - Arakkoa Scout Carrying Frostwind Rock A01"] = {
155048,
},
["Gladiator Charge"] = {
155054,
},
["Magma Pool"] = {
155057,
164173,
164177,
164189,
215679,
283957,
374545,
374554,
391476,
},
["Rend and Tear"] = {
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
["Rekindle"] = {
155064,
185828,
225814,
253193,
},
["Ripping Claw"] = {
155065,
},
["Downed"] = {
155068,
},
["Charring Breath"] = {
155074,
155745,
},
["Garrison Owner"] = {
155075,
},
["Fel Ground Crack"] = {
155076,
228656,
228657,
},
["Overwhelming Blows"] = {
155077,
155078,
},
["Inferno Slice"] = {
155080,
158953,
},
["Summon Ice Spider"] = {
155082,
},
["Removing Slave Collar"] = {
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
["Giant Draenor Clam"] = {
155089,
},
["Summon Shivertail's Mother"] = {
155090,
},
["Summon Found Pup 001"] = {
155091,
},
["Initiate's Blade"] = {
155092,
},
["Summon Found Pup 002"] = {
155093,
},
["Summon Found Pup 000"] = {
155094,
},
["Yellow Exclamation"] = {
155096,
155098,
196230,
196231,
},
["Gronn's Rage"] = {
155097,
155099,
},
["Freeing"] = {
155103,
159378,
178389,
188455,
188462,
189457,
194321,
207930,
222387,
222693,
253096,
254991,
258632,
260624,
276750,
291308,
296317,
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
["Soul Storm"] = {
155105,
155106,
155109,
1288806,
1288872,
1288880,
1288896,
1288897,
1288907,
1288939,
1288948,
},
["Nether Shield"] = {
155110,
155113,
156729,
},
["Personal Hologram"] = {
155111,
162214,
},
["Scythe Swipe"] = {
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
["Saving a Volen"] = {
155122,
},
["Frightened Volen Rescued or Killed"] = {
155124,
},
["Climbing Rope Aura"] = {
155125,
},
["Climbing Rope"] = {
155126,
},
["Captivity Chains"] = {
155136,
},
["Play Client-Side Scene: Telescope Orgrim"] = {
155137,
155477,
156010,
156142,
},
["Spiders"] = {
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
["Overpowered"] = {
155147,
428064,
},
["Kindling"] = {
155148,
1254194,
},
["Thermal Void"] = {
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
["Unlock Whelp Cage"] = {
155155,
},
["Summon Named Frostwolf 001"] = {
155156,
},
["Update Phases/Remove Spirit World Debuff"] = {
155162,
},
["Reactive Earth Shield"] = {
155171,
155173,
156966,
},
["Loading"] = {
155180,
155181,
365925,
1238250,
1238251,
1238252,
1238256,
1238257,
1238258,
1238259,
},
["Cosmetic (Dead)"] = {
155184,
},
["Containment"] = {
155185,
155265,
155266,
155267,
224182,
304179,
1231675,
},
["Cauterize Wounds"] = {
155186,
},
["Savage Howl"] = {
155198,
155208,
},
["Suppression Device"] = {
155203,
},
["Unchain Proto-Dragon"] = {
155205,
},
["Intimidating Smash"] = {
155206,
},
["Blast"] = {
155209,
155239,
158259,
173764,
221864,
269416,
269420,
269984,
278029,
283543,
291907,
309024,
357506,
360176,
360177,
369863,
405531,
1270419,
1296937,
},
["Remove Invisibility"] = {
155210,
},
["Douse"] = {
155211,
279531,
279532,
},
["Summon Dark Amalgamation"] = {
155212,
155227,
},
["Suicide (No Log, Wood Burst)"] = {
155214,
},
["Destroying Mining Supplies"] = {
155218,
},
["Seeds of Dissonance"] = {
155219,
155220,
},
["Lone Wolf"] = {
155228,
164273,
295390,
},
["Avalanche Palm"] = {
155230,
},
["Corruption Removed"] = {
155231,
155232,
},
["Dormant"] = {
155233,
160641,
180159,
255700,
305362,
319129,
327456,
335864,
336357,
373634,
384085,
387456,
390297,
392094,
392199,
392201,
392202,
392204,
426987,
426988,
428042,
442224,
446123,
468790,
1235986,
1246379,
1246822,
},
["Soul Tempest"] = {
155234,
155258,
155261,
155293,
155303,
155350,
},
["Play Client-Side Scene: Flowerpicker Homage"] = {
155237,
},
["Tempered"] = {
155240,
},
["Left Piston"] = {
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
["Right Piston"] = {
155255,
},
["Summon Rakla"] = {
155257,
},
["Attacking While Invisible"] = {
155262,
},
["Auspicious Spirits"] = {
155271,
},
["Vengeful Axe"] = {
155279,
155292,
},
["Cannonball Barrage"] = {
155280,
155281,
155282,
155283,
155284,
155295,
155296,
},
["Heart of the Furnace"] = {
155288,
},
["Ground Punch"] = {
155294,
},
["Burning Body"] = {
155298,
166401,
194065,
194067,
194068,
194069,
},
["Kaz Visuals"] = {
155302,
},
["Burnt Body"] = {
155304,
},
["Award Loot - PvP - Battleground - Winner - Gold"] = {
155306,
},
["Award Loot - PvP - Battleground - Loser - Bronze"] = {
155307,
},
["Place Blasting Charge"] = {
155308,
},
["Summon Kaz"] = {
155309,
},
["Shamanstone: Touched by Fire"] = {
155313,
155315,
},
["NLC Aura Test"] = {
155316,
},
["Touched by Fire"] = {
155317,
},
["Fire Beltch"] = {
155319,
155322,
},
["Unstoppable"] = {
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
["Petrifying Slam"] = {
155323,
155326,
155798,
},
["Rubble Open Visual"] = {
155324,
},
["Fire Pool"] = {
155325,
},
["Fire Belch"] = {
155328,
},
["Shamanstone: Touched by Ice"] = {
155333,
155334,
},
["Touched by Ice"] = {
155335,
},
["Ogrish Fortitude"] = {
155337,
},
["Blasting Charge Explosion"] = {
155338,
},
["Buffeting Galefury"] = {
155339,
},
["Shamanstone: Buffeting Galefury"] = {
155343,
155344,
},
["Shamanstone: Ogrish Fortitude"] = {
155345,
155346,
},
["Blessing of the Wolf Discovered"] = {
155348,
},
["Torches"] = {
155349,
},
["Spirit of the Wolf Discovered"] = {
155351,
},
["Buffeting Galefury Discovered"] = {
155352,
},
["Ogrish Fortitude Discovered"] = {
155353,
},
["Touched by Fire Discovered"] = {
155354,
},
["Touched by Ice Discovered"] = {
155355,
},
["Flame Chain"] = {
155356,
},
["Draenei Mine Cave-In Dustfall"] = {
155359,
},
["Throw Fertilizer"] = {
155372,
},
["Bellows"] = {
155373,
},
["Talador 6.x: JLR - Side Quest - Jorune Mine - Intro Sequence Flag Quest"] = {
155374,
},
["D'kaan's Hunters Mark"] = {
155386,
},
["Draenor Agility Flask"] = {
155396,
},
["Kegstand Slam"] = {
155397,
155398,
155417,
155418,
},
["Cauterization"] = {
155419,
389487,
},
["Follow The Tracks: Area Trigger Dummy to D'kaan"] = {
155420,
},
["Face Random Non-Tank"] = {
155423,
155603,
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
["Throw Barrel"] = {
155437,
156282,
334334,
},
["Iron Boat"] = {
155439,
},
["Incoming Capsule"] = {
155440,
160773,
165666,
179581,
},
["Refine Meteorite"] = {
155445,
},
["Leafshadow"] = {
155446,
164676,
},
["Armored Elekk Tusk"] = {
155447,
},
["Mushroom of Destiny"] = {
155449,
},
["Summon Fires"] = {
155453,
},
["Fury of the Mountain"] = {
155454,
155456,
155457,
155656,
},
["Incineration Chains - Explosion"] = {
155455,
},
["Cunning of the Wolf"] = {
155458,
155565,
},
["Spirit of the Rylak"] = {
155459,
},
["Fury of the Elekk"] = {
155460,
163247,
},
["Heart of the Clefthoof"] = {
155462,
},
["Desecrator"] = {
155463,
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
345211,
345214,
345251,
369197,
369215,
423611,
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
["Ride Dethroller"] = {
155482,
},
["Void-Boiled Squirrel"] = {
155485,
},
["Sawblade to Heaven"] = {
155490,
155491,
},
["Orgrim Exposition"] = {
155495,
},
["Give 99 Mana"] = {
155496,
},
["Superheated Shrapnel"] = {
155497,
155499,
155500,
155501,
155502,
155503,
},
["Rejuvenating Serum"] = {
155498,
161203,
188938,
326376,
326377,
},
["Debilitating Ray"] = {
155504,
155505,
364030,
369983,
},
["Rib Cracker"] = {
155510,
},
["Bone Mauler"] = {
155513,
},
["Generic - 2H Melee Instakill"] = {
155516,
},
["Spine Breaker"] = {
155518,
155519,
156113,
156130,
156144,
156163,
},
["Fight Orgrim"] = {
155533,
},
["Rage Regeneration"] = {
155534,
173204,
},
["The Iron Front: Flavor Area Trigger Summon Iron Front Survivor"] = {
155535,
},
["Generic - Timer Aura - 2 Seconds"] = {
155536,
},
["Destructive Rampage"] = {
155539,
240928,
240948,
240951,
},
["World Shaking"] = {
155540,
},
["Vindicator Maraad: Dummy Attack w/Knockback"] = {
155544,
},
["Dark Emanations"] = {
155545,
},
["Iron Horde Raider: Maraad's Attackers Attack"] = {
155546,
},
["Ketya's Enhanced Armor"] = {
155551,
},
["Spam Prevention"] = {
155552,
},
["Disable Iron Shredder"] = {
155553,
},
["Clickable Box"] = {
155554,
212286,
279597,
},
["Orgrim Fight Phase"] = {
155559,
},
["Orgrim's Chains"] = {
155560,
},
["Failure Aura"] = {
155562,
167451,
217247,
},
["Bastion Rise: Client-Side Incoming Event to Maraad"] = {
155566,
},
["Injured"] = {
155569,
163790,
168215,
182726,
189201,
190251,
191344,
209720,
218268,
229079,
233537,
233839,
235560,
245970,
246309,
250085,
261835,
267154,
273873,
279598,
297249,
297945,
298676,
298686,
298687,
309890,
310672,
336702,
350661,
352852,
352980,
365354,
370226,
377142,
377945,
403831,
426863,
434087,
434094,
1239143,
1265409,
1303841,
},
["Summon Cinder Wolf"] = {
155570,
},
["Jump Out of Lava"] = {
155571,
},
["Yrel Attack"] = {
155573,
},
["Yrel Aura"] = {
155574,
},
["Guardian of Elune"] = {
155578,
213680,
},
["Lunar Inspiration"] = {
155580,
155627,
},
["Void Slave"] = {
155591,
},
["Flame Vault"] = {
155596,
},
["The Ascent - Clean up (self)"] = {
155602,
},
["Flame Infusion"] = {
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
["Seeking Embers"] = {
155610,
155611,
},
["Fire Trap - Effect"] = {
155626,
},
["Cosmetic - Camouflage State"] = {
155632,
},
["Flame On"] = {
155634,
155635,
205029,
1275858,
},
["Spirit of Rage"] = {
155636,
},
["Smash Barrier"] = {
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
230405,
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
261584,
261585,
262779,
262780,
262792,
263166,
270990,
272387,
273171,
274630,
275694,
290324,
290326,
290327,
290329,
290330,
290331,
301724,
313456,
316619,
316683,
319969,
321682,
324924,
344683,
344684,
345038,
346563,
346567,
346765,
356887,
358285,
398160,
398163,
398164,
398165,
398166,
456343,
1293188,
1293284,
},
["Durotan Enters Stonemaul"] = {
155640,
},
["Elekk Flies"] = {
155645,
},
["NPC Reaction"] = {
155647,
},
["Chest-Bump"] = {
155649,
155695,
155842,
155844,
155845,
},
["Arming"] = {
155652,
167920,
169448,
169449,
237764,
265138,
269295,
291162,
291555,
348276,
348524,
441766,
1294841,
},
["Rage Builder"] = {
155654,
},
["Red CTF Flag Visual"] = {
155655,
},
["Donning the Mask"] = {
155658,
155678,
},
["Release Slave"] = {
155666,
},
["Debug - Garrison - Create Object, Wanted Poster"] = {
155667,
},
["Destructive Smite"] = {
155673,
169158,
280155,
},
["Germination"] = {
155675,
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
["Crumbling Roar"] = {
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
["Chain Orgrim"] = {
155698,
},
["Seeding the Land"] = {
155699,
},
["Target Vehicle"] = {
155702,
},
["Rebounding Blade"] = {
155705,
155711,
},
["We Need Three Things: Black Powder Trail - Scene Aura"] = {
155717,
},
["Debark Train"] = {
155719,
156164,
163827,
},
["Black Iron Cyclone"] = {
155720,
155721,
155728,
166149,
},
["Magmacore"] = {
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
["Magmacore Jump"] = {
155732,
},
["Slag Pool"] = {
155738,
155743,
163532,
},
["Dread Raven"] = {
155741,
},
["Charged Apexis Crystal"] = {
155744,
},
["Dread Hatchling"] = {
155748,
},
["General Trigger 45 (Target Self and Summons)"] = {
155749,
},
["Cancel Summon Functional Iron Shredder"] = {
155750,
166076,
},
["Primal Magma"] = {
155754,
},
["Apexis Charge"] = {
155755,
},
["Khadgar and Durotan Conversation"] = {
155761,
},
["Ancient Lava Burst"] = {
155763,
},
["Summon Soul"] = {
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
["Create Suppression Device"] = {
155771,
},
["Debug - Garrison - NPC Takes Break - Current Target"] = {
155775,
},
["Summon Cinder Wolves"] = {
155776,
},
["Rejuvenation (Germination)"] = {
155777,
419205,
},
["Wildlife Self Fear"] = {
155778,
},
["Dark Maw"] = {
155779,
155781,
197383,
},
["Debug - Garrison - NPC Takes Break - Self Target"] = {
155780,
},
["Mastery: Nature's Guardian"] = {
155783,
159195,
},
["Self Destruction: Trigger Scene Advance"] = {
155787,
},
["Lava Geyser"] = {
155789,
155792,
216373,
216385,
216407,
402985,
403365,
403367,
},
["Blade Dash"] = {
155794,
155830,
155840,
155841,
155843,
160796,
173878,
173879,
},
["Summon Slag Shards"] = {
155799,
155800,
},
["Debug - Garrison - Push Need - 1-Shot, Despawn"] = {
155801,
},
["Debug - Garrison - Push Need - 1-Shot, Comfort"] = {
155806,
},
["Summon Kaduz"] = {
155808,
},
["Begin Data Analysis"] = {
155811,
},
["Transition: Kaz leaving Stonemaul"] = {
155812,
},
["See Torture"] = {
155813,
},
["Iron Recruiting"] = {
155817,
},
["Scorching Burns"] = {
155818,
159182,
161813,
161823,
456782,
},
["Hunger Drive"] = {
155819,
165127,
},
["Slag Shards"] = {
155821,
},
["Dummy Consume Blackrock Spell"] = {
155822,
},
["Visions from the Void"] = {
155825,
155828,
155829,
155831,
},
["Unsteady"] = {
155826,
162276,
},
["Summon Romuul"] = {
155833,
},
["Bristling Fur"] = {
155835,
204031,
362723,
362725,
},
["Iron Starlette"] = {
155838,
},
["Fire Victims"] = {
155839,
},
["Banish Samaara"] = {
155846,
},
["Summon Kyresh"] = {
155851,
},
["Frogskin Diving Cap"] = {
155853,
},
["Heat Level Increases"] = {
155855,
},
["Create Blackrock Ore"] = {
155856,
155857,
155859,
},
["Consume Blackrock Ore"] = {
155862,
},
["Borisari Quest Accept"] = {
155863,
},
["Prototype Pulse Grenade"] = {
155864,
165190,
165191,
165194,
165195,
165206,
},
["Ravaging Whirl"] = {
155865,
206851,
219114,
},
["Velen's Staff - PH MODEL"] = {
155867,
},
["Summon Velen's Staff"] = {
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
265052,
265054,
},
["Shadow Lily"] = {
155877,
},
["Summon Image of Velen"] = {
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
["Velen Charging Up"] = {
155891,
},
["No NPC Damage Below Override Points%"] = {
155893,
317703,
318002,
352930,
369446,
},
["Summon Maraad"] = {
155894,
155941,
161665,
164797,
165800,
172898,
178326,
},
["Earthshaking Collision"] = {
155897,
},
["Rolling Fury"] = {
155898,
155900,
174183,
},
["Expel Unstable Slag"] = {
155907,
155908,
155916,
},
["Lavastrike"] = {
155909,
155963,
},
["Unstable Slag Explosion"] = {
155910,
155923,
},
["Arcane Empowered"] = {
155911,
177603,
241460,
241462,
1286727,
},
["Allow Molten Torrent Cast"] = {
155912,
},
["Iron Horde Trip Mine"] = {
155918,
155919,
},
["Enkindle"] = {
155921,
168615,
168616,
168617,
168648,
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
["Slashing Chains"] = {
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
["Finale Cinematic"] = {
155940,
176892,
177097,
177100,
177106,
177107,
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
["The Iron Front: Powder Keg Explosion"] = {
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
["Crate Open"] = {
155986,
},
["Maintain Summon: The Suit Guardian"] = {
155988,
},
["Shattering Smash"] = {
155992,
158053,
159142,
165944,
168766,
301135,
301145,
301146,
301148,
301150,
301156,
302964,
343911,
408969,
408972,
408973,
1218457,
},
["Ward of the Dark Star"] = {
155993,
},
["Searing Plates"] = {
155994,
161570,
162538,
162545,
},
["Stamping Presses"] = {
155995,
158139,
160143,
160346,
160578,
160718,
174826,
178334,
},
["Create Dust Sample"] = {
155999,
},
["Spear Arm Chain"] = {
156005,
},
["Give Boss Kill Credit"] = {
156014,
},
["Ruptering Gaze"] = {
156015,
156017,
},
["Ruptering Gaze Cosmetic"] = {
156019,
158242,
},
["Create Garrison: Shadowmoon Valley Alliance"] = {
156020,
},
["Light of Ata'luur"] = {
156021,
},
["Triple Swipe"] = {
156022,
156023,
156027,
},
["Throw Slag Bombs"] = {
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
["Slag Bomb"] = {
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
["Drop the Hammer"] = {
156038,
156039,
156040,
},
["Call of Shadows"] = {
156041,
156048,
207816,
},
["Slagged"] = {
156047,
156420,
156548,
157018,
157322,
},
["Give Item - Barbed Thunderlord Spear"] = {
156049,
},
["Oglethorpe's Missile Splitter"] = {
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
["Slag Hole"] = {
156056,
156065,
157021,
},
["Brutal Kick"] = {
156058,
176194,
176688,
319167,
},
["Megawatt Filament (DND)"] = {
156059,
},
["Megawatt Filament"] = {
156060,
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
["Arcane Channel"] = {
156068,
174998,
189573,
190953,
194229,
220439,
224431,
224434,
224861,
229527,
237383,
261633,
305886,
468595,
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
162289,
},
["Thaelin's Quick Fix"] = {
156075,
},
["You Can Summon Thaelin's Quick Fix"] = {
156076,
177844,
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
["Greater Draenic Stamina Flask"] = {
156084,
156576,
},
["Ritual of the Ango'rosh"] = {
156087,
},
["Summon Grimoire of Binding"] = {
156092,
},
["Tarbomb Burst"] = {
156101,
157004,
},
["Summon Ango'rosh Spellbook"] = {
156102,
},
["Impaling Throw"] = {
156107,
156110,
156111,
156141,
168269,
168273,
168274,
175013,
},
["Gaseous Spore Pod"] = {
156108,
},
["Convulsive Shadows"] = {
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
["Gaseous Spores"] = {
156119,
156133,
156159,
},
["Summon Spirit Ogre"] = {
156121,
},
["Cosmetic - Blue Beam"] = {
156124,
},
["Meat Hook"] = {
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
327028,
327041,
327088,
327461,
327463,
327952,
334606,
454544,
},
["World Shrinker"] = {
156132,
162206,
},
["Heavy Handed"] = {
156135,
156138,
179003,
179004,
416192,
1235088,
},
["The Cleaver"] = {
156143,
156147,
},
["Submerged + 30% Grow"] = {
156145,
},
["Wild Vine"] = {
156148,
156149,
},
["Flowing Thoughts"] = {
156150,
},
["The Tenderizer"] = {
156151,
},
["Gushing Wounds"] = {
156152,
156153,
158341,
194051,
194052,
},
["Might of Ango'rosh"] = {
156154,
},
["[DND] Shadowy Ghost Visual - Custom Talador"] = {
156155,
},
["Bounding Cleave"] = {
156160,
156171,
156197,
156257,
},
["Force Reaction"] = {
156161,
177138,
268484,
273393,
398826,
},
["Khadgar and Maraad Conversation"] = {
156166,
},
["Burn Bodies"] = {
156167,
156168,
160852,
},
["Scenario Queue/Kill Credit: Speak to Khadgar"] = {
156169,
},
["Retched Blackrock"] = {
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
["Find Beast"] = {
156190,
},
["Cosmetic - Large Fire 6FX"] = {
156191,
},
["Charge Beast"] = {
156192,
},
["Summon Remnants"] = {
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
["Summon Whitefang"] = {
156205,
},
["Summon Nightstalker"] = {
156206,
},
["Summon Wise-ear"] = {
156207,
},
["Lingering Shadow"] = {
156210,
156218,
382524,
385960,
386081,
453984,
},
["Rune Active"] = {
156219,
},
["Debug - Garrison - Create Townie, Lumberjack"] = {
156221,
},
["Damaged Tanked Cosmetic"] = {
156224,
},
["Branded"] = {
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
["Damaged Tank"] = {
156226,
156227,
156229,
156230,
156231,
156232,
158002,
},
["Arcane Wrath"] = {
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
["Acid Torrent"] = {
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
["Tank Boom"] = {
156260,
},
["Screen Effect"] = {
156262,
210528,
213294,
325311,
346007,
367709,
369625,
},
["Update Phases and Zone Auras"] = {
156263,
399009,
},
["Explosive Barrel Kaboom"] = {
156265,
},
["Got a Barrel"] = {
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
["Ore Collision"] = {
156269,
347298,
347352,
347582,
347585,
347588,
347589,
347591,
},
["Shoot Rifle"] = {
156270,
1228037,
1233855,
},
["Berating"] = {
156274,
164684,
},
["Berated"] = {
156281,
166385,
},
["Launch Champion"] = {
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
363177,
372531,
},
["Chest-Bump NPC"] = {
156298,
156299,
},
["Blackrock Mortar"] = {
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
["Shrapnel Blast"] = {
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
465089,
},
["Heavy Smash"] = {
156305,
229611,
465905,
},
["Iron Rampage"] = {
156307,
156308,
},
["Lava Shock"] = {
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
["Cauterizing Bolt"] = {
156323,
160140,
160177,
1236116,
},
["Demon Wings"] = {
156326,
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
["Skall Trigger"] = {
156331,
},
["Riding Vehicle"] = {
156336,
},
["Mommy?"] = {
156339,
156342,
},
["Dummy to Confused Peachick"] = {
156343,
},
["Grommar Diving Helm"] = {
156344,
},
["Grommar Diving Suit"] = {
156347,
156353,
},
["Volcanic Bomb"] = {
156348,
156349,
156413,
458651,
458657,
458659,
},
["Bile Pool"] = {
156351,
156352,
156355,
156356,
157537,
},
["Blackrock Shrapnel"] = {
156357,
160996,
},
["Grimrail Depot"] = {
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
179033,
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
309677,
312849,
313317,
313328,
313369,
313487,
313515,
313516,
313517,
313519,
313521,
313522,
313523,
396723,
397075,
397492,
398071,
398072,
398073,
398236,
398251,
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
1224564,
1224566,
1249175,
1290719,
},
["Whirl of Blood"] = {
156366,
},
["Bloody Vortex"] = {
156367,
},
["Plagued Blood"] = {
156368,
},
["Thunderlord Outer Barrier Credit"] = {
156372,
},
["Explosive Shard"] = {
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
["Essence Transfer"] = {
156381,
244494,
252776,
252777,
366744,
366749,
},
["Nerve Shocker"] = {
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
["Iron Backhand"] = {
156398,
},
["Supply Room Explosion"] = {
156399,
},
["Molten Slag"] = {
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
["OBLITERATION"] = {
156406,
156439,
175139,
},
["Minefield Launcher"] = {
156407,
},
["High Explosive Bomb"] = {
156408,
156409,
198720,
},
["Placed Proximity Mine"] = {
156416,
},
["Draenic Agility Potion"] = {
156423,
156577,
},
["Demolition"] = {
156425,
156448,
156451,
156452,
156454,
156455,
156458,
156496,
156497,
295987,
307737,
307923,
329033,
},
["Draenic Intellect Potion"] = {
156426,
156578,
},
["Robo Rush"] = {
156427,
},
["Draenic Strength Potion"] = {
156428,
156579,
},
["Draenic Versatility Potion"] = {
156430,
156580,
},
["Debug - Garrison - Create Townie, Alchemist"] = {
156431,
},
["Draenic Channeled Mana Potion"] = {
156432,
156581,
},
["Debug - Garrison - Create Object, Alchemist - Chair"] = {
156433,
},
["Debug - Garrison - Create Object, Alchemist - Use Standing"] = {
156434,
},
["Summon Darksting Venom Stalker"] = {
156435,
156911,
},
["Draenic Mana Potion"] = {
156436,
156582,
},
["Rush Daze"] = {
156437,
},
["Healing Tonic"] = {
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
["Summon Darksting Venom"] = {
156443,
},
["Microwave Blast"] = {
156444,
},
["Draenic Rejuvenation Potion"] = {
156445,
156584,
},
["Darksting Venom Web"] = {
156447,
},
["Hyper Drill Missile"] = {
156450,
},
["Bonechewer Ropes"] = {
156456,
156459,
156462,
156463,
},
["Massive Demolition"] = {
156460,
156479,
156503,
},
["Intoxicating Visions"] = {
156461,
},
["Destructive Resonance"] = {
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
["Gorefiend Prison"] = {
156468,
},
["Infernal Energy"] = {
156470,
},
["Summon Arcane Aberration"] = {
156471,
164318,
},
["Carnage"] = {
156472,
156619,
175315,
175321,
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
["Shockstart"] = {
156473,
156474,
},
["Rubble Pile"] = {
156480,
},
["Magnetic Personality"] = {
156482,
156483,
156484,
},
["Magnetic Eruption"] = {
156485,
},
["Delayed Siege Bomb"] = {
156489,
158084,
159480,
159481,
159482,
160050,
162286,
174816,
},
["Summon Bonechewer Spear"] = {
156490,
},
["Create Reset Area Triggers"] = {
156492,
},
["Bonechewer Spear"] = {
156495,
},
["Gravity Void"] = {
156499,
156502,
156516,
},
["Cosmetic Spear"] = {
156504,
},
["Creeping Visions"] = {
156512,
},
["Despawn Illusions"] = {
156514,
},
["Demonic Essence"] = {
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
["Blaze Control"] = {
156532,
},
["Blaze Growth"] = {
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
210257,
350270,
397498,
397723,
397891,
397895,
},
["Dark Star"] = {
156539,
156545,
156551,
178607,
178609,
184540,
327377,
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
["Ride Pale Gargantuan"] = {
156540,
},
["Eject from Pale Gargantuan"] = {
156541,
},
["Crippling Suplex"] = {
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
["Moving Train"] = {
156553,
156554,
165197,
176312,
176822,
176823,
},
["Draenic Philosopher's Stone"] = {
156560,
157136,
},
["Crescent Oil"] = {
156585,
},
["Alchemist's Cauldron"] = {
156586,
160434,
161535,
167622,
},
["Alchemical Catalyst"] = {
156587,
168042,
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
["Book Burned"] = {
156594,
},
["Burn Book"] = {
156595,
160016,
},
["Debug - Garrison - Create Townie, Laborer"] = {
156597,
},
["Sanguine Strikes"] = {
156601,
156610,
},
["Blaze Check Valid Location"] = {
156602,
156625,
156627,
},
["Draenor Alchemist"] = {
156608,
},
["A Treatise on the Alchemy of Draenor"] = {
156614,
},
["Summon Hostile"] = {
156615,
353031,
},
["Squish Spiderling"] = {
156622,
},
["Deathweb Spiderling Aura"] = {
156623,
},
["Mutation Serum"] = {
156624,
},
["Ball and Chain"] = {
156638,
167049,
254966,
327863,
331014,
331165,
331170,
},
["Fiery Ordnance"] = {
156642,
156765,
229352,
229354,
},
["Horrified"] = {
156645,
209349,
265350,
343024,
346308,
},
["Rapid Fire Target Visual"] = {
156649,
},
["Frostwolf Veteran's Keepsake"] = {
156654,
},
["Darksting Venom Bite"] = {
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
421383,
},
["Spider Antitoxin"] = {
156664,
},
["Iron Shot"] = {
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
["Blackiron Plating"] = {
156667,
},
["Summon Helga"] = {
156668,
},
["Summon Grulk"] = {
156670,
156697,
156700,
156703,
156865,
},
["6675"] = {
156675,
},
["Elemental Arrow"] = {
156677,
},
["Head Shot Bloody Explosion"] = {
156679,
},
["Incendiary Device"] = {
156681,
156683,
156685,
156688,
},
["Blazing Interception"] = {
156686,
},
["Incendiary Detonation"] = {
156687,
},
["Unquenchable Flame"] = {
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
["Explosive Round"] = {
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
["Give Item - Baby Rylak"] = {
156714,
},
["Baby Rylak"] = {
156715,
},
["Orb Fixate"] = {
156716,
156721,
},
["Death Venom"] = {
156717,
},
["Necrotic Burst"] = {
156718,
313261,
323038,
343165,
343169,
343171,
349861,
},
["Summon Enchanted Armaments"] = {
156724,
156725,
161409,
163644,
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
["Out of Bounds -> Frostfire Ridge (Horde)"] = {
156737,
},
["Out of Bounds -> Shadowmoon Valley (Alliance)"] = {
156740,
},
["Dirt Draft"] = {
156741,
246262,
},
["Searing Quillls"] = {
156742,
1253362,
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
["Laboratory Explosion"] = {
156760,
},
["Summon Iron Horde Rookie"] = {
156761,
},
["Laser Defense"] = {
156771,
156786,
176565,
},
["Teleport to Frostfire Ridge"] = {
156773,
},
["Teleport to Dark Portal, Blasted Lands"] = {
156774,
347354,
},
["Rending Voidlash"] = {
156776,
},
["Flamin' Keekers"] = {
156777,
156778,
173421,
},
["Neural Silencer"] = {
156779,
},
["Retrieve Shard of Souls"] = {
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
["Obscured"] = {
156785,
160131,
267050,
353846,
382799,
412223,
1254758,
1254824,
},
["High Soulpriest Durem Visual"] = {
156787,
},
["Drain Soul Cosmetic"] = {
156792,
156862,
175502,
},
["Chakram Vortex"] = {
156793,
1252843,
1281396,
1281411,
1281786,
1281809,
1281839,
1281845,
},
["Summon Iron Horde Tank"] = {
156795,
},
["Uncorrupted Spirit Visual"] = {
156797,
156798,
},
["Overflow"] = {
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
295346,
299704,
299713,
422815,
422820,
422821,
1262281,
},
["In Range"] = {
156805,
197985,
205698,
235174,
243750,
},
["Cancel Summon Thrall, Drek'thar, Durotan"] = {
156820,
},
["Superheated Scrap"] = {
156823,
},
["Inferno Pyre"] = {
156824,
},
["Slag Crater"] = {
156826,
156827,
},
["Debug - Garrison - Create Townie, Jewelcrafter"] = {
156828,
},
["In the Water"] = {
156830,
},
["Draenor Scaling Aura"] = {
156832,
},
["Blackrock Spines"] = {
156834,
},
["Corruption Beam"] = {
156835,
159437,
229665,
362506,
362507,
},
["Disenchant Visual - Indefinite"] = {
156837,
},
["Debug - Garrison - Push Need - 1-Shot, Laborer - Store Stone - Self"] = {
156847,
},
["Debug - Garrison - Remove Need, Laborer - Store Stone - Self"] = {
156848,
},
["Sonic Channel"] = {
156849,
},
["Garrison - Human Male - Carrying Stone"] = {
156850,
},
["Demonic Circle Visual"] = {
156860,
},
["Affliction Transformation"] = {
156863,
},
["Stone Wall"] = {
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
["Destruction Transformation"] = {
156866,
},
["Summon Screaming Telmor Citizen"] = {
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
["Summon Restalaan and Guards"] = {
156875,
},
["Script Effect"] = {
156876,
363876,
},
["Blackrock Barrage"] = {
156877,
156878,
156879,
159289,
173459,
173461,
},
["Summon Corki"] = {
156884,
},
["Tank Squish"] = {
156889,
},
["Aural Conjuration"] = {
156894,
},
["Newer Holy Hand Grenade of the Resistance"] = {
156899,
},
["Summon Restalaan"] = {
156900,
},
["Pressure Overload"] = {
156902,
},
["Murmur's Sparkles"] = {
156904,
},
["Ride Out: Summon Suit Actor Outro"] = {
156905,
},
["Create Murmur Pet"] = {
156906,
},
["Summon Guard 1"] = {
156907,
165615,
},
["Summon Guard 2"] = {
156908,
165616,
},
["Beacon of Faith"] = {
156910,
295722,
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
["Pressure Regulator"] = {
156918,
},
["Demonology Transformation"] = {
156919,
},
["Seed of Malevolence"] = {
156921,
156924,
166451,
},
["Soul Aegis"] = {
156922,
},
["Slag Eruption"] = {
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
["Huge Slag Eruption"] = {
156948,
157032,
},
["Helga Mounts Gargatuan"] = {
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
["Void Form"] = {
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
427168,
435080,
1228072,
1241877,
1244537,
},
["Replication Mine"] = {
156957,
},
["Fortification Mine"] = {
156958,
},
["Displacement Mine"] = {
156959,
},
["Base Mine"] = {
156961,
},
["Touch of Chaos"] = {
156967,
156968,
169028,
174754,
},
["Replication Visual"] = {
156977,
},
["Send General Trigger 333"] = {
156978,
156979,
},
["Rune of Crushing Earth"] = {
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
["Ultrabliterator Explosion"] = {
156985,
},
["Turalyon's Justice"] = {
156987,
},
["Uther's Insight"] = {
156988,
},
["Liadrin's Righteousness"] = {
156989,
},
["Maraad's Truth"] = {
156990,
},
["Break Seal"] = {
156992,
356221,
},
["Summon Gutgore"] = {
156993,
},
["Restore Grill"] = {
156995,
},
["Attach Slag Bombs"] = {
157000,
},
["Chaos Wave"] = {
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
["Fel Cave"] = {
157003,
},
["Massive Strike"] = {
157005,
173582,
292903,
320734,
347091,
},
["Thunderlord Barricade Destroyed - Inner"] = {
157009,
},
["Hide-Piercing Shot"] = {
157013,
},
["template"] = {
157016,
},
["Solar Wrath"] = {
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
["Holy Beam"] = {
157030,
158565,
313569,
},
["Ride Out: The Suit's Rockets"] = {
157033,
},
["Naaru's Resilience"] = {
157035,
},
["Naaru's Swiftness"] = {
157038,
},
["Demonic Leap"] = {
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
["Saved by the Light"] = {
157047,
157128,
461578,
},
["Final Verdict"] = {
157048,
162221,
198038,
282124,
336872,
337228,
337247,
383327,
383328,
383329,
414949,
1251812,
},
["Thundering Blows"] = {
157054,
157055,
162355,
},
["Rune of Grasping Earth"] = {
157056,
157059,
157060,
157061,
157212,
},
["Grasping Earth"] = {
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
["Blackrock Seaforium"] = {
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
["Void Strikes"] = {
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
["Recently Saved by the Light"] = {
157131,
},
["Jump to Deck"] = {
157137,
157198,
},
["Shattered Vertebrae"] = {
157139,
},
["Launch Fall of Shan Bu Finale Scenario"] = {
157140,
},
["Debug - Garrison - Create Townie, dog"] = {
157155,
},
["Wormhole Teleport"] = {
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
["Sever Tendon"] = {
157165,
157167,
375430,
},
["Class Specific Res"] = {
157175,
},
["Grip of the Void"] = {
157176,
157204,
},
["Shadow Stasis"] = {
157177,
157179,
157188,
157196,
},
["Garrison - Farm - Fear Varmints"] = {
157185,
},
["Burn Them Down Accepted"] = {
157195,
},
["Mourn a Fallen Legend"] = {
157201,
},
["Debug - Garrison - Suppress Advert - Dogs Chase Me"] = {
157205,
},
["Summon Bonestripper"] = {
157213,
},
["Competitive Nature"] = {
157224,
157658,
},
["Owlkin Frenzy"] = {
157228,
231042,
},
["Void Shell"] = {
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
["Summon Ranger Arepheon"] = {
157236,
},
["Thunderlord Barricade Destroyed - Middle"] = {
157237,
},
["Thunderlord Barricade Destroyed - Outer"] = {
157238,
},
["Chaotic Discharge"] = {
157240,
243477,
407395,
407396,
407398,
407399,
},
["Wail of the Restless"] = {
157241,
},
["Reverberations"] = {
157246,
157247,
157248,
157250,
157257,
157410,
157567,
165554,
170372,
431615,
},
["Replicator"] = {
157249,
},
["Fury of the Forgotten"] = {
157251,
},
["Song of the Anvil"] = {
157253,
173709,
176458,
},
["Displacer Charge"] = {
157254,
},
["Tracked"] = {
157256,
},
["Excited"] = {
157259,
},
["Aura Purple Short"] = {
157262,
},
["Phase Controller"] = {
157263,
1299471,
},
["Volatile Anomalies"] = {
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
["Awaken Runestone"] = {
157278,
158025,
},
["Eat Prey"] = {
157285,
},
["Storm Elemental"] = {
157299,
192249,
},
["Cosmetic - Evil Teleport Visual Only (Spawn)"] = {
157315,
},
["Force Nova"] = {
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
["Primal Storm Elemental"] = {
157319,
},
["Raleen's Blessing"] = {
157321,
},
["Force Nova: Fortified"] = {
157323,
},
["Summon Raleen"] = {
157324,
157456,
},
["Corruption Ritual"] = {
157326,
157419,
159439,
},
["Break the Seals - Abandon"] = {
157329,
},
["Defiled Soul"] = {
157330,
},
["Wind Gust"] = {
157331,
217185,
226180,
263806,
314120,
314123,
},
["Vital Strike"] = {
157344,
194588,
},
["Void State"] = {
157350,
157510,
160041,
250611,
255954,
256112,
256482,
},
["Paralytic Sting"] = {
157356,
295158,
362976,
},
["Force Nova: Replication"] = {
157357,
164240,
164254,
178416,
},
["Terror Blast"] = {
157360,
},
["Roll Speed Controls"] = {
157361,
},
["Fiery Trail"] = {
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
["Voidwrath"] = {
157368,
317019,
},
["Stormfury"] = {
157375,
157382,
157384,
269005,
334175,
1239375,
},
["Kuu'rat"] = {
157385,
},
["Scout's Signal"] = {
157386,
158374,
},
["Hunter's Signal"] = {
157387,
158375,
},
["Slayer's Signal"] = {
157388,
158377,
},
["Warleader's Signal"] = {
157390,
158378,
},
["Shadow Creeper"] = {
157405,
},
["Crackling Void"] = {
157406,
161632,
},
["Windwalking"] = {
157411,
166646,
364944,
365080,
377860,
460478,
},
["Launch NPC Pet Battle"] = {
157417,
},
["Head of Venomshade"] = {
157418,
},
["Ping Back"] = {
157423,
219103,
},
["Magma Crawler Squish"] = {
157429,
},
["Stomp Magma Crawler"] = {
157430,
},
["Critical Strikes"] = {
157442,
157443,
157444,
157445,
157447,
221351,
},
["Defiled"] = {
157448,
},
["Cosmetic Phase 3132"] = {
157463,
},
["Fate"] = {
157465,
},
["Flame Eruption"] = {
157467,
376783,
394652,
413005,
454837,
},
["Arcane Bolts"] = {
157505,
157506,
157507,
157508,
169614,
169615,
271694,
},
["Bloodmaul Shadowlands"] = {
157509,
157511,
},
["Blackrock Fragment"] = {
157516,
},
["True Iron Nugget"] = {
157517,
},
["Holy Cast"] = {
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
["Void Shield Totem"] = {
157526,
},
["Swamp Slam"] = {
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
["Diviner's Signal"] = {
157543,
},
["Debug - Garrison - Push Advert - Conga"] = {
157544,
},
["Scanner Beam"] = {
157545,
232159,
286700,
310985,
311299,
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
["Dominate Earth"] = {
157548,
157551,
},
["Summon Gazlowe Actor"] = {
157550,
},
["Heat of the Earth"] = {
157552,
},
["Returning to Earth"] = {
157554,
157555,
},
["Envenomed"] = {
157564,
215302,
429926,
433700,
1243452,
1310360,
},
["Summon Ticker's Copter"] = {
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
["Rippling Smash"] = {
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
["Bug 383622 - Bug? What bug?"] = {
157597,
},
["Drill Clutch A Open"] = {
157600,
},
["Drill Clutch B Close"] = {
157602,
},
["Detected!"] = {
157623,
232158,
245310,
310992,
311300,
321738,
401087,
1243857,
1277033,
},
["Summon Tuulani and Mehlar"] = {
157626,
},
["Void Rays"] = {
157628,
157638,
157639,
157647,
166232,
},
["Ping Void Claw"] = {
157635,
},
["Pyrotechnics"] = {
157642,
157644,
228086,
228161,
420863,
1214688,
1215776,
},
["Reality Rend"] = {
157649,
157650,
157655,
},
["The Search for...: Slaves - On Gossip"] = {
157690,
},
["Slave Information"] = {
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
["Mesmerizing Fruit Hat"] = {
157737,
},
["At Arms"] = {
157739,
173331,
},
["Summon Tuulani and Namuun"] = {
157746,
},
["Debug - Garrison - Restore Needs"] = {
157806,
},
["Activate Rune of Displacement"] = {
157819,
},
["Replication Power Up Visual"] = {
157820,
},
["Summon Snap"] = {
157827,
},
["Tigurtlefly"] = {
157829,
},
["Wanted: Gutsmash the Destroyer"] = {
157833,
157835,
},
["Wanted: Grondo's Bounty"] = {
157834,
157836,
},
["Shoulder Charge Visual"] = {
157844,
157845,
},
["Call Gronnstalker Scout"] = {
157847,
},
["Call Pathfinder Scout"] = {
157848,
},
["Void State (50% Alpha)"] = {
157849,
},
["Debug - Garrison - Report ClockHour worldstate test"] = {
157850,
},
["Bombardment Pattern: Alpha"] = {
157854,
157856,
},
["Unleash the Void"] = {
157855,
171901,
428532,
428538,
},
["Ango'rosh Mending"] = {
157864,
157865,
},
["Summon Void Splinter"] = {
157866,
157868,
},
["Owynn Stand"] = {
157869,
},
["Burned Cancel"] = {
157871,
},
["Debug - Garrison - Create Object, Seat - Inn"] = {
157873,
},
["Beyond the Veil"] = {
157874,
159396,
178509,
},
["Fly - !INTERNAL!"] = {
157875,
},
["Rename Doomguard"] = {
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
["Drink Iron Horde Jug"] = {
157885,
},
["Bombardment Pattern: Omega"] = {
157886,
},
["Fel Chain to Neck"] = {
157887,
},
["Summon Rat Attack"] = {
157888,
},
["Snowy Submerged Mode"] = {
157889,
},
["Fel Chain to Right Hand"] = {
157890,
},
["Fel Chain to Left Hand"] = {
157891,
},
["Fel Chain to Right Foot"] = {
157892,
},
["Fel Chain to Left Foot"] = {
157893,
},
["Rename Terrorguard"] = {
157894,
},
["Rename Infernal"] = {
157895,
},
["Rename Abyssal"] = {
157896,
},
["Rexxar's Bird"] = {
157911,
},
["Follower: Shadow Hunter Rala"] = {
157914,
},
["Exorcising"] = {
157915,
1288189,
},
["Jump Slam"] = {
157922,
157923,
157925,
157926,
161906,
},
["Summon Owynn Graddock (Seeking The Truth)"] = {
157930,
},
["Corrupted Slicer"] = {
157932,
185977,
228068,
231304,
232162,
},
["Rat Bait"] = {
157933,
},
["Owynn"] = {
157935,
},
["Cosmetic - Smoke / Spark"] = {
157937,
},
["Boomerang Axe"] = {
157949,
},
["Bloodsoaked Heartseeker"] = {
157950,
158008,
158009,
158010,
},
["Aggressive Disposition"] = {
157951,
},
["Ogron Be-Gone"] = {
157954,
},
["Summon Thisalee"] = {
157955,
170311,
238701,
239120,
239203,
},
["Summon Aren"] = {
157956,
171509,
},
["Maker's Mark: Credit Check"] = {
157958,
},
["Kill Credit 001"] = {
157963,
},
["Power of Replication"] = {
157964,
166389,
},
["Cosmetic - Druid Morph Impact"] = {
157966,
},
["Scorching Heat"] = {
157973,
308094,
326332,
451898,
},
["Stand and Eat Meat"] = {
157989,
},
["Stand and Eat Bone"] = {
157990,
},
["Goren Dig"] = {
157991,
},
["Goren Eat Rock"] = {
157992,
},
["Earthquake Impact With Sound (Players Only)"] = {
157994,
},
["Debug - Garrison - Push Advert - NPC Banter (Self)"] = {
157996,
},
["Soulgrinder"] = {
157999,
163157,
176585,
176601,
176602,
},
["Soulgrinder Death Beam"] = {
158000,
},
["Summon Infant Rylak"] = {
158003,
},
["Centipede Snow Burrow"] = {
158004,
159282,
},
["Plant Dark Iron Mine"] = {
158005,
},
["Dark Iron Mine"] = {
158007,
},
["Power of Displacement"] = {
158013,
},
["Rearing Charge"] = {
158014,
158020,
302972,
314852,
330394,
},
["Fierce Disposition"] = {
158016,
},
["Savage Disposition"] = {
158017,
},
["Marked for Death Clear"] = {
158021,
},
["Thwack"] = {
158024,
310330,
},
["Enfeebling Roar"] = {
158026,
158057,
357233,
},
["Jawless Skulker Bait"] = {
158031,
},
["Safefall"] = {
158032,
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
["Stone Cosmetic"] = {
158041,
167302,
167537,
168337,
},
["Collect Colossal Heart"] = {
158042,
},
["Orcs Pulled into the Ground"] = {
158043,
},
["Kick Up"] = {
158045,
158046,
181353,
},
["Dispel All"] = {
158047,
160208,
},
["Garrison - Banter with Target"] = {
158048,
},
["Gift of the Talbuk"] = {
158050,
158056,
158058,
158059,
},
["The Shadow Gate"] = {
158051,
},
["Massive Shattering Smash"] = {
158054,
176447,
},
["Auchindoun Teleporter"] = {
158055,
164001,
172653,
172654,
172706,
},
["Willing Sacrifice"] = {
158060,
260626,
1250957,
},
["Blessed Waters of Purity"] = {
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
["Carrying an Egg"] = {
158066,
},
["Summon Rylak Taxi"] = {
158077,
},
["Crystallized Blood"] = {
158080,
},
["_JKL GlobalScriptFunctionsTest"] = {
158081,
},
["Battle Hardened"] = {
158082,
306272,
},
["Piercing Rush"] = {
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
["Whirling Chakram"] = {
158086,
158088,
},
["Corpse Phase"] = {
158092,
},
["Interrupting Shout"] = {
158093,
158102,
162232,
162256,
162259,
183455,
302398,
304646,
321240,
458397,
1315273,
},
["Summon Owynn Graddock (The Shadow Gate)"] = {
158096,
},
["Electrified Chakram"] = {
158099,
158100,
158105,
158107,
},
["Whirling Cleave"] = {
158101,
},
["Electrified Cloud"] = {
158103,
158115,
158116,
},
["Felbreaker Chains"] = {
158109,
158121,
158122,
158123,
159000,
},
["Rocket Eject"] = {
158113,
283038,
1217190,
},
["Tethered Chakram"] = {
158114,
158117,
158118,
},
["Shredding Whirl"] = {
158128,
},
["Rune of the Stone Geyser"] = {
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
["Pulverized"] = {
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
["Iron Horde Engine Control Spanner"] = {
158147,
},
["Fan of Chakram"] = {
158149,
},
["Goring Swipe"] = {
158150,
162672,
329563,
},
["Kill Credit - Shadowmoon Valley 6.0 - Darktide Roost - Free Rylak (JP3)"] = {
158152,
},
["Intimidate"] = {
158158,
158189,
161595,
198557,
},
["Kaleidoscope"] = {
158160,
158161,
158163,
158167,
},
["Gazlowe Throws Fuel to Thaelin"] = {
158164,
},
["Ruptured Eardrums"] = {
158166,
},
["Debug - Garrison - Suppress Advert - Banter (self)"] = {
158174,
},
["Kaleidescope"] = {
158178,
158179,
158180,
158181,
158182,
160038,
},
["Ride Beastbreaker"] = {
158184,
},
["Drop Supplies"] = {
158191,
387873,
},
["Glow"] = {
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
["Brutal Slam"] = {
158193,
174478,
200424,
200425,
369811,
},
["Placing Totem"] = {
158194,
254328,
410781,
},
["Carry Supply Crate"] = {
158196,
},
["Call Mommy"] = {
158197,
184038,
194861,
255209,
257554,
},
["Ritual Complete"] = {
158202,
173002,
213417,
235035,
298723,
332827,
},
["Vengeful Disposition"] = {
158203,
},
["Frostwolf Supplies"] = {
158211,
},
["Polymorph Flamebinder"] = {
158214,
},
["Call of the Mountain"] = {
158215,
158217,
},
["Send Event to Drek'Thar"] = {
158222,
},
["Of Wolves and Warriors"] = {
158228,
},
["Of Wolves and Warriors - Clean Up"] = {
158229,
},
["Cluster Bombs"] = {
158240,
158243,
158266,
213974,
},
["Throw Cluster Bomb"] = {
158244,
158265,
166077,
166078,
172572,
},
["Hot Blooded"] = {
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
["Gear Check"] = {
158251,
},
["Cosmetic - Scary Ghost Form Aura"] = {
158254,
},
["Overload Crystal"] = {
158255,
158262,
220006,
},
["Play Scene: End"] = {
158257,
},
["Equip Armor"] = {
158258,
},
["Weebomination"] = {
158261,
},
["Craven"] = {
158263,
},
["Geared Up"] = {
158264,
},
["Moonstrike Breath"] = {
158267,
158268,
},
["Ride Spell"] = {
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
["Cluster Bomb"] = {
158271,
158272,
158273,
160529,
163617,
166079,
166080,
177546,
244439,
244464,
246144,
},
["Camera Shake 2"] = {
158274,
},
["Camera Shake 3"] = {
158275,
},
["Consume Elemental"] = {
158276,
158288,
},
["Purify the Soul"] = {
158278,
},
["Ambient Camera Shakes"] = {
158279,
},
["RP Theater - Prop - House"] = {
158281,
},
["Purified Soul"] = {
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
["Intimidating Blast"] = {
158302,
},
["Reverse Cast Ride Beastbreaker"] = {
158303,
},
["Protective Rage"] = {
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
["Suicidal Fixation"] = {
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
["Dark Hunt"] = {
158315,
201517,
201564,
201595,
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
["Dark Hunt: Execution"] = {
158321,
},
["Frosty Reckoning"] = {
158324,
},
["Summon Owynn Graddock"] = {
158325,
158925,
},
["Spawn Attackers"] = {
158326,
158327,
158672,
158673,
180521,
180522,
},
["Summon Orlana Strongbrow"] = {
158328,
158926,
},
["Lumber Collected"] = {
158329,
},
["Disorientation Grenade"] = {
158330,
158470,
158471,
},
["Explosive Blast"] = {
158335,
159293,
159295,
173228,
175635,
219463,
219852,
220013,
249447,
396078,
},
["Taze"] = {
158338,
178442,
298669,
298671,
},
["Splatter Slugs"] = {
158339,
},
["Crazed Soul"] = {
158344,
},
["Shields Down"] = {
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
["Spiny Horns"] = {
158349,
},
["Creeping Moss 2"] = {
158351,
},
["Item - Dummy - 6.0 Ilvl Example Aura [Wordy]"] = {
158352,
},
["Iron Explosive"] = {
158353,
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
["Drop Horn"] = {
158361,
},
["Equip Lava Thrower"] = {
158363,
},
["Summon Wraith"] = {
158368,
198276,
198278,
198279,
1245796,
1270080,
},
["Gas Cloud"] = {
158369,
238443,
238445,
241804,
},
["Thunderlord Hunting Horn"] = {
158370,
},
["Temporal Distortion"] = {
158372,
158382,
250240,
252456,
395980,
},
["Temporal Dispell"] = {
158379,
},
["Pulsing Battery Despawn"] = {
158383,
158384,
},
["Iron Binding"] = {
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
["Shadow Gate Teleport"] = {
158396,
},
["Garrison - Guard - Hold Ready Pose - Bow"] = {
158401,
},
["Shadow Gate Closed"] = {
158403,
},
["Darkspears"] = {
158404,
},
["Client Scene Teleport"] = {
158406,
178093,
},
["Summon Rylak Wave 001"] = {
158426,
},
["Despawn Gas Cloud"] = {
158428,
},
["Risen Spirit Despawn"] = {
158430,
},
["Blinding Flash"] = {
158431,
167954,
324205,
364905,
},
["Temporal Distortion 2"] = {
158432,
},
["Solar Radiance"] = {
158433,
222399,
222402,
222405,
},
["Solar Zone"] = {
158438,
158439,
158440,
158441,
160281,
160935,
163330,
},
["Crystalline Blast"] = {
158443,
158444,
243689,
243690,
432364,
},
["Attack Unit"] = {
158446,
},
["Last of the Herd"] = {
158456,
},
["Overwhelming Despair"] = {
158458,
158460,
343916,
},
["Void Horror Cosmetic"] = {
158462,
},
["Summon Thunderlord Rylak"] = {
158463,
},
["Summon Rylak Wave 002"] = {
158466,
},
["Summon Rylak Wave 003"] = {
158469,
},
["Temporary Blindness"] = {
158472,
},
["Actor Dialogue"] = {
158473,
162803,
169873,
},
["Savage Safari Hat"] = {
158474,
},
["Tracking Aura"] = {
158475,
159130,
161421,
213409,
299179,
300096,
311285,
331513,
353283,
414784,
},
["Tracking Aura Remove"] = {
158479,
161424,
},
["Localized Windstorm"] = {
158480,
158481,
158492,
174770,
},
["Orlana Event Complete"] = {
158482,
181993,
},
["Celebration Enforcement"] = {
158483,
},
["Goblin Hot Potato"] = {
158484,
158494,
},
["Swirling Vortex"] = {
158485,
158488,
160435,
160436,
},
["Safari Hat"] = {
158486,
},
["Celebrating!"] = {
158487,
},
["Goblin Hot Potato Backfire"] = {
158489,
158510,
},
["Goblin Body-Building Competition"] = {
158490,
},
["Goblin Bodybuilder"] = {
158491,
},
["Bounding Crush"] = {
158493,
158499,
158813,
},
["Hopping Slam"] = {
158502,
158811,
158812,
278703,
278705,
1257840,
1257841,
},
["Pitch Blast"] = {
158505,
158585,
158588,
158593,
},
["Dragonfly Ambusher"] = {
158511,
},
["Play Client-Side Scene: Flight to Wor'gol"] = {
158513,
},
["Spirit Fade"] = {
158514,
1284151,
},
["Leather Beach Ball"] = {
158515,
},
["Ritual of Shadow"] = {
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
["Double Slash"] = {
158521,
164218,
167198,
},
["Vertical Tree Chop"] = {
158523,
},
["Polar Bear Surprise"] = {
158525,
158526,
158527,
158529,
158604,
},
["Toxic Trounce"] = {
158528,
158531,
158532,
},
["Ambush Dragonfly"] = {
158533,
158545,
},
["Fetid Fission"] = {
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
["Polar Chomp"] = {
158541,
},
["Garrison - Attack - Leadership (Reinforcements) Bar - Horde"] = {
158543,
},
["Ping Dranei"] = {
158544,
},
["Devastating Shockwave"] = {
158547,
},
["Hot Hands"] = {
158548,
256705,
},
["Encased In Shadow"] = {
158550,
},
["Scene: Rocket Chicken Ride Out"] = {
158554,
},
["Leather Beach Ball ver. 2"] = {
158555,
},
["Leather Beach Ball ver.3"] = {
158562,
},
["Kick to the Face"] = {
158563,
306399,
433539,
1270770,
},
["Hurl Hammer"] = {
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
["Mind Controller"] = {
158581,
},
["Bind Magma Elemental"] = {
158586,
},
["Radiant Light"] = {
158589,
158611,
158612,
167167,
168967,
168968,
185003,
185013,
278365,
449026,
449027,
449042,
449073,
449215,
449498,
449528,
449570,
449684,
449686,
449720,
449722,
451096,
453862,
453864,
465366,
471458,
1246136,
1246137,
1246138,
1263762,
1267096,
1267097,
1267110,
},
["Arcane Lightning Bolt"] = {
158592,
},
["Dominator Blast Timing Aura"] = {
158598,
},
["Deploy Turret"] = {
158599,
159585,
},
["Dominator Blast"] = {
158601,
158602,
},
["Mark of Chaos"] = {
158605,
158609,
164161,
},
["Electric Zap"] = {
158606,
171176,
},
["Test - Larry's Prod"] = {
158613,
},
["Chain Grapple"] = {
158615,
158616,
158618,
},
["Fetter"] = {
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
["Orbs of Chaos"] = {
158639,
160447,
178415,
},
["Dominator Turret Death Visual"] = {
158640,
},
["Yellow Sun"] = {
158642,
},
["Scene: Mole Machine Ride Out"] = {
158645,
},
["Ride Loading Chain"] = {
158646,
},
["Arcane Dissipation"] = {
158647,
1236627,
},
["Orb of Chaos"] = {
158648,
},
["Release the Flames"] = {
158653,
},
["Bound Elemental"] = {
158654,
},
["Acid Bloat"] = {
158655,
},
["Not Ready"] = {
158656,
},
["Hurled Weapon"] = {
158661,
},
["Debug - Garrison - Test Push Advert"] = {
158663,
},
["Warleader's Spear"] = {
158667,
},
["Void Slave Cosmetic"] = {
158668,
},
["Summon Rat Guardian"] = {
158670,
},
["Parasitic Starfish"] = {
158671,
},
["Summon Rat Guardian 02"] = {
158674,
},
["Multiple Spells - Rat Guardians"] = {
158675,
},
["Prelude"] = {
158676,
},
["Garrison - Attack - Stage 2 - Enemies Killed (Send Event)"] = {
158677,
},
["Add Enemy Killed"] = {
158678,
},
["Reset"] = {
158679,
235742,
237747,
241020,
261064,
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
412817,
417578,
1225565,
1234437,
1246634,
},
["Debug - Garrison - Attack Event - Spellbar"] = {
158680,
},
["Waves of Flame"] = {
158685,
158697,
158700,
159104,
159460,
},
["Summon Wolf Guardian"] = {
158687,
},
["Multiple Spells - Wolf Guardians"] = {
158688,
},
["Fish Pheromones"] = {
158693,
},
["Collapsing Entity"] = {
158703,
158705,
},
["Shadow Zone"] = {
158704,
158711,
158848,
158852,
183161,
183162,
183762,
190818,
},
["Protective Earth"] = {
158706,
158707,
},
["Blood Scent"] = {
158712,
158713,
188504,
374030,
},
["Summon Spirit 001"] = {
158715,
},
["Draenor Enchanter"] = {
158717,
},
["Summon Shadow Figurines"] = {
158719,
158854,
},
["Throw Torch (grenade)"] = {
158720,
},
["End Ship Phase"] = {
158724,
},
["On a Boat"] = {
158726,
246946,
246948,
247247,
},
["Summon Shadow Figurine"] = {
158728,
158853,
},
["Dreadnaught Destruction"] = {
158730,
178845,
178853,
},
["Blood Corruption Aura"] = {
158731,
},
["Temporal Disturbance is Near"] = {
158736,
},
["Draenor Blacksmith"] = {
158738,
},
["Draenor Engineer"] = {
158740,
},
["Draenor First Aid"] = {
158742,
},
["Draenor Fishing"] = {
158744,
271664,
271665,
},
["Draenor Herbalist"] = {
158746,
},
["Draenor Scribe"] = {
158749,
},
["Draenor Jewelcrafter"] = {
158751,
},
["Draenor Leatherworker"] = {
158753,
},
["Draenor Miner"] = {
158755,
},
["Draenor Skinner"] = {
158757,
},
["Draenor Tailor"] = {
158759,
},
["Draenor Archaeology"] = {
158763,
},
["Draenor Cook"] = {
158766,
},
["Frozen Treasure Initiate"] = {
158767,
},
["Velen Cancels Grip of Death"] = {
158787,
},
["Follower: Image of Archmage Vargoth"] = {
158791,
},
["Gift of Gul'dan"] = {
158799,
},
["Soul Reaped"] = {
158800,
158974,
},
["Poisonous Skin"] = {
158806,
158808,
1295095,
1295096,
},
["Phantasm Bolt"] = {
158809,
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
["Summon Qiana"] = {
158818,
},
["Ice Fury Death Visual"] = {
158820,
},
["Ice Block Shatters Visual"] = {
158822,
},
["Glowing Hearthstone"] = {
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
["Darkness Within"] = {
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
["Holy Shackles"] = {
158838,
422244,
},
["Rainstorm"] = {
158839,
161112,
374145,
374146,
374147,
409386,
429196,
1229074,
},
["Ner'zhul beam"] = {
158840,
},
["Velen beam"] = {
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
["Directing to Front"] = {
158869,
158870,
},
["Utility Belt Visual Male"] = {
158875,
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
["Destroy Grill"] = {
158888,
},
["Gift of Versatility"] = {
158889,
158903,
158918,
},
["Summon Nisha"] = {
158921,
258266,
309503,
},
["Force Demon Creator to Ride Haratha"] = {
158922,
},
["Summon Manduil"] = {
158930,
},
["Summon Elandra"] = {
158932,
},
["Summon Crystal"] = {
158933,
165618,
},
["Temporal Juxtaposition"] = {
158935,
176849,
},
["Summon Kaelynara"] = {
158937,
},
["Deathstrike Venom"] = {
158939,
158940,
176072,
243120,
243121,
},
["Orlana Casting Visual"] = {
158941,
},
["Borgal's Totem Active Visual"] = {
158944,
},
["Award Achievement"] = {
158945,
},
["No Buff for you!"] = {
158946,
},
["Entropy"] = {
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
["Chuggernaut's Chug Challenge"] = {
158948,
},
["Garrison - Event - Attack - Torch - Building Burning"] = {
158949,
},
["Abyssal Tear"] = {
158952,
158978,
},
["Gasp of the Ancients"] = {
158956,
159053,
},
["Queue for Greenstone Village"] = {
158957,
},
["Queue for Unga Ingoo"] = {
158958,
},
["Queue for Crypt of Forgotten Kings"] = {
158959,
},
["Queue for Arena of Annihilation"] = {
158960,
},
["Queue for Brewing Storm"] = {
158961,
},
["Queue for Assault on Zan'vess"] = {
158962,
442479,
442480,
},
["Queue for Brewmoon Festival"] = {
158963,
},
["Queue for Theramore's Fall"] = {
158964,
442469,
442471,
},
["Queue for Dagger in the Dark"] = {
158965,
442470,
442472,
},
["Queue for Battle on the High Seas"] = {
158966,
442475,
442476,
},
["Queue for Lion's Landing"] = {
158967,
},
["Queue for Domination Point"] = {
158968,
},
["Queue for A Little Patience"] = {
158969,
442473,
442474,
},
["Queue for Blood in the Snow"] = {
158970,
},
["Queue for Dark Heart of Pandaria"] = {
158971,
},
["Queue for Secrets of Ragefire"] = {
158972,
},
["Summon Unmanned Iron Shredder 001"] = {
158975,
},
["Hover Ogre Mage w. Staff"] = {
158976,
},
["Shadowfel Burst"] = {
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
["Box Art Pose"] = {
158979,
},
["Summon Borgal Doomfist"] = {
158980,
},
["To Capture Gul'dan: Portal to Throm'var"] = {
158981,
},
["Corrosive Bite"] = {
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
["Fire Pillar Knockback"] = {
158994,
},
["Gul'dan's Dome Visual"] = {
158995,
164512,
},
["Summon Unmanned Iron Shredder 002"] = {
158996,
},
["Rolling Charge"] = {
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
["Berzerker Rush"] = {
159009,
},
["Kaleidescope B"] = {
159010,
159011,
159012,
159013,
159014,
},
["Taking Aim"] = {
159016,
295281,
464460,
464469,
1216299,
1250044,
},
["Debug - Garrison - Push Need - 1-Shot, Gather Water"] = {
159020,
},
["Grimoire of Servitude"] = {
159021,
},
["Shield of Negation"] = {
159026,
},
["Wrathcleave"] = {
159035,
},
["Cast Multiple Spells"] = {
159038,
159039,
},
["Bwu'ja Stand"] = {
159042,
},
["Queue for Heroic Battle on the High Seas"] = {
159047,
442477,
442478,
},
["Queue for Heroic Dark Heart of Pandaria"] = {
159048,
},
["Queue for Heroic Secrets of Ragefire"] = {
159049,
},
["Queue for Heroic Blood in the Snow"] = {
159050,
},
["Queue for Heroic Brewing Storm"] = {
159051,
},
["Queue for Heroic Crypt of Forgotten Kings"] = {
159052,
},
["Utility Belt"] = {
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
["Entangling Vine"] = {
159061,
159064,
169610,
169611,
169617,
},
["Fire Shards"] = {
159062,
159065,
},
["Summon Shadow Hunter Bwu'ja (Seeking The Truth)"] = {
159067,
},
["Raw Beast Hide Scraps"] = {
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
["Spider Field"] = {
159076,
159181,
},
["Garrison - Event - Attack - Place Bomb"] = {
159077,
},
["Shoot Picker"] = {
159084,
},
["Loading Chain Visual"] = {
159086,
},
["Iron Bark"] = {
159089,
195041,
},
["Incendiary Rounds"] = {
159090,
256201,
},
["Mortar Rounds"] = {
159092,
},
["Napalm Rounds"] = {
159093,
},
["Cosmetic Aura"] = {
159095,
165942,
167079,
180047,
257568,
303973,
425743,
427101,
468738,
},
["Earthen Shield"] = {
159096,
294282,
},
["Napalm Shot"] = {
159097,
159316,
},
["Oglom the Arm: Steam from Forge"] = {
159099,
},
["Hallucinating"] = {
159102,
159109,
163592,
164694,
182791,
},
["Resonating Shards"] = {
159106,
159108,
},
["Sonic Resonation"] = {
159114,
},
["Acidback"] = {
159118,
},
["Acidback Puddle"] = {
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
["Cry"] = {
159124,
463987,
463989,
463991,
},
["Eastern Cage Scene"] = {
159126,
},
["Southern Cage Scene"] = {
159127,
},
["Summon Bwu'ja"] = {
159132,
159143,
243356,
243615,
251185,
},
["Artillery Blast"] = {
159135,
168338,
178665,
178666,
180080,
180082,
185649,
185658,
188886,
188896,
188898,
},
["Axe Smash"] = {
159137,
},
["Shadow Twist"] = {
159145,
},
["Void Idle Cosmetic 01"] = {
159146,
},
["Rocketpack"] = {
159147,
},
["Garrison - Event - Roll Random Event, Stage 1"] = {
159149,
},
["Garrison - Event - Roll Random Event, Stage 3"] = {
159150,
},
["Rexxar Axe Smash"] = {
159152,
},
["Hunt"] = {
159153,
202576,
202579,
202656,
470468,
1245050,
1245054,
1252457,
1253219,
},
["Bloody Explosion (No Vertex Color)"] = {
159155,
},
["Arcane Cyclone"] = {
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
["Bloody Rylak"] = {
159161,
},
["Mastery: Primal Tenacity"] = {
159164,
},
["Drop"] = {
159165,
159166,
267343,
346202,
361520,
361527,
363134,
363158,
372454,
391985,
393390,
},
["Disarm Explosives"] = {
159168,
159174,
},
["Creeping Moss"] = {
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
["Dinner!"] = {
159170,
},
["Chow down"] = {
159175,
},
["Blood Bowl Scene"] = {
159176,
},
["Rooftop Hatchet Scene"] = {
159177,
},
["Open Wounds"] = {
159178,
174125,
188400,
210666,
210670,
},
["Summon Injured Rylak"] = {
159185,
},
["Feed Hatchlings"] = {
159186,
},
["Cosmetic - Quench Blade"] = {
159187,
},
["Garrison - Event - Attack - Under Attack Icon"] = {
159189,
},
["Patchwerk"] = {
159190,
},
["Summon Rexxar Summon 001"] = {
159191,
},
["Khadgar Transform"] = {
159196,
370401,
},
["Mod Aura Vision - Quest Zone-Specific 02"] = {
159197,
160008,
},
["Soul Grasp"] = {
159201,
258113,
258119,
319298,
1290604,
1290609,
1290610,
},
["Ghost Image Cosmetic"] = {
159209,
170301,
216360,
},
["Garrison - Event - Attack - Bomb Exploded"] = {
159210,
},
["Monster's Brawl"] = {
159213,
160135,
174838,
177815,
},
["Solar Storm"] = {
159215,
159216,
159218,
159221,
159226,
},
["Necrotic Breath"] = {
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
["Throw Slag Bombs Emote"] = {
159223,
},
["Remove Shield of Negation"] = {
159229,
},
["Ursa Major"] = {
159233,
},
["Mark of the Thunderlord"] = {
159234,
159235,
159243,
},
["Mark of the Shattered Hand"] = {
159236,
159239,
},
["Shadow Twist Portal"] = {
159237,
},
["Shattered Bleed"] = {
159238,
},
["Defender's Stance"] = {
159241,
271884,
},
["Test: Upgrade Player Garrison"] = {
159244,
},
["Mirror Image Spawn"] = {
159246,
159247,
160386,
260826,
307170,
},
["Rejuvenating Mushroom"] = {
159253,
177820,
},
["Ganahma's Barb"] = {
159254,
166322,
},
["Rune of the Felbreakers"] = {
159255,
159279,
},
["Horn of Kairozdormu"] = {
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
["Iceblade Whirl"] = {
159262,
},
["Divine Star area trigger test"] = {
159263,
},
["Cosmetic Water Toss"] = {
159264,
159267,
},
["Arctic Smash"] = {
159266,
},
["Summon Familiar"] = {
159268,
159269,
159270,
159271,
159272,
159273,
159274,
159275,
263773,
},
["Deepfrost Corruption"] = {
159276,
},
["Summon Rexxar Summon 002"] = {
159277,
},
["Speak with Ariok Credit"] = {
159278,
},
["Living Mushroom"] = {
159280,
160022,
},
["Thawing"] = {
159284,
159346,
159349,
},
["Thaw"] = {
159285,
159347,
159348,
275810,
422617,
422632,
},
["Earthen Grasp"] = {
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
["Living Spores"] = {
159291,
159463,
324824,
},
["Rejuvenating Spores"] = {
159292,
159426,
},
["Lil' Leftovers"] = {
159296,
},
["Mushroom Meter"] = {
159299,
},
["Fill Mushroom Meter"] = {
159300,
},
["Squeezing"] = {
159303,
159305,
159306,
159614,
161549,
161550,
161551,
161554,
161557,
162225,
162226,
162235,
162237,
162240,
271831,
292794,
343833,
1231426,
1266800,
1283802,
1287548,
},
["Summon Great Rylak Finale"] = {
159312,
},
["Disengage Picker"] = {
159321,
},
["Chilling Blast"] = {
159322,
337049,
337053,
371976,
},
["Qiana/Olin Credit"] = {
159324,
},
["Withering"] = {
159327,
160399,
163113,
163122,
163124,
340363,
361498,
368081,
373753,
374961,
375687,
396102,
397192,
413712,
},
["Incendiary Cancel"] = {
159331,
},
["Iron Will"] = {
159336,
159337,
175429,
214105,
315933,
},
["Rexxar Throws Goblin"] = {
159351,
},
["Icebound Frost-Singer Axe"] = {
159354,
},
["Unstable Ammunition Callout"] = {
159355,
},
["Sleet"] = {
159356,
},
["Forge Flames"] = {
159364,
159368,
338157,
},
["Dialog Trigger"] = {
159369,
},
["Urukag's Death"] = {
159371,
},
["Sustained Combat"] = {
159380,
},
["Searing Quills"] = {
159381,
159382,
1253527,
1253528,
},
["Rexxar Finale - Stop Rexxar Summon Aura"] = {
159383,
},
["Advanced Combat Mechanics"] = {
159388,
},
["Control Mechanics"] = {
159389,
166313,
},
["Cooldowns"] = {
159390,
166314,
},
["Unravel"] = {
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
["Crippling Suplex Charge"] = {
159402,
159406,
},
["Summon Ariok"] = {
159403,
161618,
},
["Ariok Summon Aura"] = {
159404,
},
["Combo Breaker: Chi Explosion"] = {
159407,
},
["Mauling Brew"] = {
159410,
159412,
159413,
159414,
},
["Fruit Basket"] = {
159411,
},
["Draenei Basket"] = {
159420,
},
["Shroud of Gul'dan"] = {
159435,
164322,
},
["Summon Bleeding Shaman"] = {
159440,
},
["Attacking Altar"] = {
159446,
},
["Bloody Ritualist Check"] = {
159447,
},
["Drag Corpse"] = {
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
294598,
311106,
321120,
407682,
413028,
1272763,
},
["Corrupted Heart Piece"] = {
159477,
159478,
},
["Reckless Slash"] = {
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
["Shamanism"] = {
159488,
193876,
},
["Mind Fungus"] = {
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
["Rolling Movement"] = {
159511,
},
["Void Lightning"] = {
159514,
159695,
159696,
159698,
160717,
1250600,
},
["Accelerated Assault"] = {
159515,
},
["Pyroblast!"] = {
159517,
},
["Chain - Sedated Rylak"] = {
159530,
},
["Otherworldly Horror"] = {
159532,
},
["Summon Ghost Wolf"] = {
159533,
310855,
310868,
},
["Yu'lon's Gift"] = {
159534,
232879,
},
["Ride the Wind"] = {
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
["Battleroar"] = {
159547,
},
["Cosmetic - SitGround and Eat Meat Breakable"] = {
159549,
},
["Dismiss Spirit"] = {
159553,
},
["Cerus Death Cloud"] = {
159555,
},
["Rexxar's Horn Blow"] = {
159559,
},
["Cosmetic - Sit and Eat Meat Breakable Effect"] = {
159560,
},
["Summon Goblin Merchant"] = {
159563,
159564,
159565,
159566,
},
["Rexxar's Call"] = {
159574,
},
["Summon Haratha"] = {
159577,
},
["Dismiss Haratha"] = {
159578,
},
["Crazy Carrot"] = {
159581,
},
["Resource Cost"] = {
159591,
},
["Summon Hungry Wolf 001"] = {
159600,
},
["Nagrand Corral"] = {
159604,
},
["Nagrand Corral - Remove"] = {
159605,
},
["Toad Juice"] = {
159619,
161544,
},
["Follower: Mulverick"] = {
159622,
},
["Insatiable Hunger"] = {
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
["Pack Hunter"] = {
159639,
159641,
286001,
286007,
},
["Invisible Creature"] = {
159645,
},
["Return to Peace"] = {
159654,
159737,
},
["Brotoculus Food Crate"] = {
159664,
},
["Arm Prisoner Scene"] = {
159668,
161978,
},
["Mark of Warsong"] = {
159671,
159675,
159682,
},
["Mark of the Frostwolf"] = {
159672,
159676,
159683,
},
["Mark of Shadowmoon"] = {
159673,
159678,
159684,
},
["Mark of Blackrock"] = {
159674,
159679,
159685,
},
["Arm Prisoner Credit"] = {
159699,
},
["Fire Pillar Target Selector"] = {
159705,
159712,
},
["Fire Pillar Activated"] = {
159706,
},
["Fire Pillar Killed"] = {
159717,
},
["The Pups are Free!"] = {
159718,
161651,
},
["Stone Scales"] = {
159733,
},
["Unsummon Ghost Wolf"] = {
159745,
},
["Blast Waves"] = {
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
["Shard Volley"] = {
159769,
159775,
159921,
},
["Skirmisher's Slam"] = {
159770,
},
["Bazwix Phase Aura"] = {
159771,
},
["Void Torrent Aura"] = {
159774,
},
["Skirmisher's Speed"] = {
159780,
},
["Iron Fury"] = {
159782,
},
["Lion's Shield"] = {
159783,
},
["Lion's Heart"] = {
159784,
},
["Summon Anima Rexxars Mount 001"] = {
159785,
},
["Molten Hide"] = {
159786,
159788,
160124,
},
["Dirty Rats Accepted"] = {
159789,
},
["Storm Axe"] = {
159790,
434603,
434609,
434610,
},
["Spirit of Asha"] = {
159800,
},
["Spawn - Spirit of Asha"] = {
159806,
},
["March of Iron"] = {
159847,
159857,
},
["Frostwolf Assistance"] = {
159890,
159891,
},
["Path of the Bloodmaul"] = {
159895,
},
["Path of the Iron Prow"] = {
159896,
},
["Path of the Vigilant"] = {
159897,
},
["Path of the Skies"] = {
159898,
},
["Path of the Crescent Moon"] = {
159899,
},
["Path of the Dark Rail"] = {
159900,
},
["Path of the Verdant"] = {
159901,
},
["Path of the Burning Mountain"] = {
159902,
},
["Frostflurry"] = {
159904,
},
["Warlord's Campaign"] = {
159907,
159908,
159909,
159910,
159911,
159912,
159913,
159914,
},
["Ironmarch Strike"] = {
159922,
},
["Ability Timings Targeted"] = {
159933,
},
["Deadly Bite"] = {
159936,
362413,
},
["Acidmaw"] = {
159939,
},
["Accept Quest \"Downsizing the Darktide\""] = {
159941,
},
["Ring of Fire Scene"] = {
159942,
},
["Asha's Guidance"] = {
159943,
},
["Ironmarch Defense"] = {
159944,
},
["Chain Hurl"] = {
159947,
159948,
159995,
160061,
160062,
},
["Ironmarch Shot"] = {
159949,
168699,
},
["Dust of Life"] = {
159956,
},
["Earthshaking Stomp"] = {
159958,
198073,
209895,
},
["Treasure Map: Frostfire Ridge"] = {
159960,
},
["Ironmarch War Banner"] = {
159962,
},
["Ironmarch Destiny"] = {
159963,
},
["Fire w/ Smoke"] = {
159965,
460537,
},
["Ironmarch Bomb"] = {
159967,
},
["Fel Firebomb"] = {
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
},
["Flesh Eater"] = {
159972,
159973,
173245,
},
["Rockbiter Weapon"] = {
159974,
},
["Armory/MageTower Choice"] = {
159975,
160028,
176503,
176587,
},
["Prized Pumpkin"] = {
159978,
},
["Void Touched Pumpkin"] = {
159979,
},
["Armory Outpost"] = {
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
["Mage Tower Outpost"] = {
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
["Magnaronic Projection"] = {
159989,
},
["Lightning Beam - The Great Rylak"] = {
159991,
},
["Ring of Fire Credit"] = {
159993,
},
["Frost Wolf Assistance"] = {
159994,
},
["Infesting Spores"] = {
159996,
163242,
},
["Ed Piper's Base Raid heal"] = {
159998,
},
["Ironmarch Torch"] = {
160000,
160001,
},
["Summon Anima Final Taxi"] = {
160005,
},
["Fire-Branded Weapon"] = {
160009,
160010,
},
["Agile Reflexes"] = {
160011,
358874,
},
["Quest Bang for Talador Outpost Choice"] = {
160015,
},
["Gruesome Bite"] = {
160018,
234669,
242114,
},
["Summon Rejuvenating Mushroom"] = {
160021,
},
["Resurrecting"] = {
160029,
161642,
},
["Resurrection In Progress"] = {
160030,
160031,
160032,
160033,
391110,
},
["Cosmetic - Tend to Pumpkin"] = {
160037,
},
["Primal Agility"] = {
160044,
},
["Stone Armor"] = {
160048,
160049,
},
["Debug - Garrison - Push Need - Attack, Sneaky"] = {
160053,
},
["Debug - Garrison - Push Need - Attack, Approach Building"] = {
160054,
},
["Ironmarch War Wolf"] = {
160055,
},
["Sniffing Out Foes"] = {
160056,
},
["Wolf Bite"] = {
160059,
},
["Deadly Sting"] = {
160060,
},
["Solid Shell"] = {
160063,
},
["Spore Shot"] = {
160064,
160180,
160254,
173241,
173244,
178696,
178697,
178698,
},
["Plant Land Mine"] = {
160068,
},
["Ironmarch Land Mine"] = {
160071,
},
["Shredding Spear"] = {
160079,
},
["Detecting Life"] = {
160081,
},
["Void Ray"] = {
160082,
170898,
170900,
170902,
170904,
170910,
468720,
473728,
1213649,
1214595,
1242157,
1249001,
1249003,
},
["Follower: Gronnstalker Rokash"] = {
160086,
},
["Shard Salvo"] = {
160087,
160088,
160228,
},
["Flowers Picked"] = {
160091,
},
["Rending Slash"] = {
160092,
166185,
272106,
369408,
388377,
390194,
396641,
418624,
1233587,
1290138,
},
["Mysterious Flowers"] = {
160093,
},
["Stealthman Tracker"] = {
160094,
},
["Hurl Cannonball"] = {
160095,
261821,
},
["Follower: Lokra"] = {
160096,
},
["Clobbering Strike"] = {
160102,
258155,
},
["Ogre Statue"] = {
160105,
},
["Combat Elekk"] = {
160106,
},
["Test - Debug Desaturation Bug - (LWB)"] = {
160108,
},
["Broodmother Shell"] = {
160110,
},
["Blazing Touch"] = {
160111,
160112,
160354,
330397,
},
["Ravenous Roll"] = {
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
["Arena Stands"] = {
160118,
},
["Bleak Breath"] = {
160119,
},
["Forge Flare"] = {
160120,
},
["Shadowmoon Garrison Teleport 001"] = {
160121,
},
["Meatgut Needs Bones: Throw Bones in Cooking Pot"] = {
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
["Summon Alliance Lumberjack"] = {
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
["Ironmarch Pennant"] = {
160145,
},
["Shredder Visual"] = {
160146,
},
["Summon Shredder"] = {
160148,
165933,
165945,
178184,
265179,
265293,
287898,
470825,
},
["Elecrostatic Distortion"] = {
160151,
160152,
},
["Crazy Rockets"] = {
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
["Earthquake Totem"] = {
160161,
188523,
204036,
220178,
223964,
},
["Crystal Bile"] = {
160163,
},
["Crystalline Breath"] = {
160164,
},
["Attract Ooze"] = {
160171,
160175,
160176,
},
["Call Swarm"] = {
160172,
160173,
316021,
316022,
316023,
316024,
1296473,
},
["Exploding Door"] = {
160174,
},
["Summon Dwarven Mortar Team"] = {
160178,
},
["Missile"] = {
160183,
166803,
167244,
287852,
328004,
328758,
331359,
336101,
427840,
1245360,
1325530,
1325541,
},
["Secondary Explosion"] = {
160185,
},
["Summon Dwarven Mortarer"] = {
160186,
},
["Power Armor"] = {
160188,
},
["Manual Override"] = {
160189,
},
["Telaari Tank"] = {
160192,
},
["Ley Portal"] = {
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
1234135,
},
["Ley Vortex"] = {
160212,
},
["Keg Pack Cosmetic"] = {
160213,
},
["<DEPRECATED> Raining Blood Trigger"] = {
160215,
},
["Summon Rangari Lookout"] = {
160217,
160220,
},
["Poison Slash"] = {
160219,
},
["Force Cast - Garrison Trees Summon Loggers - Clearing 001"] = {
160221,
},
["Bloody Strikes"] = {
160222,
},
["Bloody Strikes Trigger"] = {
160223,
},
["Artifact Explosion"] = {
160224,
},
["Ley Dash"] = {
160230,
160234,
},
["Wor'var Demolisher Cooldown"] = {
160232,
},
["Telaari Tank Cooldown"] = {
160238,
},
["Telaari Siege Engine"] = {
160240,
},
["Wor'var Demolisher"] = {
160241,
},
["Rain of Death"] = {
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
["Ocular Displacement"] = {
160252,
160258,
},
["Blackrock Firestick"] = {
160253,
168913,
},
["Blood Charge"] = {
160257,
256144,
292344,
},
["Ley Power"] = {
160267,
},
["Acidic Charge"] = {
160271,
160272,
160273,
160280,
},
["Solar Shower"] = {
160274,
160275,
313136,
313137,
313139,
},
["Ner'zhul Event 2"] = {
160276,
},
["Solar Detonation"] = {
160282,
160288,
160303,
314721,
314722,
},
["Quicksilver Coating"] = {
160286,
},
["Telaari Tank: Rain of Death - Extra Cosmetic Missiles"] = {
160289,
},
["Frozen Shockwave"] = {
160290,
},
["Frost Iron Coating"] = {
160291,
},
["Acid Trail"] = {
160293,
160294,
160295,
174938,
174958,
},
["Icy Blades"] = {
160296,
},
["Call Artillery Strike"] = {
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
["A Treatise on Mining in Draenor"] = {
160315,
},
["A Compendium of the Herbs of Draenor"] = {
160319,
},
["A Guide to Skinning in Draenor"] = {
160321,
},
["Auchindoun Teleporter Visual"] = {
160322,
},
["Poison Claws"] = {
160323,
160325,
260018,
465882,
},
["Replicate"] = {
160324,
160341,
178406,
178407,
},
["Fishing Guide to Draenor"] = {
160326,
},
["Fishing Guide to Draenor - test"] = {
160327,
},
["Pruning"] = {
160328,
374519,
},
["First Aid in Draenor"] = {
160329,
},
["Beat Prisoner"] = {
160330,
},
["Harvesting"] = {
160333,
213393,
246731,
252179,
252180,
298985,
334828,
334855,
334857,
1242586,
1242671,
1242673,
1242679,
1242680,
1299380,
1308936,
},
["Leap Strike"] = {
160334,
160335,
},
["Arcane Vortex"] = {
160338,
163321,
172638,
172639,
221284,
400576,
400577,
1254342,
},
["Zephyr Leap"] = {
160344,
},
["Toxic Rush"] = {
160345,
252284,
},
["Venom Pool"] = {
160347,
1303448,
1303450,
},
["Dodged a Moving Train"] = {
160350,
},
["Summon Rune Visual"] = {
160351,
},
["Ardent Amanita"] = {
160355,
},
["Tanaan Prisoner: Chain to Left Side"] = {
160356,
},
["Tanaan Prisoner: Chain to Right Side"] = {
160357,
},
["Introduction to Cooking in Draenor"] = {
160360,
},
["Lifting Lactarius"] = {
160361,
160362,
},
["Face Bite"] = {
160364,
},
["Petrified Crumble"] = {
160365,
},
["Summon Warmage"] = {
160366,
},
["Impactful Pulse"] = {
160367,
178418,
},
["Soul Absorption Cosmetic Effect"] = {
160368,
},
["Leech Vitality"] = {
160372,
},
["Corrosive Venom"] = {
160376,
307328,
307367,
308123,
308124,
308873,
1287232,
1296048,
1296565,
},
["Maddening Whispers"] = {
160378,
222046,
222050,
222052,
304774,
305408,
305409,
},
["Invisible Nuke"] = {
160380,
165472,
272522,
330936,
},
["Ashen Frost"] = {
160383,
},
["Rotten Wind"] = {
160384,
},
["Nimble Nuda"] = {
160385,
},
["Shield of Vengeance"] = {
160387,
184662,
184689,
1261562,
},
["Tanaan Prisoner: Chain to Right Side, Dead"] = {
160391,
},
["Illusory Shift"] = {
160392,
},
["Forcecast Summon Metamorphic Ooze"] = {
160393,
},
["Summon Metamorphic Ooze"] = {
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
["Mechanical Axebeak"] = {
160403,
162209,
},
["Summon - Alliance Garrison Guard"] = {
160404,
},
["Trigger Multi Spell - Garrison Intro (Portal Summons)"] = {
160405,
},
["Elemental Feedback"] = {
160408,
160409,
160410,
},
["Seismic Shockwave"] = {
160412,
160414,
},
["Call of the Tides"] = {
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
["Summon - Baros Alexston"] = {
160419,
},
["Hammer of Light"] = {
160420,
160426,
427441,
427453,
429826,
1217116,
1235934,
1246643,
},
["Mind Crush"] = {
160423,
},
["Lucid Mind"] = {
160424,
160678,
},
["Fading Blast"] = {
160428,
336257,
},
["Summon - Portal Effects Bunny"] = {
160429,
},
["Calming"] = {
160430,
248951,
262239,
268299,
280299,
281874,
291331,
360517,
369724,
401104,
410979,
439542,
446143,
467140,
1233868,
},
["Burning Reflexes"] = {
160433,
},
["Ashfrost Slam"] = {
160438,
},
["Unstable Slam"] = {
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
["Rotwind Slam"] = {
160442,
},
["Spore Shooter"] = {
160446,
163594,
324825,
},
["Tasty Meat"] = {
160448,
160449,
160450,
160459,
160461,
},
["Play Client Scene: Cordana Gul'dan Accept"] = {
160451,
},
["Netherwinds"] = {
160452,
},
["Corrosive Slam"] = {
160457,
},
["Withering Slam"] = {
160462,
},
["Full and Sleepy"] = {
160464,
},
["Client Scene - Cluster Explosions"] = {
160466,
},
["Frightened Senseless"] = {
160469,
},
["Collect"] = {
160470,
313052,
368334,
457914,
457919,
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
1258748,
1258766,
1258846,
1258936,
1259065,
1259092,
1260761,
},
["Follower 001"] = {
160471,
},
["Burning Swipe"] = {
160473,
},
["Flamebreath"] = {
160479,
160480,
},
["Nagrand Vehicle: Loot Corpses"] = {
160482,
},
["Nagrand Vehicle: Open Objects"] = {
160483,
},
["Scorching Sap"] = {
160484,
160485,
160487,
},
["Missile Swarm Test"] = {
160486,
},
["Terrorfang Death"] = {
160499,
160504,
},
["Ashran Artifact"] = {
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
["Tormented Soul"] = {
160508,
166452,
188948,
199425,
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
["Encroaching Darkness"] = {
160510,
436704,
},
["Spell"] = {
160511,
209580,
311916,
},
["TEST - Lava Bomb"] = {
160512,
},
["Gloria's Glorious Gliding Goodies"] = {
160514,
},
["Shadow Leap"] = {
160516,
160517,
},
["Kargath Trigger Cosmetic Aura"] = {
160519,
},
["Play Client Scene: Dagg Freed"] = {
160520,
160588,
},
["Vile Breath"] = {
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
1246182,
1246185,
1246190,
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
["Unstable Frost"] = {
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
["Dauntless Fury"] = {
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
["Hope's Embrace"] = {
160580,
160583,
},
["Stamper Dodge"] = {
160582,
},
["Judgment of Hope"] = {
160584,
},
["TEST - Fire Vortex"] = {
160585,
},
["TEST - Fire Vortex Impact"] = {
160586,
},
["Shadow Rift"] = {
160589,
353293,
353294,
353821,
441806,
441808,
455671,
1291185,
1291186,
1291211,
},
["Unstable Wind"] = {
160591,
},
["Create Heirloom"] = {
160597,
},
["Shattered Hand: Run to Hill"] = {
160601,
},
["Garrison - Event - Attack - Destroyed Icon"] = {
160602,
},
["Release Prisoners"] = {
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
["Talonpriest Channel"] = {
160605,
},
["Release"] = {
160606,
180442,
180444,
182682,
190979,
202595,
234025,
236723,
262085,
263850,
264017,
272857,
302375,
315595,
347724,
374581,
},
["Dummy Spell - Accept Plant the Flag"] = {
160611,
},
["Garrison - Attack - Enemy - Has Torches (grenades)"] = {
160634,
},
["Talonpriest Shadow-Form"] = {
160636,
},
["Unstable Flames"] = {
160639,
279899,
279900,
279902,
401394,
},
["Dis Guys a Cage"] = {
160640,
174083,
},
["Unstable Venom"] = {
160642,
423522,
1301476,
1301478,
1301481,
1301484,
},
["TEST - Fire Jet Pop"] = {
160643,
},
["Dis Guys a Tree"] = {
160645,
},
["TEST - Fire Jet Pop Impact"] = {
160647,
},
["Abyssal Missile"] = {
160649,
},
["TEST - Comet Attack MAIN"] = {
160651,
},
["Void Gate Closed"] = {
160652,
},
["Dis Guys a Two-Head"] = {
160653,
},
["Auchenai Siege Weapon"] = {
160655,
},
["Summon Horde Lumberjack"] = {
160657,
},
["Hypnocroak Cosmetics"] = {
160658,
},
["Flames of Xandros"] = {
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
["Wallshaking Roar"] = {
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
["Rolling Box"] = {
160665,
},
["TEST - Aura of Stealth - JMC"] = {
160667,
},
["Acid Burn"] = {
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
["Void Defile Wave"] = {
160673,
},
["Soul Reap"] = {
160674,
288311,
303909,
},
["Void Defile"] = {
160675,
},
["Void Channelling"] = {
160677,
167217,
241896,
255522,
},
["Smoldering Boots"] = {
160688,
},
["Crate Glow"] = {
160691,
},
["Touch of Frost"] = {
160693,
},
["Devour Elements"] = {
160694,
177951,
259999,
},
["Lash of the Void"] = {
160698,
317290,
317291,
319241,
},
["Aeluun Laser"] = {
160699,
},
["Garrison - Event - Clear Random Events, Stage 2"] = {
160701,
},
["Blackrock Mortar Shells"] = {
160702,
160965,
},
["Blackrock Grenades"] = {
160703,
160997,
},
["Homing Shell"] = {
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
["Caustic Energy"] = {
160720,
161242,
},
["Rune Charging"] = {
160721,
174415,
},
["Bomb Impact"] = {
160733,
},
["Vulnerability"] = {
160734,
170967,
183239,
383891,
389976,
1257011,
},
["Feast of Blood"] = {
160740,
173978,
208230,
216421,
216423,
},
["Exceptional Alcohol"] = {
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
["Black Skies Targeted"] = {
160785,
},
["Log"] = {
160787,
433948,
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
["Initiate Gladiator Fight"] = {
160805,
160806,
160807,
160808,
160809,
},
["Sparring"] = {
160810,
195425,
232045,
232245,
1214210,
1224699,
1224707,
},
["Shadowmoon Opening"] = {
160811,
},
["Throw Torch (Artillery)"] = {
160812,
},
["Summon Velen 001 (Walk to Garrison)"] = {
160815,
},
["Rapid Corrosion"] = {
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
["Call Goretusk"] = {
160822,
},
["Bust Loose"] = {
160823,
160827,
160833,
},
["Call Bonestripper"] = {
160824,
},
["Heal Player"] = {
160825,
},
["Summon Karabor Elekk (Walk to Garrison)"] = {
160834,
},
["Force Demon Creator to Ride Elekk"] = {
160837,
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
["Acid Gland"] = {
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
["Summon Quartermaster Targetting"] = {
160891,
},
["Summon Nazgrel"] = {
160892,
},
["Chain Hurl NPC Knockdown"] = {
160904,
},
["K'ara Energy"] = {
160909,
},
["Deposit Lumber"] = {
160910,
160926,
},
["Divine Word: Barrier"] = {
160912,
160993,
},
["Thaelin's Copter"] = {
160913,
160975,
},
["Feast of the Waters"] = {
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
["K'aara Energy"] = {
160936,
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
["Follower: Dagg"] = {
160946,
},
["Follower: Qiana Moonshadow"] = {
160947,
},
["The Blast Furnace"] = {
160950,
},
["Follower: Olin Umberhide"] = {
160951,
},
["Yrel's Shield"] = {
160955,
},
["Yrel's Glowy Aura"] = {
160956,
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
["Player Health Tracker - MRN"] = {
160970,
167855,
},
["Clefthoof Sausages"] = {
160971,
},
["K'ara's Essence"] = {
160972,
160974,
},
["Steamed Scorpion"] = {
160973,
},
["Egg Thief"] = {
160977,
161770,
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
["Arcane Sentries"] = {
160990,
193936,
},
["Challenge!"] = {
160991,
192120,
192121,
},
["Arena Contender"] = {
160992,
},
["Arcane Sentry"] = {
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
["Calamari Crepes"] = {
160999,
},
["Gorgrond Chowder"] = {
161000,
},
["Saberfish Broth"] = {
161001,
},
["Grilled Saberfish"] = {
161002,
},
["Throw Egg On Ground"] = {
161005,
},
["Alliance Illusion"] = {
161008,
},
["Mount Turret"] = {
161012,
165324,
},
["Horde Illusion"] = {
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
["Play!"] = {
161023,
},
["Play Scene: Ga'nar Arrives at Beach [Flag Quest]"] = {
161024,
},
["Percy's Scrolls"] = {
161028,
},
["Bound by Blood"] = {
161029,
161030,
},
["Trigger Multispells (Establish Garrison)"] = {
161031,
},
["K'ara's Presence"] = {
161032,
},
["Kill Credit - Shadowmoon Valley 6.0 - Garrison Intro - Establish you Garrison"] = {
161033,
},
["Scale"] = {
161037,
210874,
263817,
263823,
328712,
342190,
345347,
431605,
473480,
473481,
},
["K'ara's Defense"] = {
161045,
161048,
161154,
},
["Trigger Multi Spells - Qiana Moonshadow accepts (Follower 001 Mission)"] = {
161050,
},
["Blackrock Grenade"] = {
161060,
161062,
161073,
161150,
161153,
163539,
163742,
},
["Reshad's Scrolls"] = {
161061,
},
["Summon Cordana"] = {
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
["Frenzied Animus"] = {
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
["New Plan!"] = {
161091,
163927,
163929,
163930,
},
["Unmanaged Aggression"] = {
161092,
},
["Holding Bucket"] = {
161095,
},
["Arcane Fissure"] = {
161096,
388537,
388545,
388546,
388547,
388651,
388653,
454314,
},
["Call The Beyond"] = {
161097,
161098,
},
["Unstable Manifestation"] = {
161099,
},
["Arcane Siphon"] = {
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
1269151,
1269162,
},
["Yrel Escort Credit"] = {
161107,
},
["Yrel Summon Aura"] = {
161109,
},
["K'ara's Triumph"] = {
161114,
},
["K'ara's Triumph Visual"] = {
161115,
161116,
161130,
161138,
161151,
},
["Puncturing Tusk"] = {
161117,
},
["Clear Arena Stands"] = {
161118,
},
["Keli'dan FX Scene"] = {
161119,
},
["Fel-Fingered Fear"] = {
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
["Small Crescent Saberfish"] = {
161131,
},
["Clarity Elixir"] = {
161135,
},
["Destroy Divinity Elixir"] = {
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
["Piggy Butt"] = {
161158,
},
["Blackrock Munitions"] = {
161159,
167709,
167716,
167721,
462036,
},
["Charge Finder"] = {
161160,
},
["Summon Olin"] = {
161166,
},
["Summon Liadrin"] = {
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
["Zephyr Rush"] = {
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
["Time to Feed"] = {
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
},
["Turret Blast"] = {
161198,
161500,
277621,
},
["Debilitating Fixation"] = {
161199,
161200,
177660,
},
["Saberon Prisoners - Interaction Spell"] = {
161201,
},
["Shredding Flurry"] = {
161206,
},
["Vileblood Serum"] = {
161207,
161209,
161210,
161233,
161235,
161288,
},
["Chain Beam"] = {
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
},
["Garrison Enchanting"] = {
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
["Divine Word: Barrier Effect"] = {
161217,
},
["Maul Meaty Explosion 01"] = {
161219,
},
["Maul Meaty Explosion 02"] = {
161221,
},
["Crescent Saberfish"] = {
161225,
},
["Enormous Crescent Saberfish"] = {
161226,
},
["Maul Meaty Explosion 03"] = {
161227,
},
["Summon Hedontron"] = {
161228,
161285,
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
["Rending Slashes"] = {
161236,
161239,
161243,
161298,
161309,
162910,
168184,
},
["Small Sea Scorpion"] = {
161237,
},
["Debug - Garrison - Create Townie, Male, Orc"] = {
161240,
},
["Small Abyssal Gulper Eel"] = {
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
["Mark of Nullification"] = {
161252,
172886,
},
["Primal Assault"] = {
161256,
171422,
},
["Small Blackwater Whiptail"] = {
161261,
},
["Flame Breath Stalker"] = {
161262,
},
["[PH] Test"] = {
161265,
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
["Summon Bazwix"] = {
161280,
161432,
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
["Falling off the Grimrail"] = {
161289,
178486,
},
["Dreadwing's Flame"] = {
161291,
},
["Faultline's Determination"] = {
161292,
},
["Ironcrusher's Rage"] = {
161293,
},
["Cruelfang's Swiftness"] = {
161294,
},
["Glitterwing Cosmetics"] = {
161296,
},
["Impact Spit"] = {
161299,
161304,
161305,
},
["Hitching Post Chain"] = {
161300,
},
["Sticky Spit"] = {
161308,
161310,
161311,
161314,
316361,
396819,
},
["Oozing Spit"] = {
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
["Exploding Spit"] = {
161323,
161324,
161325,
161327,
},
["Garrison - Orc Male - Carrying Lumber"] = {
161329,
},
["Circle of Power"] = {
161333,
161547,
},
["Fertile Spit"] = {
161336,
161342,
161344,
},
["Jump To Second Floor"] = {
161347,
},
["Jump To Third Floor"] = {
161348,
},
["Nature Spray"] = {
161349,
161350,
},
["Morketh's Cage Open"] = {
161352,
},
["Follower: Lantresor of the Blade"] = {
161361,
},
["Exterminate"] = {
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
["Bitten"] = {
161379,
},
["Bonus Armor"] = {
161393,
},
["Bonus Armor %"] = {
161394,
},
["Generic - Spawn Alpha (50%)"] = {
161396,
},
["S.N.U.R.F. Gun"] = {
161398,
},
["Swap"] = {
161399,
1255971,
1264545,
1266608,
},
["Create Garrison Blueprint - Alchemy, Level 1"] = {
161400,
164105,
},
["Create Garrison Blueprint - Blacksmith, Level 1"] = {
161401,
},
["Create Garrison Blueprint - Jewelcrafting, Level 1"] = {
161402,
},
["Create Garrison Blueprint - Inscription, Level 1"] = {
161403,
},
["Create Garrison Blueprint - Tailoring, Level 1"] = {
161404,
},
["Create Garrison Blueprint - Enchanting, Level 1"] = {
161405,
},
["Create Garrison Blueprint - Leatherworking, Level 1"] = {
161407,
},
["Create Garrison Blueprint - Engineering Works, Level 1"] = {
161408,
},
["Arnokk Area Discovery"] = {
161410,
},
["Expel Magic: Frost"] = {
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
["Begin Fight"] = {
161415,
161426,
317307,
317319,
},
["Ogre Immunity"] = {
161417,
},
["Teach Taxi Node: Wor'gol"] = {
161419,
},
["Summon Morketh"] = {
161420,
162188,
162189,
162192,
162331,
},
["In the Pit"] = {
161423,
178129,
1308041,
},
["Star Root Tuber"] = {
161427,
161495,
},
["No Mirror Image Test"] = {
161434,
},
["Create Pristine Star Lily"] = {
161435,
},
["Poison Spit Periodic Buff"] = {
161436,
},
["Mission: Frostfire Patrol"] = {
161438,
},
["Shadowmoon Illusion"] = {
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
["Bouncing Spit"] = {
161443,
161444,
161451,
161453,
161462,
},
["Withering Spittle"] = {
161445,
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
["Bouncing Slime"] = {
161465,
161466,
161467,
161468,
161470,
},
["Bouncing Ooze"] = {
161471,
161472,
161473,
161475,
161476,
161478,
},
["Blind Recompense"] = {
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
["Bouncing Instability"] = {
161480,
161481,
161482,
161483,
161485,
},
["Zealous Defender"] = {
161493,
},
["Garrison Building Skip Construction Time - Large Plot 1"] = {
161494,
},
["Bouncing Seed"] = {
161503,
161504,
161505,
161507,
},
["Foul Breath"] = {
161509,
215820,
215825,
251355,
261716,
290241,
},
["Spewing Breath"] = {
161510,
161511,
161512,
},
["Light of Truth"] = {
161513,
161515,
209196,
335059,
},
["Verticle Hang"] = {
161514,
161516,
},
["Splitting Breath"] = {
161517,
161519,
161520,
},
["Trailing Breath"] = {
161521,
161524,
161525,
161526,
161528,
171233,
},
["Mechanical Training Dummy"] = {
161522,
},
["Shooting Gallery Client Scene"] = {
161523,
278470,
},
["Leave Turret"] = {
161529,
},
["Volatile Spore"] = {
161532,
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
["Shadow Sickness"] = {
161542,
170694,
170695,
},
["Summon Nadur"] = {
161546,
},
["Snapdragon Elixir"] = {
161548,
},
["Garrison - Orc Male - Carrying Stone"] = {
161555,
},
["Plucking Feather"] = {
161556,
},
["Diffused Energy"] = {
161558,
161588,
161589,
},
["Ping Peon"] = {
161566,
251480,
267591,
267650,
267674,
},
["Charged Breath"] = {
161569,
161572,
162239,
162254,
},
["Ping Peasant"] = {
161573,
},
["Overflowing Energy"] = {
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
["Charged Impact"] = {
161575,
161579,
161580,
},
["Void-Reave"] = {
161590,
},
["Spore Spawn"] = {
161593,
424005,
424008,
},
["Iron Stomp"] = {
161602,
161603,
161604,
161615,
161616,
161617,
},
["Blood Bowl"] = {
161606,
},
["Fissure: Sparks"] = {
161607,
},
["Flower Spell"] = {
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
["Altar Altercation: Summon Aura"] = {
161625,
},
["Saberon Follower - Interaction Spell"] = {
161628,
},
["Molten Bomb"] = {
161630,
161631,
161634,
161635,
},
["Ping Pylon - Insert Crystal [INTERNAL ONLY]"] = {
161636,
},
["On Altar"] = {
161637,
},
["Fragment Spawn"] = {
161639,
},
["Electrified Scales"] = {
161640,
214480,
214481,
256111,
256113,
272658,
272659,
},
["Royal Peachick"] = {
161643,
},
["Carrying a Crystal"] = {
161644,
},
["Chameleon"] = {
161645,
163702,
163703,
163704,
165400,
165453,
165454,
165457,
},
["Summon Geode Fragment"] = {
161649,
},
["Summon Root Effect Bunny"] = {
161657,
},
["Trigger Multi Spells - Clip King Deathbloom Complete"] = {
161658,
},
["Resounding Thunder"] = {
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
["Summon Hataaru"] = {
161671,
165611,
},
["Mo'mor Might Know: Rappelling Rope - Up"] = {
161672,
},
["Explosive Spear"] = {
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
["Despawn Hataaru"] = {
161685,
},
["Summon Archmage Khadgar"] = {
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
["Forlorn Wail"] = {
161689,
},
["Garrison Ability"] = {
161691,
},
["Garrison Ability Override"] = {
161693,
161694,
162130,
162131,
166498,
166499,
166500,
166502,
168474,
168478,
170098,
170109,
171333,
171334,
},
["Bleeding Hollow: Khadgar Leaves"] = {
161695,
},
["Moltenrock Cosmetic Statue"] = {
161696,
161698,
},
["Brothers in Stone"] = {
161697,
},
["Summon Kirin Tor Guardian"] = {
161704,
161751,
},
["Primary Pylon Powerup Effects"] = {
161706,
},
["Disenchant Helper (DO NOT DISPLAY)"] = {
161710,
},
["Snack"] = {
161711,
},
["Flee!"] = {
161714,
169789,
395158,
1235121,
1269164,
},
["Eye of the Tiger"] = {
161716,
196607,
196608,
282716,
284678,
},
["Secondary Pylon Powerup Effects"] = {
161720,
},
["Tertiary Pylon Powerup Effects"] = {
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
["Essence Attunement"] = {
161724,
375722,
},
["Summon Primary Pylon"] = {
161725,
},
["Summon Secondary Pylon"] = {
161726,
},
["Summon Tertiary Pylon"] = {
161728,
},
["Lootable"] = {
161733,
},
["Pack Boar"] = {
161734,
},
["Summon Ironbarb Skyreaver Vehicle"] = {
161738,
},
["Grant Alchemy Mission"] = {
161739,
},
["Cosmetic - SitChairLow and Eat Meat Breakable"] = {
161740,
},
["Summon Luminrath"] = {
161741,
162384,
},
["Hold Picket Sign"] = {
161764,
},
["Iron Axe"] = {
161765,
},
["6FX Bonfire"] = {
161766,
252723,
},
["Guardian Orb"] = {
161767,
161768,
215900,
215901,
},
["Bleeding Hollow: Kilrogg Reveal"] = {
161771,
},
["Incinerating Breath"] = {
161772,
161882,
161883,
161884,
},
["Putrid Gas"] = {
161774,
240870,
240871,
},
["Goren Gas Extractor"] = {
161775,
},
["Summon Conjurer Luminrath"] = {
161776,
161777,
161897,
162326,
162327,
162328,
},
["Gaze of the Black Prince"] = {
161780,
},
["Felbark Spawn Cosmetics"] = {
161782,
},
["Void Precast Omni"] = {
161783,
},
["Bathe in Flame"] = {
161784,
},
["Hand Attachment Point"] = {
161785,
},
["Debug - Garrison - Impose Need, Enemy Objective (Run) Self"] = {
161786,
},
["A Treatise on the Inscription of Draenor"] = {
161789,
},
["Garrison - Attack - Lightning Strike - Cosmetic"] = {
161790,
283299,
},
["Summon Astral Servant"] = {
161793,
},
["Heart of the Valorous"] = {
161795,
},
["Thunderous Breath"] = {
161796,
161801,
165817,
171900,
171902,
171914,
371276,
},
["Summon Palemoon Stargazer"] = {
161799,
},
["Frost Venom"] = {
161809,
},
["Noxious Spit"] = {
161811,
161824,
161827,
161833,
176035,
176037,
204970,
204973,
204974,
204976,
},
["Crackling Thunder"] = {
161814,
161815,
161817,
161819,
197324,
197326,
203201,
409834,
},
["Summon Goblin Excavator"] = {
161829,
161830,
161831,
161832,
},
["Engineering Supplies"] = {
161836,
},
["Icestrand Web"] = {
161844,
161852,
},
["Rolling Thunder"] = {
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
["Pesky Imp Summon"] = {
161872,
},
["Cascading Thunder"] = {
161873,
161874,
161875,
161876,
},
["A Crash of Thunder"] = {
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
["Validate"] = {
161888,
161941,
162187,
162193,
162194,
162329,
162782,
162933,
162934,
162936,
},
["Disruption Field"] = {
161889,
161934,
162325,
162779,
254771,
},
["Frosted Ground"] = {
161894,
178583,
},
["Belch Frost"] = {
161895,
161896,
},
["Summon Khadgar"] = {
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
["Felbreaker Rune"] = {
161901,
},
["Garrison - Force Banter"] = {
161908,
},
["Belch Fire"] = {
161914,
161915,
162088,
163421,
163423,
170460,
170463,
},
["Generic - Face Random StringID (100 yds)"] = {
161917,
},
["Fiery Ground"] = {
161918,
163422,
},
["Vindicator's Fury"] = {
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
["Piercing Chomp"] = {
161932,
161933,
170487,
170489,
171231,
},
["Summon Abjurist Belmara"] = {
161935,
161936,
161942,
162780,
162781,
162786,
},
["Thrashing Chomp"] = {
161937,
161939,
},
["Discipline Under Fire"] = {
161945,
},
["The Crone: Summon Reshad Actor Outro"] = {
161951,
},
["Shadow Terror Arrival"] = {
161954,
},
["Devouring Chomp"] = {
161955,
161967,
},
["Summon Goblin Protestor"] = {
161958,
161959,
161960,
161961,
161962,
161964,
},
["Summon Dark Apparition"] = {
161963,
},
["Summon Foreman Thazwix"] = {
161965,
},
["The Crone: Summon Percy Actor Outro"] = {
161966,
},
["Clear All Shapeshifts, Transforms and Mirror Images"] = {
161969,
},
["Piercing Bite"] = {
161970,
161971,
1290565,
},
["Thrashing Bite"] = {
161973,
161975,
270424,
270425,
270427,
},
["Sergeant Create Area Trigger"] = {
161976,
},
["Strike Broken Scene"] = {
161977,
},
["Devouring Bite"] = {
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
["Iron Rage"] = {
161985,
},
["Iron Reaver"] = {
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
["Hataaru Tracking Aura"] = {
161993,
},
["Cosmetic Fel Fireball"] = {
161995,
},
["Conveyor Belts"] = {
162011,
},
["Heroic Inspiration"] = {
162026,
184264,
234042,
299825,
},
["Captain Create Area Trigger"] = {
162027,
},
["Soul-Infused"] = {
162028,
},
["Lunarblossom Visual"] = {
162029,
},
["Despawn All Pylons"] = {
162053,
},
["Summon - Zukaza"] = {
162054,
},
["Spinning Spear"] = {
162055,
162057,
162058,
},
["Jailer's Judgment"] = {
162056,
},
["Freezing Snare"] = {
162059,
162062,
162065,
162066,
162080,
},
["Tail"] = {
162073,
255372,
255373,
},
["Blazing Coil"] = {
162078,
175371,
},
["Cold Tusks"] = {
162079,
162081,
},
["Deep Impact"] = {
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
["Imbued Iron Axe"] = {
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
["Flaming Torch"] = {
162110,
},
["Earthrending Blow"] = {
162111,
},
["Meet Me in the Cavern: Summon Lantresor of the Blade"] = {
162115,
},
["Guide: Disengage"] = {
162116,
},
["Arrived at Gormaul"] = {
162117,
},
["Cosmetic - Fire FX - Smoldering"] = {
162121,
180075,
},
["Smart Stamp"] = {
162123,
},
["Smart Stampers"] = {
162124,
162223,
162690,
162730,
},
["Collapsed Floor"] = {
162125,
},
["Scene: Recovercopter Carry Crate"] = {
162126,
},
["Warm Up Fate of Karabor Scenario"] = {
162129,
},
["Choice Master"] = {
162134,
171738,
183257,
},
["Lifelike Mechanical Frostboar"] = {
162135,
162210,
},
["Despawn Self and Summons"] = {
162159,
},
["Phase 2 - Leap"] = {
162161,
},
["Higher Ground"] = {
162162,
},
["Trigger Borka to Charge"] = {
162164,
},
["Rocket Blossom"] = {
162167,
162385,
162386,
},
["Grappling Hook and rope aura"] = {
162168,
},
["Grappling Hook and rope"] = {
162169,
162173,
162330,
},
["Better Position"] = {
162171,
162571,
},
["Root Between Position Changes"] = {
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
["Expel Magic: Shadow"] = {
162184,
163580,
},
["Expel Magic: Fire"] = {
162185,
163582,
172685,
},
["Expel Magic: Arcane"] = {
162186,
162397,
162398,
},
["Frightning Shout"] = {
162190,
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
169140,
},
["Wormhole Centrifuge"] = {
162216,
},
["Swapblaster"] = {
162217,
},
["Bounding Swipe"] = {
162227,
},
["Searing Armor"] = {
162231,
177704,
177705,
306015,
334456,
},
["Summon Toad Guardian"] = {
162241,
},
["Demon's Bite"] = {
162243,
190226,
344859,
472554,
},
["Seared Armor"] = {
162249,
},
["Scroll"] = {
162250,
174779,
275480,
275628,
},
["HIghmaul Artifact"] = {
162253,
162255,
162266,
},
["Scene: Morketh Runs Off"] = {
162260,
},
["Dismiss Muddy Frogs"] = {
162262,
},
["Quest - Mage Portal Explosion Part 1"] = {
162267,
},
["Destroying the Portal"] = {
162268,
164131,
},
["Scene: Morketh Scale Wall"] = {
162269,
},
["Earth Breaker"] = {
162271,
162304,
162467,
162472,
162972,
163933,
170573,
},
["Challenge of the Masters: Blade Pulled Horde Kill Credit"] = {
162272,
},
["Showing \"Mercy\""] = {
162273,
170792,
},
["The Living Mountain"] = {
162287,
},
["Accretion"] = {
162288,
162893,
356305,
364569,
407876,
411932,
},
["Empowered Armament"] = {
162293,
162336,
162337,
},
["Cut To The Bone"] = {
162295,
},
["Living Stone"] = {
162302,
162303,
162305,
162307,
},
["Snowstorm"] = {
162309,
198483,
211712,
341821,
373198,
381522,
381706,
},
["Transmorphed"] = {
162313,
290218,
290597,
290598,
290883,
290884,
290886,
290906,
290907,
290908,
290909,
290910,
290911,
290916,
290917,
290918,
290919,
290920,
290921,
290922,
290923,
290924,
290925,
290926,
290927,
290928,
290929,
290930,
290931,
290932,
290933,
290934,
290935,
290936,
290937,
290938,
290939,
290940,
290941,
290942,
290943,
290944,
290945,
290946,
290947,
290948,
290949,
290950,
290951,
290952,
290953,
290954,
290956,
290957,
290958,
290959,
290960,
290961,
290962,
290963,
290964,
290965,
290966,
290967,
290968,
290969,
290970,
290974,
290975,
290976,
290977,
290978,
290979,
290980,
290981,
290982,
290983,
290984,
290985,
290986,
290987,
290988,
290989,
290990,
290991,
290992,
290993,
290994,
290995,
290996,
290997,
290998,
290999,
291000,
291001,
291002,
291003,
291004,
291005,
291006,
291007,
291008,
291009,
291010,
291011,
291012,
291013,
291014,
291015,
291016,
291017,
291018,
291019,
291020,
291021,
291022,
291023,
291024,
291025,
291026,
291027,
291028,
291029,
291030,
291031,
291032,
291033,
291034,
291035,
291036,
291037,
291038,
291039,
291040,
291041,
291042,
291043,
291044,
291045,
291046,
291047,
291048,
291049,
291050,
291051,
291052,
291053,
291054,
291055,
291056,
291057,
291631,
291632,
291633,
291634,
291635,
291636,
291637,
291638,
291639,
291640,
291642,
291643,
291644,
291645,
291646,
291647,
291648,
291649,
291650,
291651,
291652,
291653,
291654,
291655,
291656,
291657,
291658,
291659,
291661,
291662,
291663,
291664,
291665,
291666,
291667,
291668,
291669,
291670,
291671,
291672,
291673,
291674,
291675,
291676,
291677,
291678,
291679,
291680,
291681,
291682,
291683,
291684,
291685,
291686,
291687,
291688,
291689,
291690,
291691,
291692,
291693,
291694,
291695,
291696,
291697,
291698,
291699,
291700,
291701,
291702,
291703,
291704,
291705,
291706,
291707,
291708,
291709,
291710,
291711,
291712,
291713,
291714,
291715,
291716,
291717,
291718,
291719,
291720,
291721,
291722,
291723,
291724,
291725,
291726,
291727,
291728,
291729,
291730,
291731,
291732,
291733,
291734,
291735,
291736,
291737,
291738,
291739,
291740,
291741,
291742,
291743,
291744,
291745,
291746,
291747,
291748,
291749,
291750,
291751,
291752,
291753,
291754,
291755,
291756,
291757,
291758,
291759,
291760,
291762,
291763,
291764,
291765,
291766,
291767,
291772,
291773,
291774,
291775,
291776,
291777,
291778,
1237987,
1237988,
},
["Safe Passage"] = {
162315,
},
["Destroy Astral Crystal"] = {
162316,
},
["Quest Complete - Tracking Quest - Stealthed Rangari"] = {
162317,
},
["Empowering Roar"] = {
162321,
312428,
},
["Permanent Feign Death (Untrackable, Uninteractible, Immune)"] = {
162323,
},
["Jovite Bomb"] = {
162332,
177455,
},
["Smoke Grenade"] = {
162334,
},
["Freeze Lungs"] = {
162339,
},
["Magma Erruption"] = {
162340,
},
["Crystalline Barrage"] = {
162346,
162347,
162370,
162371,
452205,
452210,
452934,
454011,
},
["Mark Catapults"] = {
162352,
162354,
162376,
162430,
162515,
162550,
},
["Convert to Garrison Resources"] = {
162367,
170888,
175836,
176549,
189386,
},
["Garrison - Cosmetic - Added Currency"] = {
162368,
},
["Missile Pods"] = {
162372,
},
["Return to Ground"] = {
162373,
162374,
203379,
},
["Flagquest"] = {
162389,
},
["Consume Astrapi Cluster"] = {
162401,
},
["Shiny Pearl"] = {
162402,
},
["Transmorphic Tincture"] = {
162403,
},
["X21-01A Missile Barrage"] = {
162407,
162422,
162423,
},
["Relieved"] = {
162410,
},
["Searing Splash"] = {
162421,
},
["TEST SPELL"] = {
162425,
316945,
392261,
},
["Shiny Bauble Buff TEST"] = {
162426,
},
["In the Twisting Nether"] = {
162427,
170305,
172082,
172330,
230298,
},
["Mod Scale -50%"] = {
162428,
},
["Summon Lava Slime"] = {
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
["Summon Astrapi Cluster"] = {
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
["Unstable Drift"] = {
162465,
162466,
},
["Summon Vulaa"] = {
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
["Tectonic Upheaval"] = {
162475,
162510,
178568,
},
["Steel Trap"] = {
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
["Bind Citybreaker Schematics"] = {
162483,
162484,
162485,
162486,
},
["Acquiring Targets"] = {
162489,
162491,
162507,
},
["VX18-B Target Eliminator"] = {
162494,
162500,
162509,
162513,
},
["Samedi Fetish"] = {
162495,
},
["On the Hunt"] = {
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
["Pick up Grubworm"] = {
162517,
},
["Earthen Pillar"] = {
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
["Hatch Ikky's Egg"] = {
162521,
},
["Iron Bulwark"] = {
162523,
162547,
},
["Garrison: Fishing Shack"] = {
162524,
},
["Learn Garrison Specialization: Fish Shipment"] = {
162527,
},
["Refreshing Jade Wind"] = {
162530,
196725,
457397,
},
["Exotic Munitions"] = {
162534,
},
["Warm Up Battle for Shattrath Scenario"] = {
162535,
162733,
},
["Incendiary Ammo"] = {
162536,
162541,
173832,
},
["Poisoned Ammo"] = {
162537,
162543,
170661,
173831,
},
["Frozen Ammo"] = {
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
["Transform Troll"] = {
162551,
},
["Endless Night"] = {
162552,
},
["Transform Agrea"] = {
162553,
},
["Geode Power"] = {
162560,
},
["Behind the Veil"] = {
162563,
},
["Major Elixir of Shadows"] = {
162565,
},
["Trillium Geode Death Tracker"] = {
162566,
281709,
},
["Summon Kirin Tor Magi"] = {
162567,
162643,
162646,
},
["Scroll of Mass Teleportation"] = {
162568,
164202,
164203,
},
["Breaker's Strength"] = {
162569,
},
["Missile Smoke"] = {
162572,
},
["Deliver Schematics"] = {
162573,
},
["Flame Gout"] = {
162574,
162576,
162577,
162578,
176758,
216374,
216375,
216376,
},
["Assist Dwarves"] = {
162575,
},
["Garrison Activate Building Test"] = {
162582,
},
["Astral Annihilation"] = {
162586,
162597,
162599,
},
["AICast Targetting Template"] = {
162587,
170119,
},
["Salve of Toxic Fumes"] = {
162589,
162600,
162644,
},
["Consume Spore"] = {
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
["Amputating"] = {
162618,
},
["Lunar Purity"] = {
162620,
162652,
282773,
282774,
282786,
},
["Depress Plunger"] = {
162626,
},
["Vertex Shade Black (Allow While Dead)"] = {
162629,
},
["Consume Prey"] = {
162636,
},
["Summon Gar'rok"] = {
162645,
},
["Shields Up!: Telaari Crystal Glow"] = {
162648,
},
["Summon Agrea"] = {
162650,
},
["Summon Agrea Aura"] = {
162654,
},
["Ashran Currency Reset"] = {
162656,
},
["Shard of the Mountain"] = {
162658,
},
["Liquefaction"] = {
162661,
164459,
},
["Debug - Garrison - Push Need - Skaggit Becomes a Townie"] = {
162669,
},
["Mote of the Mountain"] = {
162674,
176974,
},
["Leaky Gunpowder Barrel"] = {
162676,
},
["No'losh Spawn Cosmetics"] = {
162677,
},
["Wild Arcana"] = {
162679,
162686,
162687,
162688,
},
["Vision"] = {
162680,
187396,
229485,
229594,
229609,
},
["Cancel Vision"] = {
162681,
162755,
162756,
},
["Blackrock: Dam Staff Scene"] = {
162685,
},
["Stamper Collision"] = {
162691,
162731,
},
["Faultline"] = {
162694,
374335,
374790,
374792,
},
["Bloodclaw Rope"] = {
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
["Carrying Crate"] = {
162706,
167539,
171187,
171198,
171205,
172990,
173166,
188220,
189451,
261780,
279671,
280147,
313797,
372485,
373664,
377278,
377279,
382644,
390430,
390904,
399082,
407964,
457128,
457394,
1229166,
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
["Sleet Cosmetic"] = {
162715,
},
["Summon Raindash"] = {
162716,
},
["Harpooned Dread Raven"] = {
162717,
},
["Cosmetic Cave Fog"] = {
162719,
},
["Releasing Olin"] = {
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
["Saberon Slay Dread Raven"] = {
162732,
},
["Call of the Witch Lord"] = {
162735,
162736,
162737,
},
["Finalizing"] = {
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
["Flame Cannons"] = {
162745,
162774,
},
["Not Without My Honor: Alliance - Open Fake Chest Kill Credit"] = {
162766,
},
["Hamstring Backflip"] = {
162769,
},
["Arakkoa Holding Scroll"] = {
162770,
},
["Play Client-Side Scene: Head Toward Shattrath"] = {
162771,
},
["Colossal Roar"] = {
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
["Training Battle-Stone of Testing"] = {
162784,
},
["Summon Belmara"] = {
162791,
},
["test!!!"] = {
162795,
281461,
},
["Alchemist's Cauldron Test"] = {
162796,
},
["Summon Dialog Bunny"] = {
162799,
169872,
178332,
},
["Nightmare Foe"] = {
162801,
},
["Nightmare Aggro Visual"] = {
162804,
},
["Iron Deck"] = {
162887,
},
["Nightmare Orb Spawn Flavor"] = {
162888,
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
["Gift of Earth"] = {
162894,
162895,
},
["Emergency Chute"] = {
162898,
},
["Scene: The Only Way to Travel"] = {
162900,
163628,
},
["Battle Morale"] = {
162902,
},
["Enchanted Dust"] = {
162906,
162948,
},
["Cosmetic - Sleep Zzz Breakable, Low"] = {
162907,
},
["Vile Blood"] = {
162908,
167129,
202314,
202315,
},
["Visions of the Future"] = {
162913,
},
["Winged Hourglass"] = {
162914,
},
["Spirit of the Warlords"] = {
162915,
},
["Skull of War"] = {
162916,
},
["Strength of Steel"] = {
162917,
},
["Knight's Badge"] = {
162918,
},
["Nightmare Fire"] = {
162919,
193395,
193400,
221067,
},
["Sandman's Pouch"] = {
162920,
},
["Ka-caw"] = {
162922,
162924,
162970,
},
["Nightmare Confuse"] = {
162923,
},
["Holding Desk"] = {
162935,
},
["Scene: Miall Runs Off"] = {
162937,
},
["NLC Encounter Grid Test"] = {
162938,
},
["Summon Alliance Soldier"] = {
162943,
},
["Summon Miall"] = {
162944,
162945,
163646,
163655,
},
["Plume Typhoon"] = {
162946,
162947,
331063,
331064,
},
["Lacerating Spines"] = {
162949,
162951,
165115,
169585,
},
["Queue for Guardians of Mogu'shan"] = {
162952,
},
["Queue for Vault of Mysteries"] = {
162953,
},
["Queue for Dread Approach"] = {
162954,
},
["Queue for Nightmare of Shek'zeer"] = {
162955,
},
["Queue for Terrace of Endless Spring"] = {
162956,
},
["Queue for Last Stand of the Zandalari"] = {
162957,
},
["Queue for Forgotten Depths"] = {
162958,
},
["Queue for Halls of Flesh-Shaping"] = {
162959,
},
["Queue for Pinnacle of Storms"] = {
162960,
},
["Queue for Vale of Eternal Sorrows"] = {
162961,
},
["Queue for Gates of Retribution"] = {
162962,
},
["Queue for Underhold"] = {
162963,
},
["Queue for Downfall"] = {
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
["Earthen Flechettes"] = {
162968,
},
["Slumber Spore"] = {
162969,
},
["Fiery Siegebreaker"] = {
162971,
},
["Fiery"] = {
162973,
},
["Spinning Strike"] = {
162974,
},
["Nightmarish Hitching Post"] = {
162979,
163022,
},
["Hiss"] = {
162981,
275745,
},
["Area Trigger - Botani Bloom"] = {
162983,
},
["Beast Battle-Training Stone"] = {
162984,
},
["Dummy- Bloom Trap"] = {
162987,
},
["Blackrock: Backup Building Explosion"] = {
162988,
},
["Reinforced Siegebreaker"] = {
162989,
},
["Sleepy Splash"] = {
162991,
},
["Crystalize"] = {
162992,
339690,
342531,
},
["Summon Iktis"] = {
162993,
},
["Nightmarish Reins"] = {
162997,
},
["Supercharged Siegebreaker"] = {
163002,
},
["Explosive Siegebreaker"] = {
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
["Warforged Nightmare"] = {
163016,
163024,
},
["Earth Attunement"] = {
163018,
},
["Wind Attunement"] = {
163019,
},
["Fire Attunement"] = {
163020,
411650,
},
["Water Attunement"] = {
163021,
},
["Shattered Hand: Bridge Explosion"] = {
163023,
},
["Grinning Reaver"] = {
163025,
},
["Escaping Life Essence"] = {
163026,
163027,
},
["Felbreaker Channeling"] = {
163028,
},
["Escaping Life Essence Area Trigger"] = {
163029,
},
["Queue for Siege of Wyrmrest"] = {
163031,
},
["Queue for Fall of Deathwing"] = {
163032,
},
["Summon Snowfury (Spawned)"] = {
163033,
},
["Shattered Hand: Felbreaker FX"] = {
163034,
},
["Scuttling Strike"] = {
163035,
},
["Jump Down"] = {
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
["Bubble Effect (Until Canceled)"] = {
163038,
},
["Flame Vent Cosmetics"] = {
163039,
163045,
},
["Pale Vitriol"] = {
163042,
163046,
},
["Follower: Magister Krelas"] = {
163043,
},
["Follower: Magister Serena"] = {
163044,
},
["Paleobomb"] = {
163047,
163051,
},
["Flagellate"] = {
163048,
},
["Summon Son of Sethe"] = {
163049,
},
["Enchanted Armaments Spawn"] = {
163050,
},
["Garrison - Attack - Complete Kill Credit"] = {
163052,
},
["Adrenalized Roar"] = {
163054,
169775,
},
["Purple Bonfire"] = {
163055,
163056,
},
["Throw Water Bucket"] = {
163060,
217784,
},
["Bringing Down the Canyon (Fire)"] = {
163066,
},
["Garrison - Goblin Explosive Charge - Detonate Precast Advert"] = {
163067,
},
["Petrified Cultist"] = {
163068,
163072,
170444,
},
["Bringing Down the Canyon (Air)"] = {
163069,
},
["Finely Detailed Statue"] = {
163070,
},
["Bringing Down the Canyon (Earth)"] = {
163071,
},
["Demon Soul"] = {
163073,
208195,
347765,
1238675,
1238676,
},
["Debilitating Infection"] = {
163074,
278190,
},
["Veterancy"] = {
163076,
},
["Rock Lob"] = {
163077,
191509,
191530,
},
["Imbue Weapon"] = {
163089,
163093,
327332,
327403,
327404,
},
["Permanent Feign Death ( Untrackable) (no Stun)"] = {
163090,
167084,
},
["Permanent Stun (No Visual)"] = {
163091,
},
["Cosmetic - Amber Gas State"] = {
163094,
},
["Imbued"] = {
163095,
214336,
},
["Enchanted Armament - Periodic"] = {
163096,
},
["Summon Armament"] = {
163097,
174215,
},
["Borrow Weapons"] = {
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
["Fiona's Cure"] = {
163107,
},
["Sulfurious"] = {
163108,
},
["Force Cast - Wake up the Gnome"] = {
163114,
},
["Trigger Multi Spells - Paralyzed Herbalist"] = {
163115,
},
["Earthshard Nova"] = {
163116,
},
["Veil of Shadows"] = {
163120,
163133,
163135,
163137,
},
["Held to Task"] = {
163121,
163125,
},
["Bone Guitar"] = {
163123,
},
["Tiger Trigger"] = {
163128,
163129,
},
["Inflamed"] = {
163130,
},
["Borrow Weapon"] = {
163131,
},
["Summon - Paralyzed Herbalist"] = {
163132,
},
["Summon Iron Horde Battlebeast Vehicle"] = {
163139,
163158,
},
["Summon Mind Fungus"] = {
163141,
},
["Summon Fungal Flesh-Eater"] = {
163142,
},
["Rune of Darkness"] = {
163145,
},
["Spore Haze"] = {
163147,
},
["High Ravenspeaker"] = {
163148,
},
["Retrieve a Paw"] = {
163150,
},
["Enchant Armament"] = {
163152,
163153,
},
["Tiger Target Selector"] = {
163154,
163156,
},
["Despawn Active Weapons"] = {
163159,
},
["Blackened Dragonscale"] = {
163164,
163216,
},
["Soul Grind"] = {
163165,
163238,
163239,
},
["Enchant Weapon"] = {
163167,
},
["Deepsea Scale"] = {
163168,
163218,
},
["Prismatic Scale"] = {
163171,
163220,
},
["Ominous Portents: Generic Quest Zone-Specific 23 Invisibility"] = {
163172,
},
["Black Ox Statue"] = {
163177,
},
["Icy Dragonscale"] = {
163179,
163222,
},
["Dowse"] = {
163183,
183018,
260498,
265357,
},
["Death Detection"] = {
163184,
},
["Set Loot"] = {
163185,
},
["Nerubian Chitin"] = {
163186,
163223,
214492,
214493,
214494,
},
["Pause (1 second)"] = {
163187,
},
["Jormungar Scale"] = {
163188,
163224,
},
["Thick Clefthoof Leather"] = {
163190,
163225,
},
["Crystal-Infused Leather"] = {
163191,
},
["Fel Scales"] = {
163193,
163228,
},
["Final Flame"] = {
163194,
1258738,
1258739,
1260083,
1260092,
1260520,
1264704,
1264705,
},
["Fel Hide"] = {
163195,
163229,
},
["Da Hamma of Bult"] = {
163197,
},
["Nether Dragonscales"] = {
163202,
163230,
},
["Cobra Scales"] = {
163203,
163231,
},
["Wind Scales"] = {
163204,
163232,
},
["Taking Notes"] = {
163207,
164999,
256935,
298877,
314224,
315292,
343476,
473322,
473325,
474260,
474672,
},
["Throw (Garrison Ambient), Axe Sticks"] = {
163213,
},
["Garrison Ambient, Axe Sticks, bullseye"] = {
163217,
},
["Reflecting Prism"] = {
163219,
163260,
170731,
},
["Garrison Ambient, Axe Sticks, Choose loc"] = {
163221,
},
["Crystal Infused Leather"] = {
163226,
},
["Valor Points +100"] = {
163227,
},
["Colossal Stomp"] = {
163233,
342898,
},
["Summon Soulgrinder"] = {
163234,
},
["Grind Souls"] = {
163235,
},
["On Arrival Despawn"] = {
163237,
},
["Okk Smash"] = {
163243,
163244,
},
["Blackrock: Arming Prisoners (H)"] = {
163246,
},
["Skull Taking"] = {
163251,
},
["Out of the Cave"] = {
163255,
},
["Coldtusk Knockback Aura"] = {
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
["Blackrock: Khadgar to Dam"] = {
163263,
},
["Garrison Ambient, Axe Sticks, Near Bull, 2 oclock"] = {
163265,
},
["Void Wraith Aura"] = {
163266,
},
["Prismatic Reflection"] = {
163267,
},
["Ravenspeaker Camp"] = {
163268,
},
["Chi Sphere"] = {
163271,
163272,
179124,
179126,
327561,
},
["Ogre Traps"] = {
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
["Shredded Tendons"] = {
163276,
163498,
},
["Ogre Trap"] = {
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
["Arcane Twisted"] = {
163289,
163297,
},
["Darkmoon Card of Draenor"] = {
163294,
},
["Attach Spell Template"] = {
163298,
},
["Carry Weapons"] = {
163300,
216352,
259749,
1258238,
},
["Roar of the Crowd"] = {
163302,
213697,
213698,
214996,
214998,
336651,
},
["Raving Assault"] = {
163312,
163318,
163323,
},
["Blackrock: Dam Explosion"] = {
163319,
},
["Ashes"] = {
163324,
186985,
187113,
187115,
},
["Work Anvil"] = {
163328,
},
["Frostfire - Garrison - Horde - Bind"] = {
163331,
},
["Pyre Breath"] = {
163332,
163333,
170457,
170458,
},
["Gutshot"] = {
163334,
167115,
},
["Garrison - Summon Lightning Strike"] = {
163335,
},
["Dark Portal: Soul Train"] = {
163341,
},
["Deaggro > 100yds"] = {
163343,
163344,
},
["Creeping Moss 1"] = {
163347,
},
["Vorka Spawn"] = {
163348,
},
["Lighting Pyre"] = {
163349,
},
["Rangari Station Intro"] = {
163350,
163351,
163354,
163355,
},
["Deconstruction Vision"] = {
163352,
163353,
165526,
165537,
176619,
176620,
176731,
176736,
},
["Arcane Fragment"] = {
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
["Bombsquad"] = {
163362,
},
["Grind Soul"] = {
163363,
163364,
},
["Crowd Favorite"] = {
163366,
163368,
163369,
163370,
},
["Ga'nar Full Shovel Visual"] = {
163367,
},
["Harvest Spores"] = {
163371,
},
["Arcane Volatility"] = {
163372,
163374,
163378,
166199,
166200,
166201,
166202,
},
["Backslap"] = {
163375,
},
["Malfunctioning Jumper Cables 9000-XL"] = {
163376,
},
["Big Boom"] = {
163379,
1262513,
1262515,
},
["Opening the Door"] = {
163381,
},
["Iktis transition out to hub"] = {
163383,
},
["Leaping Ambush"] = {
163384,
171917,
},
["Garrison - Nagletest - Create Unit"] = {
163385,
},
["Summon Thaelin"] = {
163387,
163436,
172899,
279688,
279689,
},
["A Taste of Iron: Summon Aura"] = {
163388,
},
["Crowd Minion Killed"] = {
163392,
},
["Endurance Runner"] = {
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
["Belch Ice"] = {
163404,
163407,
},
["Sweeping"] = {
163405,
259906,
259907,
267220,
273630,
315468,
447506,
455216,
455371,
1219118,
1248750,
1261981,
},
["Heckle"] = {
163408,
471274,
471276,
1245372,
},
["Frozen Ground"] = {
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
["Gorgrond Vine Burrow"] = {
163412,
},
["Hack and Slash"] = {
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
["Meet Us at Starfall Outpost: Quest Abandon"] = {
163419,
},
["Lithic Event"] = {
163425,
173420,
},
["Riddled With Arrows"] = {
163426,
},
["Anims: Hover -> Stand"] = {
164126,
},
["Garrison Ambient, Axe Sticks, For Players, Check Target"] = {
163427,
},
["Summon Grulkor"] = {
163428,
163873,
171565,
173158,
},
["Draenei Mining Operation"] = {
163429,
},
["Garrison Ambient, Axe Sticks, dmg, For Players"] = {
163430,
},
["Ancestral Wind"] = {
163437,
},
["Ancestral Wind Aura"] = {
163438,
},
["Prismatic Focusing Lens"] = {
163441,
170732,
},
["Summon Rangari D'kaan"] = {
163442,
},
["Summon Rangari Kaalya"] = {
163443,
},
["Krikka Spawn"] = {
163444,
},
["Ga'nar Escapes Scene"] = {
163452,
},
["Harvest Volatile Blackrock"] = {
163453,
},
["Carrying Volatile Blackrock"] = {
163454,
},
["Throw Volatile Ore"] = {
163455,
},
["Periodically Check Demon Creator for Stealth"] = {
163460,
},
["Ancestral Wind Give"] = {
163462,
},
["Trigger Miall"] = {
163467,
},
["Miall Stand"] = {
163470,
},
["Dominating Power"] = {
163472,
173151,
},
["Cho'gall Teleport"] = {
163474,
},
["Miall Spawn"] = {
163475,
},
["Kill Credit: Miall"] = {
163476,
},
["Show Pale Spawn Points"] = {
163478,
163479,
166122,
},
["Depot Leash Aura"] = {
163480,
1216829,
},
["Credit - Dead Fungal Heart"] = {
163481,
},
["Standing Anim"] = {
163482,
},
["Draenei Mining Operation Impact"] = {
163484,
},
["Alchemist's Cauldron - Orchid"] = {
163486,
167619,
},
["Alchemist's Cauldron - Lotus"] = {
163487,
167618,
},
["Alchemist's Cauldron - Frostweed"] = {
163488,
},
["Alchemist's Cauldron - Fireweed"] = {
163489,
167623,
},
["Alchemist's Cauldron - Flytrap"] = {
163490,
167617,
},
["Alchemist's Cauldron - Starflower"] = {
163491,
167621,
},
["Alchemist's Cauldron - Arrowbloom"] = {
163493,
167620,
},
["Iron Explosives"] = {
163494,
},
["Explosive Bomb"] = {
163500,
189277,
},
["Throw Explosive Bomb"] = {
163501,
189278,
},
["Rune of Anguish"] = {
163502,
163503,
},
["Firestorm - v2 Aura"] = {
163504,
},
["Open: Anguish"] = {
163513,
},
["Open: Shadows"] = {
163514,
},
["Open: Darkness"] = {
163515,
},
["Forfeit Power"] = {
163517,
},
["Scene: Miall Scale Wall"] = {
163519,
},
["Cancel"] = {
163520,
202695,
215606,
232606,
345030,
357598,
369041,
369042,
388506,
397202,
406811,
416135,
427372,
439750,
441911,
464987,
464988,
473419,
1215862,
1221471,
1232735,
1232932,
1234298,
1244992,
1290468,
1299623,
},
["Stinky Gloom Bomb"] = {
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
["Interact Spell (Cure)"] = {
163531,
},
["Blackrock-Plated Gauntlets"] = {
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
["Arcane Aura"] = {
163546,
298615,
1250712,
1264016,
},
["Ritual Circle Credit A"] = {
163551,
},
["Summon Grulkor to Finale"] = {
163552,
},
["Draenei Carrying a Plank"] = {
163553,
},
["Set Player To Check for Combat"] = {
163555,
},
["Execute Off-Hand"] = {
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
["Complete the Achievement"] = {
163569,
},
["Astral Immunity"] = {
163572,
},
["Follower: Morketh Bladehowl"] = {
163574,
},
["Slayer of the Slaver"] = {
163577,
},
["Summon Monsters"] = {
163578,
163595,
163596,
},
["Start Genesaur Fight"] = {
163579,
},
["Alternate Power Bar"] = {
163584,
163585,
403875,
},
["Force Player to Summon Monsters"] = {
163588,
},
["Savage Blow"] = {
163589,
},
["Scene: Sethekk Ritual Circle A"] = {
163591,
},
["The Pride of Lok-rath: Summon Uruk Foecleaver"] = {
163593,
},
["Hatchet Toss"] = {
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
["Resting Ancient"] = {
163605,
},
["Stomp Ritual Circle"] = {
163609,
},
["Flayed"] = {
163614,
},
["Bloody Whirl"] = {
163616,
},
["Iron Bastion Scene"] = {
163618,
},
["Summon Magi"] = {
163619,
163620,
163621,
163622,
163650,
163651,
163653,
163654,
},
["Alliance Teleport"] = {
163627,
226284,
},
["Follower: Miall"] = {
163629,
},
["Ping Firestorm Stalker"] = {
163631,
},
["Firestorm V2 - Targeting"] = {
163632,
},
["Magma Monsoon"] = {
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
["Draenei Crystalsmithing"] = {
163643,
},
["Sit and Work"] = {
163645,
},
["Summon Cro-man"] = {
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
["Cho'gall Night"] = {
163661,
},
["Flaming Slash"] = {
163662,
163664,
163665,
163668,
163669,
163670,
407544,
407547,
},
["Pulsing Heat"] = {
163666,
429740,
429742,
},
["Flamethrower \"Regen\""] = {
163667,
261728,
},
["Cancel Ore Carry"] = {
163673,
},
["Cosmetic Grow"] = {
163679,
},
["Cosmetic - Orange Acid Spew"] = {
163680,
},
["Sawing Wood"] = {
163681,
283079,
},
["Shovelin'"] = {
163682,
},
["Swiftstep"] = {
163683,
},
["Come With Me If You Want to Live"] = {
163684,
},
["Prism"] = {
163686,
235460,
235461,
235462,
235473,
235474,
235475,
},
["Spellbound Flame"] = {
163687,
163692,
163694,
},
["Silence the War Machines: War Machine Fire"] = {
163688,
},
["Sanguine Sphere"] = {
163689,
166591,
},
["Vignette XP reward"] = {
163693,
},
["Debug - Garrison - Push Need - Ground Target"] = {
163695,
},
["Resonant Shards"] = {
163696,
163699,
},
["Tanaan Prisoner: Chain to Neck"] = {
163701,
},
["Abrupt Restoration"] = {
163705,
},
["Shimmer Dust"] = {
163706,
163707,
},
["Spellbound Bonfire"] = {
163708,
},
["Carry Hay"] = {
163709,
218099,
},
["Shimmer Shot"] = {
163710,
},
["Garrison - Attack - Goren Eating Building, Target Impact"] = {
163717,
},
["Summon - Ragari (Exploring The Bloom)"] = {
163718,
},
["Play Harp"] = {
163720,
311139,
346012,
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
["Summon Goren Ambusher"] = {
163729,
163730,
164893,
},
["Lumber Mill/ Sparring Arena Choice"] = {
163731,
164025,
},
["Ping Crystal - Deactivate [INTERNAL ONLY]"] = {
163732,
},
["Sparring Arena Outpost"] = {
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
["Lumber Mill Outpost"] = {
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
["Learn Garrison Specialization: Fishing for Bait"] = {
163738,
},
["Learn Garrison Specialization: Cavedweller"] = {
163739,
},
["Tainted Blood"] = {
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
["Earth Vortex"] = {
163743,
},
["Ash Clap"] = {
163745,
},
["Outcast Fire Missile State"] = {
163746,
},
["Malfunctioning Crystal Aura [INTERNAL ONLY]"] = {
163748,
},
["Destroy That Dummy"] = {
163749,
},
["Iron Bellow"] = {
163753,
163754,
},
["Widow Mother"] = {
163758,
},
["Cold Bite"] = {
163759,
163760,
},
["Summon Scout Valdez"] = {
163761,
},
["Rimefrost Guardian"] = {
163764,
163766,
},
["Ogre Tooth Necklace"] = {
163767,
},
["Toss Fish"] = {
163769,
260533,
},
["Blackrock: Cave to Ridge"] = {
163770,
},
["Shadowmoon: Ner'zhul Reveal"] = {
163772,
},
["Bloody Maul"] = {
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
["Exploding Mushrooms"] = {
163784,
},
["Injured Crewman Healing Tracker Dummy"] = {
163787,
},
["Injured Crewman Healing Tracker"] = {
163788,
},
["Goren Climb a Wall"] = {
163789,
},
["Bandaging"] = {
163792,
192960,
249236,
255316,
258650,
258651,
267467,
269034,
274450,
280642,
283345,
284984,
285202,
292072,
297415,
303713,
305584,
308000,
312580,
318032,
343928,
344309,
354656,
361386,
373544,
385014,
387050,
387632,
389988,
390292,
390798,
401534,
411120,
429896,
429975,
436889,
440056,
441147,
472753,
1220960,
1224464,
1225978,
1228234,
1233967,
1237363,
1241221,
1265337,
1277859,
1288446,
},
["Exploding Fungus"] = {
163793,
163794,
},
["Silence the War Machines: Summon Iron Horde War Machine - Alliance"] = {
163795,
},
["Special Avoidance"] = {
163797,
},
["Dark Portal: Looming Army"] = {
163799,
},
["Soul Dispersion"] = {
163800,
163801,
169694,
188495,
188500,
},
["The Dark Star Cometh"] = {
163805,
},
["Dark Portal: Khadgar Sets Off Bombs"] = {
163806,
},
["Dark Portal: Gul'dan Reveal"] = {
163807,
},
["Divert Power"] = {
163812,
163814,
},
["Destroying Totem"] = {
163819,
192481,
192952,
200413,
262225,
},
["I am a Draenei Wheelbarrow"] = {
163821,
},
["Summon Enchanted Armament"] = {
163822,
174217,
},
["Centipede Rock Burrow"] = {
163824,
},
["Holy Presence"] = {
163825,
163826,
},
["Jump to Jump Point"] = {
163828,
},
["Teleport to Jump Point"] = {
163829,
},
["Summon Intro Dread Raven"] = {
163831,
243303,
},
["Champion's Honor"] = {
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
["Gorged"] = {
163871,
329032,
450047,
450048,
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
["Tentacle Death"] = {
163877,
},
["C5"] = {
163879,
},
["Beatface's Bloodthirst"] = {
163880,
163883,
164015,
164017,
164018,
164019,
},
["Summon Gladiator"] = {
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
["Collapsing Roof"] = {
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
["We Need An Outpost - Abandon"] = {
163901,
163904,
163905,
},
["Crushing Rocks"] = {
163902,
163903,
},
["Cosmetic - Orange Gas State (12.00)"] = {
163907,
},
["Holding Spear [INTERNAL ONLY]"] = {
163908,
},
["Glimmer Beam"] = {
163909,
163910,
163911,
168484,
168486,
},
["Elusion"] = {
163912,
},
["Glimmer Beam Visual"] = {
163914,
},
["Capture Baby Goren"] = {
163917,
},
["AE Ping"] = {
163919,
},
["Intro Narrator"] = {
163922,
198289,
},
["Plant Mana Bomb"] = {
163928,
245010,
},
["Don't Target Me!"] = {
163932,
},
["Knockback Inclusion Aura"] = {
163934,
},
["Wish Me Luck"] = {
163935,
},
["Knockback Targetting"] = {
163937,
},
["Crushing Rock Knockback"] = {
163938,
},
["Burning Ground"] = {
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
["Defungination: Burning Fungus"] = {
163944,
},
["Carrier Has Arrived: NPCs Laughing - QZ-S 1 Aura Vision Rq'd"] = {
163945,
},
["Cosmetic - Orange Gas State - Base (8.00)"] = {
163946,
},
["QR58 Flame Blaster"] = {
163949,
},
["Carrying Outcast Basket"] = {
163951,
},
["Cauterizer Flames"] = {
163955,
163959,
163960,
},
["Crushing Rock Teleport"] = {
163956,
},
["Spore Bolt"] = {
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
["Fire Pillar Steam Timer"] = {
163967,
},
["Iron Star Mk. III"] = {
163969,
163971,
163972,
163979,
},
["Fire Pillar Steam Cosmetic"] = {
163970,
},
["Vile Impact"] = {
163975,
163977,
163978,
},
["Vile Ball"] = {
163981,
163982,
163983,
163985,
163986,
},
["Arcane Wrath: Displacement"] = {
163988,
},
["Arcane Wrath: Fortification"] = {
163989,
},
["Arcane Wrath: Replication"] = {
163990,
},
["Concentrated Bile"] = {
163991,
163993,
163994,
163995,
1303484,
},
["Bursting Bile"] = {
163996,
163998,
163999,
164000,
},
["Branded: Displacement"] = {
164004,
},
["Branded: Fortification"] = {
164005,
},
["Branded: Replication"] = {
164006,
},
["In Range: Displacement"] = {
164007,
},
["In Range: Replication"] = {
164008,
},
["Transcend"] = {
164009,
},
["Summon Goren Ambusher Prevention"] = {
164011,
},
["Summon Gronn/Rexxar"] = {
164016,
164056,
164085,
},
["Warsong Banner"] = {
164024,
},
["Blackrock: Khadgar Water Portal"] = {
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
["Chapman's Nightmare"] = {
164048,
},
["Summon Mount"] = {
164049,
},
["Summon Mechashredder 5000"] = {
164050,
},
["Kill Credit - Kickboxer Vaandaam"] = {
164055,
},
["Red Spore Haze"] = {
164057,
},
["Rumble 2"] = {
164060,
},
["Activate Iron Star"] = {
164062,
168500,
},
["In Range: Fortification"] = {
164069,
},
["Kill Credit - Y'kish"] = {
164070,
},
["Electric Slam"] = {
164072,
164073,
},
["Destructive Resonance: Displacement"] = {
164075,
164086,
},
["Destructive Resonance: Fortification"] = {
164076,
164088,
},
["Destructive Resonance: Replication"] = {
164077,
164096,
},
["Hydraulic Kick"] = {
164078,
},
["Kill Credit - Bruto"] = {
164079,
},
["Garrison - Attack - Goren Spawn in"] = {
164082,
},
["Carrying Crucible"] = {
164083,
},
["Fill Oil Meter"] = {
164089,
},
["Test - Get Adverts"] = {
164097,
},
["Cancel Summons"] = {
164098,
352272,
363900,
365363,
365364,
365589,
387696,
1215860,
1225124,
1226346,
1269362,
},
["Defending the Mine [INTERNAL ONLY]"] = {
164099,
},
["Shredder Ride Vehicle"] = {
164101,
},
["Haymaker"] = {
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
["Holding Spear"] = {
164104,
164121,
1278002,
},
["Warmouth's Way"] = {
164110,
164116,
164117,
164118,
164119,
164120,
},
["Weapon Smoke"] = {
164122,
},
["Goren Eat Crystal"] = {
164129,
},
["Summon - Auchindoun Spirit"] = {
164130,
164146,
164147,
164148,
164149,
164150,
164152,
164153,
},
["Vaandaam's Vengeance"] = {
164133,
164135,
164136,
},
["Vaandamm's Vengeance"] = {
164134,
},
["Carrying Weapons"] = {
164137,
441008,
},
["Kill Credit Anima"] = {
164138,
},
["Quest Object Interact"] = {
164141,
},
["Shredder Debris"] = {
164142,
},
["Sasha's Swiftness"] = {
164143,
164144,
164145,
},
["Kash'drakor's Killshot"] = {
164154,
164156,
164158,
164159,
},
["Kill Credit Weaponizer Brak"] = {
164155,
},
["Spawn Shredder Debris"] = {
164157,
},
["Garrison - Attack - Stage 2 - Assign Invasion Kill Credit"] = {
164160,
},
["Kill Credit - Heart of Zangar"] = {
164162,
},
["Hewing Swipe"] = {
164163,
},
["Accept Quest"] = {
164164,
164165,
164289,
164292,
177308,
178185,
180505,
181058,
181059,
181060,
181061,
185746,
186701,
191185,
198604,
204814,
232915,
232921,
232923,
232924,
232925,
232932,
232933,
232934,
232935,
232936,
232937,
232938,
232939,
232940,
232941,
232942,
232943,
232944,
232945,
232946,
232947,
232948,
232949,
232950,
232952,
232954,
232955,
232956,
232957,
232959,
232960,
232961,
232962,
232963,
232964,
232965,
232966,
233057,
},
["Enslavement"] = {
164166,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage"] = {
164169,
},
["Shredder Debris Missile"] = {
164172,
164184,
164185,
},
["Slavemaster Broon Phasing"] = {
164174,
},
["BFC9000"] = {
164175,
},
["Mark of Chaos: Displacement"] = {
164176,
},
["Mark of Chaos: Fortification"] = {
164178,
},
["Blackrock Bomb"] = {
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
["Enslaved Elemental"] = {
164190,
},
["Mark of Chaos: Replication"] = {
164191,
},
["50,000 Volts"] = {
164192,
164224,
},
["Garrison - Attack - Assign Invasion Kill Credit, Stage 2"] = {
164195,
},
["G-14 Buster Rocket Tag"] = {
164196,
},
["G-14 Buster Rocket"] = {
164197,
},
["Play Client-Side Scene: Weaponizer Brak Leaves"] = {
164199,
},
["Kill Credit Mangled Gronn"] = {
164200,
},
["Flight from Garrison to Talador"] = {
164201,
164244,
},
["And Justice for Thrall: Play Cinematic in Scenario w/Teleport"] = {
164204,
177101,
},
["And Justice for Thrall: Play Cinematic on Gorehowl w/o Teleport"] = {
164205,
177082,
},
["And Justice for Thrall: End of Cinematic 02 - Teleport to the Stones of Prophecy"] = {
164208,
},
["Take Cover"] = {
164209,
164210,
164211,
},
["Teroclaw Hatchling"] = {
164212,
},
["Akaani's Annulment"] = {
164214,
164215,
164216,
164217,
},
["Garrison - Attack - Assign Invasion Kill Credit, Generic Attack Stage, Sub-boss"] = {
164219,
},
["Frostwolf War Wolf"] = {
164222,
},
["Y'kish's Y'llusion"] = {
164223,
164229,
164230,
},
["Illusionary Shroud"] = {
164226,
},
["Force Nova: Displacement"] = {
164232,
164252,
},
["Burning Arrows"] = {
164234,
164628,
164632,
164635,
166186,
166805,
166903,
172810,
},
["Force Nova: Fortification"] = {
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
366295,
391315,
391363,
415430,
418804,
455604,
1216776,
1271933,
},
["Hemorrhaging Wounds"] = {
164241,
},
["Living Mushroom L1 VISUAL"] = {
164245,
},
["Rejuvenating Mushroom L1 VISUAL"] = {
164246,
},
["Give Item - Shelly's Report"] = {
164249,
},
["Summon Goren Underground Vehicle"] = {
164250,
164333,
164359,
164360,
164361,
170549,
},
["Big Foot Kick"] = {
164251,
276992,
},
["Felled Demon"] = {
164256,
164267,
},
["Penetrating Shot"] = {
164264,
164271,
164279,
199210,
289850,
},
["Hire Ka'la of the Frostwolves"] = {
164268,
},
["Taking the Fight to Nagrand: Flight from Alliance Garrison to Nagrand"] = {
164269,
},
["Tunnel Stomp"] = {
164270,
},
["Felshifted"] = {
164274,
},
["Brittle Bark"] = {
164275,
177091,
},
["Summon Malfunctioning Crystal"] = {
164277,
},
["Barbed Arrow Barrage"] = {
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
["Heat Blast"] = {
164280,
395541,
395542,
395543,
395544,
},
["Mission: Killing the Corrupted"] = {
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
["Rivett Transition"] = {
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
["Unchecked Growth"] = {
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
["Summon Displacing Arcane Aberration"] = {
164299,
},
["Summon Fortified Arcane Aberration"] = {
164301,
},
["Summon Replicating Arcane Aberration"] = {
164303,
},
["Felbreaker Soul FX"] = {
164308,
},
["Ashran Lane Mob Scaling Aura"] = {
164310,
178838,
},
["Kickback Targetting"] = {
164312,
},
["Hire Daleera Moonfang"] = {
164316,
},
["Taking the Fight to Nagrand: Flight from Horde Garrison to Nagrand"] = {
164317,
},
["Create Sargerei Disguise"] = {
164321,
},
["Precise Strike"] = {
164323,
},
["Commune With Drek'Thar"] = {
164326,
},
["Curse of Sethe"] = {
164329,
},
["Goren Disguise"] = {
164332,
172033,
175832,
183110,
},
["Curse of Sethe Impact"] = {
164335,
},
["Teleport to Displacement"] = {
164336,
},
["Teron'gor's Wrath"] = {
164338,
},
["Tunnel Underground"] = {
164339,
},
["Felbreaker Immunity"] = {
164344,
},
["Give Item - Perfect Pelts"] = {
164345,
},
["Hatred Undying: Completion Spell"] = {
164346,
},
["Summon Burrian Coalpart"] = {
164347,
166725,
},
["Sargerei Disguise"] = {
164352,
164353,
164354,
176567,
176568,
176569,
},
["Parched Gasp"] = {
164357,
},
["Imperial Orders"] = {
164358,
},
["Gathering Wolf Pelt"] = {
164365,
},
["Call of the Void Complete"] = {
164372,
},
["Felbreaker Beam"] = {
164376,
164510,
164511,
},
["Rumble 1"] = {
164377,
},
["Carry Crystal"] = {
164379,
179875,
250309,
408554,
408568,
},
["Channel Into Crystal"] = {
164381,
},
["_JKL Performance Test"] = {
164383,
},
["Placing Firebomb"] = {
164385,
},
["Globule Cosmetics"] = {
164391,
209927,
},
["Cancel Channeling"] = {
164393,
},
["Garrison Cart Luggage"] = {
164395,
},
["Garrison Cart Rope Left"] = {
164400,
},
["Summon - Defender Spirit"] = {
164401,
164402,
164404,
164405,
},
["Warhowl Arrow Barrage"] = {
164403,
},
["Warhowl Ignition"] = {
164406,
},
["Limbflayer's Lunacy"] = {
164409,
164412,
164413,
164414,
},
["Jonaa's Justice"] = {
164416,
164417,
164418,
164419,
},
["Garrison Cart Rope Right"] = {
164422,
},
["Flying Pear"] = {
164423,
},
["Limbflayer's Bonfire"] = {
164424,
164425,
164430,
164431,
164432,
},
["Reckless Provocation"] = {
164426,
},
["Summon Vexin"] = {
164433,
},
["Cosmetic Jump Charge From Water"] = {
164434,
},
["Pear Explosion"] = {
164435,
},
["Summon Aqueous Globule"] = {
164437,
},
["Kicking"] = {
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
1242533,
},
["Channel Shield"] = {
164442,
},
["Sludge Blast"] = {
164447,
},
["Garrison - Update Conditional Spawns"] = {
164451,
},
["Shadow Word: Madness"] = {
164452,
335467,
471800,
},
["Remove Goren Disguise"] = {
164453,
165121,
},
["Wor'gol Area Credit"] = {
164454,
},
["Hold Sword"] = {
164455,
214969,
},
["Vile Poison"] = {
164462,
173965,
173968,
},
["Summon - Qiana Moonshadow - Pale Fight"] = {
164473,
},
["Sharpen Claws"] = {
164474,
},
["Swift Cat Form"] = {
164476,
},
["Summon Anima Flight to Outpost"] = {
164477,
166580,
},
["Festering Maw"] = {
164478,
171526,
},
["Summon Warlock"] = {
164483,
},
["Dreadmaul Stomp"] = {
164489,
},
["Summon Globules"] = {
164490,
},
["Nap Time"] = {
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
["Blazing Arrow"] = {
164499,
},
["Garrison: Mine"] = {
164500,
},
["Garrison - Attack - Stage 3 - Exit - Clean Up Units"] = {
164503,
},
["Kneel and Heal"] = {
164505,
174609,
255727,
272673,
307389,
},
["Summon Tar Slime"] = {
164509,
164528,
164529,
164534,
},
["Summon NPCs - Lieutenant A"] = {
164514,
164516,
},
["Summon NPCs - Lieutenant B"] = {
164515,
164517,
179716,
},
["Summon NPCs - Durotan"] = {
164518,
164519,
},
["Summon NPCs - Orgrim"] = {
164520,
164521,
},
["Summon NPCs - Everyone + Credit"] = {
164522,
},
["Summon NPCs - Boat"] = {
164523,
164524,
},
["Test Shot"] = {
164525,
},
["Garrison - Goren scoot back"] = {
164526,
},
["Dark Portal: Power Spires N"] = {
164530,
},
["Singing Blade"] = {
164532,
164533,
},
["Start Conversation"] = {
164536,
164537,
170763,
170787,
171090,
171122,
175319,
175320,
175322,
175323,
175324,
175325,
175326,
175327,
175775,
175776,
177682,
177683,
177685,
177700,
195073,
195085,
196954,
198417,
201962,
201964,
201966,
201968,
201969,
201970,
201974,
201975,
201978,
201985,
212441,
212442,
212443,
212444,
212445,
222500,
222525,
234102,
234307,
243326,
243571,
253292,
253293,
257353,
257360,
257361,
257362,
257365,
258729,
258769,
262222,
262258,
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
386447,
386455,
386456,
386457,
386459,
386461,
386463,
386464,
386465,
386466,
386467,
386468,
386469,
386470,
386471,
400876,
401035,
401149,
404237,
404345,
404346,
404347,
404348,
404349,
404350,
404351,
404352,
404353,
404354,
404985,
404986,
404987,
404988,
410697,
410921,
410922,
410923,
410924,
410925,
410926,
410927,
410928,
410929,
410986,
413603,
413604,
413673,
413674,
415931,
415937,
415959,
416027,
418302,
418304,
418307,
418310,
428686,
429511,
429795,
429813,
448901,
448902,
448905,
448907,
448908,
448911,
448913,
448916,
448982,
448985,
448989,
449780,
449781,
449782,
449783,
449784,
449785,
452907,
452937,
452939,
452998,
453025,
453832,
453833,
453834,
453835,
458261,
1219014,
1244028,
},
["Aqueous Burst"] = {
164538,
164990,
177713,
181357,
231729,
231754,
240725,
},
["Fel Touch"] = {
164540,
181321,
},
["Collapse Portal"] = {
164541,
},
["Summon Prototype Iron Shredder"] = {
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
["Mounted Aura"] = {
164557,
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
["Electromagnetic Disintegration"] = {
164563,
164594,
164596,
},
["Legion POI Currency Gain Spell"] = {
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
["Summon Ango'rosh Crusher"] = {
164591,
},
["Stone Bolt"] = {
164592,
166585,
169730,
186269,
209910,
213516,
308875,
316836,
360569,
369399,
429422,
},
["Summon Hansel Heavyhands"] = {
164599,
164654,
},
["Sharpened Claws"] = {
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
["Perplexed Pony"] = {
164601,
},
["Give Item"] = {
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
["Pony Gun"] = {
164607,
},
["Follower: Pleasure-Bot 8000"] = {
164608,
},
["Bleeding Hollow: Holdout"] = {
164609,
},
["Bleeding Hollow: Trail of Flame"] = {
164611,
},
["Follower: Vivianne"] = {
164614,
},
["Channel Flames"] = {
164615,
164616,
},
["Exploding Flames"] = {
164617,
164618,
167701,
},
["Thorny Vines"] = {
164621,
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
["Furious Swipes"] = {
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
["Range Buff"] = {
164626,
},
["Summon Qiana Moonshadow 001 (Follower Quest)"] = {
164640,
},
["Infested Waters"] = {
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
["Summon Demon"] = {
164650,
180284,
202949,
209986,
210077,
224482,
243354,
243412,
243413,
243414,
243415,
243417,
243418,
243420,
243421,
243422,
243423,
243424,
463942,
465780,
465781,
},
["Presence of Iyu"] = {
164651,
},
["Channel Into Siege Munition"] = {
164652,
},
["Iyu - Abandon"] = {
164653,
},
["Infernal Crash"] = {
164655,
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
239649,
},
["Fel Strike"] = {
164656,
186271,
188105,
190223,
191132,
204092,
205818,
211744,
211745,
219065,
220854,
222617,
222620,
236491,
236737,
239276,
240151,
240276,
240279,
432597,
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
["Cloaking Field"] = {
164675,
},
["Thaelin Event"] = {
164677,
},
["Dark Portal: Dwarves Event"] = {
164678,
},
["Ritual of Shadows"] = {
164683,
},
["Dark Eclipse"] = {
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
["Doomshot"] = {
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
["Lunar Rune 1"] = {
164693,
},
["Lunar Rune 2"] = {
164695,
},
["Lunar Rune 3"] = {
164696,
},
["Fury of Auchindoun"] = {
164703,
},
["Liadrin's Wrath"] = {
164707,
164708,
},
["Noxious Vines"] = {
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
["Injured Crewman"] = {
164720,
},
["+3 Mining & Skinning"] = {
164722,
},
["Shredding Swipes"] = {
164730,
164731,
164732,
164733,
164734,
164735,
},
["Pulverized Precious Pieces"] = {
164738,
},
["Rolling Bile"] = {
164740,
164741,
164742,
164743,
170824,
},
["Residual Bile"] = {
164744,
164745,
},
["Devour Carrion"] = {
164746,
},
["Leave Twisting Nether"] = {
164747,
},
["Debug - Garrison - NPC Takes Break - Remove Break Aura"] = {
164748,
},
["Spew Entrails"] = {
164750,
},
["Teleport to Fortification"] = {
164751,
},
["unused"] = {
164752,
},
["Vile Bolt"] = {
164755,
164756,
164757,
1213778,
1289330,
1289334,
},
["Fiery Impact"] = {
164760,
164762,
164763,
168379,
270200,
296392,
296442,
},
["Volatile Magma"] = {
164771,
164773,
164774,
164775,
164776,
164804,
462983,
},
["Pyroclastic Barrage"] = {
164777,
164779,
164780,
},
["Burst of Fire"] = {
164783,
164785,
164786,
164787,
},
["Fiery Bolt"] = {
164793,
164794,
164795,
253666,
253667,
275789,
},
["Summon Dwarf"] = {
164799,
},
["Summon Human"] = {
164800,
},
["Summon Pandaren"] = {
164801,
},
["Summon Workhorse"] = {
164802,
},
["Gorgrond Lasher"] = {
164806,
},
["Teleport to Replication"] = {
164810,
},
["Blackrock Turret"] = {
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
269119,
325571,
346414,
350952,
361912,
458730,
},
["Summon Chimaera"] = {
164824,
},
["Fire Bow at Target"] = {
164826,
},
["Fire Crossbow at Ground"] = {
164827,
},
["Summon Flavor Orc"] = {
164829,
},
["Taxi: Frostfire Garrison to Anchorite's Rise, Shadowmoon Valley"] = {
164831,
},
["Follower: Rangari Kaalya"] = {
164832,
},
["Barrage of Leaves"] = {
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
["Bloodletting Howl"] = {
164835,
},
["Savage Mauling"] = {
164837,
447429,
447439,
447443,
},
["Empowered Blinding Light"] = {
164838,
},
["Barbed Bola"] = {
164839,
171134,
},
["Sickle of the Righteous"] = {
164840,
},
["Shield of Ereduun"] = {
164853,
},
["Ogreic Leap"] = {
164854,
},
["Survivalist"] = {
164856,
164857,
194347,
194348,
391011,
},
["Zamaya Completion Phase"] = {
164859,
164861,
},
["25X Alliance Currency Turn-in"] = {
164864,
166484,
167122,
167125,
},
["Scene: The Mother Lode"] = {
164865,
},
["Ogreic Landing"] = {
164868,
165096,
},
["Bleeding Hollow Altar FX"] = {
164869,
},
["Ritual of Blood"] = {
164870,
},
["Bleeding Hollow Hulk Channel FX"] = {
164871,
},
["Summon Terokkar Talon Guard"] = {
164873,
164874,
164875,
164876,
},
["Bleeding Hollow: Eye of Kilrogg"] = {
164877,
},
["Storm of Leaves"] = {
164878,
175194,
175195,
},
["Spinning Vortex"] = {
164880,
},
["Blood Vortex"] = {
164881,
164883,
165151,
},
["Launch Goren Egg"] = {
164884,
},
["Dreadpetal Pollen"] = {
164885,
164886,
},
["Holy Channeling Test"] = {
164890,
},
["Summon Melee Attacker"] = {
164891,
},
["Summon Caster Attacker"] = {
164892,
},
["Blazing Wind Totem Summon"] = {
164896,
},
["Summon Shadow Hunter Ukambe"] = {
164898,
165056,
},
["Blazing Wind"] = {
164899,
164903,
},
["Summon Jasper Fel"] = {
164900,
165060,
},
["Lava Swipe"] = {
164901,
164956,
},
["Holding Polearm"] = {
164902,
},
["Transform: Enslaved Outcast"] = {
164905,
165033,
},
["Pyre Charge"] = {
164906,
164908,
164909,
},
["Void Slash"] = {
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
["Kinetic Impact"] = {
164915,
164917,
164918,
},
["Sinkhole"] = {
164924,
164926,
164927,
164928,
273123,
},
["Mud Pit"] = {
164939,
164940,
164941,
164942,
},
["Sundering Life"] = {
164943,
164964,
},
["Dirty Storm"] = {
164944,
164945,
164946,
164947,
164948,
165269,
},
["Earthen Bolt"] = {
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
["Stolen Breath"] = {
164969,
169291,
181366,
},
["Dancing Thorns"] = {
164973,
169571,
173762,
},
["Player Choice"] = {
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
229720,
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
["Inn"] = {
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
["Trading Post"] = {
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
["Circle of Natural Power"] = {
164984,
164985,
},
["Darkscryer's Dome FX Beam"] = {
164986,
},
["Ring of Thorns"] = {
164987,
},
["Cosmetic Swirl State"] = {
164988,
},
["A Quick Fly Over"] = {
164995,
},
["Hymn of Fire"] = {
164998,
165204,
},
["Garrison - Force Banter - Guard - Danger"] = {
165005,
},
["Infuse Effigy"] = {
165007,
},
["Manifest Dew"] = {
165011,
},
["Follower: Ang'kra, the Alchemist"] = {
165012,
},
["Conjure Living Liquid"] = {
165014,
165015,
},
["Holding Spider Corpse"] = {
165016,
},
["Ride Vehicle Cancel"] = {
165018,
},
["Glyph of the Storm"] = {
165020,
},
["Summon Shortcannon"] = {
165022,
},
["Summon Illusion Effigy"] = {
165025,
165107,
},
["Place Illusion Effigies"] = {
165026,
165110,
},
["Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165027,
},
["Cancel Dummy Aura - See Qiana Moonshadow (Follower Mission Turn In)"] = {
165028,
},
["Escorting with Maraad"] = {
165032,
},
["Icy Sneeze"] = {
165034,
},
["Brain Freeze"] = {
165035,
190446,
190447,
205423,
231584,
278813,
280605,
},
["Kilrogg Reveal Phase Aura"] = {
165052,
},
["Cancel Phase Aura"] = {
165053,
},
["Dark Siphon"] = {
165059,
},
["Bleeding Hollow: Sneaky Army"] = {
165061,
},
["Tastes Like Chicken: Quest Complete"] = {
165066,
},
["Kure's Chamber - Summon Bunny Controller"] = {
165067,
},
["Enrich Pool"] = {
165068,
},
["Bunny Controller Spell"] = {
165069,
},
["Reverse Cast Summon Camo Outcast"] = {
165070,
},
["Summon Camo Outcast"] = {
165071,
},
["Push Army"] = {
165072,
},
["Coax Young Meadowstomper"] = {
165073,
},
["New Babies: Quest Completion - Summon Young Meadowstomper 01"] = {
165074,
},
["New Babies: Quest Completion - Summon Oli"] = {
165075,
},
["Garrison: Herb Garden"] = {
165077,
},
["New Babies: Quest Completion - Summon Vera"] = {
165079,
},
["Fruitful Ventures: Mod Aura Vision - Quest-Specific 1"] = {
165080,
},
["Sad Elekk"] = {
165081,
},
["Close Personal Phase"] = {
165084,
230147,
},
["Icicle Shards"] = {
165085,
165086,
},
["Iyu Has Come"] = {
165087,
},
["Frozen Sanctuary"] = {
165090,
},
["Mod Scale -20%"] = {
165091,
295566,
},
["Sanctified"] = {
165092,
},
["Virulent Gasp"] = {
165093,
},
["Decimatus Transform"] = {
165095,
},
["Infinite Darkness"] = {
165102,
313039,
313040,
313041,
},
["Debug - Garrison - Remove Need, Ground Target"] = {
165104,
},
["Chain to Gronn Right Foot"] = {
165105,
},
["Chain to Gronn Left Foot"] = {
165106,
},
["Chain to Gronn Left Arm"] = {
165108,
176002,
},
["Chain to Gronn Right Arm"] = {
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
226366,
231201,
250638,
251383,
259678,
295709,
312531,
312534,
},
["Ping Hataaru - First Crystal"] = {
165118,
},
["Ping Hataaru - Finished"] = {
165119,
},
["Goren Suit"] = {
165120,
},
["Venom Burst"] = {
165123,
426350,
428450,
1289275,
1290774,
1291594,
1292476,
1303366,
1306230,
},
["Tugging Tendrils"] = {
165124,
165125,
165130,
165147,
},
["Stop Carrying a Crystal"] = {
165126,
},
["Uplift"] = {
165131,
165511,
},
["Curse of Krong"] = {
165134,
},
["Starvation"] = {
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
["Lava Sweep"] = {
165152,
},
["Throw Fish to Dragon"] = {
165153,
},
["[DNT] Cosmetic - Heart State"] = {
165155,
},
["New Babies: Quest Completion Dummy Event to Digrem"] = {
165156,
},
["Teleport To Throne of Elements"] = {
165158,
},
["Garrison - Has Mug"] = {
165159,
},
["New Babies: Quest Completion Digrem Knocked Down"] = {
165160,
},
["Holding Fish"] = {
165163,
},
["Summon Portal and Force Cast Summon Drek'Thar"] = {
165165,
},
["Overgrown Outpost - Ignore Movement Force"] = {
165167,
},
["Spectral Attunement"] = {
165170,
},
["Spectral Haze"] = {
165171,
165235,
165801,
165869,
},
["Alliance Victory Jingle"] = {
165174,
165176,
},
["In The Bulbs"] = {
165177,
},
["Edge of the Void"] = {
165178,
165181,
165675,
166123,
166128,
},
["Shredded"] = {
165180,
},
["Collect Ore"] = {
165184,
},
["Bloodclaw Charm"] = {
165185,
},
["Pristine Ore"] = {
165186,
},
["Hataaru's Crystal Powers Up"] = {
165187,
},
["Debug - Garrison - Push Advert - Attack Enemy (short)"] = {
165188,
},
["Debug - Garrison - Suppress Advert - Attack Enemy"] = {
165189,
},
["Curse of Kor'lok"] = {
165192,
},
["Tugging Tendril"] = {
165198,
},
["Grow Thornvine Flytrap"] = {
165199,
},
["Tugging Tendril - Death"] = {
165200,
},
["Disorienting Screech"] = {
165203,
220060,
1238294,
1252805,
},
["Hataaru's Crystal Missile"] = {
165205,
},
["Fish Chomp"] = {
165207,
},
["Diseased Claws"] = {
165208,
316226,
1256584,
1256586,
},
["Hataaru's Crystal Impact"] = {
165212,
},
["Enraged Growth"] = {
165213,
169486,
},
["Summon Architect"] = {
165214,
},
["Force Current Target to Ride Me"] = {
165217,
306535,
328327,
},
["Vision of Binding"] = {
165218,
},
["Summon Sapling"] = {
165219,
},
["Stone Breaker"] = {
165220,
165224,
165250,
405075,
405219,
405225,
405286,
1288484,
1288533,
1288538,
1289092,
1289153,
1289154,
1302772,
1310371,
},
["Burning Infusion"] = {
165223,
},
["Flytrap Vapors"] = {
165226,
165227,
},
["Gronnstalker Spear"] = {
165228,
},
["Follower: Ang'kra, the Alchemist - ALLIANCE"] = {
165229,
},
["Summon Innkeeper"] = {
165240,
},
["Summon - Khadgar (Opens Portal)"] = {
165242,
},
["A Fungus Among Us"] = {
165244,
165245,
427328,
},
["Precast / Cast Test Missile"] = {
165251,
},
["Carry Bucket"] = {
165253,
},
["Carry Bucket (Full)"] = {
165254,
},
["Summon Sickly Argian Hydra"] = {
165256,
},
["Escape Arena Credit"] = {
165265,
},
["Summon - Pippers (Portal)"] = {
165273,
},
["Summon - Garrison Laborer 001 (Portal)"] = {
165274,
},
["Summon - Assistant Brightstone 002 (Portal)"] = {
165275,
},
["Summon - Garrison Laborer 003 (Portal)"] = {
165276,
},
["Summon - Garrison Laborer 004 (Portal)"] = {
165277,
},
["Summon - Starfall Sentinel 001 (Portal)"] = {
165278,
},
["Summon Apexis Turret"] = {
165279,
},
["Summon - Delas Moonfang (Portal)"] = {
165280,
},
["Summon - Woodpile"] = {
165281,
165285,
},
["Garrison - Dwarf Male - Carrying Lumber"] = {
165284,
},
["Kill Credit - Portal Opens (Back Up)"] = {
165289,
},
["Cosmetic - Emote Eat"] = {
165290,
},
["Transform - Archmage Khadgar - Raven Form"] = {
165291,
},
["Hemet's Happy Hunting Grounds: Hemet Fires Rifle"] = {
165292,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Dynamite"] = {
165293,
},
["Dummy Aura - See Khadgar (Opening Portal)"] = {
165294,
},
["Cancel Dummy Aura - Dummy Aura - See Khadgar (Opening Portal)"] = {
165295,
},
["Fiery Grates"] = {
165296,
165297,
},
["Summon Gryphon"] = {
165301,
199492,
199691,
252838,
262018,
262048,
277166,
322432,
332912,
},
["Research: Midnight Ink"] = {
165304,
},
["Commune With Nobundo"] = {
165306,
},
["Hemet's Happy Hunting Grounds: Hemet Throws Bottle"] = {
165311,
},
["Cosmetic Void Missile"] = {
165316,
165317,
165877,
171058,
},
["Attacking With Earth"] = {
165318,
165322,
},
["Glittering Mothling"] = {
165319,
},
["Storm Tempest"] = {
165329,
165330,
},
["Item - Warrior T17 Arms 4P Bonus"] = {
165336,
},
["Item - Warrior T17 Fury 2P Bonus"] = {
165337,
},
["Item - Warrior T17 Protection 2P Bonus"] = {
165338,
},
["Shield Master"] = {
165340,
},
["Item - Warrior T17 Arms 2P Bonus"] = {
165345,
},
["Dragon Sleep"] = {
165347,
},
["Hemet's Keg O' Brew"] = {
165348,
},
["Item - Warrior T17 Fury 4P Bonus"] = {
165349,
},
["Rampage Driver"] = {
165350,
},
["Item - Warrior T17 Protection 4P Bonus"] = {
165351,
},
["Item - Monk T17 Brewmaster 4P Bonus"] = {
165352,
},
["Item - Monk T17 Brewmaster 2P Bonus"] = {
165353,
},
["Swift Reflexes"] = {
165356,
},
["Piercing Whirl"] = {
165371,
165373,
165384,
165385,
},
["Defense System Trigger Aura"] = {
165382,
},
["Nether Madness"] = {
165388,
},
["Activating Turret"] = {
165401,
},
["Item - Monk T17 Windwalker4P Bonus"] = {
165402,
},
["Item - Monk T17 Windwalker2P Bonus"] = {
165403,
},
["Item - Monk T17 Mistweaver 2P Bonus"] = {
165404,
},
["Launch Sawblades"] = {
165405,
},
["Item - Druid T17 Guardian 2P Bonus"] = {
165410,
},
["Arcane Anomaly"] = {
165412,
165413,
165414,
441959,
452865,
1225330,
1225332,
1225561,
1225563,
1225586,
1227776,
},
["Icy Gust"] = {
165416,
},
["Fetch Animal"] = {
165417,
},
["SpecialUnarmed With Earth"] = {
165420,
},
["Item - Druid T17 Guardian 4P Bonus"] = {
165423,
},
["Shadowy Spawn"] = {
165428,
296844,
297007,
},
["Summon - Brigheye's Talbuk"] = {
165429,
},
["Item - Druid T17 Feral 2P Bonus"] = {
165431,
},
["Item - Druid T17 Feral 4P Bonus"] = {
165432,
},
["Item - Druid T17 Balance 2P Bonus"] = {
165433,
},
["Return to K'ara"] = {
165434,
},
["Shadow Union"] = {
165435,
165436,
},
["Item - Druid T17 Restoration 2P Bonus"] = {
165437,
},
["Item - Paladin T17 Holy 2P Bonus"] = {
165438,
},
["Item - Paladin T17 Retribution 4P Bonus"] = {
165439,
},
["Item - Paladin T17 Retribution 2P Bonus"] = {
165440,
},
["Larry Test Polymorph Turret"] = {
165444,
},
["Item - Paladin T17 Protection 2P Bonus"] = {
165446,
},
["Faith Barricade"] = {
165447,
},
["Item - Warlock T17 Affliction 2P Bonus"] = {
165448,
},
["Item - Warlock T17 Affliction 4P Bonus"] = {
165449,
},
["Item - Warlock T17 Demonology 2P Bonus"] = {
165450,
},
["Item - Warlock T17 Demonology 4P Bonus"] = {
165451,
},
["Item - Warlock T17 Destruction 4P Bonus"] = {
165452,
},
["Item - Warlock T17 Destruction 2P Bonus"] = {
165455,
},
["Research: Lion's Ink"] = {
165456,
},
["Item - Mage T17 Fire 2P Bonus"] = {
165458,
},
["Item - Mage T17 Fire 4P Bonus"] = {
165459,
},
["Research: Jadefire Ink"] = {
165460,
},
["Research: Celestial Ink"] = {
165461,
},
["Research: Shimmering Ink"] = {
165463,
},
["Research: Ethereal Ink"] = {
165464,
},
["Research: Ink of the Sea"] = {
165465,
},
["Research: Blackfallow Ink"] = {
165466,
},
["Research: Ink of Dreams"] = {
165467,
},
["Item - Mage T17 Frost 4P Bonus"] = {
165469,
},
["Item - Mage T17 Frost 2P Bonus"] = {
165470,
},
["Item - Mage T17 Arcane 2P Bonus"] = {
165475,
},
["Item - Mage T17 Arcane 4P Bonus"] = {
165476,
},
["Item - Rogue T17 Combat 4P Bonus"] = {
165478,
},
["Item - Rogue T17 Combat 2P Bonus"] = {
165480,
},
["Item - Rogue T17 Subtlety 2P Bonus"] = {
165482,
},
["Maximum Drama"] = {
165483,
},
["Teleport Into Karabor"] = {
165484,
},
["Sleep Powder"] = {
165488,
},
["Sleep Powder Visual"] = {
165489,
},
["Warm Up Defense of Karabor Scenario"] = {
165490,
},
["High Gear"] = {
165491,
177292,
280115,
},
["Summon Rexxar"] = {
165492,
165493,
166696,
166703,
167374,
167375,
168957,
220816,
284457,
285773,
285775,
460247,
460306,
},
["Summon Cutter"] = {
165496,
165709,
165725,
},
["Sol Sphere"] = {
165497,
165498,
},
["The Might of the Alliance: Launch Nagrand 6.0 Finale Scenario"] = {
165499,
},
["The Might of the Alliance: Spin Up Scenario"] = {
165500,
},
["Lightning Beltch"] = {
165502,
165503,
},
["Rejuvenating Mycena"] = {
165504,
},
["Claw Fury"] = {
165506,
165507,
178703,
268739,
268741,
268744,
456255,
},
["Overwhelm"] = {
165508,
166828,
181510,
197943,
197946,
197947,
287481,
329774,
1226101,
},
["Quick Blades"] = {
165509,
},
["Laughing Skull"] = {
165512,
},
["Item - Rogue T17 Subtlety 4P Bonus"] = {
165514,
},
["Item - Rogue T17 Assassination 2P Bonus"] = {
165516,
},
["Item - Hunter T17 Beast Mastery 2P Bonus"] = {
165517,
},
["Item - Hunter T17 Beast Mastery 4P Bonus"] = {
165518,
},
["Item - Hunter T17 Marksmanship 2P Bonus"] = {
165519,
},
["The Might of the Horde: Spin Up Scenario"] = {
165522,
},
["Item - Hunter T17 Marksmanship 4P Bonus"] = {
165525,
},
["The Might of the Horde: Launch Nagrand 6.0 Finale Scenario"] = {
165529,
},
["Wounded Defender"] = {
165538,
},
["Item - Hunter T17 Survival 2P Bonus"] = {
165544,
},
["Item - Hunter T17 Survival 4P Bonus"] = {
165545,
},
["Item - Death Knight T17 Frost 2P Bonus"] = {
165547,
},
["Hoof Kick"] = {
165548,
374137,
},
["Escape Arena"] = {
165549,
},
["The Might of the Alliance: Speak with Vindicator Yrel Kill Credit"] = {
165550,
},
["The Might of the Horde: Speak with Durotan Kill Credit"] = {
165552,
},
["Sanitizer"] = {
165555,
165560,
},
["Sanitizer Gas"] = {
165562,
},
["Remount Timer"] = {
165563,
},
["Research: Moonglow Ink"] = {
165564,
},
["Cosmetic Lobstrok Undeath"] = {
165565,
},
["Backstep"] = {
165566,
},
["Jump Kick"] = {
165567,
},
["Item - Death Knight T17 Frost 4P Bonus"] = {
165568,
},
["Frozen Runeblade"] = {
165569,
170202,
178808,
},
["Item - Death Knight T17 Blood 4P Bonus"] = {
165571,
},
["Remount Porkchop"] = {
165572,
},
["Item - Death Knight T17 Unholy 4P Bonus"] = {
165574,
},
["Item - Death Knight T17 Unholy 2P Bonus"] = {
165575,
},
["Item - Shaman T17 Restoration 2P Bonus"] = {
165576,
},
["Item - Shaman T17 Elemental 2P Bonus"] = {
165577,
},
["Corpse Breath"] = {
165578,
165579,
},
["Item - Shaman T17 Elemental 4P Bonus"] = {
165580,
},
["Quest Complete - Ping the Zealot"] = {
165582,
},
["Nightmare Venom"] = {
165586,
168889,
},
["Summon Barracks"] = {
165588,
},
["Summon Armory"] = {
165590,
},
["Trigger Biting Flurry"] = {
165592,
},
["Nightmare Summon"] = {
165593,
168891,
200687,
},
["Nightmare Burst"] = {
165594,
168890,
332930,
332931,
},
["Gaze of the Abyss"] = {
165595,
178543,
},
["Illusion Effigy Mirror Image"] = {
165596,
},
["Illusion Effigy Area Trigger"] = {
165597,
},
["Trigger Iron Charge"] = {
165598,
},
["Chase Speed Buff"] = {
165599,
},
["Tier 1 Talents Unlocked"] = {
165600,
},
["Cosmetic - Mayor Nurg's Shredder Fungus"] = {
165602,
},
["Item - Shaman T17 Enhancement 2P Bonus"] = {
165605,
},
["Solar Infusion"] = {
165606,
171503,
222010,
242544,
303234,
305930,
1252877,
1258205,
},
["Void Bonds"] = {
165607,
},
["Kill Credit - Iron Demolisher"] = {
165608,
},
["Item - Shaman T17 Enhancement 4P Bonus"] = {
165610,
},
["Summon Naielle"] = {
165612,
},
["Item - Priest T17 Discipline 2P Bonus"] = {
165614,
},
["Summon Guard 3"] = {
165617,
},
["Summon Fungal Freak"] = {
165619,
},
["Item - Priest T17 Holy 2P Bonus"] = {
165621,
},
["Garrison - Attack - Victory - Horde - High"] = {
165624,
},
["Test Skybox"] = {
165626,
},
["Garrison - Attack - Victory Sound (Music) - Horde"] = {
165627,
},
["Item - Priest T17 Shadow 2P Bonus"] = {
165628,
},
["Item - Priest T17 Shadow 4P Bonus"] = {
165629,
},
["Maladaar and Qiana Enter"] = {
165632,
},
["Liadrin and Olin Enter"] = {
165633,
},
["Item - Warrior WoD PvP Arms 2P Bonus"] = {
165636,
},
["Attack Crystal"] = {
165637,
},
["Item - Warrior WoD PvP Fury 2P Bonus"] = {
165639,
},
["Item - Warrior WoD PvP Protection 2P Bonus"] = {
165641,
},
["Kill Porkchop"] = {
165643,
},
["Plant Mine Field"] = {
165645,
165646,
165649,
165651,
165652,
165654,
165659,
165661,
},
["Vignette - Summon Nizzix Missfire"] = {
165653,
},
["Summon - Explosion"] = {
165656,
},
["Isle of Shadows"] = {
165660,
},
["Sacrificial Pact"] = {
165662,
175555,
175556,
175900,
320004,
320005,
327574,
327611,
327965,
},
["Riding Porkchop"] = {
165665,
},
["Arcane Aegis"] = {
165667,
214089,
1232707,
1232711,
1232720,
1234422,
1234423,
1234424,
1234425,
1234426,
},
["Coalescing Souls"] = {
165668,
},
["Item - Warrior WoD Warrior 4P Bonus"] = {
165670,
},
["Felflame Burst"] = {
165671,
},
["Felflame Acid"] = {
165673,
},
["Item - 1H Weapon Proc Instant Damage"] = {
165678,
},
["Flamekiss"] = {
165679,
},
["Lashing Void"] = {
165685,
},
["Unstable Ground"] = {
165686,
211750,
256801,
344503,
403207,
403212,
403214,
},
["Void Monstrosity Totem"] = {
165689,
},
["Summon Injured Crewman"] = {
165690,
},
["Item - Monk WoD PvP Brewmaster 2P Bonus"] = {
165691,
},
["Force Cast Summon Injured Crewman"] = {
165693,
},
["Void Monstrosity"] = {
165694,
},
["Void Totem Maintain Summon"] = {
165695,
},
["Item - Monk WoD PvP Mistweaver 4P Bonus"] = {
165697,
},
["Item - Druid WoD PvP Feral 4P Bonus"] = {
165698,
},
["Item - Druid WoD PvP Balance 2P Bonus"] = {
165701,
},
["Debug - Garrison - Remove Need, Hotspot (Run)"] = {
165706,
},
["Item - Druid WoD PvP Restoration 4P Bonus"] = {
165707,
},
["Charred Ancient"] = {
165710,
},
["Garrison - Attack - Goren Spawn in, Pre-"] = {
165716,
},
["Silence the War Machines: Summon Iron Horde War Machine - Horde"] = {
165724,
},
["Garrison - Attack - Goren Spawn in, Pre-, Attack Guard"] = {
165727,
},
["Learn Garrison Specialization: Mine Guards"] = {
165728,
},
["Follower: Kaz the Shrieker"] = {
165729,
},
["Forge Tempest"] = {
165756,
165759,
166649,
166768,
},
["Raise Corpse"] = {
165765,
},
["Venom-Laced Web"] = {
165776,
165777,
217382,
},
["Spiderling Burst"] = {
165780,
},
["Rune of Endless Ravening"] = {
165787,
165794,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
