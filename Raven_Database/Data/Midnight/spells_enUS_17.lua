local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["DNT Countdown Timer"] = {
412445,
430559,
1238959,
1240032,
1320111,
},
["Flaying Claws"] = {
412448,
412449,
},
["[DNT] Thomas Finds Stone Conversation"] = {
412451,
},
["Subjugating Demon"] = {
412453,
},
["Blend In"] = {
412454,
},
["Subjugate Cancel [DNT]"] = {
412458,
},
["Risen"] = {
412468,
},
["[DNT] Cover Death Transformation"] = {
412472,
},
["Volcanic Overload"] = {
412474,
412476,
412482,
412490,
},
["Cryomancer Hat"] = {
412484,
},
["Tongues of Flame"] = {
412486,
},
["Pyromancer Hat"] = {
412487,
},
["Tummy Fish"] = {
412489,
},
["Archmage Hat"] = {
412491,
},
["Arm-Ageddon"] = {
412492,
412493,
412494,
},
["Legs Of Steel"] = {
412495,
412496,
},
["Stagnating Pool"] = {
412497,
412498,
},
["Dragon Howl"] = {
412500,
},
["Aura: Cinnamon Scent"] = {
412512,
},
["[DNT] Summon Legion You"] = {
412515,
},
["Aura: Invisible Scent"] = {
412517,
},
["[DNT] Cancel Legion You Aura"] = {
412520,
},
["Winner - Pulse"] = {
412523,
},
["Obsidian Legend's Pennant"] = {
412530,
},
["Path of the Naaru"] = {
412555,
},
["Winner - Pose"] = {
412561,
421062,
},
["Winner - Pose b"] = {
412568,
},
["[DNT]Conduit Stalker Inactive Visual Aura"] = {
412575,
},
["[DNT] Kill Credit: Suzannah Soulstone"] = {
412576,
},
["[DNT] Thomas Reunites With Suzannah"] = {
412577,
},
["[DNT]Conduit Stalker Active Visual Aura"] = {
412578,
},
["(DNT) Travel Instantly to Valdrakken"] = {
412579,
},
["[DNT] Cultist Stuns Thomas"] = {
412588,
414012,
},
["Freeing Soul"] = {
412592,
413009,
413032,
},
["[DNT] Kill Credit: Gina Soulstone"] = {
412594,
},
["[DNT] Kill Credit: Joel Soulstone"] = {
412596,
},
["Druid Hat"] = {
412606,
},
["[DNT] Headless Horseman Spawn Cosmetic"] = {
412608,
},
["[DNT] Complete Quest Cancels"] = {
412615,
},
["[DNT] Shadowflame Tank Broken"] = {
412617,
},
["Ebon Stride"] = {
412618,
},
["Dummy - Interact Spell on Creature Record [DNT]"] = {
412619,
},
["Shadowflame Spurt"] = {
412622,
412627,
412628,
},
["Shadowflame Spill"] = {
412625,
},
["Sundered Flame Banner"] = {
412626,
412631,
412633,
},
["[DNT] Laura's Test Spell"] = {
412630,
},
["Light Maintain Aura - Small"] = {
412634,
442506,
},
["Contribute Radiant Remnant"] = {
412635,
412638,
415778,
415780,
416073,
416074,
416100,
416859,
426045,
426083,
426092,
426119,
426128,
426135,
426139,
426163,
426164,
431254,
431257,
431260,
431261,
431262,
431945,
431947,
432019,
432020,
433208,
433209,
433210,
433321,
436872,
436873,
436877,
436912,
436914,
436915,
436916,
442523,
442524,
},
["Size Adjust"] = {
412639,
442504,
},
["Light Trigger - Small"] = {
412640,
442563,
},
["[DNT] Legion You Active Aura"] = {
412641,
},
["Ethereal Transmogrifier"] = {
412643,
},
["Light Maintain Aura - Large"] = {
412646,
442514,
},
["Light Maintain Aura - Biggest"] = {
412647,
442515,
},
["Light Trigger - Large"] = {
412649,
442582,
},
["Light Trigger - Biggest"] = {
412650,
442586,
},
["[DNT] Legion You Gear"] = {
412659,
},
["Destructive Wave"] = {
412661,
},
["[DNT] Flame Additive"] = {
412663,
},
["[DNT] Shadow Additive"] = {
412664,
},
["Taking Gold"] = {
412665,
},
["Light Maintain Aura - Medium"] = {
412666,
442509,
},
["Light Trigger - Medium"] = {
412667,
442574,
},
["Little Pinch"] = {
412669,
},
["[DNT] Base Sword visual"] = {
412670,
},
["Many Pinches"] = {
412672,
412674,
},
["[DNT] Sword Transform Trigger"] = {
412676,
},
["Aura Stack"] = {
412677,
442519,
},
["Big Pinch"] = {
412678,
},
["Shandris Guardian [DNT]"] = {
412679,
412682,
412752,
412753,
},
["Stack Timer"] = {
412680,
442548,
},
["Stack Remover"] = {
412681,
442549,
},
["Salma Saldean Breadbasket Guild Name Override [DNT]"] = {
412683,
},
["Farmer Saldean Breadbasket Guild Name Override [DNT]"] = {
412684,
},
["Sword Summon"] = {
412690,
},
["Fire Visual [DNT]"] = {
412691,
413261,
414776,
433755,
473693,
1218518,
},
["Relentless Hunger"] = {
412695,
412697,
412699,
412762,
},
["Close Enough"] = {
412701,
},
["Close Enough Cancel"] = {
412702,
},
["Timelessness"] = {
412710,
412712,
1289631,
},
["Interwoven Threads"] = {
412713,
},
["Show Me Your Strength"] = {
412716,
417080,
},
["[DND] Quest Credit Check"] = {
412717,
},
["Tomorrow, Today"] = {
412723,
},
["Sentinel's Shroud"] = {
412731,
412766,
412804,
},
["Unyielding Domain"] = {
412733,
},
["Area Visual [DNT]"] = {
412739,
412743,
414060,
414061,
},
["Clone Testing [DNT]"] = {
412741,
},
["Visible Test Aura [DNT]"] = {
412742,
},
["X.X Hunter - Pet Model Test - Test Spell - SJC"] = {
412744,
},
["Point Visual [DNT]"] = {
412745,
},
["Light Charge Remover"] = {
412746,
},
["Binding Light"] = {
412747,
415223,
},
["Light Charges"] = {
412748,
},
["Carrying Time-Lost Cub"] = {
412760,
},
["Incarnate"] = {
412761,
421830,
421831,
431905,
},
["[DNT] Spider Tank Death Explosion"] = {
412764,
},
["[DNT] AICast: Pings"] = {
412765,
},
["Five Whelpling Shadowflame Crests"] = {
412767,
},
["Anachronistic Decay"] = {
412768,
412769,
},
["[DNT] Cancel Bear Cub Aura"] = {
412771,
},
["Corrupted Dominion"] = {
412772,
412777,
412794,
},
["Ten Whelpling Shadowflame Crests"] = {
412773,
},
["Drum Solo"] = {
412775,
412778,
412781,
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
["Sharper Claws"] = {
412795,
},
["Quicker Reflexes"] = {
412796,
},
["Bigger Brain"] = {
412799,
},
["Nimbler Joints"] = {
412801,
},
["Thicker Skin"] = {
412802,
},
["Blight Spew"] = {
412803,
412806,
412810,
},
["[DNT] Set Daily Flag for WDC"] = {
412807,
},
["[DNT] Summon Guardian: Maiev Shadowsong"] = {
412808,
412809,
},
["Delivering"] = {
412811,
},
["[DNT] Pre-RP Transform"] = {
412812,
},
["[DNT] RP Transform"] = {
412813,
},
["Charm The Crowd"] = {
412819,
},
["[DNT] On Platform"] = {
412821,
},
["Larger Muscles"] = {
412828,
},
["Fluffier Fur"] = {
412829,
},
["Stronger Glutes"] = {
412832,
412847,
412848,
417637,
417638,
},
["Keener Vision"] = {
412833,
},
["Mightier Heart"] = {
412834,
},
["Scorching Revelation"] = {
412837,
412838,
412927,
},
["Wave To Your Fans"] = {
412844,
417109,
},
["Ulderoth Mutagen Orb"] = {
412846,
},
["Sneaky Pete!"] = {
412853,
412854,
},
["Queue for the Leeching Vaults"] = {
412855,
},
["Queue for the Reliquary of Opulence"] = {
412856,
},
["Queue for Blood from Stone"] = {
412857,
},
["Queue for an Audience with Arrogance"] = {
412858,
},
["Queue for the Jailer's Vanguard"] = {
412859,
},
["Queue for the Dark Bastille"] = {
412860,
},
["Queue for Shackles of Fate"] = {
412861,
},
["Queue for the Reckoning"] = {
412862,
},
["Queue for Cornerstone of Creation"] = {
412863,
},
["Queue for Ephemeral Plains"] = {
412864,
},
["Queue for Domination's Grasp"] = {
412865,
},
["Queue for the Grand Design"] = {
412866,
},
["Ritual [DNT]"] = {
412870,
},
["Umbral Detonation Achievement Aura [DNT]"] = {
412871,
},
["Falling Boulder"] = {
412873,
412874,
},
["Fiery Meteor Achievement Aura [DNT]"] = {
412878,
},
["Shadowflame Residue Sack"] = {
412880,
},
["Large Shadowflame Residue Sack"] = {
412881,
},
["Warding Flame"] = {
412887,
},
["[DNT]Unstable Embers"] = {
412890,
413110,
},
["Blistering Eruption"] = {
412895,
412901,
412902,
412903,
412905,
1241114,
1241116,
1241117,
1241118,
1241121,
},
["[DNT] Excavator Drill Emote"] = {
412896,
},
["Blistering Twilight Achievement Aura [DNT]"] = {
412899,
},
["Light Charging added (add 1 Charge) Pt2. (MDE)"] = {
412904,
},
["[DNT] Kill Credit: Cultist Appears"] = {
412908,
},
["Charm of Intelligence"] = {
412909,
1239887,
1239890,
},
["Analyzing Goblet"] = {
412910,
},
["Light Charging Missile (Visual) Pt1.  (MDE)"] = {
412911,
},
["Crimson Legend's Pennant"] = {
412912,
},
["[DNT] Q01 - Relic Visual"] = {
412913,
},
["[DNT] Evil Chromie - Track Player Clones Spawned"] = {
412915,
},
["Meat&Bone"] = {
412916,
},
["Blacktalon Battleshout [DNT]"] = {
412917,
},
["Spawn Shadowflame Remnant [DNT]"] = {
412918,
},
["[DNT] Arcane Familiar - Visual"] = {
412919,
},
["Binding Grasp"] = {
412920,
412922,
412924,
},
["[DNT] Research Familiar - Split Up"] = {
412921,
412926,
412931,
},
["[DNT] Timeport to Feralas"] = {
412923,
},
["Molten Slam"] = {
412928,
412963,
412995,
413011,
427432,
},
["[DNT] Timeport to Everywhere Inn"] = {
412929,
419247,
419449,
},
["Summon Shadowflame Remnant [DNT]"] = {
412932,
},
["Stuffed With Knowledge"] = {
412934,
420397,
420398,
},
["[DNT] Spider Tank Electric Emote"] = {
412940,
},
["Loa wearing Mask [DNT]"] = {
412942,
421522,
},
["Molten Earth"] = {
412943,
},
["Casing the Scene"] = {
412945,
412946,
414779,
414780,
415502,
415503,
415782,
415783,
415885,
415886,
415978,
415980,
416292,
416293,
416306,
416307,
416442,
416443,
416444,
416445,
416657,
416658,
416659,
416660,
418377,
418378,
418379,
418380,
418702,
418703,
418704,
418705,
421568,
421569,
421572,
421577,
},
["Gain Clue"] = {
412948,
412959,
412962,
413034,
413238,
413953,
413954,
415551,
415553,
415585,
415589,
415594,
415891,
415892,
415895,
415907,
415909,
416294,
416296,
416298,
416299,
416300,
416354,
416355,
416356,
416357,
416358,
416627,
416628,
416629,
416630,
416631,
418369,
418370,
418371,
418372,
418373,
418695,
418696,
418697,
418698,
418700,
421550,
421551,
421565,
421566,
421567,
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
["Shadowflame Remnant Spawn Achievement Aura [DNT]"] = {
412978,
},
["Timeport to The Temple of Order"] = {
412980,
},
["Fire Specimen Vial Transform [DNT]"] = {
412981,
},
["Shadow Specimen Vial Transform [DNT]"] = {
412982,
},
["Shadowflame Specimen Vial Transform [DNT]"] = {
412983,
},
["Rogue Waves Precast VFX"] = {
412984,
412985,
},
["Timeport to Tyrhold"] = {
412986,
413908,
418278,
},
["[DNT]Jump"] = {
412987,
413782,
413784,
},
["Corpse Plague"] = {
412989,
},
["[DNT] Zombie Explosion"] = {
412992,
},
["Light Trigger - Small +"] = {
412993,
442565,
},
["Light Maintain Aura - Small+"] = {
412994,
442508,
},
["[DNT] Zombie Aura"] = {
412996,
},
["Orb of Protection"] = {
412997,
412999,
},
["Absorb Heal"] = {
412998,
},
["Light Maintain Aura - Biggest +"] = {
413006,
442518,
},
["Light Trigger - Biggest +"] = {
413007,
442593,
},
["Chronoshear"] = {
413013,
},
["[DNT] Kill Credit: First Soulstone"] = {
413016,
},
["Light Trigger - Medium +"] = {
413017,
442579,
},
["Light Maintain Aura - Medium +"] = {
413018,
442512,
},
["[DNT] Nerubian Caster Channel Emote"] = {
413022,
},
["Ancient Radiance"] = {
413023,
},
["Mannequin Charm"] = {
413025,
413036,
413038,
},
["Combine Flame"] = {
413033,
413037,
413040,
},
["[DNT] Ghoul Random Leap"] = {
413035,
},
["[DNT] Ghoul Leap"] = {
413039,
},
["Sheared Lifespan"] = {
413041,
416716,
},
["[DNT] Ghoul Kill and Eat"] = {
413042,
},
["Dark Echoes"] = {
413044,
413047,
},
["Dread Grip"] = {
413046,
},
["[DNT] ARTC - CAN"] = {
413048,
},
["[DNT] Timeport to Tiragarde Sound"] = {
413053,
},
["[DNT] Achievement Tracker"] = {
413056,
413077,
},
["Boralus Hat Disguise"] = {
413057,
},
["[DNT] Cancel Hat Disguise Aura"] = {
413058,
},
["Sentinel's Whistle"] = {
413061,
413062,
413063,
413092,
},
["[DNT] Djaruun Area Trigger"] = {
413067,
},
["[DNT]Golem Drain Spell"] = {
413069,
},
["Cancel Looping AI Action"] = {
413081,
},
["Empower Spectral Essence"] = {
413086,
},
["[DNT] Jump to End Location"] = {
413087,
},
["[DNT] Dragon Isles - Sound Squisher - Wind Silencer"] = {
413101,
},
["Void Might"] = {
413106,
},
["[DNT] Trigger Despawn"] = {
413108,
},
["Time Trap!"] = {
413111,
413112,
},
["Performing a Ritual"] = {
413113,
417799,
},
["Time is Running Out!"] = {
413115,
},
["Magma Slug"] = {
413119,
},
["Siege Mammoth"] = {
413121,
},
["Zaqali Boltthrower"] = {
413122,
},
["Doom Stomp"] = {
413123,
},
["Rock Snail"] = {
413125,
},
["Cave Beetle"] = {
413126,
},
["Whirling Dagger"] = {
413127,
413131,
413136,
},
["Ember Mouse"] = {
413128,
},
["Doom Spew"] = {
413129,
413130,
413137,
413138,
},
["Blistering Roar"] = {
413133,
467176,
467177,
},
["Shadowlava Swing"] = {
413134,
413135,
},
["Cyclone Shield Fragment"] = {
413157,
413158,
413159,
},
["[DNT] Kill Scarlet Cultist"] = {
413160,
},
["[DNT] Create Family Soulstones"] = {
413161,
},
["Lost in the Clouds"] = {
413165,
413166,
413167,
},
["[DNT] Summon Aggro Helper"] = {
413173,
472749,
1213722,
},
["Temporal Volley"] = {
413177,
413193,
413194,
413195,
413196,
413202,
413220,
413222,
},
["Shadowbolt volley"] = {
413178,
},
["[DNT] RTC - TGA"] = {
413180,
},
["[DNT] FREEDOM"] = {
413181,
},
["[DNT] Cancel Stuff"] = {
413183,
},
["Mount Hippogryph [DNT]"] = {
413185,
},
["[DNT] Hunter Killer Ping - Player Collision"] = {
413198,
},
["[DNT] Temporal Conflux"] = {
413200,
},
["Create Traits Loadout"] = {
413203,
},
["[DNT] Black Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413204,
},
["Antiphase"] = {
413205,
},
["[DNT]Neldris Vat Break Periodic"] = {
413206,
},
["Summon: Shadow-Blind Spiderling"] = {
413207,
413216,
},
["Sand Buffeted"] = {
413208,
},
["Phase Alignment"] = {
413209,
},
["[DNT] Cancel Temporal Conflux"] = {
413210,
},
["Temporally-Touched"] = {
413211,
},
["Charge Temporal Gossamer"] = {
413212,
413225,
413233,
},
["[DNT]Thadrion Vat Break Periodic"] = {
413214,
},
["Chronoburst"] = {
413219,
413315,
415554,
415769,
},
["Regular Chromie"] = {
413221,
},
["[DNT] Red Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413226,
},
["[DNT] Bronze Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413227,
},
["[DNT] Blue Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413228,
},
["[DNT] Green Whelp Dailes Just Unlocked, Set Daily Flag for WDC"] = {
413229,
},
["Stack Max"] = {
413239,
},
["Summoning the Herald"] = {
413240,
},
["Location Captured"] = {
413241,
413398,
413437,
415442,
415473,
415486,
415511,
415540,
},
["Clear Ancient Memories Auras"] = {
413244,
},
["[DNT] Rotpaw event"] = {
413245,
},
["Timeport to Hall of Shadows"] = {
413250,
},
["Repair Argent Dawn Commission"] = {
413253,
},
["Skyfall Storm"] = {
413262,
},
["Skyfall Nova"] = {
413263,
413264,
},
["Electric"] = {
413269,
413270,
413327,
},
["Downburst Impact"] = {
413271,
},
["Voltaic Strike"] = {
413280,
413281,
413282,
413283,
413284,
413288,
413293,
413300,
},
["Scourgestones"] = {
413285,
},
["Downburst"] = {
413295,
413296,
413460,
413462,
},
["[DNT] Vat Break Explosion"] = {
413298,
413299,
413309,
413314,
},
["Change Winds"] = {
413313,
},
["[DNT] Jump Into Rift"] = {
413318,
},
["[DND] On Quest"] = {
413320,
},
["[DND] On Quest Cancel"] = {
413321,
},
["Re-Boot"] = {
413322,
},
["Destroy Ward of Naxxramas"] = {
413328,
},
["[DNT] Stun Aura"] = {
413333,
},
["Wound-Binding Flame"] = {
413334,
},
["Shadowflame Meteor"] = {
413339,
413340,
413341,
413343,
413345,
413346,
},
["[DNT] Land In Rift"] = {
413344,
},
["Heal Ping"] = {
413347,
},
["Mending Warmth"] = {
413348,
},
["Lava Ejection"] = {
413351,
413360,
413364,
413365,
413367,
413379,
},
["[DNT] Summon Prototype"] = {
413354,
},
["[DNT] Whirlwind Aura"] = {
413355,
},
["Cancel Order Hall Bypass [DNT]"] = {
413356,
},
["[DNT] Summon Poodad"] = {
413358,
},
["[DNT] Say to Player"] = {
413359,
},
["Terminating Anguish"] = {
413363,
},
["Raszageth Player Tracker"] = {
413368,
413369,
},
["Send Event  [DNT]"] = {
413370,
461293,
},
["Salute!"] = {
413371,
417120,
},
["Cry on Cue"] = {
413372,
417122,
},
["More Roar!"] = {
413373,
417126,
},
["Let's See You Laugh!"] = {
413374,
417127,
},
["Dance!"] = {
413375,
417128,
},
["[DNT]Tactical Destruction"] = {
413377,
},
["Face Player Area Trigger  [DNT]"] = {
413383,
},
["Overload Grounding Field"] = {
413385,
413386,
413465,
},
["Intermission Missiles to Shadowflame Vial [DNT]"] = {
413391,
},
["Truesight"] = {
413394,
},
["Timeport to Dalaran"] = {
413401,
},
["[DNT] Power Stack Test + Credit Tracker (Minor Finds)"] = {
413408,
},
["Riders of Azeroth Drake"] = {
413409,
},
["[DNT] Ride Urantwo"] = {
413412,
},
["Glyph of the Shath'Yar"] = {
413413,
416125,
416137,
},
["[DNT] Conversation: Q02 Pre-Quest"] = {
413414,
},
["Disassemble"] = {
413418,
},
["Heart of Thunder"] = {
413419,
},
["Augmentation"] = {
413420,
},
["Thunderous Pulse"] = {
413423,
},
["Empower Commission"] = {
413424,
},
["Rippling Anthem"] = {
413426,
},
["Time Beam"] = {
413427,
413428,
},
["[DNT] Exit Urantwo"] = {
413435,
},
["Infinite Loop"] = {
413436,
},
["Launch Evoker 3rd Spec"] = {
413441,
413484,
},
["Drowsy Expulsion"] = {
413442,
426851,
},
["Life Ward"] = {
413443,
423459,
425794,
428983,
428984,
},
["Time Shifted Sands"] = {
413444,
},
["Summon Death Skitterer"] = {
413450,
413531,
},
["Dragonmaw Detection"] = {
413452,
},
["Storm's Edge Delay"] = {
413455,
},
["Cursewave"] = {
413458,
413464,
},
["Timeport to Dun Algaz"] = {
413459,
},
["Valunei Protected"] = {
413461,
},
["De-energize"] = {
413467,
},
["Stacks"] = {
413478,
442521,
},
["[DNT] Make it Bearable"] = {
413480,
},
["Life Splice"] = {
413481,
413577,
420892,
420898,
420915,
420920,
423360,
423361,
423362,
423370,
423455,
423456,
425120,
425214,
},
["Corroding Breath"] = {
413483,
},
["Attack Flame"] = {
413485,
},
["Dream Tether"] = {
413486,
413534,
413539,
413540,
413572,
422074,
422076,
422097,
422143,
422147,
422167,
423854,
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
["[DNT] Hot Potato Vehicle Aura"] = {
413526,
},
["Untwist"] = {
413529,
413532,
413536,
},
["Overloaded Scrap Grenade"] = {
413530,
},
["[DNT] Check Unstable Essence Casts"] = {
413541,
},
["[DNT] Timeport to Naxxramas"] = {
413549,
},
["[DNT]  Check Unstable Essence Casts"] = {
413551,
},
["Tempest Tantrum"] = {
413552,
413592,
},
["Throw Overloaded Scrap Grenade"] = {
413553,
},
["[DNT] Demonic Eyes"] = {
413554,
413598,
413793,
},
["Pull Target"] = {
413556,
},
["Hanging Mother Esthra"] = {
413558,
},
["[DNT] Summon Grenade"] = {
413559,
421109,
},
["Assistance"] = {
413570,
426758,
1263600,
},
["Create Note [DNT]"] = {
413571,
},
["[DNT] Throw Potato At Rift"] = {
413574,
419786,
},
["[DNT] Throw Potato Select Target"] = {
413575,
},
["Quest Giver [DNT]"] = {
413576,
},
["[DNT] Threatening Roar"] = {
413578,
},
["Hanging Spider Large"] = {
413581,
},
["Chromatic Outburst"] = {
413585,
413767,
413768,
413769,
413776,
413777,
413781,
},
["Verdant Matrix"] = {
413587,
418423,
420554,
420563,
423316,
423318,
424842,
425292,
425295,
425296,
426759,
426760,
426761,
427127,
},
["Noxious Ejection"] = {
413588,
413590,
},
["Aiming"] = {
413593,
465567,
},
["Pondering the Oathstone"] = {
413595,
},
["[DNT] Heat Wave"] = {
413599,
},
["More Water"] = {
413601,
413707,
},
["Stop the Water"] = {
413602,
},
["Essence Connection"] = {
413608,
413610,
415184,
},
["Timeless Curse"] = {
413618,
413619,
413620,
413621,
},
["Return Pages"] = {
413625,
},
["Emberthal"] = {
413645,
413646,
},
["[DNT] Extra Action Blocker Aura"] = {
413647,
},
["[DNT] Hot Potato Time Rift Aura"] = {
413649,
},
["[DNT] Time Rift Ping"] = {
413650,
},
["[DNT] Time Rift Impact"] = {
413653,
},
["Time Rift Screen Effect"] = {
413656,
},
["Chromiestasis"] = {
413657,
414262,
417460,
},
["Time Rift Spawn FX"] = {
413661,
417614,
417615,
},
["Time Rift Spawn FX (Large)"] = {
413662,
},
["Time Rift Spawn FX (Extra Large)"] = {
413663,
},
["Time Rift Spawn FX (Huge)"] = {
413665,
},
["Create Grappling Hook"] = {
413666,
},
["Tik tok!"] = {
413667,
},
["Store Grappling Hook"] = {
413668,
},
["Augmentation Evoker NPC Booster"] = {
413669,
},
["[DNT] Capacitor Charge"] = {
413675,
},
["[DNT] Control Panel Stacks Up"] = {
413678,
},
["[DNT] Capacitor Ping On"] = {
413680,
},
["[DNT] Capacitor Ping Off"] = {
413681,
},
["Clobber Capacitor"] = {
413682,
},
["Create Smelly Cheese  [DNT]"] = {
413691,
},
["[DNT] Control Panel Stacks Down"] = {
413696,
},
["Time Trapped!"] = {
413699,
413705,
413706,
417136,
},
["Time Loop"] = {
413701,
452924,
},
["Huck!"] = {
413702,
},
["Huck Toys"] = {
413703,
413704,
414056,
},
["Widget Icons - Fire [DNT]"] = {
413708,
},
["[DNT]  Summon Rotpaw"] = {
413709,
},
["Paracausal Fragment of Seschenal"] = {
413710,
413711,
414838,
418896,
},
["[DNT] Hadwin Reacts to  Rotpaw Death"] = {
413713,
},
["[DNT] Update Phase Shift"] = {
413714,
},
["Binding Decay"] = {
413717,
418550,
},
["[DNT] Shades of Scarlet Guardian"] = {
413718,
},
["[DNT] Shades  of Scarlet Guardian"] = {
413719,
},
["[DNT] Kill Credit: Speak to Fearful Crusader"] = {
413721,
},
["[DNT] Gear Distributed"] = {
413723,
},
["Distribute Equipment"] = {
413724,
},
["[DNT] Kill Credit: Crusader Fades Away"] = {
413725,
},
["[DNT] Kill Credit: Speak to Dathrohan"] = {
413726,
},
["[DNT] Kill Credit: Dathrohan Fades Away"] = {
413727,
},
["[DNT] Travard goes to HQ"] = {
413728,
},
["[DNT] Kill Credit: Speak to Suzannah"] = {
413729,
},
["[DNT] Kill Credit: Suzannah Fades Away"] = {
413730,
},
["Induction Witnessed"] = {
413731,
},
["[DNT]Lava Wave"] = {
413732,
},
["Drop Wrench"] = {
413734,
},
["Timeline Conflux"] = {
413737,
413809,
413810,
416888,
417482,
419379,
419380,
419383,
421080,
1291696,
1291697,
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
["Plated Construct's Ribcage"] = {
413745,
},
["Blade of the Fallen Seraph"] = {
413746,
},
["Bindings of the Harvested Soul"] = {
413747,
},
["Encased Frigid Heart"] = {
413748,
},
["The Face of Doom"] = {
413749,
},
["Harbinger of Death"] = {
413750,
},
["Frostwyrm's Icy Gaze"] = {
413751,
},
["Frostwyrm's Frigid Stare"] = {
413752,
},
["Dawn of Demise"] = {
413753,
},
["Necrotic Gown"] = {
413754,
},
["Gauntlets of the Unrelenting"] = {
413755,
},
["Displacement Boots"] = {
413756,
},
["Death's Gamble"] = {
413757,
},
["Belt of the Mentor"] = {
413758,
},
["Replaced Servo Arm"] = {
413759,
},
["Lucien's Lost Soles"] = {
413761,
},
["[DNT] Controller Aura"] = {
413762,
},
["Meet Chromie"] = {
413770,
},
["Create Portal: Temple of Order"] = {
413773,
},
["Create Portal: Galakrond's Rest"] = {
413774,
},
["Create Portal: Black Empire"] = {
413775,
},
["Shroud of Forbidden Magic"] = {
413788,
},
["[DNT] Kill Credit: Talthis and Valunei Through Portal"] = {
413789,
},
["[DNT] Charged Aura"] = {
413790,
},
["[DNT] Pylon Explosion Ping"] = {
413791,
},
["[DNT] Kill Credit: Thomas Turn-In Ready"] = {
413794,
},
["[DNT] RTC - MRC"] = {
413795,
},
["[DNT] Kill Credit: Hadwin and Nolaki Through Portal"] = {
413796,
},
["[DNT] Kill Credit: Travard Through Portal"] = {
413799,
},
["[DNT] Terrified Shade Conversation 01"] = {
413801,
},
["[DNT] Terrified Shade Conversation 02"] = {
413802,
},
["Healing Bubble"] = {
413804,
},
["Dire Shark Form"] = {
413805,
},
["Dire Chomp"] = {
413806,
413807,
},
["[DNT] Whisper to Player"] = {
413812,
},
["[DNT] Terrified Shade Conversation 03"] = {
413820,
},
["[DNT] Mad Shade Conversation 01"] = {
413821,
},
["[DNT] Berserk Energy"] = {
413822,
},
["[DNT] Antlered Skull"] = {
413823,
},
["Plagued Grain"] = {
413824,
},
["Scarlet Pterrordax"] = {
413825,
},
["(DNT) Channel: Void Ray"] = {
413826,
},
["Harbor Gryphon"] = {
413827,
},
["Collect Grain"] = {
413828,
},
["Slither Crash"] = {
413829,
417532,
},
["Travelling"] = {
413832,
418261,
418264,
424382,
},
["Flame Conversion"] = {
413840,
417840,
420056,
427135,
},
["Carrying Papers [DNT]"] = {
413842,
},
["Cancel Conversations [DNT]"] = {
413844,
1249955,
1282925,
1282927,
1282929,
1282938,
},
["Fire Conversation 01 [DNT]"] = {
413845,
},
["[DNT] Zul - Area Trigger"] = {
413846,
},
["Time Signature - Start Coffee Conversation [DNT]"] = {
413847,
},
["[DNT] Oil Puddle Visual"] = {
413849,
},
["Location Threatened"] = {
413855,
415441,
415471,
415487,
415538,
},
["Time Signature - Start Five-Eon Energy Conversation [DNT]"] = {
413856,
},
["Time Signature - Start Eonized Latte Conversation [DNT]"] = {
413857,
},
["[DNT] Start Escape"] = {
413858,
},
["Morchiestatus"] = {
413859,
},
["Scrub Oil Puddle"] = {
413862,
},
["Time Displaced Titanic Device 001 [DNT]"] = {
413863,
},
["Time Displaced Titanic Device 002 [DNT]"] = {
413864,
},
["Time Displaced Titanic Device 003 [DNT]"] = {
413865,
},
["[DNT] Oil Puddle - Control Aura"] = {
413866,
},
["[DNT] Summon Oil Creature"] = {
413867,
},
["[DNT] Oman Teleport Wrapper"] = {
413868,
},
["Reveal Ancient Scroll"] = {
413869,
413906,
},
["(DNT) Eyes of N'zoth"] = {
413870,
},
["Toxic Rain"] = {
413875,
413885,
413887,
413888,
413947,
1300709,
1300710,
1300711,
1300712,
1300713,
1307316,
1307317,
1307318,
},
["Identify Helmet"] = {
413876,
},
["Identify Shoulders"] = {
413877,
},
["Identify Chestpiece"] = {
413878,
},
["Identify Bracers"] = {
413879,
},
["Identify Gauntlets"] = {
413880,
},
["Identify Belt"] = {
413881,
},
["Identify Leggings"] = {
413882,
},
["Identify Boots"] = {
413883,
},
["Wall of Flame"] = {
413891,
413892,
413893,
413894,
},
["Party Leader"] = {
413899,
},
["Beacon Activation"] = {
413901,
},
["Peculiar Glacial Mantle"] = {
413903,
},
["Animated Harvestbot"] = {
413907,
},
["Valiant Headbutt"] = {
413909,
},
["Party Imp Burning Rush [DNT]"] = {
413911,
},
["Party Imp"] = {
413912,
413913,
},
["Madam Shadow's Burning Rush"] = {
413914,
},
["Teleport to Current Target [DNT]"] = {
413915,
},
["[DND] Camera Flash"] = {
413916,
},
["Conversation Aura: Talk/Point/Question/Yes/No/ [DNT]"] = {
413917,
},
["Grant Valiance"] = {
413918,
},
["Extract Time-lost Essence"] = {
413920,
},
["Killed Fel Illidan [DNT]"] = {
413921,
414246,
},
["Valiance"] = {
413922,
432919,
},
["Party Hat[DNT]"] = {
413926,
},
["[DND] On Quest Complete"] = {
413929,
},
["[DNT] To the Black Empire Timeway"] = {
413930,
},
["Timeport to Black Empire"] = {
413931,
},
["[DNT] Kick Bot"] = {
413933,
},
["Stoneshatter Barrage"] = {
413943,
},
["Minor Find - Excavation Area Trigger [DNT]"] = {
413945,
},
["[DNT] Jaina Wand"] = {
413946,
},
["[DNT] Clue Spot - Spawn Spell"] = {
413948,
415550,
415890,
416295,
416359,
416632,
418368,
418701,
421549,
},
["Mechanically Active"] = {
413951,
},
["Bored to Death"] = {
413958,
},
["Gently Poke"] = {
413960,
},
["Burning Shader [DNT]"] = {
413963,
},
["[DNT] Subjugator Subjugate Demon Push"] = {
413971,
},
["Cancel Bunny Visual [DNT]"] = {
413974,
},
["[DNT] Kill Credit: First Black Empire Conversation"] = {
413985,
},
["Eye of Kilrogg Aura Cancel [DNT]"] = {
413988,
},
["Mutually Beneficial Transactions"] = {
413989,
},
["Lasher Pull Complete"] = {
413990,
},
["[DNT] Dummy Aura - Combat Phase"] = {
413998,
},
["Time Rift Opens [DNT]"] = {
414002,
},
["Pulled Plant"] = {
414005,
416826,
430465,
430466,
454771,
},
["[DNT] Kill Credit: Valunei & Iriska Black Empire Conversation"] = {
414006,
},
["[DNT] Magnifying Glass Visual"] = {
414008,
},
["Gain Juicy Clue"] = {
414021,
414023,
414027,
414034,
415600,
415601,
415602,
415607,
415912,
415913,
415915,
415916,
416312,
416313,
416314,
416315,
416475,
416477,
416478,
416480,
416668,
416669,
416671,
416672,
418393,
418394,
418395,
418396,
418706,
418707,
418708,
418709,
421553,
421555,
421589,
421590,
},
["Mourning Coffee"] = {
414024,
},
["Altar of Storms Teleport Return [DNT]"] = {
414025,
},
["Errant Time"] = {
414031,
414032,
414033,
421012,
},
["Wake of the Earth"] = {
414035,
},
["Toss Wrathion"] = {
414043,
414054,
},
["Holding Whelp Wrathion"] = {
414045,
},
["(DNT) Darkmoon Faire - Madam Shadow's Stagecoach (MA)"] = {
414048,
},
["Investigating Clue"] = {
414051,
414733,
414735,
415788,
415981,
416305,
416348,
416622,
418362,
418712,
418713,
418714,
430539,
430541,
430903,
430904,
430925,
430926,
430937,
430938,
430945,
430946,
1284819,
},
["(DNT) Kill Credit: Leave the City (MA)"] = {
414052,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger"] = {
414058,
},
["[DNT] Kill Credit: Iriska Illusion Dispelled"] = {
414063,
},
["Glorious Dawn"] = {
414065,
461246,
},
["Temporal Absence"] = {
414069,
419450,
},
["[DNT] Valunei vs Iriska"] = {
414072,
},
["Light's Conviction"] = {
414073,
},
["Scorching Flare"] = {
414078,
414189,
},
["Desecrate Cloth Item (DNT)"] = {
414089,
},
["Desecrate Leather Item (DNT)"] = {
414092,
},
["Desecrate Mail Item (DNT)"] = {
414093,
},
["Desecrate Plate Item (DNT)"] = {
414094,
},
["Desecrate with Cursed Cloth"] = {
414097,
},
["Desecrate with Languished Leather"] = {
414098,
},
["Desecrate with Scourged Scales"] = {
414099,
},
["Desecrate with Undeath Metal"] = {
414100,
},
["Fungal Mound"] = {
414101,
},
["Fungal Mass"] = {
414102,
},
["Tricked-Out Thinking Cap"] = {
414103,
},
["[DNT] Dowsing - Concord Observatory"] = {
414104,
},
["Purify Helmet"] = {
414105,
},
["Purify Shoulders"] = {
414106,
},
["Purify Chestpiece"] = {
414107,
},
["Purify Bracers"] = {
414108,
},
["Purify Gauntlets"] = {
414109,
},
["Purify Belt"] = {
414110,
},
["Purify Leggings"] = {
414111,
},
["Purify Boots"] = {
414112,
},
["Righteous Judgment"] = {
414113,
},
["Checkpoint 1 [DNT]"] = {
414115,
},
["Checkpoint 2 [DNT]"] = {
414116,
},
["Checkpoint 3 [DNT]"] = {
414117,
},
["Checkpoint 4 [DNT]"] = {
414118,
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
["Overflowing Light"] = {
414127,
414133,
461244,
461499,
},
["Gain Clue Morsels"] = {
414128,
414129,
414130,
414331,
415775,
415776,
415777,
415972,
415974,
415976,
416301,
416302,
416303,
416343,
416345,
416346,
416623,
416624,
416625,
418363,
418364,
418365,
418690,
418691,
418692,
421561,
421563,
421564,
},
["Dance of the Wind"] = {
414132,
432180,
432181,
},
["Adamanthia Release"] = {
414134,
414137,
},
["Burrowing Earth Missile"] = {
414135,
},
["Glistening Radiance"] = {
414139,
461245,
1241805,
1241866,
},
["[DNT] TRAIN IF NEEDED"] = {
414142,
},
["Smothering Shadows"] = {
414144,
420472,
422806,
422811,
424728,
425581,
431293,
431294,
},
["Storm Snatch"] = {
414145,
417048,
417335,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Alliance (NJS)"] = {
414146,
},
["[DNT] Flamethrower Turret Control Aura"] = {
414147,
},
["Parasidious Root"] = {
414148,
},
["[DNT] Lava Beam Main Aura Caster - Direction+"] = {
414149,
},
["[DNT] Flame Jet Periodic Aura"] = {
414150,
},
["[DNT] Rotate+"] = {
414151,
},
["[DNT] Flame Jet Area Trigger"] = {
414153,
},
["Time Rift Death FX"] = {
414156,
},
["Toss Whelp Wrathion"] = {
414157,
},
["[DNT] Flame Jet Area Trigger - Rotated 90"] = {
414159,
},
["[DNT] Flame Jet Periodic Aura - Rotated 90"] = {
414160,
},
["[DNT] Flamethrower Explosion"] = {
414163,
},
["[DNT] Rotate-"] = {
414165,
},
["[DNT] Lava Beam Main Aura Caster - Direction-"] = {
414166,
},
["Incarnate's Wrath"] = {
414167,
414171,
414172,
414174,
},
["Time Rift Despawn FX"] = {
414168,
},
["Daybreak"] = {
414170,
414176,
},
["Cataclysmic Obliteration"] = {
414177,
414182,
414183,
414184,
414205,
414241,
414243,
414285,
414482,
414483,
414652,
},
["Timeline Transcendence"] = {
414178,
414293,
417384,
417385,
},
["Rising Dreamsurge"] = {
414194,
418560,
421783,
422114,
},
["Drop Charged Battery"] = {
414201,
},
["Spawn Titan Disc [DNT]"] = {
414202,
414209,
},
["Rising Sunlight"] = {
414204,
461250,
1277651,
},
["Collector Protector"] = {
414210,
},
["Heart of the Mountain"] = {
414212,
414223,
},
["[DNT] Destroy Creature"] = {
414215,
},
["Timeways Conflux"] = {
414216,
},
["[DNT] Explode - Missile"] = {
414218,
},
["Shadowrooted Grippers"] = {
414219,
},
["Destroy Whistle [DNT]"] = {
414220,
},
["Spawn Mechanized Item [DNT]"] = {
414221,
414222,
},
["[DNT] Explode - Transform"] = {
414224,
},
["[DNT] Summon Bolts"] = {
414225,
},
["[DNT]Cancel Black Whelp Intro Conversation"] = {
414227,
},
["Ebyssian Dummy Nuke"] = {
414229,
},
["Teleport to Eye of Ysera"] = {
414231,
414233,
414236,
},
["(DNT) Darkmoon Faire Teleport - Periodic Trigger - Org"] = {
414232,
},
["Ashen Dreams"] = {
414235,
414239,
414244,
414248,
},
["[DNT] Q03 - Small Clue Line Ping"] = {
414237,
},
["[DNT] Q03 - Clue Line Ping"] = {
414240,
},
["Blizzard [DNT]"] = {
414247,
},
["Darkroot Grippers"] = {
414250,
},
["Grappling Hook [DNT]"] = {
414251,
},
["Spawn Murloc alexstrasza [DNT]"] = {
414252,
},
["Downbeat Data - Spawn Time-Sick Creature"] = {
414258,
},
["Timeport to Tanaris"] = {
414260,
},
["Timeport from Tanaris"] = {
414261,
},
["Remove Chromiestasis"] = {
414263,
},
["Ashen Dreamer"] = {
414264,
},
["[DNT] Periodic Fire the Missiles"] = {
414265,
},
["10.1.5 Warlock Expansion - A Dark Summons Push - Horde (NJS)"] = {
414270,
},
["[PH] Calibrate Thinking Hat"] = {
414272,
415588,
},
["Hand of Divinity"] = {
414273,
1242008,
},
["[DNT] Tint Aura - Blue"] = {
414274,
},
["[DNT] Thomas Ghostly Cosmetic"] = {
414275,
},
["Driving Flame"] = {
414279,
414282,
414284,
414286,
},
["[DNT] Ride Vehicle - Invisible Man"] = {
414283,
},
["10.0.7 Intro / 10.1.0 Intro Quest Launch"] = {
414287,
},
["[DNT] Grasp Family Clones"] = {
414295,
},
["Rock Transformation [DNT]"] = {
414296,
},
["Unwind"] = {
414303,
414304,
414305,
},
["Summoned Remy Harvester - Abandon Vehicle"] = {
414313,
},
["Emergency Bomb Override Stick"] = {
414314,
},
["White War Wolf"] = {
414316,
},
["Bug Broiler"] = {
414317,
414318,
},
["Idol on Head"] = {
414320,
},
["Idol Direction"] = {
414322,
},
["Ravenous Black Gryphon"] = {
414323,
},
["Gold-Toed Albatross"] = {
414324,
418938,
},
["[DNT] Create Quest Item"] = {
414325,
},
["Felstorm Dragon"] = {
414326,
418941,
},
["Sulfur Hound"] = {
414327,
},
["Perfected Juggernaut"] = {
414328,
418890,
},
["Scourgebound Vanquisher"] = {
414334,
},
["Remy Jump"] = {
414335,
414344,
},
["Drenched Blades"] = {
414336,
414339,
414340,
414342,
},
["Idol of Ohn'ahra"] = {
414338,
459700,
},
["Drop Emergency Bomb Override Stick"] = {
414341,
},
["Interact (Ride Jetpack to Skyfire Deck)"] = {
414345,
},
["Interact (Ride Jetpack to Horde Ship Deck"] = {
414348,
},
["[DNT] Quest Credit"] = {
414352,
},
["Remy Jump Landing"] = {
414354,
},
["[DNT] Doomsday Device - Control Aura"] = {
414355,
},
["Sword Knife Stance"] = {
414357,
},
["[DNT] Doomsday Device Expoision Aura"] = {
414358,
},
["Lifting Elemental"] = {
414359,
},
["ShowOff(Shadow)>Applaud [DNT]"] = {
414360,
},
["Conversation Aura: Talk/Question/Exclaim/ShowOff(Shadow) [DNT]"] = {
414361,
},
["[DNT] Lightning Orb Attack"] = {
414362,
},
["[DNT] Lightning Orb Aura"] = {
414364,
},
["[DNT] Summon Raygun"] = {
414366,
},
["Gathering Torment"] = {
414367,
414371,
},
["[DNT] Despawn Family Clones"] = {
414373,
414471,
},
["Punctured Ground"] = {
414375,
414376,
},
["Rusziona"] = {
414377,
},
["Echoing Storm Flightstone"] = {
414380,
},
["Oman Letter Quest Push [DNT]"] = {
414384,
},
["Corrupted Gryphon"] = {
414386,
},
["Remote Control"] = {
414394,
459652,
},
["[DNT] Timeport to Val'sharah"] = {
414395,
},
["Cosmetic Aura: Book Creature [DNT] - Fade Out"] = {
414402,
414404,
},
["[DNT] Dowsing - Dragonskull Cave"] = {
414405,
},
["Refreshing Wave"] = {
414409,
414410,
},
["[DNT] Slow Up Jump Test"] = {
414413,
414418,
414432,
414441,
424672,
424676,
424681,
425185,
},
["Interact with Jetpack [DNT]"] = {
414414,
},
["Grapple Squash"] = {
414415,
414417,
},
["Bubble Blowgun"] = {
414419,
414636,
424612,
424636,
},
["[DNT] Slow Up Jump Test - fall to ground"] = {
414421,
424677,
425186,
},
["Off the Page Despawn Visual"] = {
414423,
414517,
},
["Blistering Spear"] = {
414425,
414426,
414427,
414572,
414888,
424663,
424664,
425414,
426155,
426185,
426202,
426263,
427230,
427269,
},
["Belastrasza"] = {
414428,
},
["[DNT] Spellvis for Pitted Blade"] = {
414429,
},
["Shining Righteousness"] = {
414443,
414444,
414445,
414448,
414450,
},
["[DNT] Summon Hostile Elemental"] = {
414453,
415415,
417203,
419317,
427703,
},
["Jagged Gills"] = {
414466,
},
["Green Ink Bomb"] = {
414468,
},
["Smack Distribution Surface"] = {
414473,
},
["Sundered Flame Contraband"] = {
414474,
},
["Firehurts Display Mode"] = {
414475,
},
["Wormhole Generator Mode"] = {
414477,
},
["[DNT] Firehurts Display Mode - Summon"] = {
414484,
},
["Killed HvA Varian [DNT]"] = {
414487,
},
["[DNT] Soulstone Cosmetic"] = {
414490,
414495,
},
["Firehurts Fireworks"] = {
414491,
},
["Firehurts Explosion"] = {
414492,
},
["Disquieting Presence"] = {
414501,
414505,
},
["[DNT] Kill Shade on Removal"] = {
414518,
},
["Mark of Fyr'alath"] = {
414532,
422805,
},
["Kabluey"] = {
414533,
},
["Stonecracker Barrage"] = {
414535,
414580,
414581,
414582,
414583,
414604,
414605,
414625,
414656,
416717,
416718,
416720,
},
["Roar of Pain"] = {
414544,
414545,
},
["[DNT] Tracking Quest: Forsaken Heritage"] = {
414546,
},
["[DNT] Tracking Quest: Night Elf Heritage"] = {
414550,
},
["Melly's Metronographer"] = {
414551,
},
["Stonecrack"] = {
414552,
},
["Blazing Summons"] = {
414558,
414561,
},
["Adamanthia - Aftermath"] = {
414563,
416033,
},
["Cursed Cloth"] = {
414564,
},
["Languished Leather"] = {
414565,
},
["Scourged Scales"] = {
414566,
},
["Undeath Metal"] = {
414567,
},
["Adamanthia Clean Up"] = {
414568,
},
["Artifact Transformation [DNT]"] = {
414571,
415390,
417155,
417977,
419255,
427414,
427497,
428183,
428441,
},
["Poison Ivy"] = {
414579,
},
["Flower Trail"] = {
414584,
414587,
414588,
424618,
},
["Lavaball"] = {
414586,
},
["Lightning-Charged Strikes"] = {
414589,
414591,
},
["Bucket Kickers"] = {
414590,
},
["Riverbed - Clear All + Despawn [DNT]"] = {
414594,
},
["Poison Puff"] = {
414595,
},
["[DNT] Thorny Vine Visual"] = {
414596,
},
["Wing-Melting Flames"] = {
414603,
414606,
414608,
},
["Cooldown Rate"] = {
414611,
},
["Battle Flag"] = {
414612,
},
["Learn Iggy"] = {
414631,
},
["Entirely Dirt-Covered"] = {
414633,
415022,
},
["Moderately Dirt-Covered"] = {
414637,
415101,
},
["Catcher 1 [DNT]"] = {
414638,
414639,
447436,
1255576,
1255578,
},
["Generic Ride Aura Seat 1 - 1000 yard range"] = {
414640,
},
["Barely Dirt-Covered"] = {
414641,
415103,
},
["Generic Ride Aura Seat 2 - 1000 yard range"] = {
414643,
},
["Generic Ride Aura Seat 3 - 1000 yard range"] = {
414645,
},
["Generic Ride Aura Seat 4 - 1000 yard range"] = {
414646,
},
["Empowering [DNT]"] = {
414648,
414649,
},
["Ice Cold"] = {
414658,
414659,
},
["Mass Barrier"] = {
414660,
},
["Fishy Smash"] = {
414665,
},
["Found Supplies"] = {
414667,
414682,
},
["Arathor Mana Potion"] = {
414668,
},
["Equipping Truesilver Champion"] = {
414669,
414670,
},
["[DNT] Tint Aura - Frozen - Blue"] = {
414672,
},
["Summon Giant Squash"] = {
414674,
414676,
429477,
429478,
},
["Score Area Trigger"] = {
414675,
},
["[DNT] Area Trigger Enter Spell - Summon Clone"] = {
414681,
},
["Rope Giant Squash"] = {
414685,
},
["[DNT] Player Clone"] = {
414688,
1261929,
1261930,
},
["[DNT] Player Clone - Reverse Cast"] = {
414690,
},
["[DNT] Frozen Time Rift Spawn - No Missile"] = {
414699,
},
["Cogs-and-Bolts-o-Meter"] = {
414701,
},
["Blessed Focus"] = {
414708,
},
["Killed Black Empire Boss [DNT]"] = {
414709,
},
["[DNT] Clone Summoned"] = {
414710,
},
["Step 04 Weeds [DNT]"] = {
415171,
},
["[DNT] Ping Lysander and Arko'narin in Stormwind"] = {
414712,
},
["Dreamsurge Zephyrs"] = {
414731,
},
["Mushroom Jump Pad"] = {
414744,
414745,
414746,
414781,
414797,
414997,
416776,
1269267,
1282870,
1282872,
},
["[DNT] 20% Ping"] = {
414749,
},
["[DNT] 40% Ping"] = {
414750,
},
["[DNT] 60% Ping"] = {
414752,
},
["[DNT] 80% Ping"] = {
414753,
},
["Slag Slam"] = {
414758,
414761,
414765,
},
["[DNT] Player Clone - Dracthyr"] = {
414759,
},
["Substantially Dirt-Covered"] = {
414767,
415088,
},
["Call Infernals"] = {
414768,
},
["Blistering Torment"] = {
414770,
},
["Piercing Torment"] = {
414777,
414834,
},
["[DNT] Research Familiar - Transfer Info"] = {
414788,
414790,
},
["Night"] = {
414789,
417680,
},
["Molten Slagnamite"] = {
414793,
414794,
414795,
},
["Channel [DNT]"] = {
414798,
472042,
},
["Elemental Energize Ping - Minor Finds [DNT]"] = {
414804,
},
["Elemental De-Energize Ping - Minor Finds [DNT]"] = {
414805,
},
["[DNT] Channel to Minor Find"] = {
414807,
},
["Pumpkin Breath"] = {
414817,
414820,
414839,
414841,
414842,
414843,
414844,
414851,
},
["Gift of the Sapling of Life"] = {
414819,
418783,
},
["[DNT] Summon Collider"] = {
414821,
414822,
416764,
},
["Transform: Visage -> Dragon (Vyranoth) [DNT]"] = {
414833,
414835,
419533,
419534,
},
["[DNT] Quest Launch"] = {
414840,
},
["Transform: Visage -> Dragon (Fyrakk) [DNT]"] = {
414845,
414846,
},
["[DNT] Suffusion Camp Complete"] = {
414847,
},
["Torch Aura"] = {
414848,
424115,
},
["Finale Currency"] = {
414849,
416275,
},
["Hide Name"] = {
414853,
},
["Paracausal Fragment of Sulfuras"] = {
414856,
414857,
414858,
418894,
},
["Summon Boffins"] = {
414861,
},
["Mushroom Jump"] = {
414862,
422351,
},
["Boffins Following Player [DNT]"] = {
414863,
},
["Sulfuras Crash"] = {
414865,
},
["Sulfuras Blast"] = {
414866,
},
["Torch Aura (beam)"] = {
414868,
},
["Hidden Lasher"] = {
414871,
},
["Paracausal Fragment of Val'anyr"] = {
414872,
418892,
},
["Blessing of Eternal Kings"] = {
414873,
},
["Fragment of Val'anyr's Touch"] = {
414875,
414912,
},
["Torch Aura (Energized)"] = {
414876,
},
["Evoker Augmentation 10.1 Class Set 2pc"] = {
414877,
},
["Evoker Augmentation 10.1 Class Set 4pc"] = {
414878,
},
["Darkmoon Faire Teleport - Phineas [DNT]"] = {
414879,
},
["Chooser"] = {
414880,
},
["Fyrakk's Burning Gaze"] = {
414885,
},
["[DNT] Ruska Ping - Artifact Found"] = {
414886,
},
["[DNT] Ruska Ping - Monster Found"] = {
414889,
},
["[DNT] Ruska Ping - Rock Found"] = {
414890,
},
["BIG Bunny Visual [DNT]"] = {
414894,
},
["[DNT] Ruska Ping - Unique Find Unearthed"] = {
414897,
},
["Barrel of Fun"] = {
414910,
},
["[DNT] Q07b - Despawn Clone"] = {
414927,
},
["Paracausal Fragment of Doomhammer"] = {
414928,
418898,
},
["Q03 - Abandon"] = {
414930,
},
["Conversation - Ironus Quest 01"] = {
414931,
},
["Dirt Birst"] = {
414933,
},
["Princess Vorquistrasza"] = {
414934,
416679,
},
["Doomstrike"] = {
414935,
},
["Warstrikes"] = {
414936,
414951,
},
["Born in Flame"] = {
414937,
},
["Killed Mite Event [DNT]"] = {
414941,
},
["Illusory Adornment: Dreams"] = {
414946,
414947,
},
["[PH] Torch Area Trigger (locked object)"] = {
414948,
},
["Torch Aura (beam) Locked Object"] = {
414954,
},
["Kingstrike"] = {
414955,
},
["[DNT] Niffen Wagon - Full, Meat"] = {
414956,
},
["[DNT] Hologram Aura"] = {
414958,
1225831,
1259857,
},
["Thorns of Flame"] = {
414959,
},
["[DNT] Travard Returns"] = {
414960,
},
["[DNT] Summon Hologram"] = {
414961,
},
["Zhusadormu"] = {
414962,
},
["[DNT] Hologram Rotation"] = {
414963,
},
["[DNT] Ping Hologram Projector"] = {
414964,
},
["Shroomtend"] = {
414965,
414987,
415298,
415366,
},
["Paracausal Fragment of Azzinoth"] = {
414968,
418899,
},
["Dream of Spring"] = {
414969,
},
["Time Displaced Ripple"] = {
414970,
},
["[DNT] Test Glide Events Relative to Max Velocity Mod"] = {
414971,
},
["Zalethgos"] = {
414973,
},
["Scorching Roots"] = {
414974,
417660,
417662,
417663,
418654,
422614,
},
["Rage of Azzinoth"] = {
414976,
},
["Fires of Azzinoth"] = {
414977,
417468,
},
["Time Displaced Invisi-Ripple"] = {
414978,
},
["Killed Titan Boss [DNT]"] = {
414984,
},
["Enchanted Whelpling's Dreaming Crest"] = {
414985,
},
["Royal Swarmer"] = {
414986,
},
["Enchanted Wyrm's Dreaming Crest"] = {
414988,
},
["Enchanted Aspect's Dreaming Crest"] = {
414989,
},
["Posidriss"] = {
414991,
},
["Burning Wrath"] = {
414992,
422696,
423259,
424771,
},
["Drenching Orb"] = {
414998,
414999,
415000,
415017,
415145,
417269,
},
["Paracausal Fragment of Frostmourne"] = {
415006,
418897,
},
["Vine March"] = {
415009,
415011,
415047,
},
["Sword Stance"] = {
415020,
},
["[DNT]Aurantia Summon Zone Aura Version"] = {
415026,
},
["[DNT]Aurantia Maintain Guardian Zone Aura Version"] = {
415027,
},
["[DNT]Ping Aurantia for Guardian"] = {
415030,
},
["Major Find Excavation Area Trigger [DNT]"] = {
415031,
416223,
417370,
},
["Lich Form"] = {
415033,
415133,
415170,
},
["Cold Respite"] = {
415035,
},
["Fear for your Life"] = {
415036,
415038,
},
["Eternus Explained [DNT]"] = {
415039,
},
["Fire bomb"] = {
415046,
},
["Lich Touch"] = {
415052,
},
["Elemental Energize Ping [DNT}"] = {
415053,
},
["Kill Credit Timer [DNT]"] = {
415056,
415418,
417196,
417236,
417247,
420970,
427574,
430663,
472257,
},
["[DNT]Incense Brew Accept Aura"] = {
415060,
},
["[DNT]Cancel Incense Brew Aura"] = {
415061,
},
["[DNT]Cancel Incense Herbs Aura"] = {
415064,
},
["[DNT]Cancel Incense Crystals Aura"] = {
415065,
},
["[DNT]Cancel All Incense Auras"] = {
415067,
},
["[DNT]Incense Slime Mix In Kill Credit"] = {
415074,
},
["Excavation Commenced!"] = {
415075,
},
["Accelerated Time"] = {
415089,
},
["Axe Stance"] = {
415090,
},
["Knife Stance"] = {
415094,
},
["Resume Time"] = {
415095,
417816,
418758,
},
["Slightly Dirt-Covered"] = {
415102,
},
["Riverbed - Despawn De-Energize Objects [DNT]"] = {
415107,
},
["[DNT] Back En-masse"] = {
415110,
},
["[DNT] Valunei Hammer of Wrath Event"] = {
415111,
},
["Malignant Ejection"] = {
415117,
415189,
},
["Incarnate Death"] = {
415130,
415245,
},
["Lich Frost"] = {
415132,
},
["Gathering Frost"] = {
415136,
},
["[DNT] Torch Unlock"] = {
415137,
},
["Calming Baby Vorquin"] = {
415141,
},
["Time Signature - Q4/Q5 Complete Ping [DNT]"] = {
415146,
},
["Moonkin Mayhem"] = {
415147,
415151,
},
["[DNT] Moonkin Summon 1"] = {
415148,
},
["Capturing Skitterfly"] = {
415149,
},
["Catching Baby Hornswog"] = {
415152,
},
["Gilded Sunglasses Periodic"] = {
415163,
},
["Portal to Exoramas"] = {
415164,
},
["Stabilizing Wards"] = {
415166,
},
["\"Borrowing\" Book"] = {
415167,
},
["Scourge General"] = {
415172,
415195,
},
["Wake Up!"] = {
415174,
415177,
},
["Melly's Metronographer++"] = {
415175,
},
["Create Melly's Metronographer++ item [DNT]"] = {
415178,
},
["Command Undeath"] = {
415180,
},
["Spawn Mantid Item [DNT]"] = {
415181,
415183,
},
["Moonkin Jump"] = {
415185,
415186,
},
["Primal Tsunami"] = {
415187,
},
["Moonfall"] = {
415188,
415190,
},
["Summon Wave"] = {
415191,
},
["Moontired"] = {
415192,
},
["Festering Blades"] = {
415193,
415196,
415197,
415199,
},
["Killed Scourge Boss [DNT]"] = {
415194,
},
["Eye of Kilrogg Aura Cance - Selfl [DNT]"] = {
415198,
},
["Direct Order - 'End It'"] = {
415200,
},
["Pulling Weed"] = {
415201,
1277321,
},
["Weed Pull Complete"] = {
415202,
},
["[DNT] Send Event: To Wisp"] = {
415203,
},
["[DNT] Tracking Quest"] = {
415206,
436735,
436766,
436768,
436777,
436778,
438930,
466959,
1232626,
},
["Everweaving Threads"] = {
415207,
418220,
418491,
420889,
},
["Threads of Life"] = {
415208,
415209,
418490,
420890,
423094,
423357,
425745,
425746,
425753,
425772,
425773,
425778,
425780,
425781,
426244,
427136,
427137,
427138,
427139,
427140,
427141,
427186,
427741,
427870,
},
["[DNT] Tracking Quest: Reset Quests"] = {
415210,
},
["[DNT] Ping Spell: Q03 Conversation"] = {
415211,
},
["Feltouched Corpse Purified"] = {
415212,
},
["Incanter's Ritual"] = {
415213,
},
["Dreamsurge Heartbloom"] = {
415216,
415224,
415225,
415239,
},
["Evoker Augmentation 10.0 Class Set 4pc"] = {
415221,
},
["Evoker Augmentation 10.0 Class Set 2pc"] = {
415222,
},
["Wind Vortex"] = {
415226,
415227,
415228,
415229,
},
["Waste Cannonball"] = {
415234,
415235,
},
["Wave Counter"] = {
415238,
},
["Ping Portal"] = {
415248,
},
["Bomb Lobber Visual"] = {
415255,
},
["Everburning Shield"] = {
415256,
},
["Shrapnel Spreader Visual"] = {
415258,
},
["[DNT] Test Inebriation (Movement Only)"] = {
415261,
},
["Insidious Cackle"] = {
415262,
415272,
418131,
418132,
418135,
422280,
},
["Gathering Flames"] = {
415263,
415265,
415266,
415278,
},
["Flamethrower Visual"] = {
415271,
},
["Sniper Rifle Visual"] = {
415273,
},
["Dreamsurge Hibernation"] = {
415275,
415277,
},
["Chaingun Visual"] = {
415276,
},
["[DNT] Despawn Phase"] = {
415283,
},
["Paracausal Fragment of Thunderfin, Humid Blade of the Tideseeker"] = {
415284,
415410,
418893,
},
["Vine Visual [DNT]"] = {
415285,
},
["[DNT] Send Event: Conversation at Jaedenar"] = {
415286,
},
["Bomb Visual"] = {
415291,
},
["Eruption [DNT]"] = {
415293,
},
["Scatter Fireseeds"] = {
415294,
415296,
415302,
},
["Hot Head"] = {
415295,
415300,
415301,
415313,
415314,
415316,
415318,
415329,
415330,
416342,
423621,
423623,
423626,
},
["Entangling Sprout"] = {
415307,
},
["Burning Germination"] = {
415310,
},
["Burnt Out"] = {
415311,
},
["[DNT] Dowsing - Igira's Watch"] = {
415317,
},
["Summon Murloc You [DNT]"] = {
415321,
415323,
},
["Summon Murloc You"] = {
415322,
415324,
},
["Kill Credit: Larodar [DNT]"] = {
415328,
},
["Tideseeker's Cataclysm"] = {
415339,
415395,
},
["Interval"] = {
415347,
415348,
415350,
415351,
415353,
},
["Depleted Dreams"] = {
415349,
},
["Terror Blades"] = {
415355,
415360,
415365,
415367,
},
["Chaotic Time"] = {
415357,
415359,
},
["Summon (DNT)"] = {
415376,
418277,
461206,
1307514,
},
["Death Ping [DNT]"] = {
415379,
},
["Start Conversation: Talking Heads 4 [DNT]"] = {
415381,
},
["Start Conversation: Talking Heads 5 [DNT]"] = {
415382,
},
["Start Conversation: Talking Heads 8 [DNT]"] = {
415384,
},
["Start Conversation: Talking Heads 7 [DNT]"] = {
415385,
},
["Start Conversation: Talking Heads 6 [DNT]"] = {
415386,
},
["Start Conversation: Talking Heads 9 [DNT]"] = {
415387,
},
["Start Conversation: Talking Heads End [DNT]"] = {
415389,
},
["More Rumble"] = {
415393,
415394,
},
["Stop the Rumble"] = {
415396,
415397,
},
["Tower - Clear All + Despawn [DNT]"] = {
415400,
},
["Minor Find Excavation Area Triggers [DNT]"] = {
415402,
417198,
422665,
},
["Fungalstorm"] = {
415404,
415406,
425293,
},
["Tideseeker's Thunder"] = {
415412,
},
["Benevolence"] = {
415416,
},
["History Viewed [DNT]"] = {
415417,
417249,
},
["Dreamway of the Flame"] = {
415419,
},
["Summon Mite (SHY)"] = {
415432,
},
["Fishy Stain"] = {
415433,
415434,
},
["Infinite Bolt"] = {
415435,
},
["Tainted Sands"] = {
415436,
},
["Arcane Channeling w/ Portal"] = {
415440,
},
["[DNT] Kill Credit: Bear Cleansed"] = {
415443,
},
["[DNT] Escort: Talked with Maiev"] = {
415447,
},
["Astral Blades"] = {
415455,
415458,
415463,
415464,
},
["Carrying Heavy Cannonballs"] = {
415461,
},
["Rewind!"] = {
415468,
},
["Bunny Visual + Area Trigger [DNT]"] = {
415476,
417152,
417972,
422633,
},
["Step 06 Mulch [DNT]"] = {
415477,
},
["Essence Devourer"] = {
415479,
415673,
415676,
},
["Despawn De-Energize Objects [DNT]"] = {
415485,
},
["Time Rift Portal Fade out"] = {
415490,
},
["Fungal Charge"] = {
415491,
415492,
415493,
415494,
415496,
},
["Gloopy Fungus"] = {
415495,
},
["Rift-Mender's Vestments"] = {
415497,
},
["Destroy Bomb"] = {
415500,
415501,
415529,
},
["Medals"] = {
415504,
415655,
419953,
466687,
},
["[DNT] Kill Credit: Nolaki Freed"] = {
415505,
},
["Fungal Leap"] = {
415508,
415509,
415510,
},
["Defending the Tree"] = {
415512,
},
["[DNT] Tree Defender Aura"] = {
415514,
415542,
},
["Dreamwalker's Embrace"] = {
415516,
415649,
415651,
},
["Dreamsurge Guidance"] = {
415520,
415615,
415627,
415840,
415841,
420429,
420432,
420433,
420434,
420435,
420436,
420437,
420438,
420439,
420440,
},
["Shrapnel Mine"] = {
415521,
415522,
415523,
415524,
},
["Wave Limit"] = {
415526,
},
["[DNT] Tree Defender"] = {
415527,
},
["[DNT] EAB Spot Rewind"] = {
415528,
},
["[DNT] Tree Defender 2"] = {
415534,
},
["Wicker Man of Shadows"] = {
415536,
415547,
},
["Race Times: Ruby Lifeshrine Loop"] = {
415541,
},
["Superbloom Ride Vehicle"] = {
415546,
},
["Portal Visual [DNT]"] = {
415548,
},
["Ash Bomb"] = {
415555,
415556,
415557,
415559,
},
["Wolfheart"] = {
415558,
},
["[DNT] Wickerman of Shadows Cosmetic"] = {
415563,
},
["Arrow Visual [DNT]"] = {
415565,
415572,
},
["Silver"] = {
415566,
},
["Dreamwalker's Healing Potion"] = {
415569,
415628,
},
["[DNT] Summon Guardian: Lysander Starshade"] = {
415573,
415583,
418649,
418650,
},
["[DNT] Summon Guardian: Arko'narin Starshade"] = {
415574,
415580,
},
["Wicker Man of Delusions"] = {
415575,
415577,
},
["[DNT] Wickerman of Delusions Cosmetic"] = {
415578,
},
["[DNT] Skull of Guldan Aura"] = {
415579,
},
["Communing with Stone"] = {
415582,
},
["Binding Visual [DNT]"] = {
415584,
415586,
},
["Warden's Vigilance"] = {
415592,
415597,
},
["[DNT] Small Clue Line Ping"] = {
415595,
415910,
416309,
416460,
416661,
418376,
},
["Encapsulated Destiny"] = {
415603,
421662,
},
["[DNT] Medium Clue Line Ping"] = {
415608,
415917,
416310,
416470,
416662,
418375,
},
["Wicker Man of Thorns"] = {
415611,
415612,
},
["Greater Encapsulated Destiny"] = {
415613,
415621,
415622,
417275,
417276,
},
["[DNT] Wickerman of Thorns Cosmetic"] = {
415618,
},
["Activate Murloc Heroes [DNT]"] = {
415619,
},
["[DNT] Spellvis for Djaradin Spear"] = {
415620,
},
["Heart Stopper"] = {
415623,
415624,
415636,
426420,
426447,
},
["Wicker Man of Embers"] = {
415629,
415630,
},
["[DNT] Wicker man of Embers Cosmetic"] = {
415631,
},
["[DNT] Felemental Boss Aura"] = {
415634,
},
["Race Times: Wild Preserve Slalom"] = {
415638,
},
["Race Times: Emberflow Flight"] = {
415639,
},
["Race Times: Apex Canopy River Run"] = {
415640,
},
["Race Times: Uktulut Coaster"] = {
415641,
},
["Race Times: Wingrest Roundabout"] = {
415642,
},
["Race Times: Flashfrost Flyover"] = {
415643,
},
["Race Times: Wild Preserve Circuit"] = {
415644,
},
["As it was Foreseen"] = {
415646,
},
["Race Times: Sundapple Copse Circuit"] = {
415650,
},
["Race Times: Fen Flythrough"] = {
415652,
},
["Race Times: Ravine River Run"] = {
415653,
},
["Race Times: Emerald Gardens Ascent"] = {
415654,
},
["Race Times: Maruukai Dash"] = {
415656,
},
["Race Times: Mirror of the Sky Dash"] = {
415657,
},
["Race Times: River Rapids Route"] = {
415658,
},
["Race Times: Azure Span Sprint"] = {
415659,
},
["Race Times: Azure Span Slalom"] = {
415660,
},
["Race Times: Vakthros Ascent"] = {
415661,
},
["Race Times: Iskaara Tour"] = {
415662,
},
["Race Times: Frostland Flyover"] = {
415663,
},
["Race Times: Archive Ambit"] = {
415664,
},
["Race Times: Flowing Forest Flight"] = {
415665,
},
["Race Times: Tyrhold Trial"] = {
415666,
},
["Earth Tremor"] = {
415667,
},
["Race Times: Cliffside Circuit"] = {
415668,
},
["Race Times: Academy Ascent"] = {
415669,
},
["Race Times: Garden Gallivant"] = {
415670,
},
["Race Times: Caverns Criss-Cross"] = {
415671,
},
["Blood Horde Gun Rack"] = {
415686,
415687,
415688,
},
["Great Glorious Alliance Gun Rack"] = {
415689,
415690,
415691,
},
["Smokehog"] = {
415692,
},
["Towing Giant Bomb"] = {
415694,
415695,
},
["Bomb Movement"] = {
415696,
},
["Bloodmine"] = {
415698,
415700,
415701,
415702,
},
["Impenetrable Shield of the Light"] = {
415721,
415722,
},
["Infinite Bolt Volley"] = {
415770,
},
["[DNT] Listener"] = {
415772,
},
["Temporal Detonation"] = {
415773,
1240105,
},
["[DNT] Large Clue Line Ping"] = {
415779,
415977,
416311,
416471,
416663,
418374,
},
["PoW Chains"] = {
415784,
415785,
},
["Race Times: Stormsunder Crater Circuit"] = {
415789,
},
["Race Times: Morqut Ascent"] = {
415790,
},
["Race Times: Aerie Chasm Cruise"] = {
415791,
},
["Race Times: Southern Reach Route"] = {
415792,
},
["Race Times: Caldera Coaster"] = {
415793,
},
["Race Times: Forbidden Reach Rush"] = {
415794,
},
["Race Times: Crystal Circuit"] = {
415795,
},
["Race Times: Caldera Cruise"] = {
415796,
},
["Race Times: Brimstone Scramble"] = {
415797,
},
["Race Times: Shimmering Slalom"] = {
415798,
},
["Race Times: Loamm Roamm"] = {
415799,
},
["Race Times: Sulfur Sprint"] = {
415800,
},
["[DNT] Arcane Familiar - Split Up"] = {
415802,
415807,
415809,
415855,
415856,
415857,
416472,
416473,
416474,
416664,
416665,
416667,
418382,
418391,
418392,
418686,
418687,
418688,
},
["Potion of Withering Dreams"] = {
415810,
423414,
423416,
},
["Valhalas Ceremonial Armor"] = {
415811,
},
["Hauberk of Discipline"] = {
415814,
},
["Lifegiver's Garms"] = {
415823,
},
["Decorous Garments"] = {
415824,
},
["Guard Captain Spawn Spell"] = {
415825,
444462,
},
["Triangulate"] = {
415826,
},
["Dreamstep"] = {
415827,
},
["[DNT] Horseman Aura A"] = {
415830,
},
["[DNT] Horseman Aura B"] = {
415831,
},
["[DNT] Horseman Aura C"] = {
415832,
},
["[DNT] Horseman Aura D"] = {
415833,
},
["[DNT] Horseman Aura E"] = {
415834,
},
["[DNT] Horseman Unique Auras"] = {
415844,
},
["Holy Armageddon"] = {
415847,
},
["Here you go friend!"] = {
415849,
416105,
},
["Flamevenom"] = {
415850,
},
["Slumbering"] = {
415854,
},
["Ember Curse"] = {
415858,
415861,
415862,
415865,
415923,
415925,
415930,
415941,
415944,
415949,
415955,
415956,
415957,
415958,
415960,
415961,
415984,
415985,
415987,
415990,
416019,
416021,
416022,
416024,
416164,
416165,
416167,
416168,
416172,
416173,
416175,
416177,
416178,
416179,
416180,
416181,
},
["[DNT] Earth Site Marker Aura"] = {
415859,
},
["[DNT] Water Site Marker Aura"] = {
415860,
},
["Out of Sync"] = {
415863,
418619,
},
["Wicker Man's Shadow"] = {
415864,
},
["Race Times: Felwood Flyover"] = {
415866,
},
["Race Times: Winter Wander"] = {
415867,
},
["Race Times: Nordrassil Spiral"] = {
415868,
},
["Race Times: Hyjal Hotfoot"] = {
415869,
},
["Race Times: Rocketway Ride"] = {
415870,
},
["Race Times: Ashenvale Ambit"] = {
415871,
},
["Race Times: Durotar Tour"] = {
415872,
},
["Race Times: Webwinder Weave"] = {
415873,
},
["Race Times: Desolace Drift"] = {
415874,
},
["Race Times: Great Divide Dive"] = {
415875,
},
["Race Times: Razorfen Roundabout"] = {
415876,
},
["Race Times: Thousand Needles Thread"] = {
415877,
},
["Race Times: Feralas Ruins Ramble"] = {
415878,
},
["Race Times: Ahn'Qiraj Circuit"] = {
415879,
},
["Race Times: Uldum Tour"] = {
415880,
},
["Race Times: Un'Goro Crater Circuit"] = {
415881,
},
["[DNT] Banshee Queen Aura"] = {
415882,
},
["Test Missle"] = {
415884,
},
["Gift of the White War Wolf"] = {
415887,
},
["Remove 1 Out of Sync Stack [DNT]"] = {
415888,
},
["[DNT] Dragon Isles - Sound Enabler- WAR Machine"] = {
415889,
},
["Bomb Lobber"] = {
415893,
415894,
415951,
416725,
417214,
417215,
},
["Shrapnel Spreader"] = {
415896,
416476,
416726,
417227,
},
["(DNT) Shadow Channelling"] = {
415897,
},
["Railgun"] = {
415900,
416556,
416728,
417243,
466574,
},
["Crankshot"] = {
415902,
415903,
415904,
415905,
416564,
416730,
},
["[DNT]Whelp: Sleep Zzz (small)"] = {
415911,
},
["Improved Mass Invisibility"] = {
415945,
},
["[DNT] Credit Event"] = {
415950,
},
["Time Slime Prime Combat Start Conversation [DNT]"] = {
415952,
},
["Cogs-and-Bolts-o-Meter Apply Skill Bar"] = {
415964,
},
["[PH] Cogs  Area Trigger"] = {
415965,
},
["Bubbling Brews"] = {
415967,
415968,
1220448,
1220492,
1220502,
1220503,
},
["Cancel Valdrakken Bubbles"] = {
415969,
},
["Evoker Warnings"] = {
415970,
416016,
416025,
416026,
416107,
416110,
},
["[DNT] Spellvis for Tuskarr Scaling Knife"] = {
415979,
},
["[DNT] Spellvis for Kebab"] = {
415982,
},
["Enter Minidungeon"] = {
415983,
},
["Slumbering Peacebloom Tea"] = {
416001,
},
["[DNT] Kill Credit: Fel Portal Closed"] = {
416018,
},
["Falling rock"] = {
416023,
416060,
416174,
},
["Signaling Lysander"] = {
416036,
},
["Umbral Destruction"] = {
416040,
416048,
416056,
424065,
424076,
426763,
426936,
429260,
},
["Dreaming Devotion"] = {
416047,
416120,
416122,
416123,
416127,
416132,
},
["Wracking Skewer"] = {
416052,
426765,
},
["Lysander's Concern"] = {
416061,
416070,
},
["Rotting Pool"] = {
416067,
416071,
416072,
},
["Phase Blocker [DNT]"] = {
416078,
},
["BIG Bunny Visual + Area Trigger [DNT]"] = {
416088,
418597,
418677,
},
["Fuel the Fire"] = {
416094,
},
["Eon Overload"] = {
416096,
},
["[DNT] On the Move"] = {
416097,
417853,
434979,
441721,
441774,
444457,
447896,
},
["[DNT] Cancel On the Move"] = {
416098,
417854,
},
["Dreamsurge Dreamfall"] = {
416101,
416103,
},
["Gift of the Ravenous Black Gryphon"] = {
416104,
},
["Fungal Recovery"] = {
416108,
},
["(DNT) Channel: Amber"] = {
416109,
},
["[DNT] Centaur Site Marker Aura"] = {
416119,
},
["Beckon Timeways"] = {
416121,
416130,
},
["Event Push [DNT]"] = {
416126,
424112,
424118,
425744,
425776,
427232,
427903,
428899,
429041,
430911,
431155,
431237,
431369,
431930,
432848,
434667,
436959,
437170,
454639,
455204,
458394,
458451,
458837,
458862,
459354,
459701,
460481,
461469,
464214,
464436,
468155,
470144,
472274,
472586,
472857,
472967,
473404,
474403,
1214045,
1222198,
1222200,
1223045,
1223208,
1223737,
1223849,
1224820,
1224846,
1225289,
1225821,
1227970,
1230625,
1252011,
1256669,
1261450,
1264647,
1265401,
1265975,
1266771,
1266959,
1267224,
1269174,
1270950,
1286811,
},
["RTC 1st Pass [DNT]"] = {
416129,
},
["(DNT) Summon Klaxxi Warriors"] = {
416131,
},
["Felwort Vine Pulling"] = {
416138,
},
["Temporal Breath"] = {
416139,
},
["Harvester - Speak"] = {
416140,
},
["Plague Exposure"] = {
416142,
},
["Portable Party Platter"] = {
416145,
416149,
},
["Red Eyes [DNT]"] = {
416146,
},
["[DNT] Bloodfeast Aura"] = {
416147,
},
["Summon Infinite Keeper"] = {
416148,
416152,
420049,
420058,
},
["[DNT] Clue Spot, Jackpot"] = {
416161,
416163,
416169,
416176,
416193,
417001,
},
["(DNT) Amber Pool"] = {
416171,
},
["Timeline Radiance"] = {
416182,
416184,
416185,
},
["Fiendish Prowess"] = {
416183,
},
["[DNT] Meat Missiles"] = {
416187,
},
["Disable Drops"] = {
416190,
},
["Carry Abomination Chunk"] = {
416191,
},
["[DNT] Infinite Summoner Enter Combat Lockout"] = {
416195,
},
["[DNT] Encounter: In Lower Floor Area Trigger"] = {
416202,
},
["[DNT] Test Mounting in Combat"] = {
416203,
},
["[DNT]Cancel Red Whelp Intro Conversation"] = {
416204,
},
["Time-Displaced"] = {
416205,
},
["Throw Into Rift"] = {
416208,
},
["[DNT] Meat Rift Impact"] = {
416211,
},
["Covered in Rude Drawings"] = {
416214,
},
["Stay Awhile"] = {
416217,
1258030,
1258037,
1258063,
1277479,
1277521,
1287332,
1287334,
1287635,
1323978,
},
["[DNT] Send Event: Conversation in Shadow Hold's Lower Floor"] = {
416218,
},
["Lord Banehollow's Soulstone"] = {
416219,
416229,
416694,
},
["[DNT] Bloody Time Rift Aura"] = {
416222,
},
["Dwarven Medicine"] = {
416224,
419775,
421373,
449197,
458119,
460909,
1226262,
},
["[DNT] Bloody Rift Explosion"] = {
416226,
},
["Temporal Projection"] = {
416231,
},
["Tower - Major Find - Clear All + Despawn [DNT]"] = {
416235,
},
["Choking Darkness"] = {
416236,
416238,
416857,
},
["Watch History Unfold"] = {
416240,
},
["[DNT]Cancel Bronze Whelp Intro Conversation"] = {
416243,
},
["Ping De-Energize Creature [DNT]"] = {
416248,
},
["De-Energize Stomp Aura [DNT]"] = {
416249,
},
["[DNT] Create Item: Waking Lotus"] = {
416253,
},
["[DNT] Dormant Temporal Rift"] = {
416260,
},
["Collapsing Time Rift"] = {
416261,
},
["Infinite Corruption"] = {
416263,
416264,
416265,
416266,
416290,
},
["Necrotic Outburst"] = {
416267,
417404,
},
["Corroded Armor"] = {
416268,
418345,
},
["RAF2"] = {
416269,
},
["Honor of the Forsaken"] = {
416270,
},
["[DNT] RP Aura"] = {
416279,
435549,
},
["[DNT] Elemental Familiar - Split Up"] = {
416286,
416289,
416291,
},
["Cursed Hot Head"] = {
416327,
416331,
416332,
416334,
416335,
},
["Grimoire of the Hellfire Fel Imp"] = {
416330,
},
["Grimoire of the Void-Touched Fel Imp"] = {
416336,
},
["Grimoire of the Trickster Fel Imp"] = {
416339,
},
["Malefic Impact"] = {
416341,
},
["Grimoire of the Fiendish Imp"] = {
416344,
},
["Grimoire of the Darkfire Imp"] = {
416352,
},
["[DNT] Book Storm"] = {
416353,
},
["Grimoire of the Felfrost Imp"] = {
416360,
},
["Shadowflame Acolyte"] = {
416361,
},
["[DNT] Book Aura"] = {
416362,
},
["[DNT]Cancel Blue Whelp Intro Conversation"] = {
416363,
},
["Grimoire of the Dreadfire Imp"] = {
416364,
},
["[DNT]Cancel Green Whelp Intro Conversation"] = {
416365,
},
["Grimoire of the Netherbound Imp"] = {
416366,
},
["[DNT] Book Storm Area Trigger FX"] = {
416367,
},
["Grimoire of the Felblaze Imp"] = {
416368,
},
["Blinding Frost"] = {
416369,
},
["Jackhammer Shovel"] = {
416370,
},
["De-Energize Self [DNT]"] = {
416371,
},
["[DNT] Delusion Curse Visual"] = {
416479,
},
["Unleashed Inferno"] = {
416506,
},
["[DNT] Delusion Clone Mirror"] = {
416555,
},
["[DNT] Area Trigger Ping"] = {
416559,
},
["Smoldering Dreamheart"] = {
416560,
},
["Ashen Dreamheart"] = {
416561,
},
["Blazing Dreamheart"] = {
416562,
},
["Tormented Dreamheart"] = {
416563,
},
["Verdurous Dreamheart"] = {
416565,
},
["[DNT] Ride Book Vehicle"] = {
416566,
},
["Rip Pages"] = {
416592,
420230,
},
["Xavius' Gambit"] = {
416615,
},
["Summon Dreadsquall"] = {
416616,
},
["[DNT] Nest Interact"] = {
416617,
},
["Doom Blossom"] = {
416621,
416699,
},
["Paused"] = {
416633,
420108,
424193,
424437,
},
["[DNT] Despawn Bunny"] = {
416666,
},
["[DNT] Delusions AT Cosmetic Despawn"] = {
416670,
416674,
416677,
416680,
416698,
416700,
416702,
416703,
416704,
416705,
},
["[DNT] Book Destroyed"] = {
416673,
},
["Learn Princess Vorquistrasza"] = {
416678,
},
["Intrepid Shortblade"] = {
416682,
},
["Valiant Shortblade"] = {
416683,
},
["Magebane Nexus"] = {
416684,
},
["Smoked Fireshooter"] = {
416685,
},
["Stormwatcher"] = {
416686,
},
["Sacred Guardian"] = {
416687,
},
["Ichor Slicer"] = {
416688,
},
["Skullstone Bludgeon"] = {
416689,
},
["Wanderer's Guide"] = {
416690,
},
["Refurbished Purifier"] = {
416691,
},
["Sanctified Leather Hat"] = {
416692,
},
["Learn Annuna"] = {
416693,
},
["Learn Pallibrius"] = {
416695,
},
["Learn Somnius"] = {
416696,
},
["Identified Item"] = {
416697,
},
["Disabled Legion Console"] = {
416701,
},
["[DNT] Test Required Mount Capability Flags"] = {
416707,
},
["[DNT] Ping: Start Ceremony"] = {
416711,
},
["[DNT] Play Scene: Facial Marking Runes"] = {
416712,
},
["Necrotic Essence"] = {
416713,
},
["Intensifying Flame"] = {
416714,
419800,
},
["Blast Zone"] = {
416719,
451755,
},
["[DNT] Slain"] = {
416723,
},
["Blood Horde Weapon"] = {
416731,
},
["Great Glorious Alliance Weapon"] = {
416732,
},
["[DNT] Facial Marking: Conversation Start"] = {
416733,
},
["[DNT] Facial Marking: Completed"] = {
416734,
},
["[DNT] Facial Marking: Cancel Scene"] = {
416735,
},
["Teleport: Ulderoth"] = {
416736,
},
["Teleport: Azewrath"] = {
416737,
},
["Teleport: Azq'roth"] = {
416738,
},
["Teleport: The Warlands"] = {
416739,
},
["Teleport: A.Z.E.R.O.T.H."] = {
416740,
},
["Tear Away Flesh"] = {
416743,
},
["Poisonous Mandibles"] = {
416744,
},
["Anub'ar's Poison"] = {
416745,
},
["Ensnaring Toss"] = {
416750,
},
["Plague Miasma"] = {
416751,
417220,
},
["[DNT] Test Sound Titan Nova Heavy"] = {
416755,
},
["[DNT] Test Sound Titan Channel Omni"] = {
416756,
442996,
},
["[DNT] Test Sound Titan Bolt"] = {
416757,
416758,
416759,
},
["[DNT] Ice Block Aura"] = {
416762,
},
["Menethil Mischief"] = {
416766,
},
["Frozen Fracas"] = {
416773,
},
["[DNT] Ghostly Cosmetic"] = {
416779,
423645,
},
["[DNT] Kick Ice Block Extra Action Aura"] = {
416781,
},
["[DNT] Infinite Summoner - Cosmetic Channel - Out of Combat"] = {
416783,
},
["Kick Pulsing Crystal"] = {
416784,
},
["[DNT] Trigger Spot"] = {
416786,
},
["Warmed Up"] = {
416787,
},
["Place Harvest Torch"] = {
416791,
416794,
},
["Spear Returned"] = {
416795,
416823,
416824,
},
["Spare Harvest Torch"] = {
416796,
},
["[DNT] Face Crystal"] = {
416797,
},
["[DNT] Ice Block Enters Portal"] = {
416801,
},
["[DNT] Fightin' Greens"] = {
416802,
419586,
421864,
},
["[DNT] Into the Portal"] = {
416808,
},
["Pterrordax Bonk"] = {
416810,
},
["Creature of Dream"] = {
416811,
420351,
424811,
429610,
434250,
},
["Remove Items Fel pinescones"] = {
416815,
},
["Infernal Decimation"] = {
416817,
},
["Devastator Explosion"] = {
416819,
},
["[DNT] Ice Block Eject All Passengers"] = {
416821,
},
["[DNT] Exit Ice Block"] = {
416822,
},
["Moon's Eclipse"] = {
416827,
416833,
416845,
416855,
},
["Chaos Brand - Copy"] = {
416829,
416830,
},
["Malleable Monstrosity"] = {
416831,
},
["[DNT] Ride Frost Giant"] = {
416832,
},
["[DNT] Despawn Ping"] = {
416835,
429035,
433965,
1232525,
},
["10.1 Loamm Niffen Alt Rep Buff Quick Change [DNT]"] = {
416836,
417362,
},
["Race Times: Gilneas Gambit"] = {
416839,
},
["Race Times: Loch Modan Loop"] = {
416840,
},
["Race Times: Searing Slalom"] = {
416841,
},
["Race Times: Twilight Terror"] = {
416842,
},
["Race Times: Deadwind Derby"] = {
416843,
},
["Race Times: Elwynn Forest Flash"] = {
416844,
},
["Race Times: Gurubashi Gala"] = {
416846,
},
["Race Times: Ironforge Interceptor"] = {
416847,
},
["Race Times: Blasted Lands Bolt"] = {
416848,
},
["Race Times: Plaguelands Plunge"] = {
416849,
},
["Race Times: Booty Bay Blast"] = {
416850,
},
["Race Times: Fuselight Night Flight"] = {
416851,
},
["Race Times: Krazzworks Klash"] = {
416852,
},
["Race Times: Redridge Rally"] = {
416853,
},
["[DNT] Frost Giant Dissolve"] = {
416854,
},
["Shadow Curse"] = {
416856,
416864,
416865,
416987,
416988,
417019,
417020,
417224,
417228,
417233,
},
["[DNT] Shadow Fire Cosmetic"] = {
416860,
},
["Polymorph Dreadlord"] = {
416862,
},
["Idol Seat - Get Targets"] = {
416866,
},
["Lightforge's Blessing"] = {
416871,
},
["Lightforge's Inspiration"] = {
416872,
416873,
},
["As Was Foreseen"] = {
416874,
},
["Lightforge"] = {
416876,
},
["Dream Attunement"] = {
416877,
422306,
422812,
426871,
426931,
426932,
426933,
427352,
},
["[PH] Interact with Idol Objective"] = {
416878,
},
["Earth Breath"] = {
416879,
416880,
},
["[DNT] Active Temporal Rift"] = {
416883,
},
["[DNT] Through the Rift"] = {
416884,
416885,
},
["[DNT] Open Rift"] = {
416886,
},
["Repairing Timeways"] = {
416959,
},
["Restrained Val'kyr"] = {
416961,
},
["Drop Unborn Val'kyr"] = {
416985,
},
["Val'kyr Toss"] = {
416986,
},
["[DNT] Summon Unborn"] = {
416989,
420227,
},
["[DNT] Grasp of Shadow Cosmetic"] = {
416992,
},
["[DNT] Rift Impact"] = {
416995,
},
["[DNT] Test Force Equip"] = {
416997,
},
["Fyr'alath the Dreamrender"] = {
417000,
420248,
},
["[DNT] Tracking Quest - Small"] = {
417005,
},
["[DNT] Tracking Quest - Medium"] = {
417006,
},
["[DNT] Tracking Quest - Large"] = {
417007,
},
["[DNT] On Death"] = {
417008,
},
["[DNT] Q03 - Medium Clue Line Ping"] = {
417009,
},
["[DNT] Q03 - Large Clue Line Ping"] = {
417010,
},
["Transmute Information"] = {
417012,
433811,
},
["10.1.5 Secrets - Idol - 00"] = {
417015,
},
["Bar Tab Covered [DNT]"] = {
417021,
},
["[DNT] Frozen Shackles"] = {
417022,
417031,
417032,
},
["Wild Blade"] = {
417033,
417121,
417125,
417129,
417248,
},
["Ingredient Game - Active"] = {
417034,
},
["Ingredient Game Active - Cancel"] = {
417036,
},
["Summon Ingredient Quest Giver"] = {
417037,
417070,
420743,
420745,
433985,
433986,
444245,
444246,
469016,
1230669,
1230670,
1246613,
1246615,
1287491,
1287492,
},
["[DNT] Bolvar Exit Vehicle"] = {
417038,
},
["Freya's Blessing"] = {
417041,
},
["[DNT] Sentinel React"] = {
417047,
},
["Prophetic Stonescale"] = {
417049,
417050,
417069,
417139,
417290,
417356,
},
["A Man and His Horse Ride Along"] = {
417055,
},
["Infused Hourglass"] = {
417124,
417140,
417144,
417153,
417154,
417156,
},
["Moontouched Vestments"] = {
417130,
},
["Rage of Fyr'alath"] = {
417131,
417132,
417134,
417138,
420564,
424094,
},
["Grab Hourglass"] = {
417133,
},
["Place Hourglass"] = {
417137,
},
["Add Ingredient D"] = {
417143,
},
["Blow Dry"] = {
417150,
417151,
},
["Infused Hourglass Sand"] = {
417160,
},
["Add Ingredient C"] = {
417163,
},
["Add Ingredient B"] = {
417167,
},
["Add Ingredient A"] = {
417168,
},
["Progress Tracker"] = {
417172,
1257904,
},
["Tiered Medallion Setting - Upgrade (DNT)"] = {
417175,
417176,
417177,
417178,
417179,
},
["More Breeze"] = {
417180,
417181,
},
["Over"] = {
417182,
},
["Remove a Stack"] = {
417183,
1257919,
},
["Trigger Stalker D"] = {
417186,
},
["Ingredient A,B,C,D Visuals"] = {
417187,
1287750,
},
["Trigger Stalker C"] = {
417188,
},
["Trigger Stalker B"] = {
417189,
},
["Trigger Stalker A"] = {
417190,
},
["Initial Priest"] = {
417191,
},
["Stop the Breeze"] = {
417193,
417194,
},
["Rewind Viewed [DNT]"] = {
417195,
},
["Minor Finds - Clear All Auras [DNT]"] = {
417197,
},
["Blistering Shalewing: Target Selector [DNT]"] = {
417200,
},
["Box of Tampered Reality"] = {
417205,
},
["Box of Volatile Reality"] = {
417207,
},
["Box of Collapsed  Reality"] = {
417208,
},
["[DNT] Banshee Aura"] = {
417209,
},
["[DNT] Summon Vereesa"] = {
417216,
},
["[DNT] Vereesa Spawn"] = {
417217,
},
["(DNT) Void Prison Breaking"] = {
417219,
},
["Base Spawn Enemy Death"] = {
417221,
},
["Despawn and Scene Cleanup [DNT]"] = {
417222,
},
["[DNT] Shadows Curse Visual"] = {
417232,
},
["Watch Events Unfold"] = {
417235,
},
["Fish of Gill'dan"] = {
417237,
417241,
417242,
},
["Spawn Scourge Item [DNT]"] = {
417238,
417239,
},
["Create Lord Banehollow's Soulstone Glyph"] = {
417240,
},
["Killed Death Knight You [DNT]"] = {
417244,
},
["Ancestral Clefthoof"] = {
417245,
},
["Grill and Chill"] = {
417246,
},
["A Fishy Trade"] = {
417250,
},
["Summon Fruit"] = {
417253,
417287,
417289,
417291,
422215,
422216,
},
["Lost Slime"] = {
417254,
417255,
417256,
417257,
417258,
417259,
},
["Reunited"] = {
417260,
},
["[DNT] Clearing the Skies Credit"] = {
417261,
},
["Meet Eternus"] = {
417268,
},
["[DNT] Dowsing - Academy Tutorial"] = {
417270,
},
["[DNT] Spellvis for Nirobin's Specs"] = {
417271,
},
["Scroll of Liquid Form"] = {
417273,
417277,
},
["Phylactery of the Zealot"] = {
417274,
},
["[DNT] Travard flies to Brackenhide"] = {
417279,
},
["[DNT] Sky Time"] = {
417281,
},
["[DNT] Lich Aura"] = {
417284,
},
["[DNT] Marithos Chains"] = {
417286,
},
["Watery Swirl"] = {
417292,
},
["[DNT] Kill Credit: Travard Eternus Chromie"] = {
417295,
},
["Watch History... Again"] = {
417296,
},
["[DNT] Flower Wave"] = {
417298,
417588,
},
["Watery Impact"] = {
417301,
},
["Call Val'kyr"] = {
417303,
417329,
417333,
},
["[DNT] Dowsing - Tutorial - Zenata Specs Scene"] = {
417306,
},
["Pausing Time"] = {
417309,
419298,
},
["Wet Whirl"] = {
417313,
417314,
},
["[DNT] Revive Ping"] = {
417317,
},
["Academy Tutorial Scene Complete [DNT]"] = {
417318,
},
["Glory to the Alliance"] = {
417320,
417321,
417322,
417337,
},
["[DNT] Destroy Channel"] = {
417323,
},
["[DNT] Emberbloom Cosmetic Aura"] = {
417324,
417341,
},
["[DNT] Carrying Marithos"] = {
417328,
},
["[DNT] Damage Phylactery"] = {
417334,
},
["[DNT] Phylactery Destroyed"] = {
417340,
},
["Earth Tremor 2"] = {
417344,
},
["Waking Dream Visual"] = {
417351,
},
["Temporal Loop"] = {
417352,
},
["Severed Spirit"] = {
417353,
417354,
417357,
417359,
417361,
417371,
417600,
417616,
417628,
},
["Unparalleled"] = {
417360,
},
["Severed Spirit Run Away"] = {
417364,
417366,
},
["Cliffside - Major Find - Clear All + Despawn [DNT]"] = {
417369,
},
["Initial Shaman"] = {
417374,
},
["[DNT] Air Site Marker Aura"] = {
417375,
},
["[DNT] Niffen Site Marker Aura"] = {
417376,
},
["[DNT] Dragonkin Site Marker Aura"] = {
417377,
},
["[DNT] Despawn EVERYTHING ping"] = {
417379,
434898,
434912,
},
["Text Prompt"] = {
417380,
},
["Initial Druid"] = {
417382,
},
["Initial Paladin"] = {
417383,
},
["Shadowy Toss"] = {
417386,
417496,
},
["Empowered Argent Dawn Commission"] = {
417391,
},
["Aerial Broadside"] = {
417393,
417394,
417395,
417396,
},
["[DNT] Cancel Scene"] = {
417398,
422946,
},
["Cosmetic - Sleep Zzz Breakable (Dead Anim)"] = {
417399,
},
["Tempest Tantrum Enable Aura"] = {
417405,
},
["Blood Venom"] = {
417406,
417409,
1284208,
1284210,
1284470,
1290178,
},
["Giving Farewell [DNT]"] = {
417408,
},
["Temporal Scar"] = {
417412,
417413,
417414,
},
["Scareloc"] = {
417417,
417418,
},
["Azmerloth Slime Pool"] = {
417420,
417421,
},
["[DNT] Dream Teleport"] = {
417422,
421619,
},
["Evolutionary Fountain"] = {
417423,
},
["[DNT] Peace Phase"] = {
417424,
421497,
},
["Purification Forge"] = {
417426,
417427,
},
["Fyr'alath's Bite"] = {
417431,
417445,
417446,
421506,
},
["Large Felwort Vine Pulling"] = {
417435,
},
["Thorny Surprise"] = {
417436,
417889,
417896,
417897,
417898,
417900,
417901,
417905,
417907,
417908,
417910,
417922,
},
["Storm Snatch Target Aura Cancel [DNT]"] = {
417442,
},
["Fyr'alath's Mark"] = {
417443,
417457,
417630,
},
["Accelerating Sandglass"] = {
417449,
417452,
417456,
417458,
},
["Dream Rend"] = {
417455,
419161,
419217,
420644,
425481,
428956,
428957,
428958,
429002,
},
["Wrathion Invites to Valdrakken [DNT]"] = {
417459,
},
["Slyvy"] = {
417464,
},
["Indicator [DNT]"] = {
417465,
},
["Indicator Visible [DNT]"] = {
417466,
},
["Inflame"] = {
417467,
},
["Loszkeleth's Support"] = {
417469,
},
["Displacement Barrier"] = {
417474,
417475,
},
["Displace Chronosequence"] = {
417481,
},
["Frigid Empowerment"] = {
417487,
417488,
},
["Winter's Blessing"] = {
417489,
},
["Numbing Blast"] = {
417490,
},
["Cryopathy"] = {
417491,
417492,
},
["Coldest Snap"] = {
417493,
},
["[DNT]Searing Slam Lockout Aura"] = {
417494,
},
["Sludge Stain"] = {
417497,
},
["Ignited Sludge"] = {
417498,
},
["Examine Soil"] = {
417504,
417506,
422714,
422716,
422725,
422727,
422728,
422729,
422730,
422731,
422754,
422755,
422756,
422757,
422758,
422760,
422762,
422763,
422764,
422765,
422766,
422767,
422768,
422769,
422770,
422771,
422772,
422773,
422774,
422775,
422777,
422780,
422781,
423157,
423158,
423982,
423983,
424287,
424288,
},
["To Dust"] = {
417507,
1271098,
},
["Gigantic Dreamseed"] = {
417508,
417526,
417550,
417867,
425848,
},
["Skardyn"] = {
417509,
},
["Ritual of the Voidmaw Felhunter"] = {
417510,
},
["To Dust (DNT)"] = {
417515,
},
["Checkpoint 5 Signpost [DNT]"] = {
417519,
},
["Visions of N'zoth"] = {
417520,
},
["Dragonskull Island - Abereth Betrayal Scene [DNT]"] = {
417523,
},
["Abereth Betrayal Scene Complete [DNT]"] = {
417525,
},
["Clone Check [DNT]"] = {
417528,
419542,
444038,
444041,
1216724,
1216726,
},
["Grimoire of the Xorothian Felhunter"] = {
417529,
},
["Trigger 1 [DNT]"] = {
417530,
419547,
},
["Trigger 2 [DNT]"] = {
417531,
419548,
},
["Retreat (Visual Only)"] = {
417533,
},
["Time-Thief's Gambit"] = {
417534,
417545,
},
["Spider Squished!"] = {
417535,
417536,
},
["Spider Squished - Cancel"] = {
417538,
},
["[DNT] Ground Check"] = {
417541,
},
["(DNT) Aqir Egg Breaking"] = {
417542,
},
["Grimoire of the Antoran Felhunter"] = {
417546,
},
["Grimoire of the Voracious Felmaw"] = {
417547,
},
["Riders of Azeroth Proto-Drake"] = {
417548,
},
["[DNT] Flame Beam"] = {
417551,
421127,
},
["Riders of Azeroth Velocidrake"] = {
417552,
},
["Riders of Azeroth Wylderdrake"] = {
417554,
},
["Riders of Azeroth Slitherdrake"] = {
417556,
},
["Kill Credit: Solve the Mystery"] = {
417558,
418438,
},
["Fire on Eye of Ysera [DNT]"] = {
417559,
},
["Pick Mount"] = {
417560,
417563,
417564,
417565,
417566,
431051,
431052,
},
["Eligibility Check [DNT]"] = {
417562,
},
["Frosty Feet"] = {
417568,
},
["Fel Gurrbllluurrbbblluurrr"] = {
417570,
417573,
417574,
},
["Green dragonspawn channel on fire attack"] = {
417572,
},
["Credit Aura [DNT]"] = {
417576,
},
["Kill Credit: Larodar (Aura) [DNT]"] = {
417580,
},
["Combusting Presence"] = {
417583,
417585,
1283546,
1283547,
},
["10.1.5 Secrets - Day 1 - Tutorial - Create Mystery Box"] = {
417584,
},
["Slip, Splash, and Slash"] = {
417586,
},
["Smoldering Banner of the Aspects"] = {
417591,
},
["Minute Glass"] = {
417592,
},
["Time-Displaced Veil"] = {
417593,
419566,
},
["Drakonid Grapple"] = {
417594,
417597,
},
["Maddening Blast"] = {
417598,
417626,
},
["Dreamseed Sapling - Unused"] = {
417599,
417601,
},
["Tap List - Reward World Text [DNT]"] = {
417603,
428149,
428201,
429764,
},
["Swaying primalist..."] = {
417607,
},
["Chalice Returned"] = {
417608,
},
["Bee Yourself!"] = {
417609,
},
["[DNT] FX Test Spell"] = {
417613,
},
["One Minute Glass"] = {
417618,
},
["Drain Blurrgggllbbluub"] = {
417619,
},
["Encroaching Growth"] = {
417622,
},
["Enveloped in Shadows"] = {
417623,
417651,
1308499,
},
["Hunting the Alliance"] = {
417635,
},
["Hunting the Horde"] = {
417636,
},
["Quantum Headpiece"] = {
417639,
},
["Small Dreamseed"] = {
417642,
417643,
417644,
417886,
425872,
},
["Plump Dreamseed"] = {
417645,
417646,
417647,
417885,
425871,
},
["Fiery Force of Nature"] = {
417652,
417653,
417654,
422611,
426522,
},
["Time Rift Boss Visual"] = {
417655,
417657,
417658,
417659,
417661,
417669,
},
["Cosmetic - Dream Disperse [DNT]"] = {
417656,
},
["Fiery Treant"] = {
417666,
},
["Charred Treant"] = {
417667,
1288354,
},
["Renewed Treant"] = {
417668,
},
["Massive Tentacle"] = {
417671,
417673,
417674,
},
["Menu Epic A"] = {
417672,
},
["Biggin' Bling"] = {
417675,
},
["Party M.O.D.E."] = {
417677,
},
["Organic Discombobulator"] = {
417678,
},
["[DNT] Send Start Event"] = {
417679,
1263630,
},
["[DNT] Transform Cards"] = {
417681,
},
["Enter Aberrus"] = {
417682,
},
["Call Tentacles"] = {
417683,
},
["Electro-Accelerated Pain Spreader"] = {
417689,
},
["[DNT] Hearthstone Card Pile"] = {
417690,
},
["Exit Aberrus"] = {
417693,
},
["Oman Teleport Summons"] = {
417695,
417696,
},
["Garden of Corruption"] = {
417697,
417698,
417704,
417717,
418251,
418252,
418253,
418254,
},
["You Are Not Repaired"] = {
417701,
417721,
},
["Cooldowns Reset"] = {
417703,
},
["Thunderspine Nest"] = {
417705,
},
["[DNT]DOES NOT WORK Closing Portal"] = {
417707,
},
["Grant Kill Credit"] = {
417708,
},
["A Thoughtful and Hearty Transaction"] = {
417709,
},
["Channel Power"] = {
417711,
429116,
},
["Rising Light, Falling Night"] = {
417712,
},
["Rising Light, Falling Night - Day"] = {
417714,
},
["Rising Light, Falling Night - Night"] = {
417715,
},
["Squoosh!"] = {
417718,
},
["Mount, Flying - Proto-Dragon, fire [DNT]"] = {
417720,
},
["Crystal Ocular Lenses"] = {
417722,
},
["Technoscryers Bar"] = {
417728,
},
["Auto Adjusting..."] = {
417729,
},
["Amber Gun 2000, Patent Pending"] = {
417732,
},
["Contribute Gigantic Dreamseed"] = {
417734,
},
["Mycelial Lattice"] = {
417735,
},
["Attend to Your Knees"] = {
417738,
},
["Tab Covered"] = {
417739,
},
["Contribute Emerald Dewdrops"] = {
417746,
422824,
},
["Lightforge's Retribution"] = {
417747,
},
["Sweeping Wind"] = {
417748,
},
["Hyper Giga-Zapinator"] = {
417752,
417754,
417757,
},
["Hide A"] = {
417756,
},
["De-Fleshinator 3000"] = {
417763,
417765,
417767,
417770,
},
["Empowered Dreadbite"] = {
417764,
},
["[DNT]Vapor Lord Power Bar Color"] = {
417766,
},
["Remove Goggles"] = {
417768,
417844,
},
["[DNT]Dreadstalker Power Bar"] = {
417769,
},
["Summon Empowered Felguard"] = {
417774,
},
["Piecing It Together"] = {
417775,
},
["Time Saver"] = {
417776,
417842,
418093,
418176,
419928,
420114,
},
["Strand Base"] = {
417779,
},
["Ray Blast"] = {
417780,
},
["Very Big Magnet"] = {
417781,
417813,
},
["Pound Define Fear"] = {
417782,
},
["[DNT]Druid Portal Kill Credit"] = {
417783,
},
["GOTO Pain"] = {
417784,
},
["Ping Soil - Minor"] = {
417787,
},
["Ping Soil - Major"] = {
417788,
},
["Reaping Agony"] = {
417791,
417794,
417797,
417798,
},
["Darkness..."] = {
417796,
},
["Below 20% Health"] = {
417801,
},
["NAK Test Spell 6 [DNT]"] = {
417804,
},
["Spirit of Cooperation"] = {
417805,
},
["Aflame"] = {
417807,
1301418,
},
["Forked Discharge"] = {
417808,
},
["Dream Shift"] = {
417809,
},
["Hide B"] = {
417810,
},
["Hide C"] = {
417811,
},
["Temporal Trickster"] = {
417814,
},
["A Forseeable Friendship"] = {
417815,
},
["Item Push - Sundered Shackles Key [DNT]"] = {
417817,
},
["Hide A Cancel"] = {
417818,
},
["Hide B Cancel"] = {
417819,
},
["Hide C Cancel"] = {
417820,
},
["Hide D"] = {
417821,
},
["Hide E"] = {
417822,
},
["Hide F"] = {
417823,
},
["Hide G"] = {
417824,
},
["Hide H"] = {
417825,
},
["Hide I"] = {
417826,
},
["Hide J"] = {
417827,
},
["Hide D Cancel"] = {
417828,
},
["Hide E Cancel"] = {
417829,
},
["Hide F Cancel"] = {
417830,
},
["Hide G Cancel"] = {
417831,
},
["Hide H Cancel"] = {
417832,
},
["Hide I Cancel"] = {
417833,
},
["Rewind Disrupted"] = {
417834,
},
["Hide J Cancel"] = {
417835,
},
["Wrathion's Entourage"] = {
417837,
417841,
},
["Strand Anchor"] = {
417839,
},
["Pollen Laden"] = {
417846,
},
["Transfer Pollen"] = {
417847,
},
["Flight of the Bumblebee"] = {
417848,
},
["Awestruck"] = {
417855,
},
["Dreamdust"] = {
417860,
},
["Deep Dream"] = {
417861,
},
["Aiding the Accord - Time Rifts - Quest Complete [DNT]"] = {
417862,
},
["Chest Active"] = {
417863,
},
["(DNT) Darkness"] = {
417864,
},
["Thornfur"] = {
417868,
},
["Spontaneous Overgrowth"] = {
417872,
417873,
417881,
},
["Cleanup A"] = {
417874,
432370,
},
["Chute"] = {
417876,
417895,
459316,
},
["Time Bubble Visual [DNT]"] = {
417878,
},
["Fiendish Imps"] = {
417884,
},
["Comrade In Arms"] = {
417887,
},
["Algarian Stormrider"] = {
417888,
},
["Putrid Claw"] = {
417899,
},
["Two Minute Glass"] = {
417902,
},
["Five Minute Glass"] = {
417903,
},
["Blessing of the Tyr's Guard"] = {
417904,
},
["Ten Minute Glass"] = {
417906,
},
["Thirty Minute Glass"] = {
417909,
},
["Sixty Minute Glass"] = {
417912,
},
["[DNT] Fel Corruption Title"] = {
417913,
},
["[DNT] Faction Traitor Title"] = {
417914,
},
["(DNT) Activate Beacon"] = {
417916,
},
["(DNT) Beacon Light, Dispell Darkness"] = {
417918,
},
["Dreamseed Active"] = {
417921,
},
["(DNT) Light"] = {
417923,
},
["Order-Infused Strike"] = {
417926,
417932,
417933,
417936,
},
["Cleanup B"] = {
417935,
432371,
},
["Crimson Demise"] = {
417937,
},
["Wrath of Valor"] = {
417938,
418568,
418569,
418570,
418571,
418572,
},
["Echoing Tyrstone"] = {
417939,
417957,
417959,
417960,
417961,
417967,
418080,
418115,
418127,
418268,
418291,
},
["Gladiator Rush"] = {
417940,
417941,
},
["Gerithus channel on fire attack [DNT]"] = {
417942,
},
["[DNT] Change Bear Name"] = {
417943,
},
["Near a Flower"] = {
417946,
},
["Cleanup C"] = {
417947,
432372,
},
["10.0.7 - promo - WAR Machine - TOY - Dissolve In"] = {
417951,
},
["Broiling Flames"] = {
417953,
},
["Purge Outsiders"] = {
417955,
418010,
},
["Green dragon channel, flight fly [DNT]"] = {
417956,
},
["Lava Infused"] = {
417958,
},
["Quantum Shoulders"] = {
417963,
},
["Quantum Gloves"] = {
417964,
},
["Quantum Chestpiece"] = {
417965,
},
["Quantum Legs"] = {
417966,
},
["Quantum Sword"] = {
417968,
1286293,
},
["Quantum Mace"] = {
417969,
1286292,
},
["Quantum Axe"] = {
417973,
1286291,
},
["Quantum Greatsword"] = {
417974,
1286290,
},
["Quantum Greataxe"] = {
417975,
1286289,
},
["Quantum Greathammer"] = {
417976,
1286288,
},
["Quantum Staff"] = {
417978,
1286287,
},
["Quantum Polearm"] = {
417979,
1286277,
},
["Stop the Heat"] = {
417980,
417981,
422656,
422659,
},
["Quantum Bow"] = {
417982,
1286286,
},
["Quantum Crossbow"] = {
417983,
1286285,
},
["Quantum Firearm"] = {
417984,
1286284,
},
["Quantum Knife"] = {
417985,
1286283,
},
["Minor Find - Only Extra Action Area Triggers [DNT]"] = {
417986,
},
["Quantum Knuckles"] = {
417987,
1286282,
},
["Quantum Warglaives"] = {
417988,
1286281,
},
["Quantum Wand"] = {
417989,
1286280,
},
["Quantum Focus"] = {
417990,
1286279,
},
["Quantum Shield"] = {
417991,
1286278,
},
["Gentle Heat"] = {
417992,
417993,
},
["Tutorial - Clear All + Despawn [DNT]"] = {
417995,
},
["[DNT] Fire Site Marker Aura"] = {
417998,
},
["[DNT] Tutorial Site Marker Aura"] = {
417999,
437993,
},
["Amplify Life"] = {
418011,
418012,
},
["Appraisal Acquisitions"] = {
418013,
},
["Making a Return"] = {
418014,
},
["Ashes of Twilight"] = {
418016,
},
["Picnic Treat"] = {
418023,
},
["Ashbringer's Corruption"] = {
418024,
},
["Seal of the Corrupted"] = {
418025,
},
["Briarhorn Hatchling"] = {
418029,
418955,
},
["Sentinel's Call"] = {
418031,
},
["Embrace the Darkness"] = {
418033,
},
["Kill Credit: Grapple Used [DNT]"] = {
418035,
},
["Gill'dan"] = {
418036,
418939,
},
["Jeepers"] = {
418038,
418931,
},
["Doomrubble"] = {
418039,
418950,
},
["Summon Tree"] = {
418040,
418044,
418048,
424045,
},
["Killbot 9000"] = {
418041,
418905,
},
["Menu Rare A"] = {
418042,
},
["Menu Common A"] = {
418043,
},
["Obsidian Warwhelp"] = {
418045,
418902,
},
["FOR THE HORDE!"] = {
418046,
},
["FOR THE ALLIANCE!"] = {
418047,
},
["N'Ruby"] = {
418050,
418904,
},
["Attractor Common"] = {
418052,
},
["Attractor Epic"] = {
418053,
},
["Attractor Rare"] = {
418055,
},
["Menu Rare B"] = {
418064,
},
["Menu Epic B"] = {
418066,
},
["Menu Common B"] = {
418067,
},
["Menu Rare C"] = {
418068,
},
["Tablet Rubbing"] = {
418069,
},
["Menu Epic C"] = {
418070,
},
["Battle Senses"] = {
418071,
419609,
419611,
419616,
},
["Menu Common C"] = {
418072,
},
["Mirror of Fractured Tomorrows"] = {
418076,
418527,
418773,
418774,
418775,
418776,
},
["Placeholder: Damage Debuff [DNT]"] = {
418077,
},
["Pattie"] = {
418078,
},
["Tobias"] = {
418079,
},
["Twisted Timeways"] = {
418083,
418092,
},
["Kul Tiran Cannonball"] = {
418088,
},
["10.1.7 Prologue / 10.2.0 Intro Quest Launch"] = {
418090,
},
["Throw Dreams"] = {
418096,
},
["Dream Catch Force"] = {
418097,
},
["Light Daydream"] = {
418098,
},
["Blended"] = {
418099,
},
["Dream Gatherer"] = {
418100,
},
["Potent Mana"] = {
418101,
},
["Temporal Loophole"] = {
418102,
418103,
418148,
},
["Contribution"] = {
418104,
418175,
418214,
418215,
418300,
},
["Nathanos Portal [DNT]"] = {
418106,
},
["Tank Damage Selection"] = {
418116,
},
["Push Currency"] = {
418117,
418118,
},
["Current Target - Reward World Text [DNT]"] = {
418130,
},
["Glory to the Alliance!"] = {
418137,
418152,
},
["Major Selection"] = {
418141,
},
["Power Should Be Mine"] = {
418145,
},
["Self - Reward World Text [DNT]"] = {
418146,
429425,
429840,
430259,
430268,
1235310,
1235474,
1240299,
1240515,
},
["Max A FX Test Priest less lesser shadowform"] = {
418150,
},
["Cauterizing Pounce"] = {
418153,
418155,
},
["Sawblade-Storm"] = {
418159,
418160,
418162,
418171,
},
["Zealous Blizzard"] = {
418161,
418163,
},
["Minor Find Tutorial Energize Area Trigger [DNT]"] = {
418165,
},
["Lifesurger"] = {
418166,
},
["Lifesurge"] = {
418167,
418247,
},
["Minor Find Tutorial De-Energize Area Triggers [DNT]"] = {
418168,
},
["[DNT] Area Trigger: In Traitor's Rest"] = {
418170,
434914,
},
["Tutorial - Used Energize Ability [DNT]"] = {
418172,
},
["Tutorial - Used De-Energize Ability [DNT]"] = {
418173,
},
["[DNT] AA Collection - Surveying Relic 01; Riverbed"] = {
418174,
},
["[DNT] AA Collection - Dowsing Relic 01; Observatory"] = {
418177,
},
["Fanatics Fear"] = {
418178,
},
["Plate of the Light Avenger"] = {
418179,
},
["Armaments of the Light Avenger"] = {
418181,
},
["Secrets of the Unnamed Cult"] = {
418182,
},
["Blood Onyx Blades"] = {
418183,
},
["Torch Area Trigger"] = {
418186,
423240,
423241,
423242,
423243,
423244,
423245,
423254,
423255,
423272,
423421,
423443,
423449,
423453,
423966,
1215465,
},
["Frigid Fel"] = {
418188,
},
["Fel Purge"] = {
418192,
418193,
418194,
419244,
423012,
},
["[DNT] Kill Credit: Apply Heat"] = {
418196,
},
["[DNT] Kill Credit: Stop Heat"] = {
418197,
},
["Minor Find Tutorial Excavating Only Area Trigger [DNT]"] = {
418198,
},
["Infinite Burn"] = {
418200,
},
["Rain Bubble"] = {
418201,
},
["Falling into Dream"] = {
418203,
},
["Chronoshift"] = {
418204,
},
["Summon Dream Creature 1 [DNT]"] = {
418205,
},
["Force Cast Summon [DNT]"] = {
418206,
429850,
429851,
},
["Summon Dream Creature 2 [DNT]"] = {
418207,
},
["Catcher 2 [DNT]"] = {
418219,
418221,
447434,
},
["Shatter Souls"] = {
418222,
418231,
},
["[DNT] Green Channel"] = {
418223,
},
["Combat Ready [DNT]"] = {
418224,
},
["Scourge Slice"] = {
418225,
},
["Infectious Slash"] = {
418226,
},
["Wicker Man's Protection"] = {
418228,
418230,
},
["Bitter Swarm"] = {
418233,
418234,
},
["[DNT] Controller: Area Trigger 01"] = {
418239,
},
["[DNT] Controller: Area Trigger 02"] = {
418242,
},
["[DNT] Controller: Ping from Area Trigger 01"] = {
418248,
},
["Rain Bubble Jump [DNT]"] = {
418255,
},
["Fel Cleaver"] = {
418257,
},
["We're Walking! [DNT]"] = {
418260,
418349,
},
["Void Grasp"] = {
418262,
1234560,
1242623,
},
["Waiting for Sprucecrown"] = {
418270,
},
["Reaping Spike"] = {
418271,
418330,
418414,
418415,
419769,
419809,
419811,
419812,
},
["Superbloom"] = {
418272,
430459,
},
["Override Aura DNT"] = {
418273,
466756,
467107,
467116,
},
["Marked for Torment"] = {
418274,
418290,
422334,
422776,
422783,
422784,
422786,
422793,
422794,
422795,
422803,
422954,
422961,
424136,
425669,
425705,
425708,
426088,
426104,
426107,
430672,
430673,
430674,
},
["Shatter Time Lock"] = {
418276,
},
["Kill Credit: Time Lock DNT"] = {
418279,
},
["Overlord Strike"] = {
418280,
},
["[DNT] Create Skip"] = {
418281,
},
["[DNT] Campaign Skip Check"] = {
418282,
},
["Auspicious Arborwyrm"] = {
418286,
},
["Dowsing - Igira's Watch - Trader Scene [DNT]"] = {
418293,
},
["Step 03 Focus [DNT]"] = {
418299,
},
["Summon Geology Textbook [DNT]"] = {
418301,
},
["Maintain Summoned Geology Textbook [DNT]"] = {
418303,
},
["Igira's Watch Scene Complete [DNT]"] = {
418305,
},
["Remembering Garrosh Hellscream"] = {
418306,
},
["Order Up!"] = {
418317,
1219198,
},
["The Darkness and How to Fling It"] = {
418319,
},
["Chronovolley"] = {
418328,
418331,
418338,
},
["Triumph of Gjalerbron"] = {
418329,
},
["Restocking"] = {
418332,
},
["Might of the King"] = {
418333,
},
["Ymiron's Ruin"] = {
418335,
},
["Dreamy Dust"] = {
418336,
425311,
},
["Chronoforged Hammer"] = {
418340,
},
["Menu Epic D"] = {
418341,
},
["Cancel: Dream [DNT]"] = {
418342,
},
["[DNT] Fade Back"] = {
418343,
},
["[DNT] Transition to Party"] = {
418344,
},
["Dreamsurge"] = {
418351,
},
["Menu Epic E"] = {
418352,
},
["Menu Rare D"] = {
418353,
},
["Menu Rare E"] = {
418354,
},
["Menu Common D"] = {
418355,
},
["Menu Common E"] = {
418356,
},
["Boffins"] = {
418357,
418416,
},
["Press the Advantage"] = {
418359,
418360,
418361,
},
["Magic Flower"] = {
418397,
422945,
},
["Rain Bubble Spawn [DNT]"] = {
418398,
},
["Summoning the Rain"] = {
418399,
422616,
},
["Summon Rain [DNT]"] = {
418400,
},
["Cleanup D"] = {
418401,
432373,
},
["Boon of the Firelands"] = {
418402,
418403,
423050,
423052,
},
["Cancel: Rain [DNT]"] = {
418404,
},
["Bubble Splash"] = {
418405,
419086,
419130,
},
["[DNT] Override Bubble Button"] = {
418407,
},
["[DNT] Final conversation complete"] = {
418409,
418994,
},
["Verdant Conduit"] = {
418410,
418523,
418562,
418579,
},
["When Revenge Burns Green - Blocker Aura [DNT]"] = {
418413,
},
["Target Light"] = {
418419,
},
["[DNT]Calamitous Strike"] = {
418421,
},
["Gives Note"] = {
418422,
419099,
},
["Summon Empowered Imp"] = {
418425,
},
["Summon Empowered Felhunter"] = {
418426,
},
["Tutorial - Major Find JUST Excavation Area Trigger [DNT]"] = {
418429,
},
["Cleanup E"] = {
418432,
432374,
},
["Make Tablet"] = {
418446,
},
["Clockwork Mallet"] = {
418448,
},
["Empowered Felstorm"] = {
418453,
418455,
1279575,
},
["Jagged Treason"] = {
418454,
},
["Appraising"] = {
418456,
},
["Empowered Shadow Bite"] = {
418467,
},
["Disrupting Howl"] = {
418474,
},
["[DNT] Flame Dryad Aura"] = {
418475,
},
["Dream Nourish"] = {
418478,
418482,
418484,
},
["Drop Chunk"] = {
418479,
},
["Drain Souls"] = {
418493,
418497,
418498,
},
["Light Drizzle"] = {
418499,
},
["Library Fire"] = {
418502,
},
["Tutorial - Major Find - Clear All + Despawn [DNT]"] = {
418504,
},
["Assign Kill Credit to Player Target ONLY - Points 0 [DNT]"] = {
418512,
},
["Idol Face Target"] = {
418517,
465853,
},
["[DNT] Start Scene"] = {
418519,
1223954,
1233371,
1281513,
},
["Blistering Splinters"] = {
418520,
418522,
},
["Chaos Leap"] = {
418526,
418528,
418553,
},
["[DNT]Make Druids Attack Player"] = {
418529,
},
["[DNT] Summon Unborn - Own Dest"] = {
418530,
},
["Smashing Viscera"] = {
418531,
418532,
418533,
419134,
424344,
424456,
426976,
429346,
430477,
430479,
430482,
},
["Explosive Bark"] = {
418534,
418535,
418536,
418537,
418538,
431579,
},
["Summon Dreadstalkers"] = {
418540,
418543,
},
["Teleporting to the Vindicaar"] = {
418549,
419500,
423208,
},
["Tutorial - Major Find Area Trigger [DNT]"] = {
418551,
},
["Teleport to Krokuun [DNT]"] = {
418552,
419594,
},
["Tutorial - Excavation Started For Real Ping [DNT]"] = {
418556,
},
["WoW's 19th Anniversary"] = {
418563,
},
["Seeds of Corruption"] = {
418564,
418565,
418574,
418575,
418586,
},
["Barrel Ride [DNT]"] = {
418567,
419264,
422468,
1219006,
1219008,
1219710,
1219718,
},
["Half Time"] = {
418573,
418577,
},
["Chaos Immolation"] = {
418578,
418582,
},
["Quarter Time"] = {
418580,
418581,
},
["Metamorphosis - Alex S Copy"] = {
418583,
},
["Sand Cleave"] = {
418588,
},
["Quantum Reins"] = {
418593,
},
["[DNT] Gnolls Defeated"] = {
418594,
},
["Assign Kill Credit to Player and Group - Points 0 [DNT]"] = {
418596,
},
["Time Slime"] = {
418602,
418603,
},
["Helpful Wisps"] = {
418604,
418739,
418751,
418762,
422449,
427362,
427363,
427364,
430777,
},
["Illusory Scroll of Youth - gossip adds to player bag [DNT]"] = {
418606,
},
["Ruinous End"] = {
418610,
419048,
419100,
419125,
422177,
429607,
429620,
},
["Summon Disturbed Earth [DNT]"] = {
418612,
},
["Maintain Disturbed Earth [DNT]"] = {
418613,
},
["Empowered Fel Armor"] = {
418616,
},
["Backup Vindicaar Teleport [DNT]"] = {
418618,
},
["[DNT] Rotpaw Engaged Credit"] = {
418620,
},
["Fanatic Devotion"] = {
418621,
},
["Mandible Flurry"] = {
418622,
418623,
},
["Cleanup F"] = {
418626,
432375,
},
["Menu Epic F"] = {
418627,
},
["Menu Common F"] = {
418628,
},
["Menu Rare F"] = {
418629,
},
["Dreamsurge Thunderbounce"] = {
418630,
418631,
418633,
418638,
},
["Contribute A"] = {
418634,
418646,
418648,
},
["Cancel Casting"] = {
418643,
},
["Rift Sickness"] = {
418644,
1250953,
1252698,
1252699,
1252740,
1252908,
},
["Dreamsurge Wrathbloom"] = {
418652,
},
["Renewed Bramble Barrier"] = {
418653,
},
["Charred Brambles"] = {
418655,
},
["Dreamsurge Magpies"] = {
418656,
},
["Scorching Brambles"] = {
418657,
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
["Soulstone CD Clear [DNT]"] = {
418678,
},
["[DNT] Departed Camp Credit"] = {
418679,
},
["Limit Break"] = {
418683,
430839,
430849,
430861,
430929,
430932,
431133,
431134,
431138,
431139,
431144,
},
["Deploy Dwarven Bombers"] = {
418684,
419634,
419643,
},
["Dreamsurge Helpers"] = {
418694,
418699,
},
["Ride R'owch"] = {
418715,
},
["Paused Time"] = {
418718,
},
["Unpause [DNT]"] = {
418721,
},
["Combat Phase - Enter [DNT]"] = {
418722,
432506,
1227660,
},
["Unpause Timer [DNT]"] = {
418723,
},
["Cleanup G"] = {
418724,
432376,
},
["Combat Phase - Cancel [DNT]"] = {
418725,
432507,
1227661,
},
["Pause Timer [DNT]"] = {
418726,
},
["Menu Common G"] = {
418727,
},
["Contribute G"] = {
418728,
418734,
418737,
},
["Menu Rare G"] = {
418729,
},
["Menu Epic G"] = {
418730,
},
["Arzaal Guardian [DNT]"] = {
418731,
418732,
426049,
},
["Splintering Ray"] = {
418733,
418735,
1281789,
},
["Lockout A"] = {
418741,
},
["Lockout B"] = {
418742,
},
["Lockout C"] = {
418743,
},
["Dreamsurge Learnings"] = {
418744,
},
["Lockout D"] = {
418745,
},
["Lockout E"] = {
418746,
},
["Lockout F"] = {
418747,
},
["Lockout G"] = {
418748,
},
["Lockout H"] = {
418749,
},
["Lockout I"] = {
418750,
},
["Lockout J"] = {
418752,
},
["Potent Lullaby"] = {
418754,
418756,
418759,
424613,
424682,
424683,
},
["Polymorph Blocker"] = {
418760,
},
["Dreamsurge Greenwalker"] = {
418769,
418770,
418777,
418786,
419077,
},
["[DNT] Summon T0 - Aura"] = {
418771,
},
["Cleanup H"] = {
418780,
432377,
},
["Cleanup I"] = {
418781,
432378,
},
["Cleanup J"] = {
418782,
432380,
},
["Menu Rare H"] = {
418785,
},
["Contribute H"] = {
418788,
418800,
418801,
},
["Menu Common H"] = {
418789,
},
["Blade Toss"] = {
418790,
418791,
418792,
},
["Lit"] = {
418798,
},
["Menu Epic H"] = {
418799,
},
["Defender of the True Timeline"] = {
418806,
},
["Private Conversation and Send Event [DNT]"] = {
418809,
},
["Dreamsurge Lone Wolves"] = {
418810,
},
["[DNT] Play Whelp Racing Client Scene"] = {
418811,
},
["Self Sufficient"] = {
418813,
418814,
418834,
418838,
},
["Time-Lost Artifact"] = {
418815,
418832,
418840,
418959,
419114,
419187,
419188,
419189,
419190,
},
["[DNT] Teleport Race 001 - Repeatable"] = {
418817,
},
["[DNT] Teleport Race 002 - Repeatable"] = {
418818,
},
["[DNT] Teleport Race 003 - Repeatable"] = {
418819,
},
["[DNT] Teleport Race 004 - Repeatable"] = {
418820,
},
["[DNT] Teleport Race 005 - Repeatable"] = {
418821,
},
["[DNT] Delay Race Quit Teleport"] = {
418823,
},
["[DNT] Spellvis for Destroyed Spear"] = {
418825,
},
["Wearing Pedgi's Sunglasses"] = {
418826,
},
["Menu Rare I"] = {
418839,
},
["Dreamsurge Pack Hunters"] = {
418842,
},
["Grant Pedgi's Sunglasses [DNT]"] = {
418845,
},
["Warmonger's Skullcap"] = {
418848,
},
["Warmonger's Robe"] = {
418849,
},
["Warmonger's Ripper"] = {
418850,
},
["Warmonger's Plate Gear Bag"] = {
418851,
},
["Warmonger's Plate Equipment Bag"] = {
418852,
},
["Warmonger's Plate Armor Bag"] = {
418853,
},
["Warmonger's Pantaloon"] = {
418854,
},
["Warmonger's Mail Gear Bag"] = {
418855,
},
["Warmonger's Mail Equipment Bag"] = {
418856,
},
["Warmonger's Mail Armor Bag"] = {
418858,
},
["Warmonger's Legplates"] = {
418859,
},
["Warmonger's Legguards"] = {
418860,
},
["Warmonger's Leggings"] = {
418861,
},
["Warmonger's Leather Suit Bag"] = {
418862,
},
["Warmonger's Leather Gear Bag"] = {
418863,
},
["Warmonger's Leather Equipment Bag"] = {
418864,
},
["Warmonger's Leather Armor Bag"] = {
418865,
},
["Warmonger's Headcover"] = {
418866,
},
["Warmonger's Greathelm"] = {
418867,
},
["Warmonger's Cloth Gear Bag"] = {
418868,
},
["Warmonger's Cloth Equipment Bag"] = {
418869,
},
["Warmonger's Cloth Armor Bag"] = {
418870,
},
["Warmonger's Chainmail"] = {
418871,
},
["Warmonger's Casque"] = {
418872,
},
["Menu Epic I"] = {
418873,
},
["Warmonger's Breastplate"] = {
418874,
},
["Victorious Scourge Tabard"] = {
418875,
},
["Valhalas Peacekeeper"] = {
418876,
},
["Valhalas Heartstriker"] = {
418877,
},
["Utopian Tabard"] = {
418878,
},
["Upraised Headstone"] = {
418879,
},
["Unknown Horror's Arm"] = {
418880,
},
["Titanic Hourglass"] = {
418881,
},
["Titan Watcher's Shortblade"] = {
418882,
},
["Sulfur Hound's Leash"] = {
418883,
},
["Subjugator's Shield"] = {
418884,
},
["Steel-Lined Locking System"] = {
418885,
},
["Serrated Parasite"] = {
418886,
},
["Reins of the Scourgebound Vanquisher"] = {
418887,
},
["Reins of the Ravenous Black Gryphon"] = {
418888,
},
["Plague-Touched Stave"] = {
418889,
},
["Pauldrons of the Fire Lord"] = {
418891,
421695,
421697,
421698,
421699,
421706,
421707,
421708,
421710,
421711,
421712,
421714,
421715,
421716,
421717,
421718,
421719,
421720,
421721,
421722,
421723,
421724,
421725,
421726,
421728,
421729,
421731,
421732,
421733,
421734,
421736,
421737,
421738,
421739,
},
["Paracausal Fragment of Shalamayne"] = {
418895,
},
["Overclocked Hand Cannon"] = {
418900,
},
["Order Powered Mechblade"] = {
418901,
},
["Northern Ballista"] = {
418903,
},
["Jingoist's Slicer"] = {
418906,
},
["Jingoist's Robe"] = {
418907,
},
["Jingoist's Plate Gear Bag"] = {
418908,
},
["Jingoist's Plate Equipment Bag"] = {
418909,
},
["Jingoist's Plate Armor Bag"] = {
418910,
},
["Jingoist's Pantaloon"] = {
418911,
},
["Jingoist's Mail Suit Bag"] = {
418912,
},
["Jingoist's Mail Gear Bag"] = {
418913,
},
["Jingoist's Mail Equipment Bag"] = {
418914,
},
["Jingoist's Mail Armor Bag"] = {
418915,
},
["Jingoist's Legplates"] = {
418916,
},
["Jingoist's Legguards"] = {
418917,
},
["Jingoist's Leggings"] = {
418918,
},
["Jingoist's Leather Gear Bag"] = {
418919,
},
["Jingoist's Leather Equipment Bag"] = {
418920,
},
["Jingoist's Leather Armor Bag"] = {
418921,
},
["Jingoist's Hood"] = {
418922,
},
["Jingoist's Headcover"] = {
418923,
},
["Jingoist's Greathelm"] = {
418924,
},
["Jingoist's Cuirass"] = {
418925,
},
["Jingoist's Cloth Gear Bag"] = {
418926,
},
["Jingoist's Cloth Equipment Bag"] = {
418927,
},
["Jingoist's Cloth Armor Bag"] = {
418928,
},
["Jingoist's Casque"] = {
418929,
},
["Jingoist's Breastplate"] = {
418930,
},
["Its Focused Gaze"] = {
418932,
},
["Inferna Rod"] = {
418933,
},
["Horn of the White War Wolf"] = {
418934,
},
["Heretical Gavel"] = {
418935,
},
["Heart-Slicer"] = {
418936,
},
["Hand of Order"] = {
418937,
},
["Frostspire"] = {
418940,
},
["Fel-Ridden Divider"] = {
418942,
},
["Fel-Infused Polearm"] = {
418943,
},
["Ensemble: Valhalas Ceremonial Armor"] = {
418944,
},
["Ensemble: Lifegiver's Garms"] = {
418945,
},
["Ensemble: Hauberk of Discipline"] = {
418946,
},
["Ensemble: Decorous Garments"] = {
418947,
},
["Energy Projection Regulator"] = {
418948,
},
["Energetic Power Knife"] = {
418949,
},
["Demonic Bone-Crusher"] = {
418951,
},
["Defect Retirement Tool"] = {
418952,
421659,
},
["Cursed Blade of the Scourge"] = {
418953,
},
["Consuming Claws"] = {
418954,
},
["Branded Greatmaul"] = {
418956,
},
["Bonegale Greataxe"] = {
418957,
},
["Blighted Greatbow"] = {
418958,
},
["Summon Noxious Seedlings"] = {
418960,
},
["Menu Common I"] = {
418963,
},
["Time-Soaked Aura [DNT]"] = {
418964,
},
["Drop Time-Lost Artifact"] = {
418965,
},
["Group Mentality"] = {
418966,
418970,
},
["[DNT]Cancel All Whelp Daycare Fetch Finale Convos"] = {
418968,
},
["[DNT] Kill Credit - Delay"] = {
418971,
},
["Menu Rare J"] = {
418979,
},
["Menu Epic J"] = {
418982,
},
["Quest - Downbeat Data - Abandon or Complete [DNT]"] = {
418983,
},
["Menu Common J"] = {
418984,
},
["Swift Pursuit"] = {
418986,
},
["Ping Owlbear Cub [DNT]"] = {
418987,
},
["Transform into Adult Owlbear [DNT]"] = {
418989,
},
["Wicker Men's Curse"] = {
418990,
},
["[DNT] Q03 - Dummy Aura"] = {
418998,
},
["Sand Shield"] = {
418999,
},
["Bronze Racer's Pennant"] = {
419002,
},
["Verdant Combatant's Jeweled Amulet"] = {
419004,
},
["Verdant Combatant's Jeweled Signet"] = {
419005,
},
["Verdant Combatant's Resilient Mask"] = {
419006,
},
["Verdant Combatant's Resilient Chestpiece"] = {
419007,
},
["Verdant Combatant's Resilient Trousers"] = {
419008,
},
["Verdant Combatant's Resilient Shoulderpads"] = {
419009,
},
["Verdant Combatant's Resilient Gloves"] = {
419010,
},
["Verdant Combatant's Resilient Boots"] = {
419011,
},
["Verdant Combatant's Resilient Wristwraps"] = {
419012,
},
["Verdant Combatant's Resilient Belt"] = {
419013,
},
["Verdant Combatant's Adamant Cowl"] = {
419014,
},
["Verdant Combatant's Adamant Chainmail"] = {
419015,
},
["Verdant Combatant's Adamant Leggings"] = {
419016,
},
["Verdant Combatant's Adamant Epaulets"] = {
419017,
},
["Verdant Combatant's Adamant Gauntlets"] = {
419018,
},
["Verdant Combatant's Adamant Treads"] = {
419019,
},
["Verdant Combatant's Adamant Cuffs"] = {
419020,
},
["Verdant Combatant's Adamant Girdle"] = {
419021,
},
["Verdant Combatant's Wildercloth Cloak"] = {
419022,
},
["Verdant Combatant's Wildercloth Tunic"] = {
419023,
},
["Verdant Combatant's Wildercloth Treads"] = {
419024,
},
["Verdant Combatant's Wildercloth Gloves"] = {
419025,
},
["Verdant Combatant's Wildercloth Hood"] = {
419026,
},
["Verdant Combatant's Wildercloth Leggings"] = {
419027,
},
["Verdant Combatant's Wildercloth Shoulderpads"] = {
419028,
},
["Verdant Combatant's Wildercloth Sash"] = {
419029,
},
["Verdant Combatant's Wildercloth Bands"] = {
419030,
},
["Verdant Combatant's Draconium Armguards"] = {
419031,
},
["Verdant Combatant's Draconium Breastplate"] = {
419032,
},
["Verdant Combatant's Draconium Gauntlets"] = {
419033,
},
["Verdant Combatant's Draconium Greaves"] = {
419034,
},
["Verdant Combatant's Draconium Helm"] = {
419035,
},
["Verdant Combatant's Draconium Pauldrons"] = {
419036,
},
["Verdant Combatant's Draconium Sabatons"] = {
419037,
},
["Verdant Combatant's Draconium Waistguard"] = {
419038,
},
["Verdant Combatant's Medallion"] = {
419039,
},
["Verdant Combatant's Insignia of Alacrity"] = {
419040,
},
["Verdant Combatant's Emblem"] = {
419041,
},
["Verdant Combatant's Cloth Goggles"] = {
419042,
},
["Verdant Combatant's Leather Goggles"] = {
419043,
},
["Verdant Combatant's Mail Goggles"] = {
419044,
},
["Verdant Combatant's Plate Goggles"] = {
419045,
},
["Fel Magic [DNT]"] = {
419049,
},
["Restorative Sands"] = {
419052,
420532,
},
["Molten Venom"] = {
419054,
419056,
427052,
},
["Lord Banehollow Oman Ping"] = {
419055,
},
["Fel Empowered [DNT]"] = {
419064,
},
["[DNT] To Headquarters"] = {
419065,
},
["Fel Channel Large [DNT]"] = {
419067,
},
["Cosmetic - Spit Water"] = {
419074,
},
["Prime Designate's Decree"] = {
419075,
},
["Dreamsurge Defenders"] = {
419079,
419081,
419092,
419147,
419148,
419149,
419151,
},
["[DNT] - Area Trigger Spell"] = {
419083,
1219597,
1219720,
},
["Cancel Pose"] = {
419085,
},
["Temporal Consumption"] = {
419087,
},
["[DNT] Grow Missile"] = {
419088,
},
["[DNT] Grow Aura"] = {
419090,
},
["Boss Cosmetic [DNT]"] = {
419093,
},
["Crystal Visual [DNT]"] = {
419096,
419366,
443807,
},
["Winner - Pose c"] = {
419098,
},
["Winner - Pose 1h"] = {
419101,
},
["[DNT] Kill Credit: Lord Hel'nurath Slain"] = {
419108,
},
["Seraphic Crescendo"] = {
419110,
},
["[DNT] RTC: Cinematic Canceled or Completed"] = {
419111,
},
["[DNT] Kill Credit: Lysander Protected"] = {
419112,
},
["Silencing Snare"] = {
419116,
},
["Play Scene TBB [DNT]"] = {
419120,
},
["Flamefall"] = {
419123,
440473,
},
["Brew Barrel Cosmetic [DNT]"] = {
419131,
},
["Rolling Barrel Cosmetic [DNT]"] = {
419133,
},
["Contracting Timeway"] = {
419136,
},
["[DNT] Kill Credit: Portal Closed"] = {
419137,
},
["[DNT] Exit Boss Instance Aura"] = {
419138,
},
["Glorious Vanguard - Sound Only"] = {
419139,
},
["Cancel Hammer [DNT]"] = {
419141,
},
["[DNT] Generic Sound Squisher - NPC Combat Reducer"] = {
419143,
},
["Charge Visual [DNT]"] = {
419145,
},
["10.1.5 Secrets - Idol Secret 1 - Complete Spell"] = {
419146,
},
["Power Word: Mrglflurg"] = {
419150,
},
["Area Trigger Circle Visual [DNT]"] = {
419152,
},
["Fel Zealotry"] = {
419153,
},
["Trigger RTC [DNT]"] = {
419154,
419455,
431174,
432339,
1226884,
1227758,
1227940,
1227947,
1236509,
1255628,
},
["[DNT] Kill Credit: Moonwell Visited"] = {
419156,
},
["Admonishing Shout"] = {
419157,
},
["Planetcrash"] = {
419158,
419507,
419508,
},
["[DNT] Teleport: To Moonwell"] = {
419159,
},
["Create Spark of Dreams"] = {
419168,
429179,
},
["Agonizing Poison"] = {
419169,
419173,
},
["Ember Visual [DNT]"] = {
419170,
},
["[DNT] Quantum Teleport: Location 002"] = {
419171,
},
["[DNT] Quantum Teleport: Location 003"] = {
419172,
},
["Chaotic Slash"] = {
419174,
},
["Spawn Visual [DNT]"] = {
419175,
464206,
464302,
473217,
474074,
1232171,
1244053,
1251518,
},
["Despawn Visual [DNT]"] = {
419176,
},
["[DNT] Quantum Teleport: Location 001"] = {
419177,
},
["Silks of the Unnamed Cult"] = {
419178,
},
["Courageous Inspiration"] = {
419179,
},
["[DNT] Quantum Teleport: Location 004"] = {
419180,
},
["[DNT] Summon T2 - Aura"] = {
419192,
},
["Play Scene TTT [DNT]"] = {
419193,
},
["Dreamsurge Wispers"] = {
419195,
},
["Show Me"] = {
419197,
},
["Wisp Walker"] = {
419198,
419222,
},
["Play Scene TPT [DNT]"] = {
419200,
},
["(DNT) Cancel Red Dragon Egg Carrying Aura (MA)"] = {
419208,
},
["Defiling Breath"] = {
419210,
419211,
455931,
455932,
1217646,
1217648,
},
["[DNT] Fel Corrupted Champion Name"] = {
419213,
},
["Unlock the Whelp Daycare"] = {
419215,
},
["[DNT] Fel Corrupted You"] = {
419218,
},
["Destroying Soulstone"] = {
419219,
419642,
419653,
419656,
419905,
420287,
420322,
420323,
},
["Blood Onyx Uniform"] = {
419220,
},
["Send Start Event [DNT]"] = {
419224,
},
["[DNT] No Laughing Matter Guardian - Suzannah"] = {
419225,
419226,
},
["Send Complete Event [DNT]"] = {
419227,
},
["Unpause!"] = {
419228,
419319,
},
["[DNT] EAB Spot Unpause"] = {
419233,
419318,
},
["Analysis Mode"] = {
419234,
423560,
},
["Dreamsurge Overgrowth"] = {
419236,
},
["Throw Forge Ember [DNT]"] = {
419238,
},
["Dreaming Winds"] = {
419239,
},
["Fel Thrash"] = {
419241,
},
["Azerothian Archives"] = {
419242,
},
["Ironus Reforges [DNT]"] = {
419243,
},
["Fish Guardian [DNT]"] = {
419245,
},
["Courageous Carp"] = {
419246,
},
["High Scholar's Arcana"] = {
419249,
},
["Sword Visual [DNT]"] = {
419250,
},
["Holding Tongs [DNT]"] = {
419251,
},
["Brave Bubble"] = {
419253,
419272,
419947,
419948,
419950,
419951,
420589,
},
["Ysera's Ward"] = {
419256,
},
["Hold Up Sword [DNT]"] = {
419257,
},
["Ysera's Ward - effect on invis bunny in temple [DNT]"] = {
419258,
},
["Ysera's Ward - effect on invis bunny in temple - FLOAT [DNT]"] = {
419260,
},
["Warchief's Rend"] = {
419261,
419262,
},
["Horrifying Nova"] = {
419263,
},
["Lion's Light"] = {
419267,
419268,
},
["Rewinding Time [DNT]"] = {
419269,
},
["[DNT] Screen Effect: Blackout"] = {
419270,
},
["Chronostasis"] = {
419271,
},
["Solar Immolation"] = {
419274,
},
["Time Charge [DNT]"] = {
419276,
},
["[DNT] Ping!: Fight Me"] = {
419283,
},
["[DNT] Ping!: Ignore Me"] = {
419284,
},
["[DNT] Area Trigger: Fight Arko'narin"] = {
419285,
},
["Missile Trail [DNT]"] = {
419286,
},
["Chaotic Breach"] = {
419289,
419292,
419370,
},
["Timestrike"] = {
419290,
419737,
420144,
},
["[DNT] Suzannah Confronts Cultist"] = {
419291,
},
["Plant Seeds [DNT]"] = {
419293,
},
["Fire Drill Active"] = {
419295,
419296,
},
["Ultimate Penitence"] = {
419305,
421256,
421354,
421434,
421453,
421543,
421544,
421602,
432154,
},
["Brewfest Beverage"] = {
419309,
},
["[DNT] Marking: Timeline Warning"] = {
419310,
},
["[DNT] Remove 1 stack"] = {
419311,
},
["[DNT] Marking: Change Display"] = {
419312,
},
["10.1.5 Secrets - Thinking Cap Tutorial - Complete Spell"] = {
419320,
},
["10.1.5 Secrets - Thinking Cap Secret 1 - Complete Spell"] = {
419321,
},
["10.1.5 Secrets - Torch Tutorial - Complete Spell"] = {
419322,
},
["[DNT] Soulstone Three  Cooldown"] = {
419655,
},
["10.1.5 Secrets - Torch Secret 1 - Complete Spell"] = {
419323,
},
["10.1.5 Secrets - Idol Tutorial - Complete Spell"] = {
419324,
},
["Gives List"] = {
419325,
},
["Infinite Schism"] = {
419327,
419328,
},
["Burning Exhalation"] = {
419329,
},
["Legion's Wrath"] = {
419331,
419332,
419333,
419334,
419335,
419336,
1247004,
1247005,
1247006,
1247007,
1247008,
1272245,
},
["Bulwark of Disorder"] = {
419337,
419338,
},
["Radiant Schism"] = {
419339,
},
["Gorehowl, Might of the Warchief"] = {
419341,
},
["Eve's Ghastly Rider"] = {
419345,
},
["Bronze Exhalation"] = {
419351,
},
["Name Override [DNT]"] = {
419353,
429841,
1223559,
1260578,
1263646,
1263650,
1297864,
1297868,
1299259,
1299260,
1299261,
1299262,
},
["Brittle Felstone"] = {
419355,
},
["Infernal Shatter"] = {
419356,
419509,
},
["Treant Spawn Spell [DNT]"] = {
419359,
},
["[DNT]Ping Buri to Walk Away"] = {
419361,
},
["Teleport Out [DNT]"] = {
419365,
443334,
},
["Dreamtender's Charm"] = {
419368,
420740,
420750,
420751,
420754,
},
["[DNT]Make Portal Give Credit"] = {
419369,
},
["Dragonriding Target"] = {
419371,
1235384,
},
["Ping Treant [DNT]"] = {
419372,
},
["[DNT] Ping!: Gotcha Back"] = {
419375,
},
["Goggles Replacement"] = {
419376,
},
["[DNT]Vyranoth Appear FX"] = {
419377,
},
["Ping Gardener [DNT]"] = {
419382,
},
["[DNT] Player: Portal to Stormwind"] = {
419384,
},
["Aerial Supremacy"] = {
419385,
},
["[DNT] Aerial Supremacy Credit"] = {
419387,
},
["[DNT] Sky Battle Time"] = {
419389,
432310,
},
["Infernal Scorcher"] = {
419390,
},
["Green Dragon Breath at Treant [DNT]"] = {
419392,
},
["Cast Grow at Treant [DNT]"] = {
419395,
},
["Hide K"] = {
419397,
},
["Hide L"] = {
419398,
},
["Hide M"] = {
419399,
},
["Hide N"] = {
419400,
},
["Hide O"] = {
419401,
},
["Hide P"] = {
419402,
},
["Hide Q"] = {
419403,
},
["Hide R"] = {
419404,
},
["Hide S"] = {
419406,
},
["Hide T"] = {
419407,
},
["Hide K Cancel"] = {
419408,
},
["The Heat of Battle"] = {
419413,
419471,
},
["Place Crystal [DNT]"] = {
419414,
},
["Cast on Ember [DNT]"] = {
419415,
},
["[DNT]Kill Credit Vyranoth Appear"] = {
419418,
},
["Infinite Domain"] = {
419421,
419423,
},
["Plant Seeds - Firehawk Intercept [DNT]"] = {
419426,
},
["Fiery Retaliation"] = {
419429,
419437,
420337,
420420,
},
["[DNT]Lethka Leaves"] = {
419431,
},
["Magma Font"] = {
419435,
419436,
419441,
419442,
419906,
420010,
420015,
},
["[DNT]Buri Flies Away to RTC"] = {
419438,
},
["Move Crystal [DNT]"] = {
419443,
},
["Bronze Radiance"] = {
419447,
},
["Infinite Radiance"] = {
419448,
421057,
},
["Torch Toast"] = {
419452,
},
["Confront Odyn"] = {
419454,
419887,
},
["Trigger Spell and Cancel Auras, conditioned [DNT]"] = {
419456,
424358,
},
["Flesh Mortification"] = {
419457,
419462,
419465,
419468,
419469,
419470,
419472,
428596,
},
["Dreamsurge Coalescence"] = {
419459,
430264,
},
["Option 1 [DNT]"] = {
419463,
},
["Option 2 [DNT]"] = {
419464,
},
["Option 3 [DNT]"] = {
419466,
},
["Fyrn"] = {
419467,
},
["Demonic Retaliation"] = {
419473,
},
["Ping Fyrakk [DNT]"] = {
419474,
},
["Quantum Plate Headpiece"] = {
419476,
},
["Quantum Mail Headpiece"] = {
419477,
},
["Quantum Leather Headpiece"] = {
419478,
},
["Quantum Cloth Headpiece"] = {
419479,
},
["Quantum Plate Shoulders"] = {
419480,
},
["Quantum Mail Shoulders"] = {
419481,
},
["Quantum Leather Shoulders"] = {
419482,
},
["Quantum Cloth Shoulders"] = {
419483,
},
["Dragon Breath at Gardener [DNT]"] = {
419484,
},
["Nature's Bulwark"] = {
419485,
420906,
420926,
420953,
432326,
},
["Quantum Plate Gloves"] = {
419486,
},
["Quantum Mail Gloves"] = {
419487,
},
["Quantum Leather Gloves"] = {
419488,
},
["Quantum Cloth Gloves"] = {
419489,
},
["Quantum Plate Chestpiece"] = {
419490,
},
["Quantum Mail Chestpiece"] = {
419491,
},
["Quantum Leather Chestpiece"] = {
419492,
},
["Quantum Cloth Chestpiece"] = {
419493,
},
["Quantum Plate Legs"] = {
419494,
},
["[DNT] Play Scene 02"] = {
419495,
},
["Quantum Mail Legs"] = {
419496,
},
["[DNT] Play Scene 03"] = {
419497,
},
["Quantum Leather Legs"] = {
419498,
},
["Quantum Cloth Legs"] = {
419499,
},
["Ping Gardener - Firehawk Version [DNT]"] = {
419501,
},
["Infernal Scorch"] = {
419510,
},
["Temporal Link"] = {
419511,
419512,
},
["Chronal Eruption"] = {
419516,
419517,
},
["SL Intro"] = {
419518,
},
["DF Intro"] = {
419519,
},
["[DNT] Done"] = {
419522,
444463,
444992,
457884,
},
["Loose Time"] = {
419523,
419524,
419526,
419527,
},
["Purifying Tangle"] = {
419528,
419537,
419538,
419559,
419561,
},
["Dreamsurge Thorncloak"] = {
419530,
419535,
419563,
},
["[DNT]Vyranoth Breadcrumb Exit"] = {
419531,
},
["Taste of Infinitea"] = {
419536,
},
["[DNT]Ping Vyranoth to Appear"] = {
419541,
},
["Consume Infinitea [DNT]"] = {
419543,
},
["[DNT]Trash the Camp Kill Credit Spell Game Object"] = {
419545,
},
["Molten Shell"] = {
419546,
},
["Melly's Metronographer+++"] = {
419549,
},
["Create Melly's Metronographer+++ item [DNT]"] = {
419551,
},
["[DNT]Boss Battle Ping Vyranoth Leave"] = {
419553,
},
["[DNT]Flame Prison Kill Credit"] = {
419556,
},
["Remove Melly's Metronographer+++ item [DNT]"] = {
419557,
},
["Kittens!"] = {
419560,
419562,
},
["Smithing Aura [DNT]"] = {
419564,
1214770,
},
["Ginormous Grrloc"] = {
419567,
},
["Add Advert"] = {
419568,
419592,
427149,
},
["Bartender Blob visual aura [DNT]"] = {
419570,
},
["Canteen"] = {
419583,
419662,
419698,
419699,
419819,
419830,
},
["[DNT] Research Familiar - Missile Test"] = {
419585,
},
["Conversation Trigger"] = {
419593,
},
["Magma Soldier"] = {
419595,
},
["[DNT] Summon Whelp"] = {
419597,
419605,
419613,
419620,
419622,
},
["[DNT] Maintain Summon Whelp"] = {
419598,
419606,
419614,
419621,
419623,
},
["Idle Animation"] = {
419599,
},
["Opening Portal"] = {
419600,
421205,
423825,
},
["Summon Volcano"] = {
419601,
},
["Berserker's Gauntlets"] = {
419607,
},
["[DNT] Generic: Blocker Aura"] = {
419608,
1226264,
},
["[DNT] Generic: Blocker Aura Cancel"] = {
419610,
},
["Transform into Cub Owlbear [DNT]"] = {
419612,
},
["[DNT]Friendly Check for Betrayal"] = {
419619,
},
["Shadowflame Shield"] = {
419626,
},
["[DNT] Show Energy UI"] = {
419628,
},
["Blastmaster's Focus"] = {
419633,
419640,
},
["[DNT] Fire + Smoke Ground Pattern - Cosmetic Channel"] = {
419635,
},
["[DNT] Soulstone One Cooldown"] = {
419641,
},
["[DNT]Ping Suzska Return to Buri"] = {
419644,
},
["[DNT]Remove Peace Phase Aura"] = {
419645,
},
["Void Beam Channel"] = {
419646,
},
["Time-displaced"] = {
419648,
},
["Kill Credit - Small [DNT]"] = {
419650,
433414,
},
["Kill Credit - Big [DNT]"] = {
419651,
},
["Scarlet Monastery of Old"] = {
419654,
},
["The Scarlet Key"] = {
419657,
},
["Spark Storm"] = {
419663,
419665,
419668,
419669,
419709,
},
["Cranking 90s"] = {
419674,
419701,
419706,
419707,
419708,
419842,
419861,
420180,
},
["Sun Blast"] = {
419675,
1256730,
},
["[DNT] Inside Light"] = {
419676,
},
["Marvelous Mannequins"] = {
419682,
419683,
},
["Flame Nourish"] = {
419684,
419688,
419693,
},
["Shockwave Bomb"] = {
419686,
419689,
419690,
419692,
419694,
1256550,
1256551,
1256552,
1256554,
},
["Attune Teleporter [DNT]"] = {
419687,
},
["[DNT] Gear Checker"] = {
419691,
},
["Gear"] = {
419696,
419717,
},
["Head"] = {
419700,
419711,
419735,
419756,
420019,
420041,
420043,
420045,
},
["Vyanoth Transform"] = {
419703,
419705,
},
["Vyranoth Transform"] = {
419712,
419713,
},
["Summon Blongobomb"] = {
419714,
419721,
},
["High Ground"] = {
419715,
465420,
1256574,
},
["Ensemble: Forsaken Champion's Additional Attire"] = {
419716,
},
["Scene Cleanup [DNT]"] = {
419718,
},
["Unpause and Cleanup [DNT]"] = {
419719,
},
["Timeport to Nighthold"] = {
419720,
},
["Smoke Rings"] = {
419723,
},
["Leave Nighthold Scenario"] = {
419725,
},
["BlongoBOOM!"] = {
419726,
},
["Default Stance"] = {
419729,
},
["Fowl Play"] = {
419730,
1257208,
1257777,
},
["Finish Nighthold Scenario"] = {
419733,
},
["Stalwart Band"] = {
419734,
},
["Sunling"] = {
419736,
1256746,
},
["San'layn Amulet"] = {
419738,
},
["Theurgist's Seal"] = {
419739,
},
["Summon Steam Elementals"] = {
419740,
},
["Mythical Banana"] = {
419741,
419831,
},
["Vapor Cloud"] = {
419742,
419746,
419749,
419753,
419804,
419805,
419821,
},
["[DNT] Cosmetic Visuals"] = {
419745,
1257186,
},
["Hurry Along"] = {
419748,
},
["Dimensional Anomaly"] = {
419751,
419993,
419994,
419998,
419999,
420192,
},
["Attuned Ammunition"] = {
419755,
},
["Ping Nuo"] = {
419757,
},
["Shoulders"] = {
419762,
419764,
419766,
419767,
420063,
420064,
420065,
420066,
},
["Peel Barrier"] = {
419763,
},
["[DNT] Soulstone Focus Cosmetic"] = {
419765,
},
["Tentickles"] = {
419768,
419772,
419777,
1257187,
1257188,
1257189,
1257215,
1257232,
},
["Lil' Frostwing"] = {
419773,
},
["[DNT] Slime Glob Looted Event"] = {
419776,
},
["[DNT] Buff 1 - Add 10"] = {
419779,
},
["[DNT] Buff 1 - Add 50"] = {
419780,
},
["[DNT] Buff 1 - Add 100"] = {
419782,
},
["[DNT] Kill Cultist Cosmetic"] = {
419785,
},
["Red Bullets"] = {
419787,
419788,
},
["Gale Force Whirlwind"] = {
419789,
419791,
},
["[DNT]Big Banana Missile"] = {
419799,
419801,
419814,
},
["Mark Elemental with Frost [DNT]"] = {
419802,
},
["Fit Check!"] = {
419806,
420177,
},
["Fashion Disaster"] = {
419807,
},
["[DNT]Big Banana Missile Target Stalker"] = {
419808,
},
["[DNT] On Looted Send Event"] = {
419813,
419816,
},
["Ensemble: Infinite Acolyte's Regalia"] = {
419820,
421485,
421486,
421487,
},
["Kindled Bonfire"] = {
419822,
},
["Ping Vyranoth [DNT]"] = {
419825,
},
["Vyranoth Breath at Elemental [DNT]"] = {
419827,
},
["Vyranoth Ping Elemental [DNT]"] = {
419828,
},
["Ruinous Flame"] = {
419836,
},
["[DNT] Give 1 Stack"] = {
419837,
},
["[DNT] Give 15 Stacks"] = {
419838,
},
["Stonestrike"] = {
419846,
},
["Bronze Bullets"] = {
419848,
419850,
},
["Infused Shot: Base"] = {
419853,
},
["[DNT] Moon Pool"] = {
419854,
},
["Slurp Drink"] = {
419855,
},
["Teleport Bomb"] = {
419856,
419857,
419862,
419864,
},
["Infused Shot: Red"] = {
419858,
},
["Infused Shot: Black"] = {
419859,
},
["Repairing Shovel"] = {
419860,
},
["Seismic Quake"] = {
419868,
419873,
419888,
419897,
},
["Repair Shovel"] = {
419869,
},
["Lightning Dash"] = {
419870,
419871,
461590,
},
["Extinguishing Flames"] = {
419872,
420360,
},
["Planting Shovel"] = {
419874,
419881,
},
["Crusader's Judgement"] = {
419876,
},
["Bronze Echo Aura"] = {
419878,
},
["Infused Shot"] = {
419883,
},
["[DNT] Smoldering Bulb Visual"] = {
419884,
},
["Gear-Melter Bomb"] = {
419885,
419901,
419912,
419913,
419917,
},
["[DNT] Extingiushed Bulb Visual"] = {
419886,
},
["Banana Peels"] = {
419893,
419896,
419898,
},
["Banana Peel"] = {
419899,
},
["[DNT] Update Interactions - Bulb"] = {
419904,
},
["Returning Player"] = {
419907,
},
["Spin!"] = {
419908,
419927,
},
["[DNT] Summon Rocks"] = {
419909,
419910,
419915,
},
["Carrying Boulder Fragment"] = {
419914,
},
["Returning Player (Brief)"] = {
419916,
},
["Throw Boulder Fragment"] = {
419918,
},
["Dreamsurge Empowerment"] = {
419919,
419921,
},
["The Storm"] = {
419920,
419923,
419924,
1256648,
1256649,
1256650,
},
["[DNT] Destroy Soulstone"] = {
419922,
},
["Interrupt Action"] = {
419925,
},
["[DNT] Time Rift Body Catcher Perimeter Area Trigger Visual"] = {
419932,
},
["[DNT] Chronoforged Hammer Ironus"] = {
419933,
},
["To Tyrhold"] = {
419937,
},
["[DNT] Despawn Boulders"] = {
419939,
},
["Quack!"] = {
419940,
420409,
424323,
1257209,
},
["Winged Slash"] = {
419952,
},
["Skimming Tome"] = {
419955,
},
["Mindlink"] = {
419956,
},
["Book Sorting"] = {
419958,
419961,
419963,
419968,
},
["Hydro Cannon"] = {
419960,
419962,
419964,
419976,
1257190,
1257191,
1257193,
1257195,
},
["Frozen [DNT]"] = {
419965,
},
["Infused Shot: Bronze"] = {
419966,
},
["Placing Tome"] = {
419967,
},
["One Pump"] = {
419977,
},
["Supply Drop"] = {
419981,
419987,
419990,
420011,
420012,
420111,
1256643,
1256644,
1256645,
1256646,
1256647,
1256671,
},
["Disco Bomb"] = {
419992,
419995,
419996,
1256658,
1256660,
1256661,
},
["Gloopness"] = {
420001,
},
["Renegade Looter"] = {
420008,
1256544,
},
["Corrupting Sparks"] = {
420009,
420136,
},
["Kill Credit for Optional Item Use [DNT] - UNUSED"] = {
420014,
},
["Glug Jug"] = {
420017,
420018,
1256656,
1256657,
},
["[DNT] Time Rifts Complete Cooldown Aura"] = {
420021,
},
["Quad Rocket"] = {
420022,
420023,
420024,
420025,
1256651,
1256652,
1256653,
1256654,
},
["I have a Bucket"] = {
420026,
},
["[DNT] Begin Scenario"] = {
420031,
},
["Banana Slam"] = {
420033,
},
["Devour Young"] = {
420035,
420060,
},
["Equip Fyr'alath"] = {
420036,
},
["Sylvan Shredder"] = {
420038,
},
["Fury of the Quacken"] = {
420039,
420093,
420109,
420112,
1257207,
1257212,
1257334,
1257335,
},
["Fragrances of the Spores"] = {
420046,
},
["Fill the Bucket"] = {
420048,
},
["Cenarion Salve"] = {
420050,
},
["Evisceration"] = {
420051,
},
["Bucket Fill"] = {
420052,
},
["Echoed Shot"] = {
420055,
},
["Dwindling Sanity"] = {
420059,
},
["Lost Sanity"] = {
420067,
},
["Checkpoint 1 Aura [DNT]"] = {
420076,
},
["Medal of Conquest"] = {
420078,
432160,
455075,
471864,
471865,
1263647,
1317434,
},
["Bloodgorged"] = {
420079,
},
["Checkpoint 2 Aura [DNT]"] = {
420080,
},
["Checkpoint 3 Aura [DNT]"] = {
420081,
},
["Checkpoint 4 Aura [DNT]"] = {
420082,
},
["Flicker Blossom"] = {
420085,
},
["Anim Replace"] = {
420089,
},
["Azure Worldchiller"] = {
420097,
},
["Find Timelost Self"] = {
420098,
},
["Half Formed Dream"] = {
420105,
},
["Whispering Domination"] = {
420110,
},
["Throw Clothes!"] = {
420116,
420172,
420173,
420174,
},
["Spreading Knowledge"] = {
420118,
420325,
420327,
},
["Re-gloop"] = {
420121,
420175,
1256178,
1256179,
},
["[DNT] Chest Cosmetic"] = {
420126,
},
["[DNT]Ping Vyranoth to leave Defector Camp"] = {
420127,
},
["Packing Lunches"] = {
420132,
},
["Watering the Plant"] = {
420134,
420153,
},
["Delivering Lunch"] = {
420135,
420140,
435801,
},
["Just a Rock"] = {
420137,
},
["Deliver That Lunch!"] = {
420139,
420272,
},
["Archeologically Significant Rock"] = {
420143,
},
["Thorn Eruption"] = {
420147,
420148,
420154,
1256772,
1256773,
1256775,
},
["Fashion Brilliance"] = {
420150,
},
["Water the Plant"] = {
420151,
},
["Fragments Collected"] = {
420155,
},
["DNT]Remove Override Spel Aura Barrier"] = {
420156,
},
["Transform Stalker"] = {
420160,
1261167,
},
["[DNT]Vapor Lord Power Bar"] = {
420161,
},
["Tideblade"] = {
420162,
},
["Surging Wave"] = {
420163,
420165,
420270,
},
["Energize Glorp"] = {
420166,
},
["Throw Rock [DNT]"] = {
420168,
},
["Furious Snowstorm"] = {
420169,
},
["Gloopsie"] = {
420176,
1256193,
},
["[DNT] Flynn's Pistol"] = {
420178,
},
["Unstable Invention"] = {
420185,
420186,
420191,
},
["Parasitoid"] = {
420188,
420190,
},
["Erupting Anomaly"] = {
420189,
},
["Hostile"] = {
420193,
},
["[DNT] Hallowed Darkness Cosmetic"] = {
420194,
},
["[DNT] Despawn"] = {
420199,
454196,
1216640,
1224565,
1259807,
1267042,
},
["[DNT] Spawn Script"] = {
420200,
},
["Parasitoid Emergence"] = {
420201,
},
["Anomalous Touch"] = {
420202,
},
["Summon Countdown"] = {
420204,
},
["[DNT] Secrets - Toast - Found Clue"] = {
420213,
},
["[DNT] Hallow - Phase Check - Foci One"] = {
420214,
},
["[DNT] Secret Complete"] = {
420215,
470796,
471715,
},
["Recoiling Dark"] = {
420229,
},
["Sunflame"] = {
420238,
420239,
420240,
428673,
},
["Star Fragments"] = {
420241,
422503,
424945,
1240204,
},
["Shadowflame Eruption"] = {
420242,
420244,
420245,
429866,
},
["Candle"] = {
420243,
420246,
420408,
426082,
426824,
428620,
428626,
431086,
431090,
431094,
431096,
431097,
431098,
431108,
431110,
431219,
431221,
431223,
431225,
431227,
431229,
431231,
431233,
},
["Candlelight"] = {
420250,
420256,
420296,
420307,
420316,
422807,
424714,
424721,
426125,
426866,
435270,
1217779,
},
["Harvest of Screams"] = {
420251,
},
["Eating Lunch"] = {
420255,
},
["Done Eating Lunch"] = {
420261,
},
["Empty Bowls"] = {
420264,
},
["Throw Food [DNT]"] = {
420265,
420278,
},
["Unnatural Incubation"] = {
420267,
420279,
420336,
420569,
},
["Empty Bowl Dropoff"] = {
420268,
424547,
},
["Tyr Restored"] = {
420269,
},
["[TAC]"] = {
420271,
},
["[DNT] Cancel Auras/Summons"] = {
420273,
},
["Shaman Passive"] = {
420276,
},
["[DNT] Bee Haw"] = {
420280,
420909,
},
["Ride Birchbramble"] = {
420288,
420294,
},
["Static Slash"] = {
420289,
},
["Slicing Gusts"] = {
420292,
420293,
},
["[DNT] Otter Familiar - Split Up"] = {
420302,
420303,
420304,
},
["Cinder Strike"] = {
420306,
},
["Conversation Arrival Delay [DNT]"] = {
420317,
},
["Push conversation [DNT]"] = {
420318,
430690,
1256796,
1262275,
1262276,
1284611,
1284612,
},
["[DNT] Hallow - Phase Check - Foci Three"] = {
420319,
},
["Spreading the Fertilizer"] = {
420324,
420328,
},
["Dripping Embers"] = {
420326,
420331,
420332,
420339,
},
["[DNT] Plant Jokes - Set 1 - Random"] = {
420333,
},
["Periodic Enemy Respawn"] = {
420338,
},
["[DNT] Tossing pineshrew"] = {
420341,
},
["Mirror of Humility"] = {
420343,
},
["[DNT] Summon Pineshrew"] = {
420344,
},
["[DNT] Kill Credit Impact"] = {
420345,
},
["The Bronzebeard Spirit"] = {
420349,
},
["[DNT] Kill Cultist"] = {
420354,
},
["Blistering Shalewing"] = {
420356,
},
["Ashamane's Vestment of Rebirth"] = {
420359,
},
["Ashamane's Blessings of Rebirth"] = {
420361,
},
["Webbed Saronite Exoskeleton"] = {
420362,
},
["[DNT] Summon Daughter"] = {
420364,
420523,
},
["Webbed Saronite Weaponry"] = {
420365,
},
["Nathreza Blasphemer's Flames"] = {
420366,
},
["Nathreza Blasphemer's Glaives"] = {
420367,
},
["Possessed Watcher Guise"] = {
420368,
},
["Possessed Watcher Arsenal"] = {
420369,
},
["Jewels of the Alluring Call"] = {
420370,
},
["Instruments of the Alluring Call"] = {
420371,
},
["Savage Champion's Trophies"] = {
420372,
},
["Savage Champion's Aggression"] = {
420373,
},
["Corrosive Reclamation"] = {
420374,
420376,
421361,
},
["Blackened Bulb Visual"] = {
420375,
},
["Acorn Volley"] = {
420377,
420382,
420446,
},
["Placeholder Advert"] = {
420383,
},
["[DNT] Hide World Effect"] = {
420384,
},
["[DNT] Summon Timeway Bunny"] = {
420386,
},
["[DNT] Timeway Bunny Time Tracker"] = {
420387,
},
["Ice Ball"] = {
420388,
420390,
420392,
420393,
420414,
420423,
},
["Raging Inferno Max A FX Test"] = {
420394,
},
["Max A FX Test Raging Inferno Radial"] = {
420395,
},
["[DNT] Spreading Knowledge - Cancel"] = {
420396,
420400,
},
["[ETE]"] = {
420402,
},
["Concentrated Rot"] = {
420403,
},
["Max A Fx Test Raging Inferno Area Trigger No Decal"] = {
420404,
},
["Scorchtail Crash"] = {
420410,
420411,
420412,
420415,
420421,
420424,
420425,
421356,
421359,
421684,
428137,
428142,
},
["Max A Fx Test Raging Inferno Halp"] = {
420416,
},
["Deepdweller's Earthen Hearthstone"] = {
420418,
},
["Cloud Slice"] = {
420419,
},
["Max A Shader Test Spell - Shader"] = {
420427,
},
["Manifest Shade"] = {
420428,
420430,
420478,
420480,
420485,
420487,
},
["Birchbristle"] = {
420441,
426403,
},
["Glacial Flurry"] = {
420442,
420444,
},
["[DNT] 10.2.0 Mount Unlock - Stage 1 -> Stage 2 Tracking Quest Timer (SMART)"] = {
420447,
},
["Corrupting Floor"] = {
420457,
},
["Falling Icicle"] = {
420468,
},
["Bramble Smash"] = {
420475,
420827,
422347,
422367,
422369,
},
["Unspeakable Curse"] = {
420488,
},
["Burrowing Fissure"] = {
420490,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 3+"] = {
420491,
},
["Twisting Seal"] = {
420492,
},
["Spawn Merciless One"] = {
420494,
},
["Defending the Druids"] = {
420496,
},
["Ancient Stomp"] = {
420500,
},
["Entwining Flames"] = {
420501,
},
["Area Trigger Visual [DNT]"] = {
420505,
453107,
},
["Brimming Blaze"] = {
420509,
420528,
420533,
459937,
459938,
},
["Going Green"] = {
420511,
},
["Siphoning Rune"] = {
420512,
420514,
},
["Defending Ancient"] = {
420513,
},
["[DNT]Cancel Going Green"] = {
420515,
},
["Attacker Ping [DNT]"] = {
420516,
},
["Battle Magister's Regalia"] = {
420520,
},
["Battle Magister's Enchantment"] = {
420521,
},
["[DNT] Maintain Summon Daughter"] = {
420522,
423542,
430341,
},
["Trusty Whip"] = {
420530,
421285,
433627,
450443,
},
["Attacking Gnarlroot"] = {
420534,
},
["Incarnation: Moonkin"] = {
420540,
422080,
},
["Scorching Pursuit"] = {
420544,
420545,
420546,
420548,
420549,
424353,
},
["Growing Power of the Dream"] = {
420553,
},
["Inflorescence"] = {
420557,
422615,
422819,
423195,
428112,
429087,
429127,
429150,
429178,
430524,
430525,
},
["Attacking Cloudsong"] = {
420559,
},
["Attacking Elderbranch"] = {
420560,
},
["[DNT] Override Button"] = {
420562,
431694,
433685,
436795,
454571,
455217,
455372,
1235488,
1240538,
},
["[DNT] Collect Essence"] = {
420565,
},
["[DNT] Give 100 Stacks"] = {
420566,
},
["[DNT] Growth Beam on Soil"] = {
420567,
},
["[DNT] Shield Break"] = {
420568,
},
["Ja'serah Energize"] = {
420573,
},
["Ja'serah Start Energy"] = {
420574,
},
["Druidic Totem"] = {
420578,
},
["Perfect Shield"] = {
420579,
459279,
},
["Doom Cultivation"] = {
420580,
421013,
421090,
421421,
422366,
422370,
426623,
426652,
427005,
},
["Siphon Poison"] = {
420581,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Create Area Trigger"] = {
420582,
},
["Lightning Bottle"] = {
420585,
459274,
},
["Lightning Aura"] = {
420586,
},
["Targeted by the Druidic Totem"] = {
420587,
},
["Druidic Totem Drain Missile"] = {
420591,
424761,
},
["Scales of the Silver Hoarder"] = {
420596,
},
["Treasure of the Silver Hoarder"] = {
420597,
},
["Hornstrider Warrior's Camouflage"] = {
420598,
},
["Hornstrider Warrior's Preference"] = {
420599,
},
["Imminence of Krag'wa's Executor"] = {
420600,
},
["Tools of Krag'wa's Executor"] = {
420601,
},
["[DNT] Druid Totem Energy Release - COSMETIC"] = {
420607,
},
["Fel-Infused Bite"] = {
420613,
},
["[DNT] Druid Totem Energy Release 1. Periodic Trigger"] = {
420614,
},
["Entropic Blindness"] = {
420615,
},
["Cleansing Salve"] = {
420616,
421380,
433620,
434854,
434855,
452552,
452566,
457730,
},
["Emerald Pull"] = {
420617,
425413,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Play Scene"] = {
420621,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Complete - Scene Complete (SMART)"] = {
420622,
},
["Scalecharger"] = {
420624,
},
["Menu Rare K"] = {
420627,
},
["Menu Epic K"] = {
420628,
},
["Menu Common K"] = {
420629,
},
["Cleanup K"] = {
420631,
432379,
},
["[DNT] Time Rift Boss Kill Credit to Taplist"] = {
420632,
420635,
},
["[DNT] Time Rift Boss Kill Credit Cast Self"] = {
420633,
420634,
420636,
420637,
420638,
420639,
420640,
},
["Hide L Cancel"] = {
420641,
},
["Lockout L"] = {
420642,
},
["Lockout K"] = {
420643,
},
["Firehawk Breath [DNT]"] = {
420647,
},
["Set Eadward's Notes"] = {
420649,
},
["Rogue Potion"] = {
420653,
},
["[DNT]  Prologue Skip Prompt"] = {
420654,
420655,
},
["Trigger Treasure check"] = {
420658,
},
["Eerie Molds"] = {
420659,
420665,
420676,
420677,
420918,
420919,
420949,
422119,
426011,
},
["Noxious Blossom"] = {
420671,
420701,
420713,
420714,
420715,
420722,
422130,
426402,
429119,
},
["Continuum"] = {
420672,
420846,
420849,
421430,
421431,
421473,
422413,
423375,
423670,
425337,
428465,
428786,
428929,
428936,
},
["Tornado Winds"] = {
420679,
420680,
},
["Noxious Blossoms"] = {
420690,
},
["Molten Wax"] = {
420691,
420959,
420963,
421067,
},
["Candleburn"] = {
420694,
420894,
420913,
421152,
421153,
421156,
455881,
455884,
463576,
},
["Heave Pickaxe"] = {
420695,
421037,
421042,
421043,
421046,
},
["Throw Darkflame"] = {
420696,
421145,
421146,
421250,
453278,
},
["Entromorph"] = {
420698,
},
["10.2.0 Mount Unlock - Dewy Sapling Cosmetic - Stage 2"] = {
420699,
},
["Entropic Resonance"] = {
420700,
},
["Leave Delves"] = {
420703,
420706,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Fertilizer Complete Credit"] = {
420704,
},
["[DNT] Conversation: Cancel All"] = {
420705,
},
["[DNT] 10.2.0 Mount Unlock - Stage 2 -> Stage 3 Tracking Quest Timer (SMART)"] = {
420707,
},
["Solar Flames"] = {
420712,
422693,
},
["[DNT] 10.2.0 Mount Unlock - Stage 3->4 Tracking Quest Timer"] = {
420717,
},
["[DNT] 10.2.0 Mount Unlock - Q3 Scene Watch Complete"] = {
420720,
},
["[DNT] Teleport Near Horseman"] = {
420723,
420730,
},
["Fire to the Aid of Shadow, Shadow to the Aid of Fire"] = {
420724,
},
["Neverending Torment"] = {
420726,
},
["Podling Spear"] = {
420727,
422631,
},
["Consumptive Flames"] = {
420731,
463503,
463504,
},
["Unquenchable Pyre"] = {
420734,
},
["[DNT] Teleport Near Suzannah"] = {
420735,
420736,
},
["Fire Faeries"] = {
420737,
},
["Unstable Charge"] = {
420739,
464978,
},
["[DNT] Thomas Spawn-In Visual"] = {
420741,
},
["[DNT] Summon Pet"] = {
420756,
427049,
427164,
427166,
},
["Cleanup L"] = {
420757,
432381,
},
["Squally"] = {
420759,
},
["Dreamtender's Pollen"] = {
420762,
},
["Menu Common L"] = {
420763,
},
["Menu Epic L"] = {
420764,
},
["Menu Rare L"] = {
420765,
},
["Call Sporebat"] = {
420777,
420778,
},
["Delves Entrance"] = {
420779,
},
["Delves Arrival"] = {
420780,
420786,
},
["Magma Storm"] = {
420782,
420788,
420789,
421754,
421757,
421759,
},
["Powerful Strikes"] = {
420792,
420793,
},
["Tossing Blow"] = {
420797,
},
["Scenario Ready Prompt (DNT)"] = {
420800,
420801,
},
["Delves Arrival Debug"] = {
420809,
},
["Regaining Power"] = {
420812,
},
["Fury of the Kaldorei"] = {
420817,
},
["Deathwing's Influence"] = {
420821,
},
["Construction Window: Set Eadward's Notes"] = {
420824,
},
["Swarming Allies"] = {
420826,
420837,
420838,
420842,
420852,
},
["Treefist Smash"] = {
420828,
424937,
},
["Coiling Flames"] = {
420833,
421207,
421228,
421264,
421269,
421284,
421286,
421441,
421443,
422105,
423148,
424342,
424361,
424362,
424363,
424364,
},
["Dreaming Trance"] = {
420834,
},
["[DNT] Push Ash's Recipe Book to Player"] = {
420835,
},
["Change Creature Display [DNT]"] = {
420839,
466139,
},
["Spawn Faire Dragon"] = {
420841,
},
["[DNT] Despawn Events"] = {
420844,
},
["Unseeming Shift"] = {
420847,
433486,
447478,
447485,
447545,
456836,
},
["Call Somnowl"] = {
420851,
},
["Poisonous Javelin"] = {
420856,
420857,
420858,
420859,
},
["Call Alexstrasza"] = {
420864,
},
["Extra Action Button [DNT]"] = {
420865,
438579,
468747,
1246108,
1264206,
1265525,
1266484,
1279229,
1286481,
},
["Alexstrasza Dragon Breath [DNT]"] = {
420869,
},
["Play Scene FBB [DNT]"] = {
420870,
},
["Cleanup After Cutscene FBB [DNT]"] = {
420871,
},
["Treant Cower"] = {
420874,
},
["Volcanic Stomp"] = {
420881,
420888,
},
["Groggy Bash"] = {
420895,
},
["[DNT] Hide Suzannah and Thomas"] = {
420897,
},
["[DNT] Whelp Racing Tracking Aura"] = {
420905,
},
["Viridian Rain"] = {
420907,
420908,
420911,
422597,
},
["[DNT] Hold Your Horses"] = {
420916,
},
["Pulverizing Outburst"] = {
420921,
420925,
420942,
420945,
422570,
422581,
422752,
},
["Crawling Roots"] = {
420923,
420924,
},
["[DNT] Prevent Soulstone Interaction"] = {
420927,
420928,
},
["Flood of the Firelands"] = {
420929,
420930,
420933,
420934,
420952,
421047,
421049,
421142,
422096,
},
["Wax Chunk"] = {
420932,
},
["[DNT] Nymue Effects"] = {
420936,
},
["Relentless Barrage"] = {
420937,
421016,
421018,
421189,
421190,
},
["[DNT] Cancel Summon Daughter"] = {
420943,
423541,
},
["Thundering Impact"] = {
420966,
},
["Surging Growth"] = {
420971,
420977,
423858,
424481,
424598,
425357,
429829,
429983,
430099,
430102,
430284,
},
["[DNT] Spawn Fearful Shade"] = {
420972,
420973,
},
["[DNT] Hallow - Phase Check - Fearful Crusader"] = {
420974,
},
["[DNT] Wisp Visibility"] = {
420980,
},
["In Tunnel [DNT]"] = {
420981,
},
["[DNT] Spawn Deception Shade"] = {
420982,
420983,
},
["[DNT] Hallow - Phase Check - Dathrohan"] = {
420984,
},
["[DNT] Spawn Guilt Shade"] = {
420985,
420987,
},
["[DNT] Hallow - Phase Check - Suzannah"] = {
420986,
},
["[DNT] 10.2 Legendary - Push Quest Starter"] = {
420991,
},
["[DNT] Summon Snaggle 1"] = {
420992,
},
["Ping Bunny [DNT]"] = {
420995,
422399,
424386,
},
["Construction Window: Eadward's Notes Continued"] = {
420996,
420997,
421034,
421362,
421363,
421422,
421709,
},
["Exit Scenario [DNT]"] = {
420999,
427334,
},
["Flames [DNT]"] = {
421000,
421002,
421004,
},
["Flag Breadcrumb [DNT]"] = {
421003,
},
["Cranky Tantrum"] = {
421006,
421015,
421017,
421052,
421055,
421059,
421061,
421902,
},
["Depowered"] = {
421009,
1228290,
},
["Agonizing Claws"] = {
421020,
421021,
421022,
},
["[DNT] Smoldering Bulb Cosmetic Visual"] = {
421025,
},
["Bucket Push"] = {
421028,
},
["Song of the Dragon"] = {
421029,
421031,
421236,
421252,
421261,
423036,
426956,
427097,
427098,
},
["Filling the Bucket"] = {
421030,
},
["Captivating Finale"] = {
421032,
423488,
},
["Bucket Filled"] = {
421033,
},
["Channel Nature Beam"] = {
421035,
},
["[DNT] Fill the Bucket - Aura"] = {
421036,
},
["Ember-Charred"] = {
421038,
425002,
},
["Splintering Charcoal"] = {
421045,
421064,
421350,
421427,
425957,
426287,
},
["[DNT] Summon Podling"] = {
421056,
},
["BCT Fire [DNT]"] = {
421066,
},
["Traditionalist's Kaldorei Blades"] = {
421070,
},
["Channeling Fire From [DNT]"] = {
421073,
},
["[DNT] Kill Credit: Alexstrasza Nozdormu and Tyr"] = {
421074,
},
["[DNT] Summon Snaggle 2"] = {
421075,
},
["[DNT] Summon Snaggle 3"] = {
421076,
},
["[DNT] Dryad Daughter Spawn"] = {
421077,
},
["Hellboil"] = {
421082,
},
["[DNT] Picked"] = {
421083,
421086,
421087,
},
["Summon Titan Disc"] = {
421085,
421101,
},
["[DNT] Kill Credit: Depart for HQ"] = {
421102,
},
["[DNT] 10.2.0 Mount Unlock - Q3 - Scene Watch Phasing 1. Cover/Delay Spell"] = {
421103,
},
["Drew Test Trigger"] = {
421105,
421106,
},
["Eredar Artifact Recovery"] = {
421107,
},
["[DNT] Kill Credit: Speak to Tyr"] = {
421111,
421313,
},
["Ping Elemental for VO [DNT]"] = {
421112,
},
["[DNT] Depart Tyrhold"] = {
421123,
},
["Contribute I"] = {
421124,
421125,
421126,
},
["Figurine Color (DNT)"] = {
421128,
},
["Contribute J"] = {
421129,
421130,
421132,
},
["[DNT] Channeling"] = {
421131,
421143,
421171,
},
["Proc (Attack)"] = {
421133,
},
["[DND] Proc (Kill)"] = {
421134,
},
["[DND] Transmurked"] = {
421135,
},
["[DND] Proc Kill VFX"] = {
421137,
},
["Contribute K"] = {
421139,
421144,
421157,
},
["Medivh's Hearthstone"] = {
421147,
},
["Contribute L"] = {
421150,
421151,
421154,
},
["Transmurked"] = {
421158,
425176,
},
["[DNT] Kill Credit: Speak to Travard"] = {
421160,
},
["[DND] Face 01"] = {
421161,
},
["[DND] Face 02"] = {
421165,
},
["[DND] Eye 01"] = {
421167,
},
["Menu Rare M"] = {
421168,
},
["Menu Epic M"] = {
421169,
},
["Menu Common M"] = {
421170,
},
["[DND] Eye 02"] = {
421172,
},
["[DND] Head 01"] = {
421174,
},
["Overgrown Bubble Poppy"] = {
421176,
},
["[DND] Accessory Selector"] = {
421178,
},
["Dry Spell"] = {
421182,
},
["Cleanup M"] = {
421186,
432382,
},
["Lockout M"] = {
421187,
},
["Hide M Cancel"] = {
421193,
},
["Contribute M"] = {
421194,
421195,
421198,
},
["[DND] Head 02"] = {
421196,
},
["[DND] Head 03"] = {
421199,
},
["[DND] Head 04"] = {
421200,
},
["[DND] Head 05"] = {
421201,
},
["[DND] Head 06"] = {
421202,
},
["[DND] Head 07"] = {
421203,
},
["[DNT] Fireball Cosmetic Aura"] = {
421204,
},
["[DNT] Firestorm Cosmetic Aura"] = {
421206,
},
["[DND] Head 08"] = {
421208,
},
["[DND] Head 09"] = {
421209,
},
["[DNT] Surging Bloom"] = {
421210,
},
["[DND] Head 10"] = {
421211,
},
["[DND] Head 11"] = {
421212,
},
["[DND] Head 12"] = {
421214,
},
["[DND] Head 13"] = {
421215,
},
["[DNT] Summon Clone"] = {
421217,
427302,
429720,
448595,
},
["[DNT] RC Mirror"] = {
421219,
427308,
429719,
448596,
1243498,
},
["Backup Krokuun Teleport [DNT]"] = {
421220,
},
["[DNT] Bubble Target Aura"] = {
421222,
},
["Fiery Ancient - Test Create Root"] = {
421223,
},
["Overgrown Hochenblume"] = {
421224,
},
["Plotting the Course"] = {
421225,
},
["Overgrown Saxifrage"] = {
421226,
},
["Overgrown Writhebark"] = {
421227,
},
["Racing Ring"] = {
421230,
},
["Valunei Letter Quest Push [DNT]"] = {
421231,
},
["[DNT] Carpe Diem Complete Cancel Aura"] = {
421232,
},
["Placing Care Package"] = {
421234,
},
["Course Racer"] = {
421235,
},
["[DNT] Sylvan Slalom Abandon Cancel Aura"] = {
421237,
},
["Course Tracer"] = {
421240,
},
["[DND] Head 14"] = {
421243,
},
["Living Serevite Deposit"] = {
421244,
},
["Slumberous Roar"] = {
421245,
421260,
},
["[DND] Head 15"] = {
421246,
},
["Living Draconium Deposit"] = {
421247,
},
["[DND] Back 01"] = {
421253,
},
["Tyr's Titan Key"] = {
421255,
},
["[DND] Back 02"] = {
421257,
},
["[DND] Back 03"] = {
421258,
},
["[DND] Eye 06"] = {
421259,
},
["[DNT]Clues Kill Credit"] = {
421263,
},
["[DND] Eye 07"] = {
421265,
},
["[DND] Eye 08"] = {
421266,
},
["[DND] Back 04"] = {
421267,
},
["[DND] Back 05"] = {
421272,
},
["[DND] Back 06"] = {
421273,
},
["Darkflame Pickaxe"] = {
421274,
421277,
421282,
421283,
422648,
},
["[DND] Eye 12"] = {
421275,
},
["Stop Seeking Burning Ground"] = {
421278,
},
["Vulnerable Slumber"] = {
421279,
},
["[DND] Eye 13"] = {
421287,
},
["[DND] Eye 14"] = {
421288,
},
["Cancel Scene [DNT]"] = {
421290,
1221431,
1266121,
},
["Scene Credit [DNT]"] = {
421291,
426324,
433275,
433527,
440711,
460652,
463951,
471032,
1224984,
1266498,
},
["Constricting Thicket"] = {
421292,
421298,
421337,
},
["[DND] Face 03"] = {
421293,
},
["[DND] Face 04"] = {
421294,
},
["[DND] Face 05"] = {
421296,
},
["[DND] Face 06"] = {
421297,
},
["[DND] Face 07"] = {
421301,
},
["[DND] Face 08"] = {
421307,
},
["[DND] Face 09"] = {
421308,
},
["Excavate Dragon Bones [DNT]"] = {
421309,
},
["Tyr's Guard Charge"] = {
421314,
},
["Smoldering Backdraft"] = {
421318,
421591,
429973,
},
["Ashen Earth"] = {
421319,
421320,
421834,
423690,
423691,
},
["Butterlfy"] = {
421321,
},
["Searing Ash"] = {
421323,
421324,
421407,
421409,
},
["Ashen Call"] = {
421325,
421950,
421951,
422461,
},
["Left Side"] = {
421330,
425611,
},
["Right Side"] = {
421331,
425612,
},
["Awaken Armaments"] = {
421340,
421341,
},
["Brand of Damnation"] = {
421343,
421429,
421450,
422048,
427969,
428036,
},
["Channeling Fire Missiles - Pylon 1 [ DNT]"] = {
421345,
},
["Destroy Communicator [DNT]"] = {
421349,
421353,
},
["[DNT] Check for Dragon"] = {
421358,
},
["Time-Trapped Decoration"] = {
421364,
},
["Channeling Fire Missiles - Pylon 2 [ DNT]"] = {
421365,
},
["Channeling Fire Missiles - Master [ DNT]"] = {
421366,
},
["Relic of Uldum"] = {
421376,
449326,
461281,
462761,
464467,
464802,
},
["Thirty Yards of Rope"] = {
421378,
423419,
433621,
},
["Channeling Fire Missiles - Pylon 3 [ DNT]"] = {
421379,
},
["Brann's Epic Egg"] = {
421382,
432647,
432648,
433907,
},
["Monkey Leash"] = {
421387,
433402,
463413,
},
["Emergency Supplies"] = {
421395,
432514,
432515,
433622,
433991,
464136,
},
["Gryphadin's Battle Harness"] = {
421397,
433428,
433603,
},
["Water Bubbles"] = {
421411,
},
["Primalist Attack [DNT]"] = {
421413,
},
["Collect Fruit"] = {
421414,
},
["Primalist Pyremancer Attack [DNT]"] = {
421417,
421418,
},
["[DNT] 10.2.0 Mount Unlock - Q2 - Ash's Book Read"] = {
421426,
},
["Saber Jaws"] = {
421432,
},
["Fel Beam [DNT]"] = {
421435,
},
["Ready2h"] = {
421444,
},
["Fel Smoke [DNT]"] = {
421445,
},
["Mylune's Blessing"] = {
421446,
},
["Blaze Branded"] = {
421454,
},
["Memory of Ysera's End"] = {
421457,
},
["Memory of the Rejection of the Gift"] = {
421458,
},
["Memory of the Realm of Torment"] = {
421459,
},
["Memory of Bwonsamdi's Deal"] = {
421460,
},
["Encased in Ash"] = {
421463,
426739,
426743,
426746,
426777,
426781,
427306,
427529,
427530,
427531,
427535,
427536,
427538,
427539,
427541,
427542,
427543,
},
["Memory of Revendreth"] = {
421464,
},
["Memory of Ardenweald"] = {
421465,
},
["Memory of Raszageth and Alexstrasza"] = {
421466,
},
["Memory of Secrets of the Reach"] = {
421468,
},
["Channeling Fire Missiles - Generic Pylon [ DNT]"] = {
421471,
},
["Barrier Blossom"] = {
421474,
423369,
429762,
},
["Chance to Summon"] = {
421481,
421578,
},
["Disturbed Phantasm"] = {
421482,
433033,
},
["[DNT] Quest Complete: Send Letter"] = {
421483,
},
["[DNT]RTC Kill Credit"] = {
421503,
465548,
},
["[DNT] Edge Area Trigger Visual"] = {
421504,
},
["Attach Rope"] = {
421509,
421523,
421524,
421529,
421530,
421531,
421533,
},
["Rope Pulling A Cancel"] = {
421511,
},
["Pulling Rope A"] = {
421512,
},
["Lil' Maggz"] = {
421516,
},
["[DNT] Triflesnatcher's Bounty"] = {
421519,
421559,
421574,
421620,
},
["Pulling Rope B"] = {
421520,
},
["Rope Pulling Cancel"] = {
421521,
},
["Smoldering Ground"] = {
421527,
421532,
425604,
427999,
},
["Transition Info Dummy"] = {
421528,
},
["[DNT] Kill Credit: Area Trigger Entered"] = {
421534,
},
["[DNT] Kill Credit: RTC Viewed"] = {
421536,
},
["Pulling Rope C"] = {
421542,
},
["Pulling Rope D"] = {
421546,
},
["Pulling Rope E"] = {
421547,
},
["Pulling Rope F"] = {
421548,
},
["[DNT] Area Trigger: Stand Here"] = {
421552,
},
["Observe the Ceremony"] = {
421556,
421573,
},
["Miraculous Barrier"] = {
421557,
421676,
},
["Coagulation of Dreams"] = {
421562,
},
["Primalist Portal"] = {
421571,
},
["[DNT] Finale: Ceremony Witnessed"] = {
421576,
},
["Smoldering Suffocation"] = {
421594,
423787,
423807,
423814,
423834,
423838,
},
["On Proc - Trigger Emote by SD0"] = {
421595,
},
["Vial of Moonwell Water"] = {
421601,
421612,
422282,
422283,
422298,
422299,
422315,
426004,
},
["Incarnation: Owl of the Flame"] = {
421603,
425582,
427654,
},
["Heat of Battle Participation"] = {
421604,
},
["Heat of Battle Win"] = {
421605,
},
["10FX - Raid3 - KeeperOfFlame - Ash Shader"] = {
421607,
},
["Volcanic Disgorge"] = {
421613,
421614,
421615,
421616,
421847,
421848,
421849,
},
["Fyrakk Approaches"] = {
421621,
},
["Darkflame Cinders"] = {
421622,
},
["Wicklighter Barrage"] = {
421627,
421631,
421637,
421638,
421817,
422759,
},
["[DNT]Lord Banehollow Healing Increase"] = {
421629,
},
["Herb Gathering...?"] = {
421632,
421818,
422040,
422042,
422043,
422044,
422045,
422046,
},
["[DNT]Frost Ground State"] = {
421634,
},
["Kalimdor Cup"] = {
421640,
},
["Emberscar's Mark"] = {
421643,
},
["Brewhahat"] = {
421645,
},
["Cursed Wax"] = {
421648,
421653,
422079,
422087,
422088,
},
["Hat WD"] = {
421649,
},
["Hat VD"] = {
421650,
},
["Hat PD"] = {
421651,
},
["Hat SD"] = {
421652,
},
["Strong Wind"] = {
421654,
},
["Massive Turbulence"] = {
421655,
},
["Cauterizing Wound"] = {
421656,
},
["[DNT]Yeet Area Trigger Visual"] = {
421657,
},
["Envoy's Tribute"] = {
421658,
421660,
},
["Not in Use [DNT]"] = {
421663,
},
["Luring Candleflame"] = {
421664,
421816,
421842,
421844,
422162,
422163,
423039,
423693,
460839,
},
["Rock Buster"] = {
421665,
422245,
422246,
},
["Ensemble: Kaldorei Protector's Adornment"] = {
421666,
},
["Light Up"] = {
421668,
},
["Archaeologist's Sun Hat"] = {
421670,
421673,
},
["Serpent's Fury"] = {
421671,
421672,
1285834,
1285836,
1297367,
1301161,
1305620,
1305621,
1305624,
1305680,
},
["Burning Vertebrae"] = {
421674,
421675,
},
["Placing Disc"] = {
421677,
},
["Discuss Second Plan"] = {
421678,
},
["Dreamsurge Shaping"] = {
421679,
422680,
},
["Elisande's Timeway Escape"] = {
421680,
},
["Construction Window: Portable Party Platter"] = {
421681,
},
["[DNT] Dummy Nuke"] = {
421682,
458682,
},
["[DNT] World Quest Unlock"] = {
421687,
},
["[DNT] \"The Voice of Thunder\" Backup Credit"] = {
421690,
},
["Spirit of Coordination"] = {
421691,
},
["Sandbox Storm Gryphon"] = {
421692,
},
["[DNT]AdvFlyFlapForward"] = {
421700,
},
["Serpent's Wrath"] = {
421702,
421703,
421705,
},
["[ph] Root Fire Explosion"] = {
421704,
},
["Emerald Council"] = {
421713,
421748,
},
["Amirdrassil Burns"] = {
421741,
425231,
425232,
429870,
429871,
429872,
},
["Volatile Magma Spew"] = {
421746,
421747,
421749,
},
["Analyzing Disc"] = {
421750,
},
["[DNT] Adamanthia Defeated"] = {
421751,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel Analysis"] = {
421768,
},
["Dummy Ping [DNT]"] = {
421769,
433147,
433235,
464855,
465287,
465351,
466682,
1224568,
1227141,
1246716,
1256740,
1281435,
},
["Recently Cared For"] = {
421771,
},
["[DNT] Ceremony: Create Trigger Aura"] = {
421774,
},
["Sparkle Spit"] = {
421777,
421778,
},
["With the Loa"] = {
421781,
},
["Language Earthen"] = {
421782,
},
["Frenzied Fauna"] = {
421784,
},
["Shadowflame Subjugation"] = {
421785,
424916,
425257,
},
["Safe Ground"] = {
421791,
},
["[DNT] Combat: In Combat"] = {
421804,
},
["Travel with Lukou"] = {
421812,
431852,
432568,
432642,
432643,
432829,
432830,
432831,
432835,
447265,
447457,
},
["[DNT]Defector Camp Ping Vyranoth and Buri"] = {
421813,
},
["Water Wave"] = {
421814,
},
["Overheated!"] = {
421819,
},
["Arsenal: Cosmic Weapons Cache"] = {
421823,
},
["Shrubbery"] = {
421837,
421877,
},
["Surging Bloom"] = {
421838,
},
["Uprooted Agony"] = {
421840,
424734,
425083,
430324,
},
["Enchanted Watering Can"] = {
421843,
},
["Galloping Charge"] = {
421851,
421852,
},
["[DNT] Flame Teleport"] = {
421853,
},
["Heat of Battle - Team Purple"] = {
421854,
},
["Heat of Battle - Team Gold"] = {
421855,
},
["[Test] Guardian Summon Dismiss"] = {
421856,
},
["Ignited Essence"] = {
421858,
421859,
},
["Travel to Bambala"] = {
421861,
},
["[DNT]Buri and Vyranoth End of Convo Trigger"] = {
421866,
},
["Overgrown Bubble Poppy Visual"] = {
421868,
},
["Heat of Battle - Start Mechanic"] = {
421872,
},
["\"Kol\"-to-Arms"] = {
421875,
425348,
425349,
425350,
425352,
425354,
425355,
425356,
445629,
},
["Nightmare [DNT]"] = {
421878,
},
["Cancel Cast on Rider [DNT]"] = {
421880,
},
["Crystal Spawns [DNT]"] = {
421881,
},
["Crystal Despawns [DNT]"] = {
421882,
},
["Emerald Gale"] = {
421884,
426511,
},
["Lilian guardian trigger"] = {
421885,
},
["Bubbling Springs"] = {
421888,
421893,
421897,
},
["Titan Focusing Crystal"] = {
421889,
},
["Hand Fel [DNT]"] = {
421890,
},
["Titan Block Key"] = {
421891,
},
["Titan Energy Cube"] = {
421892,
},
["Large Titan Capacitor"] = {
421894,
},
["Flaming Pestilence"] = {
421898,
421956,
421960,
421962,
425366,
425506,
427163,
427165,
429982,
},
["Travel to Zul'Gurub"] = {
421900,
},
["[DNT]Wake Furbolg"] = {
421905,
},
["Extinguishing Gust"] = {
421910,
422407,
422480,
422700,
423080,
423573,
429113,
1218321,
},
["Lingering Bubbles"] = {
421911,
427707,
461106,
},
["Overgrown Hochenblume Visual"] = {
421917,
},
["Overgrown Saxifrage Visual"] = {
421918,
},
["Overgrown Writhebark Visual"] = {
421919,
},
["Very Authentic Merithra Costume"] = {
421920,
},
["Crystal Trail [DNT]"] = {
421921,
},
["Cancel Convos [DNT]"] = {
421926,
471037,
1221792,
},
["Travel to Echo Isles"] = {
421927,
},
["Scorching Feather"] = {
421928,
421929,
424053,
424054,
424138,
},
["Scorching Plume"] = {
421930,
421939,
424052,
},
["Flaming Tree"] = {
421933,
422324,
422325,
424089,
},
["Shadowflame Orbs"] = {
421937,
430417,
},
["Condensed Shadowflame"] = {
421940,
425485,
429931,
429933,
431975,
},
["Shadowflame Orb"] = {
421942,
},
["[DNT] AdvFlyDown"] = {
421943,
},
["[DNT]Create Edge"] = {
421945,
},
["[DNT]Create Flame Walls"] = {
421946,
},
["Aiding the Accord - Dreamsurge - Quest Complete [DNT]"] = {
421947,
},
["Ping Dragon"] = {
421949,
},
["Darkflame!"] = {
421953,
425956,
425960,
426008,
},
["Flame Waves"] = {
421954,
421961,
421969,
424918,
},
["[DNT] Druid Energy Controller"] = {
421955,
},
["Summon Yvelyn"] = {
421959,
421963,
},
["[DNT] Forcecast Resolve"] = {
421964,
},
["Ride Mole Cosmetic Aura"] = {
421966,
},
["[DNT] Aura Removed"] = {
421967,
},
["Caustic Spatter"] = {
421975,
421976,
421979,
},
["Fatal Flame"] = {
421978,
},
["Capture Point Timer [DNT]"] = {
421980,
},
["Tainted Bloom"] = {
421981,
421986,
},
["Nature's Blast"] = {
421982,
421985,
422078,
},
["Focused Shadowflame"] = {
421984,
},
["[DNT] Olivia Test Scenario Aura"] = {
421988,
},
["Gift of Ursine Vengeance"] = {
421990,
434257,
},
["Kill Credit: Plushy Lasher"] = {
421991,
},
["Ursine Reprisal"] = {
421996,
},
["[DNT] Conversation Start Spell (RRN)"] = {
421997,
1270431,
1284753,
1284754,
},
["Avatar of Ash"] = {
421998,
},
["Brew Meter"] = {
421999,
},
["Memory of the Battle for Shattrath"] = {
422001,
},
["UNUSED Dummy Ping to Bunny [DNT]"] = {
422002,
},
["[DNT] Olivia Test Scenario - Join Scenario"] = {
422003,
},
["Memory of Thrall confronts Garrosh"] = {
422004,
},
["Memory of Broken Shore Finale Alliance"] = {
422005,
},
["Memory of Broken Shore Finale Horde"] = {
422006,
},
["Memory of Antorus Finale"] = {
422007,
},
["Sneakily Placing Hat"] = {
422008,
},
["[DNT] Olivia Test Scenario - Exit Scenario"] = {
422009,
},
["Memory of the Terror of Darkshore"] = {
422010,
},
["Memory of Reckoning"] = {
422011,
},
["Memory of Visions of N'Zoth"] = {
422014,
},
["Fury of Urctos"] = {
422016,
434251,
},
["Waxbeard/Mole Copy Damage Aura [DNT]"] = {
422019,
426098,
},
["Shadow-Scorched Earth"] = {
422023,
},
["Spirits of the Kaldorei"] = {
422024,
422029,
422032,
428366,
431392,
431394,
431886,
},
["Tortured Scream"] = {
422026,
},
["Transferal"] = {
422027,
427846,
431488,
},
["Demise"] = {
422030,
427645,
427646,
},
["Inner Anger"] = {
422033,
},
["Apply Aura: Carry Chest"] = {
422035,
},
["Anguished Dream Spirit"] = {
422036,
},
["Shadowflame Cleave"] = {
422039,
424791,
429753,
},
["[DNT]Finish Lethka Vyranoth RP"] = {
422041,
},
["Apply Aura: Carry (Not displayed) Chest"] = {
422047,
},
["[DNT]Night elf transform"] = {
422049,
},
["[DNT] Conversation Start Spell and Give Kill Credit(RRN)"] = {
422050,
},
["Shadow Spines"] = {
422053,
422464,
422466,
},
["Shadow Invocation"] = {
422054,
},
["Volcoross"] = {
422056,
},
["Chaosbringer"] = {
422057,
},
["[DNT] Summon Dream"] = {
422058,
},
["Teleportal Initiator"] = {
422059,
},
["Weaver's Burden"] = {
422066,
426519,
427721,
427722,
},
["Yvelyn Transform"] = {
422068,
422069,
},
["Setting Up"] = {
422072,
},
["[DNT] Aura: Block Interaction"] = {
422073,
},
["Sugarfree Firewater Sorbet"] = {
422075,
},
["Smoldering Seedling"] = {
422081,
422083,
426566,
},
["[DNT] Aura: Cancel Block Interaction"] = {
422082,
},
["Boiling Sea"] = {
422085,
422086,
},
["[DNT] Council of Dreams"] = {
422089,
422099,
422100,
},
["Violent Flora"] = {
422102,
422136,
423856,
423857,
423864,
424329,
424477,
424936,
424940,
},
["Serpent's Crucible"] = {
422104,
423759,
424102,
429278,
430358,
432363,
},
["Summon Nightmare [DNT]"] = {
422107,
},
["Haunted by Nightmare"] = {
422108,
422109,
},
["Infernopocalypse"] = {
422110,
},
["[DNT] Missile: Portal Ping"] = {
422113,
},
["Incarnation: Tree of Flame"] = {
422115,
422120,
},
["Flamesurge"] = {
422117,
470177,
},
["[DNT] Missile: Player Ping"] = {
422118,
},
["[DNT] enbiggen"] = {
422121,
},
["Cursed by Mueh'zala"] = {
422124,
},
["Path Helper"] = {
422126,
},
["[DNT] Mod Phase Shift"] = {
422127,
453045,
464644,
},
["Romuul Working [DNT]"] = {
422128,
},
["Living Serevite Visual"] = {
422129,
},
["[DNT] Spriggan Reveal"] = {
422132,
},
["Mining...?"] = {
422133,
422134,
422153,
422154,
423210,
},
["Belor'relos, the Suncaller"] = {
422141,
},
["Recruit an Elemental"] = {
422145,
422236,
},
["Solar Maelstrom"] = {
422146,
425417,
},
["Repairing The Bellows"] = {
422148,
},
["[DND] Proc Kill Summon"] = {
422149,
},
["[DNT] Private Conversation"] = {
422151,
422214,
422239,
422240,
459564,
459807,
460028,
},
["[DND] Clean Up"] = {
422155,
},
["Living Draconium Visual"] = {
422160,
},
["Depositing Ingredient"] = {
422164,
422418,
422431,
422433,
422434,
422435,
},
["[ph] Activate Lashers"] = {
422165,
425061,
},
["[DND] Player was killed proc"] = {
422166,
},
["Despawning"] = {
422168,
},
["Rgl! Rgl!"] = {
422170,
},
["Seed of Life"] = {
422173,
422184,
426389,
426393,
426394,
426399,
426441,
426517,
426536,
426696,
},
["Assistant Archaeologist Name Override [DNT]"] = {
422180,
},
["Grab Seed"] = {
422181,
422456,
426543,
},
["Overwhelmed by Responsibility!"] = {
422182,
},
["Step 3: Spawn Elites [DNT]"] = {
422186,
429290,
429292,
},
["Rain Bubble Interact [DNT]"] = {
422194,
},
["[DNT] Boss Emote - Rain Bubble"] = {
422196,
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
["Talthonei Ashwhisper"] = {
422213,
422217,
},
["Celebrant Reaction [DNT]"] = {
422223,
},
["Prop - Goggles"] = {
422224,
},
["[DNT] Movement"] = {
422225,
423832,
},
["Weapon Mold"] = {
422226,
},
["Wave of Shadowflame"] = {
422227,
422228,
422229,
},
["Crystalline Smash"] = {
422233,
},
["Kill Credit: Forging 3"] = {
422235,
},
["Kill Credit: Forging 2"] = {
422237,
},
["Kill Credit: Forging 1"] = {
422238,
},
["Chisel Chop"] = {
422241,
},
["Add Dusty Red Pellets"] = {
422248,
422252,
},
["Experimental Teleportal"] = {
422251,
422253,
},
["Add Igneous Flux"] = {
422254,
422255,
},
["Cosmetic - Holding Relic"] = {
422256,
},
["[DND] Player got a kill"] = {
422257,
},
["[DNT] Completion: Lysander Leaves"] = {
422259,
},
["[DNT] Don't Tread on Me"] = {
422262,
},
["Shadowflame Impact"] = {
422264,
},
["Cave-In"] = {
422270,
422271,
422274,
422275,
423081,
423149,
},
["Burning Roots"] = {
422276,
422320,
422321,
422322,
},
["[DNT] Repairing The Bellows Cover"] = {
422281,
},
["Hearthstone of the Flame"] = {
422284,
},
["[DNT] Area Trigger: Eligible for Conversation"] = {
422286,
},
["[DNT] Cancel Shadows Curse Visual"] = {
422292,
},
["Overload Overgrown Herb"] = {
422293,
},
["Blob Vehicle - Ride"] = {
422296,
},
["Bandolier of Twisted Blades"] = {
422297,
},
["DNT TRAINING Apply Invisible Aura"] = {
422300,
},
["Angered Dream Spirit"] = {
422301,
},
["Embed Blade"] = {
422303,
},
["Holding Orangeroot"] = {
422304,
422391,
},
["Blob Vehicle - Force Ride"] = {
422307,
},
["[DNT] Phase: In Combat Area"] = {
422313,
},
["Vial of  Moonwell Water"] = {
422314,
426003,
},
["Blazing Mushroom"] = {
422323,
423260,
423264,
424576,
424577,
424578,
424662,
},
["Erden's Guidance"] = {
422326,
423317,
},
["Lydiara's Guidance"] = {
422327,
424303,
},
["Shalasar's Guidance"] = {
422328,
424317,
},
["Clear Master Artisan Auras"] = {
422329,
},
["Erden's Glowspore Grip"] = {
422330,
},
["Igniting Spark"] = {
422331,
422332,
},
["Erden's Guidance - Remove"] = {
422335,
},
["Shalasar's Guidance - Remove"] = {
422336,
},
["Lydiara's Binding Rune"] = {
422337,
},
["Shalasar's Sophic Vellum"] = {
422338,
},
["Lydiara's Guidance - Remove"] = {
422340,
},
["[DNT] Conversation: Start 001"] = {
422341,
},
["[DNT] Conversation: Start 002"] = {
422342,
},
["[DNT] Conversation: Start 003"] = {
422343,
},
["[DNT] Conversation: Start 004"] = {
422344,
},
["[DNT] Conversation: Start 005"] = {
422345,
},
["[DNT] Conversation: Start 006"] = {
422346,
},
["Fury Storm"] = {
422352,
443725,
},
["Scorched [DNT]"] = {
422363,
422364,
},
["Dragon Lash"] = {
422365,
},
["Moon's Respite"] = {
422371,
424424,
},
["Preen"] = {
422372,
423225,
},
["Toxic Loam"] = {
422373,
424970,
},
["Faerie Dragon"] = {
422374,
},
["Faerie Blast"] = {
422375,
},
["Mark of Vyranoth"] = {
422377,
},
["Spore Dash"] = {
422379,
},
["[DNT] Fearful Shade Conversation"] = {
422383,
},
["Cancel Stealth [DNT]"] = {
422384,
},
["[DNT] Deception Shade Conversation"] = {
422385,
},
["[DNT] Guilt Shade Conversation"] = {
422386,
},
["Ashen Roots"] = {
422389,
422451,
422452,
422459,
},
["Suffocating Darkness"] = {
422393,
449217,
1286944,
1286947,
1286954,
1286955,
1286958,
1300247,
1302949,
1302951,
1303165,
1303392,
1310730,
},
["Corrupt Flame"] = {
422420,
},
["[DNT]Cancel Mark of Vyranoth"] = {
422422,
},
["Holding Wild Greens"] = {
422423,
422425,
},
["Holding Rubyscale Melon"] = {
422424,
422439,
},
["[DNT]Make Elementals Aggro"] = {
422436,
},
["Ensemble: Forsaken Champion's Attire"] = {
422437,
},
["[DNT] Channel: Read Floating Book, Subtle (Dracthyr)"] = {
422438,
},
["Branch of the Tormented Ancient"] = {
422440,
},
["Roots of the Tormented Ancient"] = {
422441,
425515,
425551,
425570,
425643,
425644,
425645,
},
["Dummy Aura - rare elite greedy gessie is active [DNT]"] = {
422442,
},
["Botanic Rampage"] = {
422443,
422444,
422445,
422448,
},
["Ashen Treant"] = {
422450,
},
["[DNT]Instant Kill adds"] = {
422455,
},
["Heart of Amirdrassil"] = {
422457,
425227,
425228,
425229,
425230,
426254,
426292,
429375,
},
["Burning Heart"] = {
422458,
1264650,
1283067,
},
["Dreamsurge Contributor"] = {
422460,
},
["[DNT] Dream Channel"] = {
422463,
},
["[DNT] Conversation: Heard Spawn Conversation"] = {
422467,
},
["[DNT] Wall of Flame"] = {
422474,
},
["Brewing Remedy"] = {
422476,
},
["Cataclysmic Signet Brand"] = {
422479,
},
["Verdant Armoredon"] = {
422486,
},
["[DNT]Instant Kill adds self"] = {
422489,
},
["[DNT] Override Display"] = {
422490,
422492,
422493,
},
["Fiery Ancient"] = {
422491,
422494,
424313,
},
["10.1.5 Secrets - Influencer - Toast - Found Clue"] = {
422506,
},
["10.1.5 Secrets - Influencer - Fireworks"] = {
422507,
},
["[DNT]Dummy Nuke"] = {
422508,
},
["Empowered Feather"] = {
422509,
422510,
424372,
425095,
425646,
427651,
428629,
},
["10.1.5 Secrets - Influencer - Fireworks Area"] = {
422511,
},
["10.1.5 Secrets - Influencer -Camera"] = {
422512,
},
["10.1.5 Secrets - Influencer - Camera Pan"] = {
422513,
},
["10.1.5 Secrets - Influencer - Camera Pan Force Cast"] = {
422514,
},
["10.1.5 Secrets - Influencer - Camera Pan2"] = {
422515,
},
["Shadowflame Devastation"] = {
422516,
422524,
422525,
422526,
429956,
432388,
432389,
},
["Pulsing Core"] = {
422517,
422523,
},
["Greater Firestorm"] = {
422518,
422519,
422520,
422522,
},
["The Great Dragons"] = {
422521,
430433,
430435,
430436,
430437,
430438,
430439,
430440,
430953,
},
["Swelling Flames"] = {
422528,
422529,
},
["Drain Light"] = {
422541,
422692,
427176,
439010,
},
["Avoidance Damage Taken % Increase"] = {
422544,
},
["[DNT] Boom"] = {
422545,
},
["Drawing"] = {
422546,
},
["Decay Field"] = {
422550,
453506,
},
["[DNT] Override Name: Warden Commander"] = {
422551,
},
["[DNT] Override Name: Warden Initiate"] = {
422552,
},
["[DNT] Override Name: Novice Darnassian Mage"] = {
422553,
},
["Ensemble: Chromatically Calibrated Holo-Gogs"] = {
422554,
},
["Sky Change [DNT]"] = {
422555,
},
["Ensemble: Chromatically Calibrated Bio-Optic Killshades"] = {
422556,
},
["Ensemble: Chromatically Calibrated Retinal Armor"] = {
422557,
},
["Push Reagent Quest"] = {
422561,
422674,
},
["Eater of the Dead"] = {
422564,
422628,
457535,
457536,
457537,
},
["Quest Launch - A Passed Torch"] = {
422569,
},
["[DNT] Scorching Slash"] = {
422576,
},
["Searing Aftermath"] = {
422577,
422578,
},
["Ensemble: Chromatically Calibrated Cranial Cannons"] = {
422579,
},
["Ensemble: Chromatically Calibrated Ectoplasmic Specs"] = {
422580,
},
["Seed of Formation"] = {
422582,
422590,
422637,
422638,
426695,
426699,
427653,
},
["Lifeforce Boost"] = {
422584,
426701,
},
["Take Notes"] = {
422585,
422586,
422587,
422591,
422593,
422670,
422671,
422672,
422787,
422788,
422789,
422790,
422791,
422792,
},
["[DNT] Conversation: Start A2/S2"] = {
422592,
},
["[DNT] Cosmetic: Lysander Idle"] = {
422599,
},
["<DNT>"] = {
422602,
463086,
463129,
463131,
463132,
463136,
463138,
463140,
463156,
463157,
463158,
463613,
464398,
466902,
467852,
468121,
468123,
471523,
1223527,
1223574,
1223672,
1224014,
1224354,
1224511,
1224561,
1225186,
1225601,
1245538,
1270924,
1271483,
1298995,
1302978,
1306863,
1306864,
1307209,
1308842,
1308847,
1309257,
1309368,
1309893,
1309895,
1309896,
},
["Lifeforce Barrier"] = {
422605,
},
["Molten Storm"] = {
422606,
422608,
},
["[DNT] Shadow Hold: Conversation 001"] = {
422618,
},
["Returned"] = {
422622,
422623,
},
["[DNT] Shadow Hold: Conversation 002"] = {
422625,
},
["[DNT] Shadow Hold: Conversation 003"] = {
422626,
},
["[DNT] Shadow Hold: Conversation 004"] = {
422627,
},
["[DNT] Shadow Hold: Conversation 005"] = {
422629,
},
["[DNT] Shadow Hold: Conversation 006"] = {
422630,
},
["Summon Cloud [DNT]"] = {
422636,
},
["Carrying the Clouds"] = {
422642,
},
["[DNT] Abandon: Interrupt Conversation"] = {
422646,
},
["Scorching Slash"] = {
422649,
},
["Tainted Rageheart"] = {
422652,
},
["More Heat"] = {
422653,
422654,
},
["Ensemble: Stormrider's Attire"] = {
422666,
},
["Push Enchanting Reagent Quest"] = {
422675,
},
["Dummy Close Spell"] = {
422676,
},
["Charge Scorched Symbiote"] = {
422677,
422678,
},
["[DNT] Override Weapon"] = {
422679,
},
["Crude Weapons"] = {
422682,
425555,
425565,
443694,
},
["Razing Flame"] = {
422685,
},
["Somnolent Mist"] = {
422686,
422687,
423773,
423775,
},
["[DNT] Prevention Aura"] = {
422688,
},
["Lava Geysers"] = {
422691,
422742,
422823,
},
["Transfer Power Orb"] = {
422695,
},
["[DNT] Beam: Nethus -> Sentinel"] = {
422697,
},
["Toss Magma"] = {
422699,
},
["Release [DNT]"] = {
422705,
},
["Cleansed Dream Spirit"] = {
422706,
425521,
426009,
},
["[DNT]Liang Test Spell 3"] = {
422712,
},
["Release Dream Spirit"] = {
422713,
},
["Magma Stomp"] = {
422717,
422720,
},
["Radial Flourish"] = {
422721,
425370,
426848,
430309,
430311,
430312,
},
["Ensemble: Thundering Stormrider's Attire"] = {
422722,
},
["Combination Attack"] = {
422734,
422735,
422745,
422782,
422801,
422804,
422808,
422814,
422816,
422817,
},
["Teleport to Scene"] = {
422736,
423053,
},
["Force Flee All Kobolds"] = {
422738,
},
["Combine Elemental Remains"] = {
422739,
},
["Power Collector - Area Trigger"] = {
422740,
},
["Instakill Rider [DNT]"] = {
422741,
},
["Powerball Collector Counter"] = {
422743,
},
["[DNT] Olivia Test Scenario - Contribution Tracker"] = {
422744,
},
["Druid Feral 10.2 Class Set 2pc"] = {
422747,
},
["Druid Feral 10.2 Class Set 4pc"] = {
422748,
},
["Shadowflame Rage"] = {
422750,
425703,
},
["Smoldering Frenzy"] = {
422751,
},
["[DNT] Olivia Test Scenario Aura - Corpse Catcher Teleport"] = {
422753,
},
["[DNT] Immunity"] = {
422761,
425063,
1240065,
1249664,
},
["Hacking Torment"] = {
422798,
430150,
430172,
},
["Slicing Torment"] = {
422799,
},
["Flaying Torment"] = {
422800,
426527,
426534,
},
["Overload Living Deposit"] = {
422809,
},
["Compiled Notes"] = {
422818,
},
["Push Shard [DNT]"] = {
422822,
},
["[DNT]Dismount"] = {
422827,
},
["Spreading Wildfire"] = {
422832,
},
["Spreading Fire [ DNT]"] = {
422833,
},
["[DNT] Target Guardian"] = {
422834,
422888,
},
["(DNT) Kill Credit - Cave Scuttler"] = {
422835,
},
["Burning Scales"] = {
422836,
423704,
423705,
},
["Apocalypse Roar"] = {
422837,
422839,
},
["Learn Legendary Recipe - Leatherworking"] = {
422838,
},
["Healthy Mushroom"] = {
422840,
},
["Barrier - Channel: Fire to Target [DNT]"] = {
422841,
},
["Mastery Mushroom"] = {
422842,
},
["Hasty  Mushroom"] = {
422843,
},
["Item Level"] = {
422844,
430470,
},
["[DNT] KC: Felflame Brazier"] = {
422845,
},
["Barrier Channel: Fire Missiles 2. [DNT]"] = {
422846,
},
["Barrier Channel: Fire Missiles [DNT]"] = {
422847,
},
["Fire Missiles [DNT]"] = {
422848,
422931,
},
["[DNT]Fire Missiles 1"] = {
422849,
},
["Death Knight Blood 10.2 Class Set 2pc"] = {
422850,
},
["Death Knight Blood 10.2 Class Set 4pc"] = {
422851,
},
["Death Knight Frost 10.2 Class Set 2pc"] = {
422852,
},
["Death Knight Frost 10.2 Class Set 4pc"] = {
422853,
424350,
},
["Death Knight Unholy 10.2 Class Set 2pc"] = {
422854,
},
["Death Knight Unholy 10.2 Class Set 4pc"] = {
422855,
},
["Demon Hunter Havoc 10.2 Class Set 2pc"] = {
422857,
},
["Pip's Emerald Friendship Badge"] = {
422858,
},
["Demon Hunter Havoc 10.2 Class Set 4pc"] = {
422859,
},
["Demon Hunter Vengeance 10.2 Class Set 2pc"] = {
422860,
},
["Demon Hunter Vengeance 10.2 Class Set 4pc"] = {
422861,
},
["Druid Balance 10.2 Class Set 2pc"] = {
422862,
},
["Druid Balance 10.2 Class Set 4pc"] = {
422863,
},
["Druid Guardian 10.2 Class Set 2pc"] = {
422864,
},
["Druid Guardian 10.2 Class Set 4pc"] = {
422865,
},
["Druid Restoration 10.2 Class Set 2pc"] = {
422866,
},
["Druid Restoration 10.2 Class Set 4pc"] = {
422867,
},
["Evoker Augmentation 10.2 Class Set 2pc"] = {
422868,
},
["Evoker Augmentation 10.2 Class Set 4pc"] = {
422869,
},
["Evoker Devastation 10.2 Class Set 2pc"] = {
422870,
},
["Evoker Devastation 10.2 Class Set 4pc"] = {
422871,
},
["Evoker Preservation 10.2 Class Set 2pc"] = {
422872,
},
["Evoker Preservation 10.2 Class Set 4pc"] = {
422873,
},
["Hunter Beast Mastery 10.2 Class Set 2pc"] = {
422874,
},
["Hunter Beast Mastery 10.2 Class Set 4pc"] = {
422875,
},
["Hunter Marksmanship 10.2 Class Set 2pc"] = {
422876,
431168,
},
["Hunter Marksmanship 10.2 Class Set 4pc"] = {
422877,
431172,
},
["Hunter Survival 10.2 Class Set 2pc"] = {
422878,
},
["Hunter Survival 10.2 Class Set 4pc"] = {
422879,
},
["Mage Arcane 10.2 Class Set 2pc"] = {
422880,
},
["Mage Arcane 10.2 Class Set 4pc"] = {
422881,
},
["Mage Fire 10.2 Class Set 2pc"] = {
422882,
},
["Mage Fire 10.2 Class Set 4pc"] = {
422883,
424289,
},
["Mage Frost 10.2 Class Set 2pc"] = {
422884,
},
["Mage Frost 10.2 Class Set 4pc"] = {
422885,
},
["Monk Brewmaster 10.2 Class Set 2pc"] = {
422886,
},
["Monk Brewmaster 10.2 Class Set 4pc"] = {
422887,
},
["Monk Mistweaver 10.2 Class Set 2pc"] = {
422889,
},
["Monk Mistweaver 10.2 Class Set 4pc"] = {
422890,
},
["Monk Windwalker 10.2 Class Set 2pc"] = {
422891,
},
["Monk Windwalker 10.2 Class Set 4pc"] = {
422892,
},
["Paladin Holy 10.2 Class Set 2pc"] = {
422893,
},
["Paladin Holy 10.2 Class Set 4pc"] = {
422894,
},
["Paladin Protection 10.2 Class Set 2pc"] = {
422895,
},
["Paladin Protection 10.2 Class Set 4pc"] = {
422896,
},
["Priest Discipline 10.2 Class Set 2pc"] = {
422899,
},
["Priest Discipline 10.2 Class Set 4pc"] = {
422900,
},
["Priest Holy 10.2 Class Set 2pc"] = {
422901,
},
["Priest Holy 10.2 Class Set 4pc"] = {
422902,
},
["Priest Shadow 10.2 Class Set 2pc"] = {
422903,
},
["Priest Shadow 10.2 Class Set 4pc"] = {
422904,
},
["Rogue Assassination 10.2 Class Set 2pc"] = {
422905,
},
["Rogue Assassination 10.2 Class Set 4pc"] = {
422906,
},
["Rogue Outlaw 10.2 Class Set 2pc"] = {
422907,
},
["Rogue Outlaw 10.2 Class Set 4pc"] = {
422908,
},
["Rogue Subtlety 10.2 Class Set 4pc"] = {
422909,
},
["Rogue Subtlety 10.2 Class Set 2pc"] = {
422910,
},
["Shaman Elemental 10.2 Class Set 2pc"] = {
422911,
},
["Shaman Elemental 10.2 Class Set 4pc"] = {
422912,
},
["Shaman Enhancement 10.2 Class Set 2pc"] = {
422913,
},
["Shaman Enhancement 10.2 Class Set 4pc"] = {
422914,
},
["Shaman Restoration 10.2 Class Set 2pc"] = {
422915,
},
["Shaman Restoration 10.2 Class Set 4pc"] = {
422916,
},
["Warlock Affliction 10.2 Class Set 2pc"] = {
422917,
},
["Warlock Affliction 10.2 Class Set 4pc"] = {
422918,
},
["Warlock Demonology 10.2 Class Set 2pc"] = {
422919,
},
["Warlock Demonology 10.2 Class Set 4pc"] = {
422920,
},
["Warlock Destruction 10.2 Class Set 2pc"] = {
422921,
},
["Warlock Destruction 10.2 Class Set 4pc"] = {
422922,
},
["Warrior Arms 10.2 Class Set 2pc"] = {
422923,
},
["Warrior Arms 10.2 Class Set 4pc"] = {
422924,
},
["Warrior Fury 10.2 Class Set 2pc"] = {
422925,
},
["Warrior Fury 10.2 Class Set 4pc"] = {
422926,
},
["Warrior Protection 10.2 Class Set 2pc"] = {
422927,
},
["Warrior Protection 10.2 Class Set 4pc"] = {
422928,
},
["Blazing Groves"] = {
422929,
423722,
423728,
423824,
424090,
424091,
424092,
424302,
},
["[DNT]Fire Missiles 3"] = {
422930,
},
["[DNT] Fire Missiles 2"] = {
422933,
},
["Warm Blanket Particles"] = {
422934,
},
["Eternal Firestorm"] = {
422935,
423706,
423707,
423708,
423751,
425524,
425525,
429782,
432420,
},
["Kill Credit: Orb"] = {
422936,
422967,
},
["Teleport to Tyrhold"] = {
422937,
},
["Gathered"] = {
422938,
},
["Reset Forge"] = {
422942,
},
["Seeds of Amirdrassil"] = {
422944,
430427,
},
["Surge Countdown Timer [DNT]"] = {
422947,
},
["Barrier Channel: Flame Thrower [DNT]"] = {
422951,
},
["Nymue's Unraveling Spindle"] = {
422953,
422956,
427072,
},
["DNT TRAINING Apply Aura"] = {
422958,
},
["Baron Braunpyke Energize"] = {
422963,
},
["Rune of Frequency"] = {
422968,
},
["Vindictive Wrath"] = {
422969,
},
["[DNT]Ping Buri and Suzska Fly"] = {
422971,
},
["Frozenheart's Wrath - 1 [DNT]"] = {
422973,
},
["Frozenheart's Wrath - 3 [DNT]"] = {
422974,
},
["Study Buddy"] = {
422975,
},
["[DNT] Smolderon Power Bar Color"] = {
422977,
},
["Arcane Overflow"] = {
422979,
422980,
422981,
1231408,
1231469,
1253597,
1253648,
},
["Frozenheart's Wrath - 2 [DNT]"] = {
422984,
},
["Ready Check"] = {
422985,
422987,
},
["Orb of Rathmus"] = {
422986,
},
["Frozenheart's Wrath"] = {
422988,
},
["[DNT] Minor Find: Instigator Aura"] = {
422989,
},
["[DNT] Quest: Nethus Defeated"] = {
422990,
},
["Retrieve"] = {
422993,
},
["Soul Bond"] = {
422994,
},
["[DNT] Creature Actions: Invisibility Trigger"] = {
422995,
},
["Shout>Laugh [DNT]"] = {
423006,
},
["Shout>Shout [DNT]"] = {
423007,
},
["Conversation Aura: Talk/Laugh/Shout [DNT]"] = {
423009,
},
["Castigator's Shield"] = {
423015,
444731,
444732,
446645,
446649,
},
["Castigator's Detonation"] = {
423018,
423019,
},
["Successful Superbloom"] = {
423020,
},
["Ashes of the Embersoul"] = {
423021,
426906,
426911,
427958,
},
["Menu Epic N"] = {
423022,
},
["Menu Rare N"] = {
423023,
},
["Menu Common N"] = {
423024,
},
["Menu Epic O"] = {
423025,
},
["Menu Rare O"] = {
423026,
},
["Menu Common O"] = {
423027,
},
["Dream Seed"] = {
423029,
429182,
429183,
},
["Menu Epic P"] = {
423030,
},
["Menu Rare P"] = {
423031,
},
["Menu Common P"] = {
423032,
},
["Spellfire Confluence"] = {
423033,
423035,
423038,
423040,
423041,
423042,
423044,
423045,
423059,
423084,
423085,
},
["Keeper's Gaze"] = {
423034,
},
["[DNT] Minibloom"] = {
423043,
431270,
},
["Conjure Felflame"] = {
423048,
},
["Felflame Infusion"] = {
423049,
},
["Path of Blood"] = {
423054,
},
["[DNT]Barrier Magic Fly Ping"] = {
423056,
},
["[DNT] Area Trigger: Spell Visual"] = {
423057,
423600,
435014,
},
["Heal Barrier"] = {
423058,
},
["[DNT] Shaking Pineshrew"] = {
423060,
},
["Shaking Pineshrew"] = {
423061,
},
["Hammer of Purity"] = {
423062,
423072,
423076,
423121,
446587,
446598,
458280,
458281,
458283,
458284,
},
["Passenger Aura [DNT]"] = {
423065,
425015,
426356,
438990,
440416,
443948,
448077,
453290,
457041,
459832,
460639,
461249,
1255186,
},
["Ensemble: Raiment of Amirdrassil"] = {
423067,
},
["Corrupting Felflame"] = {
423073,
},
["Shimmering Crystal"] = {
423074,
446749,
},
["Steal Power"] = {
423077,
},
["Dummy Aura for imbuement [DNT]"] = {
423083,
},
["[DNT] - Area Trigger Spell - Obstacle Effect - Stand"] = {
423090,
},
["Target Mole Target"] = {
423095,
423096,
},
["10.1.5 Secrets - Influencer - Lightning Thief Spawn in"] = {
423098,
},
["Enkindling Inferno"] = {
423099,
423109,
423582,
423627,
423745,
429106,
443812,
443969,
1218308,
},
["Wildfire Burst"] = {
423102,
423104,
423105,
423125,
},
["Vicious Swing"] = {
423108,
423110,
},
["Cataclysm Jaws"] = {
423117,
423118,
423119,
424156,
424159,
},
["Augury of the Primal Flame"] = {
423124,
},
["Merithra"] = {
423126,
431679,
},
["[DNT] RP: Cancel Summon"] = {
423137,
423138,
423139,
},
["Periodic Check for Playmate"] = {
423141,
},
["Null Upheaval"] = {
423145,
423305,
423356,
428126,
440207,
457972,
},
["Phase Change"] = {
423146,
},
["Hide N Cancel"] = {
423153,
},
["Lockout N"] = {
423154,
},
["Lock"] = {
423155,
423275,
423276,
423289,
423290,
423291,
423292,
423293,
423295,
423296,
},
["Power Diverted"] = {
423156,
423162,
423163,
423165,
},
["Celebrant Reaction - Warning [DNT]"] = {
423167,
},
["Cancel: Sprucecrown Walking Auras [DNT]"] = {
423169,
},
["Walking Auras"] = {
423170,
},
["Beckon Thief"] = {
423171,
},
["Lightning Thief - Area Trigger and Aura"] = {
423172,
},
["Gathered Herbs"] = {
423173,
423182,
423183,
423184,
},
["Powerball Fumble"] = {
423180,
},
["Playmate Aura"] = {
423181,
},
["Search for Beckoner"] = {
423185,
},
["Cleanup N"] = {
423188,
432383,
432384,
},
["Cleanup O"] = {
423189,
432387,
},
["Cleanup P"] = {
423190,
432385,
},
["Void Dispersed"] = {
423196,
},
["Dispering Void"] = {
423197,
423221,
423230,
},
["Fortified Shell"] = {
423200,
423228,
426181,
426215,
426251,
429976,
439600,
445409,
452837,
452840,
},
["Auto-Adjuster Highlight - 2. Highlighting [DNT]"] = {
423201,
},
["[DNT] Seeker Mode Highlight"] = {
423202,
},
["Gerithus channel - post imbuement [DNT]"] = {
423203,
},
["Cancel Auto-Adjuster Highlight [DNT]"] = {
423204,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Seeker Mode Highlight"] = {
423205,
},
["[DNT] Remove Goggles Highlight"] = {
423206,
},
["[DNT] 10.2.5 AA - Dowsing - Tutorial - Q0 - Cancel Remove Goggles Highlight"] = {
423207,
},
["Gathered Ore"] = {
423209,
},
["Furious Bloodthirst"] = {
423211,
},
["Lockout O"] = {
423215,
},
["Hide O Cancel"] = {
423216,
},
["(DNT) Power Orb (generic)"] = {
423219,
},
["Lockout P"] = {
423223,
},
["Hide P Cancel"] = {
423224,
},
["Contribute N"] = {
423229,
423232,
423233,
},
["[DEBUG] Duck Polymorph"] = {
423231,
},
["Verdant Dreambreaker"] = {
423234,
423250,
428764,
428769,
430379,
430381,
430382,
430384,
},
["[DNT] Trigger Every Curse"] = {
423235,
},
["[DNT] Remove Every Curse"] = {
423236,
},
["Observation Mode Highlight [DNT]"] = {
423238,
},
["Cancel Observation Mode Highlight [DNT]"] = {
423239,
},
["Shattered Shell"] = {
423246,
438773,
},
["[DNT] Cancel All Harmful Auras"] = {
423247,
},
["Transfer Massive Power Orb"] = {
423248,
},
["Massive Power Orb"] = {
423249,
},
["Flaming Germination"] = {
423265,
423266,
423270,
427928,
},
["Seething Blaze"] = {
423267,
423268,
423269,
423286,
423287,
},
["Torch Aura (coming out of combat)"] = {
423271,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny"] = {
423273,
},
["Fiery Bloom"] = {
423294,
},
["10.1.5 Secrets - Influencer - Fireworks Bunny Area"] = {
423297,
},
["Bear Spirit Guardian"] = {
423306,
423315,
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
["Learn Legendary Recipe - Inscription"] = {
423313,
},
["Learn Legendary Recipe - Enchanting"] = {
423314,
},
["Lingering Aura"] = {
423320,
},
["Khaz Algar Alchemy"] = {
423321,
423322,
},
["10.1.5 Secrets - Influencer -Firework Area Trigger  Bunny - pn"] = {
423325,
},
["The War Within Scaling Aura"] = {
423329,
1221149,
},
["Instant Shield [DNT]"] = {
423331,
},
["Khaz Algar Blacksmithing"] = {
423332,
423344,
},
["Khaz Algar Cooking"] = {
423333,
423345,
},
["Khaz Algar Enchanting"] = {
423334,
423346,
},
["Khaz Algar Engineering"] = {
423335,
423347,
},
["Khaz Algar Fishing"] = {
423336,
423348,
},
["Khaz Algar Inscription"] = {
423338,
423350,
},
["Khaz Algar Jewelcrafting"] = {
423339,
423351,
},
["Khaz Algar Leatherworking"] = {
423340,
423352,
},
["Khaz Algar Mining"] = {
423341,
423353,
},
["Khaz Algar Skinning"] = {
423342,
423354,
},
["Khaz Algar Tailoring"] = {
423343,
423355,
},
["Khaz Algar Herbalism"] = {
423349,
},
["Time-Stuck Cosmetic Effect"] = {
423358,
},
["Despawn Clones and Cancel Conversations"] = {
423372,
428395,
440741,
458805,
467129,
1314579,
},
["Throw Dynamite!"] = {
423374,
423384,
},
["Holy Reverberation"] = {
423377,
423379,
},
["Dispersal Crystal"] = {
423385,
},
["[DNT]Cancel Heal Barrier Aura"] = {
423388,
},
["Overload Empowered Deposit"] = {
423394,
},
["Overload Empowered Herb"] = {
423395,
},
["Molten Frenzy"] = {
423396,
423397,
},
["[DNT] Area Trigger Warning"] = {
423398,
},
["Dispersion Crystal Looted"] = {
423404,
},
["[DNT] Inflorescence (Melee Denial)"] = {
423405,
},
["Tidal Blaze"] = {
423407,
423476,
423494,
423897,
423898,
423899,
423900,
},
["Orb Restored"] = {
423408,
},
["Envelope"] = {
423412,
},
["Burning Whirlwind"] = {
423417,
423423,
},
["Blossom of Amirdrassil"] = {
423418,
426678,
426718,
426726,
429204,
},
["Enigmamental"] = {
423425,
},
["[DNT] Despawn Player Clones"] = {
423426,
},
["[DNT] Despawn Area Triggers"] = {
423430,
435579,
},
["Chi Harmony"] = {
423439,
423458,
448392,
448554,
448555,
457013,
457110,
},
["Soothing Slumber"] = {
423469,
},
["Burning Transformation"] = {
423473,
423559,
424256,
429335,
},
["Wicklighter Bolt"] = {
423479,
425674,
428043,
441035,
},
["Roasted Ram"] = {
423483,
},
["Concord Observatory - Attune Scene [DNT]"] = {
423486,
},
["Concord Observatory - Attune Scene COMPLETE [DNT]"] = {
423487,
},
["Burn Wave"] = {
423491,
},
["[DNT] Horseman Skybox"] = {
423493,
},
["Waxy Wallop"] = {
423498,
},
["Eadweard's Notes"] = {
423499,
},
["Wild Wallop"] = {
423501,
427955,
},
["[DNT] Relic Liftoff"] = {
423502,
},
["Final Combustion"] = {
423503,
},
["Black and Red Armored Algarian Stormrider"] = {
423504,
},
["[DNT]Vyranoth Ping Cinder Summit"] = {
423505,
},
["Gold and Blue Armored Algarian Stormrider"] = {
423506,
},
["Silver and Yellow Armored Algarian Stormrider"] = {
423507,
},
["Bronze and Purple Armored Algarian Stormrider"] = {
423508,
},
["Sacred Reverence"] = {
423510,
427810,
},
["Burning Fallout"] = {
423511,
423512,
423514,
430416,
},
["Honorary Historian Announcement"] = {
423513,
},
["[DNT] Iskaara Tuskar Spirit - Chef Aura"] = {
423515,
},
["Burning Fuse"] = {
423517,
},
["Lifting Big Snaggleclaw"] = {
423518,
},
["Agony Swipe"] = {
423523,
},
["Buoyed by Rain"] = {
423525,
},
["[DNT] Award Kill Credit Periodic"] = {
423526,
},
["Anguished Unmending"] = {
423529,
},
["Tormented Wail"] = {
423531,
},
["Faint Whispers of Dreaming"] = {
423532,
},
["Elementally Empowered!"] = {
423533,
},
["[DNT] Spawn Sentinel Ghost"] = {
423535,
},
["Tangible Whispers of Dreaming"] = {
423537,
},
["Unstable Crash"] = {
423538,
429907,
443838,
},
["DNT Blob Vehicle - Riding"] = {
423540,
},
["Whimsical Gust"] = {
423548,
423551,
},
["PvP Slow Up Jump"] = {
423554,
424642,
},
["[DNT]Ping Vyranoth and Protos to Fly Away - Final"] = {
423555,
},
["Unstable Fragments"] = {
423557,
443405,
},
["[DNT] 10.2.5 AA - Traitor's Rest - Cancel RUNE Analysis"] = {
423563,
},
["[DNT] Heal Flower Visual"] = {
423565,
},
["Shadowy Cloak"] = {
423566,
},
["Blocker Trigger"] = {
423567,
},
["Demonic Frenzy"] = {
423576,
1294770,
1294774,
},
["Leave Tracks"] = {
423578,
423581,
},
["Doom Brand"] = {
423583,
423584,
427216,
},
["Doomfiend"] = {
423585,
},
["Echoes of Wrath"] = {
423590,
},
["[DNT] Abandon Quest: Teleport to Top of Shadow Hold"] = {
423594,
},
["[DNT] Area Trigger: Maiev Point At Me"] = {
423595,
423681,
},
["[DNT] Guardian: Teleport to Demon Creator"] = {
423597,
},
["Blazing Seed"] = {
423598,
423720,
},
["[DNT] Seed of Amirdrassil - Pickup Trigger"] = {
423599,
},
["Seed of Amirdrassil"] = {
423601,
423700,
423702,
423709,
429858,
429861,
429862,
430293,
},
["[DNT] Teleport: Back to Safety"] = {
423603,
423604,
},
["End of Run"] = {
423609,
},
["Carrying Soup"] = {
423616,
},
["Fel Bolt Explosion"] = {
423619,
},
["Summon Fel Bolt"] = {
423620,
},
["Distributing Soup"] = {
423622,
424586,
424591,
},
["Dragonrider Energy Bar Widget"] = {
423624,
},
["[DNT/UNUSED] Kill Credit"] = {
423625,
},
["Summon Firehawk Strafe [DNT]"] = {
423630,
},
["Unstable Water Walking Potion"] = {
423637,
472467,
472470,
},
["Festive Pepe"] = {
423638,
423641,
423674,
423698,
},
["Cosmetic Aura: Denizens 1 [DNT]"] = {
423644,
},
["Graceful Guile"] = {
423647,
},
["Explosive Ejection"] = {
423648,
423650,
423651,
},
["Radiant Remnant"] = {
423652,
430843,
431966,
433279,
},
["Emerald Frenzied"] = {
423657,
},
["Ping Flamethrower Target [DNT]"] = {
423658,
},
["Greatly Emerald Frenzied"] = {
423659,
},
["Massively Emerald Frenzied"] = {
423660,
},
["Stillshroud"] = {
423662,
},
["Smashing Impact"] = {
423663,
},
["Ignore"] = {
423666,
427355,
436736,
465239,
},
["[DNT] Area Trigger: Controller Spell"] = {
423667,
1226223,
1226224,
},
["On Fire [DNT]"] = {
423671,
},
["Minor Finds - Artifact Transformation Controller [DNT]"] = {
423672,
},
["Minor Finds - Kill Credit Controller [DNT]"] = {
423673,
},
["[DNT] Reveal Hr'qoth"] = {
423675,
},
["Dispersion Crystal"] = {
423680,
},
["Featherfoot"] = {
423683,
},
["[DNT] Local Event"] = {
423684,
},
["Worn Out"] = {
423695,
},
["[DNT] AHHHH"] = {
423696,
},
["Dream Burden"] = {
423697,
425323,
},
["Blossoming Torment"] = {
423699,
428628,
},
["Superior Mixture"] = {
423701,
},
["Crackshot"] = {
423703,
424254,
},
["Searing Sparks"] = {
423711,
423712,
423713,
423715,
426150,
},
["Rocky Punch"] = {
423718,
},
["Half-remembered Dreamsurge"] = {
423721,
},
["Light Maintain Aura - Kyron Warstone"] = {
423723,
},
["Light Trigger - Lamplighter"] = {
423724,
},
["Death's Torment"] = {
423726,
423760,
1240364,
},
["Doom Bolt Volley"] = {
423734,
1251989,
},
["Blessing of Athianne"] = {
423735,
423742,
423744,
},
["Forging Axe"] = {
423736,
},
["[DNT]Barrier Primalist Random Fire Missiles"] = {
423740,
},
["Spawn Spell - Artifact Bunny 1[DNT]"] = {
423743,
427027,
427194,
},
["Create Thornspeaker Dagger"] = {
423747,
423748,
423749,
},
["Proximity Discovery - Highlight Aura [DNT]"] = {
423750,
},
["[DNT] Discovered 50%"] = {
423752,
},
["Dispersal Blast"] = {
423753,
423768,
},
["[DNT] Discovered 33%"] = {
423756,
},
["Surge Catcher"] = {
423764,
},
["Umbrafire Kindling"] = {
423765,
},
["Fracturing Blows"] = {
423766,
},
["Phase Shift Normal"] = {
423770,
},
["Just Die"] = {
423777,
},
["Portable Party Platter Desserts (DNT)"] = {
423780,
},
["[DNT] Arena Phase Shift Normal"] = {
423782,
},
["[DNT]Suzska Water Missile to Random Target"] = {
423791,
},
["Tyr's Favor"] = {
423792,
},
["[DNT]Periodic Trigger - Suzska Water Missiles"] = {
423794,
},
["Party Essentials"] = {
423797,
},
["[DNT]Buri Wind Missile to Random Target"] = {
423799,
},
["[DNT]Periodic Trigger - Buri Wind Missiles"] = {
423800,
},
["Summon Stag"] = {
423806,
},
["[DNT]Center Visual"] = {
423810,
},
["Web Break"] = {
423816,
440399,
440426,
460426,
},
["Cosmetic - WAGuard03 Breakable"] = {
423818,
},
["Crawling Char Roots"] = {
423820,
423822,
},
["Khadgar's Mass Prismatic Barrier"] = {
423821,
},
["[DNT] Nightmare"] = {
423823,
},
["Khadgar's Itchy Polymorph"] = {
423831,
},
["Storm's Vengeance"] = {
423839,
424371,
442345,
442355,
442456,
460190,
460194,
463423,
464271,
},
["Binding Roots of the Archdruid"] = {
423840,
},
["Verdant Rend"] = {
423842,
429798,
},
["[DNT] Nymue RP Approach"] = {
423855,
},
["Jump Dash Keybound Override"] = {
423859,
},
["Knowledge of Timeways"] = {
423860,
471543,
1229052,
1258529,
1269517,
},
["Mastery of Timeways"] = {
423861,
471544,
1229050,
1258528,
1269518,
},
["Friendsurge Defenders"] = {
423865,
},
["Set Health 80%, No Regen - Self [DNT]"] = {
423866,
},
["Blossoming Dreamstag"] = {
423871,
},
["Cleanup After Cutscene TTT [DNT]"] = {
423872,
},
["Suntouched Dreamstag"] = {
423873,
},
["Summon Spring's Keeper"] = {
423875,
},
["Summon Winter's Stand"] = {
423876,
},
["Rekindled Dreamstag"] = {
423877,
},
["Mark of Q'onzu"] = {
423878,
423895,
},
["Infectious Whirl"] = {
423879,
},
["Spring's Keeper"] = {
423880,
423881,
},
["Overload Test Deposit"] = {
423882,
},
["You Are Getting Sleepy..."] = {
423887,
423889,
431391,
},
["Lunar Dreamstag"] = {
423891,
},
["[DNT] Gotcha!"] = {
423892,
423922,
},
["Small Light"] = {
423901,
},
["Winter's Stand"] = {
423902,
423903,
},
["Dancing Dream Blossoms"] = {
423905,
423906,
},
["_QID76398 Accept Spell [DNT]"] = {
423913,
},
["Cancel Maintain Summon [DNT]"] = {
423914,
425163,
428801,
444465,
},
["Gotcha!"] = {
423918,
454821,
454830,
},
["Moragh's Favorite Rock"] = {
423920,
423932,
},
["Ori's Verdant Feather"] = {
423921,
424141,
},
["Fang of the Frenzied Nightclaw"] = {
423923,
423925,
},
["Rune of the Umbramane"] = {
423926,
424173,
424175,
424177,
},
["Pinch of Dream Magic"] = {
423927,
},
["Both _QID76389/76398 Complete [DNT]"] = {
423928,
},
["_QID76398 Complete Spell [DNT]"] = {
423929,
},
["Wax pool"] = {
423931,
423934,
},
["10.2.0 [VCO] Frozen Area Decal - IGC"] = {
423938,
},
["Weaver's Glue"] = {
423940,
},
["Poison Lash"] = {
423941,
},
["Big Leap (Front, Large, Other)"] = {
423943,
},
["Big Leap (Front, Large, Area)"] = {
423944,
},
["[DNT] Remove Auras"] = {
423946,
},
["Share Tattered Dreamleaf"] = {
423947,
},
["[DNT] Deputize Player - Leatherworking"] = {
423948,
423962,
},
["Ride Firework"] = {
423949,
423955,
424049,
},
["Big Leap (Front, Straight)"] = {
423950,
},
["Misfire!"] = {
423951,
},
["Big Leap (Front, Misfire)"] = {
423952,
},
["[DNT] Deputize Player - Enchanting"] = {
423961,
423977,
},
["Twilight Hermit"] = {
423963,
},
["Kill Credit for Gnarlroot [DNT]"] = {
423964,
},
["Tattered Dreamleaf"] = {
423965,
},
["Cosmetic - Void Lightning"] = {
423968,
423969,
},
["<DNT> Hat"] = {
423970,
423971,
},
["Shadowbound"] = {
423972,
424931,
424946,
424947,
429906,
},
["Taut Shadowbinding"] = {
423973,
423974,
424812,
424830,
424832,
424843,
424844,
},
["Roaring Shadowflame"] = {
423975,
},
["Share Shalasar's Notes"] = {
423976,
},
["Study Buddy: Radiant Fleck of Ash"] = {
423978,
},
["Cleanup Q"] = {
423984,
432386,
},
["Lockout Q"] = {
423987,
},
["Hide Q Cancel"] = {
423988,
},
["Menu Epic Q"] = {
423989,
},
["Menu Rare Q"] = {
423990,
},
["Menu Common Q"] = {
423991,
},
["Blast Charge"] = {
423992,
},
["Dream Exhaust"] = {
423993,
423994,
428480,
428481,
},
["[DNT] Infectious Whirl, Other"] = {
423996,
},
["Contribute Q"] = {
423998,
424001,
},
["[DNT] Hide"] = {
423999,
},
["Sporogenesis"] = {
424002,
424003,
424773,
},
["Runebound Firelord"] = {
424009,
},
["Channel: Herbalism Loop Cosmetic [DNT]"] = {
424014,
},
["Near a Racing Ring"] = {
424018,
},
["Flame-Nature Channeling"] = {
424020,
},
["Chilling Celebration Banner"] = {
424022,
424023,
},
["Symbiotic Glowspore Grip"] = {
424024,
425065,
425077,
427446,
429135,
},
["[DNT] Sparkle Ring Visual"] = {
424025,
},
["Mount Manager"] = {
424026,
},
["Flight Mounted Tracking State"] = {
424027,
},
["Ageless Dreamseed"] = {
424029,
424031,
424042,
},
["Throw Power Orb"] = {
424032,
},
["Throw Massive Power Orb"] = {
424033,
},
["<DNT> Health"] = {
424038,
424040,
},
["Underhanded Upper Hand"] = {
424044,
},
["Fire Beam Channel"] = {
424046,
427970,
427988,
},
["[DNT] Poly Lockout"] = {
424048,
},
["String of Delicacies"] = {
424051,
},
["Somnowl's Shroud"] = {
424056,
424408,
},
["Boundless Moonlight"] = {
424058,
425206,
425217,
425219,
428682,
},
["[DNT]Area Trigger Visuals - Green Column of Light"] = {
424059,
},
["Underhanded Upper Hand (SnD)"] = {
424066,
},
["Menu Tutorial"] = {
424068,
424098,
424099,
},
["Fystia's Fiery Kris"] = {
424073,
424075,
},
["Flame-Scarred"] = {
424074,
},
["Underhanded Upper Hand (Blade Flurry)"] = {
424080,
},
["Underhanded Upper Hand (Adrenaline Rush)"] = {
424081,
},
["Mimiron's Jumpjets"] = {
424082,
},
["Jumpjet Fusion"] = {
424084,
},
["DNT Mimiron's Booster Part"] = {
424085,
},
["Big Slam"] = {
424086,
1307116,
},
["Points% Health"] = {
424088,
},
["DNT Lightning Thief Despawn Visual"] = {
424093,
},
["Detect Enemies"] = {
424096,
},
["Ensemble: Temporal Burdens"] = {
424097,
},
["Relief from Darkness"] = {
424100,
},
["10.1.5 Secrets - Toast - Found Clue"] = {
424103,
424232,
},
["Accelerated Vigor Regen"] = {
424104,
},
["Root of Fire"] = {
424105,
424107,
},
["Location Marker Visibility Aura [DNT]"] = {
424109,
},
["The Eternal Moon"] = {
424113,
},
["Cancel Location Marker Visibility Aura [DNT]"] = {
424114,
},
["[DNT] Rooted"] = {
424116,
424121,
},
["No Enemies Remaining"] = {
424117,
},
["Nexus Point - BLUE ARROW and HEXAGON Marker [DNT]"] = {
424119,
},
["Summon Light Zombie"] = {
424122,
425021,
},
["Memory of Ursoc"] = {
424123,
424125,
424273,
424475,
},
["Path of the Tidehunter"] = {
424142,
},
["WoW Remix: Mists of Pandaria"] = {
424143,
},
["Fyrakk Pronouncements"] = {
424150,
},
["Path of Ancient Horrors"] = {
424153,
},
["Emerald Trance"] = {
424155,
424402,
},
["Memory of L'ghorek"] = {
424157,
424158,
424231,
},
["Quick Strikes"] = {
424161,
},
["Path of the Nightmare Lord"] = {
424163,
},
["Chilling Rage"] = {
424165,
},
["Earthen Mine Cart Ride"] = {
424166,
424383,
},
["Path of Heart's Bane"] = {
424167,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 1 [DNT]"] = {
424171,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 1 [DNT]"] = {
424172,
},
["Storm Eruption"] = {
424174,
},
["Ancient Crash"] = {
424176,
},
["Path of the Golden Tomb"] = {
424187,
},
["Restraining Ancient - Right Hand [DNT]"] = {
424188,
1286051,
},
["Path of Twisted Time"] = {
424197,
},
["NOODLING NOT FINAL - Summon Artifact Bunny 2 [DNT]"] = {
424200,
},
["NOODLING NOT FINAL - Maintain Artifact Bunny 2 [DNT]"] = {
424204,
},
["NOODLING NOT FINAL - Summon Monster Bunny 1 [DNT]"] = {
424206,
},
["NOODLING NOT FINAL - Maintain Monster Bunny 1 [DNT]"] = {
424207,
},
["Spear of the Wilds"] = {
424213,
424214,
},
["L'ghorek's Blessing"] = {
424215,
424216,
},
["Combusting Rage"] = {
424218,
424221,
424222,
},
["Apply Fruit Juice"] = {
424219,
},
["Shadowflame Barrier"] = {
424224,
424226,
},
["Pinch of Dream Magic: Dreamstag"] = {
424228,
},
["Bad Image"] = {
424229,
},
["Right Image"] = {
424230,
},
["Cauterized Explosion"] = {
424233,
424255,
},
["Ensemble: Temporal Burdens (B)"] = {
424247,
},
["Set Keystone Map: Throne of the Tides"] = {
424249,
},
["[DNT] Trigger Despawn - Cultist and Self"] = {
424257,
},
["Shadowflame Corpse Fire [DNT]"] = {
424262,
},
["Restraining Ancient - Left Hand [DNT]"] = {
424263,
1286049,
},
["Restraining Ancient - Chest Back [DNT]"] = {
424264,
1286047,
},
["Restraining Ancient - Chest Front [DNT]"] = {
424265,
1286048,
},
["Restraining Ancient - Breath [DNT]"] = {
424266,
1286046,
},
["Restraining Ancient - Mammoth [DNT]"] = {
424267,
1286045,
},
["[DEBUG] Noxious Blossoms"] = {
424268,
},
["Pinch of Dream Magic: Runebear"] = {
424272,
},
["Pinch of Dream Magic: Ferntalon"] = {
424274,
},
["Pinch of Dream Magic: Dreamsaber"] = {
424275,
},
["Pinch of Dream Magic: Dreamtalon"] = {
424276,
},
["Free Fall"] = {
424277,
},
["PvP Rune Feather Visual (New)"] = {
424279,
},
["Dreamtalon Rescue"] = {
424281,
},
["[DNT] Summon Sabertooth"] = {
424282,
},
["Searing Rage"] = {
424285,
},
["[DNT] Ballista Handles"] = {
424286,
},
["Forethought"] = {
424293,
},
["Push the Ballista"] = {
424294,
},
["[DNT] Push the Ballista - +1 Stack"] = {
424295,
},
["[DNT] Push the Ballista - -1 Stack"] = {
424296,
},
["Henri's Warm Coat"] = {
424297,
424316,
},
["[DNT] Eject Player"] = {
424298,
},
["[DNT] Plant Poems - Set 1 - Random"] = {
424300,
},
["[DNT] Client Scene: Dracthyr Reconciliations Capper"] = {
424304,
},
["[DNT] Opening"] = {
424305,
427979,
427982,
},
["[DNT] Ancient Freed"] = {
424306,
},
["Despawn Cleanup [DNT]"] = {
424311,
426907,
},
["Friendly Fire Protection Aura [DNT]"] = {
424312,
},
["Hungering Shadowflame"] = {
424320,
424324,
},
["Explosive Flame"] = {
424322,
426770,
426773,
426779,
469604,
},
["Fate Weaver"] = {
424325,
443374,
443568,
1219422,
1240695,
},
["Throw Wax [DNT]"] = {
424330,
},
["Arcane Artillery"] = {
424331,
424624,
},
["Consecrating Light [DNT]"] = {
424332,
},
["Rusty Mine Cart"] = {
424333,
424335,
},
["Arcane Battery"] = {
424334,
1218253,
1218256,
},
["Kill Credit for Elderbranch [DNT]"] = {
424337,
},
["Sack of Talontreats"] = {
424341,
},
["Kill Credit for Cloudsong [DNT]"] = {
424349,
},
["[DNT] Freeze Thomas Guardian"] = {
424351,
},
["Dreadfire Barrage"] = {
424352,
424355,
424366,
426106,
426108,
},
["[DNT] Clear Warden Aura"] = {
424356,
},
["[DNT] Spawn Area Trigger"] = {
424360,
441639,
456069,
},
["Kill Credit for Shadebough [DNT]"] = {
424365,
},
["BattleRoar>Cower [DNT]"] = {
424374,
},
["Sparring Aura: BattleRoar [DNT]"] = {
424375,
},
["Freezing Flow"] = {
424379,
424384,
},
["Unbound Order"] = {
424385,
424388,
},
["Wax Burst Eruption"] = {
424387,
424389,
424393,
424422,
},
["Shadebough Knockback [DNT]"] = {
424390,
},
["Wandering Flames"] = {
424391,
424396,
424398,
424415,
424416,
424418,
430285,
430286,
430287,
},
["[DNT] Conifera's Fishing Pole"] = {
424404,
},
["Thorncaller Claw"] = {
424406,
425177,
},
["Unbound Order(Other, Slow)"] = {
424409,
},
["Unbound Order(Other, Medium)"] = {
424412,
},
["Unbound Order(Other, Fast)"] = {
424413,
},
["Unbound Order(Catch)"] = {
424417,
},
["Cinderblast"] = {
424420,
},
["Lunging Strike"] = {
424423,
424425,
424426,
},
["[DND] Proc Kill response from followers"] = {
424427,
},
["[DNT]Aura for Vyranoth Phasing"] = {
424434,
},
["[DNT]Cancel aura for Vyranoth Phasing"] = {
424435,
},
["[DNT] Aura"] = {
424441,
463190,
463755,
},
["Explosive Artifact"] = {
424444,
433283,
433681,
435478,
},
["[DNT]Suzska Fly to Buri Event Spell"] = {
424452,
},
["Blackout Reinforcement"] = {
424454,
},
["Ember Storm"] = {
424460,
424462,
424463,
424466,
424467,
},
["Tidal Reservoir"] = {
424461,
424464,
},
["Swoghorn"] = {
424465,
426751,
426752,
426753,
},
["Admirer Ambush"] = {
424471,
424478,
424483,
},
["[DNT] Q03 Disconnect Protection - Horseman Returns"] = {
424473,
},
["Shadow Dusk Dreamsaber"] = {
424474,
},
["Winter Night Dreamsaber"] = {
424476,
},
["Evening Sun Dreamsaber"] = {
424479,
},
["Morning Flourish Dreamsaber"] = {
424482,
},
["Anu'relos, Flame's Guidance"] = {
424484,
},
["<DNT> Power Essence"] = {
424488,
424831,
},
["Shadow Eviscerate"] = {
424491,
431297,
},
["Shadow Powder"] = {
424492,
431298,
},
["Kill Credit for Air Defense Pylon 1 [DNT]"] = {
424500,
},
["Kill Credit for Air Defense Pylon 2 [DNT]"] = {
424501,
},
["Kill Credit for Air Defense Pylon 3 [DNT]"] = {
424502,
},
["[DNT] Whirlpool"] = {
424503,
},
["Schism"] = {
424509,
},
["Flame Siphon"] = {
424510,
},
["Paladin Retribution 10.2 Class Set 2pc"] = {
424513,
},
["[DNT] Water Trail"] = {
424514,
},
["[DNT] Disconnect Test - Conversation"] = {
424515,
},
["Tier 2"] = {
424519,
448922,
461220,
1260942,
1260943,
1260944,
1286723,
1321496,
1321497,
},
["Envoy's Awakening"] = {
424524,
},
["Frenzied Hornswog"] = {
424528,
424585,
},
["Hochenblume Shipment"] = {
424529,
},
["Prevent Static Charge"] = {
424531,
},
["Vicious Moonbeast"] = {
424534,
424535,
},
["Uncommon Herbs Shipment"] = {
424538,
},
["Draconic Gladiator's Drake"] = {
424539,
},
["Sky-Captain's Formal Attire"] = {
424542,
},
["[DNT] Disconnect Test - Clones"] = {
424543,
},
["Sky-Captain's Masquerade Attire"] = {
424544,
},
["Dream Bolt - Impact [DNT]"] = {
424549,
},
["Putrid Propulsion"] = {
424551,
424560,
},
["Stench Propulsion"] = {
424552,
424555,
},
["Channel Fire Mediation"] = {
424559,
},
["Explosive Acorn"] = {
424565,
425245,
},
["Throw Acorn"] = {
424566,
425246,
},
["Basket of Explosive Acorns"] = {
424568,
425247,
},
["Paladin Retribution 10.2 Class Set 4pc"] = {
424572,
},
["Suppressive Ember"] = {
424579,
},
["Fiery Growth"] = {
424581,
424712,
426207,
427339,
},
["Lingering Cinder"] = {
424582,
},
["[DNT] Toy Racing Cleanup"] = {
424583,
},
["Frenzied Lash"] = {
424584,
1258391,
},
["Minor Moon"] = {
424588,
},
["Wrathful Sanction"] = {
424590,
},
["[DNT] Root 2 Seconds"] = {
424593,
},
["Forest's Grace"] = {
424599,
},
["Poisonous Jab"] = {
424600,
1221948,
1287629,
},
["Brown-Furred Spiky Bakar"] = {
424601,
},
["[DNT] Wall"] = {
424604,
},
["Taivan"] = {
424607,
457317,
},
["[PH] White-Furred Bakar"] = {
424608,
},
["[PH] Yellow-Furred Spiky Bakar"] = {
424610,
},
["[PH] YellowBlack-Furred Bakar"] = {
424611,
},
["Connect Array"] = {
424620,
424623,
},
["Ataanya Welding [DNT]"] = {
424633,
},
["[PH] Torch Area Trigger"] = {
424639,
},
["Panicked!"] = {
424650,
},
["Spawn Spell - Artifact Bunny 2 [DNT]"] = {
424651,
427199,
},
["[DNT]Akritai Kagan Power Bar Color"] = {
424652,
},
["[DNT]Akritai Kagan Energy"] = {
424653,
},
["[DNT]Amira Devrim Energy"] = {
424656,
},
["[DNT]Tarkan Dogu Energy"] = {
424657,
},
["[DNT]Elina Eser Energy"] = {
424658,
},
["[DNT]Amira Devrim Power Bar Color"] = {
424659,
},
["[DNT]Tarkan Dogu Power Bar Color"] = {
424660,
},
["[DNT]Elina Eser Power Bar Color"] = {
424661,
},
["[DNT] Racing Flourish"] = {
424667,
},
["Hero of Lord Andestrasz"] = {
424668,
},
["Champion of Lord Andestrasz"] = {
424669,
},
["[DNT] Tracing Flourish"] = {
424670,
},
["Popped Bubble"] = {
424673,
},
["Feral Overflow"] = {
424687,
424822,
424835,
},
["Tend the Shrooms"] = {
424688,
424692,
},
["Examine Fruit"] = {
424691,
424693,
},
["Serevite Shipment"] = {
424694,
},
["Draconium Shipment"] = {
424695,
},
["Calm Spirit"] = {
424702,
},
["Vicious Stabs"] = {
424704,
424710,
},
["Call Dreamtalon"] = {
424705,
424707,
},
["Mark of D'ore"] = {
424717,
},
["[DNT] 10.2.0 Mount Unlock - Druidic Totem - Remove Corrupting Flames"] = {
424722,
},
["Skarden Spawn"] = {
424723,
424725,
424758,
424866,
448154,
},
["Lighting Candle"] = {
424724,
424755,
424756,
424767,
424770,
424775,
424777,
424779,
424781,
424783,
},
["Draught of Fyrakk"] = {
424727,
},
["Stunned Roottender"] = {
424729,
},
["Extract Fruit Juice"] = {
424730,
},
["Auchenai Brazier"] = {
424731,
424733,
},
["Skin Shipment"] = {
424736,
},
["Chaotic Corruption"] = {
424737,
424739,
424766,
461976,
462418,
},
["Infectious Spores"] = {
424738,
424741,
424750,
440185,
440187,
},
["[DNT] Summon Daughter BACKUP"] = {
424740,
},
["Battlefield Commander"] = {
424742,
424840,
},
["Candles Lit [DNT]"] = {
424745,
424747,
},
["Large Candle 1 [DNT]"] = {
424751,
},
["Medium Candle 1 [DNT]"] = {
424753,
},
["Small Candle 1 [DNT]"] = {
424754,
},
["Green Thumb"] = {
424757,
424911,
439871,
1221172,
1270565,
},
["Riddle A Correct [DNT]"] = {
424763,
},
["Riddle A Wrong [DNT]"] = {
424764,
},
["Large Candle 2 [DNT]"] = {
424768,
},
["Large Candle 3 [DNT]"] = {
424769,
},
["Candlelight Sanctuary"] = {
424772,
},
["Medium Candle 2 [DNT]"] = {
424774,
},
["Medium Candle 3 [DNT]"] = {
424776,
},
["Medium Candle 4 [DNT]"] = {
424778,
},
["Small Candle 2 [DNT]"] = {
424780,
},
["Small Candle 3 [DNT]"] = {
424782,
},
["Grant Kill Credit: Riddle (any) [DNT]"] = {
424784,
},
["Attach to Target"] = {
424786,
1252094,
},
["Call Snapper"] = {
424789,
424790,
},
["Prickly Plum"] = {
424792,
424802,
424813,
},
["Lunar Blaze"] = {
424793,
424808,
424819,
425796,
},
["Refracting Beam"] = {
424795,
424805,
448207,
452738,
464888,
},
["Singed Doe"] = {
424796,
},
["Chaotic Vulnerability"] = {
424797,
},
["Bloated Eruption"] = {
424798,
},
["Unstable Bloat"] = {
424801,
},
["Fiery Metamorphosis - PUBLIC - do not display auras [DNT]"] = {
424806,
},
["Cloth Shipment"] = {
424810,
},
["Carrying Wax"] = {
424814,
},
["High Speed Collision"] = {
424815,
424817,
424818,
424821,
},
["Throw Wax"] = {
424816,
450330,
},
["Extinguished"] = {
424820,
428516,
},
["Food Shipment"] = {
424823,
},
["Blazing Feathers"] = {
424825,
},
["Blazing Feather"] = {
424826,
424827,
424828,
424829,
},
["Torturing Memories"] = {
424833,
},
["Spawn Bosses [DNT]"] = {
424834,
},
["Cosmetic Aura: Dragons 1 [DNT]"] = {
424839,
},
["Tethercoil Binding"] = {
424845,
424917,
},
["Dream Eater"] = {
424846,
},
["Visions of Beyond"] = {
424847,
426515,
427403,
},
["Wildest Dreams"] = {
424848,
425243,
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
["Colossal Majesty"] = {
424852,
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
["Hastily Stacked Supplies"] = {
424858,
424859,
424860,
424873,
424874,
424875,
424880,
424894,
},
["Riddle B Correct [DNT]"] = {
424861,
},
["Riddle B Wrong [DNT]"] = {
424862,
},
["Minor Finds - Monster Transformation Controller [DNT]"] = {
424865,
},
["Minor Finds - Rock Transformation Controller [DNT]"] = {
424867,
},
["Riddle C Correct [DNT]"] = {
424868,
},
["[DNT] AI Cast Cover"] = {
424869,
424878,
424928,
425761,
},
["Riddle C Wrong [DNT]"] = {
424870,
},
["Airy Dream Greens"] = {
424871,
},
["Khaz'gorite Shipment"] = {
424876,
},
["Tri-Spiced Escargot"] = {
424877,
},
["Earth Shatterer"] = {
424879,
448218,
448220,
},
["Hide Shipment"] = {
424881,
},
["Cart Ride Dummy Aura [DNT]"] = {
424882,
428805,
428806,
428807,
428815,
},
["Vine Spear"] = {
424890,
424891,
424897,
424944,
424950,
424954,
},
["Spawn Spell - Monster Bunny 1 [DNT]"] = {
424898,
427032,
427205,
},
["Islefin Dorado Shipment"] = {
424899,
},
["Spawn Spell - Monster Bunny 2 [DNT]"] = {
424900,
427034,
427207,
},
["Strict Tethercoil"] = {
424902,
},
["Volatile Spike"] = {
424903,
424908,
424909,
448195,
452161,
},
["Loved"] = {
424912,
1236669,
},
["Spawn Spell - Rock Bunny [DNT]"] = {
424914,
427036,
427213,
},
["Riddle D Correct [DNT]"] = {
424915,
},
["Shadowflame Bomb"] = {
424920,
424960,
425300,
425313,
425316,
430034,
},
["Riddle E Correct [DNT]"] = {
424922,
},
["Riddle F Correct [DNT]"] = {
424923,
},
["Riddle G Correct [DNT]"] = {
424926,
},
["Hearty Bowl of Soup"] = {
424927,
},
["Riddle H Correct [DNT]"] = {
424929,
},
["Cosmetic Aura: FISH [DNT]"] = {
424938,
},
["Drop Fruit"] = {
424942,
424943,
},
["Ride Taxi [DNT]"] = {
424952,
426358,
438989,
457039,
457082,
460642,
461247,
},
["One Dragon Army"] = {
424955,
},
["Enchanted Candle"] = {
424956,
438363,
},
["Crush Reality"] = {
424958,
425113,
451843,
451868,
},
["Thorn Spirit"] = {
424965,
},
["Winds of unWisdom"] = {
424974,
},
["Dream Tactics"] = {
424975,
},
["Merithra's Ward"] = {
424985,
},
["Wreathed in Flames"] = {
424986,
},
["[DNT]Mellek Energy"] = {
424995,
},
["[DNT]Mellek Power Bar Color"] = {
424996,
},
["Stop Seeking Dream Seed"] = {
425000,
},
["[DNT]Summon Light Zombie Ping"] = {
425019,
},
["Restored Dreamleaf"] = {
425023,
425024,
},
["Furious Outburst"] = {
425025,
},
["Immolating Frenzy"] = {
425033,
425034,
},
["Looking for Allies"] = {
425036,
},
["Threaded Blast"] = {
425038,
425039,
426147,
426154,
},
["Rotwave Volley"] = {
425040,
448276,
},
["faerie knock up [DNT]"] = {
425041,
},
["Sporewave"] = {
425042,
},
["Velen's Respite"] = {
425046,
425049,
1240363,
},
["Dark Gravity"] = {
425048,
425052,
426160,
},
["Lullaby Enthusiast"] = {
425051,
},
["[DNT] Join the Fight!"] = {
425053,
425058,
},
["[DNT] Plant Jokes - Set 2 - Random"] = {
425056,
},
["[DNT] Plant Poems - Set 2 - Random"] = {
425057,
},
["[DNT] Dummy Hit"] = {
425059,
},
["Shadowcharged Slam"] = {
425062,
},
["[DNT] 10.2.0 Mount Unlock - All Stages - 120 Hours"] = {
425064,
},
["Create Wax"] = {
425076,
425331,
428231,
443864,
443869,
},
["Wax"] = {
425084,
},
["Cosmetic Aura: TREE  [DNT]"] = {
425086,
},
["Carried By Q'onzu"] = {
425087,
},
["Shadowflame Residue"] = {
425093,
425368,
},
["Grant Kill Credit: Skip Riddles [DNT]"] = {
425097,
},
["[DNT] Send Event for Vyranoth to Fly"] = {
425104,
425105,
},
["Ursine Rage"] = {
425114,
},
["Fruit Toss"] = {
425115,
},
["My Candle!"] = {
425116,
438654,
},
["Seed Barrage"] = {
425117,
425118,
},
["Wax Spawn"] = {
425123,
443872,
},
["Transform into sprite [DNT]"] = {
425125,
},
["Q'onzu's Faerie Feather"] = {
425126,
},
["Recently Salvaged"] = {
425128,
},
["Image of the Interloper"] = {
425129,
},
["Cosmetic - Q'onzu Disappear [DNT]"] = {
425130,
},
["Kinflame"] = {
425132,
425134,
425144,
},
["Return Resolved Element"] = {
425135,
},
["Test WS Replacement"] = {
425150,
},
["Galvanizing Roar"] = {
425152,
},
["Vicious Brand"] = {
425154,
425180,
},
["Radiating Brand"] = {
425156,
},
["Maintain Summons [DNT]"] = {
425157,
463219,
},
["Dummy Ping - Done [DNT]"] = {
425159,
},
["Trigger Spell, Controller [DNT]"] = {
425160,
},
["Sky Battle Time [DNT]"] = {
425161,
},
["Dummy Aura, validates client scene [DNT]"] = {
425162,
},
["Ping to cancel summoned dragon mount [DNT]"] = {
425164,
},
["Grant Kill Credit: Q'onzu Rumor [DNT]"] = {
425167,
},
["Abandon Spell - Cancel Aura [DNT]"] = {
425174,
434631,
436283,
436572,
1219042,
1220397,
},
["Teleport Myself"] = {
425175,
},
["Thorn Burst"] = {
425181,
},
["[DNT ]Moonkin Jump Cancel All"] = {
425192,
},
["The Superb Loom"] = {
425196,
},
["Velen Guardian [DNT]"] = {
425199,
425201,
},
["Hatuun Guardian [DNT]"] = {
425202,
425203,
},
["Destroy First Crystal [DNT]"] = {
425208,
},
["Marking Location"] = {
425220,
},
["Destroy Crystal [DNT]"] = {
425221,
425286,
425287,
425320,
425322,
},
["Cover [DNT]"] = {
425222,
425223,
1229006,
1229009,
1229010,
1229011,
1229012,
1251422,
1295931,
},
["Awakened Stability"] = {
425240,
425244,
425248,
426924,
426927,
426928,
},
["Unstable Fire"] = {
425241,
},
["Portal to Emerald Dream"] = {
425242,
},
["Dream Blossom"] = {
425249,
425468,
425469,
425470,
425596,
425793,
425962,
425963,
425964,
426161,
426334,
},
["Somnowl"] = {
425250,
},
["Contract: Dream Wardens"] = {
425263,
425305,
425306,
425308,
},
["Fel Effects [DNT]"] = {
425278,
},
["Moose Form"] = {
425281,
1303884,
},
["Axe Knife Stance"] = {
425282,
},
["Axe Sword Stance"] = {
425283,
},
["Create Candle"] = {
425288,
425289,
},
["Charred Dreams"] = {
425298,
425299,
},
["Fungsplosion"] = {
425315,
425318,
425319,
},
["Candle Sap"] = {
425324,
425328,
428230,
443870,
},
["Flourishing Whimsydrake"] = {
425338,
},
["[DNT] Dream Surge Diminishing Returns Reset"] = {
425342,
},
["Fyr'alath's Flame"] = {
425345,
428960,
428961,
429014,
430442,
431300,
431301,
431302,
},
["Roots of Amirdrassil"] = {
425346,
432427,
432428,
},
["Bon-Bomb!"] = {
425347,
},
["Dream Team"] = {
425360,
425361,
425362,
425389,
},
["Cauterizing Fire"] = {
425363,
},
["Treant Spawn"] = {
425369,
},
["[DNT] Sleepy Sheep Kill Credit"] = {
425371,
},
["Pyroclasmic Pounce"] = {
425374,
425376,
},
["[DNT] Make player eligible for superbloom"] = {
425375,
},
["[DNT] Rambleshire Conversation Starter"] = {
425377,
},
["[DNT] Overheated"] = {
425378,
427558,
},
["Blazing Pulse"] = {
425381,
425384,
},
["[DNT] Give players stuff for Seed Planting"] = {
425383,
},
["[DNT] Rambleshire Training Aura"] = {
425387,
},
["Inferno Heart"] = {
425388,
425390,
},
["Flame Bursts"] = {
425392,
425395,
425396,
430040,
},
["Dousing Breath"] = {
425394,
425459,
},
["O.D.I.E.'s Remote Control"] = {
425399,
428367,
430206,
430227,
},
["Dream Thorns"] = {
425402,
425407,
},
["Guardian Despawn Ping [DNT]"] = {
425404,
425405,
},
["Wolf Spirit Guardian"] = {
425406,
425408,
},
["[DNT] Channel to De-Energize Object"] = {
425409,
},
["[DNT] Teleport to superbloom"] = {
425411,
},
["Verdant Gladiator's Slitherdrake"] = {
425416,
},
["Resin Coating"] = {
425420,
},
["Panther Spirit Guardian"] = {
425426,
425427,
},
["Winged Spirit Guardian"] = {
425432,
425434,
},
["Blistering Vines"] = {
425437,
},
["[DNT] Abominable Crush Target Visual"] = {
425439,
},
["Blazing Thorns"] = {
425441,
425448,
426203,
426206,
426209,
},
["Sergeant Quackers"] = {
425454,
},
["Petal Storm"] = {
425455,
425456,
425457,
1259716,
},
["Tainted Heart"] = {
425461,
},
["In Need"] = {
425471,
},
["Dream's Blessing"] = {
425478,
425479,
426309,
429709,
},
["Dark Embers"] = {
425484,
426375,
},
["Strongly Scented"] = {
425488,
},
["[DNT] Reveal Yourself!"] = {
425490,
},
["[DNT] Go away!"] = {
425491,
},
["Infernal Maw"] = {
425492,
425494,
429672,
},
["Duck Form"] = {
425493,
},
["Cornered Aggression"] = {
425495,
425496,
},
["Fast Growing Seed"] = {
425503,
},
["[DNT] Rambleshire Training Aura 2"] = {
425505,
},
["Severed Embers"] = {
425509,
},
["Idle Ping [DNT]"] = {
425511,
},
["Dream Blast"] = {
425516,
},
["Fervid"] = {
425517,
},
["Light's Deliverance"] = {
425518,
431562,
433674,
433732,
},
["[DNT] Spawn a Smelly"] = {
425523,
},
["Swirling Firestorm"] = {
425527,
425530,
429707,
},
["Dream Fatigue"] = {
425531,
},
["Melsysra's Urgent Message"] = {
425532,
},
["Fervid Bite"] = {
425534,
},
["[DNT] Clean-up"] = {
425535,
},
["Mole Frenzy"] = {
425536,
},
["Wind's Respite"] = {
425537,
425663,
},
["Swift Skimming"] = {
425539,
},
["Heavy Dream Blast"] = {
425540,
},
["Maintain Aura: Melsysra [DNT]"] = {
425542,
},
["[DNT] Recently Smelled"] = {
425543,
},
["The Sacred Flame"] = {
425544,
},
["Protective Ward [DNT]"] = {
425545,
},
["Engaged"] = {
425546,
},
["[DNT] Spawn first clue"] = {
425558,
},
["[DNT] Spawn second clue"] = {
425559,
},
["[DNT] Spawn third clue"] = {
425560,
},
["Nasty Nibble"] = {
425561,
427929,
},
["[DNT] Ultimate Solve Warning"] = {
425566,
},
["Wall of Hate"] = {
425571,
},
["Flare Bomb"] = {
425576,
425592,
425602,
425607,
425652,
433135,
},
["Gather Wax"] = {
425577,
},
["Nurturing Presence"] = {
425579,
425707,
425849,
425850,
425851,
},
["[DNT] Summon Ice Patch"] = {
425583,
},
["Dream Wardens Insignia"] = {
425586,
425587,
425588,
425590,
429240,
},
["Night Blast"] = {
425594,
},
["[DNT] Cosmetic - Runebear Wear Glasses"] = {
425599,
},
["Left Beam [DNT]"] = {
425605,
},
["Empowering Flame"] = {
425606,
425610,
},
["Cosmetic Aura: STINK [DNT]"] = {
425608,
},
["Cosmetic Aura: STINK 2 [DNT]"] = {
425613,
},
["[DNT] Sansok Greeting - Welcome"] = {
425620,
},
["[DNT] Sansok Greeting - Can you help?"] = {
425622,
},
["[DNT] Sansok Greeting - Thank you"] = {
425623,
},
["[DNT] Summon Spriggan"] = {
425625,
428328,
},
["Axe Corpse"] = {
425632,
},
["Sword Corpse"] = {
425633,
},
["Knife Corpse"] = {
425634,
},
["[DNT] First Clue Found"] = {
425635,
},
["[DNT] Second Clue Found"] = {
425636,
},
["[DNT] Third Clue Found"] = {
425637,
},
["[DNT] Their Moss Our Gain Kill Credit"] = {
425640,
},
["Bon-Bombs Away!"] = {
425641,
},
["[DNT] Get Bombs"] = {
425642,
},
["Doom Roots"] = {
425648,
425659,
425660,
},
["Podling Toxin"] = {
425650,
425658,
},
["Fallen Feather"] = {
425655,
425656,
425657,
427652,
429592,
429908,
},
["PvP Rune Stealth Visual (New)"] = {
425661,
},
["PvP Rune Cooldown Visual (New)"] = {
425662,
},
["Shadowflame Lash Missile"] = {
425664,
},
["Totem Ready!"] = {
425665,
},
["Remove Corpse"] = {
425666,
},
["Summon Roska's Totem"] = {
425667,
},
["Right Beam [DNT]"] = {
425670,
},
["Runes [DNT]"] = {
425675,
},
["Summon Elusive Umbraclaw"] = {
425678,
},
["Summon Elusive Ironbeak Umbraclaw"] = {
425679,
},
["Summon Elusive Dreamtalon"] = {
425680,
},
["Summon Elusive Bristlebruin"] = {
425682,
},
["Summon Elusive Bramblehide Bristlebruin"] = {
425683,
},
["Summon Elusive Dreamsaber"] = {
425684,
},
["Summon Elusive Gladehart"] = {
425687,
},
["Summon Elusive Moonfang Dreamsaber"] = {
425688,
},
["Summon Elusive Swifthoof Gladehart"] = {
425689,
},
["Nature's Cradle"] = {
425693,
},
["[DNT] Look Normal"] = {
425696,
},
["Dream Dissolve Out and In"] = {
425699,
},
["Event Tracker"] = {
425700,
465907,
465911,
465912,
465913,
465914,
465915,
465916,
465918,
465919,
465920,
465921,
465922,
465923,
465924,
465925,
465926,
465927,
465928,
465929,
465930,
465931,
465932,
465933,
465934,
465935,
465936,
465937,
},
["Shadowflame Lash"] = {
425701,
},
["Arcane Pummel"] = {
425706,
},
["Rising Mania"] = {
425709,
},
["Ashen Decay"] = {
425719,
425721,
},
["Spawn Crystals [DNT]"] = {
425731,
},
["Very Tired"] = {
425739,
},
["Lost in the Dark"] = {
425751,
},
["Iridescent Pickled Dragonfruit"] = {
425763,
},
["Cancel Rider Cast [DNT]"] = {
425766,
},
["[DNT] Mass Cancel WAT"] = {
425767,
},
["De-Energize Object Clone Ping [DNT]"] = {
425768,
},
["Gift of Shadowmeld"] = {
425769,
425775,
},
["Aged Wisdom"] = {
425770,
},
["Push Second Wind to Action Bar"] = {
425783,
},
["[DNT] Caerheart 02 Phasing"] = {
425784,
},
["[DNT] Caerheart 02 Phasing Undo"] = {
425785,
},
["Collision Warning Trigger"] = {
425786,
},
["Memory Shader"] = {
425788,
},
["Summon Elusive Blooming Thornhide"] = {
425792,
},
["Protector's Shroud"] = {
425795,
},
["Summon Elusive Verdant Gladewarden"] = {
425799,
},
["Engulfing Inferno"] = {
425800,
425822,
},
["[DNT] Caerheart 04 Phasing"] = {
425802,
},
["[DNT] Caerheart 04 Phasing Undo"] = {
425803,
},
["[DNT] Received Tracing Instructions"] = {
425811,
},
["[DNT] Received Racing Instructions"] = {
425812,
},
["Light Bottle"] = {
425813,
},
["Summon Dark Entity [DNT]"] = {
425814,
},
["Blazing Pollen"] = {
425816,
},
["Flaming Sap"] = {
425819,
425820,
},
["Pollen Burn"] = {
425821,
},
["Darkness Comes"] = {
425825,
449667,
451026,
451032,
453859,
},
["Fury Strikes"] = {
425830,
},
["Transmurked Base"] = {
425837,
},
["Incandescent Essence"] = {
425838,
426327,
430170,
},
["[DND] Summon Magical Monument"] = {
425839,
},
["Boat Trip - Fade to Black"] = {
425840,
425981,
},
["[DND] Magical Murloc Monument"] = {
425843,
},
["Murkmorphed"] = {
425846,
},
["Breath of the Dream"] = {
425847,
},
["Wave Phase [DNT]"] = {
425852,
},
["Spawn Wave 1 [DNT]"] = {
425855,
},
["Dreamseed"] = {
425856,
},
["Avoid"] = {
425857,
425860,
1233678,
1233798,
},
["Feed in the Dark"] = {
425875,
},
["Flag Account Tracking Quest"] = {
425878,
},
["Seeking Inferno"] = {
425880,
425884,
425885,
426010,
426018,
426067,
426074,
426144,
426146,
428892,
430327,
},
["Igniting Growth"] = {
425888,
425889,
425890,
428636,
430020,
},
["Vantus Rune: Gnarlroot"] = {
425896,
425905,
425917,
425925,
425934,
425943,
},
["Vantus Rune: Igira the Cruel"] = {
425897,
425906,
425918,
425926,
425935,
425944,
},
["Vantus Rune: Volcoross"] = {
425898,
425907,
425919,
425927,
425936,
425945,
},
["Vantus Rune: Council of Dreams"] = {
425899,
425908,
425920,
425928,
425937,
425946,
},
["Vantus Rune: Larodar"] = {
425900,
425909,
425921,
425929,
},
["Vantus Rune: Tindral Sageswift"] = {
425901,
425912,
425923,
425932,
425941,
425948,
},
["Vantus Rune: Smolderon"] = {
425902,
425911,
425931,
425940,
425950,
425951,
},
["Vantus Rune: Fyrakk the Blazing"] = {
425903,
425913,
425924,
425942,
425949,
},
["Vantus Rune: Nymue"] = {
425904,
425910,
425922,
425930,
},
["Vantus Rune: Amirdrassil, the Dream's Hope"] = {
425914,
425915,
425916,
425954,
},
["Vantus Rune: Fyrakk, the Blazing"] = {
425933,
},
["Vantus Rune: Larodar, Keeper of the Flame"] = {
425938,
425947,
},
["Vantus Rune: Nymue, Weaver of the Cycle"] = {
425939,
},
["[DNT] Reverse cast ring visual"] = {
425952,
},
["Rescued Hatchling"] = {
425953,
428261,
},
["Winding Slitherdrake: Hairy Chin"] = {
425958,
},
["Grotto Netherwing Drake: Spiked Jaw"] = {
425959,
},
["Grotto Netherwing Drake: Chin Tendrils"] = {
425961,
},
["Book of Boosting"] = {
425968,
},
["Nature Bolt"] = {
425970,
},
["[DNT] I'm on a Bird"] = {
425976,
429421,
},
["[DNT] Ping Bird"] = {
425979,
},
["Verdant Legend's Pennant"] = {
425994,
},
["Echoed Ephemera Empowerment"] = {
425996,
},
["Unstable Explosives"] = {
425997,
425998,
425999,
},
["Peacebloom Slumber"] = {
426001,
},
["Vital Rupture"] = {
426017,
426032,
426056,
429174,
},
["Race Times: Ysera Invitational"] = {
426026,
},
["Race Times: Smoldering Sprint"] = {
426027,
},
["Race Times: Viridescent Venture"] = {
426028,
},
["Race Times: Shoreline Switchback"] = {
426029,
},
["Race Times: Canopy Concours"] = {
426030,
},
["Race Times: Emerald Amble"] = {
426031,
},
["Reverie"] = {
426037,
},
["[DNT] VS Mode Start"] = {
426041,
},
["[DNT] VS Mode Client Scene Aura"] = {
426046,
},
["Validation Aura [DNT]"] = {
426050,
440074,
465043,
1226626,
1231187,
},
["Kill Credit Send [DNT]"] = {
426051,
428132,
428133,
428134,
428135,
429156,
},
["Kill Credit Send Offering Choice [DNT]"] = {
426052,
},
["[DNT] Combat Threat Reset"] = {
426054,
426055,
},
["Not Themselves"] = {
426057,
},
["Velen Beam [DNT]"] = {
426058,
},
["Hatuun Beam [DNT]"] = {
426059,
},
["Blueloo"] = {
426060,
},
["Toxic Aroma"] = {
426071,
},
["Sir Waxbeard/Mole Copy Damage Aura [DNT]"] = {
426073,
},
["Mark of the Slumbering Somnowl"] = {
426075,
},
["Aiding the Accord - Superbloom - Quest Complete [DNT]"] = {
426077,
},
["Aiding the Accord - Emerald Bounty - Quest Complete [DNT]"] = {
426078,
},
["Toxin Volley"] = {
426079,
},
["[DNT] VS Mode Vehicle Interact"] = {
426081,
},
["[DNT] VS Mode Vehicle Controller Aura"] = {
426089,
},
["[DNT] Sleepy Sheep Renaming"] = {
426095,
},
["[DNT] VS Mode Vehicle Target Channel"] = {
426099,
},
["(DNT) Cargo - Crystal"] = {
426105,
},
["[DNT] Force Face Camera Creature"] = {
426112,
},
["Return Blade"] = {
426113,
},
["Twisted Blade"] = {
426114,
426253,
427430,
},
["Demoniac"] = {
426115,
},
["[DNT] Sleepy Sheep Charged"] = {
426118,
},
["[DNT] Ping Ducks"] = {
426120,
436279,
},
["Teleport: Dawn of the Infinite"] = {
426121,
},
["Set Keystone Map: Dawn of the Infinite: Galakrond's Fall"] = {
426122,
},
["Set Keystone Map: Dawn of the Infinite: Murozond's Rise"] = {
426123,
},
["[DNT] Weapon Visual Cosmetic Aura"] = {
426124,
},
["Darklight"] = {
426127,
426152,
},
["Teleport: Throne of the Tides"] = {
426132,
426464,
},
["Druid of the Flame - Flamethrower"] = {
426134,
},
["Dreamborne Scarab"] = {
426137,
},
["[DNT] Rambleshire Basilisk Sleep"] = {
426138,
},
["[DNT] Cone Attack"] = {
426141,
},
["[DNT] Periodic Attack Aura Cone"] = {
426142,
},
["Paranoid Mind"] = {
426145,
},
["Dreamhoof"] = {
426148,
},
["[DNT] Face Dest Top Down"] = {
426151,
},
["Ivy"] = {
426156,
},
["Memorie"] = {
426168,
},
["Create Somnowl Feather Strand"] = {
426169,
},
["Test Target Cover Spell"] = {
426170,
},
["Chaotic Explosion"] = {
426171,
},
["Create Mark of the Slumbering Somnowl"] = {
426172,
},
["[DNT ]Play Conversation"] = {
426177,
},
["Carefully Pilfering Feathers"] = {
426183,
},
["Napps"] = {
426187,
},
["Snoozles"] = {
426193,
},
["Statue Shrine Visual"] = {
426204,
},
["Recently Revived"] = {
426208,
465627,
},
["Flow of Life"] = {
426211,
},
["Wolf Treasure Stalker [DNT]"] = {
426216,
},
["[DNT] Abort"] = {
426220,
},
["Velen Stone [DNT]"] = {
426222,
},
["Hatuun Stone [DNT]"] = {
426224,
},
["Romuul Stone [DNT]"] = {
426226,
},
["Ataanya Stone [DNT]"] = {
426227,
},
["Arzaal Stone [DNT]"] = {
426228,
},
["Boros Stone [DNT]"] = {
426229,
},
["Nobundo Stone [DNT]"] = {
426230,
},
["Ishanah Stone [DNT]"] = {
426231,
},
["Naielle Stone [DNT]"] = {
426234,
},
["Akama Stone [DNT]"] = {
426238,
},
["Blazing Coalescence"] = {
426242,
426249,
426256,
431314,
431315,
},
["[DNT] Beckon Trigger"] = {
426248,
},
["Interact Updater"] = {
426250,
},
["Stone Credit [DNT]"] = {
426255,
},
["Pyro-pummel"] = {
426259,
426260,
440627,
},
["Ceaseless Flame"] = {
426261,
426265,
440625,
},
["Larodar's Fiery Reverie"] = {
426262,
},
["Chi-Ji, the Red Crane"] = {
426268,
437072,
437108,
},
["Bramble Barrier"] = {
426269,
426297,
426382,
},
["Broken Heart"] = {
426271,
},
["Recently Plucked"] = {
426272,
},
["Tides of Kul Tiras"] = {
426274,
},
["One-Hand Headlock"] = {
426275,
426277,
426278,
426619,
440490,
443781,
448026,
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
["Finishing Wound"] = {
426284,
},
["Brush Fire"] = {
426285,
426286,
426290,
426305,
},
["Smolderon's Delusions of Grandeur"] = {
426288,
},
["Blazing Rage"] = {
426289,
426306,
},
["Flaming Tether"] = {
426295,
},
["Flaming Tether [DNT]"] = {
426296,
},
["Strong-arm [DNT]"] = {
426299,
426300,
426635,
},
["Rising Flames [DNT]"] = {
426304,
},
["Void Infection"] = {
426308,
426314,
},
["Dreaming Quintessence"] = {
426312,
},
["Kal'andu"] = {
426319,
},
["Restorative Brambles"] = {
426321,
},
["Invigorating Brambles"] = {
426322,
},
["Active Rune"] = {
426323,
426330,
},
["Feather of Friends"] = {
426328,
},
["Flourishing Dream Helm"] = {
426332,
426386,
},
["Party Visible [DNT]"] = {
426333,
},
["Mark of the Umbramane"] = {
426335,
},
["Douse!"] = {
426337,
426342,
},
["Igira's Cruel Nightmare"] = {
426339,
},
["[DNT] Gossip Ping"] = {
426340,
},
["Tindral's Fowl Fantasia"] = {
426341,
},
["Seedle"] = {
426343,
},
["Contained Explosion"] = {
426344,
},
["Crystal Salvo"] = {
426345,
449069,
449070,
},
["Jinx"] = {
426352,
},
["Mark of the Keen-Eyed Dreamsaber"] = {
426354,
},
["Dustite"] = {
426355,
},
["Somnolet"] = {
426357,
},
["Attica's Cave Torch"] = {
426360,
443037,
},
["TEST - Fast AI Cooldown Rate Totem"] = {
426363,
},
["Cold Darkness"] = {
426365,
},
["[dnt] spawn visuals"] = {
426367,
},
["Darkflame Cleave"] = {
426368,
426369,
426370,
426371,
426373,
426374,
426392,
},
["Festive Socks"] = {
426377,
426379,
},
["Discarded Perfume Bottle"] = {
426380,
},
["Examine Suspicious Crate"] = {
426381,
},
["[DNT] Toxic Visual"] = {
426383,
},
["Protective Roots"] = {
426385,
},
["Scorching Bramblethorn"] = {
426387,
427160,
},
["Slumbering Dream"] = {
426388,
426603,
},
["Corrosive Pollen"] = {
426390,
},
["Flourishing Dream"] = {
426391,
426409,
426411,
426412,
},
["Torchsnarl Target [DNT]"] = {
426395,
426396,
},
["Fiery Metamorphosis"] = {
426398,
429143,
},
["Thorn Explosion"] = {
426405,
},
["Stone Salvo"] = {
426407,
426408,
426417,
},
["Teleport: The Everbloom"] = {
426410,
},
["[DNT]Empowered Feather Visual"] = {
426413,
432367,
},
["Sootsnout Target [DNT]"] = {
426418,
426419,
},
["Show-Off"] = {
426423,
},
["Project into the Dream"] = {
426425,
426430,
427282,
427284,
429712,
429722,
},
["Mark of the Evergreen Dreamsaber"] = {
426426,
},
["Dream Portal"] = {
426427,
426428,
426529,
426530,
428959,
429343,
429849,
430411,
430412,
},
["Denizen of the Flame"] = {
426431,
426486,
},
["On Burning Wings"] = {
426432,
426480,
426481,
},
["Verdant Tether"] = {
426434,
426468,
426474,
426552,
426554,
},
["Heavy Shot"] = {
426891,
},
["[DNT] Rambleshire Durzan Interaction"] = {
426435,
},
["Kobold Lt Damage Reduction From Lt"] = {
426436,
},
["Cosmetic - Fire (with Sound) - Small"] = {
426437,
},
["Improved Mass Dispel"] = {
426438,
},
["Mark of the Sable Dreamtalon"] = {
426439,
},
["[DNT] Conversation Trigger"] = {
426440,
428396,
428640,
428754,
428755,
428756,
1227057,
},
["Thorn Explosion Recovery"] = {
426450,
},
["Mark of the Dreamtalon Matriarch"] = {
426455,
},
["Mark of the Thriving Dreamtalon"] = {
426457,
},
["Scale of the Prismatic Whiskerfish"] = {
426459,
},
["Mark of the Verdant Bristlebruin"] = {
426460,
},
["Pollenfused Bristlebruin Fur Sample"] = {
426462,
},
["Mark of the Loamy Umbraclaw"] = {
426465,
},
["Q'onzu Cave Name Override [DNT]"] = {
426471,
},
["Mark of the Snowy Umbraclaw"] = {
426473,
},
["Mark of the Lush Dreamstag"] = {
426475,
},
["Mark of the Auric Dreamstag"] = {
426476,
427956,
},
["Mark of the Smoldering Dreamstag"] = {
426477,
},
["Feather of the Blazing Somnowl"] = {
426478,
},
["Mark of the Hibernating Runebear"] = {
426483,
},
["Overloaded Rune"] = {
426484,
},
["Moon-Blessed Claw"] = {
426485,
},
["[DNT] Tracking Quest: Draenei Heritage"] = {
426497,
},
["[DNT] Send Local Event"] = {
426499,
430757,
},
["Gnarled Roots"] = {
426500,
426513,
426514,
463433,
},
["[DNT] Tracking Quest: Troll Heritage"] = {
426505,
},
["DNT - Valdrakken Accord - Rank 26 - Netherdrake and Whimsydrake Armor Fixup"] = {
426509,
},
["DNT - Loamm Niffen - Rank 19 - Netherdrake and Whimsydrake Helm Fixup"] = {
426510,
},
["[DNT] Beckon Ping"] = {
426518,
},
["Fire Sprite Test"] = {
426528,
},
["Fire Conversation"] = {
426531,
426533,
426538,
429067,
429083,
429496,
},
["Lasher Spawn"] = {
426532,
},
["Scorching Torment"] = {
426535,
},
["Snoots"] = {
426539,
},
["Elmer"] = {
426540,
},
["Runic Bolt"] = {
426541,
},
["[DNT] Show Gossip Ping"] = {
426542,
},
["Spruce"] = {
426544,
},
["Juniper"] = {
426545,
},
["Teleport to Q'onzu [DNT]"] = {
426546,
},
["Searing Bramble"] = {
426548,
426616,
426617,
},
["[DNT] Music Aura"] = {
426550,
},
["Annihilating Flame"] = {
426553,
426564,
},
["Warning Signs"] = {
426555,
},
["Free Sample!"] = {
426556,
},
["Cinderbrew Mead"] = {
426557,
426558,
426562,
434695,
},
["Gift>Cheer [DNT]"] = {
426559,
},
["Conversation Aura: Talk/Question/Gift [DNT]"] = {
426560,
},
["Ephemeral Bond"] = {
426563,
},
["ON FIRE!"] = {
426565,
},
["Natureblight"] = {
426568,
},
["Pain of Lukou"] = {
426572,
},
["Find Tether"] = {
426573,
},
["Seedling's Cure"] = {
426575,
},
["Molten Charge"] = {
426578,
},
["Envenomous Explosion"] = {
426581,
},
["Stunning Secret"] = {
426588,
},
["Gluttonous Bile"] = {
426590,
},
["Shadowcraft"] = {
426594,
},
["[DNT] Heart Fireworks"] = {
426610,
},
["[DNT]Fire Beam Area Trigger Check"] = {
426615,
},
["Slithering Assault"] = {
426618,
428291,
},
["Spare Hologem"] = {
426620,
426621,
426622,
},
["Seedling's Thanks"] = {
426624,
426631,
},
["Strong-arm"] = {
426628,
426632,
},
["[DNT] Face Dest Client Cast Spell Aura"] = {
426634,
},
["Romantic Getaway"] = {
426636,
},
["Exciting Getaway"] = {
426637,
},
["Relaxing Getaway"] = {
426638,
},
["Bummed Out"] = {
426641,
},
["Smoldering Treant Seedling"] = {
426642,
427177,
},
["Acid Barrage"] = {
426645,
426727,
432393,
432394,
},
["[DNT] Flower Kill Credit"] = {
426646,
},
["Best Friends with Pip"] = {
426647,
},
["Songstaff of the Crane"] = {
426648,
},
["Grizzly Hills Getaway"] = {
426654,
},
["Helpful Wisp"] = {
426658,
},
["Razor Jaws"] = {
426659,
426660,
},
["[DNT] Flower Cleanup"] = {
426661,
},
["[DNT] Flower Random Encounters"] = {
426665,
},
["Wild Mushrooms"] = {
426669,
429680,
},
["[DNT] Summon Norana Morninglight"] = {
426671,
},
["Best Friends with Urctos"] = {
426672,
},
["Electric Jaws"] = {
426673,
426675,
426681,
448002,
},
["Best Friends with Aerwynn"] = {
426676,
},
["Candleflame Bolt"] = {
426677,
},
["Owl Post"] = {
426679,
},
["Bark of Amirdrassil"] = {
426680,
},
["Kobold Lt Ping [DNT]"] = {
426682,
},
["Volatile Bolt"] = {
426684,
426685,
},
["Volatile Splatter"] = {
426689,
},
["Liveliness"] = {
426702,
},
["[DNT] Bee Flower"] = {
426704,
},
["[DNT] Lasher Flower"] = {
426705,
},
["[DNT] Critter Flower"] = {
426706,
},
["Curious Critter"] = {
426709,
427314,
},
["That Wasn't a Flower!"] = {
426711,
},
["Collapsing Darkness"] = {
426712,
426713,
426714,
426715,
426717,
426719,
426720,
426721,
426722,
426723,
426724,
445996,
446008,
},
["Encroaching Destruction"] = {
426725,
},
["Naz'jar Spiritmender Cosmetics"] = {
426728,
},
["Dream Warden Emblem"] = {
426729,
427475,
427623,
428818,
428836,
428839,
428890,
428980,
428982,
},
["Corrupting Flame"] = {
426733,
427429,
},
["Shellbreaker"] = {
426741,
},
["[DNT] Fiery Ancient Achievement Stalker - Spawn Cosmetics"] = {
426744,
},
["[DNT] Fiery Ancient Achievement Stalker - Area Trigger"] = {
426749,
},
["[DNT] Fiery Ancient Achievement Stalker - On Fire Aura"] = {
426750,
},
["[DNT] Despawn Sprucecrown and Clarelle"] = {
426755,
},
["Dungeon Assistance"] = {
426756,
},
["Borrowed Camera"] = {
426767,
426769,
},
["Void Outburst"] = {
426771,
426786,
},
["Take Picture"] = {
426772,
1283401,
},
["Naz'jar Tempest Witch Cosmetics"] = {
426774,
},
["Fire Rain"] = {
426785,
426788,
426789,
426795,
426843,
426844,
426977,
},
["Shadowy Decay"] = {
426787,
426793,
451101,
451102,
},
["Null Blast"] = {
426796,
426797,
426808,
426835,
1254900,
1254910,
1254927,
1266971,
},
["Pot Destroyed"] = {
426799,
426856,
426857,
},
["10.2 Raid - Dream - Critter - Firelands Moth - JZM"] = {
426807,
},
["Replicating Spores"] = {
426809,
},
["Gift of Urctos"] = {
426810,
432329,
},
["Shadowflame Corruption"] = {
426815,
},
["Harmless Flower"] = {
426817,
},
["PH.Melee spell"] = {
426818,
},
["Coiled Serpent Idol"] = {
426827,
426840,
427056,
427057,
427058,
},
["Range"] = {
426828,
426829,
426830,
},
["Hallowfall Scythe"] = {
426838,
426839,
429417,
429419,
432470,
},
["Cold Fusion"] = {
426845,
426846,
426849,
},
["Airlock"] = {
426853,
460685,
462053,
1246744,
},
["Nature Volley"] = {
426854,
428995,
},
["Smoking Flesh"] = {
426858,
},
["Nagrand Getaway"] = {
426859,
},
["Void earth elemental Cosmetic"] = {
426862,
},
["Flamespreader Dissolve"] = {
426864,
426867,
426868,
426870,
},
["Super Rush"] = {
426875,
426876,
},
["Greenstone Stalactite (DNT)"] = {
426877,
},
["Waxbearer"] = {
426879,
426885,
},
["Umbral Conversion"] = {
426880,
},
["[DNT] Gift Delivery"] = {
426881,
},
["Gleaming Satchel of Drake's Dreaming Crests"] = {
426882,
},
["Bonk!"] = {
426883,
432135,
456823,
1233209,
},
["Feralas Getaway"] = {
426886,
},
["Eater of Light"] = {
426887,
},
["Sunder Strike"] = {
426890,
},
["Holding a Candle"] = {
426892,
426896,
},
["Bounding Void"] = {
426893,
426938,
426968,
},
["Murder"] = {
426895,
},
["Holding a Sword"] = {
426899,
},
["[DNT] Clone Despawn"] = {
426903,
427614,
445253,
1237034,
1245147,
1266352,
},
["[DNT] Durzan Stun"] = {
426904,
},
["[DNT] Durzan Fed"] = {
426909,
},
["Recently Attuned With"] = {
426910,
},
["Holding a Letter"] = {
426915,
},
["Holding Flowers"] = {
426918,
443809,
},
["Unstable Air"] = {
426921,
},
["Holding a Book of Favors"] = {
426922,
},
["Fish Flakes"] = {
426934,
428109,
},
["[DNT] Summon Nae'dra"] = {
426935,
},
["Shimmering Clutch of Wyrm's Dreaming Crests"] = {
426937,
},
["Viridescent Bouquet of Aspect's Dreaming Crests"] = {
426939,
},
["Wax Lump"] = {
426941,
},
["Rising Gloom"] = {
426943,
},
["Fish Lift"] = {
426948,
},
["Keep Battlefield Active [DNT]"] = {
426949,
},
["Inside Secret Tunnel"] = {
426954,
},
["Springtide Dreamtalon"] = {
426955,
},
["Transform: Invisible Stalker + ImmunePC/NPC"] = {
426957,
},
["Dissolve Memory Stones"] = {
426959,
426960,
431426,
},
["Summon Dream Mote"] = {
426961,
},
["Consumed by Fire"] = {
426962,
426963,
429777,
429778,
429779,
429780,
429783,
429784,
},
["Satchel of Drake's Dreaming Crests"] = {
426966,
},
["Spatial Disruption"] = {
426974,
426982,
},
["Cinderfall"] = {
426986,
426989,
1281525,
1281526,
},
["Blazing Cinders"] = {
426991,
},
["Carrying a Barrel of Wine"] = {
427003,
},
["[DNT] Sword Trigger"] = {
427004,
},
["Leading a Puppy"] = {
427006,
},
["[DNT] Cosmetic - Intermission FX"] = {
427008,
427019,
},
["[DNT] Puppy Trigger"] = {
427009,
},
["[DNT] Rum Trigger"] = {
427013,
},
["Pip's Command"] = {
427016,
},
["[DNT] Polymorph Bomb Blocker"] = {
427018,
},
["Dream Barrier"] = {
427021,
},
["Spawn Spell - Artifact Bunny 2[DNT]"] = {
427029,
},
["Swarm Frenzy"] = {
427035,
},
["[DNT] Despawn Puppy"] = {
427039,
},
["Ochre Dreamtalon"] = {
427041,
},
["Snowfluff Dreamtalon"] = {
427043,
},
["Roska's Wind Totem"] = {
427046,
427048,
},
["Yvelyn"] = {
427050,
427051,
427827,
427839,
427845,
},
["Opportunist"] = {
427054,
427055,
436462,
444774,
456120,
},
["[DNT] Ping Current Target"] = {
427060,
},
["Ankh of Reincarnation"] = {
427064,
427071,
443858,
443988,
},
["Fyr'alath's Embrace"] = {
427075,
},
["[DNT]Dream Ephemera Infusion Kill Credit"] = {
427077,
},
["Crackling Quartz"] = {
427079,
},
["[DNT]Player Lost Dream Infusion"] = {
427083,
},
["[DNT] Fungarian Mind Rot"] = {
427085,
427094,
427095,
},
["(DNT) Knockback!"] = {
427092,
},
["Snorr"] = {
427104,
},
["Blue Bandana [DNT]"] = {
427105,
},
["Red Bandana [DNT]"] = {
427107,
},
["Purple Bandana [DNT]"] = {
427108,
},
["Rare Gem Shipment"] = {
427109,
},
["Dreambinder, Loom of the Great Cycle"] = {
427110,
},
["Diamond Shipment"] = {
427111,
},
["Web of Dreams"] = {
427113,
427209,
427212,
427796,
},
["Orange Bandana [DNT]"] = {
427115,
},
["[DNT] Nymue Energy Controller"] = {
427122,
},
["Xena, the Whimsical Whiskerfish"] = {
427125,
427126,
},
["Ensemble: Elegant Green Dragon Outerwear"] = {
427129,
},
["Moonfish Essence"] = {
427130,
},
["Sunfish Essence"] = {
427134,
},
["Attuned Angler"] = {
427145,
},
["[DNT] Sitting and Fishing"] = {
427146,
},
["Radiant Empowerment"] = {
427147,
427148,
},
["Terrifying Empowerment"] = {
427153,
427154,
},
["The Darkness"] = {
427155,
427156,
473435,
},
["Call Darkspawn"] = {
427157,
427158,
},
["Shapeshift: Sabertooth"] = {
427159,
},
["Essence Splice"] = {
427161,
427206,
},
["Shapeshift: Ohuna"] = {
427162,
},
["Channel Light"] = {
427167,
1243706,
1243714,
1243718,
1243724,
1243735,
1252131,
1252160,
},
["Shapeshift: Snapper"] = {
427169,
},
["L1 Credit [DNT]"] = {
427171,
},
["Fungal Infected"] = {
427172,
442197,
454199,
},
["Wild Experimentation"] = {
427174,
},
["Crystal Beams [DNT]"] = {
427178,
},
["Fear of the Gloom"] = {
427180,
},
["Infusing Mojo into Rush'kah"] = {
427181,
},
["Thunder Clap Visual Mod"] = {
427183,
},
["Algari Alchemist Stone"] = {
427185,
432421,
},
["Empowered Might"] = {
427187,
427192,
},
["Coiling Eruption"] = {
427197,
427201,
427204,
429184,
},
["[DNT] Charging Up That Hill Ending"] = {
427198,
},
["Vigorous Winds"] = {
427200,
427202,
427203,
},
["Set Energy to 50%"] = {
427210,
},
["Eviscerating Flames"] = {
427211,
},
["Neutralize Concoctions"] = {
427214,
},
["Dream Shackles"] = {
427215,
},
["Delugen"] = {
427222,
},
["Cinderbolt Salvo"] = {
427223,
427225,
},
["Talont"] = {
427224,
},
["Stargrazer"] = {
427226,
},
["Roska's Earth Totem"] = {
427228,
427229,
},
["[DNT] Seeking Inferno"] = {
427233,
},
["Cosmetic - Run, 500%"] = {
427236,
},
["10.2 Dream Wardens Alt Rep Buff Quick Change [DNT]"] = {
427237,
427240,
},
["Replace Death with Drown (Then Freeze)"] = {
427239,
},
["[DNT] Intermission Teleport"] = {
427243,
427244,
},
["Fungal Fist"] = {
427245,
},
["[DNT] Platform Portal Visual"] = {
427246,
},
["Food Cart Contents"] = {
427248,
430343,
},
["Commune Visual [DNT]"] = {
427249,
},
["[DNT] Durzan Go Away"] = {
427250,
},
["[DNT] Despawn Self"] = {
427251,
1223937,
},
["[DNT] Failure Teleport"] = {
427253,
},
["Bounce!"] = {
427254,
427255,
},
["Arena"] = {
427256,
},
["[DNT] Intermission Precast Periodic"] = {
427261,
},
["[DNT] Lightning Aura"] = {
427264,
},
["Cruel Dreamcarver"] = {
427265,
},
["Emerald Serpent's Ward"] = {
427266,
},
["Ouroboreal Necklet"] = {
427267,
},
["Ruby Serpent's Ward"] = {
427268,
},
["Razageth's Rage"] = {
427270,
},
["Twin Flame"] = {
427271,
427276,
1265979,
1265980,
1265991,
},
["[DNT] Durzan Guardian"] = {
427281,
},
["Dimensional Cinder"] = {
427285,
460805,
},
["Improvised Leafbed"] = {
427288,
},
["Mitzy"] = {
427289,
},
["[DNT] Durzan Guardian Aura"] = {
427291,
},
["[DNT] Spellvis for Garden Shears"] = {
427295,
},
["Flame Surge"] = {
427297,
427298,
427311,
427544,
427547,
},
["Pillaging"] = {
427300,
},
["[DNT] Platform Area Trigger Creation"] = {
427301,
434637,
434638,
},
["Spriggan Vision"] = {
427303,
},
["[DNT] Conversation Visible"] = {
427320,
},
["Charged Bombardment"] = {
427323,
427325,
427331,
427332,
432595,
432605,
},
["Natural Footing"] = {
427324,
},
["Gilgoblin Hunter"] = {
427326,
},
["Spirit Return [DNT]"] = {
427340,
430941,
},
["Projected Dream"] = {
427349,
427358,
},
["Lavasphere Traversal"] = {
427371,
},
["Posing for a Shot"] = {
427375,
},
["Dark Scars"] = {
427378,
460135,
},
["Empowered Dark Orb"] = {
427379,
450857,
},
["[DNT] Spellvis for Drakonid Brush 01"] = {
427380,
},
["Much Room Mushroom"] = {
427381,
},
["Combine the Vials"] = {
427813,
},
["Ensemble: Scarlet Zealot's Trappings"] = {
427383,
},
["Not Smiling"] = {
427385,
},
["Sides"] = {
427387,
},
["[DNT] Spellvis for Drakonid Cup"] = {
427388,
},
["[DNT] Spellvis for Drakonid Jar 01"] = {
427389,
},
["[DNT] Spellvis for Drakonid Bowl 01"] = {
427390,
},
["[DNT] Spellvis for Drafting Compass 01"] = {
427391,
},
["[DNT] Spellvis for Drakonid Fork"] = {
427392,
},
["[DNT] Spellvis for Drakonid Goblet 01"] = {
427393,
},
["Spawn Spell - Repeatable - Artifact Bunny 1[DNT]"] = {
427394,
427481,
427501,
},
["Spawn Spell - Repeatable - Artifact Bunny 2 [DNT]"] = {
427395,
427502,
},
["Spawn Spell - Repeatable - Monster Bunny 2 [DNT]"] = {
427398,
427488,
427504,
},
["Spawn Spell - Repeatable - Monster Bunny 1 [DNT]"] = {
427399,
427486,
},
["Spawn Spell - Repeatable - Rock Bunny [DNT]"] = {
427400,
427489,
427505,
},
["[DNT] Sunny Skies"] = {
427401,
},
["Crackling Crush"] = {
427402,
},
["[DNT] Respect"] = {
427405,
},
["[DNT] Fight Aura"] = {
427408,
},
["[DNT] Vernon Kill Credit"] = {
427409,
},
["[DNT] Has Sword"] = {
427410,
},
["Shadow Merged"] = {
427411,
427442,
},
["[DNT] Flower Gift Kill Credit"] = {
427412,
},
["Fervid Opposition"] = {
427413,
},
["Dousing Blast"] = {
427415,
427416,
428997,
429000,
},
["[DNT] Dump Gifts"] = {
427418,
},
["Hunt for Food"] = {
427428,
427454,
427457,
},
["Pouch of Whelpling's Dreaming Crests"] = {
427431,
},
["Adaptive Cooling Salve"] = {
427434,
},
["Crimson Glimmerfur"] = {
427435,
},
["Memory Credit [DNT]"] = {
427436,
},
["Major Finds - Artifact Transformation Controller [DNT]"] = {
427438,
},
["Spawn Spell - Repeatable - Unique Find Bunny [DNT]"] = {
427440,
427499,
428184,
},
["Major Finds - Kill Credit Controller [DNT]"] = {
427443,
},
["Light's Guidance"] = {
427445,
},
["Congealed Ooze"] = {
427451,
427452,
427674,
},
["Awaken Ooze"] = {
427456,
429344,
},
["Viscous Ooze"] = {
427458,
},
["Toxic Bloom"] = {
427459,
427460,
},
["Clutch of Wyrm's Dreaming Crests"] = {
427476,
},
["Spawn Spell - Repeatable - Artifact Bunny 2[DNT]"] = {
427485,
},
["[DNT] Fury"] = {
427492,
},
["[DNT] Making Flower Crown"] = {
427493,
},
["Torrential Fury"] = {
427498,
427500,
},
["Spawn Spell - Repeatable -  Monster Bunny 1 [DNT]"] = {
427503,
},
["Terrestrial Fury"] = {
427508,
427509,
},
["Noxious Charge"] = {
427510,
427511,
427512,
428477,
428478,
},
["Noxious Discharge"] = {
427513,
428459,
444919,
444953,
444956,
1244455,
1269169,
},
["[DNT] Conversation Debug"] = {
427520,
},
["Self-Love"] = {
427521,
},
["[DNT] Challenge to Duel"] = {
427523,
430121,
},
["[DNT] Matley Kill Credit"] = {
427524,
},
["[DNT] Choice: Challenge"] = {
427532,
},
["[DNT] Choice: Treats"] = {
427533,
},
["[DNT] Choice: Rest"] = {
427534,
},
["[DNT] Spellvis for Duck Carving 01"] = {
427537,
},
["[DNT] Spellvis for Magnifying Glass 01"] = {
427540,
},
["Mammyth"] = {
427546,
},
["Loa Shadow"] = {
427548,
},
["Imagiwing"] = {
427549,
},
["[DNT] Check Self Care Credit"] = {
427550,
},
["[DNT]Area Aura"] = {
427551,
},
["Heavy Landing"] = {
427554,
1313317,
1313319,
},
["[DNT] Sparkles"] = {
427561,
430983,
},
["Bubbling Fissure"] = {
427563,
427565,
427672,
},
["Lakeside Getaway"] = {
427568,
},
["Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
427570,
448288,
},
["Begin Ritual"] = {
427572,
},
["Loa Trial Ritual"] = {
427573,
},
["Ritual Done [DNT]"] = {
427575,
},
["Brawny Bash"] = {
427580,
427581,
},
["[DNT] Training Dummy Credit Aura"] = {
427582,
},
["Stalwart Rage"] = {
427585,
427590,
427591,
},
["Erupting Rubble"] = {
427588,
427589,
427593,
427594,
427595,
},
["Seal of Light's Fury"] = {
427596,
427597,
},
["WAShovelLoop Channel"] = {
427598,
},
["Mount Mana Ray [DNT]"] = {
427600,
},
["Dream Team Assemble"] = {
427604,
427605,
427606,
427607,
},
["Faction Override [DNT]"] = {
427608,
},
["Vial Filled"] = {
427610,
427615,
427617,
427618,
427619,
427620,
},
["Roska's Fire Totem"] = {
427611,
427613,
428523,
428525,
428541,
},
["Energized Barrage"] = {
427616,
429987,
},
["[DNT] Flower Crown"] = {
427624,
},
["Taxi Follower [DNT]"] = {
427636,
},
["Gorilla Flex"] = {
427638,
427666,
},
["Inertia"] = {
427640,
427641,
1215159,
},
["Druid of the Flame"] = {
427655,
},
["Primal Smash"] = {
427656,
427657,
427658,
427659,
427660,
},
["Festering Shockwave"] = {
427668,
},
["[DNT] Durzan Stun Aura"] = {
427673,
},
["[DNT] Relaxation Zone"] = {
427675,
},
["Alara'shinu"] = {
427676,
},
["[DNT] Cancel Relax"] = {
427677,
},
["[DNT] Relax Kill Credit"] = {
427680,
428423,
},
["Fiery Blastwave"] = {
427681,
},
["Lil' Wrathion"] = {
427682,
},
["Reign of Tyranny"] = {
427684,
427687,
1276748,
},
["Superbloom: Flag Fruit Quests [DNT]"] = {
427685,
},
["[DNT] Generate Steamy Romance Novel"] = {
427689,
},
["Pebble Pelt"] = {
427690,
427692,
},
["[DNT] Generate Lore Book"] = {
427691,
},
["[DNT] Portal Aura"] = {
427695,
},
["Spawn Spell - Tutorial - Artifact Bunny 1[DNT]"] = {
427698,
},
["[DNT] Thunderstorm"] = {
427699,
},
["I Caught Flowers!"] = {
427701,
},
["Spouting Geyser"] = {
427702,
466823,
},
["Spawn Spell - Tutorial - Monster Bunny [DNT]"] = {
427704,
},
["Health Drain (DNT)"] = {
427705,
1217575,
},
["Fatal Currents"] = {
427708,
427709,
},
["Loaned Dragonriding Mount [DNT]"] = {
427716,
428350,
428352,
428353,
428354,
428355,
428365,
428440,
},
["[DNT] Aggro Spriggans"] = {
427720,
},
["Spawn Spell - Tutorial - Rock Bunny [DNT]"] = {
427723,
},
["Salatrancer"] = {
427724,
},
["Start Convo [DNT]"] = {
427730,
428560,
428701,
436862,
436917,
436920,
},
["Looted Keepsake"] = {
427731,
},
["Fel Visual [DNT]"] = {
427734,
1253165,
},
["Distance Tracker [DNT]"] = {
427749,
435344,
435426,
435427,
438612,
1215177,
},
["Winter's Surge"] = {
427759,
427760,
427761,
427762,
427763,
},
["Geysers"] = {
427771,
},
["A Fire Inside"] = {
427775,
427918,
1224451,
},
["Deflecting Dance"] = {
427776,
427901,
},
["Heartseeker Mana Ray"] = {
427777,
},
["[DNT] Heart Visuals"] = {
427778,
428645,
},
["Eyes For You Only"] = {
427779,
},
["Summon Date Simulation Modulator"] = {
427782,
},
["Shooting Fire [DNT]"] = {
427784,
},
["Shoot Fire at Air Target [DNT]"] = {
427786,
},
["[DNT] Casting Rebirth"] = {
427787,
},
["[DNT] Donate 1"] = {
427788,
},
["[DNT] Donate 2"] = {
427789,
},
["[DNT] Donate 3"] = {
427790,
},
["[DNT] Donate 4"] = {
427791,
},
["Dash of Chaos"] = {
427793,
428160,
428393,
},
["Never Say Die"] = {
427794,
},
["Fury of the Dream"] = {
427795,
},
["Impossibly Rare Boar Liver of Pristine Perfection"] = {
427797,
427801,
},
["Moruud"] = {
427798,
},
["[DNT] Ringing Bell"] = {
427799,
},
["[DNT] Group Cheer"] = {
427806,
},
["[DNT] Defeated RP VO"] = {
427809,
},
["[DNT] Smolderon + Fyrakk Defeated RP Conversation"] = {
427811,
},
["[DNT] Donate 4 - Tracker"] = {
427814,
},
["[DNT] Donate 3 - Tracker"] = {
427815,
},
["[DNT] Donate 2 - Tracker"] = {
427816,
},
["[DNT] World State Script"] = {
427818,
},
["[DNT] Create Item - Generic"] = {
427819,
},
["[DNT] Visible Aura"] = {
427820,
},
["Flame Disguised"] = {
427821,
},
["[DNT] Spellvis for Painter's Palette 01"] = {
427822,
},
["Entropic Reckoning"] = {
427823,
427828,
427852,
427854,
},
["Sargerite Shard"] = {
427824,
},
["[DNT] Smell Visual"] = {
427829,
},
["[DNT] Send O.D.I.E."] = {
427830,
},
["Crystal Ping [DNT]"] = {
427831,
427832,
427833,
427834,
427835,
},
["Immunity Empowerment"] = {
427836,
},
["Gearmorang"] = {
427837,
427841,
427861,
427864,
427877,
427889,
},
["[DNT] Reset Kill Count"] = {
427838,
},
["Reactive Spores"] = {
427842,
},
["[DNT] Boar Liver Scenario Marker"] = {
427843,
},
["Coalesced Moonlight"] = {
427844,
},
["[DNT] Reveal Clues"] = {
427847,
},
["Looted Helm"] = {
427849,
},
["[DNT] Technoscrying - WQ"] = {
427850,
},
["Crystal Visible [DNT]"] = {
427855,
},
["Unbridled Void"] = {
427865,
427869,
},
["Exposed Void"] = {
427872,
427879,
427880,
427882,
427883,
1226709,
1228151,
},
["[DNT] Stitches Scenario Marker"] = {
427874,
},
["Crystal Credit [DNT]"] = {
427881,
},
["Fan the Forge"] = {
427894,
},
["Cinderbolt Storm"] = {
427899,
427919,
427920,
427921,
427922,
439640,
},
["[DNT] Pumpkin Scenario Marker"] = {
427923,
},
["Pip Copies"] = {
427925,
427926,
427927,
},
["Crystal Location [DNT]"] = {
427935,
},
["Item 1 - Apply/Maintain Aura"] = {
427936,
},
["10.2.5 AA Dowsing - Item 1 - 2. Summon"] = {
427937,
},
["Poisoning"] = {
427938,
1265510,
1265516,
1265518,
1265520,
1265521,
1265522,
},
["Moonberry's Many Mischief Makers"] = {
427939,
},
["Item 2 - Apply/Maintain Aura"] = {
427941,
},
["10.2.5 AA Dowsing - Item 2 - 2. Summon"] = {
427942,
},
["Item 3 - Apply/Maintain Aura"] = {
427943,
},
["10.2.5 AA Dowsing - Item 3 - 2. Summon"] = {
427944,
},
["First Light"] = {
427946,
},
["Lucid Miasma"] = {
427949,
428012,
428474,
},
["Seal of Flame"] = {
427950,
427951,
427952,
1230657,
1230658,
},
["Current Target RP Point [DNT]"] = {
427953,
},
["[DNT] Aura - Disable Autoattack"] = {
427959,
},
["[DNT] Prototype - Attack 01"] = {
427961,
},
["Blazing Bond"] = {
427964,
},
["Reveal Felspreaders [DNT]"] = {
427965,
},
["Sleuthing with Snagglebolt"] = {
427966,
427967,
430204,
430205,
},
["Charm of Kevo ya Siti"] = {
427968,
},
["Summon Swoggers"] = {
427972,
427973,
},
["Fire Orb"] = {
427977,
428553,
428556,
428558,
443918,
},
["Infusion Unlock Tracking Quest [DNT]"] = {
427978,
},
["[DNT] Hogger Scenario Marker"] = {
427981,
},
["[DNT] Prototype - Attack Generic"] = {
427990,
},
["Sentry Flare"] = {
427993,
433949,
},
["Sizzling Swoggers"] = {
427995,
},
["Jaws"] = {
427996,
},
["[DNT] Hakkar Scenario Marker"] = {
427997,
},
["[DNT] Prototype - Attack 02"] = {
427998,
},
["Enter the Hall of Awakening"] = {
428002,
459284,
},
["Jeweled Copper Scarab"] = {
428005,
},
["Call Romuul"] = {
428007,
428008,
431236,
},
["Light Blast"] = {
428011,
448158,
1264696,
},
["Incognitro, the Indecipherable Felcycle"] = {
428013,
},
["Swog March"] = {
428015,
428016,
},
["Exit the Hall of Awakening"] = {
428017,
},
["Thread of Power"] = {
428022,
443201,
443211,
443221,
452596,
452604,
452612,
452620,
},
["Dream's Wrath"] = {
428023,
428055,
},
["Please Clap [DNT]"] = {
428040,
},
["Generator Teleports [DNT]"] = {
428044,
},
["Mark of the Boreal Dreamtalon"] = {
428045,
},
["Shock Orb"] = {
428046,
428048,
},
["Swog Champion"] = {
428049,
},
["Mark of the Auroral Dreamtalon"] = {
428050,
},
["Golden Regal Scarab"] = {
428060,
},
["Jeweled Sapphire Scarab"] = {
428062,
},
["Jeweled Jade Scarab"] = {
428065,
},
["Overpowering Roar"] = {
428066,
},
["Hateforged Blazecycle"] = {
428067,
},
["Voidfire Deathcycle"] = {
428068,
1231057,
},
["Appear / Vanish"] = {
428070,
},
["Tempest Strikes"] = {
428071,
428078,
},
["[DNT] Dream Ephemera Reset"] = {
428073,
},
["Dream Walk"] = {
428077,
428102,
428641,
431820,
},
["Ensemble: Burden of Unrelenting Justice"] = {
428081,
},
["Glacial Fusion"] = {
428082,
428083,
428084,
},
["[DNT] Southshore vs Tarren Mill Scenario Marker"] = {
428085,
},
["Murloc Jump Charge"] = {
428087,
428107,
},
["Heritage Troll 1st Pass Info Dump [DNT]"] = {
428091,
428093,
},
["Whelpling's Dreaming Crest"] = {
428095,
},
["[DNT] Fish 1 Ridden"] = {
428098,
},
["[DNT] Guardian: Scenario Summon"] = {
428099,
},
["Pulling..."] = {
428101,
428123,
},
["[DNT] Fish 2 Ridden"] = {
428104,
},
["[DNT] Fish 3 Ridden"] = {
428105,
},
["[DNT] Fish 4 Ridden"] = {
428106,
},
["Nae'dra Nibbles"] = {
428110,
},
["Water Puddle"] = {
428114,
},
["Self - Reward World Text [DNT] + Cooldown"] = {
428115,
},
["Unlimited Wax"] = {
428117,
},
["[DNT] Prototype - Minus Attack"] = {
428118,
},
["Ensemble: Wastewander Tracker's Kit"] = {
428119,
},
["Lava Cannon"] = {
428120,
429114,
449129,
449130,
449167,
449169,
},
["Glorious Medal of Honor"] = {
428121,
432165,
},
["Fae Lens"] = {
428124,
},
["Camoflauged"] = {
428125,
},
["[DNT] Bomb Credit"] = {
428127,
},
["[DNT] Spellvis for Dragon Sign Placard 01"] = {
428129,
},
["[DNT] Prototype - Attack 03"] = {
428136,
},
["Spatial Compression"] = {
428139,
428148,
428207,
},
["[DNT] Summon Faerie Dragon"] = {
428141,
},
["[DNT]Dragon Green Cast Hand Low"] = {
428145,
},
["Low Speed Collision"] = {
428147,
428152,
428156,
428157,
428159,
428163,
},
["Stirring Shadowbinding Rune"] = {
428153,
},
["[DNT] Test Conversation"] = {
428154,
434615,
434617,
434618,
434619,
434620,
434621,
434623,
434813,
434815,
434816,
434817,
434818,
434819,
434821,
434822,
463983,
464222,
},
["[DNT] Prototype - Enemy Spell 01"] = {
428158,
},
["[DNT] Cinder Q'onzu Transformation"] = {
428162,
},
["[DNT] Guardian: Dagran Thaurissan II"] = {
428164,
428165,
},
["[DNT] Guardian: Magni Bronzebeard"] = {
428166,
428167,
},
["Suffocating"] = {
428168,
},
["[DNT] Scalding Mornbrew Scenario Marker"] = {
428176,
},
["Growing Infestation"] = {
428177,
},
["Unstable Affinity"] = {
428179,
},
["Scalding Mornbrew"] = {
428180,
429916,
455019,
},
["Omni Storm"] = {
428181,
428197,
428198,
428199,
},
["[DNT] Summon Spiders"] = {
428185,
},
["Spider Burst"] = {
428186,
428187,
},
["Unraveling Sands"] = {
428188,
428191,
436523,
436524,
1232807,
1232808,
},
["Mueh'zala's Icon"] = {
428189,
},
["Call Lilian"] = {
428190,
},
["Mueh'zala's Icon [Remove] [DNT]"] = {
428192,
},
["[DNT] Q'onzu Revert Transformation"] = {
428193,
},
["Reins of Anu'relos, Flame's Guidance"] = {
428195,
},
["Scalding Thrown-brew"] = {
428196,
},
["Scrap Song"] = {
428202,
428204,
428212,
428213,
428242,
428670,
430016,
430017,
},
["Arachnid Annihilation"] = {
428203,
},
["Spore Image"] = {
428205,
428206,
},
["[DNT] Reset"] = {
428210,
460431,
461729,
463600,
1266955,
},
["[DNT] Durzan Go Away Test"] = {
428211,
},
["[DNT] Prototype - Ability 2"] = {
428214,
428250,
},
["Summon Orbs"] = {
428215,
428217,
428870,
428875,
},
["Lilian is Following"] = {
428216,
},
["Ensemble: Drakebreaker's Plate Armor"] = {
428218,
},
["Soulburn Aura"] = {
428219,
428245,
},
["[DNT] Summon Daughter Validate"] = {
428220,
},
["Ensemble: Scalewarden's Plate Armor"] = {
428222,
},
["Candle Sanctuary"] = {
428225,
},
["Scars of Suffering"] = {
428232,
},
["Ensemble: Drakebreaker's Mail Armor"] = {
428234,
},
["Ensemble: Scalewarden's Mail Armor"] = {
428236,
},
["Exhaust Vents"] = {
428239,
428819,
428820,
429467,
443954,
445541,
462372,
471583,
471646,
},
["Ensemble: Drakebreaker's Leather Armor"] = {
428240,
},
["Demon Hide"] = {
428241,
432671,
},
["[DNT] Summon Scalding Mornbrew Keg"] = {
428244,
},
["Ensemble: Scalewarden's Leather Armor"] = {
428246,
},
["Ensemble: Drakebreaker's Cloth Armor"] = {
428247,
},
["Ensemble: Scalewarden's Cloth Armor"] = {
428248,
},
["[DNT] Hide Me"] = {
428249,
},
["[DNT] Big Relax Kill Credit"] = {
428251,
},
["[DNT] Slippery Missiles"] = {
428253,
428254,
430357,
},
["Expedition Jumper Cables"] = {
428256,
},
["Arsenal: Dreakbreaker's Spiked Hammer"] = {
428259,
},
["Arsenal: Drakebreaker's Club"] = {
428260,
},
["Arsenal: Drakebreaker's Spiked Hammer"] = {
428262,
},
["Arsenal: Drakebreaker's Knife"] = {
428264,
},
["Arsenal: Drakebreaker's Warglaive"] = {
428265,
},
["Underhanded Track-tics"] = {
428268,
429093,
429138,
442334,
},
["Arsenal: Drakebreaker's Axe"] = {
428270,
},
["Arsenal: Drakebreaker's Shield"] = {
428272,
},
["Woven Resonance"] = {
428273,
},
["Arsenal: Drakebreaker's Polearm"] = {
428274,
},
["Arsenal: Drakebreaker's Greatsword"] = {
428275,
},
["Arsenal: Drakebreaker's Stave"] = {
428277,
},
["Reset Seedplanting Diminishing Returns"] = {
428280,
},
["Self - Reset Seedplanting Diminishing Returns"] = {
428282,
},
["Tutorial - Started Q02 [DNT]"] = {
428284,
},
["Arsenal: Drakebreaker's Offhand"] = {
428286,
},
["Arsenal: Drakebreaker's Wand"] = {
428287,
},
["Accompanied by Vyranoth [dnt]"] = {
428288,
428290,
},
["Arsenal: Drakebreaker's Gun"] = {
428289,
},
["Optimize Build"] = {
428292,
},
["Trident Flurry"] = {
428293,
428294,
},
["[DNT] Spellvis for Djaradin - Broken Torch 01"] = {
428295,
},
["[DNT] Spellvis for Djaradin - Bloody Mug"] = {
428296,
},
["Dynamite Cosmetic [DNT]"] = {
428298,
},
["[DNT] Spellvis for Djaradin - Ancient Bolt 01"] = {
428299,
},
["[DNT] Spellvis for Djaradin - Deteriorated Banner 01"] = {
428300,
},
["Arsenal: Scalewarden's Gun"] = {
428301,
},
["Arsenal: Scalewarden's Wand"] = {
428302,
},
["[DNT] Spellvis for Djaradin - Brittle Leather 01"] = {
428303,
},
["Arsenal: Scalewarden's Offhand"] = {
428305,
},
["Arsenal: Scalewarden's Stave"] = {
428306,
},
["[DNT] Spellvis for Djaradin - Dessicated Scroll 01"] = {
428307,
},
["Arsenal: Scalewarden's Greatsword"] = {
428308,
},
["Water Flower"] = {
428309,
},
["[DNT] Spellvis for Djaradin - Necklace 01"] = {
428310,
},
["Arsenal: Scalewarden's Polearm"] = {
428311,
},
["[DNT] Spellvis for Djaradin - Amulet 01"] = {
428312,
},
["Arsenal: Scalewarden's Shield"] = {
428313,
},
["Accompanied by Vyranoth Cancel  [dnt]"] = {
428314,
},
["Arsenal: Scalewarden's Axe"] = {
428315,
},
["[DNT] Spellvis for Djaradin - Trinket 01"] = {
428317,
},
["Arsenal: Scalewarden's Warglaive"] = {
428318,
},
["Arsenal: Scalewarden's Dagger"] = {
428319,
},
["[DNT] Leper Gnomes Scenario Marker"] = {
428320,
},
["Arsenal: Scalewarden's Mace"] = {
428321,
},
["Arsenal: Scalewarden's Club"] = {
428322,
},
["Arsenal: Scalewarden's Shortsword"] = {
428323,
},
["[DNT] Cancel Order Up"] = {
428325,
},
["[DND] Altar Spawn In Effect"] = {
428330,
},
["Summon Leper Gnomes"] = {
428333,
428335,
},
["Molten Sting"] = {
428338,
428339,
430044,
},
["[DNT] Scene: Play Placeholder"] = {
428340,
465231,
473863,
1213938,
1216165,
},
["Molten Claws"] = {
428345,
},
["Summon Ink Boss"] = {
428346,
428347,
428348,
428349,
428356,
428357,
428590,
},
["Fel Invocation"] = {
428351,
},
["Melting Stomp"] = {
428360,
},
["[DNT] Send O.D.I.E. Find Crown"] = {
428368,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 10+ Seconds (DTM)"] = {
428369,
},
["[DNT] Summon Scalding Mornbrew Keg - Steam 5+ Seconds (DTM)"] = {
428370,
},
["[DNT] Kill Credit: Departure Witnessed"] = {
428371,
},
["[DNT] Tour Credit"] = {
428372,
},
["Focused Tempest"] = {
428374,
428375,
428376,
},
["Punt!"] = {
428378,
428386,
428418,
430631,
430632,
443826,
454564,
460648,
1214313,
1214314,
1223347,
1223407,
1243709,
1249062,
1249063,
1250046,
1250047,
1252951,
1252977,
1253089,
1292522,
1330890,
},
["Looted Candle"] = {
428379,
453791,
},
["Kill Credit to Tap List - Prophet [DNT]"] = {
428385,
},
["Terrifying Pace"] = {
428387,
428389,
},
["Prepare to Trigger FBB [DNT]"] = {
428390,
},
["Generic - Cannot Follow Player"] = {
428391,
},
["Spiteful Reconstitution"] = {
428394,
},
["Blooming"] = {
428398,
1246343,
},
["Blotting Barrage"] = {
428399,
428401,
428405,
428406,
428407,
},
["Exploding Core"] = {
428400,
},
["Grimy"] = {
428403,
428531,
},
["Blotting Darkness"] = {
428404,
},
["Channel: Ancient Channel Green Magic [DNT]"] = {
428408,
},
["Summon Treasure"] = {
428411,
428432,
430742,
433657,
433661,
452835,
452851,
452852,
462631,
462632,
465330,
469206,
469335,
1213906,
1213907,
1213908,
1213909,
1216180,
1216854,
1217086,
1217428,
1238068,
1247231,
1247232,
1247238,
1247239,
1247240,
1247241,
1247242,
1247243,
1247245,
1247246,
1247248,
1257001,
1257002,
1259133,
1259134,
1259272,
1271461,
1278145,
1278146,
1280878,
1286133,
1294167,
1294169,
1298265,
1299575,
1309593,
1309594,
1309622,
1309623,
1309809,
1314035,
1317775,
1320397,
1322662,
1322663,
1322664,
1322665,
1322666,
},
["It's Pummeling Time!"] = {
428412,
},
["Fizz Buzz"] = {
428413,
428414,
},
["Vision of the Auchenai"] = {
428417,
430922,
},
["[DNT] Research - Site 02 - Aura"] = {
428419,
},
["Gone Fishing"] = {
428420,
},
["[DNT] Cancel Fishing"] = {
428421,
},
["[DNT] Goggles"] = {
428422,
},
["Maladaar Teleport [DNT]"] = {
428436,
},
["Rope Bindings - Akuda [DNT]"] = {
428443,
},
["[DNT] Pumpkin Ping"] = {
428445,
},
["Spawn Spell - Unique Find Bunny [DNT]"] = {
428446,
},
["Rope Bindings - Otharia [DNT]"] = {
428447,
},
["Timerunner's Bandage"] = {
428448,
},
["[DNT] Get Plagued"] = {
428449,
},
["Infernal Presence"] = {
428453,
428455,
},
["Arsenal: Stormrider's Stormhammers"] = {
428460,
},
["Cancel All Candles [DNT]"] = {
428467,
430876,
},
["Waking Decimation"] = {
428471,
},
["Wind Tunnel Visual [DNT]"] = {
428475,
},
["Wind Cower Visual [DNT]"] = {
428476,
},
["Lucid Vulnerability"] = {
428479,
},
["Exhilarating Execution"] = {
428486,
428487,
428488,
},
["Chaotic Disposition"] = {
428492,
428493,
},
["[DNT] Rose Buff"] = {
428494,
},
["Rose of Romance"] = {
428495,
},
["[DNT] Teleport to Scenario"] = {
428496,
433190,
465496,
},
["Blazing Crescendo"] = {
428508,
428519,
428520,
428535,
},
["Ingredient A Visual"] = {
428509,
},
["Pulsing Shadow"] = {
428510,
},
["Ingredient B Visual"] = {
428511,
},
["Ingredient C Visual"] = {
428512,
},
["Ingredient D Visual"] = {
428513,
},
["Diabolic Ritual"] = {
428514,
470479,
},
["Cloven Souls"] = {
428517,
},
["Secrets of the Coven"] = {
428518,
},
["Demonic Art: Overlord"] = {
428524,
},
["Ink Blast"] = {
428526,
},
["Shadow Aura (DNT)"] = {
428529,
},
["Murk Spew"] = {
428530,
},
["Cleanup After Cutscene TPT [DNT]"] = {
428534,
},
["10.2.5 AA Technoscrying - Scenario - Step 6578 - Conversation - Hidden Runes Instructions"] = {
428536,
},
["10.2.5 AA Technoscrying - Scenario - Step 6195 - Conversation - Relic Analysis Instructions"] = {
428537,
},
["Combat Checker"] = {
428539,
437423,
1249144,
},
["Harmonizing"] = {
428540,
447482,
456491,
},
["[DNT] Mythic Add Energy Controller"] = {
428543,
},
["Treants of the Moon"] = {
428544,
},
["Tremorsense"] = {
428546,
428551,
429264,
429276,
431696,
},
["Scrap Cube"] = {
428547,
428555,
},
["[DNT] Teleport Out of Scenario Completed"] = {
428550,
},
["Cancel Fire Totem [DNT]"] = {
428552,
},
["[DNT] RP Scene"] = {
428554,
1281314,
1282065,
},
["Illuminated Sigils"] = {
428557,
428595,
},
["Tiki Mask Visual"] = {
428559,
},
["Launch Feast"] = {
428562,
},
["Flame Suffusion"] = {
428564,
428566,
},
["Summon Mother of Chaos"] = {
428565,
},
["Summon Overlord"] = {
428571,
},
["Launch Hunt"] = {
428573,
},
["Launch Siege"] = {
428574,
},
["Launch WQ"] = {
428575,
},
["Launch Vaults"] = {
428576,
},
["Launch Researchers"] = {
428578,
},
["Launch Sniffenseeking"] = {
428579,
},
["Launch Suffusion"] = {
428580,
},
["Launch Time Rift"] = {
428581,
},
["Launch Dreamsurge"] = {
428582,
},
["Launch Superbloom"] = {
428583,
},
["Launch Emerald Bounty"] = {
428584,
},
["[DNT] Green Hills Scenario Marker"] = {
428585,
},
["Fel Spreader Decal [DNT]"] = {
428586,
},
["Echo of Nihilam"] = {
428587,
},
["Aggravating Sound"] = {
428588,
},
["Sparring Aura: Attack2H [DNT] - interruptable"] = {
428592,
},
["Attack2H>CombatWound - interruptable"] = {
428593,
},
["Deluge of Filth"] = {
428594,
428616,
428617,
428618,
428619,
428632,
},
["Launch Fallback"] = {
428599,
449866,
},
["Ascending Flame"] = {
428603,
},
["Flameforge"] = {
428605,
},
["Live by the Glaive"] = {
428607,
428608,
},
["[DNT] Hold Camera"] = {
428614,
471546,
},
["Gushing Ink"] = {
428621,
428627,
428809,
},
["Feather of the Smoke Red Moon"] = {
428622,
},
["Encroaching Growth Beam"] = {
428624,
},
["Stormrider Ping <DNT>"] = {
428630,
},
["[DNT] Giant Robo Rust"] = {
428635,
},
["Wearing Rush'kah"] = {
428638,
448177,
},
["Comforted"] = {
428643,
},
["Exit the Halls of Awakening"] = {
428649,
},
["Burning Backlash"] = {
428650,
},
["Chocolate Frenzy"] = {
428653,
},
["The Light of Elune"] = {
428655,
},
["Cancel All Holding Ingredient Auras [DNT]"] = {
428662,
},
["[DNT]Cosmetic Salute"] = {
428664,
},
["[DNT]Cosmetic Fireball"] = {
428666,
},
["Revealing the Omens"] = {
428667,
},
["Cleansing Flux"] = {
428668,
428672,
428674,
428694,
429332,
431368,
},
["[DNT] Void Zone - Creature Control - Aura - Disable Autoattack"] = {
428671,
},
["[DNT]Cosmetic Flamestrike"] = {
428675,
428676,
428677,
},
["11.0 Dungeon - Kobold - Track Indicator - JZM"] = {
428678,
},
["Arsenal: Whispering Temple Blades"] = {
428681,
},
["Event if Gilneas Reclaim Q3a/b Both Accepted [DNT]"] = {
428684,
},
["Flame Drop"] = {
428689,
},
["Air Bubble"] = {
428690,
430239,
465541,
1306514,
1306516,
},
["Lob Slumberfruit"] = {
428702,
},
["The Machine Calls"] = {
428704,
},
["[DNT]Create Mini-Boss Location"] = {
428705,
1226845,
1226846,
},
["Igneous Hammer"] = {
428711,
},
["Group Visible [DNT]"] = {
428712,
},
["[DNT]Kagan Dummy"] = {
428714,
},
["Objective 1 - Step 3 Event [DNT]"] = {
428719,
},
["Weed Ring"] = {
428725,
},
["Objective 2- Step 3 Event [DNT]"] = {
428727,
},
["Weed Ring Attacker Ping"] = {
428729,
},
["Harmony of the Grove"] = {
428731,
428735,
428737,
},
["Ensemble: Heritage of the Draenei"] = {
428734,
1270287,
},
["Cinder of Companionship"] = {
428736,
},
["Ensemble: Additional Tokens of Telhamat"] = {
428742,
},
["Ensemble: Additional Tokens of Lost Embaari"] = {
428744,
},
["Ensemble: Endurance of Temple Telhamat"] = {
428745,
},
["Flamespawn"] = {
428748,
428749,
},
["[DNT] Ahh, Bees!"] = {
428752,
},
["[DNT] Druid Owl RP Ability"] = {
428757,
},
["Port [DNT]"] = {
428759,
},
["Mount Block"] = {
428760,
},
["Feather Bomb"] = {
428765,
428766,
428767,
428770,
},
["Divine Prayer Beads"] = {
428768,
},
["Aiding the Accord Accepted"] = {
428772,
},
["Uninteractible Dummy Spell"] = {
428777,
428778,
},
["Rescued Whelp"] = {
428781,
},
["Scarab's Shell"] = {
428788,
},
["Archaeology Supplies"] = {
428790,
},
["Gigantifier"] = {
428791,
},
["Cancel Carrying Supplies [DNT]"] = {
428798,
},
["[DNT]Cosmetic Forge Blast"] = {
428799,
},
["[DNT]Forge Cosmetic Missile"] = {
428800,
},
["Knick of Time"] = {
428802,
428803,
},
["Purified [DNT]"] = {
428808,
},
["Dancing Dreamtalon Kits Summon 2 NE[DNT]"] = {
428810,
},
["Dancing Dreamtalon Kits Summon 3 NW[DNT]"] = {
428811,
},
["Purifier Death [DNT]"] = {
428812,
},
["Dancing Dreamtalons"] = {
428814,
428883,
},
["Rose of Friendship"] = {
428817,
},
["Generic Hint"] = {
428821,
},
["Verdant Eruption"] = {
428822,
428823,
428825,
428834,
},
["Dancing Dreamtalon Kits Summon 1 N[DNT]"] = {
428824,
},
["Rose of Purity"] = {
428826,
},
["Rose of Joy"] = {
428827,
},
["Grounding"] = {
428829,
428854,
428860,
443957,
},
["Rose of Independence"] = {
428830,
},
["Rose of Dreams Fulfilled"] = {
428831,
},
["Rose of Tragedy"] = {
428832,
},
["[DNT]Make the Kits Dance"] = {
428833,
},
["[DNT] Licking Salt"] = {
428835,
},
["Power of Nature"] = {
428859,
428866,
449001,
},
["[DNT] Superbloom Dome Area Trigger Visual"] = {
428862,
},
["Dancing Dreamtalon Kits Summon 1 N BUNNY"] = {
428867,
},
["Putrid Roar"] = {
428868,
},
["Activate Ventilation"] = {
428871,
428877,
},
["[DNT]Dreamtalon Kit 1 Maintain"] = {
428873,
},
["[DNT]Dreamtalon Kit 2 Maintain"] = {
428874,
},
["[DNT]Dreamtalon Kit 3 Maintain"] = {
428876,
},
["Smash Rock"] = {
428879,
},
["Grounding Suppression"] = {
428880,
},
["[DNT] Summon Tiger"] = {
428882,
},
["Shard Storm"] = {
428884,
},
["Artifact Delivery for Zenata!"] = {
428891,
},
["Stonebreaker Strike"] = {
428894,
},
["Ashen Devastation"] = {
428896,
428901,
428902,
428904,
},
["Forsaken Attack [DNT]"] = {
428897,
},
["Sprouting Dreamtrove"] = {
428903,
},
["Budding Dreamtrove"] = {
428905,
},
["Blossoming Dreamtrove"] = {
428906,
},
["Auctioned Page"] = {
428910,
},
["Soul-Etched Circles"] = {
428911,
},
["[DNT] Apply Costume"] = {
428923,
471666,
},
["Clenching Tentacles"] = {
428926,
428939,
428942,
},
["Bulk Auctioneering"] = {
428928,
428978,
428981,
},
["Leaving Superbloom"] = {
428931,
},
["Premonition of Insight"] = {
428933,
438734,
},
["Premonition of Solace"] = {
428934,
438854,
443526,
459971,
},
["Cosmetic - Holy Precast and Holy Flash Cast [DNT]"] = {
428945,
},
["Ashen Asphyxiation"] = {
428946,
},
["Malfunctioning Safety Rope"] = {
428947,
},
["Vibrant Flourish"] = {
428948,
428949,
428951,
},
["Zenata Delivery Conversationn [DNT]"] = {
428950,
},
["Waxbeard Kill Taunt [DNT]"] = {
428953,
},
["Darkflame Shades"] = {
428954,
430441,
},
["[DNT] Sprucecrown Beam"] = {
428955,
},
["Molten Gauntlet"] = {
428962,
428963,
428964,
},
["Shadow Gauntlet"] = {
428965,
428966,
428967,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 0.75, Up 0.2) - Pets"] = {
428975,
},
["[DNT] Force Walk"] = {
428976,
},
["Vicious Thicket"] = {
428987,
428992,
},
["Elemental Death [DNT]"] = {
428990,
},
["Loot Page"] = {
429004,
},
["Trial of the Loa"] = {
429013,
448476,
},
["Presence of Change"] = {
429015,
},
["Corrupting Blades"] = {
429016,
429017,
},
["Candle Disperse"] = {
429019,
},
["[DNT] Summon Mount Set [Dragonriding]"] = {
429022,
},
["Corruption Overload"] = {
429029,
},
["Everlasting Blaze"] = {
429032,
},
["Valdrakken Teleport to Central Encampment"] = {
429033,
},
["Portal to Central Encampment"] = {
429034,
},
["Stormflurry Totem"] = {
429036,
429037,
},
["Stun Visuals - Cloudsong [DNT]"] = {
429042,
},
["Raining Darkness"] = {
429046,
429047,
429049,
},
["Plucky Duckling"] = {
429053,
},
["Wild Duckling"] = {
429055,
},
["Endmite"] = {
429058,
},
["Delay for Stun Visuals - Cloudsong [DNT]"] = {
429059,
},
["[DNT] Fiery Entrance"] = {
429060,
429065,
},
["Transform Invisible [DNT]"] = {
429061,
1281991,
},
["Concentrated Foliage"] = {
429062,
},
["Leyhart"] = {
429064,
},
["Relieving Frustration"] = {
429066,
},
["Fol'ya Pup"] = {
429068,
},
["Sapnibbler"] = {
429070,
},
["Molten Stone Barrier"] = {
429071,
},
["Annihilan's Bellow"] = {
429072,
},
["Scarlapod"] = {
429073,
},
["Cobbleshell"] = {
429074,
},
["[DNT] Threat Assignment"] = {
429076,
},
["Stun Visuals - Gnarlroot [DNT]"] = {
429080,
},
["Mueh'zala Aura"] = {
429081,
},
["Delay for Stun Visuals - Gnarlroot [DNT]"] = {
429082,
},
["Stun Visuals - Elderbranch [DNT]"] = {
429084,
},
["Delay for Stun Visuals - Elderbranch [DNT]"] = {
429085,
},
["Reset Trigger"] = {
429089,
},
["[DNT] Special Attack Enable Aura"] = {
429094,
},
["It's Gonna Blow! [DNT]"] = {
429095,
429096,
},
["[DNT] Invis Vision"] = {
429097,
473228,
},
["Lukou Aura (DNT)"] = {
429100,
},
["Master Zone Scenario Controller"] = {
429102,
445299,
450755,
},
["Master Zone Scenario Advance"] = {
429104,
445296,
450753,
},
["Lumbering Slam"] = {
429108,
429180,
},
["Restoring Metals"] = {
429109,
},
["Alloy Bolt"] = {
429110,
},
["[DNT] Void Zone - Creature Control - Spawn Spell"] = {
429111,
},
["Master Zone Scenario Shutdown"] = {
429112,
445298,
450751,
},
["Infernal Vitality"] = {
429115,
434559,
},
["[DNT] Periodic Scaling Spawn"] = {
429126,
429371,
429464,
429471,
432097,
432336,
432337,
432342,
433320,
433393,
433394,
436164,
436165,
436166,
436167,
440109,
440110,
440111,
440112,
445775,
445888,
463177,
464057,
1218296,
1234204,
1234205,
1234206,
1234207,
1237383,
},
["[DNT] Summon Envoy Spirit"] = {
429129,
},
["Infernal Bulwark"] = {
429130,
434561,
},
["Fire Barrage"] = {
429131,
429134,
1287790,
1287791,
1287792,
1287796,
},
["[DNT] Elemental Barrage - Fire"] = {
429132,
},
["Rune of Shadowbinding"] = {
429136,
},
["Concentrated Sophic Vellum"] = {
429137,
429239,
},
["Glyph of the Lunar Chameleon"] = {
429140,
429149,
},
["The Lunar Chameleon"] = {
429141,
},
["[DNT] Update Phases on Aura Removed"] = {
429148,
},
["Twisting Singe"] = {
429153,
},
["Set ImmuneNPC OFF"] = {
429161,
},
["Astral Heat"] = {
429166,
},
["Terrifying Vision"] = {
429172,
},
["Aquablast"] = {
429176,
},
["Summon Wyrmtongue Peddler"] = {
429181,
},
["[DNT] Blazing Soul"] = {
429185,
},
["[DNT] Normal Loot"] = {
429186,
429702,
},
["[DNT] Elite Loot"] = {
429187,
},
["[DNT] Rare Elite Loot"] = {
429188,
},
["[DNT] Zone Boss Loot"] = {
429189,
463134,
463142,
},
["Romantic Sunset"] = {
429190,
},
["Maintain Romantic Sunset"] = {
429191,
},
["Fireflies at Midnight"] = {
429192,
},
["[DNT] Ram Brother Butting"] = {
429193,
},
["Maintain Fireflies at Midnight"] = {
429194,
},
["Maintain Rainstorm"] = {
429197,
},
["Dancer Lukou Aura (DNT)"] = {
429203,
},
["Invisible Channel Beam [DNT]"] = {
429205,
},
["[DNT] Witness Ram Brothers Reunited"] = {
429208,
},
["Champion of the Glaive"] = {
429211,
},
["Sunstrider's Flourish"] = {
429214,
429216,
436465,
},
["Bounteous Bloom"] = {
429215,
},
["Blessing of the Emerald Dream"] = {
429219,
429223,
429226,
429929,
429943,
},
["[DNT] Sound Smoketest Beam"] = {
429220,
},
["Alacritous Spores"] = {
429225,
},
["Durability of Nature"] = {
429227,
},
["Tinkmaster's Shield"] = {
429230,
429231,
429232,
436466,
},
["Unbound Order(Other, Self)"] = {
429235,
},
["[DNT] Replay Conversation"] = {
429236,
463898,
},
["Coagulated Genesaur Blood"] = {
429244,
},
["Primal Genesis"] = {
429246,
},
["Found Special Rock [DNT]"] = {
429253,
},
["Aqueous Dowsing"] = {
429257,
429648,
429649,
429650,
},
["[DNT] Local Stories Quest Unlock"] = {
429258,
},
["Aqueous Enrichment"] = {
429262,
},
["Heeeelllp!!!"] = {
429266,
},
["Xeri'tac's Defense"] = {
429267,
429268,
429594,
429595,
},
["[DNT] Portal Active"] = {
429269,
},
["Arcanist's Edge"] = {
429270,
429273,
436459,
},
["Ancient Protection"] = {
429271,
},
["Ancient Resurgence"] = {
429272,
},
["Portal to Vashj'ir"] = {
429274,
},
["Brutalized"] = {
429277,
},
["Thick Ground"] = {
429279,
},
["Gnarlroot Name Change [DNT]"] = {
429285,
},
["Elderbranch Name Change [DNT]"] = {
429287,
},
["Cloudsong Name Change [DNT]"] = {
429289,
},
["Artifact Delivery for Roska!"] = {
429291,
},
["Artifact Delivery for Nirobin!"] = {
429293,
},
["Nirobin Delivery Conversation [DNT]"] = {
429294,
},
["Lone Wolf's Courage"] = {
429296,
},
["Nature's Reckoning"] = {
429297,
429300,
429324,
429326,
},
["Roska Delivery Conversation [DNT]"] = {
429299,
},
["Charred Core"] = {
429301,
429700,
},
["Portal to Drustvar"] = {
429302,
},
["Dream Resonance"] = {
429316,
429317,
429323,
429325,
},
["Portal to The Timeways"] = {
429322,
},
["Clear Leatherworking Auras"] = {
429331,
},
["Clear Enchanting Auras"] = {
429333,
},
["Clear Inscription Auras"] = {
429334,
},
["Remove Dodge and Parry"] = {
429342,
},
["Gilgoblin Cosmetics"] = {
429345,
},
["Return to Default Cosmetic"] = {
429362,
},
["Dreaming Banner of the Aspects"] = {
429364,
},
["Undergeared Memories"] = {
429376,
},
["[DNT] Hitch"] = {
429392,
},
["[DNT] Heart Visual Aura"] = {
429395,
429397,
},
["[DNT] Heart Visual"] = {
429396,
},
["Expansiveness"] = {
429399,
},
["Grove's Inspiration"] = {
429402,
},
["[DNT] Defias Bandanas++"] = {
429403,
},
["Victory Fire"] = {
429410,
429412,
436467,
},
["Axe Boomerang"] = {
429411,
429413,
},
["Dryad's Blessing"] = {
429415,
},
["Potent Enchantments"] = {
429420,
},
["Teele"] = {
429423,
},
["Lone Wolf's Insight"] = {
429424,
},
["Earth Burst Totem"] = {
429427,
},
["Earth Burst"] = {
429428,
},
["Not Used"] = {
429430,
455992,
},
["Blooming Infusion"] = {
429433,
429438,
429474,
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
["The Search for Knowledge!"] = {
429461,
},
["[DNT] Defias Bandanas Quest Activate"] = {
429463,
},
["Large Site - Prep for Boss - Talking Head"] = {
429465,
},
["[DNT] Any Quest Completed"] = {
429466,
},
["Ensemble: Heritage of the Darkspear"] = {
429468,
},
["Nightmare Stab"] = {
429476,
},
["No Take Candle"] = {
429479,
429480,
},
["Squash Hook"] = {
429481,
429561,
442382,
},
["[DNT] Alliance Approach Harbor"] = {
429482,
},
["Korgran stealthing to cave"] = {
429484,
},
["Fire Conversation [DNT]"] = {
429486,
429915,
429923,
},
["Shove Rocks"] = {
429488,
},
["Squash Pulled"] = {
429489,
},
["Pile of Rubble"] = {
429490,
429494,
429495,
},
["[DNT] Devour Essence"] = {
429492,
},
["Teleport to Rubble [DNT]"] = {
429500,
440763,
},
["Rubble Pile Backup [DNT]"] = {
429502,
},
["Clear Rubble [DNT]"] = {
429506,
429508,
},
["Theater Troupe: OPT-IN Aura [DNT]"] = {
429507,
},
["Reset Auras [DNT]"] = {
429509,
453362,
},
["[DNT] Spellvis for Shovel 01"] = {
429510,
},
["Rock Eject [DNT]"] = {
429512,
},
["[DNT] Spellvis for Blacksmith Hammer 02"] = {
429513,
},
["Rubble Despawn [DNT]"] = {
429514,
},
["[DNT] Spellvis for Test Tube 02"] = {
429515,
},
["[DNT] Question Mark"] = {
429516,
},
["Summon Shadow-Sour Mite"] = {
429517,
429518,
},
["Moon Guardian"] = {
429520,
430581,
},
["Lunar Calling"] = {
429523,
1253852,
},
["Unleash Corruption - (Reuse)"] = {
429525,
},
["Korgran walks back home"] = {
429527,
},
["Lunar Insight"] = {
429530,
},
["Atmospheric Exposure"] = {
429532,
430589,
},
["Glistening Fur"] = {
429533,
},
["[DNT] Gold Dust++"] = {
429534,
},
["[DNT] Love Letters++"] = {
429535,
},
["Astral Insight"] = {
429536,
},
["Moondust"] = {
429538,
},
["Lunation"] = {
429539,
},
["Censoring Gear"] = {
429545,
452897,
},
["Corrupted Ground"] = {
429546,
},
["[DNT] Love Letter"] = {
429554,
},
["Energize Lodestone"] = {
429555,
},
["Stompin' Shoes"] = {
429558,
},
["Gear Area Trigger"] = {
429562,
429564,
429574,
},
["Orange Con!"] = {
429569,
429885,
},
["[DNT] Gold Dust Quest Activate"] = {
429571,
},
["[DNT] Love Letters Quest Activate"] = {
429572,
},
["Heavy Swing"] = {
429576,
},
["10.7 - promo - WAR Machine - Foil Heal up"] = {
429577,
},
["Abyssal Dominion"] = {
429581,
456323,
},
["[DNT] Sleepy Sheep Zzzs"] = {
429584,
},
["[DNT] Spellvis for Drakonid Spoon 01"] = {
429585,
},
["[DNT] Spellvis for Drakonid Brush 02"] = {
429587,
},
["Poisonous Blood Pool"] = {
429588,
},
["[DNT] Spellvis for Garden Shovel 02"] = {
429590,
},
["[DNT] Spellvis for Blacksmith Tongs 01"] = {
429591,
},
["[DNT] Summon Faerin and Anduin"] = {
429605,
},
["[DNT]Beetle Pen Rewards Medium"] = {
429606,
},
["[DNT] Summon Faerin"] = {
429609,
},
["[DNT] Relaxed Sit with Drink"] = {
429612,
430464,
},
["Impending Loom"] = {
429615,
429681,
429682,
429684,
429714,
429785,
},
["Hex Totem"] = {
429622,
429623,
},
["Colossal Might"] = {
429634,
440989,
},
["Dominance of the Colossus"] = {
429636,
},
["Martial Expert"] = {
429638,
},
["Boneshaker"] = {
429639,
458480,
},
["Tide of Battle"] = {
429641,
},
["Mountain of Muscle and Scars"] = {
429642,
},
["Steamroller"] = {
429643,
},
["No Stranger to Pain"] = {
429644,
},
["Might Begets Might"] = {
429645,
},
["Mighty Lungs"] = {
429646,
},
["Practiced Strikes"] = {
429647,
},
["[DNT] Cancel Summon Faerin and Anduin"] = {
429653,
},
["Looted Shoes"] = {
429656,
},
["Enraging Sound"] = {
429664,
},
["[DNT]Award Currency 500 Beetle"] = {
429665,
},
["Stellar Command"] = {
429668,
},
["[DNT] Loom Node"] = {
429669,
},
["Candle Flame"] = {
429670,
429675,
429706,
431203,
},
["[DNT] Near a City Guard"] = {
429689,
},
["Cold Coffee"] = {
429691,
},
["[DNT] Marker Aura - Searing Gorge"] = {
429693,
},
["Theater Event [NNF]"] = {
429698,
},
["[DNT] Void Zone - Ranged Attacker Behavior Area Trigger Aura"] = {
429703,
},
["[DNT]Snail Go Home Ping"] = {
429705,
},
["[DNT] Void Zone - Ranged Attacker Flee Aura"] = {
429708,
},
["Forming Flames"] = {
429710,
},
["Master Zone Scenario Pre-Event Boss + Advertising"] = {
429715,
445297,
450750,
},
["Kobold Jump"] = {
429717,
429718,
429727,
},
["Void Bash"] = {
429728,
1264576,
1264581,
1264583,
1271976,
1272295,
1280326,
},
["[DNT] Void Zone Creature Init"] = {
429738,
},
["Remy"] = {
429739,
451914,
},
["Charged Crystal"] = {
429741,
429744,
432902,
1236135,
1236169,
1236279,
1241240,
},
["[DNT] Beetle Health Reset"] = {
429745,
},
["Jaina Channel [DNT]"] = {
429751,
429752,
},
["[DNT]Award Small Amount of Beetle Currency"] = {
429755,
},
["[DNT] Elemental Barrage - Water"] = {
429767,
},
["Air Barrage"] = {
429769,
429771,
},
["[DNT] Elemental Barrage - Air"] = {
429770,
},
["Earth Barrage"] = {
429774,
429776,
},
["[DNT] Elemental Barrage - Earth"] = {
429775,
},
["[DNT] Summon ODIE"] = {
429786,
},
["[DNT] Trade District Aura"] = {
429789,
},
["Brass Knuckle Sandwich"] = {
429799,
},
["Brax's Brass Knuckles"] = {
429802,
},
["Survivor Credit [DNT]"] = {
429810,
},
["Void Beam [DNT]"] = {
429814,
451443,
451810,
453198,
1254308,
1263483,
},
["[DNT] 10.2.5 AA Technoscrying - WQ - Cancel Scrying Mode"] = {
429815,
},
["Riding Beetle"] = {
429816,
},
["Conversation / Kill Credit"] = {
429817,
},
["[DNT]Egg Sac Spell Visual"] = {
429833,
},
["Memories of Teldrassil"] = {
429873,
},
["Spirit of Teldrassil"] = {
429874,
431585,
},
["Shadow Orbs"] = {
429876,
},
["Windy Gust"] = {
429877,
429879,
},
["Shake It Off"] = {
429878,
},
["Air Sanctuary"] = {
429880,
430280,
443868,
443871,
452743,
452746,
},
["Breathable Air"] = {
429881,
},
["Throw Mana Potion"] = {
429882,
429883,
},
["Initiating Research"] = {
429887,
430355,
430889,
430898,
430920,
430933,
},
["[DNT]Controller Cast See Egg Sac"] = {
429888,
},
["[DNT] Surging Growth"] = {
429891,
429981,
430575,
},
["Touch of Rancora"] = {
429893,
},
["[DNT] Mythic Feather Dest Visual"] = {
429897,
},
["Gloom of Nathreza"] = {
429899,
},
["[DNT] Ramulost Rumors Kill Credit Kiespuch"] = {
429901,
},
["Cruelty of Kerxan"] = {
429902,
},
["Flamebound"] = {
429903,
452413,
},
["Dagran Credit [DNT]"] = {
429904,
},
["[DNT] Angry Chicken - Auto Attack"] = {
429909,
},
["Using Soulstone"] = {
429911,
},
["Soulstone Visual [DNT]"] = {
429912,
},
["[DNT]Player Cast View Egg Sacs"] = {
429914,
},
["Infernal Machine"] = {
429917,
},
["[DNT] Witherbark Raptor - Auto Attack"] = {
429918,
},
["Cabbage Pile"] = {
429920,
},
["Create Spark of Awakening"] = {
429921,
},
["[DNT] Target Point"] = {
429922,
},
["Over Caffeinated"] = {
429924,
},
["Trogg Train!"] = {
429925,
},
["Harvest Truffle"] = {
429927,
},
["Cabbage"] = {
429928,
429957,
},
["Toss Antidote"] = {
429935,
429938,
},
["Enchanted Wyrm's Awakened Crest"] = {
429945,
},
["Enchanted Aspect's Awakened Crest"] = {
429947,
},
["Enchanted Whelpling's Awakened Crest"] = {
429948,
},
["Arcane Beam [DNT]"] = {
429954,
456511,
},
["[DNT] Ramulost Rumors Kill Credit 3X"] = {
429962,
},
["[DNT] Ramulost Rumors Kill Credit Kinnisant"] = {
429963,
},
["[DNT] Ramulost Rumors Kill Credit Langan"] = {
429964,
},
["[DNT] Ramulost Rumors Kill Credit Fuoleim"] = {
429965,
},
["[DNT] Ramulost Rumors Kill Credit Tofstrun"] = {
429966,
},
["[DNT] Ramulost Rumors Kill Credit Silbarspra"] = {
429967,
},
["[DNT] Ramulost Rumors Kill Credit Buhisan"] = {
429968,
},
["Carrot Pile"] = {
429971,
},
["[DNT] Awake"] = {
429977,
},
["[DNT]Make Beetle Animkit"] = {
429978,
},
["Dig, Beetle, Dig!"] = {
429979,
},
["[DNT] Impending Loom"] = {
429986,
430367,
430368,
430369,
430370,
430371,
430372,
},
["Wild Missiles"] = {
429992,
429993,
},
["[DNT] Mysterious Entity"] = {
429994,
},
["[DNT] Slumbering Druid"] = {
429995,
},
["Flaming Scrap"] = {
429996,
429999,
430000,
462373,
462376,
},
["Aquatic Hex"] = {
430001,
430634,
452528,
1242668,
},
["Relic Cosmetic [DNT]"] = {
430015,
},
["Shovels for Eadweard!"] = {
430028,
},
["Books for Eadweard!"] = {
430033,
},
["Spearfish"] = {
430036,
430037,
430039,
},
["Searing Screams"] = {
430051,
430052,
430053,
430444,
431887,
431888,
},
["[DNT] Talking Head"] = {
430054,
445173,
464218,
1241054,
1242029,
1245165,
},
["Draconic Combatant's Jeweled Amulet"] = {
430055,
},
["Draconic Combatant's Jeweled Signet"] = {
430056,
},
["Draconic Combatant's Resilient Mask"] = {
430057,
},
["Draconic Combatant's Resilient Chestpiece"] = {
430058,
},
["Draconic Combatant's Resilient Trousers"] = {
430059,
},
["Draconic Combatant's Resilient Shoulderpads"] = {
430060,
},
["Draconic Combatant's Resilient Gloves"] = {
430061,
},
["Draconic Combatant's Resilient Boots"] = {
430062,
},
["Draconic Combatant's Resilient Wristwraps"] = {
430063,
},
["Draconic Combatant's Resilient Belt"] = {
430064,
},
["Draconic Combatant's Adamant Cowl"] = {
430065,
},
["Draconic Combatant's Adamant Chainmail"] = {
430066,
},
["Draconic Combatant's Adamant Leggings"] = {
430067,
},
["Draconic Combatant's Adamant Epaulets"] = {
430068,
},
["Draconic Combatant's Adamant Gauntlets"] = {
430069,
},
["Draconic Combatant's Adamant Treads"] = {
430070,
},
["Draconic Combatant's Adamant Cuffs"] = {
430071,
},
["Draconic Combatant's Adamant Girdle"] = {
430072,
},
["Draconic Combatant's Wildercloth Cloak"] = {
430073,
},
["Draconic Combatant's Wildercloth Tunic"] = {
430074,
},
["Draconic Combatant's Wildercloth Treads"] = {
430075,
},
["Draconic Combatant's Wildercloth Gloves"] = {
430076,
},
["Draconic Combatant's Wildercloth Hood"] = {
430077,
},
["Draconic Combatant's Wildercloth Leggings"] = {
430078,
},
["Draconic Combatant's Wildercloth Shoulderpads"] = {
430079,
},
["Draconic Combatant's Wildercloth Sash"] = {
430080,
},
["Draconic Combatant's Wildercloth Bands"] = {
430081,
},
["Draconic Combatant's Draconium Armguards"] = {
430082,
},
["Draconic Combatant's Draconium Breastplate"] = {
430083,
},
["Draconic Combatant's Draconium Gauntlets"] = {
430084,
},
["Draconic Combatant's Draconium Greaves"] = {
430085,
},
["Draconic Combatant's Draconium Helm"] = {
430086,
},
["Draconic Combatant's Draconium Pauldrons"] = {
430087,
},
["Draconic Combatant's Draconium Sabatons"] = {
430088,
},
["Draconic Combatant's Draconium Waistguard"] = {
430089,
},
["Draconic Combatant's Medallion"] = {
430090,
},
["Draconic Combatant's Insignia of Alacrity"] = {
430091,
},
["Draconic Combatant's Emblem"] = {
430092,
},
["Draconic Combatant's Cloth Goggles"] = {
430093,
},
["Draconic Combatant's Leather Goggles"] = {
430094,
},
["Draconic Combatant's Mail Goggles"] = {
430095,
},
["Draconic Combatant's Plate Goggles"] = {
430096,
},
["[DNT] Death"] = {
430106,
430158,
430290,
1219173,
1330019,
},
["Working: Using Rope [DNT]"] = {
430111,
},
["Skardyn Void Visual"] = {
430112,
},
["Attack2HL Modified: Rope Pull [DNT]"] = {
430114,
},
["Soggy Repair Kit"] = {
430115,
},
["Remote Ride"] = {
430118,
433180,
436009,
446117,
1286576,
},
["Anti-Kobyss Cannon"] = {
430119,
430137,
430162,
430176,
},
["[DNT] Challenge to Duel 2"] = {
430122,
},
["Alt Seat"] = {
430123,
},
["[DNT] Teleport to Golem Factory"] = {
430124,
},
["Entropy Shield"] = {
430125,
450628,
},
["Emergency Repair"] = {
430128,
430148,
},
["Targeted Zap"] = {
430129,
430147,
},
["[DNT] Make Durzan Exhausted"] = {
430130,
},
["[DNT] Make Durzan Unexhausted"] = {
430132,
},
["Back Up Cannon"] = {
430138,
},
["Witherbark's Branch"] = {
430142,
},
["Blizzcon 2023 Footage Phase (DTM)"] = {
430143,
},
["[DNT]Lost Whelp 1 RP Line Aura"] = {
430144,
},
["[DNT] Rubble Spawn Trigger"] = {
430145,
},
["[DNT] Void Zone Pirate Captain Visuals"] = {
430151,
},
["[DNT]Lost Whelp 2 RP Line Aura"] = {
430152,
},
["[DNT]Lost Whelp 3 RP Line Aura"] = {
430153,
},
["[DNT]Lost Whelp 4 RP Line Aura"] = {
430154,
},
["[DNT]Lost Whelp 5 RP Line Aura"] = {
430155,
},
["[DNT]Lost Whelp 6 RP Line Aura"] = {
430156,
},
["Conversation Aura: Talk/Point/Cheer [DNT]"] = {
430159,
},
["Create Elemental Silt"] = {
430164,
},
["Quenching Blast"] = {
430171,
},
["[DNT] Phase Start Teleport"] = {
430187,
},
["Looted Kit"] = {
430190,
},
["Warband Mentored Leveling"] = {
430191,
},
["Mueh'zala Ritual (DNT)"] = {
430196,
},
["[DNT] Pogg Kill Credit"] = {
430198,
},
["[DNT] Make Sheep Unexposed"] = {
430200,
},
["[DNT] Rest Fail"] = {
430201,
},
["[DNT] Rest Success"] = {
430203,
},
["Grasped"] = {
430209,
},
["Cart Control Capture Point Unit West"] = {
430216,
},
["Gilnean Prowler"] = {
430225,
},
["[DNT] Bone Pile Spawn Trigger"] = {
430233,
},
["Bubbles (DNT)"] = {
430235,
},
["[DNT] Create Box"] = {
430237,
},
["Of Wax and Flame"] = {
430241,
},
["Zealous Purification"] = {
430247,
430248,
430249,
430250,
430267,
430270,
430272,
430545,
430548,
},
["Bountiful"] = {
430253,
462453,
462939,
462940,
470387,
1239024,
1246779,
1279394,
},
["Command Void"] = {
430256,
432638,
432914,
469962,
},
["Healed a Soldier [DNT]"] = {
430258,
},
["Memories of Gilneas"] = {
430265,
},
["Ram Carrying Crate [DNT]"] = {
430269,
},
["Ram Pulling Wagon [DNT]"] = {
430271,
},
["[DNT] Bad Liver"] = {
430273,
},
["Frozen Emerge"] = {
430274,
},
["Arathi Healer"] = {
430281,
},
["Ensemble: Gilnean Noble's Suit"] = {
430283,
},
["Burning Purification"] = {
430291,
430292,
},
["[PH] Spider"] = {
430294,
430295,
430296,
430297,
},
["[DNT] Reforge Started"] = {
430300,
},
["[DNT] Slag Scatter"] = {
430304,
430305,
430306,
430307,
},
["Delve choice"] = {
430308,
},
["Thaumaturgy"] = {
430315,
},
["Delves"] = {
430317,
1221194,
},
["Tier 1"] = {
430319,
448921,
461219,
1260938,
1260939,
1260940,
1286722,
},
["Tier 3"] = {
430320,
448923,
461221,
1260946,
1260947,
1260948,
1286967,
},
["Tier 4"] = {
430321,
448925,
457771,
1260950,
1260951,
1260952,
1287584,
},
["Tier 5"] = {
430322,
448926,
1260954,
1260955,
1287585,
},
["Tier 6"] = {
430323,
448927,
1260957,
1260958,
},
["[DNT] Sword Trigger - H"] = {
430326,
},
["[DNT] Hug"] = {
430328,
},
["[DNT] All Done"] = {
430329,
},
["Summon Remy"] = {
430330,
},
["Throw Clam"] = {
430333,
},
["Clam Pile"] = {
430336,
},
["[DNT] Ringing Bell - Right Hand"] = {
430337,
},
["[DNT] Pirate Jump - Grounded Tracker Aura"] = {
430338,
},
["[DNT] Pirate Double Jump - Cast Aura - Calculate Destination"] = {
430339,
},
["Runes for Eadweard!"] = {
430344,
},
["Meticulous Experimentation"] = {
430345,
},
["[DNT] Controlled Burn"] = {
430347,
},
["Stomp Bugs - Damage Spell [DNT]"] = {
430349,
1246469,
1288327,
},
["Book Bug Stomp Aura [DNT]"] = {
430350,
},
["Repair Instructions"] = {
430351,
430765,
},
["Honey Collected [DNT]"] = {
430359,
},
["Cling"] = {
430360,
430450,
430451,
431061,
431078,
431116,
436272,
449973,
452765,
460783,
462621,
472805,
472821,
},
["Brushing Bones"] = {
430361,
},
["Charged Crystal [DNT]"] = {
430365,
},
["[DNT] Ram Brother Permanent FX"] = {
430418,
},
["[DNT] Summon Guardian: Magni Bronzebeard"] = {
430423,
430424,
},
["[DNT] Summon Guardian: Dagran Thaurissan II"] = {
430428,
430429,
},
["[DNT] Streamer Visual"] = {
430446,
},
["Teleporting..."] = {
430447,
430448,
},
["[DNT] Pirate Jump - Air Override Aura"] = {
430460,
},
["Runes Appear [DNT]"] = {
430461,
},
["Radiant Shatter"] = {
430462,
1280394,
},
["[DNT] Player Appearance Aura - Default"] = {
430467,
},
["[DNT] Pirate Double Jump - Jump Charge Dest"] = {
430468,
},
["Phase Shift Aura [DNT]"] = {
430469,
},
["Flame-Fueled Spite"] = {
430474,
430478,
},
["L2 Credit [DNT]"] = {
430480,
},
["R1 Credit [DNT]"] = {
430481,
},
["R2 Credit [DNT]"] = {
430483,
},
["[DNT] Reclamation"] = {
430484,
},
["Exquisite Love Boat"] = {
430487,
430488,
430489,
},
["Lodestone Interact [DNT]"] = {
430490,
},
["Windrunner's Protection"] = {
430498,
430500,
431428,
431429,
444048,
444049,
452425,
452429,
},
["Shadowflame Vomit"] = {
430503,
430507,
430519,
431065,
431252,
431253,
},
["[DNT] ARTC - KAD"] = {
430505,
1248119,
},
["Draconic Legend's Pennant"] = {
430508,
},
["Show the Light"] = {
430509,
430551,
},
["Ragged Retch [DNT]"] = {
430514,
430520,
},
["[DNT] Ephemeral Flora"] = {
430521,
430531,
430547,
430553,
430560,
430562,
},
["[DNT] Smoking"] = {
430527,
},
["Auto-Adjuster Highlight 1. Delay Spell [DNT]"] = {
430528,
},
["Ephemeral Flora"] = {
430533,
430563,
},
["[DNT] To Telogrus"] = {
430536,
},
["KC: Mining Rig"] = {
430540,
},
["10.2.5 HSAnn - HS Board - Minion Visual"] = {
430544,
},
["Crate Credit [DNT]"] = {
430552,
440439,
440472,
},
["Smashed Aside"] = {
430555,
},
["10.2.5 HSAnn - Whizbang Portal"] = {
430556,
},
["Whizbang Appears!"] = {
430557,
},
["Show The Lamp"] = {
430558,
},
["KC: Gate Opened"] = {
430561,
},
["Ping - Recruit"] = {
430564,
},
["Summon Valeir Steelshot"] = {
430567,
430568,
},
["[DNT] In Normal Phase"] = {
430569,
},
["Carrying Draenite"] = {
430572,
430578,
},
["Draenite Credit [DNT]"] = {
430577,
},
["Germinating Aura"] = {
430583,
430588,
},
["Algari Healing Potion"] = {
430590,
431416,
},
["Algari Mana Potion"] = {
430591,
431418,
},
["Cavedweller's Delight"] = {
430592,
431419,
},
["Slumbering Soul Serum"] = {
430593,
431422,
},
["Draught of Silent Footfalls"] = {
430594,
},
["Draught of Shocking Revelations"] = {
430595,
431432,
431438,
},
["Grotesque Vial"] = {
430596,
460074,
460076,
},
["Potion of Unwavering Focus"] = {
430597,
431914,
},
["Frontline Potion"] = {
430598,
431925,
},
["Tempered Potion"] = {
430599,
431932,
},
["Potion of the Reborn Cheetah"] = {
430600,
431941,
},
["Flask of Tempered Aggression"] = {
430601,
431971,
},
["Flask of Tempered Swiftness"] = {
430602,
431972,
},
["Flask of Tempered Versatility"] = {
430603,
431973,
},
["Flask of Tempered Mastery"] = {
430604,
431974,
},
["Flask of Alchemical Chaos"] = {
430605,
432021,
},
["Vicious Flask of Classical Spirits"] = {
430607,
432403,
},
["Vicious Flask of Honor"] = {
430608,
432430,
},
["Disarming Cache"] = {
430609,
},
["Vicious Flask of the Wrecking Ball"] = {
430611,
432452,
},
["Flask of Saving Graces"] = {
430612,
432473,
},
["Phial of Concentrated Ingenuity"] = {
430614,
432306,
},
["Phial of Truesight"] = {
430615,
432265,
},
["Phial of Enhanced Ambidexterity"] = {
430616,
432304,
},
["Phial of Bountiful Seasons"] = {
430617,
432286,
},
["Mercurial Blessings"] = {
430618,
},
["Mercurial Storms"] = {
430619,
},
["Volatile Weaving"] = {
430620,
},
["Volatile Stone"] = {
430621,
},
["Ominous Call"] = {
430622,
},
["Ominous Gloom"] = {
430623,
},
["Gleaming Glory"] = {
430624,
},
["Scene Placeholder"] = {
430625,
},
["Candle Hands"] = {
430629,
},
["Vigor Generation"] = {
430633,
},
["Preserved"] = {
430635,
},
["Summon Gaeret Velhan"] = {
430637,
430639,
},
["Summon Lallie Fireclad"] = {
430640,
430641,
},
["[DNT] Take Gift"] = {
430642,
},
["Anub'azal's Pheromones"] = {
430649,
440812,
},
["ChillWind Yeti Appears!"] = {
430653,
432249,
},
["Dr. Boom Appears!"] = {
430654,
432251,
},
["Arathi Airship Cannon"] = {
430655,
},
["Patches Appears!"] = {
430656,
432248,
},
["[DNT] Spellvis for Drakonid Blade"] = {
430660,
},
["[DNT] Spellvis for Drakonid Spyglass"] = {
430661,
},
["10.2.5 HSAnn - Whizbang - Despawn Visual"] = {
430662,
},
["[DNT] Credit send"] = {
430665,
437031,
445155,
446347,
448408,
459334,
463649,
463965,
1243625,
1243837,
1244948,
1247727,
1248188,
1252627,
1258674,
1258675,
1258821,
1264965,
1266780,
1275844,
},
["Sign of Awakened Storms"] = {
430666,
},
["Sign of Awakened Embers"] = {
430668,
},
["Sign of Awakened Dreams"] = {
430669,
},
["[DNT] Clone clear"] = {
430670,
},
["Boom Bot Appears!"] = {
430675,
430691,
430693,
},
["Add Boom Area Trigger"] = {
430676,
},
["Void Rift Storm"] = {
430679,
430683,
1252565,
1252577,
},
["Soul Ritual [DNT]"] = {
430680,
},
["Traveling Thunder"] = {
430681,
430684,
},
["Calling to the Loa"] = {
430682,
},
["Unstable Void Rift"] = {
430685,
1252578,
},
["Boom Leap"] = {
430687,
},
["Soul Ritual Beam [DNT]"] = {
430688,
},
["Major Finds - Clear All Auras [DNT]"] = {
430689,
},
["Embracing Entropy"] = {
430692,
},
["Loa Ritual [DNT]"] = {
430695,
},
["Riverbed Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430697,
},
["Cliffside - Clear All + Despawn [DNT]"] = {
430698,
},
["Tower Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430699,
},
["Cliffside Repeatable- Clear All + Despawn + Trading Post Credit [DNT]"] = {
430700,
},
["Embrace the Shadows"] = {
430704,
442417,
},
["Cliffside Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430705,
},
["Tower Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430706,
},
["Shadow Hounds"] = {
430707,
},
["Riverbed Repeatable - Major Find - Clear All + Despawn + Trading Post [DNT]"] = {
430708,
},
["Smoke Screen"] = {
430709,
},
["Taxi Visual [DNT]"] = {
430710,
},
["Dark Chains"] = {
430712,
442391,
442392,
442396,
442399,
},
["[DNT] Create Game Object"] = {
430724,
442540,
442796,
442911,
448414,
451972,
462378,
},
["[DNT] Flowers Trigger"] = {
430725,
430960,
},
["[DNT] Bront Kill Credit"] = {
430726,
},
["Portal: Gala of Gifts...?"] = {
430728,
430729,
1216696,
1216697,
},
["[DNT] Attention Trigger"] = {
430730,
},
["Rizzi is Talking"] = {
430731,
},
["She's Still Talking"] = {
430732,
},
["How Much Longer Can This Go On?"] = {
430733,
},
["Finally!"] = {
430734,
},
["Disguise: Kobold"] = {
430737,
430738,
431011,
431012,
431023,
},
["Boss 2 Runback"] = {
430739,
},
["Boss 2 Runback Teleport"] = {
430740,
},
["[DNT] Pirate Double Jump - Knockback Dest"] = {
430743,
},
["Boss 3 Runback"] = {
430744,
},
["Boss 3 Runback Teleport"] = {
430745,
},
["Wait a Minute..."] = {
430746,
448350,
458107,
},
["Boom Bot Checkin"] = {
430749,
},
["Abyssal Bubble"] = {
430750,
430761,
},
["Boom Bot Generator"] = {
430751,
},
["WQ - COMPLETE - Cancel Scrying AND Track for Trading Post [DNT]"] = {
430752,
},
["[DNT] Pirate Double Jump - Landing Recovery Aura"] = {
430753,
},
["Deep-ish Dive"] = {
430755,
},
["Grant Kill Credit: Taelloch Investigation [DNT]"] = {
430756,
},
["Smite [DNT]"] = {
430759,
},
["Abyss Caller Horn"] = {
430760,
},
["[DNT] Throw Pillow"] = {
430763,
},
["Ping: Knock Door A [DNT]"] = {
430766,
},
["Auebry's Farshooter"] = {
430770,
430772,
430775,
430778,
460610,
},
["Chapel Phase"] = {
430774,
},
["Essence"] = {
430780,
},
["Ping: Knock Door B [DNT]"] = {
430783,
},
["Ping: Knock Door C [DNT]"] = {
430784,
},
["Ping: Knock Door D [DNT]"] = {
430785,
},
["Ping: Knock Door E [DNT]"] = {
430786,
},
["Ping: AT 1 - Enter Town [DNT]"] = {
430787,
},
["Ping: AT 2 - Market Stall [DNT]"] = {
430788,
},
["Ping: AT 3 - Fountain [DNT]"] = {
430789,
},
["Ping: AT 4 - Rubble [DNT]"] = {
430790,
},
["Ping: AT 5 - Forge [DNT]"] = {
430791,
},
["Ping: AT 6 - Tools [DNT]"] = {
430792,
},
["Ping: Interact 1 - Slate [DNT]"] = {
430793,
},
["Ping: Interact 2 - Cart [DNT]"] = {
430794,
},
["Exgi's Gizmo"] = {
430795,
430801,
},
["Ping: Interact 3 - Slate [DNT]"] = {
430796,
},
["Ping: Interact 4 - Dead Wildlife [DNT]"] = {
430797,
},
["Ping: Interact 5 - Slate [DNT]"] = {
430798,
},
["Entropic Inertia"] = {
430799,
},
["Ping: Interact 6 - Slate [DNT]"] = {
430800,
},
["Egzi's Gizmo"] = {
430802,
},
["Candle Ping"] = {
430804,
},
["[DNT] Pirate Jump - Jump Fall Override Aura"] = {
430807,
},
["Destroy Game Tables"] = {
430808,
},
["Attracting Shadows"] = {
430812,
430814,
430834,
452932,
},
["Loa Ritual Bwonsamdi [DNT]"] = {
430813,
},
["It's Getting Dark In Here"] = {
430815,
430819,
438868,
438873,
},
["Memory Despawn [DNT]"] = {
430821,
},
["[DNT] Pirate Double Jump - Face Dest"] = {
430822,
},
["Table Destroyed (Knockback)"] = {
430824,
},
["Water Pipe"] = {
430826,
430838,
},
["Water Barrel"] = {
430827,
},
["[DNT] Arcane Pop & Dissolve Effect"] = {
430829,
},
["Weaver's Wile"] = {
430831,
430832,
},
["Jani Aura (DNT)"] = {
430840,
},
["Korgran Running to Terrace"] = {
430842,
},
["KC: Weapon Crate [DNT]"] = {
430845,
},
["Empowered Soaring"] = {
430846,
},
["Ping Speaker [DNT]"] = {
430848,
431132,
},
["Interact with Weapon Crate [DNT]"] = {
430850,
},
["Lukou Impact (Impact Only - Large) [DNT]"] = {
430853,
},
["[DNT] Oops - H"] = {
430854,
},
["[DNT] Oops - A"] = {
430855,
},
["Ping Speaker via Event [DNT]"] = {
430857,
},
["[DNT] Arcane Pop & Dust Cloud"] = {
430860,
},
["Feed Cloudrook"] = {
430862,
},
["[DNT] Gurnot Guardian Aura"] = {
430863,
},
["[DNT] Pirate Double Jump - Face Vehicle Air Tracker Aura"] = {
430869,
},
["Summon Game Table"] = {
430884,
},
["Delves Testing"] = {
430885,
1223297,
1224507,
1250727,
1265893,
},
["Near other table"] = {
430887,
},
["10.2.5 HSAnn - HS Table - Child Channel"] = {
430891,
},
["Learn Empowered Soaring [DNT]"] = {
430892,
},
["Interact with Weapon Crate 1 [DNT]"] = {
430893,
},
["Wax Absorb"] = {
430894,
},
["[DNT] Letter Trigger"] = {
430897,
},
["[DNT] Yellow Tint"] = {
430899,
430971,
},
["[DNT] Pirate Double Jump - Uncontrollable Speed Air Dodge"] = {
430900,
},
["Interact with Weapon Crate 2 [DNT]"] = {
430901,
},
["Interact with Weapon Crate 3 [DNT]"] = {
430902,
},
["Large Candle Final [DNT]"] = {
430905,
},
["Medium Candle Final [DNT]"] = {
430906,
},
["Small Candle Final [DNT]"] = {
430907,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Ground"] = {
430908,
},
["[DNT] Pirate Double Jump - Land Recovery Impact - Water"] = {
430909,
},
["[DNT] Dragon Isles - Sound Squisher - Creature Crusher"] = {
430910,
443942,
},
["Drop Seeds"] = {
430913,
430914,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead04 Looping at 0%)"] = {
430916,
},
["Throw Glass Pupil"] = {
430921,
430924,
},
["Play Common Card"] = {
430923,
},
["Plant"] = {
430934,
},
["Expedited Takeoff"] = {
430935,
},
["Summon Velhan"] = {
430956,
},
["Joined by Velhan"] = {
430957,
},
["[DNT] Gave Flowers"] = {
430961,
},
["[DNT] Flowers in Hair"] = {
430962,
},
["[DNT] Fishing"] = {
430963,
1224346,
1224497,
},
["[DNT] Lush Bee Flower"] = {
430964,
},
["[DNT] Lush Lasher Flower"] = {
430965,
},
["Thrill of the Wild"] = {
430966,
},
["Play Rare Card"] = {
430968,
},
["Play Epic Card"] = {
430969,
},
["Play Legendary Card"] = {
430970,
},
["10.2.5 HSAnn - HS Minion  - Transform - Chillwind Yeti"] = {
430972,
},
["10.2.5 HSAnn - HS Table onSpawn"] = {
430973,
},
["[DNT] Void Zone - Grant Experience - Kill Player"] = {
430974,
449492,
449495,
449496,
449499,
},
["Skitter's Aid"] = {
430977,
430978,
},
["Memory Glop"] = {
430980,
},
["[DNT] Evil Smashed"] = {
430986,
},
["[DNT] Despawn bugs"] = {
430987,
},
["Fluffing"] = {
430988,
},
["Assassin Aura"] = {
430993,
},
["[DNT] Proc Test Reaction"] = {
430994,
},
["[DNT] Aura - Proc Surge Forward"] = {
430995,
},
["[DNT] Knockback on Spawn"] = {
430997,
},
["[DNT] Fluff Pillow"] = {
430998,
},
["[DNT] Void Zone - Set Next Level Experience"] = {
431002,
},
["[DNT] Bugs"] = {
431004,
},
["[DNT] Aura - Proc Skyward Ascent"] = {
431006,
},
["[DNT] Aura - Proc Whirling Surge"] = {
431007,
},
["Create Item and Kill Credit [DNT]"] = {
431009,
},
["Ceiling Sweeper"] = {
431013,
},
["Webbed!"] = {
431014,
},
["Ping - Retreat!"] = {
431016,
},
["Play Wild Card"] = {
431019,
},
["10.2.5 HSAnn - HS Minion  - Transform - Grover Tender"] = {
431020,
},
["Cosmetic Aura: Crown"] = {
431021,
},
["Summon Brinthe"] = {
431024,
431025,
432314,
432315,
},
["Summon Moira"] = {
431026,
431027,
435188,
435189,
},
["Candle Convo Ping 1"] = {
431028,
},
["Candle Convo Ping 2"] = {
431029,
},
["Holding Sargerite [DNT]"] = {
431036,
},
["10.2.5 HSAnn - HS Board - Minion Visual - Dies"] = {
431037,
},
["Frostfire Mastery"] = {
431038,
},
["Frost Mastery"] = {
431039,
},
["Fire Mastery"] = {
431040,
},
["Riders of Azeroth Netherwing Drake"] = {
431049,
},
["Riders of Azeroth Whimsydrake"] = {
431050,
},
["[DNT] Motes of Storm Rooks"] = {
431053,
},
["[DNT] Stormrider Mount Up"] = {
431054,
},
["[DNT] Remove Motes of Storm Rooks"] = {
431055,
},
["[DNT] Spiral Triburst Fireworks"] = {
431056,
},
["[DNT] Pink Fireworks"] = {
431057,
},
["Throw Pink Brightbursts"] = {
431058,
},
["Frostfire Affinity"] = {
431064,
},
["Imbued Warding"] = {
431066,
},
["Elemental Affinity"] = {
431067,
},
["Fluctuating Degrees"] = {
431068,
},
["Tangleweb Remnants"] = {
431070,
455520,
},
["Summon Game Piece 1"] = {
431080,
},
["Void Rift Teleport"] = {
431081,
431082,
431083,
431084,
431085,
431104,
431107,
456364,
},
["Isothermic Core"] = {
431095,
},
["Flame and Frost"] = {
431105,
431112,
},
["Maintain Summon - Moira [DNT]"] = {
431113,
431114,
431115,
},
["Thermal Conditioning"] = {
431117,
},
["Maintain Summon - Dagran [DNT]"] = {
431120,
431121,
431122,
},
["Maintain Summon - Apply both Moira and Dagran [DNT]"] = {
431123,
},
["[DNT] Pirate - Scale Aura"] = {
431128,
},
["[DNT] Starter Pirate Gear - Health Poition"] = {
431140,
},
["Poltergeist Jaw"] = {
431141,
},
["Cancel Summon - Moira and Dagran [DNT]"] = {
431143,
},
["Slash Swap"] = {
431149,
},
["[DNT] Kill Credit - Orders"] = {
431153,
},
["Waxen Copy"] = {
431158,
431160,
431163,
431180,
431211,
459963,
},
["Maintain Summon - stormrook mount 1 [DNT]"] = {
431159,
431502,
431512,
},
["Kick Swap"] = {
431161,
},
["Frostfire Infusion"] = {
431166,
431171,
},
["Summon Game Piece 2"] = {
431170,
},
["Frostfire Empowerment"] = {
431176,
431177,
431186,
},
["Flash Freezeburn"] = {
431178,
1278079,
},
["Wax Statue"] = {
431179,
454203,
},
["Summon Elemental [DNT]"] = {
431185,
},
["Steam - Cosmetic - All Versions"] = {
431188,
},
["Severe Temperatures"] = {
431189,
431190,
},
["Leave Current Vehicle and Ride Target's Vehicle"] = {
431193,
},
["Steam - Cosmetic - 0d rotation"] = {
431194,
},
["Steam - Cosmetic - 45d rotation"] = {
431196,
},
["Steam - Cosmetic - 90d rotation"] = {
431197,
},
["Steam - Cosmetic - 135d rotation"] = {
431198,
},
["Steam - Cosmetic - 225d rotation"] = {
431199,
},
["Candle's Light"] = {
431200,
},
["Steam - Cosmetic - 270d rotation"] = {
431201,
},
["Steam - Cosmetic - 315d rotation"] = {
431202,
},
["Steam - Cosmetic - Top Angle Versions"] = {
431204,
},
["[DNT] Random Fireworks"] = {
431208,
},
["Lightning Spark - Cosmetic - Top Angle Versions"] = {
431209,
},
["[DNT] Fireworks Glow"] = {
431210,
431215,
},
["Candle Convo Ping 3"] = {
431212,
},
["Create Backup Trigger [DNT]"] = {
431213,
},
["Spawn Portal [DNT]"] = {
431214,
},
["Spawn Portal Large [DNT]"] = {
431217,
},
["Spreading Fel"] = {
431218,
},
["[DNT] 11.0 Z1 - Max Level - Storm Rook Sidewinder (RPS)"] = {
431234,
},
["[DNT] Void Zone - Cancel Racial Passives - BRUTE FORCE - Offset Racial Stats"] = {
431235,
},
["Voidflare"] = {
431240,
431241,
431249,
431259,
434210,
434211,
},
["Candle Convo Ping 4 - All Out"] = {
431242,
},
["Disguise Reminder"] = {
431243,
},
["Enter Wax Room Convo Ping"] = {
431244,
},
["Waximus Dead Convo Ping"] = {
431245,
},
["Enter Throne Room Convo Ping"] = {
431246,
},
["Dripear Dies Convo Ping"] = {
431247,
},
["Have Crown Convo Ping"] = {
431248,
},
["Cannon Fire!"] = {
431255,
},
["Burning Aura"] = {
431256,
},
["Quest Completer"] = {
431258,
},
["[DNT]Barn Debris Kill Credit"] = {
431265,
},
["[DNT] Summon Void Monsters"] = {
431267,
431269,
},
["[DNT]Barn Dust Missiles"] = {
431275,
},
["Bump - Slow Down"] = {
431276,
},
["Knocked Back"] = {
431278,
465855,
465857,
},
["[DNT]Periodic Aura - Barn Dust Missiles"] = {
431279,
},
["Warband Map to Everywhere All At Once"] = {
431280,
},
["Draconic Commendation"] = {
431284,
},
["Burning Flare"] = {
431285,
431288,
431295,
431353,
431643,
431700,
},
["Candle Slam"] = {
431291,
},
["KCtP: Weapon Crate [DNT]"] = {
431292,
},
["Dark Floes"] = {
431304,
431305,
},
["Ping Farmers to Equip via Event [DNT]"] = {
431306,
},
["Interact with Weapon Crate - Placing [DNT]"] = {
431307,
},
["Ensnaring Shadows"] = {
431309,
},
["[DNT] Large Fire"] = {
431310,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile (RPS)"] = {
431313,
},
["[DNT] Missile Target Strike"] = {
431316,
},
["Weapon Visual Swap [DNT]"] = {
431317,
431327,
431328,
},
["Knowledge Bomb"] = {
431318,
431321,
431343,
431344,
431361,
},
["Shadow Brazier"] = {
431319,
},
["Wax Bolt"] = {
431322,
461879,
},
["[DNT] Cosmic Void Channeling"] = {
431324,
443653,
1220963,
1252378,
},
["Ensemble: Dreadlord's Shadowsbane Regalia"] = {
431325,
},
["Ensemble: Dreadlord's Venombane Regalia"] = {
431326,
},
["Ensemble: Love Witch's Attire"] = {
431329,
},
["Ensemble: Sky Witch's Attire"] = {
431330,
},
["Ensemble: Twilight Witch's Attire"] = {
431331,
},
["Tormenting Beam"] = {
431333,
},
["Inspecting Hoe"] = {
431334,
},
["Frozen Stun"] = {
431336,
},
["Fel Brazier"] = {
431338,
},
["Flame Brazier"] = {
431339,
},
["[DNT] To Eredath"] = {
431342,
1310415,
},
["Fire Event"] = {
431345,
},
["Garb of the Tishataan"] = {
431346,
},
["Dump Area Trigger"] = {
431347,
1220532,
},
["Tormenting Eruption"] = {
431349,
431350,
431352,
452972,
},
["[DNT] Pirate Double Jump - Landing Recovery Jump Override"] = {
431351,
},
["[DNT] Pirate Double Jump - Knockback Gravity"] = {
431356,
},
["Fur-endship Fox"] = {
431357,
},
["Soaring Sky Fox"] = {
431359,
},
["Twilight Sky Prowler"] = {
431360,
},
["[DNT] Alleria Shoots Bow - Missile"] = {
431363,
443861,
443863,
443873,
1233608,
1233872,
},
["Tormenting Ray"] = {
431364,
431365,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action"] = {
431367,
},
["Carry Chance"] = {
431370,
},
["Coiled Rope"] = {
431371,
},
["Inspecting Lamp"] = {
431374,
},
["Guard Stand"] = {
431378,
1279959,
1279960,
},
["Inspecting Bag"] = {
431379,
},
["Area Check"] = {
431385,
431387,
448641,
},
["Empyrean Hammer"] = {
431398,
431625,
},
["Taxi Jump"] = {
431400,
431403,
},
["Heave!"] = {
431401,
442209,
446126,
446759,
},
["Luminosity"] = {
431402,
},
["Solar Grace"] = {
431404,
},
["Will of the Dawn"] = {
431406,
431462,
431467,
431752,
456779,
},
["Lingering Radiance"] = {
431407,
},
["[DNT] Set Faction Reputation"] = {
431408,
431409,
434530,
434728,
434960,
434961,
434962,
434963,
436709,
436710,
436711,
436712,
436714,
442193,
442194,
444927,
},
["[DNT] Decoration"] = {
431410,
},
["[DNT] TEMPLATE - Set Faction Rep - Friendly"] = {
431411,
},
["[DNT] TEMPLATE - Set Faction Rep - Hostile"] = {
431412,
},
["Sun Sear"] = {
431413,
431414,
431415,
},
["10.2.5 HSAnn - Boss Fight - Trash Mob Dies"] = {
431417,
},
["Reanimate Remains"] = {
431420,
431421,
},
["Illumine"] = {
431423,
},
["Treading Lightly"] = {
431424,
},
["Sun's Avatar"] = {
431425,
431907,
431910,
431911,
431939,
463073,
463074,
463075,
},
["Lynx Leash"] = {
431430,
431465,
},
["Runic Circle [DNT]"] = {
431431,
},
["Draenic Ceremonial Garb"] = {
431434,
},
["Summon Purrlock"] = {
431437,
431440,
},
["Grimoire"] = {
431439,
},
["Chrono Flame"] = {
431442,
431483,
431582,
431583,
431584,
},
["Chrono Flames"] = {
431443,
1237591,
},
["Shockingly Revealed"] = {
431444,
},
["Stone Trigger Visual [DNT]"] = {
431445,
},
["Eternal Sun"] = {
431452,
},
["Guard Reassurance Choice Ping 01"] = {
431453,
},
["Guard Reassurance Choice Ping 02"] = {
431454,
},
["Guard Reassurance Choice Ping 03"] = {
431455,
},
["Guard Reassurance Choice Ping 04"] = {
431456,
},
["Zealous Vindication"] = {
431463,
},
["Templar's Watch"] = {
431464,
431469,
},
["Fel"] = {
431470,
432611,
1320231,
},
["Summon Shadowpouncer"] = {
431471,
431472,
},
["Fling Webs"] = {
431473,
},
["Hidden Aura [DNT]"] = {
431475,
},
["Gleaming Rays"] = {
431480,
431481,
},
["Morning Star"] = {
431482,
431539,
431568,
},
["Instability Matrix"] = {
431484,
},
["Throw Tinderbox"] = {
431485,
},
["Dawntower Light"] = {
431486,
441966,
},
["[DNT] 11.0 Z1 - Theater - Award Participation (RPS)"] = {
431490,
469235,
},
["Tainted Slash"] = {
431491,
},
["Darkblade"] = {
431493,
},
["Black Edge"] = {
431494,
453860,
},
["Illusory Lure"] = {
431495,
431521,
431528,
445131,
445135,
445136,
463312,
463313,
},
["Ping Vehicle to Cast Illusion"] = {
431499,
445128,
},
["Mana Sphere"] = {
431501,
431510,
431513,
431540,
431541,
431542,
432725,
432726,
432727,
432728,
432729,
432730,
432731,
432732,
432733,
432734,
432736,
432737,
432738,
432739,
432740,
432741,
432742,
432744,
440975,
},
["Nascent Memory"] = {
431503,
431506,
431509,
},
["Strange Fumes"] = {
431504,
431516,
},
["Witness Memory"] = {
431505,
431507,
431508,
},
["Kobyss Lure Creature Alpha"] = {
431511,
452170,
},
["[DNT] Void Zone - Teleport - Lobby"] = {
431514,
},
["[DNT] Void Zone - Teleport - Game"] = {
431515,
},
["Maintain Summon - stormrook mount 2 [DNT]"] = {
431523,
431524,
431525,
},
["Strange Container"] = {
431530,
431545,
},
["Shake the Heavens"] = {
431533,
431536,
},
["[DNT] Holding Flowers"] = {
431535,
},
["Precise Might"] = {
431548,
},
["Cries of Redemption"] = {
431550,
},
["Wrathful Descent"] = {
431551,
},
["Looted Jar"] = {
431553,
},
["Bully"] = {
431554,
431555,
431558,
431561,
440022,
440023,
440026,
},
["Shattered Hip"] = {
431569,
},
["Feasting on Flesh"] = {
431571,
442794,
},
["Calcify Cordyceps"] = {
431578,
},
["Visual: Impaled Human"] = {
431580,
},
["Convo Launcher"] = {
431590,
},
["Azerothian Archives: Riverbed, Concord Observatory, and Lost Anethenum Sites"] = {
431591,
},
["Azerothian Archives: Winglord's Perch, Forbidden Reach Site"] = {
431592,
},
["Azerothian Archives: Dragonskull Island, Forbidden Reach Site"] = {
431593,
},
["Azerothian Archives: Igira's Watch, Zaralek Cavern Site"] = {
431594,
},
["Azerothian Archives: Gaze of Neltharion, Zaralek Cavern Site"] = {
431595,
},
["Pushing Cart"] = {
431596,
},
["Shatter Radiant Remnant"] = {
431597,
431598,
},
["Summon Companions"] = {
431599,
},
["Dynamite!"] = {
431603,
431609,
447288,
},
["[DNT] Unpainted Scenery"] = {
431607,
},
["Entangling Web"] = {
431612,
},
["Grant Kill Credit: Interact 1 - Slate [DNT]"] = {
431614,
},
["[DNT] Theater - Painter (RPS)"] = {
431626,
},
["[DNT] Theater - Cancel Painter (RPS)"] = {
431627,
},
["Grant Kill Credit: Interact 2 - Minecart [DNT]"] = {
431628,
},
["[DNT/UNUSED] AICast"] = {
431629,
},
["[DNT] Glitched"] = {
431631,
},
["Grant Kill Credit: Interact 3 - Slate [DNT]"] = {
431632,
},
["Grant Kill Credit: Interact 4 - Dead Creature [DNT]"] = {
431634,
},
["Umbral Rush"] = {
431637,
431638,
431660,
},
["Brutal Jab"] = {
431639,
451238,
451239,
},
["Grant Kill Credit: Interact 5 - Slate [DNT]"] = {
431642,
},
["Stone of the Hearth"] = {
431644,
},
["Grant Kill Credit: Interact 6 - Slate [DNT]"] = {
431646,
},
["Primacy"] = {
431654,
431657,
},
["Grant Kill Credit: Knock on Door E [DNT]"] = {
431661,
},
["Channel: Dark Water Magic to Target"] = {
431665,
452280,
},
["Wallclimb"] = {
431667,
435425,
1226763,
},
["Void Zone - Loot Chest - Kill Credit and Object Tracker"] = {
431671,
},
["Chitter Chant"] = {
431674,
},
["Plundering"] = {
431680,
432526,
432527,
432528,
437470,
437639,
437682,
437683,
},
["Stagshell Pheromones"] = {
431682,
},
["Flyer Pheromone"] = {
431686,
},
["Higher Calling"] = {
431687,
},
["Grimweave Shackles"] = {
431697,
456866,
},
["[DNT] Challenge Arathi Recruit"] = {
431701,
},
["Excavate Mind"] = {
431702,
456748,
},
["ReverseCast: Challenge Arathi Recruit"] = {
431703,
},
["Endless Possibility"] = {
431709,
},
["Silken Razorwire"] = {
431713,
431714,
},
["Nozdormu Adept"] = {
431715,
},
["Thread of Fate"] = {
431716,
432895,
432896,
443515,
443519,
443590,
},
["[DNT] Credit"] = {
431717,
460776,
462022,
464737,
1240317,
1253823,
1258369,
1266532,
1268776,
1286312,
1287502,
1293676,
},
["Summoned Crawler Mine"] = {
431719,
},
["Pilfered Explosives"] = {
431721,
431722,
431723,
431724,
431726,
},
["Burning nova"] = {
431725,
},
["[DNT] Theater - Carver (RPS)"] = {
431728,
},
["[DNT] Theater - Cancel Carver (RPS)"] = {
431729,
},
["Sacrosanct Crusade"] = {
431730,
461867,
461885,
461926,
},
["Cliffside Complete - Clear All + Despawn [DNT]"] = {
431736,
},
["Tower Complete - Clear All + Despawn [DNT]"] = {
431737,
},
["Riverbed Complete - Clear All + Despawn [DNT]"] = {
431738,
},
["Recruiting..."] = {
431739,
},
["Cloak of Infinite Potential"] = {
431760,
},
["Grant Kill Credit: Investigate Cry for Help [DNT]"] = {
431763,
},
["Play RTC: Magni Protects Dagran"] = {
431764,
1267075,
},
["Web Channel"] = {
431770,
},
["Numb Limbs"] = {
431773,
},
["Create Area Trigger [DNT]"] = {
431780,
431784,
431787,
432066,
432067,
432166,
434703,
452878,
452880,
452886,
457019,
458202,
466711,
467288,
474405,
1215160,
},
["Gun - Nathan Test"] = {
431782,
},
["11.0 Z1 - Q02 - Accept - Korgran (YGR)"] = {
431786,
},
["Clutch of Wyrm's Awakened Crests"] = {
431789,
},
["Race Times: Hellfire Hustle"] = {
431798,
},
["Race Times: Coilfang Caper"] = {
431799,
},
["Race Times: Blade's Edge Brawl"] = {
431800,
},
["Race Times: Telaar Tear"] = {
431801,
},
["Race Times: Razorthorn Rise Rush"] = {
431802,
},
["Race Times: Auchindoun Coaster"] = {
431803,
},
["Race Times: Tempest Keep Sweep"] = {
431804,
},
["Race Times: Shattrath City Sashay"] = {
431805,
},
["Race Times: Shadowmoon Slam"] = {
431806,
},
["Race Times: Eco-Dome Excursion"] = {
431807,
},
["Race Times: Warmaul Wingding"] = {
431808,
},
["Race Times: Skettis Scramble"] = {
431809,
},
["Race Times: Fel Pit Fracas"] = {
431810,
},
["Erupting Heart"] = {
431811,
},
["Update Player Phase/Auras and Tracking Quest [DNT]"] = {
431814,
},
["Leaning"] = {
431815,
1286439,
},
["Boulderfist Ogre Appears!"] = {
431817,
432250,
},
["Brute Appears"] = {
431818,
},
["Performing"] = {
431819,
},
["Summon Lamplighter Skiff"] = {
431822,
431823,
444969,
444971,
447507,
447509,
447511,
},
["Water Path Instructions"] = {
431824,
},
["Lively Clutch of Wyrm's Dreaming Crests"] = {
431825,
},
["Harvester Part"] = {
431828,
431830,
431837,
},
["Summon Lamplighter Skiff, Reset"] = {
431831,
442145,
442154,
447524,
447527,
447528,
448059,
448070,
},
["[DNT] Kobold Steals Sack"] = {
431836,
},
["[DNT] Player Appearance Aura - Party Leader"] = {
431838,
},
["Master of Destiny"] = {
431840,
431846,
436156,
},
["Pathing"] = {
431844,
},
["Spice Up"] = {
431847,
},
["[DNT] EAB Spot Transport"] = {
431850,
432641,
432826,
432833,
447263,
},
["Main Control-Gear"] = {
431855,
},
["Yawning Basket of Aspect's Awakened Crests"] = {
431857,
},
["Restless Satchel of Drake's Awakened Crests"] = {
431859,
},
["Unpredicta'mole Machine"] = {
431860,
},
["Immutable"] = {
431864,
},
["[DNT] Summons Ride Skiff"] = {
431866,
441170,
441997,
442049,
442050,
447924,
447925,
},
["Lively Clutch of Wyrm's Awakened Crests"] = {
431867,
},
["[DNT] Item Purchase Check"] = {
431869,
},
["Stalwart"] = {
431870,
},
["Summon Faerin"] = {
431871,
439068,
},
["Temporality"] = {
431872,
431873,
},
["Double-time"] = {
431874,
460688,
},
["[DNT] 11.0 Z1 - Theater - Award Participation to Target - 1 (RPS)"] = {
431877,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T0"] = {
431878,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T1"] = {
431879,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2"] = {
431880,
},
["Hearty Hearties"] = {
431881,
},
["[DNT] Starter Pirate Gear - Consumable"] = {
431882,
},
["Steadfast"] = {
431885,
},
["[DNT] Blunted Weapons Collected"] = {
431889,
},
["[DNT] Theater - Weapon Collector (RPS)"] = {
431890,
},
["[DNT] Theater - Cancel Weapon Collector (RPS)"] = {
431891,
},
["Lesser KeyFlame"] = {
431892,
},
["Carrying Cinderbrew"] = {
431895,
437165,
},
["Rowdy Yell"] = {
431896,
431897,
452418,
},
["Toss Cinderbrew"] = {
431902,
431906,
},
["Snuffling"] = {
431908,
431909,
431922,
431959,
431961,
431967,
432025,
432482,
432485,
432488,
432516,
432517,
432518,
432523,
432578,
432583,
432612,
432614,
432617,
432618,
432653,
432654,
432657,
432659,
432660,
432666,
432667,
432792,
433227,
433228,
433270,
449473,
462622,
462677,
462678,
463026,
463027,
463028,
463029,
463030,
463031,
463032,
463033,
463034,
463035,
463036,
463037,
463038,
463039,
1287178,
1295428,
},
["Ascended Detection"] = {
431920,
},
["[DNT] Barrel Explosion - On Hit"] = {
431923,
},
["De-Waxify"] = {
431924,
},
["Quest Objective Push [DNT]"] = {
431928,
431956,
},
["Convoy move Timer [DNT]"] = {
431929,
431955,
},
["[DNT] Trigger Faerin and Anduin to Despawn"] = {
431933,
},
["Webbed Disengage"] = {
431934,
431935,
},
["Lamplighter's Blessing"] = {
431936,
431937,
431963,
},
["[DNT] Pirate Double Jump - Lock Player Jump Action - Ground Cancel"] = {
431938,
},
["[DNT] Barrel Roll - Cancel"] = {
431940,
},
["[DNT] Barrel Roll - Area Trigger Collider"] = {
431943,
},
["Diabolic Ritual: Overlord"] = {
431944,
},
["Rowdy Patrons"] = {
431948,
1256706,
},
["Delicate Silk Parasol"] = {
431949,
},
["Jump to platform"] = {
431952,
},
["Lamplighter's Heal"] = {
431953,
},
["Out of Breath"] = {
431958,
},
["Call Drones"] = {
431960,
449072,
458271,
},
["Flying Wax"] = {
431968,
431997,
432000,
},
["Flask"] = {
431970,
},
["[DNT] Win BULL-E"] = {
431976,
},
["[DNT] Win Barrels o' Fun"] = {
431977,
},
["Minecart Detector"] = {
431978,
},
["Ping Area Around"] = {
431983,
},
["Time Convergence"] = {
431984,
431991,
},
["[DNT] Theater - Set Striker (RPS)"] = {
431986,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 10 (RPS)"] = {
431987,
},
["[DNT] Theater - Cancel Striker (RPS)"] = {
431988,
},
["Phase Out (Delay Trigger)"] = {
431989,
},
["Compass Rose"] = {
431992,
},
["Delicate Jade Parasol"] = {
431994,
},
["Delicate Crimson Parasol"] = {
431998,
},
["Delicate Ebony Parasol"] = {
432001,
},
["Golden Opportunity"] = {
432004,
},
["Motes of Acceleration"] = {
432008,
432060,
432061,
432101,
},
["Ping Area Around (2)"] = {
432010,
},
["Carapace Shard"] = {
432026,
},
["Brutal Fang"] = {
432028,
},
["Venom Fang"] = {
432030,
1254032,
1299187,
},
["Grasping Blood"] = {
432031,
433662,
},
["Slashing Menace"] = {
432035,
432036,
},
["Candlelit Mending"] = {
432037,
432038,
},
["Read Book"] = {
432040,
},
["Race Times: Scalawag Slither"] = {
432043,
},
["Race Times: Daggercap Dart"] = {
432044,
},
["Race Times: Blackriver Burble"] = {
432045,
},
["Race Times: Zul'Drak Zephyr"] = {
432046,
},
["Race Times: Makers' Marathon"] = {
432047,
},
["Race Times: Crystalsong Crisis"] = {
432048,
},
["Race Times: Dragonblight Dragon Flight"] = {
432049,
},
["Race Times: Citadel Sortie"] = {
432050,
},
["Race Times: Sholazar Spree"] = {
432051,
},
["Race Times: Geothermal Jaunt"] = {
432052,
},
["Faerin - Spawn Aura"] = {
432053,
},
["Race Times: Gundrak Fast Track"] = {
432054,
},
["Race Times: Coldarra Climb"] = {
432055,
},
["[DNT] Void Zone - Creature Control - Aura - Rare Tracker"] = {
432057,
},
["Candlelight Scorch"] = {
432059,
456263,
},
["Intensified Warmth"] = {
432065,
},
["Contaminating Goo"] = {
432073,
},
["Contaminating Good"] = {
432074,
},
["[DNT] Whizbang Kill Credit"] = {
432081,
},
["Water Sprayer"] = {
432090,
},
["[DNT] 10.2 - Weekly Seed Wrapper Quest Flagger"] = {
432102,
},
["Well Watered"] = {
432103,
},
["[DNT] - Seedbloom Grant Spell"] = {
432104,
},
["[DNT] Creature Storm Aura"] = {
432107,
},
["[DNT] Hold Picket Sign - Right Arm"] = {
432108,
},
["[DNT] Creature Storm Aura Kill"] = {
432110,
},
["[DNT] Hold Picket Sign - Left Arm"] = {
432111,
},
["[DNT] Creature Storm Fly"] = {
432112,
},
["Cosmic Singularity"] = {
432117,
439680,
439683,
447504,
},
["Tangle Fang"] = {
432118,
444260,
},
["Wicked Cleave"] = {
432120,
432220,
},
["Bedrock Toss"] = {
432121,
432122,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ancient of Lore"] = {
432123,
},
["Toxic Secretion"] = {
432124,
442621,
},
["Venom Bite"] = {
432125,
458311,
1265527,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baron Geddon"] = {
432126,
},
["Envenomed Carapace"] = {
432127,
449896,
},
["10.2.5 HSAnn - HS Spell  - Buff - Blessing of Kings"] = {
432128,
},
["Erupting Webs"] = {
432130,
432132,
432161,
433843,
433844,
433845,
},
["Candlelit Bulwark"] = {
432131,
432133,
},
["Webbed Jab"] = {
432136,
},
["Frigid Slash"] = {
432141,
},
["Venom Slash"] = {
432142,
},
["Dragonriding: AdvFlyFlapUp - Mounted (One-Shot) [DNT]"] = {
432157,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432158,
},
["Alarm"] = {
432159,
},
["Event if Ch3 Q05a/b Both Accepted [DNT]"] = {
432169,
},
["Let's Ride"] = {
432170,
},
["Bail Out"] = {
432172,
},
["Direct Troops"] = {
432173,
},
["Mark Target (DNT)"] = {
432174,
432175,
},
["Carrying A Box [DNT]"] = {
432176,
},
["Throw Cinderbrew"] = {
432179,
432182,
432183,
434573,
450393,
},
["Dragonriding: AdvFlyRollEnd >AdvFlyDown (+AdvFlyDownEnd) - Mounted [DNT]"] = {
432184,
},
["Hot Honey"] = {
432186,
432194,
432196,
},
["Unwanted Heroes Personal Phase [DNT]"] = {
432188,
},
["Channel Void Bubble [DNT]"] = {
432192,
432200,
432201,
465601,
},
["Blazing Belch"] = {
432198,
432203,
},
["Harmonious Horticulture"] = {
432204,
},
["[DNT] Pick Up Loot Animation"] = {
432221,
},
["[DNT] Standing Still With Cane"] = {
432224,
},
["Venom Volley"] = {
432227,
433841,
449031,
458104,
458369,
1291480,
1291482,
1291483,
1305396,
1317258,
},
["[DNT] Killed a Lynchpin"] = {
432230,
},
["Free Memorial Tender"] = {
432244,
},
["Call Brann"] = {
432245,
433122,
440350,
440351,
},
["On a Wagon"] = {
432247,
432253,
},
["Path of the Primal Prison"] = {
432254,
},
["Path of the Bitter Legacy"] = {
432257,
},
["Path of the Scorching Dream"] = {
432258,
},
["[DNT] Pirate Recovery Aura"] = {
432267,
},
["[DNT] Wheelchair"] = {
432278,
432279,
},
["[DNT] Wheels"] = {
432280,
},
["[DNT] Cancel Wheelchair"] = {
432282,
},
["[DNT] Wheelchair Moving"] = {
432283,
},
["[DNT] Wheelchair Still"] = {
432284,
},
["High Speaker Guard Ping [DNT]"] = {
432285,
},
["[DNT] Standing + Talking With Cane"] = {
432287,
},
["Whizbang Area Trigger"] = {
432307,
},
["Whizbang Track Taplist and Kill Credit"] = {
432309,
},
["[DNT] Cane Standing"] = {
432311,
},
["Especially Observant"] = {
432313,
},
["Carrying Crate [DNT]"] = {
432316,
432319,
435275,
436812,
464262,
1216926,
1297047,
},
["Channel: Lava Orb (Above Head - Omni) [DNT]"] = {
432318,
},
["[DNT] Adventurer Class Double Jump Visuals HARDCODED"] = {
432320,
},
["[DNT] Cane Walking"] = {
432321,
},
["[DNT] Cane"] = {
432322,
},
["[DNT] Creature - Attack Cooldown"] = {
432327,
},
["Guardian Brinthe Ping [DNT]"] = {
432331,
},
["Ironsong Injured"] = {
432335,
432358,
},
["Worker's Lunch"] = {
432341,
},
["[DNT] Periodic Scaling Summons"] = {
432343,
432344,
432345,
432346,
1288017,
1288019,
1288022,
1288023,
1288025,
1288026,
},
["Arsenal: Quel'Serrar Skyborn Blades"] = {
432347,
},
["Teleport Cosmetic [DNT]"] = {
432349,
},
["Skip to Last Scenario Step"] = {
432350,
},
["Brazier Ping"] = {
432354,
432390,
440891,
440932,
},
["Azeek on Shoulder [DNT]"] = {
432355,
},
["Teleport Cosmetic to Shoulder [DNT]"] = {
432357,
},
["Massive Remnant"] = {
432359,
432361,
432621,
432622,
443119,
443120,
443178,
},
["Sprinting"] = {
432366,
},
["Burning Brazier"] = {
432391,
432392,
432397,
432398,
},
["[DNT] Convince Actor 01A"] = {
432395,
},
["[DNT] Convince Actor 02A"] = {
432396,
},
["[DNT] Theater - Cancel Actors Dispute (RPS)"] = {
432399,
},
["[DNT] Convince Actor 02B"] = {
432400,
},
["[DNT] Convince Actor 02C"] = {
432401,
},
["Classical Spirits"] = {
432404,
},
["Spiritual Concentration"] = {
432405,
},
["Locking Bite"] = {
432406,
},
["10.2.5 HSAnn - HS Spell  - Attack - Arcane Shot"] = {
432408,
},
["[DNT] Convince Actor 02D"] = {
432409,
},
["[DNT] Convince Actor 01B"] = {
432410,
},
["[DNT] Convince Actor 01C"] = {
432411,
},
["[DNT] Convince Actor 01D"] = {
432412,
},
["Web Lash"] = {
432414,
},
["Treacherous Blow"] = {
432416,
},
["[DNT] Life Beam"] = {
432418,
},
["Vicious Flask"] = {
432429,
},
["Cruel Cleave"] = {
432432,
},
["[DNT] Void Zone - Grant Experience - Kill Creature - T2 - Rare Elite"] = {
432436,
},
["Incendiary Terror"] = {
432437,
432438,
432441,
433360,
1249422,
1316407,
1316408,
1316409,
1316857,
},
["Stygian Seed"] = {
432448,
432454,
},
["Nerubian Eggs"] = {
432451,
459303,
},
["[DNT] Remove a Poster"] = {
432453,
},
["Noble Flying Carpet"] = {
432455,
},
["Itching Waters"] = {
432458,
},
["Wrecking Avenger"] = {
432460,
},
["Hammerfall"] = {
432463,
1224051,
},
["10.2.5 HSAnn - HS Spell  - Buff - Preparation"] = {
432464,
},
["10.2.5 HSAnn - HS Spell  - Buff - Jive Insect"] = {
432469,
},
["Combining Key Halves"] = {
432471,
},
["Sacred Weapon"] = {
432472,
432502,
432616,
432757,
441590,
},
["Saving Graces"] = {
432475,
},
["[DNT] Read Message"] = {
432476,
},
["[DNT] Create Message"] = {
432477,
},
["Holy Armament Override"] = {
432478,
1289922,
1289943,
},
["Event to spawn mage [DNT]"] = {
432481,
436282,
},
["Mage Arrival [DNT]"] = {
432483,
},
["Sarge"] = {
432486,
},
["[DNT] Ping Guardian Alleria"] = {
432489,
443000,
},
["Searing Axe"] = {
432490,
432493,
432751,
432752,
432753,
432754,
432755,
432756,
1256549,
},
["Duck Disguise"] = {
432494,
434348,
436280,
437723,
437729,
437731,
437735,
437736,
437738,
1292630,
},
["Vicious Flask of Manifested Fury"] = {
432497,
},
["10.2.5 HSAnn - Table - Stool - Aura"] = {
432498,
},
["Trigger RTC and apply Combat Phase [DNT]"] = {
432500,
},
["Naaru Cosmetic [DNT]"] = {
432501,
},
["Riding Abroad"] = {
432503,
},
["Righting Plant"] = {
432504,
432505,
},
["Umbral Barrier"] = {
432520,
432522,
1249714,
1251612,
},
["10.2 Dream - World Boss- Aurostor - Push Loot on WQ Complete [DNT] - UNUSED"] = {
432521,
},
["[DNT] Change Name"] = {
432524,
},
["[DNT] Actor Dispute Delay 01B"] = {
432533,
},
["[DNT] Actor Dispute Resolved 01"] = {
432534,
},
["[DNT] Actor Dispute Resolved 02"] = {
432535,
},
["[DNT] Actor Dispute Delay 02B"] = {
432536,
},
["Hurl Junk"] = {
432540,
},
["Explosive Caltrops"] = {
432541,
432542,
432544,
432758,
432759,
432761,
432762,
432763,
432764,
440628,
440629,
450015,
450024,
450026,
450027,
450028,
450029,
450030,
450032,
450033,
450035,
},
["[DNT] Despawn Channel Target"] = {
432543,
},
["Cultist Death [DNT]"] = {
432545,
},
["Fade to Shadow"] = {
432547,
432765,
432766,
432767,
},
["[DNT] Name/Title Override - Aspects"] = {
432548,
432552,
432554,
432556,
432557,
432560,
},
["Majestic Azure Peafowl"] = {
432558,
},
["Flint and Tinder"] = {
432561,
1272120,
},
["Brilliant Sunburst Peafowl"] = {
432562,
},
["Manifested Fury"] = {
432563,
},
["Starry Twilight Peafowl"] = {
432564,
},
["Black Hail"] = {
432565,
432603,
432606,
},
["Underwater Barrier"] = {
432566,
432570,
},
["No Tasks"] = {
432567,
432683,
},
["Chaos Salvo"] = {
432569,
432592,
432596,
},
["[DNT] Return"] = {
432572,
},
["Rage Subsided"] = {
432574,
},
["Waiting Room"] = {
432575,
},
["Guardian Ping [DNT]"] = {
432584,
432587,
432588,
1215187,
1215188,
1215189,
1215190,
1215191,
1215192,
},
["Ride Niffen"] = {
432590,
432591,
},
["Cannon Fodder"] = {
432593,
},
["Faeform"] = {
432594,
432768,
432769,
432770,
448906,
},
["Dig Visual: Urn (Sm)"] = {
432599,
},
["[DNT] Kill Credit - Golden Egg"] = {
432604,
},
["Clayscale Hornstrider"] = {
432610,
},
["Endless Wrath"] = {
432615,
452244,
},
["Contribute Massive Remnant"] = {
432623,
432632,
},
["Undisputed Ruling"] = {
432626,
432629,
},
["Judicious Skies"] = {
432630,
},
["Out of Combat"] = {
432631,
1247606,
},
["[DNT] Start RP"] = {
432634,
433370,
1223683,
1223684,
1224069,
1224071,
1254315,
1254316,
1271659,
1271664,
1271665,
1272156,
1279345,
1279346,
},
["[DNT] Lukou Visual"] = {
432635,
},
["[DNT] Lukou Transport Aura"] = {
432636,
},
["[DNT] Throw Rotten Apple"] = {
432649,
},
["[DNT] Weaver Rep Turn-In"] = {
432669,
434577,
434583,
434804,
434805,
434806,
434807,
},
["Summon Razormouth"] = {
432670,
},
["Cosmetic Transform [DNT]"] = {
432672,
437483,
438307,
438314,
},
["Swipe Loot"] = {
432673,
},
["Summon Looter"] = {
432676,
432677,
},
["Digging Retreat"] = {
432678,
},
["Looting Remnants"] = {
432684,
432780,
},
["Frozen Wellspring"] = {
432775,
},
["Embrace the Void"] = {
432781,
432799,
432903,
438848,
456468,
},
["Demonic Art: Mother of Chaos"] = {
432794,
},
["Demonic Art: Pit Lord"] = {
432795,
},
["Solidarity"] = {
432802,
},
["Sarge Periodic"] = {
432803,
},
["Forewarning"] = {
432804,
},
["Training Spell - Kill Credit"] = {
432808,
},
["Training Spell - Start Convo"] = {
432809,
},
["Tactical Strike"] = {
432813,
439147,
439148,
439149,
},
["Diabolic Ritual: Mother of Chaos"] = {
432815,
},
["Diabolic Ritual: Pit Lord"] = {
432816,
},
["Test Alchemy Category"] = {
432817,
},
["Visual: Faerin Channeled shield"] = {
432819,
},
["Shark Ambush Tell"] = {
432820,
432823,
432853,
},
["Shared Resolve"] = {
432821,
},
["Fear No Evil"] = {
432834,
1265541,
},
["Idol of Final Will"] = {
432842,
458053,
459028,
459029,
459033,
459034,
459038,
459039,
},
["Nelle"] = {
432844,
},
["Shadow Link"] = {
432847,
},
["Ping: Foreman's office found [DNT]"] = {
432849,
},
["Training Spell - Visible Aura"] = {
432850,
},
["Training Spell - Invisible Aura"] = {
432851,
},
["Training Spell - Dual Effects"] = {
432852,
},
["Black Shards"] = {
432854,
432855,
432856,
},
["Throw Flowers"] = {
432857,
432859,
},
["[DNT] On Throw Flowers"] = {
432858,
},
["[DNT] Theater - Cancel Throw Flowers (RPS)"] = {
432860,
},
["Grant Kill Credit: Office object investigated [DNT]"] = {
432861,
},
["Laying Down Arms"] = {
432866,
},
["Bulwark of the Weak"] = {
432868,
432870,
432874,
432905,
432953,
448352,
448354,
448370,
},
["10.2.5 HSAnn Send Mailer"] = {
432869,
},
["Deepsong"] = {
432871,
},
["Slime pool"] = {
432875,
432910,
436868,
},
["Black Blood Orb"] = {
432876,
443029,
443030,
443041,
},
["Prepare Algari Flask Cauldron"] = {
432877,
432878,
432879,
},
["Dig Visual: Jaw Bone (Med)"] = {
432880,
},
["Dig Visual: Tuskarr Figurine (Lg)"] = {
432881,
},
["Dig Visual: Tuskarr Box (Sm)"] = {
432882,
},
["Dig Visual: Tuskarr Dummy (Med)"] = {
432883,
},
["Construction Window: Algari Flask Cauldron"] = {
432884,
},
["Dig Visual: Statue Foot (Lg)"] = {
432885,
},
["[DNT] Ping Arathi Captive"] = {
432886,
},
["Dig Visual: Smith Hammer (Med)"] = {
432887,
},
["Buggsy"] = {
432888,
},
["Dig Visual: Djaradin Jar (Sm)"] = {
432889,
},
["Dig Visual: Djaradin Tablet (Lg)"] = {
432890,
},
["Algari Flask Cauldron Tracker (DNT)"] = {
432893,
432894,
},
["[DNT] Summon Guardians: Magni & Dagran"] = {
432900,
},
["Viscous Darkness"] = {
432909,
441216,
441222,
441289,
443150,
447146,
459961,
},
["Old God Aura"] = {
432918,
},
["Deepsong Resonance"] = {
432926,
432928,
},
["Carry Egg basket [DNT]"] = {
432927,
441480,
},
["Create Flask of Tempered Aggression (DNT)"] = {
432930,
432937,
432944,
},
["Create Flask of Tempered Swiftness (DNT)"] = {
432931,
432938,
432945,
},
["Create Flask of Tempered Versatility (DNT)"] = {
432932,
432939,
432946,
},
["Create Flask of Tempered Mastery (DNT)"] = {
432933,
432940,
432947,
},
["Create Flask of Alchemical Chaos (DNT)"] = {
432934,
432941,
432948,
},
["Create Flask of Rampant Toxicity (DNT)"] = {
432935,
432942,
432949,
},
["Create Flask of Saving Graces (DNT)"] = {
432936,
432943,
432950,
},
["Grimoire of the Ancient Observer"] = {
432954,
},
["Rescue Injured Earthen"] = {
432955,
},
["[DNT] Kevo ya Siti's Empowerment"] = {
432956,
432983,
},
["Drew's Test Reverse Cone"] = {
432958,
432961,
},
["Algari Flask Cauldron"] = {
432962,
},
["Algari Potion Cauldron"] = {
432963,
},
["Alarm Shrill"] = {
432967,
},
["Phase Lunge"] = {
432969,
435403,
435410,
446819,
},
["Prayer Visual [DNT]"] = {
432970,
},
["Revolting Spit"] = {
432982,
439177,
},
["Gunked! [DNT]"] = {
432986,
},
["Unrelenting Charger"] = {
432990,
442221,
442264,
},
["Bonds of Fellowship"] = {
432992,
433710,
},
["Streamlined Relic"] = {
432994,
439688,
439732,
440951,
459121,
459122,
459123,
459124,
459125,
459126,
459127,
459128,
459129,
459130,
459131,
459132,
},
["[DNT] Activate Keg Taps"] = {
432996,
},
["[DNT] Deactivate Keg Taps"] = {
432997,
},
["Pestilent Bolt"] = {
432998,
},
["Extraction Strike"] = {
433002,
},
["Follow-Up Strike"] = {
433003,
},
["[DNT]End Fight"] = {
433004,
433005,
467189,
467190,
},
["Blessing of the Forge"] = {
433011,
434132,
434255,
},
["Amirdrassil Teleport to Stormwind"] = {
433012,
},
["Blessed Assurance"] = {
433015,
433019,
},
["Breath Siphon"] = {
433016,
433027,
},
["Amirdrassil Teleport to Hyjal"] = {
433017,
},
["Portal to Mount Hyjal"] = {
433018,
},
["Amirdrassil Teleport to Darkshore"] = {
433021,
433022,
},
["Portal to Darkshore"] = {
433023,
},
["Amirdrassil Teleport to Val'sharah"] = {
433024,
},
["Thick Fog"] = {
433026,
},
["[DNT] Safe Landing + Movement Slow"] = {
433032,
},
["[DNT] On Actor Dispute"] = {
433034,
},
["[DNT] Theater - Cancel Actor Dispute (RPS)"] = {
433035,
},
["[DNT] Void Zone Quest Step Complete"] = {
433036,
},
["Darkshore Teleport to Bel'ameth"] = {
433037,
444643,
},
["Portal to Bel'ameth"] = {
433038,
433049,
433056,
433175,
433911,
444644,
444649,
444655,
444658,
444663,
1252942,
},
["[DNT] Large Site - Pick Stones - Rock Visual"] = {
433039,
},
["Illusive Step"] = {
433040,
444915,
444920,
},
["Pale Illusion"] = {
433041,
444928,
},
["Hyjal Teleport to Bel'ameth"] = {
433050,
444646,
},
["Necrotic End"] = {
433054,
433057,
445252,
445255,
},
["Val'sharah Teleport to Bel'ameth"] = {
433055,
444654,
},
["Backpack Full of Rocks"] = {
433061,
},
["Cancel Rock Backpack [DNT]"] = {
433062,
},
["Mixture Mistake"] = {
433063,
},
["Carry Ribbon [DNT]"] = {
433069,
},
["Fishing (Blue Fishing Pole + Azsuna Bobber) [DNT]"] = {
433070,
},
["Hearthstone Win"] = {
433071,
},
["Something Amiss"] = {
433072,
433648,
},
["Fishing (Blue Fishing Pole + Suramar Bobber) [DNT]"] = {
433073,
},
["Hearthstone Loss"] = {
433074,
},
["Fishing (Bamboo Fishing Pole + Valsharah Bobber) [DNT]"] = {
433075,
},
["Grimoire of the Vile Tyrant"] = {
433076,
},
["Grimoire of the Bloodrage Tyrant"] = {
433077,
},
["Breaking Down"] = {
433080,
},
["Grimoire of the Felbrute Tyrant"] = {
433081,
},
["Grimoire of the Netherwalk Tyrant"] = {
433083,
},
["Lovely Duckling"] = {
433085,
},
["Formulated Courage"] = {
433087,
},
["10.2.5 HSAnn - HS Minion  - Transform - Ragnaros"] = {
433092,
},
["[DNT] Highlight Aura"] = {
433093,
1268725,
},
["Beetriz"] = {
433098,
},
["Putrid"] = {
433099,
433649,
},
["10.2.5 HSAnn - HS Minion  - Transform - Abomination"] = {
433101,
},
["10.2.5 HSAnn - HS Minion  - Deathrattle - Abomination"] = {
433103,
},
["Divine Guidance"] = {
433106,
433807,
433808,
460822,
1228455,
1310389,
},
["[DNT] Character Fix"] = {
433108,
},
["Jani's Blessing"] = {
433109,
},
["Respawn Point"] = {
433110,
1248809,
},
["Channel Eye"] = {
433111,
433487,
433489,
433491,
433494,
433497,
},
["Click Eye"] = {
433112,
433488,
433490,
433492,
433495,
433498,
},
["Bearer of the Flame"] = {
433114,
466730,
466731,
466733,
467320,
467324,
467325,
1237817,
},
["[DNT] Ping Arathi Area Trigger Holder"] = {
433118,
1224482,
1263290,
},
["[DNT] Teleport: Skip Scenario"] = {
433119,
},
["Rope Visual [DNT]"] = {
433121,
457576,
463436,
463553,
1253490,
},
["Life Siphoning"] = {
433123,
},
["Minor Finds - Artifact Loot Controller [DNT]"] = {
433125,
},
["10.2.5 HSAnn - HS Minion  - Transform - Scarlet Crusader"] = {
433127,
},
["Ping: Interrupt [DNT]"] = {
433129,
},
["Grant Kill Credit: conversation heard [DNT]"] = {
433130,
},
["[DNT] Interjection Override Aura"] = {
433131,
},
["Let Them Finish"] = {
433132,
},
["Interject"] = {
433133,
},
["10.2.5 HSAnn - HS Minion  - Divine Shield"] = {
433134,
},
["[DNT] Finish Investigating pt. 2"] = {
433136,
},
["[DNT] Finish Investigating pt. 1"] = {
433137,
},
["10.2.5 HSAnn - HS Minion  - Transform - Alleycat"] = {
433138,
},
["Ping: outbreak started [DNT]"] = {
433139,
},
["Grant Kill Credit: magni dagran retreated [DNT]"] = {
433140,
},
["[DNT] Delayed kill credit: magni & dagran retreat"] = {
433141,
},
["[DNT] MDD post-scene teleport"] = {
433142,
},
["[DNT] Attach investigation area trigger"] = {
433143,
},
["[DNT] Guardian Ping + Root w/anim + Remove leash"] = {
433145,
},
["[DNT] Fog Aura"] = {
433148,
},
["[DNT] Magni's Mystery Blast"] = {
433149,
},
["10.2.5 HSAnn - HS Minion  - Transform - Tabby Cat"] = {
433150,
},
["Play Non-Collectible Card"] = {
433151,
},
["Grant Kill Credit: Clue Slate 01 [DNT]"] = {
433153,
},
["Grant Kill Credit: Clue Slate 02 [DNT]"] = {
433154,
},
["Grant Kill Credit: Clue Slate 03 [DNT]"] = {
433155,
},
["Grant Kill Credit: Clue Slate 04 [DNT]"] = {
433156,
},
["Grant Kill Credit: Clue Slate 05 [DNT]"] = {
433157,
},
["Grant Kill Credit: Clue Slate 06 [DNT]"] = {
433158,
},
["Grant Kill Credit: Clue Slate 07 [DNT]"] = {
433159,
},
["Grant Kill Credit: Clue Slate 08 [DNT]"] = {
433160,
},
["Grant Kill Credit: Foreman scroll Found (any) [DNT]"] = {
433161,
},
["[DNT] Taelloch Cave COMBAT PHASE aura"] = {
433162,
},
["Ping: Blockage inspected [DNT]"] = {
433163,
},
["[DNT] blockage destroyed"] = {
433164,
},
["Grant Kill Credit: Memory viewed [DNT]"] = {
433165,
},
["[DNT] Timeline Scene: The Foreman's Memory"] = {
433166,
},
["Grant Kill Credit: gem examined [DNT]"] = {
433167,
},
["Ping: Q8 accepted [DNT]"] = {
433168,
},
["Amirdrassil Teleport to Feathermoon"] = {
433171,
},
["Portal to Feathermoon Stronghold"] = {
433173,
},
["Feathermoon Teleport to Bel'ameth"] = {
433174,
444662,
},
["Holy Flamethrower"] = {
433176,
},
["Looted Ore"] = {
433179,
},
["Inspect Scout"] = {
433181,
},
["Potion Spillover"] = {
433187,
},
["Flask Spillover"] = {
433188,
},
["10.2.5 HSAnn - HS Minion  - Transform - Cairne Bloodhoof"] = {
433192,
},
["10.2.5 HSAnn - HS Minion  - Transform - Baine Bloodhoof"] = {
433193,
},
["Hearthstone Card: Scarlet Crusader"] = {
433197,
},
["Darktide"] = {
433198,
433691,
442657,
448225,
466926,
466937,
467328,
467335,
1225399,
1230931,
1253569,
1258788,
1269636,
1279519,
1286883,
},
["Hazardous Beam"] = {
433200,
442528,
462892,
462898,
462922,
},
["[DNT] Quest - Kill Credit - Picked Up - Item"] = {
433201,
},
["Hearthstone Card: Shadow Word: Ruin"] = {
433202,
},
["[DNT] Quest - Kill Credit - Picked Up - Spell"] = {
433203,
},
["[DNT] Theater - Builder (RPS)"] = {
433218,
},
["[DNT] Theater - Cancel Builder (RPS)"] = {
433222,
},
["Visible Aura"] = {
433223,
},
["Invisible Aura"] = {
433229,
},
["Phial Spillover"] = {
433230,
},
["Conversation/Kill Credit"] = {
433231,
},
["Stalactite Smash"] = {
433236,
433238,
433260,
},
["[DNT] Darkness wave"] = {
433241,
433276,
},
["Rubble Credit [DNT]"] = {
433242,
},
["Summon Nightclaw"] = {
433243,
433247,
},
["Minecart Explosion"] = {
433245,
},
["[DNT] Scenario Aura"] = {
433250,
},
["Explosion Timer [DNT]"] = {
433258,
433259,
},
["Will of the Machine"] = {
433261,
},
["[DNT] Combat Phase - Aura"] = {
433262,
},
["Kuldas Channel [DNT]"] = {
433266,
},
["[DNT] Rocket Item"] = {
433268,
},
["[DNT] Rocket Item - Jump Charge"] = {
433269,
},
["[DNT] Rocket Item - Jump Charge - Land - Eject Passengers"] = {
433272,
},
["[DNT] Darkness wave visual"] = {
433277,
},
["Savage Blue Battle Turtle"] = {
433281,
},
["Ore Toss"] = {
433285,
453857,
},
["Food Hit"] = {
433286,
},
["Spider Kill Credit [DNT]"] = {
433289,
},
["Nebb and Snubjaw Conversation [DNT]"] = {
433291,
},
["Prepare Algari Potion Cauldron"] = {
433292,
433293,
433294,
},
["Construction Window: Algari Potion Cauldron"] = {
433295,
},
["Algari Potion Cauldron Tracker (DNT)"] = {
433296,
433297,
},
["Hearthstone Card: Chillwind Yeti"] = {
433298,
},
["Hearthstone Card: Alley Cat"] = {
433299,
},
["Hearthstone Card: Grove Tender"] = {
433300,
},
["Parasitic Infestation"] = {
433301,
},
["Hearthstone Card: Abomination"] = {
433302,
},
["Hearthstone Card: Arcane Golem"] = {
433303,
},
["Hearthstone Card: Ancient of Lore"] = {
433304,
},
["Hearthstone Card: Hogger"] = {
433305,
},
["Hearthstone Card: Baron Geddon"] = {
433306,
},
["Hearthstone Card: Blessing of Kings"] = {
433307,
},
["Holding an Egg [DNT]"] = {
433308,
},
["Hearthstone Card: Arcane Missiles"] = {
433309,
},
["Hearthstone Card: Arcane Explosion"] = {
433310,
},
["Hearthstone Card: Arcane Shot"] = {
433311,
},
["Hearthstone Card: Pyroblast"] = {
433312,
},
["Hearthstone Card: Blizzard"] = {
433313,
},
["Hearthstone Card: Righteousness"] = {
433314,
},
["Hearthstone Card: Preparation"] = {
433315,
},
["Hearthstone Card: Charged Devilsaur"] = {
433316,
},
["Hearthstone Card: Jive, Insect"] = {
433317,
},
["Not Visible Aura [DNT]"] = {
433318,
},
["Kill Credit and Conversation [DNT]"] = {
433319,
},
["Create Algari Mana Potion (DNT)"] = {
433322,
433332,
433342,
},
["Create Cavedweller's Delight (DNT)"] = {
433323,
433333,
433343,
},
["Create Slumbering Soul Serum (DNT)"] = {
433324,
433334,
433344,
},
["Create Draught of Silent Footfalls (DNT)"] = {
433325,
433335,
433345,
},
["Create Draught of Shocking Revelations (DNT)"] = {
433326,
433336,
433346,
},
["Create Grotesque Vial (DNT)"] = {
433327,
433337,
433347,
},
["Create Potion of Unwavering Focus (DNT)"] = {
433328,
433338,
433348,
},
["Create Frontline Potion (DNT)"] = {
433329,
433339,
433349,
},
["Create Tempered Potion (DNT)"] = {
433330,
433340,
433350,
},
["Create Potion of the Reborn Cheetah (DNT)"] = {
433331,
433341,
433351,
},
["Ensemble: Spring Reveler's Lavender Collection"] = {
433352,
},
["[DNT] Item - Rocket - Land"] = {
433353,
},
["Return to Dungeon Entrance"] = {
433367,
},
["[DNT] Item - Rocket - Mount"] = {
433372,
},
["[DNT] Item - Rocket - Boost"] = {
433379,
},
["[DNT] Item - Rocket - Boost - Start"] = {
433381,
},
["Wall of Swarmspikes"] = {
433382,
433383,
433384,
433385,
},
["[DNT] Item - Rocket - Boost - Gravity"] = {
433386,
},
["[DNT] Bind"] = {
433388,
443315,
443316,
},
["Extract Gem"] = {
433397,
436521,
1223467,
},
["[DNT] Tutorial Complete"] = {
433399,
},
["Skitter Charge"] = {
433403,
433405,
433406,
450194,
450197,
450198,
},
["[DNT] Tracking"] = {
433404,
1245832,
1245944,
},
["Web Mine"] = {
433409,
433419,
},
["Fearful Shriek"] = {
433410,
},
["Evacuated"] = {
433413,
},
["Kill Credit - Large [DNT]"] = {
433415,
},
["Override Bar [DNT]"] = {
433416,
460465,
472569,
},
["Dismount Stormrook"] = {
433420,
434516,
},
["Nerubian Silk Baloon Mine - Long"] = {
433423,
},
["Summon Gryphadin"] = {
433424,
},
["Fade Web - 2.5"] = {
433429,
433437,
},
["Web - 2.5"] = {
433430,
},
["Spawn Corpse Marker"] = {
433431,
},
["Web - 5"] = {
433435,
453926,
},
["[DNT] Alleria holding blade"] = {
433439,
},
["Web - 10"] = {
433440,
453944,
},
["Fade Web - 10"] = {
433441,
},
["Web Launch"] = {
433448,
433449,
433450,
433513,
458982,
459000,
459004,
459006,
459012,
},
["Grimoire of the Blasted Observer"] = {
433451,
},
["Grimoire of the Zealous Observer"] = {
433452,
},
["Nerubian"] = {
433453,
433454,
434110,
439808,
441551,
446312,
446315,
449503,
449699,
451030,
452752,
452753,
452763,
453240,
453501,
455388,
455390,
456681,
456683,
464869,
1295497,
},
["Grimoire of the Mana-Gorged Observer"] = {
433456,
},
["Grimoire of the Dire Observer"] = {
433467,
},
["Grimoire of the Plagued Observer"] = {
433468,
},
["Grimoire of the Whispering Observer"] = {
433469,
},
["[DNT] Revive Teammate - Override"] = {
433470,
},
["[DNT] Revive"] = {
433471,
},
["Phase Blades"] = {
433475,
433517,
433518,
433519,
433869,
433877,
433880,
433897,
434155,
434860,
435143,
442984,
454721,
460161,
464224,
464225,
464227,
464231,
464232,
464233,
1235246,
1235576,
},
["Decor Item Test"] = {
433476,
},
["Teleport to Coreway [DNT]"] = {
433477,
},
["End Scene [DNT]"] = {
433478,
},
["[DNT] Web Wall - Aura"] = {
433493,
},
["Mount Getaway Flyer"] = {
433496,
442291,
},
["Looted Torch"] = {
433500,
436338,
440810,
},
["Fang's Bite"] = {
433509,
},
["Resurrecting Crew Member"] = {
433515,
434438,
436758,
},
["[DNT]Give Player Conch Whistle"] = {
433516,
},
["Frost Cosmetic [DNT]"] = {
433525,
},
["Grimoire of the Xorothian Darkglare"] = {
433532,
},
["Grimoire of the Eredathian Darkglare"] = {
433533,
},
["Grimoire of the Abyssal Darkglare"] = {
433534,
},
["Grimoire of the Riftsmolder Darkglare"] = {
433535,
},
["Kneel Working with Nail [DNT]"] = {
433538,
},
["Brushing [DNT]"] = {
433540,
471611,
1301524,
},
["Hearthstone Card: Cairne Bloodhoof"] = {
433543,
},
["Vigor Cache"] = {
433547,
},
["Crystallization"] = {
433549,
433666,
433667,
433668,
433670,
433673,
453210,
453250,
},
["Rite of Sanctification"] = {
433550,
433568,
},
["10.2.5 HSAnn - HS Minion  - Transform - Arcane Golem"] = {
433553,
},
["Towing Golden Egg"] = {
433555,
433556,
443308,
443463,
},
["10.2.5 HSAnn - HS Minion  - Transform - Hogger"] = {
433557,
},
["Golden Egg Visual"] = {
433561,
},
["Scrit Follower Summon [DNT]"] = {
433562,
},
["Golden Egg Movement"] = {
433563,
443467,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Grover Tender"] = {
433564,
},
["Nebb Follower Maintain Aura [DNT]"] = {
433566,
},
["Mole Machine Entrance"] = {
433567,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Arcane Golem"] = {
433570,
},
["Rite of Adjuration"] = {
433583,
433584,
433682,
},
["Splashed!"] = {
433600,
433651,
},
["10.2.5 HSAnn - HS Table - Table Turn Aura"] = {
433601,
},
["Flame Visual"] = {
433602,
},
["Thread of Critical Strike"] = {
433609,
443197,
443207,
443216,
452599,
452607,
452615,
463469,
},
["Thread of Haste"] = {
433610,
443195,
443205,
443214,
452593,
452601,
452609,
452617,
},
["Thread of Leech"] = {
433611,
443194,
443204,
443213,
452594,
452602,
452610,
452618,
},
["Thread of Mastery"] = {
433612,
443193,
443202,
443212,
452595,
452603,
452611,
452619,
},
["Thread of Speed"] = {
433613,
443200,
443210,
443220,
452623,
452624,
452625,
452626,
},
["Thread of Stamina"] = {
433614,
443199,
443209,
443218,
452597,
452605,
452613,
452621,
},
["Thread of Versatility"] = {
433615,
443198,
443208,
443217,
452598,
452606,
452614,
452622,
},
["For Whom the Bell Tolls"] = {
433618,
},
["Call Mole Machine"] = {
433642,
433643,
435558,
1217905,
1217906,
},
["Ensemble: Spring Reveler's Lavender Apparel"] = {
433644,
},
["Alternate End [DNT]"] = {
433645,
},
["10.2.5 HSAnn - HS Minion  - Transform - Gnoll - Hogger End of Your Turn"] = {
433652,
},
["10.2.5 HSAnn - HS Minion - Buff - Taunt"] = {
433663,
},
["[DNT] Ozumat"] = {
433664,
},
["10.2.5 HSAnn - HS Minion  - End of Your Turn - Baron Geddon"] = {
433675,
},
["Roska's Water Totem"] = {
433676,
},
["[DNT] Clues Kill Credit"] = {
433680,
},
["[DNT] Player - Game Starting Aura"] = {
433686,
},
["Cancel Totem Marker Aura [DNT]"] = {
433687,
},
["Shadow Orb Visual"] = {
433690,
},
["Leave Minecart"] = {
433694,
},
["Despawn Totem Ping [DNT]"] = {
433695,
},
["Minor Find - Totem Area Trigger - Need Excavation Aura [DNT]"] = {
433696,
},
["[DNT] Pages Acquired"] = {
433697,
433698,
},
["10.2.5 HSAnn - HS Spell  - Ragnaros - EndYourTurn"] = {
433701,
},
["Channel: Show-Off (Shadow) [DNT]"] = {
433709,
},
["Earthrender"] = {
433712,
433714,
433715,
},
["One with the Darkness"] = {
433716,
},
["Aegis of Ironforge"] = {
433720,
434904,
463154,
},
["Primal Wellspring Water"] = {
433726,
},
["Cut Webbing"] = {
433727,
433756,
433836,
},
["Crystal Channeling"] = {
433729,
},
["Purified Wellspring Water"] = {
433734,
434218,
},
["[DNT] Eadweard Area"] = {
433735,
},
["Gnomish Gravity Launcher"] = {
433743,
433744,
433783,
433784,
433787,
433789,
433793,
433851,
},
["Ceaseless Swarm"] = {
433746,
433747,
433781,
450969,
450981,
1242046,
},
["Protective Growth"] = {
433748,
},
["[DNT]Pen Plant Kill Credit"] = {
433750,
},
["Holy Visual [DNT]"] = {
433754,
},
["10.2.5 HSAnn - HS Spell - Arcane Explosion"] = {
433760,
},
["Traitor's Ambition Risen"] = {
433763,
},
["Gryphon Ride [DNT]"] = {
433764,
433767,
439842,
1312039,
1312041,
},
["Eye of the Swarm"] = {
433765,
433766,
433779,
434408,
435151,
},
["10.2.5 HSAnn - HS Minion  - Battlecry - Ancient of Lore"] = {
433775,
},
["[DNT] 10FX Void Beam, Cosmic -> STATE_OMNI"] = {
433782,
},
["Grasping Slash"] = {
433785,
},
["Immune to Prey [DNT]"] = {
433788,
},
["Satchel of Drake's Awakened Crests"] = {
433790,
},
["Reese"] = {
433791,
},
["Erratic Energy"] = {
433795,
433796,
433798,
1246224,
},
["Pouch of Whelpling's Awakened Crests"] = {
433800,
},
["Hap'he"] = {
433802,
},
["[DNT] Play Anduin Struggle RTC"] = {
433812,
},
["Loss!"] = {
433816,
},
["TEMP [DNT]"] = {
433818,
1217174,
},
["Ensemble: Dark Ranger General's Kit"] = {
433822,
},
["Skin of the Earth"] = {
433823,
},
["Wellspring's Frost"] = {
433826,
433829,
},
["Dream Surge"] = {
433831,
},
["Huge Shadow Portal Visual"] = {
433833,
},
["Kill Credit and Dummy Ping [DNT]"] = {
433837,
455517,
1225374,
},
["Phase: Kobyss Stealthed"] = {
433838,
},
["Eyes of the Sentinels"] = {
433839,
},
["Inspect Body"] = {
433842,
},
["Rites of Flame"] = {
433846,
},
["Rites of Lightning"] = {
433847,
},
["Rites of Metal"] = {
433848,
},
["Angle Test"] = {
433849,
},
["Sleep Zzz [DNT]"] = {
433852,
},
["10.2.5 HSAnn - HS Spell  - Attack - Forbidden Words"] = {
433854,
},
["Lightning Strike - Impact [DNT]"] = {
433860,
},
["Currency Drop [DNT]"] = {
433870,
},
["Currency Award [DNT]"] = {
433872,
},
["Crystal Cover Just for Spell FX [DNT]"] = {
433876,
},
["Companion Ability"] = {
433878,
},
["Boost!"] = {
433881,
},
["10.2.5 HSAnn - HS Spell  - Attack - Shadow Word: Ruin"] = {
433886,
},
["Infernal Bolt"] = {
433891,
434506,
},
["Vampiric Strike"] = {
433895,
433899,
433901,
434422,
434674,
445669,
},
["Excoriation"] = {
433896,
439632,
},
["10.2.5 HSAnn - HS Spell  - Attack - Pyroblast"] = {
433902,
},
["Lifting Cat"] = {
433904,
440657,
440659,
440660,
472374,
},
["Prophet's Will"] = {
433905,
},
["[DNT] Summon Cat"] = {
433906,
},
["Stormwind Teleport to Bel'ameth"] = {
433910,
444656,
},
["Teleport: Amirdrassil"] = {
433914,
},
["[DNT] Get Thread"] = {
433916,
439862,
},
["[DNT] Kuldas Machine Speaker Ritual - Cosmetic Channel"] = {
433923,
},
["Warlock Visual [DNT]"] = {
433926,
},
["Breakable WAHammer - Kneeling - 01"] = {
433927,
},
["Moonwell Prayer [DNT]"] = {
433929,
},
["Unstable Barrage"] = {
433930,
434021,
434022,
434070,
434071,
434072,
},
["Nature Beam [DNT]"] = {
433933,
},
["Newly Turned"] = {
433934,
433981,
434493,
},
["Reading [DNT]"] = {
433937,
},
["[DNT] Play Restore the Flame RTC"] = {
433941,
},
["A Tiny Dragon Goblet"] = {
433944,
},
["Bolt Boosted"] = {
433946,
},
["[DNT] Awakening The Machine Start/Teleport"] = {
433947,
},
["[DNT] Helm Credit - Elemental"] = {
433950,
},
["Applying Poultice"] = {
433951,
434045,
},
["Mage Visual [DNT]"] = {
433952,
433959,
},
["[DNT] Summon - Random Chance"] = {
433953,
433960,
455506,
},
["Dig Up!"] = {
433964,
},
["Arathi Bomb"] = {
433966,
434670,
434671,
434675,
434676,
434677,
448462,
448465,
448630,
448835,
451077,
451089,
451090,
451093,
},
["[DNT] Alt Skip"] = {
433967,
},
["Crawler Venom"] = {
433968,
434080,
438941,
},
["[DNT] Broadcast Text"] = {
433971,
},
["A Tiny Explorer's Hat"] = {
433972,
},
["A Tiny Ear Warmer"] = {
433975,
},
["[DNT] Teleport: Vale of Eternal Blossoms"] = {
433979,
441157,
},
["Dragging Webbed Victim [DNT]"] = {
433999,
434002,
},
["10.2.5 HSAnn - HS Spell  - Buff - Righteousness"] = {
434016,
},
["Worgen Flight Form"] = {
434017,
},
["Algari Prospecting"] = {
434018,
},
["Algari Crushing"] = {
434020,
},
["RAF No AI Re-evaluate"] = {
434023,
},
["[DNT] Mechano-Hog Timer"] = {
434026,
},
["World Quests & Adventure Mode"] = {
434027,
1234841,
},
["[DNT] Player Tracker - Has Not Killed"] = {
434032,
},
["Blood-Soaked Ground"] = {
434033,
434034,
},
["[DNT] Hold Dream Orb"] = {
434035,
},
["[DNT] Hold Nature Orb"] = {
434036,
},
["Widget Icons - Water [DNT]"] = {
434039,
},
["Widget Icons - Earth [DNT]"] = {
434040,
},
["Widget Icons - Air [DNT]"] = {
434041,
},
["Delves Ability"] = {
434042,
434043,
434240,
},
["Targeting Trigger"] = {
434046,
434848,
436131,
436135,
436137,
442369,
462793,
},
["[DNT] Summon - Drakonid"] = {
434047,
},
["Flame Trap"] = {
434048,
},
["Darkfire Barrage"] = {
434049,
434053,
434109,
434116,
},
["[DNT] Summon - Djaradin"] = {
434052,
},
["Summon Spiders from Grub Eggs [DNT]"] = {
434054,
},
["[DNT] Summon - Tuskarr A"] = {
434055,
},
["[DNT] Summon - Tuskarr B"] = {
434056,
},
["[DNT] Summon - Centaur"] = {
434057,
},
["[DNT] Summon - Scarabs"] = {
434058,
},
["[DNT] Summon - Gnolls"] = {
434059,
},
["10.2.5 HSAnn - HS Table - Stool - Your Turn"] = {
434066,
435764,
},
["10.2.5 HSAnn - HS Table - Stool - NOT Your Turn"] = {
434067,
},
["Summon Cannon Vehicle"] = {
434068,
},
["Large Site - Pull Weeds 1 - Talking Head"] = {
434074,
},
["Large Site - Pull Weeds 2 - Talking Head"] = {
434076,
},
["Dark Rebound"] = {
434077,
434078,
},
["[DNT] Awakening The Machine End/Teleport"] = {
434082,
},
["10.2.5 HSAnn - HS Minion - Buff - Hand of Protection"] = {
434086,
},
["Hearthstone Card: Hand of Protection"] = {
434088,
},
["Spinneret's Strands"] = {
434089,
434090,
434091,
434093,
434113,
439779,
439781,
439782,
439783,
439784,
439801,
442037,
442038,
451124,
456170,
459649,
465674,
},
["Bottled Time"] = {
434097,
434099,
434104,
434117,
434134,
},
["Conversation Aura - Sitting: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
434103,
},
["Hold Parasol"] = {
434106,
},
["Wrangle Beetle"] = {
434115,
},
["Wrangled Beetle"] = {
434118,
},
["Spinneret's Websnap"] = {
434119,
439778,
},
["[DNT]Cancel Beetle Lasso"] = {
434121,
},
["[DNT]Wrangle Beetle Kill Credit"] = {
434124,
},
["Bloody Fortitude"] = {
434136,
},
["Dream Bloom"] = {
434141,
},
["Earthen Healing Pool VFX [DNT]"] = {
434142,
},
["Infliction of Sorrow"] = {
434143,
434144,
460049,
},
["Parrot Snacks"] = {
434146,
434148,
434149,
434219,
434221,
434224,
},
["[DNT]Beetle Phase Kill Credit"] = {
434147,
435179,
},
["[DNT] Void Zone - Parrot Snacks - Spawn Setup"] = {
434150,
},
["Gift of the San'layn"] = {
434152,
434153,
},
["Work Orders"] = {
434156,
434158,
434161,
},
["Visceral Strength"] = {
434157,
434159,
461130,
1234532,
1237848,
},
["[DNT] Research Site 02 - Complete Cover"] = {
434169,
},
["[DNT] Research Site 02 - Tracking"] = {
434170,
434171,
434172,
},
["Ancient Drakonid Candy"] = {
434173,
},
["Chipped Tooth"] = {
434174,
},
["[DNT] Research Site 01 - Tracking"] = {
434175,
434176,
434177,
},
["[DNT] Research Site 01 - Complete Cover"] = {
434178,
},
["[DNT] Research Site 03 - Tracking"] = {
434179,
434180,
434181,
},
["[DNT] Research Site 03 - Complete Cover"] = {
434182,
},
["[DNT] Research Site 04 - Tracking"] = {
434183,
434184,
434185,
},
["[DNT] Research Site 04 - Complete Cover"] = {
434186,
},
["[DNT] Research Site 05 - Tracking"] = {
434187,
434188,
434189,
},
["[DNT] Research Site 05 - Complete Cover"] = {
434190,
},
["[DNT] Research Site 06 - Tracking"] = {
434191,
434192,
434193,
},
["[DNT] Research Site 06 - Complete Cover"] = {
434194,
},
["Channel: Read Floating Book [DNT]"] = {
434195,
},
["[DNT] Weekly Wrapper - Complete Cover"] = {
434197,
434198,
434199,
434200,
434201,
434202,
434203,
434750,
434928,
434929,
434930,
434931,
434932,
434933,
434934,
434936,
434937,
434938,
434939,
434940,
434944,
434945,
},
["[DNT] Dummy Aura - VFX"] = {
434204,
434205,
434206,
434207,
},
["Ambient Void"] = {
434213,
},
["[DNT] Dome"] = {
434214,
1232898,
},
["[DNT] Player Tracker"] = {
434216,
434217,
},
["Power of the Dream"] = {
434220,
},
["Apply Pheromones"] = {
434225,
434232,
441850,
441852,
441853,
441857,
441955,
444978,
444980,
445199,
},
["Strange Snowman"] = {
434228,
434243,
434247,
},
["Blood Beast"] = {
434237,
439226,
460605,
},
["[DNT] Build the Set - Rock01"] = {
434241,
},
["Blood Clot"] = {
434242,
439209,
439210,
},
["The Blood is Life"] = {
434246,
434260,
434273,
},
["Control of the Dream"] = {
434249,
},
["Alleria's Dark Rush"] = {
434253,
},
["[DNT] Build the Set - Rock02"] = {
434256,
},
["[DNT] Build the Set - Haystack"] = {
434258,
},
["[DNT] Build the Set - Tree"] = {
434259,
},
["Pact of the San'layn"] = {
434261,
},
["[DNT]Complete Beetle Ranch Tracking Quests"] = {
434262,
},
["Sanguine Scent"] = {
434263,
},
["Cinderbrew Eruption"] = {
434264,
},
["Rope Beam [DNT]"] = {
434265,
},
["Switch Focus"] = {
434266,
},
["Quack Splash"] = {
434268,
434269,
},
["Elements Unleashed"] = {
434271,
434272,
434276,
434282,
434287,
434290,
434297,
434305,
434306,
434307,
434308,
434309,
434331,
434332,
434333,
434334,
434335,
434336,
434342,
434343,
434344,
434345,
434346,
434347,
},
["Faerin's Spear Strike"] = {
434277,
},
["10.2.5 HSAnn - HS Table - Stool - Sit at Stool"] = {
434278,
},
["Holding Fuse"] = {
434279,
450651,
450652,
450653,
},
["Echo of Renilash"] = {
434281,
434299,
},
["Become Shadow"] = {
434283,
},
["[DNT]Ping Beetle Aura"] = {
434286,
},
["Reading Catalogue"] = {
434292,
},
["Ballista Strike"] = {
434294,
434296,
434364,
434365,
434366,
445458,
},
["Bombardments"] = {
434300,
434301,
434319,
434473,
434481,
441661,
442161,
443788,
},
["[DNT]Scarab Lord Energy"] = {
434302,
},
["Eastern Hospitality"] = {
434303,
},
["[DNT]Scarab Lord Power Bar Color"] = {
434304,
},
["Territorial Spiderling"] = {
434311,
440396,
1277788,
},
["[DNT] Actor Dispute Delay 01D"] = {
434328,
},
["[DNT] Actor Dispute Delay 02D"] = {
434329,
},
["[DNT] Ping Guardian"] = {
434337,
441389,
442326,
443587,
445939,
448320,
448945,
471224,
1238268,
1261479,
1268968,
},
["[DNT] 11.0 Z1 - Theater - Build the Set Increment (RPS)"] = {
434338,
},
["Deephaul Crystal"] = {
434339,
},
["[DNT] Currency Reward"] = {
434340,
434341,
},
["Apply Poultice Poison Splash [DNT]"] = {
434349,
},
["Summon Ducks"] = {
434351,
434352,
},
["Surekian Tethers"] = {
434353,
441584,
441667,
442384,
442449,
442632,
442814,
442863,
},
["Ember Flash"] = {
434360,
434362,
434363,
},
["[DNT] CTF Turn In Circle Visual"] = {
434368,
},
["[DNT] Horde Capture"] = {
434375,
},
["Keg of Cinderbrew Mead"] = {
434378,
437172,
},
["Help Me!"] = {
434379,
434386,
},
["Overwriting Shadecaster"] = {
434380,
},
["[DNT] Holographic Emitter Projection"] = {
434389,
},
["Rolling Acid"] = {
434401,
434406,
434407,
434410,
434441,
439786,
439789,
439790,
439791,
455399,
459648,
},
["Event if Ch3 Q08a/b Both Accepted [DNT]"] = {
434411,
},
["Awakened Raid"] = {
434417,
},
["[DNT] Grave Res Monitor"] = {
434419,
},
["Overclocked Reap"] = {
434421,
},
["Hook Slam"] = {
434437,
468587,
},
["Waterworks Final Lever Activation Credit [DNT]"] = {
434440,
},
["Hidden Form"] = {
434448,
},
["Rescue Arathi Villager  [DNT]"] = {
434450,
434472,
},
["World Boss - Strunraan"] = {
434451,
},
["World Boss - Basrikron"] = {
434452,
},
["Place Sticky Cinderhoney"] = {
434453,
},
["World Boss - Bazual"] = {
434455,
},
["World Boss - Liskanoth"] = {
434456,
},
["World Boss - Zaqali Elders"] = {
434457,
},
["World Boss - Aurostor"] = {
434458,
},
["Infinite Armoredon"] = {
434462,
},
["Rescue Arathi Villager [DNT]"] = {
434463,
},
["Place Boiling Cinderbrew"] = {
434464,
},
["Place Explosive Pollen"] = {
434467,
},
["Vicious Dreamtalon"] = {
434470,
434477,
},
["[DNT] RP Chat Bubble on Wrathion"] = {
434478,
},
["[DNT] Finale Client Scene - Unit Kill Credit"] = {
434480,
},
["Airship Client Scene"] = {
434483,
434797,
},
["Relative Scenes"] = {
434490,
437144,
},
["[DNT] Scene Complete"] = {
434491,
1261257,
},
["Summon Spiders on Infested Worm Death [DNT]"] = {
434494,
},
["Moon Brand"] = {
434496,
434497,
434499,
434501,
},
["[DNT] Serving Cinderbrew"] = {
434502,
},
["Guzzle Cinderbrew"] = {
434505,
},
["Full of Cinderbrew"] = {
434507,
},
["[DNT] Ladder Interact Kill Credit"] = {
434509,
},
["11.0 Z2 - Max Level - CH3 - Waterworks - Water Tornado"] = {
434510,
},
["Defense Credit [DNT]"] = {
434511,
},
["[DNT] Teleport Out Of Scenario"] = {
434513,
434515,
464530,
},
["Meadery Defense [DNT]"] = {
434514,
},
["Pause Preparations"] = {
434517,
},
["Remove Defense"] = {
434525,
},
["WAShovelLoop Channel w/ Shovel"] = {
434529,
1251327,
},
["Solid Amber"] = {
434536,
},
["Deadly Amber"] = {
434537,
},
["Quick Amber"] = {
434538,
},
["Masterful Amber"] = {
434539,
},
["Versatile Amber"] = {
434540,
},
["Deadly Emerald"] = {
434541,
},
["Quick Emerald"] = {
434542,
},
["Masterful Emerald"] = {
434543,
},
["Versatile Emerald"] = {
434544,
},
["Deadly Onyx"] = {
434545,
},
["Quick Onyx"] = {
434546,
},
["Masterful Onyx"] = {
434547,
},
["Versatile Onyx"] = {
434548,
},
["Deadly Ruby"] = {
434549,
},
["Quick Ruby"] = {
434550,
},
["Masterful Ruby"] = {
434551,
},
["Versatile Ruby"] = {
434552,
},
["Deadly Sapphire"] = {
434553,
},
["Quick Sapphire"] = {
434554,
},
["Masterful Sapphire"] = {
434555,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 3 (RPS)"] = {
434556,
},
["[DNT] RP Chat Bubble on Kalecgos"] = {
434557,
},
["Crawler Egg"] = {
434558,
},
["Versatile Sapphire"] = {
434563,
},
["[DNT] Spider Vehicle"] = {
434564,
},
["Shoot Web"] = {
434571,
1232646,
},
["Adjust Credit [DNT]"] = {
434572,
},
["Push Empty Cart"] = {
434575,
},
["Acidic Stupor"] = {
434576,
439787,
},
["Reset Credit [DNT]"] = {
434580,
},
["Mineral Pools"] = {
434581,
448314,
},
["Cancel Defense Scene [DNT]"] = {
434585,
},
["[DNT] Spiderling Summon"] = {
434590,
434591,
434592,
},
["[DNT] RP Chat Bubble on Shaw"] = {
434594,
},
["[DNT] Self Web Spinning"] = {
434596,
},
["Defense Blocker [DNT]"] = {
434597,
},
["Steel Traps"] = {
434598,
434642,
434679,
434680,
434681,
434682,
434683,
434684,
449137,
449138,
449181,
449189,
449195,
450579,
1226270,
},
["[DNT] RP Chat Bubble on Emberthal"] = {
434601,
},
["[DNT] Summon Vehicle"] = {
434605,
436212,
},
["Teleport Down [DNT]"] = {
434616,
},
["Stormrook Feather"] = {
434625,
},
["[DNT] Mask Carved"] = {
434626,
454569,
},
["[DNT] 11.0 Z1 - Theater - Award Participation - 5 (RPS)"] = {
434629,
},
["Event if Ch3 Q02a/b Both Accepted [DNT]"] = {
434641,
435225,
},
["Mineral Bath"] = {
434646,
434647,
434648,
},
["Arathi Bombs"] = {
434653,
434655,
434726,
},
["[DNT] Summon Nerubian"] = {
434658,
},
["Jump to Random Location [DNT]"] = {
434660,
},
["Cosmetic Blue Aura [DNT]"] = {
434663,
},
["View Telescope [DNT]"] = {
434665,
},
["Sparking Arathi Bomb"] = {
434668,
},
["Drop Arathi Bomb"] = {
434669,
},
["Necrotic Dart"] = {
434673,
},
["[DNT] Drink Tray"] = {
434685,
},
["Scout's Fear"] = {
434686,
},
["Scout's Courage"] = {
434687,
},
["Drop Drinks"] = {
434692,
434694,
470006,
470007,
},
["Stormrooks Favor"] = {
434696,
434708,
434843,
461849,
461868,
465354,
},
["Brutal Crush"] = {
434697,
434702,
},
["Carry Earthen"] = {
434699,
434719,
434720,
},
["Fast Draw"] = {
434701,
},
["Cinderbrew Toss"] = {
434704,
434706,
434707,
},
["Tenderized"] = {
434705,
},
["Cancel Carry Earthen [DNT]"] = {
434716,
},
["Zekvir"] = {
434718,
463425,
464114,
470782,
},
["(DNT) Swirling Debris"] = {
434729,
},
["[DNT] Summon Rock Elementals"] = {
434730,
},
["Azj-Kahet Pheromones"] = {
434733,
434977,
434978,
434980,
434981,
434982,
434983,
443240,
443248,
443295,
},
["Anti-Fungal Fire Bomb"] = {
434736,
},
["Compliments of the Chef"] = {
434743,
434745,
},
["Throw Chair"] = {
434756,
434758,
},
["[DNT] Summon Elemental Visual"] = {
434759,
},
["[DNT] Aggro Ping"] = {
434760,
434810,
434811,
434812,
},
["TBD Earthen DPS Trinket effect"] = {
434764,
},
["Reaper's Mark"] = {
434765,
436304,
439594,
439843,
448473,
},
["TBD Earthen DPS Trinket Spell"] = {
434768,
},
["Apocalyptic Speech"] = {
434769,
434770,
},
["Mean Mug"] = {
434773,
},
["Transcendence: Linked Spirits"] = {
434774,
},
["Carnivorous Contest"] = {
434776,
434778,
434799,
434803,
441155,
449268,
457668,
458129,
458458,
470667,
},
["Air Sand Elemental Channel [DNT]"] = {
434780,
},
["Bring Down the Web"] = {
434781,
434783,
434785,
442227,
442243,
},
["Explosive Pollen"] = {
434784,
},
["Ground Credit [DNT]"] = {
434787,
},
["Large Credit [DNT]"] = {
434788,
},
["Play ATU Client Scene"] = {
434789,
434809,
474185,
},
["Flying Credit [DNT]"] = {
434790,
},
["Play ATU ARTC part 2"] = {
434791,
},
["Hoplet"] = {
434792,
},
["Resonant Barrage"] = {
434793,
434796,
439347,
},
["Explorers' League Rope"] = {
434794,
443458,
444733,
444734,
444738,
444739,
446021,
459223,
1217163,
1220720,
1220722,
1247736,
},
["[DNT] Cancel Minigame"] = {
434795,
446037,
},
["Swarmspike Recoil"] = {
434798,
446036,
},
["Horrifying Shrill"] = {
434802,
},
["[DNT] Passenger Ping"] = {
434820,
434823,
},
["Attack Blocker [DNT]"] = {
434825,
},
["Cancel Attack Blocker [DNT]"] = {
434826,
},
["Vociferous Indoctrination"] = {
434829,
434832,
},
["10.2.5 HSAnn - HS Spell  - Wounded"] = {
434836,
},
["10.2.5 HSAnn - HS Minion  - Transform - Charged Devilsaur"] = {
434840,
},
["[DNT] 11.0 Z1 - Max Level - 01B - Phasing Undo"] = {
434845,
},
["Generic - WAHammer"] = {
434847,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Triage Conversation"] = {
434850,
},
["TBD Earthen Flower"] = {
434852,
},
["[DNT] 11.0 Z1 - Max Level - Triage Conversation Ends"] = {
434853,
},
["[DNT] Void Zone - Teleport - Game - With Fall"] = {
434861,
},
["[DNT] Void Zone - Teleport - Game - With Glide"] = {
434862,
},
["Crash Landing!"] = {
434863,
},
["[DNT] Fall - Land- Explosion"] = {
434866,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Cornered"] = {
434870,
},
["[DNT] Void Zone - Ride Squad Leader Vehicle"] = {
434872,
},
["[DNT] Webbed Up Visual"] = {
434873,
},
["[DNT] 11.0 Z1 - Max Level - Lufsela Recruitment Conversation Ends"] = {
434874,
},
["Work Channel W/ Pickaxe"] = {
434875,
},
["[DNT] Player Vehicle Aura - Barrel"] = {
434878,
},
["[DNT] Ride Party Leader"] = {
434879,
},
["Star Bomb"] = {
434880,
434892,
434894,
434908,
434972,
434975,
435029,
435030,
435031,
435032,
435033,
435034,
1215075,
1215085,
},
["[DNT] Teleport to Party Leader"] = {
434885,
},
["Test Item A"] = {
434886,
434891,
},
["Test Item B"] = {
434887,
434893,
434895,
434897,
434899,
},
["[DNT] Barrel Glider"] = {
434902,
},
["Grim Reaper"] = {
434905,
441733,
443761,
},
["DNT In the game!"] = {
434911,
},
["Cheat to Hunger Phase"] = {
434913,
},
["Debugger Hat"] = {
434916,
},
["Zirix Credit [DNT]"] = {
434917,
},
["Finish Zirix!"] = {
434918,
},
["Swift and Painful"] = {
434919,
443560,
469169,
},
["Uncalibrated Zap"] = {
434921,
435516,
},
["Lingering Influence"] = {
434923,
434926,
},
["Recently Zapped"] = {
434925,
},
["Void Swirl Visual [DNT]"] = {
434952,
},
["[DNT] Lufsela Guardian"] = {
434955,
},
["[DNT] Lufsela Guardian Aura"] = {
434956,
},
["[DNT] 11.0 Z1 - Max Level - 01C - Phasing Undo"] = {
434958,
},
["Steadfast as the Peaks"] = {
434970,
437152,
456303,
},
["Snuffle for Truffles"] = {
434989,
},
["[DNT] 11.0 Z1 - Max Level - 01D - Phasing Undo"] = {
434991,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Phasing Undo"] = {
434992,
},
["[DNT]Generic One-off Heart Visual"] = {
434997,
},
["High Steaks"] = {
434998,
434999,
435000,
435003,
435004,
},
["Smothering Offense"] = {
435005,
},
["Icy Death Torrent"] = {
435010,
439539,
},
["[DNT] Hold"] = {
435019,
474099,
1216187,
1216857,
1217007,
1217319,
},
["[DNT] Absorb Time"] = {
435026,
},
["Unraveling"] = {
435028,
446926,
458494,
1292242,
1296386,
1296390,
1296393,
1314014,
1314070,
},
["Vial of Essential Oil"] = {
435035,
435055,
455009,
},
["The Void's Embrace"] = {
435041,
},
["Golden Discus"] = {
435044,
},
["Mogu Hazeblazer"] = {
435082,
},
["Sky Surfer"] = {
435084,
},
["Blessing of the Sacred Flame"] = {
435088,
435093,
},
["Event if Ch3 Q08a/b Both Completed or ready to hand in [DNT]"] = {
435089,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Fly and Talk Conversation"] = {
435090,
},
["[DNT] 11.0 Z1 - Shraubendre Corkscrew (RPS)"] = {
435092,
},
["(DNT) dont use"] = {
435094,
},
["Grind Clay Brick"] = {
435096,
},
["[DNT] Kill Credit Clay"] = {
435098,
435529,
436300,
},
["Dashing Windsteed"] = {
435103,
},
["Forest Windsteed"] = {
435107,
},
["Daystorm Windsteed"] = {
435108,
},
["Feathered Windsurfer"] = {
435109,
},
["No Owner"] = {
435114,
},
["Guardian Quilen"] = {
435115,
},
["Marble Quilen"] = {
435118,
},
["[DNT]Feral Beetle Dig Visual"] = {
435121,
},
["Gilded Riding Crane"] = {
435123,
},
["Luxurious Riding Crane"] = {
435124,
},
["Tropical Riding Crane"] = {
435125,
},
["Silver Riding Crane"] = {
435126,
},
["Rose Riding Crane"] = {
435127,
},
["Pale Riding Crane"] = {
435128,
},
["Chef's Seasoning"] = {
435129,
435130,
435311,
},
["Snowy Riding Goat"] = {
435131,
},
["Little Red Riding Goat"] = {
435133,
},
["Delicious"] = {
435135,
},
["Venomous Lash"] = {
435136,
},
["[DNT] Player In Ulgrax Arena"] = {
435137,
},
["Into the Machine - Abandon"] = {
435140,
},
["Pact of the Deathbringer"] = {
435141,
440476,
443920,
},
["Into the Machine - Abandon - Teleport"] = {
435142,
},
["Bloody Skyscreamer"] = {
435145,
},
["Night Pterrorwing"] = {
435146,
},
["Jade Pterrordax"] = {
435147,
},
["Cobalt Juggernaut"] = {
435149,
},
["Fel Iron Juggernaut"] = {
435150,
},
["Purple Shado-Pan Riding Tiger"] = {
435153,
},
["Holding Fire Honey"] = {
435155,
},
["Light Expulsion"] = {
435156,
},
["Riverwalker Mushan"] = {
435160,
},
["Palehide Mushan Beast"] = {
435161,
},
["[DNT] Bronze Hands"] = {
435170,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Phasing Undo"] = {
435171,
435554,
},
["[DNT] Spark"] = {
435172,
1285712,
},
["[DNT] Growing"] = {
435174,
},
["[DNT] Timerunning Spawn"] = {
435176,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Despawn Clones"] = {
435181,
},
["[DNT] Champion of Eternus"] = {
435182,
},
["[DNT] Summon Eternus"] = {
435183,
},
["[DNT]Niffen Researcher"] = {
435184,
},
["Shadow Whirl Visual"] = {
435194,
},
["[DNT] Fall - Land - Explosion - Damage"] = {
435202,
},
["Waterworks - Wax Left Destruction Credit [DNT]"] = {
435207,
},
["[DNT] Unwind Injury - Cover"] = {
435209,
},
["[DNT] Void Zone - Teleport with Facing Script Effect"] = {
435216,
},
["Sloshmuck Wet Impact Dummy"] = {
435220,
},
["Crystallized Light"] = {
435228,
435269,
},
["[DNT] Helm Credit - Dragonkin"] = {
435229,
},
["Insightful Blasphemite"] = {
435230,
435488,
},
["Summon ZZ-01-47"] = {
435231,
435236,
441581,
441582,
441753,
441754,
},
["Fearbreaker"] = {
435238,
435240,
435242,
},
["Rot Frenzy"] = {
435239,
},
["Temporal Echo"] = {
435263,
},
["Dagran Holo Activate"] = {
435264,
},
["11.0 Z2 - CH3 - Q8 - Dagran Holo Creation"] = {
435266,
},
["Cosmetic Swirl"] = {
435267,
},
["Unleash Freywind"] = {
435273,
435773,
},
["Force Lock"] = {
435274,
1254729,
},
["Rime Arrow"] = {
435276,
435278,
435287,
435288,
435289,
435290,
435293,
435295,
},
["Carrying Plank [DNT]"] = {
435277,
},
["Carrying Plank B [DNT]"] = {
435281,
},
["Skardyn Mass"] = {
435282,
},
["Shadowvein Power Substation Activation Credit [DNT]"] = {
435284,
},
["Tank Modifiers"] = {
435285,
1266066,
1266073,
},
["Ensemble: Gleaming Burden of Unrelenting Justice"] = {
435299,
},
["Ensemble: Moonlit Burden of Unrelenting Justice"] = {
435300,
},
["Toxic Emission"] = {
435301,
},
["Toxic Emission (Damage)"] = {
435302,
},
["Kill Credit and Summon"] = {
435303,
},
["Spreading Shadows"] = {
435304,
435305,
435307,
435309,
},
["Eternal Flame Corrupted [DNT]"] = {
435306,
},
["Light Dash"] = {
435308,
441804,
453563,
1248158,
},
["Vine Snare"] = {
435310,
},
["Speech Client Scene"] = {
435315,
},
["[DNT] Speech Client Scene - Unit Kill Credit"] = {
435316,
},
["Culminating Blasphemite"] = {
435318,
435500,
},
["Elusive Blasphemite"] = {
435319,
435501,
},
["Enduring Bloodstone"] = {
435320,
435550,
435551,
},
["Cognitive Bloodstone"] = {
435321,
},
["Determined Bloodstone"] = {
435322,
},
["Gilded Vial"] = {
435323,
},
["Engraved Gemcutter"] = {
435324,
},
["Decorative Lens"] = {
435325,
},
["Marbled Stone"] = {
435326,
},
["Inverted Prism"] = {
435327,
},
["Hulking Crash"] = {
435328,
435341,
435342,
437824,
437841,
445123,
445290,
445291,
445292,
},
["Sifted Cave Sand"] = {
435329,
},
["Ominous Energy Crystal"] = {
435330,
},
["Elemental Focusing Lens"] = {
435331,
461177,
461180,
461185,
461190,
461191,
461192,
461193,
},
["Prismatic Null Stone"] = {
435332,
435992,
436023,
},
["Captured Starlight"] = {
435333,
460521,
460527,
460529,
},
["Magnificent Jeweler's Setting"] = {
435334,
438737,
},
["Algari Amber Prism"] = {
435337,
},
["Algari Emerald Prism"] = {
435338,
},
["Algari Ruby Prism"] = {
435339,
},
["[DNT] Play Faerin Rallying Speech RTC"] = {
435340,
},
["Plant Khaz Algar Seed"] = {
435343,
},
["[DNT] Kill Credit Combine Honey + Clay"] = {
435345,
},
["Mix Honey and Clay"] = {
435347,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Totem Backpack (RPS)"] = {
435364,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Remove Totem (RPS)"] = {
435365,
},
["Timestorm"] = {
435366,
435367,
438549,
},
["Interact with Mortar"] = {
435368,
},
["Algari Onyx Prism"] = {
435369,
},
["Algari Sapphire Prism"] = {
435370,
},
["Radiant Loupes"] = {
435371,
},
["Extravagant Loupes"] = {
435372,
},
["Incanter's Shard"] = {
435373,
},
["Enchanter's Crystal"] = {
435374,
},
["Right-Handed Magnifying Glass"] = {
435375,
},
["Forger's Font Inspector"] = {
435376,
},
["Storyteller's Glasses"] = {
435377,
},
["Novelist's Specs"] = {
435378,
},
["Malleable Band"] = {
435379,
},
["Malleable Pendant"] = {
435380,
},
["Binding of Binding"] = {
435382,
},
["Fractured Gemstone Locket"] = {
435383,
},
["Ring of Earthen Craftsmanship"] = {
435384,
},
["Amulet of Earthen Craftsmanship"] = {
435385,
},
["Algari Competitor's Signet"] = {
435386,
},
["Algari Competitor's Amulet"] = {
435387,
},
["Remembrance Stone"] = {
435389,
435792,
},
["Beautification Iris"] = {
435391,
435608,
},
["Cubic Blasphemia"] = {
435392,
438874,
},
["Starless Night"] = {
435405,
435411,
435413,
435414,
435415,
436705,
438113,
440709,
},
["Mineshroom Detonation"] = {
435409,
},
["Gripping the Enemy"] = {
435412,
},
["Pressure Rising..."] = {
435416,
},
["And Rising..."] = {
435421,
},
["Blue Selection"] = {
435422,
},
["Fuse Warning [DNT]"] = {
435424,
},
["[DNT] Override Honey In Hands"] = {
435429,
},
["[TCC]"] = {
435433,
},
["The Crystal Changes"] = {
435434,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Saved (RPS)"] = {
435435,
},
["Battery Ping [DNT]"] = {
435436,
435497,
435498,
},
["Toxic Outbreak"] = {
435437,
435440,
},
["Spawn Feign Death (Covered in insects)"] = {
435438,
},
["Battery Visible [DNT]"] = {
435441,
},
["Mycopsychosis"] = {
435453,
},
["Put Fire Honey Down"] = {
435456,
},
["Cinderbrew Keg"] = {
435458,
},
["First Rate Mate"] = {
435460,
1257559,
},
["(DNT) Cancel Aura - Cinderbrew Keg"] = {
435464,
},
["Everburning Lantern"] = {
435473,
},
["Abyssal Trap"] = {
435475,
440771,
441228,
441229,
},
["Fungal Friend Flute"] = {
435479,
},
["(DNT) Nerubian Burrow Explosion"] = {
435480,
},
["Silken Chain Weaver"] = {
435482,
439897,
},
["[DNT] Area Target Aura"] = {
435483,
},
["Ironfuse Bomb"] = {
435485,
435499,
},
["Regicide"] = {
435486,
435534,
436596,
436606,
436663,
436664,
436665,
436666,
436671,
436677,
436787,
440676,
},
["Serum of Unconstrained Pleasure"] = {
435487,
438592,
},
["Huberta's Whistle"] = {
435490,
},
["Concoction: Kiss of Death"] = {
435493,
440235,
},
["Break a Leg!"] = {
435494,
436686,
},
["Belt of Vials"] = {
435496,
},
["Shadow-Binding Ritual Knife"] = {
435502,
440389,
},
["Bookbinding"] = {
435503,
},
["Bottle of Cinderbrew"] = {
435504,
435505,
451970,
},
["Apply Override Button (DNT)"] = {
435507,
},
["[DNT] NPC Credit"] = {
435508,
},
["Exclamation>Talk [DNT]"] = {
435517,
},
["Conversation Aura: Talk/Laugh/Exclaim [DNT]"] = {
435518,
},
["Channel: Cooking (Arathi Pan)"] = {
435519,
},
["Random Picker [DNT]"] = {
435521,
465280,
},
["Applying Honey Salve"] = {
435528,
},
["[DNT] 11.0 Z1 - Max Level - 03 Phasing"] = {
435553,
},
["[DNT] 11.0 Z1 - Max Level - 03A - Undo All (RPS)"] = {
435555,
},
["See Landing Zone @ Ruptured Lake"] = {
435559,
},
["Spread the Love!"] = {
435560,
435566,
435567,
439517,
452705,
},
["[DNT] Kill Credit Throw Honey"] = {
435561,
},
["Mandible Crunch"] = {
435568,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Original"] = {
435574,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Purple"] = {
435575,
},
["Ensemble: 5.0 - CLOTH_DUNGEONCLOTH_C_06 - Red"] = {
435576,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Blue"] = {
435577,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Green"] = {
435578,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_01 - Red"] = {
435580,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Blue"] = {
435581,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - Original"] = {
435582,
},
["Ensemble: 5.0 - CLOTH_PANDA_B_02 - White"] = {
435587,
},
["[DNT] Cinderbrew Bomb"] = {
435588,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Green"] = {
435589,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Purple"] = {
435590,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_L_01 - Red"] = {
435591,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Blue"] = {
435592,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Green"] = {
435593,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_M_01 - Red"] = {
435594,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Blue"] = {
435595,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Original"] = {
435596,
},
["Ensemble: 5.0 - CLOTH_RAIDMAGE_N_01 - Purple"] = {
435597,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Green"] = {
435598,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Red"] = {
435599,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_L_01 - Tan"] = {
435600,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Blue"] = {
435601,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Dark"] = {
435602,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_M_01 - Original"] = {
435603,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Discipline"] = {
435604,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Shadow"] = {
435605,
},
["Ensemble: 5.0 - CLOTH_RAIDPRIEST_N_01 - Holy"] = {
435606,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Green"] = {
435612,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Purple"] = {
435613,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_L_01 - Red"] = {
435614,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Brown"] = {
435616,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Purple"] = {
435617,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_M_01 - Grey"] = {
435618,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Gold"] = {
435619,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Red"] = {
435621,
},
["Let It Hail!"] = {
435622,
436958,
442482,
442483,
442484,
},
["Ensemble: 5.0 - CLOTH_RAIDWARLOCK_N_01 - Blue"] = {
435623,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Black"] = {
435624,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Blue"] = {
435625,
},
["Ensemble: 5.0 - CLOTH_REPUTATION_C_01 - Yellow"] = {
435626,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Dark"] = {
435627,
},
["Ensemble: 5.0 - CLOTH_SHADOWPAN_A_01 - Original"] = {
435628,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Black"] = {
435629,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Original"] = {
435630,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Red"] = {
435631,
},
["Ensemble: 5.0 - LEATHER_DUNGEONLEATHER_C_06 - Yellow"] = {
435632,
},
["Fungal Constriction"] = {
435633,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Dark"] = {
435634,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Light"] = {
435635,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Original"] = {
435636,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_01 - Red"] = {
435637,
},
["[DNT] Blow Up!"] = {
435639,
},
["[DNT] Shoot Bomb"] = {
435640,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Black"] = {
435641,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Brown"] = {
435642,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Crimson"] = {
435643,
},
["Ensemble: 5.0 - LEATHER_PANDA_B_02 - Indigo"] = {
435644,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Blue (No Head / Shoulder)"] = {
435645,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435646,
},
["Ensemble: 5.0 - LEATHER_PANPROG_B_01 - White (No Head / Shoulder)"] = {
435647,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Blue"] = {
435648,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Brown"] = {
435650,
},
["Ensemble: 5.0 - LEATHER_REPUTATION_C_01 - Red"] = {
435652,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Aqua"] = {
435653,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Yellow"] = {
435654,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_L_01 - Red"] = {
435656,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Green"] = {
435658,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Red"] = {
435659,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_M_01 - Blue"] = {
435660,
},
["Cinder-BOOM!"] = {
435661,
435788,
435797,
435804,
436900,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Dark"] = {
435662,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Original"] = {
435663,
},
["Ensemble: 5.0 - LEATHER_RAIDDRUID_N_01 - Light"] = {
435664,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - White"] = {
435665,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Brown"] = {
435666,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_L_01 - Black"] = {
435667,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Yellow"] = {
435668,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Black"] = {
435669,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_M_01 - Red"] = {
435670,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Blue"] = {
435671,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Original"] = {
435672,
},
["Ensemble: 5.0 - LEATHER_RAIDMONK_N_01 - Red"] = {
435673,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Blue"] = {
435674,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - Black"] = {
435675,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_L_01 - White"] = {
435676,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Original"] = {
435677,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - Shadow"] = {
435678,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_M_01 - White"] = {
435679,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Green"] = {
435680,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Blue"] = {
435681,
},
["Ensemble: 5.0 - LEATHER_RAIDROGUE_N_01 - Red"] = {
435682,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Black"] = {
435683,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Gold"] = {
435684,
},
["Ensemble: 5.0 - MAIL_DUNGEONMAIL_C_06 - Jade"] = {
435685,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Cool"] = {
435686,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Warm"] = {
435687,
},
["Ensemble: 5.0 - MAIL_KORKRONSHAMAN_D_01 - Yellow"] = {
435688,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Black"] = {
435689,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Gold"] = {
435690,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - Green"] = {
435691,
},
["Ensemble: 5.0 - MAIL_PANDA_B_01 - White"] = {
435692,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Blue"] = {
435693,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Purple"] = {
435694,
},
["Ensemble: 5.0 - MAIL_PANDA_B_02 - Red"] = {
435695,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Green (No Head / Shoulder)"] = {
435696,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Red (No Head / Shoulder)"] = {
435697,
},
["Ensemble: 5.0 - MAIL_PANPROG_B_01 - Yellow (No Head / Shoulder)"] = {
435698,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Blue"] = {
435699,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Brown"] = {
435700,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Red"] = {
435701,
},
["Ensemble: 5.0 - MAIL_REPUTATION_C_01 - Yellow"] = {
435702,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Original"] = {
435703,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Black"] = {
435704,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_L_01 - Red"] = {
435705,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Red"] = {
435706,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Green"] = {
435707,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_M_01 - Blue"] = {
435708,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Grey"] = {
435709,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Black"] = {
435710,
},
["Ensemble: 5.0 - MAIL_RAIDHUNTER_N_01 - Red"] = {
435711,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Green"] = {
435712,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Black"] = {
435713,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_L_01 - Red"] = {
435714,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Red"] = {
435715,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Black"] = {
435717,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_M_01 - Bronze"] = {
435719,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Green"] = {
435720,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Blue"] = {
435721,
},
["Ensemble: 5.0 - MAIL_RAIDSHAMAN_N_01 - Orange"] = {
435722,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Dark"] = {
435723,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Light"] = {
435724,
},
["Ensemble: 5.0 - PLATE_DUNGEONPLATE_C_07 - Original"] = {
435725,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Blue"] = {
435726,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Gold"] = {
435727,
},
["Ensemble: 5.0 - PLATE_PANDA_B_01 - Silver"] = {
435728,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Green"] = {
435730,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Purple"] = {
435732,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Red"] = {
435734,
},
["Ensemble: 5.0 - PLATE_PANDA_B_02 - Yellow"] = {
435735,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Black"] = {
435736,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Phasing Undo"] = {
435738,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Blue"] = {
435739,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Green"] = {
435740,
},
["Ensemble: 5.0 - PLATE_REPUTATION_C_01 - Red"] = {
435741,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Brown"] = {
435743,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Green"] = {
435744,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Red"] = {
435745,
},
["Ensemble: 5.0 - ROBE_PANDA_A_02 - Yellow"] = {
435746,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Blue"] = {
435747,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - Green"] = {
435748,
},
["Ensemble: 5.0 - ROBE_PANPROG_B_01 - White"] = {
435749,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Blue"] = {
435750,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Original"] = {
435751,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_L_01 - Red"] = {
435752,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Green"] = {
435753,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Red"] = {
435754,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_M_01 - Blue"] = {
435755,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Green"] = {
435756,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Blue"] = {
435759,
},
["Ensemble: 5.0 - PLATE_RAIDDEATHKNIGHT_N_01 - Red"] = {
435760,
},
["Flame Honey Channeling"] = {
435765,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Red"] = {
435766,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - Black"] = {
435767,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_L_01 - White"] = {
435768,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - White"] = {
435769,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Gold"] = {
435770,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_M_01 - Silver"] = {
435771,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Blue"] = {
435772,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Original"] = {
435774,
},
["Ensemble: 5.0 - PLATE_RAIDPALADIN_N_01 - Dark"] = {
435775,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Gold"] = {
435776,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Black"] = {
435777,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Red"] = {
435778,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_L_01 - Silver"] = {
435779,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Gold"] = {
435780,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Silver"] = {
435781,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_M_01 - Dark"] = {
435782,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Purple"] = {
435783,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Red"] = {
435784,
},
["Ensemble: 5.0 - PLATE_RAIDWARRIOR_N_01 - Brown"] = {
435785,
},
["Flame Honey Drip"] = {
435786,
},
["Convo - Arm pt 1"] = {
435787,
},
["Cindering Wounds"] = {
435789,
},
["Convo - Arm pt 2"] = {
435790,
},
["Tacky Burst"] = {
435793,
439792,
439793,
},
["Ongoing Conversation"] = {
435795,
},
["Cancel Ongoing Convo Aura"] = {
435796,
},
["Cancel all Convos and Auras"] = {
435798,
},
["Holyfire Bombardment"] = {
435799,
},
["Convo - Arm pt 3"] = {
435805,
},
["Jury-Rigged"] = {
435807,
},
["Cover  - Arm pt 3"] = {
435808,
},
["Cover  - Arm pt 2"] = {
435809,
},
["Cover  - Arm pt 1"] = {
435810,
},
["Mycobloom"] = {
435811,
},
["Lush Mycobloom"] = {
435812,
},
["Cover  - Faerin Family"] = {
435814,
},
["Convo - Faerin Family"] = {
435815,
},
["Destroy Event"] = {
435817,
},
["Luredrop"] = {
435821,
},
["Orbinid"] = {
435822,
},
["Blessing Blossom"] = {
435823,
},
["Convo - Faerin Empire"] = {
435824,
},
["Cover  - Faerin Empire"] = {
435825,
},
["Arathor's Spear"] = {
435826,
},
["Lush Luredrop"] = {
435829,
},
["Lush Orbinid"] = {
435830,
},
["Lush Blessing Blossom"] = {
435834,
},
["Lush Arathor's Spear"] = {
435836,
},
["Crystallized Mycobloom"] = {
435838,
},
["Altered Mycobloom"] = {
435840,
},
["Irradiated Mycobloom"] = {
435843,
},
["Convo - Anduin Board Games"] = {
435845,
},
["Cover - Anduin Board Games"] = {
435846,
},
["Sporefused Mycobloom"] = {
435850,
},
["Camouflaged Mycobloom"] = {
435851,
},
["Convo - Anduin Board Games Pt 2"] = {
435852,
},
["Cover - Anduin Board Games Pt 2"] = {
435853,
},
["Convo - Anduin Board Games Pt 3"] = {
435855,
},
["Cover - Anduin Board Games Pt 3"] = {
435856,
},
["Crystallized Luredrop"] = {
435857,
},
["Altered Luredrop"] = {
435858,
},
["Irradiated Luredrop"] = {
435859,
},
["Camouflaged Luredrop"] = {
435860,
},
["Sporefused Luredrop"] = {
435861,
},
["Crystallized Orbinid"] = {
435862,
},
["Parachute Down"] = {
435863,
},
["Altered Orbinid"] = {
435864,
},
["Irradiated Orbinid"] = {
435865,
},
["Camouflaged Orbinid"] = {
435866,
},
["Sporefused Orbinid"] = {
435867,
},
["Crystallized Blessing Blossom"] = {
435870,
},
["Irradiated Blessing Blossom"] = {
435871,
},
["Camouflaged Blessing Blossom"] = {
435872,
},
["Sporefused Blessing Blossom"] = {
435873,
},
["Convo - Anduin Stormwind"] = {
435875,
},
["Cover - Anduin Stormwind"] = {
435876,
},
["Crystallized Arathor's Spear"] = {
435877,
},
["Irradiated Arathor's Spear"] = {
435878,
},
["Camouflaged Arathor's Spear"] = {
435879,
},
["Sporefused Arathor's Spear"] = {
435880,
},
["Coffee-scented Candle"] = {
435882,
435885,
435889,
},
["Convo - Anduin Wrathion"] = {
435887,
},
["Cover - Anduin Wrathion"] = {
435888,
},
["Taking Time"] = {
435987,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall CDI Swap (RPS)"] = {
435988,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig CDI Swap (RPS)"] = {
435989,
},
["Parasitic Infestation Jump Dummy"] = {
435990,
},
["Salty Swabbie"] = {
436005,
},
["[DNT] Purchase Buckle"] = {
436007,
},
["[DNT] Conversation Begin"] = {
436010,
},
["Blimey!"] = {
436012,
},
["[DNT] Conversation Finish"] = {
436015,
},
["[DNT] PvP Pit Recovery Stun Aura"] = {
436016,
},
["Light's Gambit"] = {
436019,
448612,
457033,
457040,
457332,
},
["[DNT] Anvil Spark"] = {
436021,
436022,
},
["Hunter's Chains"] = {
436029,
436031,
436049,
436052,
436062,
436173,
436174,
436211,
436213,
436215,
436223,
436224,
436229,
436231,
436232,
436233,
436234,
436240,
436241,
436242,
436243,
436244,
443253,
443778,
443780,
443782,
443789,
},
["Summon Game Piece 0"] = {
436034,
},
["Scout Wayshelm - Spawn Aura"] = {
436038,
},
["Summon Enemy Piece 1"] = {
436040,
457035,
457335,
},
["Advertising the \"Debugger Hat\""] = {
436045,
},
["Lesser Keyflame"] = {
436047,
436048,
},
["Divine Explosion"] = {
436051,
448427,
},
["Holy Assault"] = {
436054,
436056,
436057,
436060,
449190,
},
["[DNT] Keg Leg Pose"] = {
436055,
},
["Arcane Debuff [DNT]"] = {
436058,
},
["Hunter's Advance"] = {
436061,
436063,
436144,
436225,
436226,
436227,
436235,
436236,
436237,
436245,
436247,
436248,
},
["TalkNoSheathe>TalkNoSheathe [DNT]"] = {
436066,
},
["Conversation Aura: TalkNoSheathe/Exclamation [DNT]"] = {
436067,
},
["[DNT] Salty Sima Pose"] = {
436071,
},
["Spawn Ballista Arrow"] = {
436077,
440713,
},
["[DNT] Pincushion Pose"] = {
436079,
},
["Bind Binding of Binding"] = {
436085,
436088,
},
["Bowblayze's Guardian"] = {
436086,
436092,
},
["[DNT] Jib Pirate Pose"] = {
436087,
},
["Binding of Binding Bound"] = {
436089,
},
["Unbind Binding of Binding"] = {
436090,
},
["[DNT] Gretchen Pose"] = {
436093,
},
["Leave Game Piece"] = {
436095,
448594,
448767,
},
["Place Down"] = {
436096,
},
["Holy Fire Placed"] = {
436099,
},
["Holding Healthstone [DNT]"] = {
436101,
},
["Fel Cosmetic [DNT]"] = {
436102,
},
["Burrow Spawn [DNT]"] = {
436105,
463265,
},
["Sand Base"] = {
436107,
},
["Generic Beam [DNT]"] = {
436109,
1282569,
},
["Bubbling Water Beam"] = {
436110,
},
["Sandstorm Beam [DNT]"] = {
436111,
461619,
},
["[DNT] Cosmetic Lightning Beam"] = {
436113,
},
["Causality Tear"] = {
436117,
},
["Inexplicable Fragmentation"] = {
436118,
436121,
436122,
436125,
436839,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Rename (RPS)"] = {
436119,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Rename (RPS)"] = {
436120,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Thrall Axe Swap (RPS)"] = {
436123,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Olbarig Hammer Swap (RPS)"] = {
436126,
},
["Smoke Flare"] = {
436127,
},
["Purge Shadows"] = {
436130,
1218018,
1218019,
},
["Binding's Boon"] = {
436132,
},
["Dirt-Cracker Pick"] = {
436133,
436134,
436151,
},
["Drawing Power"] = {
436138,
1228500,
1228531,
1241141,
1241168,
},
["Arcane Missile [DNT]"] = {
436140,
},
["Ground Current"] = {
436148,
},
["Thorim's Might"] = {
436152,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Weapon Swaps (RPS)"] = {
436154,
},
["Enemy Actions"] = {
436155,
457070,
457391,
},
["Boon of Binding"] = {
436159,
},
["Charades..."] = {
436160,
},
["Storm Bolts"] = {
436162,
},
["Jaina Teleport [DNT]"] = {
436163,
449029,
},
["Screen Shake [DNT]"] = {
436169,
},
["Tunnel Borer"] = {
436170,
436171,
473948,
},
["Doused in Aggression Pheromones"] = {
436175,
441623,
},
["Vial of Aggression Pheromone"] = {
436176,
455949,
456629,
},
["[DNT] Barrel Glider - Gravity Force"] = {
436184,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Post RTC (RPS)"] = {
436185,
},
["Very Dead [DNT]"] = {
436187,
},
["Hulk attack ground"] = {
436188,
},
["[DNT] Trigger RTC"] = {
436196,
},
["[DNT] RP Spawn Trigger"] = {
436199,
},
["Fierce Stomping"] = {
436205,
436246,
459229,
459230,
},
["[DNT] Spawn Jump"] = {
436206,
439065,
1217329,
1217363,
},
["[DNT] Vehicle Anim"] = {
436210,
},
["Vehicle Power Bar [DNT]"] = {
436218,
436221,
436259,
},
["Cast Queue: Aegis of Ironforge"] = {
436219,
},
["Switch Piece"] = {
436222,
},
["[DNT[ Vomit"] = {
436253,
},
["Toxic Smackerel"] = {
436254,
436298,
436307,
436308,
436309,
436310,
436311,
436312,
443991,
443994,
443996,
443997,
},
["Glimpse of Renilash"] = {
436260,
436262,
436264,
},
["Stalker's Webbing"] = {
436261,
439502,
441451,
441452,
},
["Glutinous Spit"] = {
436263,
439459,
439498,
439504,
441575,
},
["Darkfire"] = {
436265,
436267,
436269,
},
["You won!"] = {
436266,
457584,
457585,
},
["Did you lose?"] = {
436268,
448539,
458005,
},
["You Lost!"] = {
436270,
457582,
457583,
},
["Mountain Giant Splash"] = {
436273,
},
["Rumbling Awakening"] = {
436275,
},
["Transform: Visage -> Dragon (Eternus, Infinite) [DNT]"] = {
436290,
},
["[DNT] Infinite Breath"] = {
436291,
},
["Infinite Echo"] = {
436292,
},
["Water Tension"] = {
436294,
},
["[DNT] Kobold Carry"] = {
436296,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Summoning Conversation Triggers (RPS)"] = {
436297,
},
["[DNT] Alt Skip - Teleport"] = {
436299,
},
["Applying Elemental Salve"] = {
436302,
436845,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Remove Summoning Conversation Triggers (RPS)"] = {
436303,
},
["Light Boost"] = {
436305,
455669,
},
["Light Boots"] = {
436313,
436317,
436318,
},
["Light Charge"] = {
436314,
},
["[DNT] 11.0 Z1 - Max Level - 04 - Rook Ritual Approach Convo (RPS)"] = {
436315,
},
["Light Slam"] = {
436316,
},
["Light Boost Re-apply"] = {
436319,
},
["[DNT] Da'kash Idle Pose"] = {
436320,
},
["[DNT] Time Anomaly"] = {
436328,
},
["[DNT]Summon"] = {
436331,
1246967,
1259095,
1280325,
},
["[DNT] Trigger RP"] = {
436337,
},
["Hyper Productive"] = {
436339,
},
["Titan-Wrought Frame"] = {
436340,
},
["Ingest Minerals"] = {
436341,
460840,
},
["Azerite Surge"] = {
436344,
451897,
451903,
451940,
452128,
},
["Kill Credit - XSmall [DNT]"] = {
436350,
},
["Long-Forgotten Memory Gem"] = {
436352,
},
["Witness Final Moments"] = {
436354,
},
["Ground Splits"] = {
436356,
},
["Memory Gem Visual"] = {
436357,
},
["Ping Trapcap"] = {
436361,
},
["[DNT]Summon Bloodfeasters"] = {
436362,
},
["[DNT] Void Zone Tutorial Proc Aura"] = {
436363,
},
["Presence Masked"] = {
436366,
},
["[DNT] Void Zone Tutorial - Use Item Kill Credit"] = {
436369,
},
["[DNT] Abandon Q6"] = {
436384,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Trigger Sparring (RPS)"] = {
436388,
},
["[DNT] Void Zone Tutorial Complete"] = {
436389,
},
["[DNT] Alliance Movie + Port"] = {
436396,
},
["[DNT] 11.0 Z1 - Max Level - 07A - Trainee Rename (RPS)"] = {
436397,
},
["AUGH!"] = {
436401,
},
["[DNT] Detection Aura"] = {
436402,
458897,
},
["[DNT] Summon Ghost"] = {
436406,
442544,
},
["Summon Spiders on Egg Trap [DNT]"] = {
436407,
},
["[DNT] Ghost Spawn Spell"] = {
436409,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen (RPS)"] = {
436410,
},
["[DNT] Kobold Back Dynamite"] = {
436411,
},
["[DNT] Ghost Copy Appearance"] = {
436415,
},
["Mask Pheromones"] = {
436416,
},
["Kobyss Killed [DNT]"] = {
436417,
436418,
},
["Bowblayze Armaments [DNT]"] = {
436423,
439063,
1250977,
},
["[DNT] Revived Spell"] = {
436424,
},
["Extract Gem Override"] = {
436522,
},
["Unraveling Sands Override"] = {
436525,
},
["Combine Gems"] = {
436535,
436544,
436546,
436547,
436548,
436549,
436550,
436551,
436552,
436553,
436554,
436555,
436556,
436557,
436558,
436559,
436560,
436561,
445307,
445308,
445309,
445310,
445313,
445315,
},
["Memory of Vengeance"] = {
436583,
436584,
436585,
},
["Scatter Fireflies"] = {
436591,
},
["Cash Cannon"] = {
436592,
436598,
436599,
436600,
436624,
436977,
436978,
436989,
},
["[DNT] Damage Proc Value Print"] = {
436593,
},
["[DNT] Coin Ricochet"] = {
436594,
},
["Goblin Glue Rockets"] = {
436601,
436602,
436603,
436604,
},
["[DNT] Captain Hozen Idle"] = {
436607,
},
["[DNT] Big Jim Idle"] = {
436613,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL1 (RPS)"] = {
436615,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL2 (RPS)"] = {
436616,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - 2HL3 (RPS)"] = {
436617,
},
["(DNT) Kill Credit: Burrow Collapsed"] = {
436618,
},
["The Ambush"] = {
436625,
436626,
436632,
436648,
436744,
436747,
436754,
436798,
443073,
443074,
},
["[DNT]Wayward Niffen Kill Creddit"] = {
436628,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B1 (RPS)"] = {
436629,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B2 (RPS)"] = {
436630,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B3 (RPS)"] = {
436631,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - S&B0 (RPS)"] = {
436633,
},
["[DNT] Starter Pirate Gear - Offhand"] = {
436635,
},
["Tutorial Convo"] = {
436636,
436638,
},
["Burning Ricochet"] = {
436637,
436640,
436642,
436644,
436646,
436647,
436662,
437857,
},
["[DNT] Wargame Tutorial pt 1 kill credit"] = {
436639,
},
["(DNT) Wargame: Knight Spell Override"] = {
436649,
},
["[DNT]Ping Niffen to Talk"] = {
436650,
},
["Test Item C"] = {
436651,
},
["Shoot Coin"] = {
436654,
},
["Fallback Task Duration"] = {
436656,
},
["[DNT] Learn Timerunning Utility Spells"] = {
436658,
},
["(DNT) Wargame: Cleric Spell Override"] = {
436659,
},
["(DNT) Wargame: Castle Spell Override"] = {
436660,
},
["Glazed and Blazed"] = {
436661,
},
["Defeaning Roar"] = {
436678,
},
["Throw Fire Honey"] = {
436681,
},
["Tell enemy to start actions"] = {
436682,
},
["Nav Aura [DNT]"] = {
436683,
},
["[DNT] Invis Transform"] = {
436684,
},
["Dark Talons"] = {
436687,
443586,
443595,
},
["Repairing Silk"] = {
436688,
},
["Ravaging Spikes"] = {
436697,
436698,
436745,
436746,
436769,
},
["Vicious Jeweler's Setting"] = {
436700,
1261765,
},
["Vicious Jeweler's Setting - Upgrade"] = {
436701,
436702,
436725,
436726,
436727,
1280773,
1280775,
1280776,
},
["Vicious Jeweler's Setting - No More Upgrades"] = {
436703,
},
["Zee-Zee Investigates Power Station"] = {
436716,
},
["Spiderling Lure"] = {
436717,
},
["Huge AoE"] = {
436719,
},
["Zee-Zee ZZ Scan"] = {
436721,
},
["Dagran Holo - Shadowvein Power Station"] = {
436729,
},
["[DNT] Cosmetic Bite"] = {
436733,
},
["[DNT] Cosmetic Bite (Jump)"] = {
436734,
},
["[DNT] RP Detection Aura"] = {
436738,
1238032,
},
["Essence of Mana"] = {
436740,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Shield (RPS)"] = {
436752,
},
["Tells No Tales"] = {
436753,
},
["<DNT> Spawn Portal"] = {
436755,
},
["<DNT> Teleport"] = {
436756,
439607,
440200,
440284,
440302,
445008,
445009,
445010,
445011,
447493,
449041,
451057,
463308,
1223508,
1228300,
1228307,
1240261,
1270978,
1270984,
1270986,
1270987,
1300070,
1300498,
1311617,
1311621,
1311623,
1311625,
},
["[DNT] Sonic Channel RP"] = {
436760,
436761,
436767,
},
["On Quest Accept - Korgran"] = {
436765,
},
["[DNT]Taking it to go"] = {
436772,
},
["[DNT] Maintain Stasis"] = {
436773,
},
["[DNT]Wrapping it up"] = {
436774,
},
["Spider Legs"] = {
436775,
},
["Bushwhack"] = {
436776,
436786,
},
["Void Crystal [DNT]"] = {
436780,
1218397,
},
["Infesting Swarm"] = {
436781,
436782,
436783,
436784,
},
["[DNT] Cosmetic Explosion"] = {
436788,
},
["Holding Bottle [DNT]"] = {
436790,
},
["Holding Mead Mug [DNT]"] = {
436791,
439015,
442720,
457734,
},
["On Quest Accept - Urtago"] = {
436797,
},
["[DNT] Override Button 2"] = {
436803,
},
["Acid"] = {
436805,
437077,
437078,
439000,
439943,
440130,
441087,
449816,
449823,
452376,
},
["Roaring Cheer"] = {
436808,
},
["Infusing Honey [DNT]"] = {
436809,
},
["Carrying Keg [DNT]"] = {
436810,
},
["[DNT] Harmot Elemental Channel"] = {
436811,
},
["Contribute Shattered Remnant"] = {
436814,
436815,
},
["[DNT] Hold Earth Magic"] = {
436832,
464183,
464185,
},
["[DNT] Summon Elemental"] = {
436838,
465313,
1285463,
1285464,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Rifle (RPS)"] = {
436840,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Fire (RPS)"] = {
436842,
},
["Vignette Jump Aura [DNT]"] = {
436843,
},
["[DNT] Brew Pick Ups"] = {
436846,
},
["Vignette Send Event Spawn [DNT]"] = {
436847,
},
["Switch Flight Style"] = {
436854,
459987,
459988,
460002,
460003,
},
["slime pool"] = {
436856,
},
["Decay Channel Advert"] = {
436857,
},
["Raining Gold Visual (DNT)"] = {
436860,
},
["Fractured Gemstones"] = {
436869,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Rifle (RPS)"] = {
436871,
},
["Dormant Gemstones"] = {
436875,
},
["Empowered Emerald"] = {
436878,
},
["Empowered Onyx"] = {
436879,
},
["Empowered Ruby"] = {
436880,
},
["Empowered Sapphire"] = {
436881,
},
["Strange Rumbling"] = {
436883,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Shield (RPS)"] = {
436884,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Sword (RPS)"] = {
436885,
},
["[DNT] 11.0 Z1 - Max Level - 06B - Give Player Axe (RPS)"] = {
436886,
},
["Accept Ping [DNT]"] = {
436887,
439635,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Sword (RPS)"] = {
436888,
},
["Vignette Boss Rumble [DNT]"] = {
436894,
},
["Play Convo [DNT]"] = {
436898,
468254,
},
["Wrenching Thread"] = {
436905,
436910,
436911,
436921,
},
["Tunnel Access"] = {
436913,
436983,
451993,
},
["Strange Rumbling Visual [DNT]"] = {
436918,
},
["Weaving"] = {
436922,
},
["[DNT] 11.0 Z1 - Max Level - Equip the Earthen - Give Axe (RPS)"] = {
436924,
},
["Woven"] = {
436925,
},
["Vignette Boss Alive Check [HCR]"] = {
436947,
},
["On Quest Accept - Fallside Outpost -  Q11"] = {
436948,
},
["Old God Aura stack = 1"] = {
436953,
},
["Old God Aura stack = 2"] = {
436954,
},
["Warband Bank Summon CD Reduction 1 (DNT)"] = {
436955,
},
["Old God Aura stack = 3"] = {
436957,
},
["Old God Aura stack = 4"] = {
436960,
441188,
},
["Old God Aura stack = 5"] = {
436961,
},
["[DNT] Award Approval"] = {
436962,
437453,
},
["[DNT] Bullet Ricochet"] = {
436965,
},
["Unearth Green Friend"] = {
436967,
},
["Strange Rumble Periodic Aura [DNT]"] = {
436974,
},
["Warband Bank Summon CD Reduction 2 (DNT)"] = {
436976,
},
["Hope's Plumage"] = {
436984,
437007,
437065,
437092,
},
["Arathi Tool"] = {
436988,
},
["Sureki War Banner"] = {
436991,
436994,
436995,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 01"] = {
436992,
},
["Formation"] = {
436997,
},
["[DEPRECATED][DNT] Random Summon Cover"] = {
437000,
},
["Ushering"] = {
437004,
},
["[DNT] Ushering"] = {
437006,
},
["Lifestorm"] = {
437011,
437014,
437016,
437064,
437084,
437125,
438313,
438829,
438831,
443338,
443340,
},
["Crab Cage"] = {
437012,
437015,
},
["Tag!"] = {
437013,
1255972,
},
["Collecting Ore"] = {
437017,
451027,
},
["Kaheti War Banner"] = {
437019,
437020,
437021,
},
["Nerubian Swarmer - Carry Mine [DNT]"] = {
437022,
},
["Temp Explosion [DNT]"] = {
437026,
},
["Dormant Blasphemite"] = {
437034,
},
["[DNT] Portal to the Windward Isle"] = {
437035,
},
["[DNT] Portal to Paw'don Village"] = {
437036,
},
["[DNT] 11.0 Z1 - Max Level - 06A - Go Away Aura (RPS)"] = {
437037,
},
["Teleport Finale"] = {
437038,
},
["[DNT] Acquire Renewed Proto-Drake"] = {
437039,
},
["[DNT] Acquire Windborne Velocidrake"] = {
437040,
},
["[DNT] Acquire Highland Drake"] = {
437041,
},
["[DNT] Acquire Cliffside Wylderdrake"] = {
437042,
},
["Drowning Life"] = {
437044,
437046,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Chosen (RPS)"] = {
437045,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Rifle (RPS)"] = {
437047,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by 2H (RPS)"] = {
437048,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by S&B (RPS)"] = {
437049,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Unarmed (RPS)"] = {
437050,
},
["[DNT] 11.0 Z1 - Max Level - Spar with Earthen - Spot Occupied by Fight Circle (RPS)"] = {
437051,
},
["Candle Light!"] = {
437052,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Ranged - Load (RPS)"] = {
437056,
},
["Arathi Kids"] = {
437060,
437080,
1303863,
},
["[DNT] Dragonriding Tutorial 1"] = {
437061,
},
["Slimy Regrowth"] = {
437062,
},
["[DNT] Containment - Cover - Gliding"] = {
437066,
},
["Strength of the Mountain"] = {
437068,
},
["Green Fungal Friend"] = {
437069,
437196,
},
["Corroded Veins"] = {
437070,
437071,
},
["Reading Plans"] = {
437076,
437085,
},
["Flashing Skies"] = {
437079,
},
["[DNT] Containment - Aura"] = {
437081,
},
["[DNT] Dragonriding Tutorial 2"] = {
437082,
},
["[DNT] Containment - Gliding Force"] = {
437083,
},
["Noxious Rupture"] = {
437086,
437456,
},
["[DNT] Dragonriding Tutorial 3"] = {
437088,
},
["Cosmetic Channel - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
437091,
},
["[DNT] Dragonriding Tutorial 4"] = {
437094,
},
["Throw Glue"] = {
437096,
},
["Shadowblind Grouper"] = {
437097,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 01 (RPS)"] = {
437098,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 02 (RPS)"] = {
437099,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 03 (RPS)"] = {
437100,
},
["[DNT] 11.0 Z1 - Max Level - Ground Forces - Unarmed - Trigger 04 (RPS)"] = {
437101,
},
["RP Chat Bubble on Umbric"] = {
437109,
},
["Keg Leg's Cannonade"] = {
437110,
437112,
437113,
437117,
437126,
437128,
437133,
437135,
437136,
},
["Valarjar Training"] = {
437111,
},
["RP Chat Bubble on Locus-Walker"] = {
437115,
},
["Burst of Power"] = {
437118,
437121,
},
["[DNT] Dragonriding Alt Skip"] = {
437119,
},
["RP Chat Bubble on Khadgar"] = {
437120,
},
["Death's Messenger"] = {
437122,
440422,
440447,
441511,
},
["Craving"] = {
437124,
437153,
},
["Embellishment"] = {
437127,
},
["Relieve Pressure"] = {
437129,
},
["Hates nerubians [DNT]"] = {
437130,
},
["Hates kobyss [DNT]"] = {
437131,
},
["Wave to Player"] = {
437137,
},
["Unearth Blue Friend"] = {
437139,
},
["Unearth Red Friend"] = {
437140,
},
["Blue Fungal Friend"] = {
437141,
438702,
},
["Red Fungal Friend"] = {
437142,
438800,
453024,
},
["[DNT] Korgran Lantern"] = {
437145,
},
["[DNT] Keg Leg's Cannonade Exclusion Aura"] = {
437150,
},
["[DNT] Beat Up"] = {
437154,
469607,
},
["Realign the Console!"] = {
437155,
437973,
},
["Tighten the Pipe!"] = {
437156,
437947,
},
["[DNT] Korgran Horn"] = {
437157,
},
["Check the Readouts!"] = {
437158,
437975,
},
["Release the Pressure!"] = {
437159,
437977,
},
["Repairs Complete"] = {
437160,
},
["Polly Roger"] = {
437162,
},
["Learn Spell: Polly Roger"] = {
437164,
},
["[DNT] Korgran Shutdown"] = {
437166,
},
["Conversation: NPCs Move"] = {
437178,
443366,
},
["[DNT] Spotlight On Me"] = {
437208,
},
["Chicken Coup"] = {
437263,
437273,
437274,
437279,
437282,
437290,
441225,
441226,
},
["[DNT] Horde Movie + Port"] = {
437288,
},
["[DNT] Portal to Honeydew Village"] = {
437297,
},
["[DNT] Client - Harvestbot - Rush"] = {
437298,
437408,
},
["Summary Text [DNT]"] = {
437308,
},
["Extracting Venom Glands"] = {
437318,
},
["Queensbane"] = {
437342,
437343,
437469,
448862,
463273,
463276,
470503,
},
["Nether Phantom"] = {
437371,
438748,
471174,
1235278,
1235279,
},
["Quickdraw Ammo Pouch"] = {
437373,
},
["[DNT] Jetpack"] = {
437414,
461893,
461999,
1219056,
},
["[DNT] Rigged Chest Stalker"] = {
437422,
},
["Summoned Miner"] = {
437437,
441233,
},
["Web Swinging"] = {
437447,
437448,
},
["Bag of Snacks"] = {
437460,
437591,
437879,
},
["[DNT] Cleaning Mug"] = {
437466,
444817,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Horde (RPS)"] = {
437484,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Complete - Alliance (RPS)"] = {
437485,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Horde (RPS)"] = {
437486,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Quest Pair Started - Alliance (RPS)"] = {
437488,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - Start (RPS)"] = {
437492,
},
["[DNT] 11.0 Z1 - Max Level - 06 - Conversations - End (RPS)"] = {
437493,
},
["Dagran Holo - Quest Accept - Shadowvein Power Station"] = {
437494,
},
["Morphing Elements"] = {
437495,
437655,
437727,
437750,
437929,
437979,
437989,
438005,
438120,
438384,
438389,
438390,
438484,
438489,
},
["Plundered Bag of Tender"] = {
437507,
},
["Plundered Chest of Tender"] = {
437510,
},
["Learn Spell: Silver Tidestallion"] = {
437516,
},
["Learn Spell: Royal Seafeather"] = {
437517,
},
["Reactive Toxin"] = {
437534,
437586,
437592,
437602,
440462,
441622,
451320,
451321,
451324,
452219,
452220,
452258,
452278,
453786,
453787,
454044,
454866,
455946,
455950,
456012,
456623,
460820,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Quest Accept Conversation"] = {
437536,
},
["Ping a Creature with a StringID that's Near You"] = {
437548,
},
["Lithified"] = {
437550,
},
["Catchable"] = {
437578,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 1"] = {
437588,
},
["[DNT] Duck Boss Summon"] = {
437599,
},
["Glamrok"] = {
437601,
439955,
},
["Paragon of Plunder"] = {
437606,
},
["[DNT] 11.0 Z1 - Max Level - 07 - Stray Kill Credit (RPS)"] = {
437608,
},
["Clear Rubble"] = {
437612,
},
["Reactive Froth"] = {
437614,
438844,
438846,
451312,
451701,
452242,
452257,
452277,
452287,
452300,
452370,
453768,
453811,
454305,
454308,
455953,
455954,
455955,
460150,
460791,
460794,
464642,
464723,
464922,
},
["Pulling Overgrowth KC [DNT]"] = {
437623,
},
["Pulling Overgrowth"] = {
437624,
437626,
},
["Toxic Reaction"] = {
437625,
460133,
},
["Hallowfall Signal Flare"] = {
437628,
437643,
},
["Frothy Toxin"] = {
437632,
451703,
464638,
},
["Dauntless Signal Flare"] = {
437636,
},
["Zee-Zee ZZ Investigates Pipe Room"] = {
437667,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Pipe Room Conversation"] = {
437672,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Small"] = {
437675,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Medium"] = {
437676,
},
["[DNT] Void Zone - Grant Experience - Plunder Chest - Large"] = {
437678,
},
["Whispering Explosive"] = {
437681,
},
["[PH] Explosive"] = {
437687,
},
["Tremor Slam"] = {
437700,
438512,
438515,
447271,
447273,
447275,
},
["Toxic Waves"] = {
437704,
438475,
438481,
441740,
457981,
464669,
464673,
},
["Guardian Cancels"] = {
437706,
},
["Boiling Flames"] = {
437721,
437733,
453909,
453989,
454318,
454319,
},
["Duck Disguiser"] = {
437726,
},
["Looted Explosives"] = {
437759,
},
["Battle Chest"] = {
437770,
437771,
437772,
},
["Air Grievance"] = {
437777,
437798,
438814,
438815,
438816,
438817,
438818,
438819,
},
["(DNT) Kill Credit: Log Entry Found"] = {
437782,
},
["Atomized"] = {
437786,
437790,
1225444,
1225445,
1225448,
1231092,
1245758,
1245760,
1310026,
},
["Bombardment of Light"] = {
437815,
},
["[DNT] Client - Airship Bombardment"] = {
437816,
437946,
},
["Stand 0% at 0.6s"] = {
437826,
},
["[DNT] Containment Knockback - Cover"] = {
437827,
},
["[DNT] Containment Knockback - Knockback"] = {
437828,
},
["11.0 Z2 - Max Level - CH3 - Q3 - ZeeZee's De-Gunkifier"] = {
437836,
441586,
},
["De-Gunkification Beam"] = {
437842,
},
["Creating Storm [DNT]"] = {
437858,
437980,
},
["Timer [DNT]"] = {
437895,
1252182,
},
["Unlock Black Duck Disguise"] = {
437903,
},
["Unlock Brown Duck Disguise"] = {
437910,
},
["Unlock Mallard Duck Disguise"] = {
437911,
},
["Get New Job [DNT]"] = {
437940,
},
["Fail Job [DNT]"] = {
437941,
},
["[DNT] Teleport - Distract - Face Center of Map"] = {
437942,
},
["[DNT] Break My Leg"] = {
437945,
},
["Erupting Inferno"] = {
437956,
},
["Arc Emitter"] = {
437962,
},
["[DNT] Player Spawn Mount - Cancel Aura"] = {
437966,
},
["Unlock Pink Duck Disguise"] = {
437967,
},
["Unlock White Duck Disguise"] = {
437970,
},
["Unlock Yellow Duck Disguise"] = {
437974,
},
["Swabbie"] = {
438007,
},
["Hungering Bellows"] = {
438012,
458073,
458074,
},
["Light Scarred"] = {
438015,
},
["Snack Time"] = {
438025,
438593,
438651,
1227444,
1227695,
},
["First Mate"] = {
438029,
},
["Buccaneer"] = {
438034,
},
["Deck Hand"] = {
438037,
},
["A Tiny Plumed Tricorne"] = {
438055,
},
["Void Aura [DNT]"] = {
438060,
},
["Rannan and the party are heading to the island [DNT]"] = {
438067,
},
["Twilight Massacre"] = {
438139,
438141,
438145,
438153,
438245,
440685,
1237106,
1237107,
1237108,
1237109,
},
["Call Candlenibbler"] = {
438174,
},
["[DNT] Timerunning Safe Zone"] = {
438209,
},
["Shadowvein - Rubble Cleared Credit [DNT]"] = {
438213,
},
["Void Chain"] = {
438232,
},
["Mine Cart Ping"] = {
438242,
},
["Lord of the Swarm"] = {
438247,
},
["[DNT]Peaceful Beetle"] = {
438251,
},
["Empowered Carrier"] = {
438253,
440978,
},
["The Party's Knot Over!"] = {
438264,
},
["[DNT] On Fire!"] = {
438265,
446266,
},
["Scent Grenade"] = {
438274,
},
["[DNT] Fire Trail"] = {
438278,
},
["Summon Furball"] = {
438281,
438284,
},
["Ping Orb [DNT] (reuse)"] = {
438311,
},
["[DNT]Niffen Kill Credit Spell"] = {
438315,
},
["Venomous Rain"] = {
438343,
438353,
438656,
454350,
},
["Cataclysmic Entropy"] = {
438355,
460629,
460630,
},
["Antitoxin"] = {
438357,
441887,
},
["[PH] Antitoxin"] = {
438359,
},
["[DNT] Out of Bounds!"] = {
438373,
443719,
452667,
},
["Portal: Silvermoon"] = {
438381,
1224058,
1225676,
1248490,
},
["Corrupting Spore Cloud"] = {
438392,
},
["Health Brew"] = {
438407,
439354,
439399,
},
["[DNT] Match Quest Started"] = {
438411,
},
["[DNT] Match Quest Ended"] = {
438412,
},
["[DNT] Daily Bonus Quest Started"] = {
438417,
},
["[DNT] Daily Bonus Quest Ended"] = {
438418,
},
["Inferno Sprayer Timing Aura"] = {
438444,
438500,
},
["Inferno Sprayer Turret"] = {
438445,
},
["[DNT] Fire Explosion"] = {
438448,
},
["Voracious Bite"] = {
438471,
438945,
438949,
438950,
439200,
},
["Gossamer Onslaught"] = {
438473,
438954,
438958,
438959,
438960,
438966,
},
["Alerting Shrill"] = {
438476,
438494,
438495,
439040,
439046,
439059,
},
["Inferno Sprayer"] = {
438483,
},
["Keg Leg's Crew Loot Renown"] = {
438485,
},
["Tremor Sense"] = {
438486,
},
["In Battle"] = {
438492,
449843,
449844,
450207,
450208,
450209,
450210,
462978,
462979,
462981,
463060,
465179,
465180,
1232997,
1232998,
1232999,
1233000,
1233001,
1233002,
1254065,
1254072,
1262399,
1263844,
1264641,
1301573,
},
["Lady of the Lake"] = {
438496,
},
["Chunky Viscera"] = {
438502,
438503,
438504,
438632,
438657,
456764,
},
["Rannan and Tuberros are excited about titan orb"] = {
438509,
},
["Orb Interaction Fails"] = {
438510,
},
["Orb Interaction Success"] = {
438511,
},
["[PH] Pheromones"] = {
438518,
438616,
},
["Violent Pheromones"] = {
438519,
},
["Swarthy Warning Sign"] = {
438546,
},
["Rainstorm [DNT]"] = {
438559,
468770,
},
["Timerunner's Grip"] = {
438566,
438570,
},
["Flight Training"] = {
438573,
},
["Missile Target"] = {
438577,
},
["The Shovel In the Stone"] = {
438578,
},
["Signal Kelestra"] = {
438580,
},
["Trilling"] = {
438582,
},
["[DNT] Honey Barrel Spawn Cosmetics/Trigger"] = {
438585,
},
["Acidic Hail"] = {
438586,
439673,
441184,
441195,
441200,
441202,
},
["Mass Eruption"] = {
438587,
438588,
},
["Keep Your Feet on the Ground"] = {
438590,
438591,
},
["Excess Fire"] = {
438595,
438624,
},
["Bleeding Jab"] = {
438599,
1242153,
},
["Excess Frost"] = {
438600,
438611,
},
["Draenic Hologem"] = {
438606,
},
["[DNT] Flight Aura Removals"] = {
438610,
470273,
470513,
},
["Itchy Waters Warning Visual"] = {
438613,
},
["[DNT] Sessile"] = {
438614,
},
["[DNT]Niffen Ride Vehicle"] = {
438617,
},
["Stormproof Sloop"] = {
438619,
438791,
438836,
},
["[DNT]Niffen Exit Spell"] = {
438621,
},
["Amplification!"] = {
438622,
464119,
466364,
473555,
473641,
473748,
1216111,
1216122,
1216230,
1216262,
},
["Toxic Rupture"] = {
438623,
438675,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Aura"] = {
438627,
},
["Befriending Touch"] = {
438630,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Spawn Spell"] = {
438631,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shed Treasure"] = {
438655,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink Aura"] = {
438661,
},
["[DNT] Summon Bees Passive"] = {
438663,
438665,
},
["NPC Teleport [DNT]"] = {
438664,
438666,
},
["Royal Condemnation"] = {
438667,
438970,
438974,
438976,
438983,
439028,
439036,
441213,
441235,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Shrink and Damage"] = {
438668,
},
["Abort Conversation + Reset Choice [DNT]"] = {
438670,
1248673,
},
["Black Sepsis"] = {
438679,
438682,
438696,
445582,
},
["Pain is a Treasure"] = {
438681,
438705,
438712,
},
["Thoughtful Touch"] = {
438684,
},
["Roughousing"] = {
438685,
453022,
},
["[DNT] Client Scene: Meeting The High Speaker"] = {
438686,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2a Items"] = {
438703,
},
["[DNT] Client - Gate B"] = {
438707,
},
["[PH] Pheromone Ping"] = {
438709,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Attack - Treasure Missile 2b Spells"] = {
438711,
},
["Create Conversation, conditioned [DNT]"] = {
438729,
},
["Premonition of Piety"] = {
438733,
},
["[DNT] Lufsela Supercharges Rooks"] = {
438736,
},
["Magnificent Jeweler's Setting - Upgrade"] = {
438738,
438739,
438741,
438742,
438743,
},
["Magnificent Jeweler's Setting - No More Upgrades"] = {
438740,
},
["Ride Beehicle"] = {
438745,
},
["Ensemble: Gladiator's Ragged Armor"] = {
438746,
},
["Ensemble: Gladiator's Battered Armor"] = {
438747,
},
["Scarab Fixation"] = {
438749,
465172,
},
["Web Channel [DNT]"] = {
438750,
},
["[DNT] Void Zone - Rare Elite Boss - Gold Elemental - Self Damage"] = {
438752,
},
["Horn of Declaration"] = {
438753,
},
["[DNT]George Beetle Summon"] = {
438754,
},
["Truffle Digging with Helioceros"] = {
438755,
},
["[DNT]Paul Beetle Summon"] = {
438756,
},
["Truffle Digging with Rafflesian"] = {
438757,
},
["[DNT]John Beetle Summon"] = {
438758,
},
["Truffle Digging with Titannirum"] = {
438759,
},
["[DNT]Ringo Beetle Summon"] = {
438760,
},
["Truffle Digging with Bulbophyll"] = {
438761,
},
["[DNT]Stuart Beetle Summon"] = {
438762,
},
["Bee-Haw!"] = {
438763,
438797,
438813,
439418,
},
["Truffle Digging with Durania"] = {
438764,
},
["[DNT]Yoko Beetle Summon"] = {
438765,
},
["Truffle Digging with Stapellia"] = {
438766,
},
["[DNT] Client - Gate C"] = {
438774,
},
["Pokee"] = {
438775,
},
["[DNT] Maintain Summons 01"] = {
438776,
470441,
},
["[DNT] Summon - 01"] = {
438777,
470442,
},
["[DNT]Change Soil to Mushroom"] = {
438778,
},
["10.2.0 Mount Unlock - Flag Tracking Quest 77759"] = {
438779,
},
["Hold Opal Tongs [DNT]"] = {
438780,
},
["[DNT] DEBUG - Repel - AC"] = {
438782,
},
["Doubooms"] = {
438783,
},
["Despawn Grubtender [DNT]"] = {
438785,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Teleport to Start"] = {
438786,
},
["[DNT] Client - Gate D"] = {
438788,
},
["[DNT] Wearing Quiver"] = {
438790,
},
["Pheromone Mark"] = {
438792,
},
["[DNT] Emote Salute"] = {
438793,
},
["Shell Shatterer"] = {
438794,
},
["Ignite Hot Spring [DNT]"] = {
438796,
},
["[DNT] Candle King Ambushes Player at Dungeon"] = {
438798,
445589,
459241,
460018,
},
["[DNT] Magical Weapons"] = {
438799,
},
["Tainted Trail"] = {
438803,
438984,
438986,
1214853,
1232105,
},
["Cosmetic - WASit02 (Lower/Upper Body - High/Low Priority) (Anim Kit)"] = {
438805,
},
["[DNT]Ping Eels"] = {
438806,
},
["Got to Glow"] = {
438808,
438809,
438810,
},
["[DNT]Cancel Bug Auras"] = {
438820,
},
["Bash Money"] = {
438821,
},
["Diabolic Imp"] = {
438822,
},
["Diabolic Bolt"] = {
438823,
},
["Oozing Darkness"] = {
438837,
438838,
438839,
438841,
438842,
439339,
461570,
461572,
461587,
1214371,
1214372,
1214401,
},
["Toss Dice [DNT]"] = {
438840,
1220507,
1249167,
1253097,
1253100,
},
["Lots of Box on board [DNT]"] = {
438843,
},
["Despawn Green Friend"] = {
438851,
},
["Premonition of Clairvoyance"] = {
438855,
440725,
},
["Umbral Weave"] = {
438860,
439323,
439324,
440803,
446717,
446718,
446719,
459877,
459881,
},
["[DNT] Target Emote Salute"] = {
438867,
},
["[DNT] Flavor Conversation"] = {
438869,
438876,
},
["[DNT] Conversation and Prevention Aura"] = {
438870,
},
["Throw Arathi Bomb"] = {
438875,
438946,
464911,
},
["[DNT] Push Socket Gem Tutorial"] = {
438882,
},
["[DNT] Socket Gem Tutorial Credit"] = {
438884,
},
["Shoulder Rat"] = {
438887,
},
["Algari Competitor's Cloth Leggings"] = {
438889,
},
["Algari Competitor's Cloth Shoulderpads"] = {
438890,
},
["Algari Competitor's Cloth Treads"] = {
438891,
},
["Algari Competitor's Cloth Bands"] = {
438892,
},
["Algari Competitor's Cloth Hood"] = {
438893,
},
["Algari Competitor's Cloth Gloves"] = {
438894,
},
["Algari Competitor's Cloth Tunic"] = {
438895,
},
["Algari Competitor's Cloth Sash"] = {
438896,
},
["Algari Competitor's Cloth Cloak"] = {
438897,
},
["Algari Competitor's Leather Boots"] = {
438898,
},
["Algari Competitor's Leather Chestpiece"] = {
438899,
},
["Algari Competitor's Leather Mask"] = {
438900,
},
["Algari Competitor's Leather Shoulderpads"] = {
438901,
},
["Algari Competitor's Leather Belt"] = {
438902,
},
["Algari Competitor's Leather Trousers"] = {
438903,
},
["Algari Competitor's Leather Gloves"] = {
438904,
},
["Algari Competitor's Leather Wristwraps"] = {
438905,
},
["Algari Competitor's Chain Treads"] = {
438906,
},
["Algari Competitor's Chain Chainmail"] = {
438907,
},
["Algari Competitor's Chain Cowl"] = {
438908,
},
["Algari Competitor's Chain Epaulets"] = {
438909,
},
["Algari Competitor's Chain Girdle"] = {
438910,
},
["Algari Competitor's Chain Leggings"] = {
438911,
},
["Algari Competitor's Chain Gauntlets"] = {
438912,
},
["Algari Competitor's Chain Cuffs"] = {
438913,
},
["Algari Competitor's Plate Breastplate"] = {
438914,
},
["Algari Competitor's Plate Sabatons"] = {
438915,
},
["Algari Competitor's Plate Gauntlets"] = {
438916,
},
["Algari Competitor's Plate Helm"] = {
438917,
},
["Algari Competitor's Plate Greaves"] = {
438918,
},
["Algari Competitor's Plate Pauldrons"] = {
438919,
},
["Algari Competitor's Plate Waistguard"] = {
438920,
},
["Algari Competitor's Plate Armguards"] = {
438921,
},
["Algari Competitor's Cloth Goggles"] = {
438922,
},
["Algari Competitor's Leather Goggles"] = {
438923,
},
["Algari Competitor's Mail Goggles"] = {
438924,
},
["Algari Competitor's Plate Goggles"] = {
438925,
},
["Algari Competitor's Cloth Bracers"] = {
438926,
},
["Algari Competitor's Leather Bracers"] = {
438927,
},
["Algari Competitor's Mail Bracers"] = {
438928,
},
["Algari Competitor's Plate Bracers"] = {
438929,
},
["Sticky Situation"] = {
438931,
438932,
438933,
},
["Push Loot - Nebb's Improved Poultice [DNT]"] = {
438936,
},
["Fog Wither Runaway Ping [DNT]"] = {
438939,
},
["Apply Poultice Healing Splash [DNT]"] = {
438943,
},
["Overload Crystallized Herb"] = {
438952,
},
["Overload Altered Herb"] = {
438953,
},
["Overload Irradiated Herb"] = {
438955,
},
["Acid Pools"] = {
438957,
439776,
439777,
457444,
457467,
},
["Overload Sporefused Herb"] = {
438961,
},
["Insta-Gib (Self)"] = {
438964,
},
["Abuse Channel"] = {
438967,
},
["Shredding Sting"] = {
438971,
438975,
441410,
441413,
},
["Client C"] = {
438972,
},
["Kobold Insta-Gib Name Change [DNT]"] = {
438977,
},
["[DNT] Push Scrapping Tutorial"] = {
438978,
},
["Client B"] = {
438981,
},
["Client D"] = {
438982,
},
["Bow of the Ranger Captain"] = {
438985,
},
["[DNT] Talk to Momentus"] = {
438991,
},
["Box on board [DNT]"] = {
438992,
441819,
450067,
1277433,
},
["Toxic Blast"] = {
438999,
439012,
439024,
},
["Huddle Ch01->Ch02"] = {
439004,
},
["Tamed"] = {
439006,
},
["[DNT] Flight Course Complete"] = {
439007,
},
["Alyza Ping (DNT)"] = {
439008,
},
["Destructive Purge"] = {
439009,
},
["Kill Credit: Improved Poultice Acquired [DNT]"] = {
439011,
},
["[DNT] Missile Range Complete"] = {
439013,
},
["[DNT] Bombing Run Complete"] = {
439014,
},
["Accept Absent Speaker"] = {
439018,
},
["Skardyn Void Channel"] = {
439019,
},
["Ferry Painful"] = {
439020,
439033,
},
["[DNT] Summon - 02"] = {
439022,
449653,
},
["[DNT] Maintain Summons 02"] = {
439023,
449654,
},
["[DNT] Summon - 03"] = {
439025,
},
["[DNT] Maintain Summons 03"] = {
439026,
},
["[DNT] Spawn Eggs"] = {
439027,
439034,
439039,
453216,
453222,
453224,
},
["Run From Fog Drogher Ping [DNT]"] = {
439030,
},
["Bottoms Uppercut"] = {
439031,
},
["[DNT] Endless Possbility Fixup Flag Account Quest"] = {
439032,
},
["[DNT] Screenshake"] = {
439035,
1217866,
1242569,
1266600,
1271395,
1275966,
1278153,
},
["Disembowel"] = {
439037,
},
["Azerothian Attunement"] = {
439038,
441369,
},
["Crystalline Portal"] = {
439043,
439055,
441371,
441373,
},
["Earthen - Carving"] = {
439049,
},
["Meta Gem"] = {
439052,
},
["Cogwheel Gem"] = {
439053,
},
["[DNT] Bomb Target Strike"] = {
439057,
},
["Awakening Stone Wing"] = {
439058,
},
["Awakening Ruby Wing"] = {
439060,
},
["Polishing [DNT]"] = {
439062,
},
["Activate Golem"] = {
439064,
},
["Jump to box [DNT]"] = {
439071,
457037,
457074,
461864,
},
["Summon Maintain"] = {
439074,
},
["Hardly Suspicious Crate"] = {
439075,
457038,
457358,
},
["[DNT] Summon Vignette"] = {
439076,
},
["Rally Forces"] = {
439137,
},
["Voyaging Wilderling"] = {
439138,
},
["Arcane Influence"] = {
439139,
439169,
439185,
439186,
},
["Earthen - Smithing"] = {
439142,
449183,
},
["Earthen - Shovel"] = {
439144,
},
["Earthen - Mining"] = {
439146,
},
["[DNT] Stormrook Overloaded Override - Wider Cone"] = {
439150,
},
["Bubbles!"] = {
439152,
},
["Glam"] = {
439153,
},
["[DNT] Summon T3 Skardyn"] = {
439160,
},
["[DNT] Bronze Doorway"] = {
439161,
},
["Summon Fuzzy"] = {
439162,
439163,
},
["Hold This!"] = {
439167,
439173,
},
["[DNT] Summon arcane visual"] = {
439168,
},
["Mutagen Overload"] = {
439172,
441538,
},
["Covered in Dirt"] = {
439174,
439175,
439212,
439213,
},
["Pulling Silk"] = {
439178,
439180,
439184,
439206,
},
["[DNT] Cooking Pot"] = {
439179,
},
["Mole Charge Knockback"] = {
439181,
},
["Mole Charge"] = {
439182,
},
["Gear Palanquin Cosmetic"] = {
439187,
},
["Arcane Duplication"] = {
439189,
439190,
},
["Arcane Duplication - Mycobloom"] = {
439192,
},
["Class - Death Knight - Summon - Blood Beast"] = {
439193,
},
["Arcane Duplication - Orbinid"] = {
439194,
},
["Arcane Duplication - Luredrop"] = {
439195,
},
["Arcane Duplication - Blessing Blossom"] = {
439196,
},
["Arcane Duplication - Arathor's Spear"] = {
439197,
},
["Lingering Venom"] = {
439198,
},
["Silk Thread"] = {
439201,
},
["Burning Fermentation"] = {
439202,
439325,
439330,
},
["[DNT] Lobby Pirate Weapon Visual Swap"] = {
439204,
},
["[DNT] Lobby Pirate Weapon Idle"] = {
439207,
},
["Freshly Ascended"] = {
439211,
},
["[DNT] Fog Beast Red Visual"] = {
439225,
440039,
},
["[DNT] Fog Beast Black Visual"] = {
439227,
},
["Fleeting Hourglass"] = {
439228,
},
["Quickened Bronzestone"] = {
439229,
},
["Decelerating Chronograph"] = {
439230,
},
["Ephemeral Hypersphere"] = {
439231,
},
["Synchronous Timestrand"] = {
439232,
},
["Idol of the Earthmother"] = {
439237,
439256,
439668,
439818,
458916,
458917,
458918,
458919,
458921,
458922,
458923,
458924,
458925,
458926,
458927,
458928,
},
["[DNT] Lobby Pirate Weapon Disarm Ranged"] = {
439240,
},
["[DNT] Lobby Pirate Weapon Disarm Melee"] = {
439242,
},
["FX Poison Wave Test - SK [DNT]"] = {
439253,
},
["[DNT] Player Appearance Aura - Tier 1"] = {
439255,
},
["[DNT] Player Appearance Aura - Tier 2"] = {
439259,
},
["[DNT] Player Appearance Aura - Tier 3"] = {
439264,
},
["Candle Crown"] = {
439279,
439322,
439346,
439351,
},
["Web Blades"] = {
439299,
439306,
439315,
439334,
439359,
439387,
439417,
439427,
439444,
439525,
439526,
439535,
439536,
439547,
439751,
439759,
},
["[DNT] Underwater Mount Rope Beam"] = {
439326,
},
["Light-Touched Idol"] = {
439327,
439329,
439674,
458966,
458967,
458968,
458969,
458970,
458971,
458972,
458973,
458974,
},
["Wobbly"] = {
439328,
441711,
},
["Combat Ping [DNT]"] = {
439340,
},
["Splice"] = {
439341,
},
["[DNT] Combat Protection"] = {
439344,
439345,
},
["Hunting Scope"] = {
439348,
439352,
439353,
439374,
445598,
459025,
459026,
459027,
459030,
459031,
459032,
459035,
459036,
459037,
},
["Learn Transmog: Plunderlord Helm"] = {
439355,
},
["Periodic Bow Shoot [DNT]"] = {
439356,
439357,
},
["10.2.5 HSAnn - HS Table - Stool - Mirror Name"] = {
439358,
},
["Sporefused Rush"] = {
439360,
439466,
},
["I'm Zee-Zee Now!"] = {
439361,
},
["Periodic Smite [DNT]"] = {
439362,
439363,
},
["Ready Bow [DNT]"] = {
439364,
},
["Spouting Stout"] = {
439365,
439645,
439649,
439650,
439652,
439654,
439657,
439988,
439991,
439997,
440019,
440020,
442042,
},
["Rally the Forces!"] = {
439366,
439367,
},
["Learn Transmog: Plunderlord Robe"] = {
439370,
},
["Learn Transmog: Plunderlord Feet"] = {
439372,
},
["Learn Transmog: Plunderlord Waist"] = {
439373,
},
["Learn Transmog: Plunderlord Wrist"] = {
439375,
},
["Learn Transmog: Plunderlord Hand"] = {
439377,
},
["Learn Transmog: Plunderlord Legs"] = {
439378,
},
["Learn Transmog: Plunderlord Cloak"] = {
439379,
},
["Learn Transmog: Plunderlord Shoulders"] = {
439380,
},
["Calling the Swarm"] = {
439381,
},
["Learn Transmog: Plunderlord Staff"] = {
439382,
},
["Learn Transmog: Plunderlord Sword 1"] = {
439383,
},
["Learn Transmog: Plunderlord Sword 2"] = {
439384,
},
["Learn Transmog: Plunderlord Axe"] = {
439386,
},
["Learn Transmog: Plunderlord Gun"] = {
439388,
},
["Learn Transmog: Dagger"] = {
439389,
},
["Learn Transmog: Sword 1"] = {
439390,
},
["Learn Transmog: Sword 2"] = {
439391,
},
["Learn Transmog: Axe"] = {
439392,
},
["Learn Transmog: Gun 1"] = {
439393,
},
["Learn Transmog: Gun 2"] = {
439394,
},
["Summon Zee-Zee to become Vehicle"] = {
439400,
},
["Shifting Anomalies"] = {
439401,
439415,
439481,
439483,
439486,
439501,
439513,
},
["Abandon ZZ Vehicle and Return [DNT]"] = {
439402,
},
["[DNT] Assent Bloke"] = {
439404,
},
["[DNT] Agree Gentleman"] = {
439405,
},
["[DNT] Concur Sir"] = {
439406,
},
["Dark Viscera"] = {
439408,
439409,
1232116,
1232118,
},
["Hardened Netting"] = {
439412,
455831,
},
["Dauntless Courage"] = {
439413,
},
["Call Stormrider"] = {
439416,
439425,
439433,
},
["Stalker's Netting"] = {
439419,
440987,
455816,
},
["Ring Visual [DNT]"] = {
439421,
1225674,
1226789,
1227273,
},
["Ring Credit [DNT]"] = {
439422,
453117,
1223738,
},
["Lightning Trail [DNT]"] = {
439424,
},
["Crystal Infusion"] = {
439426,
},
["Turbo Boost Cosmetic"] = {
439442,
},
["Learn Transmog: Helm 1"] = {
439445,
},
["Learn Transmog: Helm 2"] = {
439446,
},
["Learn Transmog: Feet 1"] = {
439448,
},
["Learn Transmog: Feet 2"] = {
439450,
},
["Learn Transmog: Legs 1"] = {
439451,
},
["Learn Transmog: Legs 2"] = {
439452,
},
["Learn Transmog: Chest"] = {
439453,
},
["Learn Transmog: Shirt"] = {
439454,
},
["Learn Transmog: Cloak 1"] = {
439455,
},
["Learn Transmog: Cloak 2"] = {
439456,
},
["Learn Transmog: Glove 1"] = {
439457,
},
["Learn Transmog: Glove 2"] = {
439458,
},
["Downward Trend"] = {
439467,
439468,
439474,
},
["Olden Seeker Relic"] = {
439470,
439690,
459086,
459087,
459088,
459089,
459090,
459091,
},
["Learn Spell: Happy"] = {
439475,
},
["Storm-Charged"] = {
439476,
},
["Learn Spell: Bubbles"] = {
439477,
},
["Learn Spell: Glamrok"] = {
439478,
},
["[DNT] Failsafe Match Teleport (OJF)"] = {
439487,
},
["Void Beam - Cosmetic [DNT]"] = {
439489,
443690,
444512,
},
["Learn Toy: Warning Sign"] = {
439490,
},
["Holyfire Barrage"] = {
439496,
439549,
439554,
1312162,
1312201,
1312202,
},
["[DNT] Maintain Teleport and Ride Aura"] = {
439499,
},
["Interact Blocker [DNT]"] = {
439508,
453354,
},
["Captain's Flourish"] = {
439511,
},
["[DNT] Cancel Pandaria Event Shard"] = {
439514,
},
["Summon Shadow Trail"] = {
439515,
439516,
443460,
1240990,
},
["[DN] Jump to Ground"] = {
439519,
439533,
441308,
441310,
},
["Synergic Step"] = {
439522,
439534,
439983,
439985,
439989,
440049,
440153,
441381,
441384,
},
["Dusk Demise"] = {
439523,
},
["Fluttering Wing"] = {
439524,
439586,
},
["Thriving Growth"] = {
439528,
},
["Symbiotic Blooms"] = {
439530,
},
["Bloodseeker Vines"] = {
439531,
},
["Update Interactions [DNT]"] = {
439532,
440454,
},
["[DNT] Fog Beast Green Visual"] = {
439537,
},
["Active Scanning"] = {
439538,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - 1. Ping Area Trigger Creator"] = {
439541,
},
["Mutiny!"] = {
439544,
},
["Ride Vehicle and Change Reaction"] = {
439550,
},
["Reverse Cast Ride Seat 1 (DEMON CREATOR) - Unique"] = {
439551,
},
["Plunderlord"] = {
439552,
},
["Sense of Duty"] = {
439556,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Goblin Detect Kick"] = {
439557,
},
["Infectious Spore Cloud"] = {
439561,
442372,
442381,
},
["Pit Lord - Cosmetic - Portal"] = {
439562,
441337,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE POI 2. PING BACK TO VEHICLE"] = {
439563,
},
["Periodic duck despawn [DNT]"] = {
439564,
},
["Sizzling!"] = {
439565,
},
["Runeforge"] = {
439568,
},
["Devouring Residue"] = {
439569,
450905,
1252064,
1252065,
},
["Voracious Residue"] = {
439570,
450903,
},
["Famished Residue"] = {
439571,
450904,
},
["Sentry Flare Launcher"] = {
439572,
439573,
},
["Nexus Daggers"] = {
439576,
440149,
440197,
1245219,
1245240,
1245241,
1245242,
1245291,
1246203,
1250849,
1250850,
1250853,
1250854,
1250855,
1250938,
},
["Silenced Speaker"] = {
439577,
457144,
},
["Crimson Fog"] = {
439579,
440063,
},
["Wild Magic [DNT]"] = {
439580,
},
["Periodic Drain Energy"] = {
439582,
},
["[DNT] Can Start Q01/02 Conversation"] = {
439583,
},
["Call Golem"] = {
439584,
},
["[DNT] Start Q01/02 Conversation"] = {
439585,
},
["Pollinating, Immolating"] = {
439592,
},
["[DNT] Flamethrower Trigger"] = {
439593,
},
["Picking Up Flamethrower"] = {
439596,
},
["Bee Friend"] = {
439597,
},
["Assign"] = {
439602,
},
["[DNT] Flamethrower Visual"] = {
439603,
},
["Green Fog"] = {
439604,
},
["Dark Fog"] = {
439605,
},
["Flower Cosmetic"] = {
439609,
450701,
450702,
450703,
450704,
450705,
},
["Deploy Pheromones"] = {
439610,
},
["Call the Forces"] = {
439611,
439612,
439613,
439614,
},
["[DNT]Valdrakken Citizen Kill Credit Spell"] = {
439615,
},
["Rocket Barrage (Line)"] = {
439617,
439618,
439622,
},
["Looted Memory Gem"] = {
439619,
},
["[DNT] Hit Reaction - VFX - Damage"] = {
439620,
},
["Shade Slash"] = {
439621,
439686,
439687,
},
["Websling"] = {
439628,
440695,
},
["[DNT] Hit Confirmation - VFX - Damage"] = {
439631,
},
["[DNT] Hit Reaction - VFX - Poison"] = {
439633,
},
["Ensemble: Fearless Buccaneer's Slops"] = {
439634,
},
["[DNT] Hit Reaction - VFX - Knockback"] = {
439636,
},
["Echoing Shade"] = {
439637,
439647,
439746,
439752,
447254,
1227006,
1227010,
},
["[DNT] Hit Reaction - VFX - Stun"] = {
439638,
},
["[DNT] Hit Reaction - VFX - Pull"] = {
439639,
},
["[DNT] Hit Reaction - VFX - Slow"] = {
439641,
},
["[DNT] Hit Reaction - VFX - Silence"] = {
439642,
},
["Process of Elimination"] = {
439644,
439646,
439763,
439764,
},
["Thrall Leap [DNT]"] = {
439653,
439656,
},
["Shadowflame Distortion"] = {
439658,
439660,
},
["Summon Lilian [DNT]"] = {
439662,
},
["Summon Y'tekhi [DNT]"] = {
439664,
},
["Maintain Lilian + Y'tekhi Guardians [DNT]"] = {
439665,
},
["Stormrook Takeoff [DNT]"] = {
439666,
},
["Unbreakable Iron Idol"] = {
439669,
439837,
439883,
440997,
452727,
458046,
458939,
458940,
458941,
458942,
458943,
458945,
458946,
458947,
458948,
458949,
458951,
458952,
458953,
458954,
458955,
},
["Summon Miral Murder-Mittens"] = {
439675,
439676,
},
["[DNT] Timerunning Test Spell"] = {
439677,
},
["[DNT] Summon Test Aura 2"] = {
439678,
},
["[DNT] Return to Dragonriding Tutorial"] = {
439679,
},
["Duskbringer"] = {
439692,
439695,
439696,
439697,
},
["[DNT] Hit Reaction - Camera Shake - Extra Small"] = {
439699,
},
["[DNT] Hit Reaction - Camera Shake - Small"] = {
439700,
},
["[DNT] Catch"] = {
439701,
},
["Void Missiles"] = {
439702,
439706,
439730,
1282109,
1282112,
},
["Bismuth"] = {
439705,
},
["Aqirite"] = {
439707,
},
["Ironclaw"] = {
439708,
},
["Rich Bismuth"] = {
439709,
},
["Rich Aqirite"] = {
439710,
},
["Rich Ironclaw"] = {
439711,
},
["Bismuth Seam"] = {
439712,
},
["Aqirite Seam"] = {
439713,
},
["Ironclaw Seam"] = {
439714,
},
["Crystallized Bismuth"] = {
439715,
},
["Crystallized Aqirite"] = {
439716,
},
["Crystallized Ironclaw"] = {
439717,
},
["Weeping Bismuth"] = {
439718,
},
["Weeping Aqirite"] = {
439719,
},
["Weeping Ironclaw"] = {
439720,
},
["EZ-Mine Bismuth"] = {
439721,
},
["EZ-Mine Aqirite"] = {
439722,
},
["EZ-Mine Ironclaw"] = {
439723,
},
["Camouflaged Bismuth"] = {
439724,
},
["Camouflaged Aqirite"] = {
439725,
},
["Camouflaged Ironclaw"] = {
439726,
},
["Webbed Bismuth"] = {
439727,
},
["Webbed Aqirite"] = {
439728,
},
["Webbed Ironclaw"] = {
439729,
},
["Rich Theme"] = {
439735,
},
["Seam Theme"] = {
439736,
},
["Crystallized Theme"] = {
439737,
},
["Weeping Theme"] = {
439738,
},
["EZ-Mine Theme"] = {
439739,
},
["Camouflage Theme"] = {
439740,
},
["Webbed Theme"] = {
439741,
},
["Overload Crystallized"] = {
439742,
},
["Overload Weeping"] = {
439743,
},
["Overload Explosives"] = {
439744,
},
["Overload Webbed Deposits"] = {
439747,
},
["Aurora"] = {
439760,
},
["Silken Tomb"] = {
439762,
439769,
439813,
439814,
439825,
439827,
439829,
439835,
439846,
439847,
439852,
439865,
439869,
439932,
439934,
439935,
440229,
440665,
441929,
},
["Unequip"] = {
439772,
},
["Web Reave"] = {
439794,
439795,
445494,
},
["Slowed Fall"] = {
439802,
},
["[DNT] Celormu Up"] = {
439803,
},
["[DNT] Celormu Down"] = {
439804,
},
["Speak with Vanathia"] = {
439805,
},
["[DNT] Restart Tutorial"] = {
439806,
},
["[DNT] Restart Tutorial No Breadcrumb"] = {
439807,
},
["[DNT] Archaios is Alive"] = {
439810,
},
["Erosive Spray"] = {
439811,
440191,
448887,
448888,
451471,
451479,
451499,
},
["Infested Spawn"] = {
439812,
439815,
439817,
455284,
455373,
459658,
},
["Wave Torch"] = {
439816,
},
["Black Blood Candle"] = {
439819,
},
["[DNT] Push Essence Tutorial"] = {
439828,
},
["Bloody Miasma"] = {
439832,
1305735,
1305745,
1305769,
1305778,
},
["Looted Squash A"] = {
439833,
441446,
},
["Cold Retort"] = {
439834,
439836,
439840,
},
["Looted Squash B"] = {
439839,
},
["Looted Squash C"] = {
439844,
},
["Looted Memory Gems"] = {
439849,
},
["[DNT] Storm Sudden Death Aura - Intensity One"] = {
439850,
439936,
},
["[DNT] Storm Sudden Death Aura"] = {
439853,
439909,
439937,
439938,
},
["Looted An Old Boot"] = {
439855,
},
["Violent Lightning"] = {
439856,
1257565,
1257566,
1257569,
1257576,
},
["Dark Sermon"] = {
439857,
439858,
439861,
1301145,
1301146,
1301155,
},
["[DNT] Push Thread Tutorial"] = {
439863,
},
["[DNT] Scare Spiderlings"] = {
439864,
},
["Angry Elemental"] = {
439866,
},
["Hunt Beneath the Open Skies"] = {
439868,
},
["Wildstalker's Persistence"] = {
439874,
},
["KC: Tab News Delivered [DNT]"] = {
439876,
},
["KC: Bosh [DNT]"] = {
439877,
},
["KC: Tab Cleared [DNT]"] = {
439878,
},
["KC: Innkeeper [DNT]"] = {
439879,
},
["Resilient Flourishing"] = {
439880,
},
["[DNT] Reverse Cast Mirror Image"] = {
439881,
},
["Root Network"] = {
439882,
439887,
439888,
},
["Strategic Infusion"] = {
439890,
439891,
},
["Bombing Credits [DNT]"] = {
439892,
},
["Entangling Vortex"] = {
439895,
},
["[DNT] Client Scene: Brinthe Becomes High Speaker"] = {
439896,
465025,
},
["Summon Two-Headed Cave Borer"] = {
439898,
},
["Worm Gate"] = {
439899,
439900,
},
["Flower Walk"] = {
439901,
439902,
},
["KC: Shalea [DNT]"] = {
439906,
},
["KC: Valyka [DNT]"] = {
439907,
},
["KC: Svart [DNT]"] = {
439908,
},
["KC: Coal Delivered [DNT]"] = {
439910,
},
["KC: Tools Delivered [DNT]"] = {
439911,
},
["[DNT] Storm Sudden Death Aura - Intensity Two"] = {
439912,
},
["[DNT] Storm Sudden Death Aura - Intensity Three"] = {
439913,
},
["Ride the Worm"] = {
439914,
439916,
439923,
439925,
},
["[DNT] Storm Sudden Death Aura - Intensity Four"] = {
439915,
},
["Deadly Dagger"] = {
439919,
},
["Default Weapon"] = {
439921,
},
["Bloody Iron Cleaver"] = {
439922,
},
["Calcified Claymore"] = {
439924,
},
["Wildstalker's Power"] = {
439926,
},
["Blacksteel Saber"] = {
439927,
},
["Plunderlord's Gilded Sigil"] = {
439928,
},
["Bond with Nature"] = {
439929,
},
["Plunderlord's Fine Rapier"] = {
439930,
},
["Plunderlord's Silver Cutlass"] = {
439931,
},
["Plunderlord's Neck-Severer"] = {
439933,
},
["Shade Step"] = {
439940,
439941,
440417,
440418,
},
["Expelling Shield"] = {
439948,
440739,
},
["Plunderlord's Hand Cannon"] = {
439949,
},
["Copper Cannon"] = {
439950,
},
["Marvelous Multi-Shot"] = {
439951,
},
["Default Gun"] = {
439952,
},
["Decoy_OLD [DNT]"] = {
439957,
},
["[DNT] Niffen Clone"] = {
439962,
443289,
455579,
},
["Daily Quests: Lion's Landing"] = {
439963,
439965,
},
["Daily Quests: Domination Point"] = {
439964,
439966,
},
["Daily Quests: Klaxxi"] = {
439967,
439969,
},
["[DNT] Reverse Cast Copy Brann"] = {
439968,
},
["[DNT] Undead Clone Shimmer"] = {
439970,
},
["Daily Quests: Order of the Cloud Serpents"] = {
439972,
439973,
},
["Daily Quests: Timeless Isle"] = {
439974,
439975,
},
["Daily Quests: Isle of Thunder"] = {
439976,
439977,
439978,
439979,
},
["Summon Zombie Clone"] = {
439980,
},
["Flaming Barrier"] = {
439984,
},
["Flaming Rain"] = {
439986,
440000,
},
["[DNT] Free Priest"] = {
439993,
},
["Summon Fathom"] = {
439994,
439999,
},
["Binding Webs"] = {
440001,
464748,
},
["Fantastic Engine"] = {
440003,
},
["Blood Fever"] = {
440005,
440769,
},
["Earthen Rain"] = {
440007,
440101,
440102,
},
["Peer Into Peace"] = {
440008,
440016,
},
["Dusty Hair Brush"] = {
440009,
},
["Blood Burst [DNT]"] = {
440011,
},
["[DNT] Priest Follow"] = {
440017,
},
["Web Remover"] = {
440018,
},
["Beguiling Lure Aura [DNT]"] = {
440024,
},
["Beguiling Lure"] = {
440025,
},
["[DNT] Barrel Explosion - Cancel"] = {
440029,
},
["Bind in Darkness"] = {
440031,
443532,
},
["Tenacious Grasp"] = {
440033,
440035,
},
["Reduced Wild Wallop Damage [DNT]"] = {
440038,
},
["Xalan's Cruelty"] = {
440040,
},
["Blackened Soul"] = {
440043,
441638,
445731,
445736,
},
["Xalan's Ferocity"] = {
440044,
},
["Mark of Peroth'arn"] = {
440045,
},
["Mark of Xavius"] = {
440046,
},
["Weekly Awakened Activity"] = {
440047,
},
["Hatefury Rituals"] = {
440048,
},
["Bleakheart Tactics"] = {
440051,
},
["Seeds of Their Demise"] = {
440055,
},
["Curse of the Satyr"] = {
440057,
442804,
},
["Aura of Enfeeblement"] = {
440059,
449587,
},
["Zevrim's Resilience"] = {
440065,
},
["Illhoof's Design"] = {
440070,
},
["Remove Validation [DNT]"] = {
440075,
},
["[DNT] Pet Test"] = {
440076,
},
["Oozing Honey"] = {
440082,
440087,
441171,
441179,
449702,
},
["Large Satchel of Drake's Dreaming Crests"] = {
440088,
},
["Shale Step"] = {
440099,
440100,
},
["Large Pouch of Whelpling's Awakened Crests"] = {
440103,
},
["Fill 'Er Up"] = {
440104,
440147,
442108,
},
["Flight Aura [DNT]"] = {
440115,
460471,
1215271,
1256804,
},
["Harmonious Constitution"] = {
440116,
},
["Twin Sprouts"] = {
440117,
},
["Vigorous Creepers"] = {
440119,
},
["Bursting Growth"] = {
440120,
440121,
440122,
},
["[DNT] Desecrated Ground"] = {
440125,
},
["Consecrate Ground"] = {
440126,
},
["[DNT] Command Priest Override Aura"] = {
440127,
},
["[DNT] Consecrate Ground"] = {
440128,
},
["Ice Sickles"] = {
440129,
440132,
440135,
440136,
440145,
440218,
440234,
440238,
},
["[DNT] Call Priest"] = {
440133,
},
["Honey Marinade"] = {
440134,
440138,
440140,
440141,
463746,
},
["Web Muck"] = {
440142,
440144,
},
["[DNT] Fire Impact Visual"] = {
440146,
},
["Ironfuse Explosion"] = {
440152,
449750,
},
["[DNT] Parrot Glider"] = {
440155,
},
["[DNT] Fall - Land- Explosion - Parrot"] = {
440157,
},
["Nerubian Blood Pool"] = {
440165,
},
["Glyph of Faeline Stomp"] = {
440170,
},
["Spore Collector"] = {
440173,
440174,
},
["Ready to Feed"] = {
440177,
},
["Reckless Impact"] = {
440178,
},
["Crystalline Empowerment"] = {
440183,
},
["High Five!"] = {
440186,
440198,
440199,
447014,
447015,
447459,
447463,
447505,
447534,
458653,
},
["[DNT] Player Vehicle Aura - Parrot"] = {
440190,
},
["Lingering Erosion"] = {
440193,
463428,
},
["[DNT] Ping Portal"] = {
440201,
},
["Bombing Line"] = {
440203,
},
["Inflict Death"] = {
440205,
470593,
},
["Notes Event Started Ping [DNT]"] = {
440209,
},
["[DNT] Summon Lava Slug"] = {
440211,
},
["Corrode Webbing"] = {
440214,
},
["Horrific Poison"] = {
440215,
},
["Feign Death (No anim, Self)"] = {
440216,
},
["[DNT] Juiced Up"] = {
440223,
440536,
},
["[DNT] Nature Beam"] = {
440228,
445267,
},
["An Old Boot"] = {
440230,
},
["[DNT] Air Root Then Boost"] = {
440237,
},
["Covered in Spiders"] = {
440239,
},
["Freeing from Web"] = {
440240,
},
["[DNT]Survey the Surveyors Kill Credit"] = {
440241,
},
["Event Ended Ping [DNT]"] = {
440242,
},
["<DNT> Despawn"] = {
440243,
1245460,
1287695,
},
["Wheelbarrow"] = {
440244,
},
["Broom"] = {
440245,
},
["Kobold Net"] = {
440248,
445925,
},
["Glyph of the Spear of Bastion"] = {
440250,
},
["Glyph of The Hunt"] = {
440251,
},
["Glyph of Fodder to the Flame"] = {
440255,
},
["Glyph of Elysian Decree"] = {
440256,
},
["Glyph of Mindgames"] = {
440257,
},
["Glyph of Abomination Limb"] = {
440258,
},
["Glyph of Death Chakram"] = {
440261,
},
["Glyph of Shifting Power"] = {
440262,
},
["Glyph of Radiant Spark"] = {
440264,
},
["Glyph of Weapons of Order"] = {
440265,
},
["Glyph of Divine Toll"] = {
440267,
},
["Glyph of Blessing of the Seasons"] = {
440268,
},
["Glyph of Echoing Reprimand"] = {
440270,
},
["Glyph of Sepsis"] = {
440272,
},
["Glyph of Flagellation"] = {
440275,
},
["Glyph of Primordial Wave"] = {
440276,
},
["Powerful Enrage"] = {
440277,
},
["Glyph of Soul Rot"] = {
440278,
},
["Opening Grate"] = {
440280,
},
["Rune Carved Plates"] = {
440282,
440289,
440290,
},
["Glyph of Convoke the Spirits"] = {
440286,
},
["Glyph of Adaptive Swarm"] = {
440287,
},
["Empowering Howl"] = {
440288,
},
["Peculiar Fungi"] = {
440294,
},
["Peculiar Fungi - Inspected"] = {
440298,
},
["Alchemy Event Started Ping [DNT]"] = {
440303,
},
["Shadow Bursts"] = {
440308,
},
["Exfiltrating"] = {
440320,
},
["Poison Device 01 Summon"] = {
440322,
440323,
440325,
},
["Xal'atath's Gift"] = {
440328,
1216944,
1221061,
1221063,
},
["Timeless Scroll of Intellect"] = {
440354,
},
["Timeless Scroll of Fortitude"] = {
440355,
},
["[DNT] Tank"] = {
440356,
},
["Arcane Outburst"] = {
440357,
441312,
},
["[DNT] Assist"] = {
440358,
},
["Timeless Scroll of the Wild"] = {
440361,
},
["Timeless Scroll of Battle Shout"] = {
440364,
},
["Enhanced Vision"] = {
440365,
},
["Dook Ookem's Banana Cannon"] = {
440369,
440374,
},
["Sporefused Visions"] = {
440371,
440379,
},
["Void Shredders"] = {
440377,
440403,
440407,
440413,
440521,
440566,
453683,
},
["Sporefused Explosion"] = {
440378,
},
["Pink Elekk: Vehicle"] = {
440382,
},
["Sprinkled in Lashroom Dust"] = {
440383,
},
["Covered in Lashroom Dust"] = {
440385,
},
["[DNT] Storm Sudden Death Aura - V2"] = {
440392,
},
["Timerunner's Advantage"] = {
440393,
},
["Pink Elekk Charge"] = {
440394,
},
["[DNT] Negatively Charged"] = {
440410,
},
["Pink Elekk Ride"] = {
440415,
440423,
},
["Shadow Shunpo"] = {
440419,
440425,
440434,
440437,
},
["Dark Paranoia"] = {
440420,
441285,
441286,
441391,
},
["Experimental Dosage"] = {
440421,
440435,
442526,
442659,
442660,
},
["[DNT]Red Flower Kill Credit Spell"] = {
440428,
},
["Correctly Costumed"] = {
440429,
443348,
},
["[DNT]Blue Flower Kill Credit Spell"] = {
440430,
},
["[DNT]Green Flower Kill Credit Spell"] = {
440431,
},
["[DNT]Bronze Flower Kill Credit Spell"] = {
440432,
},
["[DNT]Black Flower Kill Credit Spell"] = {
440433,
},
["Hide and Seek"] = {
440436,
440542,
448524,
448753,
448796,
1303800,
1303814,
1305377,
},
["Force Cast Ceaseless Flame [DNT]"] = {
440441,
},
["Force Cast Pyro Pummel"] = {
440443,
},
["Zovaal's Soul Eater"] = {
440444,
},
["Earthen Unlock"] = {
440450,
440463,
},
["Evidence Credit [DNT]"] = {
440455,
},
["Kobold Mini-boss Jump Charge Approach [DNT]"] = {
440457,
},
["[PH] Rescuing"] = {
440461,
},
["Web Beam - Left Hand [DNT]"] = {
440464,
},
["Hide and Seek Ping (DNT)"] = {
440465,
448535,
468333,
468334,
468335,
1303782,
1305355,
},
["Death's Terror"] = {
440466,
440469,
},
["Rime Dagger"] = {
440468,
441295,
441305,
},
["Web Beam - Right Hand [DNT]"] = {
440475,
},
["[DNT] Kill Credit - Provide Rations"] = {
440478,
},
["[DNT] Investigate Override Aura"] = {
440480,
},
["Teleport + Kill Credit [DNT]"] = {
440482,
},
["Summon 1x Nerubian Beetle"] = {
440485,
},
["[DNT] Investigate Fail Ping"] = {
440500,
456315,
},
["Impaling Eruption"] = {
440503,
440504,
},
["Impaling Spike"] = {
440507,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress 1 Taxi"] = {
440512,
},
["<DNT> Start Conversation>"] = {
440515,
},
["Air Pocket"] = {
440516,
},
["[DNT] Air Pocket Visuals"] = {
440517,
},
["<DNT> Play Scene"] = {
440518,
441593,
442155,
444955,
446026,
446855,
446875,
448196,
},
["Detonate Mine"] = {
440519,
},
["Found You!"] = {
440525,
448799,
1303808,
},
["<DNT> Phase Shift"] = {
440530,
1226958,
},
["Scale of Awakening"] = {
440532,
440537,
440572,
440573,
},
["Fire Blink Visual [DNT]"] = {
440534,
440540,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe Ingress - FPath Version"] = {
440535,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Ingress - Teleport Version [DNT]"] = {
440539,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Ingress - Teleport Version [DNT]"] = {
440541,
},
["Fire Bee"] = {
440544,
440546,
440548,
440565,
440568,
},
["Holding Supplies"] = {
440550,
},
["Kobold Lt Death Ping [DNT]"] = {
440554,
},
["Summon Kobyss Lure"] = {
440555,
},
["<DNT> Anduin Follow"] = {
440556,
440559,
},
["<DNT> Send Anduin to Turn in Spot"] = {
440570,
},
["Nerubian Flyer"] = {
440571,
},
["WOTLK Pet Unlock"] = {
440575,
},
["Chasmal Gash"] = {
440576,
440577,
},
["WOTLK Mount Unlock"] = {
440578,
},
["Towing Egg Movement Check [DNT]"] = {
440582,
443462,
},
["[DNT] Drop Loot In Place"] = {
440587,
},
["Acrid Presence"] = {
440607,
440608,
445281,
},
["[DNT] Positively Charged"] = {
440611,
},
["Cauldron as Spell Focus (DNT)"] = {
440612,
},
["[DNT]Intel Report Kill Credit Spell"] = {
440614,
},
["Web Missile"] = {
440619,
},
["Light Tower"] = {
440621,
},
["Lamp Light"] = {
440635,
442048,
},
["Black Blood Summon"] = {
440644,
},
["Fire Flies"] = {
440645,
440646,
442055,
},
["Trial and Error"] = {
440647,
},
["Given Orders"] = {
440649,
},
["Surging Flame"] = {
440652,
440653,
},
["Complete Tracking Quest"] = {
440654,
461360,
461363,
461364,
461405,
461406,
461426,
461484,
462392,
462393,
462403,
462674,
463352,
463353,
},
["Empowered!"] = {
440655,
},
["Perfect Vision"] = {
440661,
},
["Preventive Measures"] = {
440662,
},
["Save the Day"] = {
440669,
458650,
},
["Divine Feathers"] = {
440670,
},
["Preemptive Care"] = {
440671,
},
["Waste No Time"] = {
440681,
},
["[DNT] Holding Mug"] = {
440682,
},
["Pink Elekk Aura Cancel"] = {
440686,
},
["Honey Volley"] = {
440687,
},
["[DNT]Emberthal Turn-in Conversation Aura"] = {
440688,
},
["Eternal Night"] = {
440689,
442275,
442276,
442277,
442278,
442584,
464923,
},
["Alchemical Bombardment"] = {
440691,
440694,
},
["Combine Null Stone"] = {
440698,
},
["Arcane Spell Visual"] = {
440706,
},
["Arcane Spell Visual 2"] = {
440708,
},
["Ballista"] = {
440714,
1244182,
1244213,
1244615,
1254395,
1254396,
},
["Tuning Wand"] = {
440716,
},
["Ward Nearby"] = {
440717,
},
["[DNT] Node Kill Credit"] = {
440718,
1232053,
},
["Brinthe Takeoff [DNT]"] = {
440719,
},
["Aligning Node"] = {
440723,
440736,
440737,
},
["Collected Bandages"] = {
440729,
},
["Secure Shelves"] = {
440732,
},
["Loose Shelves"] = {
440733,
},
["Increase Appearance Modifier"] = {
440735,
},
["Foreseen Circumstances"] = {
440738,
},
["[DNT] Cancel Beckon Conversation"] = {
440740,
},
["Twinsight"] = {
440742,
},
["Fatebender"] = {
440743,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Decoy Detected - 1. Ping Area Trigger Creator"] = {
440750,
},
["[DNT] Void Zone - Grant Experience - Pirate Loot"] = {
440758,
},
["Teleport to Somewhere"] = {
440765,
446148,
},
["Assured Safety"] = {
440766,
},
["Dragging to Safety"] = {
440767,
440770,
},
["Alekk's Ride Home"] = {
440787,
},
["Arsenal: Voidtouched Weaponry"] = {
440797,
},
["[DNT] Wenren Helped Kill Credit"] = {
440799,
},
["Dark Abatement"] = {
440800,
440801,
454762,
457818,
458117,
458183,
},
["Darkrift Smash"] = {
440805,
440806,
440807,
458849,
458850,
},
["Summon Key"] = {
440808,
440811,
},
["Scroll Bearer"] = {
440814,
},
["No NPC Damage Below 100%"] = {
440816,
},
["Skiff Shot"] = {
440819,
},
["Thread of Experience"] = {
440831,
443196,
443206,
443215,
452592,
452600,
452608,
452616,
},
["Kindness of Chi-Ji"] = {
440834,
440839,
},
["Contemptful Rage"] = {
440849,
},
["[DNT] Unlearn Timerunning Utility Spells"] = {
440850,
},
["Timeless Scroll of Chaos"] = {
440851,
},
["Timeless Scroll of Mystic Power"] = {
440852,
},
["Prayer of Purged Despair"] = {
440853,
},
["Prayer of Purged Doubt"] = {
440854,
},
["Prayer of Purged Fear"] = {
440855,
},
["Frostshield"] = {
440857,
},
["A Feast of Souls"] = {
440861,
444072,
444842,
},
["Pipe Cap [DNT]"] = {
440863,
},
["Runelock Spawn"] = {
440866,
},
["Nerub-ar Front Gate"] = {
440867,
},
["Slathering Maw"] = {
440869,
},
["Barrage Aura"] = {
440871,
440894,
},
["Put Me in the Water Aura [DNT]"] = {
440872,
440979,
},
["Nerub-ar Sanctum"] = {
440875,
},
["Rain of Honey"] = {
440876,
440880,
440881,
440887,
},
["Kill Trigger"] = {
440877,
},
["Nerub-ar Barracks"] = {
440878,
},
["Nerub-ar Bridge"] = {
440879,
},
["Ride to The Burrows"] = {
440889,
440890,
440893,
440960,
},
["[DNT] Mount Up Kill Credit"] = {
440901,
},
["[DNT] Advance Objective and Start Client Scene"] = {
440902,
},
["Put Me in the Water"] = {
440905,
440980,
},
["[DNT] Fearbreaker Aura"] = {
440907,
443627,
},
["Nerub-ar Evolution Chambers"] = {
440908,
},
["Phase: Murmuring Guards [DNT]"] = {
440909,
},
["Nerub-ar Opulent Hall"] = {
440910,
},
["Nerub-ar Blood Pools"] = {
440911,
},
["Timeless Chaos"] = {
440916,
},
["Iron Shield"] = {
440917,
},
["Fist Weapons [DNT]"] = {
440918,
},
["Timeless Touch"] = {
440920,
},
["Ice Field"] = {
440933,
},
["Frost Grip"] = {
440939,
},
["Purged Violence"] = {
440940,
},
["Refine Chitin - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
440942,
},
["Refine Chitin - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
440943,
},
["Ensemble: Plate of the Holy Avenger"] = {
440944,
},
["Ensemble: Silks of the Abyssal Cult"] = {
440946,
},
["Ensemble: Igneous Onyx Uniform"] = {
440947,
},
["Ensemble: Ela'lothen's Vestment of Rebirth"] = {
440948,
},
["Ensemble: Aldrachi Blasphemer's Flames"] = {
440949,
},
["Ensemble: Shado-Pan Watcher Guise"] = {
440950,
},
["Ensemble: Jewels of Temptation's Call"] = {
440952,
},
["Ensemble: Fanatical Champion's Trophies"] = {
440953,
},
["Ensemble: Webbed Soulforged Exoskeleton"] = {
440954,
},
["Ensemble: Sin'dorei Magister's Regalia"] = {
440955,
},
["Ensemble: Scales of the Gold Hoarder"] = {
440956,
},
["Ensemble: Dreadsquall Hunter's Camouflage"] = {
440957,
},
["Ensemble: Imminence of Krag'wa's Disciple"] = {
440958,
},
["Arsenal: Armaments of the Holy Avenger"] = {
440959,
},
["Arsenal: Secrets of the Abyssal Cult"] = {
440961,
},
["Arsenal: Igneous Onyx Blades"] = {
440962,
},
["Arsenal: Blessings of Rebirth"] = {
440963,
},
["Arsenal: Aldrachi Blasphemer's Glaives"] = {
440964,
},
["Arsenal: Shado-Pan Watcher Arsenal"] = {
440965,
},
["Arsenal: Instruments of Temptation's Call"] = {
440966,
},
["Arsenal: Fanatical Champion's Aggression"] = {
440967,
},
["Arsenal: Webbed Soulforged Weaponry"] = {
440968,
},
["Arsenal: Sin'dorei Magister's Enchantment"] = {
440969,
},
["Arsenal: Treasure of the Gold Hoarder"] = {
440970,
},
["Arsenal: Dreadsquall Hunter's Preference"] = {
440971,
},
["Arsenal: Tools of Krag'wa's Disciple"] = {
440973,
},
["Melting Candle"] = {
440974,
},
["Pick Me Up"] = {
440976,
},
["Sharpen Your Knife"] = {
440977,
1223388,
},
["Destroy Fish On Abandon [DNT]"] = {
440982,
},
["Offensive: Rime Arrow"] = {
440983,
},
["Order of Night Knockback"] = {
440984,
440985,
440986,
},
["Cosmetic - EmoteWave Sitting"] = {
440988,
},
["Unblock Door"] = {
440990,
440994,
},
["Earthquaker"] = {
440992,
},
["Veteran Vitality"] = {
440993,
},
["Arterial Bleed"] = {
440995,
},
["Envenomed Pulse"] = {
440999,
441145,
},
["Enhanced Sight"] = {
441000,
},
["See Me!"] = {
441002,
1260813,
},
["Carrying Cloak"] = {
441006,
},
["Carrying Gloves"] = {
441007,
},
["Carrying Titan Device"] = {
441009,
},
["Holding Weapons [DNT]"] = {
441013,
},
["Fortifying Pheromones"] = {
441015,
},
["Berserker Pheremone"] = {
441016,
},
["Rancid Pheromones"] = {
441019,
441021,
},
["Lamplighter Chains"] = {
441020,
},
["Lamplighter"] = {
441022,
464575,
},
["Nerubian Pheromones"] = {
441023,
441428,
441430,
441507,
441508,
441690,
441696,
441700,
},
["Dressing [DNT]"] = {
441025,
},
["Give Cloak"] = {
441026,
},
["Give Gloves"] = {
441027,
},
["Give Weapons"] = {
441028,
},
["Give Titan Device"] = {
441029,
441854,
},
["Looted Bottle"] = {
441031,
},
["Deliver Cinderbrew KC [DNT]"] = {
441034,
},
["[DNT] Create Cinderbrew Sampler"] = {
441036,
},
["Volatile Pheromones"] = {
441037,
441038,
441039,
441040,
},
["Purged Hatred"] = {
441046,
},
["Purged Pride"] = {
441048,
},
["Purged Anger"] = {
441050,
},
["Rune-Branded Tunic"] = {
441051,
},
["Rune-Branded Kickers"] = {
441052,
},
["Rune-Branded Grasps"] = {
441053,
},
["Rune-Branded Hood"] = {
441054,
},
["Rune-Branded Legwraps"] = {
441055,
},
["Rune-Branded Mantle"] = {
441056,
},
["Rune-Branded Waistband"] = {
441057,
},
["Rune-Branded Armbands"] = {
441058,
},
["Glyph-Etched Breastplate"] = {
441059,
},
["Glyph-Etched Stompers"] = {
441060,
},
["Glyph-Etched Gauntlets"] = {
441061,
},
["Glyph-Etched Guise"] = {
441062,
},
["Glyph-Etched Cuisses"] = {
441063,
},
["Glyph-Etched Epaulets"] = {
441064,
},
["Glyph-Etched Binding"] = {
441065,
},
["Glyph-Etched Vambraces"] = {
441066,
},
["[DNT] Cancel Stealth"] = {
441071,
},
["Memory Magnet"] = {
441075,
441078,
441095,
},
["Timeless Drums"] = {
441076,
},
["Timerunner's Vial"] = {
441079,
},
["Acid Explosion"] = {
441080,
441083,
441084,
442111,
460782,
},
["Gem Recovery"] = {
441085,
441086,
453472,
453473,
},
["Magnetic Burst"] = {
441098,
441101,
441104,
441105,
},
["[DNT]Send Event - Ping Kalecgos and Cindrethresh to Walk"] = {
441102,
},
["Lances Visual"] = {
441107,
},
["Timerunner's Draught of Power"] = {
441108,
},
["Timerunner's Draught of Health"] = {
441109,
},
["Ancient Strategies"] = {
441111,
},
["Drake Treat"] = {
441117,
1225965,
},
["Bee-Zooka"] = {
441119,
441123,
441344,
},
["Summon Spiders on Face"] = {
441121,
},
["[DNT] Combat Section 1!"] = {
441122,
447530,
},
["Light Shield"] = {
441127,
441132,
},
["Trill of the Satiated Brood"] = {
441131,
460613,
},
["Small Egg"] = {
441138,
444332,
452661,
453962,
457547,
},
["Weapon Visual [DNT]"] = {
441139,
},
["Welts"] = {
441141,
},
["Medium Egg"] = {
441142,
442723,
446400,
452664,
453968,
458956,
},
["Unseen Blade"] = {
441144,
441146,
459485,
},
["Bees?"] = {
441148,
},
["Nostwin's Voucher"] = {
441154,
1225967,
},
["Zee-Zee ZZ-01-47 Response Normal"] = {
441156,
},
["Zee-Zee ZZ-01-47 Response Brusque"] = {
441158,
},
["Zee-Zee ZZ-01-47 - Response BeepBoop"] = {
441159,
},
["Wisdom of Ages"] = {
441167,
},
["Scroll of Summoning"] = {
441169,
},
["Large Egg"] = {
441174,
442691,
452665,
453969,
},
["Skardyn Lure"] = {
441178,
441218,
441220,
},
["Righteous Frenzy"] = {
441197,
441198,
441199,
},
["Wingleader"] = {
441206,
},
["Holy Martyr"] = {
441207,
441208,
441209,
441210,
},
["Extended Battle"] = {
441212,
},
["Spill Drink"] = {
441214,
},
["Pulsing Aura"] = {
441217,
},
["Diverted Power"] = {
441219,
},
["Study the Altar [DNT]"] = {
441223,
441349,
441350,
},
["Fazed"] = {
441224,
460927,
},
["Weaver Friend"] = {
441227,
465376,
465720,
465721,
},
["Cosmetic - EmoteTalk Upper"] = {
441232,
441234,
},
["Cypher: Critical Strike"] = {
441236,
},
["Cypher: Haste"] = {
441237,
},
["Cypher: Mastery"] = {
441238,
},
["Cypher: Versatility"] = {
441239,
},
["Free Samples?"] = {
441242,
},
["Unrelenting Siege"] = {
441246,
441248,
},
["Reset Combat [DNT]"] = {
441249,
},
["Mirrors"] = {
441250,
},
["Repair Kit"] = {
441251,
446113,
},
["Nimble Flyer"] = {
441253,
},
["Rejuvenating Honey"] = {
441254,
441311,
441627,
441646,
},
["Kill Ping [DNT]"] = {
441258,
},
["Web Harpoon"] = {
441261,
},
["Boss Ping [DNT]"] = {
441262,
},
["Devious Distractions"] = {
441263,
},
["Giant Rampage"] = {
441264,
},
["Cave Creature"] = {
441267,
},
["Static Shroud"] = {
441269,
},
["Zap [DNT]"] = {
441271,
463861,
},
["Surprising Strikes"] = {
441273,
},
["Disorienting Strikes"] = {
441274,
},
["Hidden Kobold"] = {
441278,
},
["Summoned Kobold"] = {
441279,
},
["Summoned Skardyn"] = {
441280,
},
["Catalyzing Froth"] = {
441291,
441293,
},
["[DNT] Burning Flames"] = {
441292,
441393,
},
["Inscribe Pickaxe"] = {
441296,
},
["11.0 Z2 - Max Level - Ch 3 - Q02 - Detection Grace Period"] = {
441309,
},
["Lacerated Wound"] = {
441314,
},
["Razor-sharp Claws"] = {
441315,
},
["Leaping Frenzy"] = {
441316,
441319,
441341,
441343,
},
["Extraction [DNT]"] = {
441317,
},
["Flawless Form"] = {
441321,
441326,
},
["[DNT] Investigation Success"] = {
441322,
},
["[DNT] Vehicle Test Spell"] = {
441323,
},
["Remembered Golden Gryphon"] = {
441324,
},
["Remembered Wind Rider"] = {
441325,
},
["Inn Chair Vehicle"] = {
441328,
},
["Delicious Egg"] = {
441330,
},
["Spawn Sound [DNT]"] = {
441331,
},
["[DNT] Attack2HL>CombatWound"] = {
441332,
},
["Corrupting Spores"] = {
441333,
442694,
},
["Explosive Awakening"] = {
441334,
},
["[DNT] Zarein Zaps Victims"] = {
441338,
},
["Thousand Cuts"] = {
441346,
},
["Bee-stial Wrath"] = {
441351,
441353,
},
["[DNT] Time Bubble"] = {
441356,
1241140,
},
["Hear Their Song"] = {
441358,
},
["Flickerstrike"] = {
441359,
},
["[DNT] Mechanohog Water Check"] = {
441361,
},
["Waterworks - Left Waterwheel Credit [DNT]"] = {
441363,
},
["Waterworks - Right Waterwheel Credit [DNT]"] = {
441364,
},
["Waterworks - Wax Right Destruction Credit [DNT]"] = {
441365,
},
["Order of Night Propaganda"] = {
441366,
},
["Nimble Flurry"] = {
441367,
459497,
},
["Spore Stunned"] = {
441374,
},
["[DNT] 11.0 Z1 - Max Level - 10 - Post RTC (RPS)"] = {
441386,
441411,
},
["Scared of the Dark"] = {
441390,
441633,
},
["Bee Venom"] = {
441394,
441397,
},
["Concentrated Cold"] = {
441396,
441400,
441402,
},
["No Scruples"] = {
441398,
},
["So Tricky"] = {
441403,
},
["Shadow-Crazed"] = {
441405,
},
["[DNT] Countdown Aura"] = {
441407,
},
["Don't Be Suspicious"] = {
441415,
},
["Deadly Sprout"] = {
441422,
},
["Phase Transition P2 -> P1"] = {
441427,
},
["Cloud Cover"] = {
441429,
441587,
},
["Applying Pheromones"] = {
441431,
445014,
},
["Failed Batch"] = {
441434,
441496,
441501,
441505,
},
["Lance of Light"] = {
441435,
442124,
448053,
448054,
},
["Arachnophobia Mode"] = {
441437,
},
["Machine Speaker Speakeasy"] = {
441438,
},
["Spawn Machine Speaker [DNT]"] = {
441440,
},
["Light's Bounty"] = {
441442,
},
["Tasty Mussel"] = {
441443,
},
["Sack of Spices"] = {
441444,
},
["Phase Transition P1 -> P2"] = {
441445,
1230231,
1253952,
},
["Blessed Weapon Grip"] = {
441460,
443743,
447005,
},
["Writhing Armor Banding"] = {
441461,
443902,
},
["[DNT] Infinites Disguise"] = {
441463,
441468,
},
["[DNT] Cosmetic Black Shadow Edge Glow"] = {
441473,
},
["Important Location [DNT]"] = {
441474,
},
["Feralgenesis"] = {
441476,
},
["Start Conversation if conditions are true[DNT]"] = {
441484,
453330,
453449,
461813,
466942,
1225920,
},
["Winter Veil Suit [DNT]"] = {
441486,
},
["Vacuumizer"] = {
441488,
},
["Story's Over!"] = {
441494,
446746,
},
["Vacuumized"] = {
441495,
441500,
441516,
441603,
},
["Spore Therapy"] = {
441503,
},
["<DNT> Start Private Conversation"] = {
441509,
},
["Cutlery"] = {
441521,
},
["Cutlery Summon"] = {
441523,
441524,
441528,
},
["Web Beam - Between Bombs [DNT]"] = {
441525,
},
["[DNT] Spellvis for Clogged Delve Drain"] = {
441526,
},
["Will of Xalan"] = {
441531,
},
["[DNT] Move to Shooting Vehicle"] = {
441533,
1216658,
},
["Noblegarden Suit [DNT]"] = {
441535,
},
["[DNT]Summon Husband"] = {
441536,
},
["[DNT]Husband Maintain Summons"] = {
441537,
},
["Ensemble: Loyalty of the Darkspear"] = {
441539,
},
["Archmage's Vision"] = {
441541,
},
["Unclog Drain"] = {
441542,
441550,
},
["Remove Chains"] = {
441544,
},
["Web Pull"] = {
441546,
441547,
441548,
450900,
450901,
},
["Drain Pull Complete"] = {
441549,
},
["Drain Area Trigger [DNT]"] = {
441552,
},
["Reaction Trauma"] = {
441554,
441692,
461638,
464628,
},
["Summon Kelp Boss"] = {
441555,
},
["Reaction Vapor"] = {
441556,
441703,
451275,
451315,
},
["Burnt"] = {
441558,
1253913,
},
["Remy Controller"] = {
441563,
},
["Overload Cyphers"] = {
441573,
},
["Surekian Strike"] = {
441579,
441611,
441621,
},
["Air-Powered Vacuum"] = {
441580,
},
["Old God Aura stack = 0"] = {
441588,
},
["<DNT> KC"] = {
441592,
457131,
457499,
460844,
},
["Lightning Dome"] = {
441608,
},
["Remove Old God Aura"] = {
441610,
},
["Vile Discharge"] = {
441612,
450394,
450395,
450522,
465175,
},
["Web Vortex"] = {
441624,
441626,
441634,
441644,
441788,
457327,
},
["Motherlode Accept - Ping ZZ"] = {
441629,
},
["Dagran Holo - Motherlode Quest Accept"] = {
441632,
},
["[DNT]Ping Wife to Eat Husband"] = {
441637,
},
["Remembered Riverpaw"] = {
441643,
449777,
},
["Unnatural Bloodlust"] = {
441645,
},
["[DNT]Kill and Eat Husband"] = {
441648,
},
["KC: Shinies Collected [DNT]"] = {
441649,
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
["Story Start"] = {
441651,
442246,
442546,
442978,
443072,
462299,
462302,
462323,
462324,
462325,
},
["Bad Fumes"] = {
441653,
},
["Shadowvein Mine Final Lever Activation Credit [DNT]"] = {
441655,
},
["Delayed Self Screen Shake"] = {
441658,
},
["Magni?"] = {
441660,
},
["Pheromone Grenade"] = {
441663,
},
["Webbed Candle"] = {
441664,
},
["Baeny The Barrel"] = {
441665,
},
["Vial of Aggression Pheromones"] = {
441670,
},
["Fount of Strength"] = {
441675,
},
["Elekk Jump Pad"] = {
441677,
},
["Wildshape Mastery"] = {
441678,
441685,
441686,
441688,
},
["PH.Old God hate you"] = {
441687,
},
["Empowered Shapeshifting"] = {
441689,
},
["Wildpower Surge"] = {
441691,
441704,
442562,
},
["Oppressive Void"] = {
441693,
441699,
441706,
442192,
1226952,
},
["Motherlode Complete - Ping ZZ"] = {
441694,
},
["Ursine Potential"] = {
441695,
441698,
},
["Dagran Holo - Motherlode Quest Complete"] = {
441697,
},
["Feline Potential"] = {
441701,
441702,
},
["Might of the Black Dragonflight"] = {
441705,
},
["Strange Images"] = {
441707,
441710,
},
["Cancel Magni"] = {
441708,
},
["Stop Controlling"] = {
441709,
},
["Summoned Expedition Member"] = {
441713,
},
["Victor's Pace"] = {
441714,
},
["Webbed Fall"] = {
441715,
},
["[DNT] Q6 Client Scene"] = {
441718,
},
["Ambush the Lured"] = {
441720,
},
["[DNT] Shraubendre Supercharge"] = {
441723,
},
["Web Leash"] = {
441724,
},
["[DNT] Robot Attack Complete"] = {
441729,
},
["Darkened Bolt"] = {
441730,
},
["[DNT] 11.0 Z1 - Max Level - 15 - Teleport to Start"] = {
441734,
},
["EZ-Mine Dynamite"] = {
441736,
441737,
441738,
441750,
441901,
441902,
441903,
},
["[DNT] Damage Titan Construct"] = {
441743,
470509,
},
["Stillstone Frog Trap"] = {
441756,
441761,
},
["[DNT] Pass Damage"] = {
441758,
470510,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - Defunct Golem Interact"] = {
441768,
},
["Maintenance Beam"] = {
441770,
441864,
442748,
},
["Trap Snap"] = {
441771,
},
["Entropic Barrage"] = {
441775,
460599,
460600,
},
["[DNT] \"Go Loud\" Explosion Timeline Scene"] = {
441778,
},
["Encased in Stone"] = {
441779,
},
["Strands of Reality"] = {
441780,
441782,
445510,
},
["Escalating Blade"] = {
441786,
},
["Burrowed Charge"] = {
441790,
442084,
451328,
},
["Burrowed Eruption"] = {
441791,
460360,
},
["Amber Pterrordax"] = {
441794,
},
["Pheromone Veil"] = {
441795,
442178,
442185,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 - Final Wave Ready"] = {
441797,
},
["Rock Fall"] = {
441798,
441799,
},
["Shadow Explosives"] = {
441803,
},
["Shadow Relic"] = {
441805,
},
["Hard Hat"] = {
441807,
},
["Dreadful Wound"] = {
441809,
441812,
451177,
},
["Pickaxe Related Accident"] = {
441813,
},
["Ruthless Aggression"] = {
441814,
441817,
},
["Light Lance"] = {
441815,
441816,
441818,
},
["Shadow Enclosure"] = {
441820,
},
["Killing Strikes"] = {
441824,
441825,
441827,
},
["Play Conversation [DNT]"] = {
441826,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 - Final Wave Ready"] = {
441828,
},
["Aggravate Wounds"] = {
441829,
},
["Send Event, conditioned [DNT]"] = {
441830,
459823,
459824,
464822,
1223920,
1238312,
1238314,
1251103,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G1 Ping to ZZ Interact"] = {
441831,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G2 Ping to ZZ Interact"] = {
441832,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 Ping to ZZ Interact"] = {
441833,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 Ping to ZZ Interact"] = {
441834,
},
["Claw Rampage"] = {
441835,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G3 - Final Wave Ready"] = {
441836,
},
["11.0 Z2 - Max Level - Ch 3 Q11 - G4 - Final Wave Ready"] = {
441837,
},
["Colorful Beach Chair"] = {
441839,
},
["Bestial Strength"] = {
441841,
},
["Pack's Endurance"] = {
441844,
},
["Strike for the Heart"] = {
441845,
458724,
},
["Tear Down the Mighty"] = {
441846,
},
["Moulding"] = {
441849,
444278,
},
["[DNT] Finich combat section 1"] = {
441858,
},
["Royal Shackles"] = {
441859,
441860,
441865,
441867,
441870,
441877,
441881,
441882,
},
["Ping ZZ for Battery"] = {
441863,
},
["[DNT] Finish combat either section"] = {
441866,
442121,
442148,
447525,
},
["Eye of Awakening"] = {
441871,
},
["Royal Cocoon"] = {
441872,
},
["Puppet"] = {
441879,
},
["Carrying Y'tekhi[DNT]"] = {
441886,
},
["Fire - cosmetic [DNT]"] = {
441888,
},
["Ping Battery to Explode"] = {
441889,
},
["Battery Explosion"] = {
441890,
},
["Nerubian Web Mine Hanging Long"] = {
441892,
},
["Wither Away"] = {
441894,
},
["[DNT] Whiskerlash Skull Hat"] = {
441898,
},
["Cinderbrew Bomb"] = {
441906,
441925,
442053,
},
["Crushed by Stone"] = {
441926,
},
["Dig Out"] = {
441933,
},
["Free Food"] = {
441950,
},
["Unseen Disguise"] = {
441952,
},
["Catch Butterflies"] = {
441953,
},
["Frolicking Butterflies"] = {
441954,
},
["<DNT> Play Conversation"] = {
441956,
442189,
451182,
451184,
451186,
451192,
1226078,
1226750,
1238146,
1272117,
1272386,
1272963,
1276297,
1276955,
},
["Grasping Silk"] = {
441957,
441958,
460182,
460184,
460187,
460203,
464593,
468690,
468693,
},
["Sparkbug Jar"] = {
441962,
442094,
442099,
442101,
442106,
},
["Pact Ability"] = {
441963,
},
["Ancient Techniques"] = {
441965,
},
["Ancient Savagery"] = {
441967,
},
["Ancient Swiftness"] = {
441968,
},
["Offensive: Earthbreaker"] = {
441970,
},
["Offensive: Fire Whirl"] = {
441971,
},
["Offensive: Holy Shield"] = {
441972,
},
["Offensive: Mana Sphere"] = {
441973,
},
["Offensive: Searing Axe"] = {
441974,
},
["Offensive: Slicing Winds"] = {
441975,
},
["Offensive: Star Bomb"] = {
441976,
},
["Ancient Hunger"] = {
441977,
1233463,
1233464,
1233466,
},
["Offensive: Toxic Smackerel"] = {
441978,
},
["Utility: Explosive Caltrops"] = {
441979,
},
["Utility: Fade to Shadow"] = {
441980,
},
["Ancient Maneuvers"] = {
441981,
},
["Utility: Faeform"] = {
441982,
},
["Utility: Hunter's Chains"] = {
441983,
},
["Utility: Quaking Leap"] = {
441984,
},
["Utility: Repel"] = {
441985,
},
["Utility: Snowdrift"] = {
441986,
},
["Ensemble: Mask of Lukou"] = {
441987,
},
["Ensemble: Mask of Kevo ya Siti"] = {
441988,
},
["[DNT] Drain Cosmetic Phase"] = {
441989,
},
["A Light in the Dark"] = {
441991,
},
["Laboratory Access"] = {
441992,
},
["Maintain Pheromone Aura [DNT]"] = {
441993,
},
["Utility: Steel Traps"] = {
441995,
},
["Utility: Windstorm"] = {
441996,
},
["[DNT] Combat Section 2!"] = {
442000,
},
["[DNT] Finish combat section 2"] = {
442035,
},
["Detect Illusion"] = {
442036,
},
["Woven Cocoon"] = {
442039,
442040,
442303,
442305,
442323,
},
["Unstable Concoction: Slumber"] = {
442044,
},
["Crush Illusions"] = {
442046,
444095,
},
["[DNT] Splash Visual"] = {
442051,
},
["Sundering Ironslash"] = {
442052,
},
["Item: Bottled Time"] = {
442057,
},
["Item: Barrel Roll"] = {
442070,
},
["Item: Chicken Coup"] = {
442071,
},
["Item: Gnomish Gravity Launcher"] = {
442072,
},
["Item: Goblin Glue Rockets"] = {
442073,
},
["Item: Keg Leg's Cannonade"] = {
442074,
},
["Item: Mechano-Hog"] = {
442075,
},
["Item: Parrot Snacks"] = {
442076,
},
["Order's Up!"] = {
442077,
442078,
},
["Order's Up"] = {
442079,
},
["Item: Rigged Chest"] = {
442080,
},
["Item: Smoke Bomb"] = {
442081,
},
["Item: Stormproof Sloop"] = {
442082,
},
["Item: Strange Snowman"] = {
442083,
},
["Item: The Ambush"] = {
442085,
},
["Spawn Ore Chunks"] = {
442086,
442087,
442088,
442089,
442090,
442091,
},
["Looted Shard"] = {
442093,
},
["Water Torrent"] = {
442095,
442098,
442100,
1272335,
1272336,
1280112,
1282742,
1291261,
},
["Unleash Life Essence"] = {
442105,
},
["[DNT] Summon Parrot"] = {
442109,
},
["Web Beam - Left Leg [DNT]"] = {
442110,
},
["Web Beam - Right Leg [DNT]"] = {
442112,
},
["[DNT] Summon Parrot - Only Summoner"] = {
442113,
},
["Shadow Kill"] = {
442114,
442115,
},
["Frothy"] = {
442117,
442122,
},
["Dig Too High"] = {
442118,
442165,
},
["[DNT] Awakening The Machine End/Teleport/Failstate"] = {
442120,
},
["Reporting In"] = {
442123,
},
["First Ascended Name Override [DNT]"] = {
442127,
},
["Unstable Concoction: Withering"] = {
442128,
},
["Unstable Concoction: Execute"] = {
442129,
},
["Unstable Concoction: Rejuvenate"] = {
442130,
},
["Unstable Concoction: Suffering"] = {
442131,
},
["Unstable Concoction: Indomitable"] = {
442132,
},
["Unstable Concoction: Ravenous"] = {
442133,
442202,
},
["Glowing Shard"] = {
442136,
},
["<DNT> Placeholder Text"] = {
442137,
472799,
473884,
1220652,
1223369,
1227871,
1235680,
1262285,
},
["Lightning Volley"] = {
442142,
442922,
442943,
450925,
451129,
458958,
458959,
},
["[RP]Void Ball"] = {
442143,
442151,
},
["Mycotic Infection"] = {
442146,
},
["<DNT> Send Event"] = {
442152,
},
["<DNT> Placeholder text"] = {
442160,
},
["Soft Light"] = {
442167,
},
["Dark Obscuration"] = {
442169,
},
["Honor Inert Earthen"] = {
442170,
},
["Elemental Extraction"] = {
442171,
},
["Light Blindness"] = {
442172,
442173,
},
["Sand Extraction"] = {
442174,
442181,
},
["Kelp Extraction"] = {
442175,
},
["Water Extraction"] = {
442176,
},
["Exorcise"] = {
442179,
},
["Sea Extraction"] = {
442182,
},
["Aquatic Extraction"] = {
442183,
},
["Threatened Skies"] = {
442187,
},
["[DNT]Cancel Husband Nerubian Summon"] = {
442195,
},
["Coast is Clear!"] = {
442196,
},
["Helping Klaskin"] = {
442198,
},
["Channel: Dark Water Magic to Target and cosmetic stun"] = {
442199,
},
["Summon Webslinger [DNT]"] = {
442200,
461340,
},
["Befouler's Syringe"] = {
442205,
},
["Reactive Webbing"] = {
442208,
442228,
442229,
442230,
442231,
442232,
442234,
},
["Silken Restraints"] = {
442210,
},
["[DNT] Player Mounts Shraubendre - 12"] = {
442220,
},
["Despairing Rebuke"] = {
442237,
},
["Draconic Banner of the Aspects"] = {
442240,
},
["Lighting Incense"] = {
442244,
1300835,
},
["Small Distraction - Credit"] = {
442245,
},
["Cascading Dread"] = {
442248,
442269,
442270,
442271,
},
["Call Webmage"] = {
442249,
},
["[DNT] Cosmetic Spawn State Emerge Freeze"] = {
442252,
},
["[DNT]Hailing Klaskin"] = {
442256,
},
["[DNT] Clothing Shifter"] = {
442258,
},
["[DNT]Cancel Hail Klaskin Root Aura"] = {
442260,
},
["Spawn Parasites"] = {
442261,
},
["Energy to 100"] = {
442262,
1311506,
},
["Mutation: Accelerated"] = {
442263,
458207,
},
["Despawn Me (DNT)"] = {
442265,
},
["Mineshroom Eruption"] = {
442266,
442273,
442279,
},
["Befouler's Bloodlust"] = {
442267,
},
["Befouled Blood"] = {
442268,
},
["Befouling Strike"] = {
442280,
},
["[DNT]Player Aura for Combat Tracking"] = {
442281,
},
["[DNT]Husband Aura for Combat Tracking"] = {
442282,
},
["[DNT]Cancel Combat Tracking Aura on Husband"] = {
442283,
},
["Corrupted Coating"] = {
442285,
},
["[DNT]Coast is Clear Kill Credit"] = {
442286,
},
["Ascended Flurry"] = {
442287,
},
["Test Weapon Sheathing"] = {
442288,
},
["Bloody End"] = {
442289,
},
["Art of the Glaive"] = {
442290,
444661,
444810,
},
["Reaver's Glaive"] = {
442294,
444686,
444764,
1283344,
},
["[DNT]Returned Husband Kill Credit Spell"] = {
442298,
},
["Despaired"] = {
442300,
},
["[DNT] Cosmetic Spell"] = {
442302,
},
["Web-Wrapped"] = {
442304,
442309,
},
["Scout Location"] = {
442307,
442311,
442313,
},
["Scout Umbral Bazaar"] = {
442308,
442310,
},
["Scout Twitching Gorge"] = {
442312,
},
["[DNT] Haimaz Flower Hat"] = {
442314,
},
["Conjured Rivers"] = {
442315,
455493,
1282440,
},
["[DNT] 11.0 Z1 - Max Level - Stormriders Assessed"] = {
442317,
},
["Just a Story"] = {
442318,
442322,
},
["[DNT] Healer Threat Reduction"] = {
442320,
},
["[DNT] Trigger Shraubendre"] = {
442325,
},
["Remembered Construct"] = {
442327,
},
["Refine Bismuth |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442328,
},
["Refine Bismuth |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442329,
},
["Refine Aqirite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442330,
},
["Refine Aqirite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442331,
},
["Refine Ironclaw Ore |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
442332,
},
["Refine Ironclaw Ore |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
442333,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 1 Egress - Teleport Version [DNT]"] = {
442335,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Pipe 2 Egress - Teleport Version [DNT]"] = {
442336,
},
["Remembered Spawn"] = {
442337,
},
["Launch Dragon Isles"] = {
442340,
},
["[DNT]Ping Guardian Klaskin to Despawn"] = {
442341,
},
["Launch Zaralek Caverns and Time Rift"] = {
442342,
},
["Launch Emerald Dream"] = {
442343,
},
["[DNT]Ping Snack Klaskin to Teleport"] = {
442344,
},
["[DNT] Hearing Whispers"] = {
442346,
},
["Firing the Cannon"] = {
442347,
},
["Dummy Interact with Point Anim"] = {
442349,
},
["[DNT]Cancel Maintain Aura Klaskin"] = {
442350,
},
["Gossip NPC Appearance - Noblegarden"] = {
442352,
},
["Gossip NPC Appearance - Love is in the Air [DNT]"] = {
442353,
},
["[DNT]Ping Husband and Wife to Clone for RP"] = {
442356,
},
["[DNT] Talk and Fly Delay"] = {
442357,
},
["Stonevault Mechsuit"] = {
442358,
},
["[DNT]Aura for Player to see Snack Husband"] = {
442359,
},
["[DNT]Cancel Snack Husband Aura"] = {
442360,
},
["Nearby Exit Random"] = {
442361,
},
["[DNT] Despawn Personal Clones"] = {
442365,
471708,
1265503,
1265946,
1278015,
},
["Summon Elmo Seedheart"] = {
442368,
442370,
},
["Lightning Bulwark"] = {
442371,
442379,
442380,
442402,
442403,
442404,
442405,
442406,
442407,
442409,
442410,
442411,
443239,
},
["Water - Cosmetic - 0d rotation"] = {
442374,
},
["Water - Cosmetic - 0d rotation - Red 1"] = {
442375,
},
["Water - Cosmetic - 0d rotation - Yellow 2"] = {
442376,
},
["Water - Cosmetic - 0d rotation - Blue 3"] = {
442377,
},
["<DNT> Choice"] = {
442383,
1261392,
1296066,
1301559,
1310051,
1310070,
},
["[DNT]Feign Death"] = {
442386,
},
["Star Glimmer Toss"] = {
442388,
},
["Star Glimmer"] = {
442389,
},
["<DNT> Delay Test"] = {
442394,
},
["Burrow Effect [DNT]"] = {
442398,
},
["Draconic Tome of Awakening"] = {
442401,
},
["Harbinger's Gift"] = {
442408,
},
["Utility: Lightning Bulwark"] = {
442413,
},
["Ironweave Lance"] = {
442418,
},
["Dark Hound"] = {
442419,
},
["[DNT] Player Tracker - Teammate In Storm"] = {
442420,
},
["Calm Down!"] = {
442427,
},
["Wildfire Wick"] = {
442429,
442801,
},
["Ingest Black Blood"] = {
442430,
442432,
442437,
446848,
449128,
450545,
453953,
466895,
},
["Winter Veil Cracker"] = {
442433,
},
["Storm Archon"] = {
442434,
442445,
442485,
442486,
442494,
442550,
442551,
442552,
442575,
442594,
442597,
442598,
442599,
442600,
442601,
442816,
442819,
442820,
442821,
442822,
442823,
442824,
442825,
442826,
442827,
442828,
442829,
442830,
442831,
442832,
442833,
442834,
442835,
442836,
442837,
442838,
442839,
442840,
442841,
442842,
442843,
442844,
442845,
442846,
442855,
442856,
442857,
442858,
442859,
442860,
442861,
442862,
442864,
442865,
442866,
442867,
442868,
442869,
},
["Glaive Flurry"] = {
442435,
},
["Box of Puntables"] = {
442444,
},
["Delve Companion"] = {
442446,
},
["KC: Helped Small [DNT]"] = {
442447,
},
["Grimweave Cage"] = {
442453,
442455,
442457,
442493,
450754,
},
["Silver Hand Stonehorn"] = {
442454,
},
["[DNT] Lightning Absorb"] = {
442458,
},
["Black Blood Power"] = {
442464,
},
["[DNT] Die Already"] = {
442467,
},
["[DNT] Summon Reward"] = {
442468,
457952,
457954,
458231,
458232,
458234,
458236,
458237,
458239,
458240,
458241,
458242,
},
["KC: Helped Large [DNT]"] = {
442481,
},
["Warding Threads"] = {
442489,
},
["Prying"] = {
442490,
},
["Incisive Blade"] = {
442492,
},
["[DNT]Trash RP Fear"] = {
442496,
},
["Keen Engagement"] = {
442497,
},
["Cruel [DNT]"] = {
442499,
442500,
},
["Woven Ironblast"] = {
442501,
442510,
},
["Warblade's Hunger"] = {
442502,
442503,
442507,
463765,
},
["Cleansing mossy earthen"] = {
442513,
},
["Asperity"] = {
442517,
453038,
},
["[DNT]Control Hulk"] = {
442520,
},
["Happy Hour"] = {
442525,
442542,
442545,
},
["Glimmering Illumination"] = {
442529,
},
["Burning Flame"] = {
442533,
442534,
},
["Grimweave Blast"] = {
442536,
},
["[DNT] Summon Sweets-smelling mole"] = {
442537,
},
["Cosmetic Piece"] = {
442538,
442554,
442555,
442556,
442557,
1248618,
1248634,
1248635,
1248654,
1248656,
1248778,
1281498,
1281505,
1281507,
1281508,
1306322,
1306324,
1306326,
1306331,
},
["[DNT] Batzvara - Terrace Randoms - START PING"] = {
442541,
},
["[DNT] Push Actionset"] = {
442547,
},
["Corrupt Shadows"] = {
442553,
},
["Glimmer Shimmer"] = {
442564,
},
["Gloom Chitin"] = {
442566,
},
["Stormcharged Leather"] = {
442567,
},
["Convo Launcher - Midpoint [DNT]"] = {
442568,
},
["Sunless Carapace"] = {
442569,
},
["Maintain Summon - Batzvara [DNT]"] = {
442570,
442571,
},
["Thunderous Hide"] = {
442572,
},
["[DNT] Time Boss Non Interactable"] = {
442576,
},
["Feign Death (Sitting + Weapon Out)"] = {
442588,
},
["Beeswax"] = {
442589,
},
["Storm Energy [DNT]"] = {
442590,
442591,
},
["Grimweave Unravel"] = {
442596,
},
["Regnant Seal"] = {
442602,
},
["Teleport and sound Only [DNT]"] = {
442610,
},
["Disregard"] = {
442611,
},
["Arouse Senses"] = {
442614,
},
["Revealing Pheromone"] = {
442618,
},
["Reaver's Mark"] = {
442624,
442679,
},
["Skilled Sharpener"] = {
442626,
1226060,
},
["Master Sharpener"] = {
442630,
1226061,
},
["Spewing Hemorrhage"] = {
442631,
442635,
442656,
442987,
445936,
454848,
464223,
},
["Skilled Carver"] = {
442637,
},
["Expert Carver"] = {
442639,
},
["Master Carver"] = {
442640,
},
["Swarming Surprise"] = {
442641,
442995,
},
["What's That?"] = {
442642,
442653,
},
["Specular Rainbowfish Lure"] = {
442644,
451523,
},
["Quiet River Bass Lure"] = {
442645,
451525,
},
["Dornish Pike Lure"] = {
442646,
451526,
},
["Arathor Hammerfish Lure"] = {
442647,
451527,
},
["Roaring Anglerseeker Lure"] = {
442648,
451528,
},
["Infusion: Crystal"] = {
442649,
},
["Infusion: Spores"] = {
442650,
},
["Infusion: Writhing"] = {
442651,
},
["Elusive Creature Lure"] = {
442652,
442680,
},
["Beast Lure Scent"] = {
442654,
442807,
},
["Supreme Beast Lure"] = {
442655,
460482,
},
["Delve Key Pickup Credit"] = {
442658,
},
["Restorative Web"] = {
442661,
442662,
},
["Queue for Tear Down This Wall!"] = {
442667,
442668,
},
["Queue for Stormsea Landing"] = {
442669,
},
["Queue for Assault on Shaol'mara"] = {
442670,
},
["Queue for Assault on Zeb'tula"] = {
442671,
},
["Queue for To the Skies!"] = {
442672,
442673,
},
["Queue for The Fall of Shan Bu"] = {
442674,
442675,
},
["Queue for Troves of the Thunder King"] = {
442676,
},
["Mole Target [DNT]"] = {
442677,
},
["Marker Guide [DNT]"] = {
442681,
},
["Crystalline Infusion"] = {
442682,
},
["Aldrachi Tactics"] = {
442683,
},
["Writhing Infusion"] = {
442684,
},
["Sporefused"] = {
442685,
},
["Thrill of the Fight"] = {
442686,
442688,
442695,
1227062,
},
["Xuen's Guidance"] = {
442687,
},
["Alleria Timeline [DNT]"] = {
442692,
},
["Colossal Spider Birth"] = {
442696,
442697,
},
["AlleriaRemovedVoidBubble [ DNT]"] = {
442698,
443187,
},
["Juicy Grub"] = {
442700,
},
["Vengeful Fire Spirit"] = {
442701,
443099,
443100,
443102,
},
["AlleriaVoid"] = {
442707,
},
["No Visitors!"] = {
442709,
},
["11.0 Z2 - Max Level - Ch 3 - Q11 - No Visitors Kick Back"] = {
442712,
},
["Q06 Cancel [DNT]"] = {
442713,
},
["Army Unto Oneself"] = {
442714,
},
["Queue for Finding the Secret Ingredient"] = {
442716,
},
["Queue for Noodle Time"] = {
442717,
},
["Fury of the Aldrachi"] = {
442718,
444806,
},
["Restore Balance"] = {
442719,
},
["Voracious Worm Birth"] = {
442721,
442722,
},
["Furnace Blast"] = {
442725,
469815,
},
["Blood Parasites Birth"] = {
442727,
442732,
442733,
442734,
442737,
463634,
},
["Blood Parasites"] = {
442728,
},
["[DNT] Cosmetic Dust Visual Attack No Target"] = {
442729,
},
["Incorruptible Spirit"] = {
442736,
442788,
},
["Egg Basket Wild"] = {
442741,
},
["Temple Training"] = {
442743,
},
["Power Snack!"] = {
442746,
442751,
},
["Niuzao's Protection"] = {
442747,
442749,
},
["Ensemble: Cardinal Educator's Knowledge"] = {
442753,
},
["Ensemble: Lilac Educator's Knowledge"] = {
442754,
},
["Ensemble: Leafy Educator's Knowledge"] = {
442755,
},
["Ensemble: Cobalt Educator's Knowledge"] = {
442756,
},
["Ensemble: Midnight Educator's Knowledge"] = {
442757,
},
["Ensemble: Sandy Quotidian Wear"] = {
442758,
},
["Ensemble: Maroon Quotidian Wear"] = {
442759,
},
["Ensemble: Earthy Quotidian Wear"] = {
442760,
},
["Ensemble: Umber Quotidian Wear"] = {
442761,
},
["Ensemble: Taupe Quotidian Wear"] = {
442762,
},
["Ensemble: Vermillion Patron's Elegance"] = {
442763,
},
["Ensemble: Royal Patron's Elegance"] = {
442764,
},
["Ensemble: Verdant Patron's Elegance"] = {
442765,
},
["Ensemble: Celestial Patron's Elegance"] = {
442766,
},
["Ensemble: Court Patron's Elegance"] = {
442767,
},
["Ensemble: Versatile Peddler's Trinkets"] = {
442768,
},
["Ensemble: Arcane Peddler's Trinkets"] = {
442769,
},
["Ensemble: Curious Peddler's Trinkets"] = {
442770,
},
["Ensemble: Peculiar Peddler's Trinkets"] = {
442771,
},
["Ensemble: Occult Peddler's Trinkets"] = {
442772,
},
["Ensemble: Toiler's Khaki Uniform"] = {
442773,
},
["Ensemble: Toiler's Ochre Uniform"] = {
442774,
},
["Ensemble: Toiler's Burgundy Uniform"] = {
442775,
},
["Ensemble: Toiler's Beige Uniform"] = {
442776,
},
["Ensemble: Toiler's Navy Uniform"] = {
442777,
},
["Ensemble: Formed Artisan's Talent"] = {
442778,
},
["Ensemble: Woven Artisan's Talent"] = {
442779,
},
["Ensemble: Cast Artisan's Talent"] = {
442780,
},
["Ensemble: Stained Artisan's Talent"] = {
442781,
},
["Ensemble: Sooty Artisan's Talent"] = {
442782,
},
["Ensemble: Saffron Cartographer's Orientation"] = {
442783,
},
["Ensemble: Oceanic Cartographer's Orientation"] = {
442784,
},
["Ensemble: Crimson Cartographer's Orientation"] = {
442785,
},
["Ensemble: Deep Cartographer's Orientation"] = {
442786,
},
["Ensemble: Mossy Cartographer's Orientation"] = {
442787,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 2. Hold"] = {
442791,
},
["Esteemed Earthen Emblem"] = {
442792,
443238,
},
["Sanguine Overflow"] = {
442795,
442799,
442802,
442810,
463067,
463071,
463096,
463295,
463318,
},
["[DNT] Summon Guidebian"] = {
442797,
},
["Quest Accept Timeline [DNT]"] = {
442798,
},
["11.0 Z2 - Ch 3 - Q11 - Boss - 1. Hold"] = {
442805,
},
["Wounded Quarry"] = {
442806,
442808,
474339,
},
["Offensive: Storm Archon"] = {
442809,
},
["[DNT] War Golems Awaken [WGA]"] = {
442815,
},
["August Dynasty"] = {
442818,
442850,
},
["Plant Crystalline Khaz Algar Seed"] = {
442854,
},
["Plant Irradiated Khaz Algar Seed"] = {
442888,
},
["Plant Sporefused Khaz Algar Seed"] = {
442889,
},
["[DNT] Ping Beast Captive"] = {
442899,
},
["Keep Ending Scene Active [DNT]"] = {
442907,
},
["[DNT] The Water Flows"] = {
442920,
},
["Teleport: Priory of the Sacred Flame"] = {
442923,
},
["Teleport: The Rookery"] = {
442925,
},
["Teleport: The Stonevault"] = {
442926,
},
["Teleport: City of Threads"] = {
442927,
},
["Teleport: Ara-Kara, City of Echoes"] = {
442929,
},
["Teleport: Darkflame Cleft"] = {
442930,
},
["Teleport: The Dawnbreaker"] = {
442931,
},
["Teleport: Cinderbrew Meadery"] = {
442932,
},
["Set Keystone Map: Priory of the Sacred Flame"] = {
442933,
},
["Set Keystone Map: The Rookery"] = {
442934,
},
["Set Keystone Map: The Stonevault"] = {
442935,
},
["Set Keystone Map: City of Threads"] = {
442936,
},
["11.0 Z2 - Max Level - Climax - PERSONAL - War Golem Awaken"] = {
442937,
},
["Set Keystone Map: Ara-Kara, City of Echoes"] = {
442938,
},
["Set Keystone Map: Darkflame Cleft"] = {
442939,
},
["Set Keystone Map: The Dawnbreaker"] = {
442940,
},
["Set Keystone Map: Cinderbrew Meadery"] = {
442941,
},
["[DNT] Robot Attack Conversation 04"] = {
442954,
},
["[DNT] Robot Attack Conversation 05"] = {
442955,
},
["[DNT] Robot Attack Conversation 06"] = {
442956,
},
["[DNT] Robot Attack Conversation 07"] = {
442957,
},
["[DNT] Robot Attack Conversation 08"] = {
442958,
},
["[DNT] Giant Robot Health Thresholds"] = {
442959,
},
["Patrol Torch"] = {
442962,
442963,
},
["[DNT] Ludwin VFX"] = {
442964,
},
["[DNT] Camera flash"] = {
442965,
1217569,
},
["[DNT] Fog 1"] = {
442966,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Lufsela Rename (RPS)"] = {
442967,
},
["[DNT] Bronze Channeling"] = {
442979,
},
["Weaver's Tutelage"] = {
442981,
},
["General's Phalanx"] = {
442982,
442999,
443026,
},
["Vizier's Savvy"] = {
442983,
},
["[DNT] Test Sound Honey Bolt"] = {
442985,
442991,
442993,
},
["Magical Mulch"] = {
442988,
443019,
1221179,
1223396,
},
["Imbued Mulch"] = {
442989,
443023,
1221180,
1223395,
},
["Empowered Mulch"] = {
442990,
443024,
1221181,
1223394,
},
["Unleashed Swarm"] = {
442994,
443063,
443064,
},
["Recall Memory"] = {
442997,
},
["Grimweave Burst"] = {
442998,
450675,
},
["Toxic Web Bolt"] = {
443001,
456868,
},
["Faerin Combat Name Override [DNT]"] = {
443008,
},
["Faerin Override Force Reaction (DNT)"] = {
443009,
},
["Chronostabilizing"] = {
443010,
443096,
1241269,
},
["Thread"] = {
443011,
},
["Spending Timelessness Together"] = {
443013,
443025,
},
["Burning Fungal Pod"] = {
443018,
},
["Ironweave Tornado"] = {
443027,
443036,
},
["Celestial Conduit"] = {
443028,
443038,
443039,
448380,
1248989,
1248992,
},
["Grasp From Beyond"] = {
443031,
443042,
443053,
443061,
},
["[DNT] Weaver - Level 1 Unlock"] = {
443033,
},
["(DNT) Kill Credit: Horde Banner Placed"] = {
443035,
},
["[DNT] Weaver Minus 1500"] = {
443045,
},
["Expert Overloader"] = {
443047,
449025,
1223016,
1225600,
},
["Scamper"] = {
443051,
},
["Warp Slam"] = {
443052,
},
["Predator Slam"] = {
443054,
443057,
},
["[DNT] Invisible"] = {
443055,
1266671,
1290623,
1314304,
},
["Jade Sanctuary"] = {
443059,
448508,
},
["Collecting Staff"] = {
443062,
},
["Punt Helper"] = {
443067,
},
["Spike Eruption"] = {
443068,
443071,
443081,
443089,
443090,
443091,
443092,
451329,
451330,
451331,
},
["Well of Flame"] = {
443069,
443075,
443080,
},
["Summon Helpers"] = {
443077,
443078,
},
["Courage of the White Tiger"] = {
443087,
443088,
443106,
457917,
460127,
},
["[DNT] End Q03/04 Conversation"] = {
443094,
},
["[DNT] Can Start Q03/04 Conversation"] = {
443095,
},
["Clam"] = {
443097,
},
["[DNT] Ausgazur - Wax Gossip - START PING"] = {
443098,
},
["Pull Golden Egg"] = {
443101,
443103,
443307,
},
["[DNT] Set Thread Count to Expected"] = {
443104,
},
["[DNT] Brewery Cosmetic RP - Feed Bees"] = {
443108,
},
["Radiant-Twisted Mycelium"] = {
443109,
},
["Ram Charge"] = {
443114,
443115,
443185,
},
["Moose Charge"] = {
443116,
443117,
443146,
},
["[DNT] Winter Veil Cracker - Push Loot"] = {
443121,
},
["Abyssal Gluttony"] = {
443124,
446067,
455162,
},
["Mad Queen's Mandate"] = {
443128,
},
["\"Defeat\" Prop"] = {
443129,
},
["No Keyflame"] = {
443131,
},
["[DNT] See Bonus Objective"] = {
443132,
},
["Auto-Gun"] = {
443133,
},
["Auto-Rocket"] = {
443134,
443135,
},
["[RP]Boss spawn"] = {
443136,
443257,
443261,
443262,
443266,
},
["Enshrouding Pulse"] = {
443138,
443151,
443156,
443172,
},
["Summon Rotten Helpers"] = {
443139,
443140,
443141,
},
["Summon Yeti"] = {
443142,
},
["Summon Tiny Snowman"] = {
443144,
443145,
},
["Summon Baby Greench"] = {
443148,
443149,
},
["[DNT] Remove Threat"] = {
443152,
},
["Unlock Rotten Helper"] = {
443153,
},
["[DNT] Player Appearance Aura - Force Worgen Form"] = {
443155,
},
["Silken Thread"] = {
443159,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Kill Increment"] = {
443160,
},
["Unlock Globe Yeti"] = {
443161,
},
["Unlock Tiny Snowman"] = {
443164,
},
["Unlock Baby Greench"] = {
443165,
},
["Dispel Form"] = {
443166,
},
["Disengage Thread"] = {
443167,
},
["Dark Devour"] = {
443170,
443171,
443175,
},
["Grant Kill Credit: Fog sample collected - ANY [DNT]"] = {
443173,
},
["[UNUSED] Viscous Darkness"] = {
443174,
},
["Desecrating Blades"] = {
443179,
443181,
443182,
},
["(DNT) Kill Credit: Horde Decorations Placed"] = {
443180,
},
["Head Back"] = {
443183,
},
["SMAAAAASH! (Creature) [DNT]"] = {
443186,
},
["Pheromones Revealed"] = {
443190,
444905,
},
["Anub'zekt Insect RP [DNT]"] = {
443191,
},
["Crimson Rain"] = {
443203,
443305,
459953,
459955,
459956,
459969,
},
["Adjusting Gear"] = {
443219,
},
["Wake of Corruption"] = {
443222,
},
["Hail the Flame!"] = {
443231,
},
["Gelatinous Unguent"] = {
443241,
443269,
443310,
},
["Roiling Elixir"] = {
443242,
443268,
443271,
},
["Malodorous Philter"] = {
443243,
443270,
},
["Vulnerable Membrane"] = {
443245,
443258,
443298,
443304,
446003,
446016,
},
["Defiled Strikes"] = {
443246,
443247,
},
["Prepare and Port"] = {
443249,
443250,
443251,
443252,
445903,
454035,
454036,
454038,
454039,
454520,
},
["Flight of the Red Crane"] = {
443255,
443263,
443272,
443611,
443614,
457459,
},
["Titan's Gift"] = {
443264,
},
["[DND] Neutral Firework"] = {
443267,
},
["Lost Grip"] = {
443277,
443306,
452994,
},
["Summon Dander"] = {
443280,
443281,
},
["[DNT] Ping POI blob bunny"] = {
443283,
1224483,
},
["Shadow Arrows"] = {
443284,
443285,
443286,
443288,
},
["Umbral Slam"] = {
443292,
},
["Heart of the Jade Serpent"] = {
443294,
443421,
443424,
443506,
443616,
456368,
1238904,
},
["Sleeprunning"] = {
443301,
457026,
},
["Skardyn Jump [DNT]"] = {
443313,
454664,
},
["Hazard to Climbers"] = {
443314,
443477,
},
["[DNT] Timerunning - Set Bind to Hub 1"] = {
443317,
},
["[DNT] Tell Seagulls to Move"] = {
443318,
},
["SMAAAAASH! (Quest Object) [DNT]"] = {
443319,
},
["[DNT] Tell Seagulls to Disembark"] = {
443321,
},
["[DNT] Tell Seagulls to Board"] = {
443322,
},
["SMAAAAASH! (Helpful Spell-Giving Object) [DNT]"] = {
443323,
},
["Airship Munitions"] = {
443326,
},
["Throw Munitions"] = {
443327,
},
["[DNT] Cancel Sleep"] = {
443332,
},
["Teleport Outside (DNT)"] = {
443335,
},
["Charged Stormrook Plume"] = {
443337,
448892,
460469,
},
["[DNT]Trash RP Sleep"] = {
443339,
},
["Skardyn Swarm - Jump Charge Land"] = {
443341,
},
["Wind Elemental Costume"] = {
443343,
},
["Dark Shade"] = {
443346,
443352,
443362,
},
["Map Icon Debug"] = {
443349,
},
["Place Fog Collector"] = {
443370,
},
["[RP]Trash RP Stun"] = {
443372,
},
["Faerin Vertex Alpha 0 [DNT]"] = {
443373,
},
["Learn Transmog: Plunderlord Tabard"] = {
443375,
},
["Learn Transmog: Plunderlord Eyepatch"] = {
443376,
},
["[DNT]Trash RP Cocoon"] = {
443377,
},
["Sigil of Algari Concordance"] = {
443378,
452310,
452318,
452325,
452457,
452459,
452496,
452498,
},
["[DNT] Fog Collector summon"] = {
443379,
},
["Entropic Skardyn Core"] = {
443380,
449259,
449267,
},
["Cinderbrew Stein"] = {
443381,
446648,
446866,
450493,
450502,
450610,
},
["Fateweaved Needle"] = {
443384,
},
["Gloom Splatter"] = {
443386,
443390,
443391,
443396,
},
["Ravenous Honey Buzzer"] = {
443387,
448903,
448904,
448909,
450038,
456830,
469579,
},
["Locus of Power"] = {
443389,
443408,
443410,
443413,
443417,
443426,
1316427,
1316430,
1316431,
},
["Synergistic Brewterializer"] = {
443393,
449376,
449381,
449490,
},
["Septic Bile"] = {
443398,
443402,
443777,
},
["Dark Tower RTC"] = {
443400,
443406,
471096,
},
["Skarmorak Shard"] = {
443407,
443409,
449799,
},
["Gear-A-Rang Launcher"] = {
443411,
449842,
},
["Scrapsinger's Symphony"] = {
443414,
450002,
},
["High Speaker's Accretion"] = {
443415,
450921,
450922,
451247,
462035,
},
["Elemental Reverb"] = {
443418,
},
["Carrying Web Spool"] = {
443419,
},
["Ancient Fellowship"] = {
443423,
},
["Spiritwalker's Momentum"] = {
443425,
},
["Silk Binding"] = {
443430,
443431,
443432,
},
["Twist Thoughts"] = {
443433,
443434,
443435,
},
["Energizing Strikes"] = {
443439,
443440,
},
["Earthen Communion"] = {
443441,
},
["Routine Communication"] = {
443445,
},
["Final Calling"] = {
443446,
},
["Maelstrom Supremacy"] = {
443447,
},
["Primordial Capacity"] = {
443448,
},
["Latent Wisdom"] = {
443449,
},
["Offering from Beyond"] = {
443451,
},
["Ancestral Swiftness"] = {
443454,
448861,
448866,
},
["Prayer of Purged Anger"] = {
443455,
},
["Prayer of Purged Pride"] = {
443456,
},
["Prayer of Purged Hatred"] = {
443457,
},
["Copter Highlight"] = {
443466,
},
["[DNT] Oil well go dark"] = {
443470,
},
["flag quest test"] = {
443474,
},
["[DNT] Korgran CDI change"] = {
443476,
},
["Permanent Feign Death (Blood Pool + arrows)"] = {
443479,
},
["Slow Suicide"] = {
443480,
443481,
},
["Prayer of Purged Violence"] = {
443483,
},
["[DNT] Summon - South"] = {
443484,
},
["[DNT] Maintain Summons - South"] = {
443485,
},
["Cycle of Death"] = {
443488,
1290864,
},
["[DNT] Safety Teleport"] = {
443489,
},
["[DNT] Q01 - Accept Cover Spell"] = {
443490,
},
["Crystalline Eruption"] = {
443494,
},
["[DNT] Giant Robot Calls Sundraskeld"] = {
443496,
},
["Set Keystone Map: Grim Batol"] = {
443501,
},
["[DNT] Beehive Stalker Aura"] = {
443504,
},
["[DNT] Beehive"] = {
443505,
448243,
448254,
},
["Raging Waters"] = {
443508,
},
["Flameflowe 7000"] = {
443512,
},
["Flameflow 7000"] = {
443513,
443514,
},
["[DNT] Mount Up on Supercharged Rook - North"] = {
443517,
},
["[DNT] Giant Robot Calls Austraskeld"] = {
443521,
},
["[DNT] Giant Robot Calls Nurdraskeld"] = {
443522,
},
["Candle Conductor's Whistle"] = {
443525,
450416,
450458,
450459,
450460,
},
["Carved Blazikon Wax"] = {
443527,
},
["Burin of the Candle King"] = {
443529,
451808,
451856,
462044,
},
["Remnant of Darkness"] = {
443530,
451602,
},
["Bolstering Light"] = {
443531,
},
["Tome of Light's Devotion"] = {
443533,
443535,
450674,
},
["Bursting Lightshard"] = {
443536,
450916,
450930,
},
["Void Pactstone"] = {
443537,
450962,
},
["Empowering Crystal of Anub'ikkaj"] = {
443538,
},
["Mereldar's Toll"] = {
443539,
450551,
450561,
450641,
},
["Ara-Kara Sacbrood"] = {
443541,
},
["[DNT] Summon - East"] = {
443542,
},
["[DNT] Maintain Summons - East"] = {
443543,
},
["Refracting Aggression Module"] = {
443544,
451779,
},
["Ceaseless Swarmgland"] = {
443545,
},
["[DNT] Summon - North"] = {
443547,
},
["[DNT] Maintain Summons - North"] = {
443548,
},
["Harvester's Edict"] = {
443549,
451055,
451991,
},
["Oppressive Oration"] = {
443552,
451015,
},
["Moose Charge Knockback"] = {
443553,
},
["Twin Fang Instruments"] = {
443556,
450044,
450157,
450204,
},
["Viscous Coaglam"] = {
443557,
},
["Coagulated Membrane"] = {
443558,
},
["Cirral Concoctory"] = {
443559,
452368,
452371,
},
["Carrying Suspicious Syringe"] = {
443561,
},
["Carrying Sewing Shear"] = {
443562,
},
["Releasing Rustmites"] = {
443563,
},
["Painful Death"] = {
443564,
},
["Chi-Ji's Swiftness"] = {
443566,
443569,
},
["Stonebound Lantern"] = {
443570,
453265,
},
["Inner Compass"] = {
443571,
},
["Crane Stance"] = {
443572,
},
["Ox Stance"] = {
443574,
455068,
455071,
},
["Tiger Stance"] = {
443575,
},
["Serpent Stance"] = {
443576,
},
["Weaving Fate"] = {
443578,
443579,
443580,
443581,
443582,
454360,
454363,
454398,
454399,
454400,
454401,
},
["Pouring Toxin"] = {
443583,
},
["Fated Pain"] = {
443585,
},
["Unity Within"] = {
443589,
443591,
443592,
},
["Setting Fire"] = {
443594,
},
["Water Elemental Costume"] = {
443597,
},
["Uncontrollable Rage"] = {
443598,
},
["Throw Paralytic Draught"] = {
443599,
443600,
443601,
},
["Swimmer Aura [DNT]"] = {
443607,
},
["[DNT] Ping Celle"] = {
443610,
},
["Gruesome Disgorge"] = {
443612,
444363,
459801,
463968,
},
["Dornogal Portal Cosmetic [DNT]"] = {
443618,
},
["Military Grunt Costume"] = {
443619,
461974,
},
["Dornogal Civilian Costume"] = {
443624,
461975,
},
["Yu'lon's Knowledge"] = {
443625,
},
["Healing Impact"] = {
443628,
},
["Shielded Impact"] = {
443629,
},
["[DNT] Fog Collector Override Aura"] = {
443633,
},
["Recently Greeted"] = {
443642,
},
["Titanic Flak"] = {
443644,
444899,
},
["Titanic Flak - Start"] = {
443645,
},
["[DNT] Giant Robot Cosmetic Cannon"] = {
443648,
},
["[DNT] Homing Missile Aura"] = {
443651,
},
["[DNT] Shield"] = {
443652,
1253693,
},
["Charming Courier"] = {
443660,
},
["Nerubian Fervor"] = {
443661,
},
["Infested Gloomburst"] = {
443667,
443718,
},
["Brilliant Victory"] = {
443669,
443671,
},
["[DNT] Weaver - Level 2 Unlock"] = {
443674,
},
["[DNT] Weaver - Level 3 Unlock"] = {
443675,
},
["[DNT] Weaver - Level 4 Unlock"] = {
443676,
},
["[DNT] General - Level 1 Unlock"] = {
443677,
},
["[DNT] General - Level 2 Unlock"] = {
443679,
},
["[DNT] General - Level 3 Unlock"] = {
443680,
},
["[DNT] General - Level 4 Unlock"] = {
443681,
},
["[DNT] Vizier - Level 1 Unlock"] = {
443682,
},
["[DNT] Vizier - Level 2 Unlock"] = {
443683,
},
["[DNT] Vizier - Level 3 Unlock"] = {
443684,
},
["[DNT] Vizier - Level 4 Unlock"] = {
443686,
},
["Dragonblight - Sseratus Scenario Aura"] = {
443687,
},
["Holy Candle"] = {
443688,
},
["Toxic Victory"] = {
443689,
443711,
},
["Spelunker's Leather Jerkin"] = {
443695,
},
["Spelunker's Leather Footpads"] = {
443696,
},
["Spelunker's Practiced Mitts"] = {
443697,
},
["Spelunker's Practiced Hat"] = {
443698,
},
["Spelunker's Practiced Britches"] = {
443699,
},
["Spelunker's Practiced Shoulders"] = {
443700,
},
["Spelunker's Practiced Sash"] = {
443701,
},
["Spelunker's Leather Bands"] = {
443702,
},
["Tracker's Chitin Hauberk"] = {
443703,
},
["Tracker's Chitin Galoshes"] = {
443704,
},
["Tracker's Toughened Handguards"] = {
443705,
},
["Tracker's Toughened Headgear"] = {
443706,
},
["Tracker's Toughened Links"] = {
443707,
},
["Tracker's Toughened Shoulderguards"] = {
443708,
},
["Tracker's Toughened Girdle"] = {
443709,
},
["Tracker's Chitin Cuffs"] = {
443710,
},
["Glamrok Pet Unlock <DNT>"] = {
443712,
},
["Title Unlock <DNT>"] = {
443713,
},
["Pepe Unlock <DNT>"] = {
443714,
},
["Toy Unlock <DNT>"] = {
443715,
},
["Quest Unlock <DNT>"] = {
443716,
},
["Gloom Hatchling"] = {
443720,
443723,
443726,
443728,
443733,
464936,
},
["Fog Beast Tracker"] = {
443721,
},
["Frost Splinter"] = {
443722,
},
["Secret Treasure"] = {
443732,
},
["Unifying Ember"] = {
443735,
447303,
},
["Spark of Beledar"] = {
443736,
446224,
446234,
},
["Ritual Flame"] = {
443737,
1218411,
1218431,
},
["11.0 Carry Crate - Arathi"] = {
443738,
},
["Splintering Sorcery"] = {
443739,
},
["Protection of Sseratus"] = {
443741,
443746,
},
["[DNT] Play Fight"] = {
443744,
},
["Ping Stormguard Death [DNT]"] = {
443756,
},
["On Quest Accept - Urtago to Outpost"] = {
443757,
},
["Deepening Darkness"] = {
443760,
446743,
446753,
446836,
},
["Adrenal Surge"] = {
443762,
446108,
455571,
},
["Arcane Splinter"] = {
443763,
},
["Embrace of the Cinderbee"] = {
443764,
451698,
451699,
451980,
451983,
},
["[DNT] Scorpion Boss Summon"] = {
443765,
},
["Glow Visual [DNT]"] = {
443767,
},
["Gundargaz Civilian Costume"] = {
443769,
461972,
},
["Windweaver"] = {
443770,
443771,
443787,
},
["Fury of the Stormrook"] = {
443773,
449440,
449441,
},
["Splinterstorm"] = {
443783,
1247908,
},
["Collecting Blessing"] = {
443791,
},
["Unfinished"] = {
443792,
},
["Console Malfunction"] = {
443799,
443800,
443802,
},
["[DNT] Summon Niffen"] = {
443805,
},
["Memory Zap"] = {
443810,
443811,
445955,
445957,
},
["Freya's Nourishment"] = {
443814,
460657,
},
["[DNT] 11.0 Z1 - Ultra Rare Robot Attack - On Quest (RPS)"] = {
443815,
},
["[DNT] Cosmetic - Sleeping Giants"] = {
443817,
443821,
},
["[DNT] Giant Robot Fight Aura Removals"] = {
443818,
470512,
},
["[DNT] ARTC - ALW"] = {
443820,
},
["[DNT] Kill Credit Sheep"] = {
443822,
},
["Fueling"] = {
443823,
456429,
456430,
},
["Swallowing Darkness"] = {
443831,
443833,
443842,
445980,
451409,
451411,
451412,
},
["Aphotic Communion"] = {
443832,
445138,
449986,
450020,
450051,
450054,
450072,
450073,
450166,
450174,
461078,
461218,
},
["Blazing Storms"] = {
443835,
},
["Desolate Surge"] = {
443839,
443840,
443841,
},
["Reuse [DNT] - DJT"] = {
443843,
},
["Air Purifier Disperse"] = {
443844,
},
["Gleaming [DNT]"] = {
443845,
},
["Suffocating Fumes"] = {
443850,
443851,
443852,
},
["Recently Nourished"] = {
443857,
},
["Dragonblight - Purge Corpses - Scenario Aura [DNT]"] = {
443859,
},
["Purified Air"] = {
443860,
443862,
1217812,
},
["Carrying Fire Motes"] = {
443865,
},
["Throw Fuel"] = {
443867,
},
["Create Totem"] = {
443874,
443875,
1217842,
1217860,
},
["What hit me?!"] = {
443876,
},
["[DNT] Remove Giant Auras"] = {
443883,
443884,
443885,
},
["Abyssal Infusion"] = {
443888,
443891,
443896,
443903,
443905,
443906,
443907,
444011,
444297,
445941,
454037,
454040,
456811,
456812,
456815,
463936,
},
["[DNT] Slow"] = {
443890,
},
["[DNT] Death Board Conversation"] = {
443894,
},
["Portalkeeper Visual [DNT]"] = {
443904,
1218711,
1238025,
},
["[DNT] Cover Spell Nourishment"] = {
443912,
},
["Metal Splinters"] = {
443913,
},
["Abyssal Conduit"] = {
443915,
443919,
444306,
444309,
444310,
444356,
444429,
444456,
444460,
444495,
444690,
450850,
454028,
463667,
465007,
471319,
},
["Ironweave Garrote"] = {
443924,
443926,
},
["[DNT] Disable Player Auto Attack"] = {
443927,
},
["[DNT] Player Idle Anim Replacement"] = {
443928,
},
["Seeking Scarabs"] = {
443929,
443943,
450364,
450365,
},
["[DNT] Deviate Fish Scenario Marker"] = {
443932,
},
["Spirit Transform [DNT]"] = {
443946,
443989,
444003,
444012,
},
["Spirit Visual [DNT]"] = {
443947,
},
["Rook Feather Wristwraps"] = {
443949,
},
["Roiling Thunderstrike Talons"] = {
443950,
},
["Weathered Stormfront Vest"] = {
443951,
},
["Soul Burst [DNT]"] = {
443955,
},
["Busy Bee's Buckle"] = {
443958,
},
["Reinforced Setae Flyers"] = {
443960,
},
["Smoldering Pollen Hauberk"] = {
443961,
},
["Holy Brigade"] = {
443962,
443963,
443965,
450909,
450964,
},
["Guardians: Baron (DNT)"] = {
443966,
},
["[DNT] Deviate Fish Buff Randomizer"] = {
443967,
444025,
},
["Guardians"] = {
443968,
443974,
},
["Fog Tracer"] = {
443970,
},
["Bloodchill Toxin"] = {
443978,
443981,
445974,
},
["Honey Gorged"] = {
443983,
},
["Arcane Envelope"] = {
443985,
},
["Summon: Disc [DNT]"] = {
443987,
},
["Gossamer Weave"] = {
443998,
444000,
444029,
444030,
},
["[DNT] Talk To Me"] = {
444004,
1215607,
1224470,
1261314,
1265796,
1273012,
1280619,
},
["Rider's Champion"] = {
444005,
},
["Teleport to Hillside [DNT]"] = {
444006,
},
["Teleport to HIllside (2s Delay) [DNT]"] = {
444007,
},
["On a Paler Horse"] = {
444008,
444932,
444936,
445163,
448936,
455044,
},
["Death Charge"] = {
444010,
444347,
461461,
},
["[DNT] Normal Phase"] = {
444013,
444014,
},
["Chest Blocker [DNT]"] = {
444015,
},
["Administering Antiparalytic Serum"] = {
444021,
451574,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - South"] = {
444026,
},
["Cloud Farming"] = {
444027,
},
["[DNT] Cloud Farming Credit"] = {
444028,
},
["Wicked Flame"] = {
444031,
},
["[DNT] Aggro Puppets"] = {
444032,
},
["Whitemane's Famine"] = {
444033,
},
["Hungering Thirst"] = {
444037,
},
["Apocalypse Now"] = {
444040,
444244,
},
["Mograine's Might"] = {
444047,
444505,
},
["Nazgrim's Conquest"] = {
444052,
},
["Kill Credit: Drills Powered [DNT]"] = {
444053,
},
["[DNT] Shadowy Fog Beast"] = {
444058,
449478,
},
["[DNT] Giant Robot Fight Accessibility Aura Removals"] = {
444060,
},
["Wave Goodbye"] = {
444061,
444062,
},
["Despawn Shadeling [DNT]"] = {
444064,
},
["[DNT]Fireworks Celebration"] = {
444065,
},
["Void Reaper's Contract"] = {
444067,
448621,
448643,
},
["Vambraces of Deepening Darkness"] = {
444068,
},
["Fury of the Horsemen"] = {
444069,
},
["Adrenal Surge Clasp"] = {
444070,
},
["Waders of the Unifying Flame"] = {
444071,
},
["Sanctified Torchbearer's Grips"] = {
444073,
},
["Horsemen's Aid"] = {
444074,
},
["Carapace-Backed Hide"] = {
444075,
},
["Crystalfused Hide"] = {
444076,
},
["Writhing Hide"] = {
444077,
},
["Sporecoated Hide"] = {
444078,
},
["Leyfused Hide"] = {
444079,
},
["[DNT] King Mosh Scenario Marker"] = {
444080,
},
["Pact of the Apocalypse"] = {
444083,
444726,
453773,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - East"] = {
444084,
},
["Chitin Armor Banding"] = {
444086,
},
["Storm-Touched Weapon Wrap"] = {
444087,
},
["Dragonblight - Rescue Tadpoles - Scenario Aura [DNT]"] = {
444092,
},
["[DNT] 11.0 Z1 - WQ - Giant Robot Fight - Teleport to Start - North"] = {
444093,
},
["Caustic Hail"] = {
444094,
456762,
456841,
456853,
},
["Trollbane's Icy Fury"] = {
444097,
444834,
},
["Mawsworn Menace"] = {
444099,
},
["Fungal Takeover"] = {
444100,
},
["Stormbound Armor Kit"] = {
444102,
},
["Defender's Armor Kit"] = {
444103,
},
["Dual Layered Armor Kit"] = {
444104,
},
["Apothecary's Cap"] = {
444105,
},
["Nerubian Alchemist's Hat"] = {
444106,
},
["Steelsmith's Apron"] = {
444107,
},
["Earthen Forgemaster's Apron"] = {
444108,
},
["Scrapsmith's Gloves"] = {
444110,
},
["Charged Scrapmaster's Gauntlets"] = {
444111,
},
["Gardener's Basket"] = {
444112,
},
["Stonebound Herbalist's Pack"] = {
444113,
},
["Gemcutter's Apron"] = {
444114,
},
["Earthen Jeweler's Cover"] = {
444115,
},
["Hideshaper's Cover"] = {
444116,
},
["Arathi Leatherworker's Smock"] = {
444117,
},
["Hideseeker's Pack"] = {
444118,
},
["Deep Tracker's Pack"] = {
444119,
},
["Hideseeker's Hat"] = {
444120,
},
["Deep Tracker's Cap"] = {
444121,
},
["Thunderous Drums"] = {
444122,
444257,
},
["[DNT] Summon Guardian: Noli Marlen"] = {
444125,
444126,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
