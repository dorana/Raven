local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Carrying Batteries"] = {
1215775,
},
["Arcane Crackles"] = {
1215784,
},
["Goblin Refurbishment"] = {
1215789,
},
["Repeatable Event - Dastardly Duos - Pyrotechnics Aura"] = {
1215794,
},
["Really Rowdy Rocket"] = {
1215806,
1215809,
},
["Hero of the People"] = {
1215815,
1215821,
},
["Repeatable Event - Dastardly Duos - Camera"] = {
1215827,
},
["Dark Entity"] = {
1215831,
1219590,
},
["Holding Plate [DNT]"] = {
1215832,
},
["[NOT USED] Push Loot: Welcome Bundle Drop"] = {
1215843,
},
["Collect Harvested Energy"] = {
1215854,
},
["Erratic Surge"] = {
1215855,
1237099,
1257103,
},
["Turn Guardian into NPC [DNT]"] = {
1215856,
1269447,
},
["Mega Magnetize"] = {
1215858,
1216503,
1216504,
},
["Sprocket Smash"] = {
1215870,
},
["Repeatable Event - Dastardly Duos - Camera Bunny - Approach Me"] = {
1215873,
},
["Shouting at Ground"] = {
1215875,
},
["Crystalline Slice"] = {
1215877,
},
["Repeatable Event - Dastardly Duos - Animatronic"] = {
1215882,
},
["Floatie"] = {
1215883,
1222909,
1298521,
},
["Repeatable Event - Dastardly Duos - Animatronic - steam vent"] = {
1215886,
},
["Pocket Deth Lazor"] = {
1215887,
1215917,
1216251,
},
["<DNT> Unlock Car Parts"] = {
1215892,
},
["Devouring Entropy"] = {
1215893,
1215896,
1215897,
1269629,
1269642,
1269647,
1284558,
},
["<DNT> Unlock Parts"] = {
1215894,
},
["Imbue Harvested Energy"] = {
1215900,
},
["Storming Impact"] = {
1215903,
},
["Carnage Cannon"] = {
1215905,
1215907,
1215909,
},
["Devouring Entropy Vuln"] = {
1215911,
},
["Repeatable Event - Dastardly Duos - Animatronic - create gear"] = {
1215913,
1234246,
},
["Repeatable Event - Dastardly Duos - Animatronic - lose gear"] = {
1215914,
1234247,
},
["Null Bomb"] = {
1215922,
1215929,
1215932,
1215937,
1215941,
1215949,
1243600,
1243619,
},
["<DNT> Create Trait Config"] = {
1215936,
},
["Cutting Steak"] = {
1215955,
},
["Tremor Claw"] = {
1215957,
},
["Cutting the Cheese"] = {
1215968,
},
["Steak"] = {
1215972,
},
["Cheese"] = {
1215974,
},
["Juice It Up!"] = {
1215975,
1215979,
},
["Druid Guardian 11.1 Class Set 2pc"] = {
1215986,
},
["Paladin Protection 11.1 Class Set 2pc"] = {
1215987,
},
["Druid Guardian 11.1 Class Set 4pc"] = {
1215988,
},
["Paladin Protection 11.1 Class Set 4pc"] = {
1215989,
},
["Demon Hunter Vengeance 11.1 Class Set 2pc"] = {
1215990,
},
["Demon Hunter Vengeance 11.1 Class Set 4pc"] = {
1215991,
},
["Death Knight Blood 11.1 Class Set 2pc"] = {
1215992,
},
["Death Knight Blood 11.1 Class Set 4pc"] = {
1215993,
},
["Warrior Protection 11.1 Class Set 2pc"] = {
1215994,
},
["Warrior Protection 11.1 Class Set 4pc"] = {
1215995,
},
["Monk Brewmaster 11.1 Class Set 2pc"] = {
1215996,
},
["Monk Brewmaster 11.1 Class Set 4pc"] = {
1215997,
},
["Performance Missile"] = {
1215998,
1224307,
},
["Performance!"] = {
1216001,
},
["[DNT] Summon Warp Stalker"] = {
1216037,
},
["[DNT]Arcane Beam to Broom"] = {
1216041,
},
["Squall Leap"] = {
1216042,
1283371,
},
["[DNT] Soup Spoon Dummy Bunny"] = {
1216045,
},
["[DNT]Arcane Beam to Spoon"] = {
1216046,
},
["Null Explosion"] = {
1216048,
1247419,
1247495,
},
["Goblin Hold Robot Toy and Talk [DNT]"] = {
1216052,
},
["Entropy Blast"] = {
1216055,
1271065,
1271066,
},
["Ve'nari sees soul-shard"] = {
1216057,
},
["(DNT) General Credit"] = {
1216058,
},
["Featherstorm"] = {
1216059,
1216063,
1216087,
},
["Repeatable Event - Dastardly Duos - Score - After Fight"] = {
1216060,
},
["{DNT] Void Decal 01"] = {
1216061,
},
["Hunter Survival 11.1 Class Set 4pc"] = {
1216064,
},
["(DNT) Override - Deploy Bot 01"] = {
1216072,
},
["Spill Zone"] = {
1216073,
1216074,
1216077,
},
["Food Missile"] = {
1216078,
1219115,
},
["(DNT) Override - Deploy Bot 02"] = {
1216079,
},
["(DNT) Override - Deploy Bot 03"] = {
1216081,
},
["(DNT) Override - Deploy Bot 04"] = {
1216082,
},
["(DNT) Override - Deploy Bot 05"] = {
1216084,
},
["(DNT) Override - Deploy Bot 06"] = {
1216085,
},
["[DNT] Light Beam"] = {
1216086,
},
["Cleansed"] = {
1216088,
1301963,
},
["Seahorn Knockback Area [DNT]"] = {
1216090,
},
["Queue for the Chrome King"] = {
1216094,
},
["Return from the Chrome King"] = {
1216095,
},
["Ornaments of the Pearlescent Butterfly"] = {
1216097,
},
["Fireworks Hat"] = {
1216099,
1216102,
},
["Hobgoblin Incense hold [DNT]"] = {
1216100,
},
["Repeatable Event - Dastardly Duos - Spotlight"] = {
1216101,
},
["WQ - Complex 04 - Uncollected Mana - Kill Credit to Player Only [DNT]"] = {
1216107,
},
["[DNT] Researcher Working"] = {
1216109,
},
["Particularly Bright Lightbulb"] = {
1216112,
},
["Fountain Spray"] = {
1216116,
},
["Skiffrider Missile Aura [DNT]"] = {
1216120,
},
["Disembodied Scream"] = {
1216124,
1216126,
1226783,
},
["Armor Shearer"] = {
1216132,
},
["Shear Armor"] = {
1216133,
},
["[UNUSED]Mana Collection"] = {
1216134,
},
["Drop Stink Bomb"] = {
1216136,
},
["Double-Minded Fury"] = {
1216142,
1216143,
},
["Barrage Shadow Point"] = {
1216145,
1216146,
},
["Particularly Bright Idea"] = {
1216147,
},
["Ornaments of the Spring  Butterfly"] = {
1216148,
},
["WQ - Complex 04 - Barrage Mana Forge 02a - Required Aura from Area Trigger [DNT]"] = {
1216149,
},
["Ornaments of the Blood Monarch"] = {
1216150,
},
["Ornaments of the Midnight Butterfly"] = {
1216152,
},
["Steeled Mind"] = {
1216153,
},
["Impotent Potable"] = {
1216158,
},
["Well Hydrated"] = {
1216159,
},
["Goblin hold Scroll [DNT]"] = {
1216160,
},
["Init"] = {
1216161,
},
["Place Exploded Plunger"] = {
1216162,
},
["[DNT] Void Lightning Pool"] = {
1216163,
},
["Exploded Plunger"] = {
1216166,
},
["Impressive Strength"] = {
1216167,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216168,
},
["Poisoned Jaws"] = {
1216170,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216171,
},
["Poisoned Blood"] = {
1216172,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216173,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216174,
},
["WQ - Complex 04 - Southeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216175,
},
["[DNT]Brann Hat"] = {
1216181,
},
["Winning Streak!"] = {
1216182,
1216552,
1216561,
1216813,
1216828,
1216859,
1216874,
1217003,
1217011,
1217078,
1217236,
1217897,
1218143,
1218439,
1218616,
1220706,
1224560,
},
["Durable Dice"] = {
1216185,
},
["Incrementing"] = {
1216195,
1246103,
1309596,
1309597,
},
["Oozing Void"] = {
1216203,
1219494,
1219567,
1225550,
1225551,
1225562,
1231754,
1231755,
},
["WQ - Complex 04 - Barrage Mana Forge 03  - Dummy to Mana Forge Bunny [DNT]"] = {
1216205,
},
["Hobgoblin Crystal Bucket Hold (Top Only) [DNT]"] = {
1216206,
},
["Echo of N'Zoth"] = {
1216207,
1216213,
1216214,
1216215,
1216217,
1216218,
1216219,
1216221,
1216222,
1216223,
1216224,
1216225,
1216226,
},
["Gilded Stash"] = {
1216211,
1221100,
},
["Hyped"] = {
1216212,
},
["Unlucky"] = {
1216216,
},
["[DNT]Generic Power Bar Color - Light Blue/Storm"] = {
1216220,
},
["[DNT]Generic Full Energy (45 sec)"] = {
1216227,
},
["Hobgoblin Crate02 Hold (Top Only) [DNT]"] = {
1216228,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny A [DNT]"] = {
1216232,
},
["Shattering Shield"] = {
1216233,
},
["Plundered Artifacts"] = {
1216235,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny B [DNT]"] = {
1216237,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny C [DNT]"] = {
1216238,
},
["Shattered Shards"] = {
1216239,
1224342,
1224343,
1224375,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny D [DNT]"] = {
1216240,
},
["WQ - Complex 04 - Northeast Mana Forge - Explosion Bunny E [DNT]"] = {
1216241,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny A [DNT]"] = {
1216243,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny B [DNT]"] = {
1216245,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny C [DNT]"] = {
1216246,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny D [DNT]"] = {
1216247,
},
["WQ - Complex 04 - Northwest Mana Forge - Explosion Bunny E [DNT]"] = {
1216248,
},
["[DNT] Wastelander Smoke"] = {
1216249,
},
["[DNT] Nikki Despawn Timer"] = {
1216255,
},
["Rat Vial in Mouth [DNT]"] = {
1216257,
},
["Debug - Trait Test 1"] = {
1216268,
},
["Debug - Trait Test 2"] = {
1216270,
},
["Debug - Trait Test 3"] = {
1216271,
},
["Goblin KajaCola Hold, Sit medium [DNT]"] = {
1216281,
},
["Distracting Floatmingo"] = {
1216285,
},
["Thief's Fortune"] = {
1216289,
},
["[DNT] Leave Area"] = {
1216295,
},
["Cutpurse"] = {
1216300,
},
["Megacluster Munitions"] = {
1216302,
1216306,
1216307,
1216310,
1216312,
1216313,
1216315,
},
["[DNT] Ping Goblin"] = {
1216304,
},
["Blackwater Free Trial"] = {
1216305,
},
["Crimson Glaive"] = {
1216318,
1216502,
1216558,
1216918,
1229472,
1287453,
},
["Scrap Snack"] = {
1216334,
},
["Tar Turret"] = {
1216339,
1216344,
1216562,
},
["[DNT] Broker Hold Drink"] = {
1216392,
},
["A Light Touch"] = {
1216393,
1216394,
},
["Bashful Book"] = {
1216398,
},
["Detained"] = {
1216400,
},
["Score Bonus Area Trigger"] = {
1216403,
},
["Score Bonus"] = {
1216405,
},
["[UNUSED] Prototype Volunteer"] = {
1216407,
1216408,
1216409,
1216410,
},
["Product Deployment"] = {
1216411,
},
["Riding Pool Floaties + Drinking [DNT]"] = {
1216412,
},
["Blazing Beam"] = {
1216414,
1216415,
},
["Sha-Warped Cloud Serpent"] = {
1216422,
},
["Swimming + Cheering [DNT]"] = {
1216423,
},
["Unpublished Steamy Romance Novel"] = {
1216424,
1216427,
},
["Swimming + Shouting [DNT]"] = {
1216426,
},
["Steamy Romance Spoilers!"] = {
1216428,
1216429,
},
["Sha-Warped Riding Tiger"] = {
1216430,
},
["Sha-Warped Tea Set"] = {
1216435,
},
["Power Funnel"] = {
1216457,
},
["Ephemeral Bloodlust"] = {
1216459,
},
["Precise Cut"] = {
1216462,
},
["Lacerated"] = {
1216467,
},
["[DNT] Torch - In Combat"] = {
1216477,
},
["Holding Takeout Box [DNT]"] = {
1216478,
},
["Electrocution Matrix"] = {
1216491,
1216495,
1216524,
1217508,
1217766,
1217791,
1217793,
},
["Slug Slime"] = {
1216493,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Laugh and Beg (Hufton)"] = {
1216496,
},
["Cashout!"] = {
1216498,
1219264,
},
["Bombfield"] = {
1216505,
1216515,
1216516,
1216619,
},
["Apply Charged Armor Kit"] = {
1216517,
1216518,
1216519,
},
["Charged Armor Kit"] = {
1216520,
},
["[DNT] Cosmetic Hat"] = {
1216530,
},
["Blazing Royal Fire Hawk"] = {
1216542,
},
["Emblem Acquired [DNT]"] = {
1216543,
},
["<DNT> Summon Sand Elemental"] = {
1216545,
},
["<DNT> Summon Random (LQM)"] = {
1216546,
},
["<DNT> Summon Treasure"] = {
1216551,
1251912,
1260327,
},
["[DNT] KC: Larger Interact"] = {
1216553,
},
["[DNT] KC: Small Interact"] = {
1216554,
},
["Pay Them Back"] = {
1216556,
},
["Spatial Displacement"] = {
1216559,
},
["Precast Growth"] = {
1216560,
},
["Merriment"] = {
1216564,
},
["Double Down"] = {
1216565,
1216569,
},
["Bloodthirst Reset"] = {
1216567,
},
["Raging Blow Reset"] = {
1216568,
},
["Fel Missiles"] = {
1216570,
1216571,
},
["Bomb Voyage"] = {
1216574,
1216577,
1216870,
1218558,
},
["Gorilla Fan Cosmetic"] = {
1216575,
},
["[DNT]Generic Full Energy (35 sec)"] = {
1216588,
},
["Sacred Grove"] = {
1216591,
},
["Wrath of Kezan"] = {
1216593,
},
["Vigor of Kezan"] = {
1216594,
},
["Bankroll"] = {
1216601,
},
["Ratfang Toxin"] = {
1216603,
1216604,
1216605,
1216606,
},
["Conditional AnimKit - Surrender [DNT]"] = {
1216616,
},
["Snitch Disposal Unit"] = {
1216623,
1216688,
1216690,
1219401,
},
["Suspicious Energy Drink"] = {
1216625,
1216650,
},
["Gallagio Aquarium"] = {
1216628,
1216629,
},
["Decontaminate"] = {
1216631,
},
["Chest Game"] = {
1216632,
},
["Fish Stix"] = {
1216634,
1219402,
},
["Near the Fishes"] = {
1216635,
1216700,
},
["<DNT> Arrow Renderer"] = {
1216636,
},
["Gore Whirl"] = {
1216637,
1216643,
1270805,
},
["Shahata's Spear"] = {
1216644,
1216645,
},
["Set Up Camp"] = {
1216648,
1217504,
1217505,
1217506,
1278769,
},
["Excessive Pollutants"] = {
1216652,
1216656,
1216662,
},
["Reveal Intruders"] = {
1216654,
1216659,
},
["Place Crates"] = {
1216664,
},
["Silence Potion (DNT)"] = {
1216665,
},
["Slept with the Fishes"] = {
1216669,
},
["Gold In Hand"] = {
1216671,
},
["Jumbo Void Beam"] = {
1216674,
1216679,
},
["Flaming Flames"] = {
1216687,
},
["Trigger Line [DNT]"] = {
1216689,
},
["[DNT] Summon Windhunter"] = {
1216695,
1218204,
1221434,
},
["Repeatable Event - Dastardly Duos - Glubtok Teleport (50% Health)"] = {
1216704,
},
["Heroism Cannister (DNT)"] = {
1216711,
},
["Abyssal Volt"] = {
1216712,
1216770,
1216772,
1216773,
1216774,
},
["Ping Ray (DNT)"] = {
1216713,
},
["[DNT] Party Zone Visual - White"] = {
1216715,
},
["Shield Alert"] = {
1216717,
},
["Traverse the Rift"] = {
1216723,
},
["Oil Canister"] = {
1216731,
1216738,
1216739,
1216740,
},
["[DNT] Oil Canister Soak Visual"] = {
1216736,
},
["Landro's Loot Box Surprise"] = {
1216746,
},
["Burner Clock"] = {
1216749,
},
["[DNT] Ping Locus"] = {
1216751,
},
["Channel: Read Scroll"] = {
1216754,
},
["BIG Burner Clock"] = {
1216761,
1238804,
},
["[DNT] Party Zone Visual - Rainbow"] = {
1216766,
},
["Slimediver Goggles"] = {
1216771,
1218483,
},
["[DNT] Devouring Host - Void Terror Cosmetic"] = {
1216777,
},
["A New Paint-Job"] = {
1216778,
1216779,
1216780,
1216781,
1216782,
},
["Forward Charge"] = {
1216784,
1216790,
1216791,
1216792,
1216793,
},
["Path of the Circuit Breaker"] = {
1216786,
},
["Carrying Oil"] = {
1216788,
},
["Gold Aura"] = {
1216798,
},
["Purple Aura"] = {
1216799,
},
["Aura!"] = {
1216800,
},
["Carrying Cargo"] = {
1216801,
1223422,
1223430,
},
["Polarization Generator"] = {
1216802,
1216887,
1216893,
1217355,
1217357,
1217358,
},
["Carrying Clipboard"] = {
1216803,
},
["There's the Door"] = {
1216806,
},
["[DNT] Battery Positive Charge Cosmetics"] = {
1216808,
},
["Giga-Rocket Slam"] = {
1216812,
},
["[DNT] Battery Negative Charge Cosmetics"] = {
1216814,
},
["Void Pulsar"] = {
1216815,
1216821,
1216853,
1216858,
1216943,
},
["Fungal Bolt"] = {
1216819,
1270461,
1300609,
},
["Chomp!"] = {
1216823,
1253148,
},
["Contort Blood"] = {
1216826,
1216833,
},
["[DNT] Vexie Jump Charge"] = {
1216830,
1216835,
},
["Acidic Demise"] = {
1216831,
1216834,
1216838,
1216842,
1216843,
},
["All in!"] = {
1216837,
1216841,
},
["Holding a Wrench"] = {
1216846,
},
["Tagging Dart"] = {
1216851,
},
["Lumbering Rage"] = {
1216852,
},
["Bolstering Flames"] = {
1216860,
1266253,
},
["Maintain Summon - Narathe [DNT]"] = {
1216861,
1216862,
},
["Cheery Bomb"] = {
1216867,
},
["Channel: Read Book"] = {
1216868,
},
["Channel: Summon Void Rock"] = {
1216869,
},
["Faceless Mask of Multitudes"] = {
1216877,
1216878,
1216880,
},
["Strike it Rich"] = {
1216879,
},
["[DNT] PvP Override"] = {
1216883,
},
["Kaja'Cola Mega-Lite"] = {
1216884,
},
["Deaths (DNT)"] = {
1216886,
},
["\"Remodeling\""] = {
1216894,
},
["Control of the Dream - Reset Tracker"] = {
1216895,
},
["WQ - Complex 05 - Summon Assistant Engineer Om'vek [DNT]"] = {
1216897,
},
["Daily Break - Ferrfont"] = {
1216902,
},
["[DNT] 11.2 K'aresh - Cosmetic - Broker - Carry 11ET_Ethereal_Storage_Crate01_Open"] = {
1216904,
},
["WQ - Complex 05 - Throw Random Tool [DNT]"] = {
1216908,
},
["Posi-Polarization"] = {
1216911,
1221001,
1223141,
},
["[DNT]Skardyn Spawn Cosmetic"] = {
1216912,
},
["Flaming Stagnation"] = {
1216913,
},
["Extended Bankroll"] = {
1216914,
},
["[DNT]Voidstone Cosmetic Spawn"] = {
1216915,
},
["Ominous Oil Residue"] = {
1216916,
1216921,
1216922,
},
["health"] = {
1216920,
},
["Giga Boost"] = {
1216923,
},
["Conversation Aura: Talk/Point/Question/Showoff(SHADOW) [DNT]"] = {
1216924,
},
["Showoff(Shadow)>Applaud [DNT]"] = {
1216925,
},
["Khaz Algar Blacksmithing Specialization Reset"] = {
1216927,
},
["Spore Dispersal"] = {
1216929,
1216930,
1216959,
1216963,
1216974,
1258937,
1258938,
1258940,
},
["Add Decor 496 To Storage"] = {
1216931,
},
["Nega-Polarization"] = {
1216934,
1221002,
1223144,
},
["WQ - Complex 05 - Quest Item Loot Proc Aura [DNT]"] = {
1216935,
},
["Underpin's Grand Entrance"] = {
1216937,
},
["Fractal Burst"] = {
1216941,
},
["Searing Fel Flame"] = {
1216945,
1287627,
},
["Rally Call"] = {
1216948,
1217093,
},
["Foul Flames"] = {
1216950,
},
["Placing Crystal"] = {
1216952,
},
["Void Orbs"] = {
1216964,
},
["Polarization Blast"] = {
1216965,
1216989,
},
["Shadow Fling"] = {
1216967,
1243942,
},
["[DNT] Amp Interact Toggle"] = {
1216969,
},
["Back to Work!"] = {
1216970,
},
["Sleep (bigger Z's)"] = {
1216972,
1224672,
},
["DNT - Edge Glow Visual"] = {
1216975,
},
["Wattage (Trash Version)"] = {
1216977,
},
["Puncturing Bite"] = {
1216985,
1271749,
},
["Recently Damaged By Blizzard"] = {
1216988,
},
["[DNT]Energize Earth"] = {
1216990,
},
["Reveal the Unseen"] = {
1216991,
1216994,
1216995,
},
["Channel: Shadow Hands + Party Face and Kneel [DNT]"] = {
1216992,
},
["Ferocious Pounce"] = {
1216996,
1217004,
1217010,
1217014,
1217021,
1253775,
1265305,
1265306,
1265308,
},
["K'aresh Soul Shard"] = {
1216999,
},
["0.x.x - Quest - Template - Item Loot Proc Aura (Copy Me) [DNT]"] = {
1217002,
},
["Channel: Shadow Hands + Party Face and Channel Omni [DNT]"] = {
1217008,
},
["Khaz Algar Alchemy Specialization Reset"] = {
1217009,
},
["Xal'atath's Bargain: Pulsar"] = {
1217015,
1217019,
1272894,
},
["Khaz Algar Enchanting Specialization Reset"] = {
1217020,
},
["Khaz Algar Engineering Specialization Reset"] = {
1217022,
},
["Khaz Algar Herbalism Specialization Reset"] = {
1217023,
},
["Khaz Algar Inscription Specialization Reset"] = {
1217024,
},
["Khaz Algar Jewelcrafting Specialization Reset"] = {
1217025,
},
["Khaz Algar Leatherworking Specialization Reset"] = {
1217026,
},
["Khaz Algar Mining Specialization Reset"] = {
1217027,
},
["Khaz Algar Skinning Specialization Reset"] = {
1217028,
},
["Khaz Algar Tailoring Specialization Reset"] = {
1217029,
},
["Midnight Blacksmithing Specialization Reset"] = {
1217033,
1306101,
},
["Midnight Alchemy Specialization Reset"] = {
1217034,
1306100,
},
["Midnight Enchanting Specialization Reset"] = {
1217035,
1306102,
},
["Midnight Engineering Specialization Reset"] = {
1217036,
1292554,
1306103,
},
["Midnight Herbalism Specialization Reset"] = {
1217037,
1306104,
},
["Midnight Inscription Specialization Reset"] = {
1217038,
1306105,
},
["Midnight Jewelcrafting Specialization Reset"] = {
1217039,
1306106,
},
["Midnight Leatherworking Specialization Reset"] = {
1217040,
1306107,
},
["Midnight Mining Specialization Reset"] = {
1217041,
1306108,
},
["Midnight Skinning Specialization Reset"] = {
1217042,
1306109,
},
["Midnight Tailoring Specialization Reset"] = {
1217043,
1306110,
},
["Dragon Isles Blacksmithing Specialization Reset"] = {
1217044,
},
["Dragon Isles Alchemy Specialization Reset"] = {
1217045,
},
["Dragon Isles Enchanting Specialization Reset"] = {
1217046,
},
["Dragon Isles Engineering Specialization Reset"] = {
1217047,
},
["Dragon Isles Herbalism Specialization Reset"] = {
1217048,
},
["Dragon Isles Inscription Specialization Reset"] = {
1217049,
},
["Dragon Isles Jewelcrafting Specialization Reset"] = {
1217050,
},
["Dragon Isles Leatherworking Specialization Reset"] = {
1217051,
},
["Dragon Isles Mining Specialization Reset"] = {
1217052,
},
["Dragon Isles Skinning Specialization Reset"] = {
1217053,
},
["Dragon Isles Tailoring Specialization Reset"] = {
1217054,
},
["Foot-Blasters"] = {
1217083,
1217115,
1217231,
1219004,
1219005,
1219054,
1219055,
},
["Ethereal Energy"] = {
1217091,
},
["Ethereal Protection"] = {
1217096,
1251553,
},
["Consuming Hex"] = {
1217097,
},
["Ethereal Reaping"] = {
1217101,
1223417,
1223419,
1251545,
},
["Sniper's Advantage"] = {
1217102,
1217104,
},
["Ethereal Reconstitution"] = {
1217103,
1223440,
1223446,
1251549,
},
["[PH] Drain Interact"] = {
1217106,
},
["Test Spell 2 [DNT]"] = {
1217121,
},
["Maintain Summon - Air Spirit [DNT]"] = {
1217133,
1217134,
},
["Wind Fall"] = {
1217136,
},
["Prized Legend's Pennant"] = {
1217166,
},
["Xal'atath Stay Awhile Heard [DNT]"] = {
1217168,
},
["Ethereal Trigger [DNT]"] = {
1217176,
},
["Add Decor 495 To Storage"] = {
1217177,
},
["Add Decor 497 To Storage"] = {
1217178,
},
["[DNT] Narathe - The Wastes - START PING"] = {
1217179,
},
["Collect Sturdy Wooden Chair"] = {
1217181,
},
["Area Limit [DNT]"] = {
1217183,
},
["[DNT]Underpin Player Entrance Conversation"] = {
1217187,
1217188,
},
["Kick Can"] = {
1217193,
1217218,
1217233,
1218137,
1218138,
1218139,
1218144,
1218145,
1218146,
1218147,
},
["[DNT]Underpin Death"] = {
1217194,
},
["[DNT] Courier Visual"] = {
1217198,
},
["Nether Conduit"] = {
1217199,
},
["[DNT] RP Chat Bubble on Aethas"] = {
1217208,
},
["Springy Rolls"] = {
1217209,
},
["[DNT] Domesticated"] = {
1217210,
},
["[DNT] Eat or Drink - Boar"] = {
1217211,
},
["Hearty Baos"] = {
1217212,
},
["Sauced Crab"] = {
1217213,
},
["C.H.E.T.T. List"] = {
1217214,
1219071,
1219077,
1219079,
1219241,
1220582,
},
["Normal Hat"] = {
1217215,
},
["Well Feasted NOT USED"] = {
1217219,
},
["Necroray Lasso: Interaction Spell"] = {
1217220,
},
["[DNT] Kicked"] = {
1217221,
1217234,
},
["Necroray Lasso: Area Trigger Dummy"] = {
1217222,
},
["Well Feasted"] = {
1217224,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1217225,
},
["11.1 Renown - Delves - Purchaseable Rare Delve Key - 1"] = {
1217226,
},
["Cosmetic - Loot Sparkles (Base, 0.5)"] = {
1217228,
},
["Crimson Shreddertank"] = {
1217235,
},
["[DNT] RP Chat Bubble on Khadgar"] = {
1217238,
},
["Picking up Keeza's B.B.B.F.G."] = {
1217243,
},
["[DNT] Gun Visual"] = {
1217244,
},
["Big Winner!!!"] = {
1217245,
},
["Keeza's B.B.B.F.G."] = {
1217246,
1217250,
1217253,
1217312,
1218380,
1218390,
},
["Empty Pockets"] = {
1217249,
},
["Locking On..."] = {
1217251,
},
["FIRE!!!"] = {
1217254,
1217258,
1218416,
1218417,
1218422,
1224131,
},
["Bullies Deterred - Start Conversation [DNT]"] = {
1217256,
},
["Bullies Deterred - Start Conversation OR Ping Golem [DNT]"] = {
1217257,
},
["Screwed!"] = {
1217261,
1220396,
},
["[DNT] Promoter RP Intro"] = {
1217263,
1217270,
},
["Crates Moved - Start Conversation [DNT]"] = {
1217267,
},
["Crates Moved - Start Conversation OR Ping Golem [DNT]"] = {
1217269,
},
["[DNT] Despawn Timer Reset"] = {
1217271,
},
["Children Slimed - Start Conversation [DNT]"] = {
1217272,
},
["Children Slimed - Start Conversation OR Ping Golem [DNT]"] = {
1217273,
},
["[DNT] Malfunctioning"] = {
1217274,
},
["Kill Credit: Delivery Goblin 4"] = {
1217276,
},
["Nikki Kill Credit Aura [DNT]"] = {
1217277,
},
["Another in the Bag"] = {
1217290,
1217837,
},
["Time-Release Crackle"] = {
1217292,
1217293,
},
["[DNT] 8.0 Carry Sack New Anim"] = {
1217299,
},
["Phase Orb"] = {
1217305,
},
["S.P.H.E.R.E."] = {
1217306,
},
["[DNT] Cosmetic Passenger"] = {
1217308,
},
["[DNT] Mirror Image Reverse Cast"] = {
1217309,
},
["[DNT] Ping Player Clone"] = {
1217310,
},
["Kick to the Shins"] = {
1217311,
},
["[DNT] Ride Vehicle Seat 2"] = {
1217314,
},
["[DNT] Summon Passenger"] = {
1217315,
},
["[DNT] Zeppelin"] = {
1217317,
1217588,
1218164,
},
["[DNT] Cancel Auras + Despawn Summons"] = {
1217318,
},
["Unmoored"] = {
1217321,
1217616,
1217623,
1313487,
},
["Set Element to see Random Hats (DNT)"] = {
1217323,
},
["Set Element to not see Random Hats (DNT)"] = {
1217324,
},
["Take a Selfie!"] = {
1217326,
},
["Invading Shriek"] = {
1217327,
1217330,
1217331,
1231850,
},
["Summon Arator The Redeemer"] = {
1217332,
1217334,
},
["Paint - Green [DNT]"] = {
1217338,
},
["Lost Mare of the Maddening Faire"] = {
1217340,
},
["Lively Darkmoon Charger"] = {
1217341,
},
["Violet Darkmoon Charger"] = {
1217342,
},
["Snowy Darkmoon Charger"] = {
1217343,
},
["Malefic Wave"] = {
1217345,
1217384,
1224478,
1226465,
1263424,
1315369,
},
["Hobgoblin Paint Bucket Dripping Hold (Left Hand) [DNT]"] = {
1217346,
},
["[DNT] Phase Diving Cosmetic"] = {
1217347,
},
["[DNT] Phase Saboteur Cosmetic"] = {
1217349,
1237904,
},
["Picking Filter"] = {
1217354,
},
["Zee's Thug Hotline"] = {
1217356,
1217829,
},
["Ignition Burst"] = {
1217359,
},
["Worthless Adorations"] = {
1217361,
1217362,
1217368,
1217369,
},
["Stockpile Protection Coil"] = {
1217378,
1217379,
},
["[DNT] Amp Aura Cancel"] = {
1217385,
},
["Tracking Quest - Pandaren Heritage - Alliance [DNT]"] = {
1217416,
},
["Tracking Quest - Pandaren Heritage - Horde [DNT]"] = {
1217417,
},
["Call My Agent"] = {
1217418,
1217433,
},
["Call Thwack Jack"] = {
1217427,
},
["Cull the Herd"] = {
1217429,
1217430,
},
["Call Pocket Ace"] = {
1217431,
},
["Call Snake Eyes"] = {
1217432,
},
["Born to Kill"] = {
1217434,
},
["Call My Broker"] = {
1217435,
1217449,
},
["Toxic Regurgitation"] = {
1217436,
1217438,
1217439,
1227745,
1227748,
1244627,
1295653,
1302803,
1303992,
1304016,
1304022,
},
["Call My Mother"] = {
1217437,
1217452,
},
["Conversation: Shul'Ka Leaves [DNT]"] = {
1217448,
},
["Golden Ghost Visual"] = {
1217455,
1220632,
},
["Captain's Orders"] = {
1217461,
1217463,
},
["Space-Time Rupture"] = {
1217462,
},
["Eitrigg's Memories"] = {
1217469,
1217486,
1217534,
},
["Waves Done Ping LW [DNT]"] = {
1217473,
},
["Teleport from Eitrigg Flashback"] = {
1217483,
},
["Splish Splash"] = {
1217496,
},
["[DNT] Eat"] = {
1217498,
},
["[DNT]Rare Killed"] = {
1217499,
},
["[DNT] Ping Summon - Speed Boost"] = {
1217501,
},
["[DNT] Ping Speed Boost Bunny"] = {
1217503,
},
["Hobgoblin SludgeContainer01 Hold [DNT]"] = {
1217507,
},
["Speed Dialing"] = {
1217510,
},
["Party Rocket"] = {
1217512,
1217561,
1223122,
1223123,
1230349,
},
["Party Crashing Rocket"] = {
1217513,
1217514,
1223124,
1223126,
},
["Forest Dweller's Muddied Attire"] = {
1217517,
},
["[DNT] Trolltides Active"] = {
1217519,
},
["Eitrigg's Memories - Teleport"] = {
1217521,
},
["Dire Cleave"] = {
1217524,
},
["Despawn Lava Waves [DNT]"] = {
1217527,
},
["[DNT] Ping Sphere Target"] = {
1217529,
},
["Demoralised"] = {
1217530,
},
["[DNT] Summoned Orb Area Trigger Creation"] = {
1217531,
},
["[DNT] Death Cosmetic"] = {
1217532,
},
["Poisoned Barbs"] = {
1217535,
1217549,
},
["[DNT] Summoned Orb Area Trigger Special Action Button Controller"] = {
1217540,
},
["[DNT] Ground Slam"] = {
1217541,
1217550,
},
["[DNT] Ground Slam - Ping"] = {
1217542,
},
["Fel Gorge"] = {
1217547,
},
["Turalyon's Tale - Teleport"] = {
1217557,
},
["Juiced!"] = {
1217564,
1217797,
1218233,
1220988,
},
["Activating Free Trial"] = {
1217568,
},
["Health Boost (DNT)"] = {
1217576,
},
["Spore Proc V2 (DNT)"] = {
1217577,
},
["[DNT] Dummy Ping - Apply Costume"] = {
1217580,
},
["[DNT] Venture Barrel"] = {
1217581,
},
["Grow V2 (DNT)"] = {
1217582,
},
["Well-Connected"] = {
1217583,
},
["Turalyon's Tale"] = {
1217585,
1217586,
1217599,
},
["Forest Dweller's Butterfly Attire"] = {
1217591,
},
["Forest Dweller's Blooming Attire"] = {
1217592,
},
["Forest Dweller's Rooted Attire"] = {
1217593,
},
["Whispering Waves"] = {
1217598,
1217600,
1223524,
},
["Lothar's Bane"] = {
1217609,
1217620,
1217621,
},
["Empowered Void Spear"] = {
1217611,
},
["[DNT] Mech Boss Stalker"] = {
1217612,
},
["Dastardly Duos"] = {
1217613,
1240336,
},
["Refinery Fast Mover"] = {
1217614,
},
["Call Greater Dreadstalker"] = {
1217615,
},
["Demonic Hunger"] = {
1217617,
},
["Goblin hold Broom [DNT]"] = {
1217618,
1223688,
1223690,
},
["[DNT] Sweep"] = {
1217619,
},
["Therazane's Resilience"] = {
1217622,
},
["[DNT] Unmoored"] = {
1217624,
},
["RP Scene Tribute Convo"] = {
1217628,
},
["[DNT] Gun Held"] = {
1217630,
},
["Escape Dragon Hawk"] = {
1217631,
},
["Corroding Spittle"] = {
1217633,
1228198,
},
["Frenzybolt"] = {
1217634,
},
["Flesh Feast"] = {
1217635,
1217643,
},
["Repeatable Event - Dastardly Duos - Animatronic - Gear Grabbed"] = {
1217637,
1234245,
},
["Shadowlands Intro"] = {
1217640,
},
["Shadowlands Factions"] = {
1217641,
},
["Dragonflight Intro"] = {
1217642,
},
["Dragonflight - Amirdrasill Planted"] = {
1217644,
},
["Dragonflight - Iridikron and the Dark Heart"] = {
1217645,
},
["Arcanomatrix Atomizer"] = {
1217649,
1226331,
1231803,
1232268,
1235178,
1235822,
},
["Congealing Glop"] = {
1217658,
1217659,
},
["Congealed Glop"] = {
1217660,
},
["Thwack Thwack Thwack!"] = {
1217665,
},
["Elemental Fire Raptor Transform"] = {
1217668,
},
["Elemental Frost Raptor Transform"] = {
1217669,
},
["Elemental Lightning Raptor Transform"] = {
1217670,
},
["Hobgoblin KajaCola Hold, Sit Ground [DNT]"] = {
1217671,
},
["Voidsplash"] = {
1217673,
},
["Gutstab"] = {
1217675,
},
["Fan of Stabs"] = {
1217676,
},
["Flesh Wound"] = {
1217677,
},
["Add Decor 378 To Storage"] = {
1217678,
},
["TEMP BLOCKOUT PHASE AURA - npcs at amani pass end [DNT]"] = {
1217681,
},
["Messed Up"] = {
1217685,
},
["[DNT] Snowball Orb Transform - Broker"] = {
1217690,
},
["Place Enchanted Candle"] = {
1217691,
},
["Holding Candles"] = {
1217692,
},
["Thwackin' Time"] = {
1217695,
},
["[DNT] Hazard Missile"] = {
1217697,
},
["Stabbin' Time"] = {
1217698,
},
["[DNT] Hazard Periodic Aura"] = {
1217700,
},
["[DNT] Transmitter"] = {
1217701,
},
["Repeatable Event - Dastardly Duos - Score Placard - Area Trigger"] = {
1217702,
},
["[DNT] Hazard Impact"] = {
1217703,
},
["[DNT] Push Loot from Orb"] = {
1217706,
},
["Pick Up Bundle of Candles"] = {
1217708,
},
["[DNT] Harandir Ghost Effect"] = {
1217709,
1235544,
1235550,
},
["Demolition Dome - Summoned Public Client Scene Crowd [DNT]"] = {
1217710,
},
["[DNT] Malfuncitoning Equipment Cosmetic"] = {
1217712,
},
["[DNT] Transmitter Communication"] = {
1217713,
1217716,
},
["[DNT] Worm Idle"] = {
1217714,
},
["[DNT] Bio Worm Spawm Spell"] = {
1217717,
},
["[DNT] Bio Worm Idle Missile"] = {
1217718,
},
["Shootin' Time"] = {
1217721,
},
["Trick Shot"] = {
1217723,
},
["[DNT] Water Cannon"] = {
1217726,
1217800,
},
["Slicing Pie"] = {
1217730,
},
["Demonfire Flurry"] = {
1217731,
},
["Hawk Bazooka"] = {
1217732,
},
["Pie"] = {
1217734,
},
["RP Skip Credit [DNT]"] = {
1217736,
},
["[DNT] Boss to Clip Beam Aura"] = {
1217737,
},
["[DNT] Cosmetic Arcane Lightning FX"] = {
1217738,
},
["[DNT] Prelaunch 01 Rift Event"] = {
1217741,
},
["[DNT] Clip Active Visual"] = {
1217742,
},
["Fungal Trail"] = {
1217744,
1217745,
},
["Holding Object"] = {
1217747,
},
["Hold Burger [DNT]"] = {
1217749,
1217764,
},
["(DNT) Knockback"] = {
1217754,
1233430,
1291830,
},
["Ghoul Birth"] = {
1217759,
},
["The Big G"] = {
1217760,
},
["[DNT] Arcane Glow"] = {
1217761,
},
["Temp Candle aura (DNT)"] = {
1217767,
},
["Cosmetic - SitChairHigh (Lower Body Anim Kit) - Breakable [DNT]"] = {
1217768,
},
["Jackpot!"] = {
1217769,
1217798,
1218033,
1218612,
1219034,
},
["Mod Speed -5% to 5%"] = {
1217770,
},
["{DNT} Arcaneform"] = {
1217777,
},
["[DNT] Cosmetic Death Nova"] = {
1217782,
},
["Trigger Circle [DNT]"] = {
1217785,
1248691,
1249496,
1249497,
1249498,
1281548,
},
["Manhunter"] = {
1217788,
},
["Grievous Injury"] = {
1217789,
},
["Holding Totems"] = {
1217807,
},
["Place Air Totem"] = {
1217815,
},
["Fiery Jaws"] = {
1217817,
1217819,
1217821,
},
["Bullies Deterred - Talked to Bully Conversation [DNT]"] = {
1217818,
},
["Goon Squad, Roll Out!"] = {
1217823,
},
["Cancel Convo 1 [DNT]"] = {
1217825,
},
["Cancel Convo 2 [DNT]"] = {
1217826,
},
["Cancel Convo 3 [DNT]"] = {
1217827,
},
["Cancel Convo 4 [DNT]"] = {
1217828,
},
["Picking Lock"] = {
1217831,
},
["[DNT]Generic Power Bar Color - Blueish Black/Void"] = {
1217834,
},
["[DNT] Patron Rename Spell"] = {
1217838,
},
["Ensemble: Template"] = {
1217839,
},
["[DNT] Ground Slam - Force Summoner Cast"] = {
1217840,
},
["Create Parts"] = {
1217841,
1217861,
},
["Rain [DNT]"] = {
1217845,
},
["[DNT] Bike Controller"] = {
1217849,
1217851,
},
["[DNT] News Hawker"] = {
1217850,
},
["[DNT] Clear Voltage"] = {
1217865,
},
["[DNT] Lost Tourist Helped"] = {
1217867,
},
["[DNT] Maintain Advert - I'm Lost"] = {
1217870,
},
["Bad Omens"] = {
1217882,
1217902,
},
["[DNT] Void Crystal"] = {
1217886,
},
["[DNT] KC: Flying Target"] = {
1217887,
},
["Experimental Goblin-FUEL Supplement"] = {
1217891,
1218267,
1218268,
1218269,
1218270,
1218272,
},
["Collect Circular Woolen Rug"] = {
1217904,
},
["Repeatable Event - Dastardly Duos - Powerup - Cheery Bomb onInteract"] = {
1217908,
},
["Add Decor 520 To Storage"] = {
1217909,
},
["[NOT USED] Open Mysterious Satchel"] = {
1217910,
},
["Open Mysterious Satchel"] = {
1217911,
1219030,
},
["[DNT] Ground Flyer Spawn Spell"] = {
1217912,
},
["Dark Burn"] = {
1217913,
1217915,
},
["[DNT] Flyer Spawn Spell"] = {
1217914,
},
["Gather Contraband"] = {
1217916,
},
["Large Webbing"] = {
1217917,
1217919,
1217920,
1217921,
1217922,
},
["Score Stats"] = {
1217924,
},
["Task Complete!"] = {
1217931,
1217935,
1217944,
1217945,
1217946,
1217947,
1217955,
1219246,
1219249,
1219252,
1219256,
1219258,
1219262,
},
["Puntable Toy Area Trigger Aura [DNT]"] = {
1217934,
},
["Release Demon"] = {
1217937,
},
["Light Infused"] = {
1217938,
1258659,
1258662,
},
["Lifetreading"] = {
1217941,
},
["Start Up"] = {
1217943,
},
["Lean [DNT]"] = {
1217957,
},
["Loaded Pistol"] = {
1217960,
1217963,
1217983,
},
["Concealed Pistol"] = {
1217961,
},
["Shimmermist Free Runner"] = {
1217965,
},
["Look Here Visual [DNT]"] = {
1217967,
},
["Doomsploded"] = {
1217975,
},
["Slime Pool [DNT]"] = {
1217976,
},
["Road Rage!"] = {
1217985,
},
["[DNT] Conditional CTR Aura"] = {
1217986,
},
["Combination Canisters"] = {
1217987,
},
["Luck of the Draw!"] = {
1217990,
1218114,
1218115,
1218163,
1218553,
1218601,
1219012,
1226058,
},
["Throw Shipment"] = {
1217991,
},
["Pearlescent Butterfly"] = {
1217994,
},
["Light Pulse"] = {
1217996,
},
["12.1 Drew Test"] = {
1217997,
},
["Goblin - Wearing Chef Hat [DNT]"] = {
1218000,
},
["Potent Mutagen"] = {
1218003,
1218004,
},
["Heretic Detector"] = {
1218005,
},
["[DNT] Void Cosmetic"] = {
1218006,
},
["Crab-a-bomb Barrage"] = {
1218008,
1218017,
1218021,
1218024,
1218029,
},
["Repeatable Event - Dastardly Duos - Spotlight, Large"] = {
1218011,
},
["Ruby Butterfly"] = {
1218012,
},
["Spring Butterfly"] = {
1218013,
},
["Night Court Courier"] = {
1218014,
},
["[DNT] Summon Passenger - Maintain"] = {
1218015,
},
["Food Fight - Hamburger [DNT]"] = {
1218016,
},
["Food Fight - Fish [DNT]"] = {
1218020,
},
["Food Fight - Hotdog [DNT]"] = {
1218022,
},
["Food Fight - Mutton Leg [DNT]"] = {
1218023,
},
["Food Fight - Crab [DNT]"] = {
1218025,
},
["Food Fight - Mallet [DNT]"] = {
1218026,
},
["Food Fight - Orange Can [DNT]"] = {
1218027,
},
["Food Fight - Pink Can [DNT]"] = {
1218028,
},
["Swabbie's Lockbox"] = {
1218030,
},
["Ping Golem - Cancel Crates [DNT]"] = {
1218032,
},
["Pay 2 Air"] = {
1218034,
1218037,
1230773,
1230775,
},
["Throw 11XP_Special_JunkYard_Bomb01 [DNT]"] = {
1218035,
},
["Crab-a-bomb Backfire!"] = {
1218036,
},
["Woven-in Grenades"] = {
1218039,
1218041,
1218042,
1218043,
},
["KC: Flight Target [DNT]"] = {
1218040,
},
["Primordial Storm"] = {
1218047,
1218090,
1218125,
},
["Goon Squad's Strength"] = {
1218049,
},
["Gold [DNT]"] = {
1218058,
1218059,
},
["Gold Fuse"] = {
1218061,
},
["Diseased Larva Burst"] = {
1218063,
},
["Emerald Snail"] = {
1218069,
},
["Bullet"] = {
1218076,
1218077,
},
["Ensemble: Topsy Turvy Mask Set"] = {
1218079,
},
["Refraction Module"] = {
1218084,
},
["Tempest Unleashed"] = {
1218088,
},
["KC: Supplies Destroyed [DNT]"] = {
1218095,
},
["Disapproval of the Crowd"] = {
1218096,
1218098,
1218102,
1219484,
},
["Teleport: Operation: Floodgate"] = {
1218105,
},
["(DNT) Knockback Self - Short"] = {
1218107,
},
["(DNT) Knockback Self - Medium"] = {
1218108,
},
["(DNT) Knockback Self - Long"] = {
1218109,
1245348,
},
["Add Keystone Affix: Xal'atath's Bargain: Pulsar"] = {
1218110,
},
["Primordial Fire"] = {
1218113,
},
["Primordial Frost"] = {
1218116,
},
["Primordial Lightning"] = {
1218118,
},
["KC: Portal Controller [DNT]"] = {
1218126,
},
["Junksaws"] = {
1218127,
1218140,
},
["Burning Candles"] = {
1218130,
1218131,
1218132,
1218133,
1218135,
},
["Explosive Powder"] = {
1218150,
1218151,
},
["Flaming Wreckage"] = {
1218153,
1219470,
},
["Steamwheedle Cartel Banner"] = {
1218160,
},
["Blackwater Cartel Banner"] = {
1218161,
},
["Venture Co. Banner"] = {
1218162,
},
["Add Decor 373 To Storage"] = {
1218165,
},
["Add Decor 374 To Storage"] = {
1218166,
},
["Collect Three-Candle Wrought Iron Chandelier"] = {
1218167,
},
["Add Decor 379 To Storage"] = {
1218168,
},
["Collect Wrought Iron Floor Lamp"] = {
1218169,
},
["Add Decor 388 To Storage"] = {
1218170,
},
["Add Decor 389 To Storage"] = {
1218171,
},
["Add Decor 390 To Storage"] = {
1218172,
},
["\"Garbage\" Collection"] = {
1218173,
1218174,
},
["Payday"] = {
1218175,
},
["Trash Shot"] = {
1218177,
},
["Void Infused Pyreburn Detonation"] = {
1218186,
1218190,
},
["[DNT] Cannister Cosmetics"] = {
1218188,
},
["Incrementing Account Data"] = {
1218192,
},
["Incrementing Character Data"] = {
1218193,
},
["Void Infused Pyreburn Oil"] = {
1218194,
1218217,
1218218,
},
["[DNT] Debug - Intermission Sequence"] = {
1218196,
1236808,
},
["[DNT] Cannister Channel"] = {
1218197,
},
["[DNT] Meet Kendo"] = {
1218200,
},
["[DNT] Meet Atom"] = {
1218201,
1218244,
},
["Metallic Crunch"] = {
1218202,
},
["Summon Bound Void Terror"] = {
1218206,
},
["[DNT] Summon Random Void Pet"] = {
1218207,
},
["Summon Bound Voidstalker"] = {
1218208,
},
["Scale Up 1"] = {
1218213,
},
["Scale Up 2"] = {
1218214,
},
["Scale Up 3"] = {
1218215,
},
["Cannister Channel"] = {
1218222,
},
["Magnetic Rampage"] = {
1218224,
1218227,
1218231,
},
["AICast [DNT]"] = {
1218228,
},
["Void-Scarred Gryphon"] = {
1218229,
},
["Nexus Fracture"] = {
1218230,
1226341,
1226607,
1226608,
},
["Punt [DNT]"] = {
1218237,
},
["Cage Opened Ping [DNT]"] = {
1218245,
},
["Floating Skeleton [DNT]"] = {
1218247,
},
["Haywire Wattage"] = {
1218250,
},
["Nasty Sneeze"] = {
1218252,
1218261,
1218263,
1218265,
},
["Fiery Toy Bolt"] = {
1218257,
},
["Giant Punch"] = {
1218258,
},
["Deploy Mecha-Scrapper"] = {
1218259,
},
["Sparky Toy Bolt"] = {
1218260,
},
["Immune Toy [DNT]"] = {
1218262,
},
["Tiny Punch"] = {
1218273,
},
["Cancel All [DNT]"] = {
1218274,
},
["[DNT] Debug - Intermission Berserk Sequence"] = {
1218284,
},
["[DNT] End Combat Section - Ping"] = {
1218286,
},
["[DNT] Kill Count Stacks"] = {
1218287,
},
["[DNT] Intermission Player Cosmetics"] = {
1218288,
},
["[DNT] Place Aura on Demon Creator"] = {
1218289,
},
["Fel Ground"] = {
1218290,
1224000,
1231192,
},
["[DNT] Search Credit"] = {
1218292,
},
["Bugbrain"] = {
1218293,
},
["Not Feeling Quite Right"] = {
1218294,
1218298,
},
["Noggenfogger Select UP"] = {
1218297,
},
["Noggenfogger Select DOWN"] = {
1218300,
},
["Prototype Auto-Advertiser"] = {
1218301,
1218304,
},
["Punctured"] = {
1218302,
},
["Void-Forged Stallion"] = {
1218305,
},
["Void-Scarred Pack Mother"] = {
1218306,
},
["Void-Scarred Windrider"] = {
1218307,
},
["Electropuncture Test Model"] = {
1218310,
1218315,
},
["Noggenfogger Select FRESH"] = {
1218311,
},
["[DNT] Incense Cosmetic"] = {
1218312,
},
["Ny'alothan Shadow Worm"] = {
1218314,
},
["Corruption of the Aspects"] = {
1218316,
},
["Void-Crystal Panther"] = {
1218317,
1226650,
},
["Voidsplosion"] = {
1218319,
},
["Create Bugbrain [DNT]"] = {
1218320,
},
["Gazlowe Places the Bombs"] = {
1218324,
},
["Remove Bombs"] = {
1218328,
},
["Shadow Chains [DNT]"] = {
1218331,
},
["Giga Zap"] = {
1218332,
},
["Thunderous Outrage"] = {
1218335,
1218336,
1218337,
},
["[DNT] Splatball Explosion"] = {
1218339,
1218340,
},
["Unstable Shrapnel"] = {
1218342,
},
["Upgraded Bloodtech"] = {
1218344,
},
["RTC [DNT]"] = {
1218346,
},
["Crowd Divider"] = {
1218353,
1218354,
1218355,
1218356,
},
["Ensemble: Cloak of Infinite Potential"] = {
1218357,
},
["Andy Test Checklist Player Choice"] = {
1218359,
},
["Cleanup After Cutscene ERD [DNT]"] = {
1218362,
},
["Haywire Workshop"] = {
1218365,
1218377,
1218382,
1218385,
1218386,
1218703,
1220467,
1227423,
1227436,
1227437,
1227438,
1227439,
1227440,
},
["Time Flicker"] = {
1218368,
},
["[DNT] Time Flicker"] = {
1218369,
},
["Eye of Chaos"] = {
1218378,
},
["Void-Scarred Parrot"] = {
1218379,
},
["Void-Scarred Scorpid"] = {
1218381,
},
["Void-Scarred Tallstrider Chick"] = {
1218383,
},
["Add Decor 521 To Storage"] = {
1218384,
},
["[DNT] Diluted Potion of Celerity [Do Not Use]"] = {
1218387,
},
["Mysterious Celerity"] = {
1218388,
1296483,
},
["[DNT] Concentrated Potion of Celerity [Do Not Use]"] = {
1218389,
},
["Choosing Weapon"] = {
1218391,
},
["Darkfuse Bazooka"] = {
1218392,
1218398,
},
["Darkfuse Shockrod"] = {
1218393,
1218399,
},
["Darkfuse Firecrackers"] = {
1218394,
1218400,
},
["Darkfuse Powershot"] = {
1218395,
1218401,
},
["Darkfuse Neckslicer"] = {
1218396,
1218402,
},
["Call Xal'atath"] = {
1218404,
1218474,
1218480,
},
["Marked as Prey"] = {
1218405,
1263168,
},
["Ritual Shielding"] = {
1218407,
1259928,
},
["Repeatable Event - Dastardly Duos - Score - Kill Score, Bonus (after the fight)"] = {
1218408,
},
["[DNT] Xal'atath - Skiff"] = {
1218410,
1218475,
1218481,
},
["Throwin' Sawblade"] = {
1218412,
1218413,
},
["Authentic Undermine Clam Chowder"] = {
1218414,
},
["Personal Fishing Barge"] = {
1218420,
1218424,
1218425,
},
["Splendid Fireworks"] = {
1218421,
},
["Faerin  Name Change [DNT]"] = {
1218430,
},
["Joseph Name Change [DNT]"] = {
1218434,
},
["Storefront-in-a-Box"] = {
1218435,
1218436,
},
["Chew Scrap"] = {
1218438,
},
["D.I.S.C.O."] = {
1218440,
1218446,
},
["Machine Gob's Iron Grin"] = {
1218442,
},
["Fulminous Roar"] = {
1218447,
},
["[DNT] Diluted Potion of Swiftstrike [Do Not Use]"] = {
1218453,
},
["Mysterious Swiftstrike"] = {
1218454,
},
["[DNT] Concentrated Potion of Swiftstrike [Do Not Use]"] = {
1218456,
},
["Jot Notes"] = {
1218459,
},
["Trash Heap Volley"] = {
1218461,
1218462,
},
["Machine Gob's Hiccup"] = {
1218463,
},
["Trashed"] = {
1218464,
},
["Server"] = {
1218465,
},
["Entertainer"] = {
1218467,
},
["Machine Gob's Big Grin"] = {
1218469,
},
["Machine Gob's Iron Bonk"] = {
1218470,
},
["Machine Gob's Bellowing Laugh"] = {
1218471,
},
["Dam Depths"] = {
1218472,
1218473,
},
["Geya'rah Name Change [DNT]"] = {
1218486,
},
["Scatterbomb Canisters"] = {
1218488,
1218489,
1218490,
1218491,
1218492,
1218493,
1220445,
1220446,
},
["Discharged Giga Bomb"] = {
1218494,
1218982,
1218985,
1218986,
1218987,
1218989,
1218990,
1218991,
1218992,
1226488,
},
["[DNT] Diluted Potion of Tenacity [Do Not Use]"] = {
1218496,
},
["Mysterious Tenacity"] = {
1218497,
},
["[DNT] Concentrated Potion of Tenacity [Do Not Use]"] = {
1218498,
},
["[DNT] Diluted Potion of Revivification [Do Not Use]"] = {
1218501,
},
["[dnt] Mysterious Revivification"] = {
1218502,
},
["[DNT] Concentrated Potion of Revivification [Do Not Use]"] = {
1218503,
},
["Giga Blast Residue"] = {
1218504,
1218513,
},
["[Do not use]Arcane Beam"] = {
1218510,
1218512,
1218544,
1218568,
1218588,
1218590,
1223618,
1224278,
1224280,
1224283,
1224284,
1224286,
1224288,
1224290,
1225034,
1225086,
1226393,
1228442,
1237198,
},
["[DNT] Object Interact Spell - Content 016 - Ballista"] = {
1218517,
},
["Giga Charge"] = {
1218519,
},
["[DNT] Flute!"] = {
1218520,
},
["Eligible for the Daily Bonus"] = {
1218521,
},
["[DNT] Ineligible for First Kill of the Day Bonus [Tracker]"] = {
1218523,
},
["[DNT] Black Hole Implosion"] = {
1218524,
1218690,
1219320,
},
["Weighty Variable Rod"] = {
1218526,
1218529,
1219455,
},
["Collect Gunk"] = {
1218530,
},
["Essence Feast"] = {
1218534,
1218538,
1221013,
},
["[DNT] Ballista Fire"] = {
1218535,
},
["Score Stats, Bonus"] = {
1218536,
},
["Stacked Deck"] = {
1218537,
1219158,
},
["Guard Wall"] = {
1218539,
},
["Bowl"] = {
1218540,
},
["Zone Summon"] = {
1218541,
},
["Ineligible for Daily Mysterious Bonus"] = {
1218542,
},
["Channel: Shadow Void Hands while Kneeling [DNT]"] = {
1218549,
},
["Expulsion Zone"] = {
1218552,
1218557,
1219466,
1219471,
1246113,
},
["Food Bowl"] = {
1218559,
1218571,
1218572,
1218580,
1218611,
1218628,
1218629,
1218630,
1218634,
1218637,
},
["[DNT] Object Interact Spell - Content 016 - Ballista - Load"] = {
1218560,
},
["Sureki Ballista Impact"] = {
1218561,
},
["Lassoed Necroray"] = {
1218562,
1218578,
},
["Conversation Aura: Talk/Point/Roar [DNT]"] = {
1218564,
},
["Drop Weighty Variable Rod"] = {
1218565,
1218570,
1218573,
1218608,
1218615,
1219344,
1219345,
},
["Undermine Clam"] = {
1218567,
},
["[DNT] Skitterling Aura - Has Missile"] = {
1218579,
},
["Lasso: Area Trigger Dummy"] = {
1218581,
},
["[Do not use]Shadow Corruption"] = {
1218584,
1227278,
1238444,
},
["Energy Cutter"] = {
1218586,
1218593,
1218668,
1218669,
1237084,
1246104,
1247381,
},
["Kareshi Kutter Cosmetic Spell"] = {
1218591,
},
["[DNT] Charge to Ballista"] = {
1218594,
},
["[DNT] Load Ballista"] = {
1218597,
},
["Prototype Powercoil"] = {
1218600,
1218704,
1218706,
1219081,
1221324,
},
["[DNT] Ballista Missiles"] = {
1218602,
},
["Death's Cold Embrace"] = {
1218603,
},
["Twilight Bombardment"] = {
1218604,
1218605,
1218609,
},
["Rod of Weighty Variables"] = {
1218607,
},
["Faltering Soul"] = {
1218614,
},
["Shadow Flak"] = {
1218621,
1218633,
1219000,
1219002,
},
["Stage"] = {
1218622,
},
["Displacement Matrix"] = {
1218625,
1218626,
1227910,
},
["Fraying Soul"] = {
1218627,
},
["Mayhem Rockets"] = {
1218631,
1218696,
},
["Remove the Barrier"] = {
1218640,
},
["[DNT] Xal'atath - Barrier"] = {
1218641,
},
["Chest Picker [DNT]"] = {
1218642,
1218670,
1218671,
1218672,
1218673,
1218674,
1218675,
},
["Bloodstones"] = {
1218692,
1218698,
},
["Create Bloodstone"] = {
1218702,
},
["Hypercharged"] = {
1218708,
},
["Never Stop Blowing Up"] = {
1218712,
},
["Explosive Adrenaline"] = {
1218713,
},
["Improvised Seaforium Pacemaker"] = {
1218714,
},
["Maybe Stop Blowing Up"] = {
1218715,
},
["K.U.-J.O.'s Flame Vents"] = {
1218716,
1219410,
},
["Ventilating"] = {
1218717,
},
["Ensemble: Regalia of the Chosen Dead"] = {
1218718,
1218719,
1218720,
1218721,
},
["Ensemble: Scavenged Chains of Karazhan"] = {
1218734,
},
["Ensemble: Regalia of Everburning Knowledge"] = {
1218739,
1218740,
1218741,
1218742,
},
["Ensemble: Vestments of the Purifier"] = {
1218743,
1218744,
1218745,
1218746,
},
["Ensemble: Legacy of Azj'aqir"] = {
1218747,
1218748,
1218749,
1218750,
},
["Ensemble: Vestment of Second Sight"] = {
1218751,
1218752,
1218753,
1218754,
},
["Ensemble: Garb of the Astral Warden"] = {
1218755,
1218756,
1218757,
1218758,
},
["Ensemble: Vestments of Enveloped Dissonance"] = {
1218759,
1218760,
1218761,
1218762,
},
["Ensemble: Doomblade Battlegear"] = {
1218763,
1218764,
1218765,
1218766,
},
["Ensemble: Eagletalon Battlegear"] = {
1218767,
1218768,
1218769,
1218770,
},
["Ensemble: Regalia of Shackled Elements"] = {
1218771,
1218772,
1218773,
1218774,
1218775,
},
["Ensemble: Dreadwyrm Battleplate"] = {
1218776,
1218777,
1218778,
1218779,
},
["Ensemble: Battleplate of the Highlord"] = {
1218780,
1218781,
1218782,
1218783,
},
["Ensemble: Warplate of the Obsidian Aspect"] = {
1218784,
1218785,
1218786,
1218787,
},
["Ensemble: Regalia of the Arcane Tempest"] = {
1218788,
1218789,
1218790,
1218791,
},
["Ensemble: Vestments of Blind Absolution"] = {
1218792,
1218793,
1218794,
1218795,
},
["Ensemble: Diabolic Raiment"] = {
1218796,
1218797,
1218798,
1218799,
},
["Ensemble: Demonbane Armor"] = {
1218800,
1218801,
1218802,
1218803,
},
["Ensemble: Stormheart Raiment"] = {
1218804,
1218805,
1218806,
1218807,
},
["Ensemble: Xuen's Battlegear"] = {
1218808,
1218809,
1218810,
1218811,
},
["Ensemble: Fanged Slayer's Armor"] = {
1218812,
1218813,
1218814,
1218815,
},
["Ensemble: Wildstalker Armor"] = {
1218816,
1218817,
1218818,
1218819,
},
["Ensemble: Regalia of the Skybreaker"] = {
1218820,
1218821,
1218822,
1218823,
},
["Ensemble: Gravewarden Armaments"] = {
1218824,
1218825,
1218826,
1218827,
},
["Ensemble: Radiant Lightbringer Armor"] = {
1218828,
1218829,
1218830,
1218831,
},
["Ensemble: Titanic Onslaught Armor"] = {
1218832,
1218833,
1218834,
1218835,
},
["Ensemble: Runebound Regalia"] = {
1218836,
1218837,
1218838,
1218839,
},
["Ensemble: Gilded Seraph's Raiment"] = {
1218840,
1218841,
1218842,
1218843,
},
["Ensemble: Grim Inquisitor's Regalia"] = {
1218844,
1218845,
1218846,
1218847,
},
["Ensemble: Felreaper Vestments"] = {
1218848,
1218849,
1218850,
1218851,
},
["Ensemble: Bearmantle Battlegear"] = {
1218852,
1218853,
1218854,
1218855,
},
["Ensemble: Chi-Ji's Battlegear"] = {
1218856,
1218857,
1218858,
1218859,
},
["Ensemble: Regalia of the Dashing Scoundrel"] = {
1218860,
1218861,
1218862,
1218863,
},
["Ensemble: Serpentstalker Guise"] = {
1218864,
1218865,
1218866,
1218867,
},
["Ensemble: Garb of Venerated Spirits"] = {
1218868,
1218869,
1218870,
1218871,
},
["Ensemble: Dreadwake Armor"] = {
1218872,
1218873,
1218874,
1218875,
},
["Ensemble: Light's Vanguard Battleplate"] = {
1218876,
1218877,
1218878,
1218879,
},
["Ensemble: Juggernaut Battlegear"] = {
1218880,
1218881,
1218882,
1218883,
},
["Ensemble: Vileweave Vestments"] = {
1218884,
},
["Ensemble: Netherfiend Battlegear"] = {
1218885,
},
["Ensemble: Ered'ruin Scalemail"] = {
1218886,
},
["Ensemble: Xorothian Plate Armor"] = {
1218887,
},
["Ensemble: Vestments of the Manasinged"] = {
1218888,
},
["Ensemble: Seawitch's Terrorcloth"] = {
1218889,
},
["Ensemble: Moonfall Robes"] = {
1218890,
},
["Ensemble: Battlegear of the Dreadhide Stalker"] = {
1218891,
},
["Ensemble: Nighthide Coat"] = {
1218892,
},
["Ensemble: Ambervale Bonehide"] = {
1218893,
},
["Ensemble: Chains of Nightmare's Embrace"] = {
1218894,
},
["Ensemble: Chains of Helheim"] = {
1218895,
},
["Ensemble: Darkwatcher Bindings"] = {
1218896,
},
["Ensemble: Suramar Silver Plating"] = {
1218897,
},
["Ensemble: Jandvik Diver's Metal"] = {
1218898,
},
["Ensemble: Leyline Defender's Sunplate Armor"] = {
1218899,
},
["Ensemble: Vesture of Borrowed Souls"] = {
1218900,
},
["Ensemble: Sanguine Oath Vestments"] = {
1218901,
},
["Ensemble: Raiment of Night Eternal"] = {
1218902,
},
["Ensemble: Bindings of Hungering Flesh"] = {
1218903,
},
["Ensemble: Thirsting Hides"] = {
1218904,
},
["Ensemble: Guise of the Nightstalker"] = {
1218905,
},
["Ensemble: Armor of the Skyfather's Chosen"] = {
1218906,
},
["Ensemble: Ravensteel Mail"] = {
1218907,
},
["Ensemble: Scalemail of Devouring Night"] = {
1218908,
},
["Ensemble: Honorforged Valorplate"] = {
1218909,
},
["Ensemble: Bloodforged Battleplate"] = {
1218910,
},
["Ensemble: Nightforged Felplate"] = {
1218911,
},
["Ensemble: Verdant Dreamscribed Robes"] = {
1218912,
},
["Ensemble: Blazing Dreamscribed Robes"] = {
1218913,
},
["Ensemble: Dreamwatcher Vestments"] = {
1218914,
},
["Ensemble: Dreamseeker Vestments"] = {
1218915,
},
["Ensemble: Nightrune Robes"] = {
1218916,
},
["Ensemble: Earthrune Robes"] = {
1218917,
},
["Ensemble: Skyrune Robes"] = {
1218918,
},
["Ensemble: Slayer's Golden Scarguards"] = {
1218919,
},
["Ensemble: Slayer's Silver Scarguards"] = {
1218920,
},
["Ensemble: Fel-Bloodied Battlegear"] = {
1218921,
},
["Ensemble: Searaider's Battlegarb"] = {
1218922,
},
["Ensemble: Gladeraider's Battlegarb"] = {
1218923,
},
["Ensemble: Skyborne Brigandine"] = {
1218926,
},
["Ensemble: Seaborne Brigandine"] = {
1218928,
},
["Ensemble: Jarl's Battlescales"] = {
1218929,
},
["Ensemble: Emerald Drake Hunter's Kit"] = {
1218930,
},
["Ensemble: Ruby Drake Hunter's Kit"] = {
1218931,
},
["Ensemble: Fel-Marked Scales"] = {
1218932,
},
["Ensemble: Sunborne Runemail"] = {
1218933,
},
["Ensemble: Highpeak Dragonscale"] = {
1218934,
},
["Ensemble: Dreamweald Dragonscale"] = {
1218935,
},
["Ensemble: Earthbreaker Dragonscale"] = {
1218936,
},
["Ensemble: Firewurm Dragonscale"] = {
1218937,
},
["Ensemble: Jarl's Battlehorns"] = {
1218939,
},
["Ensemble: Storm Champion's Warharness"] = {
1218940,
},
["Ensemble: Val'kyr's Warharness"] = {
1218941,
},
["Ensemble: Dream Defender's Emerald Guardplate"] = {
1218942,
},
["Ensemble: Winged Plate of the Valhalas Champion"] = {
1218943,
},
["Ensemble: Argussian Demonsbane Armor"] = {
1218944,
},
["Ensemble: Stygian Hides"] = {
1218945,
},
["Ensemble: Vestments of Eredathian Sacrifice"] = {
1218946,
},
["Ensemble: Antoran Guard's Golden Battleplate"] = {
1218947,
},
["Ensemble: Heritage of the Lightforged - Holy Gold"] = {
1218949,
},
["Ensemble: Heritage of the Lightforged - Hologemmed"] = {
1218950,
},
["Ensemble: Heritage of the Lightforged - Crimson Vengeance"] = {
1218951,
},
["Ensemble: Heritage of the Shal'dorei - Vineyard Red"] = {
1218952,
},
["Ensemble: Regalia of the Hrydshal Runespeaker"] = {
1218953,
},
["Ensemble: Crescent Vale Raiment"] = {
1218954,
},
["Ensemble: Wine-dark Royal Robes"] = {
1218955,
},
["Ensemble: Leyline Scholar's Regalia"] = {
1218956,
},
["Ensemble: Highmountain Hides"] = {
1218957,
},
["Ensemble: Haustvelt Leathers"] = {
1218958,
},
["Ensemble: Sablehide Vestments"] = {
1218959,
},
["Ensemble: Llothien Prowler's Kit"] = {
1218960,
},
["Ensemble: Dreadthorn Battlegear"] = {
1218961,
},
["Ensemble: Scales of Remembered Eternity"] = {
1218962,
},
["Ensemble: Stormborn Laminar Armor"] = {
1218963,
},
["Ensemble: Highmountain Riverscales"] = {
1218964,
},
["Ensemble: Thunderpeak Boneguards"] = {
1218965,
},
["Ensemble: Nar'thalas Graduate's Trim"] = {
1218966,
},
["Ensemble: Kal'delar Battleplate"] = {
1218967,
},
["Ensemble: Vrykul Funereal Regalia"] = {
1218968,
},
["Ensemble: Doomsinger's Cloth Armor"] = {
1218969,
},
["Ensemble: Arinor Keeper's Leather Armor"] = {
1218970,
},
["Ensemble: Oronaar Disciple's Mail Armor"] = {
1218971,
},
["Ensemble: Praetorium Guard's Plate Armor"] = {
1218972,
},
["Ensemble: Riven Priesthood Regalia"] = {
1218973,
},
["Ensemble: Lunarblight Leathers"] = {
1218974,
},
["Ensemble: Shrinebreaker's Battlegear"] = {
1218975,
},
["Ensemble: Moonshatter Warplate"] = {
1218976,
},
["Ensemble: Stygian Silks"] = {
1218977,
},
["Ensemble: Garothi Battleplate"] = {
1218978,
},
["Posi-fied"] = {
1218999,
},
["[DNT] Pick Up Missile"] = {
1219001,
},
["Traveling via an Arcane Transporter"] = {
1219009,
1219119,
1241535,
1241544,
},
["Nega-fied"] = {
1219011,
},
["Apply Displayed Aura"] = {
1219015,
},
["G-99 Breakneck Passenger"] = {
1219017,
},
["[DNT]Boss check stack of aura"] = {
1219023,
},
["[Do not use][DNT]Summon"] = {
1219025,
1219027,
1219028,
1219048,
1219051,
},
["Arcane Sieve Movement Controller"] = {
1219032,
1219033,
},
["Rollin' Hot"] = {
1219035,
},
["Soulweave"] = {
1219037,
1219040,
1219052,
1219053,
1239988,
},
["Static Zap"] = {
1219041,
},
["Polarized Catastro-Blast"] = {
1219047,
},
["[Do not use]Soul Energy"] = {
1219049,
},
["Extraction Collected"] = {
1219050,
},
["Circuit Reboot"] = {
1219062,
1226890,
1226891,
},
["[DNT] Prelaunch 02 Rift Event"] = {
1219064,
},
["[DNT] Prelaunch Skybox Changer"] = {
1219065,
},
["[DNT] Mouthpiece Visual State"] = {
1219067,
},
["Summon Myi Koo"] = {
1219070,
1228043,
},
["Abyssal Breach"] = {
1219074,
1219075,
1219078,
1219210,
1234562,
1234563,
1234811,
1234845,
},
["Cutter Summon"] = {
1219084,
},
["Searing Bite"] = {
1219088,
1219089,
},
["[Do not use]Follow my command"] = {
1219091,
},
["Plant Explosion"] = {
1219092,
},
["Throw Dumpster"] = {
1219094,
1219096,
1219097,
1219116,
1219117,
},
["Mudborne"] = {
1219102,
},
["Gigazap's Zap-Cap"] = {
1219103,
},
["Darkfuse Medichopper"] = {
1219104,
1220488,
1220539,
1220592,
1220605,
1220641,
},
["Preemptive Maneuver"] = {
1219122,
},
["Lapbug"] = {
1219126,
},
["Ping Striders (DNT)"] = {
1219154,
},
["Bug"] = {
1219157,
},
["Eviscerating Slice"] = {
1219163,
},
["Summon Void Residue"] = {
1219167,
},
["Ceaseless Abyss"] = {
1219171,
},
["<DNT> area trigger summon maintain"] = {
1219177,
},
["Gather 'Round"] = {
1219180,
1219181,
},
["[DNT] Ping Unit"] = {
1219186,
},
["The Oasis Advertiser"] = {
1219196,
},
["Mi Koo Bash"] = {
1219197,
},
["Look How Cute it Is!"] = {
1219202,
1219203,
},
["Berserker Roar"] = {
1219209,
1227751,
},
["Soul Breach"] = {
1219212,
},
["Adopt a Lapbug!"] = {
1219213,
1219214,
},
["Donate!"] = {
1219215,
},
["Donate to the Oasis!"] = {
1219216,
},
["Come to the Oasis"] = {
1219218,
},
["Come to the Oasis!"] = {
1219219,
},
["Venture Acts Up Timeline Scene"] = {
1219220,
},
["Atomize"] = {
1219223,
1221110,
1226334,
1246120,
1260890,
},
["Carrying Sign"] = {
1219240,
},
["Mi Koo Blocker"] = {
1219251,
},
["Q4 Complete [DNT]"] = {
1219259,
},
["Obliteration Arcanocannon"] = {
1219263,
1219346,
1219347,
1219439,
1233999,
1252407,
},
["Scourge of the Aspects"] = {
1219265,
},
["Soundwave Cosmetic"] = {
1219268,
},
["Destroy Amp"] = {
1219271,
},
["Amp Destroyed"] = {
1219272,
},
["[DNT] Vehicle Explodes"] = {
1219276,
1219277,
},
["Gallybux Pest Eliminator"] = {
1219278,
1219279,
1219280,
1219281,
1229331,
},
["Experimental Plating"] = {
1219283,
1225927,
1225928,
},
["Call Cronies"] = {
1219284,
},
["DEBUG Attack Speed"] = {
1219285,
},
["Giga Charge Controls"] = {
1219287,
},
["CoT Stratholme Skip [DNT]"] = {
1219292,
},
["Garbagemancer's Last Resort"] = {
1219294,
1219296,
1219301,
1219314,
},
["Carrying Fuel Barrel"] = {
1219297,
},
["Double Pay Contract"] = {
1219298,
},
["Garbocalypse"] = {
1219299,
},
["Born of Flame"] = {
1219307,
},
["Overloaded Bolts"] = {
1219309,
1219311,
1219313,
1230167,
},
["Summon Shadowguard Assassin"] = {
1219310,
1219371,
1219372,
},
["Mmm, Tacos..."] = {
1219312,
},
["[DNT] Swarm Summon"] = {
1219315,
},
["Event: Spawn Arthas"] = {
1219316,
},
["[DNT] Swarm Summon - Periodic Aura"] = {
1219317,
},
["Radiant Electricity"] = {
1219318,
1219319,
1219322,
1227443,
},
["Fate Reversal"] = {
1219323,
},
["Quest Push: Ascent of the Lich King [DNT]"] = {
1219324,
},
["Pompous Mage Add Name Override [DNT]"] = {
1219327,
},
["Summon Void Mass"] = {
1219328,
},
["Gallybux Finale Blast"] = {
1219331,
1219333,
},
["Swimming [DNT]"] = {
1219332,
},
["Pompous Mage Add Name Override Refresh [DNT]"] = {
1219335,
},
["Nullbomb - Reverse"] = {
1219336,
},
["Commercialist Disguise"] = {
1219339,
},
["[DNT] Sylvanas Shoots Bow - Missile"] = {
1219341,
},
["Ping for Assassin"] = {
1219349,
},
["Junkbolt"] = {
1219350,
},
["Potent Mana Residue"] = {
1219354,
1223313,
},
["Fiery Landing"] = {
1219366,
1252548,
},
["Collect Ornate Stonework Fireplace"] = {
1219380,
},
["Add Decor 81 To Storage"] = {
1219381,
},
["Scrap Rockets"] = {
1219384,
1219385,
1219386,
},
["Revenge of the Fish"] = {
1219391,
1219398,
},
["Fish Flop"] = {
1219393,
1219395,
},
["Throw Up"] = {
1219404,
},
["Drooling Slime"] = {
1219405,
},
["Beastmaster's Bond"] = {
1219416,
1219417,
},
["Low-Entropy Alloys"] = {
1219430,
},
["Holding Kaja Pack [DNT]"] = {
1219431,
},
["Translocating"] = {
1219433,
1295815,
1296557,
1296559,
1296560,
1300515,
1300523,
},
["Highlight Evidence"] = {
1219435,
},
["Add Decor 386 To Storage"] = {
1219437,
},
["Fire Starters"] = {
1219438,
1219442,
1219445,
1219446,
1219447,
1219448,
},
["Manifest Matrices"] = {
1219449,
1219450,
1219459,
1226752,
},
["[DNT] Diruj Void Glass Explode"] = {
1219451,
},
["Get Outta Here!"] = {
1219452,
1220604,
},
["Holding Potion [DNT]"] = {
1219453,
},
["[DNT] Dismount Jump Charge"] = {
1219456,
},
["Chef's Special"] = {
1219458,
},
["KCtP: Arrive at Arathi [DNT]"] = {
1219460,
},
["Cosmetic - Sleep Zzz (Breath)"] = {
1219463,
},
["Repeatable Event - Dastardly Duos - Zeppelin Sign"] = {
1219464,
},
["Holding Bomb Up [DNT]"] = {
1219469,
},
["Goblin Hold KajaCola [DNT]"] = {
1219473,
1224479,
1224542,
},
["\"Knowledge\" Bomb"] = {
1219477,
},
["Rift Claws"] = {
1219482,
1219535,
},
["[DNT]Disapproval of the Crowd"] = {
1219489,
1219490,
},
["Drink Ooze"] = {
1219492,
1219497,
},
["VFX"] = {
1219495,
1259912,
1264103,
},
["Weapons Visual [DNT]"] = {
1219498,
},
["Cancel Tour Conversation"] = {
1219502,
},
["Shadow Shape"] = {
1219514,
},
["Revolution Waiver [DNT]"] = {
1219525,
},
["Impressed"] = {
1219527,
},
["[DNT]Chromatic Dragon Sleep Aura"] = {
1219530,
},
["Eradicating Salvo"] = {
1219531,
1219532,
1219605,
1219607,
1219611,
1229387,
1229761,
1229762,
1241142,
1249211,
},
["Binding Javelin"] = {
1219536,
1219537,
1219704,
1220671,
1220691,
1221542,
1221544,
1221561,
1221562,
1231852,
1234857,
1234860,
1236126,
1236130,
1239487,
1244459,
},
["Warp Strike"] = {
1219542,
1220384,
1220386,
1220390,
1220427,
1220468,
1227137,
1227142,
1227144,
1227148,
1227152,
1227900,
1227918,
1228501,
1239281,
1240810,
1242061,
1242085,
},
["ReverseCast: Challenge"] = {
1219546,
},
["[DNT] Challenge"] = {
1219547,
},
["Repeatable Event - Dastardly Duos - Spotlight - Bunny"] = {
1219556,
},
["[DNT] Achievement Disqualified"] = {
1219559,
},
["Act 1 - Q05 - Stay Awhile RP Chat Bubble [DNT]"] = {
1219560,
},
["Corporealize"] = {
1219561,
},
["[DNT] Void Dissolve Out 3 sec"] = {
1219562,
},
["[DNT] Void Power Tracker"] = {
1219564,
},
["[DNT] Void Power - Summon Missile"] = {
1219565,
},
["[DNT] Void Power - On Death, Cast Summon X(Points) Times"] = {
1219582,
},
["[DNT] Void Power - Target Creature Dest"] = {
1219583,
},
["<DNT> Package"] = {
1219589,
},
["Inkbound Codex Trail"] = {
1219592,
},
["[DNT] Void Power Credit"] = {
1219593,
},
["[DNT] Void Power Visual"] = {
1219594,
},
["<DNT> Delay"] = {
1219595,
1219621,
1219622,
1219624,
1219695,
1220726,
1226751,
},
["[DNT] Void Power - Summon Void Orb"] = {
1219596,
},
["Abyssal Backhand"] = {
1219598,
1219599,
},
["Honk"] = {
1219600,
1219601,
1219602,
1219603,
1219604,
},
["Enlarged by Ve'nari"] = {
1219606,
1219610,
1219615,
1219625,
},
["Emergency Exit Button"] = {
1219608,
},
["Hook Yank"] = {
1219612,
1251320,
},
["11.2.9 - Housing Endeavors - Gather Dragon Isles - (JKM)"] = {
1219619,
},
["Frumpy Softpaw"] = {
1219626,
},
["Spellbook Companion"] = {
1219629,
1303857,
},
["[DNT] Summon Broodlings"] = {
1219635,
},
["[DNT] Send Event: Q04a+b Accepted"] = {
1219644,
},
["Backhand Target"] = {
1219645,
1219649,
},
["[DNT] Cosmetic - Chair Missile"] = {
1219651,
},
["[DNT] Cosmetic - Lightning Strike"] = {
1219654,
},
["\"Fireproof\" Punch"] = {
1219656,
},
["Abandon Accept - Flying Segment"] = {
1219659,
},
["[DNT] NI Underway"] = {
1219660,
},
["\"Shockproof\" Soda"] = {
1219665,
},
["Port to Camp"] = {
1219666,
},
["[DNT] AICast - Stabilizing"] = {
1219668,
},
["Off Course"] = {
1219672,
},
["Summon Lash'ir [DNT]"] = {
1219677,
},
["Kaja'might"] = {
1219679,
},
["Maintain Summon: Lash'ir [DNT]"] = {
1219681,
},
["[DNT] Delayed Zone Aura Updater"] = {
1219683,
},
["Hubris"] = {
1219684,
1219685,
1219690,
},
["Powered Automaton"] = {
1219687,
1223364,
},
["Keystone Legend Attained"] = {
1219688,
},
["Fail - Visual [DNT]"] = {
1219689,
},
["Fail - Message [DNT]"] = {
1219691,
},
["Enter Phase Diving"] = {
1219692,
},
["<DNT> Start Task"] = {
1219694,
},
["[DNT] NI - Desolace"] = {
1219697,
},
["Under Her Power"] = {
1219699,
},
["Exit Phase Diving"] = {
1219701,
1233909,
1250247,
1250255,
1257664,
1257665,
},
["Port to Camp (visual on porter)"] = {
1219702,
},
["Spotted Black Riding Goat"] = {
1219705,
},
["Launch Arthas"] = {
1219709,
1285801,
},
["Charged Lightning"] = {
1219712,
},
["Repeatable Event - Dastardly Duos - Port to Camp (prompt)"] = {
1219714,
},
["Unarmed Attack"] = {
1219715,
1248474,
},
["Head-On Collision"] = {
1219717,
},
["Azure Celerity"] = {
1219723,
},
["Seeking..."] = {
1219725,
},
["Om Custodian"] = {
1219730,
1219735,
},
["Act 2 - Q03 - Devouring Seeker - Searching for Enemies 01 [DNT]"] = {
1219734,
},
["Trigger KC after delay [DNT]"] = {
1219738,
},
["[DNT] Cancel Play Scene due to mountup"] = {
1219739,
},
["Void Fall"] = {
1219746,
1258880,
1258881,
1258882,
1258883,
1266786,
1269160,
},
["[DNT] Scattered Rubbish"] = {
1219750,
1219765,
},
["Tim's Test Aoe Spell"] = {
1220373,
},
["11.2.7 - Horde Housing District - Test Endeavor - Reset Gather Quest - (JKM)"] = {
1220374,
},
["Distracting"] = {
1220376,
1220377,
},
["[DNT] Warrant Flyer"] = {
1220378,
1220383,
1220387,
1221185,
1222132,
},
["Crystaline Backhand"] = {
1220379,
1227542,
},
["Fire Bolt (DNT)"] = {
1220380,
},
["[DNT] Energy"] = {
1220385,
1228866,
1230196,
1305046,
},
["Chaotic Revelation"] = {
1220388,
1220389,
1220393,
},
["Hot Co'latea"] = {
1220391,
},
["Shattering Backhand"] = {
1220394,
1220395,
1227376,
1239848,
},
["[DNT] Piloting Scouting Creature - Maintain"] = {
1220402,
1231304,
},
["[DNT] Piloting Scouting Creature - Summon"] = {
1220403,
1231306,
},
["[DNT] Override Name: Brave Revolutionary"] = {
1220404,
},
["[DNT] Override Name: Darkfuse Riotsquasher"] = {
1220405,
},
["[DNT] Piloting Scouting Creature - Flight Aura"] = {
1220412,
},
["Turbo-Charged"] = {
1220413,
1220871,
},
["Cosmetic - Frozen Anim Book Read, top only"] = {
1220414,
},
["Turbo-Actuation"] = {
1220415,
},
["[DNT] Return to Locus Point"] = {
1220417,
},
["Ethereal Anim Replacement [DNT]"] = {
1220440,
},
["Repeatable Event - Dastardly Duos - Gravestone"] = {
1220444,
},
["[DNT] Bag Counter - Purple"] = {
1220450,
},
["[DNT] Bag Counter - Green"] = {
1220455,
},
["[DNT] Bag Counter - Blue"] = {
1220458,
},
["Void Meteor"] = {
1220469,
1220484,
},
["Junkmaestro's Putrid Garbage"] = {
1220481,
1220483,
},
["Overcharged Assault"] = {
1220482,
1220485,
},
["Protocol: Purge"] = {
1220487,
1220489,
1220512,
1220553,
1220554,
1220555,
1220589,
1220610,
1220618,
1220981,
1220982,
1224074,
1224205,
1224282,
1224296,
1224305,
1224420,
1228077,
},
["Cartel Xy Plunderer"] = {
1220493,
},
["Erupting Edifice"] = {
1220494,
1220500,
},
["Cancel Ironforge Bubbles"] = {
1220495,
},
["Cancel Orgrimmar Bubbles"] = {
1220504,
},
["Screaming Brutality"] = {
1220506,
},
["Abyssal Yeet!"] = {
1220508,
1220644,
},
["Spellbook Death Replacement (DNT)"] = {
1220509,
},
["[DNT] Quest - Delay Aura"] = {
1220522,
},
["Collect Orgrimmar Interior Narrow Wall"] = {
1220524,
},
["Collect Orgrimmar Interior Doorway"] = {
1220525,
},
["Collect Orgrimmar Interior Wall"] = {
1220526,
},
["More Black Blood Timeline Scene"] = {
1220527,
},
["[DNT] Z2 Quest Accept"] = {
1220528,
},
["[DNT] Timer - Pause Aura"] = {
1220530,
},
["One Too Many"] = {
1220531,
1220590,
},
["Unstable Cluster Bomb"] = {
1220541,
1220544,
1220549,
1220551,
1221224,
1228266,
},
["[DNT] RDDelve: Teleport"] = {
1220547,
},
["[DNT] RDDelve: Fade to Black"] = {
1220548,
},
["[DNT] Apply Stacking Buff - Monsters Only"] = {
1220569,
},
["Gorged with Strife"] = {
1220570,
1220572,
},
["[DNT] Apply Void Power Tracking Buff - Players Only"] = {
1220571,
},
["[DNT] Void Power Applicator"] = {
1220573,
1266007,
},
["Collect Orgrimmar Round Interior Pillar"] = {
1220575,
},
["Collect Orgrimmar Square Interior Pillar"] = {
1220576,
},
["Challenge Torentia"] = {
1220583,
},
["To Burning Steppes"] = {
1220587,
},
["[DNT] Debug - Empty Amp Power"] = {
1220593,
},
["Cancel Activation Auras [DNT]"] = {
1220597,
},
["Collect Stormwind Interior Pillar"] = {
1220599,
},
["Collect Stormwind Interior Narrow Wall"] = {
1220600,
},
["Collect Stormwind Interior Wall"] = {
1220601,
},
["Collect Stormwind Interior Doorway"] = {
1220603,
},
["Act 2 - Q07 - Portation Tag Area Trigger [DNT]"] = {
1220607,
},
["Consume Sigil"] = {
1220609,
1220766,
},
["Bronze Power"] = {
1220615,
},
["Took Potion"] = {
1220616,
},
["[DNT] Torentia Key Cosmetic"] = {
1220619,
},
["Can of Amps"] = {
1220620,
},
["Bottle of Invisibility"] = {
1220621,
1234058,
},
["Consume Torentia's Sigil"] = {
1220622,
},
["Vial of Healing"] = {
1220625,
},
["11.1 Raid - Undermine - Boss - Arena - Mechasaur - Sound Crusher"] = {
1220628,
},
["11.1.5 Repeatable Event - Dastardly Duos - Potion - Goblet"] = {
1220629,
},
["Kill Credit Timer 03 [DNT]"] = {
1220631,
},
["M.A.G.N.O. Spawn [DNT]"] = {
1220633,
},
["Channel: Cosmic Void Beam to Target Control Metal [DNT]"] = {
1220634,
},
["Identity Scan"] = {
1220636,
1220638,
1220709,
1223908,
},
["Identity Clone"] = {
1220639,
},
["Void Frayed"] = {
1220640,
},
["Resilient Keystones"] = {
1220643,
},
["Marked For \"Recycling\""] = {
1220648,
},
["Horrific Sand of Time"] = {
1220660,
},
["Horrific Sands of Time"] = {
1220661,
1220690,
1232931,
},
["Corrupt Allegiance"] = {
1220663,
},
["Overcharged Slam"] = {
1220664,
1220665,
},
["Flamestrike [DNT]"] = {
1220667,
1220673,
},
["[DNT] Cosmetic Weapon Enchant"] = {
1220676,
},
["Took Ordered Food"] = {
1220681,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 01"] = {
1220682,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 02"] = {
1220688,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food - 03"] = {
1220689,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 01"] = {
1220692,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 02"] = {
1220695,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 03"] = {
1220696,
},
["[DNT] Eject Tarbonara"] = {
1220698,
},
["[DNT] Eject Landro"] = {
1220699,
1221737,
},
["[DNT] Eject End Ping"] = {
1220705,
},
["[DNT] Cosmetic Broker Nervous"] = {
1220710,
},
["[DNT] Undermine: Play IGC"] = {
1220713,
},
["[DNT] Teleport High Roller Suite"] = {
1220718,
},
["Add Decor 533 To Storage"] = {
1220719,
},
["Add Decor 534 To Storage"] = {
1220721,
},
["Add Decor 535 To Storage"] = {
1220724,
},
["Add Decor 536 To Storage"] = {
1220725,
},
["Volatile Arcane Glyph"] = {
1220727,
},
["Act 2 - Q08 - Cancel Quest Auras by Label [DNT]"] = {
1220728,
},
["Explosive Hearthstone"] = {
1220729,
},
["Scene Delay [DNT]"] = {
1220730,
1229054,
},
["[DNT] Devouring Host - Control Metalled"] = {
1220734,
1233171,
1233202,
1252514,
1278076,
1279587,
},
["Mysterious Revivification"] = {
1220736,
},
["[DNT] Singed"] = {
1220737,
},
["Overpowered Barrier"] = {
1220739,
1220755,
1220758,
1221107,
},
["The Recycler"] = {
1220752,
1220757,
1221313,
},
["Bear Equipped"] = {
1220753,
},
["Take-Home Torq"] = {
1220759,
1220760,
},
["Mechengineer's Canisters"] = {
1220761,
},
["[DNT] Cool Move"] = {
1220762,
1232022,
},
["Mastermind's Detonation"] = {
1220763,
},
["Take-Home Flarendo"] = {
1220767,
1220768,
},
["RP Chat Bubble on Gazlowe MBB"] = {
1220771,
},
["Summon Fel Lord"] = {
1220773,
},
["[DNT] Terminas Scry"] = {
1220774,
},
["Resisting Vesheen's Power - Send Event for Assist Arator Boss Whisper [DNT]"] = {
1220775,
},
["[DNT] Terminas Trap - Jump"] = {
1220778,
},
["Auto-Locking Cuff Bomb"] = {
1220781,
1220784,
1220791,
},
["[DNT] Woozy"] = {
1220782,
},
["[DNT] Terminas Trap - Teleport + Credit"] = {
1220783,
},
["<DNT> Valid for Rewards"] = {
1220785,
},
["Socially Expected Tip Chest"] = {
1220786,
},
["Generous Tip Chest"] = {
1220787,
},
["Extravagant Tip Chest"] = {
1220789,
},
["Act 2 - Q08 - Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220793,
},
["<DNT> Delay Procedural"] = {
1220794,
},
["<DNT> Delay T3"] = {
1220795,
},
["<DNT> Delay T4"] = {
1220796,
},
["<DNT> Delay T5"] = {
1220797,
},
["<DNT> Delay T6"] = {
1220798,
},
["<DNT> Delay T7"] = {
1220799,
},
["<DNT> Delay T8"] = {
1220800,
},
["<DNT> Delay T9/16"] = {
1220801,
},
["<DNT> Delay T10"] = {
1220802,
},
["<DNT> Delay T11"] = {
1220803,
},
["<DNT> Delay T12"] = {
1220804,
},
["<DNT> Delay T13"] = {
1220805,
},
["<DNT> Delay T14"] = {
1220806,
},
["[DNT] Toolbox Thrown"] = {
1220807,
1220831,
},
["<DNT> Delay T17"] = {
1220808,
},
["<DNT> Delay T18"] = {
1220809,
},
["<DNT> Delay T19"] = {
1220810,
},
["<DNT> Delay T20"] = {
1220811,
},
["<DNT> Delay T22"] = {
1220812,
},
["<DNT> Delay T23"] = {
1220813,
},
["<DNT> Delay T24"] = {
1220814,
},
["<DNT> Delay T25"] = {
1220816,
},
["<DNT> Delay T26"] = {
1220817,
},
["<DNT> Delay T27"] = {
1220818,
},
["<DNT> Delay T28"] = {
1220819,
},
["<DNT> Delay T30"] = {
1220820,
},
["<DNT> Delay T32"] = {
1220821,
},
["<DNT> Delay T33"] = {
1220822,
},
["<DNT> Delay T34"] = {
1220823,
},
["<DNT> Delay T36"] = {
1220824,
},
["<DNT> Delay T37"] = {
1220825,
},
["<DNT> Delay T38"] = {
1220826,
},
["<DNT> Delay T39"] = {
1220827,
},
["<DNT> Delay T40"] = {
1220828,
},
["Finder's Fee"] = {
1220833,
1220837,
1220838,
1220839,
},
["Craboom"] = {
1220834,
},
["Gallagio Pipeline Rerouter"] = {
1220840,
},
["Control Meltdown"] = {
1220846,
},
["Awaiting"] = {
1220847,
},
["Purpled"] = {
1220849,
},
["Greened"] = {
1220851,
},
["Act 2 - Q08 - Cancel Resisting Vesheen's Power - Player Version 02 - Apply to Arator [DNT]"] = {
1220852,
},
["Hungry Trashmite"] = {
1220857,
},
["Clear Player Appearance"] = {
1220860,
},
["[DNT] Teleport Aquarium"] = {
1220861,
},
["RP Chat Bubble on Grimla VAU"] = {
1220863,
},
["[DNT] Arena Force Reaction - Unfriendly"] = {
1220865,
},
["C.H.E.T.T."] = {
1220870,
1221183,
},
["Mysterious Conflagration"] = {
1220872,
},
["[DNT] Player in Arena"] = {
1220875,
},
["[DNT] High Stacks"] = {
1220878,
},
["[DNT] Med Stacks"] = {
1220879,
},
["[DNT] Low Stacks"] = {
1220880,
},
["[DNT] Incorporeal"] = {
1220887,
1299285,
},
["Leaping Slash"] = {
1220889,
},
["Mysterious Systemshock"] = {
1220895,
},
["Systemshock"] = {
1220896,
},
["Act 2 - Q09 - Stay Awhile RP Chat Bubble [DNT]"] = {
1220898,
},
["[DNT] Ready Spellcast"] = {
1220964,
1252369,
1252370,
1252371,
},
["[DNT] Void Craft"] = {
1220974,
1251803,
},
["[DNT] Attack Barge"] = {
1220975,
},
["Add Decor 562 To Storage"] = {
1220986,
},
["Gallagio Highroller's Boomstone"] = {
1220989,
},
["Mysterious Frostbound"] = {
1220992,
},
["Frostbound"] = {
1220993,
},
["[DNT] Attack Barge - Periodic"] = {
1220995,
},
["[DNT] Holiday Hat"] = {
1221003,
1221004,
1221009,
},
["RP Chat Bubble on Soul-Scribe [DNT]"] = {
1221005,
},
["Mysterious Tremorshards"] = {
1221007,
},
["Tremorshards"] = {
1221008,
},
["Soul-Scribe Stay Awhile Heard [DNT]"] = {
1221011,
},
["Tremorshard"] = {
1221014,
},
["Channel: Arcane Beam to Target"] = {
1221015,
1252706,
1270441,
},
["Channel: Capture Shadow with Arcane"] = {
1221018,
1239085,
},
["Add Decor 64 To Storage"] = {
1221019,
},
["Add Decor 61 To Storage"] = {
1221020,
},
["Add Decor 63 To Storage"] = {
1221021,
},
["Add Decor 65 To Storage"] = {
1221022,
},
["Channel: Infuse Area With Arcane"] = {
1221023,
},
["Captured Ethereal Prison"] = {
1221024,
},
["Act 2 - Q10 - Maw Gateway used 04 - Clone Arator in the Maw [DNT]"] = {
1221025,
},
["Firestorm Brand"] = {
1221028,
},
["Don't Follow Me (DNT)"] = {
1221038,
},
["Despawn Self [DNT]"] = {
1221043,
},
["Clear Quest [DNT]"] = {
1221045,
1221046,
1221047,
1221048,
1221406,
1244513,
},
["Act 2 - Q10 - Maw Gateway used 03 - Detect PC Movement Aura [DNT]"] = {
1221049,
},
["[DNT] Legion Remix Off"] = {
1221053,
},
["[DNT] Rest - Boar"] = {
1221054,
},
["[DNT] Attack Barge - Impact"] = {
1221055,
},
["Kaja'6 Pack Outage"] = {
1221059,
},
["Act 2 - Q08 - Arator - Spawn E - Ready2H State w/Observer Condition [DNT]"] = {
1221062,
},
["11.2 K'aresh - Campaign - Ch3 - Q6b - Wastelander Camp - Energy Pylon - VFX (MDE)"] = {
1221064,
},
["11.1.5 Repeatable Events - Dastardly Duos - Send Mailer"] = {
1221066,
},
["Zap Visual"] = {
1221067,
},
["Act 2 - Q10 - Maw Gateway 01 - AICast [DNT]"] = {
1221068,
},
["Act 2 - Q10 - Maw Gateway 03 - Dummy After Teleport Visual [DNT]"] = {
1221070,
},
["<DNT> Cancel Crate Carrying"] = {
1221072,
},
["Gossip Confirm Conversation"] = {
1221077,
},
["X-TREME Transit System"] = {
1221078,
1221102,
1221138,
},
["Conqueror's Prized Varnish"] = {
1221088,
},
["Conqueror's Prized Lacquer"] = {
1221091,
},
["Seduce"] = {
1221101,
},
["Lintel Sprocket Cosmetic"] = {
1221108,
},
["[DNT] Rolling Rubbish"] = {
1221109,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 99 (spell)"] = {
1221111,
},
["Lintel Sprocket Dismount"] = {
1221112,
},
["Beefy Burger"] = {
1221113,
},
["\"Challenging\" Shrimpy Fish"] = {
1221114,
},
["11.1.5 Repeatable Event - Dastardly Duos - Eat Food 3 (Hot Dog)"] = {
1221115,
},
["Hearty Haunch"] = {
1221116,
},
["Cake from a Fan"] = {
1221117,
},
["11.1.5 Repeatable Event - Dastardly Duos - Ordered Food 98 (spell)"] = {
1221125,
},
["[DNT]Machine go Melee"] = {
1221127,
},
["[DNT]time to spawn melee"] = {
1221128,
},
["[DNT]time to spawn range"] = {
1221129,
},
["Resplendent K'arroc"] = {
1221132,
},
["[DNT] Food Destroyed Credit"] = {
1221140,
},
["Ringing Ritual Mud"] = {
1221145,
},
["Mud Echo"] = {
1221146,
1221151,
},
["[DNT] Captive Freed"] = {
1221148,
},
["Take Horseshoe"] = {
1221153,
1221157,
1221158,
1221159,
},
["Prototype A.S.M.R."] = {
1221155,
},
["Whirling Sand"] = {
1221161,
1221164,
1221165,
},
["Metamorphosis Duration"] = {
1221169,
},
["Lintel Sprocket Callouts"] = {
1221175,
},
["Cursed Horseshoe"] = {
1221176,
},
["[DNT] Dummy: Ping Spell"] = {
1221177,
},
["[DNT] Sewers: Threat Drop"] = {
1221178,
},
["[DNT] Sewers: Blocker Aura"] = {
1221182,
},
["Surge of Mysterious Wisdom"] = {
1221184,
},
["Dark Spit"] = {
1221186,
},
["Seasonal Dungeon"] = {
1221188,
},
["Repeatable Event - Dastardly Duos - Score - During Fight"] = {
1221189,
},
["RP Chat Bubble on Arator [DNT]"] = {
1221193,
1261227,
},
["[DNT] Rapid Fire"] = {
1221197,
1221198,
},
["[DNT] Win"] = {
1221201,
1253290,
},
["Zo'kita Safety Gear"] = {
1221202,
1221271,
1221273,
},
["[DNT] Get Ready"] = {
1221203,
1221204,
},
["Midnight Scaling Aura"] = {
1221208,
},
["Arena Approach RP - Gorilla [DNT]"] = {
1221209,
},
["Arena Approach RP - Mecha [DNT]"] = {
1221210,
},
["Arena Approach Visual - Sky Darken [DNT]"] = {
1221211,
},
["[DNT] Show Temp Houses Housing"] = {
1221218,
},
["Activating Mr. DELVER"] = {
1221220,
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
["You Monster..."] = {
1221232,
},
["The Weaver"] = {
1221233,
1238123,
1259730,
},
["The General"] = {
1221234,
1238125,
1259734,
},
["The Vizier"] = {
1221235,
1238126,
1259735,
},
["Severed Threads Commendation"] = {
1221237,
1238127,
1259728,
},
["Undermine World Quest"] = {
1221239,
},
["[DNT] Debug - Blowout Knockback"] = {
1221240,
},
["Storm Lunge"] = {
1221241,
1221242,
1221246,
1221247,
1221258,
},
["Forging Shield"] = {
1221243,
},
["Traveling Gold 05 (DNT)"] = {
1221245,
},
["Add Phase Capacitor (DNT)"] = {
1221249,
},
["Add Arcane Filter (DNT)"] = {
1221252,
},
["Add Quad-lateral Bypss System (DNT)"] = {
1221253,
},
["Add Screws (DNT)"] = {
1221254,
},
["[DNT] Ethereal Barrel"] = {
1221257,
},
["Trigger Remove Phase (DNT)"] = {
1221263,
},
["Undermine Explorer"] = {
1221265,
},
["Stink"] = {
1221268,
},
["World Bosses"] = {
1221269,
},
["Pick Zo'Kita Fruit"] = {
1221279,
},
["Repeatable Event - Dastardly Duos - Score - After Fight, Bonus"] = {
1221280,
},
["Trigger Remove Filter  (DNT)"] = {
1221303,
},
["Trigger Remove Bypass  (DNT)"] = {
1221304,
},
["Trigger Remove Screw (DNT)"] = {
1221305,
},
["Trigger Arcane Filter Visual (DNT)"] = {
1221306,
},
["Trigger Bypass Visual (DNT)"] = {
1221307,
},
["Aloft Anklets"] = {
1221308,
},
["Flying High [DNT]"] = {
1221310,
},
["Trigger Screw Visual (DNT)"] = {
1221311,
},
["Ping Fans (DNT)"] = {
1221346,
},
["Ping Fans Start (DNT)"] = {
1221349,
},
["Bioprint I"] = {
1221350,
1221397,
1221398,
},
["Electric Missile [DNT]"] = {
1221351,
},
["Channel: Void Beam to Target"] = {
1221352,
1237344,
1245876,
1253987,
1258135,
},
["Ensemble: Smartest in Town"] = {
1221358,
},
["Recently Washed"] = {
1221374,
},
["Gallagio-licensed Token"] = {
1221381,
},
["Undermine Supply Crate"] = {
1221382,
},
["[DNT] Undermine Countdown Widget"] = {
1221387,
},
["Bioprint II"] = {
1221399,
1221400,
},
["Voidcaller's Bond"] = {
1221401,
1221411,
},
["Cosmetic Cast [DNT]"] = {
1221412,
},
["Smoking [DNT]"] = {
1221419,
},
["[DNT] Summon Warp Stalkers"] = {
1221423,
1221424,
1221425,
},
["Feeling Lucky"] = {
1221429,
1243749,
},
["[DNT] Ping Barge for Damage"] = {
1221436,
},
["[DNT] Barge Damage Self"] = {
1221438,
},
["[DNT] Spawn H 2 loop"] = {
1221442,
},
["Ensemble: Slickest in Town"] = {
1221443,
},
["Ensemble: Craftiest in Town"] = {
1221444,
},
["Ensemble: Toughest in Town"] = {
1221445,
},
["[DNT] Player is Drifting"] = {
1221447,
},
["[DNT] Spawn Unbound Soul"] = {
1221450,
},
["Guard Cleanup [DNT]"] = {
1221457,
1221461,
},
["[DNT] Spawn H loop 1"] = {
1221462,
},
["[DNT] Spawn M loop 2"] = {
1221463,
},
["Cheesed to Meet You?"] = {
1221472,
},
["[DNT] Feed Rat"] = {
1221473,
},
["Phantom Step"] = {
1221474,
1221475,
},
["K'areshi Surge"] = {
1221478,
1239229,
1242857,
},
["[DNT] Destroy Documents Visual"] = {
1221481,
1221482,
},
["[DNT] Arcing Energy"] = {
1221485,
1221615,
},
["[DNT] Bronze Orb - Loot"] = {
1221489,
},
["Fel-Singed"] = {
1221490,
},
["[DNT] Create Vigor Orb"] = {
1221505,
1221506,
},
["[DNT] Create Bronze Orb"] = {
1221508,
1221509,
1235853,
1235854,
},
["Talebound Player Aura"] = {
1221512,
},
["[DNT] Drop Loot"] = {
1221513,
1235849,
},
["Drink Up!"] = {
1221516,
},
["Gender Fluid"] = {
1221521,
},
["On Hob"] = {
1221522,
},
["[DNT] Q04a + b Accepted - Send Event"] = {
1221523,
},
["Rat Mode"] = {
1221524,
},
["Cosmetic Aura [DNT]"] = {
1221525,
},
["Smelt"] = {
1221530,
},
["Erratic Ritual"] = {
1221532,
1221533,
1221536,
1244414,
1244415,
1244468,
1291762,
1291763,
},
["[DNT] Voluntary Barge Exit"] = {
1221537,
},
["[DNT] Create Shirt"] = {
1221538,
},
["Scrubbing Floor (w/ brush + bubbles) (Elf)"] = {
1221539,
1303850,
},
["Bad Sludge"] = {
1221543,
},
["Despawn Timer [DNT]"] = {
1221545,
},
["Soul Strafe"] = {
1221556,
1221558,
1221559,
1236385,
},
["Black Blood Hold [DNT]"] = {
1221557,
},
["Soul Ravel"] = {
1221563,
1221565,
1236327,
1236376,
},
["[DNT] Ejection"] = {
1221564,
},
["Ping Grimla [DNT]"] = {
1221568,
1221570,
},
["[DNT] - Dummy"] = {
1221608,
},
["Infinite Vigor"] = {
1221613,
1250231,
},
["[DNT] Ready for Clone"] = {
1221616,
},
["Awaken Fungi"] = {
1221622,
1221756,
1221758,
1221901,
1300034,
1300035,
},
["Shroomling"] = {
1221639,
},
["Presenting Evidence"] = {
1221643,
},
["Alleria Shoot [DNT]"] = {
1221663,
},
["[DNT] Spawn FX"] = {
1221673,
},
["Hunter's Leap"] = {
1221676,
},
["Lightspire Spear"] = {
1221677,
1221678,
1221692,
1221696,
1221705,
1221706,
1221748,
},
["Farstalker's Leap"] = {
1221679,
1222183,
1229369,
},
["[DNT] Visual - Projection"] = {
1221681,
},
["Onboarding Training Spell Grants Kill Credit (DAS)"] = {
1221682,
},
["Present Evidence"] = {
1221683,
},
["Enterprising Shreddertank"] = {
1221694,
},
["Ping Ethereals [DNT]"] = {
1221711,
},
["Blightshot"] = {
1221717,
},
["[DNT] Root"] = {
1221718,
1231835,
1252880,
1256112,
},
["Repairing Transmogrifier"] = {
1221719,
},
["Onboarding Training Spell Starts Convo (DAS)"] = {
1221723,
},
["[DNT] Vehicle Ejection Visual"] = {
1221740,
1221741,
1221743,
1221744,
1221752,
},
["[DNT] Spawn Visuals - Swarmer"] = {
1221767,
1300030,
},
["Cutie Petootie"] = {
1221768,
},
["Crate Drop Down"] = {
1221775,
},
["Putrid Fist"] = {
1221781,
1222289,
},
["Bursting Pustules"] = {
1221787,
1222278,
1281443,
},
["Sun-Blessed Arbalist"] = {
1221809,
1221810,
1221811,
1221812,
1221816,
1259676,
},
["Onboarding Training Spell Applies Invisible Buff (DAS)"] = {
1221814,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - High"] = {
1221822,
1227337,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - High"] = {
1221827,
1227336,
},
["Repeatable Event - Dastardly Duos - Confirm Start Countdown"] = {
1221842,
},
["Repeatable Event - Dastardly Duos - Start Countdown"] = {
1221846,
},
["Take Saddle"] = {
1221859,
},
["[DNT] Hitstop Knockback"] = {
1221864,
},
["[DNT] Hitstop"] = {
1221865,
},
["Black Hole [DNT]"] = {
1221876,
},
["Take Bag"] = {
1221879,
},
["Tattered Wolf Rider Gear"] = {
1221899,
},
["Void Boost"] = {
1221908,
},
["Investigate Rug"] = {
1221920,
},
["Mug'Zee"] = {
1221941,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Mid"] = {
1221952,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Mid"] = {
1221953,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Traffic Flyby - Low"] = {
1221954,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Traffic Flyby - Low"] = {
1221955,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Car Alarm"] = {
1221959,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Car Alarm"] = {
1221960,
},
["Bursting Shroom"] = {
1221965,
1221974,
1286106,
},
["And Condemn"] = {
1221973,
},
["Shroomcall"] = {
1221990,
},
["Sporebounce"] = {
1222006,
1222011,
1222037,
1222124,
1222272,
},
["Self Ultra-Slow"] = {
1222022,
},
["Attire of the Woodland Raccoon"] = {
1222040,
},
["Woodland Attire of the Grey Wolf"] = {
1222041,
},
["Attire of the Swift Fox"] = {
1222043,
},
["Attire of the Gilneas Fox"] = {
1222045,
},
["Cosmic Spike"] = {
1222085,
},
["Festering Vines"] = {
1222088,
1222091,
1222122,
1222125,
},
["Nether Dash"] = {
1222098,
1222100,
1222103,
1222105,
1241224,
1241355,
1296901,
1298673,
},
["Rainbow Tornado"] = {
1222126,
1222128,
1222131,
1222133,
1222152,
},
["Writhing Vines"] = {
1222129,
},
["Horde Housing District Wildlife Sleep"] = {
1222146,
},
["Logic"] = {
1222154,
},
["Horde Housing District Wildlife Eat"] = {
1222156,
},
["Horde Housing District Wildlife Work"] = {
1222157,
},
["Test Vignette Flash"] = {
1222170,
},
["[DNT] See Sky Rings"] = {
1222174,
},
["[DNT] No Sky Rings"] = {
1222175,
},
["Rotting Pustules"] = {
1222176,
1222284,
},
["Partaking in Free Food"] = {
1222178,
},
["Check Bind (DNT)"] = {
1222186,
},
["Prod"] = {
1222210,
},
["Devourer's Ire"] = {
1222232,
1224005,
1226269,
1226330,
1226367,
1226539,
1226768,
1245575,
1245578,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Distant Horns"] = {
1222252,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Distant Horns"] = {
1222253,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Tire Skid"] = {
1222257,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Tire Skid"] = {
1222258,
},
["Sporadic Growth"] = {
1222264,
1222279,
1222513,
1295050,
},
["Wild Bond"] = {
1222265,
},
["[DNT] Visual Hit React"] = {
1222267,
},
["Honk the Horn!"] = {
1222275,
1223284,
1223285,
1223287,
1223288,
1223289,
},
["Sporecloud"] = {
1222286,
1222306,
1243167,
1243169,
1263307,
},
["Fungal Ritual"] = {
1222311,
1222316,
1222353,
1222405,
},
["Unstable Torrent"] = {
1222329,
},
["<DNT> Delay T15"] = {
1222340,
},
["Rotten Smash"] = {
1222352,
1222368,
1222369,
},
["Refurbished Rocket Glider"] = {
1222357,
1222358,
},
["Cancel Stormwind TP (DNT)"] = {
1222359,
},
["Check Mount (DNT)"] = {
1222363,
1248597,
},
["Provoke Creeper"] = {
1222371,
1222382,
1222519,
},
["Take a Breather!"] = {
1222380,
1222381,
1222745,
},
["Idle: Ready1H"] = {
1222384,
},
["Shipping & Handling: Time Trial"] = {
1222388,
},
["Shipping & Handling: Job Streak"] = {
1222389,
},
["Head Honcho: Mug'Zee"] = {
1222408,
1225932,
},
["Fungus"] = {
1222409,
},
["Infested Spit"] = {
1222470,
},
["Poison Pool"] = {
1222484,
},
["Success Heal [DNT]"] = {
1222489,
},
["Bursting Doom Shroom"] = {
1222495,
},
["Leaking Fluid"] = {
1222510,
1222514,
1222515,
},
["Paint Parry"] = {
1222534,
},
["Tendril Slap"] = {
1222539,
},
["Cosmetic - Chef Hat (Cockroach) [DNT]"] = {
1222544,
},
["Boom Shrooms"] = {
1222566,
1222586,
1222594,
},
["NEW Goblin Hot Potato"] = {
1222622,
1222637,
},
["Hulking Claw"] = {
1222642,
},
["Boom Shroom"] = {
1222654,
1222661,
},
["[DNT] Broker Portal Closed"] = {
1222656,
},
["Cross Fertilization"] = {
1222684,
},
["Toxic Aura"] = {
1222692,
1222693,
1247420,
1247423,
},
["Murderous Frenzy"] = {
1222698,
},
["Fungal Thrashing"] = {
1222718,
1222719,
1222730,
},
["Fight Ring [DNT]"] = {
1222725,
},
["Unarmed Fighting Stance"] = {
1222727,
},
["Armed Fighting Stance"] = {
1222733,
},
["Magical Fighting Stance"] = {
1222740,
},
["Start Random Private Conversation [DNT]"] = {
1222742,
},
["Grappling Fighting Stance"] = {
1222744,
},
["Score Counter - 1 [DNT]"] = {
1222748,
},
["Score Counter - 2 [DNT]"] = {
1222749,
},
["Score Counter - 3 [DNT]"] = {
1222750,
},
["Score Counter"] = {
1222751,
},
["Remove Score Point"] = {
1222754,
},
["Void Cascade"] = {
1222755,
1222756,
1222758,
1227247,
},
["Add Score Point"] = {
1222757,
},
["[DNT] Time of Day Tracker"] = {
1222781,
},
["Onboarding Training Spell Starts Convo and Kill Credit (DAS)"] = {
1222790,
},
["[DNT] Cosmetic Immune Aura"] = {
1222797,
},
["[DNT] Day Night Aura"] = {
1222798,
},
["[DNT] Day Night Aura - Day"] = {
1222799,
},
["[DNT] Day Night Aura - Night"] = {
1222801,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Engine Rev"] = {
1222825,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Engine Rev"] = {
1222826,
},
["Frenzied Swings"] = {
1222827,
1222828,
1311850,
},
["Overloaded Coils"] = {
1222831,
1222842,
1222846,
},
["Disposable Hotdog"] = {
1222833,
},
["Single-Use Grill"] = {
1222834,
},
["Disposable Hamburger"] = {
1222835,
1224444,
1224445,
},
["Undermine Crate"] = {
1222837,
},
["Collectible Pineappletini Mug"] = {
1222839,
},
["Half-Eaten Takeout"] = {
1222840,
},
["[DNT] Cosmetic Molotov"] = {
1222854,
1222855,
1222859,
1222864,
},
["<DNT> Delay T21"] = {
1222857,
},
["Goblin Hold KajaCola + Sit [DNT]"] = {
1222866,
},
["RP Scene 0013 War Tank Destroyed"] = {
1222869,
},
["Limited Edition Rocket Bobber"] = {
1222880,
},
["RP Scene 0013 War Tank Jump"] = {
1222881,
},
["Artisan Beverage Goblet Bobber"] = {
1222884,
},
["Organically-Sourced Wellington Bobber"] = {
1222888,
},
["Inspect Wrench [DNT]"] = {
1222889,
1225622,
1225625,
},
["<DNT> Arrow to Destination - T29"] = {
1222890,
},
["<DNT> Delay T29"] = {
1222892,
},
["<DNT> Cancel Arrow to Destination - T29"] = {
1222893,
1233055,
},
["Safety Detection (DNT)"] = {
1222898,
},
["Pray [DNT]"] = {
1222900,
},
["Kill Credit: Trash Jumped On (ERW)"] = {
1222902,
},
["Jump on Trash - Proc [DNT]"] = {
1222903,
},
["Jump on Trash - Boss Emote [DNT]"] = {
1222904,
},
["Teleport - Excavation Site 9 - (DNT)"] = {
1222905,
},
["Teleport - Sidestreet Sluice - (DNT)"] = {
1222906,
},
["Blessing [DNT]"] = {
1222908,
},
["Voidlust"] = {
1222911,
1222914,
1222927,
1255741,
1255742,
1271618,
1271644,
1271646,
1271672,
1277482,
},
["Sea's Bounty"] = {
1222913,
1227082,
},
["Depleted Voidlust"] = {
1222915,
},
["Grabbed Rat"] = {
1222916,
1222917,
1222918,
1222919,
1222920,
},
["Ineffable Voidlust"] = {
1222921,
},
["Emboldened Voidlust"] = {
1222926,
},
["Aether Fragment"] = {
1222947,
},
["Freya's Dreams"] = {
1222954,
},
["Mimiron's Zoomrockets"] = {
1222955,
},
["[DNT] Go Home"] = {
1222956,
1224953,
},
["Pascal the Wonder Pup"] = {
1222968,
},
["Vermin Attuned Optic-Visualizer"] = {
1222969,
},
["Set Helm 01"] = {
1222973,
},
["Green Murloc Disguise"] = {
1222978,
},
["Grey Fox Disguise"] = {
1222979,
},
["Grey Shark Disguise"] = {
1222980,
},
["Shatter Cascade"] = {
1222999,
},
["Embrace of K'aresh"] = {
1223000,
1227001,
},
["<DNT> Random Line"] = {
1223003,
},
["[DNT] Set Energy & Run Replacement"] = {
1223005,
},
["Burrowing Eruption"] = {
1223006,
1223007,
1223008,
1226289,
1226290,
1226291,
1227777,
1227779,
1227789,
},
["Port to Camp (from Dome)"] = {
1223011,
},
["Aerial Dive"] = {
1223012,
1223013,
1326525,
1326531,
},
["Overload Infused Herb"] = {
1223014,
},
["Idle: ReadyFL"] = {
1223015,
},
["Generic: Dest Knockback - Heavy"] = {
1223017,
},
["Single Charge Seismic Leap Piston"] = {
1223018,
},
["Ensemble: Stormstout's Collection"] = {
1223019,
},
["Wicked Assault"] = {
1223027,
1223029,
1223169,
},
["[DNT] Cancel Conversation!"] = {
1223028,
},
["[DNT] Broker Portal Open"] = {
1223035,
},
["Gallagio Loyalty Rewards Card"] = {
1223041,
},
["Void Shielded K'arroc"] = {
1223044,
},
["[DNT] Personal Phase Aura"] = {
1223050,
},
["[DNT] Phase Transition - Pt 03c - Vehicle Jump Charge"] = {
1223051,
},
["[DNT] Arena Phase Transition - Begin"] = {
1223053,
},
["Detailed Schematics"] = {
1223055,
},
["Arcane Turbine"] = {
1223056,
1232673,
},
["[DNT] Terminas Void Grab"] = {
1223057,
},
["Street Lantern"] = {
1223058,
},
["[DNT] Arena Phase Transition - IN - Alleria"] = {
1223059,
},
["Boomball Putter"] = {
1223060,
},
["[DNT] Arena Phase Transition - IN - Alleria - Jump Charge 02"] = {
1223061,
},
["[DNT] Phase Transition - Pt 04 - Knockback from Vehicle"] = {
1223063,
},
["Clock Out"] = {
1223067,
},
["[DNT] Phase Transition - OUT"] = {
1223070,
},
["[DNT]Adds Self Buff"] = {
1223074,
1223259,
},
["[DNT] Despawn Burrow"] = {
1223091,
},
["Summon Nemesis"] = {
1223092,
1223094,
1223107,
},
["Bomb Run"] = {
1223093,
},
["Shattering Tantrum"] = {
1223096,
1225203,
},
["Tranquility Bloom"] = {
1223099,
1223101,
},
["Sanguithorn"] = {
1223104,
1223135,
},
["[DNT] Bomb Explosion"] = {
1223105,
1253985,
},
["Azeroot"] = {
1223106,
1223137,
},
["[DNT] Interrupt Transform on Combat"] = {
1223113,
},
["[DNT] Challenge Torentia Override"] = {
1223115,
},
["[DNT] Material Creation - Small"] = {
1223116,
1223117,
1223118,
1223127,
1258044,
1258053,
1258239,
1258241,
},
["[DNT] Enter Follower Dungeon"] = {
1223125,
1223241,
1228110,
},
["Argentleaf"] = {
1223129,
1223138,
},
["Strom'kar's Might"] = {
1223131,
},
["Mana Lily"] = {
1223132,
1223139,
},
["Overload Golem"] = {
1223133,
1231176,
},
["[Do not use]Soul Eruption"] = {
1223134,
1223143,
1223152,
1223153,
1223199,
1223200,
1223203,
1223495,
1223502,
1225607,
1225654,
},
["Lush Herbs"] = {
1223140,
},
["RTC Complete [DNT]"] = {
1223142,
1224207,
1235137,
},
["Lush Argentleaf"] = {
1223146,
},
["Lush Tranquility Bloom"] = {
1223148,
},
["Lush Mana Lily"] = {
1223149,
},
["Lush Azeroot"] = {
1223150,
},
["Lush Sanguithorn"] = {
1223151,
},
["Entropic Miasma"] = {
1223160,
1225327,
},
["Godly Rage"] = {
1223161,
1223163,
},
["Ram Racing Vehicle [DNT]"] = {
1223162,
},
["Void Charge"] = {
1223164,
},
["Go Long"] = {
1223170,
1248358,
},
["Guile"] = {
1223171,
1285692,
},
["Faceless Mask of the Nemesis"] = {
1223175,
1223189,
1223195,
},
["<DNT> Hide Breakneck Icon (LQM)"] = {
1223176,
},
["Entropic Conjunction NOT USED"] = {
1223177,
},
["Terror of the Wastes"] = {
1223187,
},
["Tear Wiring"] = {
1223188,
},
["Terror of the Night"] = {
1223191,
},
["Encroaching Oblivion"] = {
1223196,
1223202,
1235042,
1235045,
1239650,
},
["Felfire Burst"] = {
1223204,
1293157,
},
["Void Sting"] = {
1223205,
1223206,
1223343,
},
["Entropic Conjunction"] = {
1223209,
1223517,
1225938,
1228155,
1230610,
1240562,
1246806,
},
["Despawn Lava Pools [DNT]"] = {
1223214,
},
["[DNT] Vehicle Blocker Aura"] = {
1223218,
},
["Haywire Energy Pulse"] = {
1223219,
},
["Arcane Gash"] = {
1223222,
},
["Combo Event Push [DNT]"] = {
1223230,
1223625,
1223708,
1235613,
1258678,
1258679,
},
["Arcane Sludge"] = {
1223234,
1223235,
},
["Haywire Explosion"] = {
1223238,
},
["Large Turret Explosion"] = {
1223239,
},
["Plant Midnight Seed"] = {
1223244,
},
["Offering Weapon"] = {
1223258,
},
["Thirst for Power"] = {
1223260,
1269942,
1279206,
},
["Escalating Corruption"] = {
1223261,
1223290,
1227032,
},
["Unbridled Fury of the Earth-Warder"] = {
1223270,
},
["[DNT] Create Artifact Trait Tree Config"] = {
1223273,
},
["[DNT] Quest GENERIC"] = {
1223275,
},
["[DNT] Scouting Report Event + Conv"] = {
1223280,
},
["[DNT] Screen Effect: Fade to Black"] = {
1223286,
1231868,
},
["Loud and Clear"] = {
1223292,
},
["Gravitic Orbs"] = {
1223298,
1263982,
1310025,
},
["Rip Piping"] = {
1223302,
},
["Time Out!"] = {
1223304,
},
["<DNT> Honk Tracker"] = {
1223305,
},
["[DNT] Creature - Summon T0"] = {
1223308,
1242670,
1242984,
1243514,
},
["[DNT] Ping Creature"] = {
1223310,
1284056,
},
["[DNT] Jump to Ground"] = {
1223322,
1266294,
1284938,
},
["Unbreakable Bond"] = {
1223323,
1298446,
},
["[DNT] Land Spell"] = {
1223326,
1266291,
1268781,
1286693,
1302729,
},
["RP Chat Bubble on Decimus [DNT]"] = {
1223331,
},
["Electrostatic Wager"] = {
1223332,
1223410,
},
["[DNT] Clear Void Power Auras"] = {
1223333,
},
["[DNT] Q04b - Ping Captive"] = {
1223338,
},
["On a Hawkstrider"] = {
1223345,
},
["Cancel Hawkstrider"] = {
1223346,
},
["[DNT] Terminas Trap - Jump - NPCs"] = {
1223356,
},
["Bot Follow"] = {
1223359,
},
["Override Hemet's Look [DNT]"] = {
1223361,
},
["Failsafe"] = {
1223362,
},
["[DNT] Goo Aura"] = {
1223365,
1266295,
},
["Applying Failsafe"] = {
1223378,
1223449,
1223509,
},
["Void Bile"] = {
1223390,
1225196,
},
["[DNT] Energy to 100"] = {
1223392,
1252214,
},
["Lightbloom Activation"] = {
1223400,
1282188,
},
["Enter Battle of the Bridge"] = {
1223409,
},
["Radiant Outburst"] = {
1223414,
1225621,
},
["Radiant Mending"] = {
1223415,
},
["Overwhelming Void"] = {
1223416,
1232957,
1242134,
1284468,
},
["Carry Shipment"] = {
1223428,
},
["Q02a/b - Quest Accept Conversation [DNT]"] = {
1223429,
1235812,
},
["Leave Battle of the Bridge"] = {
1223434,
},
["Searching Junk"] = {
1223435,
1223438,
},
["The Wilds Rise"] = {
1223436,
1223441,
1223444,
},
["Finish Battle of the Bridge"] = {
1223439,
},
["[DNT] Light Orb Visual"] = {
1223447,
},
["Ethereal Guard"] = {
1223453,
},
["Treatise of the Council's Wisdom"] = {
1223471,
1223472,
1223473,
},
["Column A Aura"] = {
1223483,
},
["Column B Aura"] = {
1223484,
},
["Column C Aura"] = {
1223485,
},
["Column D Aura"] = {
1223486,
},
["Column E Aura"] = {
1223489,
},
["Column F Aura"] = {
1223493,
},
["[DNT]Soul Eruption"] = {
1223500,
},
["[DNT] Scry Override Aura"] = {
1223501,
},
["[DNT] Cancel Scrying Auras + Teleport"] = {
1223505,
1231332,
},
["[DNT] Scrying Flight Path"] = {
1223507,
},
["\"Harmless\" Sniper Dislodger XL"] = {
1223510,
1223511,
},
["[DNT] Scrying Creature Visual"] = {
1223512,
},
["Torchbearer"] = {
1223514,
1266113,
1266627,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 04"] = {
1223519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Order Food - 05"] = {
1223520,
},
["[DNT] Ping Eggs"] = {
1223525,
},
["[DNT] Show Temp Neighborhood Buildings"] = {
1223528,
},
["[DNT] Stop The Music"] = {
1223530,
},
["[DNT] Scrying Vehicle Visuals"] = {
1223531,
},
["Destabilized Void"] = {
1223532,
1223549,
1223551,
1223623,
1225145,
},
["Felstone"] = {
1223534,
1223536,
1223537,
},
["Voidglass Contaminant"] = {
1223542,
},
["Binding Agent"] = {
1223543,
},
["Foreboding Beaker"] = {
1223544,
},
["Silken Offering"] = {
1223545,
},
["Yearning Cursemark"] = {
1223546,
},
["[DNT] Kill Torentia"] = {
1223550,
},
["[DNT] Void Dissolve In - Quick"] = {
1223552,
},
["Exquisite Painting"] = {
1223553,
1223554,
1223555,
},
["Shhhh!"] = {
1223557,
1270750,
1270762,
1270763,
},
["Heartstop Dagger"] = {
1223562,
1223563,
},
["Felwyrm Egg"] = {
1223569,
1223570,
1223571,
},
["Portal to the Atrium"] = {
1223572,
},
["Kill Credit: Arrive at Sanctum of Light [DNT]"] = {
1223591,
},
["Fallen Food"] = {
1223593,
},
["Energized Deflection"] = {
1223597,
},
["Skrog Tooth"] = {
1223600,
1223601,
1223603,
1223604,
},
["[DNT] Egg Explosion"] = {
1223605,
},
["Light's Summons"] = {
1223610,
1227747,
1227749,
1227755,
1249095,
1260845,
1260846,
1260848,
1260851,
1260852,
1260853,
1260859,
1260860,
1260861,
1260866,
1260867,
1260868,
1260876,
1260878,
1260879,
1260887,
1260888,
1260889,
},
["Ethereal Exhaustion"] = {
1223611,
},
["Ethereal Barrier"] = {
1223612,
1226567,
1226569,
},
["Ethereal Barricade"] = {
1223614,
},
["Cursed Gaze"] = {
1223615,
1223620,
1223634,
1223661,
1258656,
1258657,
1258658,
},
["Discard Torch"] = {
1223622,
},
["Drop and Roll"] = {
1223626,
},
["Call Out"] = {
1223627,
},
["Summon Circle"] = {
1223633,
},
["[DNT]Fireball"] = {
1223635,
},
["Q06 - Set Female Snake Name: Madame Noodles [DNT]"] = {
1223638,
},
["Q06 - Quest Abandon [DNT]"] = {
1223640,
},
["Q06 - Set Female Snake Name: Ember [DNT]"] = {
1223642,
},
["Q06 - Set Female Snake Name: Scarlet [DNT]"] = {
1223643,
},
["[DNT]Rend"] = {
1223644,
},
["[DNT]Hammer of Justice"] = {
1223648,
},
["Channel: Necromancy Beam To MANY Targets [DNT]"] = {
1223652,
},
["[DNT]Healing Wave"] = {
1223655,
},
["[DNT] Void Bait Override Aura"] = {
1223662,
},
["Synaptic Nexus"] = {
1223670,
1223921,
1223936,
1244456,
},
["Q06 - Set Male Snake Name: Indigo [DNT]"] = {
1223673,
},
["Q06 - Set Male Snake Name: Slim [DNT]"] = {
1223674,
},
["Q06 - Set Male Snake Name: Mister Snuggles [DNT]"] = {
1223675,
},
["[DNT] Arator Healing Cosmetic"] = {
1223677,
},
["Strange Creatures"] = {
1223678,
},
["Recently Petted"] = {
1223681,
1311821,
},
["Torentia's Ambition"] = {
1223685,
},
["Severum's Hunger"] = {
1223686,
},
["Loved but Escaped"] = {
1223693,
},
["Forced Sunburst"] = {
1223697,
1223700,
1223706,
1223735,
1223736,
1225825,
1226107,
},
["Arcane Projector - Aura Required [DNT] NOT USED"] = {
1223698,
},
["Arcane Projector [DNT] NOT USED"] = {
1223699,
1223703,
},
["Wildfire Arsenal"] = {
1223701,
},
["[DNT] Phase Transition - OUT - Send Event"] = {
1223702,
},
["Arcane Projector - Cancel Everything [DNT]  NOT USED"] = {
1223704,
},
["Kill Credit [DNT] USE THIS"] = {
1223705,
},
["Q07a - Data Analysis complete Kill Credit with Label to Player Only [DNT]"] = {
1223713,
},
["Glare Splatter"] = {
1223721,
1223723,
},
["Tier 8 (Off Season Nemesis) (DNT)"] = {
1223724,
1257497,
1260964,
},
["Tier 11 (Off Season Nemesis) (DNT)"] = {
1223726,
1257496,
1260974,
},
["Q07b - Fragrant Dreaming Glory planted Kill Credit with Label to Player Only [DNT]"] = {
1223727,
},
["Interacted with Console"] = {
1223729,
},
["Annihilation Beam"] = {
1223740,
1223743,
1223749,
1223750,
1223751,
},
["Explosive Barrels"] = {
1223744,
},
["Goblin Problems"] = {
1223745,
},
["[DNT]Power Word: Shield"] = {
1223748,
},
["[DNT]Battle Shout"] = {
1223752,
},
["[DNT]Thunder Clap"] = {
1223754,
},
["[DNT]Consecration"] = {
1223756,
1223757,
},
["[DNT]Refreshing Wave"] = {
1223806,
1223807,
},
["[DNT]Meteor Swarm"] = {
1223808,
1223809,
},
["[DNT]Metor Swarm"] = {
1223810,
},
["[DNT] Scrying Bunny Visual"] = {
1223811,
},
["[DNT] Highlight Scout Ping"] = {
1223812,
},
["[DNT] Torentia Fight Active"] = {
1223816,
},
["[DNT] Torentia Fight Area Trigger"] = {
1223818,
},
["Luring the Snakes"] = {
1223820,
},
["[DNT] Celestial Barrage Cooldown"] = {
1223821,
1223825,
1223826,
1223827,
},
["Eye Mortar"] = {
1223828,
1223829,
1223831,
1223834,
1223837,
1223841,
},
["Teleport to Eagle Temple [DNT]"] = {
1223836,
},
["Triplicate"] = {
1223847,
1296205,
},
["[DNT] Void Dissolve + Transform Invis Stalker - Slow"] = {
1223851,
},
["Challenge the Wilds"] = {
1223856,
1225756,
1310224,
},
["[DNT] Terminas Trap - Screen Fade"] = {
1223860,
},
["Inside Cave [DNT]"] = {
1223864,
},
["[DNT] Radiant Missiles"] = {
1223865,
},
["[Do not use]Whip of the Soul"] = {
1223866,
1223868,
1223979,
1223980,
1223983,
},
["[DNT] Radiant Missiles - Impact"] = {
1223867,
},
["[DNT] Creature - OnDeath T0"] = {
1223869,
},
["[DNT] Creature - Spawn Visual"] = {
1223871,
1226055,
1242430,
1243513,
1244281,
1247281,
1294635,
1294636,
1294675,
1302358,
},
["[DNT] Player Vehicle Aura - Crystals"] = {
1223873,
},
["[DNT] Cancel Vehicle Aura - Via Interact"] = {
1223876,
},
["[DNT] Crystal Cover Spell"] = {
1223877,
},
["Sign of Azeroth"] = {
1223878,
},
["Wild Perception"] = {
1223879,
1225704,
},
["Eye Barrage"] = {
1223880,
1223881,
1223882,
1223883,
1223885,
1245616,
},
["Spirit Extraction"] = {
1223884,
},
["Hallowed Tome of the Abbot"] = {
1223886,
1223887,
},
["[DNT] Quest - Push Quest/Scenario"] = {
1223895,
1242697,
1242874,
1243537,
},
["Traits"] = {
1223896,
1241417,
1313331,
},
["Hallowed Tome of the Zealot"] = {
1223898,
1223899,
},
["[DNT] Rumble Precast"] = {
1223900,
},
["Hallowed Tome of the Crusader"] = {
1223901,
1223902,
},
["Hallowed Tome of the Cleric"] = {
1223903,
1223904,
},
["[DNT] Creature - OnDeath T3"] = {
1223912,
},
["Waste Not"] = {
1223918,
},
["Q09a - Summon Nagrand Snake [DNT]"] = {
1223922,
},
["[DNT] Summon Crystal - Vehicle Rider"] = {
1223926,
1223959,
1223960,
},
["Light's Hand"] = {
1223935,
},
["Carrying Radiant Remnants"] = {
1223938,
},
["Channel Life"] = {
1223940,
1225832,
},
["Cosmetic Aura: Necromancy [DNT]"] = {
1223941,
},
["Phase Feast"] = {
1223942,
1223943,
1223944,
1223949,
1223970,
1224009,
},
["Channeled Life"] = {
1223945,
1224570,
},
["Repeatable Event - Dastardly Duos - Vinnie Option - Famous"] = {
1223947,
},
["Channel: Show-Off (Necromancy) [DNT]"] = {
1223951,
},
["Devout"] = {
1223952,
},
["[DNT] The Apothecary Area Trigger Visuals"] = {
1223956,
},
["Cosmic Sting"] = {
1223957,
1223958,
1223961,
1283904,
1283913,
1284954,
1284958,
},
["[DNT] Crystal Catch"] = {
1223962,
},
["Drop Radiant Remnants"] = {
1223964,
},
["[DNT] RESET - Quests/Auras"] = {
1223966,
1242885,
1243539,
},
["Essence Coalescence"] = {
1223967,
},
["Watering Parched Snake"] = {
1223969,
},
["Watered"] = {
1223971,
},
["Q09a/b - Quest Accept Conversation [DNT]"] = {
1223972,
},
["Acrimony"] = {
1223976,
},
["Repeatable Event - Dastardly Duos - Powerup - Cheery Bomb - Near Famous"] = {
1223977,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (2) Periodic Sound Spell - Rocket Fly By"] = {
1223985,
},
["[DNT] 11.1 Sound - Undermine - Traffic - (1) Periodic Sound Trigger - Rocket Fly By"] = {
1223986,
},
["[DNT] Guano Carry"] = {
1223991,
},
["Out of Time"] = {
1223994,
1245304,
1247003,
},
["[DNT] Force Teleport"] = {
1223996,
1227928,
1246472,
},
["[DNT] Force Hearthstone"] = {
1223998,
},
["Repeatable Event - Dastardly Duos - Vinnie Option - Duo Darling"] = {
1224008,
},
["Cleansing Bolt"] = {
1224018,
1241680,
1242130,
1251721,
},
["[DNT]Spawn H loop 4"] = {
1224022,
},
["Repeatable Event - Dastardly Duos - Vinnie Option - Duo Darling, Underdog"] = {
1224023,
},
["Mystic Lash"] = {
1224025,
1224026,
1237607,
1237629,
1241100,
1245493,
1248464,
},
["Q10 - Kill Credit with Label to Player Only [DNT]"] = {
1224027,
},
["Ensemble: Junkreaver's Plates"] = {
1224030,
},
["Advert (DNT)"] = {
1224031,
1282577,
},
["Ensemble: Blastborne Armament"] = {
1224035,
},
["Ensemble: Nitroclad Loadout"] = {
1224038,
},
["Ensemble: Noxious Injector Harness"] = {
1224040,
},
["Arsenal: Undermine Weaponry"] = {
1224041,
},
["[Do not use]Mega Soul Eruption"] = {
1224042,
1224044,
},
["Magic Watering Can"] = {
1224045,
},
["Magic Watering"] = {
1224047,
1303849,
},
["Delver's Mana-Skimmer"] = {
1224048,
},
["Deactivating Console"] = {
1224049,
},
["Sabotaging Condenser"] = {
1224052,
},
["Overloaded Void"] = {
1224054,
1224056,
1224072,
1224073,
1224081,
1224099,
1225390,
1225411,
1225413,
1225418,
1225434,
1225436,
1283252,
1283258,
1283265,
1283323,
1283325,
1283326,
},
["Battleline Cosmetic"] = {
1224057,
},
["[DNT] Start Events"] = {
1224059,
},
["[DNT] Creature - OnDeath T2"] = {
1224060,
1229248,
1234353,
1241103,
1241104,
1241105,
},
["Radiant Rejuvenation"] = {
1224063,
},
["Glyph of the Strix"] = {
1224066,
1234336,
1234337,
1234338,
},
["BFA Timewalking Marker"] = {
1224077,
1224084,
},
["Ensemble: Stormstout's Sha-Warped Collection"] = {
1224080,
},
["Expuslion Zone"] = {
1224082,
},
["Repeatable Event - Dastardly Duos - Achievement Progress - Connections"] = {
1224085,
},
["Void Secretions"] = {
1224088,
1224095,
1224100,
1224104,
1253851,
},
["(DNT) Ride M'arla"] = {
1224091,
1224092,
},
["Shrapnel Round"] = {
1224105,
1224132,
1224136,
1250020,
1326755,
1326859,
1326861,
1326893,
1326925,
1326951,
},
["Dispel Disguises"] = {
1224106,
},
["Close Wall"] = {
1224109,
},
["Lane Visual A"] = {
1224117,
},
["Embedded Coal"] = {
1224119,
},
["Repeatable Event - Dastardly Duos - Prop - Connections Gift"] = {
1224121,
},
["Astral Grasp"] = {
1224129,
1224299,
1224337,
1224406,
},
["[DNT] Normal Slash One"] = {
1224130,
},
["[DNT] Normal Slash Two"] = {
1224134,
},
["[DNT] Spawn Check"] = {
1224135,
},
["[DNT] Normal Slash Three"] = {
1224281,
},
["Overriding"] = {
1224291,
},
["Ethereal Airship: Wings 01 - Canister"] = {
1224293,
},
["Ethereal Airship: Back 01 - Energy Thrusters"] = {
1224294,
},
["Ethereal Airship: Front 01 - Emitter"] = {
1224295,
},
["[DNT] Target Num"] = {
1224297,
},
["Ethereal Airship: Top 01 - Quad Glider"] = {
1224298,
},
["Q11a - Quest Interaction Teleport Visual - Comfy Snake Bed [DNT]"] = {
1224308,
},
["Performance Special"] = {
1224309,
},
["Q11a - Quest Interaction Teleport Visual - Extra Cushiony Moss [DNT]"] = {
1224310,
},
["Q11a - Quest Interaction Teleport Visual - Cozy Heat Lamp [DNT]"] = {
1224311,
},
["Entertained"] = {
1224312,
},
["[DNT] Dungeon Complete"] = {
1224318,
},
["Ethereal Airship: Body Color 01 - Void"] = {
1224319,
},
["Tales of Valor"] = {
1224321,
},
["Q11a - Ready to Turn In Flavor Event 01 [DNT]"] = {
1224325,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Ember [DNT]"] = {
1224327,
},
["Refulgent Whetstone"] = {
1224328,
1224331,
1230758,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Scarlet [DNT]"] = {
1224329,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Madame Noodles [DNT]"] = {
1224330,
},
["Refulgent Weightstone"] = {
1224332,
1224333,
1230759,
},
["Refulgent Razorstone"] = {
1224334,
1224335,
1230760,
},
["Refulgent Repair Hammer"] = {
1224338,
1230764,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Indigo [DNT]"] = {
1224339,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Slim [DNT]"] = {
1224340,
},
["Q11a - Ready to Turn In Flavor Event 02 - Summon Mister Snuggles [DNT]"] = {
1224341,
},
["[DNT] Ping Lock Bunny"] = {
1224344,
},
["Light Beam"] = {
1224345,
1233876,
},
["[DNT] Fishing Rod"] = {
1224348,
},
["Soothing Agitated Snakes"] = {
1224356,
},
["[DNT] Keep Talking"] = {
1224359,
},
["[DNT] Outfitter Currency"] = {
1224364,
},
["Q11b - Soothed Snake Clone Name Change [DNT]"] = {
1224365,
},
["[DNT] Keep Sitting"] = {
1224370,
1224999,
},
["Q11a/b - Quest Accept Conversation [DNT]"] = {
1224374,
},
["[DNT] Phase Transition Cosmetic"] = {
1224380,
},
["[DNT] Carry Water Bucket"] = {
1224381,
},
["[DNT] Acherus: Fade to Black"] = {
1224382,
1224383,
},
["Overcharged Sapper"] = {
1224386,
},
["Electric Sapper"] = {
1224387,
1225325,
1240361,
},
["[DNT] Arator's Shield"] = {
1224388,
},
["Void Gate"] = {
1224394,
1224395,
1224538,
1226313,
1226324,
1283270,
1283275,
1283328,
1283329,
},
["Pyrotechnics Spray"] = {
1224399,
1224450,
},
["Dimensional Instability"] = {
1224409,
1226326,
},
["Vial Toss"] = {
1224411,
1224412,
1224548,
1226530,
},
["Reality Anchor"] = {
1224413,
1224417,
1225521,
1225522,
},
["Calling to Dinner"] = {
1224416,
},
["0.0 - Onboarding Training Spell - Spell Visuals - Book in hand (DAS)"] = {
1224418,
},
["Rescued Civilian"] = {
1224423,
},
["Clearing Debris"] = {
1224424,
1224425,
1224426,
},
["Throw Gravity Bomb"] = {
1224433,
},
["[DNT] Burrow - Combat Leave Leash"] = {
1224435,
1224436,
1224437,
1224438,
},
["[DNT] Lightning Torrent Precast Area Trigger Visual"] = {
1224439,
},
["Silvermoon Patron"] = {
1224441,
1224442,
},
["Bar"] = {
1224448,
1224461,
},
["Cut of the Curseblade"] = {
1224456,
},
["Shadow Quake"] = {
1224457,
1228149,
},
["Shadowalker's Aegis"] = {
1224459,
1227803,
1227810,
},
["[Do not use]Void Corrosion"] = {
1224460,
},
["[Do not use]Soul Punch"] = {
1224462,
},
["One of the Devout"] = {
1224463,
1234211,
1234212,
},
["[Do not use]Fragile Void Orb"] = {
1224466,
1224467,
1225243,
1225265,
1226250,
1226364,
},
["[Do not use]Abyssal Detonation"] = {
1224472,
1224474,
1224476,
1227149,
1227157,
1237110,
},
["Summon Rescued Civilian"] = {
1224473,
1224485,
1224487,
},
["Summon Scared Citizen"] = {
1224475,
1224484,
1224486,
},
["[Do not use]Last Devotion"] = {
1224477,
},
["Radiant Inspiration"] = {
1224480,
},
["Summon Scared Civilian"] = {
1224488,
},
["Summon Rescued Citizen"] = {
1224489,
},
["Repeatable Event - Dastardly Duos - Sky Dive"] = {
1224491,
},
["Repeatable Event - Dastardly Duos - Sky Dive, Launch"] = {
1224493,
},
["Shock Strike"] = {
1224494,
},
["Sky Dive"] = {
1224495,
},
["[DNT] Create AreaTrigger"] = {
1224496,
1224535,
},
["[DNT] Spawn Spell"] = {
1224500,
1253575,
1285034,
1285036,
1286957,
1289580,
1289664,
1290451,
1295165,
1295343,
1295866,
1316946,
1319721,
},
["[DNT] Hold the Line"] = {
1224501,
1254172,
},
["[DNT] Crystal Credit Spell"] = {
1224506,
},
["Repeatable Event - Dastardly Duos - Sky Dive, Land"] = {
1224508,
},
["Toy Return Limiter [DNT]"] = {
1224509,
1227967,
},
["Toy Return Jump [DNT]"] = {
1224512,
},
["Lightbloom VFX [TEMP]"] = {
1224517,
1224524,
},
["Lightbloom VFX [DNT]"] = {
1224521,
1224525,
},
["[DNT] Name and Melee Weapon Override: Ferocious Pitfighter"] = {
1224531,
},
["Terminas' Dominion"] = {
1224533,
},
["Faceless Mask of Vengeance"] = {
1224534,
1224537,
1224539,
},
["[DNT] Corrupted Crystal Credit - Destroy Crystal"] = {
1224536,
},
["[DNT] Phase Transition - Pt 03e - Conversation Event"] = {
1224543,
},
["Void Resonance"] = {
1224544,
1242018,
1242021,
},
["Tick Feast"] = {
1224546,
1224558,
1224957,
},
["[DNT] Start Scene - DSU"] = {
1224547,
},
["[DNT] Start Scene - LBR"] = {
1224552,
},
["[DNT] Kill Credit: Portal Opened"] = {
1224554,
},
["[DNT] Kill Credit: Dungeon"] = {
1224555,
},
["Festering Lightbloom Roots"] = {
1224562,
},
["Tock the Clocker Spaniel"] = {
1224569,
},
["[DNT] Conversation: The Dragon Isles Awaits"] = {
1224573,
},
["[DNT] Deadly Lunge"] = {
1224582,
1224601,
},
["Phase Locked"] = {
1224584,
1242978,
},
["Kill Credit Rescue"] = {
1224587,
},
["Light's Strangulation"] = {
1224603,
},
["[DNT] Housing - On or Near Road"] = {
1224654,
},
["[DNT]9.0 Dungeon - Theater of Pain - Lich Boss - Door Visual - ML"] = {
1224655,
},
["[DNT] Void Power T1 Stacker"] = {
1224683,
},
["[DNT] Void Power T0 Stacker"] = {
1224684,
},
["[DNT] Apply Void Power Tracking Buff - T1"] = {
1224685,
},
["<DNT> Summon"] = {
1224688,
1245887,
},
["[DNT] Refill Water Bucket"] = {
1224689,
},
["[DNT] Pour Water Bucket"] = {
1224691,
},
["Summon Sunwell Dragonhawk"] = {
1224696,
1224705,
},
["Breath Meter"] = {
1224700,
1271613,
1271614,
1271615,
1271620,
1289396,
},
["[DNT] Carry Slop Bucket"] = {
1224710,
},
["[DNT] Carry Empty Water Bucket"] = {
1224711,
},
["Void Shader"] = {
1224714,
1224717,
1236880,
1236881,
1245735,
1245736,
1253824,
1264285,
1264466,
1287728,
1304213,
},
["Purging Smash"] = {
1224719,
1224733,
},
["Shatter Wall"] = {
1224720,
},
["[DNT] Tanner"] = {
1224725,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium"] = {
1224728,
},
["[DNT] Pour Slop Bucket"] = {
1224729,
},
["[DNT] Refill Slop Bucket"] = {
1224730,
},
["Decree: Oath-Bound"] = {
1224731,
1224734,
},
["Protected Core"] = {
1224736,
1224749,
1231234,
},
["Oath-Bound"] = {
1224737,
1239997,
},
["Plant Glowing Resilient Seed"] = {
1224738,
},
["[DNT] Fishkeeping"] = {
1224739,
},
["Sunwell Dragonhawk"] = {
1224751,
},
["Plant Primal Resilient Seed"] = {
1224758,
},
["Plant Wild Resilient Seed"] = {
1224759,
},
["Arcane Flurries"] = {
1224762,
1224763,
1224765,
},
["Oath-Breaker"] = {
1224764,
},
["King's Thrall"] = {
1224767,
1249240,
1252449,
},
["Summon Void Hole"] = {
1224768,
1224772,
},
["[DNT] Holding Pitchfork"] = {
1224769,
1224770,
},
["Void Hole Fishing"] = {
1224771,
},
["Oceanic Vortex"] = {
1224773,
1303632,
},
["Spiraling Light"] = {
1224774,
1224821,
},
["Necklace of the Devout"] = {
1224775,
},
["Subjugation Rule"] = {
1224776,
},
["[DNT] Berserker Collar"] = {
1224779,
},
["Summon Clone Ping"] = {
1224786,
},
["Conquer"] = {
1224787,
1224791,
1224794,
1224795,
1232503,
1233491,
1247142,
1247150,
},
["Nexus-King's Vigil"] = {
1224792,
1234816,
1234819,
1234948,
1250899,
},
["Whispers of Fate"] = {
1224793,
1224799,
1224808,
1224811,
1224813,
1224823,
1225215,
1228379,
1228480,
1236913,
1237187,
1240879,
1249985,
},
["Order Being Taken"] = {
1224805,
},
["Vanquish"] = {
1224812,
1224814,
1224815,
1224816,
1233492,
1233702,
},
["Maintain Summon - Lor'themar [DNT] NOT USED"] = {
1224817,
},
["Maintain Summon - Lor'themar [DNT]"] = {
1224818,
1224819,
},
["Faol's Blessing"] = {
1224826,
1228382,
1284956,
1291029,
},
["Behead"] = {
1224827,
1224828,
1224840,
1224855,
1224857,
1224858,
1224859,
1224860,
1224862,
1224864,
1225055,
1225056,
1225057,
1225058,
1225059,
1225060,
1228364,
1239101,
1239109,
1247216,
},
["Void-Touched Fragment"] = {
1224856,
1224916,
1224917,
1224918,
},
["Crystallized[NOT USED]"] = {
1224861,
},
["Five Star Review!"] = {
1224863,
},
["Fatebound"] = {
1224865,
1225003,
1228380,
1245141,
},
["Fractal Images"] = {
1224867,
1225099,
1227760,
},
["Splinters of Fate"] = {
1224868,
1237184,
},
["[DNT] Q01 - Stay Awhile RP Chat Bubble"] = {
1224869,
},
["Soulbreaker's Sigil"] = {
1224870,
1225149,
1225151,
},
["Carry Wood VFX [TEMP]"] = {
1224871,
1224873,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead06)"] = {
1224872,
},
["Phase Diving Puzzle - Start"] = {
1224875,
},
["Lightfused Herbs"] = {
1224877,
},
["Primal Herbs"] = {
1224878,
},
["Wild Herbs"] = {
1224879,
},
["Void Herbs"] = {
1224880,
},
["Lightfused Argentleaf"] = {
1224882,
},
["Lightfused Tranquility Bloom"] = {
1224883,
},
["Lightfused Mana Lily"] = {
1224884,
},
["Lightfused Azeroot"] = {
1224885,
},
["Lightfused Sanguithorn"] = {
1224886,
},
["Primal Argentleaf"] = {
1224887,
},
["Primal Tranquility Bloom"] = {
1224888,
},
["Primal Mana Lily"] = {
1224889,
},
["Primal Azeroot"] = {
1224890,
},
["Primal Sanguithorn"] = {
1224891,
},
["Wild Argentleaf"] = {
1224892,
},
["Wild Tranquility Bloom"] = {
1224893,
},
["Wild Mana Lily"] = {
1224894,
},
["Wild Azeroot"] = {
1224895,
},
["Wild Sanguithorn"] = {
1224896,
},
["Voidbound Argentleaf"] = {
1224897,
},
["Voidbound Tranquility Bloom"] = {
1224898,
},
["Voidbound Mana Lily"] = {
1224899,
},
["Voidbound Azeroot"] = {
1224900,
},
["Voidbound Sanguithorn"] = {
1224901,
},
["Arathor Minister's Receptacle"] = {
1224902,
},
["Suppression Zone"] = {
1224903,
1224992,
1225015,
1250098,
1250105,
},
["Invoke the Oath"] = {
1224906,
},
["Chopping Wood VFX [TEMP]"] = {
1224908,
1224909,
},
["Carry Crate [DNT]"] = {
1224912,
1253477,
},
["Arcing Mana"] = {
1224913,
1224977,
1224980,
1225106,
1249800,
1249801,
1249803,
1249806,
},
["Sharpen Weapon [DNT]"] = {
1224914,
},
["[DNT] Umbric Struggling"] = {
1224954,
},
["[DNT] Torentia Wounded"] = {
1224955,
},
["[DNT] Carry Guts Bucket"] = {
1224956,
},
["[DNT] Carry Empty Bucket"] = {
1224958,
},
["[DNT] Severum Key Consume Override"] = {
1224966,
},
["Cosmic Flight"] = {
1224969,
1224971,
1224975,
},
["Fancy Coffee"] = {
1224976,
},
["Q11a - Quest Interaction Teleport Visual - Fragrant Dreaming Glory [DNT]"] = {
1224997,
},
["Command Drake"] = {
1225009,
},
["Command: Behead"] = {
1225010,
1234904,
},
["Ethereal Shards"] = {
1225011,
1225028,
1225054,
1225078,
1225107,
1270352,
},
["Command: Besiege"] = {
1225016,
},
["Heaving Heroics"] = {
1225018,
},
["[DNT] Severum's Hunger"] = {
1225019,
1225021,
},
["Purging Flash"] = {
1225025,
},
["Tribute"] = {
1225027,
1225035,
1225036,
1225037,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Exit"] = {
1225029,
},
["[DNT] Root Spell"] = {
1225071,
},
["Lesser Rune of Twilight Devastation"] = {
1225074,
},
["[DNT] Feign Death"] = {
1225075,
1304089,
1308028,
},
["Portal to the Oasis"] = {
1225104,
},
["DNT  Podium Vehicle Rec"] = {
1225111,
},
["Energizing Jolt"] = {
1225113,
1225125,
},
["Stasis Mine"] = {
1225116,
1225136,
1225142,
},
["Guardian: Arator (DNT)"] = {
1225122,
1226344,
},
["Arator"] = {
1225123,
1226345,
},
["Malefic Excerpt"] = {
1225126,
1226727,
1226728,
1226729,
1227578,
1227584,
1227585,
},
["Overload Lightfused Herb"] = {
1225128,
},
["[DNT] Exit Vehicle - Voluntary"] = {
1225129,
},
["[DNT] Exit Vehicle"] = {
1225134,
1253610,
},
["Overload Primal Herb"] = {
1225137,
},
["Healing Heave"] = {
1225138,
},
["Overload Voidbound Herb"] = {
1225144,
},
["Overload Wild Herb"] = {
1225150,
},
["Stomp on Vial"] = {
1225152,
},
["[DNT] AreaTrigger"] = {
1225158,
1285141,
1285471,
1294523,
1295979,
},
["[DNT] Vehicle Ejected AreaTrigger Check"] = {
1225161,
},
["Ceremonial Dagger"] = {
1225162,
1225174,
1225175,
1225179,
},
["Anomalous Discharge"] = {
1225163,
1225166,
1225167,
1225172,
},
["Repeatable Event - Dastardly Duos - Podium - bunny"] = {
1225165,
},
["[DNT] Res Spell"] = {
1225178,
},
["Thalassian Phoenix Tail"] = {
1225182,
},
["Foundation 6 Repeatable Completed"] = {
1225188,
},
["Foundation 2 Repeatable Completed"] = {
1225189,
},
["Foundation 3 Repeatable Completed"] = {
1225190,
},
["Foundation 4 Repeatable Completed"] = {
1225191,
},
["Foundation 1 Repeatable Completed"] = {
1225192,
},
["Wave of Silence"] = {
1225193,
1225201,
1225205,
1244569,
1244570,
},
["Foundation 5 Repeatable Completed"] = {
1225194,
},
["[DNT] Heal Injured Arathi"] = {
1225195,
},
["Foundation 7 Repeatable Completed"] = {
1225197,
},
["Expulsed Soul"] = {
1225199,
1242304,
},
["[DNT] Player AreaTrigger"] = {
1225202,
},
["Mana Vent"] = {
1225209,
1225213,
1225225,
1225237,
1225524,
1225526,
1225529,
1225530,
1225533,
1225534,
1225536,
1225546,
1225547,
1225548,
1225573,
},
["Enraged Tantrum"] = {
1225210,
},
["Dread of the Unknown"] = {
1225218,
1225221,
1225226,
1225308,
1235815,
1239691,
},
["Mana Exhaust"] = {
1225219,
},
["Phase 3 Gate"] = {
1225224,
},
["Prey [DNT]"] = {
1225229,
1229225,
1231697,
},
["Excerpt on Dark Summons"] = {
1225232,
},
["Excerpt on Sacrificial Rituals"] = {
1225233,
1227565,
},
["Excerpt on Prophetic Death"] = {
1225234,
1227551,
},
["Coldflame Battlegear"] = {
1225236,
},
["Lavaborn Emerald Attire"] = {
1225238,
},
["Lavaborn Battleplate"] = {
1225239,
},
["Lavaborn Citrine Attire"] = {
1225242,
},
["Wyrmfish"] = {
1225244,
},
["Sin'dorei Swarmer"] = {
1225245,
1225259,
},
["Blood Hunter"] = {
1225246,
1225274,
},
["Twisted Tetra"] = {
1225247,
1225280,
},
["Sunwell Fish"] = {
1225248,
1225278,
},
["Lucky Loa"] = {
1225249,
1225284,
},
["Hollow Grouper"] = {
1225250,
1225267,
},
["Tender Lumifin"] = {
1225251,
1225281,
},
["Warping Wise"] = {
1225252,
1225279,
1235207,
1235208,
1235210,
},
["Fungalskin Pike"] = {
1225253,
1225276,
},
["Null Voidfish"] = {
1225254,
1225268,
},
["Shimmer Spinefish"] = {
1225255,
1225272,
},
["Wiggle Puffer"] = {
1225256,
},
["Restored Songfish"] = {
1225257,
1225277,
},
["Ominous Octopus"] = {
1225258,
1225273,
},
["Bloomtail Minnow"] = {
1225260,
1225266,
},
["Shimmersiren"] = {
1225261,
1225271,
},
["Gore Guppy"] = {
1225262,
1225275,
},
["Lynxfish"] = {
1225263,
1225270,
},
["Eversong Trout"] = {
1225264,
1225283,
},
["Root Crab"] = {
1225269,
},
["Arcane Wyrmfish"] = {
1225282,
},
["Fishing Journal - Looted - Learn - Entry"] = {
1225292,
},
["Loyal Customer"] = {
1225298,
1225299,
1225300,
},
["Fast Food"] = {
1225301,
1225543,
},
["[DNT] Challenge Torentia Area Trigger"] = {
1225302,
},
["Cosmic Leap"] = {
1225305,
},
["Void Charge Knockback"] = {
1225307,
},
["Stable Anomaly"] = {
1225309,
1225569,
},
["Entropic Consumption NOT USED"] = {
1225311,
},
["Amassing Voidlust"] = {
1225312,
},
["Galactic Smash"] = {
1225315,
1225316,
1225317,
1225319,
1225321,
1225331,
1225631,
1226601,
1226602,
1226640,
1226647,
1226648,
1234817,
1234824,
1234896,
1248128,
1248132,
1248210,
},
["Bolstered Volatility"] = {
1225318,
},
["[DNT] Webbed State"] = {
1225320,
},
["Eversong Woods"] = {
1225322,
},
["[DNT] Remove Web"] = {
1225324,
},
["Zul'Aman"] = {
1225335,
},
["Voidstorm"] = {
1225336,
1226380,
1227729,
1259263,
1259408,
1263767,
},
["Harandar"] = {
1225337,
},
["Midnight Anglin'"] = {
1225340,
},
["Refulgent Copper"] = {
1225343,
},
["Arator's Protection"] = {
1225346,
1225401,
1225403,
1225446,
1231211,
1238155,
1260770,
},
["Umbral Tin"] = {
1225347,
},
["Brilliant Silver"] = {
1225348,
},
["Rich Refulgent Copper"] = {
1225349,
},
["Refulgent Copper Seam"] = {
1225350,
},
["Lightfused Refulgent Copper"] = {
1225351,
},
["Voidbound Refulgent Copper"] = {
1225352,
},
["Wild Refulgent Copper"] = {
1225353,
},
["Primal Refulgent Copper"] = {
1225354,
},
["Rich Brilliant Silver"] = {
1225355,
},
["[DNT] Beam Finished"] = {
1225356,
},
["Brilliant Silver Seam"] = {
1225357,
},
["Lightfused Brilliant Silver"] = {
1225359,
},
["Primal Brilliant Silver"] = {
1225361,
},
["Voidbound Brilliant Silver"] = {
1225362,
},
["Wild Brilliant Silver"] = {
1225363,
},
["Rich Umbral Tin"] = {
1225365,
},
["Umbral Tin Seam"] = {
1225366,
},
["Lightfused Umbral Tin"] = {
1225367,
},
["Wild Umbral Tin"] = {
1225368,
},
["Primal Umbral Tin"] = {
1225369,
},
["Voidbound Umbral Tin"] = {
1225370,
},
["Grabbing Web"] = {
1225375,
},
["Shadecaster Projection"] = {
1225380,
},
["Arator's Watch"] = {
1225383,
},
["Arator Proc Aura"] = {
1225384,
},
["Under Repair"] = {
1225386,
},
["[DNT] Kill Arena Combatant"] = {
1225388,
},
["Exploit Area Trigger Damage"] = {
1225391,
},
["Overload Infused Deposit"] = {
1225392,
},
["Choose Zone"] = {
1225400,
},
["Reclaim Fate"] = {
1225404,
1225440,
1225450,
1226848,
},
["Phase Warp"] = {
1225406,
1225408,
1225496,
1227884,
1228246,
1228251,
1228252,
1230338,
1232328,
1232524,
1232527,
1232528,
1232680,
1235068,
1242219,
1242221,
1242226,
1242374,
1242375,
1242377,
1242401,
1244116,
1247214,
1247601,
1250559,
1251629,
1251834,
1262124,
1278246,
},
["Fate's Aegis"] = {
1225407,
1229040,
},
["Cancel Stun [DNT]"] = {
1225410,
},
["Follow Trail 01 (DNT)"] = {
1225421,
},
["Cancel Scene 01 (DNT)"] = {
1225422,
1305203,
1310619,
},
["Prey Trail [DNT]"] = {
1225424,
1289353,
},
["Guardian: Orweyna (DNT)"] = {
1225426,
1225608,
},
["Orweyna"] = {
1225427,
1225606,
1226320,
},
["Start Q08 (DNT)"] = {
1225431,
},
["Cancel Guardian (DNT)"] = {
1225432,
1225609,
1294104,
},
["Abandon Q08 (DNT)"] = {
1225433,
},
["Boss Skirt Knockback Visual"] = {
1225437,
},
["Boss Skirt Knockback"] = {
1225441,
},
["RP Chat Bubble on Alleria [DNT]"] = {
1225463,
},
["Burning Holy Fire"] = {
1225466,
1265839,
},
["[DNT] Create Note"] = {
1225480,
},
["[DNT] Summon Rats"] = {
1225507,
1227134,
},
["Open Neighborhood Charter"] = {
1225512,
},
["Interact  (Summon Saddle Ready Hawkstrider)"] = {
1225514,
},
["[DNT] Gallagio Loyalty Rewards Renown Unlock"] = {
1225515,
},
["Wreckless Experimentation"] = {
1225518,
},
["Black Blood Puddles"] = {
1225520,
},
["<DNT> Mark Optionals Complete"] = {
1225528,
},
["<DNT> Wrong Choice"] = {
1225531,
},
["[DNT] Cosmetic Fire Ghost"] = {
1225532,
1268812,
},
["The Light's Mercy"] = {
1225535,
},
["<DNT> Take Increased Damage from Caster"] = {
1225539,
},
["Consuming Nalorakk's Totem"] = {
1225541,
},
["Nalorakk's Fury"] = {
1225545,
},
["Aid of the Loa"] = {
1225549,
1226000,
1226011,
},
["[DNT] TLS: Betrayal"] = {
1225552,
},
["[DNT] TLS: Betrayal - Delay"] = {
1225553,
},
["Cashing Out"] = {
1225559,
},
["Botanist Bee on Head"] = {
1225564,
},
["Severed Void"] = {
1225570,
},
["[DNT] Empower Arator Visual"] = {
1225571,
},
["Vision Walk"] = {
1225572,
1233096,
1233432,
1233433,
1246035,
1246089,
1246139,
1248617,
1251530,
1251777,
1264436,
1264438,
1264606,
1280882,
},
["Gift of Aln'hara"] = {
1225578,
1225579,
1225580,
1225664,
1238438,
1238445,
},
["Soul Calling"] = {
1225582,
1235213,
},
["Body Image"] = {
1225585,
1264625,
},
["Cast After Teleport Broker VFX [DNT]"] = {
1225588,
},
["Column A Marker"] = {
1225594,
},
["11.2 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
1225596,
},
["11.2 Renown - Delves - Purchaseable Rare Delve Key - 2"] = {
1225597,
},
["Abyss Angler"] = {
1225598,
1253064,
1256189,
1281946,
1294525,
1294534,
},
["Despawn Body"] = {
1225599,
1233095,
1264612,
},
["Maintain Summon - Arator [DNT]"] = {
1225602,
1225604,
1227112,
1254253,
1254254,
},
["Breath Meter - Passive Loss"] = {
1225603,
},
["Lightbloom Corruption"] = {
1225605,
},
["Breath Meter - 0%"] = {
1225610,
},
["[DNT] Slash Combo One - Range Check"] = {
1225612,
},
["Exhaust Beam"] = {
1225613,
1225617,
1225627,
1225630,
1225639,
1225657,
1225698,
1233186,
},
["Diver - CANCEL ALL"] = {
1225614,
},
["Soulfire Convergence"] = {
1225616,
1225623,
1225624,
1225626,
1225629,
1235120,
1249065,
1249068,
},
["World in Twilight"] = {
1225634,
1249203,
1249213,
1249216,
1249217,
1249234,
1249235,
},
["Pyre Visual"] = {
1225637,
1225661,
1225746,
1225747,
1225749,
},
["Sovereign Dark"] = {
1225642,
},
["Ready to Rumble"] = {
1225643,
1225653,
},
["Twilight Spikes"] = {
1225645,
1239878,
1239879,
1239880,
1239888,
1239889,
1239892,
1239896,
1239897,
1239899,
1239900,
1239908,
1239910,
1239912,
1239953,
1239955,
1239956,
1239960,
1239962,
1239964,
1239965,
1251213,
1263130,
1263131,
1263136,
1263148,
1263149,
},
["Enraged Shattering"] = {
1225673,
},
["Prohibition"] = {
1225675,
},
["Ruutani"] = {
1225678,
},
["[DNT] Area - Eversong Woods - Summon Orweyna"] = {
1225680,
},
["Primal Vines"] = {
1225681,
},
["Column B Marker"] = {
1225682,
},
["Active A1 [DNT]"] = {
1225683,
},
["[DNT]Savage Mauling"] = {
1225685,
},
["Column C Marker"] = {
1225686,
},
["Column D Marker"] = {
1225687,
},
["Column E Marker"] = {
1225688,
},
["Column F Marker"] = {
1225689,
},
["Active A2 [DNT]"] = {
1225691,
},
["Cancel Everything and Active Puzzle Auras [DNT]"] = {
1225697,
1291175,
},
["[DNT] BOSS 01 Aura"] = {
1225703,
1301815,
},
["Kill Credit - Match A [DNT]"] = {
1225705,
1225706,
},
["Active B1 [DNT]"] = {
1225708,
},
["Active B2 [DNT]"] = {
1225709,
},
["Kill Credit - Match B [DNT]"] = {
1225710,
1225711,
},
["Active C1 [DNT]"] = {
1225713,
},
["Active D1 [DNT]"] = {
1225714,
},
["Send Event and Clean Up [DNT]"] = {
1225715,
1225727,
1225729,
1225730,
1225733,
1225801,
1225803,
1225805,
},
["[DNT] Slash Combo Two  - Range Check"] = {
1225716,
1225717,
},
["Temporarily Stumped"] = {
1225718,
},
["Kill Credit - Match C [DNT]"] = {
1225723,
1225731,
},
["Kill Credit - Match D [DNT]"] = {
1225724,
1225732,
},
["Active D2 [DNT]"] = {
1225725,
},
["Active C2 [DNT]"] = {
1225726,
},
["[DNT] Deer Sleep + Create Advert channel"] = {
1225735,
},
["[DNT] Carry Empty Slop Bucket"] = {
1225737,
},
["[DNT] Turtle Sleep + Create Advert channel"] = {
1225739,
},
["[DNT] Discharge"] = {
1225741,
},
["Start Dive"] = {
1225742,
1225743,
1256208,
},
["Teleport Back to Play Area [prototype]"] = {
1225748,
},
["Open Eye of Sethraliss"] = {
1225750,
1310696,
1310700,
1310701,
},
["[DNT] Material Node - Spawn Visual"] = {
1225751,
1242445,
1242682,
1243515,
1252073,
},
["Engine: Controlled Cruiser"] = {
1225753,
},
["[DNT] Player Close Ping"] = {
1225755,
},
["Skinning - Despawn Ping"] = {
1225757,
},
["[DNT] Delete Neighborhood Charter"] = {
1225765,
},
["Chihuahua Summon - Set Display"] = {
1225768,
},
["Locus of Shadow"] = {
1225793,
},
["[DNT] Random Void Beam Periodic"] = {
1225797,
},
["[DNT] Random Void Beam"] = {
1225798,
},
["Accessibility Vehicle [DNT]"] = {
1225800,
},
["Placeholder Scrolling Text RTC"] = {
1225804,
1294190,
},
["Cash Back"] = {
1225809,
},
["Update Phase Shift and Update Interaction [DNT]"] = {
1225812,
},
["Empower Eye"] = {
1225813,
},
["Clue Missile [DNT]"] = {
1225814,
},
["Overload Primal Deposits"] = {
1225817,
},
["Overload Lightfused Deposits"] = {
1225818,
},
["Overload Wild Deposits"] = {
1225819,
},
["Overload Voidbound Deposits"] = {
1225820,
},
["Kill Credit - puzzle solved [DNT]"] = {
1225824,
},
["Lightbloom Energy"] = {
1225830,
},
["[DNT] Stay A while - AVL Begin"] = {
1225833,
},
["Add Decor 669 To Storage"] = {
1225837,
},
["Add Decor 670 To Storage"] = {
1225838,
},
["Add Decor 671 To Storage"] = {
1225839,
},
["Add Decor 672 To Storage"] = {
1225840,
},
["Potion of Invulnerability"] = {
1225843,
1296728,
1331903,
},
["Pulling Feeling"] = {
1225844,
},
["[DNT] Hologram Aura - Transform - Crypt Lord"] = {
1225847,
},
["[DNT] Hologram Aura - Transform - Evolved"] = {
1225849,
},
["[DNT] Hologram Aura - Transform - Thaed"] = {
1225850,
},
["[DNT] Hologram Aura - Transform - Mylton"] = {
1225851,
},
["[DNT] Scale Down"] = {
1225854,
},
["Soul Teather"] = {
1225859,
},
["[DNT] Cover Spell - Object"] = {
1225861,
},
["[DNT] Cover Spell - Hologram"] = {
1225862,
},
["Create Conversation + Send Game Event [DNT]"] = {
1225868,
1227568,
1227623,
},
["[DNT] Phase Transition Darkness"] = {
1225872,
},
["Greater Rune of the Echoing Void"] = {
1225873,
},
["Purple Murloc Disguise"] = {
1225877,
},
["[DNT] Hologram Aura - Transform - Crypt Lord - Despawn"] = {
1225882,
},
["Red Fox Disguise"] = {
1225884,
},
["[DNT] Hologram Aura - Transform - Evolved - Despawn"] = {
1225885,
},
["Blue Shark Disguise"] = {
1225888,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn"] = {
1225890,
},
["[DNT] Hologram Aura - Transform - Shrink Despawn - Impact"] = {
1225891,
},
["[DNT] Phase Transition Meteor"] = {
1225893,
1225905,
},
["Eradicate the Weak"] = {
1225895,
1277402,
},
["Void-Tempered Scales"] = {
1225897,
},
["Void-Tempered Leather"] = {
1225901,
},
["Void-Tempered Hide"] = {
1225902,
},
["Void-Tempered Plating"] = {
1225903,
},
["Fine Void-Tempered Hide"] = {
1225908,
},
["[DNT] Challenge Mode"] = {
1225909,
1225910,
},
["[DNT] Cancel Challenge Mode"] = {
1225912,
1225913,
},
["[DNT] Give Challenge Mode Credit"] = {
1225915,
1225916,
},
["Arcane Technomancy"] = {
1225918,
},
["[DNT] 12.0 Z4 - Local 01 - Matrean eats meat (DAS)"] = {
1225936,
},
["Empty Battery"] = {
1225937,
1225973,
},
["Lightbloom Diffuser"] = {
1225939,
},
["Primal Diffuser"] = {
1225940,
},
["Wild Diffuser"] = {
1225941,
},
["Void Diffuser"] = {
1225942,
},
["Majestic Eversong Lure"] = {
1225943,
1226226,
},
["Majestic Zul'Aman Lure"] = {
1225944,
1226227,
},
["Majestic Harandar Lure"] = {
1225945,
1226228,
},
["Majestic Voidstorm Lure"] = {
1225946,
1226229,
},
["Quest Launch: Eversong"] = {
1225947,
},
["Grand Beast Lure"] = {
1225948,
1226230,
},
["Righteous Wrath"] = {
1225949,
1253060,
},
["Transport Battery"] = {
1225953,
1225986,
1225991,
1225993,
1225997,
1225998,
1226003,
1226036,
1226050,
},
["Quest Launch: Zul'Aman"] = {
1225957,
},
["Quest Launch: Harandar"] = {
1225958,
},
["[DNT] Kid Reading Map"] = {
1225959,
},
["Quest Launch: Voidstorm"] = {
1225963,
},
["Quest Launch: Arator"] = {
1225964,
},
["Arcing Translocation"] = {
1225966,
},
["Devouring Goo"] = {
1225974,
1252058,
1303526,
},
["[DNT] Teleport: Dalaran"] = {
1225977,
},
["Protection of the Bronze"] = {
1225990,
},
["Halazzi's Camoflauge"] = {
1225999,
},
["Jan'alai's Flame"] = {
1226010,
1235180,
1235507,
},
["Starkiller Swing"] = {
1226018,
1226024,
1226025,
1226347,
1226360,
1226442,
1226449,
1249037,
},
["[DNT] Face Terminas"] = {
1226020,
},
["Starkiller Nova"] = {
1226042,
},
["[DNT] Summon Swiftsting"] = {
1226043,
},
["[DNT] Entry - Player Choice, Basic Run"] = {
1226047,
1242575,
1242683,
1243529,
1294022,
},
["[DNT] Entry - Player Choice, Abundant Run"] = {
1226049,
1242577,
1242684,
1243530,
},
["[DNT] Entry - Player Choice"] = {
1226051,
1242579,
1242685,
1243527,
},
["Despawn Lassoed Rays"] = {
1226052,
1226054,
},
["[DNT] Entry - Player Choice, Door Open"] = {
1226056,
1242573,
1242686,
1243528,
},
["[DNT] Phase Transition Begin - Teleport"] = {
1226059,
},
["Septarian Nodule"] = {
1226062,
},
["Warped Bite"] = {
1226064,
},
["Rich Deposits"] = {
1226065,
},
["Seam Deposits"] = {
1226066,
},
["Invite Menu [DNT]"] = {
1226067,
},
["Lightfused Deposits"] = {
1226068,
},
["Wild Deposits"] = {
1226069,
},
["Primal Deposits"] = {
1226070,
},
["Voidbound Deposits"] = {
1226072,
},
["Arcane Timepiece"] = {
1226081,
},
["Volatile Crystal Nexus"] = {
1226088,
},
["Crystal Nexus"] = {
1226089,
},
["Ritual Cast [DNT]"] = {
1226090,
},
["[DNT] Fire: Medium"] = {
1226094,
},
["[DNT] Fire: BIG"] = {
1226099,
},
["[DNT] Fire: HUGE"] = {
1226100,
},
["Void Empowerment Beam [DNT]"] = {
1226102,
},
["Pulverizing Shockwave"] = {
1226104,
},
["Gift of Sethraliss"] = {
1226131,
},
["Send Event, conditioned [DNT] TO DEPRECATE"] = {
1226142,
1226374,
1227601,
1227611,
1227613,
},
["Chrono Corsair"] = {
1226144,
},
["Activate Collector"] = {
1226152,
1231570,
},
["Reset Collector and Manaforge"] = {
1226153,
1252435,
1254780,
},
["[DNT] Berserker Faction Override"] = {
1226155,
},
["[DNT] AOE Taunt - Periodic"] = {
1226156,
},
["Lucky Loa Lure"] = {
1226157,
1235312,
1237964,
},
["Amani Angler's Ward"] = {
1226159,
1237919,
1237920,
},
["Blood Hunter Lure"] = {
1226160,
1235486,
1237974,
},
["Ominous Octopus Lure"] = {
1226161,
1237965,
},
["[DNT] Torentia Key Consume Override"] = {
1226162,
},
["Maintain Summon - Halduron [DNT]"] = {
1226163,
1226164,
},
["Farstrider Rations"] = {
1226166,
},
["Quel'dorei Medley"] = {
1226168,
1259657,
},
["Blooming Feast"] = {
1226169,
1237104,
1259656,
},
["Champion's Bento"] = {
1226170,
},
["Royal Roast"] = {
1226171,
},
["Braised Blood Hunter"] = {
1226172,
},
["Crimson Calamari"] = {
1226173,
},
["Tasty Smoked Tetra"] = {
1226174,
},
["Harandar Celebration"] = {
1226175,
1259658,
},
["Buttered Root Crab"] = {
1226176,
},
["Glitter Skewers"] = {
1226177,
},
["Null and Void Plate"] = {
1226178,
},
["Sun-Seared Lumifin"] = {
1226179,
},
["Void-Kissed Fish Rolls"] = {
1226180,
},
["Warped Wise Wings"] = {
1226181,
},
["Fel-Kissed Filet"] = {
1226182,
},
["Arcano Cutlets"] = {
1226183,
},
["Twilight Angler's Medley"] = {
1226184,
},
["Spellfire Filet"] = {
1226185,
},
["Wise Tails"] = {
1226186,
},
["Fried Bloomtail"] = {
1226187,
},
["Eversong Pudding"] = {
1226188,
},
["Sunwell Delight"] = {
1226189,
},
["Felberry Figs"] = {
1226190,
},
["Hearthflame Supper"] = {
1226191,
},
["Bloodthistle-Wrapped Cutlets"] = {
1226192,
},
["Mana Lily Tea"] = {
1226193,
},
["Argentleaf Tea"] = {
1226194,
},
["Sanguithorn Tea"] = {
1226195,
},
["Tranquility Bloom Tea"] = {
1226196,
},
["Azeroot Tea"] = {
1226197,
},
["Bloom Skewers"] = {
1226198,
},
["Mana-Infused Stew"] = {
1226199,
},
["Spiced Biscuits"] = {
1226200,
},
["Silvermoon Standard"] = {
1226201,
},
["Forager's Medley"] = {
1226202,
},
["Quick Sandwich"] = {
1226203,
},
["Portable Snack"] = {
1226204,
},
["Infinity Blades"] = {
1226216,
1227671,
1227672,
1227675,
1227677,
1258746,
},
["Awakening Runes"] = {
1226222,
1226231,
1226233,
1226245,
1226249,
1226252,
1227667,
1227750,
1230925,
},
["Capture!"] = {
1226225,
1271084,
},
["Cosmic Infuser"] = {
1226232,
1242255,
1242261,
1258761,
},
["Summon Eversong Majestic Beast"] = {
1226234,
},
["Summon Zul'Aman Majestic Beast"] = {
1226235,
},
["Summon Harandar Majestic Beast"] = {
1226236,
},
["Summon Voidstorm Majestic Beast"] = {
1226237,
},
["Summon Grand Beast"] = {
1226238,
},
["<DNT> Conversation 1 Kill Credit"] = {
1226239,
},
["<DNT> Conversation 2 Kill Credit"] = {
1226240,
},
["<DNT> Conversation 3 Kill Credit"] = {
1226241,
},
["Miss!"] = {
1226243,
},
["Light Zealotry"] = {
1226256,
},
["Freshly Wrapped"] = {
1226266,
},
["Port to Staging Area (visual on self)"] = {
1226268,
},
["Play RTC: ETV [DNT]"] = {
1226271,
1239539,
},
["Play RTC: LTV [DNT]"] = {
1226273,
1239612,
},
["Play RTC: DTV [DNT]"] = {
1226274,
},
["[DNT] Force Amani Faction - Hostile"] = {
1226275,
},
["Battle for Azeroth Timewalking Marker"] = {
1226276,
},
["Entropic Howl"] = {
1226277,
1270279,
},
["[DNT] Phase Transition Begin - Screen Fade -> Teleport"] = {
1226279,
},
["[DNT] Cosmetic - Amani Wagon Beast Reigns"] = {
1226283,
1256041,
1269207,
},
["Dreadful Command"] = {
1226285,
1226287,
},
["Enter Portal"] = {
1226293,
1226639,
1226642,
1226702,
1226706,
1226708,
},
["Summoning Bark"] = {
1226294,
1226295,
1226297,
1226301,
1226302,
1226307,
1226329,
},
["Devouring Runt"] = {
1226298,
},
["Consumptor"] = {
1226299,
},
["Thrrrdgl"] = {
1226305,
},
["Evoke Spirit"] = {
1226308,
1248700,
},
["Infusion Tether"] = {
1226311,
1226312,
1226314,
1226315,
1230505,
1237173,
1237891,
1238197,
1238751,
1238923,
1239800,
1243776,
},
["Netherstrand Longbow"] = {
1226316,
1242279,
1242281,
1242285,
1258844,
},
["Living Silk"] = {
1226318,
1226322,
1226366,
},
["Wave Event: Orweyna (DNT)"] = {
1226319,
},
["Arcane Ichor"] = {
1226321,
1235797,
1243771,
1245318,
},
["Titanic Vision"] = {
1226323,
1226328,
1226338,
},
["Cancel Summon (DNT)"] = {
1226325,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms (DAS)"] = {
1226327,
},
["Titanic Attunement"] = {
1226333,
1226348,
},
["Spinning Death"] = {
1226339,
1226587,
1226605,
1226610,
1226641,
},
["Staff of Disintegration"] = {
1226342,
1227632,
1227636,
1227638,
1258836,
},
["Warp Slicer"] = {
1226351,
1241326,
1241328,
1241335,
1241341,
1258935,
},
["Commendation of the Order of Embers"] = {
1226352,
},
["Commendation of Proudmoore Admiralty"] = {
1226353,
},
["Commendation of Storm's Wake"] = {
1226356,
},
["Commendation of the 7th Legion"] = {
1226361,
},
["Twilight Scar"] = {
1226362,
1226363,
},
["[DNT] Create Arena"] = {
1226370,
},
["Tether Break Trigger [DNT]"] = {
1226376,
},
["Commendation of the Waveblade Ankoan"] = {
1226379,
},
["(DNT) Kill Credit"] = {
1226382,
},
["Dark Orbit"] = {
1226384,
},
["Collector Activated"] = {
1226386,
},
["Errant Zap"] = {
1226389,
1226398,
1237734,
1239139,
1244109,
},
["Commendation of Talanji's Expedition"] = {
1226390,
},
["Commendation of the Voldunai"] = {
1226391,
},
["Commendation of the Honorbound"] = {
1226392,
},
["Overinfusion Burst"] = {
1226394,
1226395,
1236759,
1248318,
1250175,
},
["Magister - Common A [DNT]"] = {
1226397,
},
["Commendation of the Zandalari Empire"] = {
1226399,
},
["Commendation of the Unshackled"] = {
1226400,
},
["Mass Binding"] = {
1226401,
1226427,
1226437,
1241901,
1241904,
1241905,
1241906,
1241910,
1241915,
1241918,
1241927,
1245489,
1254484,
1254487,
1254488,
1254489,
1254490,
},
["Commendation of the Champions of Azeroth"] = {
1226403,
},
["Sovereign Image"] = {
1226404,
},
["Commendation of the Tortollan Seekers"] = {
1226405,
},
["Commendation of the Rustbolt Resistance"] = {
1226410,
},
["[DNT]Cancel Astral Timepiece Aura"] = {
1226411,
},
["Ada the Sweetest"] = {
1226412,
},
["Starshattered"] = {
1226413,
1226417,
1226418,
1226420,
},
["Commendation of the Uldum Accord"] = {
1226419,
},
["Radiant Imperial Lynx"] = {
1226421,
},
["[DNT] Hover Cosmetic"] = {
1226425,
},
["Energy Controller 1 [DNT]"] = {
1226428,
},
["Null Rupture"] = {
1226441,
1226443,
1227209,
},
["Wounded Fate"] = {
1226444,
},
["Echoing Aegis"] = {
1226445,
1226505,
},
["Aspect of Scales"] = {
1226448,
},
["Aspect of Fangs"] = {
1226450,
},
["Malefic Empowerment"] = {
1226469,
},
["Collect Moon-Blessed Storage Crate"] = {
1226470,
},
["Add Decor 674 To Storage"] = {
1226471,
},
["Collect Cenarion Privacy Screen"] = {
1226472,
},
["Collect Deluxe Val'sharah Bed"] = {
1226473,
},
["Collect Cenarion Rectangular Rug"] = {
1226474,
},
["[DNT] [AUTOGEN] Collect Cenarion Round Rug - do not use - new asset"] = {
1226475,
},
["Collect Kaldorei Desk"] = {
1226476,
},
["Soul Reunion"] = {
1226478,
1235769,
1243479,
1245957,
},
["Path of the Full House"] = {
1226482,
},
["Ritual Disrupted"] = {
1226492,
},
["Shard of Naaru"] = {
1226494,
},
["[DNT] Void Teleport In"] = {
1226506,
1266670,
},
["Spring Harvesthog"] = {
1226511,
},
["Holy Empowered Zone"] = {
1226512,
},
["Earthcrawl Mines"] = {
1226516,
1226573,
},
["Enchanted Woodland Wanderer"] = {
1226531,
},
["Winter Harvesthog"] = {
1226532,
},
["Autumn Harvesthog"] = {
1226533,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Enable"] = {
1226535,
},
["11.1.5 Repeatable Events - Dastardly Duos - Bots - Disable"] = {
1226536,
},
["Hide Location"] = {
1226541,
},
["The Dread Pit"] = {
1226542,
1226579,
},
["Skittering Breach"] = {
1226543,
1226577,
},
["Spiral Weave"] = {
1226544,
1226583,
},
["The Underkeep"] = {
1226545,
1226570,
},
["Fungal Folly"] = {
1226546,
1226571,
},
["Mycomancer Caverns"] = {
1226547,
1226575,
},
["Kriegval's Rest"] = {
1226548,
1226572,
},
["The Waterworks"] = {
1226549,
1226578,
},
["The Sinkhole"] = {
1226550,
1226576,
},
["Tak-Rethan"] = {
1226551,
1226582,
},
["Nightfall Sanctum"] = {
1226552,
1226568,
},
["Sidestreet Sluice"] = {
1226553,
1226588,
},
["Excavation Site 9"] = {
1226555,
1226584,
},
["Hide in Grass"] = {
1226556,
},
["Archival Assault"] = {
1226558,
1226599,
},
["Ethereal Picture Mode"] = {
1226559,
},
["Ethereal S.E.L.F.I.E"] = {
1226561,
},
["Hiding in Grass"] = {
1226564,
},
["Cancel Aura: Phase Diving"] = {
1226581,
1243146,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q6 Complete"] = {
1226592,
},
["Shul'ka Puff Of Smoke"] = {
1226604,
},
["Detector Reaction"] = {
1226622,
},
["Cosmic Fragment"] = {
1226656,
},
["[DNT] Tracking Data Flag: G-99 Breakneck Upgrade"] = {
1226661,
},
["Incontinental Hot Sauce"] = {
1226665,
1226666,
1226667,
1226668,
},
["Cartel Jumper Cables"] = {
1226675,
1226676,
1226677,
1226678,
1226679,
1235399,
1235400,
},
["Create Rewards Card [DNT]"] = {
1226681,
},
["Within the Flames"] = {
1226693,
1267045,
},
["[DNT] Boss Jump"] = {
1226698,
1226707,
},
["Anti-gravity"] = {
1226703,
},
["Anti-gravity Area Trigger (DNT)"] = {
1226704,
},
["Sustain the Sunwell"] = {
1226712,
1226715,
1235787,
1235788,
1243066,
1245717,
1245732,
1264510,
1264511,
1264542,
},
["Summon Glowstipe"] = {
1226714,
},
["Periodic Shadow Missile"] = {
1226717,
},
["Silken Snare"] = {
1226721,
},
["[DNT] Void Bait Boss Emote"] = {
1226723,
},
["Arcane Override"] = {
1226724,
1242151,
},
["[DNT] Lock Conversation Ping"] = {
1226732,
},
["Portal Guardian"] = {
1226733,
},
["Soul-Scribe- Dead"] = {
1226736,
},
["Coldflame Cormaera"] = {
1226740,
},
["Weechi"] = {
1226743,
},
["[DNT] Exit Vehicle - Involuntary"] = {
1226748,
},
["Hallowed Tome"] = {
1226749,
1226754,
1226755,
1226756,
1226757,
},
["Flame's Warmth"] = {
1226753,
},
["Repeatable Events - Dastardly Duos - Reward Chest - Already Opened"] = {
1226759,
},
["Prophet's Great Raven"] = {
1226760,
},
["Repeatable Event - Dastardly Duos - Port to Camp - from Dome (prompt)"] = {
1226767,
},
["[DNT] Summon Blood Elf"] = {
1226769,
1226773,
},
["[DNT] Plunderstorm Mainline Power Push Loot"] = {
1226770,
1226960,
1227135,
},
["<DNT> Play RTC"] = {
1226772,
1278121,
},
["Fleeing!"] = {
1226776,
1255678,
1255681,
},
["Titanic Gaze"] = {
1226777,
},
["[DNT] Pet Detection"] = {
1226784,
},
["Entropic Terror"] = {
1226788,
},
["Touched by the Rift"] = {
1226790,
1226937,
},
["[Do not use]Astral Infusion Burst"] = {
1226817,
1226821,
1226824,
1228441,
},
["Summon Flying Mount [DNT]"] = {
1226818,
1285487,
1285492,
},
["Wey'nan's Ward"] = {
1226822,
1226835,
1226987,
1228028,
},
["Snap Lightwood Splinter"] = {
1226825,
},
["Soulrend Orb"] = {
1226827,
1241090,
},
["[DNT] End Q02a"] = {
1226828,
},
["Gemstone Shards"] = {
1226831,
},
["Mourning Melody"] = {
1226839,
},
["Restrained"] = {
1226840,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - UNUSED"] = {
1226847,
},
["Felborn Cormaera"] = {
1226851,
},
["Molten Cormaera"] = {
1226855,
},
["Lavaborn Cormaera"] = {
1226856,
},
["Nexus Recoil"] = {
1226859,
},
["Summon Leona Darkstrider"] = {
1227356,
1227357,
1258569,
1258570,
1261656,
1261657,
},
["Repeatable Event - Dastardly Duos - Rideable Vehicle - Drive (Master Key)"] = {
1226860,
},
["Primal Spellstorm"] = {
1226862,
1226867,
1226875,
1226876,
1226877,
1226908,
1230115,
},
["For Light's Hope"] = {
1226872,
1226873,
},
["Stars Collide"] = {
1226879,
},
["Private Conversation, conditioned [DNT]"] = {
1226880,
1266049,
},
["[DNT] In Scrying Area"] = {
1226885,
},
["[DNT] Leaving Scrying Area - Warning"] = {
1226886,
},
["Fading Magic"] = {
1226887,
},
["[DNT] Leaving Scrying Area - Cancel Aura"] = {
1226888,
},
["[DNT] Leaving Scrying Area - Wrapper"] = {
1226889,
},
["Add Decor 714 To Storage"] = {
1226892,
},
["Add Decor 715 To Storage"] = {
1226893,
},
["Add Decor 716 To Storage"] = {
1226894,
},
["Add Decor 717 To Storage"] = {
1226895,
},
["Add Decor 718 To Storage"] = {
1226896,
},
["Add Decor 719 To Storage"] = {
1226897,
},
["Collect Reliquary Telescope"] = {
1226898,
},
["Silk Cube"] = {
1226900,
},
["Harvesting Slice"] = {
1226903,
},
["Send Event - Quests Accepted"] = {
1226904,
},
["Untethered Space"] = {
1226906,
},
["Dimensional Shred"] = {
1226909,
1227005,
1227020,
},
["Skitter's Safety Candle"] = {
1226910,
1226914,
},
["Silk-Filled Container"] = {
1226911,
},
["Magister - Common B [DNT]"] = {
1226920,
},
["Magister - Uncommon [DNT]"] = {
1226921,
},
["Magister - Rare [DNT]"] = {
1226922,
},
["Magister - Epic [DNT]"] = {
1226923,
},
["Tier 1 + Transfer"] = {
1226925,
},
["Tier 2 + Transfer"] = {
1226926,
},
["Tier 3 + Transfer"] = {
1226927,
},
["Tier 4 + Transfer"] = {
1226928,
},
["Tier 5 + Transfer"] = {
1226929,
},
["Tier 6 + Transfer"] = {
1226930,
},
["Tier 7 + Transfer"] = {
1226932,
},
["Tier 8 + Transfer"] = {
1226933,
},
["Tier 9 + Transfer"] = {
1226934,
},
["Tier 10 + Transfer"] = {
1226935,
},
["Tier 11 + Transfer"] = {
1226936,
},
["Alndust Reacts"] = {
1226939,
},
["Lost Legends - Reaccept"] = {
1226940,
},
["Fear the Dark"] = {
1226941,
1315479,
1315587,
},
["Mister Mans"] = {
1226942,
},
["Bitter Darkness"] = {
1226943,
},
["<Phased to Combat>"] = {
1226944,
},
["Blind Madness"] = {
1226946,
},
["Opressive Darkness"] = {
1226947,
},
["Gloom Shield"] = {
1226948,
},
["<DNT> Channel Beam"] = {
1226953,
},
["Arcane Bites"] = {
1226954,
1226955,
},
["Abyssal Flare"] = {
1226962,
1226964,
1226967,
1226968,
1226979,
},
["<DNT> Play ARTC"] = {
1226966,
},
["Wrath of Void"] = {
1226976,
1226990,
1227018,
1227730,
1227783,
1231581,
1232154,
1232435,
1232436,
1232450,
1232519,
1232838,
1232885,
1237127,
1237129,
1237255,
1244976,
1244979,
1266991,
1266992,
1283772,
},
["Conversation: Setup [DNT]"] = {
1226980,
1277273,
},
["Archmage's Great Raven"] = {
1226983,
},
["Syncing"] = {
1226993,
1226996,
1227037,
},
["Under Cover of Darkness"] = {
1226995,
},
["Stop the Crusade"] = {
1227000,
1227004,
},
["[DNT] Q02ab Accept Event"] = {
1227002,
},
["Liadrin's Light"] = {
1227007,
1227009,
},
["Kareshi Sands"] = {
1227013,
},
["K'areshi Sands"] = {
1227014,
},
["Void Snare"] = {
1227026,
},
["[DNT] Q02ab Turn In Event"] = {
1227027,
},
["Dastardly Banner"] = {
1227030,
},
["Arcane Cultivation"] = {
1227031,
1231542,
1231699,
1231702,
},
["Shul'ka Event [DNT]"] = {
1227034,
},
["Voidblade Ambush"] = {
1227048,
1227049,
1227050,
1227051,
1248979,
},
["Cosmetic - Explosion [DNT]"] = {
1227053,
},
["Manifestation Beam [DNT]"] = {
1227054,
},
["Crunching"] = {
1227061,
},
["Winner's Podium"] = {
1227063,
},
["Void Covered"] = {
1227065,
1232179,
},
["Spicy Mean-Ball"] = {
1227066,
},
["[DNT] Devourer Vortex"] = {
1227068,
},
["Yolked"] = {
1227069,
1271972,
},
["Accompanied by Zul'jarra"] = {
1227071,
},
["Winner's Podium, High Score"] = {
1227073,
},
["Gain Measure: Average Item Level"] = {
1227074,
},
["<DNT> Zul'jarra Summon"] = {
1227075,
},
["Tyrannotort"] = {
1227076,
},
["Voidborn"] = {
1227078,
},
["[DNT] Cancel Sea's Bounty Aura"] = {
1227083,
},
["<DNT> Summon Zul'jarra"] = {
1227089,
},
["<DNT> Summon Zul'jin"] = {
1227090,
},
["<DNT> Summon Liadrin"] = {
1227091,
},
["<DNT> Followers"] = {
1227092,
},
["Casting from the Despoiled Notebook"] = {
1227100,
},
["Corrupt Essence"] = {
1227102,
1255438,
},
["12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Doodad Spell Visual (DAS)"] = {
1227103,
},
["[DNT] Ride Through Maisara"] = {
1227104,
1227106,
1227116,
1227125,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger (Hufton)"] = {
1227105,
},
["Halazzi's Blessing"] = {
1227122,
1250998,
},
["Sacred Flame's Ward"] = {
1227124,
},
["Add Decor 721 To Storage"] = {
1227129,
},
["Add Decor 722 To Storage"] = {
1227130,
},
["Add Decor 723 To Storage"] = {
1227131,
},
["Add Decor 724 To Storage"] = {
1227132,
},
["Add Decor 725 To Storage"] = {
1227133,
},
["Writhing Wave"] = {
1227140,
1227163,
1227226,
1227227,
},
["Runestone Event Increment"] = {
1227143,
1233493,
1233593,
1238805,
1240398,
},
["In Your Neighborhood"] = {
1227147,
},
["Void Lure"] = {
1227158,
1227174,
1235967,
},
["[DNT] Void Tug of War"] = {
1227173,
},
["Collect Wrought Iron Chandelier"] = {
1227187,
},
["Herald of Sa'bak"] = {
1227192,
},
["[DNT] Summon voidspawn"] = {
1227195,
},
["Cosmic Crash"] = {
1227197,
1227264,
1300372,
},
["Greater Rune of Infinite Stars"] = {
1227206,
},
["Senn's Shield"] = {
1227208,
1232974,
},
["Portal to Amani Hub"] = {
1227213,
},
["Ravenous Upheaval"] = {
1227221,
1227224,
1227225,
1227233,
},
["[DNT] Boss Spawn in Visual"] = {
1227222,
},
["[DNT] Despawn RP Clone"] = {
1227230,
},
["Bellamy's Shield"] = {
1227243,
},
["Leader"] = {
1227246,
},
["Phase Step"] = {
1227250,
},
["Sa'bak's Blessed"] = {
1227251,
},
["Magical Projection"] = {
1227253,
},
["[DNT] Restart Quest"] = {
1227255,
1227260,
},
["Volatile Spittle"] = {
1227259,
},
["Piercing Strand"] = {
1227261,
1227263,
1227265,
1227742,
1237212,
1237907,
1245602,
1250388,
},
["Soulfray Annihilation"] = {
1227276,
1227277,
1227279,
1240197,
1240865,
1241357,
1246539,
},
["[Do not use]Mystic Orbstorm"] = {
1227281,
1227282,
1227283,
},
["Arcanerune Infusion"] = {
1227284,
1227285,
1227329,
1237103,
},
["Faol's Shield"] = {
1227287,
1232975,
},
["Greater Rune of Gushing Wound"] = {
1227288,
},
["Greater Rune of the Twisted Appendage"] = {
1227294,
},
["Repeatable Event - Dastardly Duos - Spotlight, Angled"] = {
1227307,
},
["Greater Rune of the Void Ritual"] = {
1227311,
},
["Phase 4"] = {
1227318,
1239420,
},
["Glutted"] = {
1227319,
1227566,
},
["Phase 4 Broken Sun"] = {
1227320,
},
["Arcane Projector - Aura Required [DNT]"] = {
1227321,
},
["Arcane Projector"] = {
1227322,
1227324,
},
["Collector Deactivated"] = {
1227323,
},
["Arcane Projector - Cancel Everything [DNT]"] = {
1227325,
},
["Collector Energized"] = {
1227332,
},
["Impending Apocalypse"] = {
1227338,
1227707,
},
["Kick Up Dirt"] = {
1227341,
1227342,
},
["Frenzy Ray"] = {
1227344,
},
["Astral Cataclysm"] = {
1227347,
1227348,
1237131,
1237134,
},
["Field of Fire"] = {
1227363,
1227366,
},
["Shattershell"] = {
1227367,
1227373,
},
["Crystal Encasement"] = {
1227378,
},
["Voidspawn"] = {
1227381,
1250138,
},
["Flame's Radiance Banner"] = {
1227383,
},
["In Combat"] = {
1227387,
1227391,
1250104,
1250206,
1251217,
1251218,
1293105,
},
["[DNT] Summon Rare - Camp 002 - Rare 001"] = {
1227389,
},
["[DNT] Summon Rare - Camp 004 - Rare 002"] = {
1227396,
},
["Teleport Phase 1"] = {
1227398,
},
["[DNT] Stack of aura visual"] = {
1227399,
1227402,
1227403,
1227404,
1227405,
},
["Taunt Reset"] = {
1227407,
},
["[DNT] Summon Rare - Camp 007 - Rare 002"] = {
1227408,
},
["Gossip Ping [DNT]"] = {
1227411,
},
["Zap Filter [DNT]"] = {
1227412,
},
["Fleeting Empowerment"] = {
1227413,
1235627,
1235629,
},
["Arcane Disrupter"] = {
1227414,
1227535,
1227537,
},
["[DNT] Summon Rare - Camp 021 - Rare 002"] = {
1227415,
},
["[DNT] Summon Rare - Camp 023 - Rare 002"] = {
1227418,
},
["[DNT] Summon Rare - Camp 024 - Rare 002"] = {
1227419,
},
["Hungering Presence"] = {
1227420,
1251978,
},
["Gaze from Above"] = {
1227422,
1277434,
},
["[DNT] Xal'atath Dissolve In"] = {
1227424,
},
["[DNT] Xal'atath Dissolve Out"] = {
1227425,
1257596,
},
["Awakening Rune Tracker"] = {
1227428,
},
["Summon the Haranir [DNT]"] = {
1227445,
},
["Summon Shul'ka [DNT]"] = {
1227446,
},
["Summon Orweyna [DNT]"] = {
1227447,
},
["[DNT] Cosmetic - Invisible Channel (Always Face Target)"] = {
1227449,
},
["Busted Rune Dispenser"] = {
1227451,
},
["Win!"] = {
1227452,
},
["Win Big!"] = {
1227453,
},
["Win Bigger!"] = {
1227454,
},
["Lose!"] = {
1227455,
},
["Lose Big!"] = {
1227456,
},
["Harrower Transform"] = {
1227461,
},
["Harrower Leap"] = {
1227465,
1227467,
},
["Repeatable Event - Dastardly Duos - Firework Tank Dismount"] = {
1227473,
},
["11.2 Faction Feature - Set Level and Gear Level Boss Whisper Warning [DNT]"] = {
1227474,
},
["Awakening Ritual"] = {
1227477,
1227479,
1227668,
},
["Void Tornado"] = {
1227482,
},
["Brewing Elixir"] = {
1227497,
1232845,
1304120,
},
["Summon Khaz Algar Orphan"] = {
1227498,
},
["Harrower's Shriek"] = {
1227500,
},
["Play RTC: Shaladrassil Overrun [DNT]"] = {
1227505,
},
["Play RTC: Haranir Elders Refuse [DNT]"] = {
1227507,
},
["Empowering Pheromones"] = {
1227511,
},
["Carrying Lightwood"] = {
1227519,
},
["Shul'ka's Spikes"] = {
1227521,
},
["Amarakk's Intervention"] = {
1227523,
1227525,
},
["[DNT] Arcane Zap"] = {
1227526,
1227545,
},
["RP (DNT)"] = {
1227527,
},
["12.0 Delves - Eversong01 - Escape Rope: 2. Teleport (Hufton)"] = {
1227531,
},
["12.0 Delves - Eversong01 - Escape Rope: 1. Prompt (Hufton)"] = {
1227532,
},
["Flying Death"] = {
1227533,
1275631,
},
["Battle Ring Attacker Summon"] = {
1227536,
},
["Lightwood Javelin"] = {
1227538,
1227539,
1227588,
},
["[DNT] Arcane Ritual"] = {
1227544,
},
["Jumpcharge"] = {
1227547,
},
["Devouring Cosmos"] = {
1227555,
1227556,
1227557,
1227559,
1238843,
1238865,
1238882,
1261387,
1261388,
},
["Withering Frost"] = {
1227560,
},
["Repeatable Event - Dastardly Duos - Toy - Banner - In Dome - Threat"] = {
1227561,
1233838,
},
["Unrelenting Rage"] = {
1227563,
},
["Carry Crate Naga (Swim)"] = {
1227569,
},
["Taking Watch"] = {
1227570,
1227625,
},
["Ping Leona - Ramon'ta defeated"] = {
1227575,
},
["Plant Stomp"] = {
1227577,
},
["Gemstone Strikes"] = {
1227582,
},
["Gemstone Strike"] = {
1227586,
},
["Winter's Howl"] = {
1227587,
},
["Play Camera Grab Scene (DNT)"] = {
1227592,
1247673,
1248494,
1251459,
1261105,
1263375,
1282948,
1284011,
1285590,
1290387,
1290403,
1296181,
1296186,
1302233,
},
["Play Timeline Scene (DNT)"] = {
1227593,
1235029,
1236995,
1237116,
1239499,
1239660,
1240327,
1242625,
1246380,
1250090,
1253626,
1277832,
1282853,
1283588,
1283782,
1285653,
1286062,
1286065,
1288669,
1288670,
1288882,
1292013,
1292835,
1298771,
1306210,
1306271,
1306309,
1308080,
1311088,
1317697,
1320989,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Score (on player)"] = {
1227597,
},
["Entropic Conjunction Fun Distributor"] = {
1227604,
},
["Energy Bar [DNT]"] = {
1227605,
1309059,
},
["Nether Hardening Fun Distributor"] = {
1227607,
},
["Questionable Tentacle"] = {
1227612,
},
["[DNT] Kill Credit - Javelin Sharpened"] = {
1227614,
},
["[DNT] Legendary Cloak Talent Config"] = {
1227617,
},
["Repeatable Event - Dastardly Duos - Grant Credit - Win"] = {
1227620,
},
["Mod Scale 200-300%"] = {
1227630,
},
["[DNT] Exclude Summon"] = {
1227634,
},
["Shoo Hawkstrider"] = {
1227643,
1233791,
},
["Cosmetic - Small Explosion [DNT]"] = {
1227644,
},
["combat target: Rutaani (DNT)"] = {
1227645,
},
["Cancel combat target (DNT)"] = {
1227646,
},
["Mite Kill Credit [DNT]"] = {
1227648,
},
["Start Ritual Phase"] = {
1227649,
1227969,
},
["Shadow Dispeller"] = {
1227652,
},
["Summon Mite Big Boys [DNT]"] = {
1227653,
},
["Trigger IGC [DNT]"] = {
1227654,
},
["Summon Mite [DNT]"] = {
1227655,
},
["Readying Up"] = {
1227656,
},
["Conversation: Payoff [DNT]"] = {
1227657,
},
["Fists of the Voidlord"] = {
1227659,
1227663,
1227665,
1227864,
1243053,
1243054,
1243055,
1243056,
1243057,
1244609,
1244610,
1252103,
},
["Cosmetic - Ward [DNT]"] = {
1227664,
},
["[DNT] Q05 Power Bar"] = {
1227670,
},
["Shard Slam"] = {
1227676,
},
["Carry Crate Naga (Stand)"] = {
1227678,
},
["Carl's Culling"] = {
1227679,
1227697,
1227701,
1227937,
1227938,
},
["[DNT] Dissolve Out"] = {
1227680,
},
["Hungering Slash"] = {
1227681,
1227682,
1227685,
1239123,
1239127,
1239507,
1239519,
1239525,
1239541,
1239542,
},
["Shard Slam Blocker"] = {
1227683,
},
["[DNT] Kill Credit - Wood Chopped"] = {
1227687,
},
["Volatile Oblivion"] = {
1227688,
1227705,
1227757,
1227761,
1227763,
1227766,
1227767,
1227780,
1229334,
1229335,
1229379,
1233991,
1233993,
1234011,
1234012,
1235150,
1235152,
},
["Silken Onslaught"] = {
1227689,
},
["Entangling Roots Casting [DNT]"] = {
1227693,
},
["Backhand Target Stalker"] = {
1227698,
},
["[DNT] Kill Credit - Javelin Placed"] = {
1227706,
},
["Apply Dragonhawk Ash Oil"] = {
1227708,
1227709,
1227711,
},
["[DNT] Ethereal Arcane Cloak"] = {
1227712,
},
["Coalesce Voidwing"] = {
1227715,
1227734,
1227891,
1227897,
1227898,
},
["Add Decor 744 To Storage"] = {
1227716,
},
["[DNT] Cosmetic - Coal Visual"] = {
1227717,
},
["Greater Alndust Spawn Spell [DNT]"] = {
1227718,
},
["Spectral Form"] = {
1227721,
1229378,
},
["Applying Alndust"] = {
1227725,
},
["[DNT] Cosmetic Light"] = {
1227726,
},
["Waygate"] = {
1227727,
1227890,
1227899,
1230367,
1230806,
1230808,
1233319,
1233363,
1233373,
1234803,
1239568,
1239573,
1239576,
1239580,
1239638,
1239639,
1240107,
1240149,
1240589,
1241130,
1247095,
1247630,
1247631,
1247697,
1247700,
1247704,
1247706,
1247707,
1247708,
1249898,
1249899,
1249900,
1249901,
1249902,
1250249,
1250250,
1251035,
1300340,
1301301,
1301630,
1301632,
},
["Conversation Aura: Talk/Salute [DNT]"] = {
1227731,
},
["Stun DR Tracker"] = {
1227732,
},
["The Flame Calls"] = {
1227740,
1227771,
},
["[DNT] Dismiss Summon"] = {
1227741,
},
["[DNT] Breadcrumb Questgiver Spawn Aura"] = {
1227743,
},
["[DNT] Shortsighted Darkness"] = {
1227744,
1239320,
},
["Pinging Guards [DNT]"] = {
1227762,
},
["Customer Controller - Alliance [DNT]"] = {
1227764,
},
["Prey Hunt Meter - Periodic Aura [DNT]"] = {
1227769,
1230202,
1231637,
},
["[DNT] Despawn Instantly"] = {
1227770,
},
["Prey Hunt Meter - Stacks [DNT]"] = {
1227773,
1230201,
1231135,
},
["Energy Controller 2 [DNT]"] = {
1227775,
},
["Reforge Nemesis Mask"] = {
1227781,
},
["Arcane Outrage"] = {
1227782,
1227784,
1233978,
1243908,
},
["Invasions from Beyond"] = {
1227786,
},
["No Challange"] = {
1227787,
},
["[DNT] Void Debuffed"] = {
1227788,
},
["Lightwood Empowered"] = {
1227797,
},
["Player Adverts (DNT)"] = {
1227801,
},
["[DNT] Material Collection - TEST POINTS"] = {
1227802,
},
["Shadow Jaws"] = {
1227814,
},
["Vengeful"] = {
1227821,
},
["Stop and Evaluate"] = {
1227822,
},
["[DNT] [AUTOGEN] Add Decor 749 To Storage"] = {
1227824,
},
["[DNT] [AUTOGEN] Add Decor 750 To Storage"] = {
1227825,
},
["Collect Wooden Mug"] = {
1227826,
},
["[DNT] [AUTOGEN] Add Decor 752 To Storage"] = {
1227827,
},
["[DNT] [AUTOGEN] Add Decor 753 To Storage"] = {
1227828,
},
["[DNT] [AUTOGEN] Add Decor 754 To Storage"] = {
1227829,
},
["[DNT] [AUTOGEN] Add Decor 755 To Storage"] = {
1227830,
},
["[DNT] [AUTOGEN] Add Decor 756 To Storage"] = {
1227831,
},
["[DNT] [AUTOGEN] Add Decor 757 To Storage"] = {
1227832,
},
["[DNT] [AUTOGEN] Add Decor 758 To Storage"] = {
1227833,
},
["Collect Dornic Mine and Cheese Platter"] = {
1227834,
},
["[DNT] [AUTOGEN] Add Decor 760 To Storage"] = {
1227835,
},
["[DNT] [AUTOGEN] Add Decor 761 To Storage"] = {
1227836,
},
["[DNT] [AUTOGEN] Add Decor 762 To Storage"] = {
1227837,
},
["[DNT] [AUTOGEN] Add Decor 763 To Storage"] = {
1227839,
},
["[DNT] [AUTOGEN] Add Decor 764 To Storage"] = {
1227840,
},
["[DNT] [AUTOGEN] Add Decor 765 To Storage"] = {
1227841,
},
["Collect Open Tome of Twilight Nihilism"] = {
1227842,
},
["[DNT] [AUTOGEN] Add Decor 767 To Storage"] = {
1227843,
},
["Collect Tome of Twilight Nihilism"] = {
1227844,
},
["[DNT] [AUTOGEN] Add Decor 769 To Storage"] = {
1227845,
},
["Essence Implosion"] = {
1227848,
1231059,
1239975,
1239976,
1239980,
1261800,
},
["[DNT] [AUTOGEN] Add Decor 770 To Storage"] = {
1227853,
},
["[DNT] [AUTOGEN] Add Decor 482 To Storage"] = {
1227854,
},
["[DNT] [AUTOGEN] Add Decor 483 To Storage"] = {
1227855,
},
["[DNT] [AUTOGEN] Add Decor 484 To Storage"] = {
1227856,
},
["[DNT] [AUTOGEN] Add Decor 487 To Storage"] = {
1227857,
},
["[DNT] [AUTOGEN] Add Decor 488 To Storage"] = {
1227858,
},
["[DNT] [AUTOGEN] Add Decor 492 To Storage"] = {
1227859,
},
["[DNT] [AUTOGEN] Add Decor 493 To Storage"] = {
1227860,
},
["[DNT] [AUTOGEN] Add Decor 771 To Storage"] = {
1227861,
},
["[DNT] [AUTOGEN] Add Decor 772 To Storage"] = {
1227862,
},
["[DNT] [AUTOGEN] Add Decor 773 To Storage"] = {
1227863,
},
["Excess Mass"] = {
1227865,
1227866,
1228206,
},
["[DNT] Arcane Holo Cosmetic"] = {
1227869,
},
["Speak to Carl"] = {
1227872,
},
["11.1.7 Lorewalking - Elves - Sunwell Visual (AS)"] = {
1227873,
},
["Test Cone Explosion 2 Not USED"] = {
1227877,
},
["Entropic Shockwave"] = {
1227881,
},
["Relic Beam"] = {
1227893,
1228101,
1228102,
},
["Firing Ballista"] = {
1227901,
},
["[DNT] East Stave Spawngroup Event"] = {
1227903,
},
["[DNT] Central Stave Spawngroup Event"] = {
1227905,
},
["[DNT] West Stave Spawngroup Event"] = {
1227906,
},
["[DNT] Stun"] = {
1227908,
1231190,
},
["Basic Skyriding"] = {
1227912,
},
["Void Death"] = {
1227913,
},
["Food Processor 3000"] = {
1227923,
1227925,
1227932,
1227936,
},
["[DNT] Bronze Teleport Visual"] = {
1227924,
},
["Arcanoweave Bolt"] = {
1227926,
},
["Grappling Rope"] = {
1227927,
1227934,
},
["Surviving Crewhand"] = {
1227929,
},
["Rootwalking"] = {
1227930,
1227931,
1228145,
1238686,
1260226,
1260227,
1266797,
1307042,
1307043,
},
["Arcanoweaving"] = {
1227935,
1227943,
},
["Test Spell 3 [DNT]"] = {
1227939,
},
["teleport (DNT)"] = {
1227941,
1228522,
1287515,
1287560,
1292908,
},
["Test Spell 4 [DNT]"] = {
1227942,
1283444,
},
["Fishy Smash Ambush"] = {
1227945,
},
["Ritual Fallout"] = {
1227946,
1227951,
1227952,
1227953,
},
["Matrean Name Override [DNT]"] = {
1227949,
},
["Untethered"] = {
1227956,
},
["Summon Haranir Mount"] = {
1227957,
1227960,
},
["Mask State"] = {
1227959,
},
["Alndust Toss"] = {
1227965,
},
["Bombing Run UI"] = {
1227966,
},
["Reset Haranir Mount"] = {
1227968,
1286534,
},
["Carrying Void Shard"] = {
1227972,
1227973,
1227974,
1240751,
},
["Blood Knight - Common A [DNT]"] = {
1227976,
},
["Farstrider - Common B [DNT]"] = {
1227977,
},
["Blood Knight - Epic [DNT]"] = {
1227978,
},
["Blood Knight - Rare [DNT]"] = {
1227979,
},
["Blood Knight - Uncommon [DNT]"] = {
1227980,
},
["Farstrider - Common A [DNT]"] = {
1227981,
},
["Blood Knight - Common B [DNT]"] = {
1227982,
},
["Farstrider - Epic [DNT]"] = {
1227983,
},
["Farstrider - Rare [DNT]"] = {
1227984,
},
["Farstrider - Uncommon [DNT]"] = {
1227985,
},
["Shadow - Common A [DNT]"] = {
1227986,
},
["Shadow - Common B [DNT]"] = {
1227987,
},
["Shadow - Epic [DNT]"] = {
1227988,
},
["Shadow - Rare [DNT]"] = {
1227989,
},
["Shadow - Uncommon [DNT]"] = {
1227990,
},
["Magister - Weekly Complete [DNT]"] = {
1227992,
},
["Looking Good"] = {
1227993,
},
["[DNT] [AUTOGEN] Add Decor 825 To Storage"] = {
1227994,
},
["[DNT] [AUTOGEN] Add Decor 826 To Storage"] = {
1227995,
},
["[DNT] [AUTOGEN] Add Decor 827 To Storage"] = {
1227996,
},
["Collect Well-Lit Incontinental Loveseat"] = {
1227997,
},
["Collect Well-Lit Incontinental Couch"] = {
1227998,
},
["Start Conversation + Send Event if Condition is True[DNT]"] = {
1227999,
1244952,
1245290,
1249032,
1263302,
},
["[DNT] Quest Push: Create a Neighborhood"] = {
1228012,
},
["Add Dust - Left"] = {
1228013,
},
["Add Dust on the Left"] = {
1228014,
},
["Add more"] = {
1228015,
1228018,
1228022,
},
["Add a lot"] = {
1228016,
1228019,
1228023,
},
["Add Dust in the Middle"] = {
1228017,
},
["Add Dust - Middle"] = {
1228020,
},
["Add Dust on the Right"] = {
1228021,
},
["Add Dust - Right"] = {
1228024,
},
["Collector Energize"] = {
1228027,
},
["Standing on Rune"] = {
1228029,
},
["Agonizing Grip"] = {
1228030,
1228031,
},
["[DNT] Legion Remix Designer"] = {
1228039,
},
["Override Spell Testing"] = {
1228040,
},
["Override Spell Testing 2"] = {
1228041,
},
["[DNT] RP Battlecry"] = {
1228042,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - High Score"] = {
1228057,
},
["Unbound Rage"] = {
1228059,
1228069,
1228070,
1228144,
1240194,
1240215,
1240260,
1245693,
},
["Sunfire Silk Bolt"] = {
1228060,
},
["Sunfire Silk Weaving"] = {
1228062,
1228064,
},
["Rally the Shadowguard"] = {
1228065,
1230568,
},
["Nexus-Prince"] = {
1228067,
},
["Invite Rep Script [DNT]"] = {
1228071,
},
["Void Confluence [DNT]"] = {
1228073,
},
["Nexus Beams"] = {
1228075,
1228076,
1228080,
1228081,
1228082,
1232396,
},
["[DNT] Artifact Swap"] = {
1228078,
},
["Final Ritual"] = {
1228084,
},
["Maintain Arator Guardian [DNT]"] = {
1228087,
},
["Summon Arator [DNT]"] = {
1228092,
},
["Summon Mel [DNT]"] = {
1228093,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Last Score"] = {
1228094,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Cap"] = {
1228096,
},
["Exclusion Aura [DNT]"] = {
1228097,
},
["Bonus Token [DNT]"] = {
1228104,
},
["Influencing"] = {
1228107,
},
["Netherbreaker"] = {
1228113,
1228114,
1228115,
1228116,
1228119,
1228156,
1228202,
1236873,
1237101,
},
["Voidbinder's Mastery"] = {
1228117,
1228147,
1228174,
1228201,
1243344,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Gear"] = {
1228124,
},
["Kill Credit to Player (DNT)"] = {
1228125,
},
["Macestorm"] = {
1228126,
1228127,
1261645,
1261652,
1310309,
},
["Runic Warhorn"] = {
1228128,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - High Score"] = {
1228137,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Last Score"] = {
1228138,
},
["Reintroduce Crocolisk"] = {
1228146,
},
["Blood Elf Hold Clipboard/notes/paper [DNT]"] = {
1228153,
},
["Entropic Conjunction Previs NOT USED"] = {
1228154,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Average iLvl"] = {
1228157,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Average iLvl"] = {
1228158,
},
["The Customer Wants a Drink"] = {
1228159,
1240302,
},
["Silencing Tempest"] = {
1228161,
1228166,
1228168,
1228188,
},
["Dimension Breath"] = {
1228163,
1228164,
1228196,
1228197,
1236872,
1236874,
1237068,
},
["Cosmic Zap"] = {
1228167,
},
["Swarming Vermin"] = {
1228172,
},
["[DNT] Dummy Aura - Brew Obtained"] = {
1228175,
1240301,
},
["Ancient Bell of Ceaseless Ringing"] = {
1228177,
1228183,
},
["Cursed Bell of Endless Ringing"] = {
1228199,
1228200,
},
["Voidmastery"] = {
1228203,
},
["Purple Peat"] = {
1228204,
},
["Venomous Injection"] = {
1228205,
},
["Collective Gravity"] = {
1228207,
1247217,
1247218,
},
["Astral Harvest"] = {
1228209,
1228210,
1228212,
1228213,
1228214,
1229049,
1229051,
1229177,
1229346,
1229347,
1229348,
1231015,
1231390,
1233979,
1233997,
1244998,
},
["Arcane Manifestation"] = {
1228211,
1229160,
},
["Arcane Obliteration"] = {
1228215,
1228216,
1228217,
1228218,
1232775,
},
["Astral Mark"] = {
1228219,
},
["IT Test"] = {
1228221,
},
["NG Test"] = {
1228222,
},
["[DNT] Wrapper Viewed"] = {
1228227,
},
["Ethereal Chest Open"] = {
1228235,
},
["[DNT] Hidden: Winds of Mysterious Fortune - Rep"] = {
1228236,
},
["[DNT] Hidden: Winds of Mysterious Fortune - XP"] = {
1228239,
},
["Ping Guardian - Mel [DNT]"] = {
1228240,
},
["Ping Guardian - Arator [DNT]"] = {
1228241,
},
["Construct Name Override [DNT]"] = {
1228244,
},
["Collector Energy Progress 02"] = {
1228247,
},
["Collector Energy Progress 03"] = {
1228254,
},
["[DNT] Fishing Channel"] = {
1228261,
1303846,
},
["King's Hunger"] = {
1228265,
1228280,
1228293,
1228317,
1231101,
1231142,
1231150,
},
["[DNT] Update Preferences"] = {
1228272,
1228377,
1228378,
1241615,
1241616,
1241617,
1241618,
1241619,
1241620,
1241621,
1241622,
1241623,
1241634,
1241635,
1241636,
1241637,
1241638,
1241639,
},
["Placing Shard"] = {
1228273,
},
["Royal Ward"] = {
1228284,
},
["Waystone"] = {
1228297,
},
["Ensemble: Spiritbringer Attire"] = {
1228299,
},
["Fishplosion"] = {
1228301,
},
["Hidden in Sight"] = {
1228305,
},
["Reattuning"] = {
1228306,
},
["Call Giant Eagle"] = {
1228313,
},
["Tectonic Fault"] = {
1228314,
1228316,
1228318,
1228319,
},
["Ensemble: Soulbringer Attire"] = {
1228320,
},
["Void Cosmetic - Stage 1"] = {
1228322,
},
["Ensemble: Spiritrune Attire"] = {
1228323,
},
["Event send if Condition Met [DNT]"] = {
1228324,
1229389,
1230280,
1230585,
1245764,
1247418,
1270435,
1270678,
1270699,
},
["Ensemble: Soulrune Attire"] = {
1228326,
},
["Nightfall Scenario"] = {
1228329,
},
["Arsenal: Spirit-Touched Collection"] = {
1228332,
},
["Liquid Divination"] = {
1228333,
1229230,
},
["Arsenal: Soul-Touched Collection"] = {
1228334,
},
["Pure Energizing Fiber"] = {
1228338,
},
["Pure Precise Fiber"] = {
1228342,
},
["Pure Dexterous Fiber"] = {
1228343,
},
["Pure Chronomantic Fiber"] = {
1228344,
},
["Madness of the Void"] = {
1228345,
},
["Unfathomable Strike"] = {
1228347,
1228348,
1228354,
},
["11.1 Character Cleanup Action  - Brann Bronzebeard Season 1 -> Season 2 Faction Standing Rollover"] = {
1228350,
},
["Unfathomable Strikes"] = {
1228351,
},
["Prey Hunt Meter"] = {
1228352,
1228508,
1228524,
1230208,
1230212,
1230256,
1230257,
1231136,
1231641,
1231676,
},
["Conversation: Accept [DNT]"] = {
1228353,
1270543,
},
["Elementium Fist"] = {
1228356,
1228357,
1228358,
},
["[DNT] [AUTOGEN] Add Decor 837 To Storage"] = {
1228359,
},
["[DNT] [AUTOGEN] Add Decor 838 To Storage"] = {
1228360,
},
["[DNT] [AUTOGEN] Add Decor 839 To Storage"] = {
1228361,
},
["[DNT] [AUTOGEN] Add Decor 840 To Storage"] = {
1228362,
},
["Ve'sto's Pack"] = {
1228383,
},
["Om'sto's Pack"] = {
1228384,
},
["(WIP) Channel: Ogre, Cosmic Void Hands [DNT]"] = {
1228432,
},
["Mark of Power"] = {
1228450,
1228454,
},
["Resonance Vulnerability"] = {
1228458,
},
["Prey Meter"] = {
1228461,
1231638,
},
["Void Cosmetic - Stage 2"] = {
1228464,
},
["Resonating Detonation"] = {
1228465,
},
["Void Cosmetic - Stage 3"] = {
1228469,
},
["Equip Glaive"] = {
1228474,
},
["PvP - Racial + PvP Trinket Shared Trigger (Healers)"] = {
1228476,
},
["Open Void Portal"] = {
1228477,
1280018,
},
["[DNT] Maintain Invis Vehicle Summon"] = {
1228481,
},
["[DNT] Invis Vehicle Summon"] = {
1228482,
1229688,
},
["[DNT] Ride Vehicle - Current Target"] = {
1228485,
},
["Teleporter West"] = {
1228488,
},
["[DNT] Wagon Bot Aura (Founder's Point)"] = {
1228491,
},
["[DNT] Terminas Grab Visual"] = {
1228494,
1234910,
},
["Summon Skibbles"] = {
1228496,
},
["Locate Prey"] = {
1228498,
1228499,
1289356,
},
["Titanic Storm Shot"] = {
1228504,
1228507,
1228511,
1228512,
},
["Prey Hunt Meter - Proc Trigger [DNT]"] = {
1228514,
1230259,
1231643,
},
["[DNT] Material Collection - Small"] = {
1228515,
},
["Subservient Shadows"] = {
1228516,
},
["Rift's Protector"] = {
1228518,
},
["[DNT] Material Collection - Medium"] = {
1228519,
},
["[DNT] Material Collection - Large"] = {
1228520,
},
["[DNT] Material Collection - Tiny"] = {
1228521,
},
["[DNT] Machine visual"] = {
1228523,
},
["[DNT] Play Scene - Adarus kicked through Portal"] = {
1228527,
},
["Teleporter East"] = {
1228530,
},
["Ping Adarus - Kicked!"] = {
1228731,
},
["Repeatable Event - Dastardly Duos - Mob - Widget - Survival Bonus (on player)"] = {
1228797,
},
["Void-Scarred Lynx"] = {
1228865,
},
["Bright Linen Bolt"] = {
1228939,
},
["Imbued Bright Linen Bolt"] = {
1228940,
},
["Bright Linen Bandage"] = {
1228941,
},
["Martyr's Crown"] = {
1228942,
},
["Martyr's Gloves"] = {
1228943,
},
["Martyr's Waistwrap"] = {
1228944,
},
["Martyr's Bindings"] = {
1228945,
},
["Martyr's Vestments"] = {
1228946,
},
["Martyr's Leggings"] = {
1228947,
},
["Martyr's Slippers"] = {
1228948,
},
["Martyr's Mantle"] = {
1228949,
},
["Adherent's Silken Shroud"] = {
1228950,
},
["Courtly Helm"] = {
1228951,
},
["Courtly Gloves"] = {
1228952,
},
["Courtly Belt"] = {
1228953,
},
["Courtly Wrists"] = {
1228954,
},
["Courtly Robes"] = {
1228955,
},
["Courtly Pants"] = {
1228956,
},
["Courtly Slippers"] = {
1228957,
},
["Courtly Cloak"] = {
1228958,
},
["Courtly Shoulders"] = {
1228959,
},
["Sunfire Silk Lining"] = {
1228960,
1230364,
1241711,
1286623,
},
["Arcanoweave Lining"] = {
1228961,
1229511,
1230205,
1283697,
},
["Elegant Artisan's Alchemy Coveralls"] = {
1228962,
},
["Elegant Artisan's Cooking Hat"] = {
1228963,
},
["Elegant Artisan's Enchanting Hat"] = {
1228964,
},
["Elegant Artisan's Fishing Hat"] = {
1228965,
},
["Elegant Artisan's Herbalism Hat"] = {
1228966,
},
["Elegant Artisan's Tailoring Robe"] = {
1228967,
},
["Bright Linen Alchemy Apron"] = {
1228968,
},
["Chef's Bright Linen Cooking Chapeau"] = {
1228969,
},
["Bright Linen Enchanting Hat"] = {
1228970,
},
["Bright Linen Fishing Hat"] = {
1228971,
},
["Bright Linen Herbalism Hat"] = {
1228972,
},
["Bright Linen Tailoring Robe"] = {
1228973,
},
["Sunfire Silk Spellthread"] = {
1228974,
1229437,
1229442,
},
["Arcanoweave Spellthread"] = {
1228975,
1229450,
1229452,
1229453,
1229454,
},
["Bright Linen Spellthread"] = {
1228976,
1229456,
1229457,
},
["Imbued Bright Linen Backpack"] = {
1228977,
},
["Bright Linen Reagent Satchel"] = {
1228978,
},
["Arcanoweave Reagent Rucksack"] = {
1228979,
},
["Sunfire Silk Backpack"] = {
1228980,
},
["Sunfire Bracers"] = {
1228981,
},
["Sunfire Cloak"] = {
1228982,
},
["Sunfire Treads"] = {
1228983,
},
["Arcanoweave Cloak"] = {
1228985,
},
["Arcanoweave Treads"] = {
1228986,
},
["Sunfire Sash"] = {
1228987,
1241503,
1241522,
},
["Arcanoweave Cord"] = {
1228988,
1241529,
},
["Thalassian Competitor's Cloth Bands"] = {
1228989,
},
["Thalassian Competitor's Cloth Cloak"] = {
1228990,
},
["Thalassian Competitor's Cloth Gloves"] = {
1228991,
},
["Thalassian Competitor's Cloth Hood"] = {
1228992,
},
["Thalassian Competitor's Cloth Leggings"] = {
1228993,
},
["Thalassian Competitor's Cloth Sash"] = {
1228994,
},
["Thalassian Competitor's Cloth Shoulderpads"] = {
1228995,
},
["Thalassian Competitor's Cloth Treads"] = {
1228996,
},
["Thalassian Competitor's Cloth Tunic"] = {
1228997,
},
["Silvermoon Curtains"] = {
1229000,
},
["Lush Telogrus Carpet"] = {
1229001,
},
["Luxurious Silvermoon Lounge Cushion"] = {
1229002,
},
["Plush Silvermoon Bed"] = {
1229003,
},
["[DNT] Material Creation - Medium"] = {
1229014,
1229015,
1229024,
1229026,
1251528,
1258045,
1258054,
1258242,
1258243,
},
["Wardbreaking"] = {
1229017,
1229018,
1229019,
1229020,
1229021,
},
["[DNT] Material Creation - Large"] = {
1229028,
1229029,
1229030,
1229031,
1258046,
1258055,
1258244,
1258245,
},
["Splat!"] = {
1229032,
},
["Holy Fire Funeral Rites [DNT]"] = {
1229034,
},
["Visible Credit [DNT]"] = {
1229035,
},
["[DNT] Kill Credit: Garrison Mission"] = {
1229042,
},
["[DNT] Distance Tracker (Periodic)/Detector Quest"] = {
1229046,
},
["[DNT] [AUTOGEN] Add Decor 848 To Storage"] = {
1229048,
},
["Triggered Ward"] = {
1229055,
1229244,
1231892,
},
["[DNT] [AUTOGEN] Add Decor 854 To Storage"] = {
1229056,
},
["[DNT] [AUTOGEN] Add Decor 855 To Storage"] = {
1229057,
},
["[DNT] [AUTOGEN] Add Decor 856 To Storage"] = {
1229058,
},
["[DNT] [AUTOGEN] Add Decor 857 To Storage"] = {
1229059,
},
["[DNT] [AUTOGEN] Add Decor 858 To Storage"] = {
1229060,
},
["[DNT] [AUTOGEN] Add Decor 859 To Storage"] = {
1229061,
},
["[DNT] [AUTOGEN] Add Decor 860 To Storage"] = {
1229062,
},
["[DNT] [AUTOGEN] Add Decor 861 To Storage"] = {
1229063,
},
["[DNT] [AUTOGEN] Add Decor 862 To Storage"] = {
1229064,
},
["[DNT] [AUTOGEN] Add Decor 863 To Storage"] = {
1229065,
},
["[DNT] [AUTOGEN] Add Decor 864 To Storage"] = {
1229066,
},
["Collect Forsaken Round Rug"] = {
1229067,
},
["[DNT] Tracker Ping"] = {
1229072,
},
["[DNT] Ping From Player - 30yd"] = {
1229082,
},
["[DNT] In My Neighborhood (Maintain Aura)"] = {
1229083,
},
["[DNT] [AUTOGEN] Add Decor 866 To Storage"] = {
1229117,
},
["[DNT] Scrying Vehicle Flight Aura"] = {
1229168,
},
["Offering ritual dagger"] = {
1229174,
},
["[DNT] Scoreboard - End - UIToast"] = {
1229176,
1253233,
1273114,
1273115,
1273116,
1280008,
1280009,
1280010,
1283455,
1283462,
1283464,
1283466,
},
["Teleporter Done"] = {
1229178,
},
["[DNT] Void Teleport Out"] = {
1229179,
1250252,
},
["Teleporter Transform"] = {
1229183,
},
["Ethereal Energy Converter"] = {
1229185,
1229186,
1229187,
1229188,
1230900,
1230912,
1230935,
1233899,
1233940,
1233949,
},
["Mana-Tinted Glasses"] = {
1229189,
1229190,
1229191,
1229192,
1232121,
1232205,
1232228,
1233377,
1233455,
1233456,
1233457,
1233458,
1233654,
1233655,
1233656,
},
["Quizzical Device"] = {
1229193,
1229194,
1229195,
1229196,
1231109,
1233898,
1233938,
1233948,
},
["Hatarang"] = {
1229197,
1229198,
1229199,
1229200,
1233109,
1233111,
1233141,
1233146,
1233148,
1233155,
1233224,
1233270,
1233271,
1233273,
1233659,
1233660,
1233661,
},
["Nether Overlay Matrix"] = {
1229201,
1229202,
1229203,
1229204,
1231216,
1231218,
1231219,
1231263,
1234847,
1234848,
1234849,
},
["Sands of K'aresh"] = {
1229205,
1229206,
1229207,
1229208,
1230698,
1230706,
1230708,
1230709,
1230710,
1233693,
1233694,
1233695,
1242469,
},
["Temporal Decelerator Crystal"] = {
1229209,
1229210,
1229211,
1229212,
1230309,
1230586,
1230588,
1233897,
1233937,
1233947,
},
["Battered Aegis"] = {
1229213,
1229214,
1229215,
1229216,
1230148,
1230151,
1230166,
1233896,
1233936,
1233946,
},
["Audio Amplification Crystal"] = {
1229217,
1229218,
1229219,
1229220,
1229461,
1233895,
1233935,
1233945,
},
["Tailwind Conduit"] = {
1229221,
1229222,
1229223,
1229224,
1229261,
1233894,
1233933,
1233942,
1315490,
1315491,
1315493,
1315495,
},
["[DNT] Scrying Vehicle Departure Teleport"] = {
1229227,
1258273,
},
["Ink Cloud"] = {
1229229,
},
["Ping Leona - Q02 - Quest Accept Conversation 2. Ping"] = {
1229231,
},
["Ping Leona - Q02 - Quest Accept Conversation 1. Delay Cover"] = {
1229232,
},
["Override [DNT]"] = {
1229234,
1231814,
1231818,
1231821,
1231824,
1232113,
1256891,
1257059,
1257061,
1270966,
1271686,
},
["Exhaust Wardbreaker"] = {
1229235,
1232114,
},
["[DNT] Ping - Close to Large Traveler"] = {
1229237,
},
["[DNT] Scoreboard - Points - Basic Nodes"] = {
1229238,
},
["[DNT] Ping - Closer to Large Traveler"] = {
1229239,
},
["[DNT] Scoreboard - Points - Large Materials"] = {
1229240,
},
["[DNT] Ping - Closest to Large Traveler"] = {
1229242,
},
["Pre-Glutted"] = {
1229243,
},
["Ping Leona - Q02 - Boss Area Conversation - Ping (SMART)"] = {
1229245,
},
["Rune Visual [DNT]"] = {
1229256,
},
["[DNT] RESET - Points, Player Scores"] = {
1229258,
},
["[DNT] Avoid The Road"] = {
1229260,
},
["Etheric Gale"] = {
1229262,
},
["[DNT] RESET - Points, Public Contribution Trackers"] = {
1229263,
1243538,
},
["Bloodguard Fel Bat"] = {
1229264,
},
["Blessing of Abundance"] = {
1229266,
1229501,
1229681,
1289575,
},
["[DNT] Apply large traveler triggers"] = {
1229267,
},
["Etheric Zephyr"] = {
1229270,
},
["Bloodhunter Fel Bat"] = {
1229276,
},
["Risen Fel Bat"] = {
1229278,
},
["Ashplague Fel Bat"] = {
1229283,
},
["[DNT] Arathi Armor"] = {
1229285,
},
["Forgotten Fel Bat"] = {
1229286,
},
["Thief Appears [DNT]"] = {
1229287,
},
["Wretched Fel Bat"] = {
1229288,
},
["Stopped [DNT]"] = {
1229290,
},
["[DNT] Brain Channel - Wave Anim - 3 sec"] = {
1229292,
},
["Stopping [DNT]"] = {
1229294,
},
["Courier Lynx"] = {
1229295,
},
["Flame's Radiance Reward"] = {
1229302,
1229303,
1229304,
},
["[DNT]Ethereal Spawn anim"] = {
1229309,
},
["Rumbling Ground Visual"] = {
1229314,
},
["[DNT] Doomhammer Kills Lothar RTC"] = {
1229315,
},
["[DNT] Void Missile"] = {
1229362,
},
["Hunting for Prey"] = {
1229363,
},
["Scent of Prey"] = {
1229364,
1300152,
1300157,
1300163,
},
["[DNT] Target Check Ping"] = {
1229365,
},
["[DNT] Accept Wrapper"] = {
1229367,
},
["[DNT] Abandon Wrapper"] = {
1229368,
},
["Summon Track [DNT]"] = {
1229373,
},
["Single-Button Assistant"] = {
1229376,
},
["Light Circle"] = {
1229377,
1256029,
},
["Tidbit"] = {
1229381,
},
["Morsel"] = {
1229382,
},
["Channel: Stun-Eat"] = {
1229386,
},
["Prey Teleport - Zul Aman - Bear Loa Shrine [DNT]"] = {
1229388,
},
["Brann"] = {
1229390,
},
["Intake Stabilization"] = {
1229394,
1242143,
},
["[DNT] Remix Credit - Garrison"] = {
1229408,
},
["Tracking Aura - Serving [DNT]"] = {
1229414,
1240298,
},
["Center of Attention"] = {
1229421,
},
["Center of Attention (Tier 2)"] = {
1229422,
},
["Center of Attention (Tier 3)"] = {
1229424,
},
["[DNT] 12.0 Blacksmithing Recipe Spell Template"] = {
1229427,
},
["Made For Walking"] = {
1229445,
},
["Made For Walking (Tier 2)"] = {
1229447,
},
["Made For Walking (Tier 3)"] = {
1229448,
},
["Made For Walking (Tier 4)"] = {
1229449,
},
["Undefeatable"] = {
1229455,
},
["Undefeatable (2 times)"] = {
1229458,
},
["Undefeatable (3 times)"] = {
1229459,
},
["Cave Shard Beam"] = {
1229460,
},
["Travelling Merchant [DNT]"] = {
1229464,
},
["Do better!"] = {
1229467,
},
["Stopped - Blocker Aura [DNT]"] = {
1229470,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Yards"] = {
1229477,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Yards"] = {
1229478,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest - Spotlight Time"] = {
1229479,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Spotlight Time"] = {
1229480,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest - Score per ilvl"] = {
1229481,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Survival Run"] = {
1229482,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Highest Survival Run"] = {
1229483,
},
["11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - LABEL - Latest Score per ilvl"] = {
1229484,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 1. Delay Cover"] = {
1229486,
},
["Ping Leona - Q07 - Adarus Kicked - Ritual Complete 2. Ping"] = {
1229489,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest - Score per ilvl"] = {
1229490,
},
["[DNT] Remix Credit - Troops"] = {
1229491,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Survival Length"] = {
1229492,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Time in Spotlight"] = {
1229493,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Highest Yards"] = {
1229494,
},
["[DNT] Remix Credit - Turn In Wrapper"] = {
1229495,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Time in Spotlight"] = {
1229496,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest Yards"] = {
1229497,
},
["[DNT] Remix Credit - Tech Tree"] = {
1229498,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Survival Length"] = {
1229499,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - Score per ilvl"] = {
1229500,
},
["Accelerated Spawning"] = {
1229502,
1230088,
1230094,
},
["Bursting Spider Egg"] = {
1229507,
},
["Abundance Buff - Controller"] = {
1229514,
},
["Sun-Blessed Blacksmith's Hammer"] = {
1229598,
},
["Sun-Blessed Leatherworker's Knife"] = {
1229599,
},
["Sun-Blessed Skinning Knife"] = {
1229600,
},
["Sun-Blessed Pickaxe"] = {
1229601,
},
["Sun-Blessed Sickle"] = {
1229602,
},
["Sun-Blessed Blacksmith's Toolbox"] = {
1229603,
},
["Sun-Blessed Leatherworker's Toolset"] = {
1229604,
},
["Sun-Blessed Needle Set"] = {
1229605,
},
["Thalassian Blacksmith's Hammer"] = {
1229606,
},
["Thalassian Leatherworker's Knife"] = {
1229607,
},
["Thalassian Skinning Knife"] = {
1229608,
},
["Thalassian Pickaxe"] = {
1229609,
},
["Thalassian Sickle"] = {
1229610,
},
["Thalassian Blacksmith's Toolbox"] = {
1229611,
},
["Thalassian Leatherworker's Toolset"] = {
1229612,
},
["Thalassian Needle Set"] = {
1229613,
},
["Primalforged Heavy Axe"] = {
1229614,
},
["Dawnforged Splitter"] = {
1229615,
},
["Dawnforged War Mace"] = {
1229616,
},
["Primalforged Knuckles"] = {
1229617,
},
["Dawnforged Long Blade"] = {
1229618,
},
["Dawnforged Edge"] = {
1229619,
},
["Dawnforged Ritual Knife"] = {
1229620,
},
["Blood-Tempered Gauntlets"] = {
1229621,
},
["Blood-Tempered Pauldrons"] = {
1229622,
},
["Blood-Tempered Bracers"] = {
1229623,
},
["Blood-Tempered Leggings"] = {
1229624,
},
["Blood-Tempered Basinet"] = {
1229625,
},
["Blood-Tempered Bulwark"] = {
1229626,
},
["Blood-Tempered Greatbelt"] = {
1229627,
},
["Blood-Tempered Chestplate"] = {
1229628,
},
["Blood-Tempered Greaves"] = {
1229629,
},
["Thalassian Competitor's Sword"] = {
1229630,
},
["Thalassian Competitor's Greatsword"] = {
1229631,
},
["Thalassian Competitor's Skewer"] = {
1229632,
},
["Thalassian Competitor's Splitter"] = {
1229633,
},
["Thalassian Competitor's Bulwark"] = {
1229634,
},
["Thalassian Competitor's Maxim"] = {
1229635,
},
["Thalassian Competitor's Knife"] = {
1229636,
},
["Thalassian Competitor's Pickaxe"] = {
1229637,
},
["Thalassian Competitor's Plate Armguards"] = {
1229638,
},
["Thalassian Competitor's Plate Waistguard"] = {
1229639,
},
["Thalassian Competitor's Plate Pauldrons"] = {
1229640,
},
["Thalassian Competitor's Plate Helm"] = {
1229641,
},
["Thalassian Competitor's Plate Gauntlets"] = {
1229642,
},
["Thalassian Competitor's Plate Sabatons"] = {
1229643,
},
["Thalassian Competitor's Plate Greaves"] = {
1229644,
},
["Thalassian Competitor's Plate Breastplate"] = {
1229645,
},
["Farstrider's Chopper"] = {
1229646,
},
["Magister's Valediction"] = {
1229647,
},
["Blood Knight's Warblade"] = {
1229648,
},
["Bloomforged Claw"] = {
1229649,
},
["Magister's Ritual Knife"] = {
1229650,
},
["Magister's Mana Sword"] = {
1229651,
},
["Blood Knight's Mercy"] = {
1229652,
},
["Blood Knight's Impetus"] = {
1229653,
},
["Magister's Cleaver"] = {
1229654,
},
["Bloomforged Greataxe"] = {
1229655,
},
["Spellbreaker's Ultimatum"] = {
1229656,
},
["Spellbreaker's Warglaive"] = {
1229657,
},
["Spellbreaker's Blade"] = {
1229658,
},
["Farstrider's Mercy"] = {
1229659,
},
["Spellbreaker's Resolve"] = {
1229660,
},
["Spellbreaker's Mantle"] = {
1229661,
},
["Spellbreaker's Bracers"] = {
1229662,
},
["Spellbreaker's Legguards"] = {
1229663,
},
["Spellbreaker's Cover"] = {
1229664,
},
["Spellbreaker's Rebuke"] = {
1229665,
},
["Spellbreaker's Girdle"] = {
1229666,
},
["Spellbreaker's Shelter"] = {
1229667,
},
["Spellbreaker's March"] = {
1229668,
},
["Random Cone Missiles [DNT]"] = {
1229669,
},
["[DNT] Key Consumed Cosmetic"] = {
1229675,
},
["[DNT] Material Orb - Invis Aura"] = {
1229676,
1251544,
},
["Voidflame Wheel"] = {
1229679,
},
["Boarhide Deathcycle Seat"] = {
1229680,
},
["Skull-Scythe Handlebars"] = {
1229682,
},
["[DNT] Debug Out Of Intermission"] = {
1229687,
},
["Pulsing Void Crystal"] = {
1229690,
},
["Void-Forged Inline Four Engine"] = {
1229691,
},
["Deathcycle Exhaust System"] = {
1229702,
},
["[DNT] Arena Phase Transition - IN - Active"] = {
1229703,
},
["Repeatable Event - Dastardly Duos - Podium - Choose Metric - Latest - ilvl"] = {
1229706,
},
["[DNT] Phase Transition - Pt 03d - AICast Conversation"] = {
1229711,
},
["[DNT] Bonus Obj C - Runaway Squash"] = {
1229721,
1242525,
1242559,
1243511,
},
["[DNT] Boss Taunt"] = {
1229722,
},
["[DNT] Exit - Kick Out Sequence"] = {
1229723,
1229724,
1229725,
1229726,
1242706,
1242707,
1242708,
1242872,
1242873,
1243531,
1243532,
1243533,
1251346,
1251347,
1251348,
1279079,
1285955,
1286199,
1289572,
1292060,
1312193,
1312194,
1312196,
1312197,
},
["[DNT] Bubble Attack Missile"] = {
1229727,
},
["[DNT] Bone Bunny Visual"] = {
1229731,
},
["[DNT] AoE Taunt"] = {
1229732,
},
["Lightbloom Infestation"] = {
1229735,
1229943,
1253826,
1254038,
},
["Block [DNT]"] = {
1229740,
},
["Arcanoweave Insight"] = {
1229746,
},
["Ping (DNT)"] = {
1229747,
1234019,
1246333,
1246505,
1249191,
},
["[DNT] Energy Color"] = {
1229749,
},
["Timely Portal Maintenance"] = {
1229751,
},
["[DNT] 12.0 Inscription Recipe Spell Template"] = {
1229752,
},
["Song Gear"] = {
1229755,
},
["Soul Sprocket"] = {
1229853,
},
["Lumiflux"] = {
1229855,
},
["Perfected Cogwheel"] = {
1229856,
},
["Greased Cogwheel"] = {
1229857,
},
["Consistent Cogwheel"] = {
1229858,
},
["Flux Cogwheel"] = {
1229859,
},
["Evercore Zoomshroud"] = {
1229862,
},
["Evercore Shade"] = {
1229863,
},
["Evercore Reconnaissance"] = {
1229864,
},
["Evercore Vision Guard"] = {
1229865,
},
["Evercore Wrist Latch"] = {
1229866,
},
["Evercore Binding"] = {
1229867,
},
["Evercore Chainguards"] = {
1229868,
},
["Evercore Gear Weight"] = {
1229869,
},
["Aetherlume Eye Wrap"] = {
1229870,
},
["Aetherlume Optics"] = {
1229871,
},
["Aetherlume Vision Shroud"] = {
1229872,
},
["Aetherlume Sun Guard"] = {
1229873,
},
["Aetherlume Silken Cuffs"] = {
1229874,
},
["Aetherlume Bands"] = {
1229875,
},
["Aetherlume Bracelets"] = {
1229876,
},
["Aetherlume Guards"] = {
1229877,
},
["Aetherlume Softsteppers"] = {
1229878,
},
["Aetherlume Runners"] = {
1229879,
},
["Aetherlume Clonkers"] = {
1229880,
},
["Aetherlume Stompers"] = {
1229881,
},
["Quel'dorei Cloth Goggles"] = {
1229882,
},
["Quel'dorei Leather Optics"] = {
1229883,
},
["Quel'dorei Mail Shroud"] = {
1229884,
},
["Quel'dorei Visor"] = {
1229885,
},
["Quel'dorei Silken Cuffs"] = {
1229886,
},
["Quel'dorei Bands"] = {
1229887,
},
["Quel'dorei Bracelets"] = {
1229888,
},
["Quel'dorei Guards"] = {
1229889,
},
["Quel'dorei Softsteppers"] = {
1229890,
},
["Quel'dorei Runners"] = {
1229891,
},
["Quel'dorei Clonkers"] = {
1229892,
},
["Quel'dorei Stompers"] = {
1229893,
},
["Sin'dorei Headlamp"] = {
1229894,
},
["Farstrider Hobbyist Rod"] = {
1229895,
},
["Junker's Multitool"] = {
1229896,
},
["Sin'dorei Gilded Hardhat"] = {
1229897,
},
["Farstrider Clampers"] = {
1229898,
},
["Farstrider Rock Satchel"] = {
1229899,
},
["Farstrider Fabric Cutters"] = {
1229900,
},
["Junker's Junk Visor"] = {
1229901,
},
["Sin'dorei Angler's Rod"] = {
1229902,
},
["Turbo-Junker's Multitool"] = {
1229903,
},
["Farstrider Hardhat"] = {
1229904,
},
["Sin'dorei Clampers"] = {
1229905,
},
["Junker's Big Ol' Bag"] = {
1229906,
},
["Sin'dorei Snippers"] = {
1229907,
},
["Thalassian Competitor's Cloth Goggles"] = {
1229908,
},
["Thalassian Competitor's Leather Optics"] = {
1229909,
},
["Thalassian Competitor's Mail Visor"] = {
1229910,
},
["Thalassian Competitor's Plate Guard"] = {
1229911,
},
["Thalassian Competitor's Cloth Cuffs"] = {
1229912,
},
["Thalassian Competitor's Leather Bands"] = {
1229913,
},
["Thalassian Competitor's Mail Links"] = {
1229914,
},
["Thalassian Competitor's Plate Bindings"] = {
1229915,
},
["Lucky Keychain"] = {
1229916,
1246298,
1246299,
},
["M3DDY, Travel-Sized"] = {
1229917,
},
["Kinetic Ankle Primers"] = {
1229919,
1246302,
1246303,
1246304,
1246305,
1246306,
1246307,
1246308,
},
["HU5H, Nonchalant Pup"] = {
1229921,
1259648,
},
["B1P, Scorcher of Souls"] = {
1229922,
1246309,
1279407,
},
["Emergency Soul Link"] = {
1229923,
1247510,
1259644,
1259645,
1259646,
},
["M3DDY"] = {
1229924,
1286390,
},
["W-47CH D0G"] = {
1229926,
1259647,
},
["Curious Red Button"] = {
1229927,
},
["Wormhole Generator: Quel'Thalas"] = {
1229928,
},
["Recycling"] = {
1229930,
},
["[DNT] 12.0 Engineering Recipe Spell Template"] = {
1229931,
},
["Evercore Swiftfeet"] = {
1229935,
},
["Evercore Stitchwraps"] = {
1229936,
},
["Evercore Turbochains"] = {
1229937,
},
["Evercore Greaseplates"] = {
1229938,
},
["Sienna Ink"] = {
1230016,
},
["Munsell Ink"] = {
1230017,
},
["Codified Azeroot"] = {
1230018,
},
["Soul Cipher"] = {
1230019,
},
["Hobbyist Rolling Pin"] = {
1230020,
},
["Hobbyist Alchemist's Mixing Rod"] = {
1230021,
},
["Hobbyist Scribe's Quill"] = {
1230022,
},
["Sin'dorei Rolling Pin"] = {
1230023,
},
["Sin'dorei Alchemist's Mixing Rod"] = {
1230024,
},
["Sin'dorei Quill"] = {
1230025,
},
["Thalassian Treatise on Blacksmithing"] = {
1230026,
},
["Thalassian Treatise on Mining"] = {
1230027,
},
["Thalassian Treatise on Herbalism"] = {
1230028,
},
["Thalassian Treatise on Jewelcrafting"] = {
1230029,
},
["Thalassian Treatise on Enchanting"] = {
1230030,
},
["Thalassian Treatise on Leatherworking"] = {
1230031,
},
["Thalassian Treatise on Inscription"] = {
1230032,
},
["Thalassian Treatise on Tailoring"] = {
1230033,
},
["Thalassian Treatise on Alchemy"] = {
1230034,
},
["Thalassian Treatise on Skinning"] = {
1230035,
},
["Thalassian Treatise on Engineering"] = {
1230036,
},
["Thalassian Missive of the Quickblade"] = {
1230037,
},
["Thalassian Missive of the Peerless"] = {
1230038,
},
["Thalassian Missive of the Harmonious"] = {
1230039,
},
["Thalassian Missive of the Fireflash"] = {
1230040,
},
["Thalassian Missive of the Feverflare"] = {
1230041,
},
["Thalassian Missive of the Aurora"] = {
1230042,
},
["Thalassian Missive of Deftness"] = {
1230043,
},
["Thalassian Missive of Perception"] = {
1230044,
},
["Thalassian Missive of Finesse"] = {
1230045,
},
["Thalassian Missive of Crafting Speed"] = {
1230046,
},
["Thalassian Missive of Multicraft"] = {
1230047,
},
["Thalassian Missive of Resourcefulness"] = {
1230048,
},
["Thalassian Missive of Ingenuity"] = {
1230049,
},
["Vantus Rune: Radiant"] = {
1230050,
1276340,
1276471,
1276718,
1277389,
},
["Contract: The Silvermoon Court"] = {
1230051,
1241690,
1241691,
},
["Contract: The Amani Tribe"] = {
1230052,
1241981,
1241984,
},
["Contract: The Hara'ti"] = {
1230053,
1241982,
1241985,
},
["Contract: The Singularity"] = {
1230054,
1241983,
1241986,
},
["Faunatender's Baton"] = {
1230055,
},
["Floratender's Crutch"] = {
1230056,
},
["Rootwarden's Lamp"] = {
1230057,
},
["Faunatender's Trust"] = {
1230058,
},
["Aln'hara Pikestaff"] = {
1230059,
},
["Aln'hara Cane"] = {
1230060,
},
["Aln'hara Lantern"] = {
1230061,
},
["Aln'hara Sprigshot"] = {
1230062,
},
["Thalassian Competitor's Lamp"] = {
1230064,
},
["Thalassian Competitor's Staff"] = {
1230065,
},
["Thalassian Competitor's Pillar"] = {
1230066,
},
["Thalassian Competitor's Emblem"] = {
1230067,
},
["Thalassian Competitor's Insignia of Alacrity"] = {
1230068,
},
["Thalassian Competitor's Medallion"] = {
1230069,
},
["Darkmoon Dominion: Blood"] = {
1230070,
},
["Darkmoon Dominion: Rot"] = {
1230071,
},
["Darkmoon Dominion: Hunt"] = {
1230072,
},
["Darkmoon Dominion: Void"] = {
1230073,
},
["Darkmoon Sigil: Blood"] = {
1230074,
},
["Darkmoon Sigil: Rot"] = {
1230075,
},
["Darkmoon Sigil: Hunt"] = {
1230076,
},
["Darkmoon Sigil: Void"] = {
1230077,
},
["Transcribe: Void"] = {
1230078,
},
["Inscribe: Void"] = {
1230079,
},
["Transcribe: Rot"] = {
1230080,
},
["Inscribe: Rot"] = {
1230081,
},
["Transcribe: Hunt"] = {
1230082,
},
["Inscribe: Hunt"] = {
1230083,
},
["Transcribe: Blood"] = {
1230084,
},
["Inscribe: Blood"] = {
1230085,
},
["Casting from the Restored Notebook"] = {
1230096,
1240764,
},
["11.1.7 Lorewalking - Elves - Mind Flay"] = {
1230101,
},
["[DNT] Hold Loop High Priority"] = {
1230103,
},
["Thieving Scurrier"] = {
1230104,
},
["Reevaluate"] = {
1230111,
},
["Event End"] = {
1230112,
},
["Void Portal Visual [DNT]"] = {
1230114,
1240461,
1240462,
1240650,
1240681,
},
["[DNT] Material Creation - Tiny"] = {
1230118,
1230119,
1230120,
1230121,
1258043,
1258050,
1258236,
1258237,
},
["Gain Measure: Scrappiest"] = {
1230131,
},
["Gain Measure: Longest Survival Run"] = {
1230133,
},
["Gain Measure: Longest Time in Spotlights"] = {
1230134,
},
["Gain Measure: Most Yards Traveled"] = {
1230135,
},
["Gain Measure: Scrappy"] = {
1230136,
},
["Gain Measure: Current Survival Run Length"] = {
1230138,
},
["Gain Measure: Time in Spotlights"] = {
1230139,
},
["Gain Measure: Yards Traveled Last Match"] = {
1230140,
},
["Test Aura [DNT]"] = {
1230141,
},
["Summon Destien"] = {
1230149,
},
["[DNT] Scoreboard - End - Calculation"] = {
1230152,
1253231,
},
["Killing Streak"] = {
1230153,
1230916,
},
["Void Beam - Between Wards 1 and 2 [DNT]"] = {
1230159,
},
["Mortal Fragility"] = {
1230168,
},
["Destien Guardian Aura"] = {
1230175,
},
["Threadis Guardian Aura"] = {
1230176,
},
["Skibbles Guardian Aura"] = {
1230177,
},
["Kitzy Guardian Aura"] = {
1230178,
},
["Summon Theadis"] = {
1230182,
},
["Summon Kitzy"] = {
1230184,
},
["[DNT] Periodic Summon Siphoid"] = {
1230192,
},
["[DNT] Summon Siphoid"] = {
1230193,
},
["[DNT] Update Phase"] = {
1230195,
},
["[DNT] Void Precast"] = {
1230204,
1234281,
1259632,
},
["[DNT] Dead Berserker Cosmetic"] = {
1230207,
},
["[DNT] Void Frayed Hand"] = {
1230211,
},
["Consume Severum's Sigil"] = {
1230214,
},
["Summon Goblin Hunter"] = {
1230220,
},
["Howling Blades"] = {
1230223,
1231082,
1231083,
},
["Experimental Sample"] = {
1230227,
},
["[DNT] Alleria Kill Arena Combatant"] = {
1230232,
},
["Gathering Information"] = {
1230233,
},
["Phase Transition P2 -> P1B"] = {
1230234,
},
["[DNT] Kill Arena Combatant - Periodic"] = {
1230235,
},
["[Do not use]Soulflare Sacrifice"] = {
1230236,
},
["Soulflare Sacrifice"] = {
1230237,
1230240,
},
["Manaforge Translocator"] = {
1230238,
1230253,
1230274,
1230789,
1230790,
1230791,
1230792,
1232613,
1232614,
1235017,
1235018,
1243137,
1243138,
1244638,
1244640,
1248963,
1248965,
},
["Aligning Ward"] = {
1230244,
},
["[DNT] Kill Arena Combatant - Damage"] = {
1230246,
},
["[DNT] Missile Impact Pt 01"] = {
1230248,
},
["[DNT] Alleria Kill Arena Combatant - Area"] = {
1230250,
},
["<DNT> Cancel Ward Aura"] = {
1230251,
},
["Summon Dracthyr Evoker"] = {
1230260,
},
["Netherblast"] = {
1230261,
1230263,
1230267,
},
["[DNT] Torentia Phase Aura"] = {
1230262,
},
["[Do not use]Mega Arcane Transformation"] = {
1230265,
1230369,
},
["Icy Onslaught"] = {
1230272,
1230273,
},
["Observer's Soul Fetters"] = {
1230281,
1230285,
1231065,
},
["[DNT] Summon Beast"] = {
1230282,
1270252,
},
["Northwinds"] = {
1230284,
},
["Extract Pheromone"] = {
1230286,
},
["[DNT] Start Run"] = {
1230299,
},
["[DNT] Detective Mode"] = {
1230318,
},
["Void Beam - Between Wards 2 and 3 [DNT]"] = {
1230332,
},
["[DNT] Scry Ping Vehicle Visual"] = {
1230350,
},
["[DNT] Dummy Passenger Visual"] = {
1230354,
},
["[DNT] Vehicle Takeoff Leap"] = {
1230355,
},
["Escaping Civilians"] = {
1230356,
1230363,
},
["[DNT] Face Random Direction"] = {
1230359,
},
["Radiant Acumen"] = {
1230366,
},
["[DNT] Pseudopod Cosmetic"] = {
1230368,
},
["Quick Peridot"] = {
1230437,
},
["Deadly Peridot"] = {
1230439,
},
["Masterful Peridot"] = {
1230440,
},
["Versatile Peridot"] = {
1230441,
},
["Flawless Quick Peridot"] = {
1230442,
},
["Flawless Deadly Peridot"] = {
1230443,
},
["Flawless Masterful Peridot"] = {
1230444,
},
["Flawless Versatile Peridot"] = {
1230445,
},
["Quick Lapis"] = {
1230446,
},
["Deadly Lapis"] = {
1230447,
},
["Masterful Lapis"] = {
1230448,
},
["Versatile Lapis"] = {
1230449,
},
["Flawless Quick Lapis"] = {
1230450,
},
["Flawless Deadly Lapis"] = {
1230451,
},
["Flawless Masterful Lapis"] = {
1230452,
},
["Flawless Versatile Lapis"] = {
1230453,
},
["Quick Amethyst"] = {
1230454,
},
["Deadly Amethyst"] = {
1230455,
},
["Masterful Amethyst"] = {
1230456,
},
["Versatile Amethyst"] = {
1230457,
},
["Flawless Quick Amethyst"] = {
1230458,
},
["Flawless Deadly Amethyst"] = {
1230459,
},
["Flawless Masterful Amethyst"] = {
1230460,
},
["Flawless Versatile Amethyst"] = {
1230461,
},
["Quick Garnet"] = {
1230462,
},
["Deadly Garnet"] = {
1230463,
},
["Masterful Garnet"] = {
1230464,
},
["Versatile Garnet"] = {
1230465,
},
["Flawless Quick Garnet"] = {
1230466,
},
["Flawless Deadly Garnet"] = {
1230467,
},
["Flawless Masterful Garnet"] = {
1230468,
},
["Flawless Versatile Garnet"] = {
1230469,
},
["Powerful Eversong Diamond"] = {
1230470,
1258209,
},
["Telluric Eversong Diamond"] = {
1230471,
1258210,
},
["Stoic Eversong Diamond"] = {
1230472,
},
["Indecipherable Eversong Diamond"] = {
1230473,
},
["Kaleidoscopic Prism"] = {
1230474,
},
["Sin'dorei Lens"] = {
1230475,
},
["Sunglass Vial"] = {
1230476,
},
["Prismatic Focusing Iris"] = {
1230477,
1251906,
1252383,
1252389,
1252411,
},
["Stabilizing Gemstone Bandolier"] = {
1230478,
1251905,
},
["Loa Worshiper's Band"] = {
1230479,
1251904,
},
["Harandar Peridot Prism"] = {
1230481,
},
["Amani Lapis Prism"] = {
1230482,
},
["Tenebrous Amethyst Prism"] = {
1230483,
},
["Sanguine Garnet Prism"] = {
1230484,
},
["Masterwork Sin'dorei Band"] = {
1230485,
},
["Masterwork Sin'dorei Amulet"] = {
1230486,
},
["Signet of Azerothian Blessings"] = {
1230487,
1251902,
},
["Thalassian Phoenix Torque"] = {
1230488,
1251815,
},
["Gleaming Copper Band"] = {
1230489,
},
["Nocturnal Charm"] = {
1230490,
},
["Silvermoon Focusing Shard"] = {
1230491,
},
["Silvermoon Loupes"] = {
1230492,
},
["Fantastic Font Focuser"] = {
1230493,
},
["Bold Biographer's Bifocals"] = {
1230494,
},
["Sin'dorei Enchanter's Crystal"] = {
1230495,
},
["Sin'dorei Jeweler's Loupes"] = {
1230496,
},
["Improved Right-Handed Magnifying Glass"] = {
1230497,
},
["Sin'dorei Scribe's Spectacles"] = {
1230498,
},
["Monologuer's Chalice"] = {
1230499,
1235258,
1235264,
1235266,
},
["Determined Heliotrope"] = {
1230500,
},
["Cognitive Heliotrope"] = {
1230501,
},
["Enduring Heliotrope"] = {
1230502,
},
["Thalassian Competitor's Signet"] = {
1230503,
},
["Thalassian Competitor's Amulet"] = {
1230504,
},
["[DNT] Pseudopod Eject"] = {
1230508,
},
["Mana Sacrifice"] = {
1230513,
1230529,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Glubtok"] = {
1230514,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Walden"] = {
1230516,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Silverlaine"] = {
1230518,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Gargolmar"] = {
1230519,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Thespia"] = {
1230520,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Steamrigger"] = {
1230521,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Foe Reaper"] = {
1230522,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Chrono-Lord"] = {
1230523,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Broggok"] = {
1230524,
},
["11.1.5 Repeatable Event - Dastardly Duos - Tracking - Boss Defeated - Rattlegore"] = {
1230525,
},
["Increment Quest Objective (DNT)"] = {
1230528,
},
["Rommath Anim [DNT]"] = {
1230540,
},
["Against the Dark Horde"] = {
1230541,
1230542,
},
["Taking Projector"] = {
1230543,
},
["Spore-flecked"] = {
1230544,
},
["[DNT] Fungal Feast"] = {
1230546,
},
["[DNT] Void Gate Destroyed"] = {
1230547,
},
["Niblet"] = {
1230550,
1230555,
},
["Void Flesh"] = {
1230553,
1230556,
},
["\"Challenging\" Hot Dog"] = {
1230570,
},
["[DNT] Stalker Corpse Arrow"] = {
1230582,
},
["Event send if Condition Met and Cancel Timepiece Aura [DNT]"] = {
1230591,
},
["[DNT] Accept Quest"] = {
1230594,
1231260,
1251493,
},
["Race Times: Oasis Overdrive"] = {
1230599,
},
["Ethereal Core"] = {
1230600,
1230648,
},
["Portal Set [DNT]"] = {
1230602,
},
["Book in Dog Mouth"] = {
1230607,
},
["Dazing Gauntlet"] = {
1230608,
},
["Assign Portal World States [DNT]"] = {
1230618,
},
["NullBomb - Override"] = {
1230622,
},
["Nullbpmb - Override"] = {
1230627,
},
["Tracking Aura - Cooking [DNT]"] = {
1230629,
1240295,
},
["Odd Infection"] = {
1230631,
},
["[DNT] Frayed Thread Acquired Aura"] = {
1230644,
},
["Pack of Runed Ethereal Crests"] = {
1230660,
},
["Satchel of Carved Ethereal Crests"] = {
1230662,
1245639,
},
["Pouch of Weathered Ethereal Crests"] = {
1230663,
},
["Glorious Cluster of Gilded Ethereal Crests"] = {
1230665,
},
["Celebratory Pack of Runed Ethereal Crests"] = {
1230667,
},
["Triumphant Satchel of Carved Ethereal Crests"] = {
1230668,
},
["DUMMY - You're in a Dome! [DNT]"] = {
1230672,
},
["Spaghettification"] = {
1230674,
1230675,
},
["Add [DNT] Test Standing Lamp to storage"] = {
1230677,
},
["Add [DNT] Test Folk Plain Door to storage"] = {
1230678,
},
["Add [DNT] Test Rugged Fireplace to storage"] = {
1230679,
},
["Add [DNT] Test Folk Small Chandelier to storage"] = {
1230680,
},
["Add [DNT] Test Folk Large Chandelier to storage"] = {
1230681,
},
["[DNT] Scrying End Summon"] = {
1230682,
},
["[DNT] Monstrous Voidscythe Attack"] = {
1230684,
},
["Righteous Faith"] = {
1230685,
},
["Let's Head Back"] = {
1230686,
},
["[DNT] Gorging - Anim"] = {
1230687,
},
["Ordered Vigilance"] = {
1230688,
},
["[DNT] Gorging - Meat"] = {
1230689,
},
["Cosmic Crush"] = {
1230690,
1230691,
1230692,
},
["[DNT] Fear Area"] = {
1230694,
},
["DUMMY - You're Crossing a Dome Threshold! [DNT]"] = {
1230701,
},
["Void Gorged"] = {
1230707,
},
["Sand Devil"] = {
1230713,
1230714,
},
["[DNT] Gorged with Strife Proc Aura"] = {
1230715,
},
["Distribute Lots of Leaflets"] = {
1230718,
},
["Refulgent Copper Ingot"] = {
1230761,
},
["Gloaming Alloy"] = {
1230762,
},
["Sterling Alloy"] = {
1230763,
},
["Thalassian Master Repair Hammer"] = {
1230765,
},
["Murder Row Fleet Feet"] = {
1230766,
1237361,
1237362,
},
["Knight-Commander's Palisade"] = {
1230767,
1237608,
1239399,
},
["Murder Row Fishhook"] = {
1230768,
1237874,
1237882,
1250528,
1250529,
},
["Sunforged Blacksmith's Hammer"] = {
1230769,
},
["[DNT] Phase Fatestealer Cosmetic"] = {
1230771,
},
["Hammer of Perdition [DNT]"] = {
1230774,
},
["[DNT] Kill Karion"] = {
1230776,
},
["Summon Bronze Drake"] = {
1230777,
},
["[DNT] Kill Karion Missile"] = {
1230778,
},
["[DNT] Kill Karion Target Finder"] = {
1230785,
},
["test test test (Hufton)"] = {
1230787,
},
["[DNT] Kill Karion Periodic Aura"] = {
1230788,
},
["[DNT] [AUTOGEN] Add Decor 916 To Storage"] = {
1230793,
},
["[DNT] Lothraxion Fire Fists"] = {
1230803,
},
["Camberon Explains His Cauldron"] = {
1230805,
},
["Sacred Armaments"] = {
1230810,
1230813,
},
["Entropic Extract"] = {
1230854,
},
["Composite Flora"] = {
1230855,
1248781,
},
["Wondrous Synergist"] = {
1230856,
},
["Voidlight Potion Cauldron"] = {
1230857,
},
["Light's Preservation"] = {
1230858,
1235568,
},
["Potion of Recklessness"] = {
1230859,
1236994,
1248832,
},
["Draught of Rampant Abandon"] = {
1230860,
1236998,
1237154,
1248834,
},
["Primal Philosopher's Stone"] = {
1230861,
1244876,
},
["Potion of Devoured Dreams"] = {
1230862,
1239479,
1248831,
},
["Potion of Zealotry"] = {
1230863,
1238443,
1248796,
},
["Amani Extract"] = {
1230864,
1263074,
},
["Lightfused Mana Potion"] = {
1230865,
1236648,
1244942,
},
["Silvermoon Health Potion"] = {
1230866,
1234768,
},
["Void-Shrouded Tincture"] = {
1230867,
1248839,
},
["Refreshing Serum"] = {
1230868,
},
["Light's Potential"] = {
1230869,
1236616,
1243219,
},
["Haranir Phial of Finesse"] = {
1230870,
1236767,
},
["Haranir Phial of Ingenuity"] = {
1230872,
1239755,
1248848,
},
["Haranir Phial of Perception"] = {
1230873,
1236763,
1248849,
},
["Cauldron of Sin'dorei Flasks"] = {
1230874,
},
["Flask of Thalassian Resistance"] = {
1230875,
1235057,
},
["Flask of the Magisters"] = {
1230876,
1235108,
1248845,
},
["Flask of the Blood Knights"] = {
1230877,
1235110,
1248842,
},
["Flask of the Shattered Sun"] = {
1230878,
1235111,
1248840,
},
["Vicious Thalassian Flask of Honor"] = {
1230883,
1239355,
},
["Magister's Alchemist Stone"] = {
1230885,
1280591,
},
["Enlightenment Tonic"] = {
1230886,
},
["Transmute: Mote of Wild Magic"] = {
1230887,
},
["Transmute: Mote of Pure Void"] = {
1230888,
},
["Transmute: Mote of Primal Energy"] = {
1230889,
},
["Transmute: Mote of Light"] = {
1230890,
},
["Box of Rocks"] = {
1230891,
},
["Bouquet of Herbs"] = {
1230892,
1248784,
},
["School of Gems"] = {
1230893,
1248787,
},
["[DNT] Sacred Armament"] = {
1230894,
},
["Lothraxion's Holy Flame"] = {
1230898,
1231784,
},
["[DNT] Arena Override 01"] = {
1230904,
},
["[DNT] Arena Override 02"] = {
1230905,
},
["[DNT] Arena Override 03"] = {
1230906,
},
["Abundance - Phase 1 Aura"] = {
1230909,
},
["Cosmetic Orbs"] = {
1230910,
},
["[DNT] Powered Up"] = {
1230911,
1230913,
1231303,
},
["Cosmetic - SitGround - Breakable"] = {
1230919,
},
["Enter GM3"] = {
1230920,
},
["Ethernova"] = {
1230921,
1233699,
1233700,
1233701,
},
["Nexus Detonation"] = {
1230923,
1232115,
1232129,
1232208,
1232209,
1232212,
},
["In Progress State"] = {
1230928,
},
["Etherwave"] = {
1230929,
},
["Nexus Explosion"] = {
1230932,
},
["Domanaar Stronghold"] = {
1230934,
},
["[DNT] Void Orb - Power Node - Interact"] = {
1230936,
},
["[DNT] [AUTOGEN] Add Decor 922 To Storage"] = {
1230949,
},
["[DNT] [AUTOGEN] Add Decor 923 To Storage"] = {
1230950,
},
["[DNT] [AUTOGEN] Add Decor 924 To Storage"] = {
1230951,
},
["Collect Elodor Barrel"] = {
1230952,
},
["Collect Argussian Crate"] = {
1230953,
},
["[DNT] [AUTOGEN] Add Decor 927 To Storage"] = {
1230954,
},
["[DNT] [AUTOGEN] Add Decor 928 To Storage"] = {
1230955,
},
["[DNT] [AUTOGEN] Add Decor 929 To Storage"] = {
1230956,
},
["[DNT] [AUTOGEN] Add Decor 930 To Storage"] = {
1230957,
},
["[DNT] [AUTOGEN] Add Decor 931 To Storage"] = {
1230958,
},
["[DNT] [AUTOGEN] Add Decor 932 To Storage"] = {
1230960,
},
["[DNT] [AUTOGEN] Add Decor 933 To Storage"] = {
1230961,
},
["[DNT] [AUTOGEN] Add Decor 934 To Storage"] = {
1230962,
},
["[DNT] [AUTOGEN] Add Decor 935 To Storage"] = {
1230963,
},
["[DNT] [AUTOGEN] Add Decor 936 To Storage"] = {
1230964,
},
["[DNT] [AUTOGEN] Add Decor 937 To Storage"] = {
1230965,
},
["[DNT] [AUTOGEN] Add Decor 938 To Storage"] = {
1230966,
},
["[DNT] [AUTOGEN] Add Decor 939 To Storage"] = {
1230967,
},
["[DNT] [AUTOGEN] Add Decor 940 To Storage"] = {
1230968,
},
["[DNT] [AUTOGEN] Add Decor 941 To Storage"] = {
1230969,
},
["[DNT] [AUTOGEN] Add Decor 942 To Storage"] = {
1230970,
},
["[DNT] [AUTOGEN] Add Decor 943 To Storage"] = {
1230971,
},
["Collect Lordaeron Rectangular Rug"] = {
1230972,
},
["[DNT] [AUTOGEN] Add Decor 945 To Storage"] = {
1230973,
},
["[DNT] [AUTOGEN] Add Decor 946 To Storage"] = {
1230974,
},
["[DNT] [AUTOGEN] Add Decor 947 To Storage"] = {
1230975,
},
["Collect Forsaken Spiked Brazier"] = {
1230976,
},
["Collect Large Forsaken Spiked Brazier"] = {
1230977,
},
["Installing Engine"] = {
1230981,
},
["Installing Exhaust"] = {
1230982,
},
["Installing Battery"] = {
1230983,
},
["Installing Seat"] = {
1230984,
},
["Installing Wheels"] = {
1230985,
},
["Installing Handlebars"] = {
1230986,
},
["Learn Spell: Voidfire Deathcycle"] = {
1230987,
1231019,
},
["Generic Manifestation"] = {
1230993,
1230994,
1230995,
},
["Fission"] = {
1231004,
1231005,
1231194,
},
["Summon Arcane Manifestation"] = {
1231006,
1231007,
1231008,
},
["Astral Surge"] = {
1231009,
1236207,
},
["Frozen Shackles"] = {
1231016,
},
["[DNT] Scrying Vehicle Departure Teleport - Demon Creator"] = {
1231017,
},
["[DNT] Holy Cone"] = {
1231018,
1232069,
1232083,
},
["[DNT] Holy Dissolve + transform invis stalker"] = {
1231020,
1253460,
},
["[DNT] Corpse Holy Fire"] = {
1231021,
},
["Abundance Buff - TEST"] = {
1231031,
},
["Crash!"] = {
1231032,
},
["Void Engine Burst"] = {
1231033,
},
["Tracking Aura - Gathering [DNT]"] = {
1231034,
1240296,
},
["Mod Scale 105-130%"] = {
1231038,
},
["[DNT] Phase Rampager"] = {
1231039,
},
["Move?"] = {
1231041,
},
["Weapons!"] = {
1231042,
},
["Untethered Energy"] = {
1231043,
},
["Offer Handcrafted Toy"] = {
1231045,
},
["[DNT] Scry Departure Teleport Cover"] = {
1231052,
},
["[DNT] Scrying Cancel Stalker"] = {
1231055,
},
["[DNT] Scry Arrive Teleport Cover"] = {
1231056,
},
["[DNT] Arathi Helmet"] = {
1231058,
},
["Tail Flip"] = {
1231061,
},
["Abundant Kickstart"] = {
1231062,
},
["Tagged for Extraction"] = {
1231063,
},
["Get Back in the Fight!"] = {
1231064,
},
["Champion from Azmerloth"] = {
1231072,
},
["Vehicle [DNT]"] = {
1231074,
1231075,
1231178,
1231179,
1231181,
1231182,
1266129,
},
["[DNT] Copy Appearance"] = {
1231076,
1261931,
},
["[DNT] Power Dissipating"] = {
1231081,
},
["Enemy Aura Test"] = {
1231089,
},
["Coiled Stargorger Lure"] = {
1231090,
},
["HOUSING WOODCUTTER ANIM TEST - ZGS"] = {
1231096,
},
["Cosmic Rip"] = {
1231097,
},
["Depleted K'areshi Battery"] = {
1231099,
1231104,
1231107,
},
["Swiftpaw"] = {
1231110,
},
["Quizzical Help"] = {
1231115,
},
["Summon Army"] = {
1231116,
},
["Quizzical Life"] = {
1231117,
},
["Quizzical Boost"] = {
1231118,
},
["[DNT] Interact Buffer"] = {
1231125,
},
["Midnight Prospecting"] = {
1231127,
},
["Midnight Crushing"] = {
1231132,
},
["Null Breath"] = {
1231144,
1231146,
1238892,
1238895,
1247555,
1247556,
1247565,
1261355,
1277199,
1277214,
},
["[DNT] Velf Carry Box"] = {
1231145,
},
["Oblivion Claws"] = {
1231165,
1231166,
1231174,
},
["[DNT] Devour on Death"] = {
1231210,
1233365,
1234063,
1270867,
1283092,
1283106,
},
["[DNT] Consumptor Summon"] = {
1231213,
},
["[DNT] Consumptor Summon - Periodic Aura"] = {
1231214,
1234061,
1270863,
1270870,
},
["Veiling Mana Shroud"] = {
1231217,
1231221,
},
["Veiling Mana Ward"] = {
1231220,
},
["[DNT] Chance to Devour on Death"] = {
1231225,
1234062,
1270871,
1271312,
},
["Black Blood Blower"] = {
1231232,
1231240,
1231243,
},
["[DNT] Blood Dissolve Out"] = {
1231241,
},
["[DNT] Worm Chomp"] = {
1231253,
1250062,
},
["Push the Button!"] = {
1231257,
},
["Felfire Core"] = {
1231262,
1231353,
},
["[DNT] Worm Chomp - Emerge"] = {
1231265,
1250065,
},
["[DNT] On Approach"] = {
1231268,
1241504,
1242098,
1282852,
},
["Fireworks!"] = {
1231271,
},
["Revealed!"] = {
1231279,
},
["AI Brains - WALean Upper, Stand Lower - Breakable (DNT)"] = {
1231290,
},
["Fetid Inoculation"] = {
1231291,
},
["Summon Swarmer"] = {
1231294,
1231320,
},
["[DNT] Remix Credit - Collect/Other"] = {
1231295,
1256845,
},
["Elena Test Cover"] = {
1231296,
},
["Ping Umbric - Summon Scryer"] = {
1231298,
},
["Summoning Void Scryer"] = {
1231300,
},
["Shadowguard Assassin"] = {
1231307,
},
["Equip Untethered Weapon"] = {
1231308,
},
["Wind Grasp"] = {
1231318,
1231319,
},
["Pull Down Statue Creature Effect [DNT]"] = {
1231325,
},
["Shattered Core"] = {
1231328,
1231334,
},
["Ima Bird"] = {
1231331,
},
["Rally the Pack"] = {
1231333,
1241599,
},
["Relic of Power"] = {
1231340,
1232265,
},
["Summon Relic"] = {
1231344,
1231345,
},
["Ancient Madness"] = {
1231346,
1304485,
},
["[DNT] Node and Wires Visibility"] = {
1231348,
},
["Mana Gorge"] = {
1231352,
1231363,
},
["Equipping Untethered Weapon"] = {
1231354,
},
["Appropriated S.E.L.F.I.E. Camera"] = {
1231357,
},
["Mana Feast"] = {
1231360,
1231361,
1242628,
1242629,
1244644,
},
["Follow Periodic"] = {
1231364,
},
["Signal Kuri"] = {
1231367,
1231371,
1231459,
1231460,
1231462,
1231463,
1231465,
1231467,
},
["Portal: Infinite Bazaar - Dalaran"] = {
1231368,
},
["Obtain Mask"] = {
1231372,
},
["[DNT] Accept Quest Credit - Legion Remix - Paladin Craft Barding Cover"] = {
1231373,
},
["Copy Visage"] = {
1231374,
},
["Move to Console"] = {
1231391,
1231392,
1231393,
},
["[DNT] Demoralizing Shout - Cosmetic"] = {
1231395,
},
["Phase-Hardened"] = {
1231396,
},
["Silk Blast"] = {
1231403,
},
["[DNT] 11.2 - Karesh - Eco Dome - Sound Squisher"] = {
1231410,
},
["Turbulent Void"] = {
1231412,
},
["Discarded Land Mine"] = {
1231413,
},
["[DNT] Gomphusta Decay"] = {
1231415,
},
["Smoldering Devotion"] = {
1231437,
},
["Disposing of Explosives"] = {
1231440,
1231627,
},
["Not Sneaking"] = {
1231442,
1235117,
},
["Errant Explosion"] = {
1231443,
1231446,
1231478,
1231496,
},
["Umbral Stomp"] = {
1231445,
},
["Sanding"] = {
1231447,
},
["Scry Highlight [DNT]"] = {
1231450,
},
["Ping Bunny for Objective"] = {
1231452,
},
["Get Zarat's Head"] = {
1231454,
},
["[DNT] Scry Ping Vehicle - Objective 1 Complete"] = {
1231480,
},
["[DNT] Scry Ping Vehicle - Objective 2 Complete"] = {
1231485,
},
["[DNT] Scry Ping Vehicle - Objective 3 Complete"] = {
1231486,
},
["Overgorged Burst"] = {
1231494,
},
["Cancel Scry Highlight [DNT]"] = {
1231495,
},
["Overgorged"] = {
1231497,
},
["Zapper's Zapper"] = {
1231499,
1238945,
},
["Vengeful Fury"] = {
1231506,
},
["[DNT] Dummy Ping - Entered Trigger"] = {
1231522,
},
["Collect Elegant Padded Chair"] = {
1231527,
},
["Collect Elegant Padded Footstool"] = {
1231528,
},
["[DNT] [AUTOGEN] Add Decor 986 To Storage"] = {
1231529,
},
["Collect Elegant Wooden Dresser"] = {
1231531,
},
["Collect Small Elegant End Table"] = {
1231532,
},
["Collect Ornate Weapon Rack"] = {
1231533,
},
["Collect Elegant Elven Barrel"] = {
1231534,
},
["[DNT] [AUTOGEN] Add Decor 991 To Storage"] = {
1231535,
},
["Collect Open Elven Wood Crate"] = {
1231536,
},
["[DNT] [AUTOGEN] Collect Open Elegant Elven Barrel - DO NOT USE - duplicate"] = {
1231537,
},
["[DNT] [AUTOGEN] Add Decor 994 To Storage"] = {
1231539,
},
["Prime Sequence"] = {
1231567,
1231568,
1231569,
1237322,
},
["Start Console"] = {
1231571,
},
["[DNT] Worm Chomp - Trigger Aura"] = {
1231572,
1250064,
},
["[DNT] Worm Chomp - Ping Vehicle"] = {
1231573,
1250063,
},
["AI Brains - Void Elf - Play Music Breakable [DNT]"] = {
1231574,
},
["[DNT] You Clone Cosmetic Aura"] = {
1231575,
1261937,
},
["Marking with Flare"] = {
1231576,
},
["[DNT] Ping Stormrider"] = {
1231577,
},
["Storm Toss"] = {
1231584,
},
["[DNT] Destroy Ping"] = {
1231606,
},
["Void Swarm"] = {
1231610,
1231680,
1272955,
1272957,
1273027,
1273033,
},
["Swarming Void"] = {
1231613,
1231679,
},
["Cancel Tether [DNT]"] = {
1231619,
},
["Enspored"] = {
1231626,
},
["Behold!"] = {
1231630,
1231649,
1231655,
1231659,
1231660,
1231880,
1236428,
1243991,
1269949,
1278228,
1285957,
1285958,
},
["Kickbomb"] = {
1231631,
1231749,
},
["[DNT] Maintain Scry Highlight Aura"] = {
1231640,
},
["Disturbed Sands"] = {
1231664,
},
["Miniature Reshi Sandgarden"] = {
1231665,
},
["Stomp Kelp"] = {
1231670,
1231672,
1266435,
1266746,
1266747,
1266749,
},
["Hyperlight Blast"] = {
1231674,
},
["[DNT] Hammer Throw"] = {
1231684,
},
["Calculated Recuperation"] = {
1231690,
},
["Untethered Charge"] = {
1231691,
},
["Prey Teleport - Eversong - Suncrown [DNT]"] = {
1231693,
},
["Wrap Slicer"] = {
1231701,
},
["Extinguish The Stars"] = {
1231716,
1231717,
1232391,
},
["Activate Manaforge 01"] = {
1231718,
},
["Invoke Collector"] = {
1231719,
1231720,
1254321,
},
["Console Activate Collector"] = {
1231721,
1231722,
1231723,
},
["Boss Energize"] = {
1231724,
1254022,
},
["Defeated Aura"] = {
1231725,
},
["[DNT] Maella Backflip"] = {
1231727,
},
["Ensemble: Runespeaker Wraps"] = {
1231729,
},
["Ensemble: Stormborne Wraps"] = {
1231730,
},
["Ensemble: Legion Hunter's Capes"] = {
1231731,
},
["Ensemble: Cloaks of the Lost Combatant"] = {
1231732,
},
["Ensemble: Cloaks of the Lost Gladiator"] = {
1231733,
},
["Ensemble: Shrouds of Azj'Aqir"] = {
1231734,
},
["Ensemble: Druidic Fur Drapes"] = {
1231735,
},
["Ensemble: Shrouds of the Lost Deathwyrms"] = {
1231736,
},
["Ensemble: Cloaks of the Fel Battler"] = {
1231737,
},
["Ensemble: Cloaks of the Ironskin Gladiator"] = {
1231738,
},
["Ensemble: Cloaks of Silken Knowledge"] = {
1231739,
},
["Ensemble: Dalaran's Finest Silken Cloaks"] = {
1231740,
},
["Ensemble: Drapes of Devouring Night"] = {
1231741,
},
["Ensemble: Drapes of Eredar Finery"] = {
1231742,
},
["Ensemble: Argussian Demonsbane Cloaks"] = {
1231743,
},
["Ensemble: Cloaks of the Antoran Guard"] = {
1231744,
},
["Ensemble: Eredar Battle Capes"] = {
1231745,
},
["Ensemble: Cloaks of the Green Mountains"] = {
1231746,
},
["Tasting"] = {
1231747,
1266884,
},
["[DNT] Anims: AdvFly Replacements to Fly"] = {
1231756,
},
["Mother of All Booms"] = {
1231757,
1231762,
},
["Mana Tangle"] = {
1231760,
1231761,
1233160,
1233372,
1233792,
},
["Repeatable Event - Dastardly Duos - Achievement Created enough tombstones"] = {
1231766,
},
["Fly to Krasus' Landing"] = {
1231771,
},
["Chest Credit [DNT]"] = {
1231786,
},
["Runestone Credit [DNT]"] = {
1231788,
},
["[DNT] Portal to Dalaran - Krasus' Landing"] = {
1231793,
},
["[DNT] Ping Stalker Clone"] = {
1231795,
},
["Arcane Snare"] = {
1231799,
},
["[DNT] Ping Stalker Clone - Objective"] = {
1231800,
},
["Dark Alacrity"] = {
1231804,
},
["Light of the Redeemer"] = {
1231808,
},
["Uncontrolled"] = {
1231811,
},
["Vehicle Destroyed- Teleport"] = {
1231812,
1232471,
1232629,
},
["Dryad Appears"] = {
1231815,
},
["Inspect Ward"] = {
1231816,
1231819,
1231820,
1231823,
},
["[DNT] Sit on Crate"] = {
1231825,
1231832,
},
["[DNT] Hold Arathi Plans"] = {
1231827,
},
["Call Out the Baddies"] = {
1231828,
},
["Call Out the Baddies 2"] = {
1231829,
},
["[DNT] Lamplighter's Torch"] = {
1231830,
},
["Call Out the Baddies 3"] = {
1231831,
},
["Placing Manacell"] = {
1231846,
},
["Devouring Gaze"] = {
1231847,
},
["[DNT] Hold Chest"] = {
1231848,
},
["Phantom Slash"] = {
1231849,
},
["Fragmented Keystone"] = {
1231856,
},
["Fade In/Out"] = {
1231857,
1232472,
1232630,
1232750,
},
["Ping Ethereal Game Object [DNT]"] = {
1231861,
},
["Attuning Wardbreaker"] = {
1231862,
1231864,
},
["Petrification Curse"] = {
1231867,
},
["Absorb Test"] = {
1231870,
},
["Shockwave Slam"] = {
1231871,
1240005,
},
["Lance Throw"] = {
1231875,
},
["Teleport From the Future"] = {
1231876,
},
["[DNT] Accept Quest Credit - Legion Remix - Rogue Mathias Missions Accept Cover"] = {
1231877,
},
["[DNT] Dummy - Pact Backup"] = {
1231878,
1231879,
},
["Back to the Future"] = {
1231881,
},
["[DNT] Cave Condition"] = {
1231889,
},
["Collect Stormwind Hall Rug"] = {
1231895,
},
["Voidstar"] = {
1231909,
1231921,
1231925,
1232397,
},
["Corespark Impale"] = {
1231915,
1231917,
1231919,
1231923,
1257112,
1257113,
1257114,
1257115,
},
["[DNT] Push Item Template"] = {
1231926,
},
["[DNT] Give Khaz Algar Orphan Whistle"] = {
1231927,
},
["Remove Skibbles Guardian Aura"] = {
1231928,
},
["Shadow Spittle"] = {
1231931,
},
["Void Spray"] = {
1231935,
1239677,
1278983,
},
["Arsenal: Children's Stormwind Guard Weapon Set"] = {
1231936,
},
["Arsenal: Children's Orgrimmar Guard Weapon Set"] = {
1231938,
},
["Skibbles's Sword"] = {
1231943,
},
["Silk Drip"] = {
1231944,
},
["Destien's Glasses"] = {
1231945,
1234028,
},
["Barrier Swap"] = {
1231949,
},
["Attune Wrappings"] = {
1231954,
1231955,
1237240,
},
["Enchant Silk"] = {
1231956,
},
["Write Letter Sound + Work emote [DNT]"] = {
1231959,
},
["Threadis's Bot"] = {
1231965,
},
["Threadis's Rocket Drill Picture"] = {
1231966,
},
["Threadis's Cast Web"] = {
1231967,
},
["Security's Held Clipboard"] = {
1231968,
1263159,
},
["Wrapping up the Food!"] = {
1231970,
},
["Nerubian Silk Weaving"] = {
1231971,
},
["Complete Wonderous Weave Puzzle [DNT]"] = {
1231972,
},
["Remove Destien Guardian Aura"] = {
1231974,
},
["Remove Threadis Guardian Aura"] = {
1231975,
},
["Remove Kitzy Guardian Aura"] = {
1231976,
1234241,
},
["Versatile Arcanocrystal Cluster"] = {
1231978,
},
["Azshara's Riptide"] = {
1231979,
1231980,
},
["Legion's Brand"] = {
1231981,
1234402,
1234403,
1234404,
1234405,
1234406,
},
["Fel Touched"] = {
1231982,
},
["[DNT] Alleria Line Attack"] = {
1231983,
},
["[DNT] Alleria Directed Attack"] = {
1231988,
1231989,
1231990,
1231994,
},
["Mark of the Prey"] = {
1231992,
},
["Sleep While Sitting Chair"] = {
1231996,
1303845,
},
["Untethered Xy'bucha"] = {
1231999,
1232001,
1232002,
1232003,
1232006,
1232007,
},
["[DNT] Void Elf Arrival"] = {
1232000,
},
["[DNT] Blood Elf Painting"] = {
1232008,
1303844,
},
["[DNT] Entropic Embrace NPC"] = {
1232010,
},
["Visions"] = {
1232011,
},
["Serrated Fists"] = {
1232012,
},
["[DNT] Water Pool"] = {
1232016,
},
["Chowdar's Favorite Ribbon"] = {
1232024,
},
["Prey Affix: Grounded!"] = {
1232035,
},
["[DNT] Astre Void Transform"] = {
1232042,
},
["Scroll in Cat Mouth"] = {
1232061,
},
["Squall Braced Attire"] = {
1232072,
},
["Girded Mist Attire"] = {
1232075,
},
["Rainy Day Attire"] = {
1232081,
},
["Waterproof Attire"] = {
1232085,
},
["[DNT] Alleria Cool Move"] = {
1232098,
},
["[DNT] Terminas Trap - Jump - Vehicle"] = {
1232099,
},
["[DNT] 12.0 Z4 - Local 01 - The Void Peers Back - Q06 - Matrean transforms - Buff Only (DAS)"] = {
1232109,
},
["Fashion Sin"] = {
1232110,
},
["Scale the Spire"] = {
1232123,
1232124,
1232174,
},
["Nexus Shrapnel"] = {
1232130,
},
["Combat Phase Aura [DNT]"] = {
1232131,
},
["Failsafe Casting"] = {
1232147,
},
["Embrace the Storm"] = {
1232189,
},
["The First Satyr's Spaulders"] = {
1232194,
},
["[DNT] Highlight Scout Ping - Cancel"] = {
1232195,
},
["[DNT] Alleria Shoot Cosmetic"] = {
1232196,
},
["[DNT] Arator Shield Cover"] = {
1232197,
},
["[DNT] Arator Shield Bash Ping"] = {
1232198,
},
["Allarator Kill Credit (DNT)"] = {
1232199,
},
["[DNT] Cancel Arena Auras by Label"] = {
1232201,
},
["[DNT] Cancel Arena Auras by Label - EXTRA BUTTONS"] = {
1232204,
},
["Echo of the Prowler"] = {
1232206,
},
["[DNT] Arena Transition Stumble"] = {
1232210,
},
["Awakening Manifestations"] = {
1232213,
1232215,
1232219,
1232255,
1232293,
1232301,
1232303,
1232305,
},
["[DNT] Override Aura"] = {
1232214,
1251550,
},
["[DNT] Bubble Attack Impact"] = {
1232220,
},
["Echo of the Lumberer"] = {
1232223,
},
["[DNT] Bubble Attack Target Finder"] = {
1232224,
},
["[DNT] Bubble Attack Periodic Aura"] = {
1232226,
},
["Shadowtrade Imports"] = {
1232229,
1232258,
1232261,
1232267,
1232276,
1232278,
1232587,
1232589,
1232654,
1232655,
1232664,
},
["Shadowtrade Import"] = {
1232231,
1232652,
1232659,
1232665,
},
["[DNT] Override Aura - Bear"] = {
1232233,
},
["Drinking Tea"] = {
1232236,
1232264,
1282991,
},
["Temporal Retaliation"] = {
1232259,
1232262,
1234417,
1234418,
1234419,
1234420,
1234421,
1257172,
},
["Floating Book"] = {
1232266,
},
["[DNT] Void Dissolve In - Quick 1s"] = {
1232277,
},
["1 - Wave 1 Spawn Event"] = {
1232288,
},
["Mending Leech"] = {
1232290,
1232298,
},
["[DNT] Repeatable Event - Dastardly Duos - Push Key"] = {
1232292,
},
["Friendly Fire"] = {
1232294,
},
["[DNT] Summon Arator"] = {
1232296,
1232297,
1232347,
},
["Play Nice, Play Fair"] = {
1232299,
1234016,
},
["Combat Anim [DNT]"] = {
1232304,
},
["Send to Taplist"] = {
1232314,
},
["Null Mantle"] = {
1232315,
1263269,
},
["Ping the Void Elf for Credit and Clone Scene"] = {
1232319,
},
["Seal the Forge"] = {
1232327,
1232329,
1232388,
1232392,
1234728,
1234732,
1234746,
},
["Arator Summon"] = {
1232341,
},
["Remove Collector Energize"] = {
1232342,
},
["Void Screech"] = {
1232343,
1232348,
1232359,
},
["Lady Liadrin Dragonhawk"] = {
1232344,
},
["[DNT] Cancell All"] = {
1232350,
},
["Rogue Appears"] = {
1232357,
},
["Suffocating Void"] = {
1232360,
1232366,
1232376,
1239706,
1243576,
1243583,
1254288,
1254289,
1271417,
1287398,
1291939,
1292754,
1294552,
},
["[DNT] Cosmetic - Kneel Emote (Loop)"] = {
1232361,
},
["Ensemble: Midnight Sweatsuit"] = {
1232362,
},
["Lounge + Wine [DNT]"] = {
1232363,
},
["Lounge + Wine (Blended) [DNT]"] = {
1232365,
},
["Ensemble: Azure Sweatsuit"] = {
1232368,
},
["Ensemble: Sepia Sweatsuit"] = {
1232370,
},
["Ensemble: Grassy Sweatsuit"] = {
1232371,
},
["Ensemble: Cloudy Sweatsuit"] = {
1232372,
},
["Ensemble: Deep Sweatsuit"] = {
1232373,
},
["Ensemble: Camo Sweatsuit"] = {
1232374,
},
["Ensemble: Brick Sweatsuit"] = {
1232375,
},
["Dread Mortar"] = {
1232399,
1232403,
1232404,
1232405,
1285636,
},
["Unstable Surge"] = {
1232407,
1232408,
1232409,
1232410,
},
["Quick Arcanocrystal Cluster"] = {
1232416,
},
["[DNT] Umbric Create Portal"] = {
1232417,
},
["Deadly Arcanocrystal Cluster"] = {
1232418,
},
["Masterful Arcanocrystal Cluster"] = {
1232419,
},
["Hungering Shard of Ancient Mana"] = {
1232420,
},
["Energized Ley Crystal"] = {
1232421,
},
["Blossom of the Emerald Dream"] = {
1232422,
},
["Mana Gem of the Kirin Tor"] = {
1232423,
},
["Blessed Argunite"] = {
1232424,
},
["Fortified Arcanocrystal Shard"] = {
1232425,
},
["Powerful Arcanocrystal Shard"] = {
1232426,
},
["Remix Time"] = {
1232427,
1236723,
},
["Push Action Set to Guard"] = {
1232428,
},
["[PH] Placeholder"] = {
1232430,
},
["[DNT] Torentia Death Cosmetic"] = {
1232431,
},
["Battle-Weary"] = {
1232434,
},
["Deposit Resources"] = {
1232437,
1235665,
1240498,
1240499,
},
["Ensemble: Lively Sweatsuit"] = {
1232439,
},
["Ensemble: Faded Sweatsuit"] = {
1232440,
},
["Ensemble: Carrot Sweatsuit"] = {
1232441,
},
["Deposit Resources [DNT]"] = {
1232442,
1235666,
1240497,
1240500,
},
["Ensemble: Rosy Sweatsuit"] = {
1232443,
},
["Ensemble: Plum Sweatsuit"] = {
1232444,
},
["Ensemble: Crimson Sweatsuit"] = {
1232445,
},
["Ensemble: Violet Sweatsuit"] = {
1232446,
},
["Ensemble: Aquatic Sweatsuit"] = {
1232447,
},
["Ensemble: Snowy Sweatsuit"] = {
1232448,
},
["Ensemble: Sunny Sweatsuit"] = {
1232449,
},
["Cove Seagull Appears"] = {
1232451,
},
["[DNT] Lock Conversation Ping - Delay"] = {
1232452,
},
["Reset Visual"] = {
1232453,
},
["Brewgarden Ingredient removal - pretzel [DNT]"] = {
1232456,
1240508,
},
["Brewgarden Ingredient removal - soup [DNT]"] = {
1232457,
1240509,
},
["Brewgarden Ingredient removal - brew [DNT]"] = {
1232458,
1240510,
},
["Collector Alive"] = {
1232460,
},
["Cosmetic - Void Breath"] = {
1232461,
},
["Grasp of Emptiness"] = {
1232467,
1232470,
1232798,
1233118,
1233243,
1233248,
1260007,
1260026,
1260027,
1260061,
1260062,
1260063,
1260064,
1260081,
1260082,
1280872,
},
["Deactivate Manaforge"] = {
1232468,
},
["Fear of Seagulls"] = {
1232469,
},
["Kal'shin"] = {
1232474,
1232475,
1232635,
},
["Epoch Memento"] = {
1232494,
1232497,
1232499,
1232502,
1232504,
1233308,
1233309,
1233310,
1233311,
1233312,
1233313,
1233314,
1233315,
1233316,
1233317,
1233318,
1233322,
1233323,
1233324,
1233325,
1233326,
1233327,
1233328,
1233329,
1233330,
1233331,
1233332,
1233333,
1233334,
1233335,
1233336,
1233337,
1257554,
},
["[DNT] Scrying Screen Effect"] = {
1232495,
},
["[DNT] Cling"] = {
1232505,
1232510,
1232515,
1232517,
1253662,
},
["Scornful"] = {
1232506,
},
["[DNT] Cancel Q07 Spells"] = {
1232511,
},
["Brewgarden - Cooking aura - Pretzels [DNT]"] = {
1232512,
},
["Arcane Collector"] = {
1232518,
},
["[DNT] Summon Lothraxion"] = {
1232523,
1232530,
},
["[DNT] Lorewalker Cho Reading"] = {
1232526,
},
["Ping Arator to Support Void Elf"] = {
1232531,
},
["Placing Festival Hot Air Balloon"] = {
1232532,
1232535,
},
["Ping Arator to STOP Supporting Void Elf"] = {
1232537,
},
["Radiating Power"] = {
1232544,
1232547,
1232566,
},
["[DNT] Summon Alleria"] = {
1232546,
1232548,
},
["[DNT] Kill Shot - Root"] = {
1232561,
},
["Cleanup After Cutscene COE [DNT]"] = {
1232570,
},
["Knockback Trigger"] = {
1232573,
1242372,
1250184,
1250196,
1250198,
},
["Channel: Eat Grape (SitGround) [DNT]"] = {
1232580,
},
["[DNT] Scry Outline Friendly"] = {
1232588,
},
["[DNT] Scry Missile"] = {
1232593,
},
["Volatile Outburst"] = {
1232606,
1232607,
1232611,
1232623,
1232634,
1243151,
1243351,
},
["Pillars of Light"] = {
1232616,
},
["Pillar of Lights"] = {
1232617,
},
["Doubly Ailing"] = {
1232618,
},
["Wierd summon test thing [DNT]"] = {
1232631,
},
["[DNT] Ping Arriving Elf"] = {
1232647,
},
["[DNT] Scry Missile Outline"] = {
1232650,
},
["Barnyard Frenzy"] = {
1232660,
1232661,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Fade Away (Hufton)"] = {
1232662,
},
["Azure Sea Skiff"] = {
1232666,
1232668,
1232669,
},
["Cosmetic - Nod Off Standing Sleep Zzz"] = {
1232672,
},
["Aligned Views - Combat Phase"] = {
1232675,
},
["Light Deflection"] = {
1232688,
},
["[DNT] Summon Holy Charge On Hit"] = {
1232694,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Kill Credit"] = {
1232695,
},
["[DNT] Stay a While - DoD"] = {
1232698,
},
["[DNT] Launch Friend of the Grummles"] = {
1232699,
},
["Festival Hot Air Balloon"] = {
1232700,
1232729,
},
["11.2 Delves - Fungarians01 - V04 - Black Blood Puddle: Apply (Hufton)"] = {
1232708,
},
["[DNT] Cancel Stay a While"] = {
1232712,
1251240,
1264472,
},
["Broken Aegis"] = {
1232714,
1243705,
},
["[DNT] Aegis Tracker"] = {
1232715,
},
["[DNT] Stay A while - AAD Begin"] = {
1232716,
},
["Loom'ithar's Living Silk"] = {
1232719,
1232721,
},
["[DNT] Name and Weapon Override: Voidwalker Baleguard"] = {
1232722,
},
["Summon Xy'guts"] = {
1232723,
},
["Fleeting Energy"] = {
1232724,
},
["[DNT] Meta Jump Up"] = {
1232725,
1232727,
1232728,
1234717,
1234718,
1234719,
},
["Lindormi's Aid"] = {
1232726,
},
["Brewgarden - Cooking vehicle - Pretzels [DNT]"] = {
1232730,
},
["Hermit's Whistle"] = {
1232731,
},
["Maintain Xy'guts"] = {
1232732,
},
["Brewfest pretzels - leave vehicle [DNT]"] = {
1232733,
},
["Wildspeaker"] = {
1232739,
},
["12.0 Z4 - Bladeburrows - Void Touched Creature (DAS)"] = {
1232746,
},
["[DNT] [AUTOGEN] Add Decor 1080 To Storage"] = {
1232747,
},
["Ethereal Barrel Carry"] = {
1232748,
1246884,
1278226,
1279058,
},
["[DNT] Mod Speed Flight 0 - 20%"] = {
1232752,
},
["Tracking Quest Flag [DNT]"] = {
1232759,
1315796,
},
["Crystal Lacerations"] = {
1232760,
},
["[DNT] Shrouding Allies"] = {
1232763,
},
["Brood Dreadcall"] = {
1232765,
1232766,
1232767,
},
["[DNT] Void Dissolve Out/In 1 Second"] = {
1232768,
},
["Lingering Wounds"] = {
1232774,
},
["Nexus-King's Command"] = {
1232776,
},
["Shrouding Allies"] = {
1232777,
},
["Umbral Beckoning"] = {
1232778,
1232779,
1232780,
1232787,
1232789,
1232790,
},
["Dark Sting"] = {
1232781,
1244874,
1244879,
1244902,
},
["Bursting Emptiness"] = {
1232784,
1255378,
1255392,
1255402,
1260055,
1260057,
1260059,
1260060,
1260094,
},
["[DNT] Meditation Orb"] = {
1232786,
},
["[DNT] Meditation Missile"] = {
1232788,
},
["Infusion Overload"] = {
1232792,
},
["[IGC] The Fall"] = {
1232793,
},
["Araz's Ritual Forge"] = {
1232797,
1232802,
},
["Metal Pile"] = {
1232804,
},
["[DNT] Unraveling Sands Override"] = {
1232809,
},
["[DNT] Check Remove Extra Legion Trash"] = {
1232811,
},
["Obliterum Portal"] = {
1232812,
1232813,
},
["[DNT]Flaming Wreckage"] = {
1232821,
},
["\"Borrowed\" Artifact Weapon"] = {
1232822,
},
["[DNT] Force Equip"] = {
1232823,
1232849,
1232850,
1232851,
1232852,
1232853,
1232854,
1232855,
1232856,
1232857,
1232858,
1232859,
1232860,
1232861,
1232862,
1232863,
1232864,
1232865,
1232866,
1232867,
1232868,
1232869,
1232870,
1232871,
1232872,
1232873,
1232874,
1232875,
1232876,
1232877,
1232878,
1232879,
1232880,
1232881,
1232882,
1232883,
},
["[DNT] On Endeavor Aura (RPS)"] = {
1232826,
},
["[DNT] Portal Open Visual"] = {
1232828,
},
["[DNT] Hide Portal"] = {
1232830,
},
["[DNT] Hide Portal - Cancel"] = {
1232831,
},
["[DNT] Show Portal Bunny"] = {
1232832,
1273019,
},
["[DNT] Show Portal Bunny - Cancel"] = {
1232833,
},
["Neighborhood Initiative"] = {
1232834,
},
["[DNT] Vehicle Fade to Black"] = {
1232835,
},
["[DNT] Terminas Scry - Push Actionset"] = {
1232841,
},
["[DNT] Terminas Scry Blast - Ping Vehicle"] = {
1232844,
},
["[DNT] Hieron Read Idle"] = {
1232887,
},
["Phenomenal Cosmic Power"] = {
1232888,
},
["Lycara's Inspiration"] = {
1232897,
},
["[DNT] AI Brain - Musician"] = {
1232911,
},
["[DNT] Ping Portal Clone"] = {
1232923,
},
["Wrapreaper"] = {
1232929,
},
["<DNT> Searing Light Aura [Unused]"] = {
1232930,
},
["Blood of K'aresh"] = {
1232935,
1232940,
},
["[DNT] [AUTOGEN] Add Decor 1081 To Storage"] = {
1232936,
},
["[DNT] Shredclaw Collar"] = {
1232937,
},
["[DNT] Loot Bronze Simulacrum"] = {
1232939,
},
["Echoing Soul"] = {
1232941,
},
["Relic"] = {
1232943,
1234292,
1234293,
1272675,
},
["[DNT] Jump Forward"] = {
1232949,
},
["Kourth's Shield"] = {
1232950,
},
["12.0 Max Campaign - Ch 1 - Dissolve out cosmetic aura"] = {
1232951,
},
["[DNT] [AUTOGEN] Add Decor 1083 To Storage"] = {
1232954,
},
["Unmatched Precision"] = {
1232955,
},
["[DNT] Quest Cancelled"] = {
1232956,
},
["Warband Purifying"] = {
1232960,
1232961,
},
["Mountainfist's Shield"] = {
1232962,
},
["Phase Image"] = {
1232964,
1232966,
1232968,
1232970,
1232972,
1239901,
1239902,
1239920,
1239924,
1239925,
},
["Retrieve Stollen Tech"] = {
1232984,
},
["Fetch: Eagle"] = {
1232995,
},
["Kill Blast"] = {
1233014,
},
["[DNT] Emote State - Sit"] = {
1233024,
},
["[DNT] Emote State - Sleep"] = {
1233026,
},
["Void Surge contamination"] = {
1233030,
},
["Phase Transition P2 -> P3"] = {
1233072,
1258965,
},
["Dark Singularity"] = {
1233073,
1233075,
1233076,
1233299,
1233300,
1233301,
1241296,
1243628,
},
["Ride Rook"] = {
1233082,
},
["[DNT] I'm Busy (Moving Cancels)"] = {
1233090,
},
["Q07a - Gossip Controller Aura + Send Event + Drone Kill Credit [DNT]"] = {
1233094,
},
["Whispers of the Void"] = {
1233099,
1233343,
1233436,
1233628,
1233630,
1233639,
},
["[DNT] Shredclaw Leash"] = {
1233101,
},
["Deactivate Manaforge Final Phase"] = {
1233102,
},
["[DNT] Ping Alleria Gossip 1"] = {
1233106,
},
["Purging Lightning"] = {
1233110,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Summon (Hufton)"] = {
1233114,
},
["Carrying Nuts and Bolts"] = {
1233115,
},
["[DNT] Void Orb Cosmetic"] = {
1233117,
1255240,
},
["Recycle Potions"] = {
1233129,
},
["Recycle Flasks"] = {
1233130,
},
["Entropic Illuminant"] = {
1233132,
},
["Rootbound Vat"] = {
1233133,
},
["Sunsmoke Censer"] = {
1233135,
},
["Riftstone"] = {
1233136,
},
["Haranir Preserving Agents"] = {
1233137,
},
["Silvermoon Spire Fountain"] = {
1233138,
},
["[DNT] Void Debuff"] = {
1233140,
},
["Astral Legend's Pennant"] = {
1233142,
},
["[DNT] Black Hole"] = {
1233143,
},
["[DNT] Can Pickup Light Orbs"] = {
1233149,
},
["[DNT] Cosmetic Void Missile Channel Periodic"] = {
1233150,
1298513,
},
["[DNT] Cosmetic Void Missile"] = {
1233153,
1269315,
1269316,
},
["[DNT]  Cosmetic Void Missile Channel - Target Finder"] = {
1233154,
1298514,
},
["[DNT] Lothraxion Yanked"] = {
1233166,
},
["Phase Skimming"] = {
1233167,
},
["Retrieve Stolen Tech"] = {
1233169,
1248988,
1249000,
},
["[DNT] Pull Fighters Visual and Ping"] = {
1233172,
},
["[DNT] Decimus Yanked"] = {
1233176,
},
["Holy Restraints"] = {
1233178,
1233269,
},
["Tempest Wrath"] = {
1233179,
1233181,
1233196,
1242225,
},
["[DNT] Show Torentia Attention Widget"] = {
1233183,
},
["Ward of Grounding Suppression"] = {
1233189,
},
["Ward of Grounding"] = {
1233190,
1233193,
},
["11.2 Ka'resh - Quest \"Stealing What is Ours\" - Packed Blue Berry (MDE)"] = {
1233192,
},
["Clinging Wrath"] = {
1233194,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q2Q3 Accepted (DAS)"] = {
1233200,
},
["Synthesis Synergy"] = {
1233201,
1233203,
1233205,
1233206,
},
["Packing"] = {
1233208,
},
["Summon Blue Barry"] = {
1233210,
1233211,
},
["Common Fit"] = {
1233212,
},
["Uncommon Fit"] = {
1233213,
},
["Common Witch"] = {
1233215,
},
["Rare Witch"] = {
1233216,
},
["Uncommon Witch"] = {
1233217,
},
["Epic Witch"] = {
1233219,
},
["Legendary Witch"] = {
1233221,
},
["Greater Rune of Twilight Devastation"] = {
1233223,
},
["Rare Slayer"] = {
1233228,
},
["Uncommon Slayer"] = {
1233229,
},
["Legendary Slayer"] = {
1233234,
},
["Epic Slayer"] = {
1233235,
},
["Common Slayer"] = {
1233236,
},
["Summon Escaped Import"] = {
1233240,
1233241,
1233244,
1233245,
},
["Night Elf Druid Appears"] = {
1233242,
},
["[DNT] Send Event - 12.0 Z4 - Local 01 - Q4Q5 Accepted (DAS)"] = {
1233246,
},
["[DNT] Claim Mantle Cosmetic Explosion"] = {
1233251,
},
["Blood Elf Paladin Appears"] = {
1233252,
},
["[DNT] Reveal Decimus with Alleria"] = {
1233254,
},
["Blisterburst"] = {
1233256,
1233264,
1243000,
1243016,
1243748,
1259184,
1259186,
1259225,
1259234,
1259455,
1269301,
1269302,
1272787,
1272790,
1275571,
1275572,
1290250,
1307375,
},
["Start Conversation if conditions are tru e[DNT]"] = {
1233258,
},
["Charge Blast"] = {
1233259,
},
["Activate Manaforge 02"] = {
1233260,
},
["Durable Information Securing Container"] = {
1233261,
1233262,
1233515,
1233642,
1233644,
1236137,
1236138,
1236280,
1236281,
1236282,
1236283,
1236284,
1236285,
1236286,
},
["Q03 - Stay a While [DNT]"] = {
1233263,
},
["Accretion Disk"] = {
1233266,
1233292,
1233397,
1252456,
},
["Lunar Eclipse"] = {
1233272,
},
["Summon Mice"] = {
1233274,
1233437,
1233439,
1233462,
},
["[DNT] Made by elves"] = {
1233277,
},
["RP Chat Bubble on Lothraxion [DNT]"] = {
1233281,
},
["[DNT] Start SAW"] = {
1233295,
},
["Void Arc"] = {
1233305,
},
["[DNT] Alleria Arrow Cone"] = {
1233306,
},
["Offer Kafaccino"] = {
1233320,
},
["Kill Credit: Stay a while (DNT)"] = {
1233321,
},
["[DNT] Play Scene - DBU"] = {
1233338,
},
["[DNT] End Metamorphosis"] = {
1233340,
1233341,
},
["[DNT] Kill Credit: Mantle Claimed"] = {
1233342,
},
["Solar Eclipse"] = {
1233346,
},
["Wrap Tear"] = {
1233352,
},
["Lunar Eclipse Override"] = {
1233353,
},
["Lesser Rune of the Echoing Void"] = {
1233355,
},
["[DNT] Name and Weapon Override: Seething Ultradon"] = {
1233356,
},
["Mending Brew"] = {
1233357,
},
["Spirited Scorcher"] = {
1233360,
1234084,
1234087,
},
["Brewtide"] = {
1233364,
1233366,
1233367,
1233368,
1233370,
},
["Lesser Rune of Infinite Stars"] = {
1233375,
},
["Eradicating Arcanocore"] = {
1233384,
1240896,
1241847,
1241899,
},
["Lesser Rune of Gushing Wound"] = {
1233385,
},
["[DNT] Force React: Force Reaction 2 Hostile"] = {
1233386,
},
["[DNT] Meta Land"] = {
1233387,
1233388,
1233393,
1234694,
1234695,
1234696,
1234724,
1234726,
1234727,
},
["Lesser Rune of the Twisted Appendage"] = {
1233392,
},
["Lesser Rune of the Void Ritual"] = {
1233394,
},
["Mad Shriek"] = {
1233398,
},
["[DNT] Hold Paraso/Umbrellal - Random Color"] = {
1233413,
},
["Mana Splinter"] = {
1233415,
1233422,
1233423,
},
["Test Spell (BJS)"] = {
1233420,
},
["11.2 Delves - Fungarians01 - V04 - Final Boss: Squish (Hufton)"] = {
1233440,
},
["Test Cone [DNT]"] = {
1233441,
},
["Holding a Mouse"] = {
1233446,
1233449,
1234003,
},
["Arcane Essence"] = {
1233450,
1233477,
},
["Rolling Rampage"] = {
1233460,
1233461,
1234099,
1234100,
},
["Void Beam to Bunny [DNT]"] = {
1233469,
},
["Umbral Tether"] = {
1233470,
1233482,
1233953,
1235862,
1237844,
},
["Rip and Slice"] = {
1233471,
1233472,
1233474,
1233485,
1269413,
1311778,
},
["Locus-Walker Gives [DNT]"] = {
1233473,
},
["Blood Rune"] = {
1233480,
1233572,
},
["[DNT] Arcane Essence Visual"] = {
1233488,
},
["[DNT] Void Essence Visual"] = {
1233489,
},
["[DNT] Spirit Essence Visual"] = {
1233490,
},
["Kobold Child - Mount Spell"] = {
1233495,
},
["Housing - Carry Crate"] = {
1233496,
},
["Mouse Paste"] = {
1233499,
},
["Umbral K'arroc"] = {
1233511,
},
["K'arroc Swiftwing"] = {
1233516,
},
["Lavender K'arroc"] = {
1233518,
},
["[DNT] Cosmetic Relic Aura"] = {
1233522,
},
["[DNT] Relic Channel"] = {
1233524,
},
["Holy Dissolve In"] = {
1233527,
1233824,
1278134,
},
["Create Essential Gear"] = {
1233528,
},
["Nerubian Child - Mount Spell"] = {
1233530,
1234581,
},
["[DNT] Cancel Lothraxion"] = {
1233531,
1233532,
},
["Shred Defense"] = {
1233535,
},
["[DNT] Cancel Alleria"] = {
1233536,
1233537,
},
["Summon Rug"] = {
1233538,
},
["[DNT] Cancel Arator"] = {
1233540,
1233541,
},
["The Bone Freezer"] = {
1233542,
},
["Summon Storytime Rug"] = {
1233544,
},
["Ruby Void Creeper"] = {
1233546,
},
["Acidic Void Creeper"] = {
1233547,
},
["Dismiss Storytime Rug"] = {
1233548,
},
["Unyielding Netherprism"] = {
1233553,
1233556,
1239674,
},
["Stealing Supplies"] = {
1233555,
},
["Density"] = {
1233557,
},
["Blue Barry"] = {
1233559,
},
["Curious Slateback"] = {
1233561,
},
["[DNT] Cosmetic Fog"] = {
1233565,
1235240,
},
["Uncommon Inquisitor"] = {
1233568,
},
["[DNT] 12.0 - Housing - NI - Friend of the Grummles - Global Credit"] = {
1233574,
},
["Lumber Processing"] = {
1233580,
},
["[DNT] Cancel Endeavor Auras"] = {
1233581,
},
["Cosmetic - ZZZ above head"] = {
1233597,
},
["[DNT] Meta Takeoff"] = {
1233598,
1233599,
1234315,
},
["Silverstrike Arrow"] = {
1233602,
1233617,
1233649,
1235356,
1257540,
1257544,
1257574,
1257575,
1259870,
1259872,
1278954,
},
["Story Time Audience"] = {
1233604,
},
["Create Storytime Zone"] = {
1233611,
},
["Trade Berries"] = {
1233612,
},
["Xe'ra's Embrace"] = {
1233613,
1233616,
1253136,
},
["Cosmetic - Sleep Zzz - Breath - (JKM)"] = {
1233626,
},
["[DNT] Missile Test"] = {
1233634,
},
["Spawn Wood"] = {
1233635,
1233638,
},
["Teleport Home"] = {
1233637,
},
["Tasty Mushroom Soup"] = {
1233641,
},
["Nether Prism"] = {
1233657,
},
["[DNT] Ping Carrion Consumptors"] = {
1233664,
},
["Ping Alleria Hold Portal Open [DNT]"] = {
1233665,
},
["Wall Visual Stalker 6 Visual"] = {
1233667,
1233676,
},
["[DNT] Void Portal Teleport"] = {
1233668,
},
["Wall Visual Stalker 7 Visual"] = {
1233669,
},
["Wall Visual Stalker 8 Visual"] = {
1233671,
},
["Wall Visual Stalker 9 Visual"] = {
1233673,
},
["Wall Visual Stalker 10 Visual"] = {
1233675,
},
["[DNT] Generic - Cosmetic Blue Circle"] = {
1233677,
1251323,
},
["[DNT] Collect Ritual"] = {
1233680,
1233681,
},
["[DNT] Drop it!!"] = {
1233682,
},
["[DNT] Ping Dead Voidwalker for Dissolve"] = {
1233683,
},
["Legendary Fit"] = {
1233686,
},
["Rare Fit"] = {
1233687,
},
["[DNT] Collector Channel"] = {
1233688,
},
["Silver Residue"] = {
1233689,
1235013,
1235014,
1235015,
1239647,
},
["11.2 Delves - Fungarians01 - V04 - Power Pylon: Summon Collision (Hufton)"] = {
1233692,
},
["Escorting Nadia"] = {
1233697,
},
["Summon Nadia"] = {
1233698,
},
["Spiteful Shadows"] = {
1233773,
},
["Naran's Everdisc"] = {
1233775,
1233783,
1234283,
},
["[DNT] Cosmetic - Sleeping Frog"] = {
1233776,
},
["Echoing Darkness"] = {
1233778,
1239279,
1243870,
1281706,
1281707,
},
["Nadia's Watchful Eye"] = {
1233779,
},
["Wall Visual Stalker 6 Beam"] = {
1233780,
},
["Ping Nadia to Heal You"] = {
1233781,
},
["[DNT] Cancel SAW"] = {
1233785,
},
["Icy Terrain"] = {
1233786,
},
["Dark Hand"] = {
1233787,
1233789,
1233790,
},
["Frightened!"] = {
1233788,
},
["Wall Visual Stalker 7 Beam"] = {
1233796,
},
["Phased Ethereal Bow"] = {
1233800,
1233803,
1233807,
1235082,
},
["Wall Visual Stalker 8 Beam"] = {
1233801,
},
["Wall Visual Stalker 9 Beam"] = {
1233802,
},
["Wall Visual Stalker 10 Beam"] = {
1233804,
},
["Trapping Lynx"] = {
1233806,
1233821,
},
["Naran's Blessing"] = {
1233808,
},
["Void Remnants"] = {
1233825,
1242553,
},
["Rift Walk"] = {
1233833,
1233843,
1248003,
1248004,
},
["[DNT] Override Name: Ravenous Predator"] = {
1233836,
},
["Void Beam to Ward Focus [DNT]"] = {
1233845,
},
["11.2 Delves - Fungarians01 - V04 - Scenario: Set Step (Hufton)"] = {
1233856,
},
["Warp Mind"] = {
1233857,
1233862,
},
["[DNT] Burning Spectator"] = {
1233858,
},
["[DNT] Summon Legion Portal"] = {
1233859,
},
["Null Corona"] = {
1233865,
1233867,
1233887,
1238183,
1242567,
},
["Ping Nadia to Slowfall"] = {
1233874,
},
["Wind Visual"] = {
1233875,
},
["12.0 Max Campagn - Ch 1 - Q07 - COSMETIC - Void Ambiance"] = {
1233879,
},
["Ping Nadia to Endpoint next to Alleria"] = {
1233885,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - Area POI - Set Widget"] = {
1233888,
},
["Wall Visual Stalker Enrage Visual"] = {
1233891,
},
["Wall Visual Stalker Enrage Beam"] = {
1233893,
},
["Defensive State"] = {
1233902,
1233957,
},
["Sheltered"] = {
1233904,
},
["[DNT] Override Name: Training Dummy + Chained"] = {
1233907,
},
["12.0 Max Campaign - Q09 - Alleria Confronts Turalyon (ACT) - Placeholder Scrolling Text TLS [DNT]"] = {
1233910,
},
["[DNT] Equip Artifact"] = {
1233913,
1245110,
1265482,
},
["Drift"] = {
1233916,
},
["Crystaline Overcharge"] = {
1233917,
},
["[DNT] Remix Artifact Weapon"] = {
1233922,
1250213,
},
["Lana'thel's Crimson Cascade"] = {
1233925,
},
["The Raging Void"] = {
1233929,
},
["Raging Void"] = {
1233931,
1233941,
},
["From the Future"] = {
1233932,
},
["Ping Freed Void Elf"] = {
1233944,
},
["[DNT] Penumbral Attendant"] = {
1233950,
},
["Void Beam - Between Wards 3 and Focus [DNT]"] = {
1233952,
},
["Void Beam - Between Focus and Ward 1 [DNT]"] = {
1233954,
},
["Void Ward"] = {
1233960,
},
["[DNT] Where we're going, we don't need plot"] = {
1233963,
},
["Bandaging Ping (DNT)"] = {
1233966,
},
["Cosmetic - ZZZ with Delay"] = {
1233973,
},
["Cover {DNT}"] = {
1233974,
},
["Cosmetic - Eat Meat Breakable"] = {
1233976,
1233977,
},
["Blackwater Swing"] = {
1233980,
},
["Ping Ethereal Fodder"] = {
1233985,
},
["Dark Blade"] = {
1233992,
},
["[DNT]Fall Damage Reduction Aura"] = {
1233994,
},
["Roar of the Lynx"] = {
1233995,
},
["Hold Mining Tool"] = {
1234001,
},
["Wind of the Eagle"] = {
1234004,
},
["Stabilizer Beam"] = {
1234009,
},
["Holy Ram"] = {
1234010,
},
["WA Carry Hay (Upper Body Anim Kit)"] = {
1234013,
},
["[DNT] Coin"] = {
1234017,
1248481,
1273125,
1317324,
1328246,
1328688,
},
["Earthshatter Slam"] = {
1234021,
1235123,
1253268,
1270428,
},
["Environment Test"] = {
1234023,
},
["Portal: Return to Dalaran"] = {
1234038,
},
["DNT Repeatable Event - Dastardly Duos - Firework Tank (Pyro Machine) Death"] = {
1234043,
},
["[DNT] Beam Origin"] = {
1234045,
},
["Shadowquake"] = {
1234053,
1234054,
},
["Mana Revitalization"] = {
1234059,
1234311,
},
["Brew Bash"] = {
1234060,
},
["Brewspawn"] = {
1234064,
1234065,
},
["Bone Pile"] = {
1234068,
1276319,
1276498,
1276502,
1276504,
1276506,
1276510,
1278748,
1278749,
1278994,
},
["Meat Pile"] = {
1234070,
},
["Coax Pet Cover"] = {
1234072,
},
["Coaxing"] = {
1234073,
},
["Coax Pet Ping (DNT)"] = {
1234075,
1234080,
},
["[DNT] 12.0 - Housing - NI - Kun-Lai - Teleport (RPS)"] = {
1234076,
},
["Void Fade"] = {
1234079,
},
["Give Keystone [DNT]"] = {
1234088,
1255973,
},
["[DNT] Cancel Auras + Cancel Convos"] = {
1234092,
},
["[DNT] [AUTOGEN] Add Decor 1118 To Storage"] = {
1234093,
},
["Collect Loch Modan Bearskin Rug"] = {
1234094,
},
["[DNT] [AUTOGEN] Add Decor 1120 To Storage"] = {
1234095,
},
["[DNT] [AUTOGEN] Add Decor 1121 To Storage"] = {
1234096,
},
["Collect Sturdy Wooden Bench"] = {
1234097,
},
["[DNT] [AUTOGEN] Add Decor 1123 To Storage"] = {
1234098,
},
["[DNT] Scrying Outline Effect"] = {
1234103,
},
["[DNT] Scrying Outline Target - Friendly"] = {
1234104,
},
["Carrying Funny Candle"] = {
1234107,
},
["Funny Candle"] = {
1234108,
},
["[DNT] Scry Outline Hostile"] = {
1234111,
},
["[DNT] Scrying Outline Target - Hostile"] = {
1234112,
},
["Worgen Warrior Appears"] = {
1234115,
},
["Dome of the Vanguard (Small)"] = {
1234122,
},
["Void Summons"] = {
1234124,
},
["Dome of the Vanguard (Large)"] = {
1234125,
},
["Mana Ray Collection Completed"] = {
1234190,
},
["Mana Ray Collection Abandon"] = {
1234191,
},
["Exit House"] = {
1234193,
},
["Separating"] = {
1234201,
},
["Mushroom Pile"] = {
1234216,
},
["[DNT] Cosmetic Plant"] = {
1234218,
},
["Footbomb to the Face"] = {
1234219,
},
["[DNT] Summon Plants"] = {
1234221,
1234224,
},
["Dwarf Mage Appears"] = {
1234222,
},
["Back Sacks"] = {
1234223,
},
["Spoiled Supplies"] = {
1234233,
1234730,
1234734,
1234738,
1234843,
},
["Gravitational Distortion"] = {
1234242,
},
["Crushing Gravity"] = {
1234243,
1234248,
},
["Inverse Gravity"] = {
1234244,
1234249,
1234252,
1248483,
},
["Multi-Boss Bonus"] = {
1234250,
},
["Maintaining Portal"] = {
1234257,
1241593,
},
["Nightborne Ritual"] = {
1234258,
1234259,
1234260,
1247803,
},
["Objective Marker"] = {
1234262,
1234302,
},
["Cosmic Fragility"] = {
1234266,
},
["Reassuring"] = {
1234267,
1251519,
1287985,
},
["Uncover Illusion"] = {
1234272,
1248257,
},
["Sail to Bel'ameth"] = {
1234276,
},
["[DNT] Artifact Weapon"] = {
1234277,
1263415,
},
["Present Bow"] = {
1234278,
1234280,
1234285,
1248263,
1248264,
},
["Moonwell Offering"] = {
1234279,
1234288,
1248262,
},
["Present Thas'alann"] = {
1234282,
},
["[DNT] Arena Phase Transition - Begin - Transition Blocker"] = {
1234284,
},
["Highmountain Fortitude"] = {
1234286,
1234432,
1234433,
1234434,
1234435,
1234683,
},
["Summon Imperatus"] = {
1234289,
},
["Maintain Imperatus"] = {
1234291,
},
["[DNT] Phase Transition - Pt 02c - Fog of War"] = {
1234294,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Pulse (Hufton)"] = {
1234295,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Spell Visual (Hufton)"] = {
1234296,
},
["Ensnared by Void"] = {
1234297,
},
["Blaa"] = {
1234300,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Port relative"] = {
1234301,
},
["Voidwing Dragonhawk"] = {
1234303,
},
["Lightwing Dragonhawk"] = {
1234305,
},
["Defiant Disposition"] = {
1234308,
},
["Defiant Inspiration"] = {
1234309,
},
["Photon Blast"] = {
1234310,
1234316,
1234324,
1234328,
1234579,
1235346,
},
["[DNT] Battlefield Portal Cosmetic"] = {
1234322,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static (Hufton)"] = {
1234330,
},
["Mind Eruption"] = {
1234348,
},
["Arcane Inspiration"] = {
1234351,
1242146,
},
["I Am My Scars!"] = {
1234357,
1234358,
1234359,
1234360,
1234361,
1241996,
1242022,
},
["Touch of Malice"] = {
1234362,
1234363,
1234364,
1234365,
1234366,
1242992,
1245385,
},
["Storm Surger"] = {
1234372,
1234373,
1234374,
1234375,
1234376,
1241854,
1241867,
1241874,
1242524,
1242563,
1242627,
},
["Drogbar Kindling"] = {
1234377,
1234378,
1234379,
1234380,
1234381,
},
["Flame of Valhallas"] = {
1234387,
1234388,
1234389,
1234390,
1234391,
},
["Azshara's Ire"] = {
1234392,
1234393,
1234394,
1234395,
1234396,
},
["Mrrmgmrl Grmmlmglrg"] = {
1234407,
1234408,
1234409,
1234410,
1234411,
},
["Volatile Magics"] = {
1234412,
1234413,
1234414,
1234415,
1234416,
1234774,
1234775,
},
["Souls of the Caw"] = {
1234427,
1234428,
1234429,
1234430,
1234431,
1235159,
1235164,
1235209,
1241938,
1242102,
1256316,
},
["Catastrophic Awakening"] = {
1234438,
},
["Cosmetic - EmoteTalkSubdued"] = {
1234523,
},
["Dark Sweep"] = {
1234524,
1234534,
},
["Mana-Bound Ethergate"] = {
1234526,
1234692,
},
["[DNT] Arator Attack"] = {
1234528,
},
["Cosmic Maw"] = {
1234529,
1234533,
1234902,
},
["[DNT] Arator Shield"] = {
1234530,
},
["Etherize"] = {
1234535,
},
["Void Leap"] = {
1234538,
1234555,
1248206,
1248207,
},
["Dimension Glare"] = {
1234539,
1234541,
1234543,
},
["Tormentor Presence [DNT]"] = {
1234544,
},
["Silversunder Catastrophe"] = {
1234546,
1234550,
1234551,
1235329,
1235332,
1235334,
1235342,
1235343,
1275797,
1275798,
},
["Flame Sting"] = {
1234558,
},
["Silverstrike Barrage"] = {
1234564,
1235553,
1235617,
1243981,
1243982,
1276210,
1276211,
},
["Unbound Star-Eater"] = {
1234573,
},
["Tethers"] = {
1234576,
1234577,
1234578,
},
["Hopeflutter"] = {
1234588,
},
["Doomfeathers"] = {
1234591,
},
["[DNT] Cancel DoD Stay a While"] = {
1234599,
},
["[DNT] [AUTOGEN] Add Decor 1135 To Storage"] = {
1234600,
},
["[DNT] [AUTOGEN] Add Decor 1136 To Storage"] = {
1234601,
},
["[DNT] [AUTOGEN] Add Decor 1137 To Storage"] = {
1234602,
},
["[DNT] [AUTOGEN] Add Decor 1138 To Storage"] = {
1234603,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bench01.m2 - DUPLICATE do not use"] = {
1234604,
},
["[DNT] [AUTOGEN] Add Decor 1140 To Storage"] = {
1234605,
},
["[DNT] [AUTOGEN] Add Decor 1141 To Storage"] = {
1234606,
},
["[DNT] [AUTOGEN] Add Decor 1142 To Storage"] = {
1234607,
},
["[DNT] [AUTOGEN] Add Decor 1143 To Storage"] = {
1234608,
},
["[DNT] [AUTOGEN] Add Decor 1144 To Storage"] = {
1234609,
},
["[DNT] [AUTOGEN] Add Decor 1145 To Storage"] = {
1234610,
},
["[DNT] [AUTOGEN] Add Decor 1146 To Storage"] = {
1234611,
},
["[DNT] [AUTOGEN] Add Decor 1147 To Storage"] = {
1234612,
},
["[DNT] [AUTOGEN] Add Decor 1148 To Storage"] = {
1234613,
},
["[DNT] [AUTOGEN] Add Decor 1149 To Storage"] = {
1234614,
},
["[DNT] [AUTOGEN] Add Decor 1150 To Storage"] = {
1234615,
},
["[DNT] [AUTOGEN] Add Decor 1151 To Storage"] = {
1234616,
},
["[DNT] [AUTOGEN] Add Decor 1152 To Storage"] = {
1234617,
},
["Exhilarated"] = {
1234618,
},
["[DNT] [AUTOGEN] Add Decor 1153 To Storage"] = {
1234619,
},
["[DNT] [AUTOGEN] Add Decor 1154 To Storage"] = {
1234620,
},
["Collect Standing Ornate Weapon Rack"] = {
1234621,
},
["[DNT] [AUTOGEN] Add Decor 1156 To Storage"] = {
1234622,
},
["Collect Sturdy Haranir Chair"] = {
1234623,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Furniture_Chair01_SitMedium.m2"] = {
1234624,
},
["[DNT] Patiently Rewarded"] = {
1235380,
1269522,
},
["[DNT] [AUTOGEN] Add Decor 1159 To Storage"] = {
1234625,
},
["[DNT] [AUTOGEN] Add Decor 1160 To Storage"] = {
1234626,
},
["[DNT] [AUTOGEN] Add Decor 1161 To Storage"] = {
1234627,
},
["[DNT] [AUTOGEN] Add Decor 1162 To Storage"] = {
1234628,
},
["[DNT] [AUTOGEN] Add Decor 1163 To Storage"] = {
1234629,
},
["[DNT] [AUTOGEN] Add Decor 1164 To Storage"] = {
1234630,
},
["[DNT] [AUTOGEN] Add Decor 1165 To Storage"] = {
1234631,
},
["[DNT] [AUTOGEN] Add Decor 1166 To Storage"] = {
1234632,
},
["[DNT] [AUTOGEN] Add Decor 1167 To Storage"] = {
1234633,
},
["Collect Red Dazar'alor Rug"] = {
1234634,
},
["[DNT] [AUTOGEN] Add Decor 1169 To Storage"] = {
1234635,
},
["[DNT] [AUTOGEN] Add Decor 1170 To Storage"] = {
1234636,
},
["[DNT] [AUTOGEN] Add Decor 1171 To Storage"] = {
1234637,
},
["[DNT] [AUTOGEN] Add Decor 1172 To Storage"] = {
1234638,
},
["Collect Gemmed Eversong Lantern"] = {
1234639,
},
["[DNT] [AUTOGEN] Add Decor 1174 To Storage"] = {
1234640,
},
["[DNT] [AUTOGEN] Add Decor 1175 To Storage"] = {
1234641,
},
["[DNT] [AUTOGEN] Add Decor 1176 To Storage"] = {
1234642,
},
["[DNT] [AUTOGEN] Add Decor 1177 To Storage"] = {
1234643,
},
["[DNT] [AUTOGEN] Add Decor 1178 To Storage"] = {
1234644,
},
["[DNT] [AUTOGEN] Add Decor 1179 To Storage"] = {
1234645,
},
["Collect Blue Dazar'alor Rug"] = {
1234646,
},
["[DNT] [AUTOGEN] Add Decor 1181 To Storage"] = {
1234647,
},
["[DNT] [AUTOGEN] Add Decor 1182 To Storage"] = {
1234648,
},
["[DNT] [AUTOGEN] Add Decor 1183 To Storage"] = {
1234649,
},
["[DNT] [AUTOGEN] Add Decor 1184 To Storage"] = {
1234650,
},
["[DNT] [AUTOGEN] Add Decor 1185 To Storage"] = {
1234651,
},
["[DNT] [AUTOGEN] Add Decor 1186 To Storage"] = {
1234652,
},
["[DNT] [AUTOGEN] Add Decor 1187 To Storage"] = {
1234653,
},
["[DNT] [AUTOGEN] Add Decor 1188 To Storage"] = {
1234654,
},
["[DNT] [AUTOGEN] Add Decor 1189 To Storage"] = {
1234655,
},
["[DNT] [AUTOGEN] Add Decor 1190 To Storage"] = {
1234656,
},
["[DNT] [AUTOGEN] Add Decor 1191 To Storage"] = {
1234657,
},
["[DNT] [AUTOGEN] Add Decor 1192 To Storage"] = {
1234658,
},
["[DNT] [AUTOGEN] Add Decor 1193 To Storage"] = {
1234659,
},
["[DNT] [AUTOGEN] Add Decor 1194 To Storage"] = {
1234660,
},
["[DNT] [AUTOGEN] Add Decor 1195 To Storage"] = {
1234661,
},
["[DNT] [AUTOGEN] Add Decor 1196 To Storage"] = {
1234662,
},
["Collect Zandalari Weapon Rack"] = {
1234663,
},
["[DNT] [AUTOGEN] Add Decor 1198 To Storage"] = {
1234664,
},
["[DNT] [AUTOGEN] Add Decor 1199 To Storage"] = {
1234665,
},
["[DNT] [AUTOGEN] Add Decor 1200 To Storage"] = {
1234666,
},
["[DNT] [AUTOGEN] Add Decor 1201 To Storage"] = {
1234667,
},
["[DNT] [AUTOGEN] Add Decor 1202 To Storage"] = {
1234668,
},
["[DNT] [AUTOGEN] Add Decor 1203 To Storage"] = {
1234669,
},
["[DNT] Reset Relics"] = {
1234670,
},
["[DNT] [AUTOGEN] Add Decor 1204 To Storage"] = {
1234672,
},
["[DNT] [AUTOGEN] Add Decor 1205 To Storage"] = {
1234673,
},
["Ethereal Attack Pylon"] = {
1234674,
1235599,
},
["[DNT] Alleria + Lothraxion Arrive - Conditional Event"] = {
1234676,
},
["Ethereal Defense Pylon"] = {
1234678,
1238119,
},
["Brewgarden - Cooking vehicle - Brew [DNT]"] = {
1234679,
1240479,
},
["Brewgarden - Cooking aura - Brew [DNT]"] = {
1234680,
1240480,
},
["Ravenous Bellow"] = {
1234681,
1235118,
},
["Stone Strength"] = {
1234685,
},
["Reshii Crystal Fragments"] = {
1234687,
},
["Shadowbind Lance"] = {
1234688,
1234705,
1234777,
1234786,
1237877,
},
["Reshii Harmonization"] = {
1234690,
},
["Boss Root [DNT]"] = {
1234693,
},
["Grain Masher"] = {
1234697,
1240481,
},
["Unfriendly Skies"] = {
1234707,
1320787,
},
["Ren'dorei Struggle"] = {
1234710,
},
["Cleanse the Chamber"] = {
1234713,
1234733,
1235510,
},
["Astral Antenna"] = {
1234714,
1239640,
1239641,
},
["Empty Frost Relic Slot"] = {
1234716,
},
["No Stealth"] = {
1234721,
},
["Primal Slam"] = {
1234729,
},
["Void Osmosis"] = {
1234735,
},
["Rotten Mushroom"] = {
1234740,
1245569,
},
["Fire Lightwood Bolt"] = {
1234742,
1238911,
1277655,
1277765,
},
["Spawn Fish Basket"] = {
1234748,
},
["Bedrock Slam"] = {
1234753,
1234773,
1234778,
},
["Boss Body Connection [DNT]"] = {
1234757,
},
["[DNT] Screenshake and Kill Credit"] = {
1234764,
},
["Armor Specialization"] = {
1234769,
},
["Deepsurge Crash"] = {
1234771,
1234783,
1234787,
},
["[DNT] Teleport To Ethereal"] = {
1234776,
},
["Cancel All EABs by Label"] = {
1234779,
},
["[DNT] Phase Transition - Pt 00 - Cover"] = {
1234781,
},
["Fertile Loam"] = {
1234782,
1234802,
1253657,
1253669,
},
["Start Trail 01 (DNT)"] = {
1234784,
1305205,
},
["Reinforce Barrier"] = {
1234788,
},
["[DNT] Phase Transition - Pt 01 - Stun + Sanctuary"] = {
1234789,
},
["Power Through Adversity"] = {
1234791,
},
["[DNT] Phase Transition - Pt 02a - Screen Fade + Teleport"] = {
1234794,
},
["[DNT] summon grain"] = {
1234795,
1240482,
},
["Start Talking Head Convo [DNT]"] = {
1234797,
1235021,
1235276,
1235427,
1235660,
1235990,
1236757,
1247599,
1261422,
1261429,
1261437,
},
["[DNT] Phase Transition - Pt 02b - Teleport"] = {
1234798,
},
["[DNT] Phase Transition - Pt 03a - Maintain Vehicle Summon"] = {
1234799,
},
["[DNT] Phase Transition - Pt 03b - Vehicle Summon"] = {
1234801,
},
["Bog Wrath"] = {
1234810,
},
["Vicious Void Creeper"] = {
1234820,
1234821,
},
["Ixthal the Observling"] = {
1234822,
},
["Follow Trail 02 (DNT)"] = {
1234828,
},
["Cancel Scene 02 (DNT)"] = {
1234829,
},
["[DNT] Salhadaar Random Lines"] = {
1234830,
},
["Housing - Carry Fish Basket"] = {
1234832,
},
["Follow Trail 03 (DNT)"] = {
1234837,
},
["Cancel Scene 03 (DNT)"] = {
1234838,
},
["[DNT] Warp Stalker Clone"] = {
1234844,
},
["Lightsower Dash"] = {
1234850,
1234851,
1234858,
1235373,
1235542,
1235546,
},
["Gravity Siphon"] = {
1234853,
1234919,
1234920,
1234923,
},
["Insidious Aura"] = {
1234855,
1250695,
},
["Banshee's Chilling Charger"] = {
1234859,
},
["Return Light"] = {
1234861,
},
["Void Control"] = {
1234867,
1234868,
1234869,
1287503,
},
["Mana Motivation"] = {
1234871,
},
["[DNT] [AUTOGEN] Add Decor 1216 To Storage"] = {
1234873,
},
["[DNT] [AUTOGEN] Add Decor 1217 To Storage"] = {
1234874,
},
["[DNT] [AUTOGEN] Add Decor 1218 To Storage"] = {
1234875,
},
["[DNT] [AUTOGEN] Add Decor 1219 To Storage"] = {
1234876,
},
["[DNT] [AUTOGEN] Add Decor 1220 To Storage"] = {
1234877,
},
["[DNT] [AUTOGEN] Add Decor 1221 To Storage"] = {
1234878,
},
["[DNT] [AUTOGEN] Add Decor 1222 To Storage"] = {
1234879,
},
["[DNT] [AUTOGEN] Add Decor 1223 To Storage"] = {
1234880,
},
["[DNT] [AUTOGEN] Add Decor 1224 To Storage"] = {
1234881,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Fountain01.m2 - DUPLICATE do not use"] = {
1234882,
},
["[DNT] [AUTOGEN] Add Decor 1226 To Storage"] = {
1234883,
},
["[DNT] [AUTOGEN] Add Decor 1227 To Storage"] = {
1234884,
},
["[DNT] [AUTOGEN] Add Decor 1228 To Storage"] = {
1234885,
},
["[DNT] [AUTOGEN] Add Decor 1229 To Storage"] = {
1234886,
},
["[DNT] [AUTOGEN] Add Decor 1230 To Storage"] = {
1234887,
},
["Smashing Charge"] = {
1234888,
1234889,
1234890,
1234917,
1234924,
},
["Nexus Collapse"] = {
1234906,
},
["Dimension Rend"] = {
1234907,
},
["[DNT] Traits Changed"] = {
1234909,
},
["[DNT] Phase Transition - Alleria - Jump Charge"] = {
1234911,
},
["Empty Fel Relic Slot"] = {
1234912,
},
["Empty Iron Relic Slot"] = {
1234913,
},
["Empty Fire Relic Slot"] = {
1234914,
},
["[DNT] Phase Transition Bunny Cosmetiic"] = {
1234916,
},
["The Void: Creation"] = {
1234921,
1234925,
},
["Warrant"] = {
1234922,
},
["[DNT]Grain Smash Aura Stacks"] = {
1234926,
1240476,
},
["Brewgarden - Cooking vehicle - Brew - Stove [DNT]"] = {
1234928,
1240475,
},
["Brewgarden - Cooking aura - Brew - Stove [DNT]"] = {
1234929,
1240474,
},
["[DNT] [AUTOGEN] Add Decor 1231 To Storage"] = {
1234930,
},
["[DNT] [AUTOGEN] Add Decor 1232 To Storage"] = {
1234931,
},
["[DNT] [AUTOGEN] Add Decor 1233 To Storage"] = {
1234932,
},
["[DNT] [AUTOGEN] Add Decor 1234 To Storage"] = {
1234933,
},
["[DNT] [AUTOGEN] Add Decor 1235 To Storage"] = {
1234934,
},
["[DNT] [AUTOGEN] Add Decor 1236 To Storage"] = {
1234935,
},
["Temperature Control"] = {
1234938,
1240468,
},
["Gorge Essence"] = {
1234939,
},
["Stove - Red [DNT]"] = {
1234943,
1240469,
},
["Stove - Yellow [DNT]"] = {
1234944,
1240470,
},
["Stove - Green [DNT]"] = {
1234945,
1240471,
},
["Putrid Presence"] = {
1234947,
},
["Stove - Neutral / off [DNT]"] = {
1234950,
1240472,
},
["[DNT] I'm a Leader"] = {
1234953,
},
["[DNT] Arator Anim Replacement"] = {
1234956,
},
["[DNT] Arcane Javelin"] = {
1234966,
},
["Ethereal Augmentation"] = {
1234969,
},
["Cancel Unfriendly Skies [DNT]"] = {
1234970,
},
["Grandiose Grrloc"] = {
1234971,
},
["[DNT] Work"] = {
1234974,
},
["[DNT] Run In Progress"] = {
1234982,
},
["[DNT] Summon Followers - Tourist (default)"] = {
1234986,
},
["Diamantine Voidcore"] = {
1234996,
1239221,
1239233,
1239234,
},
["[DNT] Legion Remix Start"] = {
1235009,
},
["Add a Pinch of Hops"] = {
1235019,
1240484,
},
["[DNT] End Run"] = {
1235025,
1315703,
},
["Cosmetic Portal Back Piece [DNT]"] = {
1235036,
},
["Resourceful Measures"] = {
1235037,
1235065,
1235066,
1235067,
1235072,
1235075,
1235076,
1253185,
1253193,
1253194,
},
["Red Right Hand"] = {
1235038,
},
["[DNT] Return to Sagehold"] = {
1235039,
},
["Leave NPE Confirm (DNT)"] = {
1235040,
},
["Play Movie, Load (DNT)"] = {
1235041,
1235059,
1238030,
1238031,
},
["Unyielding Stance"] = {
1235047,
},
["Complete Q08 (DNT)"] = {
1235051,
},
["Anima Tipped Blade"] = {
1235055,
},
["Anima Tainted Armor"] = {
1235060,
},
["[DNT] Shatter Fates"] = {
1235069,
},
["Naval"] = {
1235081,
},
["Lay In Wait"] = {
1235091,
},
["[DNT] Ability Cover"] = {
1235098,
},
["Overflowing Supplies"] = {
1235105,
},
["[DNT]Soulfire Convergence"] = {
1235112,
1245008,
},
["Soaring Reshii"] = {
1235114,
1238981,
1238982,
},
["Hearty Bellow"] = {
1235125,
1235127,
},
["Bonespike Slam"] = {
1235129,
1235192,
},
["Shards of the Void"] = {
1235130,
1235136,
},
["Rootquake"] = {
1235131,
1235135,
1235142,
},
["Erupting Roots"] = {
1235134,
},
["War Club"] = {
1235144,
1235177,
1235199,
1276514,
},
["[DNT] [AUTOGEN] Add Decor 1241 To Storage"] = {
1235145,
},
["[DNT] [AUTOGEN] Add Decor 1242 To Storage"] = {
1235146,
},
["[DNT] [AUTOGEN] Add Decor 1243 To Storage"] = {
1235147,
},
["[DNT] [AUTOGEN] Add Decor 1244 To Storage"] = {
1235148,
},
["Manipulate Oblivion"] = {
1235149,
},
["Glasses Test [DNT]"] = {
1235160,
},
["Start Conversation: Ch 2 Q01 Innkeeper [DNT]"] = {
1235166,
},
["Summon Rootland Crabs"] = {
1235168,
},
["1237974"] = {
1235169,
},
["Blessing of Jan'alai"] = {
1235170,
1235186,
1235508,
},
["Ancient Growth"] = {
1235171,
1235175,
},
["Rootcrab"] = {
1235172,
},
["[DNT] Light Barrier Aura"] = {
1235174,
},
["Ethereal State"] = {
1235176,
},
["Void Stricken"] = {
1235182,
},
["Abandon Vehicle (0.3 sec)"] = {
1235184,
},
["<DNT> Fire Particles"] = {
1235185,
},
["Mana Intake"] = {
1235189,
1235191,
1235222,
1235223,
1235233,
1235235,
1247156,
},
["Tracking Aura - Participating In Scenario [DNT]"] = {
1235194,
1240297,
},
["[DNT] Ethereal Sparks"] = {
1235195,
},
["Collect Circular Elven Floor Rug"] = {
1235196,
},
["Collect Rectangular Elven Floor Rug"] = {
1235197,
},
["[DNT] [AUTOGEN] Add Decor 1247 To Storage"] = {
1235198,
},
["Void Comet"] = {
1235200,
1235201,
1235202,
1249141,
1270866,
1270868,
1270869,
},
["Shadow Tap"] = {
1235211,
},
["[DNT] Warping Wise Teleport"] = {
1235215,
1251219,
1251220,
1251221,
1251222,
1251223,
1251224,
1251225,
1251226,
1251227,
},
["Soulbinder's Embrace"] = {
1235218,
1235425,
1235633,
},
["[DNT] Landing Slowfall"] = {
1235220,
},
["Anomaly Filament"] = {
1235221,
1235238,
1235239,
1235485,
},
["Brand of Ceaseless Ire"] = {
1235225,
1235946,
},
["Summon Angler's Anomaly"] = {
1235228,
},
["Cosmic Void Dissolve In"] = {
1235229,
},
["Khaz Algar Adventurer Pack Surprise"] = {
1235243,
},
["Start Conversation: Q02 Quest Accept [DNT]"] = {
1235247,
},
["<DNT> Target of Halazzi"] = {
1235248,
1235588,
},
["Blessing of Halazzi"] = {
1235249,
1235499,
},
["Lynx Strike"] = {
1235250,
},
["Glaivestorm"] = {
1235255,
1235257,
},
["Phase Rush"] = {
1235256,
1235259,
1235260,
1235267,
1235268,
1235269,
1235281,
},
["Ensemble: Grandmaster's Prophetic Attire"] = {
1235265,
},
["Screams of a Forgotten Sky"] = {
1235272,
},
["[DNT] Falling"] = {
1235274,
1235275,
1320228,
},
["Ensemble: Grandmaster's Deep Attire"] = {
1235277,
},
["Ensemble: Grandmaster's Royal Attire"] = {
1235280,
},
["Ensemble: Grandmaster's Smoke Attire"] = {
1235282,
},
["Cancel All Scenario Auras [DNT]"] = {
1235285,
},
["[DNT] [AUTOGEN] Add Decor 1251 To Storage"] = {
1235287,
},
["Collect Tauren Waterwheel"] = {
1235288,
},
["[DNT] Frayed Thread Burst"] = {
1235289,
},
["Crafting Simulacrum"] = {
1235290,
},
["Bag of Brewfest Merchandise [PH]"] = {
1235292,
1235293,
1235294,
1266436,
1266437,
1266438,
},
["[DNT] Void Portal"] = {
1235295,
1237041,
1239565,
},
["Drust Thorns"] = {
1235297,
1235298,
1242781,
1242791,
},
["Purged of Dalaran"] = {
1235300,
},
["Burden of Guilt"] = {
1235301,
1269937,
},
["Umbral Gate"] = {
1235302,
1235463,
1235466,
1235467,
},
["Harbinger's Embrace"] = {
1235303,
1235468,
1243348,
},
["Serve Soup"] = {
1235314,
1240306,
},
["Serve Pretzel"] = {
1235315,
1235668,
1240303,
1240545,
},
["The Customer Wants Soup"] = {
1235319,
1240308,
},
["The Customer Wants a Pretzel"] = {
1235323,
1235667,
1240309,
1240544,
},
["Disrupting Screech"] = {
1235326,
},
["Aquarius Bloom"] = {
1235333,
},
["Phase Transition None"] = {
1235338,
1261012,
1295074,
},
["Hagar Stay Awhile Heard [DNT]"] = {
1235350,
},
["RP Chat Bubble on Hagar [DNT]"] = {
1235352,
},
["Sigil of the Cosmic Hunt"] = {
1235360,
},
["Cosmic Prison"] = {
1235370,
},
["Carrying Shard of Beladar"] = {
1235374,
},
["[DNT] Conditional Test"] = {
1235375,
},
["[DNT] Treasure Spawn"] = {
1235376,
1235377,
1269523,
1269524,
},
["Patiently Rewarded"] = {
1235378,
1269521,
},
["[DNT] Test Cancel"] = {
1235381,
},
["Naazindhri's Mystic Lash"] = {
1235387,
1239809,
1239810,
},
["Ethereal Seamless Transfer Screen Effect (DNT)"] = {
1235389,
1249575,
},
["Umbral Reach"] = {
1235397,
},
["Untethered Visuals"] = {
1235398,
},
["Jubilant Snowman"] = {
1235401,
},
["Bonespiked"] = {
1235405,
},
["Summon Present"] = {
1235406,
},
["Reshii Grace"] = {
1235409,
1254904,
1254905,
1254906,
},
["Silkworm Phase Transition Trigger [DNT]"] = {
1235410,
},
["Place Lodestar"] = {
1235412,
},
["Summon Mischievous Present"] = {
1235417,
},
["Silkworm Body Anim Override [DNT]"] = {
1235418,
},
["Darkwell"] = {
1235419,
},
["[DNT] [AUTOGEN] Add Decor 1255 To Storage"] = {
1235428,
},
["[DNT] [AUTOGEN] Add Decor 1256 To Storage"] = {
1235429,
},
["[DNT] [AUTOGEN] Add Decor 1257 To Storage"] = {
1235430,
},
["Collect Undermine Rectangular Table"] = {
1235431,
},
["[DNT] [AUTOGEN] Add Decor 1259 To Storage"] = {
1235432,
},
["[DNT] [AUTOGEN] Add Decor 1260 To Storage"] = {
1235433,
},
["[DNT] [AUTOGEN] Add Decor 1261 To Storage"] = {
1235434,
},
["[DNT] [AUTOGEN] Add Decor 1262 To Storage"] = {
1235435,
},
["[DNT] [AUTOGEN] Add Decor 1263 To Storage"] = {
1235436,
},
["[DNT] [AUTOGEN] Add Decor 1264 To Storage"] = {
1235437,
},
["[DNT] [AUTOGEN] Add Decor 1265 To Storage"] = {
1235438,
},
["[DNT] [AUTOGEN] Add Decor 1266 To Storage"] = {
1235439,
},
["Collect Cartel Head's Schmancy Desk"] = {
1235440,
},
["[DNT] [AUTOGEN] Add Decor 1268 To Storage"] = {
1235441,
},
["[DNT] [AUTOGEN] Add Decor 1269 To Storage"] = {
1235442,
},
["[DNT] [AUTOGEN] Add Decor 1270 To Storage"] = {
1235443,
},
["[DNT] [AUTOGEN] Add Decor 1271 To Storage"] = {
1235444,
},
["[DNT] [AUTOGEN] Add Decor 1272 To Storage"] = {
1235445,
},
["Collect Zhevra-Stripe Rug"] = {
1235446,
},
["[DNT] [AUTOGEN] Add Decor 1274 To Storage"] = {
1235447,
},
["[DNT] [AUTOGEN] Add Decor 1275 To Storage"] = {
1235448,
},
["[DNT] [AUTOGEN] Add Decor 1276 To Storage"] = {
1235449,
},
["[DNT] [AUTOGEN] Add Decor 1277 To Storage"] = {
1235450,
},
["[DNT] [AUTOGEN] Add Decor 1278 To Storage"] = {
1235451,
},
["[DNT] [AUTOGEN] Add Decor 1279 To Storage"] = {
1235452,
},
["Collect Reinforced Wooden Chest"] = {
1235453,
},
["Collect Tauren Bluff Rug"] = {
1235454,
},
["Collect Elder Rise Rug"] = {
1235455,
},
["Collect Bound-Left Silvermoon Drapes"] = {
1235456,
},
["Collect Bound-Right Silvermoon Drapes"] = {
1235457,
},
["Trigger for Liadrin Moment [DNT]"] = {
1235458,
},
["Trigger for Shandris Moment [DNT]"] = {
1235459,
},
["Trigger for Thalyssra Moment [DNT]"] = {
1235460,
},
["Trigger for Umbric Moment [DNT]"] = {
1235461,
},
["Void Beam to Arator + Umbric [DNT]"] = {
1235462,
},
["Deposit Brew"] = {
1235475,
1236298,
1240541,
1240543,
},
["Deposit Soup"] = {
1235478,
1236295,
1240516,
1240518,
},
["Soup"] = {
1235479,
1236296,
1240517,
1240519,
},
["[DNT] Dummy Aura - Soup Obtained"] = {
1235480,
1240305,
},
["[DNT] Dummy Aura - Pretzel Obtained"] = {
1235481,
1235669,
1240304,
1240547,
},
["Deposit Pretzel"] = {
1235482,
1236218,
1240520,
1240523,
},
["Pretzel"] = {
1235483,
1236219,
1240521,
1240522,
},
["Bloom Bauble"] = {
1235484,
},
["Brewgarden Completed [DNT]"] = {
1235489,
1239873,
},
["Astrophysical Jet"] = {
1235490,
1235491,
1237089,
1237097,
1237098,
},
["[DNT] Remix Intro Complete"] = {
1235495,
},
["Hide in Bush"] = {
1235496,
},
["All-Devouring Nucleus"] = {
1235500,
1236691,
},
["Seamless Transfer (DNT)"] = {
1235501,
1235502,
},
["<DNT> Jan'alai visibility"] = {
1235505,
},
["Thick Canopy"] = {
1235509,
1265395,
},
["Snowy Highmountain Eagle"] = {
1235513,
},
["[DNT] [AUTOGEN] Add Decor 1286 To Storage"] = {
1235515,
},
["[DNT] [AUTOGEN] Add Decor 1287 To Storage"] = {
1235516,
},
["[DNT] [AUTOGEN] Add Decor 1288 To Storage"] = {
1235517,
},
["[DNT] [AUTOGEN] Add Decor 1289 To Storage"] = {
1235518,
},
["[DNT] [AUTOGEN] Add Decor 1290 To Storage"] = {
1235519,
},
["[DNT] [AUTOGEN] Add Decor 1291 To Storage"] = {
1235520,
},
["Collect Tauren Windmill"] = {
1235521,
},
["[DNT] [AUTOGEN] Add Decor 1293 To Storage"] = {
1235522,
},
["[DNT] [AUTOGEN] Add Decor 1294 To Storage"] = {
1235523,
},
["[DNT] [AUTOGEN] Add Decor 1295 To Storage"] = {
1235524,
},
["[DNT] [AUTOGEN] Add Decor 1296 To Storage"] = {
1235525,
},
["[DNT] [AUTOGEN] Add Decor 1297 To Storage"] = {
1235526,
},
["Brand of Ire"] = {
1235527,
},
["Adding Hops"] = {
1235528,
1235547,
1240483,
1240488,
},
["Stop Adding Hops"] = {
1235532,
1240486,
},
["[DNT] Devour Broker"] = {
1235533,
1235558,
1235559,
},
["Stacks of Hops [DNT]"] = {
1235534,
1240485,
},
["Phase Modulation"] = {
1235535,
1235578,
1235580,
1246807,
1249482,
1249679,
},
["Add a Dash of Hops"] = {
1235540,
1240493,
},
["Phase Adjustment"] = {
1235541,
1235543,
1235573,
1235575,
1246329,
},
["Glacial Torment"] = {
1235548,
1235549,
},
["Perfidious Projector"] = {
1235557,
1235566,
1244444,
1244636,
},
["Select Chip [DNT]"] = {
1235560,
},
["Select Candy [DNT]"] = {
1235561,
},
["Reset Selection [DNT]"] = {
1235562,
},
["Lightblossom Beam"] = {
1235564,
1235574,
1235577,
},
["Phase Conduit - Phase"] = {
1235569,
},
["Portal to Horde Housing District"] = {
1235590,
1288632,
},
["Portal to Alliance Housing District"] = {
1235595,
1288631,
},
["Spear Rain"] = {
1235596,
1235597,
1235611,
},
["Akil'zon's Blessing"] = {
1235600,
1235602,
1235605,
},
["Trigger for Lor'themar Moment [DNT]"] = {
1235603,
},
["Channeling Akil'zon's Might"] = {
1235609,
},
["[DNT] Broker Glow"] = {
1235612,
},
["Relentless Hunt"] = {
1235614,
},
["Light Bolt"] = {
1235616,
1238063,
1263697,
},
["Channeling Halazzi's Might"] = {
1235618,
},
["Channeling Jan'alai's Might"] = {
1235619,
},
["Singularity Eruption"] = {
1235622,
1235624,
1235631,
},
["Raging Squall"] = {
1235623,
1235625,
1235635,
1235638,
1235641,
1270809,
1296649,
},
["Black Eye"] = {
1235630,
1236654,
},
["Cosmetic Boxes [DNT]"] = {
1235637,
1235661,
1236665,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Sound Squisher"] = {
1235639,
},
["Thornblade"] = {
1235640,
1235642,
1235865,
1238066,
1238071,
1238076,
1261276,
1261301,
},
["[DNT] [AUTOGEN] Add Decor 1307 To Storage"] = {
1235647,
},
["[DNT] [AUTOGEN] Add Decor 1308 To Storage"] = {
1235648,
},
["[DNT] [AUTOGEN] Add Decor 1309 To Storage"] = {
1235649,
},
["[DNT] [AUTOGEN] Add Decor 1310 To Storage"] = {
1235650,
},
["[DNT] [AUTOGEN] Add Decor 1311 To Storage"] = {
1235651,
},
["[DNT] [AUTOGEN] Add Decor 1312 To Storage"] = {
1235652,
},
["[DNT] [AUTOGEN] Add Decor 1313 To Storage"] = {
1235653,
},
["[DNT] [AUTOGEN] Add Decor 1314 To Storage"] = {
1235654,
},
["[DNT] [AUTOGEN] Add Decor 1315 To Storage"] = {
1235655,
},
["Blinding Zealotry"] = {
1235659,
},
["[DNT] Guide"] = {
1235662,
},
["Alliance Wagon Decoration [DNT]"] = {
1235663,
},
["Drop Pretzel"] = {
1235671,
1236300,
1240546,
},
["Serving Tutorial - Plate Visual [DNT]"] = {
1235672,
},
["Broken World"] = {
1235674,
1236617,
1237080,
1238165,
1238303,
1242647,
1242650,
},
["[DNT] Space Weather"] = {
1235676,
},
["11.2 Delves - Kobolds01 - V04 - Void Bubble: Static, Large (Hufton)"] = {
1235679,
},
["Glory of the Unending Hunt"] = {
1235683,
1235685,
},
["Domanaar Presence"] = {
1235686,
1235691,
},
["[DNT] Dummy Aura - Pretzel Cooking Table"] = {
1235687,
1240502,
},
["Domanaar Fatigue"] = {
1235688,
},
["Phase Diving - Tutorial - On Quest Accept - Event"] = {
1235690,
},
["Ensemble: Feathered Collection of the Archmage"] = {
1235693,
},
["[DNT] Ccsmetic Fire"] = {
1235695,
},
["Ensemble: Feathered Collection of the Prophet"] = {
1235696,
},
["Set Energy to 10%"] = {
1235701,
},
["Load Advert"] = {
1235709,
},
["Knead the Dough"] = {
1235710,
},
["Stop Kneading the Dough"] = {
1235711,
},
["[DNT] [AUTOGEN] Add Decor 1317 To Storage"] = {
1235712,
},
["[DNT] [AUTOGEN] Add Decor 1318 To Storage"] = {
1235713,
},
["[DNT] [AUTOGEN] Add Decor 1319 To Storage"] = {
1235714,
},
["[DNT] [AUTOGEN] Add Decor 1320 To Storage"] = {
1235715,
},
["[DNT] [AUTOGEN] Add Decor 1321 To Storage"] = {
1235716,
},
["[DNT] [AUTOGEN] Add Decor 1322 To Storage"] = {
1235717,
},
["[DNT] [AUTOGEN] Add Decor 1323 To Storage"] = {
1235718,
},
["[DNT] [AUTOGEN] Add Decor 1324 To Storage"] = {
1235719,
},
["[DNT] [AUTOGEN] Add Decor 1325 To Storage"] = {
1235720,
},
["[DNT] [AUTOGEN] Add Decor 1326 To Storage"] = {
1235721,
},
["The Emptiness"] = {
1235722,
1235746,
1235747,
},
["[DNT] [AUTOGEN] Add Decor 1327 To Storage"] = {
1235723,
},
["[DNT] [AUTOGEN] Add Decor 1328 To Storage"] = {
1235724,
},
["Collect Elegant Padded Divan"] = {
1235725,
},
["Adding Hops [DNT]"] = {
1235727,
},
["Light-Gorged"] = {
1235729,
},
["Orweyna Stay Awhile Heard [DNT]"] = {
1235732,
},
["Fell Off The Asteroid"] = {
1235740,
1235742,
},
["Magister Token Turn-In [DNT]"] = {
1235741,
},
["Lightbloom Overgrowth"] = {
1235751,
1235752,
},
["Blood Knight Token Turn-In [DNT]"] = {
1235753,
},
["Farstrider Token Turn-In [DNT]"] = {
1235754,
},
["Shadow Token Turn-In [DNT]"] = {
1235755,
},
["Grandmaster's Prophetic Board"] = {
1235756,
},
["Galactic Pressure"] = {
1235757,
1235760,
1235761,
1235776,
1235813,
},
["[DNT] Loot"] = {
1235758,
1295268,
},
["Grandmaster's Deep Board"] = {
1235763,
},
["Arcane Bombardment - Ping Bridge Enemy [DNT]"] = {
1235768,
},
["Etheric Pylon"] = {
1235778,
1235780,
1235821,
1235835,
},
["Add a Handful of Hops"] = {
1235781,
1240494,
},
["Shattering Frostspike"] = {
1235783,
1235786,
1235792,
1235795,
},
["Shadowgrafted"] = {
1235785,
1250729,
1258365,
1259176,
1264202,
1280558,
1281835,
1281836,
1281844,
1281848,
1281849,
1281853,
1281885,
1281886,
1281888,
1281889,
1281890,
1281891,
1281896,
1281899,
1281902,
1281903,
1281953,
1281956,
1281958,
1287191,
1287221,
1294504,
1310314,
},
["[DNT]Generic Power Bar Color - Revendreth/Anima"] = {
1235789,
},
["Angered"] = {
1235790,
},
["11.2 Delves - Kobolds01 - V04 - Funny Candle: Cancel Aura (Hufton)"] = {
1235791,
},
["[DNT] Defeat Devourers"] = {
1235794,
},
["Plasma Rift"] = {
1235798,
},
["Defense Ring"] = {
1235799,
},
["Arcane Vitality"] = {
1235801,
1235804,
},
["Grandmaster's Royal Board"] = {
1235803,
},
["Grandmaster's Smokey Board"] = {
1235806,
},
["Light-Scorched Earth"] = {
1235814,
1235828,
},
["Forsaken's Grotesque Charger"] = {
1235817,
},
["Wailing Banshee's Charger"] = {
1235819,
},
["Faith-Cursed Courser"] = {
1235820,
},
["Add Load Need [DNT]"] = {
1235824,
},
["Rune of Polymorph"] = {
1235825,
1235830,
},
["Winter's Shroud"] = {
1235829,
},
["Defense Position"] = {
1235831,
},
["Command Squadron"] = {
1235843,
1237036,
1237081,
1252613,
1260745,
1261393,
1261395,
},
["Knead"] = {
1235845,
1240514,
},
["Knead Dough"] = {
1235846,
1240507,
},
["[DNT] Dummy Aura - Kneading complete"] = {
1235847,
1240506,
},
["Wastelander's Torch"] = {
1235848,
},
["[DNT] Sleep"] = {
1235850,
1235855,
1319415,
},
["[DNT] SitGround"] = {
1235852,
},
["Add Salt"] = {
1235857,
1240505,
},
["Cook the Dough"] = {
1235860,
1240504,
},
["Defense Deploy"] = {
1235861,
1236102,
1236104,
1236106,
1236107,
1244474,
1246183,
1246186,
1246188,
1246191,
1246192,
1246193,
1246194,
1246195,
1246196,
1246197,
1246198,
1246199,
1246200,
1246201,
1248298,
1248299,
1248300,
1248301,
1248302,
1251496,
1251521,
1251527,
1272166,
1272167,
1272168,
1272169,
1272170,
1272171,
1272172,
1272173,
1272174,
1272456,
1272457,
1272465,
1272467,
1272469,
1272470,
1272697,
1272738,
1272740,
1272759,
1272760,
1282442,
},
["[DNT] - Destroy Item & remove auras - Pretzel Bag"] = {
1235863,
1240503,
},
["Stirring the Pot"] = {
1235866,
1235867,
1240525,
1240529,
},
["Stop Stirring"] = {
1235868,
1240535,
},
["Oozing Chaos"] = {
1235872,
1235874,
1235876,
},
["Stacks of Stirs [DNT]"] = {
1235873,
1240524,
},
["Stir Counter Clockwise"] = {
1235875,
1240526,
},
["[DNT] Dummy Aura - Blue"] = {
1235877,
1240527,
},
["[DNT] Dummy Aura - Red"] = {
1235878,
1240528,
},
["Stir Clockwise"] = {
1235881,
1240534,
},
["[DNT] Artifact Choice Simulacrum Conversation"] = {
1235933,
},
["Condensed Void Energy [DNT]"] = {
1235942,
},
["[DNT] Lobotomize Followers"] = {
1235947,
},
["Cancel Condensed Void Energy [DNT]"] = {
1235953,
},
["Mage Spellslinger 11.2 Class Set 2pc"] = {
1235959,
},
["Void Lure EAB - For Boss Summon [DNT]"] = {
1235961,
},
["Mage Sunfury 11.2 Class Set 2pc"] = {
1235962,
},
["Mage Frostfire 11.2 Class Set 2pc"] = {
1235963,
},
["Mage Spellslinger 11.2 Class Set 4pc"] = {
1235964,
},
["Mage Sunfury 11.2 Class Set 4pc"] = {
1235965,
},
["Mage Frostfire 11.2 Class Set 4pc"] = {
1235966,
},
["Light Barricade"] = {
1235968,
1244096,
},
["Vengeful Void Barrier"] = {
1235973,
},
["Basket Dog"] = {
1235978,
},
["Screen Shake (All within 40 yards)"] = {
1235979,
},
["[DNT] 11.2 - Dungeon - Eco Dome Al'dani - Dome - Sound Squisher"] = {
1235984,
1329330,
1329371,
1329377,
},
["Contract: The K'aresh Trust"] = {
1235985,
1235987,
1235988,
1236170,
},
["Enchant Chest - Mark of Nalorakk"] = {
1236054,
},
["Enchant Helm - Hex of Leeching"] = {
1236055,
},
["Enchant Helm - Empowered Hex of Leeching"] = {
1236056,
},
["Enchant Boots - Lynx's Dexterity"] = {
1236057,
},
["Enchant Ring - Amani Mastery"] = {
1236058,
},
["Enchant Ring - Eyes of the Eagle"] = {
1236059,
},
["Enchant Ring - Zul'jin's Mastery"] = {
1236060,
},
["Enchant Shoulders - Flight of the Eagle"] = {
1236061,
},
["Enchant Shoulders - Akil'zon's Swiftness"] = {
1236062,
},
["Enchant Tool - Amani Perception"] = {
1236063,
},
["Enchant Tool - Amani Resourcefulness"] = {
1236064,
},
["Enchant Weapon - Strength of Halazzi"] = {
1236065,
},
["Enchant Weapon - Jan'alai's Precision"] = {
1236066,
},
["Enchant Weapon - Berserker's Rage"] = {
1236067,
},
["Enchant Chest - Mark of the Rootwarden"] = {
1236068,
},
["Enchant Chest - Mark of the Worldsoul"] = {
1236069,
},
["Enchant Helm - Blessing of Speed"] = {
1236070,
},
["Enchant Helm - Empowered Blessing of Speed"] = {
1236071,
},
["Enchant Boots - Shaladrassil's Roots"] = {
1236072,
},
["Enchant Ring - Nature's Wrath"] = {
1236073,
},
["Enchant Ring - Nature's Fury"] = {
1236074,
},
["Enchant Shoulders - Nature's Grace"] = {
1236075,
},
["Enchant Shoulders - Amirdrassil's Grace"] = {
1236076,
},
["Enchant Tool - Haranir Finesse"] = {
1236077,
},
["Enchant Tool - Haranir Multicrafting"] = {
1236078,
},
["Enchant Weapon - Worldsoul Cradle"] = {
1236079,
},
["Enchant Weapon - Worldsoul Aegis"] = {
1236080,
},
["Enchant Weapon - Worldsoul Tenacity"] = {
1236081,
},
["Enchant Chest - Mark of the Magister"] = {
1236082,
},
["Enchant Helm - Rune of Avoidance"] = {
1236083,
},
["Enchant Helm - Empowered Rune of Avoidance"] = {
1236084,
},
["Enchant Boots - Farstrider's Hunt"] = {
1236085,
},
["Enchant Ring - Thalassian Haste"] = {
1236086,
},
["Enchant Ring - Thalassian Versatility"] = {
1236087,
},
["Enchant Ring - Silvermoon's Alacrity"] = {
1236088,
},
["Enchant Ring - Silvermoon's Tenacity"] = {
1236089,
},
["Enchant Shoulders - Thalassian Recovery"] = {
1236090,
},
["Enchant Shoulders - Silvermoon's Mending"] = {
1236091,
},
["Enchant Tool - Sin'dorei Deftness"] = {
1236092,
},
["Enchant Tool - Ren'dorei Ingenuity"] = {
1236093,
},
["Enchant Weapon - Flames of the Sin'dorei"] = {
1236094,
},
["Enchant Weapon - Acuity of the Ren'dorei"] = {
1236095,
},
["Deploy Defenses"] = {
1236096,
1236113,
1236114,
1236117,
},
["Enchant Weapon - Arcane Mastery"] = {
1236097,
},
["Illusory Adornment - Blooming Light"] = {
1236098,
1236743,
1291455,
1291459,
},
["Illusory Adornment - Nature's Embrace"] = {
1236099,
1236744,
1291464,
1291466,
},
["Illusory Adornment - Voidtouched"] = {
1236100,
1236745,
1291460,
1291465,
},
["Charged Bolts"] = {
1236108,
1236109,
1236110,
1241244,
},
["Cauterizing Bolts"] = {
1236115,
1236118,
1236122,
1241245,
},
["[DNT] - Destroy Item & remove auras - Soup Bag"] = {
1236120,
1236293,
1240531,
1240532,
},
["Critical Chain"] = {
1236123,
1236142,
1236272,
1241246,
},
["Spark Burst"] = {
1236124,
1236144,
1236273,
1236936,
1241251,
},
["Soul Ejection"] = {
1236127,
},
["Electric Current"] = {
1236129,
1236148,
1236276,
1236937,
1236961,
1241243,
},
["Sanctuary Tongues"] = {
1236133,
},
["Culling"] = {
1236150,
},
["Light Portal Visual [DNT]"] = {
1236171,
},
["Galactic Crush"] = {
1236178,
1236184,
1236187,
1236199,
1236202,
1236203,
1236206,
},
["Handing Over Seed"] = {
1236180,
},
["Rune of Explosive Force"] = {
1236192,
1236201,
},
["Brewgarden Cooking Tutorial Ingredient removal - pretzel [DNT]"] = {
1236195,
1240511,
},
["Brewgarden Cooking Tutorial Ingredient removal - soup [DNT]"] = {
1236197,
1240512,
},
["Brewgarden Cooking Tutorial Ingredient removal - brew [DNT]"] = {
1236198,
1240513,
},
["Character Set Up (DNT)"] = {
1236208,
},
["Ride Wagon [DNT]"] = {
1236210,
},
["Galactic Flight"] = {
1236213,
1236230,
1239538,
1252823,
1260268,
1260355,
},
["Arcano Repulsor"] = {
1236228,
1236229,
},
["Lesser Time Warp"] = {
1236231,
1260277,
},
["Dunebreak Leap"] = {
1236244,
1236247,
1236251,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Rowboat01.m2"] = {
1236248,
},
["Collect Rectangular Elegant Table"] = {
1236249,
},
["Death Knight Deathbringer 11.2 Class Set 2pc"] = {
1236253,
},
["Death Knight Deathbringer 11.2 Class Set 4pc"] = {
1236254,
1236992,
},
["Vorpal Cleave"] = {
1236256,
},
["Death Knight San'layn 11.2 Class Set 2pc"] = {
1236259,
},
["Death Knight San'layn 11.2 Class Set 4pc"] = {
1236260,
},
["Shaohao's Sage Serpent"] = {
1236262,
},
["Slipping and Slidin"] = {
1236274,
},
["Step 3 Cancel Auras for Boss Fight [DNT]"] = {
1236288,
1252660,
},
["Blizzard's Wrath"] = {
1236289,
1236323,
},
["Drop Soup"] = {
1236301,
},
["Kill Credit - puzzle 1 - solved [DNT]"] = {
1236303,
},
["Ensemble: Ashvane Smuggler's Attire"] = {
1236309,
},
["Apply RPE Walking (DNT)"] = {
1236321,
},
["Rune of Stasis"] = {
1236322,
1236575,
},
["Channeling Nalorakk's Might"] = {
1236325,
},
["View Next Adventure"] = {
1236329,
1258142,
},
["Druid Druid of the Claw 11.2 Class Set 4pc"] = {
1236330,
},
["Druid Druid of the Claw 11.2 Class Set 2pc"] = {
1236331,
},
["Druid Elune's Chosen 11.2 Class Set 2pc"] = {
1236332,
},
["Druid Elune's Chosen 11.2 Class Set 4pc"] = {
1236333,
},
["Druid Keeper of the Grove 11.2 Class Set 2pc"] = {
1236334,
},
["Druid Keeper of the Grove 11.2 Class Set 4pc"] = {
1236336,
},
["Druid Wildstalker 11.2 Class Set 2pc"] = {
1236337,
},
["Druid Wildstalker 11.2 Class Set 4pc"] = {
1236338,
},
["[DNT]Frost Cosmetic Missiles"] = {
1236341,
1236344,
},
["Preparing to Strike"] = {
1236342,
},
["Port Detective Grapple"] = {
1236346,
},
["Blessing of Nalorakk"] = {
1236349,
1236351,
},
["Void Power Shard Released Visuals - COSMETIC"] = {
1236350,
1237242,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Area Aura [DNT]"] = {
1236352,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 2pc"] = {
1236355,
},
["Death Knight Rider of the Apocalypse 11.2 Class Set 4pc"] = {
1236356,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 2pc"] = {
1236358,
},
["Demon Hunter Aldrachi Reaver 11.2 Class Set 4pc"] = {
1236360,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 2pc"] = {
1236361,
},
["Demon Hunter Fel-Scarred 11.2 Class Set 4pc"] = {
1236362,
},
["Evoker Flameshaper 11.2 Class Set 2pc"] = {
1236364,
},
["Evoker Flameshaper 11.2 Class Set 4pc"] = {
1236365,
},
["Evoker Scalecommander 11.2 Class Set 2pc"] = {
1236366,
1237201,
},
["Evoker Scalecommander 11.2 Class Set 4pc"] = {
1236367,
},
["Evoker Chronowarden 11.2 Class Set 2pc"] = {
1236368,
},
["Evoker Chronowarden 11.2 Class Set 4pc"] = {
1236369,
},
["Hunter Dark Ranger 11.2 Class Set 2pc"] = {
1236370,
},
["Hunter Dark Ranger 11.2 Class Set 4pc"] = {
1236371,
},
["Hunter Pack Leader 11.2 Class Set 2pc"] = {
1236372,
},
["Hunter Pack Leader 11.2 Class Set 4pc"] = {
1236373,
},
["Hunter Sentinel 11.2 Class Set 2pc"] = {
1236374,
},
["Hunter Sentinel 11.2 Class Set 4pc"] = {
1236375,
},
["Monk Master of Harmony 11.2 Class Set 2pc"] = {
1236377,
},
["Monk Master of Harmony 11.2 Class Set 4pc"] = {
1236378,
},
["Monk Shado-Pan 11.2 Class Set 2pc"] = {
1236379,
},
["Monk Shado-Pan 11.2 Class Set 4pc"] = {
1236380,
},
["Monk Conduit of the Celestials 11.2 Class Set 2pc"] = {
1236381,
},
["Monk Conduit of the Celestials 11.2 Class Set 4pc"] = {
1236382,
},
["Paladin Herald of the Sun 11.2 Class Set 2pc"] = {
1236383,
},
["Paladin Herald of the Sun 11.2 Class Set 4pc"] = {
1236384,
},
["Renew Ally"] = {
1236386,
},
["Barrier Protection"] = {
1236388,
1236561,
},
["Paladin Lightsmith 11.2 Class Set 2pc"] = {
1236389,
},
["Paladin Lightsmith 11.2 Class Set 4pc"] = {
1236390,
},
["Paladin Templar 11.2 Class Set 2pc"] = {
1236391,
},
["Paladin Templar 11.2 Class Set 4pc"] = {
1236392,
},
["Priest Oracle 11.2 Class Set 2pc"] = {
1236394,
},
["Priest Oracle 11.2 Class Set 4pc"] = {
1236395,
},
["Priest Voidweaver 11.2 Class Set 2pc"] = {
1236396,
},
["Priest Voidweaver 11.2 Class Set 4pc"] = {
1236397,
},
["Priest Archon 11.2 Class Set 2pc"] = {
1236398,
},
["Priest Archon 11.2 Class Set 4pc"] = {
1236399,
},
["Rogue Deathstalker 11.2 Class Set 2pc"] = {
1236400,
},
["Rogue Deathstalker 11.2 Class Set 4pc"] = {
1236401,
},
["Rogue Fatebound 11.2 Class Set 2pc"] = {
1236402,
},
["Rogue Fatebound 11.2 Class Set 4pc"] = {
1236403,
},
["Rogue Trickster 11.2 Class Set 2pc"] = {
1236404,
},
["Rogue Trickster 11.2 Class Set 4pc"] = {
1236405,
},
["Shaman Farseer 11.2 Class Set 2pc"] = {
1236406,
1238285,
},
["Shaman Farseer 11.2 Class Set 4pc"] = {
1236407,
},
["Shaman Stormbringer 11.2 Class Set 2pc"] = {
1236408,
},
["Shaman Stormbringer 11.2 Class Set 4pc"] = {
1236409,
1238156,
},
["Shaman Totemic 11.2 Class Set 2pc"] = {
1236410,
},
["Shaman Totemic 11.2 Class Set 4pc"] = {
1236411,
},
["Warlock Hellcaller 11.2 Class Set 2pc"] = {
1236413,
},
["Warlock Hellcaller 11.2 Class Set 4pc"] = {
1236414,
},
["Warlock Soul Harvester 11.2 Class Set 2pc"] = {
1236415,
},
["Warlock Soul Harvester 11.2 Class Set 4pc"] = {
1236416,
},
["Warlock Diabolist 11.2 Class Set 2pc"] = {
1236417,
},
["Warlock Diabolist 11.2 Class Set 4pc"] = {
1236418,
},
["Warrior Colossus 11.2 Class Set 2pc"] = {
1236419,
},
["Warrior Colossus 11.2 Class Set 4pc"] = {
1236420,
},
["Warrior Mountain Thane 11.2 Class Set 2pc"] = {
1236421,
},
["Warrior Mountain Thane 11.2 Class Set 4pc"] = {
1236422,
},
["Warrior Slayer 11.2 Class Set 2pc"] = {
1236423,
},
["Warrior Slayer 11.2 Class Set 4pc"] = {
1236424,
},
["Gleeful Glamour - Haranir"] = {
1236464,
},
["Runed Refulgent Copper Rod"] = {
1236486,
},
["Runed Brilliant Silver Rod"] = {
1236487,
},
["Runed Dazzling Thorium Rod"] = {
1236488,
},
["Thalassian Spellweaver's Wand"] = {
1236489,
},
["Magister's Grand Focus"] = {
1236490,
},
["Thalassian Phoenix Oil"] = {
1236491,
1237006,
1237008,
},
["Oil of Dawn"] = {
1236492,
1237001,
1237002,
1237014,
1237016,
},
["Smuggler's Enchanted Edge"] = {
1236493,
1237003,
1237004,
1237009,
1237010,
1237012,
1237013,
},
["Cosmic Breath"] = {
1236497,
1236548,
1251624,
},
["Stormarion Citadel"] = {
1236498,
},
["[DNT] [AUTOGEN] Add Decor 1351 To Storage"] = {
1236500,
},
["[DNT] [AUTOGEN] Add Decor 1352 To Storage"] = {
1236501,
},
["[DNT] [AUTOGEN] Add Decor 1353 To Storage"] = {
1236502,
},
["[DNT] [AUTOGEN] Add Decor 1354 To Storage"] = {
1236503,
},
["[DNT] [AUTOGEN] Add Decor 1355 To Storage"] = {
1236504,
},
["Collect Elegant Almond Table"] = {
1236505,
},
["Port Detective Grapple 2"] = {
1236506,
},
["Blood Elf - Hold Scroll [DNT]"] = {
1236507,
},
["Tracking Quest (DNT)"] = {
1236533,
},
["[DNT] Add to Scenario Defense"] = {
1236535,
},
["Fel Detection"] = {
1236550,
1238072,
},
["Shrouded in Void"] = {
1236551,
},
["[DNT] Cosmic Void Warning"] = {
1236552,
},
["Fel Senses"] = {
1236553,
},
["[DNT] Ping Weak Spot"] = {
1236554,
},
["Cosmic Void Dissolve In + Poof"] = {
1236555,
1247918,
},
["<DNT> Explosion Visual"] = {
1236562,
},
["Grizzled Fur"] = {
1236564,
},
["Hasted Hooves"] = {
1236565,
},
["Sharpened Fangs"] = {
1236566,
1264774,
1264775,
},
["Hold Anim"] = {
1236569,
},
["Arcane Bulwark"] = {
1236572,
1260783,
1293661,
1293677,
},
["Q04a - Area - Rift of Aln - Summon En'liahn [DNT]"] = {
1236577,
},
["[DNT] Phase Diving Interactible"] = {
1236585,
},
["Gluttonous Eruption"] = {
1236586,
1236638,
1239791,
1239794,
1243310,
},
["[DNT]Container Spawn Visual"] = {
1236588,
},
["Basic Rejuvenation Potion"] = {
1236590,
},
["Small Closet 1 Spawn"] = {
1236595,
1236596,
},
["Arcane Restoration"] = {
1236600,
},
["Generic - Test Mount - Gearglider Player Standing Position"] = {
1236604,
},
["Generic - Test Mount - Kah, Legend of the Deep Player Position"] = {
1236606,
},
["Void Consumed"] = {
1236610,
},
["Carrying Books"] = {
1236611,
},
["Silver and Void"] = {
1236612,
1236621,
},
["Display of Power"] = {
1236614,
1236615,
},
["Summon Bruvk (DNT)"] = {
1236619,
1236620,
},
["L00T RAID-R Mini"] = {
1236623,
1236625,
},
["Tossing Pumpkins"] = {
1236628,
1236629,
},
["[DNT] Wind Tunnel - Marker 01"] = {
1236630,
},
["[DNT] Wind Tunnel - Marker 02"] = {
1236632,
},
["[DNT] Wind Tunnel - Marker 03"] = {
1236633,
},
["[DNT] Wind Tunnel - Marker 04"] = {
1236634,
},
["[DNT] Wind Tunnel - Marker 05"] = {
1236635,
},
["[DNT] Wind Tunnel - Marker 06"] = {
1236636,
},
["[DNT] Wind Tunnel - Marker 07"] = {
1236637,
},
["[DNT]Telekinetic Toss"] = {
1236639,
},
["Boon of Elune"] = {
1236644,
1249464,
},
["Relic of Liberation"] = {
1236645,
},
["Collector Energy Progress 01"] = {
1236646,
},
["[DNT]Telekinetic Onslaught"] = {
1236649,
1236682,
1236751,
1236752,
1236753,
1236755,
},
["Bloodthorn Roots"] = {
1236650,
1236658,
1236695,
1236696,
1236717,
1236987,
1237021,
1237330,
1258814,
1259362,
1259364,
1259365,
},
["Ensemble: Bloodsail Smuggler's Attire"] = {
1236651,
},
["[DNT] Health Tracker Aura"] = {
1236653,
},
["Collapsing the Tear"] = {
1236657,
},
["Sending Home"] = {
1236659,
},
["Ensemble: Banshee's Chilling Collection"] = {
1236660,
},
["Ensemble: Forsaken's Grotesque Collection"] = {
1236661,
},
["Ensemble: Wailing Banshee's Collection"] = {
1236662,
},
["Ensemble: Faith-Cursed Vestments"] = {
1236663,
},
["Horde Wagon Decoration [DNT]"] = {
1236664,
},
["Summon Pumpkin (DNT)"] = {
1236666,
},
["Taken Captive"] = {
1236668,
1239676,
},
["Ravage Rampage"] = {
1236671,
},
["[DNT]Erupting Torment"] = {
1236674,
},
["Ensemble: Stillwater Fisher Attire"] = {
1236676,
},
["Push Loot - Sermon Item [DNT]"] = {
1236679,
},
["Push Loot - Guard Schedule Item [DNT]"] = {
1236680,
},
["Push Loot - Scout Report Item [DNT]"] = {
1236683,
},
["Void Reconstitution"] = {
1236692,
},
["Shadowy Dissolution"] = {
1236693,
1237677,
},
["Shadows Stabilized"] = {
1236694,
},
["Shattered Pieces"] = {
1236699,
},
["Eternal Weave"] = {
1236703,
1236705,
1236710,
1236910,
},
["Mark of the Magister"] = {
1236707,
1236708,
},
["Thorncaller Roar"] = {
1236709,
1236715,
1236731,
},
["Singularity Fragment"] = {
1236714,
1236716,
},
["Small Closet 2 Spawn"] = {
1236718,
1236719,
},
["Core Empowered"] = {
1236720,
1266014,
1272071,
},
["Jan'alai's Precision"] = {
1236724,
1236725,
1241722,
},
["Worldsoul's Tenacity"] = {
1236729,
1236730,
1241727,
},
["[DNT] Material Collection - Orb Follow"] = {
1236732,
1236806,
1236809,
1236810,
},
["Strength of Halazzi"] = {
1236733,
1236734,
1241721,
},
["Worldsoul Cradle"] = {
1236735,
1236736,
1241724,
1242003,
},
["Worldsoul Aegis"] = {
1236737,
1236738,
1241725,
1242032,
1242035,
1261443,
},
["Flames of the Sin'dorei"] = {
1236739,
1236740,
1241728,
},
["Acuity of the Ren'dorei"] = {
1236741,
1236742,
1241710,
},
["Verdant Stomp"] = {
1236746,
1236747,
},
["Paladin Templar 11.2 Class Set 4pc Driver"] = {
1236748,
},
["[DNT] Farstrider Shoots Bow - Missile"] = {
1236756,
1238861,
1238943,
1239059,
},
["[DNT] Glide Suppression"] = {
1236758,
},
["Arcane Bombardment - Ping Boss or Boss Support Enemy [DNT]"] = {
1236762,
},
["[DNT] Hey look free bronze"] = {
1236764,
},
["[DNT] I Have the Power!"] = {
1236765,
},
["[DNT] Summoning Shader"] = {
1236766,
},
["Arcane Geyser"] = {
1236770,
1236774,
1236778,
1236779,
1236780,
1236782,
},
["Inner Flame"] = {
1236776,
1242745,
1242747,
},
["Bonked"] = {
1236781,
},
["Brittle Nexus"] = {
1236784,
},
["Void-Infused Nexus"] = {
1236785,
},
["Void Orb Eruption"] = {
1236788,
},
["Eavesdrop"] = {
1236789,
1236790,
1236791,
1236793,
1236794,
1236795,
},
["Acting Inconspicuous"] = {
1236796,
1236797,
1236798,
},
["Void Fury"] = {
1236802,
1236953,
},
["Power of the Domanaar"] = {
1236804,
},
["Ingenuity of the Domanaar"] = {
1236805,
},
["Dryad's Favor"] = {
1236807,
1236851,
1236853,
1252024,
},
["Absorb Power"] = {
1236811,
},
["[DNT] Gain Power"] = {
1236812,
},
["Cover Credit [DNT]"] = {
1236820,
1237130,
},
["Powered Core"] = {
1236824,
},
["Ensemble: Golden Fleet Sailing Garb"] = {
1236826,
},
["Preparing to Jump"] = {
1236829,
},
["[DNT] Preparing to Jump"] = {
1236832,
},
["Depleted Core"] = {
1236835,
1237766,
1259146,
1259147,
},
["Durable Information Storage Container Memory Card"] = {
1236836,
},
["Practiced Strike"] = {
1236849,
},
["Collect Orcish Fence"] = {
1236854,
},
["Collect Frostwall Architect's Table"] = {
1236855,
},
["Collect Orcish Warlord's Planning Table"] = {
1236856,
},
["Collect Warsong Workbench"] = {
1236857,
},
["Collect Orcish Banded Barrel"] = {
1236858,
},
["Collect Wine Barrel"] = {
1236859,
},
["Collect Wooden Shipping Crate"] = {
1236860,
},
["Collect Youngling's Courser Toys"] = {
1236861,
},
["Collect Orcish Lumberjack's Stool"] = {
1236862,
},
["Collect Frostwolf Banded Stool"] = {
1236863,
},
["Collect Orcish Sleeping Cot"] = {
1236864,
},
["Collect Peon's Work Bucket"] = {
1236865,
},
["Collect Zuldazar Cook's Griddle"] = {
1236866,
},
["Collect Zandalari Wall Shelf"] = {
1236867,
},
["Ensemble: Zocalo Merchant's Wear"] = {
1236868,
},
["[Do not use][DNT]Become Tank"] = {
1236876,
},
["[Do not use]Arcane Armor"] = {
1236882,
},
["Petting...?"] = {
1236883,
},
["Vantus Rune: Manaforge Omega"] = {
1236886,
1236887,
1236888,
1236889,
1236890,
1236891,
1236908,
},
["Vantus Rune: Plexus Sentinel"] = {
1236892,
1236900,
},
["Vantus Rune: Loom'ithar"] = {
1236893,
1236901,
},
["Vantus Rune: Soulbinder Naazindhri"] = {
1236894,
1236902,
},
["Vantus Rune: Forgeweaver Araz"] = {
1236895,
1236903,
},
["Vantus Rune: The Soul Hunters"] = {
1236896,
1236904,
},
["Vantus Rune: Fractillus"] = {
1236897,
1236905,
},
["Vantus Rune: Nexus-King Salhadaar"] = {
1236898,
1236906,
},
["Vantus Rune: Dimensius, the All-Devouring"] = {
1236899,
1236907,
},
["Stormwind Prompt (DNT)"] = {
1236911,
1236912,
1277530,
1277532,
},
["Apply RPE (DNT)"] = {
1236914,
},
["Legion Remix"] = {
1236916,
},
["Orgrimmar Prompt (DNT)"] = {
1236918,
1236920,
},
["RPE Generic Return Text (DNT)"] = {
1236919,
},
["Dragonflight Prompt (DNT)"] = {
1236923,
1236924,
1236926,
1236927,
1236928,
},
["Igniting the fallen"] = {
1236934,
},
["Critical Overload"] = {
1236935,
1236940,
},
["<DNT> Ping Ultradon"] = {
1236946,
},
["<DNT> Damage Self"] = {
1236947,
},
["<DNT> Kill Credit"] = {
1236948,
1242269,
1244945,
},
["Start Private Convo [DNT]"] = {
1236950,
},
["Power Absorbed"] = {
1236951,
},
["Skiff"] = {
1236952,
},
["Devouring Spittle"] = {
1236958,
1236959,
},
["[DNT]Statue Collision"] = {
1236960,
},
["[DNT] Emote Replacement - Duck"] = {
1236963,
},
["Vibrant Spark"] = {
1236974,
1236983,
},
["Blighted Quiver"] = {
1236975,
1236976,
1264291,
},
["[DNT]Anti-Exploit Area Trigger"] = {
1236977,
1241143,
},
["[DNT] Test Sound Void Channel Beam"] = {
1236980,
},
["Hawkstrider Hatchling"] = {
1236986,
},
["Gathering Moonlight"] = {
1236989,
},
["Moonlight Suffusion"] = {
1236990,
},
["Empowered Soul"] = {
1236996,
},
["Crystal [DNT]"] = {
1236999,
},
["Connection"] = {
1237007,
},
["Energy Wave"] = {
1237011,
},
["Dawn's Protection"] = {
1237015,
1237017,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench01.m2"] = {
1237018,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel01.m2"] = {
1237019,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_GrindingWheel02.m2"] = {
1237020,
},
["Collect Vessel of the Howling Ossuary"] = {
1237022,
},
["Collect Griftah's Mystical Polter-Urn"] = {
1237023,
},
["Collect Forgotten Amani Urn"] = {
1237024,
},
["Collect Broken Amani Ritual Urn"] = {
1237025,
},
["[DNT] Test Sound Void Channel Omni"] = {
1237026,
},
["Collect Purified Troll Urn"] = {
1237028,
},
["Collect Cracked Amani Funerary Urn"] = {
1237029,
},
["Collect Ruined Amani Ritual Urn"] = {
1237030,
},
["Collect Shattered Amani Ritual Urn"] = {
1237031,
},
["Voidstalker Sting"] = {
1237035,
1237038,
1237040,
1238180,
1258403,
1271226,
},
["[DNT] Test Sound Void Bolt Large"] = {
1237037,
},
["[DNT] Test Sound Void Bolt Medium"] = {
1237042,
},
["[DNT] Test Sound Void Bolt Small"] = {
1237043,
},
["Violence Infusion"] = {
1237044,
1239595,
1239597,
},
["Command of the Domanaar"] = {
1237050,
1237053,
1237070,
},
["Kneel (DNT)"] = {
1237057,
},
["Fall to Void [DNT]"] = {
1237066,
},
["Decrementing"] = {
1237069,
},
["Lightcrazed Frenzy"] = {
1237073,
1237075,
1263420,
},
["Ravenous Slam"] = {
1237079,
1331742,
},
["Ethereal Empowerment"] = {
1237082,
1237142,
1237202,
1237208,
1245763,
1251149,
},
["Ward Repulsion"] = {
1237085,
},
["Carry Lightwood Weapon"] = {
1237087,
1263750,
},
["Nullgaze Surge"] = {
1237088,
1237226,
},
["Bloodthirsty Gaze"] = {
1237090,
1237091,
1237092,
1253410,
1253418,
1257310,
1317906,
},
["Crushing Footfalls"] = {
1237093,
},
["Phase Energy"] = {
1237094,
1237095,
1237096,
1238017,
},
["Worldsoul Consumption"] = {
1237102,
1237111,
},
["[DNT] Ping Roots"] = {
1237112,
},
["Unleashed Detonation"] = {
1237113,
},
["[DNT] Ping Followers - Chat"] = {
1237115,
},
["Casting (DNT)"] = {
1237118,
},
["[DNT] Don't run! Walk! Slowly!"] = {
1237121,
},
["Teleport: Eco-Dome, Al'dani"] = {
1237124,
},
["Bear Idol"] = {
1237132,
1237133,
},
["[DNT] Ping Nearby Summon"] = {
1237136,
},
["Vorpal Overload"] = {
1237137,
1237140,
},
["Taking Core"] = {
1237139,
},
["[DNT] Ping Followers - Photo Spot"] = {
1237141,
},
["[DNT] Match Leader's Facing"] = {
1237143,
},
["Set Keystone Map: Eco-Dome Al'dani"] = {
1237145,
},
["Radiation Pool"] = {
1237146,
1237160,
},
["Siphoning Void"] = {
1237153,
},
["The Void's Toll"] = {
1237157,
1263342,
},
["Burst of Zealotry"] = {
1237158,
},
["Rift Simulacrum"] = {
1237163,
1237192,
1237194,
1237206,
1237214,
1261016,
1261017,
1261342,
1261343,
1261344,
},
["Incise"] = {
1237166,
1237167,
1237267,
},
["[DNT] Scoreboard - Points - Token Used"] = {
1237169,
},
["Activate Bear Idol"] = {
1237170,
},
["Splintered Fates"] = {
1237186,
},
["Splintered Fate"] = {
1237188,
},
["Overwhelming Thirst"] = {
1237193,
},
["Overbloom"] = {
1237197,
1237200,
1237207,
1237210,
1265301,
1265302,
},
["[DNT] Dummy Aura - Table Interact complete"] = {
1237209,
1240501,
},
["Q04a - En'liahn Image Visibility Area Trigger [DNT]"] = {
1237213,
},
["Path of the Eco-Dome"] = {
1237215,
},
["Slow Shroomed"] = {
1237219,
},
["Stinging Sandstorm"] = {
1237220,
1237224,
},
["[DNT] Ain't No Rest..."] = {
1237222,
},
["River's Restoration"] = {
1237225,
},
["Speed Shroomed"] = {
1237227,
},
["[DNT] Cast Random Aura"] = {
1237228,
},
["[dnt] Eth Barrel applies extra action aura"] = {
1237230,
},
["Sparkle Shroomed"] = {
1237231,
},
["Used Skyward Ascent (DNT)"] = {
1237234,
},
["Shrink Shroomed"] = {
1237237,
},
["Draconic Inspiration"] = {
1237241,
},
["Decroding Spittle"] = {
1237245,
},
["Torrential Force"] = {
1237246,
},
["Scrying Across Worlds"] = {
1237247,
},
["Void Bombardment"] = {
1237253,
1254853,
1254854,
1254858,
1255176,
1299891,
},
["Disabling Throw"] = {
1237256,
},
["Decroding Puddle"] = {
1237257,
1237258,
},
["Empower Zone"] = {
1237259,
},
["Untethered Retreat"] = {
1237261,
1237288,
},
["Torrential Totem"] = {
1237262,
},
["Cancel Aura - Tutorial Pretzel Deposit [DNT]"] = {
1237264,
1240549,
},
["Cancel Aura - Tutorial Soup Deposit [DNT]"] = {
1237265,
1240550,
},
["Cancel Aura - Tutorial Brew Deposit [DNT]"] = {
1237266,
1240551,
},
["Temporal Cycle"] = {
1237269,
},
["Lair Weaving"] = {
1237272,
1237285,
1237286,
1237307,
1237309,
1237310,
1237339,
1237903,
},
["Used Skyward Ascent For Real  (DNT)"] = {
1237290,
},
["Used Surge Forward  (DNT)"] = {
1237292,
},
["Borrow Power"] = {
1237293,
1237294,
1237298,
1237299,
},
["Gamma Burst"] = {
1237318,
1237319,
1237320,
1237321,
1237325,
1248337,
},
["Equip Glaive Conditioned [DNT]"] = {
1237326,
},
["Equip Glaive [DNT]"] = {
1237327,
},
["[DNT] Test Sound Holy Retribution Bolt Stereo"] = {
1237329,
},
["Add Keystone Affix: Sands of Time"] = {
1237331,
},
["<DNT> Stun Ultradon"] = {
1237332,
},
["[DNT] Test Sound Holy Retribution Bolt"] = {
1237333,
1237341,
1237343,
},
["<DNT> Summon Wound 2"] = {
1237334,
},
["<DNT> Summon Wound"] = {
1237335,
1237336,
1237337,
},
["Mount Up (DNTT)"] = {
1237338,
},
["<DNT> Ride Vehicle"] = {
1237340,
},
["Haranir - Allied Race"] = {
1237342,
},
["Permanent Feign Death (Lightbloom, Lynx)"] = {
1237346,
},
["[DNT] Test Sound Holy Retribution Channel Omni"] = {
1237349,
},
["Q05 - Ritual of Severing - Summon Vehicle [DNT]"] = {
1237350,
},
["Q05 - Ritual of Severing - Kill Credit + Maintain Auras + Summons [DNT]"] = {
1237351,
},
["<DNT> Clean Up All Weak Spots"] = {
1237353,
},
["Permanent Feign Death (Lightbloom, Dragonhawk)"] = {
1237354,
},
["[DNT] Test Sound Holy Retribution Nova Heavy"] = {
1237356,
},
["CONVERSATION 03 - ON SENTRY DEATH"] = {
1237357,
},
["<DNT> Personal Phase for Ballista (LQM)"] = {
1237365,
},
["Cancel - Haranir - Allied Race"] = {
1237366,
},
["Spawn Mushrooms"] = {
1237371,
},
["Baby Karesh Fox - Orange"] = {
1237372,
},
["Alliance Turn In Visual [DNT]"] = {
1237373,
},
["Tangle Cosmetic Despawn [DNT]"] = {
1237374,
},
["Veridian Thorntail"] = {
1237377,
},
["Horde Turn In Visual [DNT]"] = {
1237378,
},
["Scrappy Thorntail"] = {
1237379,
},
["Arcanoconstruct Salvo"] = {
1237381,
1237598,
1237600,
},
["[DNT] Exit - Countdown Timer"] = {
1237382,
1247298,
1251340,
1251341,
1276975,
1276976,
1292059,
},
["<DNT> Summon Nalorakk"] = {
1237387,
},
["[DNT] Summon Angry Voidwalker"] = {
1237389,
},
["<DNT> Summon Ultradon"] = {
1237391,
},
["Row Walker's Deflectors"] = {
1237486,
},
["Row Walker's Insurance"] = {
1237487,
},
["Row Walker's Swiftgrips"] = {
1237488,
},
["Hexwoven Strand"] = {
1237489,
},
["Thalassian Competitor's Leather Boots"] = {
1237490,
},
["Thalassian Competitor's Leather Chestpiece"] = {
1237491,
},
["Thalassian Competitor's Leather Gloves"] = {
1237492,
},
["Thalassian Competitor's Leather Mask"] = {
1237493,
},
["Thalassian Competitor's Leather Trousers"] = {
1237494,
},
["Thalassian Competitor's Leather Shoulderpads"] = {
1237495,
},
["Thalassian Competitor's Leather Belt"] = {
1237496,
},
["Thalassian Competitor's Leather Wristwraps"] = {
1237497,
},
["World Tree Rootwraps"] = {
1237498,
},
["Smuggler's Leather Tunic"] = {
1237499,
},
["Smuggler's Leather Footpads"] = {
1237500,
},
["Smuggler's Reinforced Gloves"] = {
1237501,
},
["Smuggler's Reinforced Hood"] = {
1237502,
},
["Smuggler's Reinforced Pants"] = {
1237503,
},
["Smuggler's Reinforced Shoulderguards"] = {
1237504,
},
["Smuggler's Reinforced Binding"] = {
1237505,
},
["Smuggler's Leather Wristbands"] = {
1237506,
},
["Silvermoon Agent's Coat"] = {
1237507,
},
["Silvermoon Agent's Sneakers"] = {
1237508,
},
["Silvermoon Agent's Handwraps"] = {
1237509,
},
["Silvermoon Agent's Cover"] = {
1237510,
},
["Silvermoon Agent's Leggings"] = {
1237511,
},
["Silvermoon Agent's Mantle"] = {
1237512,
},
["Silvermoon Agent's Utility Belt"] = {
1237513,
},
["Silvermoon Agent's Deflectors"] = {
1237514,
},
["Ranger-General's Grips"] = {
1237515,
},
["Axe-Flingin' Bands"] = {
1237516,
},
["World Tender's Trunkplate"] = {
1237517,
},
["World Tender's Rootslippers"] = {
1237518,
},
["World Tender's Barkclasp"] = {
1237519,
},
["Thalassian Competitor's Chain Tunic"] = {
1237520,
},
["Thalassian Competitor's Chain Stompers"] = {
1237521,
},
["Thalassian Competitor's Chain Grips"] = {
1237522,
},
["Thalassian Competitor's Chain Cowl"] = {
1237523,
},
["Thalassian Competitor's Chain Leggings"] = {
1237524,
},
["Thalassian Competitor's Chain Epaulets"] = {
1237525,
},
["Thalassian Competitor's Chain Girdle"] = {
1237526,
},
["Thalassian Competitor's Chain Cuffs"] = {
1237527,
},
["Scout's Scaled Vest"] = {
1237528,
},
["Scout's Scaled Boots"] = {
1237529,
},
["Scout's Polished Gauntlets"] = {
1237530,
},
["Scout's Polished Skullcap"] = {
1237531,
},
["Scout's Polished Legguards"] = {
1237532,
},
["Scout's Polished Spaulders"] = {
1237533,
},
["Scout's Polished Wrap"] = {
1237534,
},
["Scout's Scaled Bracers"] = {
1237535,
},
["Farstrider's Scouting Vest"] = {
1237536,
},
["Farstrider's Razor Talons"] = {
1237537,
},
["Farstrider's Sharpened Claws"] = {
1237538,
},
["Farstrider's Unwavering Visage"] = {
1237539,
},
["Farstrider's Reinforced Faulds"] = {
1237540,
},
["Farstrider's Brilliant Plumes"] = {
1237541,
},
["Farstrider's Trophy Belt"] = {
1237542,
},
["Farstrider's Plated Bracers"] = {
1237543,
},
["Forest Hunter's Armor Kit"] = {
1237544,
},
["Blood Knight's Armor Kit"] = {
1237545,
},
["Thalassian Scout Armor Kit"] = {
1237546,
},
["Void-Touched Drums"] = {
1237547,
},
["Chemist's Cap"] = {
1237548,
},
["Sin'dorei Alchemist's Hat"] = {
1237549,
},
["Thalassian Alchemist's Mixcap"] = {
1237550,
},
["Apprentice Smith's Apron"] = {
1237551,
},
["Sin'dorei Forgemaster's Cover"] = {
1237552,
},
["Thalassian Ironbender's Regalia"] = {
1237553,
},
["Tinker's Handguard"] = {
1237554,
},
["Sin'dorei Engineer's Gloves"] = {
1237555,
},
["Thalassian Scrapmaster's Gauntlets"] = {
1237556,
},
["Eversong Botanist's Satchel"] = {
1237557,
},
["Sin'dorei Herbalist's Backpack"] = {
1237558,
},
["Thalassian Herbtender's Cradle"] = {
1237559,
},
["Apprentice Jeweler's Apron"] = {
1237560,
},
["Sin'dorei Jeweler's Cover"] = {
1237561,
},
["Thalassian Gemshaper's Grand Cover"] = {
1237562,
},
["Hideworker's Cover"] = {
1237563,
},
["Sin'dorei Leathershaper's Smock"] = {
1237564,
},
["Thalassian Hideshaper's Regalia"] = {
1237565,
},
["Skinner's Backpack"] = {
1237566,
},
["Sin'dorei Hunter's Pack"] = {
1237567,
},
["Thalassian Wildseeker's Workbag"] = {
1237568,
},
["Eversong Hunter's Headcover"] = {
1237570,
},
["Thalassian Wildseeker's Stridercap"] = {
1237571,
},
["Scalewoven Hide"] = {
1237572,
},
["Infused Scalewoven Hide"] = {
1237573,
},
["Sin'dorei Armor Banding"] = {
1237574,
},
["Silvermoon Weapon Wrap"] = {
1237575,
},
["Blessed Pango Charm"] = {
1237577,
1244243,
1259060,
},
["Primal Spore Binding"] = {
1237578,
1244276,
1259124,
1259127,
},
["Devouring Banding"] = {
1237579,
1244238,
1259213,
1259216,
1259229,
},
["Shul'ka Warding"] = {
1237583,
1237587,
},
["Etheric Victory"] = {
1237584,
1237613,
},
["<DNT> Stun Cover Spell"] = {
1237585,
},
["Veil of Void"] = {
1237586,
1237588,
1237594,
1237595,
},
["[DNT] Ping Nearby Monster"] = {
1237590,
},
["Q05 - Summon Coalesced Spirit 000 [DNT]"] = {
1237596,
},
["Test Missiles"] = {
1237597,
},
["Serrated Claws"] = {
1237601,
1269908,
},
["Template - Character Data Elements (DNT)"] = {
1237604,
},
["Reality Bound"] = {
1237610,
1237620,
},
["Palisade's Protection"] = {
1237611,
},
["Q05 - Summon Rift Shade 000 [DNT]"] = {
1237612,
},
["Ranger Captain's Mark"] = {
1237614,
1237623,
1237625,
1259856,
1259861,
1259863,
1260010,
1260100,
},
["Overflowing Void"] = {
1237615,
},
["[DNT] Ping Weak Spot Demon Creator"] = {
1237616,
},
["Q05 - Summon Decaying Essence 000 [DNT]"] = {
1237617,
},
["Q05 - Summon Ectoplasmic Ooze 000 [DNT]"] = {
1237619,
},
["Coal of Jan'alai"] = {
1237621,
1239454,
1239455,
1255269,
},
["Q05 - Summon Ectoplasmic Ooze 001 [DNT]"] = {
1237622,
},
["Q05 - Ritual of Severing completed - Kill Credit with Label to Player Only [DNT]"] = {
1237626,
},
["Loombeast Walk anim replacement [DNT]"] = {
1237630,
},
["Moonlit Nightsaber"] = {
1237631,
},
["<DNT> Shrink"] = {
1237633,
},
["Q05 - Summon Coalesced Spirit 001 [DNT]"] = {
1237637,
},
["Q05 - Summon Decaying Essence 001 [DNT]"] = {
1237641,
},
["Q05 - Summon Ectoplasmic Ooze 002 [DNT]"] = {
1237644,
},
["Q05 - Summon Rift Shade 001 [DNT]"] = {
1237646,
},
["Q05 - Summon Coalesced Spirit 002 [DNT]"] = {
1237648,
},
["Q05 - Summon Ectoplasmic Ooze 003 [DNT]"] = {
1237649,
},
["Q05 - Summon Ectoplasmic Ooze 004 [DNT]"] = {
1237650,
},
["Q05 - Summon Ectoplasmic Ooze 005 [DNT]"] = {
1237651,
},
["Q05 - Summon Decaying Essence 002 [DNT]"] = {
1237653,
},
["Q05 - Summon Rift Shade 002 [DNT]"] = {
1237655,
},
["Q05 - Summon En'liahn [DNT]"] = {
1237658,
},
["Teleport to the Darkwell"] = {
1237675,
},
["Collect Sturdy Wall Rack"] = {
1237678,
},
["Collect Sturdy Fireplace"] = {
1237679,
},
["Collect Rugged Stool"] = {
1237680,
},
["Collect Iron Chain Chandelier"] = {
1237681,
},
["Collect Iron-Reinforced Door"] = {
1237682,
},
["Collect Tusked Gazebo"] = {
1237683,
},
["Collect Nightborne Fireplace"] = {
1237684,
},
["Start Conversation - Truth Response [DNT]"] = {
1237685,
},
["Start Conversation - Lie Response [DNT]"] = {
1237686,
},
["Collect [DNT] Small String of Schmancy Goblin Lights - DO NOT USE - duplicate"] = {
1237692,
},
["Collect Silvermoon Sundial"] = {
1237693,
},
["Mass Ejection"] = {
1237694,
},
["Stardust Nova"] = {
1237695,
},
["Debris Field"] = {
1237696,
},
["Entropic Wrath"] = {
1237697,
1237698,
1237699,
1237700,
},
["Ivory Savagemane"] = {
1237703,
},
["[DNT] Put on a raincloak (random color)"] = {
1237709,
},
["Twisted Crusade"] = {
1237711,
1242247,
1257606,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Explosion (Hufton)"] = {
1237714,
},
["[DNT] Test Sound Holy Retribution Channel Beam"] = {
1237715,
},
["Silverstrike Ricochet"] = {
1237716,
1237727,
1237729,
1241148,
1259864,
1259866,
1259867,
1259869,
1259998,
},
["[DNT] HUB - SPAWN TEST"] = {
1237717,
},
["Overcharged Mana"] = {
1237718,
},
["[PH] Pitlord AoE"] = {
1237722,
},
["Team Up!"] = {
1237723,
},
["[PH] Pitlord Finisher"] = {
1237724,
},
["CONVERSATION 07 - ON SENTRY APPROACH - Rommath Spawn"] = {
1237732,
},
["Velaryn's Soul"] = {
1237735,
1237743,
1237750,
},
["Palisade's Penance"] = {
1237736,
},
["Null Ruptures"] = {
1237737,
},
["Emerge from the Twisting Nether"] = {
1237738,
},
["Consumed by Mana"] = {
1237739,
1237740,
1237753,
1238243,
},
["Echoes of Shattrath"] = {
1237741,
1237744,
},
["[DNT] Soul Stacking"] = {
1237742,
},
["Siege Turret"] = {
1237746,
},
["Adarus' Soul"] = {
1237754,
1237765,
1237767,
},
["Ilyssa's Soul"] = {
1237756,
1237758,
1237760,
},
["[DNT] Spawn 8 mythic Unbound Soul"] = {
1237757,
},
["Void Summoning"] = {
1237761,
},
["<DNT> Ping Bosses on Quest Accept"] = {
1237768,
},
["Echoing Invocation"] = {
1237769,
1237770,
1238867,
},
["[DNT] Spawn Rifts"] = {
1237771,
},
["Heavy Draw"] = {
1237772,
},
["Lynx Frenzy"] = {
1237774,
},
["Band of the Shattered Soul"] = {
1237777,
},
["Collect Orcish Scribe's Drafting Table"] = {
1237782,
},
["Collect Small Purple Suramar Seat Cushion"] = {
1237783,
},
["Collect Gilnean Circular Rug"] = {
1237784,
},
["Collect Silvermoon Painter's Cushion"] = {
1237785,
},
["Collect Small Silvermoon Seat Cushion"] = {
1237786,
},
["Collect Triangular Silvermoon Seat Cushion"] = {
1237788,
},
["Collect Circular Silvermoon Seat Cushion"] = {
1237789,
},
["Collect Silvermoon Pillow Roll"] = {
1237790,
},
["Collect Tied-Left Leather Curtains"] = {
1237791,
},
["Collect Closed Leather Curtains"] = {
1237792,
},
["Collect Leather Valance"] = {
1237793,
},
["Collect Tied-Open Folk Curtains"] = {
1237794,
},
["Collect Closed Folk Curtains"] = {
1237795,
},
["Collect Durable Folk Valance"] = {
1237796,
},
["Collect Restful Wooden Bench"] = {
1237797,
},
["Collect Light-Infused Fountain"] = {
1237798,
},
["Collect Tiny String of Schmancy Goblin Lights"] = {
1237799,
},
["Collect Small String of Schmancy Goblin Lights"] = {
1237800,
},
["Collect Drooping String of Schmancy Goblin Lights"] = {
1237801,
},
["Collect Very Long String of Schmancy Goblin Lights"] = {
1237802,
},
["Collect Long String of Schmancy Goblin Lights"] = {
1237803,
},
["[DNT] Test Sound Holy Retribution State Large Stereo"] = {
1237806,
},
["[DNT] Spawn 4 Unbound Soul"] = {
1237807,
},
["CONVERSATION 08 - GUARDS ARRIVE"] = {
1237808,
},
["Collect Teal Suramar Seat Cushion"] = {
1237809,
},
["Collect Purple Suramar Seat Cushion"] = {
1237810,
},
["Collect Small Red Suramar Seat Cushion"] = {
1237811,
},
["[DNT] Test Sound Holy Retribution State Large"] = {
1237813,
},
["[DNT] Test Sound Holy Retribution State Medium"] = {
1237814,
},
["CONVERSATION 09 - BOSS 2: ERASIUS SUNLASH"] = {
1237815,
},
["[DNT] Test Sound Holy Retribution State Small"] = {
1237816,
},
["[DNT] Draenei Home Portal"] = {
1237818,
},
["Shield Strength [DNT]"] = {
1237839,
},
["[DNT] Ping Nearby Cave Draenei"] = {
1237840,
1239602,
},
["Drain Shield"] = {
1237842,
1251306,
1254246,
},
["The Hunger"] = {
1237847,
},
["I Have To Make Sure"] = {
1237851,
},
["Display Cynosure"] = {
1237852,
},
["Earthrupture Strike"] = {
1237855,
1237856,
},
["Shattered Soul's Embrace"] = {
1237859,
},
["CONVERSATION 13: BOSS 4 - DEGENTRIUS - ON DEATH"] = {
1237867,
},
["[Do not use]Precast missile from tubes"] = {
1237870,
},
["Cosmetic - Arcane Teleport"] = {
1237871,
},
["[Do not use]Precast missile"] = {
1237872,
1240059,
},
["[DNT] Override Name: Tul'amar, Thrice-Exiled"] = {
1237873,
},
["NPE Mode Completed (DNT)"] = {
1237876,
},
["Remote Overload"] = {
1237881,
},
["[DNT] Phased Enraged Lapbug"] = {
1237883,
},
["Burrowing..."] = {
1237884,
},
["Thorn Bloom"] = {
1237885,
1238467,
1238474,
},
["[DNT] Phased Creatures"] = {
1237890,
1237892,
},
["Veilshatter Roar"] = {
1237893,
1238078,
1238079,
},
["Collect Surwich Peddler's Wagon"] = {
1237895,
},
["Collect Sethraliss Priest's Pillow"] = {
1237896,
},
["Collect Sethrak Neckroll Pillow"] = {
1237897,
},
["Collect Circular Elven Table"] = {
1237898,
},
["Collect Elegant Wall Drape"] = {
1237899,
},
["Collect Elven Floral Window"] = {
1237900,
},
["Collect Majestic Lightwood Table"] = {
1237901,
},
["Carry Amani Crate"] = {
1237908,
},
["Reverse Cast Summoned Mirror Image"] = {
1237909,
},
["Behind Enemy Lines"] = {
1237913,
1237915,
1237916,
},
["Send Event and Private Conversation, conditioned [DNT]"] = {
1237917,
},
["[DNT] Timewalker's Might"] = {
1237921,
},
["[DNT] Add Need + Advert - Remove Weather Equipment"] = {
1237923,
},
["[DNT] Remove Weather Equipment"] = {
1237924,
},
["[DNT] Cancel \"Cosmetic Aura - Weather-Dependent\" auras"] = {
1237925,
},
["Disable DR Tracker"] = {
1237926,
},
["[DNT] Phased Souls"] = {
1237927,
},
["[DNT] Phase Flier Cosmetic"] = {
1237928,
},
["[DNT] Remix Intro Alt Skip"] = {
1237930,
},
["Etheric Brannmorpher"] = {
1237944,
1237975,
1240273,
},
["Brann Bronzebeard Costume"] = {
1237945,
},
["Ensemble: Emberwind Regalia"] = {
1237957,
},
["Ensemble: Timestalker's Armor"] = {
1237958,
},
["Ensemble: Life-Binder's Armor"] = {
1237959,
},
["Ensemble: Staghelm Armor"] = {
1237960,
},
["Ensemble: Armor of Torment"] = {
1237961,
},
["Ensemble: Grimforged Armor"] = {
1237962,
},
["Rootland Crab Lure"] = {
1237963,
},
["Ensemble: Executioner's Bladed Battlegear"] = {
1237966,
},
["Ensemble: Hellfire Raiment"] = {
1237967,
},
["Ensemble: Flamelash Armor"] = {
1237968,
},
["Ensemble: Shadowslayer Armor"] = {
1237969,
},
["Ensemble: Vestments of Searing Radiance"] = {
1237970,
},
["Ensemble: Blood Vindicator's Armor"] = {
1237972,
},
["Ensemble: Death-Touched Battlegear"] = {
1237973,
},
["Tempo Charged"] = {
1237978,
},
["Spawn Flowers"] = {
1237981,
},
["Ethereal Brannmorpher"] = {
1237983,
1237984,
},
["Brannmorphed"] = {
1237986,
},
["Mystical Haze"] = {
1237990,
1238023,
1238029,
1284993,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_Pillar.wmo - DO NOT USE - duplicate"] = {
1237995,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_S.wmo - DO NOT USE - duplicate"] = {
1237996,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L.wmo - DO NOT USE - duplicate"] = {
1237997,
},
["[DNT] [AUTOGEN] Collect 12PH_NightElf_INE01_Partition_W_L_Arch.wmo - DO NOT USE - duplicate"] = {
1237998,
},
["Ethereal Control Zone 01 Visual [DNT]"] = {
1238001,
1319510,
},
["Arcane Leak"] = {
1238002,
},
["Collect [DNT] Silvermoon Round Interior Pillar - DO NOT USE - duplicate"] = {
1238004,
},
["Ethereal Control Zone 02 Visual [DNT]"] = {
1238005,
},
["Ethereal Control Zone 03 Visual [DNT]"] = {
1238006,
},
["Collect [DNT] Silvermoon Interior Wall - DO NOT USE - duplicate"] = {
1238007,
},
["Collect [DNT] Silvermoon Interior Narrow Wall - DO NOT USE - duplicate"] = {
1238008,
},
["Invigorating Healing Potion"] = {
1238009,
1238010,
},
["Q05 - Ritual of Severing Vehicle - Shul'ka Warding 03 - Ward VFX [DNT]"] = {
1238012,
},
["Spellblade Sear"] = {
1238015,
1238016,
},
["Summon Portal [DNT]"] = {
1238018,
1247186,
},
["[DNT] 11.2 - Karesh - Tazavesh - Dome - Sound Squisher"] = {
1238021,
},
["Rift Madness"] = {
1238024,
1245007,
1264756,
1264757,
1264780,
1264782,
1264975,
1268901,
1268905,
1268994,
1268995,
1275637,
},
["Caught Red Handed"] = {
1238027,
},
["Back at it!"] = {
1238028,
},
["Hang in there!"] = {
1238034,
},
["Might not... make it..."] = {
1238035,
},
["I'll fix what's got ye down."] = {
1238036,
},
["[DNT] Snack"] = {
1238037,
},
["Hey! Be careful."] = {
1238038,
},
["Don't stand there!"] = {
1238040,
},
["Ionizing Strike"] = {
1238042,
},
["Gift of Aln"] = {
1238045,
},
["Little too close for my taste!"] = {
1238046,
},
["Time tae go all out!"] = {
1238048,
},
["Ol' Brann's got your back!"] = {
1238049,
},
["Cosmetic - Submerged/Emerge"] = {
1238051,
},
["Mother's Wrath"] = {
1238053,
1287244,
1287248,
1298367,
1298369,
1301120,
1301122,
1302337,
1302338,
1302339,
1302340,
1302364,
1302365,
1302366,
1302367,
1302368,
1307505,
1307510,
1307537,
1311037,
1318608,
},
["Pick Event [DNT]"] = {
1238054,
},
["Watcher Distracted"] = {
1238055,
},
["Ritual of Severing"] = {
1238056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Workbench02.m2"] = {
1238059,
},
["Spore Spines"] = {
1238084,
1238085,
},
["Q1 Indicator [DNT]"] = {
1238086,
},
["Q2 Indicator [DNT]"] = {
1238087,
},
["Fierce Stomp"] = {
1238091,
},
["Q01 - See En'liahn's Rift Madness Aura [DNT]"] = {
1238093,
},
["Beastly"] = {
1238100,
},
["Trapper"] = {
1238102,
},
["Rich"] = {
1238103,
},
["Throw Object"] = {
1238113,
},
["[DNT] Affix Placard"] = {
1238136,
},
["Energy Coil"] = {
1238137,
},
["Push Loot Arcane Transfer Staff (DNT)"] = {
1238138,
},
["Lightbloom Pollination"] = {
1238158,
},
["Collect Head of the Broodmother"] = {
1238162,
},
["Pyromastery"] = {
1238171,
1238187,
},
["Pollen Surge"] = {
1238173,
},
["Collect/Loot Event"] = {
1238174,
1238179,
1238184,
1238192,
1238195,
1238196,
1238199,
1238248,
1247416,
1247417,
1270338,
1270345,
1270397,
1289955,
1290050,
1290051,
1290067,
1290068,
1290072,
1290074,
1290076,
1290603,
1291704,
1292237,
1292240,
1292241,
},
["[DNT] Teleport to Freehold"] = {
1238188,
1238191,
},
["Piercing Earth"] = {
1238189,
1238231,
},
["Frantic Blooming"] = {
1238190,
1238200,
1238203,
1255420,
},
["Volatile Fissure"] = {
1238206,
1238210,
1238228,
},
["[DNT] Cancel Aura - Need/Advert - Weather Equip Removal"] = {
1238208,
},
["[DNT] Cancel Need/Advert aura on removal (timed)"] = {
1238209,
},
["PH"] = {
1238211,
1238212,
},
["The Delver Within"] = {
1238213,
},
["Carrying Arcandor Casks"] = {
1238227,
},
["Seed Shot"] = {
1238232,
},
["Tied"] = {
1238239,
},
["Cursing"] = {
1238241,
},
["Summon Guardians [DNT]"] = {
1238245,
},
["Summon Zul'jarra"] = {
1238246,
},
["Encounter Done (DNT)"] = {
1238253,
},
["The Dawnwell"] = {
1238254,
1242592,
},
["Whirling Spirit"] = {
1238255,
1320845,
},
["Echo of Xal'atath, Blade of the Black Empire"] = {
1238260,
},
["Thornclaw Leap"] = {
1238261,
1238262,
1238263,
1269123,
1269126,
},
["Ramping Power"] = {
1238266,
},
["Dread Horrorling"] = {
1238270,
},
["Impartial Watcher"] = {
1238271,
},
["Penumbral Terror"] = {
1238272,
},
["Rhay'Dahr"] = {
1238273,
},
["Observer, Baby (Blue) - no icon"] = {
1238274,
},
["Looker Gaz'kreth Jr."] = {
1238275,
},
["Ancestral Wisdom"] = {
1238279,
},
["Rune Carved Weapon"] = {
1238281,
1238673,
},
["Xanthous Siphonmite"] = {
1238282,
},
["Jimmy"] = {
1238283,
},
["Cyan Siphonmite"] = {
1238284,
},
["Swift End"] = {
1238286,
},
["Carry Empty Bowl"] = {
1238288,
1249993,
},
["Deathly Intent"] = {
1238295,
},
["Vitriolic Inchshifter"] = {
1238328,
},
["Worm, Cosmic - Critter (Red)"] = {
1238329,
},
["Palek'ti, the Mouth of Nothingness"] = {
1238330,
},
["Shimmering Inchshifter"] = {
1238331,
},
["Graceful Cosmic Ray Pup"] = {
1238332,
},
["Sao'rhon"] = {
1238334,
},
["Inquisitive Cosmic Ray Pup"] = {
1238335,
},
["Duskthief"] = {
1238336,
},
["Mr. Long-Legs"] = {
1238337,
},
["Heka'Tarnos, Bringer of Discord"] = {
1238338,
},
["Collect Val'sharah Bookcase"] = {
1238339,
},
["Collect Small Val'sharah Bookcase"] = {
1238340,
},
["Copper Lapbug"] = {
1238341,
},
["Collect Kaldorei Chef's Table"] = {
1238342,
},
["Collect Kaldorei Washbasin"] = {
1238343,
},
["[DNT] [AUTOGEN] Add Decor 1696 To Storage"] = {
1238344,
},
["Collect Zocalo Drinks"] = {
1238345,
},
["Cerulean Lapbug"] = {
1238346,
},
["Collect Round Stitched Cushion"] = {
1238347,
},
["Collect Stitched Pillow Roll"] = {
1238348,
},
["Collect Iron-Studded Wooden Window"] = {
1238349,
},
["Collect Charming Seat Cushion"] = {
1238350,
},
["Collect Checkered Charming Seat Cushion"] = {
1238351,
},
["Collect Thunder Totem Kiln"] = {
1238352,
},
["Collect Old Salt's Fireplace"] = {
1238353,
},
["Collect Rolled Scroll"] = {
1238355,
},
["Barrelborn Fury"] = {
1238362,
},
["Collect \"Aspects in the Clouds\" Painting"] = {
1238364,
},
["[DNT] Cosmetic - Use (flying compat)"] = {
1238365,
},
["Lightmaw Beams"] = {
1238368,
1238463,
},
["Collect \"Water Falls Home\" Painting"] = {
1238371,
},
["Collect Small Silvermoon Bookcase"] = {
1238372,
},
["Collect Sin'dorei Display Case"] = {
1238374,
1285933,
},
["Collect Silvermoon Library Bookcase"] = {
1238375,
},
["Collect Blood Elven Candelabra"] = {
1238377,
},
["Collect Silvermoon Wooden Chair"] = {
1238378,
},
["Collect Reliquary Storage Crate"] = {
1238379,
},
["Collect Rectangular Sin'dorei Rug"] = {
1238380,
},
["Collect Long Sin'dorei Rug"] = {
1238381,
},
["Collect Circular Sin'dorei Rug"] = {
1238382,
},
["[DNT] Put on a raincloak (neighborhood watch)"] = {
1238383,
},
["Collect Circular Silvermoon Table"] = {
1238385,
},
["Collect Long Silvermoon Table"] = {
1238388,
},
["Collect Replica Dark Iron Mole Machine"] = {
1238389,
},
["Collect Winter Veil Tree"] = {
1238390,
},
["Collect Collection of Arathi Scripture"] = {
1238391,
},
["Collect Councilward's Jeweled Goblet"] = {
1238393,
},
["Collect Literature of Dornogal"] = {
1238394,
},
["Collect Literature of Taelloch"] = {
1238395,
},
["Collect Literature of Gundargaz"] = {
1238396,
},
["Collect Wild Violet Bellflowers"] = {
1238397,
},
["Collect Reaching Violet Bellflowers"] = {
1238398,
},
["Collect Arched Violet Bellflowers"] = {
1238399,
},
["Collect Algari Lettuce Plant"] = {
1238400,
},
["Collect Gallagio L.U.C.K. Spinner"] = {
1238401,
},
["Collect Rocket-Unpowered Rocket"] = {
1238402,
},
["[DNT] [AUTOGEN] Collect Relaxing Goblin Beach Chair with Cup Gripper - DO NOT USE - new asset"] = {
1238403,
},
["Collect Undermine Bean Bag Chair"] = {
1238404,
},
["Collect Cozy Four-Pipe Bed"] = {
1238405,
},
["Collect Undermine Bookcase"] = {
1238406,
},
["Collect \"Elegant\" Lawn Flamingo"] = {
1238407,
},
["Collect Rusty Patchwork Tub"] = {
1238408,
},
["Collect Reinforced Goblin Umbrella"] = {
1238409,
},
["Collect Undermine Wall Shelf"] = {
1238410,
},
["Collect Rusting Bolted Bench"] = {
1238411,
},
["Collect Spring-Powered Undermine Chair"] = {
1238412,
},
["Collect Undermine Round Table"] = {
1238413,
},
["Collect Trashfire Barrel"] = {
1238414,
},
["Add Schmancy Goblin String Lights to storage"] = {
1238415,
},
["Collect [DNT] Spring-Powered Pointer - DO NOT USE - new asset coming"] = {
1238416,
},
["Collect Undermine Fence"] = {
1238417,
},
["Collect Undermine Fencepost"] = {
1238418,
},
["Collect Very Reliable Undermine Lamppost"] = {
1238419,
},
["Collect Rust-Plated Storage Barrel"] = {
1238420,
},
["Collect Rust-Plated Storage Crate"] = {
1238422,
},
["Collect Shredderwheel Storage Chest"] = {
1238423,
},
["Collect Rocket-Powered Fountain"] = {
1238424,
},
["Collect Undermine Market Stall"] = {
1238425,
},
["Collect Kaheti Predator's Assortment"] = {
1238426,
},
["Collect Creeping Corner Ivy"] = {
1238427,
},
["Collect Small Boxwood Bush"] = {
1238428,
},
["Collect Small Poppy Cluster"] = {
1238429,
},
["Collect Enchanted Blood Elven Candelabra"] = {
1238430,
},
["Collect \"Edge of Val'sharah\" Painting"] = {
1238431,
},
["Collect Tome of Silvermoon Intrigue"] = {
1238432,
},
["Collect Shadowforge Wooden Box"] = {
1238433,
},
["Collect Wicker Basket"] = {
1238434,
},
["Collect Empty Wicker Basket"] = {
1238435,
},
["Collect Sturdy Wooden Bed"] = {
1238437,
},
["Razor Dive"] = {
1238439,
1238440,
},
["[DNT] Channel: Infuse Area With Void"] = {
1238441,
},
["[DNT] Hydra Head 1 Cosmetic Channel"] = {
1238452,
},
["How to Train Your Protegee Path Decision - 1 (Farstrider) (DNT)"] = {
1238455,
},
["How to Train Your Protegee Path Decision - 2 (Blood Knight) (DNT)"] = {
1238456,
},
["How to Train Your Protegee Path Decision - 3 (Magister) (DNT)"] = {
1238457,
},
["[DNT] Hydra Head 2 Cosmetic Channel"] = {
1238458,
},
["11.2 Delves - Ethereals - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1238459,
},
["Tether Pull Trigger [DNT]"] = {
1238460,
1245954,
},
["[DNT] Hydra Head 3 Cosmetic Channel"] = {
1238461,
},
["Scarred Strikes"] = {
1238462,
},
["Heroic World Tier"] = {
1238465,
1238841,
1238853,
1238860,
1238870,
1241193,
},
["[DNT] [AUTOGEN] Collect Schmancy Goblin String Lights - DO NOT USE"] = {
1238470,
},
["[DNT] [AUTOGEN] Collect Chair for Testing Decor Limits - do not use"] = {
1238471,
},
["[DNT] [AUTOGEN] Collect Chair - do not use"] = {
1238472,
},
["Collect Sturdy Wooden Coffin"] = {
1238473,
},
["Collect Open Wooden Coffin"] = {
1238475,
},
["Collect Wooden Coffin Lid"] = {
1238476,
},
["Collect Sturdy Wooden Interior Door"] = {
1238477,
},
["Collect Goldshire Window"] = {
1238478,
},
["Collect Gryphon Roost"] = {
1238479,
},
["Collect Small Fruit Platter"] = {
1238480,
},
["Collect Large Stonework Fountain"] = {
1238481,
},
["Collect Small Stonework Fountain"] = {
1238482,
},
["Collect [DNT] Stormwind Interior Pillar - DO NOT USE"] = {
1238483,
},
["Collect [DNT] Stormwind Interior Wall - DO NOT USE"] = {
1238484,
},
["Collect [DNT] Stormwind Interior Doorway - DO NOT USE"] = {
1238485,
},
["Collect [DNT] Stormwind Interior Narrow Wall - DO NOT USE"] = {
1238486,
},
["Collect Empty Stormwind Market Stand"] = {
1238487,
},
["Moment of Craving"] = {
1238488,
1238495,
},
["Collect Stormwind Bean Seller's Stand"] = {
1238489,
},
["Collect Stormwind Produce Seller's Stand"] = {
1238490,
},
["Collect Stormwind Spice Merchant's Stand"] = {
1238491,
},
["Collect Gift of Gilneas"] = {
1238492,
},
["Collect Secretive Bookcase Wall"] = {
1238493,
},
["Collect Charming Laurel Tree"] = {
1238494,
},
["Collect Covered Wooden Table"] = {
1238496,
},
["Collect [DNT] Sturdy Wooden Table - DO NOT USE"] = {
1238497,
},
["Collect Sturdy Wooden Table"] = {
1238498,
},
["Collect Sturdy Wooden Bookcase"] = {
1238500,
},
["Collect Tall Sturdy Wooden Bookcase"] = {
1238501,
},
["Woven Ward"] = {
1238502,
},
["Collect Open-Air Sturdy Tent"] = {
1238503,
},
["Collect Sturdy Sheltering Tent"] = {
1238504,
},
["Collect Sturdy Roofed Wagon"] = {
1238505,
},
["Collect Sturdy Open Wagon"] = {
1238506,
},
["Collect Sturdy Covered Wagon"] = {
1238507,
},
["Collect \"Sunrise Canyon\" Painting"] = {
1238508,
},
["Collect Sturdy Wooden Shelf"] = {
1238509,
},
["Collect Well-Built Well"] = {
1238510,
},
["Collect Sturdy Wooden Wheelbarrow"] = {
1238511,
},
["Collect [DNT] Sturdy Wooden Interior Pillar - DO NOT USE"] = {
1238512,
},
["[DNT] [AUTOGEN] Collect Plain Interior Wall - DO NOT USE"] = {
1238513,
},
["Collect {DNT] Plain Interior Doorway - DO NOT USE"] = {
1238514,
},
["[DNT] [AUTOGEN] Collect Plain Interior Narrow Wall - DO NOT USE"] = {
1238515,
},
["Collect Sturdy Wooden Interior Pillar"] = {
1238516,
},
["Collect Plain Interior Wall"] = {
1238517,
},
["Collect Plain Interior Doorway"] = {
1238519,
},
["Collect Plain Interior Narrow Wall"] = {
1238520,
},
["Collect Suramar Dresser"] = {
1238521,
},
["Collect Studious Sin'dorei Desk"] = {
1238522,
},
["Collect Tusked Fireplace"] = {
1238523,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Interior Wall - DO NOT USE"] = {
1238524,
},
["Collect Ceiling Cobweb"] = {
1238525,
},
["Collect Tented Cobweb"] = {
1238526,
},
["Collect Small Dangling Cobweb"] = {
1238527,
},
["Collect Large Dangling Cobweb"] = {
1238528,
},
["Collect Pillar Cobweb"] = {
1238529,
},
["Collect Large Highmountain Drum"] = {
1238530,
},
["Collect Tauren Leather Fence"] = {
1238531,
},
["Collect Tauren Fencepost"] = {
1238532,
},
["Collect Tauren Soup Pot"] = {
1238533,
},
["Collect Dried Whitewash Corn"] = {
1238534,
},
["Collect Abandoned Bookcase"] = {
1238535,
},
["Inoculating Alndust"] = {
1238538,
1239029,
1285991,
},
["Collect Dark Ship's Lantern"] = {
1238539,
},
["Collect Zandalari Ritual Drum"] = {
1238542,
},
["Collect Zandalari Sconce"] = {
1238543,
},
["Collect Zandalari Skullfire Lamp"] = {
1238544,
},
["Collect Zuldazar Fence"] = {
1238545,
},
["Collect Zuldazar Fencepost"] = {
1238546,
},
["Collect Akunda the Tapestry"] = {
1238547,
},
["Collect Zanchuli Tapestry"] = {
1238548,
},
["[DNT] [AUTOGEN] Collect Partition Doorway (WMO) - DO NOT USE"] = {
1238549,
},
["[DNT] [AUTOGEN] Collect Partition Pillar (WMO) - DO NOT USE"] = {
1238550,
},
["Collect Karabor Bed"] = {
1238551,
},
["Collect Draenic Bookcase"] = {
1238552,
},
["Collect Spherical Draenic Topiary"] = {
1238553,
},
["Collect Draenic Storage Chest"] = {
1238556,
},
["Collect Hanging Draenethyst Light"] = {
1238557,
},
["Collect Dark Iron Brazier"] = {
1238558,
},
["Collect Dark Iron Expedition Tent"] = {
1238559,
},
["Collect Hungry Human's Platter"] = {
1238560,
},
["Collect Tirisgarde Book Tempest"] = {
1238561,
},
["Collect Orcish Wooden Bench"] = {
1238562,
},
["Collect Draenor Cookpot"] = {
1238563,
},
["Collect Blackrock Bunkbed"] = {
1238564,
},
["Collect Blackrock Strongbox"] = {
1238565,
},
["Collect Orgrimmar Sconce"] = {
1238566,
},
["Collect Horde Battle Emblem"] = {
1238567,
},
["Collect Blackrock Weapon Rack"] = {
1238568,
},
["Collect Orc-Forged Weaponry"] = {
1238569,
},
["Collect Frostwolf Bookcase"] = {
1238570,
},
["Collect Durotar Signal Brazier"] = {
1238571,
},
["Collect Durotar Hanging Brazier"] = {
1238573,
},
["Collect Orcish Fencepost"] = {
1238574,
},
["Collect Warsong Footrest"] = {
1238575,
},
["Collect Frostwolf Round Table"] = {
1238576,
},
["Collect Orcish Communal Stove"] = {
1238577,
},
["Collect Frostwolf Axe-Dart Board"] = {
1238578,
},
["Collect \"The Fallen Archmage\" Painting"] = {
1238579,
},
["Collect \"The Final Study\" Painting"] = {
1238580,
},
["Spiny Shield"] = {
1238581,
1238588,
},
["Collect \"Night on the Jeweled Estate\" Painting"] = {
1238582,
},
["Collect Ancient Elven Highback Chair"] = {
1238585,
},
["Collect Highmountain Totem"] = {
1238586,
},
["Collect Thunder Totem Brazier"] = {
1238587,
},
["Collect Stonebull Canoe"] = {
1238589,
},
["Collect Whitewash River Basket"] = {
1238590,
},
["Collect Small Highmountain Drum"] = {
1238591,
},
["Collect [DNT] Tauren Hanging Brazier - DO NOT USE - new asset"] = {
1238592,
},
["Collect Warbrave's Brazier"] = {
1238593,
},
["Collect Riverbend Netting"] = {
1238594,
},
["Collect Riverbend Jar"] = {
1238595,
},
["Collect Tauren Storage Chest"] = {
1238596,
},
["Collect Skyhorn Storage Chest"] = {
1238597,
},
["Collect Tauren Vertical Windmill"] = {
1238598,
},
["Collect Banshee Queen's Banner"] = {
1238599,
},
["Collect Lordaeron Banded Barrel"] = {
1238600,
},
["Collect Inert Blight Canister"] = {
1238601,
},
["Collect Tirisfal Wooden Chair"] = {
1238602,
},
["Collect Forsaken Spiked Chair"] = {
1238603,
},
["Collect Lordaeron Banded Crate"] = {
1238604,
},
["Collect Open Lordaeron Banded Crate"] = {
1238605,
},
["Collect Lordaeron Lantern"] = {
1238606,
},
["Collect Lordaeron Hanging Lantern"] = {
1238608,
},
["Collect Blightfire Lantern"] = {
1238609,
},
["Collect Blightfire Hanging Lantern"] = {
1238610,
},
["Collect Forsaken Studded Table"] = {
1238612,
},
["Collect Forsaken War Planning Table"] = {
1238613,
},
["Collect Forsaken Long Table"] = {
1238614,
},
["Collect Large Forsaken War Tent"] = {
1238615,
},
["Collect Small Forsaken War Tent"] = {
1238616,
},
["Collect Lordaeron Sconce"] = {
1238618,
},
["Collect Blightfire Sconce"] = {
1238619,
},
["Collect Lordaeron Torch"] = {
1238620,
},
["Collect Blightfire Torch"] = {
1238621,
},
["Collect Undercity Spiked Chest"] = {
1238622,
},
["Collect Lordaeron Spiked Weapon Rack"] = {
1238624,
},
["Collect Boralus-Style Lobster Platter"] = {
1238625,
},
["Bullet Seeds"] = {
1238626,
1238630,
1238638,
1238642,
},
["Collect Golden Zandalari Bed"] = {
1238627,
},
["Collect Tired Troll's Bench"] = {
1238628,
},
["Collect Bookcase of Gonk"] = {
1238629,
},
["Collect Zandalari Rickshaw"] = {
1238631,
},
["Collect Zuldazar Stool"] = {
1238632,
},
["Collect Dazar'alor Forge"] = {
1238633,
},
["Collect Bwonsamdi's Golden Gong"] = {
1238634,
},
["Collect [DNT] Zuldazar Cook's Griddle - DO NOT USE"] = {
1238635,
1250577,
},
["Collect Idol of Rezan, Loa of Kings"] = {
1238637,
},
["Collect Idol of Pa'ku, Master of Winds"] = {
1238639,
},
["Collect Dazar'alor Market Tent"] = {
1238641,
},
["Collect Small Mask of Bwonsamdi, Loa of Graves"] = {
1238643,
},
["On Guard"] = {
1238644,
1238656,
},
["Collect Golden Loa's Altar"] = {
1238645,
},
["Collect [DNT] Zandalari Wall Shelf - DO NOT USE"] = {
1238646,
},
["Collect Gilded Zandalari Table"] = {
1238647,
},
["One With Nature"] = {
1238648,
},
["Collect Red Dazar'alor Tent"] = {
1238649,
},
["Collect Venthyr Tome of Unforgiven Sins"] = {
1238650,
},
["Collect Brill Coffin"] = {
1238651,
},
["Collect Brill Coffin Lid"] = {
1238652,
},
["Collect Lordaeron Fence"] = {
1238653,
},
["Collect Lordaeron Fencepost"] = {
1238654,
},
["[DNT] [AUTOGEN] Collect Green Book of Runes - DO NOT USE"] = {
1238655,
},
["Collect Studded Wooden Chair"] = {
1238657,
},
["Collect Pandaren Cooking Table"] = {
1238658,
},
["Collect Pandaren Stone Wall"] = {
1238659,
},
["Collect Pandaren Cradle Stool"] = {
1238661,
},
["Collect Square Pandaren Table"] = {
1238662,
},
["Collect Pandaren Wooden Table"] = {
1238663,
},
["Collect Gilnean Wooden Bed"] = {
1238664,
},
["Collect Gilnean Bench"] = {
1238665,
},
["Collect Gilnean Cauldron"] = {
1238666,
},
["Collect Worgen's Chicken Coop"] = {
1238667,
},
["[DNT] [AUTOGEN] Collect Gilnean Problem Solver - Do Not Use - Updated Asset Available"] = {
1238668,
},
["Collect Gilnean Celebration Keg"] = {
1238669,
},
["Collect Stone Zandalari Lamp"] = {
1238670,
},
["Collect Grand Mask of Bwonsamdi, Loa of Graves"] = {
1238671,
},
["Coalesced Form"] = {
1238672,
},
["Generic - Root Self: 30 seconds (Hufton)"] = {
1238674,
},
["Subterranean Predator"] = {
1238677,
},
["Frostbound Will"] = {
1238680,
},
["Aether Step"] = {
1238684,
},
["Feast of Misery"] = {
1238687,
1238725,
1249737,
},
["Voidglass Shards"] = {
1238693,
},
["Rootwalking: Return"] = {
1238695,
},
["Voidglass Barrier"] = {
1238697,
},
["Invasive Cultivation"] = {
1238698,
},
["Leona Report on Adarus to Verana"] = {
1238707,
},
["Epic Inquisitor"] = {
1238717,
},
["Rare Inquisitor"] = {
1238718,
},
["Legendary Inquisitor"] = {
1238722,
},
["Epic Fit"] = {
1238723,
},
["Common Inquisitor"] = {
1238724,
},
["Slag Basilisk"] = {
1238729,
},
["Collect Orgrimmar Chair"] = {
1238730,
},
["Collect Rugged Brazier"] = {
1238731,
},
["Essence Cleave"] = {
1238737,
},
["[DNT] Vote To Abandon Stun Visual - LSH"] = {
1238738,
},
["Soulshaper"] = {
1238739,
},
["Aether Dance"] = {
1238741,
1238745,
1238748,
},
["Ankle Sever"] = {
1238744,
},
["[DNT] Cosmetic Rutaani Holy Missile"] = {
1238746,
},
["Kidney Gouge"] = {
1238747,
},
["Liver Stab"] = {
1238749,
},
["Collect Frostwall Elevated Brazier"] = {
1238752,
},
["Collect Sturdy Haranir Handcart"] = {
1238753,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Handcart02.m2"] = {
1238754,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_GreatVault02.m2"] = {
1238755,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Storage_RowBoat_Oar01.m2"] = {
1238756,
},
["Collect Elegant Enchanted Vanity"] = {
1238757,
},
["Starvation Effigy"] = {
1238760,
},
["Siphon Discharge"] = {
1238761,
1238762,
1238763,
},
["Earthshattering Spear"] = {
1238779,
1238780,
1238781,
1238782,
},
["[DNT] Ping Sheep"] = {
1238783,
},
["11.2 Delves - Ethereals - AI Behavior: Levitate (Hufton)"] = {
1238786,
},
["Cauldron of Echoes"] = {
1238789,
},
["Overcharged Delves"] = {
1238795,
},
["Lost Legends - Complete"] = {
1238797,
},
["[DNT] Cosmetic Rutaani Holy Missile Area Units"] = {
1238800,
},
["[DNT] Cosmetic Rutaani Missile Area Lashers Only"] = {
1238802,
},
["[DNT] Sound - Sound Bus Override - Open World Player Sound Reduction"] = {
1238806,
},
["[DNT] Cosmetic Rutaani Use With Channel Hands Aura"] = {
1238808,
},
["Demonic Oculus"] = {
1238810,
},
["[DNT] Ping Sheep Dog"] = {
1238812,
},
["Enemy Type and Crowd Control"] = {
1238815,
},
["[DNT] Azerite Shader"] = {
1238822,
},
["Swift Spectral Dragonhawk"] = {
1238827,
},
["Echo Barrage"] = {
1238834,
1238838,
1238844,
1238869,
1238872,
1238906,
},
["[DNT] Transparent VFX Ghostly Cosmetic"] = {
1238839,
},
["Splintered Strike"] = {
1238840,
},
["Hymn of Departure"] = {
1238846,
},
["Hynm of Departure"] = {
1238848,
},
["DNT 11.1.5 Repeatable Event - Dastardly Duos - FIXUP  Reset Stats and Scores"] = {
1238850,
},
["Mastery: Monster Within"] = {
1238855,
},
["Normal World Tier"] = {
1238856,
1238862,
1305100,
},
["Frenzied Roots"] = {
1238857,
},
["[DNT] Cosmetic Saptor Jump Charge"] = {
1238863,
},
["Echoing Tempest"] = {
1238873,
1238874,
1238875,
1238878,
},
["[DNT] Cosmetic Grovecrawler Spit Missile Dest"] = {
1238877,
},
["Concentrated Mistfall"] = {
1238883,
},
["Tell Player Send Farstrider Event (DNT)"] = {
1238887,
},
["Send Farstrider Defeat Event (DNT)"] = {
1238888,
},
["[DNT] Cosmetic Hydra Beam Channel"] = {
1238889,
},
["Send Blood Knight Defeat Event (DNT)"] = {
1238893,
},
["Tell Player Send Blood Knight Event (DNT)"] = {
1238894,
},
["The Wards"] = {
1238899,
},
["Grave Mastery"] = {
1238900,
1238902,
},
["Jade Serpent's Blessing"] = {
1238901,
},
["Masterwork"] = {
1238903,
1271387,
},
["[DNT] Emote WorkNoSheathe + Cloud"] = {
1238905,
},
["Umbral Devastation"] = {
1238909,
},
["Flotsam Harvester"] = {
1238913,
},
["Small Red Button"] = {
1238914,
1238939,
1238940,
1246977,
},
["Tiny Snow Buddy"] = {
1238915,
},
["[DNT] Flying Enabled"] = {
1238916,
},
["Engage Conduit"] = {
1238924,
1238928,
},
["Collect Orgrimmar Nightstand"] = {
1238933,
},
["Collect Durable Wooden Chest"] = {
1238935,
},
["Collect Wide Charming Couch"] = {
1238936,
},
["Collect Iron-Reinforced Cupboard"] = {
1238937,
},
["Collect Trueshot Lodge Fireplace"] = {
1238938,
},
["Summon Goblin Trap"] = {
1238941,
},
["Trapper Missile"] = {
1238942,
1238952,
1238953,
},
["Aln'hara's Wrath"] = {
1238946,
1239054,
},
["Collect Runed Dreamweaver Moonstone"] = {
1238948,
},
["Collect Worker's Wooden Desk"] = {
1238949,
},
["[DNT] [AUTOGEN] Collect Cornerstone 02 - DO NOT USE"] = {
1238950,
},
["Bonemelt"] = {
1238954,
1238956,
1238960,
1238964,
1238968,
},
["A Visitor Appears!"] = {
1238961,
1238966,
1238967,
1239693,
1241045,
1241046,
1241047,
},
["Reinforcements Are Near!"] = {
1238963,
},
["DNT Rally Portal"] = {
1238965,
},
["Vengeful Oath"] = {
1238975,
1238976,
1238977,
1238980,
1238984,
1238985,
1239135,
1239136,
},
["Eagle Event [DNT]"] = {
1238986,
},
["[DNT] Wayward Sheep"] = {
1238988,
},
["Gather Berries"] = {
1239001,
},
["[dnt] Cosmetic - Fly and Use"] = {
1239005,
},
["Collect Orgrimmar Tusked Bed"] = {
1239012,
},
["Collect Iron-Reinforced Standing Mirror"] = {
1239013,
},
["Collect Shaded Suramar Window"] = {
1239014,
},
["Collect Elaborate Suramar Window"] = {
1239015,
},
["Collect Octagonal Ochre Window"] = {
1239016,
},
["Collect Meadery Ochre Window"] = {
1239017,
},
["Collect Ornate Ochre Window"] = {
1239018,
},
["[DNT] [AUTOGEN] Collect Cornerstone 01 - DO NOT USE"] = {
1239019,
},
["<DNT> Transform Scale"] = {
1239025,
},
["<DNT> Transform Scale Large"] = {
1239026,
},
["Fend"] = {
1239027,
},
["Void Fallout"] = {
1239036,
1239037,
1239039,
},
["Channeling (DNT)"] = {
1239042,
1239043,
},
["Salmon Pool"] = {
1239051,
1239053,
1239214,
1239218,
},
["Sixth Sense"] = {
1239058,
1239120,
1239121,
1239122,
1239151,
},
["Siphoned Already! [DNT]"] = {
1239063,
},
["Tasty Bouquet"] = {
1239067,
},
["Captured Cultist (DNT)"] = {
1239070,
1239071,
1239163,
},
["Learn Toy: Echo of the Xal'atath, Blade of the Black Empire"] = {
1239072,
1239110,
},
["Determine Targets for Kill Credit [DNT]"] = {
1239076,
1270482,
1289060,
},
["Ankle Shot"] = {
1239079,
},
["Aspect of the End"] = {
1239080,
1239111,
1239112,
1239119,
1239128,
1239129,
1239167,
1239183,
},
["Gravity Collapse"] = {
1239089,
1239095,
1239098,
1255453,
},
["Lesser Weapon"] = {
1239091,
1239276,
1239282,
},
["Windforce"] = {
1239099,
1241004,
1241007,
1241008,
1241009,
},
["Shadowguard Translocator"] = {
1239107,
},
["Deafening"] = {
1239117,
},
["[DNT] Cosmetic - Sleeping Murloc"] = {
1239118,
},
["Fall go splat [DNT]"] = {
1239124,
1239125,
},
["Something is not quite right"] = {
1239126,
},
["Cosmic Tranquilization"] = {
1239134,
},
["Cosmic Burn"] = {
1239137,
},
["Voidlight Surger"] = {
1239138,
1245962,
1247592,
1247593,
1247594,
1248162,
1248163,
1248462,
1248463,
},
["[DNT] Magical Mischief"] = {
1239140,
},
["Shatter Conduit"] = {
1239141,
},
["Lil' Daz'ti"] = {
1239142,
},
["Critical Conclusion"] = {
1239144,
},
["You Want Axe?"] = {
1239145,
1239147,
},
["Guest of Zul'Aman"] = {
1239146,
},
["Overloaded..."] = {
1239148,
},
["Blessing: Nalorakk's Pressure"] = {
1239152,
1239223,
1239295,
},
["Deeper Wounds"] = {
1239153,
},
["Path of the All-Devouring"] = {
1239155,
},
["Blessing: Halazzi's Guile"] = {
1239158,
1239217,
1239293,
},
["Collect Bel'ameth Interior Wall"] = {
1239159,
},
["Collect Bel'ameth Round Interior Pillar"] = {
1239160,
},
["Collect Bel'ameth Interior Doorway"] = {
1239161,
},
["Collect Bel'ameth Interior Narrow Wall"] = {
1239162,
},
["Blessing: Akil'zon's Gale"] = {
1239164,
1239215,
1239292,
},
["Elemental Overflow"] = {
1239170,
},
["Blessing: Jan'alai's Everburn"] = {
1239171,
1239180,
1239181,
1239220,
1239294,
},
["Rolling Snowball"] = {
1239176,
1240712,
1255501,
},
["Blessing: Everburned"] = {
1239178,
},
["Tempestuous"] = {
1239182,
},
["Collect Silvermoon Round Interior Pillar"] = {
1239185,
},
["Teleport Clone Behind (DNT)"] = {
1239189,
},
["Collect Silvermoon Interior Narrow Wall"] = {
1239192,
},
["Collect Silvermoon Interior Wall"] = {
1239193,
},
["<DNT> Learn 1st and 2nd Durable Information Storage Container Abilities"] = {
1239198,
},
["Cosmic Tether"] = {
1239211,
1239213,
},
["Frenzied Ward"] = {
1239216,
},
["Frenzystorm"] = {
1239224,
1239226,
},
["Death's Study"] = {
1239231,
1239232,
},
["Emote [DNT]"] = {
1239235,
},
["[DNT]Check interrupt"] = {
1239238,
},
["[DNT] Loa Blessing - Controller"] = {
1239239,
1239287,
},
["[DNT] Ping 02"] = {
1239250,
1267117,
},
["Dark Echo"] = {
1239252,
},
["Blood Elf - Hold Book + Channel Spell [DNT]"] = {
1239257,
},
["Light Shield [DNT]"] = {
1239258,
1283897,
},
["Return Home - Finish [DNT]"] = {
1239259,
},
["Conqueror's Cross"] = {
1239261,
1239262,
1239263,
1239264,
1239271,
1246540,
1251233,
1251234,
1251235,
},
["Conversation Aura: Roar [DNT]"] = {
1239266,
},
["Voidwarding"] = {
1239268,
1239270,
1249246,
},
["Channel: Void Orb (Can Move) [DNT]"] = {
1239277,
1239369,
},
["[DNT] Cosmetic - Suspended in shadow"] = {
1239285,
},
["Toss Book"] = {
1239289,
},
["[DNT] Skyriding Slipstreams Active"] = {
1239297,
},
["Gather Apples"] = {
1239300,
},
["Alluring Scent"] = {
1239302,
1239349,
},
["Gathering Supplies"] = {
1239303,
},
["Handing Out Supplies"] = {
1239304,
},
["Throw Elixir"] = {
1239306,
},
["Throw Elixir (Impact)"] = {
1239308,
},
["Entropic Rupture"] = {
1239309,
1239310,
1239312,
1239316,
},
["Heavy Mists"] = {
1239318,
1239347,
1239606,
},
["Blood of Aspore"] = {
1239319,
},
["Push Loot Arcane Transfer Staff and Private Convo 1(DNT)"] = {
1239324,
},
["Push Loot Arcane Transfer Staff and Private Convo 2 (DNT)"] = {
1239325,
},
["Push Loot Arcane Transfer Staff and Private Convo 3 (DNT)"] = {
1239326,
},
["Rush [DNT]"] = {
1239328,
},
["Cancel Private Convos (DNT)"] = {
1239329,
},
["Cosmic Burn Visual"] = {
1239330,
},
["Glide [DNT]"] = {
1239331,
},
["Double Jump [DNT]"] = {
1239333,
},
["Collect Frostwall Forge"] = {
1239337,
},
["Collect Ancestral Signal Brazier"] = {
1239338,
},
["Collect Gilnean Problem Solver"] = {
1239339,
},
["Collect Gilnean Noble's Trellis"] = {
1239340,
},
["Collect Arched Rose Trellis"] = {
1239342,
},
["Collect Gilnean Stone Wall"] = {
1239343,
},
["Channel: Void Orb (Flier Carrying) [DNT]"] = {
1239348,
},
["[DNT] Summon Queue Bunny pt. 2"] = {
1239353,
},
["[DNT] Summon Queue Bunny pt. 1"] = {
1239354,
},
["Blighted Arrow"] = {
1239356,
1239384,
1239385,
1239422,
1239424,
1264364,
},
["[DNT] I'm Queuing"] = {
1239357,
},
["Phase Stabilization"] = {
1239358,
},
["Gravity Zephyr"] = {
1239359,
},
["[DNT] Lorewalking Teleport to Base"] = {
1239361,
1239362,
1239378,
1239383,
1239389,
1239406,
1239444,
1239446,
1239452,
1243403,
1262494,
1272381,
1272448,
1277657,
1285969,
1285989,
1286060,
1286175,
1286176,
1286231,
1286232,
1286255,
1286391,
1286425,
1286427,
1287401,
1290136,
1290184,
1290185,
1298105,
1310546,
1322562,
1322750,
1329829,
1329830,
},
["Gravity Anomaly"] = {
1239363,
},
["Chromatic Eruption"] = {
1239370,
1239371,
1239387,
1239392,
},
["[DNT] Queue is Moving"] = {
1239373,
},
["[DNT] First in Line"] = {
1239374,
},
["Lingering Death"] = {
1239377,
},
["Send Runaway Automaton Defeat Event (DNT)"] = {
1239379,
},
["Tell Player Send Final RP Event (DNT)"] = {
1239380,
},
["Chromatic Splash"] = {
1239386,
},
["Channel: Void Orb (Boss Carrying) [DNT]"] = {
1239391,
},
["Ride Snowball"] = {
1239393,
},
["[DNT] Spawn Portals"] = {
1239395,
1239397,
1239398,
},
["Hold Wine [DNT]"] = {
1239400,
},
["Cosmic Onslaught"] = {
1239401,
1239494,
},
["Collect Bradensbrook Smoke Lantern"] = {
1239402,
},
["Collect Bradensbrook Thorned Well"] = {
1239404,
},
["Hold Sack [DNT]"] = {
1239411,
},
["Teleport Phase 4"] = {
1239417,
},
["Overloading Siphon..."] = {
1239418,
1239419,
1242886,
},
["Scuttle That One!"] = {
1239426,
1239427,
},
["Collect Gilnean Stocks"] = {
1239430,
},
["Collect Surwich Expedition Tent"] = {
1239431,
},
["Collect [DNT] Smoke Sconce - DO NOT USE - new asset"] = {
1239432,
},
["Collect Little Wolf's Loo"] = {
1239433,
},
["Collect Gilnean Wooden Table"] = {
1239434,
},
["Collect Gilnean Wall Shelf"] = {
1239435,
},
["Collect Gilnean Rocking Chair"] = {
1239436,
},
["Collect Waning Wood Fence"] = {
1239437,
},
["Collect Bel'ameth Bench"] = {
1239438,
},
["[DNT] [AUTOGEN] Collect Ornamental Kaldorei Glaive - DO NOT USE - new asset coming"] = {
1239439,
},
["Collect Elven Temple Brazier"] = {
1239440,
},
["Ready Anim [DNT]"] = {
1239441,
},
["Harmonic Surge"] = {
1239442,
1239443,
1270958,
1271011,
1271045,
},
["Fiery Departure"] = {
1239447,
1248467,
1248468,
},
["[DNT] Pulse"] = {
1239458,
1239459,
1241894,
},
["Enable [DNT]"] = {
1239475,
},
["[DNT] Send Event - 12.0 Z4 - Local 14 - Q0708 Accepted (DAS)"] = {
1239476,
},
["Royal Visage"] = {
1239480,
},
["[DNT] Shop Spot Bunny - There's a Queue"] = {
1239481,
},
["Potential Energy"] = {
1239483,
1270990,
1271048,
},
["[DNT] Shop Spot Bunny - Remove \"There's a Queue\" Aura"] = {
1239484,
},
["[DNT] Summon Queue Bunny pt. 3"] = {
1239485,
},
["Food Offering"] = {
1239489,
},
["Accept Offering"] = {
1239491,
},
["Chaotic Incursion"] = {
1239492,
1239493,
},
["Chromie Appears"] = {
1239496,
},
["Forlorn Lyre"] = {
1239497,
1239504,
1263887,
1263888,
1263889,
1263891,
},
["Client Scene Checker (DNT)"] = {
1239500,
},
["Phase 1,2,3 Corpses"] = {
1239501,
},
["Silver Shot"] = {
1239502,
1260723,
},
["Corpses"] = {
1239505,
1241708,
1258851,
},
["Create Offering"] = {
1239511,
},
["Draw the Essence"] = {
1239513,
},
["Aether Slam"] = {
1239514,
1239516,
1239521,
},
["Pouring"] = {
1239517,
},
["10.1.0 Diablo Promo - Summon TG - Spawn Jump"] = {
1239518,
},
["[DNT] Food Supply Tracker"] = {
1239522,
},
["Collect Silvermoon Interior Doorway"] = {
1239527,
},
["A Portal Appears!"] = {
1239530,
1239712,
},
["Faint Fog"] = {
1239531,
1239532,
1247638,
1247639,
},
["Cosmic Waste"] = {
1239533,
},
["Chromie Leaves"] = {
1239534,
},
["Second Helping"] = {
1239537,
},
["Devour: Sigil of Flame"] = {
1239540,
},
["[DNT] Override"] = {
1239564,
1239587,
1239589,
1239593,
1239594,
1239629,
1239630,
1239631,
1239632,
1239634,
},
["Demonic Intelligence"] = {
1239569,
},
["Crushing Skulls"] = {
1239575,
},
["Maintained Withering"] = {
1239577,
},
["Unshakable"] = {
1239581,
},
["Frostmourne RP Credit [DNT]"] = {
1239584,
},
["[DNT] Fire: Line Wall"] = {
1239600,
},
["Carry Fish Bowl"] = {
1239605,
1250000,
},
["[DNT] Cosmetic Bonfire Aura"] = {
1239607,
1257705,
},
["Prompt Prognosis"] = {
1239608,
1246798,
1246799,
},
["Visionary Velocity"] = {
1239609,
},
["Connected"] = {
1239611,
},
["Collect Filigree Moon Lamp"] = {
1239613,
},
["Collect Wooden Gazebo"] = {
1239614,
},
["Collect Stonework Fountain"] = {
1239615,
},
["Collect Elwynn Cobblestone Round"] = {
1239616,
},
["Collect Elwynn Cobblestone"] = {
1239617,
},
["Collect Elwynn Cobblestone Pair"] = {
1239618,
},
["Collect Elwynn Cobblestone Cluster"] = {
1239619,
},
["Combat Phase - Void Decal 02 [DNT]"] = {
1239621,
},
["Light-Infused"] = {
1239622,
},
["Collect Carved Wooden Bar Table"] = {
1239623,
},
["Remove Supplies"] = {
1239642,
},
["Light Madness"] = {
1239648,
1242550,
1243188,
},
["Rough Kisses"] = {
1239664,
1239665,
1239668,
1239688,
},
["[DNT] FIRE VFX TEST"] = {
1239666,
},
["[DNT] Ping Mean Summon"] = {
1239670,
},
["[DNT] Lightwood Weapon Swap"] = {
1239673,
},
["Sic Em!"] = {
1239678,
},
["Collect Orgrimmar Bureaucrat's Desk"] = {
1239679,
},
["Collect Tidesage's Fireplace"] = {
1239680,
},
["Cleave in Twain"] = {
1239681,
},
["Woodchopping"] = {
1239682,
},
["Lightwood Splitter"] = {
1239684,
},
["Throw Lightwood Splitter"] = {
1239685,
},
["Rampaging Demonic Soul"] = {
1239689,
},
["Another Portal Appears!"] = {
1239694,
},
["[DNT] AI Brains - Kneeling, Inspecting [WIP]"] = {
1239701,
},
["[DNT] AI Brains - Kneeling, Inspecting"] = {
1239702,
},
["[DNT] Trader Hint"] = {
1239704,
1239777,
1239778,
1239779,
1239780,
1239782,
1239783,
1239786,
1239787,
},
["Void Fog"] = {
1239705,
1269590,
1271416,
},
["Soul Swipe"] = {
1239714,
1269049,
},
["K'areshi Memory Crystal"] = {
1239717,
1240555,
1240556,
1240557,
1240558,
1240559,
1241321,
1244024,
},
["Higher!"] = {
1239719,
},
["Frostjaw"] = {
1239722,
},
["Flickergate"] = {
1239725,
1239752,
1256937,
},
["Possess Furniture"] = {
1239730,
1239734,
1239968,
1247401,
1247402,
},
["Lightbloom Vortex"] = {
1239738,
1239741,
1239799,
},
["[DNT] Cowering from Weather pt. 1"] = {
1239747,
},
["[DNT] Lightbloom Vortex Cosmetics"] = {
1239748,
},
["Summon Flickergate"] = {
1239749,
},
["PORTAL STORM!"] = {
1239753,
},
["Soul Impale"] = {
1239754,
1239757,
1239758,
1239761,
},
["Soul Step"] = {
1239756,
},
["Guardian: Taelia  (DNT)"] = {
1239759,
},
["Taelia"] = {
1239760,
},
["Guardian: Salandria  (DNT)"] = {
1239763,
},
["Salandria"] = {
1239764,
},
["Cancel Guardians"] = {
1239765,
},
["Arcane Sweep"] = {
1239766,
1292515,
},
["Summon Paladins (DNT)"] = {
1239767,
},
["Earthcracker"] = {
1239768,
},
["Stomp Shadows"] = {
1239770,
},
["Mystic Strike"] = {
1239773,
},
["Wave At Player"] = {
1239781,
},
["[DNT] Teleport to Oribos"] = {
1239784,
1239785,
},
["Shattered Memory of the Naaru"] = {
1239790,
},
["Mystic Smash"] = {
1239792,
},
["Cheer Player"] = {
1239801,
},
["Terraformed Earth"] = {
1239802,
1239804,
},
["Vortex's Lightburn"] = {
1239806,
},
["Collect Shala'nir Feather Bed"] = {
1239813,
},
["Collect Kaldorei Stone Fence"] = {
1239814,
},
["Collect Kaldorei Stone Fencepost"] = {
1239815,
},
["Collect Kaldorei Cushioned Seat"] = {
1239816,
},
["Collect Elven Round Table"] = {
1239817,
},
["Collect Kaldorei Wall Shelf"] = {
1239818,
},
["Collect Kaldorei Treasure Trove"] = {
1239819,
},
["Collect Bel'ameth Barrel"] = {
1239820,
},
["Warden's Wrath"] = {
1239821,
1260581,
},
["Lightfire"] = {
1239824,
1239825,
1256260,
},
["Collect Crescent Moon Lamppost"] = {
1239827,
},
["Lightfire Beams"] = {
1239830,
1239919,
1253796,
},
["Aerial Assault"] = {
1239831,
1269682,
},
["[DNT] Market Adds Summon Dummy"] = {
1239834,
},
["AI Brains - WALean Breakable (VAR 01,02) (DNT)"] = {
1239839,
},
["Holding Knife [DNT]"] = {
1239840,
},
["[DNT] Ping Void Stalk"] = {
1239842,
},
["[DNT] Track and Face Demon Creator"] = {
1239843,
1289992,
},
["[DNT] Kill Critter"] = {
1239846,
},
["[DNT] In Plot"] = {
1239847,
},
["Sky Strike"] = {
1239855,
1239856,
1282766,
},
["Cryo Surge"] = {
1239860,
1239871,
},
["[DNT]Machine opening + Energy visual buff"] = {
1239862,
1246963,
1246988,
},
["[DNT] Cowering from Weather pt. 2"] = {
1239863,
},
["[DNT]Machine close + closed buff"] = {
1239865,
1247208,
},
["[DNT] - Lightbloom"] = {
1239866,
1239867,
1239869,
},
["[DNT]I am alive!!!!"] = {
1239868,
},
["Frigid Wrath"] = {
1239874,
1297723,
},
["11.2 Delves - Ethereals01 - V04 - Energy: Destroy Item + Event (Hufton)"] = {
1239876,
},
["Shapeshift: Moonkin"] = {
1239882,
1260585,
},
["Shapeshift: Haranir"] = {
1239883,
},
["Shapeshift: Bear"] = {
1239885,
},
["[DNT] Nature Casting"] = {
1239898,
},
["Charm of Proficiency"] = {
1239930,
1239931,
},
["Charm of Savagery"] = {
1239932,
1239933,
},
["Charm of Adaptability"] = {
1239935,
1239936,
},
["Bat's Grand Charm"] = {
1239937,
1239938,
},
["Mongoose's Grand Charm"] = {
1239940,
1239941,
},
["Hash'ey Shrine"] = {
1239950,
},
["[DNT] Callum Anim Replacer"] = {
1239952,
},
["[DNT] Callum Cosmetic Anim 01"] = {
1239957,
},
["Untethered Burst"] = {
1239963,
1239967,
},
["Jump to Summon the Worm - Proc [DNT]"] = {
1239969,
},
["Burning Glory"] = {
1239970,
},
["[DNT] Moonkin Beam Visual"] = {
1239971,
},
["Untethered Focus"] = {
1239973,
1239974,
},
["Void Turret"] = {
1239979,
1239995,
},
["[DNT]World Effect Aura"] = {
1239982,
},
["[Do not use]Essence Implosion"] = {
1239989,
},
["[DNT]time to spawn Enforcer"] = {
1239992,
},
["Create Midnight Flask of Haste (DNT)"] = {
1239993,
1239994,
},
["[Do not use][DNT]Pick add become Enforcer"] = {
1239996,
},
["[DNT]Spotlight Aura"] = {
1239999,
},
["Boon of the Oathsworn"] = {
1240000,
1240578,
},
["[Do not use]Check melee or Enforcer"] = {
1240001,
},
["Barrier of the Oathsworn"] = {
1240002,
},
["Unarmored Deathtusk Felboar"] = {
1240003,
},
["[Do not use]Check Range or Enforcer"] = {
1240004,
},
["[DNT]Cancle aura"] = {
1240009,
},
["Create Midnight Flask of Mastery (DNT)"] = {
1240013,
1240041,
},
["Create Midnight Flask of Versatility (DNT)"] = {
1240014,
1240015,
},
["Create Midnight Flask of Critical Strike (DNT)"] = {
1240016,
1240017,
},
["Prepare Midnight Flask Cauldron"] = {
1240019,
1240195,
},
["Healing Word: Glory"] = {
1240020,
},
["For the Brotherhood!"] = {
1240021,
1240022,
1240341,
1240342,
1240343,
},
["[DNT] Rainbow Teleport Impact"] = {
1240024,
},
["Unbound Fury"] = {
1240025,
1240027,
},
["Infinite Potential"] = {
1240028,
1249990,
1250078,
1250095,
1250110,
1250120,
1250121,
1250279,
1250321,
1250322,
1251032,
1252696,
1271328,
},
["Blessed Bladestorm"] = {
1240033,
1240034,
1240412,
1240428,
1240429,
},
["Collect Overgrown Arathi Trellis"] = {
1240035,
},
["Collect Void-Corrupted Fountain"] = {
1240036,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Special_TeleportPad01.m2"] = {
1240037,
},
["Collect Silvermoon Sanctum Focus"] = {
1240038,
},
["Ping Paladin (DNT)"] = {
1240039,
},
["[DNT] Intermission"] = {
1240048,
1240067,
1240068,
1240070,
1240072,
1240073,
1240074,
1240076,
1240077,
1240078,
1240311,
1240312,
1240313,
1240314,
1240530,
},
["Conversation Aura: Talk/Question/No [DNT]"] = {
1240063,
},
["[DNT] Blackout"] = {
1240066,
},
["[DNT]Bound By Fate Prevention Aura"] = {
1240075,
},
["[DNT] Pauldron Cosmetic"] = {
1240081,
},
["Sea-Blessed Shrine"] = {
1240082,
},
["Brewer's Balloon"] = {
1240088,
},
["Construction Window: Midnight Flask Cauldron"] = {
1240090,
},
["Darkened Waters"] = {
1240091,
},
["Midnight Flask Cauldron Tracker (DNT)"] = {
1240092,
},
["[DNT] Is in OC Delve"] = {
1240093,
},
["Lightfall"] = {
1240098,
1240100,
1240152,
1260602,
1260603,
1260612,
},
["Time Bombs"] = {
1240102,
},
["Commendation of the Rajani"] = {
1240103,
},
["Noticing You"] = {
1240110,
},
["Arcane Redirection"] = {
1240115,
},
["11.2 Delves - Ethereals01 - V04 - Stuck in Pit Guidance (Hufton)"] = {
1240117,
},
["Summon Loot"] = {
1240118,
},
["Summon Shadow Clone"] = {
1240119,
},
["Drain Lodestar"] = {
1240123,
},
["[DNT] Faerin and Eitrig [FAE] [TLS] temp convo"] = {
1240125,
},
["Self Screen Shake - Strong + Chat Emote + Boss Spawn"] = {
1240128,
},
["Enchant Visual - Test - RONQ"] = {
1240130,
},
["Self Screen Shake - Weak"] = {
1240132,
},
["Self Screen Shake - Weak + ChatEmote"] = {
1240133,
},
["Titan Fragment Meld"] = {
1240134,
1245245,
1245252,
1245271,
},
["Self Screen Shake - Medium + ChatEmote"] = {
1240135,
},
["Self Screen Shake - Medium"] = {
1240136,
},
["Void Influenced"] = {
1240138,
},
["[DNT] Heroic Spirit Healer Visual"] = {
1240147,
},
["Slayer's Draught"] = {
1240148,
1246677,
},
["Honorable Vigilance"] = {
1240157,
},
["Power Cosmic"] = {
1240158,
},
["Restorative Vapors"] = {
1240164,
1251599,
},
["11.2 K'aresh - Complex 01 - Rare - Malek'ta - Area Trigger"] = {
1240176,
},
["Celestial Fire"] = {
1240185,
},
["Devourer's Pact"] = {
1240187,
1241345,
},
["Sculpt the Stars"] = {
1240188,
},
["Decaying Presence"] = {
1240190,
1240232,
},
["Soul Shear - NYI"] = {
1240192,
},
["Volatile Blast"] = {
1240199,
1263816,
},
["Devourer's Bite"] = {
1240201,
1241532,
1241534,
},
["Voidglare Boon"] = {
1240202,
1241922,
},
["Focused Ray"] = {
1240203,
},
["[DNT] Heroic Spirit Healer"] = {
1240207,
},
["Pulverizing Strikes"] = {
1240210,
1240222,
1240257,
},
["The Ephemeral Flame"] = {
1240217,
},
["P.O.S.T. Master's Express Hearthstone"] = {
1240219,
},
["Prepare Midnight Potion Cauldron"] = {
1240225,
1240267,
},
["Voidborn Swarmers"] = {
1240229,
1240231,
1240321,
1240322,
1241525,
1241526,
1241942,
1241943,
},
["The Fractured Earth"] = {
1240233,
},
["The Callous Gale"] = {
1240235,
},
["The Bracing Spray"] = {
1240237,
},
["Create Midnight Mana Potion (DNT)"] = {
1240238,
1240246,
},
["Create Light's Potential Potion (DNT)"] = {
1240239,
1240247,
},
["Create Potion of Zealotry (DNT)"] = {
1240241,
1240248,
},
["Create Potion of Recklessness (DNT)"] = {
1240242,
1240249,
},
["Create Draught of Rampant Abandon (DNT)"] = {
1240244,
1240250,
},
["Create Potion of Devoured Dreams (DNT)"] = {
1240245,
1240252,
},
["Horrower Teleport"] = {
1240254,
},
["Feign Death [DNT]"] = {
1240256,
1250209,
},
["Midnight Potion Cauldron Tracker (DNT)"] = {
1240258,
},
["Collect Sagehold Window"] = {
1240268,
},
["Collect Floating Azure Lantern"] = {
1240269,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging01.m2"] = {
1240270,
1262128,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02.m2"] = {
1240271,
1262129,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternFloating01_Off.m2 - DO NOT USE - no off lights"] = {
1240272,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Navigation_RootPortal01.m2"] = {
1240274,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier02.m2"] = {
1240275,
},
["Collect Purified Sin'dorei Candle"] = {
1240276,
},
["Collect Ornate Silvermoon Candelabra"] = {
1240277,
},
["Collect Purified Floating Lantern"] = {
1240278,
},
["Elune's Challenge"] = {
1240283,
1240285,
},
["Quaking Rampage"] = {
1240286,
1240815,
},
["<DNT> Belt Acquire - Set 1st Element for Tootlip"] = {
1240293,
},
["Total Destruction"] = {
1240310,
},
["[DNT] Cowering from Weather pt. 0"] = {
1240316,
},
["[DNT] Cowering from Weather pt. 3"] = {
1240318,
},
["Building Waygate"] = {
1240320,
1248062,
},
["Horrific Visions"] = {
1240332,
1243069,
},
["[dnt] trigger volatile energy reservoir"] = {
1240335,
},
["[DNT] Test spell"] = {
1240349,
},
["Abyssal Crash"] = {
1240352,
},
["[DNT] Activate Abductor Gate"] = {
1240353,
},
["Collect Orange Suramar Seat Cushion"] = {
1240354,
},
["Collect Red Suramar Seat Cushion"] = {
1240355,
},
["Refracted Entropy (Broke)"] = {
1240356,
},
["Energy Crystal Beam"] = {
1240362,
},
["Ping - Velen"] = {
1240369,
},
["Cosmetic Cosmic Missile"] = {
1240370,
},
["Cosmetic Cosmic Missile (Missile)"] = {
1240371,
1291100,
},
["Tainted Touch"] = {
1240373,
},
["Arcane Missile On Bunny"] = {
1240374,
},
["Engorged Explosion"] = {
1240376,
},
["Imperious"] = {
1240379,
},
["Imperiously Empowered"] = {
1240381,
},
["[Do not use]Living Silk Barrier"] = {
1240382,
1240383,
1240393,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03.m2"] = {
1240384,
1262130,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off.m2 - DO NOT USE - no off lights"] = {
1240385,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off.m2 - DO NOT USE - no off lights"] = {
1240386,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off.m2 - DO NOT USE - no off lights"] = {
1240387,
},
["Madness Weaving"] = {
1240394,
},
["Befouling Breath"] = {
1240395,
1240397,
},
["Cancel Elemental Auras [DNT]"] = {
1240402,
},
["Lightning Mother's Gaze"] = {
1240406,
},
["Prayer of the Lightning Mother"] = {
1240407,
},
["Lightning-Blessed Spire"] = {
1240408,
},
["[DNT] Alert Visual"] = {
1240411,
},
["Collect [DNT] Silvermoon Small Platform - WMO - DO NOT USE"] = {
1240417,
},
["Volatile Surge"] = {
1240434,
1240437,
1240440,
},
["Shadow Clone Spawn"] = {
1240435,
},
["Collect [DNT] Silvermoon Large Platform - WMO - DO NOT USE"] = {
1240438,
},
["Collect [DNT] Silvermoon Round Platform - WMO - DO NOT USE"] = {
1240439,
},
["Block Fog (DNT)"] = {
1240441,
},
["Collect [DNT] Silvermoon Beam Platform - WMO - DO NOT USE"] = {
1240442,
},
["Collect [DNT] Silvermoon Angled Platform - WMO - DO NOT USE"] = {
1240443,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Beam Platform - WMO - DO NOT USE"] = {
1240444,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Round Platform - WMO - DO NOT USE"] = {
1240445,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Large Platform - WMO - DO NOT USE"] = {
1240446,
},
["Summon Challenge Room"] = {
1240447,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Small Platform - WMO - DO NOT USE"] = {
1240448,
},
["[DNT] [AUTOGEN] Collect Bel'ameth Angled Platform - WMO - DO NOT USE"] = {
1240449,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Beam Platform - WMO - DO NOT USE"] = {
1240450,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Round Platform - WMO - DO NOT USE"] = {
1240451,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Large Platform - WMO - DO NOT USE"] = {
1240452,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Small Platform - WMO - DO NOT USE"] = {
1240453,
},
["[DNT] [AUTOGEN] Collect Orgrimmar Angled Platform - WMO - DO NOT USE"] = {
1240454,
},
["Collect [DNT] Stormwind Beam Platform - WMO - DO NOT USE"] = {
1240455,
},
["Collect [DNT] Stormwind Round Platform - WMO - DO NOT USE"] = {
1240456,
},
["Collect [DNT] Stormwind Large Platform - WMO - DO NOT USE"] = {
1240457,
},
["Collect [DNT] Stormwind Small Platform - WMO - DO NOT USE"] = {
1240458,
},
["Collect [DNT] Stormwind Angled Platform - WMO - DO NOT USE"] = {
1240459,
},
["Collect High-Backed Orgrimmar Chair"] = {
1240463,
},
["Collect Iron-Reinforced Wooden Rack"] = {
1240464,
},
["Collect Stitched Leather Rug"] = {
1240465,
},
["Hold The Line"] = {
1240533,
},
["Foggy"] = {
1240553,
},
["Cancel Volatile Surge"] = {
1240564,
1260587,
},
["Enshroomed"] = {
1240569,
},
["11.2 Delves - Ethereals01 - V04 - Waygate Piece: Destroy Item (Hufton)"] = {
1240570,
},
["[DNT] [Object Name]"] = {
1240575,
},
["Tachyon Slip"] = {
1240576,
},
["Collect Schmancy Goblin String Lights"] = {
1240580,
},
["Set Target 1 [DNT]"] = {
1240592,
},
["Set Target 2 [DNT]"] = {
1240593,
},
["Set Target 3 [DNT]"] = {
1240594,
},
["Set Target 4 [DNT]"] = {
1240595,
},
["Set Target 5 [DNT]"] = {
1240596,
},
["Set Target 6 [DNT]"] = {
1240597,
},
["Set Target 7 [DNT]"] = {
1240598,
},
["Set Target 8 [DNT]"] = {
1240599,
},
["Set Target 9 [DNT]"] = {
1240600,
},
["Set Target 10 [DNT]"] = {
1240601,
},
["Set Target 11 [DNT]"] = {
1240602,
},
["Set Target 12 [DNT]"] = {
1240603,
},
["Set Target 13 [DNT]"] = {
1240604,
},
["Set Target 14 [DNT]"] = {
1240605,
},
["Set Target 15 [DNT]"] = {
1240606,
},
["Set Target 16 [DNT]"] = {
1240607,
},
["Set Target 17 [DNT]"] = {
1240608,
},
["Set Target 18 [DNT]"] = {
1240609,
},
["Set Target 19 [DNT]"] = {
1240610,
},
["Set Target 20 [DNT]"] = {
1240611,
},
["Set Target 21 [DNT]"] = {
1240612,
},
["Set Target 22 [DNT]"] = {
1240614,
},
["Set Target 23 [DNT]"] = {
1240615,
},
["Set Target 24 [DNT]"] = {
1240616,
},
["Set Target 25 [DNT]"] = {
1240617,
},
["Set Target 26 [DNT]"] = {
1240619,
},
["Set Target 27 [DNT]"] = {
1240620,
},
["Set Target 28 [DNT]"] = {
1240621,
},
["Set Target 29 [DNT]"] = {
1240622,
},
["Set Target 30 [DNT]"] = {
1240623,
},
["Set Zone 1 [DNT]"] = {
1240624,
},
["Set Zone 2 [DNT]"] = {
1240625,
},
["Set Zone 3 [DNT]"] = {
1240626,
},
["Set Zone 4 [DNT]"] = {
1240627,
},
["Set Difficulty 1 [DNT]"] = {
1240628,
},
["Set Difficulty 2 [DNT]"] = {
1240629,
},
["Set Difficulty 3 [DNT]"] = {
1240630,
},
["Reset Data [DNT]"] = {
1240631,
1271707,
},
["Pearlescent Krolusk"] = {
1240632,
},
["[DNT-TEST] Happy Balloon Day! (LSH COPY)"] = {
1240644,
},
["Pylon Destruction"] = {
1240693,
},
["Mana-Seamster's Arcane-Needle"] = {
1240700,
},
["Unstable Collapse"] = {
1240703,
},
["Astral Burn"] = {
1240705,
1240708,
1251092,
},
["Cancel Astral Burn"] = {
1240713,
},
["Slicing Pursuit"] = {
1240714,
1240717,
1240718,
1240726,
},
["Ether-Plate"] = {
1240725,
1241382,
},
["[DNT] Prelaunch 03 Boss Event"] = {
1240740,
},
["Collect Bel'ameth Wooden Table"] = {
1240743,
},
["[DNT] [AUTOGEN] Collect Amirdrassil Stool - DO NOT USE - new asset"] = {
1240744,
},
["Collect Bel'ameth Crafter's Tent"] = {
1240746,
},
["Void Shard Visual [DNT]"] = {
1240747,
},
["Ride (DNT)"] = {
1240753,
},
["Spellburn"] = {
1240754,
1240756,
1240763,
1240765,
},
["[Do not use]Breath Noose"] = {
1240766,
},
["Withered Plant Vine Pulling"] = {
1240769,
},
["Removing Fungi"] = {
1240775,
},
["Fel Raiser"] = {
1240777,
1240778,
1247691,
},
["Suppressed"] = {
1240779,
},
["[DNT] Legion Remix - Global Creature Spawn"] = {
1240780,
},
["Collect Small Bel'ameth Tent"] = {
1240787,
},
["Collect Small Wooden Stool"] = {
1240788,
},
["Collect Large Covered Wooden Table"] = {
1240789,
},
["Collect Small Wooden Nightstand"] = {
1240790,
},
["Collect Carved Wooden Crate"] = {
1240791,
},
["Collect Sturdy Weapon Rack"] = {
1240792,
},
["Collect Wooden Chamberstick"] = {
1240793,
},
["Collect Large Sturdy Wooden Table"] = {
1240794,
},
["Collect Embellished Dwarven Tome"] = {
1240795,
},
["Collect Open Carved Wooden Crate"] = {
1240796,
},
["Collect Filigree Moon Sconce"] = {
1240797,
},
["Collect Shadowforge Sconce"] = {
1240798,
},
["Channel: Cosmic Void Books Flying [DNT]"] = {
1240799,
},
["Putrid Claws"] = {
1240802,
},
["Energized Slam"] = {
1240811,
1240820,
1240821,
1240837,
},
["Abyssal Shriek"] = {
1240828,
},
["Dummy Ping, conditioned [DNT]"] = {
1240829,
},
["Random Choice - Normal [DNT]"] = {
1240867,
},
["[DNT] Altar A - Altar Active Aura"] = {
1240868,
},
["[DNT] Altar A - Rare Active Aura"] = {
1240871,
1242148,
},
["[DNT] Altar B - Altar Active Aura"] = {
1240876,
},
["[DNT] Altar B - Rare Active Aura"] = {
1240877,
1242406,
},
["[DNT] Altar C - Altar Active Aura"] = {
1240882,
},
["[DNT] Altar C - Rare Active Aura"] = {
1240883,
1242409,
},
["[DNT] [AUTOGEN] Collect Ornate Ironforge Bench - DO NOT USE - new asset coming"] = {
1240888,
},
["[DNT] [AUTOGEN] Collect Pyrewood Glass Bottle - DO NOT USE - duplicate"] = {
1240889,
},
["Periodic Widget Modifier (DNT)"] = {
1240895,
},
["Item - Evergreen - Meteor Scaling Token Dummy"] = {
1240903,
},
["Phasing Invocation"] = {
1240904,
1240915,
1241172,
1241174,
},
["Improved Eclipse"] = {
1240906,
},
["Meteorites"] = {
1240907,
1240913,
},
["Eradicating Arcanoblast"] = {
1240916,
},
["[DNT] Arcane Beam Visual"] = {
1240917,
1247559,
1253556,
1254377,
1286700,
},
["Cancel Conv (DNT)"] = {
1240920,
},
["Erratic Barrage"] = {
1240925,
1240998,
1241000,
},
["Flickering Waygate"] = {
1240991,
1240995,
},
["Arcane Dizziness"] = {
1240993,
},
["Unsolicited Power"] = {
1240999,
},
["Create Item - Outsider's Gear [DNT]"] = {
1241001,
},
["Snowball Despawn Effect"] = {
1241006,
},
["UI Toast [DNT]"] = {
1241010,
},
["Howl From Hell"] = {
1241014,
},
["Final Warning"] = {
1241023,
1241032,
1258336,
},
["Raise Fallen"] = {
1241033,
},
["[DNT]Solution Display Filter Aura"] = {
1241034,
},
["Lease on Life"] = {
1241035,
},
["Fallen Fear"] = {
1241037,
},
["[DNT] 11.1.7 Diablo Promo - Fallen Coward"] = {
1241038,
1250637,
},
["[Do not use]Mystweave Tether"] = {
1241039,
1241040,
1241042,
1241043,
1241044,
1241053,
1241056,
1241060,
},
["[DNT] 11.1.7 Diablo Promo - Diabolic Bovine"] = {
1241041,
},
["Reinforcement Are Near!"] = {
1241048,
},
["[DNT] Prelaunch 04 Boss Event"] = {
1241052,
},
["Grievous Thrash"] = {
1241058,
},
["[Do not use]Mystether Rupture"] = {
1241061,
},
["[DNT] Lightbloom Boss 3 Spirit Cosmetic State"] = {
1241064,
},
["Quest Bang [DNT]"] = {
1241065,
},
["Drop Sword"] = {
1241066,
},
["Spirits of the Vale"] = {
1241067,
1241075,
},
["[DNT] Available for Petting"] = {
1241068,
},
["Translocated Gorger"] = {
1241070,
},
["Pet Animal"] = {
1241073,
},
["Sthaarbs's Last Lunch"] = {
1241076,
},
["Offering of the Assassin"] = {
1241078,
},
["[Do not use]Soulfire Convergence"] = {
1241084,
},
["Combat Phase - Void Fire (Small) [DNT]"] = {
1241085,
},
["Dream Spores"] = {
1241091,
},
["Combat Phase - Void Fire (Large) [DNT]"] = {
1241092,
},
["Add Leave Need [DNT]"] = {
1241094,
},
["Niuzao's Resolve"] = {
1241097,
1241109,
},
["Assassin's Prowess"] = {
1241101,
},
["You Can Leave [DNT]"] = {
1241110,
1289288,
},
["Leave Advert"] = {
1241111,
},
["Flickering Waygate Teleport"] = {
1241112,
},
["Q04a - Distance Tracker (Periodic)/Detector Quest - Tracker Ping [DNT]"] = {
1241119,
},
["Push Loot Farstrider Recommendation (DNT)"] = {
1241126,
},
["Push Loot Blood Knight Recommendation (DNT)"] = {
1241127,
},
["You Can't Leave [DNT]"] = {
1241128,
1258072,
},
["Push Loot Magister Recommendation (DNT)"] = {
1241129,
},
["Compromised"] = {
1241135,
1242619,
1242756,
},
["Refracted Entropy"] = {
1241137,
},
["In a Safer Time"] = {
1241138,
},
["Gore Burst [DNT]"] = {
1241145,
},
["Covered in Gore [DNT]"] = {
1241146,
},
["Rancid Rush"] = {
1241155,
1241176,
1241249,
},
["Interrogation (DNT)"] = {
1241156,
1241158,
},
["Screams of the Damned"] = {
1241157,
1241160,
1241161,
1241177,
},
["Light Feather"] = {
1241162,
1243559,
1270306,
1282400,
1282401,
1282407,
},
["Void Feather"] = {
1241163,
1243560,
1270309,
1282409,
1282410,
1282411,
},
["Use Force"] = {
1241164,
},
["Void Storage: Veilscrolls"] = {
1241165,
1241166,
},
["Virulent Plague (Erupt)"] = {
1241167,
},
["Dread Plague (Erupt)"] = {
1241171,
},
["Collect Sprouting Lamppost"] = {
1241181,
},
["Collect Short Orgrimmar Bench"] = {
1241183,
},
["Collect Iron-Reinforced Crate"] = {
1241184,
},
["Collect Weather-Treated Wooden Table"] = {
1241185,
},
["Collect Leather-Banded Wooden Bench"] = {
1241186,
},
["Offering of Restoration"] = {
1241187,
},
["Endless Darkness"] = {
1241188,
},
["Fortified Reshii"] = {
1241190,
},
["Offering of Swiftness"] = {
1241191,
},
["[DNT] Sequenced Clues"] = {
1241195,
},
["[DNT] Second Clue"] = {
1241197,
},
["[DNT] Third Clue"] = {
1241198,
},
["[DNT] Heroic World Tier Scaling"] = {
1241201,
},
["Collect Boralus String Lights"] = {
1241202,
},
["Collect Cozy Hide-Covered Bench"] = {
1241203,
},
["Collect Large Orgrimmar Bookcase"] = {
1241204,
},
["Collect Small Leather Rug"] = {
1241205,
},
["Collect [DNT] Spiky Banded Barrel - DO NOT USE - duplicate"] = {
1241206,
},
["[DNT] Challenge Shul'ka"] = {
1241207,
},
["[DNT] ReverseCast: Challenge Shul'ka"] = {
1241208,
},
["[DNT] Phase Phase burrower Cosmetic"] = {
1241209,
},
["Shroomspolsion"] = {
1241213,
},
["[DNT] Butterfly Druid Ping"] = {
1241215,
},
["[DNT] Vision of Self"] = {
1241218,
},
["Matriarch's Vigil"] = {
1241219,
},
["Bursting Inoculation"] = {
1241220,
},
["[DNT] Summon Vision of Self"] = {
1241222,
},
["Ooze Assault"] = {
1241223,
},
["Bloodrush"] = {
1241226,
},
["Arcanoweave Trappings"] = {
1241227,
1241262,
},
["[DNT] Six Stacks"] = {
1241229,
},
["[DNT] Five Stacks"] = {
1241230,
},
["[DNT] Prelaunch 14 Boss Event"] = {
1241232,
},
["[DNT] Four Stacks"] = {
1241233,
},
["[DNT] Three Stacks"] = {
1241234,
},
["Hexlord Staff"] = {
1241235,
},
["[DNT] Two Stacks"] = {
1241236,
},
["[DNT] One Stacks"] = {
1241237,
},
["12.0 Delves - DevouringHost01 - V01 - Carry Object: Summon (Hufton)"] = {
1241256,
},
["[DNT] Brain Channel - Leaning forward/down, Inspecting"] = {
1241259,
},
["[DNT] Grab"] = {
1241261,
},
["OC91 Chariot"] = {
1241263,
},
["[DNT] Prelaunch 15 Boss Event"] = {
1241264,
},
["[DNT] Prelaunch 16 Boss Event"] = {
1241266,
},
["Voidlight Rage"] = {
1241267,
1241268,
},
["Razor Maw"] = {
1241278,
},
["Thorned Scales"] = {
1241279,
1241281,
1241629,
1241630,
1260792,
1260793,
},
["Ashen Egg"] = {
1241280,
1241869,
1243217,
1243222,
1263450,
1267118,
},
["Embers of Belo'ren"] = {
1241282,
},
["Pick Aura [DNT]"] = {
1241284,
},
["Voidblade"] = {
1241285,
1245412,
1245414,
},
["Arcanoweave Audacity"] = {
1241289,
1241467,
},
["[DNT] Maintain Advert - Converse with Me"] = {
1241290,
},
["Light Dive"] = {
1241291,
1241292,
1241293,
},
["Arcane Burrow"] = {
1241294,
1241297,
1241307,
1241310,
1241312,
1241330,
},
["Vision of True Calling"] = {
1241295,
},
["Charging Cleave"] = {
1241298,
1241299,
1241308,
1241309,
},
["Arcanoshield"] = {
1241303,
1255450,
},
["Power Energy-pod"] = {
1241314,
},
["[DNT] OC Delve Belt Initial Setting"] = {
1241315,
},
["Falling Void"] = {
1241317,
1250982,
1250993,
1250994,
},
["Collect Spiky Banded Barrel"] = {
1241323,
},
["Legacy Stone of True Calling - Vision"] = {
1241327,
},
["[DNT] Prelaunch 05 Boss Event"] = {
1241332,
},
["Death Drop"] = {
1241333,
1241875,
1246709,
},
["Dustcoil Burrow"] = {
1241334,
1241336,
1241337,
1241342,
1241343,
1241344,
},
["Void Dive"] = {
1241339,
1241340,
1241834,
},
["[DNT]Generic Power Bar Color - Grey/Web"] = {
1241348,
},
["[DNT]Machine go Range"] = {
1241349,
},
["[DNT]Machine go LT"] = {
1241350,
},
["Vision of the Goddess Guidance"] = {
1241353,
},
["[DNT] Prelaunch 18 Boss Event"] = {
1241364,
},
["Collect Stormwind Beam Platform"] = {
1241365,
},
["Demonic Hearthstone"] = {
1241367,
},
["Beacon of Chaos"] = {
1241368,
1241370,
1241371,
1241372,
1241374,
1241375,
1241376,
1241377,
1241378,
1272246,
1272247,
1272248,
1272252,
1272253,
1272254,
1272257,
},
["[DNT] Brain Channel - Lean forward, Inspect (short)"] = {
1241369,
},
["[DNT] Void Stalker Emerge Area Trigger"] = {
1241373,
},
["[DNT] Summoned Chaos"] = {
1241379,
1252159,
},
["<DNT> Push Celestial Invitation"] = {
1241380,
},
["[DNT]cosmic missile"] = {
1241381,
},
["Collect Stormwind Round Platform"] = {
1241383,
},
["Collect Stormwind Large Platform"] = {
1241384,
},
["Collect Stormwind Small Platform"] = {
1241385,
},
["Collect Stormwind Angled Platform"] = {
1241386,
},
["Collect Silvermoon Beam Platform"] = {
1241387,
},
["Collect Silvermoon Large Platform"] = {
1241388,
},
["Collect Silvermoon Small Platform"] = {
1241389,
},
["Collect Silvermoon Angled Platform"] = {
1241390,
},
["Collect Silvermoon Round Platform"] = {
1241391,
},
["Collect Bel'ameth Beam Platform"] = {
1241392,
},
["Collect Bel'ameth Large Platform"] = {
1241393,
},
["Collect Bel'ameth Small Platform"] = {
1241394,
},
["Collect Bel'ameth Angled Platform"] = {
1241395,
},
["Collect Bel'ameth Round Platform"] = {
1241396,
},
["Collect Orgrimmar Beam Platform"] = {
1241397,
},
["Collect Orgrimmar Round Platform"] = {
1241398,
},
["Collect Orgrimmar Large Platform"] = {
1241399,
},
["Collect Orgrimmar Small Platform"] = {
1241400,
},
["Collect Orgrimmar Angled Platform"] = {
1241401,
},
["[DNT] Prelaunch 11 Boss Event"] = {
1241402,
},
["[DNT] Prelaunch 17 Boss Event"] = {
1241403,
},
["[DNT] Prelaunch 08 Rift Event"] = {
1241404,
},
["[DNT]Power up"] = {
1241407,
},
["[DNT] Prelaunch 10 Boss Event"] = {
1241408,
},
["[DNT] Prelaunch 12 Boss Event"] = {
1241411,
},
["[DNT] Prelaunch 06 Boss Event"] = {
1241415,
},
["[DNT] Prelaunch 09 Boss Event"] = {
1241416,
},
["Evasive Reposition"] = {
1241419,
1241420,
1241513,
},
["[DNT] Modify Gravity"] = {
1241422,
},
["Cosmetic - Entangling Roots Visual - At Feet"] = {
1241424,
},
["Temporal Retreat"] = {
1241425,
},
["Mourning Strike"] = {
1241427,
},
["Inarius' Charger"] = {
1241429,
},
["Void Beam to Focus [DNT]"] = {
1241461,
},
["Glacial Tomb"] = {
1241463,
1241464,
1241468,
1241533,
1241556,
},
["Azurefire Brand"] = {
1241500,
1241543,
1241550,
1241555,
1241559,
1241563,
},
["Radiant Conflagration"] = {
1241502,
},
["Call of the Righteous"] = {
1241511,
},
["No Highlight Exclusion Aura [DNT]"] = {
1241516,
},
["Void of the Darkwell"] = {
1241518,
},
["Opening capital city portals"] = {
1241527,
},
["Adroit Intuition"] = {
1241530,
},
["Burning Faith"] = {
1241531,
},
["Enchanted Slumber"] = {
1241536,
1241539,
},
["Ringing of the Heavens"] = {
1241542,
},
["Blessings of the Sunwell"] = {
1241545,
1241552,
1241653,
},
["Twilight Blade Strategy Training"] = {
1241557,
1249102,
},
["Active Ambush [DNT]"] = {
1241561,
},
["The Twilight Bulwark"] = {
1241564,
},
["Witherdusk Surge"] = {
1241565,
1241568,
1241572,
},
["Ambush Blocker [DNT]"] = {
1241566,
},
["Spiritstrike"] = {
1241575,
1241578,
1241587,
},
["Blood Elf - Hold Void Crystal [DNT]"] = {
1241579,
},
["Fixated Ambush"] = {
1241591,
},
["Arcane Spit"] = {
1241596,
},
["Festering Bites"] = {
1241598,
1241628,
},
["Vindictive Resolve"] = {
1241600,
},
["Fallback"] = {
1241601,
},
["Ruinous Cascade"] = {
1241602,
1242243,
1242246,
1242248,
1242249,
1242490,
},
["Prepared to Enter Tazavesh, the Veiled Market"] = {
1241604,
1241859,
1241861,
},
["Accursed Barrage"] = {
1241609,
1241610,
1241611,
1241614,
1241973,
1253070,
1253072,
1253208,
1253449,
},
["Scroll of Resistance"] = {
1241625,
1249543,
},
["Sunfire Silk Trappings"] = {
1241632,
},
["Voidlight Edict"] = {
1241640,
1241678,
},
["Leaping Swipes"] = {
1241641,
1241644,
1241647,
},
["Light Edict"] = {
1241646,
1261217,
1265781,
},
["Sacrifice Voidwalker"] = {
1241648,
},
["Retrieve Binding"] = {
1241650,
},
["Ensemble: Lana'thel's Crimson Couture"] = {
1241657,
},
["Shadow Vexed"] = {
1241658,
},
["11.2 - Renown - Renown UI Unlock"] = {
1241660,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Spawn Spell (Hufton)"] = {
1241673,
},
["Sermons on Wisdom"] = {
1241674,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Solider: Interact (Hufton)"] = {
1241675,
},
["Void Edict"] = {
1241676,
1261218,
1265793,
},
["Sendrax History (DNT)"] = {
1241684,
},
["Blooming Synthesis"] = {
1241685,
},
["Shadowclaw Slam"] = {
1241686,
1241692,
1241768,
1241769,
1241770,
1241807,
1241808,
1241836,
1244012,
1244097,
1244100,
1244101,
1244114,
1244293,
1272328,
1272329,
1273152,
1273153,
1281906,
1281954,
},
["[DNT] Obelisk Check"] = {
1241697,
},
["[DNT] Obelisk Spawned"] = {
1241698,
},
["[DNT] Spawn Obelisk"] = {
1241701,
1272255,
},
["Outnumber"] = {
1241705,
},
["March of Madness"] = {
1241707,
1244158,
},
["Corpses Phase 4"] = {
1241709,
},
["Seraphic Barrier"] = {
1241714,
1241717,
},
["[DNT] Obelisk Visuals"] = {
1241731,
},
["[DNT] Void Orb Visual"] = {
1241746,
1242519,
},
["Rustyroot Fel Snooter"] = {
1241750,
},
["Request Offering"] = {
1241752,
1241814,
1252196,
},
["Portal Infusion"] = {
1241753,
1241776,
1241777,
1241778,
1242162,
1242185,
},
["Shadowguard Portal"] = {
1241754,
1241772,
1241781,
},
["[DNT] Void Orb Credit"] = {
1241755,
1242520,
1258108,
},
["Duskytooth Fel Snooter"] = {
1241756,
},
["Offering of the Pact"] = {
1241757,
},
["Genius Insight"] = {
1241759,
},
["Mustyfur Fel Snooter"] = {
1241760,
},
["Precision of the Dragonhawk"] = {
1241761,
},
["Frenzied Focus"] = {
1241762,
},
["Scruffyhorn Fel Snooter"] = {
1241763,
},
["Nature's Tenacity"] = {
1241764,
},
["Mana Pipe"] = {
1241765,
1241787,
1241790,
1241791,
1241793,
1241795,
1241796,
},
["[DNT] On Quest Accept - Event"] = {
1241771,
},
["Self Synthesis"] = {
1241773,
},
["Smashing Frenzy"] = {
1241774,
1241832,
1243875,
},
["Despawn Ambush [DNT]"] = {
1241775,
},
["Black Blood Drenched Claws"] = {
1241779,
},
["[DNT] Outsiders helped"] = {
1241780,
},
["Light-blessed Claw"] = {
1241783,
1241799,
},
["Halazzi's Claws"] = {
1241784,
},
["Dali"] = {
1241794,
},
["Cursed Stone Idol"] = {
1241801,
1241806,
1241809,
1242326,
},
["[DNT] Arriving to Cave"] = {
1241804,
},
["[DNT] Entering the Cave"] = {
1241811,
},
["12.0 Delves - DevouringHost01 - All - Destroy Items (Hufton)"] = {
1241815,
},
["Carrying a Polearm"] = {
1241816,
1243148,
},
["Timewarped Obelisk of Swiftness"] = {
1241820,
},
["Sea Sphere"] = {
1241823,
},
["Timewarped Obelisk of Restoration"] = {
1241825,
},
["Timewarped Obelisk of the Assassin"] = {
1241826,
},
["[DNT] Give me your buff!"] = {
1241827,
},
["Wave Striding"] = {
1241830,
},
["Twilight's Blade Reaction Training"] = {
1241835,
},
["Light Patch"] = {
1241838,
1241840,
},
["\"Burning\""] = {
1241839,
},
["Void Patch"] = {
1241841,
1241845,
},
["Essence of Aln'hara"] = {
1241846,
1259755,
1259762,
},
["Quick Reflexes"] = {
1241851,
},
["Unholy Devotion"] = {
1241858,
1270491,
},
["[DNT] Brain Channel - Lean forward, Use (short)"] = {
1241860,
},
["Prey Scouting Map Validation Aura [DNT]"] = {
1241863,
},
["[DNT] Boss 02 Hiding Aura"] = {
1241865,
},
["[DNT] Boss 02 RP Teleport"] = {
1241873,
},
["Light Form"] = {
1241878,
1244536,
},
["Caught by Surprise"] = {
1241884,
},
["[DNT] Kobyss Movement Speed Boost - Cosmetic"] = {
1241885,
},
["Slowed Reflexes"] = {
1241886,
},
["12.0 Delves - DevouringHost01 - V01 - Dead Solider: Spawn Spell (Hufton)"] = {
1241907,
},
["[DNT] Speed Boost - Fake"] = {
1241909,
1242100,
},
["En'liahn Periodic Cosmetic Stun [DNT]"] = {
1241921,
},
["Carrying a Ballista Bolt"] = {
1241928,
},
["Void View"] = {
1241929,
},
["Portal Problems"] = {
1241931,
},
["Voidlight Convergence"] = {
1241932,
1242515,
1242517,
1261446,
},
["En'liahn Periodic Cosmetic Stun - Controller for Summoned En'liahn [DNT]"] = {
1241933,
},
["[DNT] Spawn M loop 1"] = {
1241936,
},
["Soul Immolation"] = {
1241937,
1242475,
1266696,
},
["Cosmetic - SitChairLow and Eat Apple"] = {
1241939,
},
["[DNT] Summon Fidoficus"] = {
1241941,
1241955,
},
["Scry for Allies"] = {
1241944,
},
["Sacrifice Hydra"] = {
1241947,
},
["Start RTC: Allies [DNT]"] = {
1241950,
},
["Jump: Allies [DNT]"] = {
1241951,
},
["Blessing of Replenishment"] = {
1241952,
},
["Q04b - First Aln'haran Tear collapsed - Kill Credit with Label to Player Only [DNT]"] = {
1241953,
},
["Replenishing Orb"] = {
1241956,
},
["Offering of Brutality"] = {
1241957,
},
["Ring of Rot"] = {
1241962,
1241977,
1241990,
1242004,
},
["[DNT] Spawn M loop 3"] = {
1241963,
},
["Credit: Injured Allies Observed [DNT]"] = {
1241970,
},
["Scry for Enemies"] = {
1241971,
},
["Scry for the Captured"] = {
1241972,
},
["Jump: Voidstalker Look [DNT]"] = {
1241974,
},
["Start RTC: Voidstalker [DNT]"] = {
1241975,
},
["Credit: Voidstalker Observed [DNT]"] = {
1241976,
},
["Jump: Captured [DNT]"] = {
1241978,
},
["Start RTC: Captured [DNT]"] = {
1241979,
},
["Credit: Captured Observed [DNT]"] = {
1241980,
},
["Kareshi Timebomb"] = {
1241991,
1242024,
1242033,
},
["Light Quill"] = {
1241992,
1242093,
1242232,
1263430,
},
["Offering of the Challenger"] = {
1241993,
},
["Line Detect"] = {
1241994,
},
["Echoes of Fate"] = {
1242000,
1242006,
},
["[DNT] Prelaunch 07 Boss Event"] = {
1242001,
},
["Attempting to Disarm Trap"] = {
1242005,
1259286,
1259477,
},
["[DNT] Prelaunch 13 Boss Event"] = {
1242007,
},
["Sudden Conflagration"] = {
1242009,
},
["Explosive Ember"] = {
1242010,
1246574,
},
["Blistered Flesh"] = {
1242011,
},
["Summoned Blazewing"] = {
1242012,
},
["[DNT] Fade"] = {
1242014,
1244256,
},
["[DNT] 11.1.7 Diablo Promo Treasure Goblin - Affix - Health Globes - Bunny"] = {
1242015,
},
["Crash Me"] = {
1242017,
},
["Shadowburst Lance"] = {
1242028,
1242041,
1242045,
1242048,
1242070,
},
["Ominous Twitching"] = {
1242030,
},
["Twin Echoes"] = {
1242031,
1242759,
},
["[DNT] Inscribed Oar"] = {
1242037,
},
["Offering of the Void"] = {
1242042,
},
["Fool's Gold Frenzy"] = {
1242043,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Gourd01.m2"] = {
1242052,
},
["Collect Hollowed Harandar Gourds"] = {
1242053,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds02.m2"] = {
1242054,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingGourds03.m2"] = {
1242055,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd01.m2"] = {
1242056,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_BottleGourd02.m2"] = {
1242057,
},
["Collect Stoppered Spring Water Gourd"] = {
1242058,
},
["Collect Haranir Herb Rack"] = {
1242059,
},
["Collect Shadowforge Grinding Wheel"] = {
1242063,
},
["Collect Dark Iron Table Saw"] = {
1242064,
},
["Collect Ironforge Bookcase"] = {
1242065,
},
["Collect Small Ironforge Bookcase"] = {
1242066,
},
["Collect Blackrock Lamppost"] = {
1242067,
},
["Collect Light-Infused Rotunda"] = {
1242068,
},
["Intensifying Aggression"] = {
1242072,
1242074,
},
["Contamination"] = {
1242073,
1269352,
1269355,
},
["Collect Ruddy Haranir Pigment Bowl"] = {
1242079,
},
["Collect Waterlogged Haranir Pigment Bowl"] = {
1242080,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl03.m2"] = {
1242081,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PaintBowl04.m2"] = {
1242082,
},
["Void Quill"] = {
1242091,
1242094,
1242234,
1263435,
},
["[DNT] Speed Boost - Fake - Revealed"] = {
1242103,
},
["Collect Kharanos Bookcase"] = {
1242104,
},
["Collect Stolen Ironforge Seat"] = {
1242105,
},
["Collect Thelsamar Hanging Lantern"] = {
1242106,
},
["Collect Wooden Ironforge Table"] = {
1242107,
},
["Collect Square Stormpike Table"] = {
1242108,
},
["Collect Round Dwarven Table"] = {
1242109,
},
["Collect Ornate Ironforge Table"] = {
1242110,
},
["Collect Dilapidated Wildhammer Well"] = {
1242111,
},
["Collect Overgrown Wildhammer Fountain"] = {
1242112,
},
["[DNT] Speed Boost - Fake - Warning"] = {
1242113,
},
["Dreamweaving"] = {
1242114,
1242115,
1242116,
},
["Collect Dark Iron Chandelier"] = {
1242117,
},
["Galvanic Tide"] = {
1242118,
},
["Waking Frenzy"] = {
1242119,
1242122,
1242125,
},
["Phoenix Fire"] = {
1242127,
1242129,
},
["Goal Area Trigger (DNT)"] = {
1242132,
},
["Soul Engorgement"] = {
1242133,
},
["Grievous Gash"] = {
1242135,
},
["[TEMP] Abundance - Enchanting - Combat Phase"] = {
1242141,
},
["Sunbath Ray"] = {
1242149,
},
["[DNT] M loop 1 pre"] = {
1242150,
},
["[DNT] LT Shine before spawn"] = {
1242155,
},
["Dawnwell Aftermath"] = {
1242160,
},
["[dnt] Ethereal missile"] = {
1242166,
},
["Carrying Aid"] = {
1242168,
},
["Necrotic Coil"] = {
1242172,
1242174,
1242175,
1242178,
1256194,
},
["Collect Elegant Tied-Right Curtain"] = {
1242176,
},
["Lightwarden's Blight"] = {
1242180,
1242200,
1242213,
1254046,
},
["[DNT] Orweyna Walking to War Gear"] = {
1242181,
},
["Oppressive"] = {
1242182,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Interact (Hufton)"] = {
1242183,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Spawn Spell (Hufton)"] = {
1242190,
},
["Savage Upheaval"] = {
1242192,
1275887,
},
["Drain Potential"] = {
1242193,
1242201,
1245476,
1253738,
1253741,
},
["Growing Tempest"] = {
1242203,
},
["Burning Aftermath"] = {
1242208,
1242212,
1242222,
},
["Frostward"] = {
1242228,
},
["Teleportation Sickness"] = {
1242233,
},
["Nostwin's Impatience"] = {
1242240,
},
["Blight Propagation"] = {
1242244,
},
["Timerunning"] = {
1242245,
1243496,
},
["Fuel Binding"] = {
1242250,
},
["Ominous Portal"] = {
1242251,
1242267,
1242268,
1242633,
1242638,
1242641,
1242676,
1242677,
1242695,
},
["Picking Up Weapon"] = {
1242253,
},
["Viscous Sap"] = {
1242254,
},
["[DNT] 1 Hour Spawn Timer"] = {
1242256,
},
["Infused Quills"] = {
1242260,
1282768,
1282776,
},
["Vision Walking"] = {
1242263,
},
["Shadefur Brewthief"] = {
1242265,
},
["Royal Voidwing"] = {
1242272,
},
["Lesser Ghoul Despawn"] = {
1242274,
},
["[DNT] No Flirting"] = {
1242275,
},
["Call of the Legion: Infernal Inquisitor"] = {
1242276,
},
["[DNT] Air Tank Cosmetic"] = {
1242277,
},
["Bloody Vent"] = {
1242278,
1242282,
},
["[DNT] machine Shine before spawn"] = {
1242288,
},
["Lord of the Dead"] = {
1242289,
1256813,
1292072,
1293166,
},
["[DNT] M loop 2 pre"] = {
1242290,
},
["[DNT] M loop 3 pre"] = {
1242291,
},
["[DNT] Pre- machine visual Check"] = {
1242292,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_Mortar01.m2"] = {
1242296,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd01.m2"] = {
1242297,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Crafting_PigmentGourd02.m2"] = {
1242298,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Decor_Bowl01.m2"] = {
1242299,
},
["Collect Grand Aethercharged Crystal"] = {
1242300,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Ritual_Crystal02_Floating.m2"] = {
1242301,
},
["Collect Ambient Aethercharged Crystal"] = {
1242302,
},
["Writhing Swathe"] = {
1242303,
},
["Custom Hunt [DNT]"] = {
1242305,
},
["Flow Surge"] = {
1242325,
1243506,
1243544,
1243570,
1243578,
1243611,
1243620,
1243624,
1243649,
1243663,
1243669,
1247397,
},
["Collect Gnomish T.O.O.L.B.O.X."] = {
1242327,
},
["Collect Automated Gnomeregan Guardian"] = {
1242328,
},
["Collect Retired Industrial Gnomegrabber"] = {
1242329,
},
["Collect Mechanical Gnomish Lamppost"] = {
1242330,
},
["Collect Redundant Reclamation Rig"] = {
1242331,
},
["Collect Mechagon Hanging Floodlight"] = {
1242332,
},
["Collect Mechagnome Sustenance Distributor"] = {
1242333,
},
["Collect Gnomish Tesla Mega-Coil"] = {
1242334,
},
["Collect Gnomish Tesla Coil"] = {
1242335,
},
["Collect Ironforge Chandelier"] = {
1242336,
},
["Collect Steel Ironforge Emblem"] = {
1242337,
},
["Collect Ironforge Fencepost"] = {
1242338,
},
["Collect Ironforge Fence"] = {
1242339,
},
["Speed Siphoner"] = {
1242340,
1242341,
1242342,
},
["Attuned to the Aether"] = {
1242344,
1242345,
1242346,
},
["Soulgorged Augmentation"] = {
1242347,
},
["[DNT] Ping Compressed Air"] = {
1242348,
},
["Tsunami of Arcane"] = {
1242357,
1245422,
},
["Portal: Voidstorm Muster Point [DNT]"] = {
1242359,
1285019,
},
["Collect Small Emergency Warning Lamp"] = {
1242361,
},
["Collect Emergency Warning Lamp"] = {
1242362,
},
["Collect Mechagon Eyelight Lamp"] = {
1242363,
},
["Collect Mechagon Miniature Artificial Sun"] = {
1242364,
},
["Collect Gnomish Safety Flamethrower"] = {
1242365,
},
["Collect Charming Couch"] = {
1242366,
},
["Collect Large H.O.M.E. Cog"] = {
1242367,
},
["Call of the Legion: Infernal Flayer"] = {
1242368,
},
["12.0 Delves - DevouringHost01 - V01 - Ballista: Part 3 Interact (Hufton)"] = {
1242369,
},
["12.0 Delves - DevouringHost01 - V01 - Barricade: Part 3 Interact (Hufton)"] = {
1242370,
},
["Infernal Leap"] = {
1242371,
1242378,
1277058,
1277094,
},
["Summon Anguish [DNT]"] = {
1242379,
1242380,
1242385,
},
["Erratic Rift"] = {
1242388,
1243941,
1244112,
1246616,
},
["Infernal Soulsteal"] = {
1242390,
},
["Call of the Legion: Infernal Jailer"] = {
1242391,
},
["Sean's Blocking Aura (DNT)"] = {
1242392,
},
["Phase Hop"] = {
1242410,
1242414,
1242421,
1242432,
},
["[DNT] Delves Boss Underwater Effect"] = {
1242411,
},
["Ping Abandon (DNT)"] = {
1242417,
},
["Brutal Explosion"] = {
1242426,
},
["Trap Activated [DNT]"] = {
1242427,
},
["Despawn Ping [DNT]"] = {
1242428,
},
["[DNT]DO not target me if I have this Soulfire Convergence"] = {
1242429,
},
["[DNT]DO not target me if I have Soulfray Annihilation"] = {
1242434,
},
["Quest Accept Conversation from Arator Guardian"] = {
1242435,
},
["Angry Charge"] = {
1242453,
1242543,
},
["Mage-Eye Precision Loupes"] = {
1242461,
},
["Thalassian Scribe's Crystalline Lens"] = {
1242462,
},
["Flawless Text Scrutinizers"] = {
1242463,
},
["Attuned Thalassian Rune-Prism"] = {
1242464,
},
["Void-Suffused Edge"] = {
1242465,
1242466,
},
["Serene Vitality"] = {
1242468,
1285660,
},
["[DNT] Galvanic Tide - Base"] = {
1242491,
},
["Emptiness"] = {
1242492,
1242504,
},
["[DNT] Voidling"] = {
1242494,
},
["Calamitous"] = {
1242495,
},
["Catastrophic"] = {
1242496,
},
["Mindblast Echo"] = {
1242498,
},
["Rot Lob"] = {
1242499,
1242501,
1314991,
},
["KristyTest"] = {
1242505,
},
["Cosmic Hearthstone"] = {
1242509,
1261068,
},
["Off the Page"] = {
1242510,
},
["Duneflyer Call"] = {
1242521,
1244891,
},
["Is A Broom"] = {
1242527,
},
["Summon Warpstalker"] = {
1242534,
},
["Ping Arator to Return from Quests"] = {
1242544,
},
["Phantom Claws"] = {
1242547,
1242552,
},
["Dissolve In Visual"] = {
1242548,
},
["[DNT] Stop dressing like that"] = {
1242549,
},
["Scythe of Decay"] = {
1242561,
1282565,
},
["Darkmaw Frenzy"] = {
1242590,
1242591,
1242593,
1242595,
1242603,
1242605,
1242606,
1242612,
1242615,
1242617,
1242644,
1243004,
},
["Festering Corruption"] = {
1242601,
},
["Scourging"] = {
1242604,
},
["Timewarped Obelisk of Brutality"] = {
1242607,
},
["Timewarped Obelisk of the Void"] = {
1242609,
},
["Timewarped Obelisk of the Challenger"] = {
1242610,
},
["Timewarped Obelisk of the Pact"] = {
1242611,
},
["Blightfall"] = {
1242616,
1271967,
1271974,
1271975,
1272116,
},
["[DNT] Leviathan Cosmetic Aura"] = {
1242620,
},
["Summon Doomguard Challenger"] = {
1242621,
},
["[DNT] Reuse Me"] = {
1242624,
},
["Wrath of Void (DNT)"] = {
1242626,
},
["Picking up"] = {
1242639,
1243820,
},
["Verdant Seekers"] = {
1242648,
1258588,
},
["Lightbloom Breath"] = {
1242664,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: ChannelCastDirected and Cower (Hufton)"] = {
1242665,
},
["Descending Darkness"] = {
1242666,
},
["Shadowblades"] = {
1242678,
1242681,
1280918,
},
["Bloomrot"] = {
1242691,
1242749,
1242969,
},
["Assisting Alleria"] = {
1242696,
1242709,
},
["Synchronize Harmonics"] = {
1242699,
},
["[DNT] Quest - Accept"] = {
1242701,
1243525,
},
["[DNT] Z3 Quest Accept"] = {
1242702,
},
["[DNT] Test Sound Water Boiling Bolt"] = {
1242741,
1244595,
},
["[DNT] Ping Flyers"] = {
1242744,
},
["Blood Elf Guard Shield Force Equip"] = {
1242746,
1303836,
},
["Empowered Hex of Leeching"] = {
1242751,
1242754,
1242755,
1242760,
},
["Unworthy Vessel"] = {
1242752,
},
["Bracing Surge"] = {
1242757,
1242761,
1242767,
1242785,
},
["Improved Soulshaper"] = {
1242763,
},
["Lasherate"] = {
1242766,
},
["Sweet Release"] = {
1242768,
1244307,
},
["[DNT] Test Sound Water Underwater Bolt Large"] = {
1242771,
},
["Empowered Rune of Avoidance"] = {
1242772,
1242773,
1242774,
},
["Farstrider's Step"] = {
1242775,
},
["Consumed Ethereal"] = {
1242777,
1242780,
},
["Phantom Menace"] = {
1242779,
},
["Arcane Lash"] = {
1242784,
},
["Umbral Atrium Day 1"] = {
1242786,
},
["Barrelling Slash"] = {
1242790,
1242797,
1242810,
},
["Incubation of Flames"] = {
1242792,
1283491,
},
["Empowered Blessing of Speed"] = {
1242798,
1242799,
1242800,
1242807,
},
["Light Flames"] = {
1242803,
},
["Ephemeral Firewind"] = {
1242804,
1242812,
},
["Collect Short Orgrimmar Bookcase"] = {
1242811,
},
["Collect Sturdy Wooden Trellis"] = {
1242813,
},
["Void Flames"] = {
1242815,
},
["[DNT] Outsider Found"] = {
1242818,
},
["Living Mass"] = {
1242823,
1242989,
},
["Steal Soul"] = {
1242825,
1242826,
1242827,
1242828,
1242829,
1242830,
1242962,
1249995,
},
["Imbuing Reshii Energy"] = {
1242841,
1242842,
},
["Unexpected Treasure"] = {
1242844,
1242845,
},
["12.0 Delves - DevouringHost - Submerge (Hufton)"] = {
1242846,
},
["Skiff Rider"] = {
1242847,
1242848,
1242852,
1242854,
1242859,
1242861,
1242876,
1242898,
1242899,
1242908,
1244239,
1244240,
1244241,
1244288,
1249195,
1249196,
1249197,
},
["[DNT] Show Siphon Energy"] = {
1242849,
},
["Parasite Expulsion"] = {
1242850,
1242864,
1242865,
1254199,
1265015,
1265016,
1275554,
1275555,
1275556,
1275557,
1275558,
1283297,
1283298,
},
["[DNT] Siphon Energy"] = {
1242851,
},
["Aln'hara's Bloom"] = {
1242855,
},
["Echoing Maul"] = {
1242860,
1242868,
1242869,
1242887,
1242976,
1256331,
},
["Instilled Doubt"] = {
1242862,
},
["Scritches and Scratches On Me (DNT)"] = {
1242863,
},
["AI Brains - DruidCatRake"] = {
1242870,
},
["Screams of a Forgotten Sky: An'xoth"] = {
1242875,
},
["Activated Portal"] = {
1242877,
},
["Abyssal Gravity"] = {
1242881,
},
["Gnashing Petals"] = {
1242889,
1242890,
},
["[DNT] Take Fish"] = {
1242891,
1242892,
1242893,
1242894,
},
["Screams of a Forgotten Sky: An'zuq"] = {
1242895,
},
["Echo Spawn FX [DNT]"] = {
1242896,
},
["Screams of a Forgotten Sky: An'shuul"] = {
1242897,
},
["Abyssal Implosion"] = {
1242901,
},
["Maintain Summon [DNT]"] = {
1242902,
1302324,
},
["Soul Nova"] = {
1242903,
},
["Ashes of Belo'ren"] = {
1242904,
},
["[DNT] Warning Decal"] = {
1242906,
},
["Felspike"] = {
1242909,
1242916,
1242973,
1242997,
1250630,
},
["Jade Infusion"] = {
1242910,
},
["The Chaplain's Blessing"] = {
1242914,
1243075,
},
["Forbidden Techniques"] = {
1242917,
},
["Summon Prey [DNT]"] = {
1242919,
1242922,
1242923,
1242924,
1242925,
1242926,
1242927,
1242928,
1242929,
1242930,
1242931,
1242932,
1242933,
1242934,
1242935,
1242936,
1242937,
1242938,
1242939,
1242940,
1242941,
1242942,
1242943,
1242944,
1242945,
1242946,
1242947,
1242948,
1242949,
1242950,
1302320,
1302321,
1302322,
1302323,
},
["[DNT] Brain Channel - dummy (5 mins/movement breaks)"] = {
1242920,
},
["Freight Train"] = {
1242921,
},
["Dark Boon"] = {
1242952,
},
["Echo of Nalorakk"] = {
1242953,
},
["Gang Up"] = {
1242955,
1242960,
},
["Voidrage"] = {
1242956,
},
["[DNT] Conversation Starter"] = {
1242959,
},
["AI Brains - Chat Periodic (NO CHANNEL) - Pt 01 - Breakable [DNT]"] = {
1242961,
},
["Override Aura [DNT]"] = {
1242970,
},
["Radiant Echoes"] = {
1242981,
},
["[DNT] Creature - Summon Cover"] = {
1242985,
},
["Light Echo"] = {
1242991,
1243021,
1243022,
1245974,
},
["Shadow Expulsion"] = {
1242993,
},
["[DNT] Darkmaw Frenzy Cosmetic"] = {
1242999,
},
["Fury of the War God"] = {
1243002,
1243011,
1243015,
1243029,
1243273,
1243488,
},
["Light-Forged Mechsuit"] = {
1243003,
},
["Momentus's Perseverance"] = {
1243005,
1243008,
},
["Untethered Sting"] = {
1243010,
1243019,
1243023,
1243027,
},
["Predatory Speed"] = {
1243012,
},
["Sand Crash"] = {
1243017,
},
["Twin Talons"] = {
1243020,
},
["Fury of the War Gods"] = {
1243025,
},
["Collect Gnomish Fencepost"] = {
1243031,
},
["Collect Gnomish Fence"] = {
1243032,
},
["Collect Perpetual Motion Crate"] = {
1243033,
},
["Collect Screw-Sealed Stembarrel"] = {
1243034,
},
["Collect Self-Sealing Stembarrel"] = {
1243035,
},
["Collect Small Mechanical Crate"] = {
1243036,
},
["Collect Bolt Chair"] = {
1243037,
},
["Collect Small H.O.M.E. Cog"] = {
1243038,
},
["Collect Gnomish Cog Stack"] = {
1243039,
},
["Collect Deactivated Atomic Recalibrator "] = {
1243040,
},
["Collect Mecha-Storage Mecha-Chest"] = {
1243041,
},
["Collect Mechagon Armory Rack"] = {
1243042,
},
["Collect Durable Hex Table"] = {
1243043,
},
["Collect Long Leather-Clad Table"] = {
1243044,
},
["Collect Orgrimmar Open Dresser"] = {
1243045,
},
["Collect Razorwind Standing Mirror"] = {
1243046,
},
["Collect Razorwind Fountain"] = {
1243047,
},
["Collect Logger's Picnic Table"] = {
1243048,
},
["Collect Long Durable Table"] = {
1243049,
},
["Collect Razorwind Bar Table"] = {
1243050,
},
["Collect Open Spiky Banded Barrel"] = {
1243051,
},
["Collect Open Iron-Reinforced Crate"] = {
1243052,
},
["Hanging Relic"] = {
1243061,
},
["The Fate of the Devoured"] = {
1243062,
},
["[DNT] Checkpoint Stone Despawn"] = {
1243065,
},
["Burden of War"] = {
1243078,
1249100,
},
["Battle Meditation"] = {
1243097,
},
["Flowing Spirit"] = {
1243104,
},
["Horrific Vision"] = {
1243105,
1243113,
},
["[DNT] Challenge Venel Lightblood"] = {
1243107,
},
["Mist Dispersion"] = {
1243110,
1243112,
},
["Incorporeal Warpclaw"] = {
1243118,
1243121,
1243308,
1243415,
},
["[DNT] Brain Channel [SITTING] - dummy (5 mins/movement breaks)"] = {
1243123,
},
["12.0 Delves - DevouringHost01 - V01 - Pickup and Carry: Summon (Hufton)"] = {
1243128,
},
["Rearming"] = {
1243129,
},
["Radiant Claws"] = {
1243131,
},
["[DNT] Brain Channel - SitGround and Talk Breakable"] = {
1243132,
},
["Incorporeal Warpstrike"] = {
1243133,
},
["Void Mote B"] = {
1243134,
},
["Void Mote C"] = {
1243135,
},
["Void Mote D"] = {
1243136,
},
["Vengeful Pummel"] = {
1243140,
1243141,
1243142,
1243340,
},
["Blooming Divebomb"] = {
1243149,
},
["Eat My Corpse (DNT)"] = {
1243152,
},
["Way of the Serpent"] = {
1243155,
},
["Silk Ball [DNT]"] = {
1243160,
},
["Blessing: Victorious Health"] = {
1243161,
1273317,
},
["Accompanied by Chana and Iz'ken"] = {
1243163,
},
["Containment Breach"] = {
1243165,
1243272,
},
["<DNT> Summon Chana"] = {
1243168,
},
["Blessing: Victory of Relaxation"] = {
1243171,
1273336,
},
["<DNT> Summon Iz'ken"] = {
1243172,
},
["Blessing: Victorious Waves"] = {
1243173,
1273348,
},
["Blessing: Victor's Presence"] = {
1243174,
1276083,
},
["Blessing: Packpeddle of Victory"] = {
1243175,
1273359,
},
["Blessing: Victory Through Subterfuge"] = {
1243176,
1273372,
},
["Blessing: Abundant Rush"] = {
1243177,
1273402,
},
["Blessing: Victory at Any Cost"] = {
1243178,
1273699,
1283756,
},
["Blessing: Victorious Growth"] = {
1243179,
1274177,
},
["Blessing: Neverending Hunt"] = {
1243184,
1273318,
},
["Blessing: Hunt for Simplicity"] = {
1243185,
1273339,
},
["Blessing: Devoted Adaptation"] = {
1243186,
1277714,
},
["Blessing: Guaranteed Yield"] = {
1243187,
1276094,
},
["Blessing: Packpeddle of the Hunt"] = {
1243189,
1273360,
},
["Blessing: The Cunning Hunt"] = {
1243190,
1273391,
},
["Blessing: Guide of the Harvest"] = {
1243191,
1273404,
1281578,
},
["Blessing: Predator's Gamble"] = {
1243192,
1274009,
1280904,
},
["Blessing: Patient Hunter"] = {
1243193,
1274308,
1274311,
},
["Blessing: Flame of Vitality"] = {
1243194,
1273324,
},
["Blessing: Flowing Flame"] = {
1243195,
1277707,
},
["Blessing: Buoyant Flame"] = {
1243196,
1273353,
},
["Blessing: Ensorcelling Flame"] = {
1243197,
1276099,
},
["Blessing: Packpeddle of Fire"] = {
1243198,
1273361,
},
["Blessing: Creeping Flame"] = {
1243200,
1273395,
},
["Blessing: Harvest Haste"] = {
1243201,
1273405,
},
["Blessing: Ravenous Glass"] = {
1243202,
1273696,
},
["Blessing: Everthrive Flame"] = {
1243203,
1274391,
1274452,
},
["Blessing: War of Attrition"] = {
1243204,
1273332,
},
["Blessing: War Against Threats"] = {
1243205,
1273345,
1273346,
1273347,
1276233,
},
["Blessing: War on the Currents"] = {
1243206,
1273354,
},
["Blessing: War-Spoiled"] = {
1243207,
1276107,
},
["Blessing: Packpeddle of War"] = {
1243208,
1273362,
},
["Blessing: Wartime Preparations"] = {
1243209,
1273399,
},
["Blessing: Abundance Permanence"] = {
1243210,
1273457,
1273519,
1273535,
},
["Blessing: Reckless Feast"] = {
1243211,
1274138,
},
["Blessing: Command Experience"] = {
1243213,
},
["Blessing: Eagle-Pangolin (WIP)"] = {
1243214,
},
["Blessing: Eagle/Capybara (WIP)"] = {
1243215,
},
["Blessing: Eagle/Threshadon (WIP)"] = {
1243216,
},
["Dark Goo"] = {
1243220,
1243270,
},
["Blessing: Eagle/Snapdragon (WIP)"] = {
1243221,
},
["Blessing: Eagle/Mammoth (WIP)"] = {
1243223,
},
["Vereesa is Near"] = {
1243224,
1243250,
},
["Blessing: Eagle/Spider (WIP)"] = {
1243225,
},
["Blessing: Eagle/Rat (WIP)"] = {
1243226,
},
["Blessing: Eagle/Shark (WIP)"] = {
1243227,
},
["Blessing: Eagle/Giant (WIP)"] = {
1243228,
},
["Blessing: Lynx/Pangolin (WIP)"] = {
1243230,
},
["Blessing: Lynx/Capybara (WIP)"] = {
1243231,
},
["Blessing: Lynx/Threshadon (WIP)"] = {
1243232,
},
["Blessing: Lynx/Snapdragon (WIP)"] = {
1243233,
},
["Blessing: Lynx/Mammoth (WIP)"] = {
1243234,
},
["Blessing: Lynx/Spider (WIP)"] = {
1243235,
},
["Blessing: Lynx/Rat (WIP)"] = {
1243236,
},
["Blessing: Lynx/Shark (WIP)"] = {
1243238,
},
["Blessing: Lynx/Giant (WIP)"] = {
1243239,
},
["Blessing: Dragonhawk/Pangolin (WIP)"] = {
1243240,
},
["Blessing: Dragonhawk/Capybara (WIP)"] = {
1243241,
},
["Blessing: Dragonhawk/Threshadon (WIP)"] = {
1243243,
},
["Blessing: Dragonhawk/Snapdragon (WIP)"] = {
1243244,
},
["Blessing: Dragonhawk/Mammoth (WIP)"] = {
1243245,
},
["Blessing: Dragonhawk/Spider (WIP)"] = {
1243246,
},
["Blessing: Dragonhawk/Rat (WIP)"] = {
1243247,
},
["Blessing: Dragonhawk/Shark (WIP)"] = {
1243248,
},
["Blessing: Dragonhawk/Giant (WIP)"] = {
1243249,
},
["Blessing: Bear/Pangolin (WIP)"] = {
1243252,
},
["Blessing: Bear/Capybara (WIP)"] = {
1243253,
},
["Blessing: Bear/Threshadon (WIP)"] = {
1243254,
},
["Blessing: Bear/Snapdragon (WIP)"] = {
1243255,
},
["Blessing: Bear/Giant (WIP)"] = {
1243256,
},
["Blessing: Bear/Shark (WIP)"] = {
1243257,
},
["Lightbloom Seekers"] = {
1243258,
1243260,
1243261,
},
["Blessing: Bear/Mammoth (WIP)"] = {
1243259,
},
["Blessing: Bear/Spider (WIP)"] = {
1243262,
},
["Blessing: Bear/Rat (WIP)"] = {
1243263,
},
["Sling Filth"] = {
1243267,
},
["Survey Area"] = {
1243271,
},
["Sling Scraps"] = {
1243275,
},
["Ysera Corrupted (DNT)"] = {
1243276,
},
["Ysera Death  (DNT)"] = {
1243277,
},
["Ysera Rebirth  (DNT)"] = {
1243278,
},
["Vereesa is Near (Clean Up)"] = {
1243279,
},
["Unstable Entropy"] = {
1243282,
},
["[DNT] Collect"] = {
1243303,
},
["Nullstorm Blast"] = {
1243304,
1243305,
},
["Bombing Run ClientScene"] = {
1243313,
},
["Immortal Flame"] = {
1243320,
},
["Aethas is Near"] = {
1243321,
1243324,
},
["K'aresh Intro"] = {
1243322,
},
["Aethas is Near (Clean Up)"] = {
1243325,
},
["[DNT] Z1 Quest Accept"] = {
1243331,
},
["[DNT] Z4 Quest Accept"] = {
1243332,
},
["Void Manifestation"] = {
1243333,
1243591,
},
["[DNT] The Silversun Compact - Completed"] = {
1243334,
},
["Silversun Compact"] = {
1243335,
},
["Void Suffusion"] = {
1243336,
1258534,
1264038,
},
["Zo'ya"] = {
1243337,
},
["[DNT] Torment Dragonhawk"] = {
1243341,
},
["Torment of the Light"] = {
1243342,
1254235,
},
["Unfazed Diver"] = {
1243343,
},
["Veilbreak Buffet"] = {
1243346,
1243347,
1243508,
1250171,
1250173,
},
["Take Off"] = {
1243349,
},
["Floral Phenomena"] = {
1243352,
},
["Collect Dwarven District Banner"] = {
1243353,
},
["Collect Grummle Sleeping Bag"] = {
1243354,
},
["Collect Tusked Candleholder"] = {
1243355,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_Basket01.m2"] = {
1243357,
1262125,
},
["Collect [DNT] [AUTOGEN] 11WE_WildElves_Storage_HangingBasket01.m2"] = {
1243358,
1262126,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Furniture_Stool01.m2"] = {
1243359,
},
["Collect Grand Elven Wall Curtain"] = {
1243360,
},
["Collect Murder Row Wine Decanter"] = {
1243361,
},
["Collect Self-Pouring Thalassian Sunwine"] = {
1243362,
},
["[DNT] Solentino go home"] = {
1243363,
},
["[DNT] Phase Lost Creeper"] = {
1243364,
},
["Trash Hacking I"] = {
1243365,
},
["Trash Hacking II"] = {
1243366,
},
["Trash Hacking III"] = {
1243367,
},
["[DNT] Excite Crowd Location Marker"] = {
1243378,
},
["[DNT] Targeting Trigger"] = {
1243382,
},
["Mulch!"] = {
1243383,
1243384,
1243385,
},
["Previs Area Trigger"] = {
1243390,
},
["[DNT] Update Phase Delay"] = {
1243395,
},
["(DNT) Start Conversation"] = {
1243398,
1243547,
1247527,
1251802,
},
["Spying on Shadowlord Vesheen"] = {
1243399,
},
["[DNT] Ethereal Challenge Room - Initialization"] = {
1243401,
1252804,
},
["Echoing Fury"] = {
1243405,
1243408,
1243447,
1255485,
1261976,
1262063,
1265855,
},
["Skip to Phase 02"] = {
1243406,
},
["Devouring Lunge"] = {
1243409,
1243470,
1243473,
},
["Skip to Phase 03"] = {
1243410,
},
["Warplance Strike"] = {
1243411,
},
["Skip to Final Phase"] = {
1243420,
},
["Collect Gnomish Steam-Powered Bed"] = {
1243422,
},
["Collect Gnomish Sprocket Table"] = {
1243423,
},
["Collect Double-Sprocket Table"] = {
1243424,
},
["Collect Caramel Mint Noodle Dish"] = {
1243425,
},
["Collect Elegant Dracthyr's Tea Cup"] = {
1243426,
},
["Collect Decorative Cinder Honeypot"] = {
1243427,
},
["Collect Dornic Sliced Mineloaf"] = {
1243428,
},
["Collect Earthen Hospitality Cheese-Like Brick"] = {
1243429,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Food_CheeseBoard01.m2 - DO NOT USE - duplicate"] = {
1243430,
},
["Collect Elegant Pillow Roll"] = {
1243431,
},
["Phase-Port"] = {
1243432,
1243437,
1243438,
1243439,
1243441,
1243442,
1243444,
1243445,
1250106,
},
["Orb Mastery"] = {
1243435,
1272960,
},
["Page Blast"] = {
1243443,
1243446,
},
["Oath of Vengeance"] = {
1243448,
},
["Void Convergence"] = {
1243453,
1247738,
1252112,
1270009,
1270263,
},
["Savage Whirl"] = {
1243462,
1243464,
1243782,
},
["Suiting Up"] = {
1243463,
},
["[DNT] Piloting Warframe Creature - Maintain"] = {
1243465,
},
["[DNT] Piloting Warframe Creature - Summon"] = {
1243466,
},
["Riding the Warframe"] = {
1243467,
},
["Decapitatoad"] = {
1243471,
},
["[DNT] Jump Charge Into Arena"] = {
1243472,
1243475,
1243523,
1243524,
},
["Periodic Slow [DNT]"] = {
1243476,
},
["Slow Trigger [DNT]"] = {
1243477,
},
["Cancel Vehicle and Clientscene Auras [DNT]"] = {
1243481,
},
["Hunt the Weak"] = {
1243482,
1243483,
1249998,
1249999,
},
["Flame Douse"] = {
1243486,
},
["Khadgar's Technique"] = {
1243492,
},
["Steady Hands"] = {
1243494,
1249432,
},
["LSH Test Heal Absorb"] = {
1243499,
},
["Mash Potatoad"] = {
1243501,
1243521,
},
["Aegwynn's Technique"] = {
1243507,
},
["Terminal Charge"] = {
1243536,
1243541,
1243546,
1243614,
},
["Overflowing Insight"] = {
1243542,
},
["The Silversun Compact - Clean Up"] = {
1243543,
},
["[DNT] Jump Charge Into Arena - Knockback"] = {
1243555,
1243558,
},
["Searing Mountain"] = {
1243556,
1243566,
1243567,
},
["Overwhelming Onslaught"] = {
1243569,
1243585,
1243590,
1243607,
1243608,
1266160,
1285586,
1285588,
1297792,
1297793,
1297794,
1297795,
1298551,
},
["Reverse Gravity"] = {
1243571,
1243577,
1243580,
1243581,
},
["Dusk Grimlynx"] = {
1243582,
},
["Void-Forged Overseer"] = {
1243589,
},
["Fierce Grimlynx"] = {
1243593,
},
["Rootstalker Grimlynx"] = {
1243597,
},
["Ivory Grimlynx"] = {
1243598,
},
["Airborne"] = {
1243609,
1243617,
1243621,
1243662,
1243665,
1243666,
1243670,
},
["Widget Test"] = {
1243626,
},
["Mindblast Barrage"] = {
1243639,
1243642,
},
["Collect Grummle Bedroll"] = {
1243650,
},
["Collect Tall Sturdy Wooden Chair"] = {
1243651,
},
["(DNT) NPC Ride Vehicle"] = {
1243652,
},
["Deft Strikes"] = {
1243658,
},
["Resonant Voice"] = {
1243660,
},
["Trigger Visual [DNT]"] = {
1243661,
},
["Echo Charging FX [DNT]"] = {
1243664,
},
["Lingering Curse"] = {
1243673,
1243674,
},
["Head Hunting: The Soul Hunters"] = {
1243675,
},
["Head Hunting: Nexus-King Salhadaar"] = {
1243676,
},
["Head Hunting: Forgeweaver Araz"] = {
1243677,
},
["Head Hunting: Horrors of the Forge"] = {
1243678,
},
["Head Hunting: Dimensius, the All-Devouring"] = {
1243679,
},
["Triumphant Satchel of Champion Dawncrests"] = {
1243680,
},
["Celebratory Pack of Hero Dawncrests"] = {
1243682,
},
["Glorious Cluster of Myth Dawncrests"] = {
1243683,
},
["Head Hunting: Loom'ithar"] = {
1243684,
},
["Pouch of Veteran Dawncrests"] = {
1243685,
1272085,
},
["Satchel of Champion Dawncrests"] = {
1243686,
},
["Pack of Hero Dawncrests"] = {
1243687,
},
["Shattered Space"] = {
1243689,
1243690,
1243692,
1243693,
1243694,
},
["Spatial Fragment"] = {
1243695,
1243696,
1243697,
1243698,
1243699,
},
["Antimatter"] = {
1243700,
1243701,
1243702,
1243703,
1243704,
1250051,
},
["Aegis Breaking"] = {
1243707,
},
["[DNT] Jump Charge - Kicked"] = {
1243708,
1248024,
},
["Arcanist's Potion"] = {
1243710,
1266554,
1326902,
1326922,
1329662,
},
["Barricade"] = {
1243715,
1301577,
1301578,
1301579,
1301580,
1301582,
1301583,
1301584,
1301585,
},
["<DNT> Despawn Target"] = {
1243716,
},
["Unstable Spores"] = {
1243725,
1243727,
1244177,
1245336,
1245337,
1245383,
},
["Spore-nado"] = {
1243728,
1243737,
},
["Light Dart"] = {
1243733,
},
["Title: Definitely Not a Cultist"] = {
1243738,
},
["Interrupting Tremor"] = {
1243743,
},
["Permanent Feign Death (Desaturate, Void Dissolve)"] = {
1243745,
},
["Icy Slick"] = {
1243751,
1243752,
},
["Ravenous Abyss"] = {
1243753,
1243766,
1243795,
1243825,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging01_Off_blue.m2 - DO NOT USE - no off li"] = {
1243756,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging02_Off_blue.m2 - DO NOT USE - no off li"] = {
1243757,
},
["[DNT] [AUTOGEN] Collect 12BE_BloodElf_Lighting_LanternHanging03_Off_blue.m2 - DO NOT USE - no off li"] = {
1243758,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging03_blue.m2"] = {
1243759,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging02_blue.m2"] = {
1243760,
},
["Collect Hanging Mana Brazier"] = {
1243761,
},
["Sight of Halazzi"] = {
1243762,
1243764,
},
["Spore Seekers"] = {
1243763,
},
["[DNT] Argus Campaign Skip"] = {
1243767,
},
["Small Test Memento"] = {
1243778,
},
["Gnomish Fence"] = {
1243780,
},
["Gnomish Fencepost"] = {
1243783,
},
["12.0 Delves - DevouringHost01 - V01 - On Scenario Step 5 (Hufton)"] = {
1243785,
},
["[DNT] Animkit Safety (moving cancels)"] = {
1243786,
},
["Mechanical Gnomish Lamppost"] = {
1243788,
},
["Perpetual Motion Crate"] = {
1243793,
},
["Mechagon Armory Rack"] = {
1243801,
},
["Mechagnome Sustenance Distributor"] = {
1243803,
},
["Pollen of Reinvigoration"] = {
1243806,
},
["Frantic Frenzy"] = {
1243807,
1243995,
1243996,
1244004,
1244023,
1244079,
1278969,
},
["Bathing in the Waters of Har'kuai"] = {
1243809,
},
["Screams of Anguish"] = {
1243811,
1243813,
1243819,
1255898,
},
["Leave Warframe"] = {
1243816,
},
["Azhiccaran Parapodia"] = {
1243818,
},
["Speak with Halazzi"] = {
1243826,
1243827,
},
["Azhiccaran Mite"] = {
1243828,
1243839,
1243849,
},
["(DNT) Kill Credit: Boat Destroyed (MA)"] = {
1243834,
},
["Mite-y Feast"] = {
1243843,
},
["Building Bonfire"] = {
1243855,
},
["Aggro Boss [DNT]"] = {
1243858,
},
["Immune to Daze [DNT]"] = {
1243865,
},
["Voidlight Rupture"] = {
1243866,
},
["Battle Fervor"] = {
1243871,
1246780,
1295735,
},
["Void Harvest"] = {
1243873,
1243874,
1243887,
1243901,
1243904,
1243910,
1243911,
1243912,
1243915,
1245002,
},
["Ranger-General's Call"] = {
1243876,
1258545,
},
["[DNT] TEMP!!! visuals"] = {
1243877,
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
["Energy Orb Suppression"] = {
1243882,
},
["Necrotic Hexweave"] = {
1243883,
},
["[DNT] H loop 1 pre"] = {
1243885,
},
["[DNT] H loop 2 pre"] = {
1243890,
},
["[DNT] H loop 3 pre"] = {
1243893,
},
["[DNT] H loop 4 pre"] = {
1243894,
},
["Fetid Quillstorm"] = {
1243900,
1249474,
1249475,
1256157,
1256247,
},
["Azerothian Power"] = {
1243903,
1246714,
1246739,
},
["Large Test Memento"] = {
1243906,
},
["Smashing Frenzy Target"] = {
1243914,
1243918,
1243921,
1281856,
1281857,
1295278,
},
["Void Invasion Weather"] = {
1243923,
},
["Draught of Power"] = {
1243926,
},
["Collect Zangarshroom Patch"] = {
1243930,
},
["Collect Arched Wooden Bench"] = {
1243932,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Spool01.m2"] = {
1243934,
},
["[DNT] Rowdy Crowd - Periodic"] = {
1243950,
},
["[DNT] Rowdy Crowd - Missile"] = {
1243951,
},
["[DNT] Intro Conversation"] = {
1243952,
1243953,
},
["[DNT] Conversation Blocker"] = {
1243955,
},
["Dastardly Rotstalk"] = {
1243961,
},
["Radiant Sunder"] = {
1243963,
1243967,
},
["Dipping the Quill"] = {
1243971,
},
["Void-touched Drums"] = {
1243972,
},
["Apply Forest Hunter's Armor Kit"] = {
1243975,
1243976,
},
["Apply Thalassian Scout Armor Kit"] = {
1243977,
1243978,
},
["Apply Blood Knight's Armor Kit"] = {
1243979,
1243980,
},
["Radiant Fissure"] = {
1243987,
},
["Blinding Fissure"] = {
1243988,
},
["Flicker Clone Mirror Image"] = {
1243990,
},
["Inspired Writer's Quill"] = {
1243994,
},
["Arcane Singularity"] = {
1244001,
},
["Murder Row Materials"] = {
1244005,
1259297,
},
["Shadowguard's Twisted Harvester"] = {
1244007,
1246543,
1246544,
1246545,
1246868,
},
["Chaotic Nethergate"] = {
1244008,
1246637,
1246649,
1246837,
1246851,
},
["Recharge Time"] = {
1244009,
},
["Completion [DNT]"] = {
1244010,
},
["Target Accept Shared [DNT]"] = {
1244011,
},
["K'areshi Supply Crate"] = {
1244013,
},
["Tazavesh, the Veiled Market, Hard Mode"] = {
1244018,
},
["Undying Embers"] = {
1244019,
1244022,
1272405,
},
["[DNT] Raid Warning - It Could Be Anything"] = {
1244020,
},
["Root Warden's Regalia"] = {
1244021,
},
["Improved Conjuration"] = {
1244025,
},
["Woven Fate"] = {
1244029,
1244057,
},
["Spatial Manipulation"] = {
1244031,
},
["Crate Carry"] = {
1244032,
1244040,
},
["12.0 Delves - DevouringHost01 - V02 - Intro NPC: Spawn Spell (Hufton)"] = {
1244035,
},
["Flicker Clone"] = {
1244038,
1244046,
1244050,
},
["Broker Supply Crate"] = {
1244065,
},
["Eilixir Sample Tray"] = {
1244067,
},
["Dockmaster's Manifest"] = {
1244068,
},
["Improved Ice Barrier"] = {
1244069,
},
["Searing Sunlight"] = {
1244070,
},
["Tazaveshi Customs Lamp"] = {
1244071,
},
["Smuggled Contraband"] = {
1244073,
},
["Cartel Xy Quandrix"] = {
1244074,
},
["Locus Console"] = {
1244076,
},
["Rolling Shockwave"] = {
1244077,
},
["Model Eco-Dome"] = {
1244081,
},
["Handheld Energy Cage"] = {
1244082,
},
["K'areshi Energy Vase"] = {
1244083,
},
["K'areshi Runic Missive"] = {
1244084,
},
["Ethereal Stall"] = {
1244085,
1248030,
},
["Time Walk"] = {
1244087,
},
["Interpose"] = {
1244088,
1244091,
},
["[DNT] Ethereal Beam Crawler"] = {
1244089,
},
["Temporal Realignment"] = {
1244090,
1244092,
1244093,
},
["Overtuned K'areshi Goggles"] = {
1244099,
},
["Ink?"] = {
1244103,
},
["Collect Kafa Press"] = {
1244104,
},
["Charm of Aegwynn"] = {
1244105,
},
["Spinning Manasilk"] = {
1244106,
},
["Charm of Medivh"] = {
1244107,
},
["Glacial Bulwark"] = {
1244110,
},
["[DNT] Magic Paintbrush 1"] = {
1244111,
},
["Unseen Path of the Phase Stalker"] = {
1244113,
},
["Collect Tome of Shadowforge Cunning"] = {
1244117,
},
["Collect Tome of Pandaren Wisdom"] = {
1244118,
},
["Collect Tome of Draenei Faith"] = {
1244119,
},
["Collect Scribe's Working Notes"] = {
1244120,
},
["Collect \"Welcoming Pantry\" Painting"] = {
1244121,
},
["Collect \"Fruit of the Arcan'dor\" Painting"] = {
1244122,
},
["Collect \"Raising Your Eyes\" Painting"] = {
1244123,
},
["Collect \"Healthy Conjuration\" Painting"] = {
1244124,
},
["Collect \"The Water Lilies\" Painting"] = {
1244125,
},
["Collect \"Broken Steps\" Painting"] = {
1244126,
},
["Collect \"Through the Portal\" Painting"] = {
1244127,
},
["Collect \"Smiling Suns\" Painting"] = {
1244128,
},
["Collect \"Shu'halo Perspective\" Painting"] = {
1244129,
},
["Collect \"Tidesage's Omen\" Painting"] = {
1244130,
},
["Collect \"Fate of All Life\" Painting"] = {
1244131,
},
["Collect Tome of Forsaken Resilience"] = {
1244132,
},
["Collect \"Tea and Sin\" Painting"] = {
1244133,
},
["Collect \"Light's Vengeance\" Painting"] = {
1244134,
},
["Collect Open Tome of the Dragon's Dedication"] = {
1244135,
},
["Collect Tome of the Lost Dragon"] = {
1244136,
},
["Collect Tome of Reliquary Insights"] = {
1244137,
},
["Collect Kaheti Scribe's Records"] = {
1244138,
},
["Collect Tome of Earthen Directives"] = {
1244139,
},
["Collect Wide Hide-Covered Bench"] = {
1244140,
},
["Collect Razorwind Wall Mirror"] = {
1244141,
},
["Collect Farmer's Water Trough"] = {
1244142,
},
["Collect Hay-Filled Sturdy Feeding Trough"] = {
1244143,
},
["Collect Carved Stone Bench"] = {
1244144,
},
["[DNT] [AUTOGEN] Collect Plush Cushioned Chair - DO NOT USE - new asset coming"] = {
1244145,
},
["Collect Sturdy Brazier"] = {
1244146,
},
["Collect Founder's Point Street Light"] = {
1244147,
},
["Collect Founder's Point Lamppost"] = {
1244148,
},
["Collect Sturdy Feeding Trough"] = {
1244149,
},
["Collect [DNT] Unlit Tusked Sconce - DO NOT USE"] = {
1244150,
},
["Collect Tusked Hanging Sconce"] = {
1244151,
},
["Collect Horned Banded Barrel"] = {
1244152,
},
["Collect Open Horned Banded Barrel"] = {
1244153,
},
["Collect Long Orgrimmar Bench"] = {
1244154,
},
["Collect Crude Banded Crate"] = {
1244155,
},
["Collect Open Crude Banded Crate"] = {
1244156,
},
["Play Movie (DNT)"] = {
1244159,
},
["Giant Eye"] = {
1244164,
1310469,
},
["Nexus Eruption"] = {
1244165,
1244170,
},
["Entropic Upheaval"] = {
1244171,
},
["Syncing Infinite Power"] = {
1244172,
},
["[DNT] Quest Completed"] = {
1244173,
},
["Research Promotion"] = {
1244174,
1248762,
1248763,
1248764,
},
["Guise of the Phase Diver"] = {
1244178,
},
["[DNT] Orange on Head"] = {
1244180,
},
["Kristy Test"] = {
1244185,
},
["Shadowtrade Mercenary"] = {
1244194,
1244195,
1244199,
1252800,
1252801,
1272902,
},
["Ensemble: Void's Binding Swimwear"] = {
1244197,
},
["Dimensius, the All-Devouring - Story Mode"] = {
1244202,
},
["[DNT] Invisible model"] = {
1244206,
},
["Ethereal Siege"] = {
1244208,
1247731,
},
["Fractured Spark of Starlight"] = {
1244210,
},
["Disguising"] = {
1244216,
1244219,
},
["Voidpurge"] = {
1244220,
},
["Dread Breath"] = {
1244221,
1244225,
1255595,
1255612,
1255979,
1257842,
1280242,
},
["Devourer's Edge"] = {
1244222,
},
["Chair Smack"] = {
1244227,
},
["Dark Ultimatum"] = {
1244229,
},
["Rolling Torment"] = {
1244235,
1244237,
1277769,
},
["[DNT] Magic Paint"] = {
1244242,
},
["Thunder-Ridged Elekk"] = {
1244247,
},
["Charge Through"] = {
1244249,
1244252,
1244265,
1244964,
},
["Arcane Siege Blast"] = {
1244251,
1244255,
},
["Deepfreeze Containment"] = {
1244257,
1244294,
},
["Cinder-Seared Elekk"] = {
1244259,
},
["Void-Razed Elekk"] = {
1244260,
},
["Legion-Forged Elekk"] = {
1244261,
},
["Pit of Ravening"] = {
1244262,
1244263,
},
["Xorothian Research"] = {
1244266,
},
["Stinging Bite"] = {
1244267,
},
["Summon Jade Monument"] = {
1244268,
},
["[DNT]Sigar Respawn"] = {
1244270,
},
["[DNT] Sync"] = {
1244273,
},
["Taunt Crowd"] = {
1244274,
},
["[DNT] In Ethereal Challenge Room"] = {
1244279,
},
["Arsenal: Ethereal Weaponry"] = {
1244280,
},
["Practiced Chaos"] = {
1244284,
},
["Chomp Controller"] = {
1244292,
},
["Sweet Suffering"] = {
1244295,
},
["Ride Skiff"] = {
1244304,
},
["Phase Conduit"] = {
1244306,
1250111,
},
["Torrential Energy"] = {
1244308,
1244309,
1244311,
1244313,
1290703,
1290704,
},
["Butler [DNT]"] = {
1244322,
},
["Overpowered Missiles"] = {
1244329,
1277009,
},
["Solar Current"] = {
1244333,
1260788,
},
["Kill Credit and Ping invis bunny wearing VFX aura [DNT]"] = {
1244342,
},
["Eternal Burns"] = {
1244344,
},
["Light Burn"] = {
1244345,
1244348,
},
["Colossal Throw"] = {
1244346,
1244366,
1252119,
1257835,
1259292,
1260733,
1261304,
},
["Cursed Gates"] = {
1244353,
1244501,
1244541,
},
["Shadowcurse Buffet"] = {
1244356,
1244357,
1244359,
},
["[DNT] Test Sound Water Nova Large"] = {
1244361,
},
["Collect Small Covered Wooden Table"] = {
1244372,
},
["Collect Small Sturdy Wooden Table"] = {
1244373,
},
["Pipe Test Repro"] = {
1244375,
},
["Nullzone"] = {
1244380,
1244390,
1244672,
},
["[DNT] Taunt Crowd - Ping"] = {
1244381,
},
["[DNT] Taunt Crowd - Override"] = {
1244382,
},
["[DNT] Taunt Crowd Circle"] = {
1244383,
},
["[DNT] Taunt Crowd - Aura Stack Credit"] = {
1244384,
},
["[DNT] Taunt Crowd - Aura Stack"] = {
1244385,
},
["[DNT] Taunt Crowd - Credit Event"] = {
1244386,
},
["Resonant Epoch Memento"] = {
1244387,
},
["Perfected Epoch Memento"] = {
1244388,
},
["[DNT] Digging - Enemy Spawn Warning"] = {
1244391,
},
["[DNT] Dig Bunny Aura"] = {
1244392,
},
["Chomp Enabler"] = {
1244393,
},
["Chomp Disabler"] = {
1244394,
},
["Threat Towards"] = {
1244395,
},
["[DNT] Arcane Right Hand"] = {
1244399,
},
["Ballista Bolt"] = {
1244400,
1244616,
1254318,
1254320,
1254322,
},
["Ballista Impact"] = {
1244401,
},
["Essence-Hunter's Eyeglass"] = {
1244402,
},
["Manaforged Aethercell"] = {
1244405,
1245397,
},
["Symbiotic Ethergauze"] = {
1244406,
1245429,
1245431,
},
["Incorporeal Essence-Gorger"] = {
1244410,
1247205,
1247207,
},
["Death's Dirge"] = {
1244412,
1249615,
1249618,
1249620,
1249663,
},
["Nullsnap"] = {
1244413,
},
["Twisted Mana Sprite"] = {
1244417,
1247081,
1247297,
1247500,
1247511,
},
["Overpowering Pulse"] = {
1244419,
},
["Student Spawn Spell"] = {
1244420,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool01.m2"] = {
1244422,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Spoon01.m2"] = {
1244423,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01.m2"] = {
1244424,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Barricade01_Destroyed.m2"] = {
1244425,
},
["Collect Mastercrafted Fungal Row Planter"] = {
1244426,
},
["Collect Sealed Fungal Jar"] = {
1244427,
},
["Collect Open Fungal Jar"] = {
1244428,
},
["Collect Elegant Seat Cushion"] = {
1244429,
},
["[DNT] Temp Lower Aggro Radius"] = {
1244430,
},
["Ensemble: Felrider's Azure Attire"] = {
1244438,
},
["Ensemble: Fashion of the Fanatic Felcyclist"] = {
1244440,
},
["Ensemble: Felreaver's Hellfire Attire"] = {
1244442,
},
["Ensemble: Felreaver's Arcane Attire"] = {
1244445,
},
["Shadowguard, to me!"] = {
1244448,
},
["eject (hufton)"] = {
1244450,
},
["Social Meter"] = {
1244454,
},
["Social Meter Drain [DNT]"] = {
1244457,
},
["Socially Drained"] = {
1244458,
},
["Improved Havoc"] = {
1244460,
},
["Invoke the Shadows"] = {
1244461,
1244462,
1244464,
1244465,
},
["12.0 Delves - DevouringHost01 - V02 - Pickup and Carry: Summon (Hufton)"] = {
1244466,
},
["Stormarion Core"] = {
1244467,
},
["The Shadows"] = {
1244472,
1250052,
1250943,
},
["Enter the Shadows"] = {
1244473,
1244477,
1244859,
},
["Panther's Guile"] = {
1244475,
1280316,
1280352,
},
["Noxious Spittle"] = {
1244478,
1301104,
},
["Eco-Dome Al'dani"] = {
1244479,
},
["Lizard Hands"] = {
1244480,
},
["A Dog-eared Book"] = {
1244481,
},
["Man'ari Erudition"] = {
1244490,
},
["Rage of Nature"] = {
1244494,
1244503,
1244507,
1244508,
1244560,
1245118,
1245143,
1245149,
},
["Forged Echo"] = {
1244502,
},
["Shifting Shadows"] = {
1244505,
1244509,
1244525,
1245003,
1247756,
},
["Mysterious Notebook"] = {
1244506,
},
["Multiversal Energy Dynamics and the Murmuration Paradox"] = {
1244512,
},
["Ba'key's Aromatic Broker Cookies Recipes"] = {
1244515,
},
["From Vengeance to Void"] = {
1244517,
},
["The Facets of K'aresh"] = {
1244518,
},
["Coins: An Oath We Exchange"] = {
1244520,
},
["I Have Become Void!"] = {
1244521,
},
["Portal to the Twilight Highlands"] = {
1244524,
},
["<DNT> Spawn"] = {
1244526,
},
["Blood Spattered"] = {
1244532,
},
["Bramble Fang"] = {
1244538,
},
["[DNT] Test Sound Water Bubbling Channel Beam"] = {
1244539,
},
["[DNT] Market Adds Ping"] = {
1244540,
1244542,
},
["Hunger for Battle"] = {
1244547,
1244550,
1244553,
},
["Offer Skyshards"] = {
1244548,
1244549,
1269912,
},
["Void Spittle"] = {
1244556,
},
["[DNT] Test Sound Water Channel Omni"] = {
1244558,
},
["[DNT] Become  Hostile"] = {
1244559,
},
["Void Innoculation"] = {
1244564,
},
["[DNT] Test Sound Water Channel Beam"] = {
1244568,
},
["Collect Mushan Dumpling Stack"] = {
1244573,
},
["Collect Small Orgrimmar Chair"] = {
1244574,
},
["Collect Drake Kebab Platter"] = {
1244575,
},
["Collect Roast Riverbeast Platter"] = {
1244576,
},
["Collect Valdrakken Blossomfruit Platter"] = {
1244577,
},
["Collect Bruffalon Rib Platter"] = {
1244579,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool02.m2"] = {
1244580,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks01.m2"] = {
1244581,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_KnickKnacks02.m2"] = {
1244582,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl01.m2"] = {
1244583,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Decor_Bowl02.m2"] = {
1244584,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Spear01.m2"] = {
1244585,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_Shield01.m2"] = {
1244586,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Defense_BlowGun01.m2"] = {
1244587,
},
["Collect Rustic Harandar Planter"] = {
1244588,
},
["Collect Luminous Rotshroom"] = {
1244589,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Brazier01_Unlit.m2"] = {
1244590,
},
["[DNT] Test Sound Water Bubbling Bolt Medium"] = {
1244593,
},
["Null bomb"] = {
1244594,
},
["Screeching Note"] = {
1244596,
},
["Promising Spores"] = {
1244614,
},
["Void Glass"] = {
1244617,
},
["Decimate!"] = {
1244620,
},
["Runic Fracture"] = {
1244623,
},
["Carefully Harvesting"] = {
1244624,
},
["Blooming Light"] = {
1244628,
},
["Sound Blast"] = {
1244630,
1244633,
1244634,
},
["[DNT] Test Sound Water Boiling State Medium"] = {
1244635,
},
["Radiant Seekers"] = {
1244660,
},
["[DNT] Test Sound Water Bubbling State Medium"] = {
1244669,
},
["Cosmetic - Petalwing Kidnap Child"] = {
1244670,
},
["Mount Saddled Hawkstrider"] = {
1244807,
},
["Malodorous Breath"] = {
1244834,
1258594,
},
["Victory Lap"] = {
1244862,
},
["Void Stabilizer"] = {
1244869,
},
["Void Mucus"] = {
1244870,
1244888,
},
["Lake of Fire"] = {
1244877,
1244885,
1244890,
1244918,
},
["Beacon of the Savior"] = {
1244878,
1244893,
1245367,
1245368,
1245369,
1270083,
1270102,
1280173,
},
["Graftshaper Tongs"] = {
1244880,
1277820,
},
["Graftshaper Hammer"] = {
1244881,
1277821,
},
["Graftshaper Chisel"] = {
1244884,
1277822,
},
["Ethereal Laurels"] = {
1244887,
},
["Warpstalker Call"] = {
1244892,
},
["Early Death Transition [DNT]"] = {
1244894,
1244898,
},
["Mote of Pure Void"] = {
1244895,
},
["<DNT> Scale Aura"] = {
1244899,
},
["Violent Smash!"] = {
1244901,
1277825,
},
["<DNT> Missile to Trigger scale"] = {
1244903,
},
["VO Testing"] = {
1244904,
},
["Runic Wound"] = {
1244906,
1244910,
},
["Runic Glaive"] = {
1244907,
1270858,
},
["Impaling Chisel"] = {
1244914,
1277824,
},
["Graftshaper's Rip"] = {
1244919,
1277823,
},
["Destructive Rapidity"] = {
1244928,
},
["Geologist Field Journal"] = {
1244930,
},
["Checklist of Minor Pleasures"] = {
1244932,
},
["Student Scarer"] = {
1244935,
},
["Reevaluate Quest [DNT]"] = {
1244937,
1244957,
1316611,
},
["Mote of Primal Energy"] = {
1244939,
},
["Mote of Light"] = {
1244940,
},
["Alythess's Ire"] = {
1244941,
1244947,
},
["Summon Shadra"] = {
1244946,
1244949,
1282655,
},
["Quiet Suicide [DNT]"] = {
1244950,
1244975,
},
["Collect Elegant Carved Door"] = {
1244954,
},
["Collect Elven Woodvine Trellis"] = {
1244955,
},
["Shadra [DNT]"] = {
1244961,
},
["[DNT] Luke Test AT Create"] = {
1244968,
},
["Anomaly Collector"] = {
1244969,
1244971,
1244973,
},
["Dreadmire Slam"] = {
1244974,
},
["Mark of Ruvaraad"] = {
1244977,
1244983,
1244990,
},
["Anomaly Missile"] = {
1244984,
1244995,
1245014,
},
["Dummy - Can Siphon [DNT]"] = {
1244987,
},
["Call for a Stormhammer"] = {
1244991,
},
["Collect Pandaren Signal Brazier"] = {
1245016,
},
["Collect Pandaren Scholar's Lectern"] = {
1245017,
},
["Collect Pandaren Scholar's Bookcase"] = {
1245019,
},
["Collect Jade Temple Incense Burner"] = {
1245020,
},
["Collect Gate of the Apexis"] = {
1245021,
},
["Collect Dalaran Pedestal"] = {
1245023,
},
["Collect MOTHER's Titanic Brazier"] = {
1245024,
},
["Farstrider's Guile"] = {
1245025,
},
["Collect N'Zoth's Captured Eye"] = {
1245026,
},
["Collect Lorewalker's Bookcase"] = {
1245027,
},
["Collect Pandaren Pantry"] = {
1245028,
},
["Dark Massacre"] = {
1245032,
1245033,
1245034,
1245035,
1245036,
1245037,
1245038,
1245039,
1245171,
1245203,
1246204,
1290002,
},
["Diseased Tentacles"] = {
1245044,
},
["[DNT] Despawn Sporbits"] = {
1245060,
},
["[DNT] Boss Whirlwind Cosmetic"] = {
1245061,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 5 yards [DNT]"] = {
1245065,
1285014,
},
["Relic 04 - Area Trigger - Manifestation Discordance - 2.5 yards [DNT]"] = {
1245066,
1285015,
},
["Manifestation Discordance"] = {
1245071,
},
["[DNT] Underwater Walking"] = {
1245082,
},
["Lingering Felgaze"] = {
1245090,
1245094,
1245116,
1245122,
1245163,
1245166,
1246913,
1246915,
},
["Paint Pool"] = {
1245091,
},
["Ethereal Boss"] = {
1245096,
1245097,
1245169,
},
["Cosmetic - Haranir Reading Scroll"] = {
1245098,
1277285,
},
["[DNT] Painter Green"] = {
1245099,
},
["[DNT] Painter Random Picker"] = {
1245100,
},
["[DNT] Painter Purple"] = {
1245101,
},
["[DNT] Painter Blue"] = {
1245105,
},
["Show Aura [DNT]"] = {
1245115,
},
["[DNT] Painter Yellow"] = {
1245121,
},
["[DNT] Painter Red"] = {
1245124,
},
["[DNT] Placement"] = {
1245125,
},
["[DNT] Painter Monotone"] = {
1245127,
},
["[DNT] Painter Orange"] = {
1245128,
},
["[DNT] Painter Black"] = {
1245129,
},
["[DNT] Ping Blooming Corpse"] = {
1245133,
},
["Improvised Arcane Device"] = {
1245134,
1245136,
1245137,
1283877,
1283899,
1284488,
},
["[DNT] Hey, Free Artifact Weapon!"] = {
1245139,
},
["[DNT] Entry Door - Spawn Visual"] = {
1245144,
},
["Mind-Fracturing Odium"] = {
1245148,
1245637,
1246378,
},
["Long Damage Visual Area Trigger"] = {
1245152,
1245170,
1245176,
1245179,
1245195,
1245196,
},
["Void Ravage"] = {
1245153,
1245155,
},
["Ky'veza's Grand Entrance"] = {
1245156,
},
["[DNT] Shell reward"] = {
1245159,
},
["Predatory Nature"] = {
1245173,
1245174,
1245178,
1245180,
},
["Darkmote"] = {
1245177,
1249847,
1249849,
1249850,
1250089,
1250102,
1250236,
1250246,
1250248,
1250755,
1250759,
1260614,
1260620,
1261052,
1261053,
1265760,
1266327,
},
["Burdensome Rot"] = {
1245181,
1271960,
},
["[DNT] Combat Keeper"] = {
1245182,
},
["[DNT] Reinforced Barrier"] = {
1245184,
},
["The Headless Horseman's Chilling Charger"] = {
1245197,
},
["The Headless Horseman's Ghoulish Charger"] = {
1245198,
},
["The Headless Horseman's Burning Charger"] = {
1245202,
},
["Carrying Cursed Effigies"] = {
1245204,
},
["The Headless Horseman's Hallowed Charger"] = {
1245205,
},
["[DNT] Bonus Collection - Player Choice"] = {
1245209,
},
["Collect Iron Dragonmaw Gate"] = {
1245211,
},
["Collect Pandaren Stone Post"] = {
1245212,
},
["Collect Pandaren Stone Lamppost"] = {
1245213,
},
["Collect Red Crane Kite"] = {
1245214,
},
["Collect Hanging Paper Lanterns"] = {
1245215,
},
["Collect Lucky Hanging Lantern"] = {
1245216,
},
["Collect Halfhill Cookpot"] = {
1245217,
},
["Collect Paw'don Well"] = {
1245218,
},
["Collect Lucky Traveler's Bench"] = {
1245220,
},
["Collect Jade Temple Dragon Fountain"] = {
1245221,
},
["Collect Stormstout Brew Keg"] = {
1245222,
},
["Collect Pandaren Meander Rug"] = {
1245223,
},
["[DNT] [AUTOGEN] Collect Kun-Lai Lacquered Rickshaw - do not use - new asset"] = {
1245224,
},
["Collect Kotmogu Pedestal"] = {
1245225,
},
["Collect Kotmogu Orb of Power"] = {
1245226,
},
["Collect Timeless Dumpling Cart"] = {
1245227,
},
["[DNT] [AUTOGEN] Collect Hanging Paper Lanterns - do not use - duplicate"] = {
1245228,
},
["Collect Alliance Dueling Flag"] = {
1245229,
},
["Collect Horde Dueling Flag"] = {
1245230,
},
["Collect Silverwing Sentinels Flag"] = {
1245231,
},
["Collect Warsong Outriders Flag"] = {
1245232,
},
["[DNT] [AUTOGEN] Collect Kyrian Spirit Healer - DO NOT USE - NPC tech not ready yet"] = {
1245233,
},
["Collect Earthcrawl Mine Cart"] = {
1245234,
},
["Collect Deephaul Crystal"] = {
1245235,
},
["Collect Deactivated K'areshi Warp Cannon"] = {
1245236,
},
["Collect Pandaren Fireplace"] = {
1245237,
},
["Collect Challenger's Dueling Flag"] = {
1245253,
},
["Collect Alliance Battlefield Banner"] = {
1245254,
},
["Collect Fortified Alliance Banner"] = {
1245255,
},
["Collect Horde Battlefield Banner"] = {
1245256,
},
["Collect Fortified Horde Banner"] = {
1245257,
},
["Collect Uncontested Battlefield Banner"] = {
1245258,
},
["Collect Netherstorm Battlefield Flag"] = {
1245259,
},
["Collect Berserker's Empowerment"] = {
1245260,
},
["Collect Enigmatic Purple Crystal"] = {
1245261,
},
["Collect Healer's Empowerment"] = {
1245262,
},
["Collect Runner's Empowerment"] = {
1245263,
},
["Collect Wise Pandaren's Bed"] = {
1245264,
},
["Collect Guardian's Empowerment"] = {
1245265,
},
["Collect Chaotic Empowerment"] = {
1245266,
},
["Collect Mysterious Empowerment"] = {
1245267,
},
["Collect Zangarmarsh Lamppost"] = {
1245268,
},
["Collect Small Zangarshroom Patch"] = {
1245269,
},
["Collect Sturdy Zangarshelf"] = {
1245270,
},
["Collect Orange Zangarmarsh Tree"] = {
1245272,
},
["Collect Glowing Zangarshroom Bowl"] = {
1245273,
},
["Collect Glowing Zangarshroom Cup"] = {
1245274,
},
["Collect Blue Zangarmarsh Tree"] = {
1245275,
},
["Collect Green Zangarmarsh Tree"] = {
1245276,
},
["Collect Purple Zangarmarsh Tree"] = {
1245277,
},
["Collect Withered Zangarmarsh Tree"] = {
1245278,
},
["Collect Glowing Withered Zangarmarsh Tree"] = {
1245279,
},
["Collect Pulsing Zangarshroom"] = {
1245281,
},
["[DNT] [AUTOGEN] Collect Orange Spore Light - endeavor canceled (inside only)"] = {
1245282,
},
["[DNT] [AUTOGEN] Collect Spore Light - endeavor canceled (inside only)"] = {
1245283,
},
["Collect Galactic Void-Scarred Banner"] = {
1245285,
},
["Viscous Venom"] = {
1245286,
},
["[DNT] Spawn LFR/N loop 1"] = {
1245293,
},
["[DNT] Spawn LFR/N loop 2"] = {
1245294,
},
["[DNT] Spawn LFR/N loop 3"] = {
1245295,
},
["[DNT] Spawn LFR/N loop 4"] = {
1245296,
},
["[DNT] LFR/N loop 1 pre"] = {
1245297,
},
["[DNT] LFR/N loop 2 pre"] = {
1245298,
},
["[DNT] LFR/N loop 3 pre"] = {
1245299,
},
["[DNT] LFR/N loop 4 pre"] = {
1245300,
},
["Overwhelming Oblivion"] = {
1245305,
1275058,
1275625,
},
["Long Damage Visual Area Trigger Mythic"] = {
1245307,
1245316,
1245317,
1245319,
},
["Focused Beam"] = {
1245308,
1245309,
1245310,
1245311,
1245312,
1245313,
1245314,
1245428,
1245434,
},
["Churning Waters"] = {
1245323,
1245328,
},
["Widget Activator"] = {
1245329,
1245331,
1245334,
1245335,
},
["Glorious Vindication"] = {
1245332,
1245339,
1245353,
},
["[DNT]Relocator Visual - Circle"] = {
1245349,
},
["[DNT]Relocator Visual - Square"] = {
1245350,
1245352,
},
["[DNT]Relocator Visual - Triangle"] = {
1245351,
},
["Vision of Sanctity"] = {
1245354,
},
["Adorned Northeron Gryphon"] = {
1245357,
},
["High Shaman's Aerie Gryphon"] = {
1245358,
},
["Cinder-Plumed Highland Gryphon"] = {
1245359,
},
["Emberwing Sky Guide"] = {
1245361,
},
["Primal Puncture"] = {
1245362,
},
["Challenging to a \"Spar\""] = {
1245366,
},
["Ornery Breezestrider"] = {
1245370,
},
["[DNT] Override Spells"] = {
1245373,
},
["Arcane Hunter"] = {
1245376,
},
["[DNT]Portal Teleport"] = {
1245379,
},
["[DNT]DespawnRelocators"] = {
1245380,
},
["Lightbloom Snare"] = {
1245387,
},
["Infernal Slash"] = {
1245388,
1245389,
},
["[DNT] Summon Petalwing"] = {
1245390,
},
["<DNT> Totem"] = {
1245399,
},
["Pipe Test Repro Copy 1"] = {
1245401,
},
["Pipe Test Repro Copy 2"] = {
1245403,
},
["Grow +30% [DNT]"] = {
1245407,
},
["Grow +60% [DNT]"] = {
1245408,
},
["Grow +90% [DNT]"] = {
1245409,
},
["Reverse Cast Ride Seat 1 (Kidnap Target String ID)"] = {
1245415,
},
["[DNT] Roamer Noise"] = {
1245419,
},
["Gloomfield"] = {
1245420,
1245421,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Summon (Hufton)"] = {
1245426,
1284476,
},
["[NYI] New Talent Pending"] = {
1245427,
},
["Spawn in VFX"] = {
1245432,
},
["[DNT] K'aresh Fox Noise"] = {
1245435,
},
["Trespassed"] = {
1245436,
},
["K'areshi Voidstone"] = {
1245440,
},
["[DNT] Flying Timer"] = {
1245441,
},
["[DNT] Perma Portal Visual"] = {
1245442,
},
["Ping Celestial Drifter"] = {
1245444,
1245445,
},
["Corrupted Devastation"] = {
1245446,
1245452,
1245462,
1245486,
1245541,
1272607,
1282856,
},
["<DNT> Summon Skeleton"] = {
1245448,
},
["(DNT) Knockback Self - Forward + Kill"] = {
1245449,
},
["Cull"] = {
1245453,
1245455,
},
["[PH] Shieldbloom"] = {
1245454,
},
["Blightspore Burst"] = {
1245456,
},
["[DNT] Holy Missile to Boss"] = {
1245457,
1245459,
},
["Move Cover Spell (DNT)"] = {
1245461,
},
["Move Forward 02 (DNT)"] = {
1245463,
},
["Move Forward03  (DNT)"] = {
1245464,
},
["Move Forward 04 (DNT)"] = {
1245465,
},
["Bomb Spore"] = {
1245466,
1245468,
1245665,
1248033,
1248057,
1248067,
1248068,
},
["Reaper's Toll"] = {
1245470,
1245523,
},
["[DNT] Boss Jump Charge"] = {
1245471,
},
["Hexed!"] = {
1245472,
},
["<DNT> Summon Totem"] = {
1245473,
1245475,
},
["Erus's Aggression"] = {
1245477,
1245561,
},
["Feculent Muck"] = {
1245482,
},
["12.0 Delves - DevouringHost01 - V03 - Delayed Cancel Aura P2 (Hufton)"] = {
1245487,
},
["Focusing Lens"] = {
1245490,
},
["Feral Roar"] = {
1245492,
1245505,
},
["Netherstream"] = {
1245498,
},
["Cosmetic - Alpha State 0% - W/Sound"] = {
1245501,
},
["Rising Sun Kick Check"] = {
1245502,
},
["Spinning Crane Kick Check"] = {
1245503,
},
["Blackout Kick Check"] = {
1245504,
},
["Tiger Palm Check"] = {
1245506,
},
["Wenalo's Haste Potion"] = {
1245507,
},
["Ilomai's Finesse Elixir"] = {
1245515,
},
["Nayeli's Critical Ointment"] = {
1245516,
},
["Scarlet Void Flyer"] = {
1245517,
},
["Lower Move (DNT)"] = {
1245518,
},
["Upper Move (DNT)"] = {
1245519,
},
["[DNT] Haranir Children Buffs - Pick One"] = {
1245520,
},
["Send Nayeli's Buff Event (DNT)"] = {
1245525,
},
["Send Shao'mal's Buff Event (DNT)"] = {
1245526,
},
["Send Ilomai's  Buff Event (DNT)"] = {
1245527,
},
["Send Wenalo's  Buff Event (DNT)"] = {
1245528,
},
["Periodic Tap List Ping (DNT)"] = {
1245532,
},
["[DNT] Culling Malganis Convo Trigger - Conversation"] = {
1245533,
},
["[DNT] Culling Malganis Convo Trigger"] = {
1245534,
},
["Fungal Mindrot"] = {
1245537,
},
["Move Right (DNT)"] = {
1245540,
},
["TIme to Move (DNT)"] = {
1245545,
},
["Reset Energy"] = {
1245546,
1292777,
},
["Move Aura (DNT)"] = {
1245547,
},
["Gloomtouched"] = {
1245554,
1283711,
1283712,
},
["[DNT] Boss Emerge"] = {
1245555,
},
["[DNT] Player Jump Charge"] = {
1245556,
1245557,
},
["[DNT] Pyrotechnic Bunny Aura"] = {
1245558,
},
["[DNT] Pyrotechnic Effect"] = {
1245560,
},
["Crystallized Memory"] = {
1245562,
1245566,
1245831,
1251835,
1251838,
1251839,
1251841,
1251842,
1251843,
1251844,
1251846,
1251848,
1251850,
},
["12.0 Delves - DevouringHost01 - V03 - Bomb: Spawn Spell (Hufton)"] = {
1245564,
},
["Ripping Talons"] = {
1245565,
},
["[dnt] Meat to Cauldron"] = {
1245571,
},
["Cancel Weapons"] = {
1245589,
},
["Torturous Extract"] = {
1245592,
1252451,
},
["[dnt] Signal Meat to Cauldron"] = {
1245600,
},
["Collect Nightborne Merchant's Stall"] = {
1245601,
},
["Collect Deluxe Suramar Sleeper"] = {
1245603,
},
["Astral Aurochs"] = {
1245604,
},
["Collect Suramar Library"] = {
1245605,
},
["Collect Nightborne Bench"] = {
1245606,
},
["Collect Arcwine Counter"] = {
1245607,
},
["Mana Salvo"] = {
1245611,
1245612,
1245615,
1245618,
},
["Kill Credit to Demon Creator (DNT)"] = {
1245620,
},
["Pigments of the Wind"] = {
1245621,
},
["Powder Pressure"] = {
1245629,
},
["Sanguithorn Gale"] = {
1245635,
},
["Mana Lily Gust"] = {
1245636,
},
["Power Manifested"] = {
1245640,
},
["Argent Winds"] = {
1245642,
},
["Arcane Insanity"] = {
1245643,
},
["Rakfang"] = {
1245645,
1245647,
1245652,
1264892,
1280355,
},
["[DNT] Fill Reliquary"] = {
1245648,
},
["Saddled Up!"] = {
1245649,
},
["Cancel Saddled Up [DNT]"] = {
1245650,
},
["Subdue Monstrosity"] = {
1245651,
},
["Collect Pandaren Lacquered Crate"] = {
1245655,
},
["Collect Serenity Peak Tent"] = {
1245656,
},
["Collect Shaohao Ceremonial Bell"] = {
1245657,
},
["Hunter's Momentum"] = {
1245658,
},
["Energy Regeneration"] = {
1245659,
1295303,
},
["Hawkstrider Vehicle - Ping Self and Summons [DNT]"] = {
1245661,
},
["Bomb Spores"] = {
1245662,
},
["Reverse Cast Taplist (DNT)"] = {
1245663,
},
["Regurgitate Kobold"] = {
1245667,
1245715,
},
["[Do not use]Soulweave Chrysalis"] = {
1245670,
},
["[Do not use][DNT]Machine go LT Mage"] = {
1245676,
},
["[DNT]time to spawn LT Mage"] = {
1245678,
},
["[DNT] Post-Wave Transition"] = {
1245679,
},
["Fractillus"] = {
1245688,
},
["[dnt] Mushrooms to Cauldron"] = {
1245691,
},
["Hungering Spores"] = {
1245696,
1245700,
1245702,
},
["Alnsight"] = {
1245698,
1264920,
1266686,
},
["Runestone Visual"] = {
1245699,
},
["[dnt] Signal Mushroom to Cauldron"] = {
1245701,
},
["Alnshroud"] = {
1245727,
1270820,
1276114,
},
["Corrupted Feathers"] = {
1245728,
1245771,
1263436,
1263442,
},
["[Do not use]Final Offering"] = {
1245730,
},
["[DNT] Unstoppable Charge"] = {
1245731,
},
["Clone [DNT]"] = {
1245733,
},
["[DNT]Multi-Interrupt Initial Teleportation"] = {
1245744,
},
["Approaching Exhaustion"] = {
1245745,
},
["Sludgy Flesh"] = {
1245746,
},
["Alndust Energy"] = {
1245748,
},
["Blightcap Bash"] = {
1245749,
},
["Singularity Lens"] = {
1245750,
},
["Play Client Scene (DNT)"] = {
1245755,
1245783,
},
["[DNT] In Reality"] = {
1245762,
},
["Bloody Command"] = {
1245767,
1245779,
},
["Bloody Debt"] = {
1245769,
},
["Blightroot Rupture"] = {
1245772,
1245780,
1245790,
1245791,
},
["Void Rot"] = {
1245773,
},
["Aspore's Fury"] = {
1245774,
},
["[DNT]Technique Enabling Aura"] = {
1245776,
},
["Shadowy Fingers [DNT]"] = {
1245777,
1268902,
},
["Echo of Predation"] = {
1245792,
1245794,
1245795,
1246140,
1284079,
},
["[DNT] Lucia Yanks Player"] = {
1245793,
1245849,
},
["[dnt] Snack to Ground"] = {
1245797,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Pillow01_Destroyed.m2"] = {
1245802,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_BeanBag01_Destroyed.m2"] = {
1245803,
},
["Ring Out"] = {
1245825,
1245826,
1247670,
},
["Cosmic Orb"] = {
1245829,
1245841,
1245851,
1255897,
},
["Generic: Camera Shake with Rumble Sound (Hufton)"] = {
1245833,
},
["[dnt] Snack to Player"] = {
1245836,
},
["Runestone Choice"] = {
1245837,
1245938,
1245939,
1245941,
1245943,
},
["[dnt] Summon Snack Emitter"] = {
1245838,
},
["[DNT] Moldering Fighter Explosion"] = {
1245840,
},
["Cannibalized Essence"] = {
1245842,
1245844,
1255546,
1280655,
},
["Crumbling Rubble"] = {
1245846,
},
["Zah'ran"] = {
1245850,
1272093,
1296394,
},
["[DNT] Cancel Aura + Clear Tracking Quest"] = {
1245853,
},
["Alndust Essence"] = {
1245857,
1245919,
1254839,
1254959,
1262694,
1263026,
},
["[DNT] Flag Bunny"] = {
1245862,
},
["[DNT[ Summon Manifestations"] = {
1245864,
1245886,
1245914,
1249525,
},
["Catch (Part 1)"] = {
1245865,
1303834,
},
["Catch (Part 2)"] = {
1245866,
},
["Orbiting Matter"] = {
1245874,
1245925,
1246001,
},
["Being Summoned"] = {
1245875,
},
["Catch Part 1 (Reverse Cast 2) (DNT)"] = {
1245878,
},
["Catch Part 2 (Reverse Cast 1) (DNT)"] = {
1245879,
},
["Ensemble: The Horseman's Chilling Collection"] = {
1245880,
},
["Minor Blessing of Halazzi"] = {
1245881,
},
["Minor Blessing of Jan'alai"] = {
1245884,
},
["Major Blessing of Halazzi"] = {
1245885,
},
["Solace"] = {
1245891,
1245923,
},
["Collect Nightborne Lantern"] = {
1245894,
},
["Collect Suramar Fencepost"] = {
1245895,
},
["Collect Suramar Sconce"] = {
1245896,
},
["Collect Shal'dorei Seat"] = {
1245897,
},
["Collect Large Traditional Shal'dorei Rug"] = {
1245898,
},
["Collect Ornate Suramar Table"] = {
1245899,
},
["Collect Covered Ornate Suramar Table"] = {
1245900,
},
["Collect Square Suramar Table"] = {
1245901,
},
["Collect Covered Square Suramar Table"] = {
1245902,
},
["Collect Covered Small Suramar Table"] = {
1245903,
},
["Collect Nightborne Jeweler's Table"] = {
1245904,
},
["Collect Traditional Shal'dorei Rug"] = {
1245905,
},
["Collect Circular Shal'dorei Rug"] = {
1245906,
},
["Collect Nightborne Wall Shelf"] = {
1245907,
},
["Collect Suramar Fence"] = {
1245908,
},
["Collect Suramar Containment Cell"] = {
1245909,
},
["Collect Suramar Street Light"] = {
1245910,
},
["Collect Suramar Storage Crate"] = {
1245912,
},
["Toss Skyshards"] = {
1245915,
},
["Nightbreaker's Power"] = {
1245916,
1254007,
},
["Teardown"] = {
1245922,
},
["Attunement Pod"] = {
1245927,
1245936,
1245942,
},
["Defeat"] = {
1245929,
},
["Play Air Battle Scene (DNT)"] = {
1245930,
},
["[DNT] Leap Timer"] = {
1245931,
},
["[dnt] Fidoficus Eats Snack"] = {
1245933,
},
["Act of Service"] = {
1245937,
},
["[DNT] Aln'sharan's Call"] = {
1245946,
},
["Limits Unbound"] = {
1245947,
},
["Ephemeral Blessing"] = {
1245950,
},
["Ride Kalgorg"] = {
1245953,
},
["[DNT] Loot Spore - Spawn Warning"] = {
1245966,
},
["[DNT] Change Research Preferences"] = {
1245970,
},
["Valiant Crusade"] = {
1245979,
1246042,
1246142,
},
["Explosive Spheres"] = {
1245980,
1245997,
1245999,
1246002,
},
["[DNT] NPC Ride Kalgorg"] = {
1245990,
},
["Dornic Mine and Cheese Platter"] = {
1245993,
},
["Earthen Hospitality Cheese-Like Brick"] = {
1245994,
},
["Dornic Sliced Mineloaf"] = {
1245995,
},
["Echoes"] = {
1245996,
},
["Fungal Fury"] = {
1245998,
},
["Unlocking Hidden Trove"] = {
1246003,
},
["Arcane Portal [DNT]"] = {
1246004,
},
["Follow the Echo [DNT]"] = {
1246005,
},
["Light Ember"] = {
1246008,
},
["Void Ember"] = {
1246009,
},
["[DNT] Kill Manifestations"] = {
1246013,
},
["[DNT] Inside House Interior"] = {
1246018,
},
["Losing Mass"] = {
1246020,
},
["Losing Power"] = {
1246021,
},
["Attuned Spillage"] = {
1246022,
},
["Shattered Spawn"] = {
1246025,
},
["Push Loot Farstrider Rec (DNT)"] = {
1246034,
},
["Ensemble: The Horseman's Ghoulish Collection"] = {
1246036,
},
["Festering Rend"] = {
1246038,
},
["Ensemble: The Horseman's Burning Collection"] = {
1246039,
},
["Ensemble: The Horseman's Hallowed Collection"] = {
1246041,
},
["Fuel Up"] = {
1246044,
1246048,
},
["Omega Fueled"] = {
1246053,
},
["Quintessence"] = {
1246056,
1246094,
1246463,
1260753,
1261182,
},
["Unicorn Storybook Missile [DNT]"] = {
1246057,
},
["[DNT]Trigger protect soul"] = {
1246058,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Bone"] = {
1246060,
},
["Command: Exercise Dominance"] = {
1246061,
1246164,
1246253,
},
["Abyssal Polearm"] = {
1246065,
1246068,
},
["Abyssal Bladestorm"] = {
1246066,
1246067,
},
["Collect Suramar Window"] = {
1246069,
},
["Collect Shal'dorei Open-Air Tent"] = {
1246070,
},
["[DNT] Moldering Fighter Aura"] = {
1246073,
},
["Collect Trueshot Skeletal Dragon Head"] = {
1246075,
},
["Crackuelin"] = {
1246076,
},
["Fury of Silvermoon"] = {
1246078,
1246079,
1246080,
},
["Push Loot Blood Knight Rec (DNT)"] = {
1246081,
},
["Delver's Headquarters"] = {
1246082,
1251977,
},
["Push Loot Magister Rec (DNT)"] = {
1246083,
},
["Triple Cast Rec Loot (DNT)"] = {
1246084,
},
["Crystal Fragment"] = {
1246085,
1246093,
1246095,
1246096,
1246097,
1246098,
},
["[DNT] Summon Chunks"] = {
1246090,
},
["Cosmetic - Void Teleport Away"] = {
1246091,
},
["Allegiance"] = {
1246099,
1247773,
},
["Portal Advert (DNT)"] = {
1246107,
1246109,
},
["Signal Vereesa"] = {
1246110,
},
["Cancel Extra Action Button [DNT]"] = {
1246111,
},
["Cleanup After Cutscene BSH [DNT]"] = {
1246114,
},
["Play Cutscene BSH [DNT]"] = {
1246115,
},
["The Echoless Flame"] = {
1246116,
1246220,
1246251,
1255177,
},
["Light's Admonishment"] = {
1246117,
1246121,
},
["Suramar Stasis"] = {
1246123,
},
["Shrieking Quartz"] = {
1246124,
},
["[DNT]Waystone Visual"] = {
1246125,
},
["Call of Ohn'ahra"] = {
1246126,
},
["[DNT] Call for Help"] = {
1246127,
},
["Call of the Bloom"] = {
1246128,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Talk & Talk (Hufton)"] = {
1246129,
},
["Shadow Clone Debuff"] = {
1246130,
},
["Call of Al'Akir"] = {
1246131,
},
["Rift Shroud"] = {
1246132,
},
["Flora Flourish"] = {
1246141,
},
["Touch of Oblivion"] = {
1246143,
1246145,
},
["Remove Binding"] = {
1246144,
},
["Thorn Armor"] = {
1246146,
1246147,
1260798,
1260799,
},
["Alndust Upheaval"] = {
1246149,
1246654,
1246827,
1246829,
1246831,
1262289,
1262303,
1262305,
1262410,
1262422,
1266835,
1268920,
1282001,
1282073,
1282074,
1282137,
},
["Healing Mist"] = {
1246150,
},
["Summon Za'hran"] = {
1246153,
1247674,
1247675,
1247676,
1247677,
1269552,
},
["Wildroot Weave"] = {
1246154,
1246156,
1246157,
1263711,
1263714,
1263720,
1263741,
1263759,
},
["Repossessed"] = {
1246159,
},
["Voidsurge"] = {
1246160,
1246161,
},
["Aura of Devotion"] = {
1246162,
1246165,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Elves"] = {
1246163,
},
["Smoldering Valor"] = {
1246166,
},
["Burning Effigies"] = {
1246170,
1246177,
1257901,
},
["[DNT] Lucia Kalgorg Beam"] = {
1246171,
},
["Entropic Unraveling"] = {
1246175,
1247907,
1254018,
1254019,
},
["Echo of Memory"] = {
1246176,
},
["Echo of Memory Maintain"] = {
1246178,
},
["Play Ship Cannons Scene (DNT)"] = {
1246180,
},
["Collect Pandaren Target Dummy"] = {
1246181,
},
["Mending Aura"] = {
1246184,
1246221,
},
["Flickergate Activated"] = {
1246187,
},
["Relic 04 - Attune to the Echoless Flame (CHANGE TO START MINI-GAME!) [DNT]"] = {
1246189,
},
["Cosmetic Belf Wine Glass"] = {
1246205,
},
["Brutal Snap"] = {
1246209,
},
["Burst of Wind"] = {
1246211,
},
["Root Lash"] = {
1246212,
},
["Frost Shatter"] = {
1246216,
},
["Mana Crackle"] = {
1246217,
},
["Sudden Dread"] = {
1246218,
},
["Umbral Burn"] = {
1246219,
},
["Rebounding Static"] = {
1246222,
},
["Wracking Whispers"] = {
1246223,
},
["Suffocating Storms"] = {
1246226,
},
["Barbed Vines"] = {
1246228,
},
["Harrowing Rime"] = {
1246232,
},
["Arcane Drain"] = {
1246233,
},
["Rotting Affliction"] = {
1246234,
},
["Smoldering Shade"] = {
1246235,
},
["Summoned Trapbot"] = {
1246236,
},
["Summoned Voidstalker"] = {
1246237,
},
["Summoned Creeper"] = {
1246238,
},
["Summoned War-Bear"] = {
1246239,
},
["Summoned Storm"] = {
1246240,
},
["Summoned Dragonhawk"] = {
1246241,
},
["Summoned Grovecrawler"] = {
1246242,
},
["Summoned Lightspawn"] = {
1246243,
},
["Summoned Voidwraith"] = {
1246244,
},
["Summoned Voidwalker"] = {
1246245,
},
["Summoned Ghoul"] = {
1246246,
},
["Summoned Manafiend"] = {
1246247,
},
["Summoned Drustleaper"] = {
1246248,
},
["Summoned Shadow"] = {
1246249,
},
["[dnt] Local 05 - Q02 - Extra action button aura - Critter"] = {
1246252,
},
["[DNT] Spawn H 3 loop"] = {
1246254,
},
["Collect Traditional Brewfest Stein"] = {
1246265,
},
["Collect Venthyr's Target Dummy"] = {
1246266,
},
["Collect Draconic Stone Table"] = {
1246267,
},
["Collect Pentagonal Stone Table"] = {
1246268,
},
["Collect Valdrakken Sconce"] = {
1246269,
},
["Collect Valdrakken Banded Barrel"] = {
1246270,
},
["Collect Valdrakken Storage Crate"] = {
1246271,
},
["Collect Long Valdrakken Storage Crate"] = {
1246272,
},
["Collect Valdrakken Fence"] = {
1246273,
},
["Collect Valdrakken Fencepost"] = {
1246274,
},
["Collect Verdant Valdrakken Vase"] = {
1246275,
},
["Collect Valdrakken Garden Fountain"] = {
1246276,
},
["Collect Thaldraszus Telescope"] = {
1246277,
},
["Collect Draconic Nesting Bed"] = {
1246278,
},
["Collect [DNT] Valdrakken Bookcase - DO NOT USE - newer asset in place"] = {
1246279,
},
["Collect Valdrakken Chandelier"] = {
1246280,
},
["Collect Studious Dracthyr's Tomes"] = {
1246281,
},
["Collect Literature of the Blue Dragonflight"] = {
1246282,
},
["Collect Literature of the Green Dragonflight"] = {
1246283,
},
["Collect Literature of the Red Dragonflight"] = {
1246284,
},
["Collect Draconic Circular Rug"] = {
1246285,
},
["Collect Non-Fatal One-Armed Bandit"] = {
1246286,
},
["[DNT] [AUTOGEN] Collect DuelingFlag_HousingProp.m2 - DO NOT USE - tester asset"] = {
1246287,
},
["Collect The Great Hoard"] = {
1246288,
},
["Collect Portal to Damnation"] = {
1246289,
},
["Ingredient A (Steel Ingot) Visuals"] = {
1246292,
},
["Ingredient B (Water) Visuals"] = {
1246293,
},
["Ingredient C (Phoenix Feather) Visuals"] = {
1246294,
},
["Ingredient D (Wyrmdust) Visuals"] = {
1246297,
},
["Shadow Bind"] = {
1246300,
},
["AI Advert - Endeavor - Mechagon -  Mechagnome Teleport"] = {
1246310,
},
["Push Action Set to Mechagnome Visitor"] = {
1246311,
},
["M3ddy, Pocket-Sized"] = {
1246312,
},
["Summon Mini-Medical Team"] = {
1246313,
},
["[dnt] Fear"] = {
1246314,
1277156,
},
["[dnt] Despawn (with Delay)"] = {
1246315,
},
["Medicalize"] = {
1246316,
1246319,
},
["Meddy Dialogue (DNT)"] = {
1246317,
},
["Mini-Medical Team"] = {
1246320,
1246321,
},
["Spotlight (Scaled to Creature)(50% Alpha)"] = {
1246322,
},
["Phase Cutter"] = {
1246323,
1246324,
1246328,
1247713,
},
["Phase Skimmer"] = {
1246325,
},
["Mortified!"] = {
1246326,
},
["First Vision Trigger"] = {
1246330,
},
["Second Vision"] = {
1246331,
1246449,
},
["Third Vision"] = {
1246332,
1246450,
},
["KC: Clues [DNT]"] = {
1246334,
},
["Summon Meddy"] = {
1246335,
},
["Pressed the Button"] = {
1246336,
},
["[DNT] 11.2.7 - Neighborhood - Intiaitive - Mechagon - Phase Aura - (JKM)"] = {
1246337,
},
["Horde Delve"] = {
1246340,
},
["Alliance Delve"] = {
1246341,
},
["Letting People Hide"] = {
1246342,
},
["Phaseblood Potion"] = {
1246344,
1246345,
1246346,
1248290,
1248291,
1248294,
1248303,
1248308,
},
["Voidlink"] = {
1246349,
1246350,
},
["Hunger from Beyond"] = {
1246357,
1248322,
},
["Galvanic Blast"] = {
1246359,
},
["Street Smart"] = {
1246366,
},
["[DNT]Disqualified Aura"] = {
1246368,
},
["Phase Hunt"] = {
1246369,
1246371,
},
["Morta'ka Contained"] = {
1246370,
},
["Awaken the Lightbloom"] = {
1246372,
1246382,
1246527,
1246559,
},
["Remnants of Conquest"] = {
1246374,
},
["Remnants of Entropy"] = {
1246375,
},
["Half-formed Blade"] = {
1246376,
1257506,
},
["Devourer's Heart"] = {
1246377,
},
["Listen for Bloodlust"] = {
1246381,
1246383,
1246465,
1246467,
},
["Seekers 01 (DNT)"] = {
1246420,
},
["Lightbloom Tainted"] = {
1246443,
},
["Update Interaction [DNT]"] = {
1246444,
},
["Null Reaction"] = {
1246446,
},
["First Vision"] = {
1246447,
},
["Seekers 02 (DNT)"] = {
1246451,
},
["Seekers 03 (DNT)"] = {
1246452,
},
["[dnt] Void Channeling / Precast"] = {
1246459,
1270676,
},
["Rift Slash"] = {
1246461,
1246462,
1258401,
},
["Bramble Blade"] = {
1246468,
1260787,
},
["[DNT] Remix Intro"] = {
1246470,
},
["[DNT] Apparatus Missile"] = {
1246471,
},
["Empyrean Authority"] = {
1246481,
},
["Sweeping Verdict"] = {
1246488,
},
["Arcanomatrix Sieve Sound Stalker"] = {
1246489,
1246511,
},
["Bramble Step"] = {
1246492,
},
["Cancel Holding Brew [DNT]"] = {
1246495,
1246498,
1246500,
1246501,
1246503,
1246504,
},
["Charge Straight Forward (DNT)"] = {
1246499,
},
["{DNT} Remove Extras"] = {
1246510,
},
["Ultimate Serenity"] = {
1246517,
1250548,
1250581,
},
["Root Awakening"] = {
1246518,
1246520,
},
["[DNT] Summon Cosmetics"] = {
1246519,
},
["Vehicle Casts: Saddled Up [DNT]"] = {
1246528,
},
["Vehicle Casts: Cancel Saddled Up [DNT]"] = {
1246529,
},
["Arcane Sigils"] = {
1246530,
1246531,
},
["[DNT]hit by soul orb"] = {
1246532,
},
["Entropic Unity"] = {
1246536,
1246537,
},
["[DNT]Ok to break the machine"] = {
1246538,
},
["Null Binding"] = {
1246541,
1246542,
},
["[DNT] Object Cosmetic"] = {
1246546,
1246548,
},
["Empyrean Zapper"] = {
1246552,
1246755,
},
["Tempered Soul"] = {
1246555,
},
["Spontaneous Immolation"] = {
1246556,
1292047,
},
["[DNT] Object Cosmetic - Destroyed"] = {
1246557,
},
["Scythe's Embrace"] = {
1246558,
},
["[ DNT]11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Area Aura"] = {
1246560,
},
["[DNT] 11.1.5 Repeatable Event - Dastardly Duos - Winner's Podium - Update Interactions"] = {
1246561,
},
["Duty Eternal"] = {
1246562,
},
["[DNT]Zo'phex Qualifying Aura"] = {
1246563,
},
["[DNT] Void Rift Audio"] = {
1246564,
},
["[DNT]Menagerie Qualifying Aura"] = {
1246567,
},
["[DNT]Mailroom Qualifying Aura"] = {
1246568,
},
["[DNT]Speakeasy Qualifying Aura"] = {
1246569,
},
["[DNT]Ninja Qualifying Aura"] = {
1246570,
},
["[DNT]Titan Qualifying Aura"] = {
1246571,
},
["[DNT]Pirate Dragon Qualifying Aura"] = {
1246572,
},
["[DNT] 12.1.7 GM3 - System - Arcanist"] = {
1246573,
},
["Mecha-Bomb"] = {
1246575,
1246722,
},
["Imploding Void"] = {
1246576,
1246723,
},
["Nalorakk's Roar"] = {
1246578,
1246725,
},
["Conductive Totem"] = {
1246579,
1246726,
},
["Heart-Seeking Arrows"] = {
1246581,
1246727,
},
["Binding Roots"] = {
1246582,
1246728,
},
["Eruption of Light"] = {
1246583,
1246729,
},
["Sudden Freeze"] = {
1246586,
1246732,
},
["Wild Mana"] = {
1246587,
1246733,
},
["Bursting Thorns"] = {
1246588,
1246734,
},
["[DNT]Empowered Broker Qualifying Aura"] = {
1246590,
},
["[DNT]Aura Checks"] = {
1246606,
},
["Concentrated Lightbeam"] = {
1246607,
1246751,
1253690,
1253694,
1276747,
1302809,
1302811,
},
["Master EAB Control [DNT]"] = {
1246608,
},
["Celestial Carver"] = {
1246610,
1246758,
},
["Arcanic Precision"] = {
1246611,
},
["Energy Splinter"] = {
1246612,
1246754,
},
["Verdant Command"] = {
1246617,
1246618,
1255371,
1255372,
1280661,
},
["Arsenal: Weathered Twilight 's Hammer Armaments"] = {
1246619,
},
["Caustic Phlegm"] = {
1246621,
1246653,
},
["Overloading Mana Siphon"] = {
1246622,
},
["[DNT] Control Bunny Clickable Box"] = {
1246623,
},
["Fury of the Forest"] = {
1246628,
1246629,
1246630,
},
["Kill Credit (DNT) - chose lie"] = {
1246631,
},
["[DNT] 12.1.7 GM3 - System - Outfitter"] = {
1246633,
},
["[DNT] 12.1.7 GM3 - System - Attributes"] = {
1246635,
},
["[DNT] 12.1.7 GM3 - System - Antiquarian"] = {
1246636,
},
["[DNT] Free Captive"] = {
1246638,
},
["Scrying Activation"] = {
1246639,
},
["Fireball [DNT]"] = {
1246640,
},
["Ingredient D Visuals"] = {
1246644,
},
["Ping Big Bloom [DNT]"] = {
1246647,
},
["[DNT] Overload Cage - Ping Bunny"] = {
1246648,
},
["Dream Burst - Periodic [DNT]"] = {
1246650,
},
["Affected"] = {
1246651,
},
["Yu'relen's Elixir"] = {
1246655,
},
["Healing Flask"] = {
1246659,
},
["Lightsap"] = {
1246660,
1246753,
},
["Rend [DNT]"] = {
1246662,
},
["Infected Pinions"] = {
1246666,
},
["Hammer of Justice [DNT]"] = {
1246667,
},
["Holding Letter [DNT]"] = {
1246668,
},
["Focus Potion"] = {
1246673,
1246702,
1293868,
},
["Sanguine Catalyst"] = {
1246674,
},
["Sorcerous Tincture"] = {
1246676,
},
["Savant's Potion"] = {
1246679,
1296729,
1331902,
},
["Effervescent Brew"] = {
1246688,
1251425,
},
["Energy Potion"] = {
1246707,
1319562,
1319597,
},
["Feared"] = {
1246711,
},
["[DNT]check stack of aura visual"] = {
1246712,
},
["Voted"] = {
1246718,
},
["[DNT] Create Flower"] = {
1246721,
},
["[DNT] Breath Facing"] = {
1246743,
},
["Persuade"] = {
1246748,
},
["Floating Teapot [DNT]"] = {
1246750,
},
["Mastery: Freeze and Shatter"] = {
1246752,
},
["Magic Shackle"] = {
1246756,
1246997,
1247000,
1247001,
},
["Arcane Precision"] = {
1246757,
},
["Residual Void"] = {
1246759,
},
["Measure Corruption"] = {
1246762,
},
["Fel Dampening Ward - Apply Shader Aura"] = {
1246766,
},
["Recently Tested"] = {
1246770,
},
["Corrupted!"] = {
1246771,
},
["[DNT]hit by soul orb(current target)"] = {
1246772,
},
["Shatterpulse"] = {
1246775,
1250008,
},
["Ghostflower Tea"] = {
1246776,
1247739,
},
["Collect Razorwind Storage Table"] = {
1246777,
},
["Azure Void Flyer"] = {
1246781,
},
["Ping Corrupted Creature [DNT]"] = {
1246782,
},
["Lightstrider Raiment"] = {
1246785,
},
["Stellar Core"] = {
1246787,
1246930,
},
["[DNT] Collecting - AICast"] = {
1246788,
},
["[DNT] Galvanic Rifle Override"] = {
1246790,
},
["[DNT] Sky Rift"] = {
1246794,
1247304,
1247308,
1247309,
1247310,
},
["[DNT] Captive Comsetic Aura"] = {
1246795,
},
["Temporal Tear"] = {
1246796,
},
["Lost in Time"] = {
1246797,
},
["[DNT] Infernal Spawn"] = {
1246800,
},
["Summoning Heka'tamos"] = {
1246808,
},
["Ritual Cosmetic"] = {
1246809,
1246812,
1246814,
},
["Drink Tea"] = {
1246810,
1249583,
1249586,
},
["Improved Shatter"] = {
1246811,
},
["Void Spore"] = {
1246813,
},
["The 1 Ring"] = {
1246815,
},
["Armoire of Invincibility"] = {
1246818,
},
["Searing Magma"] = {
1246821,
1246825,
},
["Journey's End (Season 3)"] = {
1246824,
},
["Knee Seeking Arrow"] = {
1246826,
1246833,
},
["[DNT] Unstable Mixture Ping"] = {
1246828,
},
["Withered Plant - Lasher"] = {
1246830,
},
["Shadowguard Sapper"] = {
1246835,
},
["Boots of Speedy Blinding"] = {
1246841,
1246844,
},
["Overload Arcane Barrier"] = {
1246843,
},
["[DNT] Arcane Barrier Cosmetic"] = {
1246846,
},
["[DNT]Energy"] = {
1246848,
},
["Blooming Brambles"] = {
1246849,
1246852,
},
["Deck of Several Things"] = {
1246850,
1246853,
1246854,
1246859,
},
["Fake Fixate"] = {
1246857,
1246880,
},
["Lightbloom's Essence"] = {
1246858,
1246866,
1247036,
1247160,
1308388,
},
["Martin Fury"] = {
1246861,
1246863,
},
["Void Elf Destroy Cannon [DNT]"] = {
1246864,
},
["Withered Plant Pulling"] = {
1246867,
},
["Akil'zon, Loa of Victory"] = {
1246869,
},
["[DNT]Relocator Cooldown Aura"] = {
1246873,
},
["Jug of Endless Mayonnaise"] = {
1246876,
1246879,
},
["Overwhelm Prey"] = {
1246877,
1266249,
},
["[DNT] Talent Tree - Creat Trait Config"] = {
1246878,
1252929,
},
["[DNT] Fixating"] = {
1246883,
},
["[DNT] Ping Ent"] = {
1246885,
},
["Enormous Roar [DNT]"] = {
1246886,
},
["Grief's Impact"] = {
1246887,
},
["Tenebrous Ren'dorei Armillary"] = {
1246889,
},
["Bejeweled Sin'dorei Lyre"] = {
1246891,
},
["Resplendent Highborne Statue"] = {
1246892,
},
["Replica Haranir Mural"] = {
1246893,
},
["Shining Sin'dorei Hourglass"] = {
1246894,
},
["Brilliant Phoenix Harp"] = {
1246895,
},
["[DNT] Summon Spores"] = {
1246896,
},
["[DNT] Spawn Infernal"] = {
1246897,
1246900,
},
["[DNT] Infernal Check"] = {
1246899,
1246901,
},
["Animated Sin'dorei Pick"] = {
1246902,
},
["Ren'dorei Postal Repository"] = {
1246903,
},
["Ensorcelled Broom"] = {
1246904,
},
["Font of Gleaming Water"] = {
1246905,
},
["Animated Sin'dorei Hammer"] = {
1246906,
},
["Spellbound Tome of Thalassian Magics"] = {
1246907,
},
["Rootflame Campfire"] = {
1246908,
},
["Self-Pouring Thalassian Sunwine"] = {
1246909,
},
["Radiant Mist"] = {
1246910,
},
["Cosmetic - Void Teleport In"] = {
1246911,
1266245,
1293822,
1296005,
1303931,
},
["Binding Hex"] = {
1246914,
},
["Chic Silvermoon Pillow"] = {
1246919,
},
["Fade from Black - Loaded Into Wandering Isle zone [DNT]"] = {
1246920,
},
["Infusion Pylons"] = {
1246921,
1246990,
1246991,
1246993,
1247637,
1247663,
1247664,
1247665,
1247672,
1247971,
1247972,
1250103,
1252185,
},
["Ensemble: Bronzebeard's Ceremonial Collection"] = {
1246924,
},
["Ensemble: The Speaker's Ceremonial Collection"] = {
1246928,
},
["Voidstrider Saddlebag"] = {
1246929,
},
["Halazzi, Loa of the Hunt"] = {
1246931,
},
["Jan'alai, Loa of Magic"] = {
1246932,
},
["Nalorakk, Loa of War"] = {
1246933,
},
["Kulzi, Loa of Medicine"] = {
1246934,
},
["Filo, Loa of Childhood"] = {
1246935,
},
["Pahk, Loa of the Depths"] = {
1246936,
},
["Embossed Sin'dorei Fur Rug"] = {
1246937,
},
["Leather-Bound Haranir Wall Shelf"] = {
1246938,
},
["Haranir Canopy Bed"] = {
1246939,
},
["Simple Haranir Table"] = {
1246940,
},
["Stitched Haranir Rug"] = {
1246941,
},
["Sturdy Haranir Chair"] = {
1246942,
},
["Plush Haranir Leather Pillow"] = {
1246943,
},
["Mot'amra, Loa of Pestilence"] = {
1246944,
},
["Arm Arcano Emitter"] = {
1246945,
},
["Ensemble: Wildhammer's Ceremonial Collection"] = {
1246946,
},
["Arcano Surge"] = {
1246947,
},
["Ensemble: Dark Iron's Ceremonial Collection"] = {
1246951,
},
["Blooming Bile"] = {
1246952,
1246953,
1260800,
1260801,
1285838,
1285883,
1285885,
1285892,
},
["Abysslick"] = {
1246955,
},
["Primal Echo"] = {
1246957,
},
["[DNT] Throw Missile"] = {
1246958,
},
["[DNT] Warp Stalker Catch"] = {
1246961,
1246964,
},
["Psychic Shroud"] = {
1246965,
1246968,
},
["Umbral Essentia"] = {
1246966,
},
["Collect Stormwind Footlocker"] = {
1246969,
},
["Collect Stormwind Large Wooden Table"] = {
1246970,
},
["Collect Stormwind Wooden Bench"] = {
1246971,
},
["Collect Stormwind Wooden Stool"] = {
1246972,
},
["Collect Stormwind Wooden Table"] = {
1246973,
},
["Collect Round-Top Boulder"] = {
1246974,
},
["Collect Flat Boulder"] = {
1246975,
},
["Collect Hilltop Boulder"] = {
1246976,
},
["Blindfolded"] = {
1246980,
},
["Poison Spear Volley"] = {
1246986,
1246987,
1247028,
1247030,
1253315,
1253326,
},
["[DNT] Rescue Bark - Ethereal"] = {
1247009,
},
["Harbinger of the End Times"] = {
1247010,
},
["[DNT] Rescue Bark - Void Elf"] = {
1247017,
},
["Merging Void"] = {
1247018,
},
["Called"] = {
1247019,
},
["[DNT] Bonfire - HWT"] = {
1247020,
},
["Excess Nova"] = {
1247029,
},
["Hauling Rope"] = {
1247034,
},
["Fluorescent Outburst"] = {
1247039,
},
["Astalor's Challenge"] = {
1247041,
1248063,
},
["12.0 Max - Q02a/Q02b - Quest Accept VO"] = {
1247042,
},
["Hyper Infusion"] = {
1247045,
},
["Void Siphoning"] = {
1247046,
},
["Fluorescent Shield"] = {
1247050,
},
["Lightbloom's Might"] = {
1247052,
},
["Frigid Focus"] = {
1247055,
},
["Shocking Tendrils"] = {
1247056,
1247057,
},
["Filleting"] = {
1247064,
},
["Translocator"] = {
1247065,
1247079,
},
["Collect Founder's Point Signpost"] = {
1247068,
},
["Collect Ornamental Kaldorei Glaive"] = {
1247069,
},
["Collect Grummle Kafa Refinery"] = {
1247070,
1262463,
},
["Collect Grummle Tent"] = {
1247071,
},
["Collect Stack of Kafa Mugs"] = {
1247072,
},
["Collect Kafa Creamer"] = {
1247073,
1262469,
},
["Collect Legerdemain Lounge Sign Board"] = {
1247074,
1262470,
},
["Collect Dalaran Kafa Table"] = {
1247075,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue02.m2"] = {
1247076,
},
["Shadow Jump"] = {
1247078,
1247115,
1247117,
},
["Stasis Pylon"] = {
1247083,
},
["Void Whirlwind"] = {
1247085,
},
["[DNT] Siphon Stave Trail - West"] = {
1247088,
},
["Cone of Frost"] = {
1247090,
},
["Shrouded in Shadows"] = {
1247091,
},
["[DNT] Siphon Stave Trail - Central"] = {
1247092,
},
["Technomancer's Gift"] = {
1247093,
},
["[DNT] Siphon Stave Trail - Eastern"] = {
1247096,
},
["Painting Mural"] = {
1247108,
},
["Cute?"] = {
1247128,
},
["Scary?"] = {
1247129,
},
["Efficient Prayers"] = {
1247131,
},
["Transformation Ritual"] = {
1247134,
},
["Root Dash Delivery!"] = {
1247135,
},
["Bend Roots to Ruilla's Will"] = {
1247148,
},
["Relic 06 - Wire Uncrossing Mini-Game 03 - Kill Credit to Player Only + Cancel Aura [DNT]"] = {
1247151,
},
["Player Aura"] = {
1247155,
1293467,
},
["Arcane Manifestation Death Cosmetic"] = {
1247158,
},
["Slaughter Prey"] = {
1247161,
1247191,
},
["Void Manifestation Death Cosmetic"] = {
1247162,
},
["[DNT] Outsiders Leave"] = {
1247165,
},
["Return Grief"] = {
1247167,
},
["Relic 06 - Area Trigger - Poison from Above [DNT]"] = {
1247172,
},
["[DNT]Cancel Root Dash Delivery Aura"] = {
1247173,
},
["Relic 06 - Poison from Above - Cancel Area Trigger Aura + Kill Credit with Label [DNT]"] = {
1247177,
},
["Spiritwell"] = {
1247178,
},
["[DNT] Hidden Altar - Door Visual"] = {
1247184,
},
["Rejuvenating Burned Lasher"] = {
1247185,
},
["Harrowing Arrow"] = {
1247196,
1247197,
},
["Soothing the Land"] = {
1247203,
},
["[DNT] Brew Tea"] = {
1247204,
},
["Fractal Claw"] = {
1247212,
1247213,
1247215,
},
["[DNT] Boss Channeling Visual - Wider Circle"] = {
1247222,
},
["[DNT] Siphon Stave Trail - Issam"] = {
1247223,
},
["[DNT] Om'taha to Player"] = {
1247225,
},
["[DNT] Sleeping"] = {
1247226,
},
["Dark Mojo Visual"] = {
1247228,
},
["[DNT] Bonfire - Horde"] = {
1247235,
},
["[DNT] Bonfire - Alliance"] = {
1247236,
},
["[DNT] Wastes Sparkle"] = {
1247250,
},
["Protected by Nature"] = {
1247255,
},
["[DND] Trading Post Activity - Credit"] = {
1247256,
},
["[DNT] Burning Writ-Weaver"] = {
1247257,
},
["[DNT] Goddess' Call"] = {
1247258,
},
["[DNT] Memorial Plaque"] = {
1247259,
},
["[DNT] Cancel All Barge Auras - Quest Abandon"] = {
1247260,
},
["[DNT] Bonfire - Goodbye"] = {
1247268,
},
["[DNT] Cancel All Barge Convos"] = {
1247269,
},
["Russula's Outreach"] = {
1247270,
},
["Root of the World"] = {
1247271,
},
["On'ohia's Call"] = {
1247272,
},
["[DNT] Bonfire - Silly"] = {
1247273,
},
["Sky's Hope"] = {
1247274,
},
["[DNT] Bonfire - Nothing"] = {
1247276,
},
["Purifying Beam"] = {
1247282,
},
["Timerunner's Mayhem"] = {
1247283,
},
["[DNT] Test Targeting"] = {
1247286,
},
["Hex Guard Cosmetic - Hex Mask 01"] = {
1247292,
},
["Hex Guard Cosmetic - Tiki  Mask 01"] = {
1247293,
},
["Hex Guard Cosmetic - Tiki  Mask 02"] = {
1247294,
},
["Drum of Renewed Bonds"] = {
1247311,
1247625,
1247626,
1247627,
1247628,
1247951,
1269166,
},
["Relic 06 - Accepting Guardianship 01 - Root + Client-Side Scene [DNT]"] = {
1247314,
},
["Relic 06 - Accepting Guardianship 02 - Kill Credit with Label to Player Only [DNT]"] = {
1247315,
},
["Collect Stormwind Keg Stand"] = {
1247323,
},
["Collect Westfall Woven Basket"] = {
1247324,
},
["Collect Stormwind Gazebo"] = {
1247325,
},
["Collect Stormwind Trellis and Basin"] = {
1247326,
},
["Collect Stormwind Arched Trellis"] = {
1247327,
},
["Collect Wooden Outhouse"] = {
1247328,
},
["Collect Kaldorei Scribe's Shelf"] = {
1247329,
},
["Collect Cookout Campfire"] = {
1247331,
},
["Collect Razorwind Succulent Palm"] = {
1247332,
},
["Collect Razorwind Fighting Cactus"] = {
1247333,
},
["Collect Razorwind Tumbleweed"] = {
1247334,
},
["Collect Razorwind Palm Tree"] = {
1247335,
},
["Collect Nagrand Blueberry Bush"] = {
1247336,
},
["Collect Barrens Hosta Bush"] = {
1247337,
},
["Collect Azsharan Firespear Tree"] = {
1247338,
},
["Collect Hardy Razorwind Grass Patch"] = {
1247339,
},
["Collect Flowering Durotar Cactus"] = {
1247340,
},
["Collect Razorwind Acacia Tree"] = {
1247341,
},
["Collect Elwynn Whitebrush"] = {
1247342,
},
["Collect Razorwind Gobtree"] = {
1247343,
},
["Collect Sunset Aster Flowers"] = {
1247344,
},
["Collect Pink Razorwind Paintbrush"] = {
1247345,
},
["Collect Gloomrose"] = {
1247346,
},
["Collect Duskberry Bush"] = {
1247347,
},
["Collect Duskwood Shadebrush"] = {
1247348,
},
["Collect Creeping Lattice Ivy"] = {
1247349,
},
["Collect Duskwood Sycamore Shrub"] = {
1247350,
},
["Collect Spiritbloom Flower"] = {
1247351,
},
["Collect Pink Gilnean Rose"] = {
1247352,
},
["Collect Silvermoon Sunrise Bush"] = {
1247353,
},
["Collect Founder's Point Blooming Grass Patch"] = {
1247354,
},
["Collect Autumn Leaf Pile"] = {
1247355,
},
["Collect Young Chestnut Tree"] = {
1247356,
},
["Collect Razorwind Flamebrush"] = {
1247357,
},
["Collect Draconic Memorial Stone"] = {
1247358,
},
["Collect Dragon's Grand Mirror"] = {
1247359,
},
["Collect Valdrakken Stone Stool"] = {
1247360,
},
["Collect Valdrakken Gilded Throne"] = {
1247361,
},
["Collect Elegant Dracthyr's Tea Set"] = {
1247362,
},
["Collect Dragon's Hoard Chest"] = {
1247363,
},
["Collect Valdrakken Market Tent"] = {
1247364,
},
["Collect Elven Wood Crate"] = {
1247365,
},
["Blackcore"] = {
1247370,
1247375,
},
["Chosen of Nalorakk"] = {
1247374,
1267088,
1282836,
},
["Volatile Totem"] = {
1247376,
1247516,
1309924,
1309925,
},
["Oozing Xylem"] = {
1247377,
1247644,
},
["Relic 06 - Root Path Client-Side Scenes [DNT]"] = {
1247380,
},
["Relic 06 - PC BattleRoar Animkit to Chase away Poison from Above [DNT]"] = {
1247388,
},
["Collect Stormwind Workbench"] = {
1247389,
},
["Collect Northshire Scribe's Desk"] = {
1247390,
},
["Collect Jewelcrafter's Tent"] = {
1247391,
},
["Collect Wooden Doghouse"] = {
1247392,
},
["Collect Alliance Soldier's Bed"] = {
1247393,
},
["Collect Stormwind Peddler's Cart"] = {
1247394,
},
["K'aresh World Quest"] = {
1247398,
},
["[DNT]So'leah Great Vault Credit Aura"] = {
1247399,
},
["Portal to Eversong Woods"] = {
1247406,
},
["Portal to Z2"] = {
1247407,
},
["Portal to Z3"] = {
1247408,
},
["Portal to Z4"] = {
1247409,
},
["Portal to Fun"] = {
1247410,
},
["Root Rot"] = {
1247411,
},
["[DNT] Brain Channel - Nature Beam"] = {
1247414,
},
["Weakened Prey"] = {
1247415,
},
["Red Veil, Ready Hand"] = {
1247421,
},
["Scorching Valor"] = {
1247422,
},
["Null Consumption"] = {
1247424,
},
["Cold Sharp Steel"] = {
1247492,
},
["Doomsayer Phase"] = {
1247502,
},
["Lightbloom Beam"] = {
1247513,
1260803,
1285894,
},
["Vile Root"] = {
1247517,
1259067,
},
["Summon Voidstalkers [DNT]"] = {
1247518,
},
["Explosive Combustion"] = {
1247522,
1247524,
},
["Chunky Soul Bits"] = {
1247523,
},
["Spherical Sorcery"] = {
1247525,
},
["[DNT] Rootways - Portal"] = {
1247530,
},
["[DNT] Rootway Burst - Portal"] = {
1247532,
},
["Soul Glutton"] = {
1247534,
},
["Lightbloom Burst"] = {
1247536,
},
["Demonic Instinct"] = {
1247538,
},
["Crystalline Refraction"] = {
1247544,
},
["Summon Voidstalkers - Portals [DNT]"] = {
1247545,
},
["Aggro Ping 50 [DNT]"] = {
1247546,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Void - Enabler"] = {
1247548,
},
["[DNT] 11.2.7 Sound - Housing - Ambience - Test - Flavor - Enabler"] = {
1247552,
},
["Renewed Critical Strike"] = {
1247568,
},
["Renewed Haste"] = {
1247569,
},
["Renewed Mastery"] = {
1247570,
},
["Renewed Versatility"] = {
1247571,
},
["Freeing Nadia"] = {
1247572,
},
["[DNT] Feed Tea"] = {
1247573,
},
["Akil'zon's Clarity"] = {
1247577,
1301768,
},
["Halazzi's Swiftness"] = {
1247578,
},
["Jan'alai's Warmth"] = {
1247579,
},
["Nalorakk's Resolve"] = {
1247580,
},
["Arcanomatrix Sound Descending"] = {
1247585,
},
["[DNT] Create Bonfire"] = {
1247595,
},
["[DNT]Telekinetic Onslaught Ping"] = {
1247600,
},
["[DNT]Desaturate"] = {
1247602,
1247604,
},
["[DNT] Freedom"] = {
1247603,
},
["Gravity Wave"] = {
1247611,
1247612,
1250836,
1250838,
},
["Equip Transmog Outfit"] = {
1247613,
1263886,
1283376,
},
["Channel: Cosmic Void Beam to Target Base [DNT]"] = {
1247614,
},
["[DNT] Launch Housing Tutorial - 01"] = {
1247620,
},
["[DNT] Launch Housing Tutorial Aura - 01"] = {
1247621,
},
["[DNT] Housing Tutorial Tour Cred"] = {
1247622,
},
["Shadra's Gift"] = {
1247624,
1248161,
},
["Star-in-a-Jar"] = {
1247632,
1247681,
},
["[DNT] [Do not use] UX test break all machine"] = {
1247633,
},
["Eternus' Trial: Sands of Time"] = {
1247636,
1247643,
},
["Bloom-Thorn Volley"] = {
1247641,
1260790,
},
["Adarus' Spare Blindfold"] = {
1247645,
1247656,
1247724,
},
["Summon Voidstalkers - Portal 1 [DNT]"] = {
1247647,
},
["Summon Voidstalkers - Portal 2 [DNT]"] = {
1247648,
},
["Summon Voidstalkers - Portals and Voidstalkers 1. Cover [DNT]"] = {
1247649,
1292528,
},
["Summon Voidstalker 1 [DNT]"] = {
1247650,
},
["Summon Voidstalker 2 [DNT]"] = {
1247652,
},
["[DNT] Capital City - Embassy"] = {
1247654,
},
["Collect Relaxing Goblin Beach Chair with Cup Gripper"] = {
1247660,
},
["Collect Amirdrassil Stool"] = {
1247661,
},
["Brewfest Bomber"] = {
1247662,
},
["Collect Lovely Elven Shelf"] = {
1247666,
},
["Lightspore Shot"] = {
1247669,
},
["I See... Absolutely Nothing"] = {
1247671,
},
["[DNT] Taunt Crowd - On Channel Interrupted"] = {
1247678,
},
["[DNT] [Do not use] UX test break 1 machine"] = {
1247682,
},
["Thornspike"] = {
1247685,
1247746,
},
["Artisanal Blink Trap"] = {
1247687,
1247690,
},
["Moldering"] = {
1247688,
},
["Protect and Heal Harandar"] = {
1247696,
},
["Scared Away"] = {
1247701,
},
["Moratari's Calculation"] = {
1247702,
1247705,
1247710,
},
["[DNT] Boss 2 Approach"] = {
1247703,
1247709,
1247711,
1247715,
},
["[DNT]Shadow soul Edge Glow"] = {
1247714,
},
["[DNT]Arcane soul Edge Glow"] = {
1247717,
},
["Clear Catch Up"] = {
1247718,
},
["Launch The War Within Catch Up"] = {
1247722,
1247723,
1247725,
1247726,
},
["[DNT] Unit Condition Vis Test - A"] = {
1247732,
},
["[DNT] Unit Condition Vis Test - B"] = {
1247733,
},
["Cute Vote [DNT]"] = {
1247735,
},
["Scary Vote [DNT]"] = {
1247737,
},
["Rimecaster"] = {
1247743,
},
["Inclement Weather"] = {
1247744,
},
["Ensemble: Void-Scarred Captain's Plate"] = {
1247748,
},
["Ensemble: Void-Scarred Striker's Battlegear"] = {
1247749,
},
["Ensemble: Void-Scarred Blade's Attire"] = {
1247750,
},
["Ensemble: Void-Scarred Seer's Wrappings"] = {
1247751,
},
["Eternus' Trial: Timeways Manifested"] = {
1247752,
1247755,
},
["Lightmadness"] = {
1247753,
1247960,
1247981,
1253902,
1253903,
1255708,
1255710,
},
["Timeways Manifested"] = {
1247757,
1247758,
1247760,
1247761,
1255767,
},
["Glacial Attunement"] = {
1247759,
},
["Destabilize Timeways"] = {
1247762,
},
["[DNT]Silkworm Power Bar Color"] = {
1247763,
},
["Destabilize Time"] = {
1247764,
},
["[DNT][DO not use] UX test switch range ethereal"] = {
1247765,
},
["[DNT] Shade Pings Sideras"] = {
1247766,
},
["[DNT][DO not use] UX test switch melee ethereal"] = {
1247767,
},
["[DNT][DO not use] UX test switch LT ethereal"] = {
1247768,
},
["Ensemble: Bundle of Ethereal Cloaks"] = {
1247772,
},
["Winter's End"] = {
1247775,
1280757,
},
["Ensemble: K'areshi Ribbon Stash"] = {
1247776,
},
["Comet Storm!"] = {
1247778,
},
["Ensemble: Ethereal Sash Cache"] = {
1247779,
},
["Collect Elwynn Fence"] = {
1247780,
},
["Collect Elwynn Fencepost"] = {
1247781,
},
["Collect Goldshire Food Cart"] = {
1247782,
},
["Collect City Wanderer's Candleholder"] = {
1247783,
},
["Collect Northshire Barrel"] = {
1247784,
},
["Collect Wooden Storage Crate"] = {
1247785,
},
["Collect Architect's Drafting Table"] = {
1247786,
},
["Collect Stormwind Weapon Rack"] = {
1247787,
},
["Collect Elwynn Grass Patch"] = {
1247788,
},
["Collect Elwynn Grass Spread"] = {
1247789,
},
["[DNT] [AUTOGEN] Collect Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247790,
},
["Collect [DNT] Standing Rugged Brazier - DO NOT USE - neighborhood use only"] = {
1247791,
},
["[DNT] [AUTOGEN] Collect Rugged Fire Pit - DO NOT USE - neighborhood use only"] = {
1247792,
},
["Collect Nesingwary Mounted Shoveltusk Head"] = {
1247793,
},
["Collect Nesingwary Mounted Elk Head"] = {
1247794,
},
["Collect Void-Corrupted Rotunda"] = {
1247795,
},
["Collect Rough Wooden Chair"] = {
1247796,
},
["Collect Elwynn Small Grass Patch"] = {
1247797,
},
["[DNT] Hex Glow"] = {
1247801,
},
["Pulsing Echo"] = {
1247802,
},
["Void Motes"] = {
1247805,
1247806,
},
["Summon Hungry Mercenary"] = {
1247811,
1247813,
1247821,
1247824,
1247866,
1247868,
},
["Spewsplosion"] = {
1247812,
},
["[DNT] Altar - Auto-Collect"] = {
1247814,
1247815,
1247817,
1247818,
1247819,
1247820,
1247822,
1247823,
1251321,
1251322,
1251575,
1251576,
},
["Repulsive Echo"] = {
1247846,
},
["[DNT] Cancel Steward Guardian Aura"] = {
1247884,
},
["Stabilized Time"] = {
1247901,
},
["[DNT] Heckle"] = {
1247903,
1247905,
1247915,
1248370,
1248371,
1248373,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Uninteractable Script (Hufton)"] = {
1247906,
},
["Clear Current Transmogrifications"] = {
1247917,
},
["Collect Berries"] = {
1247920,
1247941,
},
["Cancel Bombing Run Clientscene [DNT]"] = {
1247927,
},
["Purifying Beam (Impact Visual) [DNT]"] = {
1247936,
},
["Umbral Lash"] = {
1247937,
1248006,
1248007,
1252885,
1271388,
},
["[DNT] Close to Steward"] = {
1247950,
},
["Portal to Hate Spire"] = {
1247954,
1247959,
},
["Burden of Loss"] = {
1247957,
},
["Return Loss"] = {
1247958,
},
["Doomsayer: Option 1"] = {
1247961,
},
["12.0 Max Campaign - Ch 1 - Technicians Servicing Warframe"] = {
1247962,
},
["[DNT] Ping Steward - Cover"] = {
1247964,
},
["Doomsayer: Option 2"] = {
1247968,
},
["Doomsayer: Option 3"] = {
1247969,
},
["[DNT] Healing Wave"] = {
1247970,
},
["Lightscar Flare"] = {
1247975,
1247976,
1247984,
1255699,
1261558,
1264429,
1264439,
1264450,
1264452,
1265954,
1265960,
1265984,
1265985,
1271433,
},
["Collect Microwell"] = {
1247977,
1247986,
},
["Eternus' Trial: Dusk of the Infinite"] = {
1247979,
1247980,
},
["Overzeal"] = {
1247982,
},
["Dusk of the Infinite"] = {
1247983,
},
["Risen Spirit"] = {
1247992,
1247995,
1247996,
1248005,
},
["Motivated Murderer"] = {
1247993,
},
["Eternus' Trial: Twilight Reflections"] = {
1247994,
1248051,
},
["Volatile Infusion"] = {
1247999,
1289647,
},
["Heat Sink"] = {
1248002,
},
["Dark Terminus"] = {
1248009,
},
["Dualcasting Adept"] = {
1248014,
},
["Astral Scouting"] = {
1248015,
},
["[DNT] Lightbloom Beam"] = {
1248020,
},
["[DNT] Lightbloom Teleport"] = {
1248022,
},
["Ooze Boot"] = {
1248023,
},
["[DNT] Log"] = {
1248025,
},
["[DNT] Test Chat Emote"] = {
1248029,
},
["Credit - Market Guardian [DNT]"] = {
1248031,
},
["Repair Protocols Available"] = {
1248034,
},
["[DNT] Ping Thornmaw"] = {
1248036,
},
["Collect Golden Cloud Serpent Treasure Chest"] = {
1248037,
},
["Catch Up Choice"] = {
1248038,
},
["Collect Five Dawns Weapon Rack"] = {
1248039,
},
["Collect Five Dawns Shrine of the Smoking Fish"] = {
1248040,
},
["Collect Ironpaw Stew Cart"] = {
1248041,
},
["Collect Hooded Iron Lantern"] = {
1248042,
},
["Collect Stormwind Lamppost"] = {
1248043,
},
["Collect Replica Felblood Altar"] = {
1248044,
},
["[DNT] [AUTOGEN] Collect Dreadscar Battle Planning Map - do not use - new asset"] = {
1248045,
},
["Collect Five Dawns Planning Table"] = {
1248046,
},
["Collect Black Harvest Banner"] = {
1248047,
},
["Summon Tome"] = {
1248048,
1257537,
},
["Consult the Tome"] = {
1248049,
1255165,
},
["Orb Breaker"] = {
1248052,
},
["Twilight Reflections"] = {
1248053,
1248054,
1249912,
},
["[DNT] Massive Damage"] = {
1248056,
},
["Merged Essence"] = {
1248064,
},
["Translocation Boost"] = {
1248066,
},
["Portal to Grief Spire"] = {
1248069,
1248075,
},
["[DNT] Bomb Spore Cosmetic"] = {
1248072,
},
["[DNT] Cancel Clientscene + Abandon Vehicle + Return"] = {
1248079,
},
["[DNT] Follow Trail 01"] = {
1248088,
},
["TransportGUID"] = {
1248092,
},
["[DNT] Reroll"] = {
1248097,
1277475,
},
["[DNT] Dagger Visual"] = {
1248098,
},
["[DNT] Dead Thornmaw Cosmetic"] = {
1248101,
},
["[DNT] Ping Bomb Spore"] = {
1248103,
},
["Saltshroud Privateer's Finery"] = {
1248104,
},
["Nether-warped Seedling"] = {
1248105,
1248107,
1248307,
},
["Extract Fiber"] = {
1248106,
},
["Blood Contract"] = {
1248108,
1248109,
1249932,
},
["[DNT] Cancel Trail 01"] = {
1248110,
},
["Unstable Singularity"] = {
1248112,
1248116,
1248121,
1248130,
1263984,
1264188,
1264191,
1282770,
},
["Portal to Pit of Spite (Dungeon: Voidscar Arena)"] = {
1248113,
1248117,
},
["Twilight Spy"] = {
1248114,
1266712,
},
["Launch Harbinger"] = {
1248118,
},
["Unravelling"] = {
1248123,
},
["[DNT] Cosmetic Attack"] = {
1248124,
1248125,
},
["Paid in Blood"] = {
1248126,
},
["Holy Dissolve In + Poof"] = {
1248127,
},
["Stay While - Family Drama"] = {
1248135,
},
["{DNT} Teleport to Northrend"] = {
1248136,
},
["Summon: Mount [DNT]"] = {
1248144,
},
["[DNT] Kill Credit for House Already Owned"] = {
1248145,
},
["[DNT] Summon Flower"] = {
1248149,
1248160,
},
["Out-of-Bounds"] = {
1248155,
1254406,
1254407,
},
["Throw Sign"] = {
1248157,
},
["Hinder Quarry"] = {
1248159,
},
["What's For Lunch"] = {
1248164,
},
["Collect Monastery Gong"] = {
1248166,
},
["Collect Dreadscar Bookcase"] = {
1248167,
},
["Collect Dreadscar Dais"] = {
1248168,
},
["[PH] Trigger Minigame"] = {
1248170,
},
["Dagger to the Throat"] = {
1248172,
1249933,
},
["Collect Furious Tiki Mask"] = {
1248176,
1306499,
},
["Collect Mysterious Voodoo Mask"] = {
1248177,
},
["Collect Spirit-Touched Amani Mask"] = {
1248178,
},
["Collect Cosmic Void Table"] = {
1248179,
},
["Collect Resplendent Highborne Statue"] = {
1248180,
},
["[DNT] Slow Aura"] = {
1248183,
1295373,
},
["[DNT]anim swap overwrite"] = {
1248185,
},
["Teleport: Murder Row"] = {
1248186,
1253942,
1289775,
},
["Call Witherbark"] = {
1248194,
1248198,
},
["[DNT] Follow Trail 02"] = {
1248199,
},
["[DNT] Follow Trail 03"] = {
1248200,
},
["[DNT] Follow Trail 04"] = {
1248201,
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
["Crystalline Poison"] = {
1248205,
1270889,
},
["[DNT] Scorpion Tail"] = {
1248208,
1261019,
1272451,
},
["Phase Slash"] = {
1248209,
1248211,
},
["Teleport to Entrance (DNT)"] = {
1248212,
},
["Bloodsworn"] = {
1248214,
},
["Ensemble: Hollow Sentinel's Wingdrapes"] = {
1248215,
},
["[DNT]Littler machine on"] = {
1248216,
},
["Ensemble: Charhound's Vicious Felcovers"] = {
1248220,
},
["Ensemble: Plumes of the Mother Eagle"] = {
1248221,
},
["Wingthem"] = {
1248222,
1248731,
},
["Ensemble: Spellweaver's Immaculate Runecloaks"] = {
1248223,
},
["Ensemble: Midnight Herald's Shrouds"] = {
1248224,
},
["Ensemble: Augur's Ephemeral Brilliance"] = {
1248225,
},
["Ensemble: Breeze of Fallen Storms"] = {
1248226,
},
["Summon Astre"] = {
1248227,
1248732,
},
["Ensemble: Gilded Cloaks of the Lucent Battalion"] = {
1248228,
},
["Ensemble: Memories of a Dying Star"] = {
1248230,
},
["Ensemble: Capes of the Sudden Eclipse"] = {
1248231,
},
["Ensemble: Shawls of Channeled Fury"] = {
1248232,
},
["Ensemble: Inquisitor's All-Seeing Madness"] = {
1248233,
},
["Ensemble: Living Weapon's Capes"] = {
1248234,
},
["Voidstrider Raiment"] = {
1248235,
},
["Soulbinder's Anger"] = {
1248236,
},
["Collect Tauren Hanging Brazier"] = {
1248238,
},
["Infinite Possibilities"] = {
1248240,
1248244,
},
["Quest Push"] = {
1248241,
1248242,
1248245,
1248246,
1248247,
1248248,
1248249,
1248250,
1248251,
1248252,
1248253,
1248254,
1271557,
1271597,
1271708,
},
["Aggro Nearby"] = {
1248258,
},
["[DNT] House Denied from Tocho - 01"] = {
1248265,
},
["[DNT] House Denied from Tocho - 02"] = {
1248266,
},
["[DNT] House Denied from Tocho - 03"] = {
1248267,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Guardian"] = {
1248275,
},
["[DNT] House Hunting Time Out - 01"] = {
1248279,
},
["[DNT] House Hunting Time Out - 02"] = {
1248280,
},
["[DNT] Housing - Tutorials - Clear Auras"] = {
1248284,
},
["[DNT] Brightthorn Entrance"] = {
1248285,
},
["Sail to Silvermoon"] = {
1248297,
},
["[DNT] House Purchased"] = {
1248306,
1265354,
},
["Kalu'ak Crest-Horn"] = {
1248309,
},
["Ensemble: Untethered Seer's Vestiture"] = {
1248310,
},
["Ensemble:  Untethered Blade's Garb"] = {
1248311,
},
["Ensemble:  Untethered Striker's Gear"] = {
1248312,
},
["Ensemble:  Untethered Captain's Full-Plate"] = {
1248313,
},
["Inhibiting Touch"] = {
1248319,
1248323,
1248333,
},
["Ethereal Chest (DNT)"] = {
1248326,
},
["Collect Black Harvest Orrery"] = {
1248330,
},
["Prison Beams"] = {
1248332,
},
["Loom'ithar[DNT]"] = {
1248336,
},
["Damaged Automatic Footbomb Dispenser"] = {
1248340,
},
["Fly Like an Eagle"] = {
1248341,
1248376,
},
["Pitched (DNT)"] = {
1248342,
},
["Landed (DNT)"] = {
1248346,
},
["[DNT] AICast - Killer Heckle"] = {
1248375,
},
["[DNT] Heckler Cosmetic"] = {
1248404,
},
["Hex Guard Cosmetic - Tiki  Mask 03"] = {
1248407,
},
["[DNT] Heckle Death"] = {
1248408,
},
["Cosmic Wave"] = {
1248418,
},
["[DNT] Haranir Allied Race Border"] = {
1248426,
},
["[DNT] Haranir Allied Race Border - Area Trigger"] = {
1248427,
},
["Three Dimensional Misprint"] = {
1248428,
1248429,
},
["Damaged Biofuel Rocket Gear"] = {
1248431,
},
["[DNT] 11.2 Raid - Manaforge - Electric Pipe - Sound Squisher"] = {
1248441,
},
["Collect Smoke Sconce"] = {
1248448,
},
["Aura of Peace"] = {
1248451,
1248452,
1250812,
},
["[DNT] Cancel Weapon Visuals"] = {
1248454,
},
["Reciprocal Power"] = {
1248457,
},
["Stellar Overload"] = {
1248479,
},
["[DNT] Moldering Fighter Emerge"] = {
1248487,
},
["[DNT] Terrified Spectator Flees"] = {
1248488,
1248489,
},
["Temple of Zin-Malor Scroll"] = {
1248495,
},
["Signal Astre"] = {
1248496,
},
["[DNT]Tank Teleport"] = {
1248499,
1248502,
1248506,
},
["Poison of the Forgotten Master"] = {
1248501,
1248517,
1249934,
},
["[DNT] Shotgun Visual"] = {
1248503,
},
["Weapon Glow"] = {
1248504,
1248653,
},
["Bottomless Bag of Entropy"] = {
1248507,
},
["RPE Intro Scene Done (DNT)"] = {
1248512,
},
["Flightripper Hook"] = {
1248513,
},
["Bronze Celebration Title: Khaz Algar Enthusiast"] = {
1248520,
},
["Throw Midsummer Torch"] = {
1248524,
},
["[DNT] Cancel Weapon Auras"] = {
1248563,
},
["No Witnesses"] = {
1248595,
1249946,
},
["[DNT] Spores"] = {
1248596,
},
["[DNT] Spore Fog"] = {
1248600,
},
["No Witnesses Proc"] = {
1248601,
},
["Grinding Bog Herbs"] = {
1248608,
1248609,
1281519,
1281520,
},
["Ren'dorei Void Projector"] = {
1248610,
},
["Ren'dorei Lightpost"] = {
1248611,
},
["Ambient Aethercharged Crystal"] = {
1248612,
},
["Ren'dorei Stargazer"] = {
1248613,
},
["Small Telogrus Lamp"] = {
1248614,
},
["Ren'dorei Crafting Framework"] = {
1248615,
},
["Ren'dorei Warp Orb"] = {
1248616,
},
["Sturdy Ren'dorei Cask"] = {
1248619,
},
["Restful Bronze Bench"] = {
1248620,
},
["Floating Void-Touched Tome"] = {
1248621,
},
["Homely Sin'dorei Shelf"] = {
1248622,
},
["Lively Songwriter's Quill"] = {
1248623,
},
["Open Sin'dorei Scroll"] = {
1248624,
},
["Gilded Eversong Book"] = {
1248625,
},
["Sin'dorei Phoenix Quill"] = {
1248626,
},
["Homely Wall Shelves"] = {
1248627,
},
["Wild Hanging Scroll"] = {
1248628,
},
["Harandar Signpost"] = {
1248630,
},
["Magnificent Towering Bookcase"] = {
1248631,
},
["[DNT] M'arla - Abandon"] = {
1248639,
},
["Catapult - Load (DNT)"] = {
1248641,
1248649,
1248657,
},
["Relic 07 - Back to your Body [DNT]"] = {
1248643,
},
["Honoring the Flame"] = {
1248648,
},
["Assemble Headdress"] = {
1248651,
},
["[DNT] Sheathing/Unsheathing Test"] = {
1248658,
},
["Ghost Gear"] = {
1248660,
1263310,
},
["Cast Queue: Unrelenting"] = {
1248662,
},
["Cosmic Exoskeleton"] = {
1248666,
1248667,
1265844,
},
["Placing Rune"] = {
1248670,
},
["Pour Death Rite Mixture"] = {
1248677,
1248678,
1248679,
1249487,
1249488,
1249489,
1249490,
1249491,
1249492,
1249493,
1249494,
1249495,
1281538,
1281539,
1281541,
1281568,
1281569,
1281570,
1281575,
1281576,
1281577,
},
["Hastening Ward"] = {
1248689,
1271317,
},
["Despotic Command"] = {
1248697,
1260808,
1260823,
1260835,
},
["Spirit Protection"] = {
1248702,
},
["Skyfire Heel"] = {
1248704,
1248705,
1248712,
},
["Leeching Jaws"] = {
1248706,
1248708,
},
["Holding Wine"] = {
1248707,
},
["Heavenly Flames"] = {
1248716,
1316481,
1316482,
1316483,
1316484,
1316485,
},
["Sounding Alarm"] = {
1248717,
},
["Cosmic Vitality"] = {
1248720,
1248725,
1248729,
1248730,
1248733,
1248744,
},
["Scorching Suns"] = {
1248724,
1327760,
1327761,
},
["[DNT] Decimus Conversation Choice"] = {
1248727,
},
["Fragment of Light"] = {
1248740,
},
["Malignant Catalyst"] = {
1248741,
1248742,
1282509,
1282516,
1282518,
1282525,
1282600,
1282624,
1282642,
1291736,
1294107,
1297226,
1297227,
1297291,
1297292,
1297294,
},
["Fragments of Light"] = {
1248743,
},
["Crashing Fists"] = {
1248747,
},
["Cyclone's Drift"] = {
1248749,
},
["Stack of Chronoqueries"] = {
1248769,
},
["Unshakeable Drive"] = {
1248774,
1248775,
},
["[DNT] Housing Tutorial Tidy Alliance Cred"] = {
1248780,
},
["Convo Trigger (DNT)"] = {
1248782,
},
["[DNT] Housing Tutorial Remove Junk Cred"] = {
1248783,
},
["Corrupt the Blood"] = {
1248785,
},
["[DNT] Housing Tutorial Tidy Complete Cred"] = {
1248788,
},
["[DNT]Tazavesh Scenario Complete Check Aura"] = {
1248789,
},
["Complete Event [DNT]"] = {
1248790,
},
["Complete Event in Favor of N [DNT]"] = {
1248791,
},
["Complete Event in Favor of J [DNT]"] = {
1248792,
},
["Clear the Witnesses"] = {
1248793,
},
["Personal Phase - Aura [DNT]"] = {
1248794,
},
["Expedient Arcanocrystal Shard"] = {
1248795,
},
["Dealbreaker"] = {
1248798,
},
["[DNT] Flag Decor Tutorial Quests"] = {
1248801,
},
["Push Loot - Ethereal Energy Item [DNT]"] = {
1248804,
},
["[DNT] Container 2 Filled"] = {
1248810,
},
["[DNT] Container 3 Filled"] = {
1248811,
},
["12.0 Delves - DevouringHost01 - V01 - Injured Soldier: Leave (Hufton)"] = {
1248814,
},
["Void Forged Echo"] = {
1248816,
},
["{DNT} Teleport to Magni"] = {
1248821,
},
["Jadefire Fists"] = {
1248823,
},
["[DNT] Research Count"] = {
1248824,
},
["Airborne Rhythm"] = {
1248833,
1248835,
},
["Hurricane's Vault"] = {
1248837,
},
["[DNT] Place Decor"] = {
1248841,
},
["[DNT] Bonfire - IR"] = {
1248850,
},
["[DNT] Bonfire - Quests"] = {
1248852,
},
["[DNT] Bonfire - Demons"] = {
1248854,
},
["[DNT] Bonfire - Power"] = {
1248855,
},
["Ouroboric Curse"] = {
1248856,
1248858,
1248859,
1248860,
1248903,
1295825,
1295836,
1295843,
1305627,
1305628,
1305629,
1315060,
1315159,
},
["Spectral Decay"] = {
1248857,
1253779,
1266723,
},
["Mantle of Stars"] = {
1248861,
1248862,
1248864,
1248866,
1248907,
1255768,
1255771,
1255772,
1255773,
1255774,
1266529,
1266530,
1266531,
},
["Deathgorged Vessel"] = {
1248863,
1248879,
1252864,
},
["Sanctum's Edict"] = {
1248867,
1248868,
1248869,
1248870,
1248911,
1265593,
1265780,
1265915,
1265916,
1265919,
},
["Nether Entropic Kris"] = {
1248871,
1248872,
1248873,
1248874,
1248915,
1266072,
1266077,
1266078,
},
["Corrosive Bilespear"] = {
1248875,
1248876,
1248877,
1248878,
1248919,
1295761,
1295762,
1305083,
1305642,
1305643,
1305644,
1315061,
1315162,
},
["Motionless Nulltide"] = {
1248880,
1248881,
1248882,
1248883,
1248923,
1256628,
1266533,
1266534,
1266535,
1279997,
1315480,
1315481,
1315482,
1315483,
},
["Mandate of Sacred Death"] = {
1248884,
1248885,
1248886,
1248887,
1248927,
1261324,
1261341,
1262359,
1262364,
1262365,
},
["Ebon Crown of Subjugation"] = {
1248888,
1248889,
1248890,
1248891,
1248931,
1261040,
1262376,
1262377,
1262378,
},
["Dundun's Favor"] = {
1248892,
1248893,
1248894,
1248895,
1248935,
1289519,
1296018,
1296019,
1296039,
1296041,
1296043,
1305673,
1305674,
1305675,
1315063,
1315183,
},
["Soul-Cracking Dreamcatcher"] = {
1248896,
1248897,
1248898,
1248899,
1248939,
1296121,
1305682,
1305683,
1305684,
1315064,
1315185,
},
["Summon Interrupt Bot (DNT)"] = {
1248949,
1248953,
1249192,
},
["Blooming Bite"] = {
1248950,
},
["[DNT] Eternus Advances the Timeline"] = {
1248960,
},
["[DNT] Delve Entrance Clickable"] = {
1248964,
},
["Loot + Event [DNT]"] = {
1248966,
},
["Lucky Coin"] = {
1248970,
1248971,
},
["Clean Streets of Dalaran"] = {
1248972,
},
["Void Splinter"] = {
1248973,
},
["Absolute Dispel"] = {
1248975,
},
["[DNT] Test Interact Aura"] = {
1248978,
},
["Blooming Flourish"] = {
1248982,
1260797,
},
["Uninterrupted Working"] = {
1248984,
},
["Wild Bloom"] = {
1248987,
1249134,
1249140,
1249142,
1249143,
1249145,
1249146,
1249147,
},
["Ensemble: Well-Worn Twilight Cultist's Attire"] = {
1248993,
},
["[dnt] A Voice Inside: Voidcaster Ping"] = {
1248997,
},
["Wand of Diminutive Proportions"] = {
1248999,
},
["Flora Flare"] = {
1249002,
1260785,
},
["Interruptable Shock"] = {
1249013,
1249021,
},
["Eclipsing Step"] = {
1249014,
1249020,
1249027,
1249043,
1252875,
1261560,
},
["Elemental Strikes"] = {
1249016,
1249099,
1249161,
1249170,
},
["Fearsome Cry"] = {
1249017,
1255156,
1265940,
},
["Tiny Ball of Rage"] = {
1249018,
},
["Musical Merrymaker"] = {
1249023,
},
["Blooming Bolt"] = {
1249025,
1255324,
1260795,
},
["Interrupt Check (DNT)"] = {
1249028,
},
["[DNT] Marker: Spawned Version of Creature"] = {
1249030,
},
["Blooming Barrier"] = {
1249031,
1260796,
},
["Left Swing"] = {
1249036,
},
["[DNT] Skyriding Area Trigger"] = {
1249038,
},
["Right Swing"] = {
1249039,
},
["Reset Interrupt (DNT)"] = {
1249042,
},
["Now Perform \"Left Swing\""] = {
1249045,
1331083,
},
["Now Perform \"Right Swing\""] = {
1249049,
1331084,
},
["Force Spawn [DNT]"] = {
1249050,
},
["Ping Eagles [DNT]"] = {
1249076,
1276790,
},
["Ping Spiders [DNT]"] = {
1249080,
},
["Collect Replica Cursed Forge of the Nathrezim"] = {
1249083,
},
["Collect Replica Forge of Odyn"] = {
1249084,
},
["Collect Illidari Glaiverest"] = {
1249085,
},
["Collect Skyhold Brazier"] = {
1249086,
},
["Collect Skyhold War Table"] = {
1249087,
},
["Collect Illidari Banner"] = {
1249088,
},
["Collect Illidari Skull Sentinel"] = {
1249089,
},
["Collect Valarjar Banner"] = {
1249090,
},
["Collect Valarjar Keg of Celebration"] = {
1249091,
},
["Collect Valarjar Shield Wall"] = {
1249092,
},
["Fatebound Coin Flips"] = {
1249093,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Quest Summons Pulse"] = {
1249096,
},
["[dnt] 12.0 Z4 - Local 07 - Q02 - Corpse Return Void Missiles"] = {
1249097,
},
["Free Umbric"] = {
1249098,
},
["[DNT] Summon Zul'jarra"] = {
1249101,
1249151,
1268708,
},
["Zapped!"] = {
1249104,
},
["Make Interactible - Targeted"] = {
1249109,
},
["Receive Wraps"] = {
1249111,
},
["Reset RPE Cutscene (DNT)"] = {
1249117,
},
["[DNT] Taxi"] = {
1249120,
},
["[DNT] Channel Fel Energy"] = {
1249121,
},
["[DNT] Marker: Geoffrey at the Inn"] = {
1249125,
},
["Mana Wyrm Name Override [DNT]"] = {
1249129,
},
["Ping Zul'jarra"] = {
1249131,
},
["Remove Nanea Helm"] = {
1249132,
},
["[DNT] Turn Snapdragons"] = {
1249137,
},
["Arena Smoke Bomb Aura"] = {
1249139,
},
["Channel: Void Focus on Self"] = {
1249153,
},
["Beam to Ley Channel"] = {
1249158,
},
["Tone Deaf"] = {
1249162,
},
["[DNT] Summon Om'taha for Bark"] = {
1249163,
1249164,
},
["{DNT} Teleport to Coreway"] = {
1249166,
1257533,
},
["Activate Nalorakk"] = {
1249177,
},
["Scroll of Might"] = {
1249178,
},
["Lightbloom Bramble"] = {
1249179,
},
["[DNT] Dummy Ping - Eagles"] = {
1249180,
},
["[DNT] Manaforge Vandals Rewards Renown Unlock"] = {
1249181,
},
["Boss Death Cosmetic"] = {
1249182,
1249184,
},
["Pactsworn"] = {
1249185,
},
["[DNT] Snow Storm"] = {
1249187,
},
["{DNT} Teleport to Meadery"] = {
1249188,
},
["Overflowing Purse"] = {
1249190,
},
["Delivered Doom"] = {
1249194,
},
["Echo Death Cosmetic"] = {
1249199,
1249200,
},
["Chosen's Revelry"] = {
1249201,
1249202,
},
["Rush to the Inevitable"] = {
1249204,
1249208,
},
["{DNT} Teleport to Taelloch"] = {
1249205,
},
["Discordant Roar"] = {
1249207,
1255164,
},
["[DNT] Timewarped Obelisk Despawn Visual"] = {
1249210,
},
["Fate Intertwined"] = {
1249215,
},
["Collect Fel Hammer Scouting Map"] = {
1249218,
},
["Restored Hope"] = {
1249220,
},
["Submerge (DNT)"] = {
1249222,
},
["Gore Slash"] = {
1249223,
},
["Dirt Credit [DNT]"] = {
1249224,
},
["Collect Preserver's Censer"] = {
1249225,
},
["Collect Dracthyr Weapon Rack"] = {
1249226,
},
["Collect Evoker's Elegant Rug"] = {
1249227,
},
["Collect Augmenter's Opal Banner"] = {
1249228,
},
["Collect Draconic Crafter's Table"] = {
1249229,
},
["Collect Wind Rider Roost"] = {
1249231,
},
["Collect Skyhold Spear Rack"] = {
1249232,
},
["Collect Elven Standing Mirror"] = {
1249242,
},
["Collect Reverent Sin'dorei Statue"] = {
1249243,
},
["[DNT] Cloak Currency"] = {
1249244,
1249245,
},
["Boundless"] = {
1249247,
1249248,
},
["Dark Upheaval"] = {
1249251,
1259900,
1259903,
},
["[DNT] Lightbloom Critter"] = {
1249253,
},
["Cosmetic - SitGround and Eat Breakable (Eagle Egg, Right Hand)"] = {
1249254,
},
["Dundun"] = {
1249256,
1298951,
1299672,
},
["Void Breach"] = {
1249257,
1253798,
1253838,
},
["Empowered Arcane Missiles"] = {
1249258,
},
["Support of the Hash'ey"] = {
1249259,
1249260,
},
["Umbral Collapse"] = {
1249261,
1249262,
1249265,
1249266,
1249309,
1249716,
1257697,
1260203,
1260206,
1265398,
},
["12.0 Delves - DevouringHost01 - V03 - Portal Stone: Spawn Spell (Hufton)"] = {
1249263,
1259189,
},
["Scour Thy Soul"] = {
1249268,
1332952,
1332954,
},
["Guilt"] = {
1249270,
1316458,
1316459,
1316460,
},
["Destructive Technique"] = {
1249278,
1332605,
},
["To The Bone"] = {
1249279,
1327339,
},
["Trail of Cinders"] = {
1249280,
1326683,
1326688,
1326721,
},
["Parting Gambit"] = {
1249281,
1326511,
1326512,
1326529,
},
["Infernal Surgeon"] = {
1249282,
1326743,
},
["Silver Bullet"] = {
1249284,
1326939,
1326942,
},
["Stygian Fireworks"] = {
1249285,
1332903,
},
["Sawed Off"] = {
1249286,
1326953,
},
["Fatal Bond"] = {
1249287,
1329461,
1329466,
1329490,
1329491,
},
["Dance with the Devil"] = {
1249288,
1332628,
1332630,
1332631,
1332640,
},
["Marching Cosmetic"] = {
1249321,
1284667,
},
["[DNT] Check Armor"] = {
1249328,
1249329,
1249330,
},
["Max Health"] = {
1249331,
1249398,
1249399,
1249400,
1249401,
1249402,
1249403,
1249404,
1249405,
1249406,
},
["{DNT} Teleport to Bronzebeards"] = {
1249335,
},
["[DNT] Kill Credit: Loa Open Arena Door"] = {
1249337,
},
["Max Focus"] = {
1249349,
1249350,
1249351,
1249352,
1249353,
},
["Critical Strike Chance"] = {
1249359,
1249407,
1249408,
1249409,
1249410,
1249568,
},
["Called Demon"] = {
1249362,
1249366,
},
["Training Fatigue"] = {
1249363,
},
["Stay Awhile Push [DNT]"] = {
1249364,
},
["Collect Replica Tome of Fel Secrets"] = {
1249367,
},
["[DNT] Mor'duun Cosmetic Aura"] = {
1249368,
},
["Sunburn"] = {
1249369,
},
["Salt and Sulfur"] = {
1249370,
1327008,
},
["Spider Mines"] = {
1249371,
1327024,
},
["Greet Vanguard"] = {
1249375,
},
["Briar Hex"] = {
1249378,
1328400,
1328403,
1328405,
1328413,
1328436,
1328443,
1328444,
},
["Agonizing Thorns"] = {
1249379,
1329613,
},
["Nocturne"] = {
1249383,
1329626,
1329629,
1329637,
1329642,
1329643,
1329646,
1329657,
1329660,
},
["Bloated Toads"] = {
1249386,
1329184,
1329194,
1329195,
1329198,
1329201,
1329329,
},
["Lunar Moths"] = {
1249388,
1316399,
1332253,
1332257,
1332258,
},
["Night's Portent"] = {
1249389,
1316428,
1316429,
1328480,
1328500,
},
["Crusader's Benedictions"] = {
1249392,
},
["Sanguine Reliquary"] = {
1249393,
},
["Herald's Puzzle Box"] = {
1249394,
},
["[DNT] Skip Credit"] = {
1249397,
1278088,
},
["Critical Strike Damage"] = {
1249411,
1249412,
1249413,
1249414,
1249415,
1249416,
1249569,
1331373,
},
["Dodge Chance"] = {
1249417,
1249418,
1249419,
1249420,
1249421,
1249570,
},
["Oracular Fish"] = {
1249426,
},
["Satyr's Harp"] = {
1249427,
},
["World Tree's Leaf"] = {
1249428,
},
["Crone's Familiar"] = {
1249429,
},
["Giant's Sprout"] = {
1249431,
1332124,
},
["Unburdened Step"] = {
1249434,
1249435,
},
["Starshard Nova"] = {
1249454,
1251619,
1251627,
},
["Starshard"] = {
1249455,
1249456,
1254379,
1254382,
1254385,
},
["Ghostflower Reverie"] = {
1249460,
},
["Create Translocator [DNT]"] = {
1249461,
},
["Deal: Cartel Zo"] = {
1249462,
1249463,
1291477,
},
["Deal: Cartel Ba"] = {
1249465,
1249466,
1291474,
},
["Deal: Cartel Om"] = {
1249467,
1249468,
1291475,
},
["Gleeful Glamour - Ethereal"] = {
1249469,
},
["Zo Dead Drop"] = {
1249470,
},
["Ba Dead Drop"] = {
1249471,
},
["Om Dead Drop"] = {
1249472,
},
["Cartel Transmorpher"] = {
1249473,
},
["Carrion Swoop"] = {
1249477,
1249478,
1249479,
1249481,
1249638,
1249669,
1249781,
1256387,
1286491,
},
["[DNT] Polygon Area Trigger"] = {
1249483,
},
["Memory of Fire"] = {
1249484,
},
["Following Awe'ohna's Path"] = {
1249499,
},
["Venari's Portation Tag"] = {
1249518,
},
["{DNT} Teleport to Halls of Awakening"] = {
1249527,
},
["Tools of the Trade"] = {
1249528,
1251603,
},
["Battle Drums"] = {
1249529,
1270850,
},
["Fiery Assault"] = {
1249530,
},
["{DNT} Teleport to Dawntower"] = {
1249533,
},
["{DNT} Teleport to Memorial"] = {
1249535,
},
["[DNT] Waves On"] = {
1249537,
1301745,
},
["Scroll of Elements"] = {
1249538,
},
["Scroll of Fluidity"] = {
1249541,
},
["Improved Guard"] = {
1249547,
1249548,
1249549,
1249551,
1319337,
},
["Barrier Improvement"] = {
1249552,
1249553,
1249554,
1249555,
},
["Evade Charge"] = {
1249556,
1249557,
1249559,
},
["Evade Charges"] = {
1249571,
},
["{DNT} Teleport to Ship"] = {
1249577,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Ping (Hufton)"] = {
1249581,
},
["[DNT] Spell Ping"] = {
1249589,
1249597,
1249600,
1249767,
1249768,
},
["Relic 07 - \"Sky's Hope\" - Abandon Quest [DNT]"] = {
1249596,
},
["[DNT] Cosmetic AreaTrigger"] = {
1249598,
},
["Prey Killed Cleanup [DNT]"] = {
1249605,
},
["Ensemble: The Noble's Winter Collection"] = {
1249608,
},
["Touch of Lake Elrendar"] = {
1249610,
},
["Ensemble: The Seafarer's Winter Collection"] = {
1249611,
},
["Ensemble: The Drustvar Winter Collection"] = {
1249614,
},
["Relic 07 - Awe'ohna's Flight Path Completed [DNT]"] = {
1249616,
},
["Violent Sand"] = {
1249621,
},
["Ensemble: Void-Touched Winter Collection"] = {
1249622,
},
["{DNT} Teleport to Orweyna"] = {
1249624,
},
["Zenith"] = {
1249625,
},
["{DNT} Teleport to Weaver"] = {
1249628,
},
["{DNT} Teleport to Overlook"] = {
1249636,
},
["Mana Battery"] = {
1249639,
1257124,
},
["Null Sunder"] = {
1249645,
1282745,
},
["Summon Cerul"] = {
1249647,
},
["Boon of the Reshii"] = {
1249651,
},
["Null Slice"] = {
1249652,
},
["Collect Amani Supply Sack"] = {
1249653,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Crafting_Tool03.m2"] = {
1249654,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Storage_Barrel01.m2"] = {
1249655,
},
["Collect Fungarian Barrel"] = {
1249656,
},
["Tail Thwap"] = {
1249657,
},
["Arcano Barrier"] = {
1249667,
1262564,
},
["Communing with Fire"] = {
1249668,
},
["[DNT] Test Sound Lightbloom Bolt Stereo"] = {
1249672,
},
["[DNT] Test Sound Lightbloom Bolt"] = {
1249673,
1249677,
1249683,
},
["[DNT] Ping Other Fence Posts"] = {
1249676,
},
["[DNT] Bright trigger"] = {
1249678,
},
["Undertow Venom"] = {
1249684,
},
["Conical Webbing"] = {
1249685,
1288955,
},
["[DNT] Free Animal"] = {
1249687,
},
["Cuddly Webspinner"] = {
1249688,
},
["[DNT] Fire Beam End"] = {
1249692,
},
["{DNT} Teleport to Edicts"] = {
1249693,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spel, Smalll (Hufton)"] = {
1249694,
},
["Receive Fibers"] = {
1249703,
},
["[DNT] Test Sound Lightbloom Channel Omni"] = {
1249704,
},
["[DNT] Dead Shredclaw"] = {
1249710,
},
["Eternus"] = {
1249715,
},
["[DNT] Test Sound Lightbloom Nova Heavy"] = {
1249717,
},
["[DNT] Test Sound Lightbloom Channel Beam"] = {
1249719,
},
["Relic 07 - Blessing Ceremony Witnessed - Kill Credit with Label to Player Only [DNT]"] = {
1249720,
},
["[DNT] Leash Beam"] = {
1249726,
1249729,
1250099,
1250101,
},
["Relic 07 - Sky's Hope Interact Controller [DNT]"] = {
1249727,
},
["[DNT] Test Sound Lightbloom State Large Stereo"] = {
1249732,
},
["[DNT] Test Sound Lightbloom State Large"] = {
1249733,
},
["Wobble"] = {
1249735,
},
["Legionfall Insignia"] = {
1249740,
},
["Infused Feathers"] = {
1249741,
1267007,
1283587,
},
["Midnight Flames"] = {
1249748,
1250071,
},
["Waiting for Energy"] = {
1249752,
},
["Combo Strikes: Rising Sun Kick"] = {
1249753,
},
["Combo Strikes: Spinning Crane Kick"] = {
1249754,
},
["Combo Strikes: Tiger Palm"] = {
1249756,
},
["Combo Strikes: Blackout Kick"] = {
1249757,
},
["Combo Strikes: Fists of Fury"] = {
1249758,
},
["Combo Strikes: Slicing Winds"] = {
1249759,
},
["Personal Phase - Spawn Boss [DNT]"] = {
1249760,
1281522,
},
["Combo Strikes: Storm, Earth, and Fire"] = {
1249762,
},
["Combo Strikes: Zenith Stomp"] = {
1249763,
},
["Combo Strikes: Crackling Jade Lightning"] = {
1249764,
},
["Combo Strikes: Whirling Dragon Punch"] = {
1249765,
},
["Combo Strikes: Strike of the Windlord"] = {
1249766,
},
["[DNT] Marker: Villager No Interactions"] = {
1249773,
},
["[DNT] Icy Death"] = {
1249776,
},
["{DNT} Play Movie"] = {
1249777,
1249785,
1249913,
1255787,
1255788,
1268906,
1283049,
},
["{DNT} Teleport to Battle"] = {
1249780,
},
["Verdant Arrow"] = {
1249782,
},
["[DNT] Test Sound Lightbloom State Medium"] = {
1249783,
},
["[DNT] Test Sound Lightbloom State Small"] = {
1249788,
},
["Combo Strikes: Celestial Conduit"] = {
1249790,
},
["Combo Strikes: Touch of Death"] = {
1249791,
},
["12.0 Delves - TwilightsBlade02 - V01 - Spear Trap: Closed (Hufton)"] = {
1249794,
},
["Domed Webbing"] = {
1249795,
1288947,
},
["Shattered Sky"] = {
1249796,
1249797,
},
["Razor Wire"] = {
1249802,
},
["{DNT} Teleport to Undermine"] = {
1249807,
},
["[DNT] Summon Own Spirit"] = {
1249808,
},
["Finish the Job"] = {
1249809,
1249810,
},
["Candy Cane Brigade"] = {
1249811,
1330937,
},
["Rite of the Hunt"] = {
1249812,
},
["Bringing the Brigade"] = {
1249813,
1330988,
},
["Taz'Rah Entry"] = {
1249814,
1249835,
1249992,
},
["Corrosive Spatter"] = {
1249820,
},
["Neighborhood Gift Giver"] = {
1249826,
},
["Elemental Arcane Shader - Visual - KM"] = {
1249827,
1249830,
},
["Obsidian Spiral"] = {
1249832,
1249833,
},
["Collect Founder's Point Street Sign"] = {
1249842,
},
["Collect Founder's Point Navigation Sign"] = {
1249843,
},
["Collect Devastator's Brazier"] = {
1249844,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever (Hufton)"] = {
1249848,
},
["12.0 Delves - TwilightsBlade02 - V01 - Wall Spears: Blocking Volume (Hufton)"] = {
1249853,
},
["Valeera Test Add Rep"] = {
1249855,
},
["[DNT] Arcane Charge Pickup"] = {
1249856,
},
["Vackpack [DNT]"] = {
1249861,
},
["Blessing of the Rutaani"] = {
1249895,
},
["Blessing of the Fungarians"] = {
1249896,
},
["[DNT] Apply Area Triggers"] = {
1249909,
},
["[DNT] Arcane Deposit Trigger"] = {
1249910,
1255529,
},
["[DNT] Void Deposit Trigger"] = {
1249911,
},
["[DNT] Arcane Dunk Charge"] = {
1249928,
},
["Delivery Broom"] = {
1249929,
},
["[DNT] Arcane Dunk Charge - Ping"] = {
1249935,
},
["[DNT] Void Dunk Charge - Ping"] = {
1249936,
},
["[DNT] Torch Visual"] = {
1249938,
},
["Relic 07 - Spoke with Tarati & Thornhat - Kill Credit with Label to Player Only [DNT]"] = {
1249939,
},
["Vampiric Reaping"] = {
1249953,
1249956,
1250821,
1285815,
1285818,
1285821,
1285825,
1290656,
1302591,
1302596,
},
["Reaped Orb"] = {
1249969,
1302595,
},
["{DNT} Teleport to Taz'avesh"] = {
1249970,
},
["Collecting Arcane Charge"] = {
1249971,
},
["Midsummer Fireworks"] = {
1249972,
1250275,
1250300,
1250302,
1250304,
1250306,
1250308,
1252589,
1252591,
1252594,
1252596,
1252598,
1252600,
1252904,
1253968,
1254036,
1254143,
1254145,
1254147,
1254149,
1254151,
1254153,
1254155,
1254157,
1254160,
1254173,
1254177,
1254184,
1257333,
1258113,
1258188,
},
["[DNT] Midsummer Presence"] = {
1249973,
1250276,
1250301,
1250303,
1250305,
1250307,
1250309,
1252590,
1252592,
1252595,
1252597,
1252599,
1252601,
1252905,
1253969,
1254037,
1254144,
1254146,
1254148,
1254150,
1254152,
1254154,
1254156,
1254158,
1254161,
1254174,
1254178,
1254185,
1257336,
1258114,
1258189,
1258227,
1258228,
},
["Serving Rations"] = {
1249974,
},
["Vampiric Revitalization"] = {
1249975,
1302599,
},
["Teleport to Docks Start[DNT]"] = {
1249976,
1290057,
},
["[DNT] Area Denial Cosmetic"] = {
1249984,
},
["[DNT] Dunk Charge - Despawn Anomalies"] = {
1249987,
},
["{DNT} Teleport to K'aresh overlook"] = {
1249988,
},
["{DNT} Teleport to Eco-Dome Primus"] = {
1249994,
},
["Shadowbane Strike"] = {
1249996,
1259220,
},
["Remix Points Aura"] = {
1250003,
},
["{DNT} Teleport to Oasis"] = {
1250005,
},
["Difficulty Debugger (DNT)"] = {
1250006,
1250038,
1250039,
},
["Shell Guard"] = {
1250021,
},
["Whirling Tempest"] = {
1250024,
},
["{DNT} Teleport to Shadow Point"] = {
1250025,
},
["Drink Wine [DNT]"] = {
1250028,
},
["Revive Timer"] = {
1250031,
},
["[DNT] Dummy Ping - Ogre"] = {
1250035,
},
["Inspiring Strike"] = {
1250036,
},
["Medic Pack"] = {
1250037,
},
["Harmonic Combo"] = {
1250041,
},
["Echo Technique"] = {
1250042,
},
["Voidgrasp"] = {
1250054,
1250055,
},
["Broom Ride [DNT]"] = {
1250057,
},
["Catch Ghost"] = {
1250058,
},
["Ghost Ray"] = {
1250059,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [1]"] = {
1250066,
},
["Ghosts Collected"] = {
1250072,
},
["[DNT] Remove 1 stack, add to tank"] = {
1250073,
},
["Prey Torment Clone Visuals [DNT]"] = {
1250076,
},
["[DNT] Boss 4 FX Stalker Cosmetics"] = {
1250080,
},
["(DNT) Teleport to Dalaran"] = {
1250082,
},
["Ensemble: Villager's Forest Attire"] = {
1250083,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01.m2"] = {
1250086,
},
["Collect Sin'dorei Golden Welcome"] = {
1250092,
},
["Collect [DNT] [AUTOGEN] 12FN_Fungarian_Lighting_Lantern01_Unlit.m2"] = {
1250093,
},
["[DNT] Skybox Test"] = {
1250097,
},
["Tongue Toss"] = {
1250100,
},
["[DNT] Rare FX"] = {
1250107,
},
["[DNT] Decor Tutorial Choice"] = {
1250108,
},
["Ensemble: Villager's Seaside Attire"] = {
1250109,
},
["Ensemble: Villager's Country Attire"] = {
1250112,
},
["Ensemble: Villager's City Attire"] = {
1250113,
},
["[DNT] Decor Player Choice"] = {
1250119,
},
["[DNT] Choose Decor Tutorials"] = {
1250122,
},
["[DNT] Choose Skip Tutorials"] = {
1250123,
},
["[DNT] Open Decor Player Choice"] = {
1250125,
},
["[DNT] Missile From Dead Animal"] = {
1250139,
1250140,
1253554,
},
["Secondary Poisoning"] = {
1250141,
1250216,
},
["Crimson Vial Fumes"] = {
1250162,
1250166,
1250741,
1250822,
1289679,
1289684,
1289726,
},
["11.2 K'aresh - Devourer Attack - 3 - Boss - Harvester - COSMETIC [DNT]"] = {
1250165,
},
["Ice Ray"] = {
1250168,
1250170,
1250382,
},
["[DNT]Energize Binder"] = {
1250174,
},
["[DNT]Energize Binder start"] = {
1250176,
},
["[DNT]Energize Binder Whole"] = {
1250177,
},
["Unburdened Agility"] = {
1250187,
},
["Ancestral Wrath"] = {
1250190,
},
["Wine Tray [DNT]"] = {
1250192,
},
["Toadspawn"] = {
1250199,
1250200,
},
["[dnt] 12.0 - Silvermoon - Jet Says A - Sig Roth B"] = {
1250202,
},
["[dnt] 12.0 - Silvermoon - Roth Says B - Sig Jet C"] = {
1250205,
},
["Kill Bubbles"] = {
1250210,
},
["Laying Traps"] = {
1250211,
},
["Sit + Hold Wine [DNT]"] = {
1250217,
},
["Collect Small Wooden Footstool"] = {
1250219,
},
["Collect Tusked Weapon Rack"] = {
1250220,
},
["Collect Empty Orgrimmar Bathtub"] = {
1250221,
},
["Collect Runed Stone Placard"] = {
1250222,
},
["Taxi Node: Phase Diving"] = {
1250235,
1255779,
},
["Fel Rune of Protection"] = {
1250244,
1250251,
1250258,
},
["Void Anomaly"] = {
1250259,
1250523,
1251914,
1251916,
1253962,
},
["Resilient Load"] = {
1250270,
},
["Imp Mastery"] = {
1250280,
},
["11.2 Delves - Fungarians01 - V04 - Pickup and Carry Object: Send Event (Hufton)"] = {
1250281,
},
["[dnt] 12.0 - Silvermoon - Jet Says C - Sig Roth D"] = {
1250283,
},
["[dnt] 12.0 - Silvermoon - Roth Says D - Sig Jet E"] = {
1250284,
},
["Whaletested Crest-Horn"] = {
1250285,
},
["Floestrider Crest-Horn"] = {
1250287,
},
["Cragstepper Crest-Horn"] = {
1250288,
},
["Coffee Tray [DNT]"] = {
1250292,
},
["Occultist"] = {
1250293,
},
["Hold Coffee [DNT]"] = {
1250294,
},
["Phantom Bloom"] = {
1250314,
},
["Frost Conditioning"] = {
1250315,
},
["Lush Phantom Bloom"] = {
1250317,
},
["Poisoner's Drive"] = {
1250318,
1250319,
},
["Regicide's Reward"] = {
1250325,
1250331,
},
["Collect Trueshot Lodge Weapon Rack"] = {
1250326,
},
["Collect Replica Tome of the Ancients"] = {
1250327,
},
["Collect Ebon Blade Planning Map"] = {
1250328,
},
["Collect Ebon Blade Tome"] = {
1250329,
},
["Collect Acherus Worktable"] = {
1250330,
},
["Collect Ebon Blade Weapon Rack"] = {
1250332,
},
["Collect \"Autumn's Eternal Bliss\" Painting"] = {
1250343,
},
["Collect \"Heart of Quel'Thalas\" Painting"] = {
1250344,
},
["Collect \"Citadel of Unending Void\" Painting"] = {
1250345,
},
["Collect \"Forest's Bulwark\" Painting"] = {
1250346,
},
["Collect \"The Verdant Underwild\" Painting"] = {
1250347,
},
["Collect Replica Acherus Soul Forge"] = {
1250348,
},
["Collect Ebon Blade Banner"] = {
1250349,
},
["Desolate Deposit"] = {
1250351,
},
["Collect Replica Altar of the Eternal Hunt"] = {
1250352,
},
["Collect Unseen Path Archer's Gallery"] = {
1250353,
},
["Collect Replica Tales of the Hunt"] = {
1250354,
},
["Collect Banner of the Unseen Path"] = {
1250355,
},
["Rich Desolate Deposit"] = {
1250356,
},
["Avulsion"] = {
1250358,
},
["Canny Strikes"] = {
1250359,
},
["Blistercreepling"] = {
1250360,
},
["Silkcrawler"] = {
1250361,
},
["Gloom Toad"] = {
1250362,
},
["Pangolil"] = {
1250363,
},
["Elemental Tempo"] = {
1250364,
},
["Green Baby Dragonhawk"] = {
1250365,
},
["Azure Sporebat"] = {
1250366,
},
["Purple Swamp Leech"] = {
1250367,
1267222,
},
["Green Swamp Leech"] = {
1250368,
},
["Black Baby Snaplizard"] = {
1250369,
},
["Tan Potadpole"] = {
1250371,
},
["Fel Intellect"] = {
1250372,
},
["Tan Grovecrawler"] = {
1250373,
},
["Akil Fledgling"] = {
1250374,
},
["Practiced Rituals"] = {
1250375,
},
["Spectral Illusion"] = {
1250378,
1250385,
},
["Improved Implosion"] = {
1250384,
},
["Collect Tirisgarde Candle"] = {
1250389,
},
["Collect Tirisgarde War Map"] = {
1250390,
},
["Collect Tirisgarde Brazier"] = {
1250391,
},
["Collect Dreamweaver Banner"] = {
1250392,
},
["Collect Seed of Ages Cutting"] = {
1250393,
},
["Ranged Sheath [DNT]"] = {
1250397,
1252713,
},
["Generic - Freeze Animation (Combat Wound)"] = {
1250398,
},
["Assassin Revealed"] = {
1250399,
},
["Hold Sword [DNT]"] = {
1250400,
1254383,
},
["Light [DNT]"] = {
1250401,
},
["Full of Electric Eels"] = {
1250406,
},
["Show Off Fire [DNT]"] = {
1250407,
},
["Show Off Arcane [DNT]"] = {
1250408,
},
["[DNT] A"] = {
1250413,
},
["[DNT] B"] = {
1250414,
},
["[DNT] 12.1.7 GM3 - System - Scribe"] = {
1250429,
1250430,
1250431,
},
["11.2 Delves - Ethereals01 - V03 - Energy Pipe: Spawn Spell (Hufton)"] = {
1250435,
},
["[DNT] Tutorial Guardian Accepted"] = {
1250436,
},
["[DNT] Trigger Convo for Steward Farewell"] = {
1250437,
},
["[DNT] Random Aura Picker"] = {
1250463,
},
["Phased Mount"] = {
1250469,
},
["[DNT] Tocho Guardian"] = {
1250470,
},
["[DNT] Tocho Guardian Aura"] = {
1250471,
},
["[DNT] Lyssabel Guardian"] = {
1250472,
},
["[DNT] Lyssabel Guardian Aura"] = {
1250473,
},
["[DNT] Steward Met"] = {
1250475,
},
["[DNT]Removing Disqualified Auras Cheat"] = {
1250479,
},
["Bilebound Ur'zul"] = {
1250481,
},
["Ghastly Ur'zul"] = {
1250482,
},
["Phased Diving Mount"] = {
1250484,
},
["High-Value Beast"] = {
1250486,
},
["Find High-Value Beasts"] = {
1250491,
},
["Tormenting Whispers"] = {
1250492,
},
["[DNT] Release Eel Missile"] = {
1250496,
},
["[DNT] Summon Cosmetic Eel"] = {
1250497,
},
["[DNT] House Denied from Lyssabel - 01"] = {
1250498,
},
["[DNT] House Denied from Lyssabel - 02"] = {
1250500,
},
["[DNT] House Denied from Lyssabel - 03"] = {
1250501,
},
["Emberwing Heatwave"] = {
1250508,
},
["Domestic Phaserover"] = {
1250517,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Guardian"] = {
1250522,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Guardian"] = {
1250525,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Guardian"] = {
1250526,
},
["Lightspire Core"] = {
1250527,
},
["Freightrunner's Flask"] = {
1250533,
},
["Echo of the Evercurse"] = {
1250541,
1264613,
1264626,
1264709,
},
["Mindpiercer's Sigil"] = {
1250546,
},
["Rare 04 - Solo - The Grudge Pit - Fungarian - Cosmetic Channel [DNT]"] = {
1250556,
},
["Void Execution Mandate"] = {
1250557,
},
["Latch's Crooked Hook"] = {
1250561,
1254193,
1254328,
1255298,
1255379,
},
["Uplifting Words"] = {
1250562,
},
["Kroluk's Warbanner"] = {
1250563,
1255816,
},
["Xathuux's Last Roar"] = {
1250564,
1254180,
},
["Angelic Touch"] = {
1250565,
},
["Nalorakk's Rage"] = {
1250567,
1258222,
1258223,
},
["Core Breach"] = {
1250568,
1257692,
},
["Wear Helmet"] = {
1250569,
},
["Collect Replica Altar of Ancient Kings"] = {
1250570,
},
["Collect Silver Hand Banner"] = {
1250571,
},
["Collect Sanctum of Light Hallway Rug"] = {
1250572,
},
["Collect Replica Libram of Ancient Kings"] = {
1250573,
},
["Collect Sanctum of Light Candelabra"] = {
1250574,
},
["Collect Silver Hand Tribute to the Fallen"] = {
1250575,
},
["Collect Silver Hand Weapon Rack"] = {
1250576,
},
["Phase-Lost Slateback"] = {
1250578,
},
["Collect Tirisgarde Banner"] = {
1250579,
},
["Seed of the Devouring Wild"] = {
1250580,
1259351,
1259352,
},
["Jelly Replicator"] = {
1250584,
},
["Ready to Retaliate"] = {
1250586,
},
["Binding Flame"] = {
1250587,
1283373,
},
["Permafrost Reservoir"] = {
1250588,
1260321,
},
["Crawling Plague"] = {
1250589,
1264146,
1264156,
},
["Mycolic Medicine"] = {
1250591,
1264293,
},
["Collect Founder's Point Gravestone"] = {
1250592,
},
["Collect Small Founder's Point Gravestone"] = {
1250593,
},
["Collect Tall Founder's Point Gravestone"] = {
1250594,
},
["Collect Large Founder's Point Gravestone"] = {
1250595,
},
["Whisper of the Duskwraith"] = {
1250596,
1263445,
},
["Heart of Wind"] = {
1250599,
},
["Eye of the Drowning Void"] = {
1250601,
1255476,
},
["Vessel of Souls"] = {
1250602,
1265513,
},
["Sapling of the Dawnroot"] = {
1250604,
},
["[DNT] Console FX"] = {
1250605,
1250606,
},
["Diverting Power..."] = {
1250607,
1250609,
1250610,
1260303,
},
["Throw Gold Fabric [DNT]"] = {
1250608,
},
["Console Power"] = {
1250611,
},
["Throw Purple Fabric [DNT]"] = {
1250612,
},
["Anomalous Force"] = {
1250614,
},
["[DNT] Repair spot triggers"] = {
1250629,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 02 - Close"] = {
1250631,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Tocho - 01 - Close"] = {
1250632,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 02 - Close"] = {
1250633,
},
["[DNT] Housing - Tutorials - House Hunting Time Out Convo - Lyssabel - 01 - Close"] = {
1250634,
},
["Phase Diving Mount"] = {
1250635,
},
["[DNT] Show Energy"] = {
1250642,
1250644,
},
["Takedown"] = {
1250646,
1251703,
1253859,
1253860,
1253862,
1258571,
},
["Ping Repeat Path (DNT)"] = {
1250649,
},
["[DNT] Endeavor Task Personal Highlight"] = {
1250651,
},
["[DNT]Disable Periodic Affix"] = {
1250652,
},
["[DNT] Remove Endeavor Task Personal Highlight"] = {
1250653,
},
["Swarming Hunger"] = {
1250654,
},
["[DNT] Spawn N 1 Loop"] = {
1250656,
},
["[DNT] Channel Up Arcane Energy - Both Hands - No Anim"] = {
1250657,
},
["[DNT] Cosmetic Personal Responsibility Target and Target Rim"] = {
1250659,
1252227,
},
["[DNT] Spawn N2 Loop"] = {
1250660,
},
["[DNT] Spawn N 3 Loop"] = {
1250661,
},
["Frantic Grasp"] = {
1250663,
},
["[DNT] N loop 1 pre"] = {
1250664,
},
["[DNT] Arcane Shield"] = {
1250667,
1297689,
},
["[DNT] N loop 2 pre"] = {
1250669,
},
["[DNT] N loop 3 pre"] = {
1250670,
},
["Arcanomatrix Sieve"] = {
1250671,
},
["[DNT] Channel Up Arcane Energy - Left Hand - No Anim"] = {
1250673,
},
["[DNT] Channel Up Arcane Energy - Right Hand - No Anim"] = {
1250674,
},
["Collect Netherlight Conclave Voidwell"] = {
1250677,
},
["Collect Conclave Pedestal"] = {
1250678,
},
["Collect Netherlight Lightwell"] = {
1250679,
},
["Collect Conjured Altar of the Guardian"] = {
1250680,
},
["Collect Tome of the Corrupt"] = {
1250681,
},
["Collector's Bounty"] = {
1250683,
},
["Radiant Plea"] = {
1250684,
},
["Greedy Emissary"] = {
1250685,
},
["Twisting Obscurity"] = {
1250686,
},
["Eternus's Ambition"] = {
1250687,
1250688,
},
["[DNT] Housing - Tutorials - TEMP Choice Unblocker"] = {
1250690,
},
["[dnt] Void Visions Projection"] = {
1250697,
},
["[DNT] Housing - Tutorials - 02 - Tidying Started"] = {
1250698,
},
["[DNT] Housing - Tutorials - 02 - Tidying Midpoint"] = {
1250699,
},
["[DNT] Housing - Tutorials - 02 - Tidying Complete"] = {
1250700,
},
["[DNT] Housing - Tutorials - 03 - Decorating Started"] = {
1250703,
},
["[DNT] Housing - Tutorials - 03 - Decorating Midpoint"] = {
1250704,
},
["[DNT] Housing - Tutorials - 03 - Decorating Complete"] = {
1250705,
},
["Arcane Ritual"] = {
1250706,
1279710,
},
["Necrotic Convergence"] = {
1250708,
1250713,
1251139,
1251144,
1251611,
1256324,
1263735,
1277556,
},
["Lady Marilin's Arcwine Reserve"] = {
1250711,
1257810,
1257884,
},
["Mending Fence"] = {
1250714,
},
["Kill Credit: Hieron Approached (DNT)"] = {
1250716,
},
["Wrangled... For Now"] = {
1250720,
},
["Everlasting Nosh"] = {
1250721,
},
["Firebolt Barrage"] = {
1250722,
},
["Have a Snack"] = {
1250723,
},
["[DNT] Summon Hunter"] = {
1250730,
},
["Lightgrafted"] = {
1250731,
},
["Unlit Lantern"] = {
1250734,
},
["Mental Anguish"] = {
1250735,
1250737,
},
["Lit Lantern"] = {
1250736,
},
["Thorignir Drake"] = {
1250740,
},
["FX - Helpers - Dawnwell - 01 - Pool - Aura - EZ"] = {
1250743,
},
["Aura of Acuity"] = {
1250745,
1250746,
},
["Summon Storm Feather, Reset (SELF)"] = {
1250749,
1290953,
},
["Night's Embrace"] = {
1250761,
},
["Pain Killer"] = {
1250763,
1250823,
},
["Rare 08 - Solo - Blooming Lattice - Fish, Deep Sea - Speed Increase +Custom Spell 01 Animation [DNT]"] = {
1250771,
},
["Gamescom 2025 [DNT]"] = {
1250774,
},
["Shattering Twilight"] = {
1250803,
1253024,
1253032,
1253911,
1262847,
1262912,
1262974,
1262989,
1263093,
1268992,
1271399,
1271739,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy"] = {
1250804,
},
["False Autonomy"] = {
1250806,
},
["Executive Decision"] = {
1250807,
},
["Soulthirst Venom"] = {
1250808,
1250826,
1251862,
},
["[DNT] Cosmetic - Chamber of the Guardian - Despawn Enemy - Caster"] = {
1250809,
},
["Revealed Power"] = {
1250817,
},
["Strength of Resolve"] = {
1250820,
},
["Hateful Cleaving"] = {
1250824,
},
["Decimus Revealed"] = {
1250827,
},
["Void Exposure"] = {
1250828,
1250832,
1273001,
},
["Potad-Toss"] = {
1250829,
1250831,
},
["[DNT] Cosmetic - Obliterum Forge - Despawn Enemy"] = {
1250830,
},
["Dark Enlightenment"] = {
1250835,
},
["Throw Sequins[DNT]"] = {
1250841,
},
["Fetching"] = {
1250844,
},
["Throw Shears [DNT]"] = {
1250852,
},
["Collect Vrykul Lord's Throne"] = {
1250856,
},
["Collect Legion's Holo-Communicator"] = {
1250858,
},
["Collect Hanging Felsteel Chain"] = {
1250859,
},
["Collect Legion's Fel Torch"] = {
1250860,
},
["Collect Corruption Pit"] = {
1250861,
},
["Collect Legion's Fel Brazier"] = {
1250862,
},
["Add Keystone Affix: Dusk of the Infinite"] = {
1250864,
},
["Add Keystone Affix: Timeways Manifested"] = {
1250865,
},
["Add Keystone Affix: Twilight Reflections"] = {
1250866,
},
["Timerunner's Hearthstone"] = {
1250878,
},
["Leystone Basilisk"] = {
1250879,
},
["Felslate Basilisk"] = {
1250880,
},
["Aquamarine Basilisk"] = {
1250881,
},
["Illidari Dreadstalker"] = {
1250882,
},
["Illidari Blightstalker"] = {
1250884,
},
["Highland Elderhorn"] = {
1250886,
},
["Ensemble: Shoulderguards of the Wastelander Seer"] = {
1250890,
},
["Ensemble: Ancient Capes of the Reshii"] = {
1250891,
},
["Scar of Kathra'natir"] = {
1250892,
1250896,
1251118,
1279081,
1279084,
1322550,
},
["Flier Toss"] = {
1250893,
1250895,
},
["Hellbent Commander"] = {
1250897,
1281559,
},
["The Dark Archangel"] = {
1250898,
1251080,
1251331,
1251343,
1263266,
1276051,
1276052,
},
["Memory of Ysera"] = {
1250906,
1250913,
},
["Timewarped Essence of Wyrmtongue"] = {
1250908,
},
["[PH] Void Ritual"] = {
1250909,
},
["Clairvoyant"] = {
1250914,
},
["Timewarped Wyrmtongue"] = {
1250915,
},
["Ward of the Forest"] = {
1250923,
},
["Swing Net"] = {
1250929,
},
["[DNT] Time Poof"] = {
1250930,
},
["12.0 - DawnWell - FX - Chicken - Aura - City Glow - EZ"] = {
1250933,
},
["[DNT] Remix - Legion - Intro - Q03 - Beckon - Talk to Momentus"] = {
1250960,
},
["Guardian: Valeera (DNT)"] = {
1250962,
},
["Bronze Frenzy"] = {
1250963,
},
["Valeera"] = {
1250964,
},
["[DNT] Mote of Bronze"] = {
1250965,
},
["[DNT] Player Got Orb"] = {
1250970,
},
["Shackles of War"] = {
1250983,
},
["Combo Strikes: Rushing Wind Kick"] = {
1250987,
},
["Dark Radiation"] = {
1250991,
1285211,
1285504,
},
["Spiritbreaker"] = {
1250992,
1251023,
1251024,
1253765,
1253767,
},
["Phase Aura [DNT]"] = {
1250995,
},
["Silvermoon Wartable"] = {
1251016,
},
["Squished"] = {
1251019,
},
["Rift Emergence"] = {
1251021,
1258610,
1258611,
1258622,
},
["Destroying Altar"] = {
1251022,
},
["Mindpierce"] = {
1251029,
},
["Painful Invocation"] = {
1251030,
},
["Collect Vertical Felsteel Chain"] = {
1251031,
},
["[DNT] Drain Chosen"] = {
1251036,
},
["[DNT] Ping Potadpoles"] = {
1251037,
},
["[DNT] Drain Beam"] = {
1251038,
},
["12.0 - Darkwell - FX - Chicken - Pool - Aura - EZ"] = {
1251044,
},
["Vindicator's Judgment"] = {
1251045,
1251046,
1251049,
1251408,
1251427,
},
["Collect Forbidden Fork"] = {
1251048,
1262486,
},
["Your First Mistake"] = {
1251050,
1251051,
1251119,
},
["[DNT] Void Barricade Visual"] = {
1251052,
1254426,
},
["[DNT] Void Focus Cosmetic"] = {
1251057,
},
["Stormbind"] = {
1251059,
1251069,
},
["[DNT] Val'Sharah Nightmare Fog"] = {
1251060,
},
["Twin Disciplines"] = {
1251077,
},
["ModBlood-Stained Blades"] = {
1251079,
},
["Blood-Stained Blades"] = {
1251081,
1251122,
},
["Currency"] = {
1251089,
1251296,
1251591,
1254073,
},
["Infernal Houndmaster"] = {
1251090,
1251704,
},
["Hemorrhaging Strikes"] = {
1251091,
1251683,
},
["[DNT] Witness"] = {
1251094,
},
["Lynx Visual [DNT]"] = {
1251095,
},
["Lynx's Shroud"] = {
1251096,
},
["Attack from the Shadows"] = {
1251101,
1251102,
1251121,
},
["Bloodcrypt Toxin"] = {
1251111,
1251113,
1251120,
1251997,
},
["Ensnared Soul"] = {
1251112,
1251140,
1251291,
1251335,
},
["Cancel {DNT}"] = {
1251117,
},
["[DNT] Ping Brightwing"] = {
1251124,
},
["Venom and Purity"] = {
1251132,
},
["Artisan Mining"] = {
1251134,
1251135,
1251136,
1251137,
},
["[DNT] Antenorian Portal Cosmetic"] = {
1251142,
},
["Glory Granted"] = {
1251143,
},
["Decroding Essence"] = {
1251145,
},
["Artisan Harvesting"] = {
1251147,
1251148,
1251150,
1251151,
},
["Artisan Disenchanting"] = {
1251152,
1257759,
},
["[DNT] Artisan Node"] = {
1251153,
1251154,
1251155,
},
["Artisan Skinning"] = {
1251156,
1251157,
1251158,
1251159,
1257758,
},
["[DNT] Event Bonus - Random Reward"] = {
1251171,
},
["Fearsome Screech"] = {
1251172,
1270857,
},
["Collect Legion Torture Rack"] = {
1251177,
},
["Collect Eredar Lord's Fel Torch"] = {
1251178,
},
["Collect Tusked Leather Tapestry"] = {
1251179,
},
["Collect Razorwind Banner Pelt"] = {
1251180,
},
["Collect Altar of the Corrupted Flames"] = {
1251181,
},
["Collect Draconic Metalshaper's Anvil"] = {
1251182,
},
["Leyline Array"] = {
1251183,
1251558,
1251579,
1251626,
1251804,
1251832,
1255817,
1265841,
},
["Collect Replica Grathardormu's Hammer"] = {
1251184,
},
["Collect Green Thumb's Watering Can"] = {
1251185,
1262485,
},
["Collect Draconic Auctioneer's Lectern"] = {
1251186,
1262487,
},
["Collect Obsidian Warder Pennant"] = {
1251187,
1262488,
},
["Collect Dark Talon Pennant"] = {
1251188,
},
["Collect Roasted Ram Leg"] = {
1251189,
1262489,
},
["Collect Draconic Trader's Cart"] = {
1251190,
1262490,
},
["Collect Artisan's Measuring Scales"] = {
1251191,
},
["Collect War Creche Teaching Crystal"] = {
1251192,
1262491,
},
["Collect Ancient Weyrn Device"] = {
1251193,
},
["Rain of Abundance"] = {
1251194,
1251195,
1251197,
1251254,
1251256,
1270312,
1270327,
1270328,
1270329,
1270335,
1270336,
1270342,
},
["[DNT] Ribbons"] = {
1251196,
},
["Emerging from the Void"] = {
1251199,
},
["Wrest Phantoms"] = {
1251201,
1251204,
},
["Opening a Void Portal"] = {
1251202,
},
["[DNT] Dummy Ping - Summoner"] = {
1251210,
},
["[DNT] Dummy Ping - Wranglers"] = {
1251212,
},
["[DNT] Stay A while - AAL Begin"] = {
1251239,
},
["[DNT] Torentia Flight Transform"] = {
1251241,
1251242,
},
["Treetop Highmountain Eagle"] = {
1251255,
},
["Leyfrost Manasaber"] = {
1251257,
},
["Unlock Abundant Chest"] = {
1251258,
},
["Add Keystone Affix: Tyrannically Fortified"] = {
1251259,
},
["Wave 1 Conversation"] = {
1251261,
},
["Wave 2 Conversation"] = {
1251262,
},
["Wave 3 Conversation"] = {
1251263,
},
["Nightwell Manasaber"] = {
1251264,
},
["Arcberry Manasaber"] = {
1251265,
},
["Fel-Scarred Mana Ray"] = {
1251279,
},
["[DNT] Kill Credit Prep Defense"] = {
1251280,
1276150,
},
["Bloodtooth Mana Ray"] = {
1251281,
},
["Albino Mana Ray"] = {
1251283,
},
["Luminous Mana Ray"] = {
1251284,
},
["Twilight Courser"] = {
1251295,
},
["Golden Sunrunner"] = {
1251297,
},
["Turquoise Courser"] = {
1251298,
},
["Gloomdark Nightmare"] = {
1251300,
},
["[DNT] Explode + Dissolve"] = {
1251301,
},
["Ready to Siphon"] = {
1251303,
},
["Event Prep Start Conversation"] = {
1251304,
},
["Bonesteed of Triumph"] = {
1251305,
},
["Bonesteed of Bloodshed"] = {
1251307,
},
["[DNT] Abundance Tutorial - Q02 - Abandon Spell"] = {
1251308,
1251722,
},
["Bonesteed of Plague"] = {
1251309,
},
["[DNT] RESET - Auras"] = {
1251310,
},
["Bonesteed of Oblivion"] = {
1251311,
},
["Void Claimed"] = {
1251317,
1255751,
1255752,
1255753,
1265478,
},
["Plot Armor"] = {
1251328,
1332067,
1332068,
},
["[dnt] tracking buff for Heals on Hand"] = {
1251330,
},
["Void Teleport"] = {
1251332,
1293823,
1300994,
},
["Elven Bandage"] = {
1251336,
},
["Darkwell Beam"] = {
1251337,
},
["GLORIOUS ABUNDANCE"] = {
1251339,
},
["Defense Samples"] = {
1251344,
},
["Blight Resin"] = {
1251345,
},
["[DNT] Kill Cred: Stage 1"] = {
1251349,
},
["Fairy Queen's Pillow"] = {
1251352,
},
["Collect Silvermoon Privacy Screen"] = {
1251353,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Decor_Screen02.m2"] = {
1251354,
},
["Collect Crimson Lightwood Privacy Screen"] = {
1251355,
},
["Shadow's Advance"] = {
1251358,
1251361,
1253312,
1253691,
1262776,
},
["Endless Agony"] = {
1251359,
1251360,
},
["Heals on Hand"] = {
1251363,
},
["Particularly Speedy"] = {
1251371,
},
["Searing Fireball"] = {
1251372,
},
["Adrenal Overflow"] = {
1251373,
},
["Grim Harvest"] = {
1251374,
1252099,
1252427,
1292601,
1292605,
1292606,
1292610,
1292612,
1332627,
},
["Lingering Stimulant"] = {
1251377,
1332066,
},
["Spatial Anomaly"] = {
1251379,
},
["Rune Matching"] = {
1251382,
},
["Chowdown Seats Empty [DNT]"] = {
1251383,
},
["Gravitational Anomaly"] = {
1251384,
1272378,
},
["Safeguard Prism"] = {
1251386,
1266508,
},
["Sunwell Beam"] = {
1251387,
},
["Safeguard Matrix"] = {
1251388,
1251389,
1294321,
},
["Storming Skyfall"] = {
1251391,
1264788,
},
["Longhorned Sable Talbuk"] = {
1251396,
},
["Garnet Ruinstrider"] = {
1251397,
},
["Longhorned Bleakhoof Talbuk"] = {
1251398,
},
["Longhorned Argussian Talbuk"] = {
1251399,
},
["Longhorned Beryl Talbuk"] = {
1251400,
},
["[DNT] Mechagon Haze"] = {
1251401,
},
["Channel Void"] = {
1251403,
},
["Calibrate Defenses"] = {
1251410,
},
["Activate Defense Positions"] = {
1251411,
},
["<DNT> Bear Mount"] = {
1251421,
},
["Weapons Racked"] = {
1251423,
1295929,
},
["Take Weapons"] = {
1251424,
1295930,
},
["<DNT> Instakill"] = {
1251430,
},
["Burning Blossom"] = {
1251432,
},
["Amani Sunfeather"] = {
1251433,
},
["Photoprotection"] = {
1251435,
},
["Numbing Agent"] = {
1251441,
1332065,
},
["Collect Uncrowned Apothecary's Cabinet"] = {
1251442,
},
["Collect Uncrowned Apothecary's Supplies"] = {
1251443,
},
["Collect Uncrowned Banner"] = {
1251444,
},
["Collect Uncrowned Planning Table"] = {
1251445,
},
["Collect Replica Crucible of the Uncrowned"] = {
1251446,
},
["Collect Stolen Copy of the Blood Ledger"] = {
1251447,
},
["Collect Netherlight Conclave Banner"] = {
1251449,
},
["Collect Replica Altar of Light and Shadow"] = {
1251450,
},
["Collect Replica Word of the Conclave"] = {
1251451,
},
["Collect Scroll of the Conclave"] = {
1251452,
},
["Collect Lush Garden Trellis"] = {
1251453,
},
["Collect Colorful Shroomic Egg"] = {
1251454,
},
["Collect Colorful Dotted Egg"] = {
1251455,
},
["Collect Colorful Striped Egg"] = {
1251456,
},
["Collect Spring Blossom Ceiling Light"] = {
1251457,
},
["Collect Spring Blossom Shelf"] = {
1251458,
},
["Paralytic"] = {
1251462,
1332064,
},
["Bloody Catalyst"] = {
1251465,
1332061,
},
["Pain Is Weakness"] = {
1251466,
1332062,
1332063,
},
["Sorcerous Talent"] = {
1251467,
1332059,
1332060,
},
["Vehicle Invis [DNT]"] = {
1251480,
},
["Berserker Smash"] = {
1251481,
1251502,
},
["Carrying Body - Blood Elf [DNT]"] = {
1251482,
},
["[DNT] Abundance - Collection Bar"] = {
1251494,
},
["Emergency Waygate"] = {
1251499,
1251909,
1254408,
1254409,
},
["Magic Hands [DNT]"] = {
1251501,
},
["Selune's Stormarion Core"] = {
1251503,
},
["Sun's Energy"] = {
1251504,
},
["[DNT] Tender Ping"] = {
1251505,
},
["[DNT] Spotlight Cosmetic"] = {
1251529,
1251561,
1251668,
1251702,
1253973,
1273000,
},
["Wicked Bite"] = {
1251537,
},
["Summon Ethereal Shock Pylon"] = {
1251540,
},
["Echo of the Bravest"] = {
1251542,
},
["[DNT] Tutorial Q02 - Area Trigger"] = {
1251546,
1251548,
},
["[DNT] Dundun Spawn Jump"] = {
1251547,
},
["Portal to Tazavesh"] = {
1251551,
},
["Venom Quills"] = {
1251556,
1251559,
},
["Valeera Sanguinar"] = {
1251557,
},
["[DNT] Dundun's Abundance"] = {
1251560,
1251580,
},
["Summon Black Eye"] = {
1251564,
},
["Dundun's Abundance"] = {
1251566,
},
["Berserker Grip"] = {
1251571,
1251572,
1251573,
1251578,
},
["[DNT] Voidwalker Tank Energy Controller"] = {
1251577,
},
["[DNT] Tutorial - RESET POINTS"] = {
1251581,
1251582,
},
["March of the Endless"] = {
1251583,
1253271,
1253793,
1260980,
1260981,
1264962,
1270429,
1270514,
1270546,
1282091,
1282094,
1282187,
1282240,
1283975,
1283976,
1284007,
},
["Low Health Ping"] = {
1251584,
1264116,
},
["[DNT] Abundance Tutorial - Q02 - Quest Complete"] = {
1251587,
},
["[UNUSE]Whirlwind"] = {
1251589,
},
["Flamefang Pitch"] = {
1251592,
1251595,
1251610,
1251614,
},
["Naloki"] = {
1251593,
},
["Arcane Illumination"] = {
1251594,
1284782,
},
["Infinite Meetings with Moratari"] = {
1251596,
1251602,
},
["Deathshroud"] = {
1251598,
},
["Collect Crimson Crystal Column"] = {
1251604,
},
["Collect Crimson Crystal Core"] = {
1251605,
},
["Collect Crimson Crystal Fragment"] = {
1251606,
},
["[DNT] Random Conversation - Enter"] = {
1251607,
},
["[DNT] Random Conversation - Midway"] = {
1251608,
},
["[DNT] Random Conversation - Exit"] = {
1251609,
},
["Radiant Illumination"] = {
1251613,
},
["[DNT] Abundant Tether"] = {
1251625,
1251710,
1251711,
1251712,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Breakable [DNT]"] = {
1251628,
},
["Amani Windcaller"] = {
1251630,
},
["Ensemble: Villager's Forest Collection"] = {
1251631,
},
["Timewarp Pyroblast"] = {
1251632,
},
["Ensemble: Villager's Seaside Collection"] = {
1251633,
},
["[DNT] Active Conduit"] = {
1251634,
1265868,
},
["Ensemble: Villager's Country Collection"] = {
1251635,
},
["Ensemble: Villager's City Collection"] = {
1251636,
},
["Collect Draconic Crafter's Forge"] = {
1251637,
},
["Collect Small Razorwind Bar Table"] = {
1251638,
},
["Collect Elemental Altar of the Maelstrom"] = {
1251639,
},
["Collect Replica Words of Wind and Earth"] = {
1251640,
},
["Collect Pedestal of the Maelstrom's Wisdom"] = {
1251641,
},
["Collect Farseer's Furs"] = {
1251642,
},
["Collect Maelstrom Banner"] = {
1251643,
},
["Ping Wyrm [DNT]"] = {
1251646,
},
["Siphon Silk"] = {
1251647,
},
["Midnight Crystal"] = {
1251650,
1251651,
1251652,
},
["Dusk Crystal"] = {
1251653,
1251654,
1251655,
},
["Collect Horned Hanging Sconce"] = {
1251656,
},
["Bind Echoes"] = {
1251659,
1251676,
},
["[DNT] Task Highlight Visibility"] = {
1251660,
1282572,
},
["[dnt] Prey Feature - Linear Quest - Q05 - Cleanup Buffs"] = {
1251661,
},
["Relic 05 - Spoke with Commanders - [DNT]"] = {
1251663,
},
["[DNT] Abundance Instructions"] = {
1251664,
},
["[DNT] Bonus Event - Active Aura"] = {
1251677,
},
["Russula's Vision"] = {
1251679,
},
["Highlands Gobbler"] = {
1251680,
},
["[dnt] Hold Crystal"] = {
1251681,
},
["Null Strike"] = {
1251682,
},
["Quirky Turkey"] = {
1251685,
},
["Unbound Shadow"] = {
1251686,
1251701,
},
["[DNT] - Fire"] = {
1251687,
},
["Aubergine Warturkey"] = {
1251689,
},
["Prized Turkey"] = {
1251690,
},
["[DNT] Boss 4 Ready Cosmetics"] = {
1251695,
},
["Cloudpiercer"] = {
1251696,
},
["Frostfall Groveglider"] = {
1251697,
},
["Summoning Sickness"] = {
1251709,
},
["Bottled Rage"] = {
1251715,
1332058,
},
["Strike as One"] = {
1251717,
},
["Two Against Many"] = {
1251718,
},
["[DNT] Fix Fence"] = {
1251719,
},
["[dnt] Hand Crystal"] = {
1251720,
},
["Purple Mana Wyrm"] = {
1251746,
},
["Potadpounce"] = {
1251761,
},
["Cindertuft Groveglider"] = {
1251762,
},
["Gloombough Groveglider"] = {
1251764,
},
["Blossombranch Groveglider"] = {
1251765,
},
["Reflux Charge"] = {
1251767,
1251772,
1251785,
1257836,
1264681,
1282915,
},
["Blue Mana Wyrm"] = {
1251770,
},
["Wrathful Mana Wyrm"] = {
1251771,
},
["Final Pursuit"] = {
1251773,
1251775,
1251797,
1251811,
1256336,
1261361,
},
["Heap of Bronze"] = {
1251776,
},
["Strike As One"] = {
1251779,
},
["Void Mana Wyrm"] = {
1251782,
},
["Presenting Crystal"] = {
1251786,
},
["Spectral Dissolution"] = {
1251787,
},
["Cosmic Fracture"] = {
1251789,
1251807,
},
["[dnt] Astalor Absorbs Blood Crystal"] = {
1251796,
},
["Consuming Earth"] = {
1251799,
},
["[DNT] Create Purple Hawkstrider"] = {
1251816,
},
["Light Company Guidon"] = {
1251817,
1262496,
},
["Heart of Ancient Hunger"] = {
1251822,
1262753,
},
["Akil'zon's Updraft"] = {
1251827,
},
["Soulrot"] = {
1251828,
1251833,
},
["Explosive Core"] = {
1251837,
1251845,
},
["Judgment of the Righteous"] = {
1251840,
},
["[DNT] Create Amber Treeflitter"] = {
1251851,
},
["[DNT] Create Blue Mana Wyrm"] = {
1251852,
},
["Manifest Darkness"] = {
1251853,
},
["[DNT] Create Purple Mana Wyrm"] = {
1251854,
},
["[DNT] Create Holy Red Mana Wyrm"] = {
1251856,
},
["[DNT] Create Green Dragonhawk"] = {
1251858,
},
["[DNT] Create Black Snaplizard"] = {
1251860,
},
["[DNT] Create Pangolil"] = {
1251861,
},
["[DNT] Create Striped Light Ferret"] = {
1251865,
},
["[DNT] Create Dark Swamp Frog"] = {
1251866,
},
["[DNT] Create Brown Amani Eagle"] = {
1251867,
},
["[DNT] Create Tan Potadpole"] = {
1251868,
},
["[DNT] Create Blue Baby Sporebat"] = {
1251869,
},
["[DNT] Create Tan Grovecrawler"] = {
1251870,
},
["[DNT] Create Caterpillar Pet"] = {
1251872,
},
["[DNT] Create Green Swamp Leech"] = {
1251873,
},
["[DNT] Create Void Mana Wyrm"] = {
1251874,
},
["[DNT] Create Blue Tick"] = {
1251875,
},
["Gift of an Ancient Guardian"] = {
1251876,
1251877,
},
["Collect Painted Wood Scraps"] = {
1251879,
},
["Collect Painted Wood Scrap Pile"] = {
1251880,
},
["Collect Cenarion Arch"] = {
1251881,
},
["Collect Earthen Ring Scouting Map"] = {
1251882,
},
["Collect Maelstrom Chimes"] = {
1251884,
},
["Ensemble: Forged Warmonger's Cloth Armor"] = {
1251895,
},
["Ensemble: Forged Warmonger's Leather Armor"] = {
1251896,
},
["Ensemble: Forged Warmonger's Mail Armor"] = {
1251897,
},
["Ensemble: Forged Warmonger's Plate Armor"] = {
1251898,
},
["Arsenal: Forged Warmonger's Weapons"] = {
1251899,
},
["Collect Bel'ameth Traveler's Pack"] = {
1251901,
},
["Voidstone Barrier"] = {
1251903,
},
["[DNT] Ping Blight Bunny"] = {
1251910,
},
["[DNT] No Chronostabilizing"] = {
1251911,
},
["[DNT] Stabilizer Beam"] = {
1251913,
},
["Dusk Frights"] = {
1251917,
1251918,
1251921,
1251941,
1251949,
1281634,
1281637,
1282723,
1282724,
},
["Lightforged"] = {
1251920,
},
["Emerrrgl"] = {
1251934,
},
["Depthsroot"] = {
1251939,
},
["Raise a Toast"] = {
1251943,
},
["Fury Strike"] = {
1251952,
},
["Cyclone Axe"] = {
1251953,
1251982,
},
["Dissolve Away"] = {
1251980,
},
["Voidstone Shielding Array"] = {
1251983,
1252022,
},
["[DNT] Grapple Point"] = {
1251985,
},
["[DNT] Valeera Bark - Charge"] = {
1251988,
},
["Examining Sunflower..."] = {
1251999,
},
["[DNT] Dummy Sound Aura"] = {
1252001,
},
["Ancient Imps"] = {
1252002,
},
["Ancient Imp"] = {
1252008,
},
["[DNT] Arcane Craft"] = {
1252016,
},
["Whispering Chair"] = {
1252019,
1252021,
1264957,
},
["Brewgarden - Horde [DNT]"] = {
1252020,
},
["[DNT] Void Breach"] = {
1252025,
1277019,
},
["[DNT] Cosmetic - Aln Dust Sparkles"] = {
1252028,
},
["Haunted?"] = {
1252029,
1266270,
},
["[DNT] Potatoad Jump Charge"] = {
1252033,
1252581,
},
["Generic - SpellVisual: EmoteWork w/ Pickaxe, Inherit Alpha, Diffusion, and Materials (Hufton)"] = {
1252045,
},
["[DNT] Test Level Up Houses"] = {
1252051,
},
["Ensemble: Prized Warmonger's Cloth Armor"] = {
1252052,
},
["Ensemble: Prized Warmonger's Leather Armor"] = {
1252055,
},
["Ensemble: Prized Warmonger's Mail Armor"] = {
1252056,
},
["Ensemble: Prized Warmonger's Plate Armor"] = {
1252057,
},
["Arsenal: Prized Warmonger's Weapons"] = {
1252059,
},
["Cosmetic Portal"] = {
1252060,
},
["Entropic Leech"] = {
1252062,
},
["Generic: Hammering w/ Hammer, Inherit Alpha (Hufton)"] = {
1252063,
},
["Ensemble: Astral Warmonger's Cloth Armor"] = {
1252066,
},
["Explosive Shriek"] = {
1252067,
1277773,
1277774,
},
["Ensemble: Astral Warmonger's Leather Armor"] = {
1252068,
},
["Ensemble: Astral Warmonger's Mail Armor"] = {
1252069,
},
["Ensemble: Astral Warmonger's Plate Armor"] = {
1252070,
},
["Arsenal: Astral Warmonger's Weapons"] = {
1252071,
},
["Dark Beckoning"] = {
1252072,
1252074,
1252076,
1252134,
1280168,
},
["Begone!"] = {
1252079,
1252081,
1252085,
},
["Glowing With Abundance"] = {
1252080,
},
["[DNT] Material Node - Health Aura"] = {
1252082,
1252084,
1252118,
1252133,
1252139,
1252140,
1258190,
1273008,
},
["Untangling Circuits"] = {
1252086,
},
["Dismiss Tome"] = {
1252088,
},
["Ensemble: Tidesoaked Battlegear"] = {
1252090,
},
["Curse of Dread"] = {
1252095,
1260197,
},
["Severe Thunder"] = {
1252096,
},
["Cutting Vines"] = {
1252109,
},
["Ping RP (DNT)"] = {
1252113,
1269293,
1269295,
1269299,
1271670,
},
["Consumption Brand"] = {
1252114,
1252115,
},
["[DNT] Exit Taxi"] = {
1252120,
1252123,
},
["Undermine Electrician's Practice Board"] = {
1252121,
},
["Hidey-Hole"] = {
1252124,
},
["Rebind"] = {
1252125,
},
["Phoenix Rising"] = {
1252136,
1252143,
1252144,
},
["Find Crystals Ping (DNT)"] = {
1252142,
},
["Crystal Hunt"] = {
1252145,
},
["[DNT] Throw Head"] = {
1252146,
1258977,
},
["Collect [DNT] [AUTOGEN] 12BE_BloodElf_Structure_Statue01_Mirrored.m2"] = {
1252150,
},
["Nullzone Implosion"] = {
1252157,
1285954,
},
["[DNT] Waygate Make Active"] = {
1252161,
},
["[DNT] Patram's Elite Guard"] = {
1252181,
},
["Summon Stormarion Maintenance"] = {
1252184,
},
["Mop"] = {
1252187,
},
["Odyn's Chosen"] = {
1252193,
},
["Empyreal Orders"] = {
1252198,
},
["[DNT]Generic Full Energy (120 sec)"] = {
1252201,
},
["Boon of Azerothian Blessings"] = {
1252202,
},
["Summon Singularity Conniver"] = {
1252203,
},
["Leech Veil"] = {
1252204,
1252211,
1252213,
1252218,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Tripped (Hufton)"] = {
1252209,
},
["Overcome with Anguish"] = {
1252210,
1254860,
1274306,
},
["12.0 Delves - TwilghtsBlade02 - V01 - Lever: Spawn Spell (Hufton)"] = {
1252212,
},
["[DNT] Grant Kill Credit in Radius: Good Neighbor [5]"] = {
1252225,
},
["Magic Pet Clicker"] = {
1252228,
},
["Entrance [DNT]"] = {
1252379,
1293663,
},
["Collect Shadowmoon Open-Air Shed"] = {
1252380,
},
["Collect Draenic Fencepost"] = {
1252381,
},
["Collect Draenic Ottoman"] = {
1252382,
},
["Collect Pandaren Wooden Cart"] = {
1252384,
1262462,
},
["Collect Commander's Kafa Mug"] = {
1252385,
1262467,
},
["Collect Ceramic Kafa Mug"] = {
1252386,
},
["Collect Dalaran Kafa Grinder"] = {
1252387,
1262471,
},
["Subduing Blow"] = {
1252390,
},
["Spirit of K'aresh"] = {
1252394,
},
["Collect Embroidered Embaari Tent"] = {
1252395,
},
["Collect Draenic Wooden Table"] = {
1252396,
},
["Collect Square Draenic Table"] = {
1252397,
},
["Collect Shadowmoon Greenhouse"] = {
1252398,
},
["Collect Draenic Wooden Wall Shelf"] = {
1252399,
},
["Collect Elodor Armory Rack"] = {
1252400,
},
["Collect Draenei Stargazer's Telescope"] = {
1252401,
},
["Collect Draenethyst Lantern"] = {
1252402,
},
["Collect \"Dawning Hope\" Mosaic"] = {
1252403,
},
["Dreadbellow"] = {
1252406,
},
["Blastbolt"] = {
1252409,
},
["Nullwark Blast"] = {
1252414,
1252417,
1252425,
1252429,
},
["Prodigy's Nova"] = {
1252416,
},
["Grave Marker"] = {
1252420,
1263823,
1263831,
1263834,
1263837,
1263841,
1263865,
1306419,
1306423,
},
["Crash Lightning (Unleashed)"] = {
1252431,
},
["Collect Small Karabor Fountain"] = {
1252441,
},
["Collect Moon-Blessed Barrel"] = {
1252442,
},
["Collect Draenic Basin"] = {
1252443,
},
["Flailstorm"] = {
1252450,
1252621,
1252622,
1252628,
1282676,
1282677,
1282678,
1282679,
},
["Spinner (Vehicle)"] = {
1252452,
},
["Teleport - Stormwind [DNT]"] = {
1252453,
},
["Teleport - Orgrimmar [DNT]"] = {
1252454,
},
["[DNT] Intro - Class - Choose Witch"] = {
1252462,
},
["[DNT] Intro - Class - Choose Monster Hunter"] = {
1252471,
},
["[DNT] Intro - Class - Choose Inquisitor"] = {
1252474,
},
["Spawn Treasure [DNT]"] = {
1252475,
1252476,
1277269,
1286087,
},
["Free From Webs"] = {
1252478,
},
["Climbing Vine"] = {
1252479,
},
["[DNT] Interact Visual"] = {
1252480,
},
["[DNT] Oil Spill Clean Ping"] = {
1252483,
},
["[DNT] Summon Oil Spill p2"] = {
1252484,
},
["[DNT] Summon Oil Spill p1"] = {
1252485,
},
["Hasty Hunt"] = {
1252486,
},
["Focused Hunt"] = {
1252487,
},
["Masterful Hunt"] = {
1252488,
},
["Versatile Hunt"] = {
1252489,
},
["Clean Oil Spill"] = {
1252490,
},
["[DNT] Clean Oil Spill Override"] = {
1252491,
},
["[DNT] Apply Oil Clean Override Area"] = {
1252492,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Tripped (Hufton)"] = {
1252510,
},
["[DNT] Altar - Auto-Collect Missile"] = {
1252513,
1252520,
1252521,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Tripped (Hufton)"] = {
1252518,
},
["Memory [DNT]"] = {
1252519,
1255961,
},
["Orbital Burst"] = {
1252522,
1252701,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Tripped (Hufton)"] = {
1252523,
},
["Blessing of the Capybara"] = {
1252524,
},
["Cosmetic Orb"] = {
1252528,
1264178,
1264179,
},
["Ingrediants Gathered"] = {
1252529,
},
["[DNT] Dak Departs"] = {
1252530,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Tripped (Hufton)"] = {
1252531,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Tripped (Hufton)"] = {
1252533,
},
["(DNT) Cosmetic - Sleep Zzz - Primal Dog"] = {
1252534,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Tripped (Hufton)"] = {
1252538,
},
["World Soul"] = {
1252540,
},
["Dissociated"] = {
1252541,
},
["Butchery!"] = {
1252542,
},
["[dnt] Silvermoon gardener loop - Shovel"] = {
1252547,
},
["Uproot Carrot"] = {
1252550,
},
["[DNT] Bomb Spore VFX"] = {
1252551,
1252553,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area"] = {
1252552,
},
["Falling Shadows"] = {
1252555,
1252715,
1252886,
1252887,
},
["[dnt] Silvermoon gardener loop - spade dig"] = {
1252556,
},
["12.0 Z1 - Silvermoon Spawning - Cosmetic - Fire Beam Channel (RRN)"] = {
1252557,
},
["Into The Dream"] = {
1252560,
1252570,
1252572,
1252580,
1252584,
1252585,
1252588,
1252608,
1252679,
1270967,
},
["[dnt] Cosmetic - Read Book"] = {
1252561,
},
["Shredding Pounce"] = {
1252564,
1252567,
},
["Wind Bobbin"] = {
1252574,
},
["Spent Wyrm Name Override [DNT]"] = {
1252579,
},
["[dnt] Silvermoon artist loop - painting actively"] = {
1252582,
1298365,
},
["Orb Generation"] = {
1252593,
1252605,
},
["Rooting Through Barrel"] = {
1252603,
1252619,
1252620,
},
["Coalesced Death"] = {
1252611,
},
["Exit The Dream"] = {
1252615,
1252682,
1252689,
1252692,
},
["Sit (ground) + Hold Wine [DNT]"] = {
1252623,
},
["Luring the entity..."] = {
1252626,
},
["Ambush Command!"] = {
1252629,
1252643,
1252644,
},
["Waverly's Crown"] = {
1252632,
},
["[DNT] Creature Blocker"] = {
1252636,
},
["Azure Drakefire"] = {
1252638,
},
["Collect Telredor Recliner"] = {
1252639,
},
["Collect Razorwind Cooking Grill"] = {
1252640,
},
["Collect Argussian Circular Rug"] = {
1252647,
},
["Collect Draenei Farmer's Trellis"] = {
1252648,
},
["Collect Draenic Fence"] = {
1252649,
},
["Collect Emblem of the Naaru's Blessing"] = {
1252651,
},
["Collect Draenethyst Sconce"] = {
1252652,
},
["Collect Grand Draenethyst Lamp"] = {
1252653,
},
["Lure Visual [DNT]"] = {
1252654,
1285808,
},
["[DNT] Death Sequence"] = {
1252657,
},
["[DNT] Treasure Hunting Beacon"] = {
1252658,
},
["[DNT] I am prepared to die"] = {
1252659,
},
["Tome of Combat Training"] = {
1252671,
1253373,
},
["Crush Souls"] = {
1252672,
1252675,
1252676,
1252683,
1252704,
1252729,
1254347,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Tripped (Hufton)"] = {
1252674,
},
["[DNT] Boss Whirlwind Knockback"] = {
1252677,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 01 [DNT]"] = {
1252678,
},
["Treasure - Unique, Simple 02 - The Cradle - Flavor - Throw Water 02 [DNT]"] = {
1252680,
},
["12.0 Delves - TwilightsBlade02 - V01 - Summoner: Spawn Spell, Big (Hufton)"] = {
1252681,
},
["Cosmetic Void Cloud"] = {
1252684,
},
["Enter the Fray"] = {
1252685,
1252686,
1252687,
1252688,
1252694,
1252697,
},
["Gale Surge"] = {
1252690,
1252691,
1252733,
1258216,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Tripped (Hufton)"] = {
1252693,
},
["Null Vanguard"] = {
1252703,
},
["Illegal Cosmic Emitter"] = {
1252705,
1252710,
1252711,
1252744,
1252747,
1252831,
},
["[DNT] Z Axis Check"] = {
1252707,
},
["[DNT] Scale - 600%"] = {
1252712,
},
["[DNT] Void Assaults - System - Minor Scenario Eligible"] = {
1252717,
},
["[DNT] Scale 500%"] = {
1252718,
1253753,
},
["Mycelial Attunement"] = {
1252719,
},
["[DNT] Mod Speed -80%"] = {
1252720,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player"] = {
1252721,
},
["Cell State 01"] = {
1252728,
},
["Cell State 02"] = {
1252730,
1252926,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 01: Interact, Untripped (Hufton)"] = {
1252732,
},
["Path of the Mongoose"] = {
1252742,
},
["Infinite Knowledge"] = {
1252745,
},
["[DNT] Fishing (Brain channel version)"] = {
1252746,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 02: Interact, Untripped (Hufton)"] = {
1252748,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 03: Interact, Untripped (Hufton)"] = {
1252749,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 04: Interact, Untripped (Hufton)"] = {
1252750,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 05: Interact, Untripped (Hufton)"] = {
1252751,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 06: Interact, Untripped (Hufton)"] = {
1252752,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 07: Interact, Untripped (Hufton)"] = {
1252753,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 08: Interact, Untripped (Hufton)"] = {
1252754,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 09: Interact, Untripped (Hufton)"] = {
1252755,
},
["Orbital Rupture"] = {
1252757,
1252758,
},
["Lightbound Passage"] = {
1252762,
1252764,
1252767,
1252808,
1252810,
1252838,
},
["Harpoon Rope - Channel"] = {
1253139,
1260097,
1293632,
1293634,
},
["[DNT] Force Reaction - Make Captured Creatures Appear Hostile"] = {
1252768,
},
["Prop Hunt - Player Aura - Player - Hiding"] = {
1252773,
},
["12.0.5 Event - Prop Hunt - Player Aura - Player - Seeking"] = {
1252774,
},
["Learn Argent Pets [DNT]"] = {
1252775,
},
["Timer Display"] = {
1252778,
},
["[DNT]Energy Visual Override"] = {
1252781,
1263309,
},
["[DNT]Energize Aura"] = {
1252783,
1252869,
1253524,
1253546,
},
["[DNT] Food Looted"] = {
1252784,
1252785,
},
["Bring Her Home"] = {
1252789,
},
["12.0.5 Event - Prop Hunt - Player - Port out of play area"] = {
1252795,
},
["Lament"] = {
1252796,
},
["Biological Vacuum"] = {
1252797,
1252799,
},
["Wave Slash"] = {
1252798,
},
["Expunging Strike"] = {
1252802,
1252806,
},
["Prey Drop"] = {
1252809,
},
["[DNT] Pathing Aura"] = {
1252812,
},
["Claws of Halazzi"] = {
1252814,
},
["Jan'alai's Flames"] = {
1252817,
},
["Akil'zon's Cry of Victory"] = {
1252818,
},
["Bursting Bounty Bundle"] = {
1252822,
1252858,
},
["Debilitating Reciprocation"] = {
1252824,
1252826,
},
["Stop Dundun"] = {
1252827,
},
["Void Gash"] = {
1252828,
1255434,
},
["Gut-Wrenching Shock"] = {
1252829,
},
["Dust Cloud (DNT)"] = {
1252830,
},
["Nalorakk's Call to War"] = {
1252832,
1257183,
},
["[DNT] Ghost VFX"] = {
1252833,
},
["Collect Netherlight Command Map"] = {
1252835,
},
["Collect Tusked Weapon Stand"] = {
1252836,
},
["Cosmetic - Void Beam [DNT]"] = {
1252837,
1253102,
1265050,
1266272,
},
["Collect Jagged Orgrimmar Trellis"] = {
1252839,
},
["Collect Hide-Covered Bench"] = {
1252840,
},
["Calm Waters"] = {
1252841,
},
["[DNT] Green Spirit VFX"] = {
1252842,
},
["12.0.5 Event - Prop Hunt - Label Bunny - New Round"] = {
1252845,
},
["Domineer"] = {
1252846,
1252848,
1252860,
1252861,
1260216,
1260217,
1273084,
1273085,
1273086,
1281780,
1281783,
},
["Learn Argent Pets"] = {
1252847,
},
["Soulrending Roar"] = {
1252849,
1253788,
1253804,
1253809,
1253820,
1253822,
1253839,
1254266,
1254281,
},
["Domineering Energy"] = {
1252856,
1260224,
1273087,
1281785,
},
["Rended Soul"] = {
1252857,
1259708,
1259713,
},
["Arcane Leatherworking (DNT)"] = {
1252859,
},
["[DNT] Energy Visual Override"] = {
1252867,
1253526,
1253545,
},
["Multi-Shrink Ray"] = {
1252868,
},
["Collect Draenic Forge"] = {
1252870,
},
["Red Moon"] = {
1252871,
1253582,
},
["[PH] Attacker Aura - Tree A"] = {
1252872,
},
["Soothing Rain"] = {
1252874,
},
["Double Dip"] = {
1252882,
},
["Devour the Unworthy"] = {
1252883,
1252884,
1257980,
1259359,
1259360,
1259361,
1271684,
},
["[DNT] Death Prevention Aura"] = {
1252888,
1252889,
1254591,
1260465,
1286337,
1286347,
1286361,
1286362,
1286366,
1286370,
1286371,
1286372,
1286373,
1286375,
1286389,
1297732,
1313557,
1313626,
1313632,
1314363,
1314577,
1318371,
1320570,
1320585,
},
["Forest Roots"] = {
1252891,
},
["[DNT] Treasure Hunt Placement"] = {
1252892,
},
["[DNT] Remaining Creature Highlight"] = {
1252900,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
