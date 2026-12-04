local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Oil Worker Bomb"] = {
271567,
},
["Update Interactions - Current Target"] = {
271573,
},
["Wild Shell"] = {
271574,
271575,
},
["Cosmetic - Pest Remover Fireball Always misses"] = {
271576,
},
["Black Powder Special"] = {
271583,
},
["One With the Sea"] = {
271584,
},
["Make Loh Go!"] = {
271587,
273013,
273014,
273015,
273016,
273017,
276195,
},
["Summon Loh"] = {
271589,
},
["Queue for Islands (Heroic Difficulty)"] = {
271591,
271592,
},
["Queue for Islands (Mythic Difficulty)"] = {
271593,
271594,
},
["Send Event - Quests Accepted - Shealds"] = {
271597,
},
["Golden Serpent Emerge State"] = {
271598,
},
["Despawn Loh"] = {
271599,
276437,
279626,
},
["Move Forward"] = {
271600,
272080,
},
["Turn Right 30"] = {
271603,
},
["Turn Left 30"] = {
271604,
},
["Turn Right 45"] = {
271606,
},
["Turn Left 45"] = {
271607,
},
["Scroll of Blasting"] = {
271608,
271781,
271938,
292149,
},
["Tentacle Eruption"] = {
271609,
},
["Summon Kul Tiran Combatant"] = {
271610,
},
["Loh, Go!"] = {
271611,
271760,
},
["Credit - Northern Effigy"] = {
271619,
},
["Spread Fire Small"] = {
271621,
},
["Spread Fire Vertical"] = {
271622,
},
["Spread Fire Medium"] = {
271623,
},
["Lady Waycrest's Music Box"] = {
271631,
271683,
},
["Dummy Aura: Tar Puddle"] = {
271635,
},
["Summon Frost Elementals"] = {
271637,
271638,
271641,
271643,
271644,
},
["Shul-Nagruth Eye Tentacle Visuals"] = {
271639,
},
["Dark Revelation"] = {
271640,
271684,
271967,
271968,
273365,
273435,
273437,
273438,
1298304,
1298317,
},
["Dummy Aura: Medium Fire Low Slow"] = {
271642,
},
["Dark Iron Core Hound"] = {
271646,
},
["World - Meteor Unsoaked Visual (Self, Until Cancelled)"] = {
271647,
},
["Dummy Aura: Fire Low Area"] = {
271650,
},
["World - Meteor Soaked Visual (Self, Until Cancelled)"] = {
271651,
},
["Don't Target Me"] = {
271653,
},
["Maw of Shul-Nagruth Death"] = {
271654,
},
["Fel Bobber"] = {
271655,
},
["Outland Fishing"] = {
271656,
271657,
},
["Northrend Fishing"] = {
271658,
271659,
},
["Cataclysm Fishing"] = {
271660,
271661,
},
["Pandaria Fishing"] = {
271662,
271663,
},
["Crab"] = {
271666,
},
["School of Fish"] = {
271667,
},
["Jelly Fish"] = {
271669,
},
["Cacaphonous Chord"] = {
271671,
},
["Goal"] = {
271674,
276663,
276664,
292001,
372267,
1295293,
1295331,
1299355,
1299362,
},
["Kul Tiran Fishing"] = {
271675,
271719,
},
["Zandalari Fishing"] = {
271677,
271720,
},
["Sacred Light"] = {
271678,
271679,
},
["Dummy Aura: Smoldering Fire"] = {
271680,
},
["Harmonious Chord"] = {
271682,
},
["Dummy Aura: Tall Vertical Fire"] = {
271687,
},
["Seafarer's Dubloon"] = {
271688,
},
["Dummy Aura: Smoke Plume 2x"] = {
271690,
},
["Shark"] = {
271697,
},
["Failure - Reset Position"] = {
271699,
},
["Tar Fire"] = {
271703,
},
["Ride Wooden Horse"] = {
271704,
},
["Tieing a Prisoner Cosmetic"] = {
271706,
},
["Dark Voodoo"] = {
271712,
},
["Elemental Slam"] = {
271713,
},
["Volatile Expulsion"] = {
271715,
271716,
},
["Jaina Talking Head"] = {
271717,
271718,
},
["Dissolve In"] = {
271721,
336481,
336553,
358125,
1223872,
1301414,
},
["Boost Razdunk's Ride"] = {
271722,
},
["Jousting Attack"] = {
271723,
},
["Uprooting Sapling"] = {
271725,
},
["Uproot Sapling Complete"] = {
271727,
},
["Retrieve Cudgel"] = {
271728,
271729,
271864,
271885,
},
["Screeching Halt"] = {
271730,
407831,
407837,
407840,
},
["Push Item"] = {
271733,
},
["Oil Geyser"] = {
271735,
},
["Conversation: Nisha Arrives"] = {
271736,
},
["Commandeer War Machine"] = {
271738,
},
["Tell Zallestrasza to transform"] = {
271739,
},
["Ping Dragon for Ride"] = {
271742,
},
["Brennadam Square Tank Phasing"] = {
271745,
},
["Azerite Explosion"] = {
271748,
271751,
271753,
283718,
},
["Return Home END Aura"] = {
271750,
},
["Soaring Strike"] = {
271754,
},
["Loot up"] = {
271755,
},
["Flightmaster's Essence"] = {
271756,
},
["Azerite Breath"] = {
271757,
},
["Recharge Laser"] = {
271758,
},
["Rocket Reserves"] = {
271761,
},
["Cud Spit"] = {
271762,
275611,
},
["Frost Fangs"] = {
271765,
},
["Crate"] = {
271767,
271773,
},
["Tantrum Energy Bar"] = {
271771,
271775,
},
["Azerite Smash"] = {
271779,
275456,
},
["Throw Coins"] = {
271784,
271785,
271796,
1217286,
},
["Sentry Protection"] = {
271789,
},
["Summon Spirit of Zalazane"] = {
271791,
271792,
},
["Concussion Grenade"] = {
271793,
271794,
},
["The Glaive of Vol'jin"] = {
271795,
275713,
},
["Battle Field Repair"] = {
271797,
271800,
},
["Click"] = {
271798,
311324,
},
["Clack"] = {
271799,
},
["Smelt Storm Silver"] = {
271802,
},
["Rez'okun's Rake"] = {
271804,
271805,
},
["Flashing Knives"] = {
271806,
},
["Arrange Game Board"] = {
271807,
},
["Mournful Crescendo"] = {
271808,
},
["Processing"] = {
271809,
},
["Hopeful Hymn"] = {
271810,
},
["Siren's Blast"] = {
271812,
},
["Refilling Fuel"] = {
271819,
},
["Big Sword"] = {
271821,
},
["Action 4"] = {
271825,
},
["Action 5"] = {
271826,
},
["Sheathe"] = {
271827,
},
["Choice: Zuldazar"] = {
271828,
},
["Choice: Vol'dun"] = {
271829,
},
["Choice: Nazmir"] = {
271830,
},
["Withered"] = {
271835,
},
["Jump Off Boat"] = {
271838,
273578,
273581,
},
["Toxic Concoction"] = {
271845,
271846,
271849,
},
["Pricklevine Juice"] = {
271847,
},
["Return Home Remove END Aura"] = {
271848,
},
["Credit - Ferry Taken"] = {
271850,
},
["Summon Ai'twen, Exit End"] = {
271853,
},
["Pay to Win"] = {
271859,
271867,
},
["Curse of the Dominus"] = {
271870,
},
["Bless Storm Silver Ingots"] = {
271871,
274894,
},
["Bone Spirit Aura"] = {
271872,
},
["Coin Magnet"] = {
271874,
271898,
271903,
271904,
271905,
474665,
1217533,
1217551,
},
["Release the Beast"] = {
271883,
},
["Lateral Swipe"] = {
271886,
},
["Abyssal Barrage"] = {
271887,
271888,
271891,
},
["Sanguine Static"] = {
271890,
271894,
271895,
272582,
},
["End Escort"] = {
271892,
},
["Cosmetic - SitGround + UseStanding (Sethrak Crystal) Breakable"] = {
271897,
},
["Send Event - Quests Accepted - Maokka"] = {
271900,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab)"] = {
271901,
},
["Taunt Talanji Target"] = {
271908,
},
["Taunt Thalyssra Target"] = {
271909,
},
["Taunt Rokhan Target"] = {
271910,
},
["Taunt Sansa Target"] = {
271911,
},
["Taunt Nathanos Target"] = {
271912,
},
["Taunt Malcolm Target"] = {
271913,
},
["Thunder Nova"] = {
271914,
},
["Caught"] = {
271918,
444432,
444436,
1251414,
},
["Teleport: Thros"] = {
271921,
1285987,
},
["Azerite Cannon"] = {
271925,
273378,
277750,
277751,
277752,
282689,
284398,
284576,
284577,
286915,
286916,
286917,
304188,
304191,
304200,
},
["Frozen Fate"] = {
271927,
},
["Witch Power FX"] = {
271928,
},
["Dummy Frost Aura"] = {
271929,
},
["Self Destruct Armed"] = {
271932,
},
["War Machine Cleanup"] = {
271935,
},
["Retrieving Dog Tags"] = {
271936,
},
["Push Dog Tag"] = {
271937,
},
["Beachhead"] = {
271940,
292060,
},
["End"] = {
271942,
292829,
293109,
293630,
},
["Surging Darkness VO"] = {
271943,
},
["Leave Combat VO"] = {
271945,
},
["Summon Treasure Sack"] = {
271947,
},
["Kill Player VO"] = {
271949,
271950,
},
["Ambush - Rexxar"] = {
271951,
},
["Defeated VO"] = {
271957,
},
["Mark Cannon Target"] = {
271958,
},
["Aggro VO"] = {
271959,
271961,
},
["Dirt Pile"] = {
271969,
},
["Dreadbite Cover Spell"] = {
271970,
},
["Spawn Turtles"] = {
271972,
292075,
},
["Will of Rezan"] = {
271975,
271976,
},
["Spawn Birds"] = {
271980,
},
["Will of the Banshee Queen"] = {
271981,
271982,
},
["Reverse Time"] = {
271984,
369719,
},
["Fishing Journal"] = {
271990,
},
["Summon Vulpera Kid (Pink)"] = {
271995,
},
["Summon Vulpera Kid (Red)"] = {
271996,
},
["Summon Vulpera Kid (Orange)"] = {
271997,
},
["Summon Vulpera Kid (White)"] = {
271998,
},
["Devour Turtle"] = {
272003,
272050,
292201,
292277,
292850,
},
["Fury of the Vulpera"] = {
272007,
},
["Spawn Crabs"] = {
272010,
},
["Demon Fangs"] = {
272013,
},
["Pool of Darkness"] = {
272014,
272015,
272024,
273360,
273361,
1309385,
},
["Absorbed in Darkness"] = {
272018,
274387,
},
["Summon Treasure Sack Activate"] = {
272020,
},
["Corruptor's Pact Previs and Whisper"] = {
272023,
},
["Crashing"] = {
272028,
},
["Send Event - Vorrik Runs to Rakjan Peak"] = {
272029,
},
["Safety Parachute"] = {
272031,
},
["8.0 Town Crier - Just Scroll"] = {
272039,
},
["Post Boss 3 Cinematic"] = {
272049,
},
["Check if quests have all been accepted"] = {
272051,
},
["Ankunda's Bite Charging 1"] = {
272052,
},
["Ankunda's Bite Charging 2"] = {
272053,
},
["Snake"] = {
272054,
272070,
272085,
272086,
},
["AZ3-R1-T3 Synthetic Specs"] = {
272056,
272057,
272058,
},
["AZ3-R1-T3 Gearspun Goggles"] = {
272059,
272060,
272061,
},
["AZ3-R1-T3 Bionic Bifocals"] = {
272062,
272063,
272064,
},
["AZ3-R1-T3 Orthogonal Optics"] = {
272065,
272066,
272067,
},
["Roar of Rezan"] = {
272071,
},
["Lasting Light"] = {
272072,
272073,
},
["Void Wail Previs"] = {
272074,
},
["Coin Missile 1"] = {
272078,
},
["Drunk Cosmetic"] = {
272079,
},
["Move Left"] = {
272081,
292057,
346940,
},
["Move Right"] = {
272082,
292058,
346938,
},
["Blessed Banner"] = {
272084,
272099,
},
["Equip Helm"] = {
272088,
},
["Bashing Blow"] = {
272098,
},
["Summon Patches"] = {
272108,
272194,
},
["Send Event - Quests Completed - Moxie"] = {
272112,
},
["Cannon Setup"] = {
272113,
},
["Releasing Lost Soul"] = {
272116,
},
["Boon of Gonk"] = {
272118,
277236,
},
["Boon of Pa'ku"] = {
272119,
277124,
285976,
},
["Banner's Blessing"] = {
272120,
},
["Boon of Akunda"] = {
272121,
277146,
},
["Boon of Kimbul"] = {
272123,
277163,
285978,
},
["Dragon Fruit"] = {
272124,
},
["Magical Intrusion Dampener"] = {
272126,
280732,
280733,
280734,
},
["Boon of Krag'wa"] = {
272128,
277119,
278297,
285979,
},
["Leave for Lordaeron"] = {
272129,
272130,
},
["Space"] = {
272134,
},
["Game Object Position Finder"] = {
272135,
},
["Iron Volley"] = {
272136,
272140,
272168,
272231,
272232,
272236,
272252,
277429,
277432,
277434,
277435,
277436,
277437,
},
["Reverse Ride Cannon SPECIAL"] = {
272138,
},
["Activate Mythic Eggs"] = {
272139,
},
["Hazy Vision"] = {
272145,
},
["Despawn Brother Alen"] = {
272152,
},
["AI Cast - Drain Power"] = {
272153,
},
["Send Event: Start Boss Fight"] = {
272154,
272155,
},
["Credit Dummy"] = {
272169,
},
["Multi-Slash"] = {
272172,
},
["Slide Jump"] = {
272173,
},
["Oblivion Sphere"] = {
272177,
272394,
272404,
272407,
272409,
284944,
435313,
435314,
435854,
435874,
436724,
},
["Void Spit"] = {
272180,
1270314,
},
["Ready for Combat"] = {
272184,
},
["De Way is Clear"] = {
272185,
},
["Azerite Burst"] = {
272190,
272191,
274310,
277317,
277345,
285237,
},
["Gluttonous Bite"] = {
272192,
},
["Shrink and regrow (2.5 sec)"] = {
272195,
},
["Summon Vengeful Ghost"] = {
272201,
},
["Investigation Target Visual"] = {
272204,
272217,
272218,
},
["Investigation Target Mirror Image"] = {
272206,
272208,
272210,
272219,
272220,
272221,
272222,
},
["Pulling Tuber"] = {
272207,
},
["Uproot Tuber Complete"] = {
272209,
},
["Questionable Tuber"] = {
272211,
},
["Farmhand Ping"] = {
272223,
},
["AI Cast - Unlocking Cage"] = {
272224,
},
["Unlock"] = {
272225,
352846,
360198,
363810,
364397,
364411,
395826,
403008,
1251085,
1251086,
1251087,
1251088,
},
["Protect the Nest"] = {
272235,
},
["Toxic Spittle"] = {
272242,
},
["Maw of the Deep"] = {
272243,
},
["Get Shipwrecked"] = {
272245,
},
["Summon Unstable Soul"] = {
272247,
},
["Rolling Fangs"] = {
272249,
},
["Rattling Earth"] = {
272250,
272255,
},
["Teleport: Atal'Dazar"] = {
272256,
},
["Dwarven Grudge"] = {
272259,
},
["Teleport: Kings' Rest"] = {
272261,
1289778,
},
["Teleport: Freehold"] = {
272262,
},
["Teleport: Shrine of the Storm"] = {
272263,
},
["Teleport: Siege of Boralus"] = {
272264,
272265,
},
["Warmother's Fury"] = {
272266,
},
["Teleport: Temple of Sethraliss"] = {
272267,
1289782,
},
["Teleport: THE MOTHERLODE"] = {
272268,
},
["Teleport: The Underrot"] = {
272269,
},
["Teleport: Tol Dagor"] = {
272270,
},
["Teleport: Waycrest Manor"] = {
272271,
},
["Hardened Tempest Hide"] = {
272278,
},
["Teleport: Uldir"] = {
272280,
},
["Dark Crush"] = {
272283,
},
["Get out of the cannon"] = {
272286,
},
["Unwanted Memory"] = {
272287,
272371,
},
["Teleport: MOTHER"] = {
272288,
},
["Teleport: Blood Elemental"] = {
272289,
},
["Teleport: Zek'voz"] = {
272290,
},
["Teleport: Fetid Devourer"] = {
272291,
},
["Teleport: Zul"] = {
272292,
},
["Teleport: Mythrax"] = {
272293,
},
["Teleport: G'huun"] = {
272294,
},
["Bounty Hunted"] = {
272295,
272296,
},
["Cosmetic - Guard Stance while Walking"] = {
272298,
273268,
275258,
},
["Rakjan the Unbroken"] = {
272299,
273979,
},
["Return to Rakjan's Peak"] = {
272300,
273983,
280980,
},
["Lightning Bomb - NOT USED"] = {
272302,
},
["Vorrik's Charge"] = {
272305,
},
["Kill Credit: Burn Stockpiles"] = {
272306,
},
["Sethrak Missiles (Spiral Vortex)"] = {
272307,
},
["Sethrak Explosion (Final Barrier Death)"] = {
272308,
},
["Create Items"] = {
272309,
},
["Tongo's Head"] = {
272310,
},
["Seal of Implacable Fate"] = {
272311,
272314,
363804,
},
["Zul's Ire"] = {
272313,
363806,
},
["Guzzle Potion"] = {
272315,
},
["Teleport to Leviathan Span"] = {
272316,
},
["Dragon RP Flight Exclusion Aura"] = {
272317,
},
["Dragon RP Flight Exclusion Aura Cancel"] = {
272318,
},
["Send Event - Vorrik Gets Charged Up"] = {
272319,
},
["Kill Credit: Meijani Protected"] = {
272321,
},
["React"] = {
272327,
290744,
290867,
300039,
300041,
300046,
},
["Conversation: Akunda's Blessing"] = {
272330,
},
["Douse Flame"] = {
272332,
},
["Cancel Carry"] = {
272334,
},
["Fractured Memory"] = {
272339,
},
["Post Boss 3 Convo"] = {
272340,
},
["Azerite Expulsion"] = {
272342,
},
["Distorted Blast"] = {
272344,
329379,
},
["Gloom Bite"] = {
272345,
1222242,
1222341,
1227768,
},
["Inner Torment"] = {
272346,
},
["Vent Azerite"] = {
272349,
272350,
},
["Siegebreaker's Fists"] = {
272353,
},
["Noxious Release"] = {
272355,
},
["Mud Feeder Rumble"] = {
272357,
},
["Mod Scale -23%"] = {
272359,
},
["Overflowing With Power"] = {
272360,
},
["Mud Feeder Dust"] = {
272362,
},
["Vorrik Empowered Impact"] = {
272363,
},
["Tar Fling"] = {
272364,
},
["Soul Reclamation"] = {
272365,
},
["Tell Zallestrasza to Stop Channel"] = {
272372,
},
["Dagger Toss"] = {
272379,
},
["Ankunda's Bite Charging 0"] = {
272381,
},
["In Queue"] = {
272386,
},
["Hold Cannon"] = {
272389,
},
["Summon War Crawgs"] = {
272390,
272391,
},
["Call War Crawgs"] = {
272392,
},
["Forgotten Hollow"] = {
272395,
},
["Kill Credit: Jamil"] = {
272400,
},
["Kill Credit: Jol"] = {
272401,
},
["Ricocheting Throw"] = {
272402,
},
["Shadow of Bwonsamdi"] = {
272403,
},
["Reform State"] = {
272406,
272408,
},
["Dragging Harpoon"] = {
272412,
272413,
272416,
},
["Akunda's Bite Spawn Dummy Visual"] = {
272414,
},
["Despawn Bwonsamdi and Torga Summons"] = {
272417,
272833,
},
["Teleport to Elevator Top"] = {
272419,
281598,
284953,
},
["Sighted Artillery"] = {
272421,
272422,
272425,
272426,
304913,
471578,
471579,
471580,
},
["Summon League of Arathor"] = {
272423,
272424,
},
["Kill Credit Bot Buster Bomb"] = {
272429,
},
["Orb Kill"] = {
272431,
},
["Overhead Assault"] = {
272432,
403573,
403612,
403734,
403787,
},
["Fel Bite"] = {
272435,
},
["Shredder Blade"] = {
272437,
272444,
},
["Many Faced Bite"] = {
272439,
},
["Embroidered Deep Sea Satin"] = {
272440,
},
["Throw Onion"] = {
272442,
},
["Summon Questgivers"] = {
272448,
},
["Conductive Blades"] = {
272452,
272453,
272454,
272455,
},
["Crack the Sky"] = {
272458,
},
["Goal (Kelp)"] = {
272459,
},
["Bony Uppercut"] = {
272461,
},
["Obscuring Sands"] = {
272462,
272464,
},
["Summon Krolusk Mount"] = {
272465,
},
["Darkheart Blade"] = {
272466,
},
["Existence Fragment"] = {
272467,
272480,
272487,
},
["Abyssal Slam"] = {
272469,
},
["Undercity Plaguebat"] = {
272472,
},
["Call of the Fang"] = {
272473,
272474,
},
["Scroll of Purification"] = {
272476,
},
["AE Credit"] = {
272479,
},
["Vicious War Riverbeast"] = {
272481,
},
["Rooted Onslaught"] = {
272486,
272489,
272490,
272493,
},
["Call Witch Wraith"] = {
272494,
272500,
},
["Clear Barricade"] = {
272499,
272509,
272514,
},
["Return Home START Aura"] = {
272501,
},
["Return Home Remove START Aura"] = {
272503,
},
["Herbalism Trap - Ship Wreckage"] = {
272510,
},
["Prisoner"] = {
272512,
325639,
325699,
325704,
},
["Virulent Corruption"] = {
272513,
273486,
273540,
277081,
},
["Kill Credit: Pull Lever"] = {
272515,
},
["Razor Leaf Volley"] = {
272516,
275774,
278045,
339921,
},
["Kill Credit: Get Dressed"] = {
272517,
},
["Crimson Bite"] = {
272518,
},
["Credit Conversation"] = {
272519,
},
["Fail Conversation"] = {
272521,
},
["Dismount Elevator"] = {
272524,
},
["Carveable"] = {
272529,
323964,
},
["Carved"] = {
272530,
},
["Cancel Bad Markings"] = {
272532,
},
["Imminent Ruin"] = {
272533,
272536,
272541,
272543,
272544,
279566,
},
["Unnatural Darkness"] = {
272537,
},
["Rakera's Shield"] = {
272545,
},
["Banana Rampage"] = {
272546,
272547,
274936,
274941,
274942,
275132,
},
["Aura: Can Click Pot"] = {
272549,
},
["Aura: Can Click Small Bowls"] = {
272550,
},
["Aura: Can Click Powder"] = {
272551,
},
["Aura: Can Click Sea Urchin Brine"] = {
272552,
},
["Aura: Can Click Scroll"] = {
272553,
},
["Kill Credit: Big Jar"] = {
272555,
},
["Bridgeport Scene"] = {
272556,
},
["Kill Credit: Scroll"] = {
272557,
},
["Kill Credit: Spices"] = {
272558,
},
["Kill Credit: Urchin Brine"] = {
272559,
},
["Kill Credit: Pot"] = {
272560,
},
["Summon Jol"] = {
272561,
},
["Cosmetic - WAHang01 Breakable - With Shackles"] = {
272562,
},
["Summon Jamil"] = {
272563,
},
["Toki Talk Leave End"] = {
272565,
},
["Razor Petal"] = {
272566,
278044,
339922,
},
["Volatile Fuel"] = {
272568,
273199,
444355,
},
["Eat Chum"] = {
272569,
},
["Choking Waters"] = {
272571,
},
["Trigger Lilian"] = {
272573,
},
["Crawg Chomp"] = {
272576,
},
["Signaling"] = {
272578,
272580,
},
["Combustible Fuel"] = {
272584,
272586,
277735,
},
["Steel's Bite"] = {
272585,
},
["Rotting Wounds"] = {
272588,
},
["Sea Mine Toss Activate"] = {
272589,
},
["Abyssal Reach"] = {
272592,
},
["A Ping"] = {
272595,
},
["B Ping"] = {
272596,
},
["Abandon Q:51696"] = {
272597,
273127,
273128,
},
["Sea Mine Activate Remove Aura"] = {
272598,
},
["Criteria 1 Complete"] = {
272599,
},
["Criteria 2 Complete"] = {
272600,
},
["Criteria 3 Complete"] = {
272601,
},
["Criteria 4 Complete"] = {
272602,
},
["Criteria 5 Complete"] = {
272603,
},
["Reverse Cast Ride Vehicle, Seat 2 (Do Not Face)"] = {
272606,
},
["Maddening Gaze"] = {
272609,
272635,
272653,
293957,
314205,
},
["Toki Talk Leave Early"] = {
272624,
},
["Summon Tortollan Child"] = {
272629,
272630,
},
["Battering Maul"] = {
272631,
},
["Teleport to Tiragarde"] = {
272636,
274191,
},
["Summon Kiro"] = {
272637,
317991,
},
["Cosmetic - Alpha State 20%"] = {
272638,
},
["Cosmetic - Alpha State 30%"] = {
272639,
},
["Cosmetic - Alpha State 35%"] = {
272640,
},
["Cosmetic - Alpha State 15%"] = {
272641,
275236,
},
["Chicken Kick"] = {
272645,
},
["Turn This Battle Around"] = {
272649,
272650,
},
["Command Pet"] = {
272651,
},
["Administer Potion"] = {
272656,
},
["Bilge Rat Party Intro Conversation"] = {
272660,
281340,
},
["Warn Players of Soul Harvest"] = {
272661,
},
["Iron Hook"] = {
272662,
454546,
},
["Blood Clone Cosmetic"] = {
272663,
340292,
},
["Burning Soul Cosmetic Visual"] = {
272666,
},
["Blood Clone Cosmetic Death"] = {
272667,
},
["Hemet Nesingwary"] = {
272671,
},
["Blood Simulacrum"] = {
272672,
272674,
},
["Override Command Pet"] = {
272676,
},
["Fortitude of the Bear"] = {
272679,
388035,
392956,
},
["Blood Vapor"] = {
272680,
},
["Deep Cuts"] = {
272684,
272685,
1267216,
},
["Summon Rastakhan's Spirit"] = {
272687,
},
["Restore Spirit"] = {
272688,
272694,
},
["Leave Crimson Demolisher"] = {
272691,
272692,
},
["[DNT] Flight to Leave Boost Scenario"] = {
272701,
},
["Cancel Aura: Rastakhan's Spirit"] = {
272702,
},
["Summon Voodoo Vengeance"] = {
272706,
},
["Board Krolusk"] = {
272715,
},
["Serrated Jaws"] = {
272717,
272726,
},
["Icy Citadel"] = {
272718,
272719,
272721,
272723,
},
["Start Conversation - Kiro Mount"] = {
272720,
},
["Picked Up Sharkbait's Dish"] = {
272722,
},
["Picked Up Sharkbait's Food"] = {
272725,
},
["Arrived at Vorrik's Sanctum"] = {
272727,
},
["Interact (Summon Battle Krolusk WAT)"] = {
272729,
},
["Ride WAT Battle Krolusk - Player (Reverse Cast)"] = {
272730,
},
["Festering Doom"] = {
272738,
272739,
272741,
},
["Kill Credit: Kiro In Camp"] = {
272740,
},
["Wildfire Cluster"] = {
272742,
272743,
272744,
272745,
272760,
336895,
336896,
336899,
336900,
},
["Primordial Rage"] = {
272748,
272749,
272753,
},
["Summon Thorns"] = {
272752,
},
["Boss Emote + Screen Shake"] = {
272754,
},
["Heartblood"] = {
272762,
272763,
272764,
},
["Summon Coffin"] = {
272765,
278170,
278171,
},
["Consumer Servant Ping"] = {
272768,
},
["Trigger Attack Me"] = {
272769,
272849,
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
["8.0 Underrot Dungeon - Sporecaller Zancha -  Achievement Add Visual"] = {
272773,
},
["Rallying Call"] = {
272774,
272972,
272973,
272974,
273004,
},
["Moment of Repose"] = {
272775,
272776,
},
["Sun Totem"] = {
272779,
272784,
},
["Permeating Glow"] = {
272780,
272782,
272783,
},
["Sun's Blessing"] = {
272785,
},
["Teleport Behind You"] = {
272786,
},
["Searing Dialogue"] = {
272788,
288371,
},
["Boiling Brew"] = {
272792,
272797,
},
["Summon Defilers"] = {
272800,
272803,
},
["Fungal Essence"] = {
272802,
272805,
272807,
},
["Iron Fists"] = {
272804,
272806,
},
["Summon Arathor Defender"] = {
272808,
},
["Summon Arathor Arbalest"] = {
272809,
},
["Summon Arathor Faithful"] = {
272810,
},
["AI Cast - Repairing"] = {
272812,
272814,
320085,
323767,
338877,
338888,
338890,
338891,
338892,
338893,
338894,
338895,
338896,
338897,
338898,
},
["Grindstone Stew"] = {
272816,
},
["Deafening Crash"] = {
272824,
272825,
279006,
339415,
383613,
},
["Loa Strike"] = {
272826,
},
["Viscous Slobber"] = {
272827,
272828,
272834,
},
["Send Event - Rhan'ka Runs Into Dead Man's Pass"] = {
272832,
},
["Send Event - Rhan'ka Runs into Dead Man's Pass"] = {
272835,
},
["Trample the Weak"] = {
272836,
272837,
272838,
},
["Soul Count - First Check"] = {
272839,
},
["Summon Defiler Arbalest"] = {
272841,
},
["Summon Defiler Footman"] = {
272842,
},
["Summon Defiler Shadow Priest"] = {
272843,
},
["Send Event - Rhan'ka Runs out of Dead Man's Pass"] = {
272845,
},
["Mistress of Lies Accept"] = {
272846,
},
["Trigger Prototype Shredder"] = {
272850,
},
["Call Overseer"] = {
272852,
272854,
},
["Hex Bomb"] = {
272853,
272856,
1317482,
},
["Free Miner"] = {
272855,
},
["Cosmetic Thin Man Begging"] = {
272860,
},
["Call Buddies"] = {
272861,
},
["Thousand Fold Blade"] = {
272864,
272865,
456790,
456791,
},
["Streaking Stars"] = {
272871,
272872,
},
["Streaking Star"] = {
272873,
},
["Instruction Display - Left"] = {
272876,
},
["Instruction Display - Forward"] = {
272878,
},
["Instruction Display - Right"] = {
272879,
},
["Instruction Display - Shoot"] = {
272882,
},
["Tapped Keg"] = {
272884,
272900,
},
["Instruction Display - Clear"] = {
272886,
},
["Anders Test Spell 2"] = {
272887,
},
["Approaching Gonk"] = {
272889,
},
["Wracking Brilliance"] = {
272891,
272892,
272893,
},
["Avenger's Might"] = {
272898,
272903,
272904,
},
["Chain Shot"] = {
272902,
272905,
},
["Loot Rifle"] = {
272907,
},
["Shared Strength"] = {
272908,
},
["Brakes"] = {
272910,
372217,
},
["Set Post-Fight Phase"] = {
272912,
},
["Jungleweb Victim Freed (Reverse Cast)"] = {
272914,
},
["Credit - Alliance  Stuff  Destroyed"] = {
272918,
},
["Blob Deployer (DNT)"] = {
272920,
},
["Slow Fall + Safe Fall"] = {
272921,
310963,
323459,
342286,
348053,
1285736,
},
["Blood Belch"] = {
272924,
273038,
273666,
273668,
273678,
273776,
430549,
},
["Ping Slain Hunter"] = {
272926,
},
["Flames of Alacrity"] = {
272932,
272933,
272934,
},
["Shadow's Bite"] = {
272944,
272945,
387322,
387327,
},
["Queue for Islands (PvP)"] = {
272946,
272947,
},
["Stocked House"] = {
272948,
272949,
},
["PvP"] = {
272950,
},
["Effect"] = {
272951,
414859,
},
["Zulsan's Skull (On Scorpid)"] = {
272953,
},
["Activate Treasure Puzzle"] = {
272954,
},
["Accelerant"] = {
272955,
272956,
272957,
},
["Virulent Pool"] = {
272958,
},
["Virulent Rupture"] = {
272959,
},
["Packed Ice"] = {
272968,
272969,
272970,
},
["Bulwark of Light"] = {
272976,
272977,
272979,
},
["Volcanic Lightning"] = {
272978,
272980,
272981,
},
["Bubble Trap"] = {
272982,
354625,
},
["Revel in Pain"] = {
272983,
272985,
272986,
272987,
343011,
343013,
343014,
1265857,
},
["Send Sisters on their way"] = {
272984,
},
["Greater Serpent Totem"] = {
272988,
285172,
},
["Soothing Waters"] = {
272989,
273018,
273019,
344346,
400975,
404313,
404318,
},
["8.0 Carry Cannon Ball"] = {
272990,
},
["Portal Creation"] = {
272991,
},
["Primal Primer"] = {
272992,
273005,
273006,
},
["Double Dose"] = {
273007,
273009,
},
["Mogu Rune Wall"] = {
273020,
},
["Doug Test - Akunda"] = {
273021,
},
["Azerite"] = {
273023,
273459,
273460,
275760,
275762,
295051,
296707,
302867,
},
["Martyr's Breath"] = {
273027,
273032,
273034,
273035,
},
["Mogu Rune Purple"] = {
273041,
},
["Delete Last Command"] = {
273042,
},
["Gather Fuel"] = {
273043,
273044,
},
["Darkblood Transfusion"] = {
273046,
},
["Maintain Shredder Summon"] = {
273049,
},
["Headhunter Assist Visual"] = {
273052,
273053,
},
["Boss Defeated Dissolve"] = {
273054,
},
["Breakfast Buffet"] = {
273057,
},
["Goldtusk Guest"] = {
273058,
},
["Ritual Spell"] = {
273060,
},
["Summon Zolani"] = {
273064,
},
["Summon Rezan"] = {
273065,
},
["Cover: Summon All"] = {
273066,
},
["Rude Ping to Zallestrasza"] = {
273067,
},
["Zallestrasza Stuns Rude DK"] = {
273068,
},
["Ping Units 01"] = {
273069,
},
["Ping Units 02"] = {
273070,
},
["Summon Treasure Hunter"] = {
273071,
273072,
273079,
273080,
273091,
273092,
},
["Watch The Tail"] = {
273073,
},
["Ritual Effects"] = {
273087,
},
["Latent Chill"] = {
273093,
},
["Non DK Finale Ping to Zallestrasza"] = {
273094,
},
["Horrid Experimentation"] = {
273095,
273096,
},
["8.0 Carry Large Chest"] = {
273097,
},
["8.0 Carry Two Chest Stack"] = {
273098,
},
["Toothless Eddard comment"] = {
273099,
},
["Chopper Darry comment"] = {
273100,
},
["Big Find Balor comment"] = {
273101,
},
["Moxi Irontide Treasure comment"] = {
273102,
},
["Iron Wakeup"] = {
273103,
},
["Hidden Tracking Explosive Aura"] = {
273106,
},
["RowStand- Right  (DNT)"] = {
273107,
},
["RowStand- Left  (DNT)"] = {
273108,
},
["Energy Bar Costmetic"] = {
273111,
},
["Empowered Blood Simulacrum"] = {
273114,
273115,
273116,
274411,
},
["Distance Test"] = {
273117,
},
["Sinkhole Totem"] = {
273118,
},
["Sink Hole"] = {
273125,
1229329,
1229330,
},
["Peaceful"] = {
273126,
},
["Inspiring Beacon"] = {
273130,
},
["Rejuvenating Grace"] = {
273131,
},
["UINUSED"] = {
273132,
},
["Eel Zap"] = {
273133,
},
["Fortifying Auras"] = {
273134,
},
["House Bomb"] = {
273135,
273155,
},
["King's Shield"] = {
273139,
},
["Healing Hammer"] = {
273142,
},
["Teleport: Uncharted Island"] = {
273144,
273688,
},
["Searing Blades"] = {
273145,
},
["Furious Wrath"] = {
273148,
},
["Blood Possession"] = {
273151,
},
["Rezan's Fury"] = {
273153,
273790,
273792,
273794,
281834,
429228,
429229,
429233,
},
["Rezan's Command"] = {
273154,
},
["Failed Jani's Challenge"] = {
273156,
},
["Summon Spawn of Merektha"] = {
273159,
},
["Free"] = {
273161,
279573,
285868,
},
["Archaeology Test FX"] = {
273162,
},
["Blessed Leap"] = {
273164,
273170,
273173,
273174,
},
["Teleport: Warfront Horde Queue Table"] = {
273166,
},
["Rescue NOT USED"] = {
273168,
},
["Auto-Complete"] = {
273169,
275988,
278037,
283830,
293929,
293995,
293997,
360711,
360712,
360715,
360722,
360724,
360744,
360748,
},
["Furious Blood"] = {
273172,
},
["Cosmetic - SitGround (With Shackles) Breakable"] = {
273175,
},
["Blessed Consecration"] = {
273178,
},
["Slough Off"] = {
273179,
273197,
275686,
278882,
},
["Blessed Cleave"] = {
273181,
273182,
},
["Summon Filthy Slime"] = {
273184,
},
["Garona Sheathe"] = {
273190,
273201,
},
["Shaking"] = {
273193,
307743,
428780,
428783,
428784,
},
["Hanging Cosmetic"] = {
273194,
},
["Summon Poda"] = {
273195,
},
["Summon Eagle"] = {
273196,
},
["Coalesced Blood"] = {
273198,
},
["Sound Spell Template"] = {
273200,
},
["Wave Wall Creation"] = {
273202,
},
["Unstable Matrix"] = {
273203,
},
["Summon Smoochums"] = {
273215,
},
["Open Skies"] = {
273216,
},
["Sympathetic Vigor"] = {
273217,
},
["Bubble Release"] = {
273219,
},
["Savage Blood"] = {
273220,
},
["Achievement Aura"] = {
273224,
},
["Kul Tiras  Foothold Zone Choice"] = {
273227,
},
["Choice: Tiragarde Sound"] = {
273228,
},
["Choice: Drustvar"] = {
273229,
},
["Choice: Stormsong Valley"] = {
273230,
},
["Furious Gaze"] = {
273231,
273232,
343311,
343312,
},
["Infernal Armor"] = {
273236,
273237,
273238,
273239,
320331,
320334,
},
["Wall of Sparks"] = {
273241,
273242,
273252,
},
["Claim Embassy - Cancel Scene"] = {
273246,
347126,
},
["Spark Walls"] = {
273249,
},
["Hungering Maw"] = {
273254,
273255,
},
["Bubbling Totem"] = {
273256,
273358,
},
["Analyzing"] = {
273257,
1288474,
},
["Val'kyr Horn"] = {
273258,
},
["Dueling Teleport"] = {
273260,
273269,
274374,
277819,
277820,
277821,
},
["Dead Chicken Look"] = {
273261,
},
["Haze of Rage"] = {
273262,
273263,
273264,
},
["Volatile Pods"] = {
273271,
273285,
273300,
287928,
},
["Polarized Field"] = {
273272,
273274,
1311792,
},
["Summon Animal Companion"] = {
273277,
},
["Nazmir Melee Add Energy Controller"] = {
273281,
},
["Essence Shear"] = {
273282,
274693,
},
["Latent Poison"] = {
273283,
273284,
273286,
273289,
378015,
378016,
},
["Approach"] = {
273287,
355114,
1262747,
1294585,
1294587,
1294588,
},
["Thrumming Pulse"] = {
273288,
},
["Sunrise Technique"] = {
273291,
273292,
273298,
273299,
275673,
},
["Aromatic Fish Oil"] = {
273293,
},
["Taking the Loa Road Abandon"] = {
273303,
},
["Seat 1 Bunny Bubble"] = {
273304,
},
["Ride Bubble Bunny"] = {
273305,
},
["Bubble Bunny"] = {
273306,
},
["Weal and Woe"] = {
273307,
273308,
390786,
390787,
},
["Weal"] = {
273310,
},
["Woe"] = {
273312,
356651,
356652,
},
["Blessed Sanctuary"] = {
273313,
},
["Activate Object - Custom0"] = {
273317,
},
["Activate Object - Custom1"] = {
273318,
},
["Thought Harvester"] = {
273319,
273320,
288340,
288342,
288343,
288365,
406788,
},
["Harvested Thoughts"] = {
273321,
},
["Lightning Shield Overcharge"] = {
273323,
},
["Brain Storm"] = {
273326,
273327,
273329,
273330,
288460,
288466,
},
["Overflowing Mists"] = {
273328,
273334,
273348,
273354,
388511,
388512,
388513,
388514,
},
["Preheat"] = {
273331,
273332,
273333,
},
["No Siege Tower Target"] = {
273336,
},
["Untamed Ferocity"] = {
273338,
273339,
},
["Raking Ferocity"] = {
273340,
},
["Remove ImmunePC"] = {
273342,
},
["Masterful Instincts"] = {
273344,
273349,
},
["Tidesage's Swiftness"] = {
273345,
},
["Winter's Reach"] = {
273346,
273347,
},
["Bloodshard"] = {
273350,
},
["Activate Left Eye"] = {
273351,
},
["Activate Right Eye"] = {
273352,
},
["Coordinated Restoration"] = {
273353,
273355,
},
["Arcane Interception"] = {
273356,
},
["Power of the Moon"] = {
273367,
273389,
273390,
288216,
},
["Erupting Totem"] = {
273373,
273377,
},
["Jaina and Zul RTC"] = {
273374,
273375,
},
["Fix Heart of Azeroth"] = {
273376,
},
["Claim Embassy - Thalyssra"] = {
273380,
},
["Trigger Goblins"] = {
273383,
},
["Preview of Zandalar"] = {
273387,
273603,
},
["Drakewing Bonds"] = {
273392,
},
["Consumed Essence"] = {
273397,
},
["Dread Blight"] = {
273402,
273403,
273404,
},
["Teleport to Stormsong, Seawatch Hold"] = {
273408,
279495,
279579,
},
["Night's Vengeance"] = {
273418,
273419,
273424,
},
["Collecting Oil Drums"] = {
273427,
},
["Ground Crack"] = {
273439,
1235784,
1261412,
1261413,
1261416,
},
["Azerite Residue Credit"] = {
273441,
},
["Remove Troll Merchant's Hat"] = {
273447,
},
["Mulching Strike"] = {
273450,
},
["Storm of Steel"] = {
273452,
273454,
273455,
382953,
},
["Siphon Ichor"] = {
273456,
273493,
},
["Malfunctioning Jolt"] = {
273457,
273462,
},
["Summon Canoe"] = {
273458,
},
["Staggering Strikes"] = {
273464,
273468,
273469,
387624,
387625,
389975,
},
["Wrench"] = {
273471,
413733,
1216845,
},
["Expurgation"] = {
273473,
273476,
273481,
339371,
344067,
383344,
383346,
},
["Random Shrink"] = {
273474,
},
["Summon Frogs"] = {
273478,
},
["Power of Wind"] = {
273484,
273535,
},
["Power of Wind (DNT)"] = {
273487,
},
["Twist the Knife"] = {
273488,
285436,
},
["Summon Dancing Witch"] = {
273491,
},
["Activate Void Essence"] = {
273494,
},
["Obliteration Blast"] = {
273496,
273538,
273552,
273554,
273675,
},
["Cosmetic Candle Rune"] = {
273497,
},
["Refreshing Spores"] = {
273498,
273500,
},
["Raging Tornado (DNT)"] = {
273503,
},
["Moment of Compassion"] = {
273513,
387786,
},
["Ride Elemental"] = {
273518,
273519,
},
["Inevitable Demise"] = {
273521,
273522,
273525,
334319,
334320,
334463,
363466,
364452,
364453,
},
["Umbral Blaze"] = {
273523,
273524,
273526,
405798,
405802,
},
["Burrow Strike"] = {
273527,
273534,
273566,
1233144,
1233159,
1233184,
},
["Orc Peon: Sneak"] = {
273528,
},
["Burrow Strike Submerge"] = {
273531,
},
["Burning Ward"] = {
273533,
},
["Dark Release"] = {
273537,
273539,
281007,
281008,
},
["Underrot Crawg"] = {
273541,
},
["Turn In Circle"] = {
273542,
},
["Abyssal Portal"] = {
273544,
273587,
277607,
277608,
314032,
314033,
},
["Dauntless Divinity"] = {
273553,
273555,
},
["Ichor Transfusion"] = {
273556,
},
["Oily Collection"] = {
273562,
},
["Large Azerite Sack"] = {
273564,
},
["Killing"] = {
273567,
},
["Powered By Blood"] = {
273568,
},
["Whacking"] = {
273569,
},
["Frenzied Swipes"] = {
273570,
273577,
},
["Standard Shot - Loaded"] = {
273571,
},
["Cluster Shot - Loaded"] = {
273573,
},
["Carry Azerite"] = {
273583,
},
["Ebb and Flow"] = {
273597,
},
["Summon Guardian Cobra Hatchling"] = {
273600,
273839,
},
["Flamethrower Damage"] = {
273602,
274591,
},
["Bone Digger"] = {
273605,
},
["Sentinel's Strike"] = {
273610,
},
["Mental Fog"] = {
273612,
},
["Islands Scene - Horde Start"] = {
273613,
},
["Forging Blow"] = {
273614,
},
["Holy Fire Volley"] = {
273616,
},
["Teleport: Zuldazar"] = {
273617,
274051,
278127,
281344,
281350,
281352,
},
["Islands Scene - Horde End"] = {
273618,
},
["Rotmaw Cosmetic Spawn in Burrow"] = {
273620,
},
["Rotmaw Cosmetic Spawn in Burrow Cancel"] = {
273621,
},
["Reclaim de Powa!"] = {
273625,
273690,
273691,
},
["Consume Energy"] = {
273628,
},
["Horde Intro Conversation"] = {
273629,
},
["Horde Outro Conversation"] = {
273631,
},
["Wooden Mallet"] = {
273634,
},
["Guardian Self Ping"] = {
273635,
},
["Alliance Outro Conversation"] = {
273636,
},
["Alliance Intro Conversation"] = {
273637,
},
["Rocket to Barrowknoll"] = {
273645,
},
["Thorn Spray"] = {
273650,
301940,
},
["Seismic Leap"] = {
273654,
273656,
320789,
1215242,
},
["Corpse"] = {
273655,
273659,
388370,
},
["Seismic Disturbance"] = {
273665,
},
["Parasitic Attachement"] = {
273667,
},
["Kill Credit: Tend Plants"] = {
273669,
},
["Summon Crawg"] = {
273670,
273687,
274790,
274791,
},
["AI Cast - Watering"] = {
273679,
},
["Meticulous Scheming"] = {
273682,
273684,
273685,
273702,
273703,
273705,
273709,
},
["Burning Spiders"] = {
273689,
273693,
273698,
},
["Bloodthirsty Crawg Spawn Vis"] = {
273692,
},
["Teleport: Boralus"] = {
273695,
274093,
275056,
281354,
281355,
281356,
281403,
287200,
289284,
292017,
307320,
},
["Islands Scene - Alliance Start"] = {
273696,
},
["Islands Scene - Alliance End"] = {
273697,
},
["Lord Waycrest Dummy Absorb"] = {
273699,
},
["Watering"] = {
273700,
274500,
428316,
1242776,
1253015,
},
["Summon Melee Add"] = {
273707,
273708,
},
["Nazmani Crusher Spawn Vis"] = {
273711,
},
["Seize the Moment!"] = {
273714,
},
["Cistern Explosion"] = {
273725,
273726,
273729,
273730,
273737,
273738,
},
["Island Expeditions"] = {
273741,
},
["Self Destruct Check"] = {
273744,
},
["Oily Tumultuous"] = {
273747,
},
["Update Player Phase/Auras After 3 Sec"] = {
273752,
},
["Drustvar Credit"] = {
273758,
},
["Tiragarde Credit"] = {
273759,
},
["Stormsong Credit"] = {
273760,
},
["Zuldazar Credit"] = {
273761,
},
["Nazmir Credit"] = {
273762,
},
["Vol'dun Credit"] = {
273763,
},
["Shadow Puncture"] = {
273775,
},
["Saurolisk Tail Nibs"] = {
273779,
},
["Void Font"] = {
273780,
277591,
},
["Bwonsamdi's Tears"] = {
273781,
},
["Void Absorption"] = {
273783,
273784,
273785,
273786,
273787,
273788,
464188,
},
["Ping Nathanos"] = {
273795,
273796,
285189,
285245,
289249,
},
["Gnarl Root"] = {
273797,
},
["Maokka's Carving"] = {
273798,
273799,
},
["Teleport out of building"] = {
273804,
273805,
273806,
273807,
273808,
276698,
281840,
},
["Xalzaix's Awakening"] = {
273810,
273811,
273831,
},
["Blowgun of the Sethra"] = {
273812,
},
["Follower: Falstad Wildhammer"] = {
273814,
},
["Croak Crock"] = {
273815,
},
["Follower: Arcanist Valtrois"] = {
273816,
},
["Intact Direhorn Hatchling"] = {
273817,
},
["Child of Rezan"] = {
273818,
273821,
273828,
},
["Sanguinating Totem"] = {
273819,
},
["Cancel Aura: Maintain Lost Farmer (CAM)"] = {
273820,
},
["Summon Nathanos"] = {
273822,
277445,
289953,
},
["Blightborne Infusion"] = {
273823,
},
["Nathanos is Near"] = {
273824,
},
["Secrets of the Deep"] = {
273829,
273830,
273832,
273833,
273840,
273841,
273842,
273843,
273856,
273857,
},
["Filthy Transfusion"] = {
273834,
273835,
273836,
},
["Destroy Cargo"] = {
273837,
},
["Soul Coffer"] = {
273851,
},
["Dance of the Dead"] = {
273852,
},
["Restored Revenant"] = {
273854,
},
["Fetish of the Tormented Mind"] = {
273855,
},
["Nazmani Bloodhexer Spawn Vis"] = {
273861,
},
["Summon Caster Add"] = {
273862,
273863,
},
["Charged Spire"] = {
273864,
},
["Summon Vengeful Chicken"] = {
273869,
},
["Shredding Claws"] = {
273871,
273892,
1238247,
1241217,
1257364,
1260191,
1264341,
1290568,
1294338,
},
["Summon Stone"] = {
273876,
},
["Call of Blood"] = {
273889,
273893,
274098,
274099,
274119,
274122,
},
["Summon Nathanos and Trigger"] = {
273895,
},
["Rot Bolt"] = {
273896,
},
["Bramble Swipe"] = {
273900,
},
["Strike of the Moon"] = {
273901,
},
["Create Flask of Abandoned Brew"] = {
273903,
},
["Steelclaw Traps"] = {
273904,
},
["Steelclaw Trap"] = {
273905,
273908,
273909,
},
["Lightning Visual 1"] = {
273906,
},
["Water Visual 1"] = {
273912,
},
["Shadowy Conflagration"] = {
273914,
},
["The Other Side"] = {
273917,
},
["Gore Bomb"] = {
273920,
273921,
273927,
277084,
277085,
277087,
277108,
},
["Exit Jamboya Boat Early"] = {
273923,
277514,
},
["Cosmetic - Perched Pterrordax"] = {
273924,
},
["Hindering Cut"] = {
273930,
},
["Follower: Shadow Hunter Ty'jin"] = {
273931,
},
["Recipe Step"] = {
273932,
},
["Creaming"] = {
273934,
},
["True North"] = {
273935,
},
["Bolstered Spirits"] = {
273942,
},
["Disarm Cosmetic"] = {
273943,
},
["Void Volley"] = {
273944,
273945,
276894,
283903,
432959,
1230903,
1236425,
1236426,
1240401,
1242171,
1242173,
1242189,
1269563,
},
["Hemostasis"] = {
273946,
273947,
},
["Visions of Madness"] = {
273949,
273950,
273951,
274004,
274016,
274052,
1282609,
},
["Grip of the Dead"] = {
273952,
273977,
273980,
273984,
},
["Voracious"] = {
273953,
274009,
},
["Spyglass Sight"] = {
273955,
},
["Alchemical Tolerance"] = {
273956,
},
["Gore Splatter"] = {
273958,
273959,
273961,
277089,
277090,
277091,
},
["Beat Eggs"] = {
273960,
273962,
},
["Vanilla Spray"] = {
273963,
},
["Flour Cloud"] = {
273967,
273968,
},
["Whirling Milk"] = {
273969,
},
["Final Bake"] = {
273970,
},
["Follower: Hobart Grapplehammer"] = {
273971,
},
["Follower: Magister Umbric"] = {
273972,
},
["Follower: John J. Keeshan"] = {
273973,
},
["Will of the Loa"] = {
273974,
273975,
},
["Baking Bolt"] = {
273982,
},
["Crystal Breaking"] = {
273986,
315146,
352836,
},
["_JKL - Stamp Test"] = {
273989,
},
["Speed of the Spirits"] = {
273991,
273992,
},
["I'm Going Fishing"] = {
273993,
},
["Over The Shoulder"] = {
273994,
},
["Pyrrhic Blast"] = {
273995,
},
["Crystal Aura"] = {
273998,
284731,
315145,
},
["Firestick Cosmetic"] = {
273999,
},
["Firestarter's Blaze"] = {
274000,
274001,
},
["Call Irontide"] = {
274002,
},
["Molten Magnitude"] = {
274003,
},
["Curse of Jani Clean-up"] = {
274010,
274011,
},
["Follower: Kelsey Steelspark"] = {
274013,
},
["Follower: Lilian Voss"] = {
274015,
},
["Ping Summons: End Rakjan WQ"] = {
274026,
},
["Sureshot Shrink Ray"] = {
274031,
},
["Trigger Blood Wave"] = {
274033,
274039,
},
["Cosmetic - Tidesage Book"] = {
274046,
},
["Marrowblood"] = {
274057,
},
["Lady's Fate Reset on Abandon"] = {
274058,
},
["Rippen Zap"] = {
274059,
},
["The King's Gambit"] = {
274060,
},
["Surging Depths"] = {
274063,
274064,
274080,
277601,
277602,
277603,
288697,
288698,
288699,
304848,
},
["Monstrous Roar"] = {
274065,
303192,
399024,
1262497,
},
["The King's Gambit - Abandon"] = {
274066,
},
["Taloc Barrier Visual"] = {
274067,
},
["Glacial Contagion"] = {
274070,
274071,
274074,
},
["Cactus Sting"] = {
274077,
},
["Nom to Nom Bump"] = {
274078,
},
["Festermight"] = {
274081,
274373,
},
["Despawn Blood Tick"] = {
274082,
},
["Glompmaw's Ring"] = {
274086,
},
["Bladed Whirlwind"] = {
274090,
},
["Mushroom Visual Aura"] = {
274091,
294496,
347529,
},
["Cosmetic Self - Roll -> Run"] = {
274096,
},
["Loa Energy"] = {
274097,
},
["Curse of the Exalted"] = {
274100,
},
["Siege Engine Setup"] = {
274101,
},
["Consume Whole"] = {
274105,
274106,
303895,
},
["Horde Choice"] = {
274107,
},
["Repair Siege Engine"] = {
274109,
279276,
279277,
},
["Conductive Orbs"] = {
274110,
274111,
274112,
},
["Siege Trigger"] = {
274114,
279613,
},
["Drop Glider"] = {
274116,
274139,
274189,
},
["Siege Cannon Bombardment"] = {
274117,
279478,
},
["Sea Priest's Death"] = {
274130,
},
["Offer Blacktooth Bloodwine"] = {
274131,
},
["Offer Whitegrove Pale Ale"] = {
274132,
},
["Offer Mildenhall Mead"] = {
274133,
},
["Offer Hook Point Schnapps"] = {
274134,
},
["Offer Brennadam Apple Brandy"] = {
274135,
},
["Offer Bitter Darkroot Vodka"] = {
274136,
},
["Offer \"Aurora Borealis\""] = {
274137,
},
["Offer Major's Frothy Coffee"] = {
274138,
},
["Summon Swainbeak"] = {
274145,
274146,
},
["Swainbeak"] = {
274150,
},
["Murky Water"] = {
274152,
},
["Energy Fragment"] = {
274153,
278894,
},
["Waterstep"] = {
274154,
274157,
274159,
276907,
276908,
},
["Direhorn Studded Belt"] = {
274155,
274162,
},
["Seat 1 Boat (Horde)"] = {
274160,
},
["Ride Boat (Horde)"] = {
274161,
},
["Controlling Waters"] = {
274163,
274164,
},
["Take Aim"] = {
274165,
1273128,
1273129,
1273132,
},
["Deactivate Conduit"] = {
274166,
},
["Locus of Corruption"] = {
274168,
},
["Impending Darkness"] = {
274169,
},
["Earth Visual 1"] = {
274171,
},
["Earth Visual 2"] = {
274173,
},
["Summon Storm Feather"] = {
274176,
274178,
},
["Nature Visual 1"] = {
274177,
},
["Permanent Feign Death (Blood Pool)"] = {
274182,
347289,
},
["Nature Visual 2"] = {
274188,
},
["World Quest Boat (Horde)"] = {
274193,
},
["Boat Ride (Exit)"] = {
274194,
274497,
},
["Release Depth Charges"] = {
274197,
},
["Zul P1 Energy Controller"] = {
274198,
},
["Zul Override Display Power"] = {
274199,
},
["Summon Storm Feathers Spell U.I."] = {
274200,
1250311,
1290940,
},
["Summon Storm Feather, Reset"] = {
274204,
1250312,
1290942,
},
["Depleted Energy"] = {
274205,
},
["Reanimated Bones"] = {
274210,
},
["Depth Charges (On Boat)"] = {
274211,
},
["Reveal Darkness"] = {
274212,
},
["Depth Charges (On Land)"] = {
274214,
},
["Void Ritual"] = {
274215,
287788,
305578,
309697,
312336,
313258,
316814,
318286,
318479,
318480,
422265,
458180,
1214717,
1214720,
1227312,
1227313,
1227314,
1227315,
1258682,
1258683,
1258684,
1261650,
},
["Tailwind Regalia"] = {
274216,
},
["Sea Sisters' Cunning"] = {
274218,
},
["Venombite Garb"] = {
274219,
},
["Predator's Venom"] = {
274220,
},
["Sundered Loa"] = {
274221,
},
["Validated Complete"] = {
274222,
274223,
},
["Ranishu Exit"] = {
274224,
},
["Thundercrash Armor"] = {
274225,
},
["Static Bolt"] = {
274226,
},
["Rastakhan Escort Control"] = {
274227,
},
["Oblivion Veil"] = {
274230,
274761,
},
["Abyssal Bolt"] = {
274231,
},
["Sandstorm Plate"] = {
274233,
},
["Shifting Sands"] = {
274234,
277440,
375655,
375657,
375664,
413984,
},
["Rancid Breath"] = {
274237,
},
["Ride the Ranishu"] = {
274238,
},
["Frenzied Battleplate"] = {
274239,
},
["Wild Frenzy"] = {
274240,
451276,
},
["The King's Gambit - Clean up"] = {
274241,
},
["Kill Credit: Vision of Sailor's Memory"] = {
274244,
},
["Corrupted Void"] = {
274247,
274248,
},
["Storm Feather Return Home Aura"] = {
274250,
1250376,
1290943,
},
["Storm Feather Return Home Remove Aura"] = {
274251,
1250377,
1290944,
},
["Conductive Nova"] = {
274257,
},
["Static Expulsion"] = {
274258,
274259,
},
["Thorns Visual 1"] = {
274263,
},
["Essence of Rakera"] = {
274266,
},
["Essence of Kaja"] = {
274267,
},
["Thorns Visual 1 Target"] = {
274268,
},
["Essence of Vorrik"] = {
274269,
},
["Blood Waves"] = {
274270,
},
["Deathwish"] = {
274271,
274272,
274274,
274315,
275433,
275991,
},
["Lilian's Prey"] = {
274273,
},
["Riding Boar"] = {
274275,
},
["Aggro Ping"] = {
274286,
373732,
373749,
373755,
373758,
409705,
433867,
433893,
1287216,
},
["Sanguine Ward"] = {
274288,
274301,
},
["Shape Azerite"] = {
274300,
274319,
},
["Plasma Lightning"] = {
274302,
},
["Fire Visual Pygmy 1"] = {
274303,
},
["Fire Visual Pygmy 2"] = {
274304,
},
["Hopper"] = {
274306,
},
["8.0 Nazmir - Uldir Raid Exterior - Fog Creature - Cosmetic"] = {
274307,
},
["Summon Footmen"] = {
274308,
},
["Bloody Ravager"] = {
274309,
274312,
274313,
274314,
},
["Summon Riflemen"] = {
274316,
},
["Summon Priest"] = {
274317,
},
["Spell Picker"] = {
274318,
},
["Summon Knight"] = {
274320,
},
["Blood Spray"] = {
274321,
274324,
420061,
465856,
465859,
465860,
},
["Riding Rocket"] = {
274332,
274510,
},
["Loa Combat"] = {
274335,
},
["Ping Nest"] = {
274340,
363373,
363383,
},
["Soulmonger"] = {
274344,
274345,
274346,
389711,
391234,
},
["Tidesage Void Impact"] = {
274347,
},
["You're Next!"] = {
274350,
390925,
},
["Rage of Rezan"] = {
274351,
274352,
},
["Summon Taptaf"] = {
274353,
274427,
},
["Cannon Target"] = {
274354,
},
["Rupturing Blood"] = {
274358,
},
["Requiem of the Abyss"] = {
274359,
274364,
274365,
274367,
},
["Brine Shield"] = {
274360,
},
["Fear Trigger"] = {
274361,
},
["Ruptured Blood"] = {
274363,
},
["Sanctum"] = {
274366,
274368,
274369,
},
["Cannon Ball Shot"] = {
274372,
},
["Marie's Fresh Baked Cookies"] = {
274375,
274376,
276214,
},
["Fighting Dirty"] = {
274377,
314599,
},
["Eldritch Warding"] = {
274379,
},
["Summon Restored Revenant"] = {
274380,
},
["Rat Traps"] = {
274383,
274384,
274386,
274389,
295942,
295943,
295944,
295945,
},
["Stalwart Protector"] = {
274388,
274391,
274395,
},
["Dripping Blood"] = {
274396,
},
["Sunblaze"] = {
274397,
274398,
274399,
},
["Duelist Dash"] = {
274400,
281074,
1214778,
1214779,
1214784,
},
["Zul Phase Transition DJ Entry"] = {
274401,
},
["Summon Halford"] = {
274402,
},
["Water Visual 2"] = {
274403,
},
["Water Visual 2 Target"] = {
274404,
},
["Water Visual 3"] = {
274405,
},
["Flame Cosmetic"] = {
274407,
},
["Rising Sand"] = {
274410,
},
["Serene Spirit"] = {
274412,
274416,
274823,
},
["Cast Spell - Return to Shore"] = {
274415,
274504,
},
["Jungle Fury"] = {
274424,
274425,
274426,
},
["Idej Death"] = {
274428,
},
["Incessantly Ticking Clock"] = {
274429,
},
["Tock"] = {
274431,
},
["Autumn Leaves"] = {
274432,
274436,
287247,
},
["Gale Shear"] = {
274434,
},
["Void Ground Cracks"] = {
274439,
},
["Dance of Death"] = {
274441,
274442,
274443,
390713,
459567,
459572,
},
["Unerring Vision"] = {
274444,
274445,
274446,
274447,
386876,
386877,
386878,
474738,
},
["Get Threat List and Gain Power"] = {
274449,
},
["Drink Alot"] = {
274451,
274469,
},
["Hold Scissors"] = {
274457,
},
["Chamber of Heart"] = {
274461,
296042,
301770,
304236,
},
["Zul Test Aura"] = {
274468,
},
["Trash Chute Visual State"] = {
274470,
},
["Berserker's Frenzy"] = {
274472,
},
["Pests"] = {
274473,
},
["Riding Bat"] = {
274474,
},
["Summon Skeletal Raptor"] = {
274477,
274478,
},
["Servants of the Darkness: Huln Highmountain Transform while in Vehicle for Voice"] = {
274479,
},
["Skeletal Raptor"] = {
274480,
},
["Minions of the Darkness: Oenia Skyhorn Transform while in Vehicle for Voice"] = {
274481,
},
["Roll Dash UNUSED"] = {
274482,
},
["Kaja-fied Banana"] = {
274484,
274573,
274575,
},
["Water Visual 4"] = {
274489,
},
["Seat 1 Boat (Alliance)"] = {
274491,
},
["Ride Boat (Alliance)"] = {
274492,
},
["World Quest Boat (Alliance)"] = {
274495,
},
["Lasher Snack"] = {
274498,
},
["Get In My Belly!"] = {
274499,
},
["Summon Sergeant Ermey"] = {
274506,
},
["Summon Private James"] = {
274508,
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
279267,
279445,
279446,
279477,
279497,
279521,
280217,
285877,
285965,
286356,
286414,
286670,
286757,
287033,
287115,
318308,
325642,
339093,
345483,
345488,
345734,
345735,
348733,
349867,
360028,
362891,
365454,
389706,
394401,
398560,
410292,
439987,
},
["Pester"] = {
274514,
274515,
},
["Mutated Mass Cast Slow"] = {
274517,
},
["Warchief's Command: Thousand Needles!: Horde - Unlearned Taxi Orgrimmar --> Mudsprocket"] = {
274518,
},
["Corruption Pod Death Visual"] = {
274519,
},
["Cosmetic, Mining State"] = {
274524,
},
["Dynamite - Override Aura"] = {
274528,
},
["Flamethrower - Override Aura"] = {
274529,
},
["Dynamite - Cancel Override Aura"] = {
274531,
},
["Flamethrower - Cancel Override Aura"] = {
274532,
},
["You Taste Gross!"] = {
274533,
},
["Matrix Surge"] = {
274534,
274536,
},
["Warchief's Command: Tanaris!: Horde - Unlearned Taxi Orgrimmar --> Gadgetzan"] = {
274538,
},
["Old Tongue"] = {
274540,
274542,
274543,
274544,
274545,
274546,
274549,
274551,
274552,
274553,
274676,
287588,
287591,
287592,
1213826,
1267080,
1267081,
},
["Plantsplosion!"] = {
274541,
},
["Succumb to the Void"] = {
274554,
},
["Scabrous Bite"] = {
274555,
},
["INTERNAL BOT - 30 Sec Drain"] = {
274557,
},
["Revitalizing Mist"] = {
274569,
},
["Shock Launch"] = {
274579,
},
["Dotted Circle Cosmetic"] = {
274580,
323745,
323747,
},
["Warchief's Command: Un'Goro Crater!: Horde - Unlearned Taxi Orgrimmar --> Marshal's Stand"] = {
274581,
},
["Tempest Strike"] = {
274583,
274585,
276899,
276902,
458075,
458076,
471200,
},
["Roll Dash"] = {
274584,
},
["Invigorating Mists"] = {
274586,
425804,
},
["Crash Override"] = {
274587,
274588,
288949,
288950,
},
["Warchief's Command: Silithus!: Horde - Unlearned Taxi Orgrimmar --> Cenarion Hold"] = {
274589,
},
["Lasher Destruction"] = {
274592,
},
["Arcane Pressure"] = {
274594,
},
["Honoring"] = {
274595,
381256,
},
["Blaster Master"] = {
274596,
274597,
274598,
},
["Troll Canoe"] = {
274600,
274602,
279476,
290634,
290635,
290876,
292912,
},
["Summon Valkyr"] = {
274601,
},
["Vengeance for Vol'jin - Wrap Up 01"] = {
274604,
},
["Taloc Blood Shield Knockback"] = {
274607,
283842,
},
["Teldrassil Hippogryph"] = {
274610,
},
["Death Link"] = {
274611,
},
["Vengeance for Vol'jin - Wrap Up 02a: Summon Talanji"] = {
274613,
},
["Vengeance for Vol'jin - Wrap Up 02b: Summon Rokhan"] = {
274614,
},
["Tidesage Officer's Blessing"] = {
274615,
274618,
},
["Remote Deactivation Protocol"] = {
274616,
},
["Forsaken Transform"] = {
274626,
},
["Carry Azerite Crate"] = {
274627,
},
["Lesser Blessing of Ironsides"] = {
274631,
},
["Blacksmith Research"] = {
274637,
},
["Inspir-A-Geneering"] = {
274644,
},
["Enraged Blast"] = {
274645,
274648,
},
["Cosmetic Wind State"] = {
274649,
},
["Black Cable Beam"] = {
274671,
},
["Wall of Iron - Abandon"] = {
274684,
},
["Symbol of Fear"] = {
274685,
},
["Azerite Potion"] = {
274688,
},
["Cosmetic Swiftness Ward"] = {
274689,
},
["Cosmetic Reinforcing Ward"] = {
274690,
},
["Collect Unsanctified Storm Silver"] = {
274691,
},
["Footpad"] = {
274692,
274694,
274695,
274696,
},
["Divining Location"] = {
274699,
},
["Dust Trail"] = {
274702,
},
["Lectric Charging"] = {
274704,
},
["Cosmetic - SitGround and Eat Breakable (Sethrak Kebab, Left Hand)"] = {
274705,
},
["Vorrik's Staff (Right Hand)"] = {
274706,
},
["Ping Summons: End Ranishu Control"] = {
274707,
},
["Stolen Skycaller Staff"] = {
274708,
},
["Skycaller Strike"] = {
274709,
},
["Release Void"] = {
274710,
274711,
},
["Twisting Void"] = {
274712,
274714,
},
["Call of the Queen"] = {
274715,
},
["Cosmetic - Water Channel (Stormsage)"] = {
274717,
281119,
},
["Breaking Chains (VISUAL)"] = {
274718,
},
["Veil of Secrets"] = {
274719,
},
["Rotting Spores"] = {
274721,
},
["Ferry Pass"] = {
274724,
},
["Summon Arthur Tradewind"] = {
274728,
},
["Blood Corruption Cosmetic"] = {
274732,
},
["Dark Arrival"] = {
274733,
},
["Moxi Grogtok death comment"] = {
274736,
},
["Rictus of the Laughing Skull"] = {
274739,
},
["Zeal of the Burning Blade"] = {
274740,
},
["Ferocity of the Frostwolf"] = {
274741,
},
["Might of the Blackrock"] = {
274742,
},
["Send Earl-E Home"] = {
274745,
},
["Barrel Buster Bomb"] = {
274754,
278654,
},
["Cancel Mind Vision"] = {
274759,
},
["Summon Enchanted Tiki Mask"] = {
274760,
},
["Rum Buster Explosion"] = {
274770,
},
["Massive Claw"] = {
274772,
330455,
},
["Summon Mummy"] = {
274776,
},
["Poke with Stick"] = {
274779,
},
["8.0 Nazmir - Zone Finale - Blood Clone Threat"] = {
274781,
},
["Summon Shandris"] = {
274783,
274931,
276790,
286084,
286085,
302530,
302531,
420747,
420748,
},
["Nisha's Explosives"] = {
274788,
},
["Dismiss Tradewind"] = {
274789,
},
["Use Fire"] = {
274793,
},
["Attention"] = {
274800,
353845,
},
["Warchief's Command: Dustwallow Marsh!: Horde - Unlearned Taxi Orgrimmar --> Brackenwall Village"] = {
274808,
},
["Reawakening"] = {
274813,
274814,
},
["Soothing Grasp"] = {
274819,
},
["Carrying Ashes of Vol'jin"] = {
274821,
},
["Spirit of Freedom"] = {
274826,
},
["Call of Kings"] = {
274831,
},
["Azurethos' Fury"] = {
274839,
274840,
274841,
},
["Vision: The Bargain"] = {
274843,
},
["Vision: The Horde"] = {
274844,
},
["Vision: The Warchief"] = {
274845,
},
["Anchored - Return Teleport"] = {
274846,
},
["Rallying Swiftness"] = {
274847,
},
["Warchief's Command: Southern Barrens!: Horde - Unlearned Taxi Orgrimmar --> Malaka'jin"] = {
274848,
},
["Vol'jin Procession"] = {
274850,
283061,
283062,
},
["Master Gadrin"] = {
274851,
},
["Princess Talanji"] = {
274852,
},
["Petrify Bomb Bunny Visual"] = {
274853,
},
["Vision: The Bargain - Clean Up"] = {
274855,
},
["Vision: The Horde - Clean Up"] = {
274856,
},
["Vision: The Warchief - Clean Up"] = {
274857,
},
["Shattering Toss"] = {
274860,
274861,
274862,
274890,
},
["Ice-rimed Fists"] = {
274888,
274889,
},
["Glacial Breath"] = {
274891,
274892,
393417,
393443,
393451,
458168,
},
["Freezing Tempest"] = {
274895,
374624,
374625,
1297365,
},
["Permafrost Spike"] = {
274896,
274900,
},
["Teleport: Abyss"] = {
274897,
},
["Summon Krag'wa"] = {
274898,
274899,
},
["Despawn Permafrost Spikes"] = {
274903,
},
["Rising Mist"] = {
274909,
274912,
},
["Toothless Eddard comment nedly"] = {
274915,
},
["Alliance Support"] = {
274919,
},
["Hold an Apple"] = {
274923,
},
["Despawn Sheep"] = {
274927,
},
["Endless Abyss"] = {
274928,
274929,
274932,
},
["Bomb - Polymorph"] = {
274930,
},
["Summon Sentinel"] = {
274933,
275634,
275655,
},
["Kill Shredder Aura"] = {
274934,
274962,
281066,
},
["Summon Randomizer"] = {
274935,
},
["Threat Generator"] = {
274938,
},
["Outpost Portal"] = {
274940,
},
["Cosmetic - Boat Target"] = {
274943,
},
["Krag'wa's Aid"] = {
274944,
},
["Chef's Hat - TEST"] = {
274945,
},
["Ride upon Krag'wa"] = {
274946,
},
["Launch Operation Royalty"] = {
274947,
},
["Ping Night Elf Refugee RP"] = {
274959,
},
["Coming Soon!"] = {
274960,
},
["Permafrost Spike Visual"] = {
274961,
},
["Raging Stomp"] = {
274965,
368376,
368377,
368379,
},
["Spirit Armor"] = {
274969,
},
["Breath of Darkness"] = {
274972,
},
["Resilient Spellthread"] = {
274973,
279182,
},
["Conflagrant Transference"] = {
274975,
},
["Health Globe"] = {
274978,
274980,
274982,
1240636,
1240640,
},
["Engorged Parasite"] = {
274983,
275053,
},
["Combat Interruption"] = {
274985,
274987,
274988,
},
["Terminal Eruption"] = {
274989,
},
["Bursting Lesions"] = {
274990,
274999,
},
["Putrid Waters"] = {
274991,
275014,
275051,
},
["Empower Blood"] = {
274994,
},
["Summon Katherine"] = {
274995,
274996,
277984,
277985,
},
["Armor Visual - Shaman - Rank 1"] = {
274997,
},
["Armor Visual - Shaman - Rank 2"] = {
275001,
},
["Kul Tiras Arena VO Cooldown Aura"] = {
275002,
},
["Rum Vomit"] = {
275003,
},
["Armor Visual - Shaman - Rank 3"] = {
275005,
},
["Chattering Echoes"] = {
275008,
},
["Ping Gilnean Refugee RP"] = {
275016,
},
["Pool of Gore"] = {
275017,
},
["Hold Pistol"] = {
275018,
},
["Ride Gryphon"] = {
275021,
298495,
298497,
326307,
373563,
421770,
},
["Barreling Charge"] = {
275022,
275023,
420946,
420947,
420948,
420951,
420956,
420958,
420967,
420979,
422052,
422055,
423420,
459776,
459779,
460965,
460966,
461998,
470015,
470022,
472781,
1215616,
1216692,
},
["Monstrous Chomp"] = {
275026,
},
["Coagulated Corruption"] = {
275027,
275057,
275061,
},
["Void Portal (Caster Summon)"] = {
275028,
},
["Activate Summon Swarm"] = {
275030,
},
["Deactivate Summon Swarm"] = {
275031,
},
["Sapphire Amaraina"] = {
275032,
},
["8.0 Carry Barrel - Hozen"] = {
275033,
},
["Bestial Howl"] = {
275034,
333929,
1223079,
},
["Frosty Bite"] = {
275037,
},
["Icy Claw"] = {
275038,
1223078,
},
["Danger Area"] = {
275039,
},
["Zeth'jir Tidespear"] = {
275041,
275042,
},
["Bwonsamdi's Ire"] = {
275046,
},
["Bwonsamdi's Word"] = {
275047,
301757,
},
["Adherent of the Abyss"] = {
275050,
275116,
},
["Shocking Reins"] = {
275052,
},
["Krag'wa's Ire"] = {
275054,
},
["Spawn Parasite"] = {
275055,
},
["Teleport: Plunder Harbor"] = {
275058,
},
["Stonebloom"] = {
275059,
},
["Blood Swell"] = {
275064,
275065,
},
["Ultra-Safe Electrified Alpaca Lasso"] = {
275066,
275071,
275073,
},
["Hardened Carapace"] = {
275082,
275186,
296650,
296861,
297240,
297299,
300672,
445528,
448050,
450447,
},
["Healing Essence"] = {
275083,
},
["Gem of Acquiescence"] = {
275089,
},
["Sentinel Support"] = {
275093,
},
["Face Dest"] = {
275101,
},
["Generate Event"] = {
275104,
275106,
287332,
339487,
345336,
359500,
374063,
},
["Vugthuth Cosmetic Skirt"] = {
275108,
},
["Rotten Claw"] = {
275110,
},
["Diseased Thrash"] = {
275112,
},
["General Trigger 66"] = {
275117,
},
["General Trigger 88"] = {
275119,
},
["Combine Abyssal Fragments"] = {
275121,
},
["Invisibility Flask"] = {
275122,
280850,
280863,
280864,
280871,
},
["Vampire Landing"] = {
275124,
275126,
},
["Really Go Fishin' Credit"] = {
275125,
},
["Vampiric Invisibility"] = {
275127,
280355,
},
["Bear With Fish"] = {
275128,
},
["Corpulent Mass"] = {
275129,
},
["Vampire Take Off"] = {
275130,
},
["Harli the Swift"] = {
275131,
},
["General Trigger 89"] = {
275134,
},
["General Trigger 90"] = {
275136,
},
["P3 Transition Visual"] = {
275138,
275151,
275152,
275153,
},
["Summon Flicka"] = {
275139,
275202,
280616,
},
["Runic Hide"] = {
275140,
},
["Armor Visual - Footman - Rank 1"] = {
275141,
},
["Armor Visual - Footman - Rank 2"] = {
275142,
},
["Armor Visual - Footman - Rank 3"] = {
275143,
},
["Jaina Cutscene"] = {
275145,
275146,
281359,
281361,
},
["Alliance Choice"] = {
275150,
285975,
},
["Silencing Calm"] = {
275154,
301952,
},
["Fracking Spray"] = {
275155,
275157,
},
["Call of Zujothgul"] = {
275158,
275161,
275163,
275218,
275348,
275349,
},
["Hardened Arteries"] = {
275165,
275182,
275189,
275191,
275193,
},
["Ping Jaina"] = {
275167,
},
["Drill, Baby, Drill (Up)"] = {
275169,
},
["Unstoppable Corruption"] = {
275173,
275204,
},
["Sonic Bellow"] = {
275175,
275177,
},
["Drill, Baby, Drill (Down)"] = {
275176,
},
["Rocky Spit"] = {
275178,
},
["Jeweled Spit"] = {
275179,
275181,
},
["Sandy Spit"] = {
275183,
},
["Malfurion Returns"] = {
275185,
},
["Ping Night Elf Refugee RP (Bank)"] = {
275187,
},
["Enlarged Heart"] = {
275203,
275205,
275209,
},
["Armor Visual - Knight - Rank 1"] = {
275206,
},
["Armor Visual - Knight - Rank 2"] = {
275207,
},
["Armor Visual - Knight - Rank 3"] = {
275208,
},
["Bisecting Strike"] = {
275212,
},
["Void Offering"] = {
275213,
},
["Vampiric Barrier"] = {
275214,
},
["Vampiric Blast"] = {
275221,
275674,
280340,
},
["Fae Breath"] = {
275222,
280620,
280621,
280622,
},
["Cosmetic - SitHigh and Drink Breakable (Tankard)"] = {
275224,
},
["Armor Visual - Rifleman - Rank 1"] = {
275225,
},
["Armor Visual - Rifleman - Rank 2"] = {
275226,
},
["Armor Visual - Rifleman - Rank 3"] = {
275227,
},
["Cosmetic - Eel Submerged"] = {
275229,
},
["Liberate Villager"] = {
275237,
},
["Untangling"] = {
275240,
303515,
428913,
428974,
428977,
428979,
1266024,
},
["Bramble Cage"] = {
275241,
},
["Countdown to Despawn"] = {
275247,
},
["Fire Visual Yaungol 1"] = {
275249,
},
["Summon Void Elf - Rogue"] = {
275250,
},
["Summon Void Elf - Hunter"] = {
275251,
},
["Summon Void Elf - Priest"] = {
275252,
},
["Death Visual"] = {
275253,
275380,
},
["Drop Azerite"] = {
275257,
},
["Armor Visual - Priest - Rank 1"] = {
275259,
},
["Armor Visual - Priest - Rank 2"] = {
275260,
},
["Armor Visual - Priest - Rank 3"] = {
275261,
},
["Propellant"] = {
275264,
},
["Cast into the Void"] = {
275265,
},
["Fly Fishing"] = {
275266,
},
["Fire Visual Yaungol 2"] = {
275267,
},
["Shadow Visual Mogu 1"] = {
275268,
},
["Dissolving"] = {
275271,
279492,
312518,
312520,
335910,
1266147,
},
["Spore Credit"] = {
275272,
},
["Bunny - Void"] = {
275273,
},
["Ride Void Portal  Bunny"] = {
275274,
},
["Seat 1 Void Bunny"] = {
275275,
},
["Collecting Azerite"] = {
275278,
},
["Collecting..."] = {
275279,
275280,
278722,
278723,
311733,
311734,
312965,
312966,
377887,
401199,
438781,
1295768,
1295784,
1295787,
},
["Void Portal Opened"] = {
275282,
},
["Cosmetic - Void Hands + UseStanding"] = {
275283,
},
["Atal'Dazar Arrival"] = {
275288,
},
["Carry Treasure Chest (Zandalari, Gold) - Goblin"] = {
275293,
},
["Summon Delaryn"] = {
275294,
},
["Sleeping Powder"] = {
275296,
275301,
},
["Teleport to Pleasure Palace"] = {
275299,
},
["Found Gallywix"] = {
275303,
},
["Summon Gallywix's Hobgoblin (Wild)"] = {
275304,
},
["Summon Gallywix (Wild)"] = {
275305,
},
["Untying..."] = {
275306,
281256,
281257,
},
["Try to Open Sweete's Chest"] = {
275309,
},
["Summon Magister Umbric"] = {
275312,
},
["Winds of Nature"] = {
275322,
275323,
},
["Removing Shell"] = {
275331,
},
["Push Sea Shells"] = {
275332,
},
["Menace"] = {
275338,
},
["Bright Spray"] = {
275342,
},
["Night Spray"] = {
275343,
},
["Darkened Blast"] = {
275345,
},
["Rigid Carapace"] = {
275350,
275351,
275352,
275354,
},
["Resonant Pillar"] = {
275360,
275362,
},
["Thunderous Tantrum"] = {
275363,
275365,
},
["A Tiny Voodoo Mask"] = {
275369,
},
["Cascading Calamity"] = {
275372,
275376,
275378,
1261124,
1261125,
},
["Echo of the Elementals"] = {
275381,
462864,
},
["Ember Elemental"] = {
275385,
},
["Spark Elemental"] = {
275386,
},
["Ping Night Elf Refugee RP (Tavern)"] = {
275392,
},
["Explosive Potential"] = {
275395,
275398,
388827,
1246030,
1246032,
},
["8.0 Raid World Boss Bonus Roll"] = {
275396,
275399,
275400,
275401,
275402,
275403,
275404,
275405,
},
["Abyss Aura"] = {
275397,
},
["8.0 Raid World Boss - Bonus Roll Prompt"] = {
275407,
275408,
275409,
275411,
275413,
275414,
275415,
275416,
},
["Flashpoint"] = {
275425,
275429,
387259,
387263,
428019,
431708,
},
["Lesser Ghoul"] = {
275430,
1242998,
1254252,
1255830,
1277098,
1282535,
1294026,
1294029,
1294180,
},
["Increased Block Chance"] = {
275434,
},
["Azerite Lance"] = {
275435,
275447,
},
["Carry Drink Tray"] = {
275437,
275444,
278078,
281012,
371549,
386130,
1269901,
},
["Molten Jaws"] = {
275442,
419374,
},
["A Tiny Diving Helmet"] = {
275446,
},
["Volcanic Howl"] = {
275453,
275455,
275457,
},
["Summon Azerite Elemental"] = {
275454,
},
["Ravenous Dead"] = {
275460,
275461,
},
["Unholy Bomb"] = {
275462,
},
["Divine Revelations"] = {
275463,
275466,
275468,
275469,
387808,
387810,
387812,
},
["Fleshbeast Trap"] = {
275464,
275465,
},
["Summon Fleshbeast"] = {
275467,
308209,
327207,
},
["Endless Torment"] = {
275476,
275485,
326039,
328673,
},
["Inner Light"] = {
275477,
275481,
275483,
342809,
342813,
344009,
355897,
386553,
386556,
386568,
451894,
},
["Plunging"] = {
275479,
},
["Troll Forest Cafe: Zandalari Mask Eyes"] = {
275482,
},
["Surprise!"] = {
275486,
318791,
318859,
318873,
320566,
},
["Rot of G'huun"] = {
275487,
},
["Swelling Stream"] = {
275488,
275495,
275499,
275502,
},
["Azerite Upheaval"] = {
275491,
275493,
275494,
},
["Re-establish Energy Matrix"] = {
275492,
},
["Indomitable Justice"] = {
275496,
},
["Cosmetic - Water Splash on Landing Interrupt (Small)"] = {
275508,
},
["Orbital Precision"] = {
275509,
275514,
275517,
},
["World PvP - New Bounty Horde Sound Only"] = {
275512,
},
["World PvP - New Bounty Alliance Sound Only"] = {
275513,
},
["Post Blood Elemental"] = {
275515,
275516,
},
["Spawn Bwonsamdi"] = {
275522,
},
["Azerite Vent"] = {
275523,
},
["Wardrobe Malfunction"] = {
275524,
275565,
},
["Presence of Bwonsamdi"] = {
275525,
},
["Test of Might"] = {
275529,
275531,
275532,
275540,
385008,
385009,
385012,
385013,
},
["Costume Remnants"] = {
275530,
},
["Ping Night Elf Refugee RP (Auction House)"] = {
275535,
},
["Summon Gyrocopter Vehicle"] = {
275538,
},
["Depth of the Shadows"] = {
275541,
275542,
275544,
},
["Calibrate Comm Channel"] = {
275547,
},
["Confirm Instrument Orientation"] = {
275548,
},
["Move With Porpoise"] = {
275550,
},
["General Trigger 3 to Vehicle"] = {
275551,
},
["Spirit Call"] = {
275555,
},
["G'huun Whispers"] = {
275556,
},
["Vol'dun Explodes Scene"] = {
275559,
},
["Blazing Adrenaline"] = {
275560,
},
["Fiery Pelt"] = {
275561,
275562,
},
["Hop"] = {
275564,
287804,
355450,
415845,
415846,
437116,
438678,
438680,
},
["Numb Hands"] = {
275566,
},
["Binding Crystal Zap"] = {
275567,
},
["Thick Coat"] = {
275573,
},
["Keeshan - Hold  Rifle"] = {
275575,
},
["Armed to the Teeth"] = {
275576,
},
["Earth Visual 3"] = {
275578,
},
["Fire Visual Ogre 1"] = {
275579,
},
["Void FX"] = {
275580,
275586,
},
["Ping Umbric - Ready To Leave"] = {
275582,
},
["Toad Missile"] = {
275585,
},
["Enter the Void"] = {
275587,
280944,
},
["Teleport to Wind's Redemption"] = {
275590,
},
["Cosmetic - Ready Rifle Upper (Breakable)"] = {
275595,
},
["\"Ascended\""] = {
275598,
},
["Summon Gebish Togglebot"] = {
275599,
},
["Trigger Whale Shark Attack"] = {
275600,
},
["Kill Credit: Kua'fon"] = {
275601,
},
["Prayerful Litany"] = {
275602,
391209,
},
["Sheer Terror"] = {
275607,
390919,
},
["Graze"] = {
275610,
},
["Azerite Smoke"] = {
275613,
275614,
275616,
},
["Throw Bubble"] = {
275615,
},
["Troll Forest Cafe: Lightning & Thunder"] = {
275618,
},
["Deadliest Cache: Summon Finale"] = {
275622,
},
["Nazjatar Blood Serpent"] = {
275623,
},
["Guzbert Return Scene"] = {
275625,
},
["Shrine's Breath"] = {
275630,
275633,
275640,
275646,
275660,
275661,
275662,
275666,
},
["Pulverizing Blows"] = {
275632,
275670,
275672,
275689,
387951,
387952,
387953,
387954,
},
["_JKL - Scaling Test"] = {
275635,
},
["Foot Scorcher"] = {
275636,
275638,
275639,
275644,
275650,
275653,
},
["Throw Leaves"] = {
275641,
},
["Throw Fireball"] = {
275649,
},
["Cosmetic - Stand and Drink Breakable (Tankard)"] = {
275652,
},
["Icy Throw"] = {
275659,
},
["Rocky Throw"] = {
275665,
},
["Tremendous Roar"] = {
275671,
},
["Frosty Expulsion"] = {
275675,
304213,
},
["Lever Test"] = {
275676,
},
["Azerite Inferno"] = {
275678,
},
["Stolen Chest"] = {
275679,
},
["Bouldered Smash"] = {
275680,
},
["Unbridled Fury"] = {
275681,
},
["Award Conquest"] = {
275682,
},
["Ping Night Elf Refugee RP (Landscaper Ed)"] = {
275683,
},
["Goat Kick"] = {
275688,
},
["Maddening Dreams"] = {
275690,
275717,
275718,
},
["Summon Galeheart Taxi"] = {
275691,
278168,
},
["Summon Flynn Fairwind"] = {
275695,
283812,
283813,
430243,
430244,
},
["Subverted Thoughts"] = {
275700,
},
["Grow Pumpkin"] = {
275711,
275714,
275715,
},
["Fire Bow"] = {
275719,
},
["Activate Teleporter"] = {
275721,
310196,
},
["Whispers of the Damned"] = {
275722,
275725,
275726,
},
["Play Scene: Arrival at Daelin's Gate"] = {
275723,
275728,
},
["Deadliest Cache: Desummon Finale"] = {
275730,
},
["Rocketeer NX-01 High Jumpers"] = {
275731,
},
["Hold Pumpkin"] = {
275732,
},
["Cosmetic - House Smoke"] = {
275734,
},
["Summon Galeheart"] = {
275741,
},
["Venomous Spray"] = {
275743,
276219,
434133,
434135,
434137,
461630,
1288228,
1288231,
1288236,
},
["Sickle"] = {
275746,
},
["Paralyzing Fang"] = {
275748,
},
["Check if Ingrid's quest is completed"] = {
275751,
},
["Test Dummy Aura - BJI"] = {
275754,
},
["Portable Revealing Occular"] = {
275755,
},
["Explosive Corrupton"] = {
275756,
275759,
275781,
},
["Rocket Boots: Smoke & Ground Effect"] = {
275763,
},
["Skittering Swarm"] = {
275772,
},
["Scratchy Brambles"] = {
275776,
},
["Sethrak Missiles (Spiral Vortex - FINAL EXPLOSION)"] = {
275780,
},
["Big Bombs"] = {
275786,
275799,
275800,
275803,
},
["Ping Night Elf Refugee RP (Farmer Wollerton)"] = {
275787,
},
["Boon of Gonk: Hearbeat Ping"] = {
275788,
},
["Krag'wa Mojo"] = {
275790,
},
["Cancel Krag'wa Mojo"] = {
275791,
},
["Immolating Strike"] = {
275793,
},
["Molten Aura"] = {
275797,
275798,
345521,
345522,
},
["Teleport: Proudmoore Keep"] = {
275801,
},
["Big Bomb"] = {
275805,
},
["Bolstering Shout"] = {
275826,
},
["Rocketeer NX-02 High Jumpers"] = {
275827,
},
["Cosmetic - Smoking Feet"] = {
275830,
},
["Mortar Protection Aura"] = {
275831,
275856,
},
["Ping Questgivers"] = {
275833,
},
["Stinging Venom Coating"] = {
275835,
},
["Cobalt Pterrordax"] = {
275837,
},
["Captured Swampstalker"] = {
275838,
},
["Corruption Meter"] = {
275839,
},
["Voldunai Dunescraper"] = {
275840,
},
["Expedition Bloodswarmer"] = {
275841,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Breakable"] = {
275842,
},
["Tidefury Zap"] = {
275843,
},
["Cosmetic - SitHigh and Cheer/Applaud/Shout Effect"] = {
275845,
},
["Summon Spirit Vehicle"] = {
275851,
},
["Ar'gorok Mortar"] = {
275852,
275870,
},
["Winds of Pa'ku"] = {
275857,
286408,
},
["Dusky Waycrest Gryphon"] = {
275859,
},
["Reinforced Plating"] = {
275860,
275864,
275867,
1220894,
},
["Stormsong Coastwatcher"] = {
275866,
},
["Proudmoore Sea Scout"] = {
275868,
},
["Energy Bar Cosmetics"] = {
275872,
},
["Lightning Skin"] = {
275874,
},
["Rocket Boots: Coda's Rockets"] = {
275875,
},
["Unknown Device"] = {
275876,
},
["Zandalari Mask 01"] = {
275878,
},
["Sit + Hold Sign"] = {
275879,
},
["Slicing Wind"] = {
275880,
328540,
},
["Massive Streetsweeper"] = {
275884,
275885,
},
["Ping Flynn, Reached Chest"] = {
275890,
},
["Duel Surrender"] = {
275891,
},
["Fit to Burst"] = {
275892,
275893,
275894,
},
["Rend of Kimbul"] = {
275895,
},
["Blade In The Shadows"] = {
275896,
279752,
279754,
},
["Spark Skin"] = {
275900,
},
["Stamina of the Huge"] = {
275901,
},
["Simon Confronted"] = {
275902,
},
["Pig Snout"] = {
275903,
},
["Corpse Found"] = {
275904,
},
["Twisted Claws"] = {
275906,
275908,
275909,
},
["Ping Flynn, Take Chest"] = {
275910,
},
["Turbo Truffle"] = {
275911,
},
["Ping Undead Refugee RP"] = {
275912,
},
["Reboot Safeguards"] = {
275913,
},
["Restore Reorigination Drive"] = {
275914,
},
["Bargain of Bwonsamdi"] = {
275915,
275916,
},
["Echoing Howl"] = {
275917,
275918,
403319,
410247,
},
["Door Click Prevention"] = {
275920,
},
["Choking Water"] = {
275922,
},
["Icy Spray"] = {
275923,
},
["Embrace of the Darkfallen"] = {
275924,
275926,
},
["Jagged Whirlwind"] = {
275927,
275993,
},
["Harrowing Decay"] = {
275929,
275930,
275931,
},
["Seething Power"] = {
275934,
275935,
275936,
},
["Molten Bile"] = {
275940,
},
["Plunder Harbor to Flagship"] = {
275954,
},
["Plunder Harbor to Ship"] = {
275955,
},
["Flagship to Plunder Harbor"] = {
275956,
},
["Ship to Plunder Harbor"] = {
275957,
},
["Ship to Flagship"] = {
275958,
},
["Flagship to Ship"] = {
275959,
},
["Bone Spew"] = {
275960,
},
["Spawn Scaling"] = {
275961,
},
["Earthen Spit"] = {
275962,
},
["Armor Visual - Raider - Rank 1"] = {
275963,
},
["Armor Visual - Raider - Rank 2"] = {
275964,
},
["Armor Visual - Raider - Rank 3"] = {
275965,
},
["Smoky Belch"] = {
275967,
},
["Steam Trail"] = {
275971,
},
["Misty Peaks"] = {
275975,
276025,
280386,
388682,
},
["Summon Dead Murloc"] = {
275977,
},
["Runic Blast"] = {
275980,
},
["Noxious Smoke"] = {
275982,
275985,
},
["Conflagrating Exhaust"] = {
275990,
},
["Gushing Catalyst"] = {
275992,
275994,
275999,
},
["Twilight Nova"] = {
275997,
},
["Nature Visual 3 - Grow Flowers Nearby"] = {
276001,
},
["Nature Visual 3 - Target"] = {
276002,
},
["Abyssal Lightning"] = {
276003,
},
["Nature Visual 4 - Flower Footsteps"] = {
276004,
},
["Nature Visual 5 - Petals"] = {
276005,
},
["Excoriate"] = {
276007,
276027,
},
["Steam Geyser"] = {
276008,
276011,
276015,
276019,
},
["Devastating Volley"] = {
276010,
276016,
276017,
276035,
},
["Minion of Zul Autoattack Override"] = {
276013,
276032,
},
["Squid Missle"] = {
276018,
},
["Iron Jaws"] = {
276021,
276026,
410973,
410978,
410980,
410981,
},
["Harbinger of Doom"] = {
276023,
},
["Violet Truffle"] = {
276024,
},
["Templar's Verdict - DO NOT USE"] = {
276033,
},
["Wild Swings"] = {
276036,
283900,
283901,
395841,
395842,
1315567,
1315568,
},
["Skeletal Rumble"] = {
276037,
276038,
},
["Decadence"] = {
276040,
296840,
},
["Delicious Truffle"] = {
276041,
},
["Summon Tidebreaker"] = {
276045,
},
["Shake Loose"] = {
276046,
276053,
276055,
},
["Venomous Outburst"] = {
276048,
276054,
276159,
},
["Holystorm"] = {
276050,
276060,
},
["Mark of the Dolphin"] = {
276058,
},
["Glyph of the Dolphin"] = {
276059,
},
["Create Skull"] = {
276065,
334787,
},
["Troll Skull"] = {
276066,
276089,
},
["Nature Visual 6 - Nature Missiles"] = {
276069,
},
["Nature Visual 6 - Target"] = {
276070,
},
["Skull in Mouth"] = {
276071,
334812,
344717,
},
["Poisoned Wire"] = {
276072,
276076,
276083,
},
["Summon Troll Skull"] = {
276074,
},
["Summon Pterro Juvie"] = {
276078,
},
["Death's Reach"] = {
276079,
},
["Drilling"] = {
276081,
276082,
},
["Arcane Visual - Moonkin"] = {
276085,
276086,
276101,
},
["Mark  of the Tideskipper"] = {
276087,
},
["Glyph of the Tideskipper"] = {
276088,
},
["Dowsing Stone"] = {
276090,
276168,
276169,
276170,
281396,
281398,
},
["Snow Mound"] = {
276092,
1237804,
},
["Sanguine Presence"] = {
276093,
276094,
},
["Entropic Trap"] = {
276095,
276097,
},
["Slashing Daggers"] = {
276099,
},
["Will of the Corruptor Cosmetic"] = {
276115,
},
["Call Storm"] = {
276118,
277630,
},
["The True Leader of Zandalar"] = {
276119,
},
["Mark of the Humble Flyer"] = {
276120,
},
["Glyph of the Humble Flyer"] = {
276121,
281323,
},
["Ace of Squalls"] = {
276124,
},
["Two of Squalls"] = {
276125,
},
["Three of Squalls"] = {
276126,
},
["Four of Squalls"] = {
276127,
},
["Five of Squalls"] = {
276128,
},
["Six of Squalls"] = {
276129,
},
["Seven of Squalls"] = {
276130,
},
["Eight of Squalls"] = {
276131,
},
["Suffocating Squall"] = {
276132,
},
["Ping Taelia for Ride"] = {
276133,
},
["Area Trigger Suppression"] = {
276134,
},
["Ace of Tides"] = {
276136,
},
["Two of Tides"] = {
276137,
},
["Three of Tides"] = {
276138,
},
["Four of Tides"] = {
276139,
},
["Five of Tides"] = {
276140,
},
["Six of Tides"] = {
276141,
},
["Seven of Tides"] = {
276142,
},
["Eight of Tides"] = {
276143,
},
["Rejuvenating Tides (KILL THIS DNT)"] = {
276145,
},
["Rejuvenating Tides"] = {
276146,
},
["Dawning Sun"] = {
276152,
276153,
276154,
},
["Craggy Bark"] = {
276155,
276156,
276157,
},
["Goggle Cosmetic"] = {
276158,
},
["Distance Triggers"] = {
276171,
350477,
},
["Carrying Rug"] = {
276172,
},
["Keep Away"] = {
276173,
276174,
296988,
296992,
334819,
334820,
},
["Take Skull"] = {
276175,
334821,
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
["Ace of Fathoms"] = {
276187,
},
["Two of Fathoms"] = {
276188,
},
["Three of Fathoms"] = {
276189,
},
["Four of Fathoms"] = {
276190,
},
["Five of Fathoms"] = {
276191,
},
["Six of Fathoms"] = {
276192,
},
["Seven of Fathoms"] = {
276193,
},
["Eight of Fathoms"] = {
276194,
},
["Fathom Fall"] = {
276196,
276199,
},
["Sacred Power"] = {
276197,
},
["Offer Ice Cream"] = {
276201,
},
["Throw Cabbage"] = {
276203,
277335,
331465,
331472,
429919,
},
["Ace of Blockades"] = {
276204,
},
["Two of Blockades"] = {
276205,
},
["Three of Blockades"] = {
276206,
},
["Four of Blockades"] = {
276207,
},
["Five of Blockades"] = {
276208,
},
["Six of Blockades"] = {
276209,
},
["Seven of Blockades"] = {
276210,
},
["Eight of Blockades"] = {
276211,
},
["Summon B.O.O.M.B.A."] = {
276212,
},
["Ride Swiftwing"] = {
276220,
276221,
276761,
276906,
276909,
277173,
277175,
280789,
280790,
280791,
280792,
},
["Ride Swiftwing (DNT)"] = {
276222,
281079,
},
["Blessing of the Waters"] = {
276226,
},
["Micro Missiles"] = {
276229,
276231,
276234,
1214800,
},
["Horde Boat"] = {
276232,
},
["Can't See Kelsey"] = {
276235,
},
["Can't See Keeshan"] = {
276236,
},
["River Clam Meat"] = {
276237,
},
["Cancel Can't See Kelsey"] = {
276238,
},
["Cancel Can't See Keeshan"] = {
276239,
},
["Rowing (Right, Undead Male)"] = {
276241,
},
["Rowing (Left, Undead Male)"] = {
276242,
},
["Env"] = {
276245,
},
["Event"] = {
276251,
281395,
298250,
308214,
442739,
1230108,
},
["TESTING"] = {
276253,
},
["Cannon Shot - Aura"] = {
276254,
},
["Tempest Hide Pouch"] = {
276256,
},
["Pulling Leg"] = {
276257,
317509,
},
["Squid Tentacle Beam"] = {
276261,
},
["Potion of Restoration"] = {
276263,
},
["Squid Splats"] = {
276264,
},
["Squid Pull Complete"] = {
276267,
430022,
},
["Heaving Blow"] = {
276268,
312884,
},
["Search offices credit"] = {
276275,
},
["Parasitic Discharge"] = {
276276,
},
["Ping Flynn, Show Contract"] = {
276279,
276295,
276296,
},
["Parasite Grow"] = {
276281,
},
["Slicing Hurricane"] = {
276282,
276286,
},
["Whirling Slam"] = {
276292,
},
["Read Contract"] = {
276293,
276298,
},
["Engorged Burst"] = {
276299,
},
["Squid Rescue"] = {
276300,
},
["Penny For Your Thoughts"] = {
276303,
276304,
},
["Reading Contract in Detail"] = {
276305,
},
["Skimming Contract"] = {
276306,
},
["Reading the Highlights"] = {
276307,
},
["Ping Flynn, 03 Accepted"] = {
276310,
},
["Teleport to Jaina (Self)"] = {
276311,
294917,
},
["Carry Treasure Chest (TreasureChest01HD)"] = {
276320,
},
["Kelsey's Jump Boots"] = {
276421,
},
["Place False Documents"] = {
276423,
},
["Devouring Thirst"] = {
276424,
401443,
},
["Ping Nightborne"] = {
276430,
},
["Decaying Flesh"] = {
276432,
276434,
319831,
319998,
1261396,
},
["Abyssal Residue"] = {
276440,
},
["Kelsey's Water Walking Boots"] = {
276442,
},
["8.0 Islands - Questgiver - Royston - Volatile Cure-all"] = {
276443,
},
["8.0 Islands - Questgiver - Royston - Key"] = {
276444,
},
["8.0 Islands - Questgiver - Royston - Pickaxe"] = {
276445,
},
["8.0 Islands - Questgiver - Royston - Knife"] = {
276446,
},
["8.0 Islands - Questgiver - Royston - Runestone"] = {
276447,
},
["8.0 Islands - Questgiver - Royston - Shovel"] = {
276448,
},
["8.0 Islands - Questgiver - Royston - Torch"] = {
276449,
},
["8.0 Islands - Questgiver - Aerin - Volatile Cure-all"] = {
276450,
},
["8.0 Islands - Questgiver - Aerin - Generic Aid"] = {
276451,
},
["8.0 Islands - Questgiver - Aerin - Key"] = {
276452,
},
["8.0 Islands - Questgiver - Aerin - Pickaxe"] = {
276453,
},
["8.0 Islands - Questgiver - Aerin - Knife"] = {
276454,
},
["8.0 Islands - Questgiver - Aerin - Runestone"] = {
276455,
},
["8.0 Islands - Questgiver - Aerin - Shovel"] = {
276456,
},
["8.0 Islands - Questgiver - Aerin - Torch"] = {
276457,
},
["8.0 Islands - Questgiver - Arwan - Volatile Cure-all"] = {
276458,
},
["8.0 Islands - Questgiver - Arwan - Generic Aid"] = {
276459,
},
["8.0 Islands - Questgiver - Arwan - Key"] = {
276460,
},
["8.0 Islands - Questgiver - Arwan - Pickaxe"] = {
276461,
},
["8.0 Islands - Questgiver - Arwan - Knife"] = {
276462,
},
["8.0 Islands - Questgiver - Arwan - Runestone"] = {
276463,
},
["8.0 Islands - Questgiver - Arwan - Shovel"] = {
276464,
},
["8.0 Islands - Questgiver - Arwan - Torch"] = {
276465,
},
["8.0 Islands - Questgiver - Brunold - Volatile Cure-all"] = {
276466,
},
["8.0 Islands - Questgiver - Brunold - Generic Aid"] = {
276467,
},
["8.0 Islands - Questgiver - Brunold - Key"] = {
276468,
},
["8.0 Islands - Questgiver - Brunold - Pickaxe"] = {
276469,
},
["8.0 Islands - Questgiver - Brunold - Knife"] = {
276470,
},
["8.0 Islands - Questgiver - Brunold - Runestone"] = {
276471,
},
["8.0 Islands - Questgiver - Brunold - Shovel"] = {
276472,
},
["8.0 Islands - Questgiver - Brunold - Torch"] = {
276473,
},
["8.0 Islands - Questgiver - Burgle - Volatile Cure-all"] = {
276474,
},
["8.0 Islands - Questgiver - Burgle - Generic Aid"] = {
276475,
},
["8.0 Islands - Questgiver - Burgle - Key"] = {
276476,
},
["8.0 Islands - Questgiver - Burgle - Pickaxe"] = {
276477,
},
["8.0 Islands - Questgiver - Burgle - Knife"] = {
276478,
},
["8.0 Islands - Questgiver - Burgle - Runestone"] = {
276479,
},
["8.0 Islands - Questgiver - Burgle - Shovel"] = {
276480,
},
["8.0 Islands - Questgiver - Burgle - Torch"] = {
276481,
},
["8.0 Islands - Questgiver - Deshi - Volatile Cure-all"] = {
276482,
},
["8.0 Islands - Questgiver - Deshi - Generic Aid"] = {
276483,
},
["8.0 Islands - Questgiver - Deshi - Key"] = {
276484,
},
["8.0 Islands - Questgiver - Deshi - Pickaxe"] = {
276485,
},
["8.0 Islands - Questgiver - Deshi - Knife"] = {
276486,
},
["8.0 Islands - Questgiver - Deshi - Runestone"] = {
276487,
},
["8.0 Islands - Questgiver - Deshi - Shovel"] = {
276488,
},
["8.0 Islands - Questgiver - Deshi - Torch"] = {
276489,
},
["8.0 Islands - Questgiver - Flickerwick - Volatile Cure-all"] = {
276490,
},
["8.0 Islands - Questgiver - Flickerwick - Generic Aid"] = {
276491,
},
["8.0 Islands - Questgiver - Flickerwick - Key"] = {
276492,
},
["8.0 Islands - Questgiver - Flickerwick - Pickaxe"] = {
276493,
},
["8.0 Islands - Questgiver - Flickerwick - Knife"] = {
276494,
},
["8.0 Islands - Questgiver - Flickerwick - Runestone"] = {
276495,
},
["8.0 Islands - Questgiver - Flickerwick - Shovel"] = {
276496,
},
["8.0 Islands - Questgiver - Flickerwick - Torch"] = {
276497,
},
["8.0 Islands - Questgiver - Frankie - Volatile Cure-all"] = {
276498,
},
["8.0 Islands - Questgiver - Frankie - Generic Aid"] = {
276499,
},
["8.0 Islands - Questgiver - Frankie - Key"] = {
276500,
},
["8.0 Islands - Questgiver - Frankie - Pickaxe"] = {
276501,
},
["8.0 Islands - Questgiver - Frankie - Knife"] = {
276502,
},
["8.0 Islands - Questgiver - Frankie - Runestone"] = {
276503,
},
["8.0 Islands - Questgiver - Frankie - Shovel"] = {
276504,
},
["8.0 Islands - Questgiver - Frankie - Torch"] = {
276505,
},
["8.0 Islands - Questgiver - Gimzy - Volatile Cure-all"] = {
276506,
},
["8.0 Islands - Questgiver - Gimzy - Generic Aid"] = {
276507,
},
["8.0 Islands - Questgiver - Gimzy - Key"] = {
276508,
},
["8.0 Islands - Questgiver - Gimzy - Pickaxe"] = {
276509,
},
["8.0 Islands - Questgiver - Gimzy - Knife"] = {
276510,
},
["8.0 Islands - Questgiver - Gimzy - Runestone"] = {
276511,
},
["8.0 Islands - Questgiver - Gimzy - Shovel"] = {
276512,
},
["8.0 Islands - Questgiver - Gimzy - Torch"] = {
276513,
},
["8.0 Islands - Questgiver - Gregg - Volatile Cure-all"] = {
276514,
},
["8.0 Islands - Questgiver - Gregg - Generic Aid"] = {
276515,
},
["8.0 Islands - Questgiver - Gregg - Key"] = {
276516,
},
["8.0 Islands - Questgiver - Gregg - Pickaxe"] = {
276517,
},
["8.0 Islands - Questgiver - Gregg - Knife"] = {
276518,
},
["8.0 Islands - Questgiver - Gregg - Runestone"] = {
276519,
},
["8.0 Islands - Questgiver - Gregg - Shovel"] = {
276520,
},
["8.0 Islands - Questgiver - Gregg - Torch"] = {
276521,
},
["Pre-Bridge Visual"] = {
276522,
},
["8.0 Islands - Questgiver - Grubby - Volatile Cure-all"] = {
276523,
},
["8.0 Islands - Questgiver - Grubby - Generic Aid"] = {
276524,
},
["8.0 Islands - Questgiver - Grubby - Key"] = {
276525,
},
["8.0 Islands - Questgiver - Grubby - Pickaxe"] = {
276526,
},
["8.0 Islands - Questgiver - Grubby - Knife"] = {
276527,
},
["8.0 Islands - Questgiver - Grubby - Runestone"] = {
276528,
},
["8.0 Islands - Questgiver - Grubby - Shovel"] = {
276529,
},
["8.0 Islands - Questgiver - Grubby - Torch"] = {
276530,
},
["8.0 Islands - Questgiver - Karyn - Volatile Cure-all"] = {
276531,
},
["8.0 Islands - Questgiver - Karyn - Generic Aid"] = {
276532,
},
["8.0 Islands - Questgiver - Karyn - Key"] = {
276533,
},
["8.0 Islands - Questgiver - Karyn - Pickaxe"] = {
276534,
},
["8.0 Islands - Questgiver - Karyn - Knife"] = {
276535,
},
["8.0 Islands - Questgiver - Karyn - Runestone"] = {
276536,
},
["8.0 Islands - Questgiver - Karyn - Shovel"] = {
276537,
},
["8.0 Islands - Questgiver - Karyn - Torch"] = {
276538,
},
["8.0 Islands - Questgiver - Longpaws - Volatile Cure-all"] = {
276541,
},
["Emergency Glider"] = {
276964,
276967,
},
["8.0 Islands - Questgiver - Longpaws - Generic Aid"] = {
276542,
},
["8.0 Islands - Questgiver - Longpaws - Key"] = {
276543,
},
["8.0 Islands - Questgiver - Longpaws - Pickaxe"] = {
276544,
},
["8.0 Islands - Questgiver - Longpaws - Knife"] = {
276545,
},
["8.0 Islands - Questgiver - Longpaws - Runestone"] = {
276546,
},
["8.0 Islands - Questgiver - Longpaws - Shovel"] = {
276547,
},
["8.0 Islands - Questgiver - Longpaws - Torch"] = {
276548,
},
["8.0 Islands - Questgiver - Manape - Volatile Cure-all"] = {
276549,
},
["8.0 Islands - Questgiver - Manape - Generic Aid"] = {
276550,
},
["8.0 Islands - Questgiver - Manape - Key"] = {
276551,
},
["8.0 Islands - Questgiver - Manape - Pickaxe"] = {
276552,
},
["8.0 Islands - Questgiver - Manape - Knife"] = {
276553,
},
["8.0 Islands - Questgiver - Manape - Runestone"] = {
276554,
},
["8.0 Islands - Questgiver - Manape - Shovel"] = {
276555,
},
["8.0 Islands - Questgiver - Manape - Torch"] = {
276556,
},
["8.0 Islands - Questgiver - Nizhoni - Volatile Cure-all"] = {
276557,
},
["8.0 Islands - Questgiver - Nizhoni - Generic Aid"] = {
276558,
},
["8.0 Islands - Questgiver - Nizhoni - Key"] = {
276559,
},
["8.0 Islands - Questgiver - Nizhoni - Pickaxe"] = {
276560,
},
["8.0 Islands - Questgiver - Nizhoni - Knife"] = {
276561,
},
["8.0 Islands - Questgiver - Nizhoni - Runestone"] = {
276562,
},
["8.0 Islands - Questgiver - Nizhoni - Shovel"] = {
276563,
},
["8.0 Islands - Questgiver - Nizhoni - Torch"] = {
276564,
},
["8.0 Islands - Questgiver - Old Li - Volatile Cure-all"] = {
276565,
},
["8.0 Islands - Questgiver - Old Li - Generic Aid"] = {
276566,
},
["8.0 Islands - Questgiver - Old Li - Key"] = {
276567,
},
["8.0 Islands - Questgiver - Old Li - Pickaxe"] = {
276570,
},
["8.0 Islands - Questgiver - Old Li - Knife"] = {
276571,
},
["8.0 Islands - Questgiver - Old Li - Runestone"] = {
276572,
},
["8.0 Islands - Questgiver - Old Li - Shovel"] = {
276573,
},
["8.0 Islands - Questgiver - Old Li - Torch"] = {
276574,
},
["8.0 Islands - Questgiver - Spooner - Volatile Cure-all"] = {
276575,
},
["8.0 Islands - Questgiver - Spooner - Generic Aid"] = {
276576,
},
["8.0 Islands - Questgiver - Spooner - Key"] = {
276577,
},
["8.0 Islands - Questgiver - Spooner - Pickaxe"] = {
276578,
},
["8.0 Islands - Questgiver - Spooner - Knife"] = {
276579,
},
["8.0 Islands - Questgiver - Spooner - Runestone"] = {
276580,
},
["8.0 Islands - Questgiver - Spooner - Shovel"] = {
276581,
},
["8.0 Islands - Questgiver - Spooner - Torch"] = {
276582,
},
["8.0 Islands - Questgiver - Sylvester - Volatile Cure-all"] = {
276583,
},
["8.0 Islands - Questgiver - Sylvester - Generic Aid"] = {
276584,
},
["8.0 Islands - Questgiver - Sylvester - Key"] = {
276585,
},
["8.0 Islands - Questgiver - Sylvester - Pickaxe"] = {
276586,
},
["8.0 Islands - Questgiver - Sylvester - Knife"] = {
276587,
},
["8.0 Islands - Questgiver - Sylvester - Runestone"] = {
276588,
},
["8.0 Islands - Questgiver - Sylvester - Shovel"] = {
276589,
},
["8.0 Islands - Questgiver - Sylvester - Torch"] = {
276590,
},
["8.0 Islands - Questgiver - Taz'anga - Volatile Cure-all"] = {
276591,
},
["8.0 Islands - Questgiver - Taz'anga - Generic Aid"] = {
276592,
},
["8.0 Islands - Questgiver - Taz'anga - Key"] = {
276593,
},
["8.0 Islands - Questgiver - Taz'anga - Pickaxe"] = {
276594,
},
["8.0 Islands - Questgiver - Taz'anga - Knife"] = {
276595,
},
["8.0 Islands - Questgiver - Taz'anga - Runestone"] = {
276596,
},
["8.0 Islands - Questgiver - Taz'anga - Shovel"] = {
276597,
},
["8.0 Islands - Questgiver - Taz'anga - Torch"] = {
276598,
},
["8.0 Islands - Questgiver - Tinny - Volatile Cure-all"] = {
276599,
},
["8.0 Islands - Questgiver - Tinny - Generic Aid"] = {
276600,
},
["8.0 Islands - Questgiver - Tinny - Key"] = {
276601,
},
["8.0 Islands - Questgiver - Tinny - Pickaxe"] = {
276602,
},
["8.0 Islands - Questgiver - Tinny - Knife"] = {
276603,
},
["8.0 Islands - Questgiver - Tinny - Runestone"] = {
276604,
},
["8.0 Islands - Questgiver - Tinny - Shovel"] = {
276605,
},
["8.0 Islands - Questgiver - Tinny - Torch"] = {
276606,
},
["8.0 Islands - Questgiver - Tweets - Volatile Cure-all"] = {
276607,
},
["8.0 Islands - Questgiver - Tweets - Generic Aid"] = {
276608,
},
["8.0 Islands - Questgiver - Tweets - Key"] = {
276609,
},
["8.0 Islands - Questgiver - Tweets - Pickaxe"] = {
276610,
},
["8.0 Islands - Questgiver - Tweets - Knife"] = {
276611,
},
["8.0 Islands - Questgiver - Tweets - Runestone"] = {
276612,
},
["8.0 Islands - Questgiver - Tweets - Shovel"] = {
276613,
},
["8.0 Islands - Questgiver - Tweets - Torch"] = {
276614,
},
["8.0 Islands - Questgiver - Two-Socks - Volatile Cure-all"] = {
276615,
},
["8.0 Islands - Questgiver - Two-Socks - Generic Aid"] = {
276616,
},
["8.0 Islands - Questgiver - Two-Socks - Key"] = {
276617,
},
["8.0 Islands - Questgiver - Two-Socks - Pickaxe"] = {
276618,
},
["8.0 Islands - Questgiver - Two-Socks - Knife"] = {
276619,
},
["8.0 Islands - Questgiver - Two-Socks - Runestone"] = {
276620,
},
["8.0 Islands - Questgiver - Two-Socks - Shovel"] = {
276621,
},
["8.0 Islands - Questgiver - Two-Socks - Torch"] = {
276622,
},
["8.0 Islands - Questgiver - Valero - Volatile Cure-all"] = {
276623,
},
["8.0 Islands - Questgiver - Valero - Generic Aid"] = {
276624,
},
["8.0 Islands - Questgiver - Valero - Key"] = {
276625,
},
["8.0 Islands - Questgiver - Valero - Pickaxe"] = {
276626,
},
["8.0 Islands - Questgiver - Valero - Knife"] = {
276627,
},
["8.0 Islands - Questgiver - Valero - Runestone"] = {
276628,
},
["8.0 Islands - Questgiver - Valero - Shovel"] = {
276629,
},
["8.0 Islands - Questgiver - Valero - Torch"] = {
276630,
},
["8.0 Islands - Questgiver - Vizio - Volatile Cure-all"] = {
276631,
},
["8.0 Islands - Questgiver - Vizio - Generic Aid"] = {
276632,
},
["8.0 Islands - Questgiver - Vizio - Key"] = {
276633,
},
["8.0 Islands - Questgiver - Vizio - Pickaxe"] = {
276634,
},
["8.0 Islands - Questgiver - Vizio - Knife"] = {
276635,
},
["8.0 Islands - Questgiver - Vizio - Runestone"] = {
276636,
},
["8.0 Islands - Questgiver - Vizio - Shovel"] = {
276637,
},
["8.0 Islands - Questgiver - Vizio - Torch"] = {
276638,
},
["Alliance Intro Convo"] = {
276639,
},
["8.0 Islands - Questgiver - Yuke - Volatile Cure-all"] = {
276640,
},
["8.0 Islands - Questgiver - Yuke - Generic Aid"] = {
276641,
},
["8.0 Islands - Questgiver - Yuke - Key"] = {
276642,
},
["8.0 Islands - Questgiver - Yuke - Pickaxe"] = {
276643,
},
["8.0 Islands - Questgiver - Yuke - Knife"] = {
276644,
},
["8.0 Islands - Questgiver - Yuke - Runestone"] = {
276645,
},
["8.0 Islands - Questgiver - Yuke - Shovel"] = {
276646,
},
["8.0 Islands - Questgiver - Yuke - Torch"] = {
276647,
},
["Test Override"] = {
276649,
},
["Alliance Boss 01 Defeated Convo"] = {
276650,
},
["Alliance Boss 02 Approach Convo"] = {
276651,
},
["Alliance Boss 02 Defeated Convo"] = {
276652,
},
["Remove Abyssal Residue"] = {
276654,
},
["Bonds of Blood"] = {
276655,
276667,
277162,
},
["Alliance Boss 03 Approach Convo"] = {
276656,
},
["Stromgarde Bombardment"] = {
276658,
276715,
276718,
},
["Blood Recall"] = {
276659,
},
["Alliance Boss 03 Defeated Convo"] = {
276660,
281342,
281353,
},
["Alliance Boss 04 Approach Convo"] = {
276665,
},
["Alliance Boss 04 Defeated Convo 01"] = {
276666,
},
["Unleashed Shadow"] = {
276672,
332668,
332936,
341590,
},
["Has Stormsurge"] = {
276673,
281450,
281454,
},
["Gather Storm"] = {
276674,
},
["Flask of Invisibility"] = {
276676,
276702,
},
["Squid on me Explodes"] = {
276678,
},
["Dispel Stealth"] = {
276679,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Alliance"] = {
276681,
},
["8.0 Missions - Troop Unlock - Destroy item Creator - Horde"] = {
276682,
},
["The Bloodied Glaive of Vol'jin"] = {
276686,
},
["Purify Fallhaven Citizens"] = {
276687,
},
["Creating Void Rift"] = {
276689,
},
["Kneel and Water Heal"] = {
276690,
},
["Blood-Curdling Roar"] = {
276691,
},
["Clearing the Fog"] = {
276693,
},
["Bounds"] = {
276697,
281859,
},
["Swiftwing Ride"] = {
276700,
278321,
},
["Pa'ku Laughs"] = {
276703,
},
["Checkpoints"] = {
276705,
},
["Ping Dark Iron"] = {
276708,
},
["Celebrate"] = {
276711,
423788,
423790,
},
["Cosmetic - Alpha State 15% With Stealth"] = {
276713,
279802,
1282379,
},
["Swiftwing - Exit Vehicle"] = {
276714,
},
["No Phase"] = {
276723,
},
["Inert"] = {
276725,
314838,
319522,
398267,
401329,
404657,
},
["Horde Intro Convo"] = {
276730,
},
["Horde Boss 01 Approach Convo"] = {
276731,
},
["Horde Boss 01 Defeated Convo"] = {
276732,
},
["Horde Boss 02 Approach Convo"] = {
276733,
},
["Horde Boss 02 Defeated Convo"] = {
276734,
},
["Horde Boss 03 Approach Convo"] = {
276736,
},
["Horde Boss 03 Defeated Convo"] = {
276737,
},
["Horde Boss 04 Approach Convo"] = {
276738,
},
["Horde Boss 04 Defeated Convo"] = {
276739,
},
["Teleport to the Great Sea"] = {
276740,
},
["Titanic Rage"] = {
276749,
394329,
},
["Summon Swiftwing"] = {
276752,
277452,
278338,
279726,
},
["Ping Self - 1. Intro"] = {
276753,
},
["Swing at Monkey"] = {
276757,
},
["Swing at Monkeys"] = {
276758,
},
["Setting Loose"] = {
276760,
},
["Lava Storm"] = {
276762,
276763,
276765,
408492,
408493,
408494,
408495,
408562,
408581,
408583,
408585,
},
["Consumed Void"] = {
276768,
472765,
1228003,
1322634,
1322635,
},
["Demolish Barrier"] = {
276769,
},
["Let's Chat"] = {
276770,
},
["Merciless Launch to Player"] = {
276778,
},
["Summon Falstad"] = {
276782,
},
["Parasitic Attachment"] = {
276784,
},
["Summon Pirate Combatant"] = {
276786,
},
["Arcing Discharge"] = {
276791,
276794,
276795,
276825,
276829,
276833,
276834,
276836,
},
["Summon Gryphon Rider 1"] = {
276792,
},
["Pull it off"] = {
276797,
336795,
393514,
},
["Summon Gryphon Rider 2"] = {
276798,
},
["Summon Gryphon Rider 3"] = {
276800,
},
["Summon Gryphon Rider 4"] = {
276802,
},
["Crude Boomerang"] = {
276804,
276810,
},
["Gloomspore Shroom"] = {
276805,
276814,
},
["Stoutthistle"] = {
276806,
276813,
},
["Crude Net"] = {
276807,
276811,
},
["Heavy Boulder"] = {
276808,
276812,
},
["Crude Spear"] = {
276809,
276815,
},
["Deep Water"] = {
276816,
313173,
313186,
313187,
313190,
},
["Generic Ping to Self"] = {
276818,
336798,
342313,
372251,
372252,
372253,
372255,
1244495,
},
["Headlamp Off"] = {
276819,
287239,
},
["Swiftwing Abilities - Empty"] = {
276820,
},
["Headlamp"] = {
276821,
287238,
},
["Head to the Goal"] = {
276822,
},
["Kill Credit: Tap List"] = {
276823,
},
["POW-R Amp Platform Visual Passive"] = {
276828,
},
["Return to Boralus"] = {
276830,
278273,
},
["Riding Eagle"] = {
276831,
276910,
},
["Ping Lordaeron Scenario RP (Child)"] = {
276832,
},
["Gnomish Stealth Parachute"] = {
276835,
},
["Army of the Damned"] = {
276837,
317776,
1242294,
},
["Emergency Parachute"] = {
276838,
339156,
},
["Silvered Weapons"] = {
276840,
276846,
276852,
},
["Swiftwing Abilities - Go to Crimson Squall"] = {
276841,
},
["Swiftwing Abilities - Return + Drops"] = {
276842,
},
["Swiftwing Abilities - Bombing Run"] = {
276844,
},
["Alliance World Quest #2 Intro Convo"] = {
276845,
},
["Horde World Quest #2 Intro Convo"] = {
276847,
},
["Alliance World Quest #2 Outro Convo"] = {
276848,
},
["Horde World Quest #2 Outro Convo"] = {
276849,
},
["Robo Goblin Defense"] = {
276851,
},
["Ping Genn and Katherine, Suggest Flynn"] = {
276856,
},
["Harvest Thresher"] = {
276858,
281384,
},
["Tome of Silver and Ash"] = {
276859,
276891,
},
["Mega Bomb"] = {
276860,
},
["Crashing Oblivion"] = {
276863,
},
["Alliance World Quest #1 Intro Convo"] = {
276864,
},
["Alliance World Quest #1 Outro Convo"] = {
276865,
},
["Horde World Quest #1 Intro Convo"] = {
276866,
},
["Horde World Quest #1 Outro Convo"] = {
276867,
},
["Alliance World Quest #3 Intro Convo"] = {
276869,
},
["Alliance World Quest #3 Outro Convo"] = {
276870,
},
["Horde World Quest #3 Intro Convo"] = {
276872,
},
["Horde World Quest #3 Outro Convo"] = {
276874,
},
["Inquisitor's Vigor"] = {
276880,
277080,
},
["Add 2000 Rep"] = {
276881,
},
["Add 1000 Rep"] = {
276883,
},
["Add 100 Rep"] = {
276885,
},
["Add 200 Rep"] = {
276886,
},
["Amber Bolt"] = {
276892,
304376,
313630,
313680,
},
["Summon Zelling"] = {
276895,
284460,
},
["Zelling is Near"] = {
276897,
},
["Living Weapon"] = {
276905,
276912,
276922,
},
["Is Underwater"] = {
276916,
},
["Is On A Boat"] = {
276918,
},
["Strained"] = {
276919,
},
["Summon Swiftwing - Extra Action Button"] = {
276920,
},
["Veiled Barrier"] = {
276924,
},
["Big Bug Bombs"] = {
276928,
},
["Signal Falstad"] = {
276935,
},
["Sanguine Burst"] = {
276936,
276938,
276958,
},
["Sadistic"] = {
276939,
},
["Ride Swiftwing - Player (Reverse Cast)"] = {
276942,
},
["Lost Cause"] = {
276943,
},
["Devour Existence"] = {
276944,
},
["Create Canteen"] = {
276947,
},
["Can't See Halford"] = {
276949,
},
["Cancel Can't See Halford"] = {
276951,
},
["Create Empty Canteen"] = {
276952,
},
["Frozen in Terror"] = {
276953,
},
["Delete Canteen"] = {
276956,
},
["Cannon Barrage w/ Shot FX"] = {
276960,
},
["Fade to Blood"] = {
276962,
},
["Surging Confidence"] = {
276969,
},
["Mystical Flask"] = {
276970,
},
["Mystical Cauldron"] = {
276971,
276972,
276975,
276976,
276977,
},
["Ping Self - 2. Before Shandris Leaves"] = {
276978,
},
["Ritual of Unlocking"] = {
276980,
},
["Chest Exclusion Aura"] = {
276981,
},
["Swiftwing Abilities - Empty (Cancel)"] = {
276982,
},
["Chest Exclusion Aura Cancel"] = {
276987,
},
["Clarity"] = {
276989,
349029,
1216178,
},
["Chest Exclusion Aura Cancel and Update"] = {
276990,
},
["Bursting Boil"] = {
276994,
277005,
277007,
277092,
277094,
},
["Indicator Aura"] = {
277002,
},
["The Stage is Set"] = {
277013,
},
["The Banshee's Wail"] = {
277018,
},
["Swiftwing Abilities - Go To Banshee's Wail"] = {
277019,
},
["Swiftwing Abilities - Escort (Cancel)"] = {
277021,
},
["Boost 2.0 [Priest|Discipline] - On Atonement Heal"] = {
277024,
},
["Water Trail (Cosmetic)"] = {
277028,
},
["Boost 2.0 [All] - Pause Health Regen"] = {
277029,
},
["Cancel Chair Aura"] = {
277033,
},
["Strain"] = {
277034,
},
["Brackish Volley"] = {
277042,
},
["Corrupting Gaze"] = {
277047,
454006,
},
["See Dark Iron Dwarves Running In"] = {
277051,
},
["Ping Self - 3. Need Banshee's Wail"] = {
277052,
},
["Summon Halford Wyrmbane"] = {
277053,
277054,
},
["Nether Winds"] = {
277055,
381585,
},
["Summon Bursting Boil"] = {
277057,
277071,
},
["Cancel Ping Halford Aura"] = {
277067,
},
["Can't See Halford at Lower Decks"] = {
277068,
},
["Speed Trail (Cosmetic)"] = {
277078,
277687,
},
["Reaping"] = {
277079,
377514,
1235261,
1242654,
1244519,
},
["Ping Katherine, RP"] = {
277095,
},
["Cosmetic - Reciting a Spell"] = {
277096,
433541,
},
["Sticky Stomp"] = {
277109,
387481,
},
["Carp Water Validate"] = {
277110,
},
["Spinal Strike"] = {
277114,
},
["Rot Slime Cosmetic"] = {
277117,
},
["Living Infection"] = {
277120,
277121,
277128,
277130,
277131,
277132,
277133,
277140,
},
["Offer Abhorrent Essence"] = {
277122,
},
["Portal: Stranglethorn"] = {
277125,
},
["Portal: Howling Fjord"] = {
277126,
},
["Deep Sea Diving"] = {
277129,
279891,
},
["Descent Anim Replacement"] = {
277136,
},
["Seeping Rot"] = {
277147,
277148,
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
["Whispering Darkness"] = {
277150,
277165,
436257,
436985,
441345,
443971,
464995,
},
["Cosmetic - Corrupting the Waters"] = {
277156,
},
["Cancel Halford Summon"] = {
277159,
},
["Ping Zul Loyalist"] = {
277160,
284337,
},
["Fetid Mist"] = {
277167,
},
["Dismount and Teleport"] = {
277168,
277172,
277174,
277184,
},
["Corrupting"] = {
277169,
277170,
294262,
294263,
294273,
299674,
},
["Ride Old K'zlotech (Force Cast 05)"] = {
277178,
},
["Ping Flynn and Taelia, RP"] = {
277180,
},
["Gladiator's Insignia"] = {
277181,
277182,
345229,
345230,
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
["Wild Hammer"] = {
277188,
},
["Radiant Nova"] = {
277195,
430218,
430224,
430226,
},
["Ping Orphan"] = {
277200,
},
["Cance Flask of Invisibility"] = {
277205,
},
["Wildbend River"] = {
277212,
},
["Mista Nice Abandon"] = {
277213,
},
["Set Vignette Icon"] = {
277217,
277222,
},
["Spellfrost Bolt"] = {
277218,
},
["Living Infection Death Cosmetic"] = {
277219,
},
["Living Infection Self Damage"] = {
277220,
},
["Spellstrike"] = {
277221,
},
["Biolumi-Nuisance"] = {
277227,
},
["Claimed by Corruption"] = {
277232,
},
["Blood Orb Jump Charge"] = {
277240,
},
["Sturdy Diving Helm"] = {
277241,
279190,
},
["Symbiote of G'huun"] = {
277242,
277261,
277264,
277566,
},
["Summon Pursuit 2"] = {
277243,
},
["Tell Player to Summon Pursuit"] = {
277244,
},
["Corrupting Splash"] = {
277245,
},
["Nazmir Raid Blood Orb Cosmetic Visual"] = {
277246,
},
["Corrupting Bolt"] = {
277250,
364649,
404904,
404905,
},
["Azerite Slugs"] = {
277251,
277252,
280610,
280611,
288142,
288143,
},
["Summon Pike & Taelia"] = {
277256,
277257,
277263,
},
["Explosion 1"] = {
277258,
},
["Explosion 2"] = {
277262,
},
["Explosion 3"] = {
277265,
},
["Final Conversation"] = {
277266,
},
["Explosion 4"] = {
277267,
},
["Remove Strain"] = {
277268,
},
["Chapter 2"] = {
277270,
},
["Shadowy Destruction"] = {
277274,
277275,
317545,
317546,
},
["Natural Destruction"] = {
277276,
277277,
},
["Solar Destruction"] = {
277278,
277279,
},
["Arcanetic Destruction"] = {
277280,
277281,
},
["Lean on Garden Scythe"] = {
277283,
},
["Improvised Explosive"] = {
277289,
},
["Rusted Shiv"] = {
277301,
},
["Bouncing Hammer"] = {
277305,
},
["Spellblood Bolt"] = {
277308,
},
["Ground Cracker"] = {
277310,
277311,
289585,
289586,
},
["Ping Undead Refugee RP (Bank)"] = {
277313,
},
["Blocker: Do Not Spawn Additional Deckhands For Me Yet"] = {
277314,
},
["Spawn Deckhand For Me"] = {
277316,
},
["Give Blocker Aura to Tap List"] = {
277330,
277928,
},
["Yellow Glow"] = {
277331,
},
["Ping Undead Refugee RP (Auction House)"] = {
277333,
},
["Dead Cosmetic"] = {
277337,
},
["Hunted by the Crew"] = {
277341,
},
["Relief"] = {
277343,
},
["Minor Azerite Burst"] = {
277344,
},
["Ping Undead Refugee RP (Cleft of Shadows)"] = {
277346,
},
["Whirling Venom"] = {
277347,
},
["Examine the Books"] = {
277348,
},
["Ping Undead Refugee RP (Valley of Spirits)"] = {
277349,
},
["Summon Poodad"] = {
277360,
},
["Spellstorm Breath"] = {
277361,
},
["Personal Anchor"] = {
277362,
277406,
277425,
},
["Empowered Subjugation"] = {
277365,
},
["Trap Triggered"] = {
277367,
317716,
317718,
317721,
317724,
317726,
317728,
319446,
354273,
},
["Drag Dust"] = {
277372,
},
["Ride Trap - Demon Creator (Reverse Cast)"] = {
277374,
},
["Trap - Ride"] = {
277377,
},
["Quest Cleared"] = {
277378,
277379,
277381,
277382,
},
["Azerite Bomb"] = {
277387,
277390,
277686,
277946,
281161,
},
["Summon Geya'rah"] = {
277388,
277389,
},
["Spellcrash"] = {
277391,
},
["Shadowbinding Arrows"] = {
277392,
},
["Seeking Charge"] = {
277397,
277403,
277404,
277405,
},
["Summon Pursuit 1"] = {
277398,
},
["Azerite Missile Absorb"] = {
277401,
278690,
278701,
287807,
},
["Azerite Missile Absorption"] = {
277408,
277410,
277411,
278740,
278741,
278745,
278749,
278750,
278762,
278763,
280430,
280451,
},
["Impaling Azerite Quills"] = {
277414,
277417,
},
["Zenbaro's Note"] = {
277416,
},
["Ping Wartime Cities RP (Father/Son)"] = {
277420,
},
["Trapped! (Cancel)"] = {
277421,
},
["Volatile Rum Volley"] = {
277422,
277423,
277426,
},
["Hunter Toxin"] = {
277424,
277431,
},
["Safety Override"] = {
277439,
},
["Azerite Shot"] = {
277441,
299723,
},
["Shade of Gorak Tul"] = {
277443,
},
["Summon Bunny Trap"] = {
277444,
},
["Rebellion"] = {
277447,
},
["Azerite Artillery"] = {
277450,
277465,
},
["Overtime!"] = {
277451,
1213139,
1213656,
},
["Summon Bounty Object"] = {
277453,
277456,
},
["Baa'l"] = {
277461,
278060,
278061,
},
["Hero's Bane"] = {
277463,
},
["Produce Air"] = {
277467,
},
["Micromanagement"] = {
277472,
},
["Meat Smash"] = {
277475,
277477,
},
["Severance"] = {
277476,
1266946,
1274455,
1275057,
1275429,
1275539,
1276173,
1276202,
1286897,
},
["Thrashing Leap"] = {
277478,
277487,
1239651,
1239652,
},
["Acceleration Rune"] = {
277484,
277485,
},
["Unstable Growth"] = {
277488,
277492,
277493,
277494,
277503,
277555,
},
["Credit - Speak to Ulfar"] = {
277489,
},
["Credit - Ulfar Defended"] = {
277490,
},
["Crippling Strike"] = {
277491,
},
["Thrashing"] = {
277501,
277507,
1239653,
1239659,
},
["Ping Self - 4. Rescue Trapped Player"] = {
277502,
},
["Summon Falstad (Rescue)"] = {
277504,
},
["Teleport to Great Sea"] = {
277510,
},
["Final Scene"] = {
277512,
},
["Surprise Smash"] = {
277515,
},
["Waycrest's Legacy"] = {
277522,
},
["Touching Wings"] = {
277531,
},
["Vig'Goth's Wrath"] = {
277537,
},
["8.0 Raid - Uldir - Push Loot - Boss 02"] = {
277539,
},
["Conversation - Hammer Throw"] = {
277543,
},
["Light the Fuse!"] = {
277544,
277549,
277550,
277552,
289587,
289588,
289591,
289592,
},
["Administer Remedy"] = {
277546,
},
["Ensemble: Vestments of the Tidesages"] = {
277554,
311272,
},
["Large Add Warp In Cosmetic"] = {
277557,
},
["Alchemical Exhaustion"] = {
277558,
},
["Boss Warp In Cosmetic"] = {
277559,
},
["Ping Brother Pike to move"] = {
277561,
},
["Landing Boat"] = {
277563,
},
["Cosmetic - Stun Permanent (Freeze Anim - other, Do Not Face)"] = {
277565,
},
["Bloodthirsty Rend"] = {
277569,
},
["Vrykul Male Shield"] = {
277570,
449827,
},
["Haw'li's Chili"] = {
277572,
},
["Murderous Volley"] = {
277577,
277579,
},
["Mind Meld"] = {
277582,
},
["Chili Burns"] = {
277583,
},
["Sanguine Expulsion"] = {
277589,
277590,
},
["Quaking Stomp"] = {
277599,
277734,
295741,
295742,
365961,
},
["Unearthing"] = {
277606,
294479,
},
["Push Runestone"] = {
277609,
},
["Serpent Barrage"] = {
277611,
},
["Water Wall (Caster Only)"] = {
277612,
},
["Knock"] = {
277615,
1254510,
},
["Grapplehammer Blast"] = {
277617,
},
["Kill Credit: Defend Spies"] = {
277619,
277620,
},
["Axe You a Question"] = {
277622,
277627,
277629,
277707,
277709,
},
["Ping Brother Pike 09/10 Quest Accept RP"] = {
277624,
},
["Burn Wood"] = {
277628,
},
["Spellblood Nova"] = {
277633,
},
["Cobra's Bite"] = {
277634,
277635,
277916,
},
["Brace for Impact"] = {
277636,
278122,
278124,
},
["Infinite Fury"] = {
277638,
278130,
278134,
413622,
413623,
},
["Seismic Wave"] = {
277639,
278495,
278497,
278506,
358970,
425027,
},
["Powerful Placeholder"] = {
277641,
},
["Crashing Chaos"] = {
277644,
277705,
277706,
387355,
387356,
417234,
417282,
},
["Steady Aim"] = {
277651,
277957,
277959,
},
["Blur of Talons"] = {
277653,
277966,
277969,
},
["Trailing Embers"] = {
277656,
277700,
277703,
},
["Overflowing Shores"] = {
277658,
278077,
278095,
383222,
383223,
},
["Cancel Conversations"] = {
277662,
},
["Tunnel of Ice"] = {
277663,
277902,
277904,
},
["Niuzao's Blessing"] = {
277665,
278535,
},
["Ancestral Resonance"] = {
277666,
277926,
277942,
277943,
},
["Burst of Life"] = {
277667,
278564,
286276,
287472,
399226,
399230,
},
["Cancel Conversation"] = {
277668,
278199,
278203,
278393,
279590,
280369,
280370,
280371,
280452,
280942,
281418,
299913,
316827,
318202,
320642,
335397,
337177,
339271,
339496,
345174,
348222,
349051,
349205,
353941,
367242,
411291,
411295,
414472,
419702,
428462,
428463,
428602,
464608,
466104,
1241469,
1246842,
1265379,
},
["Swift Roundhouse"] = {
277669,
278707,
278710,
},
["Drown the Past"] = {
277670,
277924,
281255,
},
["Synapse Shock"] = {
277671,
277958,
277960,
},
["Summoned NPC for Ritual"] = {
277672,
},
["Perforate"] = {
277673,
277719,
277720,
},
["Radiant Incandescence"] = {
277674,
278138,
278142,
278145,
278147,
},
["Judicious Defense"] = {
277675,
278573,
278574,
278642,
},
["Brigand's Blitz"] = {
277676,
277723,
277724,
277725,
},
["Void Tentacle Cosmetic Base"] = {
277677,
},
["Divine Right"] = {
277678,
278519,
278523,
},
["Gift of Forgiveness"] = {
277680,
},
["Everlasting Light"] = {
277681,
1249233,
},
["Spiteful Apparitions"] = {
277682,
},
["MOTHER Trash Start"] = {
277688,
},
["Bell Toll"] = {
277689,
281716,
},
["MOTHER Trash End"] = {
277690,
},
["Pre Faceless Devourer"] = {
277691,
277693,
},
["Pre Zul"] = {
277692,
277694,
},
["Pre Disc Boss Intro"] = {
277696,
},
["Pre Disc Boss Cats Intro"] = {
277697,
},
["Pre Disc Boss Selfies"] = {
277698,
},
["Pre Blood Elemental"] = {
277699,
},
["Iron Lightseeker"] = {
277704,
},
["Swiftwing Abilities - Start Bombing Run"] = {
277710,
},
["Ritual Garb"] = {
277712,
},
["Waterskin"] = {
277713,
},
["Swiftwing Abilities - Bombing Run (Cancel Both)"] = {
277716,
},
["Ping Self - 5. Need Bombing Run"] = {
277718,
},
["Ping Self - 6. Do Default Path"] = {
277722,
},
["Lost Sailor Visual"] = {
277736,
},
["Cosmetic - Hold Tray"] = {
277738,
},
["Stormwind Hearthstone"] = {
277745,
},
["Mother Override Display Power"] = {
277746,
306226,
},
["Arcanist's Shroud"] = {
277748,
},
["Light on the Waters"] = {
277749,
278064,
},
["Maybe Not So Bad After All"] = {
277753,
},
["Dragonreaver's Will"] = {
277755,
277756,
},
["Kill Credit: Crimson Gale Fire"] = {
277761,
},
["Large Fire (Cosmetic)"] = {
277763,
281157,
},
["Small Fire (Cosmetic)"] = {
277766,
},
["Will of G'huun"] = {
277768,
277770,
},
["Smoldering Fire (Cosmetic)"] = {
277771,
},
["Leonine Aspect"] = {
277773,
},
["Primordial Ooze"] = {
277775,
},
["Accipitrene Aspect"] = {
277776,
},
["Theropodan Aspect"] = {
277777,
},
["Paw Swipe"] = {
277794,
},
["End Bombing Run - Go to Crimson Gale"] = {
277798,
},
["Roar of the Pride"] = {
277799,
},
["Congealed Plague"] = {
277808,
277809,
277810,
},
["Send Event - Shandris Runs Into Cabin"] = {
277815,
},
["Vessel of G'huun"] = {
277816,
},
["Savage Blades"] = {
277817,
277818,
},
["Arctic Orb"] = {
277824,
277825,
},
["Rimed Daggers"] = {
277829,
277862,
},
["Antivenom"] = {
277863,
},
["Knife"] = {
277866,
279413,
282785,
},
["Icy Venom"] = {
277870,
388304,
},
["Valero"] = {
277873,
},
["Brunold"] = {
277874,
},
["Aerin"] = {
277875,
},
["Spooner"] = {
277876,
},
["Royston"] = {
277877,
},
["Tinny"] = {
277878,
},
["Tweets"] = {
277879,
},
["Gimzy"] = {
277880,
},
["Frankie"] = {
277881,
},
["TwoSocks"] = {
277882,
},
["Karyn"] = {
277883,
},
["Grubby"] = {
277885,
334145,
},
["Sylvester"] = {
277886,
},
["Deshi"] = {
277887,
},
["Flickerwick"] = {
277888,
},
["Burgle"] = {
277889,
},
["Vizio"] = {
277890,
},
["Gregg"] = {
277891,
},
["Old Li"] = {
277892,
},
["Yuke"] = {
277893,
},
["Longpaws"] = {
277894,
},
["Nizhoni"] = {
277895,
},
["Taz'anga"] = {
277896,
},
["Manape"] = {
277897,
},
["Arwan"] = {
277898,
},
["Increased Auto Attack Crit"] = {
277903,
},
["Lenience's Reward"] = {
277906,
},
["Leash Zone"] = {
277908,
277919,
},
["Summon Siege Engine"] = {
277910,
279618,
303496,
},
["Drenching Cleave"] = {
277917,
},
["Carry Azerite Chuck"] = {
277918,
279668,
279682,
},
["War Supply Chest Looted Credit"] = {
277923,
},
["Shuriken Tornado"] = {
277925,
1264764,
},
["Blocker: Do Not Spawn Additional Vampires For Me Yet"] = {
277927,
},
["8.0 Stormsong - Aura [DNT] - 00 - (MDE)"] = {
277929,
},
["Fettered Sea Jelly"] = {
277930,
},
["Turtle Soup Pot"] = {
277931,
},
["8.0 Stormsong - Aura [DNT] - 03 - (MDE)"] = {
277932,
},
["8.0 Carry Two Rag Dolls"] = {
277933,
},
["Sabertron Activate"] = {
277934,
},
["8.0 Stormsong - AOE Effect [DNT] - 01- (MDE)"] = {
277935,
},
["Soap Bubbles"] = {
277936,
390894,
},
["8.0 Stormsong - AOE Effect [DNT] - 03- (MDE)"] = {
277937,
},
["Rag Dolls"] = {
277940,
},
["8.0 Carry Crab Trap"] = {
277941,
},
["Galeheart"] = {
277945,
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
["Unbearable Burden"] = {
277971,
},
["Murky Bolt"] = {
277974,
},
["Murky Bolt Volley"] = {
277975,
},
["Viral Burst"] = {
277977,
},
["Disc Boss Achievement Tester"] = {
277978,
277979,
277988,
},
["Venomous Curse"] = {
277981,
},
["Drop of Blood"] = {
277982,
278059,
},
["Cosmetic - Blood Channel (Breakable)"] = {
277983,
},
["Summon Achievement Yogg-Saron Puzzle Box"] = {
277987,
},
["Poisonous Fan"] = {
277991,
},
["Summon San'layn"] = {
277993,
},
["Noxious Cleave"] = {
277996,
289650,
323623,
343353,
},
["Power Overload"] = {
277997,
278008,
302197,
302201,
302204,
389179,
},
["Activate Puzzle Box of Yogg-Saron"] = {
278000,
278001,
},
["Award Fetid Devourer Achievement"] = {
278002,
},
["Fetid Devourer Achievement Checker"] = {
278003,
},
["Hunted by the San'layn"] = {
278004,
},
["Send Event: Galeheart Arrives"] = {
278005,
},
["Light on the Waters, ping RP"] = {
278011,
},
["Cosmetic - Combat Dummy Pirate Hat"] = {
278013,
},
["Cancel Aura: Hide Player Scene"] = {
278015,
},
["Ritual Garb Cancel"] = {
278016,
},
["Live-Wired Servo Arm"] = {
278017,
278018,
},
["Override Display Power"] = {
278021,
279748,
279749,
310957,
310958,
317552,
324062,
324185,
327013,
391554,
394104,
407698,
},
["Remove Helmet"] = {
278025,
},
["Rune 01 Activated"] = {
278030,
402879,
},
["Rune 02 Activated"] = {
278031,
402878,
},
["Cosmetic - Raider Dummy Pirate Hat"] = {
278032,
},
["Rune 03 Activated"] = {
278033,
402882,
},
["Rune 04 Activated"] = {
278034,
402880,
},
["8.0 Carry Cannonball New Anim"] = {
278036,
},
["Boat to Fate's End"] = {
278041,
},
["Magni's Repel"] = {
278042,
435178,
},
["Credit - Effigy Placed"] = {
278043,
},
["Lightbound Arrival"] = {
278046,
},
["Death Catch-All"] = {
278050,
278051,
},
["Bloodshaping"] = {
278053,
},
["Actionset"] = {
278054,
},
["Charged Bloodshaper's Orb"] = {
278055,
},
["Volatile Blood Explosion"] = {
278057,
},
["Rocket Boots"] = {
278058,
278069,
291588,
292586,
456028,
457424,
},
["Titanic Momentum"] = {
278067,
},
["Titanic Overcharge"] = {
278070,
},
["Dreven Personal Phase"] = {
278071,
},
["Lightning Bite"] = {
278072,
1290797,
1308838,
},
["Rune 01 State Toggle"] = {
278073,
},
["Share the Burden"] = {
278075,
},
["Mutating Antibodies Inoculation"] = {
278081,
},
["Rune 02 State Toggle"] = {
278083,
},
["Rune 03 State Toggle"] = {
278084,
},
["Rune 04 State Toggle"] = {
278085,
},
["Mutating Antibodies"] = {
278086,
278102,
},
["Mutating Antibody"] = {
278088,
},
["TEST - Always Clear Sky - Debug Mode"] = {
278091,
},
["Knife Toss"] = {
278092,
278093,
278096,
328969,
},
["Runic Backlash"] = {
278094,
402884,
},
["Credit - Activated First Rune"] = {
278097,
},
["Credit - Puzzle Failed Lots"] = {
278098,
},
["TEST - Always Storm Sky - Debug Mode"] = {
278099,
},
["Val'kyr"] = {
278107,
},
["Critical Prowess"] = {
278108,
278109,
},
["Wasting Infection"] = {
278110,
},
["Syringe of Bloodborne Infirmity"] = {
278112,
},
["Remove Val'kyr"] = {
278114,
},
["Learn Val'kyr"] = {
278116,
},
["Chamber of Heart Dimmed"] = {
278129,
283760,
},
["Stormsteel Saber"] = {
278131,
278132,
278133,
},
["Stormhammer Strike"] = {
278137,
278189,
278191,
},
["Frenetic Corpuscle"] = {
278140,
},
["Personal Anchor Drag Dust"] = {
278141,
},
["Frenetic Frenzy"] = {
278144,
},
["Frenetic Blow"] = {
278148,
},
["Heavy Hoof"] = {
278149,
},
["Systematic Regression"] = {
278152,
},
["Voided Sectors"] = {
278153,
},
["Lingering Power"] = {
278154,
345905,
},
["Lingering Power of Xalzaix"] = {
278155,
},
["Uncontained Power"] = {
278156,
},
["Xalzaix's Gaze"] = {
278158,
279924,
293822,
},
["Xalzaix's Veil"] = {
278159,
},
["Vanquished Tendril of G'huun"] = {
278161,
278163,
279667,
},
["Search Area Credit"] = {
278162,
},
["Boat From Fate's End"] = {
278165,
},
["Thorned Fur"] = {
278173,
278174,
},
["Bramble Claw"] = {
278175,
},
["Wrapping Vines"] = {
278180,
278181,
358170,
358171,
},
["Calling... Zeb'ahari"] = {
278187,
},
["Calling... Return to Atal'Gral"] = {
278197,
},
["Earthen Breath"] = {
278198,
285200,
285231,
},
["Bramble Ball"] = {
278200,
278202,
},
["Obliterating Gaze"] = {
278201,
278764,
},
["Protection of the San'layn"] = {
278208,
},
["San'layn Flight"] = {
278211,
},
["Heavy Strike"] = {
278213,
},
["Reins"] = {
278216,
285621,
286334,
},
["Lead"] = {
278217,
},
["Void Calling"] = {
278218,
307376,
},
["Void Trance"] = {
278220,
},
["Check Bobber"] = {
278221,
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
["Blessing of the Sea"] = {
278235,
},
["Ping Self - 7. Need Crimson Gale"] = {
278240,
},
["Dead Goat"] = {
278241,
},
["Greatfather Winter's Hearthstone"] = {
278244,
},
["The Crimson Squall"] = {
278245,
},
["Alliance Boss 04 Defeated Convo 02"] = {
278247,
},
["Razorleaf Tempest"] = {
278248,
278249,
},
["Event - Taelia Arrives"] = {
278250,
},
["Avian Tempest"] = {
278251,
},
["Accelerating"] = {
278253,
},
["Blessing of the Eternal Light"] = {
278254,
},
["Ping Self - 8. Boss Is Dead"] = {
278256,
},
["Dead Horseman"] = {
278259,
},
["Vibro Enhanced"] = {
278260,
},
["Dummy Will of the Corruptor Expires"] = {
278262,
},
["Dead Pig to Villager - Cosmetic Explosion"] = {
278266,
},
["Wisdom of the Forest Lord"] = {
278267,
},
["Fire Dissolve In"] = {
278268,
},
["Tweets' Plane"] = {
278269,
},
["Civilian Jump into Water"] = {
278270,
},
["Civilian Gets Eaten by Shark"] = {
278274,
},
["Teleport to the Wind's Redemption (Fly In)"] = {
278277,
},
["Choosing Bwonsamdi"] = {
278278,
},
["Choosing Krag'wa"] = {
278282,
},
["Teleport Players Out of Dungeon"] = {
278283,
470968,
470969,
1217414,
1258907,
},
["Blessing of Eternity"] = {
278285,
},
["Terror of the Depths"] = {
278286,
},
["Kraulok's Strength"] = {
278287,
278288,
},
["Abyssal Summons"] = {
278289,
278294,
},
["Walk Replacement"] = {
278291,
},
["Rotten Corn"] = {
278292,
},
["Summon Earthen Messenger"] = {
278293,
278315,
},
["Teleport Horde Players Out of Dungeon"] = {
278298,
},
["Rotten Potato"] = {
278299,
},
["Rotten Apple"] = {
278300,
312264,
312310,
313135,
317252,
},
["Rotten Pumpkin"] = {
278301,
},
["Rotten Orange"] = {
278302,
},
["Rotten Melon"] = {
278304,
},
["Rotten Garlic"] = {
278305,
},
["Rotten Turnip"] = {
278306,
},
["Rotten Squash"] = {
278307,
},
["Rotten Banana"] = {
278308,
},
["Grave Bite"] = {
278316,
},
["Doom's Wake"] = {
278317,
},
["Goblin Captain Yell"] = {
278319,
},
["Covered in Monkeys"] = {
278320,
},
["Mighty Slash"] = {
278322,
400439,
},
["Hunting Spear"] = {
278323,
},
["Void Push"] = {
278332,
312712,
},
["Stressful Hymn"] = {
278343,
},
["[DNT] Jen's Flavor Spell"] = {
278344,
278345,
278346,
278347,
278349,
278351,
278353,
278354,
278355,
278357,
278686,
278687,
278688,
278689,
278691,
278692,
278693,
278694,
278695,
278696,
},
["Vile Taint"] = {
278350,
386931,
},
["Blood Hatred"] = {
278356,
278359,
},
["Bristling Fury"] = {
278364,
},
["Pitch-Soaked Torch"] = {
278367,
},
["Dim Light"] = {
278369,
401503,
},
["Black As Pitch"] = {
278373,
},
["Re-Sharpened"] = {
278376,
},
["Augmented Ruthlessness"] = {
278377,
278831,
},
["Dark Intensity"] = {
278378,
278379,
},
["Seaborne Tempest"] = {
278381,
278382,
},
["Ruffling Tempest"] = {
278383,
},
["Gale Call"] = {
278385,
},
["Cold-Hearted Instincts"] = {
278388,
278389,
},
["Calling... Xibala"] = {
278391,
},
["Calling... Zuldazar Harbor"] = {
278395,
},
["Sever Artery"] = {
278396,
},
["Warlock - Demonology - Shadow Dissolve In FX"] = {
278398,
},
["Teleport Shredder to Start"] = {
278399,
},
["Rushing Wind"] = {
278400,
278403,
410873,
410997,
},
["Teleport to the Great Sea (Backup)"] = {
278404,
279728,
},
["Ping Luci to Move"] = {
278405,
},
["Vengeful Expulsion"] = {
278406,
},
["Weather - Heavy Rain (Unique)"] = {
278408,
},
["Shuffling Swipe"] = {
278409,
},
["Discordant Shanty"] = {
278410,
278412,
},
["Makeshift Azerite Detector"] = {
278411,
},
["Monelite Fish Finder"] = {
278413,
},
["Rough-hooked Tidespray Linen"] = {
278414,
},
["Storm Silver Spurs"] = {
278415,
},
["Magnetic Mining Pick"] = {
278416,
},
["Platinum Whetstone"] = {
278417,
},
["Disenchanting Rod"] = {
278418,
},
["Kaleidoscopic Lens"] = {
278419,
},
["Potion of Herb Tracking"] = {
278420,
},
["Misplaced Funereal Offering"] = {
278421,
},
["Crimson Ink Well"] = {
278422,
},
["Amber Rallying Horn"] = {
278423,
},
["Ping Luci and Cleardawn"] = {
278424,
},
["Collect Bug Zapper"] = {
278425,
},
["Ping Luci for Cleanup"] = {
278426,
},
["Chemist's Notes"] = {
278428,
},
["Parasitic"] = {
278431,
},
["Endless Void"] = {
278442,
278473,
278477,
},
["Choosing Kimbul"] = {
278446,
278797,
},
["Choosing Akunda"] = {
278447,
278471,
},
["Lightning FX"] = {
278455,
},
["Ward Channel"] = {
278457,
},
["Cancel Game"] = {
278472,
},
["Effigy Reconstruction"] = {
278474,
278476,
278602,
},
["Broken Down"] = {
278478,
459443,
},
["Eternal Rune Weapon"] = {
278479,
278534,
278543,
},
["Killer Frost"] = {
278480,
278603,
},
["Cankerous Wounds"] = {
278482,
},
["Toll"] = {
278483,
},
["Bones of the Damned"] = {
278484,
279502,
279503,
},
["Last Surprise"] = {
278489,
279606,
},
["Thirsting Blades"] = {
278493,
278729,
278736,
},
["Cosmetic - Sit (WASit01) - Kmart"] = {
278498,
},
["Storm Glider"] = {
278499,
},
["Eyes of Rage"] = {
278500,
279442,
},
["Cycle of Binding"] = {
278502,
278766,
278769,
389718,
},
["Ascension Ritual"] = {
278503,
278504,
},
["Lunar Shrapnel"] = {
278507,
279641,
415169,
},
["Surgeon's Hands"] = {
278508,
},
["Gushing Lacerations"] = {
278509,
279468,
279471,
},
["Gory Regeneration"] = {
278510,
279536,
279537,
},
["Guardian's Wrath"] = {
278511,
279540,
279541,
},
["Midnight Salmon"] = {
278512,
278517,
},
["Gangrene"] = {
278514,
},
["Malaria"] = {
278516,
},
["Grab Kaja'Cola"] = {
278518,
},
["Extra-Strength Kaja'Cola"] = {
278524,
},
["Throw Extra-Strength Kaja'Cola"] = {
278525,
278526,
},
["Pack Alpha"] = {
278528,
},
["Rapid Reload"] = {
278530,
431156,
},
["Wilderness Survival"] = {
278532,
279589,
},
["Up Close And Personal"] = {
278533,
279591,
279593,
},
["Galvanizing Spark"] = {
278536,
279080,
279081,
},
["Explosive Echo"] = {
278537,
},
["Duplicative Incineration"] = {
278538,
279084,
},
["Firemind"] = {
278539,
279715,
383499,
383501,
},
["The Sand Bar"] = {
278545,
},
["Carrying War Trike Battery"] = {
278547,
},
["Soul Fetish"] = {
278551,
278556,
278561,
278563,
278567,
},
["All Hands!"] = {
278552,
278555,
278568,
1239350,
1239859,
},
["Headless Horseman's Hearthstone"] = {
278559,
},
["Training of Niuzao"] = {
278569,
278767,
383714,
383733,
},
["Boils and Sores"] = {
278570,
},
["Elusive Footwork"] = {
278571,
279605,
387046,
387047,
},
["Weak Arms"] = {
278572,
},
["Steel-Toed Boots"] = {
278575,
},
["Uplifted Spirits"] = {
278576,
279603,
388551,
388555,
},
["Bribe With Candy"] = {
278578,
},
["Slide Tackle"] = {
278579,
278621,
278644,
},
["Meridian Strikes"] = {
278580,
391330,
},
["Tooltip Test"] = {
278588,
},
["Boarding Grasp"] = {
278592,
278601,
278604,
},
["Grace of the Justicar"] = {
278593,
278784,
278785,
},
["Breaking Dawn"] = {
278594,
279406,
387879,
1253363,
1253364,
1253370,
},
["Soaring Shield"] = {
278605,
278951,
278954,
378457,
},
["Ping Treasure Chest"] = {
278606,
},
["Transform - Druid Bear Form - Night Elf"] = {
278608,
},
["Inspiring Vanguard"] = {
278609,
279387,
279397,
393019,
393020,
393022,
},
["Cosmetic - Stand and Drink Breakable (Meat)"] = {
278613,
},
["Personal Clone Desummon"] = {
278616,
280853,
},
["Relentless Inquisitor"] = {
278617,
279201,
279204,
337297,
337315,
383388,
383389,
},
["Cosmetic - Eat Loop, Breakable"] = {
278620,
},
["[DNT] AOE Force Cast"] = {
278623,
278624,
278625,
278626,
278627,
278630,
278631,
278632,
278633,
278634,
278635,
278636,
278638,
278639,
321167,
},
["Contemptuous Homily"] = {
278629,
278904,
313267,
},
["Enduring Luminescence"] = {
278643,
279245,
390685,
},
["Word of Mending"] = {
278645,
},
["Taloc Override Display Power"] = {
278647,
},
["Boon of Jani"] = {
278650,
},
["Sacred Flame"] = {
278655,
279434,
444548,
},
["Spectral Phoenix"] = {
278656,
},
["Red Card"] = {
278660,
278669,
278673,
},
["Chorus of Insanity"] = {
278661,
279572,
},
["Shrouded Suffocation"] = {
278666,
279703,
385478,
394664,
},
["Feathery Onslaught"] = {
278672,
278679,
331047,
331048,
},
["Punch Carentan"] = {
278674,
},
["Paradise Lost"] = {
278675,
278962,
},
["Ace Up Your Sleeve"] = {
278676,
279712,
279714,
381828,
394120,
1257886,
},
["Soggy Groggy"] = {
278678,
},
["The First Dance"] = {
278681,
278981,
382505,
470677,
470678,
},
["Deep Sea Pressure"] = {
278682,
},
["Natural Harmony"] = {
278697,
279027,
281823,
443442,
},
["Profane Strength"] = {
278698,
},
["Grog Toss"] = {
278699,
278702,
278706,
},
["Zandalar Arena VO Cooldown Aura"] = {
278700,
},
["Abyssal Surge"] = {
278704,
440615,
440617,
455978,
456052,
470587,
1227704,
1227710,
1227713,
},
["Call of Wa'mundi"] = {
278712,
},
["Abhorrent Constitution"] = {
278714,
},
["Spouting Spirits"] = {
278715,
279504,
279505,
288384,
462383,
462384,
},
["Fast Energize"] = {
278716,
},
["Grasp of Gore"] = {
278717,
278724,
278742,
278746,
},
["Pressure Point (Passive)"] = {
278718,
},
["Sudden Onset"] = {
278721,
1260209,
},
["Achievement Failed"] = {
278726,
1306394,
},
["Dreadful Calling"] = {
278727,
279650,
},
["Bug Zapper Override"] = {
278728,
},
["Make an Offering"] = {
278730,
},
["Sonic Echo"] = {
278731,
},
["Sharp Blade"] = {
278734,
312415,
318001,
},
["Demonic Meteor"] = {
278737,
387396,
},
["Forbidden Knowledge"] = {
278738,
279665,
279666,
300053,
300055,
324113,
324114,
355811,
356029,
359015,
371352,
371356,
371357,
371358,
389840,
389842,
394766,
1242158,
1242223,
1244516,
1256565,
1256566,
},
["Flour Bomb Override"] = {
278739,
},
["Siren's Chorus"] = {
278743,
278744,
},
["Rolling Havoc"] = {
278747,
278931,
387569,
387570,
},
["Chaotic Inferno"] = {
278748,
279672,
279673,
1244788,
1244860,
},
["Lord of War"] = {
278752,
279202,
279203,
},
["Harrowing Despair"] = {
278755,
},
["Empowered Heart of Azeroth"] = {
278756,
},
["Simmering Rage"] = {
278757,
278840,
278841,
},
["Reckless Flurry"] = {
278758,
279632,
283810,
293104,
293105,
1279954,
1279955,
},
["Bee Pheromones Override"] = {
278759,
},
["Callous Reprisal"] = {
278760,
278991,
278999,
},
["Iron Fortress"] = {
278765,
279141,
279142,
},
["Ping Nigel to Appear"] = {
278768,
},
["Zandalar Arena Reaction Trigger - Low Health"] = {
278770,
},
["Zandalar Arena Reaction Trigger"] = {
278771,
},
["Ravage Plasma"] = {
278772,
278773,
},
["Arena Reaction Trigger - Low Health"] = {
278775,
},
["Arena Reaction Trigger"] = {
278776,
},
["Horrifying Presence"] = {
278777,
},
["Examine the Coral"] = {
278778,
},
["Drink Deep"] = {
278779,
},
["Gnomish Twisting Device"] = {
278780,
279275,
},
["Gurgling Blood"] = {
278781,
278783,
278787,
},
["Collect Bee Pheromones"] = {
278782,
},
["Collect Dynamite"] = {
278791,
},
["Kill Soul Thorn"] = {
278792,
},
["Cancel All Azeroth Scene Spells"] = {
278793,
},
["Looted Treasure"] = {
278794,
433659,
436108,
436238,
436250,
},
["Ping Amaki Trolls"] = {
278798,
},
["The Lichen King's Command"] = {
278799,
278802,
278805,
},
["Activate Projector"] = {
278800,
278801,
403791,
403815,
403819,
403821,
403823,
403824,
},
["Great Sea Ray"] = {
278803,
},
["Lion's Guile"] = {
278806,
},
["Poisoned Water"] = {
278811,
},
["Lion's Grace"] = {
278812,
278815,
},
["Paralyzing Pool"] = {
278816,
},
["Amber Entrapment"] = {
278818,
279558,
},
["Heavy Net"] = {
278822,
},
["Morel Coil"] = {
278825,
},
["Battle for Azeroth Pathfinder"] = {
278833,
281576,
},
["Fungmourne Hungers"] = {
278837,
278847,
},
["Sanguine Eruption"] = {
278848,
278850,
278853,
278857,
278861,
},
["Portal: Stormwind, Docks"] = {
278851,
},
["Book Signing"] = {
278858,
},
["Chill of the Runes"] = {
278859,
278862,
},
["Tideblood Reaction"] = {
278863,
},
["Turbo-Chaged"] = {
278864,
278865,
},
["Carve and Spit"] = {
278866,
},
["Wind-Up Utility Pylon"] = {
278869,
},
["On the Eve - Kill Credit"] = {
278870,
281118,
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
278875,
},
["Venomous Tentacle"] = {
278876,
278877,
},
["Humming Dew"] = {
278878,
},
["Razorpetal"] = {
278880,
278883,
},
["Violent Hemorrhage"] = {
278881,
278884,
278886,
278890,
278893,
},
["Milk Pail Override"] = {
278892,
},
["Herbalism Trap - Siren's Sting - Alliance"] = {
278896,
},
["Bottled Squall"] = {
278897,
278898,
},
["Summon Blood Bugs"] = {
278899,
},
["Herbalism Trap - Siren's Sting - Horde"] = {
278900,
},
["Glowfly Abdomen"] = {
278903,
},
["Bioluminescent"] = {
278905,
291111,
291113,
291115,
291118,
291120,
441340,
},
["Stonebreaker Scale"] = {
278907,
},
["Trueflight Fletching"] = {
278908,
278930,
},
["Finely Serrated Tooth"] = {
278909,
278911,
},
["Battle for Azeroth Archaeology"] = {
278912,
},
["Throw Glowing Puffer"] = {
278913,
291110,
291112,
291114,
291117,
291119,
},
["Ghostly Rune Prison"] = {
278914,
},
["Grim Skull Fetish"] = {
278915,
},
["Heyman's Hearthstone"] = {
278916,
278949,
},
["Shimmerdust"] = {
278917,
},
["Gelatinous Roe"] = {
278918,
},
["Send Pike Event"] = {
278921,
},
["Offer Trolwhip"] = {
278922,
},
["Offer Grotto Punch"] = {
278923,
},
["Offer Bwonzombie"] = {
278924,
},
["Offer Zul's Gin"] = {
278925,
},
["Kul Tiras Arena Crowd Boos (Sound Only)"] = {
278926,
},
["Offer Mojo'ito"] = {
278928,
},
["Offer Jani Juice"] = {
278929,
},
["Offer Amani Mule"] = {
278932,
},
["Bursting Surge"] = {
278933,
278934,
},
["Kul Tiras Arena Crowd Cheers (Sound Only)"] = {
278937,
305253,
},
["Spiteful Illusion"] = {
278938,
278995,
},
["Static Mushroom"] = {
278939,
},
["Land Mine Explosion"] = {
278944,
},
["Heavy Swipe"] = {
278947,
},
["Pouncing Claws"] = {
278948,
278950,
},
["Eradicated"] = {
278959,
},
["Decaying Mind"] = {
278961,
},
["Lightning Dissolve Out"] = {
278965,
283844,
},
["Fiery Hearthsteed"] = {
278966,
},
["Winged Charge"] = {
278967,
},
["Jaina Vanish"] = {
278970,
278983,
278984,
},
["Daunting Presence"] = {
278972,
278974,
},
["Storm's Lightning"] = {
278977,
278978,
},
["Surf Jelly"] = {
278979,
},
["Blow the Horn"] = {
278987,
280120,
},
["Bloodshot Rage"] = {
278990,
},
["Follower: Shandris Feathermoon"] = {
278996,
},
["Heart Attack"] = {
279007,
341966,
382803,
},
["Essence Shatter"] = {
279013,
},
["Cardiac Shock"] = {
279014,
279015,
279016,
},
["Burning Sludge"] = {
279017,
1301198,
},
["Teleport + Abandon"] = {
279018,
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
["Summon Sorceress"] = {
279025,
280244,
280273,
280275,
},
["Natural Harmony: Fire"] = {
279028,
},
["Natural Harmony: Frost"] = {
279029,
},
["Fuel Torrent"] = {
279031,
279032,
292902,
},
["Natural Harmony: Nature"] = {
279033,
},
["Zem'lan Canoe Flag"] = {
279038,
},
["G6 Rockets!"] = {
279040,
279041,
},
["L3 Elite Repair Drones"] = {
279044,
},
["World Quest Boat (Empty)"] = {
279046,
},
["Arena Low Health Dying Trigger"] = {
279047,
},
["Embraced by Darkness"] = {
279048,
},
["Summon Riding Macaw"] = {
279049,
300175,
},
["Ship Enters Dungeon 2"] = {
279050,
},
["Remove Flask of Invisibility"] = {
279053,
},
["Surging Crude"] = {
279055,
279064,
279068,
},
["Animated Mystical Weaponry"] = {
279057,
279059,
},
["Cursed Vision"] = {
279058,
},
["Mug Bash"] = {
279060,
303467,
305027,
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
["Speed Up Time"] = {
279067,
},
["Listening to the Rhythm of the Music"] = {
279069,
279074,
279075,
281789,
291109,
291116,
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
["Akunda Sparked Fire"] = {
279077,
},
["Cleansing Swing"] = {
279078,
},
["Traveler's Skull"] = {
279083,
281781,
281782,
281783,
281784,
281785,
281787,
281788,
},
["In the Zocalo"] = {
279085,
},
["Trapped Loa"] = {
279086,
},
["Terrace of Crafters"] = {
279088,
},
["Begin the End"] = {
279089,
},
["Deep Dive"] = {
279090,
},
["Anchored Down"] = {
279091,
},
["Critter Combustion"] = {
279092,
},
["Is Alliance"] = {
279099,
},
["Throw Explosive Device"] = {
279100,
},
["Show Vorrik In Cave"] = {
279102,
},
["Rescue Pterrordax"] = {
279103,
},
["Break Stealth"] = {
279104,
},
["Cancel/Start Conversation"] = {
279108,
},
["Despawn (with Delay)"] = {
279109,
332271,
},
["Summon Deckhand"] = {
279111,
287763,
},
["Mount Elekk"] = {
279119,
},
["Summon Explosive Device"] = {
279120,
},
["Explosive Device"] = {
279121,
},
["Skybox Aura"] = {
279122,
},
["Rooter"] = {
279129,
},
["Ride Submarine"] = {
279130,
279131,
},
["Grease Spray"] = {
279137,
402237,
},
["Trumpeting Call"] = {
279139,
279144,
},
["Summon War Elekk"] = {
279148,
},
["Deadliest Cache: Desummon Vehicle"] = {
279149,
},
["Battle Potion of Intellect"] = {
279151,
279162,
279163,
279164,
},
["Battle Potion of Agility"] = {
279152,
279159,
279160,
279161,
},
["Battle Potion of Strength"] = {
279153,
279168,
279169,
279170,
},
["Battle Potion of Stamina"] = {
279154,
279165,
279166,
279167,
},
["Crawg Eating"] = {
279156,
},
["Void Echoes"] = {
279157,
},
["Heyman's Hideaway"] = {
279158,
},
["Brutus"] = {
279171,
},
["Bloodsport"] = {
279172,
279193,
279194,
},
["Lotion Spray"] = {
279173,
},
["Siege of Boralus"] = {
279174,
},
["Summon Iron Crate"] = {
279175,
279176,
},
["Fore!"] = {
279177,
},
["Kings' Rest"] = {
279178,
},
["Dynamite Explosion"] = {
279186,
311818,
},
["Let the Past Die"] = {
279198,
},
["Wrenching Smack"] = {
279199,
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
372390,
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
["Torga's Tavern"] = {
279229,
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
["Boom More"] = {
279235,
},
["Boom Debris"] = {
279236,
},
["Scourge of Zem'lan"] = {
279237,
279324,
},
["Champion of the Vulpera"] = {
279238,
279327,
},
["Dune Rider"] = {
279239,
279240,
279241,
279242,
279328,
},
["Disgusting Phlegm"] = {
279244,
},
["Stun the Mind"] = {
279246,
},
["By de Power of de Loa!"] = {
279251,
280779,
},
["Radiating Heat"] = {
279252,
},
["Calcified Carapace"] = {
279254,
},
["The Coup, Replay"] = {
279255,
},
["Zandalar Forever - Closing Scene, Replay"] = {
279256,
},
["A Loa of a Tale"] = {
279257,
},
["Dive Bar Hop"] = {
279258,
},
["Shimmering Shale"] = {
279259,
},
["Blood Gate Cinematic, Replay"] = {
279261,
},
["Replay Blood Troll Threat"] = {
279263,
279493,
},
["Flag Rosaline Story"] = {
279265,
279798,
279799,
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
["Open Web Door"] = {
279271,
},
["Puncturing Digit"] = {
279272,
},
["How To Ptrain Your Pterrordax"] = {
279273,
},
["Paku'ai"] = {
279274,
},
["Know Mortality"] = {
279278,
296146,
},
["[DNT] Boralus Conversation"] = {
279281,
},
["[DNT]  Pride of Azshara Aura"] = {
279282,
284179,
},
["[DNT] Cosmetic - Falconer Aura"] = {
279283,
281023,
},
["[DNT] Cosmetic - Chimney Sweep"] = {
279284,
281055,
281056,
},
["[DNT] Kill Credit"] = {
279285,
289440,
294736,
294737,
294738,
294911,
294925,
295270,
300386,
307546,
308760,
312447,
315139,
315379,
315791,
316955,
317311,
320152,
320384,
321298,
321418,
321439,
321730,
321733,
324477,
324478,
324481,
325714,
328646,
328648,
328653,
328962,
329708,
332740,
335800,
335874,
347103,
347104,
347105,
347115,
347116,
347117,
347118,
347119,
347120,
347121,
347122,
347123,
347124,
347125,
348712,
349237,
349241,
349362,
349431,
349434,
349435,
349436,
349443,
349662,
351620,
355649,
355652,
359478,
359505,
359596,
359609,
359644,
360353,
361411,
361497,
362438,
363304,
365713,
365926,
365943,
365944,
366562,
369348,
369349,
369350,
369941,
370492,
372257,
372999,
373800,
373823,
373824,
374103,
374167,
374331,
374363,
374370,
374452,
374536,
374595,
375024,
375267,
375597,
375627,
376977,
377228,
377812,
381704,
383511,
383528,
383694,
385080,
385626,
385629,
386347,
390101,
390479,
390794,
395119,
395909,
400219,
402961,
405238,
405240,
405241,
405242,
405244,
405245,
405246,
405247,
405248,
405249,
405250,
405251,
405252,
405470,
405888,
406782,
407337,
407549,
407643,
407644,
407705,
408050,
408758,
409977,
411184,
413797,
413816,
414004,
414080,
414082,
414084,
414087,
414494,
414592,
415626,
417017,
417294,
417390,
418191,
419069,
419350,
419357,
419360,
419362,
419363,
419834,
420167,
421357,
422279,
422285,
422287,
422289,
422290,
422644,
423516,
423836,
424863,
425326,
425750,
427584,
430275,
430303,
430767,
431289,
431290,
432324,
432325,
432461,
433814,
433942,
433943,
434293,
434295,
434381,
434383,
434384,
434385,
434749,
434846,
435439,
436033,
436706,
437662,
439041,
439809,
441789,
443276,
443573,
444513,
444520,
444846,
446013,
446511,
447011,
449565,
450709,
451264,
455389,
455969,
456449,
459810,
459811,
459821,
459926,
459959,
460081,
460383,
460413,
462294,
462367,
462405,
462412,
463014,
463191,
463230,
463245,
463261,
463304,
463310,
463311,
463315,
464466,
464474,
464625,
464651,
464689,
464958,
465088,
465090,
465092,
465132,
465135,
465141,
465146,
465563,
465889,
465901,
467100,
468683,
468684,
468685,
468686,
468697,
468705,
468740,
468914,
468930,
469127,
469187,
469195,
469248,
470817,
470912,
470936,
471609,
471762,
472500,
473216,
473358,
474280,
1213844,
1215762,
1216144,
1217264,
1219175,
1219237,
1219719,
1220470,
1220697,
1220704,
1221760,
1221817,
1225566,
1229473,
1230617,
1231427,
1231429,
1235670,
1239449,
1241849,
1243841,
1246101,
1246148,
1247299,
1249486,
1249567,
1249635,
1249930,
1249952,
1250069,
1250277,
1250295,
1250296,
1250297,
1250298,
1250299,
1251588,
1251800,
1251864,
1252902,
1253967,
1254087,
1258079,
1258897,
1260758,
1260922,
1262412,
1262679,
1263934,
1264308,
1264323,
1266163,
1267099,
1267103,
1267106,
1270969,
1270970,
1271093,
1271095,
1271096,
1271097,
1272347,
1273041,
1276272,
1277690,
1278273,
1278792,
1279382,
1279383,
1279384,
1279410,
1279739,
1281710,
1282132,
1286023,
1286451,
1286647,
1287469,
1288589,
1289673,
1290460,
1291033,
1291093,
1291096,
1293296,
1293363,
1293368,
1294771,
1294773,
1295347,
1298509,
1299081,
1299082,
1299856,
1301515,
1301566,
1301925,
1301996,
1305785,
1305797,
1305817,
1305818,
1305820,
1310064,
1310071,
1311702,
1314386,
},
["[DNT] Cancel Aura"] = {
279286,
289656,
305424,
306240,
306446,
308093,
313760,
317597,
325581,
331534,
333661,
337608,
338028,
339488,
340367,
340370,
340795,
342775,
347714,
351873,
356478,
369000,
369001,
369002,
369003,
369004,
398537,
399990,
424525,
426549,
452275,
453891,
453907,
455513,
458883,
465472,
467483,
467982,
471614,
472048,
1216917,
1226695,
1226938,
1235598,
1239365,
1268740,
1270374,
1270388,
1270389,
1270390,
1272291,
1284812,
1288755,
1290663,
1290693,
1291711,
1291829,
1291864,
1293595,
1294047,
1295194,
1296171,
1300592,
1302387,
1315463,
1318911,
1325498,
1325752,
},
["[DNT] Large Boat Jump"] = {
279287,
281560,
},
["[DNT] Cancel Thresher Aura"] = {
279288,
},
["[DNT] Set Proudmoore Admiralty to Friendly"] = {
279289,
},
["[DNT] Area Trigger 3"] = {
279290,
},
["[DNT] Flavor Spell"] = {
279291,
279292,
279295,
279296,
279297,
279298,
345037,
},
["[DNT] Cosmetic - Paintbrush in Mouth"] = {
279293,
},
["[DNT] Aura Test"] = {
279300,
},
["Reveal Hopelessness"] = {
279301,
},
["Frostwyrm's Fury"] = {
279302,
279303,
279306,
279307,
371747,
410790,
1229418,
1229441,
1256635,
1256655,
1265384,
},
["Torcanata Setup"] = {
279304,
},
["Hungry, Hungry Ranishu"] = {
279305,
279310,
},
["Thornspeaker Moonshine"] = {
279308,
},
["Life Finds a Way... To Die!"] = {
279309,
},
["7th Legion Spycatcher"] = {
279311,
},
["Feed Brutosaur a Fruitcake"] = {
279312,
},
["Mushroom Harvest"] = {
279314,
},
["Zandalari Spycatcher"] = {
279315,
279377,
279378,
279380,
},
["Carved in Stone, Written in Blood"] = {
279316,
},
["It's Really Getting Out of Hand"] = {
279317,
279376,
},
["Revenge is Best Served Speedily"] = {
279318,
279375,
},
["A Most Efficient Apocalypse"] = {
279319,
279374,
},
["A Moment of Respite"] = {
279320,
},
["Bow to Your Masters"] = {
279321,
},
["Eat Your Greens"] = {
279322,
},
["Adept Sandfisher"] = {
279323,
},
["Vorrik's Champion"] = {
279325,
},
["Flag Ancel Chat"] = {
279326,
},
["Scavenger of the Sands"] = {
279329,
},
["Clever Use of Mechanical Explosives"] = {
279330,
},
["These Hills Sing"] = {
279333,
},
["Every Day I'm Truffling"] = {
279335,
},
["Swarm of Flies"] = {
279336,
},
["The Dark Essence of Achieving"] = {
279337,
},
["Teleport to Stromgarde"] = {
279340,
279518,
279519,
285403,
285404,
},
["First Responder"] = {
279341,
},
["About To Break"] = {
279342,
},
["+20 Kul Tiran Engineering"] = {
279347,
},
["+20 Zandalari Engineering"] = {
279349,
},
["The Long Con"] = {
279353,
},
["Bless the Rains Down in Freehold"] = {
279358,
},
["Digitized Assistant"] = {
279359,
},
["Legends of the Tidesages"] = {
279360,
},
["Finicky Gauntlet"] = {
279361,
},
["Sporonite Bomb"] = {
279363,
279367,
},
["Dishonorable Discharge"] = {
279364,
},
["Drop of Azerite"] = {
279365,
},
["Enthralling"] = {
279366,
281875,
1242467,
1242485,
},
["Mechanized Gulper"] = {
279368,
},
["Deadliest Cache"] = {
279369,
},
["Gigan Tarantula"] = {
279371,
},
["Queen Cobra"] = {
279372,
},
["Sabertron Assemble"] = {
279373,
},
["Shiny!"] = {
279379,
},
["Eerie Feeling"] = {
279381,
},
["Teleport to Ar'gorok"] = {
279382,
279499,
279500,
285379,
285380,
},
["NPC Ping"] = {
279383,
279384,
279385,
279386,
279571,
279599,
279698,
279710,
280759,
280760,
280761,
280762,
280763,
280764,
280765,
280766,
280767,
280768,
},
["Gorak Tul Exit [DNT]"] = {
279388,
},
["Backup Spell"] = {
279389,
279390,
279391,
279392,
279393,
279394,
279395,
280758,
},
["Backup Spell [DNT]"] = {
279396,
289658,
289659,
289660,
289661,
289875,
290835,
290864,
290871,
343462,
343463,
343464,
343465,
343466,
343467,
344621,
358665,
358666,
358667,
358668,
358669,
358670,
358671,
358672,
358673,
358674,
359066,
359067,
359068,
396940,
396941,
396942,
397028,
397029,
400068,
426816,
426861,
},
["Flag Icon Unlock"] = {
279398,
},
["Ancient Hide"] = {
279399,
279400,
},
["Throw Grenade!"] = {
279404,
279409,
},
["Vulpera Scrapper's Armor"] = {
279407,
},
["Voldunai Battle Banner"] = {
279408,
},
["Tough"] = {
279411,
},
["Soothing Melody"] = {
279412,
},
["Warfront: The Battle for Stromgarde"] = {
279414,
279443,
},
["Plague Frenzy"] = {
279415,
1259132,
1259141,
1259143,
},
["Butcher Cut"] = {
279416,
279426,
},
["Seasoned Soldier"] = {
279423,
},
["Lost Platysaur"] = {
279433,
},
["Baby Crawg"] = {
279435,
},
["Earthshaking Smash"] = {
279438,
279439,
},
["Strike Through"] = {
279447,
},
["Hold Accountable"] = {
279448,
},
["Camera Flash"] = {
279451,
},
["Strangulating Shot"] = {
279452,
279453,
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
["Lost Flute"] = {
279458,
},
["Dazzling Visage"] = {
279462,
279463,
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
["Salty Strikes"] = {
279470,
279472,
},
["Palehide Direhorn"] = {
279474,
},
["Dark-Runed Axe"] = {
279479,
},
["Time Disruption"] = {
279482,
},
["Flashback"] = {
279486,
360819,
365972,
369285,
369483,
},
["Net-o-Matic 5000"] = {
279490,
},
["A Witch!"] = {
279509,
279545,
},
["Gut"] = {
279511,
279512,
1251228,
},
["Teleport to Boralus"] = {
279520,
},
["Blood Mist"] = {
279524,
279525,
1263729,
1263743,
1263752,
1263774,
},
["Wild Fleshrending"] = {
279527,
},
["Genn"] = {
279530,
},
["Sunken Stroll"] = {
279535,
381321,
},
["Crack Shot"] = {
279538,
321293,
},
["Brinewater Swell"] = {
279539,
279542,
279543,
},
["Anchoring Strike"] = {
279544,
},
["Shadow Visual State"] = {
279551,
},
["Layered Mane"] = {
279552,
279555,
340605,
384721,
},
["King's Blade"] = {
279554,
},
["Fire Nearby"] = {
279562,
},
["Swift Albino Raptor"] = {
279569,
},
["Choking Miasma"] = {
279575,
},
["Dreadtick Leecher"] = {
279576,
},
["Revolving Blades"] = {
279581,
279582,
279584,
},
["Blooming Star Moss Visual (DNT)"] = {
279583,
280159,
},
["Blooming Star Moss Credit (DNT)"] = {
279587,
},
["Lil' Donkey"] = {
279608,
},
["Skullripper"] = {
279611,
},
["Bombard Ar'gorok"] = {
279612,
},
["Twin Moons"] = {
279620,
281847,
},
["Portal Effect: Astranaar"] = {
279623,
},
["Portal: Astranaar"] = {
279624,
},
["Fuzzy Creepling"] = {
279631,
},
["Aldrusian Sproutling"] = {
279638,
},
["Bar Tend Stand"] = {
279639,
281819,
},
["Lively Spirit"] = {
279642,
279646,
279647,
279648,
289335,
},
["Voidwiggler"] = {
279643,
},
["Nazmir Raid - Disc Boss - Temp Teleport"] = {
279644,
},
["Teeny Titan Orb"] = {
279657,
},
["Pow"] = {
279658,
},
["Endemic Virus"] = {
279660,
279661,
279662,
},
["Spreading Epidemic"] = {
279663,
},
["Bloody Bile"] = {
279664,
},
["Bacterial Outbreak"] = {
279669,
},
["Shredding"] = {
279670,
420504,
},
["Blooming Siren's Sting Credit (DNT)"] = {
279676,
},
["Blooming Siren's Sting Visual (DNT)"] = {
279677,
280160,
},
["Winter's Kiss Cluster Credit (DNT)"] = {
279679,
},
["Winter's Kiss Cluster Visual (DNT)"] = {
279681,
},
["Scabby"] = {
279686,
},
["Nox"] = {
279695,
},
["Laser Pointer"] = {
279704,
279711,
279713,
312050,
340811,
},
["Ragepeep"] = {
279723,
},
["Foulfeather"] = {
279724,
},
["Teleport to the Wind's Redemption (Fly In Backup)"] = {
279727,
},
["Summon Elemental Guardian"] = {
279730,
279755,
279756,
279757,
},
["Prepare for Battle!"] = {
279737,
290165,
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
["Energy Gain [DNT]"] = {
279747,
},
["Exit Mole Machine"] = {
279753,
288162,
},
["Robot Mouse"] = {
279765,
},
["Ulfar's Gift"] = {
279766,
},
["Wicker Skin"] = {
279767,
},
["Dread Gladiator's Bounty"] = {
279772,
},
["Dread Duelist's Bounty"] = {
279773,
281083,
281087,
281091,
281804,
},
["Dread Rival's Bounty"] = {
279774,
281085,
281089,
281093,
281802,
},
["Dread Challenger's Bounty"] = {
279775,
281084,
281088,
281092,
281803,
},
["Grove Tending"] = {
279778,
279779,
279793,
383193,
},
["Blocker [DNT]"] = {
279781,
279785,
397871,
397875,
399743,
411421,
419396,
},
["Bone Throw"] = {
279786,
279791,
},
["Expedite Fate"] = {
279787,
279794,
279801,
279805,
},
["Glaive Sweep"] = {
279788,
},
["Abandon Quest: Rig Robbing"] = {
279789,
},
["Dread Combatant's Bounty"] = {
279790,
281086,
281090,
281094,
281801,
},
["Ram Harder"] = {
279803,
},
["Wildhammer Raider"] = {
279817,
},
["Nourishing Growth"] = {
279818,
},
["Inside Spud"] = {
279819,
},
["Summon Spud"] = {
279820,
},
["Ironbark Roots"] = {
279821,
},
["Gryphon Rider"] = {
279823,
},
["Armor of Elune"] = {
279828,
},
["Igneous Potential"] = {
279829,
279830,
},
["In Donk's Hand"] = {
279832,
},
["Summon Donk"] = {
279834,
},
["War Campaign Auto-Launch"] = {
279835,
279836,
279837,
279838,
279839,
279840,
279841,
279842,
279844,
},
["Crashing Leap"] = {
279847,
453585,
453586,
453589,
},
["Summon Tree of Life"] = {
279849,
281466,
281467,
281518,
281519,
},
["Glacial Assault"] = {
279854,
279855,
279856,
378947,
379024,
379029,
},
["Anomalous Impact"] = {
279867,
},
["Witherbark Direwing"] = {
279868,
},
["Prometheus Ray"] = {
279870,
279871,
279932,
},
["Light Shower"] = {
279872,
279873,
279874,
},
["Supreme Commander"] = {
279878,
279879,
279884,
279885,
305599,
},
["Torga's Swiftness"] = {
279882,
},
["Crankchug's Brew"] = {
279888,
},
["Return to Sea Wall"] = {
279892,
},
["Launch Underwater Quests"] = {
279894,
},
["Holding Keys"] = {
279898,
},
["Wicker Form"] = {
279903,
},
["Grant Flask of Invisibility"] = {
279905,
},
["8.0 Carry Small Turtle"] = {
279906,
},
["Bursting Flare"] = {
279909,
279911,
279913,
},
["Crash Landing"] = {
279912,
1281745,
},
["Open Palm Strikes"] = {
279918,
279921,
279922,
392970,
392972,
392973,
},
["Shut Down Scenario"] = {
279919,
279920,
},
["Earthlink"] = {
279926,
279927,
279928,
},
["Fozling"] = {
279929,
},
["Squawkling"] = {
279930,
},
["Sporonite Bomb Achievement Credit"] = {
279931,
},
["Discordant Cadenza Trigger Aura"] = {
279933,
},
["Brazier Cap"] = {
279934,
},
["Just Right"] = {
279935,
},
["Elevator Height"] = {
279936,
},
["Summon Anvil-Thane"] = {
279938,
279939,
},
["Create Formula"] = {
279944,
},
["Little Friend"] = {
279945,
},
["Un-refuseable Offer"] = {
279946,
},
["Foul Belly"] = {
279963,
},
["Teleport to Elevator Bottom"] = {
279964,
},
["Noxious Rot"] = {
279965,
279994,
},
["Empower the Heart"] = {
279969,
279970,
279971,
295708,
},
["Spectral Visage"] = {
279977,
},
["Syndicate Mask"] = {
279983,
},
["Empty Feed Sack"] = {
279984,
},
["Throw Magic Fun Rock"] = {
279989,
279995,
},
["Empowering the Heart"] = {
279990,
280025,
280083,
280100,
280150,
280153,
280156,
280424,
},
["Empowering the Heart of Azeroth"] = {
279991,
280026,
280029,
284183,
},
["Power of Ragnaros"] = {
279993,
},
["Heartsbane Curse"] = {
279997,
},
["Kul Tiras: Skip Intro"] = {
279998,
293943,
},
["Conducting Ritual"] = {
280004,
280067,
280068,
},
["Conducting Ritual: step 1"] = {
280005,
},
["Conducting Ritual: Step 2"] = {
280006,
},
["Drust Soulcatcher"] = {
280007,
},
["Use Soulcatcher"] = {
280008,
},
["Flame-Tempered Plating"] = {
280009,
},
["Duck and Cover"] = {
280014,
280169,
280170,
},
["Sweep the Leg"] = {
280016,
280182,
280184,
280187,
},
["Gallant Steed"] = {
280017,
280189,
280191,
280192,
},
["Twist Magic"] = {
280018,
280198,
},
["Cancel Shredder Summon"] = {
280019,
},
["Shrouded Mantle"] = {
280020,
280199,
280200,
280201,
},
["Pack Spirit"] = {
280021,
280203,
280205,
},
["Desperate Power"] = {
280022,
280207,
280208,
},
["Moment of Glory"] = {
280023,
280209,
280210,
311203,
311206,
311207,
311209,
311302,
311303,
327193,
393899,
},
["Empower Heart"] = {
280028,
280102,
280442,
280584,
304787,
},
["Tenderize Aura"] = {
280030,
},
["Remove Brutosaur Food and Grant Kill Credit"] = {
280038,
280054,
280055,
},
["Rappelling Rope - Up"] = {
280042,
},
["Rappelling Rope Beam"] = {
280043,
},
["Snake Statue [DNT]"] = {
280045,
},
["Unlock Chest"] = {
280046,
376925,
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
["Echo of Time"] = {
280057,
281224,
281225,
281629,
},
["Deepforged Plating"] = {
280058,
},
["Blackrock Plating"] = {
280059,
},
["Fetid Limb"] = {
280061,
297575,
297580,
},
["Mass Confusion"] = {
280062,
297421,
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
["Kor'kron Iron Star"] = {
280075,
280076,
},
["Stop Toll"] = {
280077,
},
["Stop Lantern"] = {
280078,
},
["Stop Blood"] = {
280079,
},
["Unforged Armor"] = {
280080,
},
["Abandoned Signet"] = {
280081,
},
["Val'kyr Form"] = {
280082,
},
["Witherbark Gong"] = {
280084,
280086,
},
["Heart Empowerment"] = {
280087,
},
["Firelands Lava Visual DNT"] = {
280090,
},
["Engineered Spyglass"] = {
280091,
},
["Heart of Azeroth Item Level Increase"] = {
280094,
295717,
295720,
},
["Teleport to Talanji's Rebuke"] = {
280096,
},
["Ping Vulpera Boss Fight Allies - Start Fight"] = {
280099,
},
["Kelsey Arrives"] = {
280103,
},
["Tracking Spell"] = {
280105,
},
["Soulbinding Mist"] = {
280106,
281123,
297160,
},
["Quest"] = {
280108,
292255,
292256,
292257,
292258,
292259,
292699,
292710,
292858,
292859,
292866,
292867,
295597,
295632,
295633,
295635,
295636,
295924,
295925,
295926,
296487,
296488,
296489,
296490,
296491,
296606,
296607,
296608,
296609,
296610,
296699,
296703,
296710,
296711,
296906,
296907,
296908,
304858,
304874,
304892,
304958,
304960,
304961,
304962,
304963,
304964,
304965,
304990,
305077,
305078,
305079,
305080,
305081,
305589,
305910,
306647,
306649,
306650,
306651,
306658,
306669,
307246,
307247,
307248,
307249,
307841,
308399,
309565,
309663,
309735,
309788,
310027,
310384,
310460,
346511,
385659,
385660,
385662,
385666,
385667,
385668,
385669,
385670,
385671,
385672,
385674,
385675,
385676,
385677,
385678,
385679,
385680,
385682,
385683,
385684,
385685,
385686,
385687,
385688,
385689,
385690,
387574,
398564,
398565,
398567,
398568,
398569,
398570,
405128,
405129,
405130,
405132,
405133,
405135,
426020,
426021,
426022,
426023,
426024,
426025,
444381,
444382,
444383,
444385,
444386,
444387,
444388,
444389,
444390,
444391,
444392,
444393,
444394,
444395,
444396,
444397,
444398,
444399,
444400,
444402,
444403,
444404,
444405,
444406,
456530,
466688,
466689,
466690,
466691,
471806,
471807,
471808,
471809,
},
["Tracking Flag"] = {
280114,
1260255,
},
["Discarded Cell Key"] = {
280118,
280124,
},
["Kovork Kostume"] = {
280121,
},
["Machines of War"] = {
280125,
},
["Bury the Hatchet"] = {
280128,
280211,
280212,
},
["8.0 Fishmonger - Fish and Scroll"] = {
280129,
},
["Trained Falcon"] = {
280130,
},
["Summon Kelsey"] = {
280131,
311852,
},
["Molok Morion"] = {
280133,
},
["Flashfire Brew"] = {
280134,
},
["Wings of Iron"] = {
280135,
280136,
},
["Summon Sethrak Cannon"] = {
280145,
},
["Dune Strider"] = {
280151,
},
["Heartsbane Scroll"] = {
280152,
280158,
},
["Bumbles"] = {
280157,
},
["Council of Captains Intro Conversation"] = {
280162,
},
["Barrage Of Many Bombs"] = {
280163,
280662,
},
["Wicker Charm"] = {
280164,
280171,
289319,
289320,
289327,
},
["Ricocheting Inflatable Pyrosaw"] = {
280168,
},
["Auto-Self-Cauterizer"] = {
280172,
},
["Synaptic Spark Capacitor"] = {
280174,
},
["Relational Normalization Gizmo"] = {
280178,
},
["Spawn Wreckage"] = {
280179,
280180,
},
["Personal Absorb-o-Tron"] = {
280181,
280660,
280661,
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
["Cosmetic - SitGround and Drink Breakable (Vulpera Gourd)"] = {
280194,
},
["Toy War Machine"] = {
280196,
},
["Teleport to Gral's Call"] = {
280215,
},
["Loot Azerite"] = {
280216,
},
["Respec Azerite Empowered Item"] = {
280220,
},
["Teleport to Boralus Harbor"] = {
280222,
},
["Clean Bird Summon"] = {
280225,
},
["Teleport to Port of Zandalar"] = {
280228,
289902,
293685,
},
["Dummy [DNT]"] = {
280230,
319121,
321423,
413019,
1284128,
1284181,
1284760,
1284761,
1284762,
1284763,
1284764,
1284765,
1284766,
1284767,
1284768,
1284769,
1284770,
1284771,
1284772,
1284773,
1284774,
1285703,
1302798,
1302799,
},
["Clean Bird"] = {
280239,
},
["Efficient Apocalypse"] = {
280267,
280268,
280269,
},
["Improved Raging Blow"] = {
280270,
383854,
},
["Hexwurst"] = {
280271,
280276,
},
["Shoot Firework"] = {
280277,
280278,
},
["Revitalizing Aura"] = {
280279,
},
["Heartsbane Hexwurst"] = {
280282,
},
["Dagger in the Back"] = {
280284,
280285,
280286,
},
["Speedy Revenge"] = {
280288,
280289,
280290,
280291,
},
["Sailor Interact"] = {
280300,
},
["Send Event - Meerah + Kiro Leave Vorrik's Sanctum"] = {
280305,
},
["Oomgut Ritual Drum"] = {
280308,
},
["Obliterate Wisp"] = {
280309,
},
["Craft Wicker Pup"] = {
280310,
},
["Darkened Bite"] = {
280311,
},
["Council of Captains Outro Conversation"] = {
280314,
280341,
280342,
},
["Don't Stalk Me"] = {
280315,
280318,
280319,
280339,
280343,
280344,
},
["Nathaniel Test FullScreen FX"] = {
280316,
},
["Explodanator 5000"] = {
280327,
280328,
280329,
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
["Vulpera Kid - Helmet"] = {
280349,
},
["Spirit Wrack"] = {
280358,
},
["Ghostly Possession"] = {
280360,
},
["Remove Ghostly Possession"] = {
280364,
},
["Comrade in Arms"] = {
280366,
280376,
},
["Kill Credit: Event Complete"] = {
280374,
},
["Akunda's Bite Cluster Credit (DNT)"] = {
280377,
},
["Akunda's Bite Cluster Visual (DNT)"] = {
280379,
},
["Thunderous Blast"] = {
280380,
280383,
280384,
386410,
389313,
390745,
},
["Building Pressure"] = {
280385,
},
["Ghostly Possession Beam"] = {
280388,
},
["Cosmetic - Void Tendrils"] = {
280390,
},
["Meat Cleaver"] = {
280392,
},
["Kaja is Near"] = {
280395,
},
["Kul Tiran Up The Dance Floor"] = {
280401,
280535,
280537,
280538,
},
["Possessing"] = {
280406,
},
["Blood Rite"] = {
280407,
280408,
280409,
},
["Incite the Pack"] = {
280410,
280411,
280412,
280413,
},
["Heritage of the Mag'har"] = {
280416,
},
["Heritage of the Dark Iron"] = {
280417,
},
["Azerite Salvo"] = {
280418,
280437,
280612,
280613,
288144,
288145,
},
["Repair Black Anvil"] = {
280420,
},
["Crushing Dread"] = {
280422,
281439,
351117,
351118,
357886,
},
["Ghoulish Monstrosity"] = {
280428,
},
["Swirling Sands"] = {
280429,
280432,
280433,
366091,
366092,
366097,
},
["Unleash Heart of Azeroth"] = {
280431,
},
["Bane of the Drust King"] = {
280434,
280435,
280445,
280446,
},
["Ping Cogbutton"] = {
280438,
},
["Ship on Horizon"] = {
280448,
280449,
},
["Sliding with Style"] = {
280456,
},
["Frozen Freestyle"] = {
280457,
},
["Slippery Slopes"] = {
280458,
},
["Teleport to the Wind's Redemption (Deck)"] = {
280459,
},
["Orb of Harmony"] = {
280461,
280490,
},
["Holy Wave"] = {
280462,
},
["Carrying Glaive"] = {
280464,
},
["Set Energy"] = {
280465,
},
["Practice Run"] = {
280466,
},
["Last Stand: Krennan Aranas Guardian Aura - Bug fix WOW8-28953"] = {
280468,
},
["Needs Banshee's Wail"] = {
280477,
},
["Set Energy to 0"] = {
280479,
},
["Quest RP"] = {
280480,
},
["Cut the Deck"] = {
280487,
},
["Piercing Glaive"] = {
280488,
},
["Drag Race Counter"] = {
280498,
},
["Drag Race Credit"] = {
280499,
},
["Umbric's Appearance"] = {
280511,
},
["Light Fuse"] = {
280513,
288201,
},
["Bob and Weave"] = {
280515,
},
["Baleful Spike"] = {
280521,
},
["Grim Seal"] = {
280523,
},
["Impending Dread"] = {
280525,
280526,
},
["World - Generic (Cut to Black - 5 seconds)"] = {
280527,
},
["Hold Kul Tiran Cup"] = {
280529,
},
["Umbric Teleport"] = {
280536,
},
["Reinforced Hide"] = {
280541,
},
["Lightstep Insole"] = {
280542,
},
["Folded Steel Plating"] = {
280543,
},
["Spring-Loaded Spikes"] = {
280544,
280545,
},
["Enscorcelled Runes"] = {
280546,
},
["Rainbow Shell Pendant"] = {
280547,
},
["Attack Nearby Enemy"] = {
280548,
},
["Capacity Draught"] = {
280549,
},
["Set Health (Random 30%-55%)"] = {
280552,
},
["Sturdy Armor Plating"] = {
280553,
},
["Archive of the Titans"] = {
280555,
280708,
280709,
},
["Laser Matrix"] = {
280559,
280702,
280703,
280705,
280706,
280707,
},
["Abyssal Scepter Preview"] = {
280562,
},
["Energy Color Override"] = {
280563,
},
["Pecking Order"] = {
280564,
},
["That Sweete Booty"] = {
280566,
281850,
281852,
281986,
},
["Reorigination Array"] = {
280573,
281237,
},
["Skyscorcher Death"] = {
280575,
280576,
280589,
},
["Glory in Battle"] = {
280577,
280778,
280780,
},
["Credit - Bloodfly"] = {
280578,
},
["Retaliatory Fury"] = {
280579,
280785,
280787,
280788,
},
["Combined Might"] = {
280580,
280848,
},
["Collective Will"] = {
280581,
280830,
280837,
},
["Battlefield Focus"] = {
280582,
280816,
280817,
282724,
},
["Throw Bottles"] = {
280585,
280586,
},
["Torch Lit"] = {
280588,
280590,
280591,
},
["All Torches Lit"] = {
280592,
281061,
},
["Adjusting Torch"] = {
280593,
280594,
280595,
281039,
},
["Sylvanas' Resolve"] = {
280598,
280806,
280809,
280810,
},
["Summon Tidesage"] = {
280599,
280600,
},
["Check Uniqueness"] = {
280608,
352230,
},
["Flash Flood"] = {
280614,
280615,
390290,
},
["Gearspring Hopper"] = {
280617,
},
["Bloated Bloodfeaster"] = {
280618,
},
["Liberator's Might"] = {
280623,
280851,
280852,
},
["Last Gift"] = {
280624,
280860,
280861,
280862,
},
["Stronger Together"] = {
280625,
280865,
},
["Stand As One"] = {
280626,
280856,
280858,
},
["Battlefield Precision"] = {
280627,
280854,
280855,
282720,
},
["Anduin's Dedication"] = {
280628,
280872,
280874,
280876,
},
["Whiskerwax Candle"] = {
280632,
},
["Jitterplant"] = {
280635,
},
["Crapopolis Special"] = {
280639,
},
["Greengob Heartstoppers"] = {
280640,
},
["Vision of Time"] = {
280641,
},
["Normalization Increase"] = {
280653,
},
["Normalization Decrease"] = {
280654,
},
["Spark Coil"] = {
280655,
280846,
280847,
},
["R.I.P."] = {
280656,
},
["9.0 Blacksmithing - Crafted Reagent 08"] = {
280657,
},
["M.E.N.D."] = {
280658,
},
["9.0 Blacksmithing - Crafted Reagent 07"] = {
280659,
},
["Barrage of Many Bombs"] = {
280663,
280984,
282825,
},
["Lunar Channel"] = {
280664,
},
["Harbor Cannon Fire Cosmetic"] = {
280665,
280666,
280995,
},
["Harbor Azerite Cannon Fire Cosmetic"] = {
280667,
280668,
281013,
},
["Azerite Kill Credit"] = {
280669,
},
["Bygone Bees' Almanac Knowledge"] = {
280670,
},
["Barbaric Iron Hauberk"] = {
280671,
},
["Landoi's Critical Eye"] = {
280672,
},
["Careful Guard"] = {
280675,
},
["Dungeon Intro"] = {
280680,
280685,
},
["Boss 3 Defeated"] = {
280681,
280686,
},
["Boss 4 Intro"] = {
280682,
280687,
},
["Boss 3 Intro"] = {
280683,
280688,
},
["Boss 4 Defeated"] = {
280684,
280689,
373396,
},
["INTERNAL BOT - 2 Minute Drain"] = {
280701,
},
["Hidden Shurikens"] = {
280717,
},
["Secret Technique"] = {
280719,
280720,
281786,
282438,
282439,
282440,
282448,
282449,
282480,
1269560,
1269663,
1305994,
},
["Hearthy Out"] = {
280726,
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
["Legion Legendary - Reduces Damage Taken"] = {
280738,
},
["Legion Legendary - Increase Healing Done"] = {
280739,
},
["Legion Legendary - Increase Healing Done and Damage Done"] = {
280740,
},
["Legion Legendary - Reduce Damage Taken and Increase Damage Done"] = {
280741,
},
["Energizing"] = {
280751,
1219680,
},
["Siegebreaker"] = {
280772,
280773,
},
["Dark Ascension"] = {
280800,
313264,
314312,
391109,
},
["Attaching..."] = {
280825,
},
["Orgrimmar Hero's War Banner"] = {
280827,
},
["Stormwind Champion's War Banner"] = {
280828,
},
["Recovering..."] = {
280834,
375339,
},
["Sabotaging..."] = {
280835,
},
["Ping Summons - Abandon Bombing Run"] = {
280836,
},
["Might of the Orcs"] = {
280841,
},
["Might of the Trolls"] = {
280842,
},
["Might of the Tauren"] = {
280843,
},
["Might of the Sin'dorei"] = {
280845,
},
["Spinning Dazar'alor Disk Scene"] = {
280857,
},
["Strength of the Humans"] = {
280866,
},
["Strength of the Night Elves"] = {
280867,
},
["Strength of the Dwarves"] = {
280868,
},
["Strength of the Draenei"] = {
280869,
},
["Strength of the Gnomes"] = {
280870,
},
["Tales of de Loa"] = {
280875,
280878,
280881,
280882,
280883,
280884,
280885,
280886,
280894,
280895,
280896,
280897,
280898,
280899,
280900,
},
["Inv"] = {
280903,
},
["Barrage Of Many Bombs - Random (DNT)"] = {
280983,
},
["Sorry Bud"] = {
280985,
281414,
},
["[DNT] Gryphon Ride"] = {
280989,
},
["Taloc Effects [DNT]"] = {
281003,
},
["Last Chance at Humanity: Despawn Personal Summons - Extended fix for WOW8-28953 [DNT]"] = {
281009,
},
["[DNT] Azerite Powder Keg"] = {
281011,
},
["[DNT] Keg Drop"] = {
281021,
281022,
},
["Rage Subsides"] = {
281038,
},
["Prestigious Bloodforged Courser"] = {
281044,
},
["Launch Quest (DNT)"] = {
281050,
1242034,
},
["[DNT] Fallhaven Scene"] = {
281051,
281070,
281071,
},
["Skip"] = {
281052,
281550,
281553,
},
["[DNT] Raptari Rider"] = {
281054,
281060,
},
["Despawn Personal Phase: Out Like Flynn"] = {
281062,
},
["[DNT] Brannon is Near"] = {
281072,
},
["Mariner's Beacon"] = {
281073,
281082,
281097,
},
["Use Greater Control Charm"] = {
281095,
},
["Unstable Contraption"] = {
281104,
},
["[DNT] Return to Play Area"] = {
281111,
281112,
341769,
341772,
342199,
342200,
},
["[DNT] Reset Ping"] = {
281113,
281212,
328163,
387567,
},
["Alliance Control"] = {
281114,
281115,
},
["Horde Control"] = {
281116,
281117,
},
["Mole Machine DNT"] = {
281124,
},
["Spirit of the Kaldorei"] = {
281126,
},
["[DNT] Revenant Inactive"] = {
281127,
},
["Piece of Eight"] = {
281128,
290479,
},
["Hezrel Message to Talanji (DNT)"] = {
281132,
},
["Azerite Wound (DNT)"] = {
281136,
},
["Foolish Endeavors: Quest Abandon [DNT]"] = {
281137,
},
["[DNT]Cancel Cannon Aura"] = {
281138,
},
["Breakable Playing Cards"] = {
281139,
},
["[DNT] Move Quest Abandoned"] = {
281142,
},
["[DNT] Shell Game Match Sound"] = {
281147,
},
["Ettin - Client Scene - DNT"] = {
281148,
},
["Ship Explosions"] = {
281155,
281156,
281163,
},
["PvP Supply Drop Open - Horde Wins"] = {
281158,
397378,
440547,
},
["PvP Supply Drop Open - Alliance Wins"] = {
281159,
397377,
440545,
},
["[DNT] Event - Winston Fly In - TSH"] = {
281162,
},
["8.0 PVP - End of Rated Match - Bonus Roll Prompt - Dread Gladiator's Gear"] = {
281164,
285666,
285668,
},
["8.0 PVP - End of Rated Match - Bonus Roll - Dread Gladiator's Gear"] = {
281166,
285665,
285667,
},
["Mission Improbable: Krokk Guardian Aura"] = {
281172,
},
["Summon Thornspeaker"] = {
281173,
},
["[DNT] Norwington Aura"] = {
281175,
},
["Summon Highmountain Protector"] = {
281176,
},
["Torment of G'huun"] = {
281181,
},
["Quest Complete: Loaded For Bear"] = {
281183,
},
["Azerite Wound Force Cast (DNT)"] = {
281185,
},
["Summon Pack Horse"] = {
281192,
281193,
},
["Glorious Pennant"] = {
281194,
281215,
281216,
412524,
},
["[DNT] Ping Witches"] = {
281198,
},
["Force Low LOD (Do Not Translate, No Display)"] = {
281206,
},
["Lil' Siege Tower Attack (DNT)"] = {
281220,
},
["Lil' Siege Tower Focus (DNT)"] = {
281221,
},
["Lil' Siege Tower (DNT)"] = {
281222,
},
["Cosmetic - On Fire (DNT)"] = {
281226,
},
["Banana Hoard"] = {
281227,
},
["Cart o' Cutlasses"] = {
281228,
},
["Blacktooth Brew"] = {
281229,
},
["Sweete's Feast"] = {
281230,
},
["Mastery of Mist"] = {
281231,
},
["Lil' War Machine Attack (DNT)"] = {
281232,
},
["Lil' War Machine Focus (DNT)"] = {
281233,
},
["Lil' War Machine (DNT)"] = {
281234,
},
["[DNT] Transition"] = {
281235,
432571,
444002,
},
["Lil' Siege Tower Pet Death (DNT)"] = {
281236,
},
["Swift Landing"] = {
281240,
281413,
},
["Exotic Taste"] = {
281241,
},
["Suicide (DNT)"] = {
281243,
},
["[DNT] Use Abilities Check"] = {
281244,
},
["[DNT] Use Abilities Allowed"] = {
281245,
},
["Despawn Spirits"] = {
281246,
340509,
},
["[DNT] Cancel Abilities Allowed Aura"] = {
281250,
},
["Can't See Falstad (DNT)"] = {
281251,
281252,
},
["Test Spell Token - Enchantment (DNT)"] = {
281260,
},
["Ogre Ambassador"] = {
281266,
},
["Yaungol Oil Stove"] = {
281286,
},
["Jinyu Light Globe"] = {
281288,
},
["Play Scene: Pirates Fall Back"] = {
281292,
},
["[DNT] The Secret Weapon"] = {
281294,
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
["Create Perfectly Ripe Banana"] = {
281306,
},
["Port"] = {
281309,
281310,
281313,
281498,
},
["Doug Test - Rampage"] = {
281316,
},
["[DNT] Blood Gate Cinematic"] = {
281321,
},
["Cancel Client Scene (DNT)"] = {
281322,
},
["Trade Wind's Vigor"] = {
281329,
},
["Deadliest Cache: Hide Sinker"] = {
281333,
},
["In Water"] = {
281334,
},
["Conversation: Post Movie (Tides of War)"] = {
281343,
},
["Trash Event Outro Conversation"] = {
281345,
281346,
},
["Summon Admirer"] = {
281360,
281367,
281368,
},
["Achievement Complete [DNT]"] = {
281363,
315703,
315704,
315705,
315706,
315707,
315708,
316199,
316201,
316202,
316203,
316204,
316205,
316206,
316207,
316208,
316209,
316332,
316333,
317515,
317516,
317517,
317518,
317519,
1228445,
1228447,
1228452,
1228459,
1228466,
1229079,
1229080,
1229161,
1229163,
1229164,
1229398,
1229399,
1229400,
1229401,
1229404,
1229410,
1229411,
1229413,
1229415,
1229417,
1229419,
1229420,
1229428,
1229429,
1229431,
1229434,
1229435,
1229436,
1229438,
1229439,
1229440,
1229471,
1229701,
1229710,
1229712,
1230561,
1230562,
},
["Player Catcher: Teleport to Stormwind Keep"] = {
281364,
},
["Admirer"] = {
281372,
},
["On Jaina's Ship"] = {
281378,
},
["Cleanup: Loaded For Bear"] = {
281379,
},
["Farmhand Cleanup"] = {
281380,
},
["[DNT] Alpha State 0%"] = {
281387,
},
["Times and Measures"] = {
281390,
},
["Drust Echo"] = {
281392,
},
["Portal: Dazar'alor"] = {
281402,
},
["Teleport: Dazar'alor"] = {
281404,
289283,
},
["Portal Effect: Boralus"] = {
281405,
283145,
},
["Portal Effect: Dazar'alor"] = {
281406,
283546,
},
["Battleboar Cleanup"] = {
281408,
},
["Brug Check"] = {
281417,
},
["Binding"] = {
281423,
285939,
285954,
300416,
312168,
318408,
318410,
321040,
321413,
321920,
326568,
328903,
335729,
335731,
335795,
335796,
335844,
335847,
335981,
336858,
337304,
337305,
343059,
343070,
343076,
348587,
348588,
348595,
348596,
350400,
374539,
440761,
1233302,
},
["[DNT] Phase"] = {
281435,
410914,
410915,
411025,
411028,
411032,
411034,
411043,
411044,
411148,
411151,
465784,
1224557,
1245120,
1245138,
1253532,
1265126,
1265349,
1283800,
},
["[DNT] Area Trigger 2"] = {
281436,
},
["[DNT] Area Trigger 1"] = {
281437,
},
["[DNT] Cancel Aura - Phase"] = {
281443,
},
["Nothing"] = {
281447,
424987,
},
["Benevolent Spirits"] = {
281470,
},
["[DNT] Validated Quest Accept"] = {
281471,
},
["[DNT] Send Event Summon Boat"] = {
281477,
},
["[DNT] Malfurion Arrival"] = {
281478,
},
["[DNT] Boat to Fate's End Exclusion Aura"] = {
281480,
},
["[DNT] Boat to Fate's End Exclusion Aura Cancel and Update"] = {
281481,
},
["Reverberate"] = {
281482,
},
["Client Scene - DNT"] = {
281485,
281486,
281505,
},
["[DNT] Escape Fate's End"] = {
281487,
},
["[DNT] Clear Quest"] = {
281489,
1247659,
1251769,
1252221,
},
["Target Nearest Critter"] = {
281502,
},
["Detonation!"] = {
281510,
},
["Unstable Catalyst"] = {
281514,
281515,
281516,
281517,
},
["Uldir Control Node - 01"] = {
281523,
},
["Uldir Control Node - 02"] = {
281524,
},
["Uldir Control Node - 03"] = {
281525,
},
["[DNT] Viq'Goth Attack Scene"] = {
281533,
},
["Talking Head"] = {
281535,
281536,
1232168,
1232306,
1232307,
1232308,
},
["[DNT] Trogg Attack Scene"] = {
281537,
},
["[DNT] Trogg Defeat Scene"] = {
281538,
},
["[DNT] Play RTC: SLC"] = {
281540,
281612,
},
["Process Improvement"] = {
281543,
281797,
},
["Landoi's Scrutiny"] = {
281544,
281545,
},
["Landoi's Epiphany"] = {
281546,
},
["Leyshock's Grand Compilation"] = {
281547,
},
["Meat Wagon"] = {
281554,
},
["Uncontested"] = {
281561,
},
["Zul Spawn"] = {
281562,
},
["[DNT] The Start of Something Good"] = {
281569,
},
["Elric Whalgrene Spawn (DNT)"] = {
281571,
},
["[DNT] Carrying Azerite"] = {
281572,
},
["[DNT] Interact"] = {
281575,
283855,
283856,
283857,
283858,
283859,
285447,
285449,
285450,
285456,
285458,
286153,
432693,
432862,
434322,
434325,
434327,
434330,
434627,
434628,
434630,
454561,
454562,
454563,
454565,
454566,
455218,
455355,
455358,
455365,
461454,
462497,
1307011,
1307260,
},
["Learn Battle for Azeroth  Pathfinder"] = {
281577,
},
["Blood Screen Effect"] = {
281578,
},
["Start Shell Game [DNT]"] = {
281580,
},
["Adding"] = {
281581,
336124,
417162,
417164,
417165,
417169,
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
1256170,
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
1283695,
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
["Recruit Grunts"] = {
281582,
},
["Nazmir Stairs Scene"] = {
281583,
},
["BFA Launch Patch Magni Quest Launch"] = {
281585,
},
["Horde Axe Thrower"] = {
281594,
281596,
},
["Show's Over!"] = {
281601,
281602,
281603,
},
["The Topless Tower"] = {
281613,
},
["Ping Priscilla Outro"] = {
281622,
},
["Carry Goat (DNT)"] = {
281628,
},
["Drop Goat (DNT)"] = {
281630,
281631,
},
["Bartender"] = {
281632,
},
["Anduin Throne Sit"] = {
281643,
},
["Battleborn Essence"] = {
281648,
281727,
281728,
281729,
281730,
281737,
281740,
281741,
281742,
281743,
281750,
281751,
281752,
281753,
281754,
281765,
281766,
281767,
281768,
281769,
281770,
281771,
281772,
281773,
281774,
283435,
283436,
283437,
283438,
283439,
283446,
283447,
283448,
283449,
283450,
283479,
283480,
283481,
283482,
283483,
283484,
283485,
283486,
283487,
283488,
285997,
286066,
286067,
286068,
286069,
296822,
306009,
306014,
306016,
306017,
306018,
306029,
306030,
306031,
306032,
306033,
306039,
306040,
306041,
306042,
306043,
306049,
306050,
306051,
306052,
306053,
306059,
306060,
306061,
306062,
306063,
308248,
308269,
309909,
309910,
309911,
309912,
309913,
309919,
309920,
309921,
309922,
309923,
309940,
309941,
309942,
309943,
309944,
},
["[DNT] Send Event"] = {
281650,
287587,
289504,
299684,
299691,
305376,
311606,
315059,
318302,
318304,
320710,
320722,
320744,
321151,
321798,
330501,
330535,
332288,
333034,
333195,
333308,
333664,
333849,
334024,
335201,
335781,
340789,
343865,
343879,
343920,
344377,
346473,
359151,
373855,
385681,
404469,
405635,
405636,
417025,
418109,
419461,
420037,
424307,
424309,
430530,
430630,
430955,
431216,
432360,
432456,
432553,
434393,
434498,
434881,
434915,
435013,
436042,
436046,
443646,
443941,
446754,
448240,
455383,
461485,
461491,
464982,
466046,
468118,
469245,
470234,
472001,
472606,
472607,
472673,
472877,
473830,
473907,
474660,
474673,
1224550,
1225417,
1226812,
1227915,
1227933,
1228160,
1231369,
1231457,
1231461,
1231464,
1234327,
1234349,
1236930,
1237311,
1241824,
1242506,
1242667,
1242888,
1251333,
1252426,
1259080,
1259081,
1261269,
1261270,
1261271,
1261272,
1261273,
1261274,
1264119,
1264759,
1265124,
1265757,
1266769,
1270269,
1277660,
1277678,
1277746,
1277834,
1278234,
1281424,
1281425,
1281427,
1281428,
1281429,
1282222,
1282573,
1285920,
1289668,
1293761,
1293999,
1296488,
1296524,
1297410,
1318288,
1323977,
},
["Alliance Footman"] = {
281653,
281656,
},
["Alliance Rifleman"] = {
281658,
281660,
},
["Alliance Priest"] = {
281662,
281664,
},
["Alliance Knight"] = {
281666,
281668,
},
["Recruit Troops"] = {
281669,
},
["[DNT] Finale Summons"] = {
281673,
281674,
281675,
281676,
281677,
281678,
281679,
281680,
281682,
281683,
281684,
281685,
281686,
281687,
281688,
281805,
},
["Cosmetic Scene - Ships Attacking Daelin's Gate"] = {
281681,
},
["Silver Hand Dummy"] = {
281695,
},
["Fail Quest \"Cities in Dust\" [DNT]"] = {
281701,
},
["Shield of Swirling Storms"] = {
281702,
},
["Zul Jump Pad Visual [DNT]"] = {
281703,
},
["Wartorn Essence"] = {
281708,
281731,
281732,
281733,
281734,
281745,
281746,
281747,
281748,
281749,
281755,
281756,
281757,
281758,
281759,
281760,
281761,
281762,
281763,
281764,
281775,
281776,
281777,
281778,
281779,
283452,
283453,
283454,
283456,
283457,
283463,
283464,
283465,
283466,
283467,
283468,
283469,
283470,
283471,
283472,
283473,
283474,
283475,
283477,
283478,
286022,
286024,
286070,
286071,
286072,
286073,
286074,
288770,
288771,
306013,
306019,
306021,
306022,
306023,
306034,
306035,
306036,
306037,
306038,
306044,
306045,
306046,
306047,
306048,
306054,
306055,
306056,
306057,
306058,
306064,
306065,
306066,
306067,
306068,
306104,
306105,
309914,
309915,
309916,
309917,
309918,
309924,
309925,
309926,
309927,
309928,
309945,
309946,
309947,
309948,
309949,
311093,
311094,
},
["Force Cast Fail State Spells [DNT]"] = {
281710,
},
["Cut of Death"] = {
281711,
281712,
},
["Death's Reward"] = {
281713,
},
["Vile Bile"] = {
281720,
281721,
},
["Seabreeze"] = {
281723,
281724,
},
["Captain's Dustfinders"] = {
281725,
},
["Anchor Chain Girdle"] = {
281726,
},
["Restlessness"] = {
281735,
281736,
281738,
281739,
281744,
},
["Flask of Invisibility (DNT)"] = {
281790,
},
["Precision Module"] = {
281791,
},
["Iteration Capacitor"] = {
281792,
},
["Play Music (DNT)"] = {
281793,
290710,
290713,
290715,
290716,
291105,
294681,
318226,
318229,
318230,
318231,
318232,
359038,
369013,
373278,
388457,
407783,
413384,
413389,
413390,
425238,
464260,
},
["Efficiency Widget"] = {
281794,
},
["Adaptive Circuit"] = {
281795,
},
["\"Cities in Dust\" Quest Accept [DNT]"] = {
281811,
},
["Under Cover of Darkness/The Imposter: Mod Stealth Level [DNT]"] = {
281836,
},
["Tradewinds"] = {
281841,
281842,
281843,
281844,
},
["Bwonsamdi's Great Day"] = {
281848,
},
["Root & Ignore Gravity [DNT]"] = {
281855,
},
["[DNT] Death Trigger"] = {
281867,
281869,
},
["7.0 Artifacts - Warlock Order Formation - Start Scenario - Backup Area Trigger Teleport [DNT]"] = {
281868,
},
["Flight Master's Whistle Upgrade: Warfronts"] = {
281872,
},
["Test Pet"] = {
281878,
},
["Blood Troll Cannibalize (DNT)"] = {
281885,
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
["_JKL - Mod Stat Test [DNL]"] = {
281896,
},
["Grizzek Rocket Hop"] = {
281901,
281902,
281917,
281920,
281921,
281922,
},
["Azerite Charge"] = {
281906,
283371,
454437,
454438,
454439,
},
["Taunt Proc Aura"] = {
281908,
},
["Secret Fish"] = {
281910,
345099,
},
["Murderous Swipes"] = {
281913,
281914,
},
["Queue for Darkshore"] = {
281915,
},
["Shadows of the Hunt"] = {
281919,
},
["Super Heroic Landing"] = {
281923,
},
["Zeppelin Burning"] = {
281924,
},
["Clear Weather"] = {
281929,
},
["Fatal Ambush"] = {
281932,
},
["Angry Ape"] = {
281938,
},
["Carrying Chibo"] = {
281941,
281945,
},
["Proper Recklessness"] = {
281942,
},
["Bot Scrambler"] = {
281944,
281947,
290091,
},
["Drop Chibo"] = {
281946,
},
["Minnow Vac - Spawn Fish"] = {
281948,
},
["Blazing Bullet"] = {
281949,
},
["Civilized Slap"] = {
281950,
},
["Hundred Fathom Lure"] = {
281953,
},
["Pterrordax Swoop"] = {
281954,
289674,
},
["FX - Test - Mind Blast + Stun"] = {
281957,
},
["FX - Test - Mind Blast + Stun (5 sec)"] = {
281958,
},
["Combined Power"] = {
281959,
},
["Poisonous Pufferfish"] = {
281964,
281976,
281977,
281988,
},
["Disable Landmine"] = {
281966,
},
["Tantalizing Flames"] = {
281980,
281981,
281982,
281989,
281992,
281995,
},
["Piranhado"] = {
281983,
281984,
281985,
281990,
281996,
},
["Pufferfish Poison"] = {
281993,
},
["Chibo Hurt"] = {
281994,
},
["Crashing Heal"] = {
281998,
284505,
},
["Mending Tides"] = {
281999,
1238147,
},
["Erics Test"] = {
282000,
},
["[DNT] Despawn and Slow Fall"] = {
282006,
282008,
},
["Rejoin Fight"] = {
282015,
},
["Love is in the Arrow"] = {
282024,
282027,
},
["Off-Hand Strike"] = {
282028,
},
["Niuzao's Iron Hoof"] = {
282029,
},
["Multi-Sided Strike"] = {
282030,
284028,
284064,
284065,
284066,
284067,
284068,
284069,
284074,
285672,
285818,
286995,
287308,
287310,
287312,
287314,
287943,
290069,
290070,
},
["Fire in the Mist"] = {
282031,
288639,
},
["Ring of Hostility"] = {
282032,
284146,
284656,
284668,
290308,
297568,
},
["Jade Serpent"] = {
282033,
284155,
284157,
284159,
290721,
},
["Fire Thrower"] = {
282034,
},
["Blazing Phoenix"] = {
282040,
},
["Spirit Reflections"] = {
282048,
284173,
284174,
284425,
284426,
284427,
284428,
},
["Expose"] = {
282050,
282085,
432965,
435401,
438845,
1262501,
},
["Unexposed"] = {
282070,
},
["Righteous Hammer"] = {
282073,
},
["Divine Mallet"] = {
282074,
282077,
287439,
},
["Philip Carter Tracey - Send Event"] = {
282075,
},
["Light's Avatar"] = {
282078,
282091,
},
["Loa's Pact"] = {
282079,
282080,
},
["Disrobing Strike"] = {
282081,
},
["Bestial Combo"] = {
282082,
289556,
},
["Bestial Smash"] = {
282083,
283078,
},
["Putrid Slime"] = {
282084,
306806,
306807,
326176,
},
["BOOM-O-MATIC 9000"] = {
282086,
282123,
282125,
286694,
377676,
377680,
383995,
383996,
},
["Cloth Scrap"] = {
282088,
},
["Hammer of Vengeance"] = {
282092,
282096,
282097,
282108,
282127,
282132,
},
["Gift of Wind"] = {
282098,
288304,
288305,
290570,
},
["Stripstorm"] = {
282099,
282100,
282101,
282102,
282103,
},
["Periodic Fire Damage"] = {
282106,
},
["Pa'ku's Wrath"] = {
282107,
282109,
282118,
282827,
283690,
},
["Embody Hero: Plague Knight"] = {
282111,
},
["Enduring Vengeance"] = {
282112,
},
["Infiltrating"] = {
282119,
303381,
303398,
327354,
360337,
440319,
},
["Restore Alternate Power"] = {
282120,
},
["Abominable Enrage"] = {
282122,
},
["Carry Sack (Peasant)"] = {
282130,
},
["Keen Eyes"] = {
282133,
303372,
323554,
362738,
},
["Crawling Hex"] = {
282135,
282136,
283193,
290572,
290573,
290610,
},
["Tantalizing Musk"] = {
282137,
},
["Tempting Offer"] = {
282138,
},
["Fast and Flatulent"] = {
282141,
},
["Titillating Proposition"] = {
282145,
},
["Plague Rot"] = {
282146,
322490,
322491,
322492,
329112,
329116,
341565,
},
["Emergency Evacuation"] = {
282150,
},
["Buster Cannon"] = {
282153,
282182,
283004,
287851,
287890,
288166,
289928,
290502,
290704,
},
["Divine Siegebreaker"] = {
282154,
},
["Gonk's Wrath"] = {
282155,
282830,
290700,
},
["Void Stone"] = {
282158,
284684,
284716,
285885,
286764,
286765,
286766,
287240,
},
["Tempest Caller"] = {
282162,
284569,
284597,
285884,
286748,
286749,
286750,
287233,
291370,
291376,
291441,
291453,
},
["Sinister Combatant's Satin Bracers"] = {
282164,
282165,
282166,
},
["Sinister Combatant's Satin Belt"] = {
282168,
282169,
282170,
},
["Trident of Deep Ocean"] = {
282171,
283088,
284768,
284769,
285883,
286688,
286689,
286690,
287237,
},
["WA Carry Log Stack (Upper Body Anim Kit)"] = {
282172,
1230804,
},
["Kaldorei Sentinel"] = {
282173,
282274,
},
["Sinister Combatant's Satin Pants"] = {
282175,
282176,
282177,
},
["Reverberating Slam"] = {
282179,
282180,
289055,
311116,
372971,
372973,
},
["Reverberating Echo"] = {
282181,
},
["Sabotage Plague Bombs"] = {
282189,
},
["Megatomic Seeker Missile"] = {
282190,
282212,
282213,
282215,
},
["Sinister Combatant's Satin Mittens"] = {
282191,
282192,
282193,
},
["Sinister Combatant's Satin Boots"] = {
282194,
282195,
282196,
},
["Carry Plague Bomb"] = {
282197,
282232,
313308,
},
["Potion of Tides"] = {
282198,
},
["Summon Spikey"] = {
282200,
},
["Abomination In Combat Spells"] = {
282201,
},
["Sinister Combatant's Satin Cloak"] = {
282204,
282275,
282276,
},
["Burned Out"] = {
282207,
369571,
369576,
},
["Potion of Tempest"] = {
282219,
},
["Pandaria Human Peasant Box Carry"] = {
282221,
},
["Potion of Storms"] = {
282224,
},
["Grant Abomination In Combat Spells"] = {
282226,
},
["Abomination Out of Combat Spells"] = {
282231,
},
["Darktide Harpoon"] = {
282234,
282239,
282240,
},
["Apetagonizer 3000"] = {
282236,
282247,
},
["WA Carry Bomb Thunder Hold New Peasant"] = {
282237,
},
["Plague Bomb Toss"] = {
282238,
},
["Apetagonize"] = {
282243,
},
["Push Mine Cart"] = {
282244,
},
["Drew's Test Spell"] = {
282246,
},
["Kaldorei Archer"] = {
282251,
282267,
},
["Kaldorei Hunter"] = {
282253,
282273,
},
["Druid of the Branch"] = {
282256,
282272,
},
["Forsaken Alchemist"] = {
282258,
282279,
},
["Forsaken Lancer"] = {
282260,
282280,
},
["Forsaken Deathguard"] = {
282262,
282282,
},
["Forsaken Deadshot"] = {
282265,
282283,
},
["Keeper of the Grove Out of Combat Spells"] = {
282266,
},
["Keeper of the Grove In Combat Spells"] = {
282268,
},
["Moonglaive"] = {
282269,
282271,
286274,
},
["Sinister Combatant's Bow"] = {
282277,
282278,
282281,
},
["Embody Hero: Keeper of the Grove"] = {
282284,
},
["Sinister Combatant's Mail Armguards"] = {
282287,
282288,
282289,
},
["Sinister Combatant's Mail Waistguard"] = {
282290,
282291,
282292,
},
["Darktide Orb"] = {
282294,
282295,
},
["Abominable Enrage Ready"] = {
282297,
},
["Summon Kaldorei Chimaera"] = {
282300,
},
["Kaldorei Chimaera"] = {
282301,
282304,
},
["Sinister Combatant's Mail Leggings"] = {
282302,
282303,
282305,
},
["Sinister Combatant's Mail Gauntlets"] = {
282306,
282307,
282308,
},
["Sinister Combatant's Mail Treads"] = {
282309,
282310,
282311,
},
["Sinister Combatant's Leather Armguards"] = {
282312,
282313,
282314,
},
["Sinister Combatant's Leather Waistguard"] = {
282318,
282319,
282320,
},
["Sinister Combatant's Leather Leggings"] = {
282321,
282322,
282323,
},
["Sinister Combatant's Leather Gauntlets"] = {
282324,
282325,
282326,
},
["Sinister Combatant's Leather Treads"] = {
282327,
282328,
282329,
},
["Gripping Roots"] = {
282332,
},
["Pouch of Smoke Bombs"] = {
282333,
282350,
},
["Cleanup Smoke Bombs"] = {
282335,
},
["Sea Giant Form"] = {
282336,
287619,
},
["Sinister Combatant's Intuitive Staff"] = {
282343,
282344,
282345,
},
["Grunt Guardian"] = {
282348,
},
["Abomination: Summon Vehicle"] = {
282355,
},
["Use Ship Guns"] = {
282357,
},
["Pressure Release"] = {
282362,
473245,
},
["Summon Proudmore Gyrphon"] = {
282366,
282369,
},
["Proudmore Gryphon - Exit at Ship"] = {
282367,
},
["Mirjam's Marvelous Tonic"] = {
282368,
},
["Embody Hero: Abomination"] = {
282374,
},
["Proudmore Gryphon - Exit at Target"] = {
282375,
},
["Cosmetic - Ice Bridge"] = {
282376,
},
["Enraged Ape"] = {
282379,
},
["Furious Ape"] = {
282380,
},
["Sentinel's Glaive"] = {
282381,
284213,
290163,
290164,
290174,
},
["Naga Witch Form"] = {
282383,
},
["Shear Mind"] = {
282384,
},
["Makrura Form"] = {
282385,
287686,
},
["Aphotic Blast"] = {
282386,
283524,
},
["Crab Pirate Form"] = {
282387,
287613,
},
["Huntress"] = {
282388,
},
["Servo-Claws"] = {
282393,
282394,
},
["Contribute Iron"] = {
282396,
282455,
282457,
282461,
282492,
282501,
282529,
282971,
},
["Contribute Wood"] = {
282397,
282456,
282458,
282462,
282496,
282503,
282531,
282972,
},
["Death Knell"] = {
282399,
282412,
},
["Gnomish Force Shield"] = {
282401,
},
["Spark Pulse"] = {
282406,
282408,
284283,
289226,
289228,
289232,
289233,
},
["Death Touched"] = {
282415,
},
["Combat Phase Aura"] = {
282421,
353039,
},
["Storm Scales"] = {
282422,
282436,
283678,
283687,
},
["Ripe Green Cabbage"] = {
282426,
},
["Yummy Veggies"] = {
282429,
},
["Lacerating Claws"] = {
282444,
289560,
1244632,
},
["Train Troops"] = {
282445,
284910,
},
["Kimbul's Wrath"] = {
282446,
282447,
282597,
282834,
283500,
283508,
283691,
290617,
},
["Summon Short-Fused Bomb Bots"] = {
282460,
282554,
282555,
282556,
},
["Shadowy Ghost Visual State, Purple"] = {
282464,
299145,
},
["Synchronous Thread - Aura"] = {
282465,
},
["Voodoo Blast"] = {
282467,
282468,
282469,
282471,
},
["Summon Wavecrest Gyrphon"] = {
282470,
282600,
},
["Wavecrest Gryphon - Exit at Target"] = {
282472,
282601,
290064,
},
["Mending Time"] = {
282473,
},
["Altar of Elders"] = {
282478,
282849,
},
["Spears"] = {
282481,
1288800,
1293620,
},
["Chronal Acceleration"] = {
282482,
},
["Grove Spores"] = {
282483,
},
["Crippling Gash"] = {
282484,
284221,
},
["Summon Ub3r-Improved Target Dummy"] = {
282485,
},
["Summon Glaive Thrower"] = {
282490,
},
["Requisition Troops"] = {
282494,
},
["Ping Assassin"] = {
282504,
},
["Temporal Recall"] = {
282505,
282506,
},
["Vine Grab"] = {
282507,
},
["CK Test Heartbeat Buff"] = {
282510,
},
["Miranda's Test Aura"] = {
282512,
},
["Time Portal"] = {
282513,
411957,
1220764,
},
["Visage from Beyond"] = {
282515,
287817,
},
["Ub3r Breath"] = {
282516,
},
["Terrifying Echo"] = {
282517,
},
["Summon Ub3r S3ntry Mk. X8.0"] = {
282519,
},
["Death Specter"] = {
282523,
282526,
},
["Coalesce Void"] = {
282524,
},
["Invent!"] = {
282525,
282539,
282591,
298196,
298221,
},
["Death Empowerment"] = {
282533,
},
["Synchronous Thread - Mend Rift - Effect"] = {
282534,
294228,
},
["Agent of Demise"] = {
282540,
},
["Deathly Slam"] = {
282543,
282544,
},
["Deathly Echo"] = {
282545,
},
["Void Tremor"] = {
282552,
},
["Armory"] = {
282557,
285157,
},
["Dark Herald"] = {
282561,
},
["Promises of Power"] = {
282562,
282566,
287770,
},
["Unlearn First Aid Bandages - Tailoring Not Present"] = {
282563,
},
["Unlearn First Aid Anti-Venoms - Alchemy Not Present"] = {
282564,
},
["Mooncrazed"] = {
282574,
},
["Summon Siege Cannon"] = {
282575,
318237,
},
["Wood Stores - Can Collect"] = {
282576,
},
["Resource Stores"] = {
282577,
},
["Error - Too Much Wood"] = {
282579,
},
["Summon Siege Cannon - Aura"] = {
282580,
},
["Error - No Wood to Collect"] = {
282581,
},
["Bonfire Glow"] = {
282583,
},
["Delormi's Glitter"] = {
282587,
},
["Cerebral Assault"] = {
282589,
285154,
},
["Bleeding Wounds"] = {
282592,
},
["Summon Siege Cannon - Aura - Cancel"] = {
282593,
},
["Cosmetic - ChannelCastDirected Breakable (With Arcane)"] = {
282595,
},
["Altar"] = {
282598,
285156,
},
["Plague Bomb Barrage"] = {
282602,
282612,
},
["Portal: Old Merchant Road"] = {
282603,
},
["Unstable Azerite Flare"] = {
282604,
},
["Thick Skinned"] = {
282605,
},
["Unlearn Feathered Luffa - Tailoring Not Present"] = {
282606,
},
["Tree of Ages"] = {
282607,
},
["Tree of Eternity"] = {
282608,
},
["Eldritch Revelation"] = {
282617,
282619,
282623,
},
["Witness the End"] = {
282621,
283540,
291580,
291582,
},
["Unstable Azerite Blast"] = {
282624,
},
["Summon Blaze"] = {
282626,
},
["Incomplete Form"] = {
282630,
361934,
362020,
},
["Krag'wa's Wrath"] = {
282633,
282635,
282636,
282683,
284709,
},
["Glow Owl"] = {
282662,
282663,
},
["Gear Pile Effect"] = {
282665,
},
["Pact of the Restless"] = {
282675,
},
["Unlearn Inscription Recipes - Draenor Inscription Not Learned (DNT)"] = {
282677,
},
["Kul Tiran Charger"] = {
282682,
},
["Grove Gallop"] = {
282687,
},
["Restore the Trident"] = {
282688,
},
["Azerite Burning"] = {
282691,
},
["Synchronous Thread - Mend Rift - Visual"] = {
282697,
},
["Find the Ocean Relic"] = {
282698,
282712,
282714,
},
["Hurl Lightning"] = {
282700,
282706,
},
["Enlist Soldier"] = {
282701,
282704,
},
["Void Stone Combat Area"] = {
282705,
},
["Breathe Deep Marker Buff"] = {
282707,
},
["Summon Krackleboom's Balloon"] = {
282708,
},
["Pirate Den"] = {
282711,
},
["Pollenation Gas"] = {
282713,
},
["Into the Dagger"] = {
282717,
},
["Take the Portal"] = {
282722,
282987,
},
["Taxi Path Test"] = {
282725,
},
["Holding Horde War Banner"] = {
282732,
299384,
},
["Breathe Deep Marker Periodic"] = {
282733,
},
["Breathe Deep Marker Search"] = {
282734,
},
["Blight-Coated"] = {
282735,
},
["Loa's Wrath"] = {
282736,
},
["Embrace of the Void"] = {
282738,
283012,
283053,
283156,
283665,
284733,
284734,
286769,
286770,
},
["Zanchul Seance Phase"] = {
282739,
},
["Local Transportation - Boralus [DNT]"] = {
282740,
},
["Umbral Shell"] = {
282741,
284722,
286771,
295179,
295271,
1251586,
1258176,
1260199,
1291714,
},
["Storm of Annihilation"] = {
282742,
282743,
284583,
284601,
286754,
286755,
},
["Local Transportation - Zuldazar [DNT]"] = {
282744,
},
["The Fabric of Time"] = {
282746,
},
["Iwen's Enchanting Rod"] = {
282748,
287494,
},
["Custody of the Deep"] = {
282750,
283066,
283070,
283075,
283092,
284772,
284801,
284803,
284804,
284806,
286696,
286698,
286701,
286704,
292650,
292653,
292675,
},
["Faerie Dragon Out of Combat Spells"] = {
282754,
},
["Embody Hero: Faerie Dragon"] = {
282756,
},
["Faerie Dragon In Combat Spells"] = {
282757,
},
["Altar Combat Area"] = {
282758,
},
["Horde War Banner (Small)"] = {
282759,
},
["Bombs Ready"] = {
282760,
},
["Bombs Gone"] = {
282761,
282762,
},
["Lunar Spit"] = {
282763,
},
["Inert Golem Stun"] = {
282764,
},
["Re-enchanting Tide Watcher"] = {
282765,
},
["Animate Debris"] = {
282767,
},
["Tranquil Moonlight"] = {
282768,
},
["Enchant Tide Watcher"] = {
282769,
},
["Oceanic Embrace"] = {
282770,
282777,
282788,
282940,
},
["Naga Hide"] = {
282771,
298441,
298442,
298461,
298466,
300789,
300797,
300800,
301076,
},
["Tank Shot"] = {
282776,
},
["Destroy Supplies"] = {
282782,
},
["Cutting"] = {
282784,
327194,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual)"] = {
282787,
},
["Trigger Pa'ku's Wrath"] = {
282789,
},
["Remove Banner"] = {
282790,
},
["Loa Wrath Controller"] = {
282792,
},
["Trigger Akunda's Wrath"] = {
282793,
},
["Administer Cure-all"] = {
282794,
},
["Volatile Cure-all"] = {
282796,
287420,
},
["Defender - Has Discovered Attacker's Portal Camp"] = {
282797,
},
["Faerie's Light"] = {
282798,
},
["Flight of the Faeries"] = {
282799,
},
["Platinum Plating"] = {
282801,
299869,
},
["Sinister Combatant's Etched Vessel"] = {
282803,
282804,
282805,
},
["Sinister Combatant's Discombobulator"] = {
282806,
282807,
282808,
},
["Sinister Combatant's Stormsteel Destroyer"] = {
282809,
282810,
282811,
},
["Severed Anguish"] = {
282812,
282813,
282814,
282817,
},
["Devour Thoughts"] = {
282818,
282819,
318771,
},
["Fire - large Cosmetic"] = {
282821,
},
["Summon Pa'ku"] = {
282822,
},
["Cry of the Fallen"] = {
282823,
286060,
286077,
286164,
286168,
286209,
286211,
286212,
286213,
},
["Stolen Stealthman 55"] = {
282824,
},
["Goblin Shock-Ward"] = {
282826,
},
["Summon Crawler Mine"] = {
282829,
285728,
287343,
287349,
287350,
287373,
287374,
287375,
287376,
287433,
287434,
287435,
287436,
470541,
470547,
470558,
470559,
},
["Power Walk"] = {
282832,
},
["[REUSE ME] MTMM"] = {
282836,
},
["Crawler Mine - Abandon Vehicle"] = {
282837,
285734,
287345,
},
["Build Glaive Thrower"] = {
282838,
},
["Kul Tiran Orphan Whistle"] = {
282840,
},
["Arctic Armor"] = {
282841,
287282,
287284,
287418,
},
["Summon Akunda Caster"] = {
282846,
},
["Harpoon Launcher - Naga Visual"] = {
282848,
},
["Attacker - Has Gone Through Portal"] = {
282850,
},
["Sinister Combatant's Sorcerous Scepter"] = {
282851,
282855,
282857,
},
["Darktide Cannon Death"] = {
282852,
},
["Summon Crawler Mine - Aura"] = {
282856,
},
["Sinister Combatant's Polearm"] = {
282859,
282860,
282861,
},
["Sinister Combatant's Shanker"] = {
282862,
282863,
282864,
},
["Sinister Combatant's Spellblade"] = {
282865,
282866,
282867,
},
["Sinister Combatant's Deckpounder"] = {
282868,
282869,
282870,
},
["Sinister Combatant's Cutlass"] = {
282871,
282872,
282873,
},
["Glaive Bombardment"] = {
282875,
282877,
282880,
282881,
282882,
282883,
282884,
282885,
282890,
282891,
282892,
283312,
284334,
288042,
288043,
288044,
},
["Sinister Combatant's Shield"] = {
282876,
282878,
282879,
},
["Abyssal Collapse"] = {
282886,
284809,
},
["Mine Stopper"] = {
282888,
},
["Sinister Combatant's Plate Armguards"] = {
282889,
283237,
283238,
},
["Throw Stone"] = {
282893,
1214711,
},
["Summon Crawler Mine - Aura - Bridge Approach"] = {
282897,
},
["Buzz Saw"] = {
282898,
282945,
291263,
450580,
452715,
452716,
},
["Portal Available"] = {
282899,
},
["Piston Smasher"] = {
282900,
282942,
282943,
},
["Capture Point Credit"] = {
282911,
334875,
},
["Relic of Antiquity"] = {
282912,
283157,
},
["Storm Attunement"] = {
282915,
393359,
},
["Oceanic Attunement"] = {
282916,
},
["Fill 'er up!"] = {
282917,
},
["Summon Dori'thur"] = {
282919,
282920,
},
["Trigger Gonk's  Wrath"] = {
282922,
},
["No Touching"] = {
282924,
},
["Cancel Dori'thur"] = {
282925,
},
["Flavor Spell"] = {
282928,
},
["Shatter Azerite"] = {
282929,
282933,
282956,
282958,
282959,
282960,
282961,
},
["Example"] = {
282930,
363587,
},
["Summon Timeweaver Delormi"] = {
282931,
},
["Timeweaver Delormi is Near"] = {
282932,
},
["Trigger Kimbul's  Wrath"] = {
282937,
283523,
},
["Flames of Punishment"] = {
282939,
283063,
287513,
287659,
},
["Summon Azerite Chest"] = {
282941,
},
["Our War Continues Kill Credit"] = {
282948,
},
["Give Letter"] = {
282950,
},
["Saboteur Nearby"] = {
282951,
},
["Inspecting..."] = {
282953,
282954,
282955,
},
["Hide-No-More 2000"] = {
282957,
},
["Spy Reveal Enabled"] = {
282967,
347937,
},
["Ocean's Release"] = {
282968,
},
["Carry Crates"] = {
282973,
454194,
470659,
470660,
},
["The Ub3r-Spanner"] = {
282975,
},
["Chronal Aura"] = {
282977,
},
["Always Fail Aura"] = {
282984,
},
["Summon Goblin Hellion"] = {
282988,
},
["Goblin Hellion - Exit at Target"] = {
282989,
},
["Summon Riding Bat"] = {
282990,
},
["Summon Rusty Seafinch"] = {
282991,
282992,
},
["Summon Russel the Bard"] = {
282993,
282994,
},
["Melodic Barrage"] = {
282995,
282996,
},
["Summon Erma Milforth"] = {
282997,
282998,
},
["Ravasaur Leash"] = {
283000,
},
["Portal Effect: Suramar Jeweled Estate"] = {
283001,
},
["On Deck Cosmetic"] = {
283003,
},
["Summon Reconfigured Perimeter Sentry"] = {
283007,
},
["Shocking Strike"] = {
283013,
309757,
},
["Puddle Stomp"] = {
283017,
283018,
},
["Spray Brine"] = {
283024,
283064,
},
["Trigger On Deck Cosmetic"] = {
283028,
283029,
283030,
283031,
284600,
284603,
},
["Store Combat Area"] = {
283034,
},
["Trigger Infinite Shade of Delormi Exit"] = {
283047,
},
["Summon Hades Prescott"] = {
283057,
283058,
},
["Decrypt"] = {
283065,
},
["Phasing Aura"] = {
283068,
283937,
},
["Megatomic Fire"] = {
283069,
},
["Summon Time Rift"] = {
283074,
},
["Discombobulator Beam"] = {
283076,
},
["Sea Salt Shield"] = {
283080,
},
["Portal Effect: Northrend Bronze Dragonshrine"] = {
283081,
},
["Order Cannoneers"] = {
283082,
283083,
},
["Horde Cannoneers Waiting"] = {
283084,
},
["Ub3r-Module: Training Dummy"] = {
283094,
},
["Increase Size - Cosmetic"] = {
283095,
426033,
449967,
},
["Ub3r-Module: Short-Fused Bomb Bots"] = {
283098,
283399,
},
["Timeweaver Delormi Channel"] = {
283099,
},
["Ub3r-Module: S3ntry MK X8.0"] = {
283100,
},
["Trident Head"] = {
283101,
284416,
},
["Trident Haft"] = {
283102,
284417,
},
["Holding Treasure Sack + Pirate Flag (Vulpera Male)"] = {
283103,
},
["Mech Explosion"] = {
283113,
},
["Venture Co. Grill-Gun"] = {
283117,
283118,
},
["Embody Hero: Banshee"] = {
283121,
},
["Banshee Out of Combat Spells"] = {
283122,
},
["Banshee In Combat Spells"] = {
283123,
},
["Storm Clap"] = {
283124,
},
["Toss Grog"] = {
283125,
283138,
},
["Deathly Wail"] = {
283127,
283129,
286919,
286920,
286947,
287101,
287102,
},
["Planting Azerite Bomb"] = {
283128,
},
["Grave Eruption"] = {
283130,
},
["Time Portal Increase"] = {
283131,
},
["Time Portal Decrease"] = {
283132,
},
["Pulse of the Undying"] = {
283136,
},
["Empower Relic"] = {
283139,
283141,
},
["Strength of the Graveborn"] = {
283140,
},
["Magneto-Arm"] = {
283143,
283146,
283534,
283551,
295699,
305278,
305281,
},
["On Deck"] = {
283144,
},
["Anguished Momentum"] = {
283147,
},
["Summon Alliance Gyrocopter"] = {
283148,
283162,
},
["Mount Chimaera"] = {
283150,
},
["Graveborn Mark"] = {
283151,
283152,
},
["Alliance Gyro Copter - Exit at Target"] = {
283158,
},
["Ride Gryphon Hatchling"] = {
283160,
},
["Giant Crab"] = {
283161,
283164,
},
["Riverboat Machine Gun"] = {
283165,
283166,
},
["Timeweaver Delormi Pre-Portal Channel: Caverns of Time"] = {
283168,
},
["Ping Timeweaver Delormi - Activate Channel"] = {
283169,
},
["Ping Timeweaver Delormi - Deactivate Channel"] = {
283170,
},
["Ride Misha"] = {
283171,
283172,
},
["Summon Rexxar  (DNT)"] = {
283175,
},
["Summon Zelling   (DNT)"] = {
283176,
},
["Timeweaver Delormi 3 Sec Channel"] = {
283177,
},
["Ride Misha  (DNT)"] = {
283178,
},
["Arcing Leap"] = {
283182,
283183,
283184,
},
["Fistful of Axes"] = {
283186,
283203,
283205,
},
["SMaSH Tun"] = {
283188,
},
["Reading Scroll"] = {
283191,
430024,
},
["Spent Grains"] = {
283192,
286161,
},
["Kill Credit: Declaration Witnessed"] = {
283194,
},
["Conversation: Declaration"] = {
283195,
},
["Delay"] = {
283197,
332778,
345449,
415243,
439107,
461613,
469599,
},
["Cancel Conversation: Declaration"] = {
283198,
},
["Cold Crash"] = {
283199,
286117,
286167,
},
["Cargo Rope"] = {
283200,
283201,
283204,
},
["Leave"] = {
283202,
302724,
387078,
407845,
440945,
447223,
460640,
472431,
1217012,
},
["Azerite Missile Blast (DNT)"] = {
283210,
},
["Directed Azerite Blast"] = {
283213,
283214,
283220,
283221,
283224,
},
["Guarded Stance"] = {
283216,
},
["Hold Purple Flame"] = {
283217,
284718,
},
["Rallying Cry!"] = {
283222,
283223,
305509,
305510,
},
["Embody Hero: Dryad"] = {
283225,
},
["Dryad Out of Combat Spells"] = {
283226,
},
["Dryad In Combat Spells"] = {
283227,
},
["Conversation: Instructions"] = {
283228,
},
["Bwonsamdi's Infusion"] = {
283232,
},
["Woodland Poison"] = {
283233,
},
["Verdant Spear"] = {
283234,
},
["Hand of the Sea"] = {
283235,
284525,
},
["Sinister Combatant's Plate Waistguard"] = {
283239,
283240,
283241,
},
["Sinister Combatant's Plate Greaves"] = {
283242,
283243,
283244,
},
["Sinister Combatant's Plate Gauntlets"] = {
283245,
283247,
283248,
},
["Anims: Stand/Run/Fly/Swim/Walk/Sprint -> Hover"] = {
283246,
},
["Sinister Combatant's Plate Boots"] = {
283249,
283250,
283251,
},
["Conversation: On Strike"] = {
283253,
},
["Boat to Anglepoint Wharf"] = {
283254,
283607,
},
["Witch Doctor Channel"] = {
283256,
},
["Spiritwalker Channel"] = {
283257,
},
["Gnashing Vines"] = {
283258,
},
["Creepy Crab"] = {
283261,
},
["Rp Credit"] = {
283263,
289993,
290041,
290098,
290202,
290252,
290306,
290309,
291568,
291955,
294591,
},
["Rp Event Trigger"] = {
283265,
287646,
},
["Exit Iron Star (Teleport)"] = {
283267,
},
["Iron Star Spells"] = {
283268,
},
["Seance - Zanchul"] = {
283269,
283270,
},
["Nature's Empowerment"] = {
283277,
},
["Call of Nature"] = {
283278,
283279,
},
["Cosmetic - Sethrak Wear Radar Dish Helm"] = {
283281,
},
["Hex Priestess Channel"] = {
283283,
},
["Summon Advisor Belgrum"] = {
283284,
},
["Taxi Nodes"] = {
283288,
},
["Maintain Advisor Belgrum Summon"] = {
283289,
},
["Throw Fight Credit"] = {
283292,
},
["Enable Aura (DNT)"] = {
283295,
283296,
283297,
283387,
283389,
287789,
},
["Summon Trained Pterrodax"] = {
283313,
283317,
},
["Well Equipped"] = {
283315,
},
["Crowned Crab"] = {
283316,
},
["Boatride Credit"] = {
283319,
},
["Ride G.M.O.D"] = {
283322,
283325,
283334,
283335,
283340,
283360,
283361,
283881,
283882,
283886,
284694,
284695,
284755,
285182,
285183,
},
["Quantum Storm"] = {
283323,
283344,
},
["Up!"] = {
283327,
301912,
369954,
370397,
},
["Water Flight"] = {
283328,
283346,
283357,
},
["Push Arrow"] = {
283329,
},
["Rumbler's Purse"] = {
283330,
},
["Flying to Drustvar"] = {
283331,
292469,
},
["Iron Star Area Trigger - Damage"] = {
283332,
},
["Lord Admiral's Favor"] = {
283339,
},
["Player Credit Aura"] = {
283343,
316670,
},
["Dragonhawk Ride"] = {
283348,
285614,
},
["Swift Leaf"] = {
283349,
},
["Joyful Spring"] = {
283353,
},
["Brawler's Purse - G.G. Engineering"] = {
283354,
},
["Brawler's Purse - Lord Sylysthrel"] = {
283364,
},
["Brawler's Purse - Xan-Sallish"] = {
283365,
},
["Inquisitor Notley"] = {
283366,
},
["Heart of Thorns"] = {
283368,
283370,
284554,
},
["Void Monster Visual"] = {
283369,
},
["Misha Charge"] = {
283373,
283641,
},
["Azerite Stomp"] = {
283374,
283382,
283385,
},
["Summon Augustus Hawks"] = {
283378,
283379,
},
["Azerite Massacre"] = {
283395,
283396,
},
["Ub3r-Module: Ub3r S3ntry Mk. X8.0"] = {
283401,
},
["Ub3r-Module: Ub3r-Improved Target Dummy"] = {
283403,
},
["Gigavolt Blast"] = {
283411,
288806,
288810,
},
["Aviash - Exit at Target"] = {
283415,
290088,
},
["Teleport Madoran's Study"] = {
283416,
},
["Teleport Old Ironforge"] = {
283418,
},
["Maximum Thrust"] = {
283421,
283422,
283565,
283593,
},
["Send Trigger 42"] = {
283428,
},
["Engineering Expertise"] = {
283430,
},
["Launch T-Shirt"] = {
283434,
283451,
285329,
},
["Summon Sign"] = {
283455,
291486,
354894,
},
["Plague Vulnerability"] = {
283495,
},
["Commandeered Goblin Wrench"] = {
283502,
},
["Suffering Spirits"] = {
283504,
},
["Repair Siege Vehicle"] = {
283506,
},
["Throw Amberseed Bun"] = {
283511,
},
["Empower Xal'atath"] = {
283517,
},
["Infinite Delormi Exit Visual"] = {
283519,
},
["Infinite Dragonflight Transition"] = {
283531,
},
["Elk Form"] = {
283536,
},
["Bird Form"] = {
283537,
},
["Seal Form"] = {
283539,
},
["Infinite Delormi Channel"] = {
283545,
},
["Ultimate Demise"] = {
283548,
},
["Frontal Area Trigger"] = {
283549,
290295,
},
["Infinite Delormi Channel (3 SEC)"] = {
283550,
},
["Curse of Demise"] = {
283552,
283554,
},
["Ejection"] = {
283553,
283592,
283601,
283624,
284704,
284706,
284708,
284710,
284711,
285037,
},
["Sacred Blade"] = {
283572,
283573,
},
["Frost Nova Credit"] = {
283575,
},
["Time Portal Despawn"] = {
283577,
},
["Clone Jaina Passenger"] = {
283581,
},
["frost nova cosmetic"] = {
283589,
283591,
},
["Ride Gyrocopter"] = {
283594,
283599,
386968,
},
["Summon Jaina to Ride Boat"] = {
283603,
},
["Remove maintain summons"] = {
283605,
},
["Soaring Dragon Kite"] = {
283613,
},
["Check if part 4 quests have all been accepted"] = {
283615,
},
["Zandalari Orphan Whistle"] = {
283620,
},
["Sparring Ping"] = {
283622,
283632,
},
["Divine Burst"] = {
283626,
},
["Blinding Faith"] = {
283650,
283651,
},
["Spring-Loaded Flipper"] = {
283653,
},
["Springing Slam"] = {
283654,
283657,
291327,
},
["_JKL - SQL Helper 2"] = {
283656,
},
["Summon Darkforged Crusader"] = {
283663,
},
["Summon Anointed Disciple"] = {
283664,
},
["All Units Attack"] = {
283666,
},
["Crimson Tempest"] = {
283668,
1247227,
},
["Found the Void Stone"] = {
283669,
},
["Chimaera's Call"] = {
283683,
283684,
},
["Akunda's Wrath"] = {
283685,
283692,
286811,
286821,
},
["Seal of Purity"] = {
283686,
},
["Flap Faster"] = {
283688,
289072,
},
["Teleport Ulduar"] = {
283696,
},
["Makarian Undertow"] = {
283701,
},
["Summon Targets"] = {
283704,
283707,
283725,
283758,
},
["Peon Rank 2"] = {
283705,
},
["Seal of Warding"] = {
283709,
283780,
},
["Senior Peon"] = {
283710,
},
["Lead Peon"] = {
283711,
},
["Fiery Death (Knockback)"] = {
283722,
360037,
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
["Cosmetic - MountFlightIdle"] = {
283756,
},
["Peon Hideout"] = {
283761,
},
["Chained by Arthas"] = {
283767,
},
["Storm Spout"] = {
283769,
283793,
283794,
},
["Banshee Summon"] = {
283782,
},
["Kill Credit: Spirit of Vol'jin"] = {
283785,
},
["Black-out"] = {
283786,
284602,
},
["Spirit of Vol'jin"] = {
283791,
283797,
283902,
284773,
284774,
285366,
285368,
287950,
},
["Champion's Light"] = {
283795,
},
["Summon Ruler"] = {
283796,
},
["Baine Bloodhoof"] = {
283798,
},
["Consume the Void"] = {
283799,
284890,
},
["Ping Self - Explode"] = {
283800,
},
["Cosmetic Time Bubble"] = {
283801,
},
["Ping Time Bubble - Deactivate"] = {
283802,
},
["Decrowned"] = {
283806,
},
["Black-body Radiation"] = {
283809,
},
["Summon Leeroy Jenkins"] = {
283814,
283815,
},
["[DNT] Catch-All Completion"] = {
283816,
},
["Visual Aura"] = {
283819,
283835,
},
["AzerMEK Prototype Out of Combat Spells"] = {
283823,
},
["Embody Hero: AzerMEK Prototype"] = {
283824,
},
["AzerMEK Prototype In Combat Spells"] = {
283825,
},
["Experimental Locomotion"] = {
283826,
},
["Awaken Ancient"] = {
283827,
},
["MEKA Buster"] = {
283829,
},
["NanoMEKs"] = {
283831,
},
["Nanocombustion"] = {
283837,
283838,
284762,
},
["Engage Thrusters"] = {
283840,
},
["Summon Alliance Prisoner"] = {
283847,
283848,
},
["Lithia Mech [DNT]"] = {
283849,
283850,
},
["General Trigger 1 to Dori'thur"] = {
283860,
},
["Cancel Maintain Summons"] = {
283861,
290071,
298091,
298406,
298498,
305506,
305921,
},
["Shrapnel Blasta"] = {
283868,
283869,
},
["Arboreal Annihilation"] = {
283877,
288660,
},
["DRILL KILL"] = {
283880,
},
["Summon Mekkatorque"] = {
283885,
311853,
},
["Force Player Into Seat 3 (DNT)"] = {
283887,
283888,
},
["Vaporize Cannon"] = {
283893,
},
["Disenchant Interrupted"] = {
283896,
},
["Spirit of Vol'jin - Clean Up"] = {
283898,
},
["Xal Talk 01"] = {
283906,
},
["Call Xal"] = {
283908,
},
["Rhan'ka's Escape Plan"] = {
283910,
},
["Darkscale's Dire Song"] = {
283911,
},
["Flight Master's Whistle Upgrade: Darkshore Warfront"] = {
283919,
285261,
},
["Carry Bowl"] = {
283920,
},
["Lancer's Charge"] = {
283921,
},
["Xal Talk 02"] = {
283922,
},
["Xal Talk 03"] = {
283923,
},
["Xal Talk 04"] = {
283924,
},
["Xal Talk 05"] = {
283925,
},
["Xal Talk 06"] = {
283926,
},
["Summon Sef Iwen Escort (DNT)"] = {
283927,
},
["Defending Jaina Proudmoore"] = {
283931,
283932,
},
["Judgment: Righteousness"] = {
283933,
},
["Chaste Blessing"] = {
283934,
283936,
},
["Guarded Blessing"] = {
283940,
},
["Xal Talk 07"] = {
283943,
},
["Xal Talk 08"] = {
283944,
},
["Xal Talk 09"] = {
283945,
},
["Xal Talk 10"] = {
283946,
},
["Summon Exploding Magmite Dummy Spell"] = {
283954,
},
["Release Seal"] = {
283955,
},
["Summon Exploding Magmite"] = {
283956,
},
["Summon Horde Prisoner"] = {
283963,
283964,
},
["Hold Disenchantable Item (DNT)"] = {
283967,
283968,
},
["Teleport: Horde Duo"] = {
283971,
},
["Teleport: Alliance Duo"] = {
283972,
},
["Teleport: Monkey Boss"] = {
283973,
283974,
},
["Scenario Teleport"] = {
283975,
294631,
},
["Betting Slip"] = {
283982,
},
["Stolen Supplies"] = {
283983,
},
["Blood-Soaked Top Hat"] = {
283984,
},
["Love Triangle"] = {
283987,
291791,
},
["Cover-Up"] = {
283988,
291792,
},
["Deep in Debt"] = {
283989,
291793,
},
["Lord Sylysthrel"] = {
283990,
},
["Thrall"] = {
283991,
},
["Huge Bag of Souls"] = {
283993,
},
["Shadowy Scroll"] = {
283994,
},
["Signed Confession"] = {
283995,
},
["Talanji Dispel"] = {
283998,
},
["Heart"] = {
284000,
291795,
},
["Hat"] = {
284001,
291796,
421635,
},
["Highest Bidder"] = {
284002,
},
["Lich King"] = {
284003,
},
["Invisible Shadow Monster"] = {
284004,
},
["Jeweled Sword"] = {
284005,
},
["Half-Eaten Amberseed Bun"] = {
284006,
},
["Red Dress Fibers"] = {
284007,
},
["Alliance Spy"] = {
284010,
},
["Bored"] = {
284012,
291800,
417892,
},
["Brutosaur Form"] = {
284013,
},
["Forgery"] = {
284014,
291801,
},
["Platysaur Form"] = {
284015,
},
["Fade to Black and Teleport"] = {
284016,
284019,
284222,
284450,
290451,
291608,
291660,
299934,
299938,
299941,
410216,
410409,
410422,
410425,
410428,
410431,
410434,
410437,
410441,
410443,
410446,
410449,
410452,
410455,
410458,
410461,
410464,
410467,
410470,
410473,
410476,
410479,
410482,
410485,
410488,
410491,
410494,
410524,
410975,
},
["Shoplifting"] = {
284017,
291802,
},
["Zeppelin Spit"] = {
284020,
},
["Pit Boss Buxdoggle"] = {
284022,
},
["Shadowmaster Skrizzik"] = {
284023,
},
["Libbiara Blightrunner"] = {
284024,
},
["Testimony"] = {
284025,
284029,
284030,
284031,
284032,
284033,
284034,
284035,
284036,
284037,
284038,
284039,
284040,
284041,
284047,
284048,
291812,
291813,
291814,
291815,
291816,
291817,
291818,
291819,
291820,
291821,
291822,
291823,
291824,
291825,
291826,
291827,
},
["I Don't Know"] = {
284026,
291807,
},
["Deploy Spark Bot"] = {
284042,
284049,
287691,
288410,
},
["Fire Lob Aura"] = {
284054,
},
["Fire Lob"] = {
284055,
284335,
},
["Play RTC: [TSW] Tyrande's Denial Credit"] = {
284056,
},
["Play RTC: [TSW] Tyrande's Denial"] = {
284057,
},
["Trial by Fire"] = {
284058,
},
["Ancient Drust Relic Visual (DNT)"] = {
284060,
},
["Walking the Shadows"] = {
284063,
},
["Nature's Roots"] = {
284071,
284109,
284110,
284122,
284123,
},
["Hiding in Barrel"] = {
284080,
},
["Ruby Beam"] = {
284081,
284105,
284422,
},
["AzerMEK Beam"] = {
284082,
284127,
284128,
284133,
},
["Out of Hiding"] = {
284085,
},
["Watery Base"] = {
284086,
},
["Successful Defense"] = {
284089,
},
["Sunwell Corruption"] = {
284090,
},
["Heritage of the Zandalari"] = {
284091,
294134,
},
["Send Event - Recruit Ignis"] = {
284092,
},
["Heritage of Kul Tiras"] = {
284093,
294135,
},
["Dive to Safety"] = {
284095,
286123,
},
["Gaze of the Loa"] = {
284098,
},
["Trial"] = {
284099,
291770,
},
["AzerMEK Lazer Area"] = {
284100,
284102,
},
["Summon Talanji"] = {
284104,
285363,
},
["Summon Roots"] = {
284111,
},
["Lithia Respawn Event [DNT]"] = {
284114,
},
["Conversation: Commander Mokor"] = {
284115,
},
["Conversation: Bladeguard Sonji"] = {
284119,
},
["Thunderous Boom"] = {
284120,
284121,
},
["Ping Spell"] = {
284124,
},
["Lithia Clear Mechs [DNT]"] = {
284125,
},
["AzerMEK Beam Channeling"] = {
284129,
},
["Quest Credit: Bitterstone Quarry Captured"] = {
284130,
},
["Car"] = {
284132,
},
["Sinister Challenger's Bounty"] = {
284134,
284136,
284137,
284138,
284139,
},
["Targeted by AzerMEK Beam"] = {
284140,
},
["Kali - Cone Area Test Spell"] = {
284142,
},
["Open Treasure"] = {
284143,
},
["Heavy Thrusters"] = {
284145,
},
["Shinies!"] = {
284147,
284148,
},
["Summon Fractured Memory"] = {
284150,
},
["Quest Credit: Gloomtide Strand Captured"] = {
284156,
},
["Circular Saw"] = {
284158,
},
["Fade Out + In (Until Canceled)"] = {
284160,
409090,
461977,
},
["Voltaic Flash Visual"] = {
284161,
},
["Voltaic Flash"] = {
284165,
284262,
284285,
287183,
287184,
288938,
288941,
288943,
288968,
},
["Genn Leaves War Room"] = {
284170,
},
["Kill AzerMEK Beam Endpoint"] = {
284172,
},
["Hyperdrive Discharge"] = {
284177,
},
["Zeppelin Explosion"] = {
284178,
},
["Ping Kimbul"] = {
284181,
},
["Discouraging Swipe"] = {
284185,
},
["Kill Credit: Roles Collect"] = {
284186,
},
["Bilge Rat for a Day"] = {
284195,
},
["Bilge Rats Banner"] = {
284199,
284343,
},
["Unstable Time Shift"] = {
284206,
},
["Sinister Combatant's Bounty"] = {
284207,
284208,
284209,
284210,
284211,
},
["Azala Guardian Aura"] = {
284229,
},
["Liam Guardian Aura"] = {
284230,
},
["Gonk Event 01"] = {
284231,
},
["Gonk Event 02"] = {
284233,
},
["Gonk Event 03"] = {
284234,
},
["Climbing"] = {
284235,
388277,
417664,
417670,
440041,
1293627,
1293642,
1293645,
1293648,
},
["Kill Credit: Wine Delivered"] = {
284237,
},
["Nomi's Wine"] = {
284238,
},
["Corpse Fling"] = {
284241,
284242,
284246,
284247,
},
["Wine Glass"] = {
284243,
345895,
1264653,
},
["Opening Statements Conversation"] = {
284244,
291828,
},
["Bwonsamdi's Bargain"] = {
284245,
288186,
289422,
289424,
289918,
},
["Paint Sprayers - Green"] = {
284248,
},
["[DNT] Capper RTC"] = {
284250,
284252,
289960,
289961,
292606,
292607,
293785,
293798,
294484,
},
["Summon Brynja"] = {
284261,
284413,
286656,
},
["Bouncing Blade"] = {
284263,
285028,
285047,
285050,
285055,
285056,
285058,
285134,
},
["Magical Redirect"] = {
284264,
},
["Carrying Baby Torga"] = {
284265,
},
["Cancel Summon Brynja"] = {
284272,
},
["Summon Vorrik"] = {
284274,
},
["Contract: 7th Legion"] = {
284275,
284292,
284293,
284294,
},
["Bind Souls"] = {
284276,
284280,
297020,
297021,
1231130,
},
["Contract: The Honorbound"] = {
284277,
284295,
284296,
284297,
},
["Embody Hero Dummy Aura"] = {
284278,
},
["Conversation: Welcome"] = {
284281,
},
["Summon Second Pet"] = {
284284,
287972,
292140,
292142,
414256,
419167,
451888,
},
["On Ship A"] = {
284286,
},
["On Ship B"] = {
284287,
},
["Xal'atath, Blade of the Black Empire"] = {
284289,
},
["Summon Sethraliss"] = {
284300,
},
["Storm Lash"] = {
284302,
284305,
},
["Inspiring Charge"] = {
284308,
286193,
287870,
460033,
},
["Bilge Rat Frenzy"] = {
284309,
},
["Kill Credit - Body Exhumed (DNT)"] = {
284314,
},
["Cooking: Impossible Drop Flag When Stunned Trigger"] = {
284315,
},
["Tidal Volley"] = {
284316,
},
["Clear Storm"] = {
284317,
},
["Sinister Rival's Bounty"] = {
284318,
284319,
284320,
284321,
284322,
},
["Sinister Duelist's Bounty"] = {
284323,
284324,
284325,
284326,
284327,
},
["Sinister Elite Bounty"] = {
284328,
},
["Kill Event"] = {
284329,
},
["Heavy Ash + Embers"] = {
284331,
},
["Inspiring Charge - End"] = {
284336,
286203,
287875,
},
["Summon Jani"] = {
284339,
},
["Cleanse Remains"] = {
284340,
},
["Glowing Red Eyes"] = {
284344,
},
["No Pull"] = {
284348,
},
["Command Brynja"] = {
284351,
286658,
286667,
},
["Raise Dark Ranger"] = {
284353,
284364,
284386,
284387,
291133,
291135,
},
["Murloc Mining"] = {
284355,
284356,
},
["Words of Akunda"] = {
284357,
284358,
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
299653,
},
["Sea Storm"] = {
284360,
284361,
284362,
284365,
284367,
284369,
284370,
},
["Invisible Man Transform Cancel"] = {
284368,
},
["Dust Puff (DNT)"] = {
284372,
},
["Death's Presence"] = {
284376,
},
["Unliving"] = {
284377,
},
["Bwonsamdi Energize"] = {
284380,
},
["Night Warrior Skybox"] = {
284382,
290853,
},
["Sea's Temptation"] = {
284383,
289160,
289178,
},
["Crescent Moon Skybox"] = {
284385,
291501,
},
["Tempting Song"] = {
284404,
284405,
284406,
284410,
284616,
286495,
286496,
},
["Sea's Demise"] = {
284407,
},
["Enchant Runic Power Core"] = {
284415,
},
["Scorching Ground"] = {
284424,
424499,
425438,
425451,
},
["Chi Shock"] = {
284434,
},
["Summon Frost Orb"] = {
284435,
},
["Seal of Reckoning Generate Stack"] = {
284437,
},
["Fiery Keg"] = {
284442,
284759,
},
["Vol'jin's Death Scene"] = {
284444,
},
["Bwonsamdi's Boon"] = {
284446,
284568,
288189,
289169,
290373,
},
["Collect Souls"] = {
284447,
},
["Chi-Ji's Song"] = {
284451,
284453,
286367,
286368,
286369,
286370,
},
["Teleport Loch Modan"] = {
284452,
},
["Realm of Death"] = {
284455,
},
["Three's Company"] = {
284456,
},
["Unleashed Elements"] = {
284463,
},
["Beacon"] = {
284464,
330889,
},
["Unleashed Earth"] = {
284465,
398883,
398941,
},
["Unleashed Fire"] = {
284467,
},
["Aura of Retribution"] = {
284468,
},
["Seal of Retribution"] = {
284469,
},
["Deadly Hex"] = {
284472,
},
["Judgment: Reckoning"] = {
284474,
},
["Spirit Vortex"] = {
284475,
284478,
284479,
},
["Void Stone Combat Area End"] = {
284477,
},
["Free Harvester"] = {
284482,
},
["Chatter"] = {
284483,
},
["Loa Wrath Controller (Mythic)"] = {
284484,
},
["Teleport to Death Realm"] = {
284486,
},
["Green Shield"] = {
284487,
},
["Retribution Wave"] = {
284488,
},
["Trigger Krag'wa's Wrath"] = {
284490,
},
["Disable Green Shield"] = {
284491,
},
["Trigger Bwonsamdi's Wrath"] = {
284492,
284690,
},
["Pulse-quickening Toxin"] = {
284493,
},
["Cancel Death Phase"] = {
284494,
},
["Spawn Nugg/Jussho"] = {
284497,
},
["Mass Teleport Effect"] = {
284498,
},
["Cosmetic - Void Base"] = {
284499,
},
["Bolt Spitter"] = {
284501,
284502,
284503,
292691,
292692,
297952,
},
["Xal Finish"] = {
284504,
},
["Repair Protocol"] = {
284507,
286309,
300171,
},
["Disable Red Shield"] = {
284509,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping"] = {
284510,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping"] = {
284515,
},
["Quickened Pulse"] = {
284519,
1266845,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping"] = {
284520,
},
["Spirit Expulsion"] = {
284521,
},
["Woodland Poison Notify Caster"] = {
284523,
},
["Call To Arms"] = {
284524,
},
["End Multi-Sided Strike"] = {
284526,
},
["Diamond of the Unshakeable Protector"] = {
284527,
},
["Blinding Faith Call"] = {
284528,
},
["Purple Shield"] = {
284532,
},
["Disable Purple Shield"] = {
284534,
},
["Summon Phantom of Retribution"] = {
284540,
},
["Summon Phantom of Rage"] = {
284542,
},
["Summon Phantom of Slaughter"] = {
284543,
},
["Summon Phantom of Ruin"] = {
284544,
284545,
},
["Depleted Diamond"] = {
284546,
},
["Solar Bulwark"] = {
284547,
284548,
284552,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 1 - Ping for Last Question"] = {
284550,
},
["Yellow Shield"] = {
284551,
},
["Disable Yellow Shield"] = {
284553,
},
["Blue Shield"] = {
284555,
},
["Amethyst of the Shadow King"] = {
284558,
},
["Disable Blue Shield"] = {
284560,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 2 - Ping for Last Question"] = {
284564,
},
["8.1 Darkshore - Tyrande - H - \"Black Moon Rising\" - Lieutenant 3 - Ping for Last Question"] = {
284566,
},
["Tailwind Sapphire"] = {
284567,
},
["Orange Shield"] = {
284570,
},
["Play Scene, Lightforged Support (DNT)"] = {
284571,
},
["Disable Orange Shield"] = {
284572,
},
["Tailwinds"] = {
284573,
},
["For Anasterian!"] = {
284579,
},
["Trigger Aura"] = {
284580,
284581,
296335,
296352,
435417,
},
["Wild Azerite Shot"] = {
284589,
289994,
},
["Azerite Bombardment"] = {
284590,
},
["Relinquish Power"] = {
284598,
},
["Disenchanting Carefully"] = {
284604,
},
["Black-out Conversation"] = {
284605,
},
["Ping Quest Complete (DNT)"] = {
284606,
},
["Raise Spirit"] = {
284608,
},
["Ruby of Focused Animus"] = {
284611,
},
["Arcane Teleport Beacon"] = {
284612,
284617,
284619,
},
["Death Realm Native"] = {
284613,
},
["Focused Animus"] = {
284614,
284624,
},
["Balcony Flight"] = {
284615,
290410,
},
["Rumbly Dirts"] = {
284623,
},
["Hand Free"] = {
284626,
},
["Disenchant Drust Relic"] = {
284627,
285279,
285506,
},
["Xal Leaves Dagger"] = {
284629,
},
["Placing Trident"] = {
284634,
},
["Placing Crown"] = {
284635,
},
["Placing Stone"] = {
284636,
},
["Manning a Harpoon Gun"] = {
284637,
},
["Flames of A'lar"] = {
284638,
284639,
284640,
},
["Return with Bombs Credit"] = {
284641,
},
["Empty Ocean"] = {
284642,
},
["Topaz of Brilliant Sunlight"] = {
284645,
},
["Dagger Empty"] = {
284646,
},
["Aura of Krag'wa"] = {
284647,
284650,
284655,
},
["Summon A'lar"] = {
284648,
},
["Summon Ash'alah"] = {
284649,
285209,
},
["Test Team Up 1"] = {
284651,
},
["Airship Showdown"] = {
284652,
288147,
289607,
289889,
},
["Test Team Up 2"] = {
284653,
284654,
},
["Stand Aside Trigger"] = {
284659,
},
["COSMETIC - Bonfire W/ Smoke  (2.0, Low Performance) (DNT)"] = {
284660,
},
["Seal of Purification"] = {
284662,
284676,
286537,
290448,
290450,
},
["Bwonsamdi's Wrath"] = {
284663,
284666,
284673,
284687,
286672,
},
["Incandescence"] = {
284664,
385464,
385752,
385816,
456992,
},
["Summon Rideable Ship A Pterrordax"] = {
284665,
},
["Create Dwarven Stout"] = {
284667,
},
["Flash of Phoenixes"] = {
284669,
},
["Cancel Summon Wisp"] = {
284670,
},
["Ping Sira"] = {
284677,
285188,
286729,
},
["Meteor Leap"] = {
284686,
284688,
284691,
284715,
293439,
296039,
296047,
296049,
296051,
298307,
},
["Summon Rideable Ship B Pterrordax"] = {
284689,
},
["Random Explosions (DNT)"] = {
284692,
284693,
},
["Endless Tincture of Fractional Power (DNT)"] = {
284696,
},
["Surging Alchemist Stone (DNT)"] = {
284697,
},
["Naga Banner"] = {
284698,
},
["Empowered Stoneform"] = {
284699,
284913,
285650,
},
["Bombardment Controller"] = {
284714,
284717,
},
["Bundle of Hard Wood Trap (DNT)"] = {
284729,
},
["Summon Lumberjack (DNT)"] = {
284732,
},
["Grievous Axe"] = {
284740,
284781,
290955,
},
["Shade Spawn"] = {
284743,
284745,
},
["Necrotic Overflow"] = {
284748,
284749,
284750,
285252,
},
["Learn Battle for Azeroth Pathfinder"] = {
284751,
},
["Ultra Magnetized"] = {
284753,
},
["Shade Small Spawn"] = {
284754,
},
["Cancel Personal Phase (DNT)"] = {
284757,
324428,
},
["Nanocombustion Notify Caster"] = {
284758,
},
["Catastrophic Tides"] = {
284760,
288696,
},
["Tidal Empowerment"] = {
284765,
286563,
288114,
},
["Aggro Convo"] = {
284771,
284777,
284778,
284779,
},
["Convo Cooldown"] = {
284775,
},
["Crackling Power Cosmetic Beam"] = {
284782,
},
["Wistful Spirits"] = {
284786,
},
["Altar of Storms"] = {
284792,
},
["Boiling Thunder"] = {
284793,
},
["Exit"] = {
284794,
284795,
287486,
291531,
351305,
351406,
351477,
351844,
351945,
352350,
363652,
363653,
370684,
370685,
392327,
404786,
404798,
423793,
424700,
428108,
459439,
460683,
461052,
469212,
470340,
470341,
1221147,
1221205,
1221206,
1226554,
1239286,
1249798,
1252129,
1252447,
1253288,
1262407,
1262617,
1285790,
1285792,
},
["Grave Glow"] = {
284796,
},
["Cadence of the Boneless"] = {
284797,
},
["Grossly Incandescent!"] = {
284798,
},
["Derek Proudmoore Revived (DNT)"] = {
284800,
},
["Brilliant Aura"] = {
284802,
},
["Proto Layered Optimal Titan Armor"] = {
284811,
},
["Leave G.M.O.D"] = {
284813,
},
["Emerald of Earthen Roots"] = {
284814,
},
["Earthen Roots"] = {
284817,
},
["Build Forsaken Blight Thrower"] = {
284819,
},
["Death Convo"] = {
284821,
284822,
284823,
284824,
},
["Kills Player Convo 01"] = {
284825,
284827,
284832,
284834,
},
["Kills Player Convo 02"] = {
284826,
284828,
284833,
284835,
},
["Escorting Sef Iwen"] = {
284829,
},
["Scorching Detonation"] = {
284831,
284846,
289915,
289916,
401525,
401628,
},
["Leaves Combat Convo"] = {
284836,
284838,
284839,
284841,
284845,
},
["Activation Area Aura"] = {
284842,
},
["Ability Callout Gift of Wind Convo 01"] = {
284847,
},
["Ability Callout Gift of Wind Convo 02"] = {
284848,
},
["Blight Bombardment"] = {
284849,
284852,
284853,
284855,
284859,
284861,
284865,
284866,
285048,
285049,
288926,
},
["Ability Callout Gift of Wind Convo 03"] = {
284850,
},
["Touch of the End"] = {
284851,
295479,
},
["Ability Callout Lacerating Claws Convo 01"] = {
284854,
},
["Ability Callout Lacerating Claws Convo 02"] = {
284856,
},
["Ability Callout Lacerating Claws Convo 03"] = {
284857,
},
["Ability Callout Mark of Prey Convo 01"] = {
284862,
},
["Ability Callout Mark of Prey Convo 02"] = {
284863,
},
["Greater Tidal Empowerment"] = {
284864,
},
["Tidepriest Soul Visual"] = {
284867,
289247,
},
["Mist Wall"] = {
284868,
1229233,
},
["Ability Callout Mark of Prey Convo 03"] = {
284869,
},
["Ability Callout Thundering Storm Convo 01"] = {
284870,
},
["Ability Callout Thundering Storm Convo 02"] = {
284872,
},
["Teleport To Jaina Fight"] = {
284876,
},
["Ability Callout Thundering Storm Convo 03"] = {
284878,
},
["Ship Controller"] = {
284880,
},
["Opal of Unleashed Rage"] = {
284881,
},
["Ghostly Sight"] = {
284884,
},
["Self-Trimming Hedge"] = {
284885,
292332,
292333,
292985,
294954,
},
["Void Ring"] = {
284892,
},
["Sira Threat 1"] = {
284893,
},
["Sira Threat 2"] = {
284894,
},
["Sira Threat 3"] = {
284895,
},
["Larry Rep Dude 1"] = {
284896,
},
["Sira's Glaive Swipe Visual"] = {
284899,
},
["Deep Horde - Rep Dude Reputation 1"] = {
284900,
},
["Avatar of Suffering"] = {
284901,
284902,
284909,
},
["Eyepatch"] = {
284907,
},
["Carry Ancient Metal"] = {
284908,
},
["Meteor Step"] = {
284914,
284960,
},
["Nazjatar Rep Dude 1 - XP Bar"] = {
284916,
},
["Plague of Toads"] = {
284917,
284918,
284933,
285041,
291126,
291127,
291128,
291129,
291130,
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
["Translocation Pedestal Visual (Brackish Orb)"] = {
284931,
},
["Mass Suffering"] = {
284935,
284936,
284939,
},
["Wail of Greed"] = {
284941,
284942,
},
["Warden's Prison"] = {
284946,
284947,
284948,
284949,
315383,
},
["Maiev's Glaive"] = {
284951,
284952,
},
["Dead Parrot"] = {
284954,
},
["Carry Molten Metal"] = {
284955,
},
["Maiev's Guide"] = {
284956,
},
["An End to Suffering"] = {
284957,
},
["Leave the Shadows"] = {
284962,
284963,
},
["Vol'jin Escorted"] = {
284964,
},
["Teleport to Elevator"] = {
284967,
},
["Kill Credit: Delaryn's Body Found"] = {
284969,
},
["Lantern Aura"] = {
284970,
284980,
},
["Purified Shard of the Scale - Equip Effect - New Version 8.1"] = {
284971,
},
["Kill Credit: Level Up Training"] = {
284972,
285068,
},
["Level Up: Training Complete"] = {
284974,
285067,
},
["Kill Credit: Training Skill - Normal Wildlife"] = {
284981,
},
["Blight Trigger"] = {
284985,
285011,
},
["Move Laminaria to Position"] = {
284993,
},
["Zombie Dust"] = {
284994,
284995,
292269,
},
["Larry Rep Dude 1 Is Near"] = {
284996,
},
["Kelp-Wrapped Fists"] = {
284997,
285378,
},
["Forge!"] = {
284999,
285001,
},
["Kelp-Wrapped"] = {
285000,
285002,
},
["Zombie Dust Totem"] = {
285003,
},
["Walking Through Memories"] = {
285004,
},
["Larry Rep Dude 1 - Interact Credit"] = {
285008,
},
["Poison Toad Slime"] = {
285010,
},
["Signal Nathanos"] = {
285012,
285013,
},
["Coin Shower"] = {
285014,
285027,
285046,
405493,
405616,
405617,
},
["Cancel Signal Nathanos"] = {
285016,
},
["Ire of the Deep"] = {
285017,
285040,
285064,
285070,
285071,
285072,
288061,
288109,
288113,
288115,
},
["Shiny Shard of the Scale - Equip Effect - New Version 8.1"] = {
285023,
},
["Larry Rep Dude 2 - Interact Credit"] = {
285033,
},
["Larry Rep Dude 2"] = {
285035,
},
["Larry Rep Dude 2 Is Near"] = {
285036,
},
["Cancel Auras (DNT)"] = {
285043,
353496,
354014,
354301,
363285,
},
["Toad Toxin"] = {
285044,
},
["Create Unsanctified Storm Silver Ore"] = {
285051,
},
["Silence, Mortal!"] = {
285057,
},
["Locked in Awe"] = {
285059,
},
["Gift of N'Zoth"] = {
285061,
295689,
313334,
313609,
},
["Gift Given"] = {
285062,
},
["Nazjatar Rep Dude 2 - XP Bar"] = {
285065,
},
["Freezing Tidepool"] = {
285075,
},
["Maintain Brann Summon"] = {
285076,
},
["Enhanced Deep Sea Breeches"] = {
285077,
},
["Enhanced Deep Sea Gloves"] = {
285078,
},
["Enhanced Mistscale Boots"] = {
285079,
},
["Enhanced Mistscale Greaves"] = {
285080,
},
["Enhanced Stormsteel Girdle"] = {
285081,
},
["Enhanced Stormsteel Legguards"] = {
285082,
},
["Enhanced Tempest Boots"] = {
285083,
},
["Enhanced Tempest Leggings"] = {
285084,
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
["Sea Swell"] = {
285118,
285125,
287900,
288258,
290692,
290693,
290694,
},
["Inky Blackness - Reset"] = {
285137,
},
["GreenReset"] = {
285138,
},
["Foe Flipper"] = {
285150,
285152,
285153,
},
["Great Hall"] = {
285159,
},
["Stronghold"] = {
285160,
},
["Fortress"] = {
285161,
316605,
},
["Tidal Empowerment Dummy"] = {
285164,
285174,
},
["Objective Complete - Incursions"] = {
285170,
},
["Oblivion Tear"] = {
285180,
285185,
285210,
285214,
285225,
285226,
},
["Detachable Saw Blades"] = {
285191,
},
["AI Grant Healthstone Charges"] = {
285192,
},
["Deathly Withering"] = {
285195,
289926,
},
["Hurl Grasping Bramble"] = {
285198,
285218,
285219,
285220,
285870,
286148,
286149,
286172,
286571,
289329,
},
["Mine Layer"] = {
285199,
},
["Might of a Chieftain"] = {
285208,
285216,
},
["Summon Lyana"] = {
285211,
285238,
285262,
285337,
285338,
285935,
285936,
},
["Ride Ash'alah"] = {
285217,
},
["Soul Collected"] = {
285222,
},
["Kill Credit: Training Skill - Large Wildlife"] = {
285235,
},
["Sundering Slam"] = {
285250,
407125,
},
["Summon Tide Elemental"] = {
285257,
},
["Xal'atath Consumes"] = {
285258,
},
["Holding Orc head"] = {
285260,
},
["Kill Credit: Training Skill - Normal Naga"] = {
285263,
},
["Kill Credit: Training Skill - Large  Naga"] = {
285264,
},
["Kill Credit: Training Skill - Normal Ghost"] = {
285265,
},
["Clean me!"] = {
285273,
},
["Gift Removed"] = {
285278,
297664,
},
["Searing Waves"] = {
285280,
285281,
},
["Throw Orc Head"] = {
285282,
},
["Gallywix Getaway Pack"] = {
285283,
285284,
285286,
285287,
285288,
285289,
},
["Spawn Orc Head"] = {
285291,
},
["Frozen Tides"] = {
285292,
285302,
285305,
},
["Activating G.P.G."] = {
285293,
285294,
285312,
285313,
285314,
286180,
286181,
286182,
286183,
286184,
286185,
},
["Light the Way"] = {
285295,
285486,
285937,
452895,
452903,
452905,
460269,
},
["Ready to Use the Lantern"] = {
285296,
285487,
285938,
},
["Where He Fel"] = {
285298,
},
["Confronting Bwonsamdi"] = {
285300,
291583,
},
["Embassy Credit"] = {
285303,
285317,
},
["Order Army (DNT)"] = {
285304,
288863,
289217,
},
["Order Fleet (DNT)"] = {
285306,
},
["Launch Next Quest"] = {
285308,
285493,
286592,
287178,
},
["Rakera's Army"] = {
285309,
},
["Shroud of Whispers"] = {
285310,
292590,
292594,
},
["Cancel G.P.G. Aura"] = {
285315,
285316,
},
["Shocking Storm"] = {
285319,
285321,
285322,
},
["Order Flyers (DNT)"] = {
285320,
},
["Exhuming Remains"] = {
285327,
},
["Kali - Test Channel"] = {
285328,
},
["Unnatural Regeneration"] = {
285333,
},
["Zandalari Flyers"] = {
285336,
},
["Mysterious Fog"] = {
285341,
},
["Energizing Wake"] = {
285342,
285348,
},
["Humanizing Potion"] = {
285343,
285429,
287431,
290426,
290429,
290685,
},
["Lay Mine"] = {
285344,
285351,
},
["Maddening Eyes of N'Zoth"] = {
285345,
285932,
285951,
286110,
295737,
},
["Plague of Fire"] = {
285346,
285347,
285349,
285355,
290212,
},
["Storm's Wail"] = {
285350,
285426,
287144,
},
["Play RTC: [TNW] Tyrande's Darkening Event"] = {
285352,
},
["Play RTC: [TNW] Tyrande's Darkening"] = {
285354,
291099,
},
["Launch Mine"] = {
285356,
},
["T-Shirt Enthusiast"] = {
285357,
},
["Talanji's Aid"] = {
285358,
},
["Piercing Gaze of N'Zoth"] = {
285359,
285367,
},
["White Lady's Zenith"] = {
285360,
},
["Lunar Elder's Hearthstone"] = {
285362,
},
["Talanji & Baine"] = {
285364,
287935,
},
["Summon Talanji Ride (DNT)"] = {
285365,
288348,
288354,
288668,
},
["White-out"] = {
285369,
},
["Electric Wake Freezing Tidepool Absorb Visual"] = {
285371,
},
["Eyes of N'Zoth"] = {
285376,
},
["B.4.T.T.L.3. Mine"] = {
285377,
1215039,
1215072,
1216431,
1216432,
1216433,
},
["Primal Wrath"] = {
285381,
468881,
},
["Kelp Wrapping"] = {
285382,
},
["Dismiss Baine & Talanji"] = {
285387,
},
["Vent Jets"] = {
285388,
285468,
318587,
1216282,
1216286,
1216397,
1216402,
},
["Cancel Baine & Talanji"] = {
285389,
},
["Electromagnetic Field"] = {
285391,
285888,
291142,
291143,
291144,
291145,
},
["Confront the Val'kyr"] = {
285392,
285395,
},
["Cancel Vol'jin"] = {
285396,
},
["Voodoo Link"] = {
285397,
285401,
},
["Oblivion Sphere Exploit Stop"] = {
285398,
285399,
},
["[DNT] GY's test spell"] = {
285400,
},
["Energized Remnant Visual"] = {
285419,
},
["Bwondsamdi's Death Gate"] = {
285421,
285422,
285439,
285480,
},
["Peddlefeet's Lovely Hearthstone"] = {
285424,
},
["Summon Energized Remnant"] = {
285425,
},
["Fire from Mist"] = {
285428,
},
["Heroic Only Monk"] = {
285430,
},
["\"Hidden\" Flame Cannon"] = {
285437,
285440,
285443,
294977,
},
["Petrifying Starlight"] = {
285441,
285442,
},
["Gift of N'Zoth: Obscurity"] = {
285446,
285453,
285457,
285461,
285462,
285465,
285467,
},
["Discom-BOMB-ulator"] = {
285454,
285460,
},
["Ring of Ice"] = {
285459,
287198,
287199,
288213,
290036,
305501,
},
["The Dead of Night Wrap Up"] = {
285463,
},
["Dead of Night Wrap Up"] = {
285464,
},
["Thunder Jolt"] = {
285469,
285470,
},
["Frozen Flow"] = {
285471,
285472,
},
["T-Shirt Launcher"] = {
285473,
285474,
},
["Kaja'mite Surge"] = {
285475,
285476,
},
["Obscurity"] = {
285477,
},
["Enervating Jolt"] = {
285478,
},
["Ferocity of the Skrog"] = {
285482,
285483,
},
["Engulfing Roots"] = {
285488,
285613,
286416,
286499,
286776,
},
["Might of the Blackmaw"] = {
285489,
285490,
},
["Confronting the Lich King"] = {
285491,
285492,
287930,
},
["Moon Touched"] = {
285495,
285496,
},
["Gurubashi Pride"] = {
285499,
285500,
},
["Focusing Ruby Visual"] = {
285502,
},
["Arcane Amethyst Visual"] = {
285505,
},
["Munitions Barrel"] = {
285507,
285508,
285566,
292899,
292900,
},
["Abomination Leash"] = {
285510,
},
["Manning a Ballista"] = {
285511,
1234739,
1237386,
1238884,
1238885,
},
["\"Dead of Night\" Begin"] = {
285517,
},
["\"The Dead of Night\" Text Cooldown"] = {
285518,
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
["Vantus Rune: Champion of the Light"] = {
285535,
285553,
},
["Vantus Rune: Grong"] = {
285536,
285554,
},
["Vantus Rune: Jadefire Masters"] = {
285537,
285555,
289195,
289196,
},
["Vantus Rune: Opulence"] = {
285538,
285556,
},
["Vantus Rune: Conclave of the Chosen"] = {
285539,
285557,
},
["Vantus Rune: King Rastakhan"] = {
285540,
285558,
},
["Vantus Rune: High Tinker Mekkatorque"] = {
285541,
285559,
},
["Vantus Rune: Stormwall Blockade"] = {
285542,
285560,
},
["Vantus Rune: Lady Jaina Proudmoore"] = {
285543,
285561,
},
["Unknowable Terror"] = {
285562,
285713,
},
["Initial talk at Rastakhan's body (DNT)"] = {
285563,
291575,
},
["Corrosive Bile"] = {
285565,
388349,
460976,
470612,
1292185,
},
["Virmen"] = {
285568,
286187,
},
["Afterburner"] = {
285569,
},
["Withering Shot"] = {
285570,
285866,
},
["\"The Dead of Night\" Start"] = {
285571,
},
["Grave Bolt"] = {
285572,
288693,
},
["Outline Enemies"] = {
285573,
285574,
},
["Rising Thump Kick"] = {
285579,
},
["Teleport to Zandalari Treasury"] = {
285580,
},
["Heroic Hop"] = {
285581,
},
["_JKL - Test Confirmation Prompt"] = {
285583,
},
["Vargul Male Shield"] = {
285589,
},
["Seal of Bwonsamdi"] = {
285590,
285592,
286664,
286669,
286671,
286695,
291156,
},
["Vantus Rune: Battle of Dazar'alor"] = {
285591,
285639,
285640,
285641,
},
["Ghost Trap Stealth (DNT)"] = {
285593,
},
["Dark Awakening"] = {
285599,
285807,
286784,
453271,
},
["Invis Self"] = {
285601,
},
["Umbral Binding"] = {
285603,
285604,
285605,
285618,
285635,
285636,
286493,
286494,
286517,
},
["Embiggified"] = {
285622,
285841,
285999,
286179,
286230,
287425,
287430,
},
["Val'kyr Ritual"] = {
285625,
},
["Defending Val'kyr Ritual"] = {
285626,
285627,
},
["_JKL - Item Targeting Test"] = {
285631,
},
["Cancel all Val'kyr Ritual"] = {
285633,
},
["Tiger Paw"] = {
285634,
},
["Gift of N'Zoth: Hysteria"] = {
285638,
285642,
},
["Battle Screech"] = {
285643,
},
["Enchanted Tiki Mask"] = {
285644,
},
["Spirits of Xuen"] = {
285645,
285647,
286497,
287015,
287016,
},
["Cancel Auras Clean Up"] = {
285648,
291585,
299245,
},
["Insatiable Torment"] = {
285652,
295609,
},
["Feed on the Unworthy"] = {
285653,
285676,
},
["Lightning Detonation"] = {
285654,
},
["Dig Up"] = {
285655,
286242,
286244,
286245,
},
["Clear threat from other boat"] = {
285656,
},
["Apetagonizer Core"] = {
285658,
285659,
285661,
},
["Discharge Apetagonizer Core"] = {
285660,
},
["Kill Credit: Val'kyr Ritual Defended"] = {
285664,
},
["Purning Blade"] = {
285673,
},
["Quizla Sitting On Post (Goblin Female)"] = {
285675,
},
["Purging Darkness"] = {
285677,
},
["Juvenile Daggercap Shark"] = {
285678,
},
["Heating Up!"] = {
285682,
},
["Kick Shark"] = {
285684,
},
["Gift of N'Zoth: Lunacy"] = {
285685,
},
["Explosive Acid"] = {
285691,
},
["Periodic Energy Check"] = {
285692,
},
["Static Invisibility Matrix"] = {
285693,
285731,
},
["Acid Bomber Spells"] = {
285695,
},
["Ancient Drust Ash Visual (DNT)"] = {
285698,
},
["[DNT] Cosmetic Bruto Passengers"] = {
285705,
},
["Scarlet Herring Lure"] = {
285706,
285895,
},
["AI Buff Watcher"] = {
285707,
},
["Frozen Solid Summon"] = {
285709,
314873,
},
["[DNT] Crowd Scene"] = {
285710,
},
["Translocation Pedestal Visual (Arcane Orb)"] = {
285714,
},
["Cancel Acid Bomber Spells"] = {
285715,
},
["Grain Sack Visual"] = {
285723,
},
["Shard of Vesara"] = {
285724,
285729,
285730,
287498,
},
["Cosmetic - Lava Geyser"] = {
285733,
},
["Cosmetic - Lava Bubble"] = {
285735,
},
["Searing Eclipse"] = {
285738,
285812,
},
["Exit Iron Star (No Teleport)"] = {
285740,
},
["Activate Pedestal"] = {
285744,
},
["\"Dark Ranger Round-up\" Text Cooldown"] = {
285746,
},
["Shift Phase"] = {
285747,
287024,
287056,
291604,
292143,
292496,
303037,
305177,
305178,
305410,
305411,
306300,
306632,
309818,
313648,
317939,
321775,
350756,
413095,
417553,
1275542,
1275543,
},
["Talanji Dismount"] = {
285749,
},
["Fire Ship to Ship Cannons Checker"] = {
285751,
285754,
},
["Play IGC: [TOD] Terror of Darkshore"] = {
285752,
286006,
},
["Cosmetic - Boss Submerged"] = {
285753,
},
["Escape from Tol Dagor"] = {
285755,
290221,
},
["Stand-off"] = {
285758,
},
["Warden's Glaive"] = {
285765,
285766,
285791,
285794,
287048,
},
["8.0 Raid - Uldir - Reorigination Array - Boss Killed Credit"] = {
285767,
},
["Warn Players of Release Seal (Retribution) - Frida"] = {
285768,
},
["Warn Players of Release Seal (Reckoning) - Frida"] = {
285769,
},
["Warn Players of Blinding Faith"] = {
285771,
},
["Summon Usha Eyegouge"] = {
285772,
285778,
},
["Conversation: Megs and Morton's Plan"] = {
285781,
},
["Becoming Proudmoore"] = {
285783,
285796,
286083,
},
["Goblin Tracker"] = {
285784,
},
["Temp Kill Credit"] = {
285785,
},
["Gob Squad Detection"] = {
285786,
285787,
285788,
285789,
},
["Attack Orders"] = {
285790,
},
["Water Speed Control"] = {
285797,
},
["Avatar Slayer"] = {
285798,
},
["Target Flag"] = {
285800,
285801,
286098,
286099,
},
["Marker Flag Ping"] = {
285802,
},
["Azerite Extractor"] = {
285806,
285848,
},
["Goblin Poker"] = {
285809,
285824,
},
["Revealing"] = {
285810,
331998,
331999,
1220772,
},
["Deploy Extractor"] = {
285811,
285850,
},
["Call Undying Guardian"] = {
285820,
286165,
},
["Real Big Power: Cosmetic Phase"] = {
285830,
},
["Extract Azerite"] = {
285836,
285837,
285856,
},
["Leader's Morale"] = {
285838,
},
["Jump Starting"] = {
285839,
285845,
},
["Redridge Tarantula"] = {
285843,
},
["Guards Near"] = {
285847,
285849,
285851,
285852,
285872,
},
["Extracting Azerite"] = {
285854,
},
["Debilitating Kick"] = {
285855,
286486,
},
["High Kick"] = {
285857,
},
["Place Xal'atath"] = {
285862,
},
["Grong's Grotto"] = {
285863,
},
["Ride AMMOD"] = {
285864,
285865,
285914,
288468,
288471,
288476,
288583,
288584,
288585,
288586,
288591,
},
["Maiev's Melee Range"] = {
285869,
},
["Grong is Near"] = {
285876,
},
["Mind Wipe"] = {
285878,
285879,
286706,
286708,
287931,
},
["Outpost Upgrade"] = {
285881,
285962,
286355,
286412,
286668,
286756,
},
["Credit - Soul Absorbed"] = {
285886,
},
["Soul Energy Big Fill"] = {
285887,
},
["Wild Maul"] = {
285893,
285894,
289489,
},
["Xal'atath Fed"] = {
285896,
},
["Vantus Rune: The Restless Cabal"] = {
285897,
285900,
},
["Vantus Rune: Uu'nat, Harbinger of the Void"] = {
285898,
285901,
},
["Hide Boat Ride NPCs"] = {
285899,
},
["Vantus Rune: Crucible of Storms"] = {
285902,
285925,
285926,
285927,
},
["Teleport Pad"] = {
285905,
286160,
286162,
286200,
397264,
1213592,
1213609,
},
["[DNT] Ping"] = {
285906,
285908,
299183,
305775,
368423,
368561,
368562,
368873,
369027,
369315,
369430,
369464,
396946,
396947,
396949,
396950,
396951,
396952,
396953,
396955,
396956,
412039,
418511,
419080,
420352,
421477,
423553,
424971,
428989,
434746,
435212,
435463,
435542,
441719,
441787,
442203,
443647,
445953,
445954,
445956,
456615,
456917,
457350,
457647,
457649,
459661,
459862,
463757,
467845,
467846,
467847,
468505,
468533,
469581,
1214365,
1214366,
1214942,
1221924,
1222885,
1225659,
1227021,
1227067,
1237914,
1238927,
1250911,
1254045,
1254068,
1254069,
1254091,
1256538,
1256539,
1256797,
1258859,
1260238,
1266334,
1266672,
1279702,
1300522,
1300700,
1300726,
1302389,
1306078,
},
["Blessing of the Night Warrior"] = {
285907,
290834,
},
["Blight Visual"] = {
285909,
},
["Kill Credit + Teleport"] = {
285912,
},
["Telaamon Duel"] = {
285913,
},
["Tired Stance"] = {
285920,
285922,
},
["Overhead Curveball"] = {
285921,
},
["Teleport: Dwarf Paladin"] = {
285930,
},
["Teleport: Zandalari Paladin"] = {
285931,
},
["Water Channel Omni"] = {
285934,
},
["Placing Explosives"] = {
285943,
},
["Hastening Winds"] = {
285945,
},
["Air Channel Omni"] = {
285946,
},
["Soul Missile (DNT)"] = {
285947,
},
["Fire Channel Omni"] = {
285952,
288781,
},
["Marker Flag"] = {
285955,
},
["Flag Taunt"] = {
285956,
},
["Horde Crate Visual"] = {
285957,
},
["Straight, No Chaser"] = {
285958,
285959,
290186,
},
["Summon Grong"] = {
285960,
287170,
},
["Exit (DNT)"] = {
285961,
285992,
290204,
290205,
290206,
},
["Refreshing Vitality"] = {
285966,
},
["Dust Cloud Impact (Massive)"] = {
285967,
},
["WIP Trap Announce"] = {
285969,
},
["Zandalari Army"] = {
285970,
},
["Shattered Bark"] = {
285971,
},
["Spam Buster Cannon"] = {
285972,
},
["Boon of the Loas"] = {
285974,
},
["Earth Channel Omni"] = {
285977,
},
["Kill Credit: Hopper Phase Survived"] = {
285983,
},
["Shared - Arena - On Match End - Both Teams"] = {
285984,
},
["Shared - Arena - On Match End - Winning Team"] = {
285985,
},
["Shared - Arena - On Match End - Losing Team"] = {
285986,
},
["Worship Cosmetic"] = {
285987,
285988,
},
["Grong"] = {
285990,
286216,
286365,
},
["Finish Ride (DNT)"] = {
285991,
},
["Ferocious Roar"] = {
285994,
285996,
285998,
290574,
290575,
456146,
},
["Spirits of Gold"] = {
285995,
},
["Outpost Upgrade: Zul'jan Ruins"] = {
286005,
},
["Hit Me!"] = {
286023,
286553,
287398,
287406,
290477,
295586,
296337,
},
["Channel Gold"] = {
286026,
},
["Stun Bot Self Destruct Timer"] = {
286030,
286034,
},
["Noble Gardener's Hearthstone"] = {
286031,
},
["Bursting Gold"] = {
286033,
286035,
286038,
286039,
},
["WIP Dire Bat Escape Emote"] = {
286036,
},
["Gold Burst"] = {
286040,
},
["Stun Bot High Energy Warning Visual"] = {
286041,
},
["Teleport: Treasure Guardian"] = {
286043,
},
["Teleport: Loa Council"] = {
286044,
},
["Teleport: King Rastakhan"] = {
286045,
},
["Teleport: Mekkatorque"] = {
286048,
286519,
},
["Sanguinated Feast Bunny Cosmetic"] = {
286049,
},
["Sanguinated Feast"] = {
286050,
287108,
287110,
287112,
},
["Hyperdrive"] = {
286051,
},
["Teleport: Sea Priest Harbor"] = {
286052,
},
["Teleport: Jaina"] = {
286053,
},
["A Painful Amount of Damage"] = {
286059,
},
["Speak"] = {
286065,
286140,
286247,
286249,
286250,
308215,
},
["Heroes Active Aura"] = {
286076,
},
["Proudmoore No More"] = {
286078,
286151,
},
["Manapoof Link: Gnomeregan"] = {
286079,
},
["Enter Tol Dagor"] = {
286080,
289923,
},
["WIP Stand and Defend Emote"] = {
286088,
},
["Summon Umbric"] = {
286093,
286096,
},
["Summon Kelsey in Tank"] = {
286095,
286097,
288448,
},
["Talk to Warden"] = {
286100,
},
["Marker Reached"] = {
286101,
},
["Waiting"] = {
286102,
286129,
289603,
299579,
299582,
299675,
302680,
308559,
310814,
310843,
310844,
312032,
312033,
312035,
410543,
418803,
431816,
442811,
446913,
446915,
449822,
449832,
449913,
451458,
1252862,
},
["Tampering!"] = {
286105,
},
["Summons Dismount (DNT)"] = {
286112,
},
["Quest Credit: Lornesta Mine Captured"] = {
286113,
288234,
},
["Conversation: Reach the Marker"] = {
286115,
},
["Orange Visual"] = {
286116,
},
["Conversation: Test Intelligence"] = {
286118,
},
["Purge Shadow"] = {
286119,
},
["Kill Credit: Marker Reached"] = {
286120,
},
["Replicating Shadows"] = {
286121,
286130,
286131,
286175,
382506,
},
["Conversation: Test Strength"] = {
286128,
},
["End Barrier"] = {
286132,
},
["Barrier Spawn Spell"] = {
286133,
286137,
287759,
},
["Battleground Bonus Roll"] = {
286134,
},
["Can Transform"] = {
286136,
290258,
},
["Update Abilities"] = {
286141,
},
["Touch of N'Zoth"] = {
286146,
},
["Can See Marker"] = {
286150,
},
["Orange Spanner"] = {
286152,
},
["Conversation: Testing Complete"] = {
286155,
},
["Holding Treasure Sack + Pirate Flag (Kul Tiran Skinny Male)"] = {
286173,
},
["Fogsail Freebooter Banner"] = {
286177,
},
["Calibrating"] = {
286178,
440722,
440726,
440727,
458102,
1232058,
1232059,
1232060,
},
["Kill Credit: Core Calibrated"] = {
286188,
},
["Purple Chicken"] = {
286192,
},
["Mega Stun"] = {
286194,
},
["Purple Visual"] = {
286195,
},
["Fogsail Frenzy"] = {
286196,
},
["Banner Aura"] = {
286197,
},
["Use GPG Target Mirror Image"] = {
286198,
286205,
286238,
286240,
},
["Use GPG 1 Target Mirror Image"] = {
286199,
286239,
286243,
},
["Use GPG Target Visual"] = {
286201,
286237,
286241,
},
["Floating Spirit"] = {
286202,
},
["Green Visual"] = {
286214,
},
["Green Spring"] = {
286215,
},
["Yellow Visual"] = {
286217,
},
["Yellow Screw"] = {
286219,
},
["Embiggify"] = {
286220,
286228,
286248,
},
["Blue Visual"] = {
286223,
},
["Riding Caravan"] = {
286224,
},
["Blue Cog"] = {
286226,
},
["Light's Decree"] = {
286229,
286231,
286232,
395605,
},
["PvP Flag - Alliance Cosmetic"] = {
286233,
},
["PvP Flag - Horde Cosmetic"] = {
286234,
},
["Ghost Trap Activated (DNT)"] = {
286236,
},
["Conversation: Marker Reached"] = {
286246,
},
["Waiting: Not Recommended"] = {
286251,
},
["Conversation: Not Recommended"] = {
286252,
},
["Conversation: Noted"] = {
286253,
},
["Waiting: Noted"] = {
286254,
},
["Teleport: Sef Iwen's Sanctum"] = {
286255,
},
["Fogsail Freebooter for a Day"] = {
286257,
},
["Summon Fogsail Freebooter"] = {
286258,
},
["Shield Generator Spawn Visual"] = {
286259,
},
["Lantern Target Visual Mirror Image"] = {
286261,
286264,
286286,
},
["Lantern Target Visual"] = {
286265,
286266,
286287,
286288,
},
["Cap'n Crackers"] = {
286268,
},
["Conversation: He's Big!"] = {
286273,
},
["Worn Cloak"] = {
286277,
},
["Take Root"] = {
286278,
},
["Fogsail Barrage"] = {
286280,
},
["Shield Generator Killed Debuff"] = {
286282,
},
["Shield Generator Killed Debuff Tester"] = {
286283,
},
["Kill Shield Generator"] = {
286285,
},
["Heavily Damaged"] = {
286289,
},
["Guardian Health Tracker"] = {
286291,
},
["AI Cast - Cannon Barrage"] = {
286293,
},
["Rocket Volley"] = {
286295,
},
["Touch of Void"] = {
286296,
},
["Convincing Blow"] = {
286305,
},
["Sylvanas Departs"] = {
286308,
},
["Summon Mole Machine 01"] = {
286311,
},
["Summon Mole Machine 02"] = {
286312,
},
["Riding a Prototype Bomber"] = {
286323,
},
["Summon Fireguard"] = {
286325,
286359,
},
["Fire Eater's Hearthstone"] = {
286331,
},
["Signaling Cannoneers"] = {
286332,
},
["Gladiator's Safeguard"] = {
286341,
286342,
288756,
293809,
},
["Gladiator's Maledict"] = {
286348,
286349,
294127,
302144,
305105,
305106,
305108,
305109,
305249,
305251,
305252,
358259,
360090,
363715,
},
["Honey-coated"] = {
286351,
},
["Waiting: Enough for Now"] = {
286352,
},
["Brewfest Reveler's Hearthstone"] = {
286353,
},
["Afraid!"] = {
286363,
},
["Call from the Void"] = {
286371,
287124,
},
["Chill of Death"] = {
286373,
1252813,
1252816,
},
["Scroll Visual"] = {
286376,
},
["Spear Dive"] = {
286377,
286386,
286389,
286391,
},
["Honey Potpie"] = {
286381,
},
["Empyrean Power"] = {
286390,
286392,
286393,
326732,
326733,
},
["Summon Harvester"] = {
286398,
},
["Grasping Bramble"] = {
286404,
},
["Held By Harvester"] = {
286406,
},
["Jaina at 70% Health"] = {
286411,
287968,
},
["Ping Mortar"] = {
286413,
},
["Kill Shield Generator Instakill and Visual"] = {
286417,
},
["Cancel Personal Phase"] = {
286419,
286456,
},
["Starboard Boarding Party"] = {
286421,
},
["Driver Visual"] = {
286422,
},
["Spirit Dispersion"] = {
286430,
},
["Necrotic Core"] = {
286431,
286433,
286434,
},
["Discharge Necrotic Core"] = {
286435,
},
["Whirling Jade Storm"] = {
286436,
286439,
},
["Interdimensional Pet Portal"] = {
286438,
},
["Ocean"] = {
286442,
286444,
},
["Nature's Call"] = {
286445,
},
["Light's Fury"] = {
286447,
286740,
415731,
415732,
415735,
415736,
},
["Necrotic Combo"] = {
286450,
289568,
},
["Bot Scramber"] = {
286455,
},
["Feedback: Ocean"] = {
286457,
},
["Feedback: Storm"] = {
286458,
},
["Feedback: Void"] = {
286459,
},
["Conversation: Abort!"] = {
286460,
},
["Energize Bot"] = {
286462,
286463,
286720,
286722,
},
["Deploy Shield Generators"] = {
286465,
},
["Starboard Boarding Party Spawn"] = {
286470,
},
["Mechantula"] = {
286472,
286478,
286514,
},
["Energized Strike"] = {
286473,
},
["Feathers"] = {
286474,
302954,
},
["Stun Bot Death Visual"] = {
286479,
},
["Anti-Tampering Shock"] = {
286480,
286516,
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
["Conversation: Enough for Now"] = {
286485,
},
["Harmonious Spirits"] = {
286487,
286488,
},
["Creeping Blaze"] = {
286501,
},
["Summon Cannon Shot"] = {
286506,
},
["Grievous Axe Flurry"] = {
286509,
},
["Quest Accepted"] = {
286515,
},
["Fort Daelin Assassination Phasing"] = {
286522,
},
["Firing Cannon"] = {
286527,
},
["Check if quests accepted (DNT)"] = {
286530,
286933,
305995,
306109,
325586,
},
["Intelligence"] = {
286533,
},
["Conversation: My Choice"] = {
286535,
},
["Summon Tidepriest Soul"] = {
286544,
},
["Summon Tidepriestess Soul"] = {
286545,
},
["Razor Bite"] = {
286546,
},
["Transmute: Herbs to Anchors"] = {
286547,
},
["Light's Judgment (DNT)"] = {
286557,
},
["Tidal Shroud"] = {
286558,
},
["Embiggining"] = {
286559,
},
["Talanji's Zephyr"] = {
286564,
286566,
},
["Shades of Disruption"] = {
286567,
},
["Talanji Banish"] = {
286568,
},
["Warsong Gulch Music Horde"] = {
286572,
},
["Nothing Personal"] = {
286573,
286579,
286581,
289467,
},
["Mechanical Cockroach"] = {
286574,
},
["Warsong Gulch Music Alliance"] = {
286575,
},
["Leper Rat"] = {
286576,
},
["Scepter Swapped Credit"] = {
286578,
},
["Alarm-O-Dog"] = {
286582,
},
["Running for your life!"] = {
286583,
},
["Preparation Music"] = {
286584,
},
["Dance of Chi-Ji"] = {
286585,
286586,
286587,
325201,
325202,
438439,
438443,
},
["Hold Spear"] = {
286590,
},
["Cancel Fog (DNT)"] = {
286591,
},
["Zuldazar Attack (DNT)"] = {
286594,
},
["Gigavolt Charge"] = {
286597,
286646,
287757,
},
["AI Cast - Gyrocopter Bomb"] = {
286598,
},
["Signaling Gyrocopter Pilots"] = {
286599,
},
["Hide Rakera (DNT)"] = {
286600,
288673,
},
["Hide Talanji (DNT)"] = {
286601,
},
["Hide Rokhan (DNT)"] = {
286602,
288670,
},
["Torrential Swell"] = {
286606,
286618,
286619,
286626,
286627,
286629,
286633,
287571,
},
["Cancel Hide Rakera (DNT)"] = {
286607,
},
["Cancel Hide Talanji (DNT)"] = {
286608,
},
["Cancel Hide Rokhan (DNT)"] = {
286609,
},
["Cancel Raptor Summon (DNT)"] = {
286610,
},
["Trigger Raal"] = {
286611,
},
["Mole Machine Cosmetics"] = {
286614,
},
["Ride Raal's Pterrordax (DNT)"] = {
286628,
286632,
},
["Sanguinated Dilution"] = {
286630,
},
["Sanguinated Reconstruction"] = {
286631,
},
["Cancel Pterrordax Summon (DNT)"] = {
286634,
},
["Teleport: Zuldazar Raid"] = {
286635,
},
["Exodar Portal Channel"] = {
286636,
},
["Teleport: Crucible of Storms"] = {
286637,
},
["Relics of Power"] = {
286638,
286639,
286642,
286643,
},
["Send Event: Flying Machine Arrives"] = {
286640,
},
["Play Blood Moon Cinematic"] = {
286641,
},
["Sanguinated Invocation"] = {
286644,
},
["Sanguinated Thermo-Degradation"] = {
286647,
},
["Knock forward"] = {
286648,
},
["Sanguinated Chromotography"] = {
286649,
},
["Sanguinated Recalibration"] = {
286651,
},
["Sanguinated Reskinning"] = {
286652,
},
["Sanguinated Alteration"] = {
286654,
},
["Trainned Pterrordax - Exit at Target"] = {
286655,
290081,
},
["Toss Pumpkin"] = {
286661,
286681,
},
["Sanguinated Expulsion"] = {
286665,
},
["Toss Turnip"] = {
286682,
},
["Toss Squash"] = {
286683,
},
["Toss Carrot"] = {
286684,
},
["Invocation of Elune"] = {
286687,
286691,
},
["Bwonsamdi's Gaze"] = {
286699,
},
["Spawn Energy Core"] = {
286702,
286712,
},
["Nature Channel Omni"] = {
286705,
},
["Pandaria Portal Channel"] = {
286709,
},
["X-52 Delevitator"] = {
286710,
286711,
286713,
},
["Ruby Visual"] = {
286715,
},
["Opal Visual"] = {
286716,
},
["Cosmetic - Gnome w/ Gun"] = {
286717,
},
["Emerald Visual"] = {
286721,
},
["Topaz Visual"] = {
286723,
},
["Arisen Spirit"] = {
286724,
},
["Mekkatorque Phase Token Dummy"] = {
286728,
},
["Cosmetic - Black Smoke + Fire"] = {
286730,
},
["Fake Attack"] = {
286734,
},
["Anti-Tampering Protocol"] = {
286735,
},
["Embers Fury"] = {
286737,
},
["Ride to Shore"] = {
286738,
},
["Blessing of the Order of Embers"] = {
286739,
},
["Necrotic Smash"] = {
286742,
},
["Moon Channeling"] = {
286743,
},
["Always Hit Effect Flag Test"] = {
286745,
},
["Always Hit Effect Flag Test (Heartbeat Resist)"] = {
286746,
},
["Ping Dissenter: Reason"] = {
286759,
},
["Ping Dissenter: Threaten"] = {
286760,
},
["Ping Dissenter: Attack"] = {
286761,
},
["Kill Credit: Zocalo Dissenter"] = {
286762,
},
["Night Warrior's Wrath"] = {
286777,
289156,
289157,
289159,
},
["Focused Demise"] = {
286779,
},
["Terrifying Woof"] = {
286780,
},
["Periodic Box Throw"] = {
286781,
},
["Command Bwefya"] = {
286782,
},
["Azerite Munitions"] = {
286783,
286800,
286801,
286890,
286918,
},
["Cancel Conversation (DNT)"] = {
286787,
287458,
287479,
},
["Mini Spider Tank"] = {
286790,
},
["Blighted Edge"] = {
286802,
286803,
286805,
},
["Brownpaw Heal"] = {
286804,
},
["Diamond Visual"] = {
286806,
},
["Queue for Darkbough"] = {
286808,
},
["Sapphire Visual"] = {
286812,
},
["Queue for Tormented Guardians"] = {
286813,
},
["Queue for Rift of Aln"] = {
286814,
},
["Queue for Arcing Aqueducts"] = {
286815,
},
["Queue for Royal Athenaeum"] = {
286816,
},
["Queue for Nightspire"] = {
286817,
},
["Queue for Betrayer's Rise"] = {
286818,
},
["Queue for Trial of Valor"] = {
286819,
},
["Queue for The Gates of Hell"] = {
286820,
},
["Queue for Wailing Halls"] = {
286822,
},
["Queue for Chamber of the Avatar"] = {
286823,
},
["Queue for Deceiver's Fall"] = {
286824,
},
["Cosmetic - Blue Smoke"] = {
286825,
},
["Queue for Light's Breach"] = {
286826,
},
["Queue for Forbidden Descent"] = {
286827,
},
["Queue for Hope's End"] = {
286828,
},
["Queue for Seat of the Pantheon"] = {
286829,
},
["Amethyst Visual"] = {
286831,
},
["Helchains"] = {
286832,
286834,
286835,
286836,
286954,
286978,
286979,
287142,
290813,
290814,
},
["Wicker Wraith"] = {
286837,
},
["Conversation: Complaining"] = {
286839,
},
["Resonant Pulse"] = {
286840,
},
["Resonant Burst"] = {
286842,
286843,
1237117,
1237125,
},
["Resonant Focus"] = {
286844,
286848,
374543,
1237122,
1237123,
},
["Empowering Scepter"] = {
286849,
},
["Queue for Battle for Darkshore"] = {
286850,
},
["Travel to Darkshore"] = {
286852,
},
["Interact (Summon Bon Voyage 6000)"] = {
286853,
286891,
},
["Portal: Port of Zandalar"] = {
286854,
},
["Goblin Rocket - Player (Reverse Cast)"] = {
286858,
},
["Cancel Conversation: Complaining"] = {
286859,
},
["Rocket Ride"] = {
286860,
},
["Resonant Cascade"] = {
286861,
286862,
286888,
},
["Bomber Launch"] = {
286863,
},
["Surging Bionic Bifocals"] = {
286864,
},
["SP1-R1-73D Bionic Bifocals"] = {
286865,
},
["Charged SP1-R1-73D Bionic Bifocals"] = {
286866,
},
["Surging Gearspun Goggles"] = {
286867,
},
["SP1-R1-73D Gearspun Goggles"] = {
286868,
},
["Charged SP1-R1-73D Gearspun Goggles"] = {
286869,
},
["Surging Orthogonal Optics"] = {
286870,
},
["SP1-R1-73D Orthogonal Optics"] = {
286871,
},
["Charged SP1-R1-73D Orthogonal Optics"] = {
286872,
},
["Surging Synthetic Specs"] = {
286873,
},
["SP1-R1-73D Synthetic Specs"] = {
286874,
},
["Charged SP1-R1-73D Synthetic Specs"] = {
286875,
},
["Cannonade"] = {
286876,
286885,
286892,
},
["Force React: Terrace of the Chosen"] = {
286879,
},
["Kill Credit: Prelate Kaj'ra"] = {
286893,
},
["Kill Credit: Terrace Priest"] = {
286895,
},
["Kill Credit: Terrace Dissenter"] = {
286896,
},
["Flame Vial"] = {
286898,
},
["Elemental Focus"] = {
286899,
395694,
},
["Resonant Shield"] = {
286900,
},
["Resonant Backlash"] = {
286901,
},
["Volatile Geyser"] = {
286902,
286903,
},
["Trigger Weapon"] = {
286908,
},
["Void Channel Omni"] = {
286909,
286910,
},
["Volatile Snare"] = {
286911,
},
["Interact (Summon Pozzik's Experimental Bomber)"] = {
286912,
287186,
},
["Drew Test"] = {
286914,
358608,
},
["Tidal Alchemist Stone"] = {
286921,
},
["Spirited Alchemist Stone"] = {
286922,
},
["Eternal Alchemist Stone"] = {
286923,
},
["Captain Hartford"] = {
286924,
},
["Pozzik's Bomber - Player (Reverse Cast)"] = {
286925,
},
["Pozzik's Bomber Ride"] = {
286926,
},
["Dominate Elemental"] = {
286927,
290658,
},
["Rare"] = {
286928,
396396,
},
["Pterrordax Fly to String ID Point"] = {
286929,
},
["Lost Memory"] = {
286930,
286937,
286939,
286941,
287003,
},
["Rare Elite"] = {
286931,
},
["Warn Players of Release Seal (Retribution) - Ra'wani"] = {
286934,
},
["Warn Players of Release Seal (Reckoning) - Ra'wani"] = {
286935,
},
["Paladin Dummy Retribution Warning"] = {
286936,
},
["Paladin Dummy Reckoning Warning"] = {
286938,
},
["Warmachine Cosmetics"] = {
286940,
},
["Explosion Medium"] = {
286942,
},
["Entropic Lethargy"] = {
286944,
},
["Heritage of the Bronzebeard"] = {
286946,
290845,
},
["Heritage of the Sin'dorei"] = {
286948,
290839,
},
["Tectonic Thunder"] = {
286949,
286967,
286976,
},
["Rp Start Credit"] = {
286950,
290135,
},
["Rp Done Credit"] = {
286951,
297056,
298340,
},
["Teleport to Aircraft Carrier"] = {
286952,
},
["Quill Spikes"] = {
286953,
290480,
},
["Titan Murloc"] = {
286955,
},
["Elemental Regeneration"] = {
286956,
},
["Teleport to Darkshore"] = {
286957,
286958,
286959,
286960,
286961,
286962,
433020,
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
["Command Water Elemental"] = {
286970,
},
["Cancel: On Autopilot"] = {
286972,
},
["Gale Blast"] = {
286973,
306289,
307041,
307047,
310205,
323777,
1259804,
},
["Lost Memory 1"] = {
286977,
},
["Omnibot Aura"] = {
286982,
},
["Water Gun Aura"] = {
286983,
},
["Lost Memory 2"] = {
286984,
},
["Lost Memory 3"] = {
286985,
},
["Lost Memory 4"] = {
286986,
},
["Searing Embers"] = {
286987,
286988,
},
["Unleashed Ember"] = {
286989,
},
["Army Leaves (DNT)"] = {
286990,
},
["Tidal Fist"] = {
286997,
},
["Ready To Fight"] = {
287000,
},
["Cargo Bot Aura"] = {
287001,
},
["Pozzik's Bomber Visuals"] = {
287002,
},
["Failure!"] = {
287005,
},
["Finish Water Fight (DNT)"] = {
287006,
},
["Cancel Water Elemental Summon (DNT)"] = {
287007,
287219,
288903,
288912,
289946,
289947,
},
["Cancel: Ready To Fight"] = {
287011,
},
["Bomb Throw"] = {
287021,
},
["Spawn Shield Visual"] = {
287025,
},
["Feeling Sick"] = {
287027,
},
["Smuggler"] = {
287028,
287113,
},
["Gyrocopter Pilot - Male 01"] = {
287035,
305608,
},
["Coin Sweep"] = {
287037,
405491,
},
["Guide the Void"] = {
287050,
},
["Tempestion Weather"] = {
287051,
},
["Re-Discombobulator"] = {
287052,
},
["Fury of Xuen"] = {
287055,
287062,
287063,
396166,
396167,
396168,
440833,
440837,
},
["Baleful Invocation"] = {
287059,
287060,
},
["Ride Grong"] = {
287061,
287393,
287394,
287395,
287396,
287397,
},
["Black Arrows"] = {
287064,
287066,
287067,
287068,
287069,
287075,
289968,
290023,
},
["Tol Dagor Departure"] = {
287065,
1216229,
1217895,
},
["Hoard Power"] = {
287070,
},
["Hoarded Power"] = {
287071,
375796,
},
["Liquid Gold"] = {
287072,
287073,
1218152,
1218155,
1218156,
1303396,
1303397,
1303399,
},
["Xal'atath Command"] = {
287076,
},
["Citizens Brigade Member"] = {
287079,
},
["Citizens Brigade Whistle"] = {
287080,
},
["Frozen Fissure"] = {
287082,
287083,
287084,
},
["Placing Wood"] = {
287085,
},
["Ghost Trap Periodic Search (DNT)"] = {
287086,
},
["Placing Silk"] = {
287088,
},
["Placing Runic Power Core"] = {
287089,
},
["Control Battlebeast"] = {
287090,
287091,
305069,
},
["Inspire Wisp"] = {
287092,
},
["Dire Consequences"] = {
287093,
287097,
},
["Hunter Net"] = {
287094,
},
["Tame Bear"] = {
287095,
},
["Wormhole Generator"] = {
287098,
287226,
287952,
288232,
},
["Heart Strings"] = {
287104,
287105,
287106,
},
["Warn Players of Ire of the Deep - Laminaria"] = {
287107,
},
["Dread Reaping"] = {
287109,
287116,
287147,
},
["Miscalculated Teleport"] = {
287114,
},
["Emergency Repairs"] = {
287118,
291077,
305129,
362308,
432837,
1218295,
},
["[DNT] Visibility Aura - Talanji"] = {
287121,
},
["Golem Assembly FX (DNT)"] = {
287123,
},
["Righteous Conviction"] = {
287126,
},
["[DNT] Cancel Vis + Send eVent"] = {
287128,
},
["[DNT] Kill Credit, Despawn Clones, Cancel Conversation"] = {
287131,
},
["Vehicle Riding Aura"] = {
287132,
299263,
},
["Calling Reinforcements"] = {
287133,
332076,
},
["Diving Helmet Loaner"] = {
287137,
356076,
},
["Cannon Aura"] = {
287138,
},
["Mortal Combat"] = {
287143,
},
["Right of Safe Passage"] = {
287146,
},
["[DNT] Pa'ku Priest Blessing"] = {
287149,
},
["Prototype Bomber Gun"] = {
287150,
287152,
287157,
287164,
287204,
287207,
288830,
438302,
438441,
},
["Pilot Submarine"] = {
287151,
},
["[DNT] Akunda Priest Blessing"] = {
287153,
},
["[DNT] Bwonsamdi Priest Blessing"] = {
287154,
},
["[DNT] Krag'wa Priest Blessing"] = {
287155,
},
["[DNT] Kimbul Priest Blessing"] = {
287156,
},
["[DNT] Gonk Priest Blessing"] = {
287158,
},
["King Rastakhan P1 -> P2 Conversation"] = {
287165,
},
["Proudmore Gryphon - Exit at End"] = {
287166,
},
["Discombobulation"] = {
287167,
},
["Ammo Rack Explosion"] = {
287168,
},
["Jolting Volley"] = {
287169,
},
["Infuse da Voodoo"] = {
287173,
287182,
},
["Finish Blood Gate Fight (DNT)"] = {
287176,
},
["Communing with the Wind"] = {
287177,
},
["Cancel Battlebeast (DNT)"] = {
287180,
},
["Shattrath Portal Channel"] = {
287187,
288540,
},
["Port Boarding Party"] = {
287188,
},
["Port Boarding Party Spawn"] = {
287189,
},
["Azsuna Portal Channel"] = {
287193,
288451,
},
["Absolution Combat Area"] = {
287195,
},
["Generic Pointer Arrow"] = {
287196,
},
["Footman Guardian"] = {
287197,
},
["Fire Torpedo"] = {
287201,
},
["Credit - Highborne Relic Destroyed"] = {
287206,
},
["Golem Assembled Event (DNT)"] = {
287211,
},
["Pollen-Coated Swarm Cosmetic"] = {
287212,
},
["The Hunt for Sylvanas: Tobias Mistmantle Guardian Aura"] = {
287217,
},
["Evil Twin Force Cast"] = {
287222,
},
["A.M.O.D Artillery Fire"] = {
287227,
287228,
},
["Ritual Beam (Blue/Black)"] = {
287230,
},
["Domination Helmet"] = {
287231,
},
["Aqueous Dilution"] = {
287234,
},
["Aqueous Reconstruction"] = {
287235,
},
["Blight Gas Explosion"] = {
287236,
},
["Ritual Beam (Yellow/Black)"] = {
287241,
},
["Ritual Beam (Red/Black)"] = {
287242,
},
["Prototype Weaponry"] = {
287246,
},
["Wavecrest Gryphon - Exit at End"] = {
287249,
},
["Early Harvest"] = {
287251,
287253,
287255,
},
["Bound Yeti"] = {
287252,
},
["Boomshot"] = {
287256,
},
["Mana Font"] = {
287259,
287260,
287261,
},
["Glimmer of Light"] = {
287268,
287269,
287280,
287285,
287286,
325966,
325983,
325984,
414593,
416618,
416619,
418339,
},
["Aqueous Invocation"] = {
287270,
},
["Aqueous Chromotography"] = {
287271,
},
["Aqueous Recalibration"] = {
287272,
},
["Aqueous Reskinning"] = {
287273,
},
["Aqueous Alteration"] = {
287274,
},
["Cosmetic - Gnomish Mind Control Cap"] = {
287278,
},
["Aqueous Thermo-Degradation"] = {
287279,
},
["Frostwhelp's Indignation"] = {
287283,
287303,
287320,
287321,
287331,
287334,
287338,
377251,
},
["Mana Crystal Collected"] = {
287287,
},
["Vial of Obfuscation"] = {
287288,
},
["Clone Ping Nearby Clones - Cancel Ritual Beams"] = {
287290,
},
["Hunger for the End"] = {
287291,
287292,
},
["Wind Up"] = {
287293,
290338,
465120,
465127,
465128,
466715,
469675,
},
["Wound Up"] = {
287297,
289186,
},
["N'Zoth's Realm"] = {
287298,
},
["Illuminate"] = {
287299,
292878,
294468,
294469,
294470,
417970,
417971,
},
["Turn of the Tide"] = {
287300,
287302,
},
["Play Blood Moon"] = {
287304,
},
["Clone Ping Nearby Clones - Despawn Bunny"] = {
287306,
},
["Illuminated"] = {
287307,
1273512,
},
["Twilight Reagent Visual"] = {
287311,
},
["Siege Player Monitor"] = {
287315,
},
["Cancel Horde cannoneers (DNT)"] = {
287317,
},
["Summon: Tiki Army (Bunny)"] = {
287318,
},
["Listen for Blood Lust"] = {
287323,
287324,
},
["Tiki Army - Ride Aura (Ritual)"] = {
287326,
},
["Tiki Army - Reverse Cast Ride Aura (Ritual)"] = {
287327,
},
["Defense Rocket"] = {
287329,
287335,
287341,
},
["Inevitable End"] = {
287333,
288576,
454434,
1261409,
},
["Promise of Deliverance"] = {
287336,
287337,
287340,
},
["Blood Moon"] = {
287339,
355995,
360258,
},
["Teleport to Summoner"] = {
287344,
},
["Tiki Army"] = {
287346,
},
["Cancel Vehicle Auras + Teleport"] = {
287351,
290147,
},
["Summon: Tiki Army (Mask of Spirits)"] = {
287352,
},
["Examine"] = {
287354,
301174,
301187,
316350,
323998,
327321,
347872,
355104,
355105,
386618,
386644,
1214928,
1214936,
1233653,
1260750,
},
["Sudden Revelation"] = {
287355,
287356,
287360,
},
["Infested Grunt"] = {
287358,
},
["Summon: Tiki Army (Mask of Shadows)"] = {
287359,
},
["Summon: Tiki Army (Mask of Power)"] = {
287361,
},
["Searing Pitch"] = {
287363,
287365,
287896,
287921,
290889,
},
["Proctor"] = {
287364,
287366,
287367,
287495,
288317,
288323,
},
["Shadow Slice"] = {
287369,
296447,
361057,
362653,
362654,
},
["Oppressive Power"] = {
287370,
287478,
},
["Spirits of Madness"] = {
287371,
287453,
},
["Bastion of Might"] = {
287377,
287378,
287379,
},
["Summon Resources"] = {
287382,
287532,
287533,
287534,
},
["Summon Iron"] = {
287387,
287388,
287389,
287390,
},
["Vile Rune"] = {
287391,
},
["Placeholder RTC Announce"] = {
287399,
287407,
287416,
352290,
352291,
355478,
},
["AI - High Value Target"] = {
287400,
},
["Command Peon"] = {
287401,
287403,
},
["Armor-Penetrating Rocket"] = {
287404,
},
["Armor-Penetrating Rocket Launcher"] = {
287408,
},
["Mask of Shadows"] = {
287409,
},
["Interrupt"] = {
287410,
324694,
},
["Boralus Portal Channel"] = {
287413,
},
["Purifying Rune"] = {
287414,
},
["Fallen Soldier Visual"] = {
287415,
},
["Angelic Renewal"] = {
287419,
},
["Void Tunnel"] = {
287423,
},
["Thief's Bane"] = {
287424,
},
["Climb"] = {
287428,
288445,
291200,
299545,
311726,
311727,
311731,
334234,
334242,
337589,
347549,
398273,
449796,
449802,
465806,
465814,
466610,
466611,
466613,
468800,
1215418,
1297639,
},
["Mask of Spirits"] = {
287429,
},
["Silvermoon Portal Channel"] = {
287432,
},
["Frozen Beam"] = {
287437,
375401,
375573,
391825,
},
["Chaotic Displacement"] = {
287438,
289383,
290369,
291146,
},
["Potion of the Unveiling Eye"] = {
287443,
287447,
287448,
287449,
},
["Change Seats (DNT)"] = {
287451,
},
["Mask of Power"] = {
287462,
},
["Maintain Phase"] = {
287463,
},
["Command Mines"] = {
287464,
},
["Shadow of Elune"] = {
287467,
287468,
287471,
},
["Prayer for the Fallen"] = {
287469,
},
["Zandalar Portal Channel"] = {
287470,
},
["Supplies Turned In"] = {
287474,
287572,
},
["Supplies Dropped"] = {
287475,
287477,
287483,
},
["Horde Cannoneers Firing (DNT)"] = {
287488,
},
["Supplies 1"] = {
287491,
},
["Supplies 2"] = {
287492,
},
["Recipe: Iwen's Enchanting Rod"] = {
287499,
},
["Supplies 3"] = {
287500,
},
["Supplies 4"] = {
287501,
},
["Supplies 5"] = {
287502,
},
["Alpha Tiger"] = {
287503,
287504,
},
["Toxic Venom"] = {
287505,
},
["Wind Waker"] = {
287506,
290500,
290501,
357633,
},
["Mind-Shattering Roar"] = {
287507,
},
["Chilling Touch Exclusion Aura"] = {
287508,
},
["Unnatural Surge"] = {
287511,
},
["Scorched Bark"] = {
287520,
},
["Ka-booom!"] = {
287525,
287526,
},
["Stormchaser"] = {
287527,
287528,
},
["Explosives Pack"] = {
287530,
290190,
},
["Summon Tidal Fury"] = {
287536,
},
["Plagued Bog"] = {
287538,
287539,
288483,
},
["Hurl Blight"] = {
287540,
287541,
287542,
},
["Summon Plagueling"] = {
287551,
287552,
287553,
},
["Enveloping Protection"] = {
287566,
287568,
287603,
},
["Water FX"] = {
287567,
},
["[DNT] Despawn Personal Phase"] = {
287569,
321872,
350823,
362570,
397728,
},
["Test Reputation"] = {
287570,
},
["Goblin Landing"] = {
287574,
},
["Dismiss Peon"] = {
287578,
289253,
289275,
},
["Push Pages"] = {
287579,
},
["[DNT] Preload Personal Phase"] = {
287583,
},
["Blood Orb"] = {
287593,
},
["Summon V-1337 Sentry"] = {
287595,
},
["Command Deckhand"] = {
287596,
287597,
},
["Gyrocopter's Chains"] = {
287598,
},
["Pressure Points"] = {
287599,
450432,
457389,
},
["Driving a Spider Tank"] = {
287600,
},
["Rocket Launcher Self-Destruct"] = {
287601,
},
["Ancients' Bulwark"] = {
287604,
287605,
},
["Fists of Insane Fury"] = {
287606,
},
["Rocket Launcher Self-Destruct Targeting"] = {
287607,
},
["Uprooted"] = {
287608,
},
["Superior Gnomish Engineering"] = {
287614,
},
["Path of Niuzao"] = {
287615,
287616,
287623,
},
["Waiting for Niuzao"] = {
287617,
},
["Xal'atath Comment"] = {
287620,
},
["Summon Tamed Ravasaur"] = {
287621,
},
["Animate"] = {
287624,
287629,
307951,
307970,
307972,
309410,
317355,
318069,
327108,
328112,
328174,
347749,
1311855,
},
["Grasp of Frost"] = {
287626,
1292206,
1297953,
},
["Tree Regrowth Phase One"] = {
287627,
},
["Azerite Vacuumizer"] = {
287630,
287634,
287635,
287636,
287682,
287690,
},
["Apothecary's Concoctions"] = {
287631,
287633,
},
["Rail Shot"] = {
287632,
287666,
},
["Chaos Shards"] = {
287637,
287656,
287658,
287660,
387386,
387387,
387390,
},
["Apothecary's Blight"] = {
287638,
},
["Apothecary's Salve"] = {
287639,
},
["Ping Jaina to Start RP Leaving Docks"] = {
287641,
},
["Rp Depart Event Trigger for Okri and Taelia"] = {
287647,
},
["Echoing Blades"] = {
287649,
287650,
287653,
},
["Enter the Vision of N'Zoth"] = {
287655,
287991,
294620,
294651,
302608,
305200,
},
["Endless Hunger"] = {
287662,
287664,
287665,
287668,
287669,
287674,
297255,
297294,
297302,
362576,
362581,
362582,
1303124,
},
["Turbo Fists"] = {
287681,
},
["Naga Form"] = {
287684,
},
["For da Blood God!"] = {
287688,
},
["Sightless Bond"] = {
287692,
287693,
},
["Summon Zekhan"] = {
287694,
287698,
},
["Credit - Fuel Full"] = {
287695,
},
["Quick Repairs"] = {
287697,
},
["Superior Stratagem"] = {
287699,
287700,
287701,
},
["Rain Heavy"] = {
287702,
},
["Get in Smuggler's Boat"] = {
287704,
},
["Surging Shots"] = {
287707,
287711,
287715,
336867,
336869,
391559,
391561,
},
["Catching a Ride"] = {
287709,
},
["[DNT] Clear All"] = {
287716,
287726,
287728,
287738,
287753,
292340,
294506,
295562,
310671,
421184,
422663,
429470,
435279,
},
["Death Denied"] = {
287717,
287719,
287722,
287723,
352950,
352951,
352952,
354527,
},
["[DNT] Summon Prey of Krag'wa"] = {
287725,
},
["[DNT] Summon Talanji"] = {
287727,
},
["Empyreal Ward"] = {
287729,
287730,
287731,
387791,
387792,
},
["[DNT] Summon Spawn 01"] = {
287734,
},
["[DNT] Summon Spawn 02"] = {
287735,
},
["[DNT] Summon Spawn 03"] = {
287736,
},
["[DNT] Summon Spawn 04"] = {
287737,
},
["Cosmetic - Lamp Post Aura"] = {
287741,
287743,
287746,
},
["Sanity - Power Bar"] = {
287742,
319942,
321135,
321140,
321398,
},
["[DNT] Frog Tracker"] = {
287744,
},
["Force Orb"] = {
287747,
},
["[DNT] Completion Ping"] = {
287748,
287936,
294399,
339764,
1284362,
},
["Evasive Maneuvers!"] = {
287751,
},
["[DNT] Summon Controller"] = {
287752,
1318237,
1318242,
1318252,
1318253,
1318254,
1318273,
1318274,
1318275,
},
["[DNT] Summon Start"] = {
287754,
},
["Rider Visual"] = {
287755,
},
["Trogg Transform"] = {
287756,
287758,
290530,
},
["Thunderaan's Fury"] = {
287768,
287801,
287802,
},
["N'Zoth's Awareness"] = {
287769,
301125,
},
["Reverse Harm"] = {
287771,
290461,
342928,
372163,
372204,
372215,
},
["Get out!"] = {
287772,
},
["Arcanic Pulsar"] = {
287773,
287784,
287790,
305179,
},
["Ancient Ankh Talisman"] = {
287774,
287775,
287777,
287778,
287786,
},
["Cosmetic Sparks"] = {
287776,
288139,
288154,
292560,
339898,
},
["Lightning Ritual"] = {
287779,
287783,
},
["Ice Bridge Crossing"] = {
287782,
},
["Objective Complete - Incursions (Update Auras/Phase)"] = {
287785,
},
["Goblin Fuel Pump"] = {
287787,
},
["Goblin Gun"] = {
287791,
466973,
466974,
},
["Switch Hitter"] = {
287803,
287805,
287808,
287809,
287810,
287811,
},
["Infest Mole Machine"] = {
287812,
},
["Breach Hull"] = {
287814,
288268,
},
["Blightspray"] = {
287815,
},
["Use Jury-Rigged Hand Cannon"] = {
287816,
},
["Fight or Flight"] = {
287818,
287821,
287827,
},
["Krag'wa's Will"] = {
287819,
},
["[DNT] Periodic Decrease Scale"] = {
287820,
},
["Terror of the Mind"] = {
287822,
287828,
},
["[DNT] Transition Visual"] = {
287823,
287892,
287893,
287894,
312423,
},
["[DNT] Fade From Black"] = {
287824,
300473,
},
["[DNT] Mod Scale -10% Stacking"] = {
287826,
},
["Secret Infusion"] = {
287829,
287830,
287831,
287835,
287836,
287837,
388491,
388496,
388497,
388498,
388499,
388500,
},
["Jury-Rigged Hand Cannon"] = {
287838,
287868,
},
["Marker Flag Visual"] = {
287839,
288474,
},
["Bwonsamdi's Pact"] = {
287840,
287849,
288375,
288383,
288385,
288389,
288684,
288685,
288686,
288692,
289876,
289877,
289878,
289879,
289880,
289881,
289882,
289883,
289884,
289913,
289914,
289917,
290024,
356391,
356959,
364915,
},
["Bwonsomdi's Pact"] = {
287841,
},
["Goblin Rockets"] = {
287847,
289280,
},
["Overloaded Charge"] = {
287850,
},
["Megga Cannon"] = {
287854,
287855,
287881,
},
["Valtrois gestures"] = {
287865,
287866,
},
["Shrine of Shadows"] = {
287869,
},
["Voldunai Banner"] = {
287871,
},
["Death Rift"] = {
287872,
288048,
289893,
318999,
319091,
319126,
},
["Voldunai Frenzy"] = {
287873,
},
["Critter Explosion"] = {
287877,
287885,
},
["Siege!"] = {
287878,
},
["[DNT] Combat Ping"] = {
287879,
305676,
},
["[DNT] Dummy Ping Periodic"] = {
287880,
},
["Storm's Empowerment Dummy"] = {
287883,
287884,
},
["GMOD Damaged - (STM)"] = {
287886,
287888,
},
["Storm's Empowerment"] = {
287887,
},
["Greater Storm's Empowerment"] = {
287889,
},
["Sheep Shrapnel"] = {
287891,
},
["Burninate!"] = {
287895,
287922,
},
["Pushing a button"] = {
287897,
287899,
287918,
287919,
},
["V.I.G.O.R. Engaged"] = {
287915,
287916,
290042,
290051,
290052,
},
["Oscillating Overload"] = {
287917,
},
["Blade Swipe"] = {
287926,
},
["Water Binding"] = {
287927,
},
["Signal Exploding Sheep"] = {
287929,
},
["Vulpera for a Day"] = {
287932,
},
["Summon Vulpera"] = {
287933,
},
["Nature's Salve"] = {
287938,
287940,
},
["Mighty Winds"] = {
287939,
},
["Might Winds"] = {
287941,
287946,
},
["[DNT] Talanji Force Cast"] = {
287944,
},
["Shiny"] = {
287945,
},
["Ultimate Retribution"] = {
287947,
290786,
355614,
355718,
355772,
},
["[DNT] Credit Delay"] = {
287949,
},
["[DNT] Kill Credit + Ping Talanji"] = {
287951,
},
["V.I.G.O.R. Cooldown"] = {
287967,
},
["[DNT] Windwrap State"] = {
287969,
},
["Summon Dust Devil"] = {
287971,
},
["AI Cast - Dousing Totem"] = {
287977,
},
["Dousing Totem"] = {
287979,
},
["Ping Rosaline to Start RP Leaving landing"] = {
287980,
},
["Rp Depart Event Trigger for NPCs by Rosaline"] = {
287981,
},
["Onu's Roots"] = {
287983,
},
["Dousing Streams"] = {
287984,
},
["Tranquil Growth"] = {
287986,
},
["Warn Players of Catastrophic Tides- Laminaria"] = {
287987,
},
["Pet Attack"] = {
287988,
},
["Summon Blighthound"] = {
287990,
},
["Drumming"] = {
287992,
1301398,
1301402,
1315981,
},
["Horrific Mist"] = {
287994,
},
["Electric Shroud"] = {
287995,
},
["Baby Zandalari Raptor"] = {
287996,
},
["Dasher"] = {
287997,
},
["Ascended"] = {
287998,
296484,
},
["Mirror of Entwined Fate"] = {
287999,
291170,
},
["Ping Plumeria Freed"] = {
288001,
},
["N'Zoth Whisper"] = {
288002,
288005,
300022,
300023,
315395,
315396,
315520,
315521,
315645,
315647,
316737,
317375,
317377,
317380,
},
["Trecker"] = {
288006,
},
["Aviah - Exit at End"] = {
288007,
},
["Tanzil"] = {
288009,
},
["Corsair Picker"] = {
288013,
},
["Deadly"] = {
288017,
},
["Sorcerous"] = {
288018,
},
["Wailing"] = {
288019,
},
["Chaotic"] = {
288020,
},
["Diamond Barrier"] = {
288024,
288034,
295643,
},
["Player Enters Dungeon"] = {
288025,
},
["Wild Berry Bread"] = {
288027,
288028,
288029,
},
["Seasoned Steak and Potatoes"] = {
288030,
288032,
288033,
},
["A Frozen Path Through Time: On Aura Removed Start Quest"] = {
288031,
},
["Devour Magic Pet Cast"] = {
288035,
},
["Cosmetic - Chef's Hat visual for Ghoul"] = {
288036,
},
["Marked Target"] = {
288037,
288038,
},
["Tidal Bolt"] = {
288040,
},
["Surging Elemental"] = {
288045,
288046,
288083,
},
["Spell Lock Pet Cast"] = {
288047,
},
["Surging Water Droplet"] = {
288052,
},
["Withering Burst"] = {
288053,
367503,
367504,
367705,
},
["Proper Parrot"] = {
288054,
},
["Unbridled Ferocity"] = {
288056,
288060,
389603,
},
["Ire of the Deep Targeting Aura (No Players)"] = {
288069,
},
["Lying In Wait"] = {
288079,
288146,
288158,
288202,
302331,
},
["Cold Steel, Hot Blood"] = {
288080,
288084,
288085,
288087,
383959,
383978,
},
["Chaos Meteor"] = {
288081,
288082,
},
["Surging Burst"] = {
288086,
},
["Rastkhan Room Light"] = {
288088,
},
["Hide Myself"] = {
288089,
},
["Rastkhan Room Dark"] = {
288092,
},
["Summon Sandstorm Elemental"] = {
288093,
},
["Blight Rupture"] = {
288094,
289163,
},
["Blink to Intermission Spot"] = {
288096,
289886,
},
["Teleport Gnomeregan"] = {
288098,
},
["Smoldering Embers"] = {
288101,
288102,
},
["Curse of Feebleness"] = {
288103,
},
["Teleport Halls of Stone"] = {
288106,
},
["COSMETIC - Bonfire W/ Smoke  (1.0, Low Performance) (DNT)"] = {
288107,
},
["Grounding Roots"] = {
288108,
},
["Ire of the Deep Orb Visual"] = {
288110,
},
["Icecrown Arrival Aura"] = {
288112,
},
["Searing Peck"] = {
288116,
1307095,
},
["Searing Beak"] = {
288120,
426951,
429580,
429599,
466064,
466091,
1283541,
1283544,
},
["Quick Thinking"] = {
288121,
288125,
288126,
},
["Cosmetic - ChannelCastOmni Breakable (Mage - Fire)"] = {
288130,
},
["Disable Stun Bot"] = {
288132,
},
["Cosmetic - ChannelCastOmni Breakable (Warlock - Fire)"] = {
288134,
},
["Jailor of the Damned - Abandon"] = {
288135,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Lightning)"] = {
288136,
},
["On the Strider (DNT)"] = {
288137,
},
["A Burning Path Through Time: On Aura Removed Start Quest"] = {
288138,
},
["Pterrordax - Exit at End"] = {
288140,
},
["Dragon Claws"] = {
288149,
},
["Tested"] = {
288151,
342264,
},
["Call For Whelp"] = {
288153,
},
["Place Lantern"] = {
288155,
288157,
288512,
},
["R.A.G.E."] = {
288156,
288173,
288286,
288295,
290048,
290722,
290723,
},
["Azerite Weakness"] = {
288159,
},
["Remove All Visuals"] = {
288160,
},
["Passive"] = {
288161,
288177,
288178,
288179,
288180,
288181,
302612,
302793,
424283,
428569,
},
["Abandon Quest (DNT)"] = {
288163,
339501,
343773,
344209,
},
["Equipped Cannons"] = {
288168,
},
["Frigid Wake"] = {
288170,
},
["Potion of Shifting States"] = {
288176,
},
["Potion of Durability"] = {
288182,
},
["Replace Unarmed with Monk Offense"] = {
288185,
},
["Spark Volley"] = {
288188,
383917,
383935,
384351,
},
["Mark of the Storm"] = {
288190,
288192,
},
["Mark of the Seas"] = {
288191,
288195,
},
["Bwonsamdi's Due"] = {
288193,
},
["Bwonsamdi's Bargain Fulfilled"] = {
288194,
},
["Kill Credit Exit Not via Quest Transport"] = {
288200,
},
["Stop Manning Cannon"] = {
288208,
},
["Death Rites Ritual"] = {
288217,
288290,
328362,
328363,
},
["Refractive Ice"] = {
288219,
},
["A Shattered Path Through Time: On Aura Removed Start Quest"] = {
288222,
},
["Talk to Jaina Credit"] = {
288224,
},
["A Shrouded Path Through Time: On Aura Removed Start Quest"] = {
288225,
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
["Supply Explosives"] = {
288236,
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
["Spawn of Laminaria Controller"] = {
288245,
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
["Flame Rupture"] = {
288256,
},
["The Brassbolts Special"] = {
288270,
288272,
},
["Steam Leak"] = {
288271,
288334,
},
["Archmage of Ice"] = {
288274,
},
["Spoils of War"] = {
288275,
},
["Full Speed Ahead"] = {
288279,
},
["Yu'lon's Fury"] = {
288282,
},
["Invocation of Yu'lon"] = {
288283,
289521,
},
["Flame Line"] = {
288288,
288291,
},
["Arctic Ground"] = {
288297,
288408,
288409,
288510,
},
["Loose Panel"] = {
288299,
},
["Necrotic Volley"] = {
288300,
317367,
451268,
},
["Dark of the Moon"] = {
288301,
288302,
288303,
1249382,
1316435,
1316437,
1316438,
1329044,
1329112,
1329114,
1329115,
1329136,
1329140,
1329162,
},
["Bursting Bones"] = {
288306,
288316,
288318,
288359,
},
["Plague Spreader"] = {
288314,
},
["Test Glacial Shards"] = {
288322,
},
["Glacial Shards"] = {
288324,
288325,
303779,
303781,
303782,
},
["Fixing Teleporter"] = {
288326,
},
["Kimbul's Razor Claw"] = {
288328,
288330,
288332,
288333,
},
["Kaz's Rusty Goren Attractor"] = {
288335,
},
["Summon Goren"] = {
288336,
},
["Vent Heat"] = {
288337,
288338,
288366,
},
["Glacial Ray"] = {
288345,
288347,
288363,
288400,
298269,
300083,
303575,
303576,
303577,
340769,
340770,
1280958,
},
["Goren Pile!"] = {
288346,
},
["Summon Rokhan  Ride (DNT)"] = {
288349,
},
["Cancel Hide Talanji  (DNT)"] = {
288350,
},
["Cancel Hide Rokhan  (DNT)"] = {
288351,
},
["Play Scene - Shen-zin Su"] = {
288353,
},
["Energized Circuits"] = {
288356,
},
["Summon Crawler Mine Pet"] = {
288357,
},
["Energized Pulse"] = {
288360,
},
["WQ05 Aura: Is In Quest Area"] = {
288361,
},
["The Brassbolts Special Ready"] = {
288362,
},
["Water Check"] = {
288369,
288370,
},
["Umbral Havoc"] = {
288381,
288382,
},
["Vengeful Seas"] = {
288392,
289905,
},
["Arcane Magic"] = {
288398,
288399,
},
["Ability Callout Corsair on the Port Side"] = {
288401,
288405,
},
["Citizen Brigade - Orc Mask"] = {
288402,
},
["Gnomish Fuel Pump"] = {
288404,
},
["Ability Callout Corsair on the Starboard Side"] = {
288406,
288407,
},
["Jump Starting (DNT)"] = {
288413,
},
["Magus of the Dead"] = {
288417,
288544,
290187,
390196,
},
["Ice Wall Sound Bunny [DNT]"] = {
288418,
291183,
},
["Cosmetic - ChannelCastOmni Breakable (Shaman - Shadow Spirits)"] = {
288427,
},
["Summon Doomsoul"] = {
288435,
},
["Play Zandalari Transport IGC"] = {
288436,
},
["Rakera's Army (DNT)"] = {
288437,
},
["Blackpaw"] = {
288438,
},
["Set Sanity"] = {
288439,
},
["Icefall"] = {
288441,
288475,
288479,
288484,
288507,
303569,
303571,
},
["Doomsoul - Reverse Cast Ride Aura"] = {
288442,
},
["Doomsoul - Ride Aura"] = {
288446,
},
["Jaina RP Intro"] = {
288447,
},
["Exit Doomsoul (Teleport)"] = {
288450,
},
["Striking the Anvil"] = {
288452,
288455,
},
["Doomsoul Spells (Launch)"] = {
288453,
},
["Doomsoul Spells (In Air)"] = {
288454,
},
["Madness: Terrified"] = {
288457,
},
["Player Proxy"] = {
288458,
288461,
288465,
288467,
290414,
290420,
291596,
291597,
307275,
312085,
312086,
},
["Ashran Portal Channel"] = {
288462,
},
["Summon Highborne Spirit"] = {
288463,
288464,
},
["Ping Teammate"] = {
288469,
},
["Despawn Player Proxy"] = {
288470,
},
["Keymote"] = {
288472,
},
["Shadow Resistance Aura"] = {
288477,
288509,
295668,
295669,
},
["Release the Doomsoul!"] = {
288478,
},
["Doomsoul Visuals"] = {
288480,
},
["Darkshore Sentinel"] = {
288486,
},
["Doomsoul Visuals (Ritual)"] = {
288489,
},
["Give Wood"] = {
288490,
},
["Flame Expulsion"] = {
288491,
},
["Singed Corpse"] = {
288492,
},
["Ashenvale Chimaera"] = {
288495,
},
["Quintin Cosmetic Cast"] = {
288498,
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
["Doomsoul Area Trigger"] = {
288508,
},
["Push Loot"] = {
288513,
291208,
297222,
297226,
297263,
319986,
319988,
319989,
327197,
348047,
357674,
357675,
357681,
368570,
368575,
368589,
374076,
377468,
377515,
377571,
377721,
377757,
377905,
456076,
1232106,
},
["Cancel: Doomsoul Spells (Launch)"] = {
288514,
},
["Ravasaur Food"] = {
288515,
288528,
288680,
},
["Doomsoul Explosion"] = {
288519,
288547,
288678,
},
["Molten Goblin Core"] = {
288520,
},
["Blistering Tornado"] = {
288526,
288534,
},
["Molted"] = {
288527,
},
["Void Dominated"] = {
288550,
},
["Magical Life"] = {
288555,
},
["Madness: Befuddled"] = {
288559,
},
["Afflicted with Madness"] = {
288566,
},
["End Ritual"] = {
288567,
323946,
323947,
324050,
},
["Cancel: Doomsoul Spells (In Air)"] = {
288568,
},
["Primeval Intuition"] = {
288570,
288571,
288573,
},
["Ping \"Where Hope Dies\" Actors"] = {
288574,
},
["Talanji Talks (DNT)"] = {
288577,
},
["Summon Storm Feather Gyrphon - Exit"] = {
288578,
},
["Jani's Favor"] = {
288579,
288614,
},
["Find a Tribute"] = {
288580,
288593,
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
["Hearts"] = {
288594,
288607,
},
["Hydrath Water Droplet"] = {
288595,
},
["Arcane Harpoon Visual Effect [DNT]"] = {
288596,
},
["Everburning Treant"] = {
288597,
},
["Void Jelly"] = {
288598,
},
["Greater Slow"] = {
288599,
},
["Zur'aj the Depleted"] = {
288600,
},
["7th Legion Scouting Map"] = {
288601,
288605,
},
["Honorbound Scouting Map"] = {
288602,
288608,
},
["Exhume Magic"] = {
288606,
},
["Aspect of Jani"] = {
288610,
288632,
},
["Jani Laugh"] = {
288611,
},
["Jani accept tribute"] = {
288612,
},
["Carrying Munitions  Ready to Toss"] = {
288615,
},
["Tribute Received Tracker"] = {
288620,
},
["Carrying Munitions Status"] = {
288622,
},
["Throw Tribute"] = {
288625,
},
["Carrying Tribute"] = {
288626,
},
["Steal Shiny"] = {
288630,
1259737,
},
["Glory of the Dawn"] = {
288634,
288636,
392958,
392959,
},
["Part Two"] = {
288643,
},
["Stun Bot No Rider Visual"] = {
288646,
},
["Doomsoul Restart (Teleport)"] = {
288648,
},
["Construct of the Void"] = {
288649,
},
["Purge of the Loa"] = {
288650,
},
["Stop Manning Harpoon Gun"] = {
288655,
},
["Jaina Skybox"] = {
288662,
290269,
},
["Shattering Lance"] = {
288665,
288666,
288671,
288799,
298270,
337120,
337124,
337126,
339724,
},
["Misting Spray"] = {
288669,
},
["Mekkatorque Death Effects"] = {
288672,
305412,
},
["[DNT] Carry Barrel"] = {
288674,
344821,
},
["Scrubbing Bubbles"] = {
288677,
},
["Peel Potato"] = {
288679,
},
["Gryphon to Tradewind"] = {
288683,
},
["Create Conversation: Ask about Shipwright"] = {
288687,
},
["Company of the Void"] = {
288689,
},
["Summon Voidcrafted Ravasaur"] = {
288690,
},
["\"Spell Components\" Complete"] = {
288691,
},
["Goblin Hellion - Exit during Flight"] = {
288695,
},
["Mekkatorque Feign Death"] = {
288708,
},
["Mount Bat"] = {
288709,
},
["Saltwater Seahorse"] = {
288711,
},
["Stonehide Elderhorn"] = {
288712,
},
["Blink to Intermission Spot Center"] = {
288713,
},
["Bloodthirsty Dreadwing"] = {
288714,
},
["Prismatic Image"] = {
288715,
288734,
288747,
289589,
},
["Fire Fall"] = {
288716,
288717,
288718,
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
["Army Moving (DNT)"] = {
288730,
},
["Dissolve On Death"] = {
288732,
},
["Intangibility"] = {
288733,
},
["Rubyshell Krolusk"] = {
288735,
},
["Azureshell Krolusk"] = {
288736,
},
["Summon Angry Wisp"] = {
288737,
288738,
},
["Bounding Boulder"] = {
288739,
288741,
},
["Priestess' Moonsaber"] = {
288740,
},
["Cancel All Scenes (DNT)"] = {
288743,
288866,
288879,
289218,
},
["Nature's Protection"] = {
288744,
290056,
454027,
454029,
},
["Zandalari Army in Nazmir (DNT)"] = {
288746,
},
["Seductive Power"] = {
288749,
288757,
288777,
288784,
289190,
290519,
290522,
290523,
},
["Alliance Fleet in Nazmir (DNT)"] = {
288751,
},
["Chaotic Transformation"] = {
288754,
388112,
},
["Gnarlwood Waveboard"] = {
288758,
288818,
},
["Kill Credit: Fog Ward"] = {
288759,
292015,
},
["[DNT] Cosmetic - Fog Stalker Aura"] = {
288760,
288763,
288764,
},
["Cloaking Shield"] = {
288761,
},
["Gnomish Cloaking Technology"] = {
288767,
288768,
},
["Anim Replacement - Mount Ride - Ready Joust"] = {
288772,
},
["Anim Replacement"] = {
288773,
328749,
441716,
},
["Shutdown"] = {
288774,
1213891,
1213896,
1213898,
1214041,
1221430,
1221432,
},
["Ride Stun Bot Final Stage"] = {
288775,
},
["Summon Dark Iron Support (DNT)"] = {
288776,
288785,
},
["Kaldorei Glaive"] = {
288778,
288779,
288782,
},
["Willing Soul"] = {
288783,
350137,
},
["Hold Bag"] = {
288787,
1247153,
},
["Gigavolt Radiation Zone"] = {
288792,
},
["Dark Ranger Ready"] = {
288794,
},
["Free Ashvane"] = {
288797,
},
["Bonded Souls"] = {
288802,
288804,
288839,
288841,
},
["Cancel Conversation: Approach Mask"] = {
288817,
},
["Rastakhan Teleport Cheat"] = {
288820,
},
["Chimaera Spells"] = {
288821,
},
["Cancel Chimaera Spells"] = {
288823,
},
["Standard Issue Bomber Gun"] = {
288824,
288825,
292542,
},
["Improved Stampeding Roar"] = {
288826,
},
["Electrified Phlegm"] = {
288827,
288877,
},
["Call Raptor"] = {
288828,
},
["Life Support"] = {
288831,
},
["Buster Cannon Mk. II"] = {
288832,
},
["Prelate Teleport Cheat"] = {
288833,
},
["Headhunter Teleport Cheat"] = {
288834,
},
["Bite Big Jerkmon"] = {
288835,
},
["Predatory Gaze"] = {
288836,
},
["Siegebreaker Teleport Cheat"] = {
288837,
},
["Bwonsamdi Teleport Cheat"] = {
288838,
},
["Throw Goods"] = {
288840,
288842,
290355,
356706,
},
["Demonic Embrace"] = {
288843,
},
["Risen Soul"] = {
288844,
},
["Bloody Runeblade"] = {
288845,
288846,
288847,
289339,
289347,
289348,
289349,
},
["Necromancer's Cunning"] = {
288848,
1278154,
},
["Stitchmaster"] = {
288849,
1281529,
},
["Meerah's Jukebox"] = {
288851,
288865,
},
["Raise Abomination"] = {
288853,
1237676,
1242608,
},
["Alliance in Zalamar (DNT)"] = {
288861,
290082,
},
["Meera's Musicbox"] = {
288862,
},
["Baby Stonehide"] = {
288867,
},
["Leatherwing Screecher"] = {
288868,
},
["On Death Aura"] = {
288869,
},
["Rotting Ghoul"] = {
288870,
},
["Darkwood Timber Harvested"] = {
288871,
288881,
},
["Val'kyr's Boon"] = {
288872,
},
["Alliance Outside Zul'jan (DNT)"] = {
288873,
},
["Needleback Pup"] = {
288875,
},
["Alliance Army Charges (DNT)"] = {
288876,
},
["Hour of Reaping"] = {
288878,
288880,
288882,
},
["Shadefeather Hatchling"] = {
288889,
},
["Albino Duskwatcher"] = {
288890,
},
["Eclipse Strike"] = {
288891,
},
["Voidbolt Volley"] = {
288892,
288909,
},
["Firesting Buzzer"] = {
288895,
},
["Undead Ape"] = {
288900,
},
["Lord Woofington"] = {
288901,
},
["Necrotic Ape"] = {
288902,
},
["Deathly Ape"] = {
288905,
},
["Tonguelasher"] = {
288910,
},
["Scritches"] = {
288914,
},
["Horrifying"] = {
288915,
},
["Thunderscale Whelpling"] = {
288916,
},
["Crimson Octopode"] = {
288919,
},
["Knock on Wood"] = {
288923,
},
["Necrotic Blast"] = {
288927,
305073,
334805,
334806,
345132,
345133,
345135,
345136,
345137,
470602,
},
["[DNT] Carry Toolbox"] = {
288929,
},
["Seething Decay"] = {
288930,
},
["Knock, Knock... Knock"] = {
288931,
},
["Sanity - Reduce Sanity in Negative Area"] = {
288932,
},
["Safety Aura (DNT)"] = {
288934,
288935,
288936,
},
["8.1 Incursions - Drustvar - Holy Beam Channel 1 - Cosmetic (JRC)"] = {
288937,
},
["Gigavolt Radiation"] = {
288939,
288940,
288982,
},
["Ignite Campfire"] = {
288945,
},
["Restore Sanity"] = {
288946,
316459,
1226774,
},
["Treacherous Covenant"] = {
288953,
288964,
288981,
288989,
289007,
289014,
},
["Blood-Soaked Tome of Dark Whispers"] = {
288956,
},
["Arcane Leech"] = {
288957,
1295980,
},
["Growing Whispers"] = {
288958,
},
["Mental Resilience"] = {
288961,
},
["Undead Emerge"] = {
288965,
},
["Untangling Roots"] = {
288967,
288972,
},
["[DNT] Lumber Interact"] = {
288971,
289053,
},
["Thrive in Chaos"] = {
288973,
288997,
288999,
},
["[DNT] Create Conversation: To Drop-Off Point"] = {
288974,
},
["Keep Your Wits About You"] = {
288979,
288985,
288988,
},
["[DNT] Maintain Summons"] = {
288984,
321720,
325732,
368516,
368771,
368779,
368781,
368783,
368787,
368871,
369170,
375096,
375478,
399782,
399980,
417263,
419514,
434230,
435651,
435718,
436014,
436026,
437180,
437212,
437214,
437218,
441727,
444448,
456795,
1231783,
1258740,
1279054,
1279387,
1279392,
1279417,
},
["Gigavolt Charge Dummy"] = {
288986,
},
["[DNT] Summon Units"] = {
288987,
288990,
288991,
288992,
288993,
292171,
},
["Summon Vile Screecher"] = {
288994,
},
["[DNT] Area Trigger"] = {
288995,
342660,
343763,
419199,
434482,
434484,
434678,
440079,
448418,
1214495,
1215145,
1223855,
1237656,
1250412,
1250912,
1250958,
1255740,
},
["Heavy Lumber"] = {
289000,
},
["More Heavy Lumber"] = {
289001,
},
["Extra Heavy Lumber"] = {
289003,
},
["Exit Doomsoul (End - No Teleport)"] = {
289005,
},
["Scream Sound FX"] = {
289006,
},
["Curse of Greed"] = {
289009,
289011,
289016,
},
["For the Queen"] = {
289013,
},
["Not My Table"] = {
289015,
},
["Vile Screecher"] = {
289017,
289018,
},
["Enormous"] = {
289023,
},
["Missile Form"] = {
289031,
},
["Award Conquest 500"] = {
289035,
},
["Jani's First Offering"] = {
289039,
},
["Extremely Heavy Lumber"] = {
289040,
},
["Greed's Retribution"] = {
289041,
289042,
},
["A Call to Battle: On Aura Removed Start Quest"] = {
289044,
},
["[DNT] Log Carry"] = {
289057,
289903,
296055,
296056,
},
["Choosing Jani"] = {
289059,
},
["Summon Monkey"] = {
289060,
},
["Breath of Akunda"] = {
289064,
289860,
},
["Monkey Fear"] = {
289065,
},
["Safe Path [DNT]"] = {
289066,
},
["Batrider's Call"] = {
289074,
289075,
},
["Summon Ballista"] = {
289076,
},
["Jaina Transition to Iceberg"] = {
289077,
290346,
},
["The Arena Calls: On Aura Removed Start Quest"] = {
289081,
},
["G.M.O.D."] = {
289083,
},
["Jaina RP Alliance Embellish Intro"] = {
289089,
},
["Kill All Tidepriests"] = {
289091,
},
["Despawn Ballista"] = {
289096,
},
["Jaina RP Alliance Embellish Phase Change"] = {
289100,
},
["Dazar'alor Windreaver"] = {
289101,
},
["Leave Battlebeast"] = {
289102,
},
["Kraken's Eye Loop"] = {
289105,
},
["Warsong Warhorn"] = {
289133,
},
["Forsaken Warhorn"] = {
289134,
},
["Exit Doomsoul (Abandon - No Teleport)"] = {
289135,
},
["Dalaran Portal Channel"] = {
289141,
},
["Loa Wrath Controller (Heroic)"] = {
289152,
},
["Surging Gold"] = {
289155,
},
["Xal'atath Awakened"] = {
289161,
},
["Undying Relentlessness"] = {
289162,
},
["Boon of the Night Warrior"] = {
289164,
},
["Summon Free Cheat Glaive Thrower"] = {
289166,
},
["Subdue Wisp"] = {
289167,
},
["Summon Free Cheat Catapult"] = {
289171,
},
["[DNT] Ping Dorian"] = {
289172,
289189,
296073,
},
["Imbued Kraken's Eye Loop"] = {
289174,
},
["Emblazoned Kraken's Eye Loop"] = {
289175,
},
["Tidal Kraken's Eye Loop"] = {
289179,
},
["Spirited Kraken's Eye Loop"] = {
289180,
},
["Eternal Kraken's Eye Loop"] = {
289181,
},
["Jaina RP Phase Change 01"] = {
289183,
290915,
},
["Dark Ranger's Spare Cowl"] = {
289184,
291147,
291148,
},
["Mythic Soul Controller"] = {
289187,
},
["[DNT] Stage 2"] = {
289191,
289192,
},
["Vantus Rune: Grong the Revenant"] = {
289193,
289194,
},
["Befuddlin' Brew"] = {
289197,
},
["Return to Bashal'Aran"] = {
289198,
289201,
},
["Ice Barrage"] = {
289199,
289208,
375716,
375717,
375718,
1276948,
1276959,
1276967,
1276973,
},
["Unliving Ferocity"] = {
289200,
289213,
},
["Dark  Glaive"] = {
289202,
},
["Release Abomination"] = {
289203,
},
["Dark Glaive"] = {
289204,
289205,
289206,
289207,
289295,
304404,
304460,
},
["Kelp'thar Gas"] = {
289209,
},
["Alliance in Fallen Outpost (DNT)"] = {
289216,
},
["All Weekly Bonus Quests: Controller Aura"] = {
289234,
},
["Static Lightning"] = {
289236,
289238,
289239,
1227639,
1227641,
1227642,
1227778,
1227793,
1234699,
1242310,
},
["Jaina Iceberg Transition"] = {
289244,
},
["Flying Bombarding Ship"] = {
289246,
},
["P.L.O.T Armor"] = {
289248,
},
["Clear up Dissonance"] = {
289250,
},
["Update Phases - To Kill a Warden"] = {
289251,
},
["Prismatic Images"] = {
289254,
},
["Battling Sira Moonwarden"] = {
289268,
},
["\"Where Hope Dies\" - Sira Fight Begun"] = {
289270,
},
["\"Where Hope Dies\" - Sira Fight Done"] = {
289272,
},
["Summon Ancient"] = {
289273,
},
["Remove Fighting Aura - To Kill a Warden"] = {
289274,
},
["Despawn Ancient"] = {
289276,
},
["Spirit Healer: Brynja"] = {
289277,
},
["Gol'Bolar Mine Aura"] = {
289278,
},
["RPPM Debug 1"] = {
289281,
289282,
},
["RPPM Debug 2"] = {
289285,
289286,
},
["RPPM Debug 3"] = {
289287,
289288,
},
["RPPM Debug 4"] = {
289289,
289290,
},
["Bestial Throw"] = {
289292,
289294,
289305,
289317,
289401,
289403,
289406,
},
["Jaina RP Phase Change 02"] = {
289293,
},
["Generic Quest Invisibility - No Standing - RMV"] = {
289296,
},
["Spark Bot Fixate"] = {
289297,
},
["Restoring Sanity"] = {
289298,
294167,
},
["Avatar of Smoldering Vengeance"] = {
289299,
},
["Smoldering Vengeance"] = {
289304,
289306,
311979,
},
["Bestial Throw Target"] = {
289307,
},
["Glyph of the Tides"] = {
289311,
289312,
289313,
},
["Burst of Savagery"] = {
289314,
289315,
},
["Exit Strategy"] = {
289322,
289323,
289324,
},
["Tide Elemental Transform"] = {
289326,
},
["Unbound Water Elemental Transform"] = {
289328,
},
["Cranky Crab"] = {
289330,
},
["Fizzcrank Flight"] = {
289333,
289460,
},
["Mana Residue"] = {
289336,
289338,
},
["Hand Anchor"] = {
289337,
},
["Death of Rastakhan"] = {
289344,
289394,
314558,
},
["Call of Akunda"] = {
289350,
},
["Glyph of Storm's Wake"] = {
289351,
289356,
},
["Stormsong Water Elemental Transform"] = {
289358,
},
["Nightwreathed Watcher"] = {
289359,
},
["Call of Kimbul"] = {
289360,
},
["Pandemic Invocation"] = {
289364,
289367,
289368,
386759,
386760,
386762,
},
["Raid Buff and Debuff applications [DNT]"] = {
289369,
},
["Teldrassil's Vengeance"] = {
289371,
289374,
289375,
},
["Lacerating Pounce"] = {
289372,
289373,
},
["Mekkatorque Achievement Tester"] = {
289376,
289377,
289378,
},
["Gathering Blizzard"] = {
289379,
289425,
},
["[DNT] Cosmetic Wicker Channel"] = {
289380,
},
["Mythic Dungeons: On Aura Removed Start Quest"] = {
289381,
},
["Frosty Snowmon"] = {
289382,
289413,
},
["Savage Swipe"] = {
289384,
1237889,
},
["Soul Rake"] = {
289385,
},
["Freezing Blood"] = {
289387,
440470,
441298,
441433,
},
["Wall of Suffering"] = {
289389,
289390,
289397,
289399,
289407,
289414,
},
["Chaotic Burst"] = {
289393,
290358,
1214959,
},
["Hidden Treasure Chest"] = {
289395,
289396,
289398,
289402,
},
["Validated Quest Complete"] = {
289404,
},
["Collected Snow"] = {
289405,
289408,
289411,
},
["Bestial Impact"] = {
289412,
},
["Pack Instinct"] = {
289415,
289416,
},
["Call of Gonk"] = {
289417,
},
["Mass Hex"] = {
289419,
},
["Call of Pa'ku"] = {
289420,
},
["Pa'ku's Fury"] = {
289421,
},
["Death's Burden"] = {
289423,
},
["Trample Immunity"] = {
289426,
},
["Death Bolt"] = {
289429,
324589,
330926,
340678,
340773,
340783,
344938,
361215,
387613,
430168,
440195,
453179,
1278893,
1278894,
},
["Infectious Cleave"] = {
289430,
},
["Riding With Style"] = {
289433,
1213951,
},
["Ride Unamed Wat - Generic"] = {
289434,
384151,
},
["Drust Vessel"] = {
289435,
},
["Interact  (Summon Stolen Krolusk WAT)"] = {
289436,
},
["Fill Vessel"] = {
289438,
289450,
289451,
289452,
289453,
},
["Drust Vessel 1"] = {
289441,
},
["Drust Vessel 2"] = {
289442,
},
["Drust Vessel 3"] = {
289443,
},
["Come On and Slam"] = {
289444,
290394,
},
["Filled Drust Vessel"] = {
289446,
},
["Seething"] = {
289449,
},
["Interact  (Summon Armored Ram WAT)"] = {
289454,
},
["Snow Mound Parent"] = {
289456,
},
["Interact  (Summon Sturdy Warhorse WAT)"] = {
289457,
},
["Bichromatic Vision"] = {
289458,
},
["Fan of Glaives"] = {
289459,
},
["Test Throw"] = {
289462,
},
["Pyramid Screen Effect"] = {
289463,
},
["Snow Mound Child"] = {
289464,
},
["Intro Horn and Rumble - Sound"] = {
289466,
},
["Lurker Be'loa appearance"] = {
289468,
},
["[DNT] Summon Arthur"] = {
289470,
},
["[DNT] Cosmetic Transform"] = {
289473,
312464,
},
["Echo of Elune"] = {
289474,
},
["Interact  (Summon Honorbound War Wolf WAT)"] = {
289477,
},
["Engulfing Breath"] = {
289480,
},
["Pet Check"] = {
289481,
},
["Mass Vengeance"] = {
289483,
289485,
289486,
289492,
314745,
},
["Frozen Siege"] = {
289488,
289853,
289855,
},
["Scorching Burst"] = {
289493,
},
["Cosmetic - ShaReadyCast Breakable (Shaman - Wind)"] = {
289499,
},
["Sandscream Totem"] = {
289503,
289505,
},
["Sandscream Totem (Spawn)"] = {
289506,
},
["Ping to Waves At Dock"] = {
289508,
},
["Pulverizing Leap"] = {
289509,
289510,
},
["Magma Bomb"] = {
289516,
289517,
289518,
358482,
358484,
358486,
358488,
369538,
370780,
370803,
370806,
370807,
372926,
373438,
376259,
388601,
389104,
},
["Incandescent Luster"] = {
289522,
289523,
289590,
},
["Incandescent Brilliance"] = {
289524,
},
["Everchill"] = {
289525,
289526,
},
["8.1 Warfront - World Boss - Bonus Roll"] = {
289527,
289529,
},
["8.1 Warfront - World Boss - Bonus Roll Prompt"] = {
289528,
289530,
},
["Proudmoore Music Box"] = {
289531,
289532,
},
["Goldtusk Breakfast Buffet"] = {
289533,
289534,
290762,
},
["Bowl of Glowing Pufferfish"] = {
289536,
291106,
291121,
291122,
},
["Hidden Dragon"] = {
289542,
},
["Glacial Tidestorm"] = {
289555,
},
["Interact  (Summon Rocket Ride WAT)"] = {
289557,
},
["Vignette Intro"] = {
289558,
289559,
289561,
289562,
289564,
289565,
289566,
289608,
289609,
289610,
289611,
289612,
289613,
289614,
289615,
},
["Vignette Outro"] = {
289563,
},
["Interact  (Summon Forsaken War Charger WAT)"] = {
289569,
},
["De-Shrinkifying"] = {
289571,
},
["Transfer Essence"] = {
289573,
},
["Goblin Ping (DNT)"] = {
289579,
289582,
289583,
289584,
},
["Set Scale to Master's Scale"] = {
289580,
},
["For the King!"] = {
289596,
290352,
418180,
418184,
},
["Churning Depths"] = {
289600,
289617,
289618,
289619,
289621,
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
["Emergency Exit"] = {
289616,
1221540,
1222883,
1222887,
1271709,
1279785,
},
["Crimson Bat Pup"] = {
289622,
},
["Reelin' in the Big One"] = {
289624,
},
["Finish Airship Showdown (DNT)"] = {
289628,
},
["Cobalt Raven"] = {
289629,
},
["Stun Bot Victory Immunity"] = {
289630,
},
["[DNT] Drust Vessel FX"] = {
289631,
},
["Abandon Vehicle (DNT)"] = {
289632,
289634,
},
["Violet Abyssal Eel"] = {
289633,
},
["Sword Thrust"] = {
289636,
},
["Bruce"] = {
289639,
},
["[DNT] Bar Fill Aura"] = {
289643,
},
["Spark Shield"] = {
289644,
289648,
},
["Lurker Attack Controller"] = {
289646,
},
["Croak Slam"] = {
289649,
289672,
},
["[DNT] Tree Grow 01"] = {
289651,
},
["[DNT] Deplete Energy Slow"] = {
289652,
},
["Boss Emerge Cutscene [DNT]"] = {
289653,
},
["8.1 Alliance Finale Cutscene [DNT]"] = {
289654,
},
["[DNT] Tree Die"] = {
289664,
},
["[DNT] Fill Energy Slow"] = {
289665,
},
["[DNT] Deplete Energy Fast"] = {
289688,
},
["[DNT] Tree Grow 02"] = {
289689,
},
["[DNT] Deplete Energy Wonky"] = {
289691,
},
["[DNT] Deplete Energy Wonky Cover"] = {
289692,
},
["[DNT] Fill Energy Wonky"] = {
289693,
},
["[DNT] - Flavor Spell 1"] = {
289694,
},
["[DNT] - Flavor Spell 2"] = {
289695,
},
["Electroshock Strikes"] = {
289696,
},
["[DNT] - Flavor Spell 3"] = {
289697,
},
["[DNT] - Flavor Spell 4"] = {
289698,
},
["Electroshock Amplification"] = {
289699,
},
["[DNT] - Flavor Spell 6"] = {
289701,
305197,
305198,
},
["[DNT] - Flavor Spell 7"] = {
289702,
},
["[DNT] - Flavor Spell 8"] = {
289703,
},
["[DNT] - Flavor Spell 9"] = {
289704,
303146,
303147,
303148,
303149,
303150,
},
["Electroshock Strike"] = {
289705,
},
["Interact  (Summon Sky Screamer WAT)"] = {
289706,
},
["[DNT] - Flavor Spell 11"] = {
289708,
},
["[DNT] - Flavor Spell 12"] = {
289709,
},
["[DNT] - Flavor Spell 13"] = {
289710,
},
["[DNT] - Flavor Spell 14"] = {
289711,
},
["[DNT] - Flavor Spell 15"] = {
289712,
},
["[DNT] - Flavor Spell 16"] = {
289713,
},
["[DNT] - Flavor Spell 17"] = {
289714,
},
["[DNT] - Flavor Spell 18"] = {
289715,
},
["[DNT] - Flavor Spell 19"] = {
289716,
},
["[DNT] - Flavor Spell 20"] = {
289717,
289904,
},
["[DNT] Tree Grow/Die"] = {
289719,
},
["[DNT] Deplete All Energy"] = {
289723,
},
["Goblin Parachute"] = {
289724,
},
["Jump Charge Point 1"] = {
289726,
289729,
},
["Call of Krag'wa"] = {
289730,
289733,
},
["Cosmetic Effects - Clever Kumali"] = {
289731,
289734,
},
["Jump Charge Point 3"] = {
289732,
},
["Clever Kumali Spawn (DNT)"] = {
289735,
},
["Broadside's Inspiration"] = {
289736,
289770,
289775,
},
["Defense Field Generator"] = {
289737,
},
["Crawler Mine: Leaving Area Warning"] = {
289740,
289769,
289787,
},
["Defense Field"] = {
289742,
},
["[DNT] Ulfar 01"] = {
289746,
},
["Lightlocked"] = {
289747,
},
["[DNT] Ulfar 02"] = {
289765,
},
["[DNT] Ulfar 03"] = {
289766,
},
["[DNT] Ulfar 04"] = {
289767,
},
["Charged Claw"] = {
289768,
289771,
466296,
466298,
},
["Peon Alive"] = {
289773,
},
["Searing Moonlight"] = {
289774,
},
["Golden Radiance"] = {
289776,
},
["Nitro Boosters"] = {
289777,
},
["Defensive Force Field"] = {
289778,
},
["Tree Regrowth Phase Two"] = {
289781,
},
["Tree Regrowth Phase Three"] = {
289782,
},
["Blight the Forest Phase One"] = {
289786,
},
["Blight the Forest Phase Two"] = {
289788,
},
["Zuldazar Reuse Spell 01"] = {
289789,
},
["Blight the Forest Phase Three"] = {
289790,
},
["Zuldazar Reuse Spell 02"] = {
289791,
},
["Zuldazar Reuse Spell 03"] = {
289792,
},
["Zuldazar Reuse Spell 04"] = {
289793,
},
["Zuldazar Reuse Spell 05"] = {
289794,
},
["Zuldazar Reuse Spell 06"] = {
289795,
},
["Zuldazar Reuse Spell 07"] = {
289796,
},
["Zuldazar Reuse Spell 08"] = {
289798,
},
["Zuldazar Reuse Spell 09"] = {
289799,
},
["Zuldazar Reuse Spell 10"] = {
289800,
},
["Zuldazar Reuse Spell 11"] = {
289801,
},
["Zuldazar Reuse Spell 12"] = {
289802,
},
["Zuldazar Reuse Spell 13"] = {
289803,
},
["Zuldazar Reuse Spell 14"] = {
289804,
},
["Zuldazar Reuse Spell 15"] = {
289805,
},
["Zuldazar Reuse Spell 16"] = {
289806,
},
["Zuldazar Reuse Spell 17"] = {
289807,
},
["Zuldazar Reuse Spell 18"] = {
289808,
},
["Zuldazar Reuse Spell 19"] = {
289810,
},
["Craft Mechanical Spider"] = {
289815,
},
["Craft Mechanical Gorilla"] = {
289816,
},
["Shield Protocol"] = {
289817,
},
["Grong Running"] = {
289819,
},
["Waning Strike"] = {
289822,
},
["Nightwrath"] = {
289823,
},
["Barrier Death"] = {
289834,
},
["Pull Spear"] = {
289836,
},
["Malace Shade"] = {
289842,
},
["Rapid Fire!"] = {
289845,
},
["Spirit Walking"] = {
289849,
},
["Crawler Mine Mission Area"] = {
289851,
},
["Fire Trap Blaze"] = {
289854,
289856,
289857,
},
["Locked and Loaded"] = {
289859,
461805,
},
["Achievement: One Shot, One Kill"] = {
289863,
289873,
},
["Blingstorm"] = {
289864,
289867,
},
["Master Spearman"] = {
289869,
},
["Gold Chain Lightning"] = {
289870,
},
["Refined Technique"] = {
289872,
},
["Blight Bomber"] = {
289887,
},
["Glaive Tosser"] = {
289888,
},
["All Encompassing Death"] = {
289890,
289892,
},
["[DNT] Thornspeaker Channel"] = {
289899,
},
["Wind Up Periodic (Do Not Translate)"] = {
289900,
},
["[DNT] Credit - Buzzbox Destroyed"] = {
289901,
},
["Portal Arrival"] = {
289907,
453728,
},
["8.2 Nazjatar - PVP"] = {
289908,
},
["Portal Departure"] = {
289909,
453730,
},
["[DNT] Death Countdown"] = {
289919,
},
["Leave Warfront [DNT]"] = {
289921,
},
["Gigavolt Charge Tank Cover (DNT)"] = {
289930,
},
["Gigavolt Charge Tank Secondary Cover (DNT)"] = {
289934,
},
["Gigavolt Charge Raid Cover (DNT)"] = {
289935,
},
["Cancel Battling Sira Moonwarden [DNT]"] = {
289939,
},
["Crystalline Dust"] = {
289940,
472146,
1292553,
1298109,
},
["Player Test"] = {
289942,
308935,
},
["Ballista Barrel Safety Check"] = {
289949,
289950,
},
["[DNT] Kill Credit: Anduin's Wrath"] = {
289955,
},
["[DNT] Kill Credit: Dawnsailor"] = {
289956,
},
["[DNT] Kill Credit: Tiffin's Melody"] = {
289957,
},
["[DNT] Kill Credit: The Lionheart"] = {
289958,
},
["[DNT] Abandon"] = {
289962,
397481,
416282,
417206,
420651,
435444,
473058,
1265095,
},
["Tide Elemental Beam"] = {
289966,
},
["Teleport To Terrace"] = {
289977,
},
["[DNT] Teleport to Stormwind Harbor"] = {
289979,
289990,
},
["Charged Whirl"] = {
289980,
289981,
289983,
289988,
289989,
},
["Draught of Ten Lands"] = {
289982,
},
["Disenchanting"] = {
289991,
291239,
370357,
1242447,
1242448,
1242449,
1242540,
1242541,
1254594,
1254598,
1254599,
1258267,
1258268,
},
["Teleport Spirit Realm"] = {
289992,
},
["Sanity - Lose Every Second"] = {
289995,
},
["Volatile Bulb"] = {
289997,
289999,
290004,
290012,
290013,
},
["Rules of Combat"] = {
290008,
290009,
290010,
},
["Volatile Bulb Combustion"] = {
290016,
290017,
},
["Unsettled"] = {
290019,
},
["Resolved"] = {
290020,
},
["Queen's Decree: Blowback"] = {
290026,
290027,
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
["Fizzcrank Flight Cancel"] = {
290034,
},
["Gnomeregan's Finest"] = {
290039,
},
["Arcane Omni"] = {
290040,
},
["Spear Swipe"] = {
290045,
393426,
},
["Zandalar Forever!"] = {
290047,
},
["Summon Prismatic Image"] = {
290050,
},
["[DNT] Summon Glaive Thrower"] = {
290054,
},
["[DNT] Despawn Glaive Thrower"] = {
290055,
},
["[DNT] Ballista Bolt"] = {
290059,
},
["End All Scenes"] = {
290065,
},
["Full Stomach"] = {
290068,
302936,
},
["Fear Transform"] = {
290072,
290074,
},
["Cosmetic Spell [Do Not Translate]"] = {
290073,
290191,
290562,
290563,
290653,
290844,
290849,
290850,
290851,
290856,
},
["Iceberg Crash"] = {
290075,
},
["Close Door"] = {
290076,
},
["Move to Zul'jan (DNT)"] = {
290086,
},
["Splitting Frost"] = {
290087,
290166,
},
["Light Lockdown"] = {
290093,
290096,
290100,
290101,
290102,
290103,
290107,
},
["Recite Spell"] = {
290094,
},
["Flying Books"] = {
290095,
1259827,
1259833,
1303812,
},
["Defense Laser"] = {
290104,
},
["Purified Core"] = {
290113,
},
["Ink Siphon"] = {
290118,
},
["Extract Jewel"] = {
290119,
},
["Focus Light"] = {
290120,
292371,
292373,
292387,
292389,
292391,
292392,
292393,
292394,
292395,
292396,
292414,
292415,
},
["Ub3r-Construction"] = {
290121,
},
["Summon Mount (DNT)"] = {
290122,
},
["Beat Dat Drum"] = {
290123,
},
["Recipe: Khaz'gorian Smithing Hammer"] = {
290124,
},
["Cancel Explosives Pack"] = {
290127,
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
["Boss Emote Passed Points 0 @ Zone [DNT]"] = {
290137,
},
["Horde's Might Firework"] = {
290151,
},
["Lion's Pride Firework"] = {
290152,
300368,
307956,
},
["Abandon Quest (No Teleport)"] = {
290153,
},
["Ethereal Transmorpher"] = {
290154,
290215,
297571,
},
["Cancel Vehicle Auras + No Teleport"] = {
290155,
},
["Shooting Area"] = {
290162,
},
["Boat Kill Credit"] = {
290168,
290171,
},
["[DNT] Summon Hippogryph"] = {
290170,
},
["Mindwarper Control Visual"] = {
290184,
},
["Meatball Walk"] = {
290185,
},
["Cosmetic - UseStanding Breakable"] = {
290188,
},
["Play RTC: [TDF] Tyrande's Ascension Credit"] = {
290194,
},
["Play RTC: [TDF] Tyrande's Ascension"] = {
290195,
},
["[DNT] Ready Rifle"] = {
290196,
},
["[DNT] Work w/ Wrench"] = {
290197,
},
["Periodic Cheers"] = {
290198,
290199,
},
["Cancel Engulfing Roots"] = {
290200,
},
["Capturing Soul"] = {
290207,
290208,
290214,
290219,
},
["Full Bloom"] = {
290213,
421419,
426775,
426855,
429673,
},
["Blessing of the Spires"] = {
290216,
},
["Greater Blessing of the Spires"] = {
290217,
},
["Mighty Blessing of the Spires"] = {
290220,
},
["Azerite Flare Quest Complete"] = {
290222,
},
["Detoxified Blight Grenade"] = {
290225,
},
["Spin it!"] = {
290226,
290251,
290262,
290265,
},
["Warfront: The Battle for Darkshore"] = {
290228,
290253,
},
["Coin Stamp"] = {
290234,
290235,
},
["High Tinker's Expertise"] = {
290240,
},
["Gilded Path"] = {
290243,
290244,
},
["Light of the Sea"] = {
290249,
},
["Ancestral Gift"] = {
290254,
290641,
},
["Mech-Jockey"] = {
290255,
290256,
},
["Damaged Getaway Pack"] = {
290259,
},
["Unexploded Ordnance"] = {
290260,
},
["Hold Helm"] = {
290261,
359486,
},
["Gift of the Loa"] = {
290263,
290264,
},
["Demon Blades and other AI Passives"] = {
290271,
},
["Highborne Memento"] = {
290279,
290280,
290283,
},
["Fury of the Night Warrior"] = {
290285,
319712,
338295,
},
["Cheering Orcs Retreat (DNT)"] = {
290298,
},
["Horde Cheerers (DNT)"] = {
290299,
},
["[DNT] Vignette Area Triggers"] = {
290301,
290302,
290303,
290304,
290305,
290307,
290310,
290311,
290312,
290313,
290314,
290315,
290316,
290317,
290318,
290319,
290320,
290321,
290860,
290861,
},
["Dispersion Cosmetic"] = {
290325,
},
["Wonderwing 2.0"] = {
290328,
},
["Pry Gem"] = {
290333,
},
["Crown of Opulence"] = {
290334,
},
["Taste of Victory"] = {
290337,
290340,
292137,
},
["Wear Winter Veil Hat, Red, Citizens Brigade [DNT]"] = {
290344,
},
["Trial Camera Scene"] = {
290348,
294056,
},
["Mekkatorque Army (DNT)"] = {
290350,
},
["Umbra Shatter"] = {
290360,
},
["Veiled Shatter"] = {
290361,
},
["Keepsakes of the Resolute Commandant"] = {
290362,
},
["Spark Bot Ride Blocker"] = {
290363,
},
["Sunset Amber"] = {
290364,
290397,
},
["Sapphire of Brilliance"] = {
290365,
},
["Commandant's Frigid Winds"] = {
290366,
},
["Emerald of Vigor"] = {
290367,
},
["Love Heart [DNT]"] = {
290368,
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
["Anti-Magic Swill"] = {
290374,
},
["[DNT]  Test Aura"] = {
290375,
},
["Blooms' Blessing"] = {
290376,
},
["Reckless Rage"] = {
290377,
365187,
369806,
369807,
370094,
},
["Rock of Life"] = {
290378,
},
["Slowdown Effect"] = {
290409,
},
["Teleport to Transport"] = {
290419,
},
["AzerMEK Prototype Powerful Spell Ready to Use [DNT]"] = {
290436,
},
["Zekhan Guardian Aura"] = {
290440,
},
["Remove Powerful Spell Ready to Use [DNT]"] = {
290442,
},
["Dryad Powerful Spell Ready to Use [DNT]"] = {
290444,
},
["Teleport Fargaze Mesa"] = {
290452,
},
["Praise the Sunflower Tracker"] = {
290453,
},
["Keeper of the Grove Powerful Spell Ready to Use [DNT]"] = {
290454,
},
["Slurp Marker Buff [DNT]"] = {
290456,
290457,
290458,
},
["Abomination Powerful Spell Ready to Use [DNT]"] = {
290459,
},
["Battlebot Champion"] = {
290460,
},
["Power Punch"] = {
290462,
},
["Energized Stroll"] = {
290463,
401477,
},
["Battlebot Scrambler"] = {
290465,
},
["Heritage of the Shu'halo"] = {
290470,
291621,
},
["Boralus Blood Sausage"] = {
290471,
290472,
290473,
},
["Block Modifier"] = {
290475,
},
["Azerite Flare Quest Abandon"] = {
290481,
},
["Azerite Flare Quest Inactive"] = {
290482,
},
["Bewitching Tea Set"] = {
290483,
290790,
291140,
291141,
},
["Hand of the Protector"] = {
290492,
315924,
},
["Ancient Shrine Summon Trigger"] = {
290499,
},
["Ancient Shrine Summons"] = {
290503,
},
["Spectral"] = {
290506,
344739,
346603,
},
["Teleport Bomber Flight"] = {
290509,
},
["Barrier Destruction"] = {
290510,
},
["Targeting Aura"] = {
290511,
},
["Recently Challenged"] = {
290512,
},
["Ancient Mote of Power"] = {
290513,
290516,
290517,
290518,
},
["Flag Quest - Battletorn Blue"] = {
290520,
},
["Lightning Zap 5000"] = {
290524,
290525,
290529,
290560,
290592,
290628,
296296,
},
["Diminished"] = {
290556,
351605,
},
["[DNT] Summoning"] = {
290559,
},
["Death Knight AI Passives"] = {
290561,
},
["[DNT] Soggoth Aggro Whisper"] = {
290569,
},
["Missing Parts"] = {
290576,
},
["Bwonsamdi's Knife"] = {
290578,
},
["Carrying a Box"] = {
290580,
},
["Fixate Closest"] = {
290585,
290589,
1217657,
},
["Volatile Blaster"] = {
290587,
290642,
290643,
290651,
293083,
300892,
},
["Weapon 4"] = {
290588,
290611,
290612,
290638,
},
["Kneel + Use"] = {
290590,
},
["Bot Re-Energizer"] = {
290594,
290600,
291809,
298667,
},
["[DNT] Quest Highlight"] = {
290607,
292026,
},
["Crusader's Direhorn"] = {
290608,
},
["Teleport [DNT]"] = {
290613,
290614,
290615,
290616,
304999,
305419,
325122,
332558,
332600,
332601,
333648,
336970,
337935,
342355,
343568,
343571,
372850,
372854,
389613,
397458,
397556,
397557,
397558,
397562,
397563,
397564,
400994,
400996,
401459,
404371,
407303,
414939,
423055,
428072,
428074,
435586,
439845,
440318,
440321,
447211,
448076,
451540,
456609,
461614,
472702,
474304,
1217890,
1217892,
1217893,
1217894,
1217898,
1217899,
1217900,
1217901,
1226778,
1230322,
1231183,
1231185,
1231186,
1243859,
1256910,
1257854,
1269488,
1280218,
},
["Master Shell Game"] = {
290618,
},
["[DNT] Highlight Me"] = {
290619,
292025,
453948,
},
["Floating Hearts"] = {
290620,
333622,
382291,
},
["Stone Prison"] = {
290623,
353983,
1304171,
},
["Necrotic Paralysis"] = {
290624,
308511,
},
["Creeping Decay"] = {
290625,
332125,
},
["Debilitating Howl"] = {
290626,
},
["Azerite Firework Launcher"] = {
290627,
291134,
},
["Earth"] = {
290630,
396246,
396247,
396248,
405656,
405657,
},
["Choose Weapon (DNT)"] = {
290632,
},
["Receive Sword"] = {
290633,
292237,
},
["Rallying War Banner"] = {
290636,
291080,
291082,
291083,
291087,
291098,
291101,
291138,
291139,
},
["Shadow FX"] = {
290639,
},
["Trigger Player Mirroring"] = {
290647,
},
["Dark Knowledge"] = {
290648,
},
["Spawn Jaina Iceberg Client Trigger"] = {
290649,
},
["Mirror Player Appearance"] = {
290652,
},
["Validated Completion Conversation"] = {
290659,
},
["Loose Parts"] = {
290661,
},
["Portal to Zuldazar"] = {
290662,
290669,
429298,
464560,
1230162,
1230163,
},
["Spark Impact"] = {
290668,
},
["Orgrimmar: Horde Portal to Zuldazar"] = {
290670,
},
["Cosmetic - Painting Strider"] = {
290672,
},
["Transition Visual 1"] = {
290681,
},
["Ship Knockdown"] = {
290682,
},
["Enabling Distress Mechanism"] = {
290683,
},
["Cooking Impossible Victory"] = {
290687,
},
["Golden Glow"] = {
290688,
455486,
},
["Sheep Mod Scale (DNT)"] = {
290689,
},
["Control Stalker Trigger"] = {
290690,
290691,
},
["Channel Gold Visual"] = {
290696,
},
["Golden Seafly"] = {
290697,
290703,
290707,
},
["Teleport to Uldir"] = {
290698,
290842,
},
["Meerah's Musicbox"] = {
290701,
},
["Unmasking the False Boss Accept"] = {
290702,
},
["Despawn Mechs"] = {
290706,
},
["Summon Mech"] = {
290709,
},
["Goblin \"Mind Enhancer\""] = {
290711,
},
["Maintain Mech Aura 2"] = {
290712,
},
["Maintain Mech Aura 3"] = {
290714,
},
["Ghost Visual Spawn Spell"] = {
290717,
355045,
1257709,
1257772,
1262575,
},
["Aerial Unit R-21/X"] = {
290718,
},
["Azerite Engagement Ring"] = {
290719,
},
["Thundering Howl"] = {
290720,
},
["Germinating Seafly"] = {
290727,
290748,
290750,
},
["Radiant Seafly"] = {
290728,
290746,
290751,
},
["Receive Staff"] = {
290729,
292698,
},
["No Abilities (DNT)"] = {
290734,
},
["[DNT] Summon Baine"] = {
290735,
291507,
327521,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Special Visual, no movement)"] = {
290736,
},
["Mind-Shackled"] = {
290743,
298069,
298267,
300054,
},
["Azerite Glow"] = {
290745,
},
["Herb Glow"] = {
290747,
},
["Bloated Seafly"] = {
290752,
290753,
294199,
294200,
},
["Set Up Fight (DNT)"] = {
290756,
},
["Orc Attack"] = {
290757,
},
["Summon Orc (DNT)"] = {
290758,
290759,
},
["Cosmetic - Player Wear Radar Dish Helm"] = {
290760,
},
["Kill Credit - Goblin Mind Enhancer"] = {
290761,
},
["Summon Mech 2"] = {
290765,
},
["Summon Mech 3"] = {
290766,
},
["Despawn Mechs 2"] = {
290767,
},
["[DNT] Vignette Intro"] = {
290769,
},
["Combat Mode"] = {
290772,
},
["Travel Mode"] = {
290775,
},
["Sword Abilities (DNT)"] = {
290780,
},
["Cosmetic - Holo Image"] = {
290781,
},
["Reset Orc Fight"] = {
290782,
},
["Quest Credit: Meet Magni in Nazmir"] = {
290795,
},
["AI Cast Quest Credit: Meet Magni in Nazmir"] = {
290796,
},
["Mock"] = {
290797,
1304558,
},
["Tutorial - Camera (DNT)"] = {
290798,
290800,
},
["Tutorial - Player Controls (DNT)"] = {
290799,
},
["King Rastakhan P2 -> P3 Conversation [DO NOT TRANSLATE]"] = {
290801,
},
["Tutorial - Objects  (DNT)"] = {
290803,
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
["Harbor Ship"] = {
290810,
},
["Hidden Timer Cast [DO NOT TRANSLATE]"] = {
290811,
},
["Harbor Ship Arrive"] = {
290812,
},
["Cacaphonic Delirium"] = {
290815,
},
["Trigger Event"] = {
290816,
468875,
},
["Enter Vault"] = {
290821,
},
["Construction - Gears Visual - Drill Rig"] = {
290823,
},
["Construction Window: Flame Turret 1"] = {
290824,
},
["Teleport to Anglepoint Finale Loc"] = {
290826,
},
["World State"] = {
290830,
300757,
300935,
},
["On Accept Conversation"] = {
290837,
},
["AI Cast: Teleport to Uldir"] = {
290840,
},
["Contribute Currency (100) - Flame Turret 1"] = {
290846,
},
["King Rastakhan P3 -> P4 Conversation [DO NOT TRANSLATE]"] = {
290852,
},
["Create Heated Ore"] = {
290855,
},
["Update Phases / Zone Auras - Demon Creator - Long Range"] = {
290859,
398698,
},
["Schematic: The Ub3r-Spanner"] = {
290863,
},
["Dust Puff Aura (DNT)"] = {
290868,
},
["Crafting Anvil"] = {
290870,
},
["Shaping Metal"] = {
290874,
291238,
291248,
291251,
},
["Apply 1 Parts < 10"] = {
290877,
},
["Icebound Escape"] = {
290878,
},
["Spark Bot Complete (DNT)"] = {
290882,
},
["Limited Power"] = {
290888,
},
["Trial Sit"] = {
290891,
},
["Apply 10 Parts (Spawn)"] = {
290893,
},
["Apply 10 Parts (Restock)"] = {
290894,
},
["Carving"] = {
290896,
296625,
296646,
296647,
296663,
431762,
453120,
458980,
1231428,
1266789,
},
["Rope Dino"] = {
290897,
},
["Ocean Power"] = {
290898,
291107,
291108,
297063,
297064,
297065,
297066,
},
["Glow OLD DELETE"] = {
290899,
},
["Attention!"] = {
290901,
290904,
},
["DEBUG - Look Right"] = {
290903,
},
["Summon Jenkins (DNT)"] = {
290912,
290913,
},
["Reset Jenkins Fight"] = {
290914,
},
["Spirit Selection"] = {
290973,
},
["Summon Wall Collision"] = {
291059,
291219,
},
["Death's Corrosion"] = {
291060,
291061,
},
["Summon Microbot OLD DELETE"] = {
291063,
},
["Mechanical Override"] = {
291065,
291180,
},
["Spirit Event Sender Aura"] = {
291069,
},
["Spirit Event - Kodo"] = {
291070,
293984,
},
["Spirit Event - Swoop"] = {
291071,
293983,
},
["Spirit Event - Plainstrider"] = {
291072,
293977,
},
["Spirit Event - Gazelle"] = {
291073,
293976,
},
["[DNT] Dial Visual"] = {
291079,
},
["[DNT] Button Visual"] = {
291081,
},
["Sanguinated Alchemist Stone"] = {
291084,
},
["Imbued Alchemist Stone"] = {
291085,
},
["Emblazoned Alchemist Stone"] = {
291086,
},
["[DNT] Solving"] = {
291088,
},
["Imbued Synthetic Specs"] = {
291089,
},
["Emblazoned Synthetic Specs"] = {
291090,
},
["Imbued Gearspun Goggles"] = {
291091,
},
["Emblazoned Gearspun Goggles"] = {
291092,
},
["Imbued Bionic Bifocals"] = {
291093,
},
["Emblazoned Bionic Bifocals"] = {
291094,
},
["Imbued Orthogonal Optics"] = {
291095,
},
["Emblazoned Orthogonal Optics"] = {
291096,
},
["[DNT] Cancel Vehicle"] = {
291097,
422607,
1225020,
},
["Restrain Devilsaur"] = {
291124,
},
["Play Cinematic"] = {
291125,
},
["\"Necessity is the MOTHER\" On Abandon"] = {
291131,
},
["_JKL - Pogo test - 1. Cover"] = {
291136,
},
["_JKL - Pogo test - 2. Launch"] = {
291137,
},
["Summon Pestbot OLD DELETE"] = {
291149,
},
["Play Music"] = {
291152,
291157,
291158,
291159,
291160,
291161,
},
["Stat Updater v2"] = {
291155,
},
["_JKL - Pogo test - 3. Counter"] = {
291171,
},
["Spawn Loot Rush Pile"] = {
291172,
291173,
291174,
291467,
291471,
},
["Energized Repeating Wrenchbot"] = {
291178,
},
["Wrench Equipped"] = {
291179,
303142,
473144,
},
["Ready to Drill"] = {
291181,
},
["Summon Ambidextrous Drillbot OLD DELETE"] = {
291182,
},
["Turn In Circle - UNUSED"] = {
291186,
},
["Scrapper Zap Visual"] = {
291187,
},
["Scrapper Zap"] = {
291188,
291190,
292481,
},
["Summon Rusty Bolt Turner"] = {
291189,
},
["Spare Parts (Visual)"] = {
291191,
},
["Examine Bot"] = {
291192,
},
["Turning Action"] = {
291194,
},
["Create 3 Spare Parts"] = {
291195,
},
["Charged with Electricity"] = {
291196,
},
["Construction Window: Charging Station 1"] = {
291197,
},
["8.1.5 Magni - Open Sesame"] = {
291199,
},
["Cosmetic - Raven with Scroll"] = {
291201,
},
["Mr. Crabs"] = {
291203,
},
["Killed Mechano Wolf"] = {
291204,
291205,
},
["8.1.5 Magni - Activate Consoles"] = {
291206,
},
["Waygate Console Activations"] = {
291209,
},
["Coffee Zapper"] = {
291210,
},
["\"One-Way Ticket to the Heart\" On Abandon"] = {
291211,
},
["Contribute Spare Parts (250) - Charging Station 1"] = {
291213,
},
["Beakbert"] = {
291214,
},
["Froglet"] = {
291215,
},
["Contribute Energy Cell (1) - Charging Station 1"] = {
291216,
},
["Kill Credit: Power/West Console Activated"] = {
291218,
},
["Kill Credit: Targeting/East Console Activated"] = {
291220,
},
["Azerite Blended Tea"] = {
291221,
},
["Scaley"] = {
291223,
},
["Rainbow"] = {
291224,
1280007,
1280077,
1280149,
},
["temp"] = {
291225,
},
["Safe House"] = {
291226,
},
["Wild Arcane Bombardment"] = {
291228,
291229,
},
["Cancel Spirit Realm"] = {
291232,
},
["Charging Energy Cell"] = {
291234,
294527,
},
["\"One-Way Ticket to the Heart\" Wrap Up"] = {
291235,
292384,
292386,
},
["\"One-Way Ticket to the Heart\" Wrap Up, Old Chamber"] = {
291236,
},
["Titanic Forging - Channel Cosmetic"] = {
291240,
},
["Titanic Forging - Bunny Channeler - Periodic Missile Trigger"] = {
291241,
291243,
},
["Trigger Event: Quest \"Tooling Around Vol'dun\""] = {
291242,
},
["Grizzek's Disquise"] = {
291244,
},
["Summon Trogg"] = {
291245,
291473,
},
["Force Cast: Self and Summons 1"] = {
291246,
},
["Scrapped"] = {
291254,
},
["Summon Trogg Boss"] = {
291255,
},
["Trogg Caster Passive Visual"] = {
291264,
},
["Heated Metal - Dissolve"] = {
291265,
},
["Spawn Heated Metal"] = {
291266,
},
["Following Leader"] = {
291269,
},
["Khaz'gorian Anvil - Dissolve In"] = {
291270,
},
["Skeleton Slime Effects"] = {
291271,
},
["Activate Console"] = {
291272,
1231394,
},
["Summon Expedition Gyrocopter"] = {
291274,
},
["Infested Veggies"] = {
291275,
},
["Infested Mogu Pumpkin"] = {
291277,
},
["Hunter Akana"] = {
291281,
294052,
},
["Anvil Created"] = {
291282,
},
["Test Summon Tank"] = {
291283,
},
["Test Summon DPS"] = {
291284,
291285,
291287,
},
["Test Summon Healer"] = {
291286,
},
["Oily Visual"] = {
291290,
429330,
},
["Summon Hot Metal"] = {
291292,
},
["Reinforced"] = {
291293,
303952,
409463,
410951,
1278773,
1291104,
1309499,
},
["Code Breaker"] = {
291294,
},
["Mind Protected"] = {
291295,
},
["Clone Ormhun and Anvil - Therazane's Choice"] = {
291297,
},
["_JKL - Periodic Test - 1"] = {
291298,
},
["_JKL - Periodic Test - 2A"] = {
291299,
},
["_JKL - Periodic Test - 2B"] = {
291300,
},
["Fiery Brinestone"] = {
291301,
},
["Therazane Capture Cosmetic"] = {
291302,
},
["Anvil and Ormhun Captured - Quest Complete"] = {
291303,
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
["Grant Anvil"] = {
291312,
},
["Free Ormhun"] = {
291313,
},
["Free Ormhun - Give Anvil"] = {
291314,
},
["Robot Parts"] = {
291315,
291333,
291379,
291393,
291997,
},
["Madness: Uncontrolled Muttering"] = {
291317,
},
["Exit Vision"] = {
291330,
291611,
295020,
295021,
295250,
299193,
470890,
1235231,
1277447,
},
["Madness: Distrustful"] = {
291337,
},
["Cosmetic - Falconer Aura"] = {
291340,
},
["Madness: Blooddrinker"] = {
291341,
},
["Cosmetic - Altar Aura"] = {
291346,
},
["Staff Abilities (DNT)"] = {
291347,
},
["Crystal Placed"] = {
291350,
},
["Healer Abilities (DNT)"] = {
291352,
},
["Rogue Abilities (DNT)"] = {
291357,
},
["Stealth Rogue Abilities (DNT)"] = {
291358,
},
["Remove Stealth"] = {
291359,
},
["Brinestone Mining"] = {
291360,
},
["Poly-Transmogrified"] = {
291362,
},
["Spiritwalker's Hallowed Vessel"] = {
291371,
},
["Clarifying Light"] = {
291374,
},
["Construction Window: Drill Rig 1"] = {
291375,
},
["Contribute Spare Parts (25) - Drill Rig 1"] = {
291377,
},
["Warlords Timewalking Marker"] = {
291378,
295950,
1214658,
},
["Dark Retch"] = {
291382,
},
["[DNT] Boss Emote"] = {
291383,
},
["Contribute Energy Cell (1) - Drill Rig 1"] = {
291385,
},
["Hunter Abilities (DNT)"] = {
291388,
},
["Summon Darius"] = {
291389,
291390,
292331,
},
["Dark Outpour"] = {
291394,
291400,
},
["Pulling Alpha Wire"] = {
291395,
294916,
},
["Energized Wire Beam"] = {
291397,
291404,
291456,
291459,
292921,
292922,
294960,
294962,
304484,
304486,
304490,
304491,
311328,
},
["Energized Wire Pulll Complete"] = {
291398,
},
["Eldritch Blast"] = {
291406,
},
["[DNT] Cosmetic - Falconer Take Off"] = {
291407,
},
["Eldritch Blast Aura"] = {
291408,
},
["Dark/Eldritch Picker"] = {
291409,
},
["Mecha Tree Gull"] = {
291410,
},
["Mecha Bee Gull"] = {
291414,
},
["Mecha Wee Gull"] = {
291415,
291418,
},
["Dark Exhaust"] = {
291416,
},
["Rime of the Ancient Mariner"] = {
291417,
},
["By the Book - Abandon Spell"] = {
291419,
},
["Umbral Torrent"] = {
291420,
291422,
291423,
291428,
291438,
409612,
409613,
409614,
409615,
409616,
1294023,
},
["Summon Corgi"] = {
291424,
},
["Summon Feast"] = {
291425,
},
["Summon Chicken"] = {
291426,
},
["Summon Hornet"] = {
291427,
},
["Summon Turtle"] = {
291429,
},
["Summon Jellyfish"] = {
291431,
},
["Summon Toad"] = {
291432,
},
["Attach Alpha Wire"] = {
291433,
},
["Umbral Remnants"] = {
291434,
},
["Sanity Pool"] = {
291435,
293072,
},
["Select Clue"] = {
291439,
},
["Jack of All Trades"] = {
291442,
333910,
},
["Allied Race: Zandalari Troll"] = {
291443,
},
["Safety"] = {
291444,
291445,
348227,
},
["Energized Wire Cancel"] = {
291446,
},
["Energized Wire Sparks"] = {
291448,
},
["Exploratory Dig"] = {
291454,
297332,
300938,
},
["Energized Wire Missiles"] = {
291455,
291457,
292923,
294982,
304485,
304487,
304492,
304493,
311329,
},
["Pulling Beta Wire"] = {
291458,
},
["Attach Beta Wire"] = {
291461,
},
["Create Vicious Saddle"] = {
291466,
},
["Potion of Concealment (DNT)"] = {
291472,
},
["Arcane Burn"] = {
291474,
291475,
291476,
291477,
291479,
291480,
1222202,
},
["Master Stroke"] = {
291481,
},
["Gas Trap"] = {
291482,
},
["[DNT] Summon Zelling's Boat"] = {
291487,
},
["[DNT] Cancel Exclusion Aura"] = {
291488,
},
["[DNT] Exclusion Aura"] = {
291489,
432096,
},
["Rusty Mechanocrawler"] = {
291492,
},
["Ping - Kill Constructed Object (With Visuals)"] = {
291494,
},
["_JKL - Rez Trigger Test"] = {
291495,
},
["Start RTC - Gnome Vault"] = {
291496,
296696,
},
["Death Event Manager"] = {
291497,
1246119,
},
["Resurrect Sanity Energize"] = {
291498,
291499,
},
["[DNT] Ping Baine"] = {
291503,
291840,
291850,
291862,
291889,
292119,
},
["Extra Action: Discharge"] = {
291505,
},
["Ancestor's Guidance"] = {
291508,
305138,
305140,
},
["Cosmetic - Bonfire Aura"] = {
291509,
},
["Blood Pearl"] = {
291510,
},
["Kill Credit - RTC Finished"] = {
291511,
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
307894,
307895,
308175,
324059,
324070,
324357,
1214702,
},
["Wayward Spirit"] = {
291515,
},
["Comet"] = {
291517,
},
["Defending MOTHER"] = {
291518,
},
["Cancel Defending MOTHER"] = {
291519,
},
["[DNT] Phase Prereq"] = {
291523,
},
["Scrap Trap"] = {
291524,
291552,
291554,
378041,
396650,
},
["Cosmetic - Wave Spawn"] = {
291529,
291539,
291612,
},
["Baoh-Xi"] = {
291533,
},
["Remove Aura-Learn Special Recipes - The Beat Goes On (DNT)"] = {
291536,
},
["Azure Windseeker"] = {
291537,
},
["Unshackled Waveray"] = {
291538,
},
["Client Scene - Intro - Fade In/Out"] = {
291541,
},
["Spirit Sky Visual"] = {
291542,
},
["Leave the Book"] = {
291543,
},
["Zone Aura - Leave the Book"] = {
291546,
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
["Add Key (DNT)"] = {
291550,
},
["Spawn of Garalon"] = {
291553,
},
["Stormbreak"] = {
291558,
},
["Scrap Trap Explosion"] = {
291559,
396658,
},
["Ravenous Prideling"] = {
291560,
},
["Cosmetic - Throw Flowers"] = {
291562,
},
["Summon Enslaved Earth"] = {
291563,
},
["Roadtrogg's Outfit"] = {
291564,
},
["Leap into Scrapper"] = {
291569,
},
["Locked Up Safe"] = {
291572,
},
["Stormshattered"] = {
291576,
},
["Gold Explosion"] = {
291578,
},
["Makrura Chains"] = {
291581,
},
["Unchained!"] = {
291584,
},
["Gold Pile"] = {
291586,
434613,
434732,
434771,
434772,
434857,
434871,
437365,
437366,
447105,
451886,
452963,
452965,
452966,
452967,
452968,
452969,
452970,
452971,
457256,
457258,
457259,
1216297,
1227528,
1247249,
1282108,
},
["Inert Voodoo Mask Aura"] = {
291587,
},
["Hologramification Servos"] = {
291589,
},
["Hati Reborn"] = {
291590,
292689,
},
["Bot Scrapped"] = {
291591,
},
["Thunderous Bond"] = {
291592,
292690,
},
["Enchant Voodoo Mask"] = {
291593,
},
["Ping Spirit"] = {
291594,
},
["Delete Memento"] = {
291595,
},
["500S-Cybergenic Powercore"] = {
291598,
},
["Client Scene - Dissolve Spell"] = {
291599,
},
["Emergency Powerpack"] = {
291600,
},
["Cosmetic Look Spell"] = {
291605,
},
["Leave Spirit Realm"] = {
291607,
},
["Teleport Thunder Bluff"] = {
291609,
},
["Cleanse Mementos"] = {
291610,
471034,
},
["Take Off!"] = {
291613,
},
["Client Scene - Blood Bolt 01"] = {
291614,
},
["[DNT] Credit - Report to Nathanos"] = {
291616,
},
["Bizmo's Boom Room"] = {
291617,
},
["[DNT] Credit - Don't Report to Nathanos"] = {
291618,
},
["Re-enchanting"] = {
291620,
},
["Child of the Sea"] = {
291622,
},
["Eel Swarm"] = {
291623,
291811,
291830,
291831,
},
["Modified for Speed"] = {
291625,
},
["Prototype Dummy Spell"] = {
291627,
},
["Brush It Off"] = {
291628,
291843,
},
["Client Scene - Intro - Teleport Player to Book Dungeon"] = {
291641,
},
["Contribute Currency (100) - Reclamation Device"] = {
291761,
},
["Pylon Defense"] = {
291768,
},
["Construction Window: Inactive Reclamation Device"] = {
291769,
},
["[DNT] Credit - Clue Found"] = {
291779,
},
["Re-enchanting Voodoo Mask"] = {
291781,
},
["Controlled by the Vision"] = {
291782,
300686,
300689,
},
["Shift Phase Remove"] = {
291787,
292144,
},
["Vaultbot Key"] = {
291788,
},
["Rustbolt Gramophone"] = {
291789,
},
["Black Suit Jacket Fibers"] = {
291797,
},
["Horde Spy"] = {
291798,
},
["VIP Lounge Spit"] = {
291803,
},
["Lord Winifred Browne"] = {
291804,
},
["Shadowmaster O'Flannerty"] = {
291805,
},
["Grant Lazarby"] = {
291806,
},
["Submit"] = {
291808,
464985,
464986,
},
["Event Timer"] = {
291810,
304938,
},
["Mechanical (Can Be Repaired)"] = {
291834,
},
["Plasma Orb"] = {
291835,
291915,
},
["Summon Plasma Orb"] = {
291837,
},
["Arcano-Nano Nullification Organic Yield Shield"] = {
291838,
},
["Recalibrate"] = {
291839,
291845,
291856,
291865,
296243,
302377,
302378,
363152,
},
["[DNT] Horn"] = {
291841,
},
["[DNT] Event - Spawn Zelling"] = {
291842,
},
["Remove Mindbinder"] = {
291844,
},
["[DNT] Event - Set Sail"] = {
291846,
},
["Sha Battle Pet AoE Dummy"] = {
291847,
},
["[DNT] Set Sail"] = {
291848,
291849,
},
["Unlock Shackles"] = {
291851,
},
["Bashing Door"] = {
291852,
},
["Needs Power"] = {
291853,
},
["Replacing Energy Cell"] = {
291854,
300431,
},
["Solving the Mystery Accept"] = {
291857,
},
["[DNT] Create Letter"] = {
291858,
},
["Tracing"] = {
291859,
291929,
291971,
291978,
453592,
},
["[DNT] Holding Letter"] = {
291860,
1285063,
},
["Throw Mechano-Treat"] = {
291863,
},
["Makrura Mining"] = {
291866,
},
["Mechano-Treat"] = {
291869,
},
["Summon Tinkmaster Overspark"] = {
291870,
291871,
298181,
},
["Cubed Clutter"] = {
291872,
},
["Calibrate Flight Thruster"] = {
291873,
},
["Summon Gila Crosswires"] = {
291876,
291877,
},
["Pulse Blast"] = {
291878,
},
["Summon Archaeo-Tinkologist"] = {
291882,
291883,
291884,
291885,
291911,
291912,
291932,
291933,
291934,
292630,
},
["Enter Vault Pt3"] = {
291886,
},
["Fire Left"] = {
291887,
},
["[DNT] Create Key"] = {
291888,
},
["[DNT] Carry Derek"] = {
291890,
},
["Cosmetic: Point Mount Special"] = {
291892,
},
["By the Book - Story Event - Intro Scene Finale 01"] = {
291894,
},
["By the Book - Story Event - Intro Scene Finale 02"] = {
291895,
},
["By the Book - Story Event - Intro Scene Finale 03"] = {
291896,
},
["Drain Sanity"] = {
291897,
291898,
295957,
306358,
},
["Kill Credit: Find Dorian's Location"] = {
291899,
},
["[DNT] Kill Credit Delay"] = {
291900,
291901,
},
["[DNT] Rumor Conversation"] = {
291902,
},
["[DNT] Hold Crate"] = {
291903,
322437,
365260,
1216276,
1231826,
1254814,
},
["8.2 Junkyard Dungeon - Lieutenant Bot Comsetics"] = {
291904,
},
["Fire Front"] = {
291905,
},
["Fire Right"] = {
291906,
},
["By the Book - Story Event - Locked Door Tried"] = {
291913,
},
["By the Book - Story Event - Big Room Entered"] = {
291923,
},
["Azerite Ore"] = {
291924,
},
["Rampaging"] = {
291926,
298473,
352263,
352844,
352854,
},
["Blessing of Goldrinn"] = {
291927,
},
["Mega-Zap"] = {
291928,
291939,
292064,
292264,
292267,
},
["Hiding Behind Junk"] = {
291931,
291937,
291940,
},
["Ouroboros Earth Dust Cloud Base"] = {
291935,
},
["Ouroboros Arcane Dust Cloud Base"] = {
291936,
},
["Trail"] = {
291938,
1325430,
1325551,
1325605,
},
["Trace This"] = {
291942,
},
["Regeneratin'"] = {
291944,
1255966,
},
["Open First Gate"] = {
291945,
},
["Venting Flames"] = {
291946,
291949,
1219086,
1219087,
},
["Baked Potato"] = {
291947,
},
["Essence of Despair"] = {
291948,
},
["Growing Tantrum"] = {
291950,
},
["Damage Cubes"] = {
291951,
295497,
296095,
},
["Destroy Cubes"] = {
291952,
296096,
},
["Junk Bomb"] = {
291953,
419926,
419929,
419930,
419931,
},
["Rumblerocks Outfit"] = {
291956,
},
["Teleport to Mechagon (Safe)"] = {
291957,
},
["Rumblerocks Spinner Outfit"] = {
291958,
},
["Set Sail Credit"] = {
291960,
},
["EMP Blast"] = {
291961,
},
["RP Credit"] = {
291962,
291963,
},
["Stealth Technology"] = {
291964,
},
["By the Book - Story Event - Viscous Sludges Slain"] = {
291965,
},
["Explosive Leap"] = {
291967,
291972,
291973,
292020,
292022,
292031,
292035,
306001,
306004,
306010,
},
["Obnoxious Monologue"] = {
291974,
},
["Oxygen-Rich Membrane"] = {
291977,
},
["Saddling"] = {
291979,
291980,
291984,
291990,
297193,
443898,
443899,
},
["Ultrasafe Transporter: Mechagon"] = {
291981,
291987,
},
["Teleport to Mechagon (Glider)"] = {
291983,
},
["Ultrasafe Emergency Glider"] = {
291985,
},
["Teleport to Mechagon (Mountaintop)"] = {
291986,
},
["[DNT] Rope Lead"] = {
291988,
},
["Carrying Toolbox"] = {
291989,
},
["[DNT] Neigh, You Shall Not Touch"] = {
291991,
},
["The Prison of Ink - Dungeon Controller"] = {
291992,
},
["The Prison of Ink - Dungeon Controller - Rune 01 Activated"] = {
291993,
},
["The Prison of Ink - Dungeon Controller - Rune 02 Activated"] = {
291994,
},
["The Prison of Ink - Dungeon Controller - Rune 03 Activated"] = {
291995,
},
["The Prison of Ink - Dungeon Controller - Rune 04 Activated"] = {
291996,
},
["Start Marker"] = {
291998,
},
["The Prison of Ink - Dungeon Controller - Spawn Red Slimes"] = {
292000,
},
["Actual Path"] = {
292002,
},
["Water Fountain"] = {
292003,
},
["Kill Credit - Wrench Bot"] = {
292004,
292007,
},
["By the Book - Story Event - Skeleton Observed"] = {
292005,
},
["By the Book - Story Event - Ink Collected Progression"] = {
292006,
},
["By the Book - Story Event - Ink Collected"] = {
292008,
},
["By the Book - Story Event - Final Room Entered"] = {
292009,
},
["Blood Contract: Bloodshed"] = {
292012,
292013,
},
["Kill Credit: Fog Ward 02"] = {
292014,
},
["Client Scene - Intro - Hide Player"] = {
292016,
},
["Ghost Dissolve Out"] = {
292019,
},
["Madness: Leaden Foot"] = {
292021,
306579,
},
["[DNT] Ping Spectator"] = {
292023,
292024,
292036,
292037,
},
["By the Book - Story Event - Food Eaten"] = {
292028,
},
["Praise"] = {
292044,
337842,
},
["AOE Kill Credit: Flame Turrets"] = {
292045,
},
["Has Contributed to Flame Turrets"] = {
292046,
},
["Heritage of Gilneas"] = {
292047,
313601,
},
["Play 8.1.5 IGC"] = {
292048,
},
["Has Contributed to Charging Stations"] = {
292049,
},
["Has Contributed to Drill Rigs"] = {
292050,
},
["AOE Kill Credit: Charging Stations"] = {
292051,
},
["AOE Kill Credit: Drill Rigs"] = {
292052,
},
["Summon Junker Technician Pet"] = {
292053,
},
["Warrior Gear"] = {
292059,
},
["Grease Trap"] = {
292061,
},
["Phase: Robot Pests"] = {
292062,
},
["Outpost"] = {
292067,
},
["Mill"] = {
292068,
},
["Smelter"] = {
292069,
},
["Blacksmith"] = {
292070,
},
["Launch Buddy Cop"] = {
292071,
},
["Injured Operative Credit"] = {
292073,
},
["Cosmetic - Carry Body"] = {
292076,
},
["Grease Trap Ping"] = {
292077,
},
["Junkbot Controller"] = {
292078,
},
["Grease Glob"] = {
292085,
},
["Summon Creature 01 (DNT)"] = {
292086,
},
["Center Rune Bunny - Cosmetic 01"] = {
292087,
},
["Summon Creature 02 (DNT)"] = {
292088,
},
["Summon Creature 03 (DNT)"] = {
292089,
},
["Summon Creature 04 (DNT)"] = {
292090,
},
["Center Rune Bunny - Cosmetic 02"] = {
292092,
},
["Center Rune Bunny - Cosmetic 03"] = {
292093,
},
["Center Rune Bunny - Cosmetic 04"] = {
292094,
},
["Choose Your Class (DNT)"] = {
292097,
},
["Cosmetic - Holy Channel"] = {
292098,
},
["Unable to Choose (DNT)"] = {
292099,
},
["[DNT] Credit - Device Destroyed"] = {
292101,
},
["Outpost Hearthstone"] = {
292103,
},
["Hunter Killer Cannon"] = {
292104,
310444,
},
["Arthur Tradewind"] = {
292105,
},
["[DNT] See Meeting"] = {
292107,
296247,
},
["Collect Buff"] = {
292108,
},
["[DNT] Ping Spies"] = {
292110,
},
["Teleport: Torghast"] = {
292112,
},
["Coming To"] = {
292113,
292580,
},
["Glimmering Chest"] = {
292114,
300337,
300344,
300345,
306850,
306851,
306852,
306853,
306854,
},
["Despawn Animkit"] = {
292118,
},
["No Left"] = {
292122,
},
["No Right"] = {
292123,
},
["Detected Azerite"] = {
292124,
},
["Darkest Depths"] = {
292127,
},
["Cosmetic - Sacred Flames"] = {
292129,
},
["Radiant Biomass"] = {
292138,
295412,
},
["Follow Shaw"] = {
292145,
},
["Make Nola Clone"] = {
292147,
},
["Play Scene ZDB"] = {
292153,
},
["Class Bombastic Move (DNT)"] = {
292157,
292160,
292161,
292163,
292165,
292168,
},
["Toxic Spine"] = {
292159,
292162,
292167,
298052,
},
["[DNT] Log Stalker Aura"] = {
292170,
292175,
292185,
},
["Turn In Circle Visual"] = {
292177,
354034,
355781,
359724,
378100,
408515,
431853,
473554,
1219337,
1257776,
1257779,
1284549,
},
["Naga Ping"] = {
292184,
},
["Madness: Flight of the Weak Mind"] = {
292186,
},
["Tiger Kelp"] = {
292187,
},
["Ping Tempestion"] = {
292188,
},
["Junkbrat Disquise"] = {
292189,
},
["Sludge Boss Cosmetic"] = {
292195,
},
["Class Appearance (DNT)"] = {
292196,
},
["Hold in Place"] = {
292198,
},
["Summon Curious Squirrel"] = {
292204,
},
["Bioluminescent Cloud"] = {
292205,
302135,
},
["Azerite Laser"] = {
292206,
},
["Azerite Laser: Rank 4"] = {
292207,
},
["Improper Conduct"] = {
292208,
292209,
292210,
292211,
},
["[DNT] Carrying Lumber"] = {
292212,
},
["Escort Trigger"] = {
292213,
},
["Don't Wake Naralex"] = {
292214,
},
["Recruit Follower"] = {
292215,
299495,
300117,
},
["Set Health (Random 15%-25%)"] = {
292219,
},
["Call for Healing"] = {
292220,
},
["[DNT] Dorian Randomizer"] = {
292221,
},
["Tempest's Fury"] = {
292225,
388424,
388425,
},
["Taco Time"] = {
292228,
},
["[DNT] Complete"] = {
292231,
292233,
292456,
297460,
297461,
418275,
420656,
467524,
1258849,
},
["Bioelectric Feelers"] = {
292232,
292247,
297932,
305330,
305405,
305406,
},
["Littoral Explosion"] = {
292234,
},
["Client Scene - Outro - Spawn Avatar"] = {
292236,
},
["Boss 1 Stone"] = {
292239,
},
["Entomophobia"] = {
292240,
},
["Avatar Spawn Cosmetic"] = {
292241,
},
["Madness: Trick of the Eye"] = {
292244,
},
["Bioelectric Pulse"] = {
292245,
292246,
},
["Play RTC: Magni Meets MOTHER"] = {
292249,
292250,
292262,
295216,
295217,
},
["Cancel Unconscious"] = {
292251,
},
["Power Drain [DNT]"] = {
292252,
296385,
},
["Ready to Eat"] = {
292253,
},
["Bloodling Spawn"] = {
292254,
},
["Dark Excess"] = {
292260,
292261,
},
["Throw Turtle Shell"] = {
292263,
292287,
},
["Console Activation Reaction"] = {
292265,
},
["Stage 0 - Select Water"] = {
292271,
305285,
},
["Stage 0 - Select Fire"] = {
292272,
},
["Stage 0 - Select Earth"] = {
292273,
},
["Frost Bolt - Sound Test - (TEMP)"] = {
292275,
},
["Brush With Death - Trial Canceled"] = {
292276,
},
["Rescue Ping"] = {
292281,
292289,
},
["Stage 1 - Select Water"] = {
292283,
},
["Stage 1 - Select Fire"] = {
292284,
},
["Stage 1 - Select Earth"] = {
292285,
},
["Stage 1 - Select None"] = {
292286,
},
["[DNT] Chatty Arthur 01"] = {
292288,
},
["Protocol: Ninety-Nine"] = {
292290,
},
["No Melee"] = {
292291,
},
["Damage Self 1%"] = {
292292,
},
["Ping Mylune"] = {
292296,
},
["Stage 2 - Reset Selections"] = {
292298,
},
["[DNT] Chatty Arthur Force Cast 01"] = {
292299,
},
["[DNT] Chatty Arthur 02"] = {
292302,
},
["[DNT] Chatty Arthur Force Cast 02"] = {
292303,
},
["[DNT] Chatty Arthur 03"] = {
292304,
},
["[DNT] Chatty Arthur Force Cast 03"] = {
292305,
},
["Gaze from Below"] = {
292307,
305403,
},
["A Test of Quills - Rune 01 Active Cosmetic (DNT)"] = {
292308,
},
["Death from Below"] = {
292310,
293001,
453916,
},
["Tutorial (DNT)"] = {
292311,
292312,
292313,
292383,
292482,
292556,
292562,
296195,
299142,
300260,
303214,
303236,
303237,
303238,
316377,
316454,
316505,
316809,
},
["Summon Chieftain"] = {
292314,
},
["Chieftain is Near"] = {
292315,
},
["Client Scene - Outro - Setup"] = {
292317,
},
["By the Book - Outro - Trigger Roar"] = {
292318,
},
["By the Book - Outro - Avatar Formed"] = {
292319,
},
["Blood Contract: Bloodguard"] = {
292320,
292321,
},
["Blood Contract: Oblivion"] = {
292322,
292323,
},
["Small Scrapper Zapper"] = {
292325,
},
["Scrapper Zap Small Visual"] = {
292326,
},
["A Test of Quills - Miju Trial Cosmetic"] = {
292328,
},
["A Test of Quills - Blood Cosmetic"] = {
292329,
},
["Placing Drust Vessel"] = {
292338,
},
["Call Stanley"] = {
292339,
},
["No Plane Yet"] = {
292341,
},
["[DNT] Summon Ulfar"] = {
292346,
},
["[DNT] Maintain Summon"] = {
292347,
292411,
292434,
294871,
324142,
463040,
1300724,
1300725,
},
["Amalgamate"] = {
292351,
305291,
308407,
},
["Supercollider"] = {
292352,
292353,
292366,
292367,
297944,
},
["[DNT] Completion Visuals"] = {
292354,
292379,
},
["Waygate Activation"] = {
292355,
302470,
},
["[DNT] Credit - Mission Started"] = {
292356,
},
["[DNT] Deplete Energy One-Shot"] = {
292357,
},
["[DNT] Positive Area Trigger"] = {
292358,
},
["Embrace of Akunda"] = {
292359,
292474,
},
["Embrace of Bwonsamdi"] = {
292360,
292380,
},
["Embrace of Pa'ku"] = {
292361,
292463,
},
["Embrace of Gonk"] = {
292362,
},
["Embrace of Kimbul"] = {
292363,
292473,
},
["Embrace of Krag'wa"] = {
292364,
292486,
},
["Seal Nightmare"] = {
292365,
},
["Battle Ring Gang Defeated Credit"] = {
292369,
},
["Pascal-K1N6's Proprietary Gizmo-matic"] = {
292372,
},
["[DNT] Grant Energy, Summon Critter"] = {
292376,
},
["[DNT] Negative Area Trigger"] = {
292377,
},
["[DNT] Pretty Plant"] = {
292381,
},
["Remove from Scenario"] = {
292382,
306688,
315326,
346586,
},
["[DNT] Credit - Mission Completed"] = {
292390,
},
["[DNT] Upside-Down Web"] = {
292397,
},
["[DNT] Upside-Down Bang"] = {
292398,
},
["[DNT] Upside-Down Turn In"] = {
292399,
},
["[DNT] Upside-Down Incomplete"] = {
292400,
},
["On Scenario"] = {
292401,
401255,
},
["[DNT] Bang Keys"] = {
292403,
},
["Kill Credit: Waygate Activated"] = {
292405,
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
["[DNT] Summon Wicker Beast"] = {
292412,
292435,
},
["8.1.5 Brawler's Guild - Boss - Spymaster - Clue Spawn 1. Cast"] = {
292413,
},
["[DNT] Ping Doggo"] = {
292416,
292452,
292453,
292454,
292455,
},
["Azshari Bloatray"] = {
292419,
},
["[DNT] Area Trigger Aura"] = {
292420,
292430,
312900,
411778,
414049,
416558,
416813,
},
["[DNT] Enter Ping"] = {
292421,
},
["[DNT] Leave Ping"] = {
292422,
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
["[DNT] Start Ping"] = {
292428,
},
["Add to Scenario"] = {
292429,
1286248,
},
["Anims: Run/Fly/Swim/Walk/Sprint -> Stand"] = {
292432,
},
["Fail Scenario"] = {
292436,
},
["Shutdown Scenario"] = {
292438,
},
["Kill Credit: Find a Recipe"] = {
292440,
},
["Bloodscent"] = {
292441,
292442,
},
["Grease Covered"] = {
292443,
},
["Throwing Vial"] = {
292446,
},
["Blue - Base"] = {
292447,
},
["Increment Jaina Flying Ship Stalkers [DNT]"] = {
292448,
},
["Righteous Inspiration"] = {
292460,
},
["Construction Window: Drill Rig Quest"] = {
292464,
},
["Wizard Hat"] = {
292466,
},
["[DNT] Boat Stops"] = {
292471,
},
["Construction Window: Racetrack"] = {
292476,
},
["Has Contributed to Racetrack"] = {
292477,
},
["Contribute Spare Parts (25) - Racetrack"] = {
292478,
},
["Contribute Energy Cell (1) - Racetrack"] = {
292479,
},
["Summon Energized Scraphound"] = {
292480,
294016,
},
["Construction - Gears Visual - Charging Station"] = {
292484,
},
["Kill Credit and Clone Events"] = {
292487,
293975,
},
["AOE Kill Credit: Racetrack Generator"] = {
292488,
},
["Embrace of the Loa"] = {
292492,
292751,
292752,
296451,
},
["Leap to Target - UNUIUSED"] = {
292500,
},
["Crate Defense Ring"] = {
292502,
},
["Crate Defense Attacker Ping"] = {
292503,
},
["Crate Defense Ring Sanctuary"] = {
292504,
},
["Cleaning Fluid"] = {
292507,
},
["Quest Ping [DNT]"] = {
292508,
},
["8.0 Carry Goblin Battery"] = {
292509,
},
["Summon Rocket-Chief"] = {
292511,
292512,
},
["Mechagon - Weaponbuilder Minigame Tracking Aura"] = {
292513,
},
["Trigger Remove Batteries"] = {
292514,
},
["Trigger Remove Explosives"] = {
292515,
},
["Trigger Remove Cogs and Springs"] = {
292516,
},
["Trigger Remove Volatile Liquid"] = {
292517,
},
["Remove a Stack of Mechagon- Weaponbuilder Minigame Tracking Aura"] = {
292518,
},
["Trigger Cogs and Springs Visual"] = {
292519,
},
["Throw Springs and Cogs"] = {
292520,
},
["Trigger Explosives Visual"] = {
292521,
},
["Trigger Batteries Visual"] = {
292522,
},
["Trigger Volatile Liquid Visual"] = {
292523,
},
["Throw Batteries"] = {
292524,
},
["Throw Volatile Liquid"] = {
292525,
},
["Weapon Table Visual 1"] = {
292527,
},
["Weapon Table Visual 2"] = {
292528,
},
["Weapon Table Visual 3"] = {
292529,
},
["Mechagon - Weaponbuilder Minigame Skaggit - Comment Aura"] = {
292530,
},
["Need Ingredient C"] = {
292531,
},
["Need Ingredient B"] = {
292532,
},
["Need Ingredient A"] = {
292533,
},
["Need Ingredient D"] = {
292534,
},
["Start Conversation: Zandalari Start Accept"] = {
292535,
},
["Heritage of Gnomeregan"] = {
292536,
296926,
},
["Correspondence Collected Credit"] = {
292537,
292564,
},
["Mount Construction Tracking Quest 1"] = {
292538,
300599,
},
["Alliance Intro (DNT)"] = {
292539,
292798,
292831,
},
["[DNT] Elemental Channel Wind"] = {
292540,
},
["[DNT] Elemental Channel Log Carry"] = {
292541,
},
["Orc Mask"] = {
292543,
},
["Wanderer's Festival Lantern"] = {
292544,
},
["[DNT] Carry Metal Bars"] = {
292545,
},
["[DNT] Throw Barrel"] = {
292547,
300991,
},
["[DNT] Picked Anduin's Wrath"] = {
292550,
},
["[DNT] Picked Dawnsailor"] = {
292551,
},
["[DNT] Picked Tiffin's Melody"] = {
292552,
},
["[DNT] Picked The Lionheart"] = {
292553,
},
["Arthur Takeover"] = {
292559,
292561,
292583,
},
["Crushing Grasp"] = {
292563,
292565,
292566,
292570,
292571,
292572,
301141,
},
["A Tragic Wail"] = {
292574,
},
["A Different Point of View"] = {
292577,
},
["Campfire Nearby"] = {
292579,
},
["Energized Particles"] = {
292585,
},
["Cosmetic Energized"] = {
292588,
},
["Cosmetic Hologram Energized"] = {
292591,
},
["Ironshell"] = {
292592,
},
["Stolen Energy"] = {
292597,
292605,
},
["[DNT] Name Ship Convo"] = {
292602,
},
["Ping Tess"] = {
292603,
296498,
296500,
296501,
296505,
},
["Madness: Drowning"] = {
292612,
},
["Contribute Currency (20) - Drill Rig Tutorial"] = {
292614,
},
["[DNT] Placeholder RTC"] = {
292615,
292616,
298475,
321981,
372733,
},
["On Second Quest Backup"] = {
292617,
},
["Contribute Currency (1) - Drill Rig Tutorial"] = {
292618,
},
["Reform FX"] = {
292619,
},
["Drill Rig Completed"] = {
292620,
},
["Allied Race: Kul Tiran"] = {
292621,
},
["Play RTC: [HIR] Hati's Rebirth Credit"] = {
292622,
},
["Play RTC: [HIR] Hati's Rebirth"] = {
292623,
},
["Summon Alarian"] = {
292631,
292632,
},
["Ping Alarian"] = {
292634,
},
["Lightning Missiles"] = {
292637,
292638,
},
["Reform Hati"] = {
292639,
292660,
},
["Hati Spirit Transform"] = {
292642,
},
["BM Spec Confirmation Dialogue"] = {
292645,
},
["Storm Nimbus"] = {
292648,
295157,
295812,
},
["Tame Hati Backup"] = {
292651,
},
["Nimbus Rain"] = {
292652,
},
["Destroy Items (DNT)"] = {
292656,
},
["Forming"] = {
292661,
359199,
},
["Leaky Gunpowder Barrel (DNT)"] = {
292662,
292674,
},
["Formed"] = {
292665,
},
["Madness: Exposed"] = {
292667,
},
["Ricket's Special Delivery"] = {
292671,
292672,
293066,
293069,
466453,
467787,
467788,
471522,
471530,
},
["Contribute Currency (75) - Drill Rig Tutorial"] = {
292676,
},
["Mallet of Thunderous Skins"] = {
292677,
292686,
293076,
},
["Cancel Leaky Gunpowder Barrel (DNT)"] = {
292678,
},
["Delormi Teleport Cosmetic 01"] = {
292679,
},
["Delormi Teleport Cosmetic - Spawn Point"] = {
292680,
},
["Sanity is Lost"] = {
292681,
},
["Delormi Teleport Cosmetic 02"] = {
292682,
},
["Delormi - Shadowy Ghost Visual 01 (DNT)"] = {
292683,
},
["Delormi - Shadowy Ghost Visual 02 (DNT)"] = {
292684,
},
["Delormi - Shadowy Ghost Visual 03 (DNT)"] = {
292685,
},
["Delormi - Shadowy Ghost Visual 04 (DNT)"] = {
292687,
},
["Push Quest"] = {
292688,
},
["Nullification Field"] = {
292693,
292695,
292719,
303141,
303848,
303850,
304374,
1256010,
1269640,
},
["Summon Microbot Shielder"] = {
292694,
292697,
},
["Summon Microbot Shielder - Aura - Cancel"] = {
292696,
},
["Blade of Fury"] = {
292705,
},
["Blue - V1"] = {
292706,
},
["Blue - V2"] = {
292707,
},
["Blue - V3"] = {
292708,
},
["Two Handed Mace Abilities (DNT)"] = {
292709,
},
["Energy Barrage"] = {
292713,
368076,
368077,
368243,
},
["Druidic Investigation"] = {
292715,
292940,
},
["Yellow - Base"] = {
292723,
},
["Yellow - V1"] = {
292724,
},
["Yellow - V2"] = {
292725,
},
["Yellow - V3"] = {
292726,
},
["Red - Base"] = {
292727,
},
["Red  - V1"] = {
292728,
},
["Red  - V2"] = {
292729,
},
["Red  - V3"] = {
292730,
},
["Essence of Titanstrike"] = {
292731,
},
["Summon Essence of Hati"] = {
292732,
292762,
292787,
292789,
292791,
292793,
},
["Delormi Right Herself (DNT)"] = {
292735,
},
["[DNT] Brewing Storm"] = {
292737,
292738,
292739,
},
["H.A.R.D.M.O.D.E."] = {
292741,
292744,
292745,
292746,
292747,
292750,
292781,
292782,
292783,
292784,
292805,
292806,
296468,
296469,
297139,
297140,
},
["Maintained Summon Guardian - Delormi (DNT)"] = {
292743,
},
["Summon Guardian - Delormi (DNT)"] = {
292749,
},
["Receive Two Handed Mace"] = {
292753,
},
["Desummon Hati"] = {
292754,
},
["Receive Hunting Rifle"] = {
292755,
},
["Pet Battle Dungeon: Stratholme"] = {
292759,
302082,
},
["Essence of Eaglewatch"] = {
292761,
},
["Delormi Close Portal (DNT)"] = {
292765,
},
["A Stitch in Time - Delormi Mend Rift (DNT)"] = {
292766,
},
["A Stitch in Time - Delormi's Synchronous Thread"] = {
292767,
},
["Create Delormi's Thread - (DNT)"] = {
292768,
},
["A Stitch in Time - Delormi's Synchronous Thread - Effect (DNT)"] = {
292770,
},
["Essence of Elekk's Thunder"] = {
292786,
},
["Essence of Boarshot Cannon"] = {
292788,
},
["Essence of Serpentbite"] = {
292790,
},
["Essence of Hati's Sacrifice"] = {
292792,
},
["Awake the Crabs"] = {
292795,
},
["Delormi Cast Teleport Spell (DNT)"] = {
292796,
},
["Teleport to Caverns of Time - Cosmetic"] = {
292797,
},
["Movement  Tutorial Delay"] = {
292799,
},
["TUTORIAL (DNT)"] = {
292802,
292803,
299429,
},
["Hide other Players"] = {
292804,
447535,
1323026,
1323028,
1328516,
},
["Cancel Skull Aura"] = {
292807,
},
["The Mechoriginator"] = {
292808,
},
["Timer Reset"] = {
292809,
},
["Crab Migration"] = {
292811,
},
["Cleanup Migration"] = {
292812,
},
["Sarah's Test 9.0 Missile"] = {
292813,
},
["Delormi - Cosmetic Aura (DNT)"] = {
292814,
},
["Fly with Feathers"] = {
292819,
292827,
},
["Time Rift Cast - Beam"] = {
292820,
},
["Mind Scramble"] = {
292826,
1216901,
},
["Infusion of Shadows"] = {
292828,
},
["[DNT] Failsafe Rowboat"] = {
292830,
},
["[DNT] Rowboat Failsafe"] = {
292832,
292833,
},
["Portal Effect: Fate's End"] = {
292834,
},
["Teleport: Floor A"] = {
292835,
298271,
},
["Teleport: Floor B"] = {
292836,
},
["Teleport: Floor C"] = {
292837,
},
["Teleport: Floor D"] = {
292838,
},
["Teleport: Floor E"] = {
292839,
},
["Teleport: Floor F"] = {
292840,
},
["Teleport: Boss Floor A"] = {
292842,
},
["Teleport: Boss Floor B"] = {
292843,
},
["[DNT] Ship Blessing"] = {
292845,
},
["Seam Stress - Delormi Freed (DNT)"] = {
292851,
},
["Help!"] = {
292853,
292854,
},
["Reprogramming Complete Credit"] = {
292855,
},
["Reprogramming Step Credit"] = {
292856,
},
["Seam Stress - Trigger Portal Rift"] = {
292861,
},
["Seam Stress - Abandon Spell"] = {
292862,
},
["[DNT] Phasing Dummy Aura"] = {
292864,
},
["Summon Neri"] = {
292865,
301804,
301805,
},
["Chronal Shielding"] = {
292868,
},
["Home Sweet Home Ping"] = {
292869,
},
["Infinite Transformation"] = {
292871,
},
["Neri Ping"] = {
292872,
},
["Slime Attack"] = {
292873,
},
["Slime Find Target"] = {
292874,
},
["Slime Passive"] = {
292876,
},
["Summon Blue Snail"] = {
292877,
},
["Return to Main"] = {
292879,
},
["Debugging Complete"] = {
292881,
},
["Debugging Feathers"] = {
292882,
},
["Whale Shark Bite"] = {
292883,
},
["Equipping"] = {
292885,
315271,
},
["Awaiting Input"] = {
292886,
},
["Summon Hungry Slime"] = {
292887,
},
["Squishing"] = {
292897,
297272,
317175,
},
["Pulling Delta Wire"] = {
292905,
},
["NRG-100"] = {
292906,
},
["Corrupted Ice Shard"] = {
292907,
},
["Void-Chilled Touch"] = {
292908,
},
["System Overloaded!"] = {
292915,
474437,
},
["Error 37"] = {
292916,
},
["Hit Any Key"] = {
292917,
294076,
},
["Attach Delta Wire"] = {
292918,
},
["Clear Cache"] = {
292919,
},
["Reboot System"] = {
292920,
},
["Eternal Torment"] = {
292926,
295777,
318449,
318450,
318451,
318464,
350075,
355790,
358962,
},
["Cosmetic Spirit Hold"] = {
292928,
},
["[DNT] Teleport: Stranglethorn Vale"] = {
292929,
},
["[DNT] Teleport: Un'goro"] = {
292933,
},
["[DNT] Kill Credit: Follow the Spirit"] = {
292934,
},
["Delormi - Teleport Player Home (DNT)"] = {
292936,
},
["Shadowfrost Ground"] = {
292939,
},
["Cosmetic Spirit Hold - Giant"] = {
292941,
},
["Synchronous Thread"] = {
292946,
},
["Recipe: Synchronous Thread"] = {
292948,
},
["Cosmetic - Channel Arcane"] = {
292949,
397427,
},
["Chris Test Repair"] = {
292951,
},
["[DNT] Teleport: Val'sharah"] = {
292953,
},
["Rabbit Illusion"] = {
292954,
},
["[DNT] Teleport: Zuldazar"] = {
292955,
},
["Fireworks Illusion"] = {
292956,
},
["Kill Credit - Drum of the Maelstrom"] = {
292959,
},
["Dread"] = {
292963,
299966,
302503,
303619,
341492,
404300,
404307,
404310,
450097,
1301354,
1320915,
1329781,
1329859,
},
["[DNT] Flag Tracking Quest"] = {
292967,
302859,
302863,
308236,
327078,
327079,
344139,
344141,
348442,
362556,
367037,
386172,
387546,
387958,
390535,
390536,
390538,
390539,
390544,
390545,
390547,
390549,
390551,
390553,
390595,
390598,
390600,
390601,
390603,
390604,
390605,
390606,
390607,
390608,
399693,
406027,
412509,
418513,
427188,
427305,
427317,
427463,
427466,
427482,
427483,
427650,
431630,
432323,
432825,
432827,
434965,
434966,
434967,
434968,
442539,
442800,
442906,
442910,
443731,
443748,
443749,
443751,
443752,
443753,
443754,
448395,
448396,
448397,
474659,
474662,
1218009,
1221192,
1240887,
1276764,
1278247,
1278248,
1282580,
1285939,
1285940,
1285941,
1285942,
1289835,
1289836,
1289837,
1289838,
1289839,
1289840,
1289841,
1289842,
1289843,
1289844,
1289845,
1289846,
1291675,
1302382,
1302383,
1306397,
1306398,
1306399,
1306400,
1306401,
1306402,
1306403,
1306404,
1306405,
1306406,
1306407,
1306408,
},
["Re-Energized OLD DELETE"] = {
292969,
},
["Boiling Water"] = {
292970,
},
["Foul Manifestation - Emerge"] = {
292973,
},
["Hysteria Exclusion Aura"] = {
292976,
},
["Room Flush"] = {
292978,
},
["Power Tracker"] = {
292979,
325852,
331565,
},
["Disciple of N'Zoth"] = {
292981,
292982,
307234,
307235,
},
["[DNT] Feed Direhorn"] = {
292983,
292988,
295503,
295598,
},
["Feathers Taxi"] = {
292984,
},
["[DNT] Add 250 Rep"] = {
292986,
},
["[DNT] Add 500 Rep"] = {
292987,
},
["Create Primordial Races"] = {
292989,
},
["[DNT] Intro Complete"] = {
292992,
},
["Create Dungard Codex"] = {
292995,
},
["Maddening Eruption"] = {
292996,
294957,
294963,
295076,
295079,
295414,
295416,
302145,
316307,
316308,
},
["Call Neri"] = {
292997,
292998,
292999,
295268,
295269,
305307,
306847,
},
["Level 1 Aura"] = {
293002,
293533,
297469,
297501,
297599,
297629,
297661,
},
["Level 2 Aura"] = {
293003,
293538,
297470,
297503,
297600,
297630,
297669,
},
["Level 3 Aura"] = {
293004,
293539,
297471,
297504,
297601,
297631,
297670,
},
["Level 4 Aura"] = {
293005,
293540,
297472,
297505,
297602,
297632,
297671,
},
["Level 5 Aura"] = {
293006,
293541,
297473,
297506,
297603,
297633,
297674,
},
["Nose to the Ground"] = {
293009,
},
["Tap List: Force Cast Aura"] = {
293010,
341835,
351514,
352905,
360924,
},
["I Can Drain This Scraphound [DNT]"] = {
293011,
},
["Portal: Stormwind Embassy"] = {
293013,
1242136,
},
["Armory Chest"] = {
293018,
},
["Azeroth's Undying Gift"] = {
293019,
294650,
294653,
294655,
294951,
295872,
298080,
298081,
298278,
298279,
298280,
},
["Flameheart Essence"] = {
293020,
},
["Call Vim"] = {
293021,
293213,
293243,
},
["Call Poen"] = {
293022,
293212,
293234,
},
["Pick a Friend"] = {
293023,
},
["Obleron Endurance"] = {
293025,
298370,
298383,
303846,
308205,
347943,
352100,
},
["Obleron Endurance x2"] = {
293026,
},
["Obleron Endurance x3"] = {
293027,
},
["Unwavering Ward"] = {
293030,
296003,
296004,
296031,
296032,
299538,
299539,
299540,
299541,
299544,
310422,
310426,
},
["Suppressing Pulse"] = {
293031,
296203,
300009,
300010,
},
["Life-Binder's Invocation"] = {
293032,
296213,
296214,
296220,
296221,
299510,
299511,
299512,
299513,
299520,
299521,
299943,
299944,
},
["Judgment of Mechagon"] = {
293033,
301013,
301014,
301018,
301019,
301057,
},
["Slime Pull"] = {
293034,
293497,
},
["Eat Target"] = {
293035,
},
["Essence Siphon"] = {
293037,
1249346,
},
["NRG-100 - Tesla Coil"] = {
293038,
},
["Snail Consumed"] = {
293040,
},
["Dragon Flying (DNT)"] = {
293043,
},
["Broken Stick"] = {
293045,
},
["Shrines - Fixed Cosmetic Transition"] = {
293046,
},
["[DNT] Hatchling Growth Bar"] = {
293047,
},
["Give Player Hides"] = {
293049,
},
["Terrified Squirrel"] = {
293051,
},
["Frantic Thrash"] = {
293052,
},
["Razor Spine"] = {
293053,
374619,
},
["Frosty Spit"] = {
293055,
},
["Detection Algorithm"] = {
293056,
294313,
},
["[DNT] Kill Credit: Play"] = {
293059,
},
["Swap Auras on Corpse"] = {
293060,
352912,
},
["Energy Blast"] = {
293062,
360644,
385959,
448219,
1224809,
1242273,
},
["Crumbling Walls"] = {
293063,
293064,
293065,
},
["Recipe: Mallet of Thunderous Skins"] = {
293067,
},
["Energy Cell Charged"] = {
293070,
},
["Suspicious Pawprint"] = {
293071,
368125,
},
["Helpful NPCS"] = {
293077,
},
["SQUEAK!"] = {
293078,
},
["[DNT] Create Fruit"] = {
293079,
},
["[DNT] Kill Credit: Treat"] = {
293080,
},
["[DNT] AICast Pet"] = {
293082,
},
["Ride Gyrphon"] = {
293087,
293092,
},
["Ride Aviash"] = {
293096,
},
["Entering Race"] = {
293103,
293324,
293374,
293375,
293376,
293377,
293378,
293379,
},
["More Vehicles"] = {
293114,
293182,
293183,
293185,
},
["Build-a-pet - Summon unit 1"] = {
293120,
},
["Racetrack: Console 1 - Ride Aura"] = {
293122,
},
["Racetrack: Console 1 - Reverse Cast Ride Aura"] = {
293124,
},
["Drum of Primal Might"] = {
293135,
},
["Subroutine: Overclock"] = {
293136,
},
["Overclocked"] = {
293142,
},
["Tonk the Terrible"] = {
293150,
},
["Remove Aura-Learn Special Recipes - Make Some Noise (DNT)"] = {
293161,
},
["Racetrack: Summoned Vehicle - Reverse Cast Ride Aura"] = {
293162,
},
["Racetrack: Vehicle - Ride Aura"] = {
293163,
},
["Minnow Vac"] = {
293171,
293172,
293178,
293303,
293547,
293556,
293773,
},
["Remove Armory Upgrades"] = {
293188,
},
["Start Tracing"] = {
293224,
},
["Eye Beam 2.0"] = {
293227,
293230,
293335,
293371,
},
["Exit Vehicle (Ping Summons)"] = {
293228,
},
["Exit Vehicle (Console 1 - Teleport)"] = {
293235,
},
["Exit Vehicle (Console 1 - Clear World State)"] = {
293236,
},
["Summon Minnow Tank"] = {
293249,
},
["A Turtle Made it to the Water"] = {
293252,
},
["Minnow Sorter Pipe"] = {
293260,
},
["Player Proxy (Console 1)"] = {
293265,
343957,
},
["Storm Essence"] = {
293271,
293280,
293283,
293284,
293285,
293295,
293297,
293300,
293366,
},
["Vehicle Selection In Progress"] = {
293318,
},
["Player Proxy (Console 2)"] = {
293327,
},
["Player Proxy (Console 3)"] = {
293328,
},
["Player Proxy (Console 4)"] = {
293329,
},
["Player Proxy (Console 5)"] = {
293330,
},
["Player Proxy (Console 6)"] = {
293333,
},
["Player Proxy (Console 7)"] = {
293334,
},
["Player Proxy (Console 8)"] = {
293336,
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
["Racetrack: Console 2 - Reverse Cast Ride Aura"] = {
293345,
},
["Teleport to Vorrik's Sanctum"] = {
293816,
},
["Racetrack: Console 3 - Reverse Cast Ride Aura"] = {
293346,
},
["Racetrack: Console 4 - Reverse Cast Ride Aura"] = {
293347,
},
["Racetrack: Console 5 - Reverse Cast Ride Aura"] = {
293348,
},
["Racetrack: Console 6 - Reverse Cast Ride Aura"] = {
293349,
},
["Racetrack: Console 7 - Reverse Cast Ride Aura"] = {
293350,
},
["Racetrack: Console 8 - Reverse Cast Ride Aura"] = {
293351,
},
["Exit Vehicle (Console 2 - Teleport)"] = {
293353,
},
["Exit Vehicle (Console 3 - Teleport)"] = {
293355,
},
["Exit Vehicle (Console 4 - Teleport)"] = {
293356,
},
["Exit Vehicle (Console 5 - Teleport)"] = {
293357,
},
["Exit Vehicle (Console 6 - Teleport)"] = {
293358,
},
["Exit Vehicle (Console 7 - Teleport)"] = {
293359,
},
["Exit Vehicle (Console 8 - Teleport)"] = {
293360,
},
["Exit Vehicle (Console 2 - Clear World State)"] = {
293363,
},
["Exit Vehicle (Console 3 - Clear World State)"] = {
293364,
},
["Exit Vehicle (Console 4 - Clear World State)"] = {
293365,
},
["Exit Vehicle (Console 5 - Clear World State)"] = {
293367,
},
["Exit Vehicle (Console 6 - Clear World State)"] = {
293368,
},
["Exit Vehicle (Console 7 - Clear World State)"] = {
293369,
},
["Exit Vehicle (Console 8 - Clear World State)"] = {
293370,
},
["End Race (World State)"] = {
293388,
},
["Hundred-Fathom Lure"] = {
293394,
},
["Prismatic Hypnosis"] = {
293404,
},
["Level 1"] = {
293406,
},
["Level 2"] = {
293407,
},
["Level 3"] = {
293408,
},
["Level 4"] = {
293409,
},
["Level 5"] = {
293410,
},
["Cancel Level Selection Auras"] = {
293411,
},
["Tesla Coil 1 Blue - Area"] = {
293415,
},
["Charge 1"] = {
293417,
},
["A Savage Path Through Time: On Aura Removed Start Quest"] = {
293440,
},
["Oceanic Essence"] = {
293455,
293459,
293464,
293465,
293468,
293475,
293478,
293488,
293489,
},
["Tesla Coil 2 - Area"] = {
293457,
},
["Charge 2"] = {
293460,
},
["Tesla Coil 3 - Area"] = {
293466,
},
["Charge 3"] = {
293471,
},
["Tesla Coil 4 - Area"] = {
293476,
},
["Racetrack: Finish (Area Trigger)"] = {
293481,
},
["Rocket Powered Fel Rush"] = {
293482,
293595,
},
["Racetrack: Finish (Check Results)"] = {
293484,
},
["Stunned!"] = {
293485,
316298,
316326,
},
["Racetrack: Finish (Place 1)"] = {
293486,
},
["Cyclotronic Blast"] = {
293491,
},
["Newborn Zealotry"] = {
293503,
},
["Level 6"] = {
293508,
},
["Manifest Nightmares"] = {
293509,
293517,
293701,
303585,
303609,
303610,
303612,
},
["Fishy Stench"] = {
293511,
},
["Harmonic Dematerializer"] = {
293512,
306393,
312058,
},
["Racetrack: Finish (Place 2)"] = {
293515,
},
["Racetrack: Finish (Place 3)"] = {
293518,
},
["Racetrack: Finish (Place 4)"] = {
293520,
},
["Racetrack: Finish (Place 5)"] = {
293521,
},
["Racetrack: Finish (Place 6)"] = {
293522,
},
["Racetrack: Finish (Place 7)"] = {
293523,
},
["Racetrack: Finish (Place 8)"] = {
293524,
},
["Shattered Ruby"] = {
293527,
},
["Cat's Quickness"] = {
293529,
},
["Despawn All Racetrack Vehicles"] = {
293530,
},
["Friend Aura"] = {
293532,
},
["Suction Tube Catchable"] = {
293537,
},
["Roadrash Recharge"] = {
293548,
},
["Tortollan Young - Hello"] = {
293552,
},
["Electric Wave"] = {
293573,
293577,
293578,
293579,
},
["Tonk Charge"] = {
293574,
},
["Wild Swing"] = {
293580,
341349,
},
["Fire Trail"] = {
293594,
},
["Communing with Elune"] = {
293603,
},
["Titan's Spark"] = {
293613,
},
["Essence of Rage"] = {
293614,
293615,
},
["Automatic Oxygenation"] = {
293620,
},
["Placing Lure"] = {
293637,
1221334,
1228291,
},
["Silas' Stone of Transportation"] = {
293642,
},
["Unstable Resonance"] = {
293653,
293665,
},
["Churning Water"] = {
293656,
1245333,
1245382,
},
["Unstable Resonance: Storm"] = {
293661,
},
["Unstable Resonance: Ocean"] = {
293662,
},
["Unstable Resonance: Void"] = {
293663,
},
["Neural Autonomy"] = {
293664,
},
["Encroaching Spark"] = {
293666,
293830,
293835,
293839,
293841,
},
["Despawn Oculus"] = {
293668,
},
["Doomplate Explosion"] = {
293669,
},
["Chainblade"] = {
293670,
},
["Secret Fish Goggles"] = {
293671,
293698,
293713,
293715,
293719,
293740,
293768,
293769,
293770,
293772,
303719,
303728,
},
["Teleport to Atal'gral"] = {
293674,
},
["Teleport to Castaway Encampment"] = {
293675,
},
["Teleport to Xibala - Alliance"] = {
293676,
},
["Teleport to Seekers' Outpost"] = {
293678,
},
["Teleport to Scaletrader Post"] = {
293679,
},
["Chainsaw Glaives"] = {
293680,
},
["Teleport to Nesingwary's Trek"] = {
293681,
},
["Teleport to Garden of the Loa"] = {
293682,
},
["Teleport to Isle of Fangs"] = {
293684,
},
["Teleport to Temple of the Prophet"] = {
293686,
},
["Teleport to The Great Seal"] = {
293687,
},
["Teleport to The Mugambala"] = {
293688,
},
["Teleport to Warbeast Kraal"] = {
293689,
},
["Teleport to Xibala - Horde"] = {
293690,
},
["Teleport to Zeb'ahari"] = {
293693,
},
["Sheathe Chainsaw Glaives"] = {
293706,
},
["Remove Gem Test"] = {
293707,
},
["Unstoppable Peepers"] = {
293711,
},
["Longstride"] = {
293712,
},
["Grab Fish"] = {
293714,
293771,
300924,
345056,
391129,
1295441,
1310280,
1310292,
},
["Internal Generator"] = {
293717,
293718,
},
["Hindered"] = {
293721,
},
["Schleimphage Feeding Tracker"] = {
293775,
},
["Anodized Coilbearer Visual"] = {
293782,
304275,
},
["Ping for Collection"] = {
293783,
},
["[DNT] Turn Statue"] = {
293786,
},
["Mod Scale -15%"] = {
293787,
},
["Roller Coaster Sound - Slow"] = {
293788,
},
["Roller Coaster Sound - Medium [DOES NOT CANCEL]"] = {
293789,
},
["Roller Coaster Sound - Fast"] = {
293790,
},
["Roller Coaster Sound - Very Fast"] = {
293791,
},
["Roller Coaster Sound - Climbing"] = {
293792,
},
["Roller Coaster Sound - Brake One-Shot"] = {
293793,
},
["Roller Coaster Sound - Start One-Shot"] = {
293794,
},
["Silas' Vial of Continuous Curing"] = {
293795,
},
["Dark Corruption"] = {
293796,
293924,
295155,
300709,
307516,
},
["Roller Coaster Sound - Clear All"] = {
293797,
},
["Teleport to Fort Victory"] = {
293799,
},
["Teleport to Redfield's Watch"] = {
293800,
},
["Glyph of Dalaran Brilliance"] = {
293801,
},
["Teleport to Zul'jan Ruins"] = {
293802,
},
["Teleport to Zo'bal Ruins"] = {
293803,
},
["Teleport to Gloom Hollow"] = {
293804,
},
["Cancel Theramore Time Travelling [DNT]"] = {
293806,
},
["Viewing Destruction of Theramore"] = {
293807,
398925,
},
["Essence Burst"] = {
293808,
293923,
359565,
359618,
361519,
369297,
369299,
392268,
396187,
417402,
430835,
},
["Teleport to Deadwood Cove"] = {
293811,
},
["Teleport to Sanctuary of the Devoted"] = {
293812,
},
["Teleport to Scorched Sands Outpost"] = {
293813,
},
["Teleport to Shatterstone Harbor"] = {
293815,
},
["Teleport to Tortaka Refuge"] = {
293817,
},
["Teleport to Vulpera Hideaway"] = {
293818,
},
["Phased"] = {
293819,
304387,
1247038,
},
["Teleport to Temple of Akunda"] = {
293820,
},
["Teleport to Anyport"] = {
293821,
},
["Roller Coaster Sound - Steep Descent One-Shot"] = {
293823,
},
["Gnomebot Coil Visual"] = {
293824,
},
["Overengineered Coilbot Visual"] = {
293825,
},
["Cancel Viewing Destruction [DNT]"] = {
293826,
398926,
},
["Giga-Wallop"] = {
293827,
},
["Schleimphage 1 Fed"] = {
293828,
},
["Toa Spell Ping"] = {
293829,
},
["Double Vision Aura"] = {
293831,
294990,
294991,
296412,
},
["Lightning Orb Visual"] = {
293832,
},
["Arc Shielding"] = {
293833,
},
["Locus of Storm"] = {
293834,
293855,
},
["Locus of Ocean"] = {
293836,
293857,
},
["Locus of Void"] = {
293837,
293860,
},
["Teleport to Krazzlefrazz Outpost"] = {
293842,
},
["Teleport to Mudfisher Cove"] = {
293843,
},
["Teleport to Swiftwind Post"] = {
293844,
},
["Teleport to Timbered Strand"] = {
293845,
},
["Teleport to Hangman's Point"] = {
293846,
},
["Teleport to Trader's Camp"] = {
293847,
},
["Teleport to Fallhaven"] = {
293848,
},
["Teleport to Arom's Stand"] = {
293849,
},
["Teleport to Falconhurst"] = {
293850,
},
["Roller Coaster Sound - Dummy"] = {
293851,
},
["Activate Anti-Personnel Squirrel"] = {
293854,
},
["Teleport to Watchman's Rise"] = {
293856,
},
["Anti-Personnel Squirrel"] = {
293861,
},
["Scale Up!"] = {
293862,
},
["Leaving Spell Ping"] = {
293863,
},
["Communing with the Earth Mother"] = {
293864,
},
["Doomplate"] = {
293867,
},
["Summon Microbot Enhancer"] = {
293868,
293869,
},
["Teleport to Bridgeport"] = {
293870,
},
["Summon Microbot Enhancer - Aura - Cancel"] = {
293871,
},
["Teleport to Castaway Point"] = {
293872,
},
["Teleport to Hatherford"] = {
293873,
},
["Enhancer Field"] = {
293874,
293886,
},
["Teleport to Kennings Lodge"] = {
293875,
},
["Teleport to Norwington Estate"] = {
293876,
},
["Teleport to Outrigger Post"] = {
293877,
},
["Teleport to Plunder Harbor"] = {
293878,
},
["Teleport to Stonefist Watch"] = {
293879,
},
["Teleport to Timberfell Outpost"] = {
293880,
},
["Teleport to Tradewinds Market"] = {
293881,
},
["Teleport to Vigil Hill"] = {
293882,
},
["Teleport to Waning Glacier"] = {
293883,
},
["Teleport to Wolf's Den"] = {
293885,
},
["Impounded"] = {
293892,
},
["Shield Toss"] = {
293894,
},
["Roller Coaster Sound - Descent"] = {
293897,
},
["Slime Cosmetic"] = {
293898,
},
["Clear EdgeGlow"] = {
293901,
},
["Inherit Sword and Shield"] = {
293902,
},
["Sword and Shield Abilities (DNT)"] = {
293903,
},
["Teleport to Stonetusk Watch"] = {
293904,
},
["Teleport to Hillcrest Pasture"] = {
293905,
},
["Teleport to Ironmaul Overlook"] = {
293906,
},
["Teleport to Windfall Cavern"] = {
293907,
},
["Teleport to Warfang Hold"] = {
293908,
},
["Teleport to Diretusk Hollow"] = {
293909,
},
["Teleport to Seekers' Vista"] = {
293910,
},
["Teleport to Fort Daelin"] = {
293912,
},
["Teleport to Millstone Hamlet"] = {
293913,
293918,
},
["Teleport to Deadwash"] = {
293914,
},
["Teleport to Brennadam"] = {
293915,
},
["Teleport to Mildenhall Meadery"] = {
293916,
},
["Teleport to Tidecross"] = {
293917,
},
["Energy Leak"] = {
293921,
1219227,
1228079,
},
["The Scrap King"] = {
293922,
},
["[DNT] Auto-Complete"] = {
293927,
},
["Voidrend"] = {
293931,
},
["Overcharging"] = {
293932,
328685,
328719,
},
["Inanis Spell Ping"] = {
293942,
},
["Silas' Potion of Prosperity"] = {
293945,
293946,
},
["In the Armory"] = {
293950,
},
["Void Flay"] = {
293954,
350159,
451435,
},
["Shadow Rooted"] = {
293955,
},
["Mawstone"] = {
293956,
294113,
294114,
},
["Increased Vitality"] = {
293958,
},
["Drain Vitality"] = {
293960,
293961,
293962,
293963,
293964,
293966,
294008,
294010,
},
["Summon Energized Scrapbot"] = {
293972,
},
["Garrosh: Summon Vehicle"] = {
293973,
},
["Base Choice (DNT)"] = {
293974,
},
["Inherit Arcane Magic"] = {
293987,
},
["Arcane Abilities (DNT)"] = {
293989,
},
["Rifle Abilities (DNT)"] = {
293993,
},
["High-Explosive Rocket"] = {
293996,
303157,
},
["Seeker's Music Box"] = {
294001,
},
["Crafting Drums"] = {
294002,
},
["Seeker's Song"] = {
294003,
296057,
},
["Amenable Departure"] = {
294004,
},
["Trogg Gas Mask"] = {
294006,
},
["Launch High-Explosive Rockets"] = {
294015,
},
["Destabilized Vitality"] = {
294017,
},
["Trogg Helmet 1"] = {
294019,
300624,
},
["Summon Energized Pestbot (Minus)"] = {
294021,
},
["Summon Energized Scrapbot (Minus)"] = {
294023,
},
["Summon Energized Microbot (Minus)"] = {
294024,
},
["Oil Covered"] = {
294025,
},
["Oil Breath"] = {
294026,
},
["Frenzy Strikes"] = {
294029,
1217377,
},
["Set Health (Random 75%-100%)"] = {
294030,
},
["Sparks Head"] = {
294033,
},
["Angry!"] = {
294036,
472335,
},
["Wiggleflip"] = {
294037,
},
["Royal Snapdragon"] = {
294038,
},
["Snapback Scuttler"] = {
294039,
},
["Teleport to Neltharion's Lair (HoA Scenario)"] = {
294040,
295056,
295069,
},
["Remove Sword and Shield"] = {
294045,
},
["Reset Player (DNT)"] = {
294046,
},
["Summon Guardian: Ebonhorn"] = {
294048,
},
["Cosmetic - Stunned Breakable"] = {
294049,
},
["Cosmetic - Stunned Breakable (Lower Visual)"] = {
294050,
},
["Tonk-splosion"] = {
294051,
},
["Dead Robot"] = {
294054,
},
["Teleport Out Of Emerald Dreamway"] = {
294057,
},
["High-Explosive Rockets"] = {
294058,
294098,
304319,
396183,
466314,
473436,
473438,
},
["Summon Energized Scraphound (Minus)"] = {
294059,
},
["Whispers of N'Zoth"] = {
294060,
300734,
300736,
321426,
},
["Flying Peck"] = {
294061,
294064,
294073,
},
["Summon Energized Scrapbot (Elite - Sparks Head)"] = {
294062,
},
["Enchants - Weapon - Bow - LIA"] = {
294066,
},
["Carrot Daggers Visual Aura"] = {
294067,
},
["Noxious Carrot Breath"] = {
294070,
},
["Inherit Magical Melee"] = {
294074,
},
["Magical Melee Abilities (DNT)"] = {
294075,
},
["Second Choice (DNT)"] = {
294077,
},
["Clear Cache!"] = {
294078,
},
["PvP Supply Drop Open - Horde Wins (Nazmir)"] = {
294079,
},
["Reboot System!"] = {
294080,
},
["PvP Supply Drop Open - Horde Wins (Stormsong)"] = {
294081,
},
["PvP Supply Drop Open - Horde Wins (Tiragarde)"] = {
294082,
},
["PvP Supply Drop Open - Horde Wins (Vol'dun)"] = {
294083,
},
["PvP Supply Drop Open - Horde Wins (Zuldazar)"] = {
294084,
},
["PvP Supply Drop Open - Alliance Wins (Nazmir)"] = {
294085,
},
["PvP Supply Drop Open - Alliance Wins (Stormsong)"] = {
294086,
},
["PvP Supply Drop Open - Alliance Wins (Tiragarde)"] = {
294087,
},
["PvP Supply Drop Open - Alliance Wins (Vol'dun)"] = {
294088,
},
["PvP Supply Drop Open - Alliance Wins (Zuldazar)"] = {
294089,
},
["Remove Magical Melee"] = {
294090,
},
["A Good Eye-dea"] = {
294092,
},
["Paladin Abilities (DNT)"] = {
294093,
294149,
},
["Carrot Missiles"] = {
294094,
294095,
294099,
294102,
},
["Excess Energy"] = {
294096,
1292280,
1297959,
1297960,
1297965,
},
["NRG-100 - Periodic Damage"] = {
294097,
},
["Exsanguinated"] = {
294100,
328897,
356372,
1300794,
1300797,
},
["[DNT] Communing with Jani Clean-up"] = {
294106,
},
["Metallic Jaws"] = {
294107,
298894,
331548,
},
["Glaivezooka"] = {
294108,
},
["Shocking Leap"] = {
294110,
294115,
},
["Seal Fissure"] = {
294116,
294118,
294125,
294132,
294595,
},
["Stone of Elements"] = {
294117,
},
["Visor of the Firstborn"] = {
294130,
},
["Red Team"] = {
294136,
295934,
295935,
},
["Obleron Armaments"] = {
294138,
362182,
},
["Drums Crafted"] = {
294139,
294344,
},
["Embrace Madness"] = {
294140,
294141,
295026,
},
["Primal Might: Cat's Quickness"] = {
294142,
},
["X-995 Mechanocat"] = {
294143,
},
["Inherit Paladin Abilities"] = {
294144,
},
["Third Choice (DNT)"] = {
294145,
},
["Remove Paladin Abilities"] = {
294146,
},
["Wrench Bot Comment"] = {
294147,
},
["Final Reset Player (DNT)"] = {
294150,
},
["Delay Self and Summons 1"] = {
294153,
},
["Primal Might: Beast's Fury"] = {
294155,
},
["Overwhelming Emptiness"] = {
294157,
294158,
},
["Primal Might: Turtle's Endurance"] = {
294161,
},
["Enchant Test Aura"] = {
294163,
},
["Anims: Run/Fly/Swim -> Walk"] = {
294164,
},
["Accursed Strength"] = {
294165,
355062,
358260,
},
["Portal to Reality"] = {
294166,
},
["Primal Might"] = {
294168,
},
["Critical Shot"] = {
294171,
336048,
355069,
},
["Meatball - Howl"] = {
294172,
},
["Hulking Charge"] = {
294173,
295932,
295933,
468884,
468904,
468912,
468926,
468929,
},
["Wake from the Void"] = {
294176,
294191,
294196,
},
["Flaming Refuse"] = {
294180,
294227,
},
["Spark - Visual Only"] = {
294181,
382460,
403653,
},
["Hungry Slime Check"] = {
294182,
},
["Hotbar Slot 01"] = {
294184,
},
["Short Out"] = {
294185,
297127,
297128,
},
["Jury - Swear In"] = {
294186,
294487,
},
["Twilight Teleport"] = {
294188,
},
["Hotbar Slot 02"] = {
294189,
},
["Hotbar Slot 03"] = {
294190,
},
["Learn Spell Slot 02"] = {
294192,
295573,
},
["Mechanocat Laser Pointer"] = {
294193,
},
["Staff Abilities"] = {
294194,
295658,
},
["Arcing Zap"] = {
294195,
1229510,
},
["Obsidian Worldbreaker"] = {
294197,
},
["Stealthy Steam Vent"] = {
294198,
294201,
294212,
294215,
294267,
294270,
294272,
},
["Detoxifying Vial"] = {
294202,
},
["Hydration"] = {
294203,
365873,
},
["Paint Spill"] = {
294205,
295370,
},
["Lil' Nefarian"] = {
294206,
},
["Jingles"] = {
294211,
},
["Dummy Aura Spell"] = {
294217,
},
["Dream of the Void"] = {
294218,
},
["Energy Cell Drained [NOT USED]"] = {
294223,
},
["Stomp of the Crucible"] = {
294226,
294232,
294657,
},
["Portal Cosmetic"] = {
294229,
},
["Dottie"] = {
294231,
},
["Check Drain Battery"] = {
294233,
},
["Activate Security Tower"] = {
294235,
},
["Dark Pleaching"] = {
294236,
},
["Painted Orange"] = {
294248,
},
["Painted Blue"] = {
294249,
406953,
},
["Painted Green"] = {
294250,
318198,
406954,
},
["Stolen Parts Looted"] = {
294251,
},
["Tree Grow"] = {
294252,
},
["Jolt Jerky"] = {
294253,
},
["Charged Sparkstone"] = {
294254,
},
["Ironspine Protocol"] = {
294255,
294936,
294939,
294940,
294941,
294942,
294943,
294944,
295522,
},
["Rubber Ball"] = {
294256,
294710,
294712,
295535,
295538,
},
["Voltweave Fez"] = {
294257,
},
["Successful Remove Aura Visual [DNT]"] = {
294258,
294259,
294260,
294261,
296620,
},
["Soaring Speed"] = {
294264,
338395,
},
["Frigid Exposure"] = {
294265,
296570,
300549,
},
["[DNT] Working"] = {
294268,
294269,
294528,
},
["Footstomp"] = {
294271,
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
["Carry Crate (Gnome)"] = {
294281,
},
["Clawed Leap"] = {
294283,
294284,
294286,
},
["Jury - Reaction"] = {
294285,
},
["[DNT] Suntouched"] = {
294287,
},
["Clawstorm"] = {
294288,
294289,
},
["Process Waste"] = {
294290,
294291,
1213148,
1213149,
},
["Gain Vitality"] = {
294295,
},
["Secret Spices"] = {
294296,
295694,
298397,
313174,
},
["Reshaping"] = {
294297,
},
["VFX Test"] = {
294299,
1244408,
1246507,
},
["Steal Pants"] = {
294300,
},
["Shadestep"] = {
294302,
294303,
294304,
294353,
294541,
294993,
295002,
297100,
363976,
},
["Steal Gloves"] = {
294306,
},
["Steal Shoes"] = {
294307,
},
["Stolen Armor"] = {
294308,
},
["Generic Pet Trigger - 120s"] = {
294309,
},
["Battle Pet - Generic - Jump Charge"] = {
294310,
},
["Luminescent Grouper"] = {
294314,
},
["Luminescent Eel"] = {
294318,
},
["Luminescent Jelly"] = {
294319,
},
["Teleport to Ancient Rest"] = {
294321,
},
["Enchants - Weapon - Gun - LIA"] = {
294322,
},
["Find Thisalee"] = {
294323,
},
["Mega Drill"] = {
294324,
1215409,
1215410,
},
["Petulant Shove"] = {
294325,
},
["Essence of Vim"] = {
294331,
},
["Jagged Harpoon"] = {
294338,
295188,
295189,
295241,
295295,
295405,
},
["Essence of Vigor"] = {
294340,
},
["Submerge Fragments"] = {
294348,
},
["Volatile Waste"] = {
294349,
},
["Submerge Shards"] = {
294350,
},
["Summon Chieftain Ancestor"] = {
294352,
294357,
294358,
294359,
},
["Restraint"] = {
294354,
395466,
395482,
},
["Jury - Reaction - Interruption"] = {
294355,
},
["Canned Minnows"] = {
294360,
},
["Wave of Suffering"] = {
294362,
336262,
},
["Following the Trail"] = {
294364,
294382,
294452,
294457,
},
["Blaring Klaxon"] = {
294367,
294374,
},
["Melon"] = {
294368,
294370,
294379,
294419,
},
["Enchants - Weapon - Knife - Swords - LIA"] = {
294372,
},
["Spiritflame"] = {
294375,
},
["Widow's Toxin"] = {
294376,
},
["Regrowing"] = {
294377,
294485,
315437,
},
["Ancient Tauren Talisman"] = {
294378,
},
["Lead Home"] = {
294381,
295555,
},
["Alliance Glider"] = {
294383,
},
["Horde Glider"] = {
294384,
},
["Thisalee Takeover"] = {
294385,
294386,
294390,
},
["Luminescent Research Notes"] = {
294387,
},
["[DNT] Ping Direhorn - Place Bribe"] = {
294388,
},
["Web Bomb"] = {
294391,
294398,
294403,
439838,
439990,
439992,
449804,
451609,
451610,
454316,
1219640,
},
["Grix Cosmetic Roar"] = {
294392,
},
["Zak'aal Cosmetic Roar"] = {
294394,
},
["[DNT] Dummy Periodic Self Ping - Check for Grass"] = {
294395,
},
["Hydrophile"] = {
294396,
},
["[DNT] Dummy Periodic"] = {
294397,
},
["Enchants - Weapon - Fist - LIA"] = {
294400,
},
["Discordant Barrage"] = {
294401,
294402,
294405,
},
["Terminus Orb"] = {
294410,
},
["G99.99 Landshark"] = {
294420,
302861,
},
["Enchants - Weapon - Axe - LIA"] = {
294421,
},
["Bloating Fodder"] = {
294422,
298372,
},
["Bloating Fodder Burst"] = {
294423,
},
["Dragging Bloodeyes"] = {
294425,
294474,
},
["Summon Worgen"] = {
294426,
301798,
},
["Kill Credit: Ma'haat Arm Open"] = {
294427,
},
["Enchants - Weapon - Mace - LIA"] = {
294428,
},
["Regrowing - Visual"] = {
294429,
},
["NPC Interact Aura"] = {
294433,
425841,
},
["Jury - Mumble Loop - Aura - Sound Only"] = {
294435,
},
["Burning Cosmetic"] = {
294436,
},
["Flame Belch"] = {
294438,
},
["The Vicious Murderer"] = {
294440,
},
["Schleimphage 2 Fed"] = {
294442,
},
["Schleimphage 3 Fed"] = {
294443,
},
["Schleimphage 4 Fed"] = {
294445,
},
["Judge - Gavel"] = {
294446,
},
["Wolf Approach"] = {
294450,
},
["Call Spiders"] = {
294454,
294460,
},
["Threat Detected"] = {
294455,
294739,
294740,
401078,
},
["Barbed Netting"] = {
294456,
},
["Desynchronize"] = {
294458,
294478,
362313,
},
["Being Dragged"] = {
294461,
317436,
},
["Diving Deterioration"] = {
294462,
},
["Loot 1"] = {
294463,
},
["Loot 2"] = {
294464,
},
["Loot 3"] = {
294465,
},
["Loot 4"] = {
294466,
},
["Rupert Leaving"] = {
294476,
},
["Detached Thought"] = {
294477,
294483,
},
["Sawblade Equipped"] = {
294486,
294703,
},
["Target Available"] = {
294489,
294490,
344516,
},
["Phased Sand"] = {
294493,
},
["Fight Start - Sound Only"] = {
294494,
},
["Uproar"] = {
294497,
294498,
391572,
},
["Steal Time"] = {
294499,
294500,
294502,
},
["Summon Hoplings"] = {
294501,
},
["Pooled Corruption"] = {
294503,
294504,
},
["Nature's Flames"] = {
294509,
294581,
294583,
294866,
},
["Throw Melons"] = {
294511,
},
["Summon Vendor"] = {
294512,
},
["Cancel NRG-100 Auras"] = {
294513,
},
["Dark Tear"] = {
294515,
299615,
473023,
473629,
473631,
},
["Erupting Nightmare"] = {
294516,
},
["Phasing Roar"] = {
294517,
},
["[DNT] Chained"] = {
294520,
294521,
326527,
326529,
342630,
},
["Ensemble: Brawler's Garb"] = {
294522,
294523,
},
["[DNT] Ball Visual"] = {
294524,
},
["Obsidian Reinforcement"] = {
294525,
},
["Alliance Horse"] = {
294529,
296275,
},
["Creeping Hex"] = {
294530,
},
["Soulblast Nova"] = {
294533,
},
["PvP Rune Rejuv Visual"] = {
294534,
},
["Reforged Essence"] = {
294536,
},
["Movement Aura - Cancelled When Player Moves"] = {
294538,
},
["Movement Aura - Cancelled When Player STOPS Moving"] = {
294539,
},
["\"Non-Toxic\" Lubricant"] = {
294540,
},
["Chase!"] = {
294543,
},
["Tough!"] = {
294544,
},
["Frenzy!"] = {
294546,
375359,
},
["Begin Movement Reminders"] = {
294547,
},
["Furnace Flames"] = {
294549,
294557,
297854,
301299,
301876,
},
["Spanner Storm"] = {
294554,
294556,
294558,
294559,
},
["Maintain: Ebonhorn"] = {
294555,
},
["[DNT] Hatchling Daily Tracking Quest"] = {
294560,
},
["Dowsing Rod"] = {
294562,
344590,
348708,
},
["Mind Enhancement"] = {
294565,
},
["PvP Rune Cooldown Reset Visual"] = {
294566,
},
["Mylune's Rejuvenating Presence"] = {
294567,
},
["Beastlord's Irontusk"] = {
294568,
},
["Beastlord's Warwolf"] = {
294569,
},
["Day One"] = {
294570,
},
["Consuming Splash"] = {
294573,
},
["Portal Room Controller"] = {
294574,
},
["Riftwalk"] = {
294575,
294596,
294612,
294614,
344157,
347617,
347618,
347619,
347620,
350397,
360808,
360810,
1256011,
1269641,
},
["Obleron Spikes"] = {
294578,
298363,
298379,
303842,
347944,
352102,
},
["Hati Jump"] = {
294580,
},
["Charged Lick"] = {
294582,
},
["Backfired!"] = {
294585,
},
["\"The Stuff Dreams Are Made Of\" Clean Up"] = {
294586,
},
["Obleron Spikes x2"] = {
294587,
},
["Obleron Spikes x3"] = {
294588,
},
["Boiling Cauldron Cosmetic - Zandalar"] = {
294589,
},
["Obleron Winds"] = {
294592,
298368,
298381,
303844,
347945,
358020,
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
303845,
347946,
},
["Electrical Fire"] = {
294599,
294613,
298355,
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
303847,
347947,
},
["Obleron Ephemera x2"] = {
294603,
},
["Obleron Ephemera x3"] = {
294604,
},
["[DNT] Hold Spear"] = {
294605,
},
["Altering"] = {
294606,
},
["Death Pool"] = {
294607,
294608,
294618,
294647,
295007,
298681,
308159,
},
["Obleron Venom"] = {
294609,
298365,
298380,
303843,
347948,
358015,
},
["Obleron Venom x2"] = {
294610,
},
["Obleron Venom x3"] = {
294611,
},
["Blood Cosmetic"] = {
294615,
327480,
},
["Altering - TEST SPELL"] = {
294616,
},
["Teleport from Neltharion's Lair (HoA Scenario)"] = {
294621,
295059,
},
["Brawler's Coastal Healing Potion"] = {
294622,
},
["Create Consumable"] = {
294624,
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
["Summon Guardian - Avatar of Bloodshed"] = {
294628,
},
["Summon Guardian - Avatar of the Bloodguard"] = {
294629,
},
["Summon Guardian - Avatar of Oblivion"] = {
294630,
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
["Phase: Guards Pre-Rescue"] = {
294635,
},
["Phase: Guards Post-Rescue"] = {
294636,
347639,
},
["Crimson Crush"] = {
294637,
},
["Cosmetic - Custom Spell 01 Loop Aura"] = {
294641,
},
["Sanguine Bolt"] = {
294643,
},
["Summon Junkdredge Scavenger"] = {
294644,
},
["Brute Prepared"] = {
294646,
},
["Quivering Claws"] = {
294652,
},
["Arachnoid Harverster - Taunt"] = {
294654,
},
["[DNT] Completion Conversation"] = {
294656,
},
["Spider Zappped"] = {
294661,
},
["Spider Zap"] = {
294664,
294679,
},
["Commendation of the Arakkoa Outcasts"] = {
294666,
},
["Hardened Azerite"] = {
294668,
294685,
294687,
294688,
294689,
295883,
298082,
298083,
},
["Commendation of the Order of the Awakened"] = {
294671,
},
["Tame Hati"] = {
294672,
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
["Boiling Cauldron Cosmetic - Kul Tiras"] = {
294682,
},
["Radiant Growth"] = {
294683,
},
["Cosmetic - Cauldron Fixed - Kul Tiras"] = {
294684,
},
["Game Object Force Cast"] = {
294690,
},
["Summoning Goldrinn"] = {
294691,
},
["Make Clean Murloc Sock"] = {
294692,
},
["Shrine of Gonk"] = {
294694,
},
["Wanderer's Blessing"] = {
294695,
},
["Shrine of Akunda"] = {
294696,
},
["Shrine of Bwonsamdi"] = {
294697,
},
["Shrine of Kimbul"] = {
294698,
},
["Shrine of Krag'wa"] = {
294699,
},
["Shrine of Pa'ku"] = {
294700,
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
["Vital Aegis"] = {
294706,
},
["Fetching Conch"] = {
294708,
},
["Frost Mark"] = {
294711,
295284,
302588,
},
["8.2 Junkyard Dungeon - Damaged Bot Comsetics"] = {
294713,
},
["Flatulent Fish"] = {
294714,
295297,
},
["Toxic Brand"] = {
294715,
295285,
302589,
},
["Nest"] = {
294716,
366625,
367446,
},
["Fart"] = {
294717,
},
["Infuse Heart of Azeroth"] = {
294718,
300948,
},
["Bottled Enigma"] = {
294719,
294720,
356916,
356917,
},
["Can Use Turtle Shell"] = {
294721,
},
["Glittering Sidearm"] = {
294722,
},
["Counterfeit Coin"] = {
294723,
},
["[DNT] Empowering"] = {
294725,
315648,
315658,
315732,
},
["Chimeric Marks"] = {
294726,
294733,
294734,
294735,
},
["Interact  (Summon Hand of Navarrogg Vehicle)"] = {
294727,
},
["Convert the Worthy"] = {
294728,
},
["Hand of Navarrogg"] = {
294729,
},
["Ride Vehicle - Hand of Navarrogg"] = {
294730,
},
["Queue for Heroic Battle of Stromgarde"] = {
294731,
300241,
},
["Particularly Dense Rock"] = {
294732,
},
["Battery Power"] = {
294744,
},
["Crippling Chop"] = {
294745,
},
["Maw - Override Spell Power by AP"] = {
294747,
297099,
},
["Notorious Combatant's Plate Boots"] = {
294748,
294749,
294750,
},
["Notorious Combatant's Plate Gauntlets"] = {
294751,
294752,
294753,
},
["Notorious Combatant's Plate Greaves"] = {
294754,
294755,
294756,
},
["Notorious Combatant's Shield"] = {
294757,
294758,
294759,
},
["Notorious Combatant's Plate Waistguard"] = {
294760,
294761,
294762,
},
["Notorious Combatant's Plate Armguards"] = {
294763,
294764,
294765,
},
["Notorious Combatant's Cutlass"] = {
294766,
294767,
294768,
},
["Notorious Combatant's Deckpounder"] = {
294769,
294770,
294771,
},
["Notorious Combatant's Spellblade"] = {
294772,
294773,
294774,
},
["Notorious Combatant's Shanker"] = {
294775,
294776,
294777,
},
["Notorious Combatant's Polearm"] = {
294778,
294779,
294780,
},
["Notorious Combatant's Sorcerous Scepter"] = {
294781,
294782,
294783,
},
["Notorious Combatant's Discombobulator"] = {
294784,
294785,
294786,
},
["Notorious Combatant's Stormsteel Destroyer"] = {
294787,
294788,
294789,
},
["Notorious Combatant's Etched Vessel"] = {
294790,
294791,
294792,
},
["Notorious Combatant's Intuitive Staff"] = {
294793,
294794,
294795,
},
["Notorious Combatant's Leather Treads"] = {
294796,
294797,
294798,
},
["Notorious Combatant's Leather Gauntlets"] = {
294799,
294800,
294801,
},
["Notorious Combatant's Leather Leggings"] = {
294802,
294803,
294804,
},
["Notorious Combatant's Leather Waistguard"] = {
294805,
294806,
294807,
},
["Notorious Combatant's Leather Armguards"] = {
294808,
294809,
294810,
},
["Notorious Combatant's Mail Treads"] = {
294811,
294812,
294813,
},
["Notorious Combatant's Mail Gauntlets"] = {
294814,
294815,
294816,
},
["Notorious Combatant's Mail Leggings"] = {
294817,
294818,
294819,
},
["Notorious Combatant's Mail Waistguard"] = {
294820,
294821,
294822,
},
["Notorious Combatant's Mail Armguards"] = {
294823,
294824,
294825,
},
["Notorious Combatant's Bow"] = {
294826,
294827,
294828,
},
["Notorious Combatant's Satin Cloak"] = {
294829,
294830,
294831,
},
["Notorious Combatant's Satin Boots"] = {
294832,
294833,
294834,
},
["Notorious Combatant's Satin Mittens"] = {
294835,
294836,
294837,
},
["Notorious Combatant's Satin Pants"] = {
294838,
294839,
294840,
},
["Notorious Combatant's Satin Belt"] = {
294841,
294842,
294843,
},
["Notorious Combatant's Satin Bracers"] = {
294844,
294845,
294846,
},
["Unstable Mixture"] = {
294847,
294856,
461756,
461760,
1246605,
},
["Earthen Shell"] = {
294849,
403681,
},
["Inconspicuous Plant"] = {
294850,
},
["Allies Called"] = {
294851,
},
["Silencer"] = {
294852,
},
["Activate Plant"] = {
294853,
},
["Blossom Blast"] = {
294855,
294860,
},
["Master of Calligraphy - Circle"] = {
294857,
},
["Master of Calligraphy - Square"] = {
294858,
},
["Master of Calligraphy - Triangle"] = {
294859,
},
["Kill Credit: Keep feeding!"] = {
294861,
},
["Oil Fountain"] = {
294863,
340274,
340275,
340277,
340278,
396451,
},
["One Ounce Slug"] = {
294864,
},
["Blistering Concoction"] = {
294872,
},
["[DNT] Summon Hatchling"] = {
294873,
317621,
},
["Lumber Mill Area Aura"] = {
294874,
},
["Tussel Tonks Arena Intro Conversation"] = {
294877,
301347,
306587,
},
["[DNT] Ping Direhorn: North"] = {
294878,
},
["Reset Last Aura Variable"] = {
294879,
},
["[DNT] Ping Direhorn: Central"] = {
294880,
},
["[DNT] Ping Direhorn: South"] = {
294881,
},
["[DNT] Digging"] = {
294883,
294885,
374521,
398733,
441900,
1304194,
},
["Gyro-Scrap"] = {
294884,
294890,
300159,
300160,
},
["Annoyingly-Loud Murloc Horn"] = {
294886,
},
["Glutton's Kerchief"] = {
294887,
294888,
294889,
294891,
},
["Malfunction Sparks"] = {
294892,
294894,
294896,
300156,
},
["Force Blaster"] = {
294897,
},
["Contribute Spare Parts (25) - Drill Rig 2"] = {
294898,
},
["Contribute Energy Cell (1) - Drill Rig 2"] = {
294899,
},
["Construction Window: Drill Rig 2"] = {
294900,
},
["Serrated Blades"] = {
294901,
1246225,
},
["Activate Hedge"] = {
294905,
},
["Sphere of Suppression"] = {
294906,
294907,
294908,
294909,
294910,
294912,
294919,
294920,
294922,
298292,
298418,
298419,
298420,
300012,
300013,
},
["[DNT] Interact Aura"] = {
294921,
},
["Hati"] = {
294923,
},
["Enchants - Weapon - Glaive - LIA"] = {
294924,
},
["Anima of Death"] = {
294926,
294945,
294946,
295306,
295307,
300002,
300003,
},
["Weighted Shot"] = {
294927,
},
["Blazing Chomp"] = {
294929,
294961,
},
["Unstable Manapearl"] = {
294930,
294935,
294965,
294979,
295003,
295004,
},
["Kvaldir"] = {
294937,
294973,
},
["[DNT] Ping Direhorn: Flower Nearby"] = {
294938,
},
["TEST - Altering (DNT)"] = {
294948,
},
["Juiced"] = {
294949,
},
["Drop Energy Cell"] = {
294950,
294952,
},
["Aggro Radius Aura"] = {
294953,
},
["Peer-less"] = {
294955,
},
["Attach Gamma Wire"] = {
294958,
},
["Pulling Gamma Wire"] = {
294959,
},
["Anima of Life"] = {
294964,
294966,
294969,
294970,
294972,
300004,
300005,
302847,
},
["Smelly Pile of Gloop"] = {
294967,
},
["Enchants - Weapon - Polearm - LIA"] = {
294968,
},
["[DNT] Validated Event Send"] = {
294971,
295096,
302818,
321027,
321030,
},
["Fleeing"] = {
294974,
388103,
465224,
},
["Fleeing Blocker"] = {
294975,
},
["Near Slime"] = {
294976,
},
["Take My Stuff"] = {
294978,
},
["Drop Empty Energy Cell"] = {
294981,
294983,
},
["Submersible Propulsion Device"] = {
294985,
},
["Jelly Jam"] = {
294986,
294994,
},
["Drop Spare Parts"] = {
294987,
294988,
},
["Scrappy"] = {
294989,
459533,
},
["Enchants - Weapon - Staff  - LIA"] = {
294992,
},
["The Crucible"] = {
294996,
},
["The Crucible End"] = {
294997,
},
["Eat Meat"] = {
294998,
},
["Bloody Cleaver"] = {
295008,
295009,
},
["Anims: Fly -> Swim"] = {
295010,
},
["Grind Meat"] = {
295013,
},
["Metalhead Disquise"] = {
295014,
},
["Apexis Focusing Shard"] = {
295017,
},
["Smelling Salts"] = {
295018,
},
["Azerite-Overloaded"] = {
295019,
299990,
},
["Staring"] = {
295022,
},
["Bush Burner 9000"] = {
295028,
295030,
},
["Naga"] = {
295031,
},
["Diesel Spray"] = {
295032,
295034,
295035,
},
["Blacksmith Cower"] = {
295033,
},
["[DNT] Pilot Boat"] = {
295036,
},
["Banner of the Burning Blade"] = {
295037,
},
["Carrying"] = {
295038,
317297,
339364,
365923,
365939,
365946,
},
["Summon Energized Fleetfoot"] = {
295039,
},
["Next Floor"] = {
295040,
305481,
305494,
305626,
321251,
321274,
321673,
321678,
323473,
326313,
326322,
326360,
326362,
326367,
326368,
326369,
326370,
326371,
326372,
326373,
326374,
326412,
326413,
326420,
326421,
326422,
326423,
326424,
326425,
326427,
326428,
326650,
326651,
327128,
327129,
327632,
327633,
327634,
327635,
327636,
327637,
327638,
327639,
327640,
327641,
327642,
327643,
327644,
327645,
327665,
327666,
327667,
327668,
327669,
327670,
327671,
327672,
327678,
327679,
327681,
327682,
327684,
327685,
327686,
327687,
327688,
327689,
327690,
327691,
329186,
329188,
329190,
329191,
329194,
329195,
329196,
329198,
329199,
331222,
333006,
333007,
333008,
341213,
341231,
341234,
341703,
341704,
341705,
341706,
341707,
341708,
342673,
344019,
344020,
344237,
344238,
344250,
344251,
344252,
344253,
344254,
344255,
344258,
344259,
344260,
344261,
344262,
344263,
344264,
344265,
344268,
344269,
344270,
344271,
344272,
344273,
344274,
344275,
344276,
344277,
344278,
344279,
344280,
344281,
344282,
344283,
344284,
344285,
344286,
344287,
344288,
344289,
344290,
344291,
344293,
344294,
344295,
344296,
344297,
344298,
344299,
344300,
344367,
344368,
344369,
344370,
344371,
344372,
344373,
344374,
344605,
344728,
344842,
348341,
348342,
348343,
348344,
348345,
348346,
348347,
348348,
348690,
348951,
348952,
350338,
350660,
352019,
352021,
352022,
352023,
352025,
352026,
352028,
352029,
352030,
352031,
352032,
352034,
352035,
352036,
352038,
352039,
352040,
352041,
352042,
352043,
352044,
352045,
352046,
352048,
357742,
359580,
359630,
359631,
359632,
359633,
359634,
359635,
361867,
361870,
361871,
361872,
361874,
361875,
361876,
361877,
362232,
362236,
362237,
362238,
362239,
362240,
362241,
362242,
362243,
362244,
362245,
362246,
362247,
362248,
362249,
362250,
362251,
362252,
362253,
362254,
362255,
362256,
362257,
362258,
363788,
367372,
},
["Repair Transport Beacon"] = {
295041,
},
["Fel-tainted Vessel"] = {
295042,
},
["Weapon 2"] = {
295043,
},
["Summon Hyper-Compressed Ocean"] = {
295044,
296238,
424067,
424071,
},
["Hyper-Compressed Ocean"] = {
295045,
},
["Touch of the Everlasting"] = {
295046,
295047,
295048,
295098,
295119,
295129,
295308,
298412,
298414,
298415,
298416,
299984,
299988,
},
["Heal Wound"] = {
295052,
296708,
302868,
391310,
},
["Deep in the Core - Deepholm Arrival Credit"] = {
295060,
295061,
},
["Magicked Dice"] = {
295062,
},
["Galaxy Brain"] = {
295064,
},
["Periodic Energy Gain"] = {
295065,
299956,
306936,
319661,
322803,
},
["Massive Phantasma"] = {
295067,
},
["Abundance of Phantasma"] = {
295068,
},
["Increased Phantasma"] = {
295070,
},
["Significant Phantasma"] = {
295071,
},
["Pouch of Phantasma"] = {
295072,
},
["Satchel of Phantasma"] = {
295073,
},
["Smash Pillar (DNT)"] = {
295074,
},
["Tesla Coil Visuals"] = {
295075,
},
["Phantasma Cloud"] = {
295080,
295081,
295083,
295085,
295095,
},
["Potion of Shaded Sight"] = {
295084,
},
["Ultimate Detainment"] = {
295086,
295089,
295100,
},
["[DNT] Ping Direhorn"] = {
295088,
295617,
},
["Thrash Spine"] = {
295090,
},
["[DNT] Ping Direhorn: Thrash Spine"] = {
295091,
},
["Clouded Thoughts"] = {
295092,
},
["Poen"] = {
295097,
},
["Punctured Darkness"] = {
295099,
},
["Commendation of Vol'jin's Headhunters"] = {
295101,
},
["Commendation of the Hand of the Prophet"] = {
295102,
},
["Slow Your Roll"] = {
295109,
295150,
},
["Artful Dodger"] = {
295110,
},
["[DNT] Flower"] = {
295111,
},
["Glittering Prizes"] = {
295112,
},
["Glittering Blade"] = {
295113,
},
["Lifeblood Shard"] = {
295114,
309562,
},
["Thumper Thump - Big Add"] = {
295115,
},
["Summon Big Worm"] = {
295116,
},
["Teleport to Orgrimmar Underhold"] = {
295121,
295122,
295300,
},
["Mrrl is Near"] = {
295124,
},
["Summon Mrrl"] = {
295125,
},
["Shrink and regrow (5 seconds)"] = {
295126,
},
["Steady Nerves"] = {
295127,
},
["Neutralize Threat"] = {
295128,
295130,
},
["Dredged Vitality"] = {
295131,
295134,
},
["Scouring Wake"] = {
295133,
295141,
},
["[DNT] Fire Bow at Target"] = {
295135,
},
["Overwhelming Barrage"] = {
295138,
295144,
295159,
296551,
298122,
298484,
},
["Obsidian Effigy"] = {
295139,
},
["Corruption State"] = {
295140,
},
["Shield Bangle"] = {
295145,
},
["Enchant Golem Ritual Buff (DNT)"] = {
295146,
},
["Reflective Armor"] = {
295147,
},
["DNT- Repair Transport Relay"] = {
295148,
},
["Beyond Death"] = {
295149,
},
["Shopkeeper Assisted"] = {
295152,
},
["Oil Spew"] = {
295153,
295172,
},
["Deepstrider"] = {
295154,
295167,
295221,
},
["Worldvein Resonance"] = {
295160,
295186,
295206,
295208,
295209,
295210,
298606,
298607,
298609,
298611,
298628,
299334,
313310,
},
["Pervasive Shock"] = {
295161,
},
["Fear Realm"] = {
295173,
},
["Void Embrace"] = {
295174,
1253234,
1253238,
},
["Spiteful Binding"] = {
295175,
295178,
},
["Void Backlash"] = {
295176,
432805,
},
["Oil Pool"] = {
295177,
},
["Removing Harpoon"] = {
295180,
},
["Ignite Oil"] = {
295181,
},
["Hacking Nullifier Relay"] = {
295184,
},
["Mawrat Harness"] = {
295185,
295187,
295190,
342780,
},
["Construction Window: Flame Turret 2"] = {
295191,
},
["Construction Window: Flame Turret 3"] = {
295192,
},
["Undying Pact"] = {
295193,
295198,
295199,
295245,
295608,
295638,
},
["Construction Window: Flame Turret 4"] = {
295194,
},
["Construction Window: Flame Turret 5"] = {
295195,
},
["Construction Window: Flame Turret 6"] = {
295196,
},
["Construction Window: Flame Turret 7"] = {
295197,
},
["Contribute Currency (100) - Flame Turret 2"] = {
295200,
},
["Contribute Currency (100) - Flame Turret 3"] = {
295201,
},
["Contribute Currency (100) - Flame Turret 4"] = {
295202,
},
["Contribute Currency (100) - Flame Turret 5"] = {
295203,
},
["Contribute Currency (100) - Flame Turret 6 [DNT]"] = {
295204,
},
["Contribute Currency (100) - Flame Turret 7 [DNT]"] = {
295205,
},
["Nullifier Transport Relay"] = {
295207,
},
["Murloc Terrorizing"] = {
295218,
},
["Dive Through Barrier"] = {
295224,
295237,
},
["_JKL - Aura Stacking Test"] = {
295227,
},
["Spider Tank Tesla Coil Visuals"] = {
295230,
},
["_JKL - Aura Stacking Test - Summon"] = {
295232,
},
["_JKL - Aura Stacking Test - Button"] = {
295233,
},
["Crippling Wound"] = {
295242,
},
["I'm a Conch"] = {
295247,
},
["Delirium Realm"] = {
295249,
},
["Essence of the Focusing Iris"] = {
295253,
298618,
298620,
298621,
298623,
},
["Drowning Tide"] = {
295254,
295257,
295279,
295280,
},
["[DNT] Training"] = {
295255,
295256,
342539,
342542,
382105,
382107,
},
["Focused Azerite Beam"] = {
295258,
295261,
295262,
295263,
295264,
295272,
295273,
299336,
299338,
299564,
},
["Deactivated Beastbot"] = {
295259,
},
["Activate Beastbot"] = {
295265,
295266,
298600,
},
["Buff"] = {
295267,
},
["Amniotic Fluid"] = {
295274,
},
["[DNT] Ping Direhorn: Accept"] = {
295275,
},
["Amniotic Eruption"] = {
295276,
298459,
},
["Torcali's Boon"] = {
295286,
},
["Foul Manifestation"] = {
295287,
},
["Rustbolt Kegerator"] = {
295288,
},
["Scrap Grenade"] = {
295290,
295294,
295302,
298094,
298095,
299109,
299525,
299534,
},
["Conch Drop"] = {
295292,
},
["Purification Protocol"] = {
295293,
295305,
295310,
295317,
295333,
295351,
295363,
299316,
299317,
299318,
299320,
299343,
299346,
349954,
},
["Cancel Movie"] = {
295314,
449532,
453781,
1214020,
1217776,
1310045,
},
["Tesla Coil Beam Cosmetic (C to A)"] = {
295316,
295326,
},
["Void Flame"] = {
295318,
},
["Ascending"] = {
295319,
468245,
468248,
},
["Tesla Coil Beam Cosmetic (A to B)"] = {
295321,
},
["Kill Credit: Brinestone Shards collected"] = {
295322,
},
["Shattered Psyche"] = {
295327,
308340,
344662,
344663,
344664,
391090,
391092,
},
["[DNT] Ascension"] = {
295329,
},
["Teleport to Scarlet Halls"] = {
295330,
449426,
},
["Book and Pen Visual"] = {
295331,
},
["Crushing Reverberation"] = {
295332,
300817,
304829,
},
["Dark Beyond"] = {
295335,
298192,
},
["Small Tesla Coil Cosmetic Zap"] = {
295340,
},
["Summon Guardian - Bloodshed Recorder"] = {
295344,
},
["Maintained Summon Guardian - Bloodshed Recorder"] = {
295345,
},
["Overflowing Chill"] = {
295348,
295415,
},
["Throw Trash"] = {
295359,
298485,
298491,
300525,
300547,
300560,
303221,
316690,
324127,
324129,
324147,
324150,
472555,
472576,
472578,
},
["Cancel All Phases (Encounter Reset)"] = {
295361,
},
["Beastbot Powerpack"] = {
295362,
},
["Concentrated Flame"] = {
295368,
295373,
295374,
295375,
295376,
295377,
295378,
295379,
295380,
295384,
299349,
299353,
302564,
},
["Ironclad Frostclaw"] = {
295386,
},
["Bloodflank Charger"] = {
295387,
},
["[DNT] Ritual Participation"] = {
295388,
295406,
296717,
},
["[DNT] Credit - Ritual of Ascension"] = {
295389,
},
["Oblivion Spear"] = {
295391,
295392,
295393,
295394,
295395,
},
["Brush With Death - Scene Complete/Canceled (DNT)"] = {
295400,
},
["Unagi Skewer"] = {
295402,
303788,
},
["Earth Shield Impact"] = {
295407,
},
["Insidious Gift"] = {
295408,
295501,
295504,
295505,
295508,
295513,
297572,
},
["Mariner's Ward"] = {
295411,
295423,
296456,
},
["Overflowing Venom"] = {
295417,
295421,
},
["Teleport: Gol Koval"] = {
295424,
},
["Inky Emergence"] = {
295426,
295448,
295581,
295591,
296249,
296298,
296318,
296319,
296332,
296333,
296343,
296345,
296346,
296347,
296349,
296358,
296359,
296361,
296362,
296363,
296364,
296366,
296367,
296368,
296369,
296373,
296860,
},
["Unbound Anguish"] = {
295427,
295428,
295866,
},
["Ephemeral Vigor"] = {
295430,
295431,
},
["WrenchBot Detector"] = {
295434,
},
["Retrieving Harpoon"] = {
295435,
},
["Indiscriminate Consumption"] = {
295440,
295962,
297668,
},
["Mind Tether"] = {
295444,
295480,
295495,
295498,
295537,
295539,
295550,
295642,
},
["Phantom Pain"] = {
295446,
295450,
295527,
296154,
467941,
468019,
},
["Ensemble: Amaranthine Path Armor"] = {
295447,
},
["Pack Form"] = {
295449,
},
["Miju - Blood Bolt Cosmetic - Rune 01 (DNT)"] = {
295451,
},
["Miju - Blood Bolt Cosmetic - Rune 02 (DNT)"] = {
295452,
},
["Miju - Blood Bolt Cosmetic - Rune 03 (DNT)"] = {
295453,
},
["Miju - Blood Bolt Cosmetic - Rune 04 (DNT)"] = {
295454,
},
["Helpful NPCs Pt 2"] = {
295455,
},
["Contribute Energy Cell (1) - Reclamation Device"] = {
295456,
},
["Damage Self 25%"] = {
295457,
},
["A Test of Quills - Rune 02 Active Cosmetic (DNT)"] = {
295460,
},
["A Test of Quills - Rune 03 Active Cosmetic (DNT)"] = {
295461,
},
["A Test of Quills - Rune 04 Active Cosmetic (DNT)"] = {
295462,
},
["[DNT] Ping Direhorn: Milestone Complete"] = {
295463,
},
["Ensemble: Chainmail of the Timeless Hunt"] = {
295464,
},
["[DNT] Grant Rep + Flag Tracking Quest"] = {
295466,
},
["Tarragrue Cosmetic"] = {
295467,
},
["Cancel Golem Ritual Aura (DNT)"] = {
295468,
},
["King of the Mountain"] = {
295470,
},
["Ensemble: Restless Dreambound Battlegear"] = {
295471,
},
["Mod Scale 40%"] = {
295472,
},
["Mod Scale -30%"] = {
295473,
295565,
},
["A Test of Quills - Kill Credit Aura - Rune Cosmetics (DNT)"] = {
295474,
295476,
},
["Mod Scale 35%"] = {
295475,
295564,
},
["[DNT] Juvenile Growth Bar"] = {
295477,
},
["Clear Hearthstone Cooldown"] = {
295478,
},
["A Test of Quills - Boss Kill Credit"] = {
295481,
},
["Golem Destroyed (DNT)"] = {
295483,
},
["A Test of Quills - Spawn Avatar of the Bloodguard (DNT)"] = {
295485,
},
["A Test of Quills - Spawn Avatar of Oblivion (DNT)"] = {
295489,
},
["A Test of Quills - Spawn Avatar of Bloodshed (DNT)"] = {
295490,
},
["A Test of Quills - Spawn Avatar of Sacrifice (DNT)"] = {
295491,
},
["Summon Avatar - Bloodguard (DNT)"] = {
295494,
},
["Golem Turns Evil (DNT)"] = {
295502,
},
["Heal Mak"] = {
295514,
},
["Relearn Engineering Quests - Tool of the Trade (DNT)"] = {
295515,
},
["Relearn Inscription Quests - Tool of the Trade (DNT)"] = {
295516,
},
["Climbing the Tower"] = {
295518,
305167,
320688,
320967,
},
["Hati Wipe"] = {
295523,
},
["Powen"] = {
295549,
},
["Digging Through the Past - Zooey Inksprocket Place Book"] = {
295551,
},
["Spirit Stallion"] = {
295556,
},
["Safe Zone"] = {
295569,
353117,
370481,
370482,
},
["Sword + Shield Abilities"] = {
295572,
},
["Electrified Eggs"] = {
295578,
295585,
},
["Stage 2 Area Trigger End [DNT]"] = {
295588,
},
["Ensemble: Tranquil Spiritbind Regalia"] = {
295589,
},
["Stage 2 Area Trigger End Cancel [DNT]"] = {
295590,
},
["[DNT] Facing Straight"] = {
295592,
},
["[DNT] Facing Right"] = {
295593,
},
["[DNT] Facing Rear"] = {
295594,
},
["[DNT] Facing Left"] = {
295595,
},
["Mototender Egg Zap"] = {
295596,
},
["[DNT] Solar Beam at Beacon"] = {
295599,
},
["Begin Tutorial (DNT)"] = {
295600,
},
["Frostshock Bolts"] = {
295601,
},
["[DNT] Ping Statues"] = {
295603,
},
["Scene Witnessed"] = {
295605,
295911,
296286,
},
["Frost Bolt"] = {
295606,
295621,
295702,
295704,
295718,
303401,
303756,
432151,
442636,
455058,
},
["Deepcoral Pod"] = {
295610,
},
["Deepcoral Gas"] = {
295612,
},
["Deepcoral Bud"] = {
295614,
},
["Frostshock Bolt"] = {
295616,
295619,
295731,
},
["Anger of the Bloodfin"] = {
295625,
296415,
},
["Maw Chest"] = {
295627,
295628,
295629,
295630,
},
["Debug Chests"] = {
295631,
},
["Plunder"] = {
295637,
362928,
434747,
449066,
},
["Equip Shield"] = {
295646,
390587,
426047,
},
["Periodic - Update Zone Aura on Level Change"] = {
295648,
},
["Equip Belt"] = {
295649,
},
["Cancel Anger Stacks"] = {
295650,
295651,
},
["Increment"] = {
295652,
},
["Choose Sword or Staff (DNT)"] = {
295653,
},
["Aura of Mercy"] = {
295654,
295655,
},
["Receive Mace"] = {
295656,
},
["Receive Magical Staff"] = {
295657,
295659,
},
["Return to Area"] = {
295660,
},
["Equip Tabard"] = {
295661,
},
["Equip Gloves"] = {
295662,
},
["Create Haste Rune Buff Area Trigger"] = {
295663,
},
["Choose 3 Weapons"] = {
295665,
},
["N'Zoth's Burning Vision"] = {
295666,
300261,
305075,
},
["Draining Soul"] = {
295672,
300312,
307589,
},
["Receive Arcane Staff Delayed"] = {
295673,
},
["Receive Arcane Staff"] = {
295674,
},
["Create Plunder"] = {
295683,
},
["Receive Rifle  Delayed"] = {
295684,
},
["Receive Rifle"] = {
295685,
},
["Receive Wand Delayed"] = {
295686,
},
["Receive Wand"] = {
295687,
},
["Support Abilities"] = {
295688,
},
["Receive Axe  Delayed"] = {
295691,
},
["Receive Axe"] = {
295692,
},
["Shadowy Ghost Visual (Red)"] = {
295713,
},
["Bolted Steel"] = {
295716,
},
["Restrict Portal Travel"] = {
295721,
},
["Forge Unlocked"] = {
295726,
297321,
},
["Compressed Ocean Fishing"] = {
295727,
},
["Heart Forge"] = {
295728,
305161,
305229,
305230,
305231,
305232,
305233,
316858,
},
["Carrying Chest"] = {
295730,
296158,
310856,
326780,
326784,
},
["Golden Idol"] = {
295732,
},
["Removing Spear"] = {
295734,
295735,
404144,
},
["Fighting Style Switch"] = {
295739,
},
["Role Switch"] = {
295740,
},
["Empowered Null Barrier"] = {
295746,
300015,
300016,
},
["Null Dynamo"] = {
295747,
295748,
295844,
295845,
295846,
296000,
},
["Null Barrier"] = {
295749,
295750,
295842,
296061,
300018,
300020,
},
["Reef Rabies"] = {
295752,
},
["Daily Wrapper Tracking Quest"] = {
295753,
},
["Purifier's Flame"] = {
295754,
295755,
300707,
316599,
},
["Engine of Ceaseless Progress"] = {
295756,
295783,
295785,
295787,
295788,
295828,
295898,
295899,
295900,
295901,
295927,
299359,
299360,
299361,
299364,
},
["Flag Quest Complete: Jewel of the Tides (H) (55578) (DNT)"] = {
295757,
},
["Flag Quest Complete: Cracking the Surface (H) (55579) (DNT)"] = {
295758,
},
["Flag Quest Complete: High Prospect (H) (55580) (DNT)"] = {
295759,
},
["Flag Quest Complete: Sun-Speckled Dunes (A) (55581) (DNT)"] = {
295760,
},
["Flag Quest Complete: Not All That Glitters (A) (55582) (DNT)"] = {
295761,
},
["Engine of Haste"] = {
295762,
},
["Flag Quest Complete: Out With the Old (A) (55583) (DNT)"] = {
295763,
},
["Engine of Critical Strike"] = {
295764,
},
["Flag Quest Block: Shrine of Storms Block (A) (DNT)"] = {
295765,
},
["Engine of Mastery"] = {
295767,
},
["Flag Quest Block: Shrine of the Eventide Block (A) (DNT)"] = {
295768,
},
["Flag Quest Block: Shrine of the Sea Block (A) (DNT)"] = {
295770,
},
["Flag Quest Block: Shrine of the Dawning Block (H) (DNT)"] = {
295771,
},
["Flag Quest Block: Shrine of the Sands Block (H) (DNT)"] = {
295772,
},
["Flag Quest Block: Shrine of Nature Block (H) (DNT)"] = {
295774,
},
["Aqua Lance"] = {
295779,
295799,
295808,
},
["Start Duel Event"] = {
295780,
},
["Kyrian Prisoner - Visibility and Conversation"] = {
295782,
305478,
},
["Post TRC Conversation"] = {
295784,
},
["[DNT] Beam Tracker"] = {
295789,
},
["[DNT] Beam Tracker Cancel"] = {
295790,
},
["Inversion"] = {
295791,
304872,
394584,
396011,
},
["Alliance Introduction (DNT)"] = {
295792,
},
["Toss Chum"] = {
295793,
},
["Chum"] = {
295794,
296017,
300479,
377850,
},
["Venomous Blood"] = {
295796,
},
["[DNT] Beacon Participation"] = {
295797,
295798,
},
["Frozen Blood Energize"] = {
295800,
},
["Pre-Hide UI"] = {
295801,
},
["[DNT] Credit - Beacon 01"] = {
295802,
},
["Frozen Blood Power Burn"] = {
295803,
},
["Venomous Blood Energize"] = {
295804,
},
["Venomous Blood Power Burn"] = {
295805,
},
["Cancelled Cutscene, Trigger Everything"] = {
295806,
},
["Nimbus Pool"] = {
295809,
},
["Corroded Coilbearer Visual"] = {
295813,
},
["Psychotic Split"] = {
295814,
295815,
295817,
295819,
295821,
295829,
295831,
295908,
295909,
301068,
301106,
301112,
301113,
},
["Shocking Lightning"] = {
295818,
396313,
},
["Corroded Coilbot Visual"] = {
295820,
},
["Conductive Pulse"] = {
295822,
},
["Post Intro Conversation"] = {
295824,
315773,
317424,
317671,
318334,
318432,
},
["Arcing Current"] = {
295825,
298413,
298421,
303440,
303441,
305048,
305857,
307167,
307224,
448249,
456027,
},
["Light Brazier"] = {
295833,
338707,
338709,
},
["Condensed Life-Force"] = {
295834,
295836,
295837,
295838,
295839,
295892,
299312,
299313,
299314,
299315,
299354,
299357,
302352,
},
["Azerite Spike"] = {
295835,
295856,
302555,
},
["Guardian of Azeroth"] = {
295840,
295841,
295843,
295855,
299355,
299358,
300091,
300566,
302335,
302337,
303347,
303349,
},
["Post Grizzek Conversation"] = {
295847,
},
["[DNT] Credit - Beacon 02"] = {
295848,
},
["[DNT] Credit - Beacon"] = {
295849,
},
["Post Iggy Conversation"] = {
295853,
},
["Molted Shell"] = {
295858,
305066,
},
["Demolisher Speed"] = {
295859,
296979,
},
["Ghost Chains (DNT)"] = {
295864,
},
["Demolisher Weapons"] = {
295865,
304865,
},
["Azerite Explosive"] = {
295867,
295869,
295870,
},
["A Test of Quills - Update Interactions"] = {
295868,
},
["Escort Guard"] = {
295876,
},
["Summon Bag of Cloth (DNT)"] = {
295880,
},
["Risen Ghoul Self Dummy Passive"] = {
295881,
},
["Totem of Concealment"] = {
295885,
},
["Kyrian Escort - Visibility and Conversation"] = {
295886,
},
["Intro - Neri Go Home"] = {
295890,
},
["End Neri"] = {
295891,
},
["[DNT] Push Scarab Loot"] = {
295905,
},
["Ancient Tempest"] = {
295907,
295916,
295920,
295921,
296341,
296342,
300307,
},
["Play Scene Meet Other Faction (Horde)"] = {
295910,
},
["Ping Chromie"] = {
295913,
},
["[DNT] Emerge"] = {
295917,
296603,
315358,
317432,
410131,
455650,
1213245,
1314959,
1314992,
},
["Rats!"] = {
295929,
295930,
},
["Cancel Conversationl [DNT]"] = {
295936,
295937,
296494,
296496,
298342,
298464,
303676,
},
["Annihilation Ray"] = {
295939,
296043,
303246,
},
["Farseer's Lesson"] = {
295948,
},
["Glimmershell Fluid"] = {
295949,
},
["[DNT] Wave Event Participation"] = {
295955,
295956,
},
["[DNT] Credit - Seal the Tomb"] = {
295958,
},
["Cleanse Area"] = {
295960,
386635,
412601,
},
["Twilight Credit"] = {
295961,
296242,
},
["Crumbling Aegis"] = {
295963,
298391,
308204,
},
["Curious Miasma"] = {
295965,
295967,
298393,
308201,
},
["Killing Time - Begin Boss Fight (DNT)"] = {
295968,
},
["Protective Phantasma"] = {
295969,
295971,
},
["Destroy Tome"] = {
295970,
},
["Expedition Gyrocopter - Exit at Start"] = {
295972,
},
["Piercing Gaze of N'Zoth [DNT]"] = {
295975,
},
["Brush With Death - Scene Begin Setup (DNT)"] = {
295977,
},
["Echo of Azeroth"] = {
295978,
295980,
},
["Brush With Death - Client Scene Cover Spell (DNT)"] = {
295979,
},
["Remove Summon Aura [DNT]"] = {
295981,
},
["Welding"] = {
295982,
295984,
},
["Ground Crush"] = {
295985,
295988,
335549,
},
["Remove Taxi Aura [DNT]"] = {
295986,
},
["Tonk Screws"] = {
295989,
295990,
},
["Lumbering Might"] = {
295991,
355802,
},
["Starting [DNT]"] = {
295993,
},
["Kill Credit: Chum collected"] = {
295996,
},
["Crown of Obstinance"] = {
295997,
308203,
},
["Obstinance"] = {
295998,
},
["Caustic Delirium"] = {
295999,
296014,
296015,
},
["Expedition Gyro Copter - Exit at End"] = {
296002,
},
["Blessing of the Red Dragonflight"] = {
296008,
297204,
},
["Ride Taxi"] = {
296009,
447077,
463681,
463697,
},
["[DNT] Fire Effect"] = {
296010,
313235,
},
["Manic Dread"] = {
296012,
296018,
296021,
296022,
302504,
},
["[DNT] Fire Tracker"] = {
296013,
},
["[DNT] Ship Burned"] = {
296016,
296058,
},
["Seam Stress - Delormi Freed Phase Aura (DNT)"] = {
296020,
},
["Annihilation Pulse"] = {
296025,
},
["Rainy Weather"] = {
296026,
},
["Recharge Crystal"] = {
296027,
},
["Conqueror's Blitz"] = {
296033,
296438,
},
["Archon of Justice"] = {
296034,
296441,
},
["Invoke Armaments"] = {
296035,
296440,
},
["Guardian Shell"] = {
296036,
296038,
296104,
299542,
310425,
310442,
310443,
312130,
313001,
},
["Vanquishing Sweep"] = {
296040,
296437,
},
["Step 1 Move 1 (grudging)"] = {
296041,
},
["Step 1 Move 1 (Diplomatic) [DNT]"] = {
296044,
},
["Step 1 Move 1 (Prideful) [DNT]"] = {
296045,
},
["Step 1 Move 1 (Warning) [DNT]"] = {
296046,
},
["The Ever-Rising Tide"] = {
296050,
296059,
296062,
296065,
296067,
299514,
299515,
299516,
299517,
299523,
299878,
299879,
},
["Foundation of Justice"] = {
296053,
},
["Dark Pulse"] = {
296078,
296085,
303971,
303972,
303978,
328137,
437025,
437476,
437489,
437533,
441395,
441885,
},
["Wings of Justice"] = {
296079,
},
["Artifice of Time"] = {
296081,
296089,
296091,
296102,
296103,
299506,
299507,
299508,
299509,
299518,
299519,
299885,
299887,
},
["Refreshing Sweep"] = {
296082,
},
["[DNT] Speed Up"] = {
296083,
},
["Mind Fracture"] = {
296084,
},
["Learn Dual Wield"] = {
296088,
},
["[DNT] Summon Adds 01"] = {
296090,
},
["Resonance: Judicar's Perserverance"] = {
296092,
},
["Cosmetic - Nightmare Aura"] = {
296093,
},
["Standstill"] = {
296094,
299882,
299883,
},
["Redeem Spirit"] = {
296097,
},
["Summon Tortured Spirit"] = {
296099,
},
["Elise Starseeker's Attire"] = {
296100,
},
["Receive Tower Shield  Delayed"] = {
296107,
},
["Receive Tower Shield"] = {
296108,
},
["Pile of Flotsam"] = {
296110,
},
["Teleport to Mechagon (Prospectus Bay)"] = {
296111,
},
["Old Heavy Boot"] = {
296112,
296113,
},
["Boot Slap"] = {
296114,
},
["Sanity at Risk"] = {
296115,
},
["Reno Jackson Attire"] = {
296116,
},
["Powerful Foe - Visibility and Conversation"] = {
296117,
305479,
},
["Shade Boss 01 - Visibility and Conversation"] = {
296118,
},
["Teleport to Port of Zandalar (Mechagon Sub)"] = {
296119,
},
["Nature Cast (Omni)"] = {
296121,
420836,
},
["Tangled Fishing Net"] = {
296122,
296123,
},
["Emerald Empowerment"] = {
296126,
298161,
},
["Resonance: Judicar's Envelopment"] = {
296127,
},
["Enduring Sweep"] = {
296129,
},
["Resonance: Judicar's Mastery"] = {
296132,
},
["Crushing Wings"] = {
296133,
},
["Boss Spawn - Sound Only"] = {
296134,
319486,
319958,
319959,
319960,
344970,
},
["The Well of Existence"] = {
296136,
296138,
296184,
296192,
296193,
298305,
298346,
298348,
298349,
299524,
299526,
299527,
299528,
299530,
299935,
299936,
},
["Rare Metal Collector"] = {
296137,
},
["Defense Beam"] = {
296139,
},
["Tremorbeast Heart"] = {
296140,
347975,
},
["Knowledge of Mortality"] = {
296141,
},
["Osmenite Seam"] = {
296143,
296144,
296145,
},
["Osmenite Deposit"] = {
296147,
296148,
296149,
},
["Vent Blast"] = {
296150,
299957,
299960,
299961,
299962,
299994,
301079,
301083,
301084,
301087,
301094,
301096,
301098,
301099,
301104,
301107,
301110,
301115,
301116,
301118,
301120,
},
["Vengeful Spear"] = {
296151,
},
["Resonance: Imperator's Will"] = {
296152,
},
["Circle Test"] = {
296153,
},
["Speedy Spear"] = {
296156,
},
["Charging Spear"] = {
296157,
},
["Resonance: Imperator's Spite"] = {
296160,
},
["Healing Spear"] = {
296161,
},
["Pulling Seaweed"] = {
296164,
},
["Rare Metal Missile 3"] = {
296165,
},
["Hearthstone Tutorial Cooldown"] = {
296166,
},
["Seaweed Beam"] = {
296167,
},
["kramer test spell2 - crit buff"] = {
296168,
},
["Soul Spear"] = {
296170,
},
["Rare Metal (Spare Parts ) Missile 1"] = {
296171,
},
["General Trigger 17 to Dogs [DNT]"] = {
296173,
},
["Throw Berry"] = {
296174,
1249627,
1255235,
},
["Carry Barrel (Azerite) With Kneeling"] = {
296175,
},
["Disrupt Barrier"] = {
296176,
},
["Fire Charge"] = {
296177,
445209,
445210,
445211,
445214,
},
["Avoidant Charge"] = {
296179,
},
["Carry Azerite With Kneeling"] = {
296180,
},
["Shimmering Charge"] = {
296181,
},
["Resonance: Conqueror's Path"] = {
296183,
},
["Winnowing Charge"] = {
296185,
},
["Executor's Ferocity"] = {
296186,
},
["Rare Metal Missile 1"] = {
296187,
296311,
},
["Carry Bomb Pile With Kneeling"] = {
296188,
},
["Bisect Vitality"] = {
296190,
},
["Carry Kaja Colas With Kneeling"] = {
296191,
},
["Carry Engine (Iron Horde) With Kneeling"] = {
296194,
},
["Jetpack (No Flames)"] = {
296196,
},
["Jetpack (Only Flames)"] = {
296198,
},
["Cancel All Carry Auras"] = {
296205,
},
["Angel Scale Shimmer"] = {
296206,
},
["Seed of Eonar"] = {
296207,
296211,
296212,
299939,
299940,
305500,
},
["Heart Essence"] = {
296208,
298554,
},
["Blue Explode"] = {
296209,
},
["Sentry Bot"] = {
296215,
296218,
296219,
296227,
296443,
296445,
296446,
},
["Trigger Sentry Bot"] = {
296216,
296444,
},
["Orange Explode"] = {
296222,
},
["Vitality Conduit"] = {
296223,
296225,
296228,
296229,
296230,
296232,
296233,
299550,
299551,
299552,
299554,
299559,
299560,
299951,
299954,
299955,
299958,
299959,
303460,
303463,
303472,
304722,
314008,
314018,
314022,
},
["Green Explode"] = {
296224,
},
["Juice"] = {
296226,
},
["Vitality Conduit (unused)"] = {
296231,
},
["Color Hater Attacker Ping"] = {
296236,
},
["Color Hater Attack Player"] = {
296237,
},
["Uncompressed"] = {
296239,
},
["Hunter-Killer Crash"] = {
296244,
},
["Stormrune"] = {
296245,
},
["Collect Venom"] = {
296246,
},
["Drum (Zandalari)"] = {
296248,
},
["Teleport to Duskwood"] = {
296251,
},
["Deeplight Torch"] = {
296252,
},
["Severed Thread - Conversation 01 (DNT)"] = {
296253,
},
["Snapdragon Toxin"] = {
296254,
296897,
},
["A Brother's Help Push"] = {
296256,
},
["Opening Fear Realm"] = {
296257,
},
["Large Tesla Coils Area Trigger and Periodic"] = {
296258,
},
["Bloody Claws"] = {
296261,
296263,
385737,
},
["Purify Totem"] = {
296265,
},
["Severed Thread - Conversation 02 (DNT)"] = {
296268,
},
["Severed Thread - Conversation 03 (DNT)"] = {
296269,
},
["Mirror Charm"] = {
296271,
296273,
},
["Boss Zap"] = {
296272,
},
["Summon Pronk"] = {
296274,
},
["Resonance: Archon's Versatility"] = {
296277,
},
["Anti-Trespassing Teleport"] = {
296279,
},
["Infinite Archon"] = {
296280,
},
["Blazing Archon"] = {
296282,
},
["Summon Corrupted Elementals"] = {
296283,
296293,
296312,
},
["Durable Archon"] = {
296284,
},
["Summon Button"] = {
296285,
},
["Play Scene To Announce Boss Fight Start"] = {
296287,
},
["Furious Archon"] = {
296288,
},
["Rage Stacking"] = {
296289,
},
["Resonance: Archon's Flight"] = {
296290,
},
["Embrace of Justice"] = {
296291,
},
["Walloped"] = {
296297,
},
["Murloco's Marvelous Hat"] = {
296301,
296435,
},
["Learn Wands"] = {
296302,
},
["Hunter-Killer Arena Visual"] = {
296304,
},
["Prismatic Chip"] = {
296307,
},
["Eject!!"] = {
296308,
},
["Prismatic Soul"] = {
296309,
},
["Plundered Anima Cell"] = {
296316,
},
["Strive for Perfection"] = {
296320,
296321,
296322,
296324,
296330,
299367,
299369,
309447,
},
["Activate Omega Buster"] = {
296323,
},
["Vision of Perfection"] = {
296325,
296326,
296327,
296328,
297736,
297737,
297738,
297739,
297745,
297866,
297868,
297869,
298084,
298130,
299296,
299297,
299298,
299299,
299368,
299370,
302585,
302656,
302657,
303342,
303344,
303345,
304185,
},
["Cancel Anger"] = {
296329,
},
["Lunar Clarity"] = {
296334,
296475,
},
["Alert and Wary"] = {
296336,
},
["Large Tesla Coil - Nearby Player Visual"] = {
296339,
},
["Subjugate Spirit"] = {
296355,
},
["Howl of Fury"] = {
296356,
},
["Maintain Summon Guardian - Avatar of Sacrifice (DNT)"] = {
296357,
},
["Scouting the Palace"] = {
296360,
300994,
303749,
305280,
},
["Subjugate Essence"] = {
296365,
},
["Totem of Concealment Trigger [DNT]"] = {
296370,
},
["Subjugate Soul"] = {
296372,
296374,
},
["Maintain Summon Guardian - Avatar of Oblivion (DNT)"] = {
296376,
},
["Maintain Summon Guardian - Avatar of Bloodshed (DNT)"] = {
296377,
},
["Post Duel Conversation [DNT]"] = {
296378,
296689,
},
["Maintain Summon Guardian - Avatar of Bloodguard (DNT)"] = {
296379,
},
["Award PvP Participation Currency 500"] = {
296381,
},
["Large Tesla Coil Energy Bar"] = {
296382,
},
["Large Tesla Coil Energy Bar Charge"] = {
296384,
},
["Encrypted Radio Receiver"] = {
296386,
},
["Disposable Radio"] = {
296387,
},
["Electro-Stun Augmentation"] = {
296390,
},
["Play Exit RTC (horde) [DNT]"] = {
296394,
},
["Portal Siphon"] = {
296395,
296402,
296406,
},
["[DNT] Ship Burned Tracker"] = {
296397,
},
["[DNT] Check Ships"] = {
296403,
},
["[DNT] Raider Ships Participation"] = {
296404,
296405,
},
["[DNT] Credit - Raider Ships Burned"] = {
296407,
},
["Stormwraith"] = {
296408,
},
["Kill Credit - Visitor 3 - Clue"] = {
296409,
296519,
296520,
296521,
},
["Summon Sir Finley Mrrgglton"] = {
296410,
296411,
},
["Summon Bloodfin Sentry"] = {
296416,
},
["Arcanado"] = {
296419,
296421,
304068,
304070,
},
["Summon Bloodfin Hydromancer"] = {
296425,
},
["Arcanado Burst"] = {
296428,
296430,
296449,
304065,
304066,
304067,
},
["Making It Look Good"] = {
296429,
},
["Summon Crab"] = {
296431,
361043,
373504,
},
["Sickles"] = {
296436,
},
["Void Bath"] = {
296439,
},
["Energy Tether"] = {
296450,
330884,
330894,
},
["Ravenous Pursuit"] = {
296452,
402914,
403039,
426662,
426663,
},
["Vanish to Nothing"] = {
296454,
341907,
341918,
},
["Crushing"] = {
296458,
465374,
1231671,
},
["Squall Trap"] = {
296459,
296460,
296462,
296506,
296508,
296509,
300098,
},
["Greasemonkey Skysneaker - Player (Reverse Cast)"] = {
296461,
},
["Greasemonkey Skysneaker Ride"] = {
296463,
},
["Reinforcement Relay"] = {
296464,
299937,
301351,
302165,
302166,
302169,
302272,
303552,
303553,
303554,
},
["Teleport to Zuldazar Harbor (With Vehicle)"] = {
296466,
},
["Interact (Summon Greasemonkey Skysneaker)"] = {
296467,
},
["Shatter Coral"] = {
296470,
296471,
},
["[DNT] Growth Stages"] = {
296472,
},
["Heart's Empowerment"] = {
296483,
296764,
302907,
},
["High Priest's Legacy"] = {
296485,
313892,
},
["Binary Weather Alteration"] = {
296486,
296574,
},
["Ultimate Chooser"] = {
296493,
},
["Shadowblade's Legacy"] = {
296499,
313836,
},
["Highlord's Legacy"] = {
296502,
313843,
},
["Battlelord's Legacy"] = {
296503,
313857,
},
["Slayer's Legacy"] = {
296504,
313821,
},
["Deathlord's Legacy"] = {
296507,
313850,
},
["Creepy Crawler"] = {
296510,
},
["Tesla Coil"] = {
296511,
305038,
305040,
305041,
454912,
},
["Super Bomb 9000"] = {
296513,
},
["Mind Breach"] = {
296515,
},
["[DNT] Reality Boss FX"] = {
296516,
},
["Area Denial Bot Battery Life"] = {
296517,
},
["Hungering Claws"] = {
296525,
296593,
},
["Harpy Attack"] = {
296526,
},
["[DNT] Credit - Sun Prophet Epaphos"] = {
296527,
},
["Harpy Attack Teleport"] = {
296528,
},
["[DNT] Credit - Menepthah the Warbringer"] = {
296529,
},
["[DNT] Credit - Kames, Blade of the Dawn"] = {
296530,
},
["Health Reduction"] = {
296531,
},
["A.T.O.M.I.K. Mk. II Detonation"] = {
296533,
296541,
304719,
},
["Coral Growth"] = {
296534,
296554,
296555,
296556,
296569,
299584,
299689,
302858,
440424,
},
["[DNT] Credit - Minor Interact"] = {
296535,
316413,
},
["[DNT] Credit - Major Interact"] = {
296536,
316434,
},
["Standard Ghost Visual + FX"] = {
296538,
},
["Spiral Leaf Poison"] = {
296539,
},
["Consume Mind"] = {
296540,
},
["[DNT] Credit - Small Treasure"] = {
296542,
319591,
},
["[DNT] Credit - Large Treasure"] = {
296543,
},
["Tide Fist"] = {
296546,
296566,
},
["Cone Shell Armor"] = {
296547,
},
["Imp Despawn"] = {
296557,
},
["Clinging Static"] = {
296560,
},
["Taint Ground"] = {
296561,
},
["Power Shield"] = {
296571,
},
["Destroying Tumor Credit"] = {
296572,
},
["PvP Rune Rejuv Visual (New)"] = {
296579,
},
["Summon Rejuv Power Up"] = {
296580,
},
["PvP Rune Berserking Visual (New)"] = {
296582,
},
["PvP Rune Speed Visual (New)"] = {
296583,
},
["Summon Berserking Power Up"] = {
296584,
},
["Summon Speed Power Up"] = {
296585,
},
["PvP Rune Haste Visual (New)"] = {
296588,
},
["PvP Rune Defense Visual (New)"] = {
296589,
},
["Ready to Go"] = {
296590,
},
["Summon Haste Power Up"] = {
296591,
},
["Summon Defense Power Up"] = {
296592,
},
["Whaleshark Express"] = {
296594,
305379,
},
["BAWLD-371"] = {
296595,
296597,
},
["Master Key"] = {
296601,
1223075,
1237238,
},
["[DNT] Rumbling Earth"] = {
296604,
296619,
},
["Drum (Hobgoblin)"] = {
296605,
},
["Update Phases - The Stuff Dreams Are Made Of"] = {
296612,
297205,
303386,
313503,
},
["Cleansing Shards"] = {
296615,
},
["[DNT] Check Scorplings"] = {
296616,
},
["Cosmetic - Stand and Drink Breakable (Zandalari Bottle)"] = {
296617,
},
["Cancel Cleansing Shards Aura"] = {
296618,
},
["Gral Enters"] = {
296621,
},
["Fathom Hook"] = {
296623,
},
["Pierced"] = {
296624,
},
["[DNT] Ping Device"] = {
296628,
},
["Teleport to Mechagon (Horde Submarine)"] = {
296630,
},
["Enforcer Aura"] = {
296634,
},
["Assembling"] = {
296635,
298060,
299619,
307281,
358278,
359607,
359716,
360521,
366956,
370297,
370298,
370299,
401085,
405896,
471342,
1213755,
1213756,
1214328,
1214329,
1272083,
1272104,
},
["Destroying Statue Credit"] = {
296638,
},
["Pulling Vine"] = {
296639,
381850,
412032,
413970,
414125,
414226,
1288383,
},
["Runestone Missle"] = {
296640,
},
["Lasher Vine Beam"] = {
296642,
413987,
429600,
441534,
},
["Lasher Splats"] = {
296643,
414141,
430012,
1270904,
1271190,
},
["Time Displacement"] = {
296644,
299137,
299138,
299139,
299894,
},
["Deploy Area Denial Bot"] = {
296645,
302167,
304805,
304859,
304861,
},
["Boyancy"] = {
296648,
},
["Controlling Watcher"] = {
296649,
296652,
},
["Fading Away"] = {
296651,
},
["Upgrade (Fast)"] = {
296655,
},
["Upgrade (Slow)"] = {
296656,
},
["Interact (Ride Jetpack to Beach)"] = {
296657,
297451,
},
["Jetpack (With Flames)"] = {
296658,
},
["Cancel: Jetpack (With Flames)"] = {
296659,
},
["Rippling Wave"] = {
296662,
296671,
296688,
296913,
404819,
404821,
404829,
404830,
},
["Move Bar"] = {
296666,
},
["Towards Law"] = {
296667,
},
["Lurking Appendage"] = {
296669,
296670,
296674,
},
["Loyalist Post Duel Conversation [DNT]"] = {
296672,
},
["Stage 5 Area Trigger [DNT]"] = {
296675,
},
["Stage 5 Area Trigger Cancel [DNT]"] = {
296676,
},
["Teleport to Maelstrom"] = {
296681,
},
["Teleport Out of Maelstrom"] = {
296682,
},
["Resonance: Shattering Step"] = {
296683,
},
["Fiery Judgement"] = {
296684,
},
["Jetpack (With Flames - Cast From Vehicle)"] = {
296685,
1308407,
},
["Cancel: Jetpack (With Flames - Cast From Vehicle)"] = {
296686,
},
["Interact (Ride Jetpack to Submarine)"] = {
296690,
},
["Powerful Stomp"] = {
296691,
},
["Jailer Boss 02 - Visibility and Conversation"] = {
296694,
},
["Shade Boss 02 - Visibility and Conversation"] = {
296695,
},
["Reverberating Tremor"] = {
296698,
},
["Gale Buffet"] = {
296701,
304098,
},
["Holy Conflagration"] = {
296702,
},
["Separation of Power"] = {
296704,
296716,
},
["8.2 Junkyard Dungeon - Teleport Effect"] = {
296719,
},
["Interact  (Summon Keeper Disc)"] = {
296720,
},
["Keeper Disc"] = {
296721,
},
["Ride Vehicle - Keeper Disc"] = {
296722,
},
["[DNT] Solar Channel Omni"] = {
296723,
},
["Telonis' Prized Leather - Aggressive Faction (DNT)"] = {
296724,
},
["Barnacle Bash"] = {
296725,
},
["Cutting Coral"] = {
296726,
296752,
302534,
},
["[DNT] Solar Channel Directed"] = {
296727,
},
["Sheza's Prized Leather - Aggressive Faction (DNT)"] = {
296728,
},
["Venomous Eruption"] = {
296729,
296732,
1294656,
1294965,
1294968,
1294997,
},
["Teleport: Spire Peak"] = {
296730,
297103,
},
["Tesla Coil Defense System"] = {
296731,
},
["Heal Geomancer"] = {
296749,
},
["Disassemble fish"] = {
296750,
},
["Rise Above Your Limits"] = {
296755,
},
["Sanity Breaker"] = {
296756,
},
["Item Upgrade"] = {
296758,
297032,
306008,
306011,
306012,
},
["Suntouched Falcon"] = {
296759,
},
["Channel Heart"] = {
296760,
296761,
296763,
296765,
296766,
296776,
298076,
},
["Weighted Tendrils"] = {
296769,
296854,
296857,
296873,
},
["Play RTC: MOTHER, Magni and the Dragons"] = {
296771,
296772,
305261,
305262,
},
["Play RTC: Magni Celebration"] = {
296773,
296775,
305263,
305264,
},
["Arcane Conduit"] = {
296774,
297938,
301647,
301648,
},
["Wrath of the Sun King"] = {
296778,
321866,
},
["Chosen of the Sun King"] = {
296779,
},
["Invoke Yu'lon"] = {
296783,
},
["Summon Mechaspider - Test Drive"] = {
296787,
},
["Mechacycle Model W"] = {
296788,
304162,
},
["Cancel Mechaspider - Test Drive"] = {
296789,
},
["Inflatable Mount Shoes"] = {
296790,
296863,
299971,
301413,
},
["Chi-Ji's Favor"] = {
296793,
299726,
},
["Hope's Flame"] = {
296794,
426958,
429604,
429633,
436975,
},
["Queue"] = {
296796,
306470,
306471,
306473,
1305941,
1305942,
},
["Madness: Afraid of the Dark"] = {
296798,
},
["Gaze of the Zealous"] = {
296799,
},
["A.T.O.M.I.K. Entrapment Module"] = {
296801,
296803,
},
["Summon Chi-Ji"] = {
296802,
},
["Rakhamen Battle Standard"] = {
296804,
296808,
},
["Ramkahen Battle Standard"] = {
296806,
},
["Territorial Toxins"] = {
296807,
296812,
296836,
296853,
},
["Madness: Afraid of Death"] = {
296809,
},
["Titanic Forging - Check Demon Creator Range (DNT)"] = {
296811,
},
["Titanic Forging - Periodic Demon Creator Range Check (DNT)"] = {
296813,
},
["Blessing of the Crane"] = {
296814,
},
["Titanic Forging - Ping Despawn (DNT)"] = {
296816,
},
["Invoke Niuzao"] = {
296818,
296819,
296820,
},
["Emergency Brake"] = {
296825,
296826,
},
["[DNT] Sealing Tomb"] = {
296828,
},
["Reclamation Device Threat Aura"] = {
296830,
},
["Periodic Threat"] = {
296831,
},
["Maniacal Dogma"] = {
296833,
296834,
},
["Deadsoul"] = {
296835,
},
["Comfortable Rider's Barding"] = {
296837,
299293,
300027,
301411,
324735,
},
["Check Repair Cost (DNT)"] = {
296843,
},
["Gear Repaired"] = {
296845,
},
["Oppressive Aura"] = {
296846,
296847,
},
["Fanatical Verdict"] = {
296850,
296851,
296852,
},
["Max Speed"] = {
296855,
},
["Mechagon - Mechaspider Tracking Aura"] = {
296858,
},
["Remove a Stack of Mechagon- Mechaspider Tracking Aura"] = {
296859,
},
["Text Read"] = {
296862,
},
["Gazlowe's Hideout"] = {
296867,
},
["Accelerate Growth"] = {
296868,
},
["Kill Credit - Brake"] = {
296869,
},
["Overgrown Eruption"] = {
296870,
},
["Twilight Stasis"] = {
296871,
300648,
},
["Start Move Event [DNT]"] = {
296872,
},
["Summon Skaggit"] = {
296878,
296917,
299857,
},
["Summon Jack the Hammer"] = {
296879,
297554,
299859,
},
["Summon Greasemonkey Engineer 1"] = {
296880,
},
["Summon Greasemonkey Engineer 2"] = {
296881,
},
["Summon Greasemonkey Engineer 3"] = {
296882,
},
["Entered Vault"] = {
296883,
},
["Cosmetic - Attack1H (Target Parry)"] = {
296885,
1213247,
1253041,
},
["Personal Clone Desummon (DNT)"] = {
296889,
},
["Generic Ping Current Target (Same Creator)"] = {
296891,
},
["Generic Ping Current Target (Same Creator) - Throw Dynamite"] = {
296893,
},
["Unshackled Power"] = {
296894,
302465,
349918,
},
["Shell Game Chest Aura"] = {
296899,
},
["Place Wood Cover (DNT)"] = {
296919,
},
["About to Break"] = {
296921,
},
["Cosmetic - Reading Blueprint Breakable"] = {
296922,
},
["Open Growth Chambers"] = {
296923,
},
["Cosmetic - Using Microscope Breakable (Goblin Female)"] = {
296924,
},
["A.T.O.M.I.K. Razzle Dazzle"] = {
296925,
296927,
296928,
},
["Arcing Azerite"] = {
296930,
296938,
296939,
296940,
296941,
296942,
296943,
296944,
297229,
},
["[DNT] Test Set - Alliance Banner"] = {
296932,
},
["[DNT] Dragon Flight"] = {
296934,
},
["[DNT] Test Set - Alliance Accessory Right"] = {
296936,
},
["[DNT] Test Set - Alliance Accessory Left"] = {
296937,
},
["Generic Ping AOE 100 (Same Creator)"] = {
296945,
},
["Materialized Hologram"] = {
296946,
},
["[DNT] Test Set - Alliance Accessory Back"] = {
296948,
},
["[DNT] Test Set - Horde  Banner"] = {
296949,
},
["[DNT] Test Set - Horde Accessory Right"] = {
296950,
},
["[DNT] Test Set - Horde Accessory Left"] = {
296951,
},
["[DNT] Test Set - Horde Accessory Back"] = {
296953,
},
["[DNT] Test Set - Rogue Accessory Right"] = {
296960,
},
["Latent Arcana"] = {
296962,
296971,
305190,
},
["Conductive Ink"] = {
296963,
296964,
302491,
302565,
302597,
},
["Clear Shell Aura"] = {
296965,
},
["Empower Forge"] = {
296966,
296968,
296998,
296999,
297009,
300966,
301199,
301200,
304967,
304968,
422939,
},
["Harm Soul"] = {
296978,
},
["[DNT] Test Set - Rogue Accessory Back"] = {
296980,
},
["Toy"] = {
296982,
296989,
},
["Create Toy"] = {
296984,
},
["Toy in Mouth"] = {
296985,
300563,
},
["Summon Toy"] = {
296986,
},
["Take Toy"] = {
296991,
},
["[DNT] Ping Kirin Tor 1"] = {
296993,
},
["[DNT] Ping Kirin Tor 2"] = {
296994,
},
["[DNT] Ping Kirin Tor 3"] = {
296995,
},
["[DNT] Ping Kirin Tor BOSS"] = {
296996,
},
["[DNT] Test Set - Rogue  Banner"] = {
296997,
},
["[DNT] Test Set - Fishing Banner"] = {
297004,
},
["[DNT] Ping Sparring Targets"] = {
297005,
},
["Looking for Civilians"] = {
297006,
},
["[DNT] Ping Kalec 1"] = {
297008,
},
["Teleport to Silithus"] = {
297010,
297269,
297270,
301590,
301591,
316727,
321713,
321714,
},
["Go Elsewhere"] = {
297011,
},
["Devastated"] = {
297012,
313985,
1304948,
},
["Tether to Reality"] = {
297013,
},
["Packfather's Cry"] = {
297016,
},
["Broken Chain of Suffering"] = {
297022,
},
["Chain of Suffering"] = {
297023,
297036,
297038,
297104,
305188,
},
["Soul Echo"] = {
297024,
297025,
297026,
297028,
297031,
},
["Piercing Eye"] = {
297027,
},
["Battle Ring Robot Defeated Credit"] = {
297029,
297030,
},
["Death Orb"] = {
297041,
297046,
297047,
297111,
},
["Famine Evaluator And Snack Table"] = {
297048,
297105,
297106,
297107,
},
["Summon Stormlings"] = {
297049,
297062,
},
["Summon Stormling"] = {
297052,
304193,
389877,
},
["Start RP Event [DNT]"] = {
297055,
298338,
298344,
},
["Ivory Statue"] = {
297060,
},
["Eye of Theras"] = {
297061,
},
["Slen's  Elixir"] = {
297067,
},
["Create Power Core Schematics"] = {
297068,
},
["[DNT] Test Set - Fishing Accessory Back"] = {
297069,
},
["[DNT] Test Set - Fishing Accessory Right"] = {
297071,
},
["Suppress the Weak"] = {
297072,
297073,
297076,
},
["Fragrant Kakavia"] = {
297074,
297075,
297077,
},
["Mech-Dowel's \"Big Mech\""] = {
297078,
297079,
297080,
},
["Baked Port Tato"] = {
297081,
297082,
297083,
},
["Abyssal-Fried Rissole"] = {
297084,
297085,
297086,
},
["Bil'Tong"] = {
297087,
297088,
297089,
},
["Saddlechute"] = {
297090,
300031,
301409,
},
["[DNT] Test Set - Fishing Accessory Left"] = {
297094,
},
["[DNT] Test Set - Rogue Accessory Left"] = {
297101,
},
["[DNT] Blue Dragon"] = {
297102,
},
["Blood of the Enemy"] = {
297108,
297120,
297122,
297969,
297970,
297971,
298182,
298183,
298273,
298277,
299039,
},
["[DNT] Phase Shift"] = {
297109,
297112,
1239683,
1297368,
},
["Self Screen Shake"] = {
297110,
368230,
1275674,
1304446,
},
["Ward of Power"] = {
297113,
297306,
299178,
300551,
300828,
300829,
},
["[DNT] Green Dragon"] = {
297123,
},
["[DNT] Purple Dragon"] = {
297124,
},
["[DNT] Red Dragon"] = {
297125,
},
["[DNT] Ping Kalec 2"] = {
297129,
},
["Vengeful Frenzy"] = {
297131,
297138,
},
["Defensive Countermeasure"] = {
297133,
299428,
300996,
303941,
},
["[DNT] Ping Kalec 3"] = {
297136,
},
["[DNT] Test Set - No Banner"] = {
297141,
},
["[DNT] Test Set - No Accessory Back"] = {
297142,
},
["[DNT] Test Set - No Accessory Right"] = {
297143,
},
["[DNT] Test Set - No Accessory Left"] = {
297144,
},
["Spectator"] = {
297145,
299996,
299998,
299999,
300000,
},
["Blood-Soaked"] = {
297147,
297162,
297168,
297177,
297178,
298274,
298275,
},
["Packmother's Call"] = {
297149,
297151,
},
["Lights Empowerment"] = {
297150,
},
["Oblivion Strike"] = {
297153,
},
["Abandoned Charm"] = {
297154,
},
["Void Wand"] = {
297155,
},
["Junkheap Drifter"] = {
297157,
},
["Beasts of the Deep"] = {
297158,
},
["Construction Window: Drill Rig 3"] = {
297167,
},
["Floor Transition Effect"] = {
297170,
},
["Throw Sample"] = {
297171,
},
["Mind Nearly Lost"] = {
297173,
},
["Inversion Orb"] = {
297175,
297180,
297182,
297183,
297186,
297188,
297189,
297191,
},
["Mind Lost"] = {
297176,
302896,
316864,
316865,
319927,
322092,
474309,
},
["Contribute Spare Parts (25) - Drill Rig 3"] = {
297179,
},
["Wet Slap"] = {
297194,
430149,
},
["Emerald Flame"] = {
297195,
},
["Royal Retinue"] = {
297196,
},
["Barserver"] = {
297197,
},
["Exposed Azerite"] = {
297201,
297203,
297206,
},
["Volatile Incineration"] = {
297202,
297213,
297245,
313271,
},
["Bind the Faithless"] = {
297207,
297211,
297214,
297221,
297223,
297232,
297233,
},
["Collect Mind"] = {
297209,
},
["Summon Lesser Void Elemental"] = {
297215,
},
["Contribute Energy Cell (1) - Drill Rig 3"] = {
297216,
},
["Favor Might"] = {
297217,
},
["Favor Magic"] = {
297218,
},
["Mind Collected"] = {
297219,
},
["Twisted Lightning"] = {
297220,
},
["Tide Surge"] = {
297228,
297231,
297234,
297594,
},
["Gaseous Discharge"] = {
297230,
},
["[DNT] Charge Barrier"] = {
297235,
},
["Dark Kiss"] = {
297236,
297268,
297271,
},
["Endless Hunger Totem"] = {
297237,
},
["Regenerative Coral"] = {
297238,
302836,
302844,
302851,
302855,
},
["[DNT] Ping Barricade"] = {
297239,
},
["Mind Restored"] = {
297241,
305074,
313478,
},
["Horn Thrust"] = {
297242,
297418,
},
["Residual Gas"] = {
297244,
297252,
},
["Lost Mind is Collected"] = {
297247,
},
["[DNT] AI Cast Ping"] = {
297253,
},
["Lost Mind's Visage"] = {
297258,
297260,
},
["Aquatic Abjuration"] = {
297267,
},
["Luminescent Fluid"] = {
297273,
},
["Summon Luminescent Fluid"] = {
297274,
},
["Alexstrasza's Ritual"] = {
297275,
},
["Merithra's Ritual"] = {
297276,
},
["Kalecgos' Ritual"] = {
297277,
},
["Ebonhorn's Ritual"] = {
297278,
},
["Cancel Ritual Aura"] = {
297279,
},
["Powen Released"] = {
297280,
},
["Chromie's Ritual"] = {
297281,
},
["Sticky Seaweed"] = {
297282,
},
["Call of the Black Drake"] = {
297285,
},
["Evacuation Protocol"] = {
297286,
302460,
302493,
304218,
306465,
306466,
306552,
306553,
311020,
311036,
311042,
311043,
312522,
314000,
314916,
314917,
319828,
320174,
470828,
470830,
},
["Forge Attunement"] = {
297289,
},
["Lost Mind's View"] = {
297291,
},
["Thorned Shell"] = {
297292,
297304,
},
["Summon Admiral Garrick Guardian (DNT)"] = {
297295,
305596,
305660,
305661,
305749,
344382,
344383,
},
["Summon Rupert Guardian"] = {
297296,
298935,
},
["Summon Brok Guardian"] = {
297297,
297298,
},
["Refreshing Bolt"] = {
297303,
},
["Tidal Corruption"] = {
297307,
},
["Steal Vitality"] = {
297310,
1301641,
1301644,
},
["Void Buffet"] = {
297315,
},
["Push Conversation"] = {
297317,
},
["Zealous Outburst"] = {
297319,
297320,
297323,
},
["Violent Outburst"] = {
297325,
386477,
386478,
},
["[DNT] Flying Barriers"] = {
297328,
297329,
},
["Summon Sentries"] = {
297331,
},
["Oily Inferno"] = {
297339,
},
["Hurl Massive Stone"] = {
297340,
297341,
},
["[DNT] Summoned Vehicle"] = {
297342,
},
["Level 6 Aura"] = {
297343,
297474,
297507,
297604,
297634,
297675,
},
["Level 7 Aura"] = {
297344,
297475,
297508,
297605,
297635,
297676,
},
["Level 8 Aura"] = {
297345,
297476,
297509,
297606,
297636,
297677,
},
["Level 9 Aura"] = {
297346,
297478,
297510,
297607,
297637,
297678,
},
["Level 10 Aura"] = {
297347,
297479,
297511,
297608,
297638,
297679,
},
["Level 11 Aura"] = {
297348,
297480,
297513,
297609,
297639,
297680,
},
["Level 12 Aura"] = {
297349,
297481,
297514,
297610,
297640,
297681,
},
["Level 13 Aura"] = {
297350,
297482,
297515,
297611,
297641,
297682,
},
["Level 14 Aura"] = {
297351,
297483,
297520,
297612,
297642,
297683,
},
["Level 15 Aura"] = {
297352,
297484,
297521,
297613,
297643,
297684,
},
["Level 16 Aura"] = {
297353,
297485,
297522,
297614,
297644,
297685,
},
["[DNT] N'Zoth Effect"] = {
297354,
},
["Level 17 Aura"] = {
297355,
297486,
297523,
297615,
297645,
297686,
},
["Level 18 Aura"] = {
297356,
297487,
297524,
297616,
297646,
297687,
},
["Level 19 Aura"] = {
297357,
297488,
297525,
297617,
297647,
297688,
},
["Level 20 Aura"] = {
297359,
297489,
297526,
297618,
297649,
297690,
},
["Level 21 Aura"] = {
297360,
297490,
297527,
297619,
297650,
297691,
},
["Level 22 Aura"] = {
297361,
297491,
297528,
297620,
297651,
297692,
},
["Level 23 Aura"] = {
297362,
297492,
297529,
297621,
297652,
297693,
},
["Level 24 Aura"] = {
297363,
297493,
297530,
297622,
297653,
297694,
},
["Level 25 Aura"] = {
297364,
297494,
297531,
297623,
297654,
297695,
},
["Anima of Life and Death"] = {
297365,
298286,
298287,
298288,
},
["Level 26 Aura"] = {
297366,
297495,
297532,
297624,
297655,
297696,
},
["Level 27 Aura"] = {
297367,
297496,
297533,
297625,
297657,
297697,
},
["Level 28 Aura"] = {
297368,
297497,
297534,
297626,
297658,
297698,
},
["Level 29 Aura"] = {
297369,
297498,
297535,
297627,
297659,
297699,
},
["Level 30 Aura"] = {
297370,
297499,
297536,
297628,
297660,
297700,
},
["Reversal of Fortune"] = {
297371,
339495,
339498,
},
["Greater Reversal of Fortune"] = {
297372,
},
["Form Ranks"] = {
297373,
297377,
298022,
298050,
303123,
303179,
303180,
303182,
303199,
303203,
303227,
303245,
303247,
408811,
408813,
408838,
},
["Infuse Heart Forge"] = {
297374,
},
["Spirit of Preservation"] = {
297375,
297546,
297547,
297935,
297961,
297964,
297965,
298184,
298309,
298312,
299149,
},
["Fortune's Resolve"] = {
297376,
},
["Refreshing Brew"] = {
297379,
298012,
303241,
},
["Summon Brood"] = {
297381,
297400,
420028,
1307133,
1307135,
},
["Nullification Dynamo"] = {
297384,
298281,
298282,
298284,
467233,
467286,
467287,
467289,
467291,
},
["Break Ranks"] = {
297385,
298070,
471645,
471648,
471650,
1216488,
1216489,
1216490,
},
["Initial Ward Setup"] = {
297386,
},
["Mind Dropped"] = {
297387,
},
["Grease Pool"] = {
297389,
},
["Entered Vision"] = {
297394,
297408,
307783,
},
["Trogg Knockback and Death"] = {
297395,
},
["Throw Grenades Wildly"] = {
297399,
297401,
298874,
298875,
},
["Burninator 5000"] = {
297405,
},
["Devout Spirit"] = {
297411,
297412,
297542,
297544,
298185,
298302,
298304,
310530,
316007,
319919,
},
["Shackle Keys"] = {
297413,
},
["Not in Formation"] = {
297419,
},
["Fury of Torcali"] = {
297420,
297422,
},
["Trogg Jump Charge"] = {
297424,
},
["Vision of Stormwind"] = {
297427,
},
["Swim"] = {
297428,
},
["Javelin of Suramar"] = {
297432,
297434,
301995,
303748,
},
["Spell Visual [DNT]"] = {
297433,
},
["[DNT] Barrier Trigger"] = {
297435,
297436,
},
["Lady Ashvane Spell Picker"] = {
297437,
},
["Conch Vis"] = {
297438,
},
["Conch No Vis"] = {
297439,
304380,
},
["Cosmetic - Fence Aura"] = {
297441,
},
["Bait-on-a-Stick"] = {
297445,
},
["Essence of Dragon's Breath"] = {
297446,
},
["Sucking Teeth"] = {
297447,
},
["[DNT] Phase Aura"] = {
297448,
428304,
429756,
429761,
429852,
1230336,
1230357,
1237216,
1243329,
1243330,
1248081,
1281703,
1281704,
},
["[DNT] Voluntary Dismount"] = {
297449,
297450,
297452,
297453,
},
["Spiked"] = {
297454,
355526,
356808,
359112,
359114,
},
["Thunderblast"] = {
297455,
297457,
297466,
},
["[DNT] Despawn All"] = {
297462,
},
["Spot Welder"] = {
297463,
297467,
},
["Jetpack (With Flames + Anims - Hobgoblin)"] = {
297464,
},
["Get 'Em!"] = {
297465,
},
["[DNT] Abandon Ping"] = {
297468,
},
["Nelu Found"] = {
297502,
},
["Delicious Sausage"] = {
297517,
},
["Found Prince Erazmin"] = {
297518,
298190,
},
["Intense Flames"] = {
297537,
297539,
390530,
458775,
458778,
},
["Caustic Poison"] = {
297538,
},
["Rod of the Thunder King"] = {
297545,
},
["Herald Dead"] = {
297549,
},
["Powen Found"] = {
297550,
},
["Sandel Found"] = {
297552,
},
["Venom Collection"] = {
297559,
},
["Child of Torcali"] = {
297560,
},
["Outer Conch Hidden"] = {
297561,
},
["Eat Sausage"] = {
297563,
297963,
303240,
},
["Deferred Sentence"] = {
297564,
297566,
297578,
302645,
302651,
302674,
303117,
304128,
},
["Murloc Work"] = {
297573,
},
["Tremorbeast Tusk"] = {
297576,
297577,
297579,
300318,
},
["Mechagnome State"] = {
297581,
},
["Cast Ice [DNT]"] = {
297583,
},
["Obey or Suffer"] = {
297585,
303124,
},
["Azerite Weaponry"] = {
297587,
298310,
299734,
299738,
299739,
299740,
299741,
303450,
},
["Escort Unit Frame"] = {
297589,
},
["Amber Totem"] = {
297590,
},
["Ping Stolen Tech"] = {
297596,
297597,
},
["Stand Alone"] = {
297648,
297656,
297672,
297673,
303121,
312811,
312824,
312826,
},
["Tiny Pinch"] = {
297662,
},
["Crushing Pinch"] = {
297665,
1214246,
},
["\"Smelly's Luckydo\" Phase"] = {
297667,
},
["Charged Smash Energy Bar"] = {
297689,
297701,
},
["Has Contributed to Launch Pad"] = {
297702,
},
["AOE Kill Credit: Launch Pads"] = {
297703,
},
["Contribute Spare Parts (20) - Launch Pad 1"] = {
297704,
},
["Construction Window: Launch Pad 1"] = {
297705,
},
["Contribute Spare Parts (20) - Launch Pad 2"] = {
297707,
},
["Contribute Spare Parts (20) - Launch Pad 3"] = {
297708,
},
["Contribute Spare Parts (20) - Launch Pad 4"] = {
297709,
},
["Contribute Spare Parts (20) - Launch Pad 5"] = {
297710,
},
["Contribute Spare Parts (20) - Launch Pad 6"] = {
297711,
},
["Contribute Spare Parts (20) - Launch Pad 7"] = {
297712,
},
["Construction Window: Launch Pad 2"] = {
297714,
},
["Construction Window: Launch Pad 3"] = {
297715,
},
["Construction Window: Launch Pad 4"] = {
297716,
},
["Construction Window: Launch Pad 5"] = {
297717,
},
["Construction Window: Launch Pad 6"] = {
297718,
},
["Construction Window: Launch Pad 7"] = {
297719,
},
["Subjugator's Manacles"] = {
297721,
297722,
},
["Light-Step Hoofplates"] = {
297729,
299712,
301412,
},
["Rustbolt Rocketpack"] = {
297735,
1299345,
},
["Anglers' Water Striders"] = {
297744,
297871,
299583,
},
["Kritch Call"] = {
297802,
},
["Increment Score"] = {
297815,
},
["Void Geyser"] = {
297819,
},
["Toxic Goop"] = {
297821,
297913,
298223,
},
["Void Crash [DNT]"] = {
297824,
297827,
297828,
297830,
},
["Coiled Smash"] = {
297825,
297826,
},
["Potent Spark"] = {
297831,
297832,
297836,
297851,
301947,
301949,
304047,
},
["Enchanted Thieves' Tools"] = {
297833,
},
["Toxic Wave"] = {
297834,
},
["Clean Flesh"] = {
297837,
297839,
388952,
388953,
},
["Confronting Madness"] = {
297838,
},
["Tuned to the Void"] = {
297840,
},
["Adjurement"] = {
297842,
297848,
303166,
},
["Confront the Madness"] = {
297845,
},
["Summon P.O.G.O"] = {
297847,
},
["Crystallum Orbis"] = {
297849,
},
["Molten Scrap Shot"] = {
297853,
297855,
},
["Summon Scrap Cannon"] = {
297856,
},
["Scrap Bolt"] = {
297858,
},
["Clobberbottom's Boomer"] = {
297860,
297974,
},
["Burst of Adrenaline"] = {
297863,
},
["Dotted Circle"] = {
297864,
297865,
},
["Catch Me!"] = {
297867,
297881,
},
["Summon Ub3r-Coil"] = {
297870,
},
["Ready to Catch"] = {
297874,
},
["Mobius Graft"] = {
297876,
297877,
297878,
298838,
},
["Summon Fleshbeasts"] = {
297879,
},
["Effervescent Energy"] = {
297882,
297883,
297899,
},
["Road Phase Aura"] = {
297888,
},
["Pup Training"] = {
297889,
},
["Swim Jet"] = {
297890,
297891,
},
["Sponge Toss"] = {
297894,
},
["Cursed Heart"] = {
297898,
297900,
297907,
342239,
342252,
343416,
343421,
},
["Sanitizing Spray"] = {
297901,
297904,
298133,
},
["Final Decree Visual"] = {
297905,
},
["Hidden Naga"] = {
297906,
},
["Witness Attack"] = {
297908,
},
["Stand Alone Decree Visual"] = {
297915,
},
["Obey or Suffer Decree Visual"] = {
297916,
},
["Deferred Sentence Decree Visual"] = {
297917,
},
["Form Ranks Decree Visual"] = {
297918,
},
["Repeat Performance Decree Visual"] = {
297919,
},
["Val'kyr Memento"] = {
297921,
},
["Barnacle Barrier"] = {
297923,
},
["Sight"] = {
297933,
},
["Longing"] = {
297934,
304260,
},
["Painful Memories"] = {
297937,
304267,
324831,
326824,
326833,
327432,
},
["Void Saturation"] = {
297939,
},
["Ready Harpoon"] = {
297940,
},
["Remote Circuit Bypasser"] = {
297941,
},
["[DNT] Ping Bee"] = {
297943,
298015,
},
["Player Exits Dungeon"] = {
297946,
},
["[DNT] Send Event: Fly In"] = {
297948,
297949,
},
["Ally Carried"] = {
297950,
},
["Punishing Throw"] = {
297953,
297955,
297956,
297957,
297958,
306071,
},
["Cancel Toxic Goop"] = {
297954,
},
["Void Projection"] = {
297959,
1299284,
},
["Summon Decrees"] = {
297960,
},
["Infestation of Madness"] = {
297962,
},
["Devour Obleron Armaments"] = {
297966,
},
["Summon Kyrian Escort"] = {
297967,
297968,
},
["Eye of Fire Scene (DNT)"] = {
297973,
},
["Wand of Delugion"] = {
297977,
},
["[DNT] Seat Preparation"] = {
297978,
},
["8.2 - Mission - Darkmoon Faire - Contest - Cooldown"] = {
297979,
},
["Choke Meter"] = {
297980,
303051,
303232,
},
["Retch Up"] = {
297982,
},
["Decree: Final Word"] = {
297984,
},
["Obleron Devourer"] = {
297988,
},
["Accord of Haste"] = {
297989,
297994,
298016,
},
["Devastating Crash"] = {
297990,
297992,
},
["Accord of Versatility"] = {
297991,
297993,
297999,
},
["Accord of Mastery"] = {
297995,
298001,
298002,
},
["Player Position"] = {
297996,
297997,
},
["Ping Rupert and Brok"] = {
297998,
},
["Kill Credit - Brok"] = {
298004,
},
["Mechagon City Municipal Oil Works"] = {
298007,
},
["Accord of Critical Strike"] = {
298009,
298010,
298011,
},
["Cold Blast"] = {
298014,
},
["Ping Passenger 1"] = {
298019,
322439,
},
["Reverse Cast Ride Seat 3"] = {
298023,
},
["Ping Passenger 3"] = {
298024,
},
["Clobber Prey"] = {
298026,
},
["Pincer Snap"] = {
298029,
},
["Veil of the Queen"] = {
298030,
},
["Tracking Quest Complete - Weapon - Special Delivery"] = {
298032,
},
["Touch of the Abyss"] = {
298033,
299243,
},
["Trigger Tracking Quest"] = {
298035,
},
["Tracking Quest Complete - Weapon - Double Barrel"] = {
298036,
},
["Tracking Quest Complete - Weapon - Lightning Zap"] = {
298038,
},
["Tracking Quest Complete - Weapon - Super Collider"] = {
298039,
},
["Tracking Quest Complete - Weapon - Bolt Thrower"] = {
298040,
},
["8.2 Missions - Horde - Troops Unlocked"] = {
298041,
},
["8.2 Missions - Alliance - Troops Unlocked"] = {
298042,
},
["Arcane Leylock"] = {
298047,
298565,
298654,
298657,
298659,
},
["Arcane Runelock"] = {
298048,
298598,
298661,
298663,
298665,
300496,
300857,
300927,
302286,
304095,
},
["Upsurge"] = {
298054,
298055,
298056,
298057,
},
["Port to Top Floor"] = {
298058,
},
["Disenchanting (DNT)"] = {
298065,
},
["Jeff Test"] = {
298066,
},
["Holographic Projection"] = {
298067,
339778,
438103,
1226711,
1237355,
},
["Holographic Digitalization Hearthstone"] = {
298068,
299411,
},
["Resplendent Power"] = {
298072,
},
["Dribbling Ichor"] = {
298077,
298087,
298100,
298102,
298103,
299095,
305225,
305227,
},
["Chaotic Beam"] = {
298079,
},
["Summon Shaw"] = {
298089,
},
["Form Ranks Hidden Safe Aura"] = {
298090,
},
["New Plate"] = {
298096,
298129,
303242,
},
["Scrapbot Smash"] = {
298098,
},
["Small Fire (Cosmetic) (Smaller)"] = {
298099,
},
["Fighting Fires"] = {
298101,
298118,
},
["Umbral Slash"] = {
298104,
298105,
418294,
418295,
418296,
427022,
427025,
427100,
427102,
1226945,
1315573,
},
["Unstable Geyser"] = {
298106,
},
["Bunny Kill"] = {
298108,
},
["Benthic Sealant"] = {
298109,
},
["Javelin"] = {
298110,
298113,
298114,
},
["Tidal Orb"] = {
298111,
298115,
298116,
},
["Lightning Orbs"] = {
298119,
298120,
298121,
298132,
},
["Gooped"] = {
298124,
298125,
298259,
303530,
1304935,
},
["Goop Teleport Self"] = {
298126,
},
["Goop Bot Cover"] = {
298127,
},
["Frostshock Bolts Aura"] = {
298128,
},
["Protocol Transference Device"] = {
298134,
},
["Emergency Rocket Chicken"] = {
298136,
299099,
374206,
374207,
},
["Battle Box"] = {
298137,
},
["Rustbolt Resistance Insignia"] = {
298138,
298151,
420222,
},
["Rustbolt Requisitions"] = {
298140,
},
["Subroutine: Optimization"] = {
298141,
299464,
306242,
},
["Zin'anthid"] = {
298142,
298143,
298144,
},
["Ping Squirt Bot"] = {
298145,
298216,
},
["Superior Battle Potion of Agility"] = {
298146,
298729,
298730,
298731,
},
["Superior Battle Potion of Intellect"] = {
298152,
298741,
298742,
298743,
},
["Superior Battle Potion of Stamina"] = {
298153,
298747,
298748,
298749,
},
["Superior Battle Potion of Strength"] = {
298154,
298750,
298751,
298752,
},
["Superior Steelskin Potion"] = {
298155,
298734,
298735,
298736,
},
["Desensitizing Sting"] = {
298156,
},
["Potion of Reconstitution"] = {
298157,
298737,
298738,
298740,
},
["Escaping Energies"] = {
298159,
298171,
298214,
298236,
298322,
298323,
},
["[DNT] Sausage Tracking"] = {
298162,
303207,
},
["Heart-Stopping Paralysis"] = {
298164,
},
["Cancel Partial Emerald Empowerment"] = {
298165,
},
["Cancel Full Emerald Empowerment"] = {
298166,
},
["Aegis of the Deep"] = {
298168,
298169,
298174,
298186,
298353,
298503,
299237,
299238,
299239,
299240,
299273,
299275,
304693,
},
["Explosive Echoing Device"] = {
298175,
},
["On Abandon, Clean up RP"] = {
298176,
},
["Conversation: Naga Forces"] = {
298177,
},
["Explosive Echo Data"] = {
298179,
298203,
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
["Fight Space"] = {
298194,
298195,
354030,
},
["Invert Mind"] = {
298201,
},
["Murlocs Run!"] = {
298206,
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
["Covered in Cards"] = {
298211,
},
["Sludge Bolt"] = {
298212,
338011,
339925,
},
["A Giant Friend"] = {
298217,
298361,
},
["Decree Controller"] = {
298218,
},
["8.2 Professions - REUSE ME"] = {
298224,
},
["Potion of Empowered Proximity"] = {
298225,
298726,
298727,
298728,
},
["Vision Freeze Effect"] = {
298226,
},
["Vision Arc Area Trigger"] = {
298227,
},
["Eye Stalker Cosmetic"] = {
298230,
},
["Summon Prisoners (DNT)"] = {
298232,
326231,
},
["Summon Admiral Garrick"] = {
298233,
},
["Summon Cork Guardian"] = {
298234,
},
["Summon Henry Garrick (DNT)"] = {
298235,
},
["Giant Departure"] = {
298237,
303827,
},
["Interact (Summon Symmetry)"] = {
298239,
},
["Ogre Disguise"] = {
298241,
},
["Incubation Fluid"] = {
298242,
298306,
298314,
},
["Untalent Raid"] = {
298243,
},
["Symmetry Ride"] = {
298248,
},
["Symmetry - Player (Reverse Cast)"] = {
298249,
},
["Upgrade!"] = {
298253,
},
["Calm Earth"] = {
298254,
},
["Ub3r-Module: P.O.G.O."] = {
298255,
},
["Carry a Garbage Cube"] = {
298258,
310961,
},
["Decree: Deferred Sentence"] = {
298260,
},
["Decree: Form Ranks"] = {
298261,
},
["Decree: Stand Alone"] = {
298262,
},
["Decree: Obey or Suffer"] = {
298263,
},
["Toxic Goop Immunity"] = {
298264,
},
["Lucid Dreams"] = {
298268,
298318,
298321,
298324,
298325,
298327,
298328,
298329,
298330,
298331,
298332,
298333,
298334,
298337,
298339,
298343,
298373,
298404,
298405,
299058,
299371,
299373,
304501,
304632,
304633,
},
["Massive Stone"] = {
298272,
},
["Ready Trident"] = {
298276,
},
["Disqualified"] = {
298293,
326160,
328807,
392728,
},
["Tidestone Link"] = {
298294,
},
["Small Fire (Cosmetic) (Smaller) (Duration Short)"] = {
298299,
},
["Swift Currents"] = {
298311,
298341,
304910,
},
["Potion of Focused Resolve"] = {
298317,
298744,
298745,
298746,
},
["Charged Spear"] = {
298320,
298422,
298425,
300605,
301078,
321009,
321034,
321088,
322137,
324663,
328462,
328463,
328466,
333887,
334207,
342652,
},
["KRISPYR"] = {
298326,
},
["[DNT] Chowdown Vision"] = {
298335,
},
["Bioluminescent Ooze"] = {
298336,
},
["Crush Robot"] = {
298345,
},
["Tidal Blast"] = {
298356,
},
["Memory of Lucid Dreams"] = {
298357,
298376,
298377,
299300,
299302,
299304,
299305,
299372,
299374,
300120,
303399,
303412,
},
["Bioluminescent Light"] = {
298358,
298494,
299332,
},
["Ping Followers to Finish"] = {
298359,
},
["Ride Giant"] = {
298362,
},
["Throw Shell"] = {
298364,
},
["Spirit Impact"] = {
298366,
},
["Mollie"] = {
298367,
},
["Send Event - Group Splits Up"] = {
298374,
},
["Add Keystone Affix: Reaping"] = {
298378,
},
["[DNT] Reset Chowdown"] = {
298392,
},
["Dark Indulgence"] = {
298394,
372972,
},
["Summon Prince Erazmin"] = {
298395,
},
["Warn Players of Enact Decrees"] = {
298401,
},
["Warn Players of Fanatical Outburst"] = {
298402,
},
["Support Arrives"] = {
298403,
},
["Reckless Force"] = {
298407,
298409,
298444,
298445,
298448,
298449,
298450,
299375,
299377,
302917,
302932,
304038,
},
["Choose to be Disloyal [DNT]"] = {
298408,
},
["Speak with Thrall Kill Credit [DNT]"] = {
298410,
},
["Power of the Essence"] = {
298423,
},
["Egg Smash"] = {
298426,
},
["Living Sap"] = {
298429,
302659,
},
["Amniotic Splatter"] = {
298430,
298435,
298443,
298458,
298465,
302049,
305246,
305248,
307253,
},
["Machinist's Brilliance"] = {
298431,
298433,
300693,
300718,
300761,
300762,
300769,
300770,
},
["Toxic Wave Energy Bar"] = {
298432,
298434,
},
["Oceanic Restoration"] = {
298437,
298438,
298512,
298515,
300786,
},
["Force Multiplier"] = {
298439,
298440,
300690,
300691,
300788,
300795,
300801,
300802,
300809,
300893,
355782,
1244443,
1244446,
},
["Protected by Gazlowe"] = {
298451,
},
["The Unbound Force"] = {
298452,
298453,
298455,
298456,
298457,
299321,
299322,
299323,
299324,
299376,
299378,
},
["Protected by Tinkmaster Overspark"] = {
298454,
},
["Gazlowe's Air Strike"] = {
298460,
},
["Paint Sprayer- Orange"] = {
298469,
},
["[DNT] Arcane State"] = {
298470,
},
["Paint Sprayer- Blue"] = {
298471,
},
["Deepcoil Hatchling Spawns"] = {
298472,
},
["Waterfall Drop"] = {
298474,
},
["Remove Gossip from Self [DNT]"] = {
298476,
},
["Trogg Helmet 2"] = {
298478,
300625,
},
["Trogg Junk Weapon 1"] = {
298479,
},
["Trogg Junk Weapon 2"] = {
298480,
},
["Trogg Junk Weapon 3"] = {
298481,
},
["Trogg Helmet 3"] = {
298482,
},
["Thrown Trash Impact(MDE)"] = {
298483,
},
["Overspark's Air Strike"] = {
298487,
},
["Summon Genn"] = {
298489,
302562,
302563,
},
["Maintain Summon: Tidestone Assault"] = {
298492,
},
["Rush Ancient Ward"] = {
298496,
},
["Tidestone Secured"] = {
298500,
303750,
},
["Destroying Catapult"] = {
298501,
},
["[DNT] Ping Kalec 4"] = {
298507,
},
["Eternal Exhaustion"] = {
298508,
298509,
},
["Aqiri Mind Toxin"] = {
298510,
298514,
315973,
},
["Stage 2 Area Trigger Loc 1 [DNT]"] = {
298517,
},
["Stage 2 Area Trigger Loc 1 Cancel [DNT]"] = {
298518,
},
["Boon of the Azureflight"] = {
298519,
},
["Stage 2 Area Trigger Loc 2 [DNT]"] = {
298520,
},
["Stage 2 Area Trigger Loc 2 Cancel [DNT]"] = {
298521,
},
["Hatchery Moulting"] = {
298522,
298525,
298526,
},
["Stage 2 Area Trigger Loc 3 [DNT]"] = {
298523,
},
["Stage 2 Area Trigger Loc 3 Cancel [DNT]"] = {
298524,
},
["Boiling Cauldron Phase Aura (DNT)"] = {
298530,
},
["Swarm Leader"] = {
298532,
},
["For The Swarm!"] = {
298533,
},
["Transform: Kalecgos"] = {
298537,
},
["Drain Ancient Ward"] = {
298539,
300205,
300334,
300365,
300491,
302031,
302032,
302497,
303456,
303692,
},
["Enemies Defeated"] = {
298540,
},
["[DNT] Ping Ebonhorn"] = {
298546,
},
["Massive Incubator"] = {
298548,
304347,
305347,
},
["Prison Cell Visuals"] = {
298549,
},
["Dragon's Embrace"] = {
298556,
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
298568,
},
["Energize Ancient Ward"] = {
298567,
},
["Drained Soul"] = {
298569,
339251,
},
["Trogg Junk Weapon 4"] = {
298570,
},
["Tectonic Storm"] = {
298572,
},
["Frost Lance"] = {
298574,
299222,
299235,
299414,
356414,
},
["Larry Test Polymorph Centaur"] = {
298575,
},
["Earthen Resonance"] = {
298576,
298578,
},
["Drain Ward"] = {
298577,
},
["Finish Excavation"] = {
298579,
},
["Shake the Foundations"] = {
298581,
298582,
338252,
338266,
385513,
385514,
},
["Repel"] = {
298584,
298585,
384904,
386547,
435265,
435286,
435291,
435292,
435294,
435296,
435297,
435298,
1255377,
1256558,
1257615,
},
["Burnout Visuals"] = {
298586,
},
["Mount Construction Tracking Quest 1 (no Phase Shift)"] = {
298589,
},
["Totemic Slam"] = {
298590,
},
["Glowing Stinger"] = {
298594,
298595,
305337,
305404,
},
["Gaze of Zharessa"] = {
298599,
299413,
},
["The Crucible of Flame"] = {
298601,
298603,
298604,
298605,
},
["Arcane Ritual (DNT)"] = {
298608,
},
["Electric Aura"] = {
298612,
},
["Focused Resolve"] = {
298614,
},
["Vantus Rune: Abyssal Commander Sivara"] = {
298622,
298629,
},
["Vantus Rune: The Eternal Palace"] = {
298625,
298639,
298647,
298648,
},
["Vantus Rune: Radiance of Azshara"] = {
298631,
298640,
},
["Vantus Rune: Blackwater Behemoth"] = {
298632,
298642,
},
["Vantus Rune: Lady Ashvane"] = {
298633,
298643,
},
["Vantus Rune: Orgozoa"] = {
298635,
298644,
},
["Vantus Rune: The Queen's Court"] = {
298636,
298645,
},
["Vantus Rune: Za'qul, Harbinger of Ny'alotha"] = {
298637,
298646,
},
["Save Baine Credit [DNT]"] = {
298638,
},
["Restorative Tide"] = {
298641,
305451,
},
["Corrupted Pool"] = {
298649,
},
["Unstable Terrain"] = {
298650,
},
["Kill Credit: Attrition"] = {
298652,
298653,
298673,
},
["Redirecting Energy"] = {
298655,
},
["Defensive Position"] = {
298670,
420508,
},
["Adjure"] = {
298672,
299213,
299918,
299919,
300466,
301755,
301756,
302034,
302283,
302297,
},
["Recovery"] = {
298674,
338026,
},
["Free Spare Parts"] = {
298678,
},
["[DNT] Channel Necro Directed"] = {
298679,
},
["Create Crab"] = {
298684,
},
["Thermal Harmony"] = {
298685,
},
["Absorb Fluids"] = {
298689,
},
["Chains of Servitude"] = {
298691,
298701,
298704,
298770,
},
["Blessing of Ahune"] = {
298692,
},
["Hacking"] = {
298693,
304630,
},
["Coilbearer Zap"] = {
298695,
},
["Coilbearer Zap Visual"] = {
298696,
},
["Corrupted Elemental"] = {
298697,
299447,
},
["Vision of Perfection - DPS/Tank Test"] = {
298698,
},
["Vision of Perfection - healer Test"] = {
298699,
},
["Metal Detector"] = {
298700,
},
["Slipstream Generator"] = {
298703,
},
["Credit Counter"] = {
298708,
},
["Hunter Killer Defeated"] = {
298709,
},
["Supplemental Oxygenation Device"] = {
298710,
},
["Ready with Bucket"] = {
298711,
},
["[DNT] Unearthing"] = {
298714,
},
["Kill Credit - Ritual Complete"] = {
298715,
},
["Hymn of Battle"] = {
298717,
},
["Mega Taze"] = {
298718,
302681,
302682,
302687,
304452,
304465,
},
["Invigorating Bellow"] = {
298719,
},
["[DNT] Skeleton Break"] = {
298720,
},
["Twilight Powder"] = {
298721,
},
["Tidal Enchantment"] = {
298722,
},
["Update Player Interactions After 1 Sec"] = {
298724,
},
["Summon Theronar"] = {
298733,
},
["Dragon Attacked"] = {
298753,
},
["Dragon Attack"] = {
298755,
},
["Earthquake Overload"] = {
298765,
},
["Summon Enemy"] = {
298766,
301790,
},
["Mountains Will Fall"] = {
298767,
381726,
},
["Dominating Stomp"] = {
298774,
},
["General Trigger 50 to Theronar"] = {
298779,
},
["Azerite Ward"] = {
298785,
298802,
298805,
299681,
299682,
299683,
300065,
300066,
300067,
302929,
302930,
302931,
},
["Arcane Orbs"] = {
298787,
385971,
385974,
386544,
387691,
396817,
},
["Astral Phantasma"] = {
298789,
},
["Versatile Dark Opal"] = {
298794,
},
["[DNT] Drowned Spirit"] = {
298795,
},
["Quick Sand Spinel"] = {
298796,
},
["Masterful Sea Currant"] = {
298797,
},
["Deadly Lava Lazuli"] = {
298798,
},
["Leviathan's Eye of Strength"] = {
298799,
},
["Leviathan's Eye of Agility"] = {
298800,
},
["Leviathan's Eye of Intellect"] = {
298801,
},
["Secret of Living Flame"] = {
298803,
},
["Summon Meat Piles"] = {
298804,
298809,
298817,
},
["Consumed by Flame"] = {
298806,
298810,
298811,
298813,
422641,
},
["Feign Death With Special Anims"] = {
298807,
328382,
},
["Dragon Attack Teleport"] = {
298808,
},
["[DNT] Objective 01 Participation"] = {
298812,
298814,
},
["[DNT] Ping Spirits"] = {
298815,
},
["[DNT] Credit - Objective 01"] = {
298818,
},
["Defile Ward"] = {
298822,
298824,
298825,
298868,
},
["Emergency Anti-Gravity Device"] = {
298823,
},
["Grant Krelun Animus"] = {
298827,
},
["Krelun"] = {
298828,
},
["Void Conversion"] = {
298829,
},
["Dragon Attack Complete"] = {
298830,
},
["Electric Slide"] = {
298833,
298849,
298881,
298882,
298888,
298889,
298890,
},
["End Tour"] = {
298834,
298944,
299125,
},
["Greater Flask of the Currents"] = {
298836,
298842,
298843,
298845,
},
["Greater Flask of Endless Fathoms"] = {
298837,
298846,
298847,
298848,
},
["Greater Flask of the Vast Horizon"] = {
298839,
298850,
298851,
298852,
},
["Greater Flask of the Undertow"] = {
298841,
298853,
298854,
298855,
},
["Lashing Tendrils"] = {
298856,
298857,
298866,
312258,
},
["Defiled Ward"] = {
298858,
},
["Greater Mystical Flask"] = {
298859,
},
["Greater Mystical Cauldron"] = {
298860,
298861,
298862,
298863,
298864,
},
["Ocean Simulator"] = {
298869,
},
["Stormrend"] = {
298870,
},
["Binding Shaman"] = {
298871,
306322,
306323,
306324,
306325,
},
["Wailing Cry"] = {
298872,
298876,
},
["BfA 8.2 Patch Quest Launch"] = {
298879,
},
["Gila Crosswires - Taking Notes"] = {
298880,
},
["Farseer's Cypher"] = {
298883,
},
["Farseer's Gift"] = {
298884,
},
["Farseer's Invocation"] = {
298885,
},
["Farseer's Mythos"] = {
298886,
},
["Farseer's Ultimatum"] = {
298887,
},
["All-Consuming Blaze"] = {
298891,
298905,
298963,
},
["Crackling Maw"] = {
298893,
},
["Temp Scene (DNT)"] = {
298896,
},
["Jump Start"] = {
298897,
299112,
},
["Roll Out!"] = {
298898,
298900,
},
["Light Fog (DNT)"] = {
298899,
},
["Necrotic Guise"] = {
298906,
306095,
},
["Winds of the Resistance"] = {
298910,
},
["Molten Shock"] = {
298911,
},
["Blingtron 7000"] = {
298926,
298930,
},
["Mass Mill Zin'anthid"] = {
298927,
},
["Identify Friend/Foe"] = {
298928,
},
["Maroon Ink"] = {
298929,
},
["Activate Heart of Azeroth Forge"] = {
298931,
},
["Plugging"] = {
298933,
},
["Elemental Guise"] = {
298934,
},
["Summon Ralia  Guardian"] = {
298937,
},
["Seal Fire Barrier"] = {
298939,
},
["Bolt Buster"] = {
298940,
298942,
},
["Ping Rupert and Ralia"] = {
298941,
},
["Steamburst"] = {
298943,
},
["Claw Crack"] = {
298945,
},
["Roadkill"] = {
298946,
298947,
298957,
},
["Budget K'thir Disguise"] = {
298948,
},
["Electromagnetic Resistors"] = {
298950,
},
["Enveloping Gale"] = {
298951,
},
["Ignan Oblation"] = {
298952,
},
["Beast Frenzy"] = {
298954,
},
["Rift Diver"] = {
298955,
},
["Caustic Eruption"] = {
298956,
358058,
358059,
358060,
372045,
373927,
395363,
449033,
449034,
449037,
1290154,
},
["Claiming..."] = {
298962,
298967,
298987,
300844,
300845,
300846,
},
["Pristy - Advice - Polite (JDA)"] = {
298964,
},
["Hardened Warshell"] = {
298966,
298968,
},
["Pristy - Advice - Angry (JDA)"] = {
298970,
},
["Nazjatar Intro Movie"] = {
298972,
298976,
299078,
299079,
299081,
},
["Hold Richter"] = {
298973,
},
["Speak with Nathanos Kill Credit [DNT]"] = {
298977,
},
["Christy - Advice - Polite (JDA)"] = {
298980,
},
["Christy - Advice - Angry (JDA)"] = {
298981,
},
["Prince - Advice - Polite (JDA)"] = {
298982,
},
["Prince - Advice - Angry (JDA)"] = {
298983,
},
["UseStanding"] = {
298986,
},
["Drowned Sky"] = {
298988,
},
["Calling Depths"] = {
298989,
298990,
},
["Abyssal Alchemist Stone"] = {
298995,
},
["Crushing Alchemist Stone"] = {
298996,
},
["Ascended Alchemist Stone"] = {
298997,
},
["Osmenite Legguards"] = {
298998,
},
["Reinforced Osmenite Legguards"] = {
298999,
},
["Banded Osmenite Legguards"] = {
299000,
},
["Osmenite Girdle"] = {
299001,
},
["Reinforced Osmenite Girdle"] = {
299002,
},
["Banded Osmenite Girdle"] = {
299003,
},
["Abyssal Synthetic Specs"] = {
299004,
},
["A5C-3N-D3D Synthetic Specs"] = {
299005,
},
["Charged A5C-3N-D3D Synthetic Specs"] = {
299006,
},
["Abyssal Gearspun Goggles"] = {
299007,
},
["A5C-3N-D3D Gearspun Goggles"] = {
299008,
},
["Charged A5C-3N-D3D Gearspun Goggles"] = {
299009,
},
["Abyssal Bionic Bifocals"] = {
299010,
},
["A5C-3N-D3D Bionic Bifocals"] = {
299011,
},
["Charged A5C-3N-D3D Bionic Bifocals"] = {
299012,
},
["Abyssal Orthogonal Optics"] = {
299013,
},
["A5C-3N-D3D Orthogonal Optics"] = {
299014,
},
["Charged A5C-3N-D3D Orthogonal Optics"] = {
299015,
},
["Leviathan's Eye Loop"] = {
299016,
},
["Crushing Leviathan's Eye Loop"] = {
299017,
},
["Ascended Leviathan's Eye Loop"] = {
299018,
},
["Dredged Leather Boots"] = {
299019,
},
["Reinforced Dredged Boots"] = {
299020,
},
["Banded Dredged Boots"] = {
299021,
},
["Dredged Leather Leggings"] = {
299022,
},
["Reinforced Dredged Leggings"] = {
299023,
},
["Banded Dredged Leggings"] = {
299024,
},
["Cragscale Boots"] = {
299025,
},
["Reinforced Cragscale Boots"] = {
299026,
},
["Banded Cragscale Boots"] = {
299027,
},
["Cragscale Greaves"] = {
299028,
},
["Reinforced Cragscale Greaves"] = {
299029,
},
["Banded Cragscale Greaves"] = {
299030,
},
["Gilded Seaweave Gloves"] = {
299031,
},
["Reinforced Seaweave Gloves"] = {
299032,
},
["Banded Seaweave Gloves"] = {
299033,
},
["Gilded Seaweave Breeches"] = {
299034,
},
["Reinforced Seaweave Breeches"] = {
299035,
},
["Banded Seaweave Breeches"] = {
299036,
},
["Rollout"] = {
299037,
299043,
},
["Reset Choice Quest [DNT]"] = {
299040,
},
["Synaptic Circuit Override"] = {
299042,
},
["Construction - Gears Visual - Flame Turret"] = {
299044,
},
["Construction - Gears Visual - Launch Pad"] = {
299045,
},
["Subroutine: Defragmentation"] = {
299047,
},
["Heart of the Forge"] = {
299049,
299050,
},
["Scene Linger (DNT)"] = {
299052,
305665,
306153,
306288,
344301,
344303,
344385,
344934,
354006,
357533,
361474,
},
["Trajectory Analysis"] = {
299053,
299054,
},
["Subroutine: Recalibration"] = {
299062,
299064,
},
["Watching Eye"] = {
299066,
},
["Enchant Waters"] = {
299068,
299069,
299272,
},
["Scene Delay"] = {
299070,
},
["Abandon Q:56043"] = {
299071,
299073,
299074,
},
["Move Along"] = {
299077,
},
["[DNT] 8.1.5 Outland Shadowmoon Valley Hotfix for Kul Tiran Netherwing Rep Bug WOW8-91333 (ELM)"] = {
299082,
},
["Arachnoid Lightning"] = {
299086,
},
["Shockingly Effective"] = {
299087,
},
["Beckon"] = {
299089,
299094,
302141,
303223,
303224,
303759,
303797,
303799,
303801,
342166,
342167,
342187,
342196,
343417,
343420,
343422,
343423,
468399,
1232309,
1261697,
1261702,
},
["Territorial Control"] = {
299090,
},
["Flight to Revendreth"] = {
299092,
344599,
},
["Chitterspine Clicker"] = {
299100,
},
["Wand of Absorption"] = {
299101,
},
["Push Left"] = {
299103,
},
["Wormhole Generator: Kul Tiras"] = {
299105,
},
["Wormhole Generator: Zandalar"] = {
299106,
},
["Orb of Annihilation"] = {
299108,
299110,
299111,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
