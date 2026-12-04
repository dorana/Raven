local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Tireless Spirit"] = {
444128,
444136,
444137,
455126,
},
["[DNT] Fog Tracer Override Aura"] = {
444129,
},
["Water Heal [DNT]"] = {
444130,
444133,
},
["Void Reaper's Warp Blade"] = {
444135,
},
["[DNT] King Gordok Scenario Marker"] = {
444138,
},
["Race Times: Dornogal Drift"] = {
444141,
},
["Race Times: Storm's Watch Survey"] = {
444142,
},
["Race Times: Basin Bypass"] = {
444143,
},
["Race Times: The Wold Ways"] = {
444144,
},
["Uncontrolled Detonation"] = {
444145,
444173,
444175,
},
["Race Times: Thunderhead Trail"] = {
444146,
},
["Race Times: Orecreg's Doglegs"] = {
444147,
},
["Race Times: Earthenworks Weave"] = {
444148,
},
["Race Times: Ringing Deeps Ramble"] = {
444149,
},
["Race Times: Chittering Concourse"] = {
444150,
},
["Race Times: Cataract River Cruise"] = {
444151,
},
["Race Times: Taelloch Twist"] = {
444152,
},
["Blightstorm"] = {
444153,
444160,
444172,
444174,
444177,
444180,
},
["Race Times: Opportunity Point Amble"] = {
444154,
},
["Race Times: Dunelle's Detour"] = {
444155,
},
["Race Times: Tenir's Traversal"] = {
444156,
},
["Race Times: Light's Redoubt Descent"] = {
444157,
},
["Race Times: Stillstone Slalom"] = {
444158,
},
["Race Times: Mereldar Meander"] = {
444159,
},
["Race Times: Velhan's Venture"] = {
444161,
},
["Race Times: City of Threads Twist"] = {
444162,
},
["Race Times: Maddening Deep Dip"] = {
444163,
},
["Race Times: The Weaver's Wing"] = {
444164,
},
["Ky'veza's Cruel Implements"] = {
444166,
},
["Race Times: Rak-Ahat Rush"] = {
444167,
},
["Race Times: Pit Plunge"] = {
444168,
},
["Race Times: Siegehold Scuttle"] = {
444169,
},
["Voracious Stagshell Spawn"] = {
444170,
444179,
},
["Traveling Flame"] = {
444176,
},
["Khaz Algar Milling"] = {
444181,
},
["Algari Treatise on Herbalism"] = {
444182,
},
["Algari Treatise on Mining"] = {
444183,
},
["Algari Treatise on Blacksmithing"] = {
444184,
},
["Algari Treatise on Leatherworking"] = {
444185,
},
["Algari Treatise on Tailoring"] = {
444186,
},
["Algari Treatise on Alchemy"] = {
444187,
},
["Algari Treatise on Enchanting"] = {
444188,
},
["Algari Treatise on Jewelcrafting"] = {
444189,
},
["Codified Greenwood"] = {
444190,
},
["Boundless Cipher"] = {
444191,
},
["Darkmoon Sigil: Ascension"] = {
444192,
},
["Darkmoon Sigil: Radiance"] = {
444193,
},
["Darkmoon Sigil: Symbiosis"] = {
444194,
},
["Darkmoon Sigil: Vivacity"] = {
444195,
},
["Inquisitor's Torch"] = {
444196,
},
["Vagabond's Torch"] = {
444197,
},
["Vagabond's Careful Crutch"] = {
444198,
},
["Vagabond's Bounding Baton"] = {
444199,
},
["Inquisitor's Crutch"] = {
444200,
},
["Inquisitor's Baton"] = {
444201,
},
["Vantus Rune: Nerub-ar Palace"] = {
444203,
457609,
458642,
458667,
458668,
458674,
458694,
},
["Lightweight Scribe's Quill"] = {
444204,
},
["Silver Tongue's Quill"] = {
444205,
},
["Hasty Alchemist's Mixing Rod"] = {
444206,
},
["Patient Alchemist's Mixing Rod"] = {
444207,
},
["Burnt Rolling Pin"] = {
444208,
},
["Inscribed Rolling Pin"] = {
444209,
},
["Algari Missive of the Aurora"] = {
444210,
},
["Algari Missive of the Feverflare"] = {
444211,
},
["Algari Missive of the Fireflash"] = {
444212,
},
["Algari Missive of the Harmonious"] = {
444213,
},
["Algari Missive of the Peerless"] = {
444214,
},
["Algari Missive of the Quickblade"] = {
444215,
},
["Contract: Assembly of the Deeps"] = {
444217,
454934,
454935,
454936,
},
["Contract: Hallowfall Arathi"] = {
444218,
454937,
454938,
454939,
},
["Contract: The Severed Threads"] = {
444219,
454940,
454941,
454942,
},
["Contract: Council of Dornogal"] = {
444220,
454931,
454932,
454933,
},
["Shadow Ink"] = {
444221,
},
["Apricate Ink"] = {
444222,
},
["Algari Treatise on Engineering"] = {
444223,
},
["Transcribe: Ascension"] = {
444224,
},
["Transcribe: Vivacity"] = {
444225,
},
["Transcribe: Symbiosis"] = {
444226,
},
["Transcribe: Radiance"] = {
444227,
},
["Algari Missive of Ingenuity"] = {
444229,
},
["Algari Missive of Resourcefulness"] = {
444230,
},
["Algari Missive of Multicraft"] = {
444231,
},
["Algari Missive of Crafting Speed"] = {
444232,
},
["Algari Missive of Finesse"] = {
444233,
},
["Algari Missive of Perception"] = {
444234,
},
["Algari Missive of Deftness"] = {
444235,
},
["Algari Treatise on Skinning"] = {
444236,
},
["[DNT] Gahz'rilla Scenario Marker"] = {
444237,
},
["Ingredient A Visuals"] = {
444239,
1246523,
},
["Ingredient B Visuals"] = {
444240,
1246525,
},
["Ingredient C Visuals"] = {
444241,
1246526,
},
["Splintering Orbs"] = {
444256,
},
["Foul Behemoth's Chelicera"] = {
444258,
},
["[DNT] Spider Eyes Scenario Marker"] = {
444262,
},
["Digestive Venom"] = {
444264,
},
["Bronzebeard Family Compass"] = {
444265,
444266,
444312,
},
["[DNT] Desk Jump"] = {
444267,
444268,
},
["Azeroth's Voice"] = {
444270,
},
["Creeping Coagulum"] = {
444271,
444282,
},
["Ping: First fog trace hit [DNT]"] = {
444272,
},
["Lamplighter Firearm"] = {
444274,
444277,
},
["Gruesome Syringe"] = {
444276,
452839,
},
["[DNT] Spider Eyes Credit Normal"] = {
444279,
444300,
},
["Kobold Carry Scrap [DNT]"] = {
444281,
},
["Bot Teleport"] = {
444283,
463322,
},
["Archiving Memories"] = {
444287,
},
["Web Dart"] = {
444288,
},
["Swarmlord's Authority"] = {
444292,
},
["PushActionset Spawn Kobold Scrounger [DNT]"] = {
444295,
},
["Offers Sargerite [DNT]"] = {
444299,
},
["Strand Dismount"] = {
444305,
},
["Frosted Vial"] = {
444308,
},
["Pheromone Vial"] = {
444311,
},
["[DNT] Cancel Beckon Conversation + Despawn Clones + Send Event"] = {
444315,
},
["Demotivated"] = {
444317,
},
["[DNT] Rummaging"] = {
444320,
},
["[DNT] Become Active"] = {
444321,
},
["Lifecinders"] = {
444322,
444323,
},
["Stormheart"] = {
444324,
444325,
444326,
444411,
},
["Nerubian Venom"] = {
444330,
444331,
},
["[DNT] Cloud Farming Time"] = {
444334,
},
["[DNT] Check for Mount"] = {
444335,
},
["Algari Competitor's Medallion"] = {
444336,
},
["Algari Competitor's Insignia of Alacrity"] = {
444337,
},
["Algari Competitor's Emblem"] = {
444338,
},
["[DNT] Spawn Shadeling Event"] = {
444339,
},
["[DNT] Summon Shadeling Periodic Aura"] = {
444340,
},
["[DNT] Spider Eyes Credit Large"] = {
444342,
444343,
},
["[DNT] Spider Eyes Credit Small"] = {
444344,
444345,
},
["Detonate Fuel Crystals"] = {
444348,
},
["On Death Proc"] = {
444350,
},
["Need Sparks of War [DNT]"] = {
444352,
1305834,
},
["Spark of War"] = {
444353,
1305835,
},
["(DNT) Zen Pilgrimage"] = {
444357,
},
["Light of the Prophet"] = {
444358,
444361,
},
["[DNT] Unkillable"] = {
444359,
},
["Strength of the Krokul"] = {
444360,
444362,
},
["[DNT] Apply Volatile Fuel Periodic"] = {
444365,
},
["(DNT) Ride Earthen Power Suit"] = {
444367,
444371,
},
["[DNT] Volatile Fuel Dummy"] = {
444369,
},
["Dark Vigil"] = {
444374,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex (HCR)"] = {
444375,
449814,
},
["Hematemesis"] = {
444376,
},
["[DNT] Alleria Defend Dive"] = {
444384,
},
["Drain Essense"] = {
444401,
},
["Speaker's Wrath"] = {
444408,
444438,
444442,
444446,
444451,
444452,
},
["Grant Kill Credit: Photo taken [DNT]"] = {
444412,
},
["Pestilent Discharge"] = {
444414,
},
["Ferocious Charge"] = {
444415,
444421,
444422,
1214529,
1214530,
},
["Open Lock, Trigger Rummaging [DNT]"] = {
444417,
},
["Essence Drained"] = {
444426,
},
["Honored Citizen"] = {
444428,
},
["DNT Flag tracker"] = {
444437,
457755,
457812,
457823,
457824,
457825,
457826,
1279795,
1280735,
1280744,
1285663,
},
["[DNT] Event"] = {
444440,
1223233,
1223237,
1230107,
1244598,
1246373,
1300075,
},
["[DNT] Say"] = {
444441,
463524,
1266963,
},
["[DNT] Pause Idle Animation"] = {
444443,
},
["(DNT) Cancel Summons"] = {
444450,
1224103,
1231359,
1232476,
},
["Dragonblight - Champion's Call - Scenario Aura [DNT]"] = {
444459,
},
["Wave Spawn Blocker [DNT]"] = {
444472,
},
["Hysteric Screech"] = {
444473,
},
["[DNT] Fog teleport"] = {
444475,
},
["Darkfire Volley"] = {
444479,
},
["Controlled Instincts"] = {
444483,
444487,
444720,
454214,
463192,
},
["[DNT] Quilboar Scenario Marker"] = {
444485,
},
["Gust Storm"] = {
444486,
},
["Skyterror's Corrosive Organ"] = {
444488,
},
["Acid-Marked"] = {
444489,
},
["Hydrobubble"] = {
444490,
},
["Honey Drone Vac"] = {
444491,
444657,
444729,
444730,
444745,
444753,
},
["Frothing Gluttony"] = {
444492,
445422,
445491,
445506,
445511,
445531,
445535,
445539,
445561,
445574,
445585,
445632,
445719,
445724,
445763,
445777,
445778,
445790,
445797,
445818,
445820,
445946,
445947,
445948,
445950,
445952,
454014,
458056,
460043,
462020,
},
["Npc Join Player Party"] = {
444493,
1247322,
1247558,
1249690,
},
["Invoke Terrors"] = {
444497,
444712,
},
["Arathi Lynx"] = {
444498,
444499,
},
["Read The Vizier's Invitation"] = {
444500,
444501,
},
["Conduit Collapse"] = {
444502,
},
["Forgefire Turbocharge"] = {
444503,
},
["Conduit Ejections"] = {
444504,
444506,
444507,
444510,
},
["Dispensing Pheromones"] = {
444514,
},
["Stay a While [DNT]"] = {
444516,
1235106,
1240473,
1252763,
},
["Delayed Update Zone Auras and Phase Shift and Start Convo"] = {
444560,
444562,
444564,
},
["Arathi Carry Torch"] = {
444572,
444630,
},
["Stoke the Flame"] = {
444609,
444610,
444611,
444612,
460838,
460871,
460872,
},
["Warmth of the Eternal Flame"] = {
444614,
},
["[DNT] Science Magic"] = {
444615,
},
["Empowered Purifying Light"] = {
444617,
444618,
444619,
},
["Titanic Flak - Missile"] = {
444620,
},
["Ward of Salvation"] = {
444621,
444622,
444628,
444693,
445055,
},
["Symbiosis: Dummy Spell"] = {
444623,
},
["Vivacity: Dummy Spell"] = {
444627,
},
["Evolution: Dummy Spell"] = {
444629,
},
["Shine: Dummy Spell"] = {
444632,
},
["Aura - PushActionset Spawn Kobold Scrounger [DNT]"] = {
444635,
},
["Titanic Plasma Bolt"] = {
444638,
},
["Trigger aggro {DNT}"] = {
444639,
},
["Infinite Arrows"] = {
444640,
444641,
444645,
444648,
444684,
},
["[DNT] Flame Emergence"] = {
444642,
},
["Lynxnip"] = {
444650,
},
["Discard Junk [DNT]"] = {
444660,
},
["Shifting Shards"] = {
444675,
},
["Stone Hide"] = {
444683,
1214697,
},
["Exhilarating Speed"] = {
444685,
1217500,
},
["Fracturing Leap"] = {
444688,
444692,
444701,
},
["[DNT] Cave Escaped Credit"] = {
444689,
},
["Combine Offerings"] = {
444691,
},
["Savage Wound"] = {
444697,
444702,
444704,
458067,
},
["[DNT] Summon Rare"] = {
444699,
},
["Invoke Death"] = {
444700,
},
["Summon Titan Orb"] = {
444708,
444811,
},
["Orb Zap"] = {
444709,
444710,
444714,
},
["Carrying Fire Honey"] = {
444711,
},
["Dorn Movement"] = {
444718,
},
["Towing Dorn"] = {
444721,
444725,
},
["[DNT] Cave Escort ongoing"] = {
444723,
444724,
},
["Templar's Wrath"] = {
444728,
},
["Objective Completed [DNT]"] = {
444742,
444744,
444748,
444750,
},
["Love's Loss"] = {
444746,
},
["[PH] Summoning Eligibility"] = {
444749,
},
["Slippery Slinging"] = {
444752,
444754,
},
["Bubbling Wax"] = {
444755,
448000,
448001,
},
["Look Again"] = {
444756,
},
["Apocalyptic Conquest"] = {
444763,
},
["Slayer's Dominance"] = {
444767,
},
["Imminent Demise"] = {
444769,
445606,
},
["Death Drive"] = {
444770,
445630,
},
["Show No Mercy"] = {
444771,
},
["Overwhelming Blades"] = {
444772,
},
["Fierce Followthrough"] = {
444773,
458689,
},
["Reap the Storm"] = {
444775,
446005,
},
["Vicious Agility"] = {
444777,
},
["Culling Cyclone"] = {
444778,
},
["Slayer's Malice"] = {
444779,
},
["Idle .5 sec - Explode [DNT]"] = {
444782,
1257686,
},
["Phantasmal Image"] = {
444784,
},
["Bloody Perch"] = {
444785,
},
["Crystalline Sturgeon"] = {
444786,
},
["Bismuth Bitterling"] = {
444787,
},
["Nibbling Minnow"] = {
444788,
},
["Whispering Stargazer"] = {
444789,
456158,
},
["Goldengill Trout"] = {
444790,
},
["Specular Rainbowfish"] = {
444791,
},
["Dilly-Dally Dace"] = {
444792,
},
["Dornish Pike"] = {
444793,
},
["Roaring Anglerseeker"] = {
444794,
},
["Arathor Hammerfish"] = {
444795,
456584,
456585,
},
["Regal Dottyback"] = {
444796,
},
["Kaheti Slum Shark"] = {
444797,
},
["Pale Huskfish"] = {
444798,
},
["Sanguine Dogfish"] = {
444799,
},
["Spiked Sea Raven"] = {
444800,
},
["Queen's Lurefish"] = {
444801,
},
["Cursed Ghoulfish"] = {
444802,
},
["Awoken Coelacanth"] = {
444803,
},
["Call For Aid"] = {
444808,
444836,
444918,
445126,
445312,
449830,
449837,
},
["[DNT] Cancel All Convos + Update Phase + Zone Auras"] = {
444818,
},
["Arathi Carry Crate (DEPRECATED)"] = {
444819,
},
["Dark Ranger's Trap"] = {
444820,
444824,
1228135,
},
["[DNT] Power Crystals Scenario Marker"] = {
444821,
},
["Earthen Can Cheer"] = {
444822,
},
["Recording Memory"] = {
444823,
445897,
445898,
449632,
},
["Reactive Barrier"] = {
444827,
},
["Queen's Summons"] = {
444829,
444833,
444907,
444908,
444910,
444911,
444940,
444965,
445037,
445045,
445047,
445049,
445050,
455288,
},
["Summon Lost Watcher"] = {
444830,
},
["Summon Forgotten Harbinger"] = {
444835,
},
["[DNT] Abandon Lamplighter's Duty"] = {
444837,
444838,
465149,
},
["[DNT] Abandon 2A or 2B"] = {
444839,
},
["Conduit of Flame"] = {
444843,
},
["Expanded Lungs"] = {
444845,
},
["Demon Visual [DNT]"] = {
444847,
},
["Flame Visual [DNT]"] = {
444848,
},
["[DNT] Lightning Bolt - Target Lock - Cone - A1"] = {
444897,
},
["[DNT] Lightning Bolt - Target Lock - Aura"] = {
444898,
},
["[DNT] Flak Bunny Aura"] = {
444900,
},
["Activating Console"] = {
444901,
},
["<DNT> Cover"] = {
444902,
445519,
1300062,
1300499,
1311618,
1311622,
1311624,
1311626,
},
["Place Bait"] = {
444903,
},
["Blessing of the Flame"] = {
444912,
444914,
},
["Redundant Update Zone Auras, Phase Shift, and Interactions"] = {
444913,
},
["Pylon Power"] = {
444924,
},
["Evasive Action"] = {
444926,
444929,
},
["Dragonblight - Jaraxxus - Scenario Aura [DNT]"] = {
444930,
},
["Unhindered Assault"] = {
444931,
},
["Flawless Bug Disguise"] = {
444933,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone -12db"] = {
444934,
},
["Planting Flag"] = {
444937,
},
["Specialized Phials"] = {
444939,
},
["[DNT] Bug Disguise - Flappy"] = {
444942,
},
["Talon Shred"] = {
444944,
470383,
1216056,
1295274,
},
["[DNT] Bug Disguise - Sturdy"] = {
444948,
},
["Precipice of Madness"] = {
444954,
444977,
444982,
444983,
1287686,
1290736,
},
["Spymaster's Web"] = {
444958,
444959,
},
["Archmage's Wrath"] = {
444968,
},
["Unerring Proficiency"] = {
444974,
444976,
444981,
},
["Preemptive Strike"] = {
444979,
444997,
},
["[DNT] Pheromone Cloud"] = {
444984,
444989,
444990,
},
["Venomous Crunch"] = {
444985,
1278987,
1295940,
},
["Spellfrost Teachings"] = {
444986,
458411,
460568,
471742,
},
["[DNT] Web Rim Ring"] = {
444993,
},
["Priory Chest Spawn Ping [DNT]"] = {
444994,
},
["Surging Totem"] = {
444995,
455593,
455630,
456356,
456359,
458600,
1221347,
1221348,
},
["Toxic Exoskeleton"] = {
444998,
445015,
},
["<DNT> In Aegwynn's Chamber"] = {
444999,
},
["Putrid Being"] = {
445001,
445005,
},
["Deep Dark Victory"] = {
445002,
445003,
},
["<DNT> Start Conversation"] = {
445004,
445520,
445873,
471840,
1226931,
},
["PvP War Mode Event Chest [DNT]"] = {
445007,
},
["[DNT] Run Script"] = {
445012,
463430,
},
["Spectral Slam"] = {
445016,
},
["Remembered Blackjack"] = {
445018,
445057,
445058,
},
["Voracious Consumption"] = {
445019,
445132,
},
["Fungal Victory"] = {
445020,
445139,
445156,
},
["Null Detonation"] = {
445021,
445915,
461478,
},
["[DND]Kill Credit"] = {
445022,
},
["Whirling Elements"] = {
445024,
453399,
453400,
453403,
453404,
},
["Totemic Rebound"] = {
445025,
458269,
458270,
},
["Oversized Totems"] = {
445026,
458016,
},
["Swift Recall"] = {
445027,
457676,
457678,
457679,
457680,
},
["Imbuement Mastery"] = {
445028,
},
["Amplification Core"] = {
445029,
456369,
},
["Wind Barrier"] = {
445031,
457387,
457390,
},
["Pulse Capacitor"] = {
445032,
},
["Supportive Imbuements"] = {
445033,
},
["Lively Totems"] = {
445034,
458101,
458221,
461242,
467306,
},
["Splitstream"] = {
445035,
},
["Totemic Coordination"] = {
445036,
},
["Lean Anim [DNT]"] = {
445044,
},
["Acolyte's Essence"] = {
445051,
445079,
445129,
445152,
445161,
445162,
445164,
445177,
445208,
451848,
},
["[DNT] Lazy Peons Scenario Marker"] = {
445056,
},
["Summon Mysterious Child"] = {
445059,
445061,
},
["Removing Scrap"] = {
445060,
},
["[DNT] Waxy Goo Aura"] = {
445062,
},
["Fighter Ping [DNT]"] = {
445063,
450775,
450970,
450996,
451013,
},
["Dragonblight - Thorim Scenario Aura"] = {
445064,
},
["Ovi'nax's Mercurial Egg"] = {
445066,
},
["Channel Webbing"] = {
445067,
},
["Wax-coated [DNT]"] = {
445072,
},
["Shape of Flame"] = {
445074,
445075,
445134,
},
["Skewered Fillet"] = {
445082,
},
["Simple Stew"] = {
445083,
},
["Unseasoned Field Steak"] = {
445084,
},
["Roasted Mycobloom"] = {
445085,
},
["Pan-Seared Mycobloom"] = {
445086,
},
["Hallowfall Chili"] = {
445087,
},
["Coreway Kabob"] = {
445088,
},
["Flashfire Fillet"] = {
445089,
},
["Meat and Potatoes"] = {
445090,
},
["Rib Stickers"] = {
445091,
},
["Sweet and Sour Meatballs"] = {
445092,
},
["Tender Twilight Jerky"] = {
445093,
},
["Zesty Nibblers"] = {
445094,
},
["Fiery Fish Sticks"] = {
445095,
},
["Ginger-Glazed Fillet"] = {
445096,
},
["Salty Dog"] = {
445097,
},
["Deepfin Patty"] = {
445098,
},
["Sweet and Spicy Soup"] = {
445099,
},
["The Sushi Special"] = {
445100,
457302,
},
["Fish and Chips"] = {
445101,
},
["Salt Baked Seafood"] = {
445102,
},
["Marinated Tenderloins"] = {
445103,
},
["Sizzling Honey Roast"] = {
445104,
},
["Mycobloom Risotto"] = {
445105,
},
["Stuffed Cave Peppers"] = {
445106,
},
["Angler's Delight"] = {
445107,
},
["Beledar's Bounty"] = {
445108,
},
["Empress' Farewell"] = {
445109,
},
["Jester's Board"] = {
445110,
},
["Outsider's Provisions"] = {
445111,
},
["Feast of the Divine Day"] = {
445112,
457283,
},
["Feast of the Midnight Masquerade"] = {
445113,
457285,
},
["Everything Stew"] = {
445115,
455960,
},
["Chippy Tea"] = {
445116,
457301,
},
["Chopped Mycobloom"] = {
445117,
},
["Portioned Steak"] = {
445118,
},
["Spiced Meat Stock"] = {
445119,
},
["Hearty Food"] = {
445120,
1226167,
},
["Molten Lance"] = {
445122,
},
["Flaming Crunch"] = {
445125,
},
["Fresh Fillet"] = {
445127,
},
["Fiery Exoskeleton"] = {
445130,
445133,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile - 1 (RPS)"] = {
445137,
},
["(DNT) Rubble Explosion"] = {
445140,
},
["Kill Credit: Sturdy Disguise Chosen [DNT]"] = {
445141,
},
["Kill Credit: Spiky Disguise Chosen [DNT]"] = {
445142,
},
["Kill Credit: Flappy Disguise Chosen [DNT]"] = {
445143,
},
["[DNT] Clear Disguise Tracking Quests"] = {
445144,
},
["Arathi Demolition Charge"] = {
445145,
445165,
446015,
},
["Pheromone Spray"] = {
445146,
},
["[DNT] EAB Spot"] = {
445147,
},
["[DNT] Crawling Brawl"] = {
445150,
445224,
445225,
},
["[DNT] Credit Timer"] = {
445157,
448407,
459333,
463966,
1248189,
1264963,
},
["[DNT]4.0 Dungeon - Grim Batol - General Umbriss Cosmetic Visual - ML"] = {
445160,
},
["[DNT] 11.0 Z1 - Giant Robot - Homing Missile FX"] = {
445166,
},
["[DNT] Cute Animals Scenario Marker"] = {
445167,
},
["Candlelit Victory"] = {
445169,
445179,
},
["[DNT] Kill Credit: Speak to Nebb"] = {
445172,
},
["Manifest Horror"] = {
445174,
445197,
},
["[DNT] Bug Disguise Area Aura"] = {
445175,
},
["Astral Jaunt"] = {
445176,
},
["Crawling Brawl"] = {
445180,
454488,
454489,
},
["Fire Spawn"] = {
445186,
},
["Wicklighter Volley"] = {
445191,
445195,
},
["[DNT] Maintain Scrit Summon"] = {
445196,
},
["Sikran's Endless Arsenal"] = {
445203,
447970,
},
["Molten Stinger"] = {
445205,
445213,
},
["Scorching Sting"] = {
445217,
445218,
},
["(DNT) Kill Credit: Rubble Destroyed"] = {
445219,
},
["[DNT]Boss spawn Fire ball"] = {
445221,
445226,
},
["(DNT) Throwing Coal"] = {
445228,
},
["[DNT] Teleport VFX"] = {
445229,
448016,
},
["Chest Spawn Ping [DNT]"] = {
445231,
445232,
445233,
},
["[DNT] Summon Brawl"] = {
445234,
445241,
445243,
},
["Static Sting"] = {
445236,
},
["Reverberating Onslaught"] = {
445237,
445238,
445239,
445242,
445244,
445250,
},
["Shovelling Coal"] = {
445240,
},
["Fel Cone Barrage"] = {
445245,
445254,
445258,
},
["Ram Mount"] = {
445246,
},
["Water Blast!"] = {
445248,
},
["X-treme Water Blaster B.L."] = {
445249,
},
["Rupturing Bite"] = {
445251,
1270873,
1281713,
},
["Worldsoul Memory"] = {
445256,
461913,
461941,
},
["Porcelain Arrowhead Idol"] = {
445259,
445260,
446839,
458441,
458442,
458443,
458445,
458446,
458447,
458448,
458449,
458450,
},
["Path of the Corrupted Foundry"] = {
445269,
},
["Faerin's Light Lance"] = {
445271,
},
["[DNT]Flag Pixy Defeated"] = {
445274,
},
["[DNT] Open Web Barrier"] = {
445277,
},
["Candle Flamethrower"] = {
445293,
},
["[DNT] Cancel All Conversations"] = {
445294,
464253,
},
["[DNT] Screen Smoke and Fire"] = {
445295,
},
["[DNT] Marker Aura - Dustwallow Marsh"] = {
445300,
},
["Tinderbox Aura"] = {
445301,
},
["[DNT] Candle Credit"] = {
445302,
},
["Vicous Shockwave"] = {
445304,
445305,
},
["X-tremely Water Blasted!"] = {
445306,
},
["Pincer Slice"] = {
445311,
},
["(DNT) Autopilot Return"] = {
445316,
},
["Stormrider's Fury"] = {
445317,
449095,
449096,
449097,
449099,
},
["Oil of Beledar's Grace"] = {
445318,
451925,
451926,
451927,
451928,
451932,
451933,
},
["Gleeful Glamour - Orc"] = {
445319,
1236477,
},
["Radiant Haste"] = {
445320,
},
["Oathsworn's Strength"] = {
445321,
},
["Council's Intellect"] = {
445322,
449436,
449437,
449438,
},
["Runed Null Stone Rod"] = {
445323,
462040,
},
["Enchanted Spearwood Wand"] = {
445324,
},
["Chant of Armored Leech"] = {
445325,
},
["Gleeful Glamour - Troll"] = {
445326,
1236480,
},
["Illusory Adornment: Crystal"] = {
445327,
463679,
},
["Algari Finesse"] = {
445328,
},
["Gleeful Glamour - Vulpera"] = {
445329,
1236483,
},
["Chant of Armored Speed"] = {
445330,
},
["Authority of Air"] = {
445331,
448830,
448831,
448832,
448833,
448834,
},
["Gleeful Glamour - Goblin"] = {
445332,
1236468,
},
["Crystalline Radiance"] = {
445333,
},
["Chant of Armored Avoidance"] = {
445334,
},
["Cavalry's March"] = {
445335,
449433,
449434,
449435,
},
["Authority of Storms"] = {
445336,
449018,
449019,
449020,
449022,
449023,
449024,
},
["Illusory Adornment: Shadow"] = {
445337,
463678,
},
["Algari Mana Oil"] = {
445338,
451869,
451873,
451874,
},
["Authority of Radiant Power"] = {
445339,
448623,
448710,
448714,
448716,
448730,
448744,
},
["Glimmering Versatility"] = {
445340,
},
["Authority of the Depths"] = {
445341,
449218,
449221,
449222,
449223,
},
["Gleeful Glamour - Kul Tiran"] = {
445342,
1236471,
},
["Gleeful Glamour - Lightforged Draenei"] = {
445343,
1236472,
},
["Whisper of Silken Avoidance"] = {
445344,
},
["Gleeful Glamour - Zandalari Troll"] = {
445345,
1236485,
},
["Oil of Deep Toxins"] = {
445346,
451882,
451901,
451902,
451904,
451905,
451909,
451910,
451911,
451912,
},
["Enchanted Runed Harbinger Crest"] = {
445347,
},
["Whisper of Silken Leech"] = {
445348,
},
["Radiant Versatility"] = {
445349,
},
["Gleeful Glamour - Undead"] = {
445350,
1236481,
},
["Oathsworn's Tenacity"] = {
445351,
449116,
449117,
449118,
449120,
},
["Gleeful Glamour - Human"] = {
445352,
1236470,
},
["Stormrider's Agility"] = {
445353,
},
["Enchanted Gilded Harbinger Crest"] = {
445354,
},
["Scepter of Radiant Magics"] = {
445355,
},
["Gleeful Glamour - Void Elf"] = {
445356,
1236482,
},
["Gleeful Glamour - Mechagnome"] = {
445357,
1236474,
},
["Glimmering Critical Strike"] = {
445358,
},
["Cursed Mastery"] = {
445359,
448331,
448332,
448333,
},
["Illusory Adornment: Runes"] = {
445360,
463677,
},
["Runed Bismuth Rod"] = {
445361,
},
["Gleeful Glamour - Gnome"] = {
445362,
1236467,
},
["Gleeful Glamour - Night Elf"] = {
445363,
1236475,
},
["Algari Deftness"] = {
445364,
},
["Gleeful Glamour - Pandaren"] = {
445365,
1236478,
},
["Gleeful Glamour - Tauren"] = {
445366,
1236479,
},
["Gleeful Glamour - Blood Elf"] = {
445367,
1236461,
},
["Scout's March"] = {
445368,
},
["Attack Ctar'nis"] = {
445369,
},
["Gleeful Glamour - Mag'har Orc"] = {
445370,
1236473,
},
["Mirror Powder"] = {
445371,
},
["Runed Ironclaw Rod"] = {
445372,
},
["Whisper of Silken Speed"] = {
445373,
},
["Whisper of Armored Leech"] = {
445374,
},
["Radiant Mastery"] = {
445375,
},
["Whisper of Armored Speed"] = {
445376,
},
["Gleeful Glamour - Highmountain Tauren"] = {
445377,
1236469,
},
["Algari Ingenuity"] = {
445378,
},
["Council's Guile"] = {
445379,
449055,
449056,
449059,
449088,
},
["Algari Perception"] = {
445380,
},
["Glimmering Mastery"] = {
445381,
},
["Gleeful Glamour - Earthen"] = {
445382,
1236594,
},
["Cursed Versatility"] = {
445383,
448326,
448327,
448328,
},
["Glimmering Haste"] = {
445384,
455488,
},
["Stonebound Artistry"] = {
445385,
449111,
449112,
449113,
449114,
},
["Chant of Winged Grace"] = {
445386,
449735,
449736,
449737,
},
["Radiant Critical Strike"] = {
445387,
},
["Cursed Haste"] = {
445388,
448334,
448335,
448336,
},
["Chant of Burrowing Rapidity"] = {
445389,
449743,
449744,
449752,
},
["Gleeful Glamour - Nightborne"] = {
445390,
1236476,
},
["Gleeful Glamour - Draenei"] = {
445391,
1236465,
},
["Whisper of Armored Avoidance"] = {
445392,
},
["Chant of Leeching Fangs"] = {
445393,
449739,
449740,
449741,
},
["Cursed Critical Strike"] = {
445394,
448337,
448338,
448339,
},
["Concentration Concentrate"] = {
445395,
},
["Defender's March"] = {
445396,
},
["Gleeful Glamour - Worgen"] = {
445397,
1236484,
},
["Algari Resourcefulness"] = {
445398,
},
["Enchanted Weathered Harbinger Crest"] = {
445399,
},
["Gleeful Glamour - Dark Iron Dwarf"] = {
445400,
1236463,
},
["Illusory Adornment: Radiance"] = {
445401,
463680,
},
["Gleeful Glamour - Dwarf"] = {
445402,
1236466,
},
["Authority of Fiery Resolve"] = {
445403,
449209,
449210,
449211,
449212,
449213,
},
["X-treme Water Blaster Master!"] = {
445408,
},
["Shrill Cries"] = {
445410,
445413,
},
["Path of the Arathi Flagship"] = {
445414,
},
["Path of Nerubian Ascension"] = {
445416,
},
["Path of the Ruined City"] = {
445417,
},
["Path of the Besieged Harbor"] = {
445418,
464256,
},
["Call Shrillwings"] = {
445421,
445425,
445524,
445583,
},
["Alleria's Hungering Void"] = {
445423,
},
["Path of the Twilight Fortress"] = {
445424,
},
["[DNT] Dread in the Den - Escape Aura"] = {
445427,
},
["Surekian Flourish"] = {
445434,
},
["Path of the Flaming Brewery"] = {
445440,
},
["Path of the Warding Candles"] = {
445441,
},
["Path of the Fallen Stormriders"] = {
445443,
},
["Path of the Light's Reverence"] = {
445444,
},
["Test Enchant - MM"] = {
445445,
},
["Chitin Burrower"] = {
445450,
},
["[DNT] Berrund Summon Maintain"] = {
445469,
},
["Suspension Web"] = {
445470,
445865,
459512,
464917,
},
["[DNT] Summon: Berrund"] = {
445471,
},
["Throw Rubble [DNT]"] = {
445473,
},
["Surekian Barrage"] = {
445475,
},
["[DNT] Stop Berrund"] = {
445476,
},
["Cinder Nectar"] = {
445479,
456574,
},
["Pep-In-Your-Step"] = {
445480,
456575,
462148,
},
["Rockslide Shake"] = {
445482,
456413,
462176,
},
["Sticky Sweet Treat"] = {
445483,
456577,
},
["Melted Candlebar"] = {
445484,
456363,
},
["[DNT] Start Berrund"] = {
445485,
},
["Arachnoid Hatchling"] = {
445486,
},
["Nerubian Threadling"] = {
445487,
},
["Illskitter"] = {
445488,
},
["Moss Skipper"] = {
445493,
},
["[DNT] Blood Shader"] = {
445499,
},
["[DNT] Crawling Brawl Protection"] = {
445500,
},
["[DNT] Maintain Summon - Lisky"] = {
445502,
},
["Maintain Summon - Lisky [DNT]"] = {
445503,
},
["Dragonblight - Frogs Scenario Aura"] = {
445512,
},
["[DNT] Despawn Summons"] = {
445515,
1263413,
},
["Arathi Demolition Barrel"] = {
445516,
},
["Generic Cart Explode Despawn [DNT]"] = {
445521,
445562,
445568,
},
["[DNT] Finale Client Scene - Alleria Ability Kill Credit"] = {
445526,
},
["[DNT] Quest Accept Bundle"] = {
445529,
},
["Ping Zirix [DNT]"] = {
445533,
},
["Swarm Visuals [DNT]"] = {
445536,
},
["Challenging"] = {
445538,
1245827,
},
["Cancel All Highlights"] = {
445546,
},
["Shake [DNT]"] = {
445547,
},
["Adjusting Defenses"] = {
445549,
},
["Tuning wand"] = {
445550,
},
["Suspended Incubation"] = {
445560,
},
["Delayed Shake [DNT]"] = {
445564,
},
["Unseeming Blight"] = {
445570,
},
["Omega Hammer"] = {
445572,
445576,
},
["Frenzied Swarm"] = {
445577,
},
["Slayer's Strike"] = {
445579,
},
["[DNT] Void Arrow Patch"] = {
445580,
},
["Trash Disposal"] = {
445586,
445590,
445596,
445604,
445612,
446290,
446302,
446323,
},
["[DNT] Carrying Keg"] = {
445587,
},
["[DNT] Play Scene ZKR"] = {
445588,
},
["Aberrant Spellforge"] = {
445593,
445619,
452030,
452037,
452057,
452059,
452060,
452061,
452062,
452063,
452064,
452065,
452066,
452067,
452068,
452069,
452070,
452071,
452072,
452073,
},
["[DNT] Webbed"] = {
445599,
},
["Light Maintain Aura - Nisa Cindersteel"] = {
445600,
1223719,
},
["Break Out!"] = {
445601,
445602,
453357,
453358,
462633,
},
["Update Cloak Appearance"] = {
445605,
445607,
445608,
445609,
445610,
445611,
445613,
445614,
445615,
445617,
445618,
445620,
445634,
445635,
445636,
445637,
445638,
445639,
445640,
445641,
445642,
445643,
445644,
445645,
445646,
445647,
445648,
445649,
445650,
445651,
445652,
445653,
445654,
445655,
445656,
445657,
445658,
445659,
445660,
445661,
445662,
445663,
445664,
445665,
445666,
445667,
445668,
445670,
445671,
445672,
445673,
445674,
445675,
445676,
445677,
445678,
},
["[DNT] Clear Auras"] = {
445616,
1251808,
1284517,
1330881,
},
["Glutton Threads"] = {
445621,
445623,
},
["Titanic Precision"] = {
445625,
},
["[DNT] Despawn Nebb Guardian"] = {
445626,
},
["[DNT] Cleanup Auras"] = {
445627,
},
["Healer Modifiers"] = {
445633,
1266070,
},
["[DNT] Alpha Complete"] = {
445679,
},
["Oblivion Wave - (Reuse)"] = {
445680,
445681,
445682,
},
["Sparring Aura: AttackUnarmed/CombatWound [DNT]"] = {
445692,
},
["[DNT] Throwing Junk Aura"] = {
445694,
},
["Summon Effect [DNT]"] = {
445697,
},
["<DNT> Area Trigger"] = {
445709,
445712,
445713,
463669,
},
["Loosening"] = {
445711,
},
["Magma Hammer"] = {
445718,
},
["Radiant Echo"] = {
445722,
450146,
450147,
450372,
450377,
450382,
450386,
450388,
450390,
450392,
},
["Radiant Chord 5x Keys"] = {
445726,
},
["Radiant Chord Challenge"] = {
445727,
},
["[DNT] Spider Guardian Summon"] = {
445733,
},
["[DNT] Spider Guardian Summon Maintain"] = {
445734,
},
["Gaseous Spew"] = {
445764,
},
["Stalker Aura"] = {
445767,
},
["Bubble Surge"] = {
445771,
445772,
445776,
470590,
},
["Thrashing Frenzy"] = {
445774,
445805,
},
["A Risky Kiss"] = {
445784,
},
["[DNT] Hallowfall - Hidden Sound Aura"] = {
445786,
},
["[DNT] Caught by Candlefly"] = {
445787,
},
["[DNT] Scenario Reset Auras"] = {
445789,
},
["Despawn Trapper [DNT]"] = {
445792,
},
["Shattered Essence"] = {
445798,
462700,
462704,
464756,
1235733,
},
["Shattered Essence - Resourcefulness"] = {
445802,
1239983,
},
["Arathi Chicken"] = {
445803,
},
["Fanged Leap"] = {
445804,
445807,
445808,
445810,
445829,
451792,
451793,
},
["Slimed Strikes"] = {
445806,
},
["Summon Worldcarver Strongfist"] = {
445814,
},
["Greenlands Chicken"] = {
445815,
},
["Tiberius"] = {
445823,
},
["Bean"] = {
445824,
},
["Dust Cloud Impact (Giant)"] = {
445825,
},
["Vanilla"] = {
445826,
},
["Dragonblight - Point Emote Cast"] = {
445827,
},
["Argos"] = {
445828,
},
["[DNT] Send Event + Despawn"] = {
445831,
469287,
},
["Alchemical Accumulation"] = {
445833,
445844,
},
["Drowned Illusion"] = {
445834,
445840,
445854,
},
["Alchemical Consequence"] = {
445835,
},
["Summon Worldcarver Strongback"] = {
445842,
},
["Summon Worldcarver Sage"] = {
445843,
},
["[DNT] Start Convo 1"] = {
445845,
},
["[DNT] Start Convo 2 Faerin"] = {
445847,
},
["[DNT] Start Convo 3 Alleria"] = {
445848,
},
["[DNT] Start Convo 4 End"] = {
445849,
},
["Drowned Illusions"] = {
445851,
445860,
},
["Shattered Essence - Ingenuity"] = {
445852,
1239986,
},
["Leave The Reckoning"] = {
445855,
},
["Summon Spider [DNT]"] = {
445856,
},
["Shattered Essence - Multicraft"] = {
445857,
1239984,
},
["Swarm-Maven's Symphony"] = {
445858,
},
["[DNT] Shine On"] = {
445859,
},
["[DNT]Stomp Barrage"] = {
445862,
445863,
},
["Dark Harmony"] = {
445866,
},
["[DNT]Beam"] = {
445869,
},
["X-treme Water Blaster P.K."] = {
445874,
},
["Froth Vapor"] = {
445877,
445880,
460354,
463215,
},
["Dark Price"] = {
445878,
},
["Muddy Trotters"] = {
445882,
445885,
},
["Janky's Smoke Pump"] = {
445884,
445893,
450865,
},
["Summon Worldcarver Captain"] = {
445887,
},
["Spine Volley"] = {
445890,
445901,
445904,
445917,
445918,
},
["Summon Commander Artrude"] = {
445899,
},
["<DNT> Fog Test"] = {
445900,
},
["Knife Drop"] = {
445906,
},
["X-treme Water Blaster P.R."] = {
445919,
},
["Abyssal Rot"] = {
445920,
445921,
453345,
},
["X-treme Water Blaster Y.L."] = {
445924,
},
["X-treme Water Blaster Selector"] = {
445930,
},
["Void Ambush"] = {
445932,
445933,
446041,
446043,
1234018,
},
["Heartbane Poison"] = {
445935,
},
["X-treme Water Blaster Display"] = {
445938,
},
["Kill Streak"] = {
445943,
462139,
},
["Draconic Instincts"] = {
445958,
445959,
},
["Hasten Gestation"] = {
445962,
445963,
446641,
},
["Ensemble: Deep Stormrider's Attire"] = {
445965,
},
["Ensemble: Frenzied Stormrider's Attire"] = {
445966,
},
["Ensemble: Champion Stormrider's Attire"] = {
445967,
},
["Ensemble: Sparking Stormrider's Attire"] = {
445968,
},
["Ensemble: Shining Stormrider's Attire"] = {
445969,
},
["Ensemble: Shocking Stormrider's Attire"] = {
445970,
},
["[DNT] Collect Stormrider Color Variants - Normal"] = {
445971,
},
["[DNT] Collect Stormrider Color Variants - Mythic"] = {
445972,
},
["Mite Infestation"] = {
445973,
446111,
},
["Smoke Pump"] = {
445977,
445978,
445979,
450624,
450673,
454602,
},
["Flickering Torch"] = {
445981,
},
["Fading Torch"] = {
445982,
},
["Arsenal: Stormrider's Dark Stormhammers"] = {
445983,
},
["Conversation Aura - Sitting: Talk Only [DNT]"] = {
445986,
},
["Forgotten Shadecaster"] = {
445989,
445997,
446014,
},
["Arsenal: Stormrider's Bronze Stormhammers"] = {
445990,
},
["Bonus Experience"] = {
445991,
445993,
452720,
452721,
452722,
452723,
452724,
452725,
463056,
1228143,
},
["Arsenal: Stormrider's Silver Stormhammers"] = {
445992,
},
["Hallowed Glowfly"] = {
446004,
},
["[DNT] Scrit Returns to Camp"] = {
446007,
},
["Illusion: Sha Corruption"] = {
446009,
1251395,
},
["[DNT] Phase Transition Effect"] = {
446010,
1224844,
},
["[DNT] Isle of Dorn - Sound Squisher - Zone Tone - Inverse Crusher"] = {
446011,
},
["Essence Scarred"] = {
446012,
},
["August Phoenix"] = {
446017,
},
["Cinderhoney Disturbance"] = {
446020,
446028,
},
["Astral Emperor's Serpent"] = {
446022,
},
["Triumphant Satchel of Carved Harbinger Crests"] = {
446023,
},
["[DNT] Q06 Accept Conversation"] = {
446025,
},
["Oop'lajax"] = {
446027,
},
["Aubergine Scootlefish"] = {
446030,
},
["Shadowbog Hopper"] = {
446031,
},
["Hold Stormhammer"] = {
446033,
446063,
},
["Celebratory Pack of Runed Harbinger Crests"] = {
446038,
},
["Goblin Mini Fridge"] = {
446042,
450189,
},
["Glorious Cluster of Gilded Harbinger Crests"] = {
446045,
},
["Spinner"] = {
446046,
},
["Anub'Rekyute"] = {
446047,
},
["Webbers"] = {
446048,
},
["Itchbite"] = {
446049,
},
["Verdant Scootlefish"] = {
446050,
},
["Lava Expulsion"] = {
446051,
447257,
},
["Delver's Dirigible"] = {
446052,
455563,
},
["Caustic Oozeling"] = {
446055,
},
["Shadowy Oozeling"] = {
446057,
},
["Voidling Ooze"] = {
446058,
},
["Writhing Transmutagen"] = {
446059,
},
["[DNT] Attack Me Aura"] = {
446061,
446062,
446116,
446118,
},
["Tunneling"] = {
446077,
},
["[DNT] Skitterling Sitting & Eating Leech"] = {
446082,
},
["[DNT] Play Scene and timer"] = {
446083,
472978,
},
["Brutal Finish"] = {
446085,
446918,
},
["[DNT] Awaken Golem"] = {
446110,
},
["[DNT] 11.0 Z1 - Max Level - 01 - Trigger Stay a While (RPS)"] = {
446112,
},
["<DNT> Citizen of Dalaran"] = {
446114,
},
["Vile Bloodtick"] = {
446115,
},
["Frenzied Bloodtick"] = {
446119,
},
["Green Snugglefin Murloc Romper"] = {
446137,
},
["[DNT]Cancel Husband Nerubian Summon - DEMON CREATOR"] = {
446149,
},
["Purple Snugglefin Murloc Romper"] = {
446151,
},
["[DNT] Wenren Helped 2 Kill Credit"] = {
446152,
},
["Razortooth Shred"] = {
446154,
},
["(DNT) Nerubian Taxi to Dornogal"] = {
446161,
},
["[DNT]Cast Klaskin Summons Aura and Helping Klaskin"] = {
446175,
},
["Tier 7"] = {
446178,
448929,
1260960,
1260961,
},
["Tier 8"] = {
446180,
448930,
1260963,
1260965,
},
["Tier 9"] = {
446181,
448931,
1260967,
1260968,
},
["Tier 10"] = {
446182,
448932,
1260970,
1260971,
},
["The Shredded Strands"] = {
446184,
},
["[DNT] Threat Ping"] = {
446206,
1260601,
},
["Anomaly Detection"] = {
446208,
},
["Treacherous Transmitter"] = {
446209,
},
["[DNT] Kill Credit: Readying Interact"] = {
446216,
},
["[DNT] Bubbles"] = {
446218,
},
["Long road, weary eyes"] = {
446223,
},
["(DNT) Teleport to Dornogal"] = {
446225,
},
["(DNT) Nerubian Taxi to Dornogal (MA)"] = {
446227,
},
["Repelling Blast"] = {
446230,
446232,
446254,
},
["Carrion Distraction"] = {
446235,
},
["[DNT] Test Deadmines"] = {
446241,
},
["Conserve Power"] = {
446245,
},
["Mossy Snail"] = {
446247,
446248,
},
["Consuming Mass"] = {
446249,
446251,
446329,
464621,
464624,
},
["Mossy Sea Snail"] = {
446250,
},
["Congeal"] = {
446255,
},
["Beledar's Influence"] = {
446257,
446549,
452526,
452529,
},
["First Aid, Healing [DNT]"] = {
446259,
1315661,
},
["Arachnophobia Face Hider [DNT]"] = {
446262,
},
["[DNT] Berrund Stopped"] = {
446276,
},
["[DNT] Throw Glow Dust"] = {
446279,
},
["Tier 11"] = {
446280,
448933,
472931,
1226371,
1260973,
1260975,
1313197,
},
["Galan's Edict"] = {
446283,
},
["10FX - Weapon Enchant - Sha - All Weapons"] = {
446284,
},
["Earthen Servobot"] = {
446291,
},
["Deepsea Polyps"] = {
446300,
446306,
446307,
446309,
446321,
},
["Tentacle Shock"] = {
446304,
},
["[DNT] Player Control - Aura - Disable Auto Attack"] = {
446318,
},
["[DNT] Player Control - Aura - Set Stats"] = {
446320,
},
["Feather Storm"] = {
446325,
},
["Turn In Convo [DNT]"] = {
446330,
},
["[DNT] Flyer Carrying Box"] = {
446331,
},
["Scrit Follower Summon 2 [DNT]"] = {
446333,
},
["Stone of The Unbound"] = {
446337,
},
["North Watcher"] = {
446340,
},
["[DNT] Light Nova Cosmetic"] = {
446341,
},
["Volatile Serum"] = {
446342,
452816,
},
["South Watcher"] = {
446343,
},
["Deep Clarity"] = {
446345,
},
["Satchel of Carved Harbinger Crests"] = {
446346,
446407,
},
["A Skull on a Sign"] = {
446350,
},
["Web Eruption"] = {
446351,
},
["Kickin' Kezan Waveshredder"] = {
446352,
},
["Collapsed Tunnel"] = {
446353,
},
["Sacrificial Pyre"] = {
446359,
446368,
446379,
1218149,
1225788,
1225816,
},
["[DNT] Camp Area Aura"] = {
446370,
},
["Submerged Sign"] = {
446371,
},
["Wax-Drenched Sign"] = {
446377,
},
["Worn-Down Sign"] = {
446380,
},
["[DNT] Toxic Fumes Proximity Warning"] = {
446381,
},
["[DNT] Kill cred for profession talk"] = {
446399,
},
["Firewall Protocol"] = {
446401,
},
["Blazing Spark of Beledar"] = {
446402,
},
["Sacrificial Flame"] = {
446403,
},
["<DNT> Dust"] = {
446411,
1295181,
},
["Dummy Area Aura"] = {
446412,
},
["Candlefly Luminescence"] = {
446413,
},
["<DNT> Impact"] = {
446414,
1295183,
},
["Sucrose Secretion"] = {
446416,
446418,
446424,
446445,
446453,
},
["Destructible Explode (DNT)"] = {
446417,
},
["Shadow Crush"] = {
446419,
},
["[DNT] Attack Ping"] = {
446421,
446443,
460784,
},
["Slobbering Grasp"] = {
446422,
446425,
446760,
446765,
},
["Last Flight of The Soundness"] = {
446423,
},
["Infesting Latcher Spawn"] = {
446426,
446432,
446433,
},
["[DNT] Lisky Whistle 01 - Button"] = {
446428,
446600,
},
["Worn-Down Journal"] = {
446429,
},
["Recall Lisky"] = {
446431,
},
["Fuzzy"] = {
446435,
},
["<DNT> Abandon"] = {
446437,
446441,
446442,
},
["Jump Jump"] = {
446438,
},
["A Weathered Tome"] = {
446439,
},
["Fringe"] = {
446440,
},
["Provoking Jeer"] = {
446447,
},
["Tossed Out"] = {
446449,
},
["Redthroat Skipling"] = {
446452,
},
["[DNT] Cancel Button"] = {
446455,
446602,
},
["A Tattered Letter"] = {
446457,
},
["Swing Wide"] = {
446462,
},
["Skippy"] = {
446463,
},
["Wriggle"] = {
446464,
},
["Waddles"] = {
446465,
1251806,
},
["Rupturing Ooze"] = {
446469,
446476,
446479,
446480,
},
["A Scout's Journal"] = {
446471,
},
["Greater Rupture"] = {
446473,
},
["Ooze Reinforcements"] = {
446474,
446484,
446485,
446488,
},
["Expert Whirl"] = {
446478,
},
["Royal Protection"] = {
446481,
446482,
448565,
},
["Lesser Rupture"] = {
446486,
},
["Ebon Ploughworm"] = {
446490,
},
["Kaheti Bull Worm"] = {
446491,
},
["Common Ploughworm"] = {
446492,
},
["Lil' Bonechewer"] = {
446493,
},
["Sporbit"] = {
446496,
446497,
446499,
446502,
},
["Violet Sporbit"] = {
446498,
},
["Hemospore"] = {
446500,
},
["Emerald Sporbit"] = {
446501,
},
["Flawless Bug Disguise Instant [DNT]"] = {
446505,
},
["Mad Nerubian"] = {
446507,
},
["Winged Arachnoid"] = {
446510,
},
["Venomwing"] = {
446512,
},
["Sceaduthax"] = {
446513,
},
["Pillarnest Bonedrinker"] = {
446514,
},
["Stampeding Bellow"] = {
446519,
},
["[DNT] Conduit Clues Kill Credit 01"] = {
446520,
},
["[DNT] Conduit Clues Kill Credit 02"] = {
446521,
},
["[DNT] Conduit Clues Kill Credit 03"] = {
446522,
},
["[DNT] Conduit Clues Kill Credit 04"] = {
446523,
},
["[DNT] Conduit Clues Kill Credit 05"] = {
446524,
},
["Unleashed Pyre"] = {
446525,
},
["[DNT] Conduit Clues Kill Credit 06"] = {
446526,
},
["[DNT] Conduit Clues Kill Credit 07"] = {
446527,
},
["[DNT] Conduit Clues Kill Credit 08"] = {
446529,
},
["[DNT] Conduit Clues Kill Credit 09"] = {
446530,
},
["Moldy Padding"] = {
446532,
},
["Portal: Dornogal"] = {
446534,
446538,
},
["Azjol-Nerub Survivor"] = {
446539,
},
["Teleport: Dornogal"] = {
446540,
},
["Portal Effect: Dornogal"] = {
446542,
1286852,
},
["[DNT] Player Control - Cast - Cancel All Helpful and Passive Auras"] = {
446544,
},
["Haimaz's Keg"] = {
446547,
},
["Webbing"] = {
446550,
448567,
453477,
457781,
},
["[DNT] Player Control - Aura - Disable and Clear Rest XP"] = {
446551,
},
["Teleport to Dornogal"] = {
446554,
446557,
1213558,
1218710,
1295614,
},
["[DNT] Player Control - Aura - Mod Speed"] = {
446561,
},
["[DNT] Player Control - Aura - Mod Health Regen"] = {
446568,
},
["[DNT] Player Control - Cast - Cancel All Non Control Auras"] = {
446569,
},
["Tossing Torches"] = {
446571,
},
["[DNT] Vomit"] = {
446574,
},
["Fallowspark Glowfly"] = {
446583,
},
["Azure Flickerfly"] = {
446584,
},
["Vibrant Glowfly"] = {
446585,
},
["First Sabotage [DNT]"] = {
446588,
},
["Second Sabotage [DNT]"] = {
446589,
},
["[DNT] Ride Bunny"] = {
446599,
},
["Call Lisky"] = {
446608,
},
["Shadecaster: Nefferess"] = {
446614,
446647,
},
["Usher Reinforcements"] = {
446615,
452444,
452578,
460223,
},
["[DNT] Character Control - Aura - Post Spell Recovery Stun"] = {
446616,
},
["[DNT] Character Control - Cast - Post Spell Recovery Stun - Cover"] = {
446617,
},
["[DNT] Aura Cleanup"] = {
446619,
},
["Leave Shadow Ball"] = {
446626,
},
["Worldbreaker Rampage [DNT]"] = {
446634,
},
["Prismatic Codex"] = {
446635,
446651,
449800,
454537,
462478,
1215222,
},
["Mass Teleportation"] = {
446636,
},
["Shadecaster: Anub'arak"] = {
446638,
},
["[DNT] Player Control - Aura - Jump Override"] = {
446642,
},
["[DNT] Player Control - Cast - Jump Override - Lock Jump"] = {
446643,
},
["[DNT] Player Control - Cast - Cancel All Control Auras"] = {
446644,
},
["Double Impact"] = {
446646,
446664,
},
["Torch Toss (land) 2.0"] = {
446652,
},
["Braziers Hit! 2.0"] = {
446654,
},
["<DNT> Invisible"] = {
446656,
467060,
},
["DUMMY - You're in Void! [DNT]"] = {
446659,
},
["Burn to Ash"] = {
446663,
},
["<DNT> Summon Bomb"] = {
446680,
446781,
446808,
1232753,
},
["Darkness Outburst"] = {
446682,
446683,
446684,
446688,
446692,
446843,
455902,
},
["Pouch of Weathered Harbinger Crests"] = {
446686,
},
["Mutation: Ravenous"] = {
446690,
},
["Pack of Runed Harbinger Crests"] = {
446691,
},
["Frenzy Pheromones"] = {
446693,
459256,
},
["Mutation: Necrotic"] = {
446694,
},
["Waxwick"] = {
446734,
},
["[DNT] Clear Clues"] = {
446735,
},
["[DNT] Pilgrim Clue 01"] = {
446736,
},
["[DNT] Pilgrim Clue 02"] = {
446737,
},
["[DNT] Pilgrim Clue 03"] = {
446738,
},
["[DNT] Pilgrim Clue 03 Credit"] = {
446739,
},
["[DNT] Pilgrim Clue 02 Credit"] = {
446740,
},
["[DNT] Pilgrim Clue 01 Credit"] = {
446741,
},
["Magmashell Crawler"] = {
446744,
},
["Speedy Mushroom"] = {
446747,
},
["[DNT] Chest Opening"] = {
446748,
},
["Burntram"] = {
446750,
},
["Shimmering Crystal Summon (DNT)"] = {
446751,
1214429,
},
["On Death Proc (DNT)"] = {
446752,
465884,
465885,
465909,
},
["Fathom Incher"] = {
446755,
},
["Knockdown and Quake [DNT]"] = {
446756,
},
["[DNT] Chest Closing"] = {
446757,
},
["Puntable Toy Summon CD [DNT]"] = {
446766,
},
["Subterranean Dartswog"] = {
446767,
},
["Troglofrog"] = {
446768,
},
["Carrying Bench [DNT]"] = {
446770,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - Cover"] = {
446774,
},
["Zee-Zee Name Override"] = {
446775,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Example - OnHit"] = {
446777,
},
["[DNT] Player Action - Cast - Smart AreaTrigger Attack - Spawn AreaTrigger"] = {
446778,
},
["Oppressive Orator's Larynx"] = {
446787,
446822,
},
["Starkstripe Hopper"] = {
446791,
},
["[DNT] Cracker Open Visual"] = {
446795,
},
["Fragrant Stonelamb"] = {
446796,
},
["Sandstone Mosswool"] = {
446797,
},
["Lil' Moss Rosy"] = {
446798,
},
["Cobalt Mosswool"] = {
446799,
},
["Shale Mosswool"] = {
446800,
},
["Loamy"] = {
446801,
},
["Tasty Juices"] = {
446805,
},
["Gear-A-Rang Serration"] = {
446811,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 01 (RPS)"] = {
446812,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 02 (RPS)"] = {
446813,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 03 (RPS)"] = {
446814,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 04 (RPS)"] = {
446815,
},
["[DNT] 11.0 Z1 - Max Level - 03 - Random Pilgrim Chats - 05 (RPS)"] = {
446816,
},
["[DNT] Hold Lantern"] = {
446818,
},
["Rak-Ush Threadling"] = {
446820,
},
["[DNT] Brennok Summon"] = {
446825,
},
["[DNT] Maintain Brennok Summon"] = {
446826,
},
["Inky Blackness [DNT]"] = {
446827,
},
["Coreway Speed-Up FX"] = {
446828,
},
["[DNT] Cancel Inky Black"] = {
446829,
},
["(DNT) Jaina and Thrall arrive in Dornogal"] = {
446830,
},
["Infectious Bile"] = {
446831,
446844,
446845,
446846,
},
["Infusion of Poison"] = {
446832,
},
["Amorphous Relic"] = {
446835,
456620,
459051,
459052,
459055,
459056,
459060,
459061,
472120,
472195,
},
["[DNT] Stranded Pilgrim Aura"] = {
446840,
},
["[DNT] 11.0 Z1 - Max Level - 04B - Pilgrim Buddy (RPS)"] = {
446854,
},
["[DNT] Ping Rescuer"] = {
446856,
},
["Summon Stormrook"] = {
446857,
460615,
462790,
},
["Whirling Sweep"] = {
446862,
446863,
446872,
},
["Moth Perch"] = {
446864,
},
["Unbound Spoils Open"] = {
446869,
},
["Detection (DNT)"] = {
446871,
},
["GENERIC - Cosmetic Use Standing Loop"] = {
446873,
},
["<DNT> Tracking"] = {
446874,
1299479,
},
["Alyza Ping - Go Home (DNT)"] = {
446876,
},
["Ki'katal the Harvester"] = {
446878,
},
["Immitate"] = {
446885,
},
["Nerubian Fortitude"] = {
446886,
446887,
},
["Elemental Pearl"] = {
446892,
},
["Carrying [DNT]"] = {
446895,
},
["Fungarian Chest (DNT)"] = {
446900,
},
["[DNT] Stranded Pilgrim Fade"] = {
446903,
},
["[DNT] Stranded Pilgrim Trigger Fade"] = {
446904,
},
["Alyza Can go on adventures (DNT)"] = {
446905,
},
["Alyza Ping - Quest Complete (DNT)"] = {
446907,
},
["[DNT] Council of Dornogal Renown Unlock"] = {
446910,
},
["Shoulder Marsuul"] = {
446911,
},
["Give Elemental Pearl"] = {
446914,
},
["Start Conversation: Noblegarden - Spring Collector - Talking Heads [DNT]"] = {
446922,
447217,
},
["Duskweave Bolt"] = {
446927,
},
["Dawnweave Bolt"] = {
446928,
},
["Weavercloth Bolt"] = {
446929,
},
["Grips of the Woven Dawn"] = {
446930,
},
["Treads of the Woven Dawn"] = {
446931,
},
["Gloves of the Woven Dusk"] = {
446932,
},
["Slippers of the Woven Dusk"] = {
446933,
},
["Warm Sunrise Bracers"] = {
446934,
457629,
},
["Cool Sunset Bracers"] = {
446935,
455524,
},
["Consecrated Slippers"] = {
446937,
},
["Consecrated Cuffs"] = {
446938,
},
["Consecrated Cord"] = {
446939,
},
["Consecrated Cloak"] = {
446940,
},
["Consecrated Hood"] = {
446941,
},
["Consecrated Robe"] = {
446942,
},
["Consecrated Leggings"] = {
446943,
},
["Consecrated Mantle"] = {
446944,
},
["Consecrated Gloves"] = {
446945,
},
["Pioneer's Cloth Slippers"] = {
446955,
},
["Pioneer's Cloth Cuffs"] = {
446956,
},
["Pioneer's Perfected Cord"] = {
446957,
},
["Pioneer's Perfected Cloak"] = {
446958,
},
["Pioneer's Perfected Hood"] = {
446959,
},
["Pioneer's Cloth Robe"] = {
446960,
},
["Pioneer's Perfected Leggings"] = {
446961,
},
["Pioneer's Perfected Mantle"] = {
446962,
},
["Pioneer's Perfected Gloves"] = {
446963,
},
["Weavercloth Gardening Hat"] = {
446964,
},
["Weavercloth Fishing Cap"] = {
446965,
},
["Weavercloth Enchanter's Hat"] = {
446966,
},
["Weavercloth Tailor's Coat"] = {
446967,
},
["Weavercloth Alchemist's Robe"] = {
446968,
},
["Weavercloth Chef's Hat"] = {
446969,
},
["Artisan Gardening Hat"] = {
446970,
},
["Artisan Fishing Cap"] = {
446971,
},
["Artisan Enchanter's Hat"] = {
446972,
},
["Artisan Alchemist's Robe"] = {
446973,
},
["Artisan Chef's Hat"] = {
446974,
},
["Artisan Tailor's Coat"] = {
446975,
},
["Weavercloth Bag"] = {
446976,
},
["Dawnweave Reagent Bag"] = {
446977,
},
["Weavercloth Reagent Bag"] = {
446978,
},
["Duskweave Bag"] = {
446979,
},
["Concoctor's Clutch"] = {
446982,
},
["Ignition Satchel"] = {
446983,
},
["Hideshaper's Workbag"] = {
446984,
455979,
},
["Magically \"Infinite\" Messenger"] = {
446985,
456873,
},
["Prodigy's Toolbox"] = {
446986,
},
["Darkmoon Duffle"] = {
446987,
455664,
464590,
},
["Gardener's Seed Satchel"] = {
446988,
456164,
},
["Excavator's Haversack"] = {
446989,
},
["Jeweler's Purse"] = {
446990,
},
["Dawnthread Lining"] = {
446991,
457665,
457666,
457667,
457669,
},
["Duskthread Lining"] = {
446992,
457674,
457675,
457677,
457681,
},
["Preserving Embroidery Thread"] = {
446995,
},
["Bright Polishing Cloth"] = {
446996,
},
["Weavercloth Embroidery Thread"] = {
446997,
},
["Gritty Polishing Cloth"] = {
446998,
},
["Weavercloth Spellthread"] = {
446999,
457624,
457625,
457626,
},
["Sunset Spellthread"] = {
447000,
457621,
457622,
457623,
},
["Daybreak Spellthread"] = {
447001,
457615,
457616,
457617,
457618,
457619,
457620,
},
["Weavercloth Bandage"] = {
447002,
462166,
},
["[DNT] Ausgazur Holding Gems"] = {
447004,
},
["Reins [DNT]"] = {
447006,
},
["Meek Bloodlasher"] = {
447008,
},
["Nightfarm Growthling"] = {
447009,
},
["Ghostcap Menace"] = {
447010,
},
["Blightbud"] = {
447012,
},
["Junk [DNT]"] = {
447013,
},
["Chester"] = {
447016,
},
["[DNT] Advance Waiting Miner"] = {
447017,
},
["Cracked Mandible"] = {
447018,
},
["Snapped Angler"] = {
447020,
},
["[DNT] Miner Wait"] = {
447021,
},
["[DNT] Stop Waiting Miner"] = {
447022,
},
["Kobyss Chest (DNT)"] = {
447026,
},
["Ensemble: Black Tropical Beachwear"] = {
447027,
},
["Ensemble: Blue Tropical"] = {
447028,
},
["Ensemble: Pink Tropical"] = {
447029,
},
["Ensemble: Sunny Tropical Beachwear"] = {
447030,
},
["Pillar of Might"] = {
447034,
447035,
447044,
447050,
447053,
447058,
447194,
},
["Force Summoner to Ride Stormrook"] = {
447038,
453075,
462800,
},
["[DNT] Thunder Elemental Alpha"] = {
447039,
},
["[DNT]Lit up Candle"] = {
447045,
447048,
},
["Secret Ingredient"] = {
447046,
447056,
447060,
447135,
447136,
447167,
447182,
447183,
},
["<DNT> Test"] = {
447052,
453293,
453295,
453297,
454580,
1245111,
},
["Massive Candle"] = {
447055,
},
["Smoldering Cinderbee"] = {
447057,
},
["Bloodshatter Toxin"] = {
447062,
447070,
447071,
},
["Commence Duel"] = {
447063,
447065,
464146,
464147,
},
["(DNT) Horde Embassy Movers"] = {
447064,
},
["Mead-mad!"] = {
447072,
458830,
},
["Equip Earthen Armor"] = {
447073,
447080,
447084,
447089,
447090,
447116,
447117,
447121,
447122,
447123,
447124,
447125,
447126,
},
["Shattered Rocks"] = {
447074,
447078,
},
["Start Conversation if Both Quests Accepted [DNT]"] = {
447079,
},
["Return to Echo Isles"] = {
447083,
},
["Boskroot Cap"] = {
447086,
},
["KCtP: Burial Stones Placed [DNT]"] = {
447087,
},
["NOT USED ANYMORE"] = {
447092,
},
["Ravenous Scarab"] = {
447093,
447097,
447134,
},
["Spy Camera"] = {
447094,
449642,
449643,
},
["Abandon Vehicle [DNT]"] = {
447096,
447209,
448074,
1255173,
},
["KCtP: Barrowstone 1 Collected [DNT]"] = {
447098,
},
["KCtP: Barrowstone 2 Collected [DNT]"] = {
447100,
},
["KCtP: Barrowstone 3 Collected [DNT]"] = {
447101,
},
["KCtP: Barrowstone 4 Collected [DNT]"] = {
447102,
},
["Synergic Step (Stacks)"] = {
447114,
},
["Synergic Step (Scale Aura)"] = {
447115,
},
["Synergic Step (Scale)"] = {
447118,
},
["Poison Glob"] = {
447127,
447129,
447133,
1227458,
},
["Thriving Vegetation"] = {
447131,
447132,
},
["War Pheromones"] = {
447137,
},
["Pulverizing Pounce"] = {
447139,
447141,
447145,
},
["[PH] Firebee Mount (Grey Skin, Silver Saddle)"] = {
447149,
},
["Soaring Meaderbee"] = {
447151,
},
["Predation Threads"] = {
447153,
447165,
447170,
447175,
447178,
450192,
450195,
450213,
456526,
456529,
456531,
456537,
460687,
460693,
460694,
461821,
461822,
461983,
},
["[PH] Firebee Mount (White Skin, White Saddle)"] = {
447156,
},
["Raging Cinderbee"] = {
447160,
},
["[PH] Firefly2 Mount (Yellow)"] = {
447161,
},
["Brightshade Potion of Many Limbed Strength"] = {
447168,
},
["Death Mask"] = {
447169,
448792,
449838,
464257,
},
["Elder Glowmite"] = {
447173,
},
["Death Cloak"] = {
447174,
463597,
1245824,
1250402,
1250403,
},
["Cyan Glowmite"] = {
447176,
},
["[DNT] Recitation Active"] = {
447179,
},
["Suffocating Strands"] = {
447180,
},
["[PH] Firefly2 Mount (Purple)"] = {
447181,
},
["Aquamarine Swarmite"] = {
447185,
},
["<DNT> Citizen"] = {
447186,
447191,
447196,
447197,
447199,
},
["Rend Void"] = {
447187,
447202,
447205,
1281549,
1281550,
1281551,
},
["Nesting Swarmite"] = {
447189,
},
["Shadowed Swarmite"] = {
447190,
},
["[DNT] Cancel Recitation Auras - Demon"] = {
447192,
},
["[DNT] Cancel Recitation Auras"] = {
447193,
},
["Swarmite Skyhunter"] = {
447195,
},
["[DNT] Test Stratholme Live-Side (Main Gate)"] = {
447198,
},
["Cosmetic Aura: Crab on Head [DNT]"] = {
447200,
},
["<DNT> Ping"] = {
447201,
1229366,
1237580,
1270922,
},
["Pheromone Aura - Visuals [DNT]"] = {
447212,
},
["Alunira"] = {
447213,
},
["[PH] Gryphon_Air_Mount (White Skin, Gold Saddle)"] = {
447214,
},
["Unravel Mind"] = {
447216,
451807,
},
["Boss Summon Ceremony"] = {
447218,
},
["In the Clear [DNT]"] = {
447219,
},
["Boss Summon Ceramony"] = {
447220,
},
["Keep Listening"] = {
447221,
},
["Start Conversation: Noblegarden - Spring Gatherer - Talking Heads [DNT]"] = {
447222,
},
["[DNT] Recitation Override"] = {
447225,
},
["LOS"] = {
447227,
},
["See Treasures (DNT)"] = {
447229,
},
["Skarden Spawn RP"] = {
447230,
451728,
},
["[DNT] Pause Recitation"] = {
447234,
},
["Lost Mosswool"] = {
447235,
447410,
447428,
448292,
},
["Sacred Word"] = {
447246,
},
["Hold Torch [DNT]"] = {
447248,
1304436,
},
["Disolve In"] = {
447249,
},
["Radiant Aura"] = {
447250,
},
["[DNT] Summon Orweyna Q07b"] = {
447251,
447253,
},
["Forge's Reckoning"] = {
447258,
},
["RP Chat Bubble [DNT]"] = {
447276,
470112,
470120,
470123,
},
["[DNT] Barrel Hat"] = {
447277,
},
["Creature Chest (DNT)"] = {
447305,
},
["Kobold Chest (DNT)"] = {
447306,
},
["Nerubian Chest (DNT)"] = {
447307,
},
["Arathor Chest (DNT)"] = {
447308,
},
["Scour Through Scrap"] = {
447310,
},
["Pilfer Through Parts"] = {
447311,
},
["Invent"] = {
447312,
},
["Disassemble Invention"] = {
447313,
},
["Studious Brilliance Expeditor"] = {
447314,
},
["Overclocked Idea Generator"] = {
447315,
},
["Supercharged Thought Enhancer"] = {
447316,
},
["Dangerous Distraction Inhibitor"] = {
447317,
},
["Blasting Bracers"] = {
447318,
},
["Venting Vambraces"] = {
447319,
},
["Whirring Wristwraps"] = {
447320,
},
["Clanking Cuffs"] = {
447321,
},
["Spring-Loaded Bismuth Fabric Cutters"] = {
447322,
},
["Spring-Loaded Aqirite Fabric Cutters"] = {
447323,
},
["Bismuth Brainwave Projector"] = {
447324,
},
["Aqirite Brainwave Projector"] = {
447325,
},
["Bismuth Fisherfriend"] = {
447326,
},
["Aqirite Fisherfriend"] = {
447327,
},
["Lapidary's Bismuth Clamps"] = {
447328,
},
["Lapidary's Aqirite Clamps"] = {
447329,
},
["Bismuth Miner's Headgear"] = {
447330,
},
["Aqirite Miner's Headgear"] = {
447331,
},
["Bismuth-Fueled Samophlange"] = {
447332,
},
["Aqirite Fueled Samophlange"] = {
447333,
},
["Miner's Bismuth Hoard"] = {
447334,
},
["Miner's Aqirite Hoard"] = {
447335,
},
["Handful of Bismuth Bolts"] = {
447336,
},
["Whimsical Wiring"] = {
447337,
},
["Gyrating Gear"] = {
447338,
},
["Safety Switch"] = {
447339,
},
["Chaos Circuit"] = {
447340,
},
["Entropy Enhancer"] = {
447341,
},
["Potion Bomb of Speed"] = {
447342,
453040,
453051,
},
["Potion Bomb of Recovery"] = {
447343,
453162,
453166,
},
["Potion Bomb of Power"] = {
447344,
453205,
453245,
},
["Tinker: Earthen Delivery Drill"] = {
447350,
},
["Tinker: Heartseeking Health Injector"] = {
447351,
},
["P.0.W. x2"] = {
447352,
},
["Serrated Cogwheel"] = {
447353,
},
["Overclocked Cogwheel"] = {
447354,
},
["Impeccable Cogwheel"] = {
447355,
},
["Adjustable Cogwheel"] = {
447356,
},
["Recalibrated Safety Switch"] = {
447357,
},
["Blame Redirection Device"] = {
447358,
454450,
454454,
},
["Complicated Fuse Box"] = {
447360,
454455,
},
["Pouch of Pocket Grenades"] = {
447361,
453503,
453508,
},
["Concealed Chaos Module"] = {
447362,
},
["Energy Redistribution Beacon"] = {
447363,
455147,
455157,
455227,
455228,
},
["Irresistible Red Button"] = {
447364,
453949,
453959,
453964,
},
["Pausing Pylon"] = {
447365,
452993,
453003,
},
["Algari Repair Bot 11O"] = {
447367,
453942,
},
["Portable Profession Possibility Projector"] = {
447368,
},
["Defective Escape Pod"] = {
447370,
452311,
},
["Filmless Camera"] = {
447371,
455023,
},
["Wormhole Generator: Khaz Algar"] = {
447372,
},
["Crowd Pummeler 2-30"] = {
447373,
448186,
},
["Box o' Booms"] = {
447374,
},
["Acolyte's Goggles"] = {
447375,
},
["Spelunker's Goggles"] = {
447376,
},
["Tracker's Goggles"] = {
447377,
},
["Dredger's Goggles"] = {
447378,
},
["4UT0-41M3R"] = {
447379,
},
["Fatal Nightmare"] = {
447380,
447381,
447382,
447383,
462434,
462435,
},
["[DNT] Resting Miner Kill Credit"] = {
447384,
},
["Summon Goblin (DNT)"] = {
447387,
},
["Goblin Vignette Chest (DNT)"] = {
447388,
},
["Lucky 7 Dice"] = {
447389,
},
["Reno's Random Reactions"] = {
447393,
},
["[DNT] Cosmetic - Excavate Mind"] = {
447394,
},
["(DNT) Kill Credit: Alliance  Banner Placed"] = {
447398,
},
["Sentinel Swarm"] = {
447399,
},
["Infesting Maw"] = {
447400,
447404,
},
["[DNT]Slime Propagation"] = {
447402,
448037,
},
["Vicious Skyflayer"] = {
447405,
449325,
},
["[DNT] Test Dire Maul East"] = {
447407,
},
["Wrest"] = {
447411,
447440,
450191,
450199,
450343,
450345,
450357,
452096,
452100,
456519,
456521,
459957,
459958,
461820,
},
["Pearlescent Goblin Wave Shredder"] = {
447413,
},
["[DNT] Cosmetic - Grimweave Cage"] = {
447414,
},
["[DNT]Slime Adherence"] = {
447416,
},
["Slime Adherence"] = {
447417,
448034,
448038,
448080,
},
["Diagnostics Scan"] = {
447418,
},
["Scan Visual Test"] = {
447420,
},
["Summon Waterpool - Personal Boss"] = {
447421,
},
["Summon Waterpool Melee"] = {
447422,
},
["Summon Waterpool - Ranged"] = {
447423,
},
["Summon Waterpool - Caster"] = {
447424,
},
["[DNT] Kill Credit - Pheromones"] = {
447430,
},
["[DNT] Kill Credit - Broken Flask"] = {
447432,
},
["[DNT] Remove Item - Broken Venom Flask"] = {
447437,
},
["[DNT] Remove Item - Pheromones"] = {
447438,
},
["(DNT) Kill Credit: Alliance  Decorations Placed"] = {
447442,
},
["Entropic Rift"] = {
447444,
447445,
447448,
450193,
459314,
},
["Cherry Blossom Trail"] = {
447446,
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
["[DNT] Cosmetic - Nerubian - Channel Webbing Effect - ChannelDirected from Flyer"] = {
447453,
},
["Broodmother's Screech"] = {
447458,
},
["Paralyzing Waves"] = {
447462,
447492,
447529,
451607,
452086,
},
["[PH] MoleMount (Pink Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
447466,
},
["Ensemble: Black Tropical Swimwear"] = {
447468,
},
["[DNT]Strength Potion Override"] = {
447470,
},
["Cognitive Scan"] = {
447473,
},
["Containment Program"] = {
447474,
},
["(DNT) Alliance Embassy Movers"] = {
447476,
},
["Attuned to the Deeps"] = {
447479,
447489,
447904,
448241,
448242,
},
["[DNT] Containment Knockback - Cancel Vehicles"] = {
447481,
},
["[DNT] Play Scene 01"] = {
447484,
},
["[DNT] Cancel Play Scene 01"] = {
447488,
448523,
472979,
1217018,
},
["<DNT> Fade to Black"] = {
447494,
1300210,
1300331,
},
["Volatile Acid Splash"] = {
447495,
},
["Awakening Scan"] = {
447497,
},
["Dangerous Skies"] = {
447498,
456486,
},
["Cobalt Ramolith"] = {
447499,
},
["Necrotic Burn"] = {
447500,
1277777,
},
["Granite Ramolith"] = {
447501,
},
["Alabaster Stonecharger"] = {
447502,
},
["Bedrock Stonecharger"] = {
447503,
},
["Carrying Sextant"] = {
447512,
},
["Wrecked"] = {
447513,
},
["Dummy Area Aura 2"] = {
447514,
},
["[DNT] Summon: Haimaz"] = {
447515,
},
["[DNT] Maintain Summon: Haimaz"] = {
447516,
},
["Summon Coastal - Melee"] = {
447517,
},
["[DNT] Activate Scanner"] = {
447518,
},
["[DNT] Grimlurk Slain Ping"] = {
447520,
},
["Discordant Song"] = {
447521,
},
["Summon Coastal - Ranged"] = {
447522,
},
["Summon Coastal - Caster"] = {
447523,
},
["Summon Coastal - Personal Boss"] = {
447526,
},
["[DNT] Deactivate Scanner"] = {
447536,
},
["[DNT] Unseeming Shift - 5 Stacks"] = {
447541,
447543,
457268,
},
["[DNT] Destroy Extractor"] = {
447542,
},
["[DNT] Name Override: Haimaz"] = {
447552,
},
["Synchronize Cogwheel Gem"] = {
447558,
},
["Synchronize Meta Gem"] = {
447559,
},
["Synchronize Tinker Gem"] = {
447560,
},
["Spotlight for Memory RP [DNT]"] = {
447575,
469015,
},
["Cancel RP and everything [DNT]"] = {
447576,
},
["Bulwark of the Black Ox"] = {
447592,
447593,
447594,
447595,
447597,
447598,
447599,
},
["Bulwark of the Black ox"] = {
447596,
},
["Kah, King of the Deeps"] = {
447867,
},
["Algari Treatise on Inscription"] = {
447868,
},
["Fine Egg Powder"] = {
447869,
},
["Everything-on-a-Stick"] = {
447870,
},
["Protein Slurp"] = {
447871,
456576,
},
["Spongey Scramble"] = {
447872,
},
["Secret Sauce"] = {
447873,
},
["Little Buddy Biscuits"] = {
447874,
},
["Azj-Kahet Special"] = {
447875,
456578,
},
["Ghoulfish Delight"] = {
447876,
},
["NYI NAME NEEDED"] = {
447877,
447879,
447880,
447881,
447882,
447883,
447884,
447885,
447886,
447887,
},
["Shadow-Infused Gumbo"] = {
447878,
},
["Hideseeker's Tote"] = {
447888,
456864,
},
["[DNT] Rescued Lisky Teleport in"] = {
447897,
},
["Slim"] = {
447900,
},
["Sir Shady Mrrgglton Junior"] = {
447902,
},
["Umbral Amalgam"] = {
447903,
},
["[DNT] Recitation Complete - Demon"] = {
447905,
},
["Molten Mortar"] = {
447909,
447918,
449153,
449154,
453059,
},
["[DNT] Ping Miners"] = {
447919,
},
["Clay Stonecharger"] = {
447933,
},
["Sandstone Ramolith"] = {
447934,
},
["[DNT] Queue String 01"] = {
447936,
},
["[PH] CaveBorerWormMount (Blue Skin, Purple Saddle)"] = {
447938,
},
["[DNT] Queue String 02"] = {
447939,
},
["[DNT] Queue String 03"] = {
447940,
},
["[DNT] Queue String 04"] = {
447941,
},
["[DNT] Queue String 05"] = {
447942,
},
["[DNT] Queue String 06"] = {
447943,
},
["[DNT] Queue String 07"] = {
447944,
},
["[DNT] Queue String 08"] = {
447945,
},
["[DNT] Queue String 09"] = {
447946,
},
["[DNT] Queue String 10"] = {
447948,
},
["Weak Lionfish"] = {
447951,
448022,
},
["[PH] CaveBorerWormMount (Forest Skin, Blue Saddle)"] = {
447956,
},
["Ferocious Jawcrawler"] = {
447957,
},
["[PH] CaveBorerWormMount (Nocturne Skin, Red Saddle)"] = {
447958,
},
["Ride Along - Enabled"] = {
447959,
},
["Ride Along - Inactive"] = {
447960,
},
["Stance - Surekian Flourish"] = {
447962,
},
["[DNT] Queue Advance"] = {
447964,
},
["Gloom Touch"] = {
447965,
447967,
447972,
455086,
455091,
455099,
464055,
464056,
465111,
465112,
},
["Unifying Flames"] = {
447968,
},
["Plump Snapclaw"] = {
447969,
},
["[DNT] Gems Vendor Spawn Spell - Init"] = {
447971,
},
["[DNT]Speed Potion Override"] = {
447973,
},
["Name Change [DNT]"] = {
447974,
1241354,
1241471,
1241472,
1241473,
1241474,
1241475,
1241476,
1241477,
1241478,
1241479,
1241480,
1241481,
1241482,
1241483,
1241484,
1241485,
1241486,
1241487,
1241488,
1241489,
1241490,
1241491,
1241492,
1241493,
1241494,
1241495,
1241496,
1241497,
1241498,
1241499,
1254356,
},
["Brightshade Potion of Skittering Speed"] = {
447975,
},
["Brightshade Potion of Chitinous Defense"] = {
447976,
},
["[DNT]Defense Potion Override"] = {
447977,
},
["Stance - Surekian Decimation"] = {
447978,
},
["Gloom Blast"] = {
447983,
},
["Inner Song"] = {
447989,
},
["Anomaly Purge Protocol"] = {
447992,
},
["Sleeping Sleep - Flayer Alternate"] = {
447994,
},
["Radiating Gloom"] = {
447999,
448006,
451420,
451445,
451450,
451459,
451460,
},
["Cosmetic - Submerged (Emerge on Cancel)"] = {
448003,
},
["Ride Desk"] = {
448004,
},
["[DNT] Test Zul'Farrak"] = {
448007,
},
["Arrow Visual"] = {
448008,
458426,
458428,
},
["Alchemical Innards Sack"] = {
448009,
462572,
},
["Call Over"] = {
448010,
},
["[DNT] Conditional Send Event"] = {
448011,
},
["[DNT] Ping Miners - Demon"] = {
448019,
},
["Gloom Eruption"] = {
448033,
448041,
448046,
448089,
448848,
456215,
457032,
457075,
457088,
457096,
457146,
457338,
457400,
463042,
},
["Stance - Surekian Barrage"] = {
448036,
},
["tobedeleted (DNT)"] = {
448039,
},
["Bestow Light"] = {
448040,
448086,
448087,
448088,
},
["[DNT] \"Here's the Plan\" - Bag of Betelsnax kill credit + conversation"] = {
448043,
},
["Delayed Credit [DNT]"] = {
448044,
448045,
},
["No Autoattack"] = {
448051,
},
["Cosmetic Aura: On Fire, No Smoke [DNT]"] = {
448052,
},
["Abyssal Corruption"] = {
448057,
448064,
},
["Hex of Abhorrence"] = {
448060,
448099,
448100,
},
["Ping Skiff - Obj Complete"] = {
448061,
},
["Clone Despawn [DNT]"] = {
448063,
},
["Honeyspit"] = {
448067,
},
["Weak Lionfish - Treasure Tracking"] = {
448073,
},
["[DNT] Haimaz Visible Aura"] = {
448079,
},
["Surekian Decimation"] = {
448090,
},
["Player Experience"] = {
448095,
448400,
1247234,
1260881,
1261502,
},
["Twilight Vortex"] = {
448101,
448103,
448104,
},
["[DNT] Throw Hammer and Shield - 1"] = {
448108,
},
["[DNT] Throw Hammer and Shield - 2"] = {
448110,
},
["Silken Trap"] = {
448111,
448116,
448250,
},
["[DNT] Throw Axe - 1"] = {
448112,
},
["[DNT] Throw Axe - 2"] = {
448113,
},
["[DNT] Throw Spear - 1"] = {
448114,
458156,
},
["[DNT] Throw Spear - 2"] = {
448115,
},
["[DNT] Throw Crossbow- 1"] = {
448117,
},
["[DNT] Throw Crossbow - 2"] = {
448118,
},
["Sublimation"] = {
448119,
},
["Ensemble: Tropical Sunrise Swimwear"] = {
448120,
},
["Ensemble: Pink Tropical Swimwear"] = {
448121,
},
["Ensemble: Sunny Tropical Swimwear"] = {
448123,
},
["Siphon Black Blood"] = {
448125,
},
["Generate Wormhole"] = {
448126,
1247149,
},
["Portal to Isle of Dorn"] = {
448128,
},
["Portal to Ringing Deeps"] = {
448129,
},
["Portal to Hallowfall"] = {
448130,
},
["Portal to Azj-Kahet"] = {
448131,
},
["Portal to Undermine"] = {
448132,
474404,
1222984,
},
["Wormhole Generator Teleport"] = {
448133,
},
["Oust"] = {
448147,
448151,
450149,
451408,
451410,
1271142,
},
["Fade Ping"] = {
448153,
},
["Shockwave Tremors"] = {
448155,
},
["[DNT] Liadrin at End"] = {
448163,
},
["[DNT] Arathi's End - Q03 - Area - Summon Faerin Lothar"] = {
448164,
},
["[DNT] Shadow Dissolve In"] = {
448168,
},
["Floral Decoration"] = {
448169,
},
["Gloom Orbs"] = {
448171,
448175,
448176,
448178,
462976,
462982,
},
["Sturdy Webbing"] = {
448174,
},
["Armored Shell"] = {
448179,
},
["[DNT] Trollbane at End"] = {
448182,
},
["[DNT] Teleport to Boss Room"] = {
448183,
},
["Slime Propagation"] = {
448185,
},
["[DNT] Teleport Out Of Boss Room"] = {
448187,
464308,
},
["Machine Defense Unit 1-11"] = {
448188,
},
["[DNT] Front of the Line"] = {
448189,
},
["Lava Glob Lobbing"] = {
448190,
},
["Kill Credit: Priest Potion"] = {
448191,
},
["Kill Credit: Teacher Potion"] = {
448192,
},
["Kill Credit: Worker Potion"] = {
448193,
},
["Cosmic Missiles"] = {
448194,
448234,
448237,
460056,
460344,
460345,
460346,
460380,
460381,
},
["Shadow Teleport Visual Only"] = {
448198,
},
["[DNT] Axe Aura"] = {
448201,
},
["[DNT] Spear Aura"] = {
448202,
},
["[DNT] Crossbow Aura"] = {
448203,
},
["[DNT] Hammer and Shield Aura"] = {
448204,
},
["Equip Earthen Weapons"] = {
448205,
459397,
},
["Obliterate Prototype"] = {
448206,
},
["Drill Activate Explosion [DNT]"] = {
448209,
},
["Expel Webs"] = {
448211,
448213,
448215,
},
["Shell Refuge"] = {
448212,
},
["Equip Earthen Bags"] = {
448221,
448222,
},
["Mucus Spray"] = {
448224,
},
["Friendly Thak"] = {
448236,
},
["Revolting Volley"] = {
448247,
448248,
},
["Call for Aid"] = {
448251,
463103,
463110,
},
["Spear Stalker Visual (Impact)"] = {
448252,
},
["[ASC] Airship Stuck Cutscene"] = {
448256,
},
["Entangling Outburst"] = {
448257,
},
["[DNT] Stop Earthen Trainee Duel"] = {
448258,
},
["[DNT] Arathi's End - Q03 - Area - Summon Monte Gazlowe"] = {
448264,
},
["[PH] Firebee Mount (Blue Variant)"] = {
448265,
},
["Friendly Thak - Treasure Tracking"] = {
448266,
},
["[DNT] Arathi's End - Q03 - Faerin Lothar Guardian Aura"] = {
448267,
},
["[DNT] Arathi's End - Monte Gazlowe Guardian Aura"] = {
448268,
},
["Burrowing Charge"] = {
448269,
448270,
448271,
448274,
1299130,
1299135,
1300083,
},
["In Need of Aid"] = {
448272,
},
["Ping Faerin"] = {
448273,
460266,
463144,
463424,
},
["Light Cooldown"] = {
448275,
},
["Arsenal: Blazing Felfire Armaments"] = {
448277,
},
["Inner Quietus"] = {
448278,
1271482,
},
["Voidwound"] = {
448279,
},
["Rearrange Notes"] = {
448280,
448282,
},
["Hang"] = {
448284,
},
["Explorer's Medical Journal"] = {
448286,
454578,
},
["Explorer's Ammunition Journal"] = {
448287,
454579,
},
["[DNT] Ready to Sabotage"] = {
448290,
},
["[DNT] Sabotage"] = {
448291,
448296,
448299,
},
["2 Aura Periodic Talk>Laugh (STRINGID target) [DNT]"] = {
448293,
},
["2 [DNT] Conversation Ping"] = {
448294,
},
["[DNT] Bombing Run Lockout Aura"] = {
448298,
},
["Echoing Connection"] = {
448300,
448303,
449613,
452215,
453990,
462692,
462693,
462698,
462699,
},
["Lost Mosswool - Treasure Tracking"] = {
448301,
},
["[DNT] Sabotaged"] = {
448302,
},
["Water Elementall - Treasure Tracking"] = {
448304,
},
["Ping Mount [DNT]"] = {
448316,
},
["[DNT] Teleport In - .5 sec In/Out Fade Black"] = {
448317,
},
["[DNT] Teleport Out - .5 sec In/Out Fade Black"] = {
448318,
464305,
},
["Mushroom Cap - Treasure Tracking"] = {
448319,
},
["Airship Fast Mover"] = {
448322,
465200,
1230352,
},
["[DNT] Slagshell Aggro Ping"] = {
448330,
},
["Thwack!"] = {
448341,
473149,
1217638,
},
["Placing Betelsnax"] = {
448342,
},
["\"BOOM Treats!\" - Summon Bomb Beetle"] = {
448344,
},
["Channel: Dark Water Magic, Hands Precast, Self"] = {
448345,
},
["Caustic Webbing"] = {
448346,
},
["Glacial Detonation"] = {
448347,
449015,
},
["Burning Cart"] = {
448348,
448353,
448374,
448375,
448376,
448377,
448410,
448411,
448412,
448417,
448421,
},
["Start Ch1 [DNT]"] = {
448349,
},
["Marrlok"] = {
448355,
},
["Guardians: Theleon (DNT)"] = {
448356,
},
["[DNT] Test Stratholme Dead-Side (Service Entrance)"] = {
448357,
},
["Bluesberry Blast"] = {
448360,
},
["Combo Tracker [DNT]"] = {
448361,
},
["Combo Tracker Cancel [DNT]"] = {
448363,
},
["Death Masks"] = {
448364,
},
["Mangoro Madness"] = {
448367,
},
["Orange O-pocalypse"] = {
448368,
},
["Oyster Outbreak"] = {
448369,
},
["Scary Monster"] = {
448371,
448382,
448453,
},
["High Speaker Brinthe - Promotion - Title Override"] = {
448373,
},
["Bound by Fate"] = {
448378,
448379,
448383,
448385,
462852,
462855,
},
["[DNT] Storm Circle Screen Effect"] = {
448386,
},
["Face Bunny"] = {
448387,
},
["Reputation"] = {
448388,
472995,
1249784,
1260591,
},
["Satchel of Stormborn Seeds"] = {
448389,
},
["Companion Experience"] = {
448393,
461172,
461173,
461174,
464873,
1217109,
1217110,
1217111,
1217548,
1228437,
1239894,
1258623,
1258625,
1258626,
1258805,
1258939,
1258942,
1260883,
1261503,
1270604,
1277957,
1279348,
1286055,
},
["[DNT] Player In Combat"] = {
448413,
},
["Vehicle Preview [DNT]"] = {
448419,
},
["Teleport to Starting Loc (2s Delay) [DNT]"] = {
448422,
1248295,
},
["Teleport to Starting Loc [DNT]"] = {
448423,
1248296,
},
["[DNT] \"BOOM Treats!\" - Nerurbian Bomb Beetle - Visual - Bomb on Back"] = {
448425,
},
["Purchase Price"] = {
448426,
},
["Gigablast"] = {
448428,
449543,
},
["[DNT] 10FX Void Beam, Impact"] = {
448432,
},
["Surekian Grace"] = {
448433,
448436,
},
["[DNT] Leash Credit"] = {
448437,
},
["Translocate In"] = {
448439,
},
["Translocate Out"] = {
448440,
},
["Runic Shackles"] = {
448444,
},
["Scary Roar"] = {
448449,
448452,
},
["[DNT] Scrit Combat Bark Ping"] = {
448454,
},
["[DNT] Player In Combat Periodic"] = {
448455,
},
["Sticky"] = {
448457,
448459,
468955,
},
["Cosmic Apocalypse"] = {
448458,
448460,
448461,
448464,
},
["Taunting Flex"] = {
448463,
448470,
},
["Holo Beam"] = {
448466,
},
["Death Screech"] = {
448468,
448469,
},
["Kaiju Chomp"] = {
448474,
448477,
},
["ForceCast to Taplist (DNT)"] = {
448475,
448478,
452004,
452005,
},
["Scared Monster!"] = {
448479,
448481,
},
["Dark Carnage"] = {
448480,
448484,
450665,
450666,
},
["11.0 Z2 - Max Level - Q8 - PING - Zee-Zee Stationary - Quest Accept Conversation"] = {
448486,
},
["Worshipper's Protection"] = {
448488,
448489,
448494,
448505,
448512,
448617,
462514,
},
["Cancel - Feign Death"] = {
448490,
},
["[DNT]Guard Captain Suleyman Energy"] = {
448493,
},
["[DNT]High Priest Aemya Energy"] = {
448495,
},
["[DNT]Generic - Clear Energy"] = {
448497,
},
["[DNT] Cosmetic"] = {
448498,
449916,
452174,
464150,
1219302,
1221284,
1223427,
1223442,
1257985,
1297692,
1307580,
},
["[DNT]Generic Full Energy (15 sec)"] = {
448499,
},
["[DNT]Generic Full Energy (20 sec)"] = {
448500,
},
["[DNT]Generic Full Energy (25 sec)"] = {
448501,
},
["[DNT]Generic Full Energy (30 sec)"] = {
448502,
},
["[DNT]Generic Power Bar Color - Red/Rage"] = {
448503,
},
["[DNT]Generic Power Bar Color - Yellow/Energy"] = {
448504,
},
["[DNT]Generic Power Bar Color - Blue/Mana"] = {
448507,
},
["Skip Credit [DNT]"] = {
448513,
},
["Surekian Brutality"] = {
448519,
},
["Book of Light's Inspiration"] = {
448521,
448527,
},
["Storm Elemental Spawn VFX [DNT]"] = {
448525,
},
["BOOM!"] = {
448529,
448608,
448625,
473747,
},
["DEPRECATED Switch Piece"] = {
448544,
},
["Arrow 1 [DNT]"] = {
448550,
},
["Arrow 2 [DNT]"] = {
448551,
},
["Arrow 3 [DNT]"] = {
448552,
},
["Arrow 4 [DNT]"] = {
448553,
},
["Arrow Marker 2 [DNT]"] = {
448556,
},
["Arrow Marker 1 [DNT]"] = {
448557,
},
["Arrow Marker 3 [DNT]"] = {
448558,
},
["Arrow Marker 4 [DNT]"] = {
448559,
},
["Lane Beam [DNT]"] = {
448563,
},
["Pulsating Slime"] = {
448568,
448615,
448628,
},
["[DNT] Kill Cred for Bros"] = {
448578,
469163,
},
["Void Absorb"] = {
448580,
},
["Void Rock"] = {
448583,
452379,
},
["Floor is Undersea"] = {
448587,
448605,
448611,
448801,
448804,
},
["Beckon Drones"] = {
448588,
448599,
},
["[DNT] Heal Proc Value Print"] = {
448589,
},
["[DNT] Advance Waiting Trainee"] = {
448590,
},
["[DNT] Trainee Wait"] = {
448592,
},
["[DNT] Stop Waiting Trainee"] = {
448593,
},
["Playing Light's Gambit"] = {
448597,
},
["[DNT] Trigger Phase Transition Cover"] = {
448598,
1224843,
},
["Spellfire Spheres"] = {
448601,
449849,
},
["Spellfire Sphere"] = {
448604,
452321,
452323,
452326,
452328,
452331,
},
["[DNT] Dynamite"] = {
448606,
},
["Inciting Whisper"] = {
448607,
448616,
},
["Void Taint"] = {
448609,
1214747,
},
["Reckless Delivery"] = {
448619,
448920,
448935,
448983,
448987,
449090,
453827,
},
["[RP]Lit up Candle"] = {
448620,
},
["Channel: Dark Water Magic to Target, Target Empowered"] = {
448626,
},
["Enemy position"] = {
448631,
},
["Shield Stampede"] = {
448635,
448639,
448640,
448962,
448975,
464896,
},
["[DNT] Drill Explosion Delay"] = {
448636,
},
["Burrowing Tremors"] = {
448644,
448650,
},
["I made it!"] = {
448645,
},
["Floor is Lava Finished [dnt]"] = {
448646,
448844,
},
["[DNT] Correct Answer"] = {
448652,
},
["[DNT] The Assembly of the Deeps Renown Unlock"] = {
448654,
},
["Skardyn Curse"] = {
448655,
448690,
448713,
448715,
448780,
},
["[DNT] Remove Correct Answer Aura"] = {
448656,
},
["[DNT] Hallowfall Arathi Renown Unlock"] = {
448657,
},
["Invocation: Arcane Phoenix"] = {
448658,
},
["Arcane Phoenix"] = {
448659,
},
["Acid Bolt"] = {
448660,
448665,
449836,
},
["[DNT] Cosmetic Hearts"] = {
448661,
},
["Heated Pack"] = {
448662,
},
["Kobyss Cage"] = {
448664,
},
["Kablooey!"] = {
448666,
448681,
},
["Combo Flurry"] = {
448667,
448668,
448670,
},
["Phantom Reaping"] = {
448669,
},
["[DNT] Hammer and Shield"] = {
448671,
},
["[DNT] Spears"] = {
448676,
},
["[DNT] The Severed Threads Renown Unlock"] = {
448677,
},
["Widow's Undercrawler"] = {
448680,
},
["[PH] SpiderUndergroundMount (Green)"] = {
448682,
},
["[DNT] Axes"] = {
448683,
},
["Heritage Undercrawler"] = {
448685,
},
["Royal Court Undercrawler"] = {
448689,
},
["[DNT] Summon Chair"] = {
448719,
448720,
448721,
1252027,
1264960,
},
["Acidic Fallout"] = {
448723,
448728,
},
["Cleanse Grime"] = {
448727,
},
["Delayed Kill Credit [DNT]"] = {
448738,
448743,
},
["Mimic Treasure Chest (DNT)"] = {
448762,
},
["[DNT] Black Blood Burst"] = {
448778,
},
["Ensemble: Blue Diver Suit"] = {
448781,
},
["Ensemble: Deepest Depths Diver Suit"] = {
448782,
},
["[DNT] Swabbies Slain"] = {
448783,
},
["Ensemble: Green Diver Suit"] = {
448784,
},
["Ensemble: Copper Diver Suit"] = {
448785,
},
["Web Spool"] = {
448786,
448811,
448893,
449092,
449093,
449160,
449457,
449467,
},
["Old Earthen Texts"] = {
448788,
},
["[DNT] Dakash Knockback Prevention"] = {
448789,
},
["Sacred Toll"] = {
448791,
1246749,
},
["Worn Battle Guide"] = {
448795,
},
["Preserved Potions"] = {
448797,
},
["GUR Port (DNT)"] = {
448800,
448802,
448806,
},
["Bloodlust Proc Aura [DNT]"] = {
448803,
448805,
453582,
},
["[DNT]Braunpyke Resurrection"] = {
448808,
},
["Gutter Empowerment"] = {
448810,
},
["Cauterizing Candle"] = {
448815,
448819,
},
["Stinky Shoe"] = {
448821,
448823,
450757,
450760,
},
["Stinky Shoes"] = {
448822,
},
["Mole Cage"] = {
448825,
448826,
448827,
448829,
},
["Channel: Dark Water Magic, Hands Precast, UseStanding, Self"] = {
448839,
},
["Group Finder"] = {
448840,
},
["<DNT> Missile"] = {
448841,
1244530,
1245542,
},
["Arathi Kids - Hard Mode"] = {
448842,
},
["Blue Old God Fish Mount"] = {
448845,
},
["The Watcher in the Waves"] = {
448849,
},
["Kah, Legend of the Deep"] = {
448850,
},
["Underlight Corrupted Behemoth"] = {
448851,
},
["Defiling Outburst"] = {
448852,
},
["[DNT] Range Circles 10,15,30"] = {
448853,
},
["Drop Shipment"] = {
448855,
},
["Atomized Salien Slime"] = {
448856,
},
["Stout Rage"] = {
448859,
450777,
},
["Oathsworn Orders"] = {
448867,
},
["Lucky Cursed Potion"] = {
448868,
459271,
},
["Strange Pheremones"] = {
448869,
},
["Rock Spike"] = {
448870,
448877,
448882,
},
["Summon Ancient Falls - Caster"] = {
448871,
},
["Summon Ancient Falls - Ranged"] = {
448872,
},
["Summon Ancient Falls - Melee"] = {
448874,
},
["Summon Candlemass Quarry - Caster"] = {
448875,
},
["Fungal Footpads"] = {
448876,
448879,
448881,
},
["Summon Candlemass Quarry - Melee"] = {
448878,
},
["Summon Candlemass Quarry - Ranged"] = {
448880,
},
["Summon Ancient Falls - Personal Boss"] = {
448883,
},
["Summon Candlemass Quarry - Personal Boss"] = {
448884,
},
["Fungal Freshness"] = {
448886,
},
["[DNT] Kick Hopper 1"] = {
448890,
},
["[DNT] Kick Hopper 2"] = {
448894,
},
["[DNT] Test Dire Maul West"] = {
448895,
},
["[DNT] Learn Evoker Quest Spells"] = {
448896,
},
["Cowardly Shove"] = {
448897,
},
["[DNT] Drop memory gem"] = {
448899,
},
["Umbra Bolt"] = {
448912,
1221207,
1236186,
1237745,
1242824,
1246881,
1263264,
1271094,
1277360,
},
["[DNT] Unseeming Shift Cosmetic - 20"] = {
448917,
},
["Candle Empowerment"] = {
448918,
},
["Candleflame"] = {
448919,
},
["Wide-Eyed Wonder"] = {
448924,
},
["Catalyst"] = {
448928,
1240814,
1266521,
1295818,
},
["Shadow of Doubt"] = {
448934,
},
["Trusty Hat"] = {
448937,
448938,
454301,
},
["Shackled Shadow"] = {
448939,
},
["Beledar's Spawn"] = {
448941,
},
["Carry Cinderbrew Barrel"] = {
448943,
},
["[DNT] Ping Haranir"] = {
448951,
},
["Smoke Visual [DNT]"] = {
448954,
},
["Recording Data [DNT]"] = {
448958,
},
["Table Work [DNT]"] = {
448968,
},
["Vermillion Imperial Lynx"] = {
448978,
},
["Dauntless Imperial Lynx"] = {
448979,
},
["[PH] ArathiLynxMount (Gold Fur, Yellow Armor)"] = {
448980,
},
["[PH] ArathiLynxMount (White Fur, Purple Armor)"] = {
448981,
},
["[PH] ArathiLynxMount (Black Fur, Black Armor)"] = {
448984,
},
["Skyriding Glyph Resonance"] = {
448988,
},
["Collect Magic"] = {
448991,
},
["Shoveling [DNT]"] = {
448992,
1233777,
},
["Tending to Souls [DNT]"] = {
448993,
},
["[DNT] Unseeming Shift - 10 Stacks"] = {
448996,
448997,
457269,
},
["[DNT] Destroy Storage Rack"] = {
448998,
},
["[DNT] Near Boss"] = {
449000,
},
["Vanish Purge"] = {
449002,
},
["<DNT> Channel Shield"] = {
449028,
},
["[DNT] Wax Giant Cosmetics"] = {
449030,
},
["Throw Wheelbarrow"] = {
449032,
},
["[DNT] Jaina Ice Beam"] = {
449035,
},
["Urgent Repairs"] = {
449036,
},
["Trishi"] = {
449046,
},
["[DNT] Waxy Goo Aura Big"] = {
449052,
},
["Summon Sacrifical Pit - Caster"] = {
449054,
},
["Summon Sacrifical Pit - Range"] = {
449057,
},
["Summon Sacrifical Pit - Melee"] = {
449058,
},
["Summon Sacrificial Pit - Personal Boss"] = {
449060,
},
["[DNT] Cosmetic - Thick Chains - Left Hand"] = {
449063,
},
["[DNT] Cosmetic - Thick Chains - Right Hand"] = {
449067,
},
["Blazing Wick"] = {
449071,
449089,
450613,
450616,
450619,
},
["Call Drone"] = {
449074,
449077,
458273,
458274,
},
["[DNT] Iceberg Aura (RPS)"] = {
449075,
},
["[DNT]Cosmetic - Invisible Channel Beam (No Interrupts)"] = {
449076,
},
["Ride Vehicle (DNT)"] = {
449079,
1236670,
},
["Conversation Aura: Talk/Point/Roarr to PET [DNT]"] = {
449082,
},
["Fire Ballista!"] = {
449087,
449105,
},
["Keen Prowess"] = {
449091,
},
["Push Without Moving"] = {
449101,
},
["Arsenal: Quel'Serrar Seaborn Blades"] = {
449103,
},
["Arsenal: Quel'Serrar Fireborn Blades"] = {
449104,
},
["Delicate Brew Barrel"] = {
449106,
},
["Artisanal Flourish"] = {
449108,
},
["Loader Slam"] = {
449110,
},
["Forged Tenacity"] = {
449115,
},
["[DNT] Giant Robot Coming Through (RPS)"] = {
449119,
},
["Distraught"] = {
449125,
449204,
},
["Kor'kron Warsaber"] = {
449126,
},
["Barrel Break"] = {
449127,
},
["Blackrock Warsaber"] = {
449132,
},
["[DNT] Nerubian - Carry Empty Extractor Bulb"] = {
449134,
},
["Merciless Lash"] = {
449135,
449136,
449139,
},
["Sentinel War Wolf"] = {
449140,
},
["Goldrinn Shrine Defender"] = {
449141,
},
["Kaldorei War Wolf"] = {
449142,
},
["Nerubian Ballista"] = {
449144,
462034,
462523,
},
["[DNT] Ride Candlefly Dangling"] = {
449146,
},
["Fire + Smoke + Sound"] = {
449147,
},
["Earthen Belongings Pick Up"] = {
449150,
},
["[DNT] Despawn Candlefly Mount"] = {
449151,
},
["Termination Protocol"] = {
449155,
449157,
},
["Loader Burst"] = {
449156,
},
["Interpreting"] = {
449158,
449333,
453521,
453522,
453523,
453524,
453525,
453526,
453527,
453528,
453529,
453530,
453531,
453532,
453533,
453534,
453535,
453536,
453537,
453538,
453539,
453540,
453541,
453542,
453543,
453544,
453545,
453546,
453547,
453548,
453549,
453550,
453802,
453803,
455132,
466963,
466964,
466965,
466966,
466967,
466968,
466969,
466970,
466971,
466972,
473377,
1224273,
1224274,
1224275,
1224276,
1224277,
1224279,
1226426,
1226429,
1248425,
},
["Ping guardian (DNT)"] = {
449159,
},
["Azeroth's Memories"] = {
449161,
},
["Grace of the Machine"] = {
449163,
},
["Fivefold Rewards"] = {
449164,
},
["Mythic Challenge"] = {
449166,
},
["Set Keystone Level: 2"] = {
449168,
1289311,
},
["Attending Class"] = {
449170,
},
["Set Keystone Level: 6"] = {
449171,
},
["[DNT] Spawn Cosmetic"] = {
449172,
456053,
1268854,
1295937,
},
["Worgli the Apprehensive"] = {
449173,
},
["Set Keystone Level: 4"] = {
449174,
},
["Set Keystone Level: 5"] = {
449175,
},
["Set Keystone Level: 7"] = {
449176,
},
["Set Keystone Level: 8"] = {
449177,
},
["Inner Forge"] = {
449178,
},
["Set Keystone Level: 9"] = {
449179,
},
["Set Keystone Level: 3"] = {
449180,
},
["Ursoc's Spirit"] = {
449182,
},
["Instincts of the Claw"] = {
449184,
},
["Lore of the Grove"] = {
449185,
},
["Isle of Dorn - Caster"] = {
449186,
},
["Isle of Dorn - Melee"] = {
449187,
},
["Isle of Dorn - Ranged"] = {
449188,
},
["Oakskin"] = {
449191,
},
["Sweet Smelling Spores"] = {
449192,
},
["Fluid Form"] = {
449193,
},
["Summon Isles of Dorn - Personal Boss"] = {
449194,
},
["Precious Bubble"] = {
449196,
},
["Arachnophobia Cancel [DNT]"] = {
449199,
},
["[DNT] \"Making of a Monster\" - Approach Queen Screen Shake & Kill Credit"] = {
449205,
},
["Skitterling - Carry Empty Extractor Bulb [DNT]"] = {
449206,
},
["Flight: Ground Mount Only [DNT]"] = {
449207,
},
["Flight: Ground + Flying Mount [DNT]"] = {
449208,
},
["[DNT] Ping Jaina"] = {
449214,
},
["[DNT] Signal Icebergs"] = {
449220,
},
["[DNT] Signal Bunny"] = {
449224,
},
["[DNT] finish Investigating pt. 3"] = {
449226,
},
["[DNT] Waves"] = {
449227,
},
["Grubs"] = {
449229,
},
["[DNT] Backflip Override Aura"] = {
449232,
},
["Caustic Fangs"] = {
449235,
449236,
},
["[DNT] Backflip Override Aura Cancel"] = {
449237,
},
["Khaz Algar Transmutation Mastery"] = {
449238,
449949,
449950,
},
["Dagran - To Shadowvein - Quest Accept"] = {
449241,
},
["Flamestorm"] = {
449242,
449249,
449252,
449255,
449263,
449266,
},
["Activate Object - Opened"] = {
449244,
449338,
449360,
462870,
},
["Toxic Flourish"] = {
449245,
},
["[DNT]Spiderling Ping Spell"] = {
449247,
},
["Mind-Dulling Toxin"] = {
449250,
},
["Arathi Captive Name Override [DNT]"] = {
449253,
},
["Entropic Reclamation"] = {
449254,
},
["Call of the Alliance"] = {
449256,
},
["Recruit's Trumpet"] = {
449257,
},
["Ol' Mole Rufus"] = {
449258,
},
["[PH] MoleMount (Gray Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449260,
},
["Wick"] = {
449264,
},
["[PH] MoleMountBasic (Yellow Skin, Blue Saddle, Teeth Rodent, Nose Large Pointed)"] = {
449265,
},
["Crimson Mudnose"] = {
449269,
},
["[PH] MoleMountBasic (Blue Skin, Purple Saddle, Teeth Tusks, Nose Base)"] = {
449271,
},
["Venom Coating"] = {
449273,
1307808,
1307809,
1307811,
},
["Fire Wall Visual [DNT]"] = {
449274,
},
["Nascent Empowerment"] = {
449275,
},
["Whoopy"] = {
449280,
},
["[PH] MoleMountBasic (Green Skin, Black Saddle, Teeth Tusks, Nose Star)"] = {
449283,
},
["Weathered Northrend Sigil"] = {
449284,
},
["Digestive Spittle"] = {
449285,
456910,
471176,
1217441,
1217446,
1217526,
1236643,
1239793,
},
["Lil' Manny"] = {
449286,
},
["Mana Cascade"] = {
449293,
449314,
449322,
},
["Carrying Supplies: Nitrogenated Rak-Ush Soil"] = {
449294,
},
["[DNT] Carrying Supplies, Interrupted"] = {
449296,
449548,
449552,
},
["Edict of Haste"] = {
449297,
},
["Thaumaturgy Decision Aura (DNT)"] = {
449301,
449302,
449303,
449304,
449305,
449306,
449307,
449309,
449310,
449311,
449312,
449313,
449391,
449392,
449393,
},
["[DNT] Player Control - Aura - Force Altered Form - Worgen"] = {
449315,
},
["[DNT] Player Control - Cast - Force Secondary  Form - Cover"] = {
449316,
},
["Shadows of Strife"] = {
449318,
},
["[DNT]Toxic Egg Sac"] = {
449320,
},
["Chemical Explosion"] = {
449323,
464485,
},
["[DNT] Player Control - Aura - Force Visage Form - Dracthyr"] = {
449328,
},
["Merely a Setback"] = {
449330,
449336,
1246023,
},
["Edict of Stamina"] = {
449340,
},
["Edict of Alacrity"] = {
449341,
},
["Edict of Regeneration"] = {
449342,
},
["Edict of Rage"] = {
449343,
},
["[DNT] Thread - Stat Upgrade - Visual"] = {
449345,
452255,
},
["Grace of the Machine - Impact Damage"] = {
449348,
},
["Sunfury Execution"] = {
449349,
},
["Void Portal Jump"] = {
449351,
449353,
},
["[DNT] Carrying Supplies, Delivery"] = {
449352,
449361,
449549,
449551,
449553,
449554,
},
["Placing Breastplate and Tinderbox"] = {
449354,
},
["[DNT] Carrying Supplies, Delivery Aura"] = {
449357,
456282,
},
["[DNT] Security Protocol"] = {
449358,
},
["On Quest Accept - Fallside Outpost -  Q1"] = {
449363,
},
["Thrall Costume"] = {
449364,
},
["Clear the Deck!"] = {
449365,
449368,
},
["Pinkskin Burrower"] = {
449369,
},
["Blood And Thunder!"] = {
449370,
},
["PH.Jump"] = {
449372,
},
["Ping Adds [DNT]"] = {
449373,
},
["Mushroom Bounce Enabled (DNT)"] = {
449375,
},
["Codex of the Sunstriders"] = {
449382,
},
["Ascended Add Name Override [DNT]"] = {
449384,
},
["Cast the Nets!"] = {
449385,
449387,
449388,
},
["Synergistic Brewterialization"] = {
449386,
},
["[DNT] Name Override: Berrund"] = {
449389,
},
["Glorious Incandescence"] = {
449394,
451073,
451223,
},
["Illidan Costume"] = {
449395,
1253947,
},
["You Are Not Prepared"] = {
449396,
},
["[DNT] Stormriders Despawn"] = {
449401,
},
["[DNT] Stormriders Fade"] = {
449402,
},
["Pet Prowler"] = {
449403,
},
["[DNT] Stormriders Trigger Fade"] = {
449404,
},
["Vignette Chest Spawn (DNT)"] = {
449405,
},
["Recruit's Warhorn"] = {
449406,
},
["Call of the Horde"] = {
449407,
},
["[DNT] Spy Trail"] = {
449408,
},
["Charm of the Underground Beast"] = {
449410,
449710,
},
["Incendiary Expulsion"] = {
449411,
451492,
},
["Savor the Moment"] = {
449412,
},
["Slatestone Ramolith"] = {
449415,
},
["Ebonhide Ramolith"] = {
449416,
},
["Shale Ramolith"] = {
449418,
},
["[PH] Proto Ram Earthen (White Skin, Grand Horns, White Saddle)"] = {
449419,
},
["[PH] Proto Ram Earthen (Sand Skin, Grand Horns, Dark Saddle)"] = {
449421,
},
["[DND] Generic Trading Post Quest Suppression"] = {
449423,
1232814,
},
["Teleport to Scholomance"] = {
449424,
},
["Teleport to Scarlet Monastery"] = {
449428,
},
["[DNT] Player Mounts Shraubendre - 10"] = {
449442,
},
["Molten Flurry"] = {
449444,
449446,
449448,
449449,
449470,
449471,
},
["[DNT] \"Here's the Plan\" - Faerin Wearing Shield"] = {
449445,
},
["[DNT] Boss Cave Effect Aura"] = {
449450,
},
["Love Taker"] = {
449452,
449453,
449459,
},
["Stolen Heart"] = {
449454,
},
["[DNT] Missing Object Gold Aura"] = {
449458,
},
["[DNT] Investigation Prompt"] = {
449460,
},
["[DNT] Isle of Dorn - Sound Squisher - Game Object"] = {
449462,
},
["Cosmetic - Reading Book [DNT]"] = {
449464,
},
["[PH] Silver Armored Fel Bat Gladiator Mount"] = {
449465,
},
["Forged Gladiator's Fel Bat"] = {
449466,
},
["Shattered Heart"] = {
449469,
449476,
},
["Skittish Sniffler"] = {
449472,
},
["Molten Spark"] = {
449474,
},
["Sneef"] = {
449475,
},
["Guacamole"] = {
449477,
},
["Love Me..."] = {
449480,
},
["Love Me Not..."] = {
449481,
},
["[DNT] Boss Room Area Aura"] = {
449482,
},
["Molten Spark Pool"] = {
449483,
},
["(DNT) Kill Credit: Nerubian Flyer Taken (MA)"] = {
449491,
},
["Carrying Supplies: Killer Critter Biscuits"] = {
449493,
},
["Carrying Supplies: Non-Redacted Survey Maps"] = {
449500,
},
["Fungarian Mystic's Cluster"] = {
449504,
449753,
449856,
},
["[DNT] Summon Adventurer"] = {
449506,
},
["[DNT] Image"] = {
449507,
},
["Nostwin's Return Service"] = {
449508,
449510,
1225968,
1225969,
},
["Cinderwold Sizzlestinger"] = {
449511,
},
["[DNT] Remove Mirror"] = {
449512,
},
["Cinderhoney Emberstinger"] = {
449513,
},
["[DNT]Lit up Candle02"] = {
449514,
},
["[DNT]Lit up Candle03"] = {
449515,
},
["[DNT]Lit up Candle04"] = {
449516,
},
["Steam Vent Channel [DNT]"] = {
449517,
},
["[DNT]Lit up Candle05"] = {
449518,
},
["[DNT]Lit up Candle06"] = {
449519,
},
["[DNT]Lit up Candle07"] = {
449521,
},
["[DNT]Lit up Candle08"] = {
449523,
},
["Teleport to the Seat of Knowledge"] = {
449526,
},
["[DNT]Cosmetic Flavor"] = {
449529,
},
["[DNT] Fuel Loot Credit"] = {
449533,
},
["[DNT] 11.0 Z1 - Max Level - 11 - Teleport to Start"] = {
449534,
},
["Molten Chain"] = {
449535,
},
["Coiled to Spring"] = {
449537,
449538,
},
["[DNT]Ping Nearby Worms"] = {
449539,
},
["Deephunter's Bloody Hook"] = {
449541,
449877,
449885,
449886,
},
["[DNT] Player Detection Aura"] = {
449544,
},
["Venom Charge"] = {
449545,
449546,
},
["Carrying Supplies: Salted Kobyss Shank"] = {
449547,
},
["Muskpaw Calf"] = {
449550,
},
["[DNT] Cosmetic Bottle Throw"] = {
449557,
1227674,
},
["Ignite the Future"] = {
449558,
},
["Meteorite"] = {
449559,
449560,
449562,
449569,
456137,
456139,
},
["Meteorite Burn"] = {
449561,
449566,
},
["Nerubian Venom-Tipped Dart"] = {
449563,
449892,
},
["Repairing Flames"] = {
449564,
},
["Mercurial Herbs"] = {
449571,
},
["Ominous Herbs"] = {
449572,
},
["Mercurial Coalescence"] = {
449573,
},
["Ominous Coalescence"] = {
449574,
},
["Volatile Coalescence"] = {
449575,
},
["Carrying Supplies: Larva Logs"] = {
449576,
},
["Ensemble: Unburied Aspirant's Cloak Rack"] = {
449577,
449755,
449773,
},
["Deliberate Incubation"] = {
449578,
},
["Hero Talents"] = {
449579,
},
["Carrying Supplies: Smuggled Warsilk"] = {
449580,
},
["Reckless Incubation"] = {
449581,
449593,
449594,
449595,
},
["Lighter Than Air"] = {
449582,
449586,
449590,
449609,
},
["Carrying Supplies: Slanderous Blackmail Material"] = {
449583,
},
["Deep Cut"] = {
449584,
449585,
},
["Ensemble: Unburied Gladiator's Cloak Rack"] = {
449588,
},
["Carrying Supplies: Octoberry Nutrient Powder"] = {
449589,
},
["Carrying Supplies: Modular Carapace Attachments"] = {
449591,
},
["Web State VFX [DNT]"] = {
449592,
449652,
449656,
},
["Rondurmancy"] = {
449596,
},
["Gut and Carve"] = {
449604,
},
["Carrying Supplies: Polyhedral Chance Generators"] = {
449605,
},
["Carrying Supplies: \"Pottery Parts\" (FLAMMABLE)"] = {
449607,
},
["Carrying Supplies: Inn Registries with Notes"] = {
449608,
},
["Carrying Supplies: Bloodslug Livestock"] = {
449611,
},
["Carrying Supplies: Brutosaur Reins"] = {
449612,
},
["[DNT] Cosmetic - Woven Cocoon State"] = {
449618,
1232648,
},
["Memory of Al'ar"] = {
449619,
},
["Necrolyte Teachings"] = {
449620,
450563,
},
["Combine Memories"] = {
449621,
449623,
449628,
},
["Webspeaking"] = {
449622,
},
["Soul Anathema"] = {
449624,
450538,
},
["Astral Emperor's Serpentling"] = {
449626,
},
["Lessons in Debilitation"] = {
449627,
},
["Demoniac's Fervor"] = {
449629,
},
["Wicked Reaping"] = {
449631,
449826,
},
["Sataiel's Volition"] = {
449637,
},
["Infuse Memories"] = {
449639,
},
["Swarm Area Trigger Visual [DNT]"] = {
449641,
},
["Savage Fury"] = {
449645,
449646,
},
["Siegefire Bomb"] = {
449655,
449662,
449663,
},
["[DNT] Boss Defeat"] = {
449659,
},
["[DNT] Client Scene Start"] = {
449660,
},
["Void Buster"] = {
449664,
},
["[DNT] Hold + Repair Titan Projector"] = {
449665,
},
["Ancient Weapon Oil"] = {
449666,
451302,
451437,
463198,
},
["Spider wearing Bucket Hat [DNT]"] = {
449683,
},
["Molten Mace"] = {
449687,
457539,
},
["[DNT] 11.0 Z1 - Guarding Against Quest Cheaters (RPS)"] = {
449688,
},
["Molten Wake"] = {
449689,
451965,
},
["Twin Blade Strike"] = {
449690,
449797,
449798,
},
["[DNT] Summon - 03 - Done"] = {
449691,
},
["[DNT] Maintain Summons 03 - Done"] = {
449692,
},
["Terrorizing Howl"] = {
449693,
},
["[DNT] Summon - Done"] = {
449694,
},
["[DNT] Maintain Summons - Done"] = {
449695,
},
["Devastating Dreadwave"] = {
449696,
449774,
},
["Imbued Blades"] = {
449697,
},
["Venom-blade Wound"] = {
449698,
},
["Friends In Dark Places"] = {
449703,
},
["Void-blade Wound"] = {
449705,
449732,
},
["Eternal Servitude"] = {
449707,
},
["Swarm Beacon"] = {
449711,
449713,
449716,
},
["Abductor's Webs"] = {
449712,
},
["Feeding Larva"] = {
449714,
449717,
449728,
},
["Toolbox Summon"] = {
449718,
},
["Stormward's Protection"] = {
449721,
449724,
},
["[DNT] Hitsquad Summon"] = {
449723,
449725,
449727,
449760,
},
["Firelight Flash"] = {
449726,
},
["Destroy Cocoon"] = {
449730,
449745,
449746,
449748,
449749,
},
["Hunger Pangs"] = {
449733,
449751,
449754,
449757,
449758,
},
["Acidic Eruption"] = {
449734,
452806,
462555,
},
["Pipe Cleaning"] = {
449761,
},
["Eat Grass"] = {
449763,
1295094,
},
["Radiant Fuel Crystal [DNT]"] = {
449766,
459712,
},
["[DNT] Radiant Fuel Crystal Summon Visual"] = {
449775,
},
["Toxic Ambush"] = {
449776,
449786,
},
["(DNT) Elemental Aura"] = {
449779,
},
["[DNT]Summon Worm"] = {
449787,
},
["Worm Boot Camp"] = {
449789,
},
["Crystalline Coalescense"] = {
449792,
},
["Succulent Soul"] = {
449793,
},
["Glintwick Candle Gems [DNT]"] = {
449794,
},
["Divine Halo"] = {
449806,
},
["Ruby-Eyed Stagshell"] = {
449807,
},
["Rak-Ush Battleshell"] = {
449808,
},
["Green Stagshell"] = {
449809,
},
["Tan Stagshell"] = {
449810,
},
["Praying to the Flame"] = {
449812,
449845,
},
["Abrasive Sand"] = {
449815,
},
["Distress Call"] = {
449817,
449818,
449829,
449831,
},
["[DNT] Shadow Power Suit Death"] = {
449819,
},
["Hulking Might"] = {
449821,
},
["Overclocked Strike"] = {
449828,
},
["Boiling Torrent"] = {
449834,
449835,
},
["[DNT] Volatile Fuel Barrel Smoke"] = {
449841,
},
["Chat"] = {
449846,
449870,
449872,
449972,
1250558,
},
["Impaling Spike Visual"] = {
449850,
},
["Speakeasy Passrune"] = {
449854,
},
["Event if both objectives completed"] = {
449855,
},
["Launch WQ + Renown"] = {
449863,
},
["Carrying Arathi Goods"] = {
449867,
449868,
},
["Energy Compression"] = {
449874,
},
["[DNT] 11.0 Z1 - Max Level - 12 - Teleport to Start"] = {
449875,
},
["Jade Charged Lightning"] = {
449878,
},
["Voidheart"] = {
449880,
449887,
},
["Predatory Instinct"] = {
449895,
},
["Pheromone Cast [DNT]"] = {
449897,
},
["[DNT] Shooting Over"] = {
449906,
449917,
},
["[DNT] Rear Ouchpatcher Anim Aura"] = {
449909,
},
["Detonate Fuel Crystals Timer [DNT]"] = {
449910,
},
["Darkening Horizon"] = {
449912,
},
["[DNT] Cosmetic - Black Cloud, Desaturate, Vertex - Geode (HCR)"] = {
449918,
},
["Howl of the Alpha"] = {
449937,
},
["Gleaming Chaos"] = {
449938,
},
["Acidic Apocalypse"] = {
449940,
449943,
449944,
449945,
449959,
449962,
},
["Cryptic Instructions"] = {
449946,
449948,
},
["Realigning Nexus Convergence Divergence"] = {
449947,
},
["(DNT) Arcane Puzzle Solved"] = {
449951,
},
["Errant Manaforge Emission"] = {
449952,
462341,
},
["Arcane Crystal"] = {
449953,
},
["Ethereal Powerlink"] = {
449954,
},
["Discussion - Available to Talk (DNT)"] = {
449955,
},
["Set Partner Var (DNT)"] = {
449956,
},
["Fresh Cut"] = {
449960,
},
["Improved Demonic Tactics"] = {
449961,
453800,
},
["[DNT] Ride Trap Vehicle"] = {
449963,
},
["Swamp Bolt"] = {
449965,
470582,
},
["Rescue Rope"] = {
449968,
450300,
1289675,
},
["[DNT] Sinking Guard Rescued"] = {
449969,
},
["[DNT]Nexus Priestess Conversation"] = {
449971,
},
["[DNT] Rescue Guard Area Trigger Aura"] = {
449977,
},
["Anub'arash Energize"] = {
449981,
},
["[DNT] PING"] = {
449984,
452824,
457789,
1217186,
1226881,
1245327,
1263432,
},
["Flag Blocker Quest [DNT]"] = {
449988,
},
["Reset Splinter Tracker Aura"] = {
449989,
},
["[DNT]Raid Boss Conversation"] = {
449991,
},
["Corrupted Visage"] = {
449992,
},
["Stinging Burst"] = {
449993,
},
["Symphonious Explosion"] = {
450003,
},
["Magi's Spark"] = {
450004,
453898,
453911,
453912,
453925,
454016,
},
["Skeinspinner Takazj Energize"] = {
450008,
},
["Summon Madenning Deep - Ranged"] = {
450016,
},
["Summon Madenning Deep - Melee"] = {
450017,
},
["Summon Madenning Deep - Caster"] = {
450018,
},
["Summon Madenning Deep - Personal Boss"] = {
450019,
},
["Normalizing Transporter Energon Manifold"] = {
450025,
},
["Skittering Leap"] = {
450039,
450045,
450061,
},
["Gutburst"] = {
450055,
},
["Launch Exploration Isle of Dorn"] = {
450056,
},
["[DNT] Clear Webs"] = {
450057,
464579,
},
["Launch Exploration Ringing Deeps"] = {
450058,
},
["Launch Exploration Hallowfall"] = {
450059,
},
["Launch Exploration Azj-kahet"] = {
450060,
},
["Launch Theater"] = {
450062,
},
["Launch Snuffling"] = {
450063,
},
["Launch Spreading the Light"] = {
450064,
},
["Notoriety"] = {
450065,
},
["[DNT] Backup Guardian"] = {
450068,
450069,
},
["Spawn Impact [DNT]"] = {
450070,
},
["Cancel Backup [DNT]"] = {
450071,
},
["Caught in a Web"] = {
450075,
450076,
450808,
},
["Depth's Grasp"] = {
450082,
450087,
},
["Curse of Entropy"] = {
450095,
},
["Manifested Anguish"] = {
450096,
454556,
},
["Synchronize Prismatic Gem"] = {
450099,
},
["[DNT] AFK Aura"] = {
450112,
},
["[DNT] Summon Fog Creature"] = {
450117,
},
["Nx's Shadow Strike"] = {
450119,
},
["[DNT] Summon Loader"] = {
450120,
},
["Tempest Onslaught"] = {
450121,
450124,
},
["[DNT] Player Mounts Shraubendre - 15"] = {
450123,
},
["Venom Flurry"] = {
450125,
450126,
450127,
450764,
},
["Entropic Desolation"] = {
450129,
},
["Slip 'n Slime"] = {
450130,
},
["Frigid Flurry"] = {
450134,
450135,
450136,
},
["Inertia Protocols"] = {
450139,
},
["Vx's Frost Slash"] = {
450151,
450158,
450340,
},
["Bogmire Charge"] = {
450153,
450177,
450178,
},
["Rushing Reflexes"] = {
450154,
450156,
},
["[DNT] Blocking Aura"] = {
450160,
},
["Clear ZZ-01-47 Name Override on Abandon"] = {
450164,
},
["[DNT]Generic Power Bar Color - Rage"] = {
450167,
450168,
},
["Worldsout Resonance"] = {
450173,
},
["Radiant Conviction"] = {
450179,
},
["[DNT] Generic Power Bar Color - Rage"] = {
450181,
},
["Bubbling Leap"] = {
450182,
450186,
468003,
},
["Greater Alignment"] = {
450184,
},
["Clawing Pounce"] = {
450196,
450200,
450205,
},
["Nether Munitions"] = {
450206,
454004,
},
["Stellar Amplification"] = {
450212,
450214,
},
["Core Alloy"] = {
450216,
},
["Charged Alloy"] = {
450217,
},
["Sanctified Alloy"] = {
450218,
},
["Ironclaw Alloy"] = {
450219,
},
["Everforged Sabatons"] = {
450220,
},
["Everforged Breastplate"] = {
450221,
},
["Everforged Greatbelt"] = {
450222,
},
["Everforged Defender"] = {
450223,
},
["Everforged Helm"] = {
450224,
},
["Everforged Legplates"] = {
450225,
},
["Everforged Vambraces"] = {
450226,
},
["Everforged Pauldrons"] = {
450227,
},
["Everforged Gauntlets"] = {
450228,
},
["Everforged Stabber"] = {
450229,
},
["Everforged Dagger"] = {
450230,
},
["Everforged Longsword"] = {
450231,
},
["Everforged Warglaive"] = {
450232,
},
["Everforged Mace"] = {
450233,
},
["Everforged Greataxe"] = {
450234,
},
["Charged Hexsword"] = {
450235,
},
["Charged Runeaxe"] = {
450236,
},
["Charged Facesmasher"] = {
450237,
},
["Charged Claymore"] = {
450238,
},
["Charged Halberd"] = {
450239,
},
["Charged Crusher"] = {
450240,
},
["Charged Invoker"] = {
450241,
},
["Charged Slicer"] = {
450242,
},
["Sanctified Steps"] = {
450245,
455211,
455212,
455214,
},
["Beledar's Bulwark"] = {
450246,
457591,
457592,
457593,
},
["Siphoning Stiletto"] = {
450250,
453573,
458624,
458630,
},
["Ironclaw Stiletto"] = {
450251,
},
["Ironclaw Dirk"] = {
450252,
},
["Ironclaw Sword"] = {
450253,
},
["Ironclaw Knuckles"] = {
450254,
},
["Ironclaw Great Mace"] = {
450255,
},
["Ironclaw Axe"] = {
450256,
},
["Ironclaw Great Axe"] = {
450257,
},
["Dredger's Plate Sabatons"] = {
450258,
},
["Dredger's Plate Breastplate"] = {
450259,
},
["Dredger's Developed Greatbelt"] = {
450260,
},
["Dredger's Developed Defender"] = {
450261,
},
["Dredger's Developed Helm"] = {
450262,
},
["Dredger's Developed Legplates"] = {
450263,
},
["Dredger's Plate Vambraces"] = {
450264,
},
["Dredger's Developed Pauldrons"] = {
450265,
},
["Dredger's Developed Gauntlets"] = {
450266,
},
["Proficient Sickle"] = {
450267,
},
["Proficient Pickaxe"] = {
450268,
},
["Proficient Skinning Knife"] = {
450269,
},
["Proficient Needle Set"] = {
450270,
},
["Proficient Leatherworker's Knife"] = {
450271,
},
["Proficient Leatherworker's Toolset"] = {
450272,
},
["Proficient Blacksmith's Hammer"] = {
450273,
},
["Proficient Blacksmith's Toolbox"] = {
450274,
},
["Artisan Sickle"] = {
450275,
},
["Artisan Pickaxe"] = {
450276,
},
["Artisan Skinning Knife"] = {
450277,
},
["Artisan Needle Set"] = {
450278,
},
["Artisan Leatherworker's Knife"] = {
450279,
},
["Artisan Leatherworker's Toolset"] = {
450280,
},
["Artisan Blacksmith's Hammer"] = {
450281,
},
["Artisan Blacksmith's Toolbox"] = {
450282,
},
["Earthen Master's Hammer"] = {
450283,
},
["Forged Framework"] = {
450284,
},
["Ironclaw Whetstone"] = {
450285,
},
["Ironclaw Razorstone"] = {
450286,
},
["Ironclaw Weightstone"] = {
450287,
},
["Adjustable Framework"] = {
450288,
},
["Tempered Framework"] = {
450289,
},
["Coreforged Repair Hammer"] = {
450291,
455531,
},
["Coreforged Skeleton Key"] = {
450292,
455532,
},
["Rookery"] = {
450294,
450305,
450315,
473232,
},
["Monastery"] = {
450295,
450306,
450316,
},
["Kobold"] = {
450296,
450307,
450317,
},
["Foundry"] = {
450297,
450308,
450318,
},
["[DNT] Rescue Rope Ping"] = {
450298,
1289677,
},
["[DNT] Rescue Rope Beam"] = {
450299,
1289725,
},
["City of Threads"] = {
450301,
450309,
450320,
},
["Cinderbrew Meadery"] = {
450302,
450310,
450321,
},
["Ara-kara"] = {
450303,
450311,
450322,
},
["Dawnbreaker"] = {
450304,
450312,
450323,
463434,
463437,
463445,
},
["Awakening Machine"] = {
450314,
},
["World Boss + Rares"] = {
450326,
},
["Raid Normal"] = {
450328,
},
["Raid Heroic"] = {
450329,
},
["Death's Chill"] = {
450331,
454371,
454379,
},
["Crashing Momentum"] = {
450334,
450335,
450342,
},
["Royal Weave"] = {
450337,
450341,
},
["Candlethrower"] = {
450344,
463577,
},
["[DNT] RP Chat Bubble on Merrix"] = {
450351,
},
["[DNT] End Conversation"] = {
450363,
450371,
471290,
471291,
},
["[DNT] RP Chat Bubble on Lufsela"] = {
450370,
},
["Don't Look Back"] = {
450373,
451447,
},
["Extrapolated Shots"] = {
450374,
},
["Sentinel Precision"] = {
450375,
},
["Release and Reload"] = {
450376,
},
["Sideline"] = {
450378,
450845,
},
["Invigorating Pulse"] = {
450379,
451173,
},
["Eyes Closed"] = {
450381,
},
["Symphonic Arsenal"] = {
450383,
451194,
},
["Wounded Militia Despawn Timer [DNT]"] = {
450396,
},
["Merciless Blade"] = {
450400,
},
["+20 Khaz Algar Fishing"] = {
450401,
},
["Whispering Squirmworm"] = {
450402,
},
["[DND] Talk"] = {
450413,
},
["Kill Credit: Warding Shadelings [DNT]"] = {
450415,
},
["Umbral Inspiration"] = {
450418,
450419,
},
["[DNT] Puzzle Indicator Light Aura"] = {
450420,
450422,
450423,
},
["Viscous Drippings"] = {
450424,
450425,
450439,
},
["Chi Proficiency"] = {
450426,
},
["Martial Instincts"] = {
450427,
},
["Saliva Volley"] = {
450428,
450430,
},
["Candle Conductor's Collision"] = {
450429,
},
["Final Ascension"] = {
450435,
450436,
1292778,
1292779,
1292780,
1297075,
1297372,
1297380,
1298400,
},
["Percussive Maintanence [DNT]"] = {
450438,
},
["Spear Stalker Visual (Area Trigger)"] = {
450444,
},
["[DNT] Haywire Bot Knockback"] = {
450445,
},
["[DNT] Periodic Knockback Aura"] = {
450446,
},
["Peace and Prosperity"] = {
450448,
},
["Regenerating Carapace"] = {
450449,
},
["Wild Dash"] = {
450450,
},
["Claw Smash"] = {
450451,
455305,
},
["Tectonic Roar"] = {
450454,
450473,
},
["[DNT] Open Present"] = {
450455,
},
["[DNT] Present Selector"] = {
450456,
},
["[DNT] Present Visuals - Unopened"] = {
450465,
},
["Warm Winter Veil Sweater"] = {
450467,
450525,
450649,
},
["Crashin' Thrashin' Crew"] = {
450468,
450549,
450555,
450556,
450557,
450562,
450768,
},
["Greatfather Winter's Weapon Set"] = {
450470,
450679,
450771,
},
["Speed Trainy Set"] = {
450471,
},
["Arsenal: Hellbloom Club"] = {
450472,
},
["Arsenal: Hellbloom Hammer"] = {
450474,
},
["Arsenal: Hellbloom Knife"] = {
450475,
},
["Arsenal: Hellbloom Wand"] = {
450476,
},
["Arsenal: Hellbloom Polearm"] = {
450477,
},
["Arsenal: Hellbloom Shield"] = {
450478,
},
["Arsenal: Hellbloom Staff"] = {
450479,
},
["Arsenal: Hellbloom Bow"] = {
450481,
},
["Arsenal: Hellbloom Warglaive"] = {
450482,
},
["Arsenal: Hellbloom Sword"] = {
450484,
},
["Arsenal: Hellbloom Greatsword"] = {
450485,
},
["Arsenal: Hellbloom Axe"] = {
450486,
},
["Arsenal: Hellbloom Branch"] = {
450487,
},
["Baaaa!"] = {
450488,
450490,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Raise Fist and Kneel (Hufton)"] = {
450489,
},
["Lifting Rock"] = {
450491,
},
["Horrendous Roar"] = {
450492,
},
["Channel: LootHold [DNT]"] = {
450494,
},
["[DNT] Rock Jump Knockback"] = {
450498,
},
["Quick Footed"] = {
450503,
},
["Enfeebling Spittle"] = {
450505,
472128,
},
["Aspect of Harmony"] = {
450508,
450521,
450526,
450531,
450567,
450711,
450763,
450769,
},
["Whirling Rage"] = {
450513,
450515,
},
["Wind's Reach"] = {
450514,
},
["Angler's Web"] = {
450519,
450524,
450537,
450540,
450544,
450676,
450682,
450685,
450691,
450693,
450725,
450727,
450733,
450735,
450736,
450737,
450745,
450758,
450773,
457881,
457887,
457921,
457922,
460661,
},
["Bounding Agility"] = {
450520,
},
["Shred Reality"] = {
450530,
450543,
450582,
450822,
},
["[DNT] Push Quest"] = {
450533,
451134,
451135,
451136,
451138,
451139,
451140,
451141,
451142,
451143,
451144,
451145,
451146,
451147,
451148,
451149,
451150,
451151,
451152,
451153,
451154,
451155,
451156,
451157,
451158,
451159,
451161,
451162,
451163,
451164,
451165,
451166,
451167,
451168,
451170,
451171,
451172,
1246445,
},
["[DNT] Lure Credit"] = {
450539,
},
["Summon Remote-Controlled Golems"] = {
450542,
},
["Webbed Aegis"] = {
450546,
},
["On Quest Accept - Freywold - on accept -  Q2"] = {
450547,
},
["Jade Walk"] = {
450552,
450553,
},
["Harmony of the Heavens"] = {
450558,
},
["Flamey Blast"] = {
450565,
452712,
452713,
},
["Call Web Terror"] = {
450568,
457949,
472002,
472158,
472159,
},
["Flow of Chi"] = {
450569,
450571,
450572,
450574,
450581,
450584,
450586,
},
["Web Terror"] = {
450573,
450575,
450578,
450592,
465878,
},
["Spirit's Essence"] = {
450595,
450596,
},
["Excreta Ejection"] = {
450605,
},
["Cano Ball"] = {
450611,
452707,
452708,
},
["Flurry Strikes"] = {
450615,
470670,
1309590,
1309591,
1309605,
1309621,
1309625,
},
["Flurry Strike"] = {
450617,
450620,
451250,
},
["Jug Jug Rocket"] = {
450621,
452718,
452719,
},
["Swift Art"] = {
450622,
450627,
},
["Play Completed"] = {
450623,
},
["Celestial Determination"] = {
450638,
},
["Toxified Veins"] = {
450660,
},
["Caustic Reaction"] = {
450661,
},
["Rupturing Runes"] = {
450677,
450861,
450862,
450863,
},
["Jagged Barbs"] = {
450681,
450710,
450712,
450714,
},
["Wearing Ore Bucket"] = {
450683,
},
["Attack Duel [DNT]"] = {
450694,
},
["KCtP: Citizen Interviewed Tally [DNT]"] = {
450695,
},
["\"The 50 Verses of Resilience\""] = {
450696,
},
["\"The 50 Verses of Radiance\""] = {
450699,
},
["Inner Resilience"] = {
450706,
},
["Focused Fury"] = {
450707,
},
["Ward of Devotion"] = {
450719,
},
["Ire of Devotion"] = {
450721,
},
["Dyno Might"] = {
450726,
458302,
},
["Lightning Effusion"] = {
450729,
},
["Igneous Rock"] = {
450730,
450741,
450742,
450744,
},
["[DNT] Baelgrim's Fall Phase"] = {
450732,
},
["[DNT] Level 60 XP Amp"] = {
450740,
},
["Abyssal Howl"] = {
450756,
464930,
},
["[DNT] Kill Credit: Readying"] = {
450765,
},
["Honey Bolt"] = {
450766,
},
["Survivalist's Biscuit"] = {
450770,
},
["Scouting"] = {
450772,
450839,
450841,
},
["Survivalist's Purified Water"] = {
450774,
},
["Delve System - Looted Treasure"] = {
450776,
},
["[DNT] Haimaz Dismount Ladder"] = {
450778,
},
["Whirling Spout"] = {
450779,
450785,
450788,
450797,
450799,
},
["Cheer [DNT]"] = {
450780,
},
["Shovel Swipe"] = {
450781,
},
["Speedy Train Set"] = {
450782,
450803,
},
["Perfume Toss"] = {
450783,
450784,
450791,
},
["Cindervenom Volley"] = {
450786,
},
["[DNT] Ore stack cast visuals"] = {
450787,
},
["Entropy Bolt"] = {
450790,
450792,
450795,
},
["Survivalist's Healing Potion"] = {
450794,
},
["Survivalist's Mana Potion"] = {
450802,
},
["Quickflame"] = {
450807,
},
["Red Rider Rocket Rifle"] = {
450809,
450815,
450816,
450829,
},
["Ashen Feather"] = {
450813,
},
["Lance Mine"] = {
450817,
},
["Candlelight Shower"] = {
450823,
},
["Vizier's Scouting Shadecaster"] = {
450825,
},
["Fire's Ire"] = {
450831,
453385,
},
["Hold Broom [DNT]"] = {
450833,
459530,
},
["Cosmic Scar"] = {
450834,
},
["General's Scouting Shadecaster"] = {
450837,
},
["Combine Shards"] = {
450842,
},
["Siphon Stormshroud"] = {
450843,
},
["Weaver's Scouting Shadecaster"] = {
450844,
},
["[DNT] Robot Approach Convo"] = {
450868,
},
["[DNT] Robot Takeoff Convo"] = {
450869,
},
["Harmonic Gambit"] = {
450870,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
450871,
},
["Unending Spines"] = {
450872,
450873,
450886,
450887,
450898,
},
["Manifestation"] = {
450875,
},
["Signet of the Priory"] = {
450877,
},
["Traversing the Shadows"] = {
450878,
450879,
},
["See Chest (DNT)"] = {
450880,
},
["Bolstered by the Light"] = {
450882,
},
["Cinderstinger Fling"] = {
450885,
},
["[DNT] Trigger Convos"] = {
450888,
450894,
},
["Balanced Stratagem"] = {
450889,
451508,
451514,
},
["Cheese Impact"] = {
450890,
},
["Throw Cheese"] = {
450891,
},
["Endless Draught"] = {
450892,
},
["Throw Cheese Vehicle"] = {
450893,
},
["Chunky"] = {
450895,
},
["[DNT] Conversation Auras"] = {
450896,
},
["Call The Hive"] = {
450899,
},
["Kelp Grasp"] = {
450906,
},
["Sand Tornado"] = {
450907,
},
["[DNT] Flap Upward Hint"] = {
450911,
},
["Path of Resurgence"] = {
450912,
451084,
},
["Blood-Infused Carapace"] = {
450914,
},
["Fresh Smell"] = {
450918,
1217574,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - OmniCast and Cower (Hufton)"] = {
450919,
},
["Bursting Light"] = {
450923,
450926,
450928,
},
["Mountain's Grasp"] = {
450924,
450929,
451696,
},
["Bursting Brood"] = {
450927,
},
["Spore Proc (DNT)"] = {
450932,
},
["Curse of the Martyr"] = {
450933,
},
["Toll of Persecution"] = {
450939,
},
["Cinder Charge"] = {
450941,
450946,
450948,
450955,
},
["Throw!"] = {
450953,
450954,
},
["Cinder-Charred Ground"] = {
450957,
},
["Janky's Finest"] = {
450959,
},
["[DNT] Drop 1 ore"] = {
450963,
},
["Way of a Thousand Strikes"] = {
450965,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - OUTSIDE POI 2. PING BACK TO VEHICLE"] = {
450966,
},
["11.0 Z2 - Max Level - CH3 - Q2 - OUTSIDE POI - Goblin Detect Kick"] = {
450967,
},
["Crashin' Thrasin Speedster"] = {
450968,
450971,
450975,
450977,
451012,
},
["Smash Crate [DNT]"] = {
450972,
},
["Sparkspitter Candle"] = {
450974,
450995,
},
["Old God Aura to Boss"] = {
450976,
},
["Pride of Pandaria"] = {
450979,
},
["Shatter Existence"] = {
450980,
451016,
451080,
},
["High Impact"] = {
450982,
451037,
451039,
},
["Protect and Serve"] = {
450984,
},
["Lead from the Front"] = {
450985,
451058,
},
["Against All Odds"] = {
450986,
451061,
},
["Veteran's Eye"] = {
450987,
},
["One Versus Many"] = {
450988,
},
["Efficient Training"] = {
450989,
},
["Martial Precision"] = {
450990,
},
["Predictive Training"] = {
450992,
451230,
},
["Vigilant Watch"] = {
450993,
451233,
},
["Wisdom of the Wall"] = {
450994,
451242,
452684,
452685,
452688,
1250493,
1250495,
1250530,
1250961,
1272821,
},
["Fractured Spark of Omens"] = {
450997,
},
["Willbreaker Beam"] = {
450998,
451001,
451004,
451005,
451010,
},
["Blazing Oil Summon [DNT]"] = {
450999,
},
["Cooking with the Steelstrikes"] = {
451000,
451187,
452293,
},
["Blazing Oil"] = {
451002,
},
["[DNT] Player Mounts Shraubendre - 11"] = {
451007,
},
["Oppressive Orator's Influence"] = {
451011,
},
["Clarity of Purpose"] = {
451017,
451181,
},
["Flurry Charge"] = {
451021,
1237196,
1262605,
},
["[DNT] Kill Credit  - To Bridge Earth and Sky"] = {
451022,
},
["Overwhelming Force"] = {
451024,
452225,
452333,
},
["[DNT] WQ Summon Skardyn T0"] = {
451025,
},
["[DNT] Ping Haimaz"] = {
451028,
},
["Mantra of Tenacity"] = {
451029,
},
["Ramping Rage"] = {
451033,
},
["Mantra of Purity"] = {
451036,
451253,
451452,
},
["Arcane Soul"] = {
451038,
453413,
1223522,
},
["Tiger's Vigor"] = {
451041,
},
["Roar from the Heavens"] = {
451043,
452701,
},
["Honeyslime Bolt"] = {
451044,
},
["[DNT] Ore Timer Visual"] = {
451045,
},
["The Gift of Giving"] = {
451046,
451051,
451054,
451056,
},
["Health Drain"] = {
451047,
465568,
},
["[DNT] Dropped Ore Picked Up"] = {
451048,
},
["Throw Water Vehicle"] = {
451053,
},
["Is Moving (DNT)"] = {
451059,
},
["Moving Check (DNT)"] = {
451062,
},
["Honey Buddies"] = {
451064,
451065,
},
["<DNT> Push Loot"] = {
451066,
451068,
463137,
463139,
463159,
463160,
},
["Surekian Gavel"] = {
451069,
451072,
451422,
451908,
},
["Raid LFR"] = {
451081,
},
["Entropic Webs"] = {
451086,
},
["Delve Callout (DNT)"] = {
451087,
451088,
},
["Plant Arathi Bomb"] = {
451091,
},
["Arathi Bomb Detonation"] = {
451094,
},
["Melting"] = {
451095,
},
["Silken Shell"] = {
451097,
},
["Tacky Nova"] = {
451098,
},
["Entwining Threads"] = {
451099,
451100,
},
["Bursting Cocoon"] = {
451104,
451107,
},
["Tactician's Rage"] = {
451112,
},
["Congealed Shadow"] = {
451114,
471662,
},
["Abyssal Blast"] = {
451119,
},
["Eyes of Immol'thar"] = {
451127,
},
["Discard Weaklings"] = {
451130,
451131,
451702,
},
["Maintenance Overload"] = {
451169,
},
["Stumbling"] = {
451174,
},
["[DNT] Shadowvein Point Inn Area"] = {
451175,
},
["Entropic Backlash"] = {
451176,
},
["Stability"] = {
451179,
},
["39.5 Ton Smash"] = {
451183,
451185,
451188,
451202,
451216,
451217,
451219,
451220,
},
["[DNT] Light Stumble Periodic"] = {
451189,
},
["Summon Fire 1"] = {
451191,
},
["Brown Leafbug"] = {
451193,
},
["Despawn Fire"] = {
451195,
},
["[DNT] Medium Stumble Periodic"] = {
451196,
},
["No Fire"] = {
451197,
},
["[DNT] Heavy Stumble Periodic"] = {
451198,
},
["Spymaster's Report"] = {
451199,
},
["Vine Cosmetic [DNT]"] = {
451200,
},
["[DNT] No Stumble dummy"] = {
451201,
},
["Fly Desync [DNT]"] = {
451205,
451206,
},
["[DNT] Cosmetic - Web Beam Channel --> Left Hand"] = {
451208,
},
["[DNT] Cosmetic - Web Beam Channel --> Right Hand"] = {
451209,
},
["Starlight Conduit"] = {
451211,
},
["[DNT] Remove all stumbles"] = {
451212,
},
["Void Rush"] = {
451218,
451221,
451222,
451252,
451295,
460051,
1229175,
1232619,
1232621,
1232622,
1232628,
1235308,
},
["Enveloping Shadowflame"] = {
451224,
},
["reuse"] = {
451225,
},
["[DNT] Cosmetic - Web Beam Channel --> Special 1"] = {
451226,
},
["[DNT] Grant Kill Credit"] = {
451228,
457355,
458649,
460522,
460533,
460534,
460535,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Special 1"] = {
451229,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Right Hand"] = {
451231,
},
["[DNT] Innkeeper Cosmetic - Web Beam - Left Hand"] = {
451232,
},
["Delves - Check Object (DNT)"] = {
451236,
},
["Cosmetic - Holding Light Orb [DNT]"] = {
451237,
},
["Shadowflame Slash"] = {
451241,
},
["Shadowy Accretion"] = {
451248,
},
["Present Pandemonium"] = {
451249,
451251,
451254,
451455,
451465,
451467,
451469,
451470,
451476,
451477,
451478,
451480,
451481,
451493,
451494,
451503,
451506,
451509,
451521,
452188,
},
["Demonsurge"] = {
451258,
451263,
451266,
452402,
452416,
452435,
452443,
452449,
452452,
452462,
452463,
452489,
452491,
452492,
452493,
452499,
453323,
456641,
469995,
1238696,
1245496,
1245511,
1245514,
1245628,
1245630,
},
["Catalyzing Toxin"] = {
451260,
451282,
},
["Boot"] = {
451265,
},
["[DNT] Apply pickup trigger to dropped ore"] = {
451267,
},
["Holy Fire Flashbang - 1 [DNT]"] = {
451269,
},
["Flashfire Aftereffects"] = {
451272,
451502,
},
["Spike Storm"] = {
451273,
451277,
451362,
},
["Concentrated Toxin"] = {
451278,
460804,
464640,
464736,
},
["Surekian Weapon"] = {
451279,
451283,
452055,
452056,
},
["Rotting Charge"] = {
451280,
451284,
451291,
},
["Rotting Sludge"] = {
451285,
451287,
},
["Holy Fire Flashbang - 2 [DNT]"] = {
451286,
},
["Black Bulwark"] = {
451288,
451305,
451310,
459186,
},
["Stellar Inertia"] = {
451289,
},
["<DNT> Remembered"] = {
451290,
},
["Volatile Blood Blast"] = {
451292,
},
["<DNT> Name Override"] = {
451293,
1227201,
},
["Momentum Boost"] = {
451294,
451297,
451298,
},
["Venom Reaction"] = {
451296,
},
["Visibility Aura 1"] = {
451300,
},
["Visibility Aura 2"] = {
451301,
},
["Order of Night Invisible [DNT]"] = {
451307,
},
["Depth of Shadows"] = {
451308,
},
["Eye of the Queen"] = {
451309,
},
["Summon Apparition"] = {
451314,
451700,
451860,
451861,
451862,
451864,
451865,
},
["Kicked [DNT]"] = {
451316,
},
["Molten Engine"] = {
451317,
},
["Knockdown Dust [DNT]"] = {
451318,
},
["Erratic Engine"] = {
451319,
461325,
},
["Stolen Loader (DNT)"] = {
451322,
},
["Teleport 5 yards behind  Target"] = {
451323,
},
["Kick [DNT]"] = {
451325,
},
["Generic Timer [DNT]"] = {
451326,
},
["Void Excursion"] = {
451332,
451333,
451335,
451510,
},
["Strained Exertion"] = {
451334,
},
["Convert Tentacled Hat"] = {
451336,
},
["Convert  Hightfish Cap"] = {
451337,
},
["Convert  Nat's Drinking Hat"] = {
451338,
},
["Convert  Boots of the Bay"] = {
451339,
},
["Convert  Worn Fishing Hat"] = {
451340,
},
["Convert  Nat Pagle's Extreme Anglin' Boots"] = {
451341,
},
["Convert Weather-Beaten Fishing Hat"] = {
451342,
},
["Convert  Nat's Hat"] = {
451343,
},
["Convert  Darkmoon Fishing Cap"] = {
451344,
},
["Convert  Anglin' Art's Stompers"] = {
451345,
},
["Convert  Anglin' Art's Waders"] = {
451346,
},
["Convert  Anglin' Art's Treads"] = {
451347,
},
["Convert  Anglin' Art's Sandals"] = {
451348,
},
["Waterworks Restored Conversation"] = {
451363,
},
["Diluted Toxin"] = {
451366,
451720,
451727,
453615,
},
["Candle Comfort"] = {
451367,
451368,
},
["Empowering Darkness"] = {
451369,
1237251,
1237593,
1238182,
1246912,
1261165,
1281454,
},
["[DNT] Stability new application"] = {
451370,
},
["[DNT] Remove Stability"] = {
451371,
},
["Stabilize!"] = {
451372,
451373,
451374,
451375,
},
["Perfect Balance!"] = {
451376,
},
["[DNT] Stabilize! Override"] = {
451377,
},
["Reckless Tactic"] = {
451379,
},
["[DNT] Big Stumble"] = {
451388,
},
["[DNT] Lose Stability (minor)"] = {
451390,
},
["Mind Piercer"] = {
451391,
451392,
451393,
451394,
},
["[DNT] Lose Stability (medium)"] = {
451399,
},
["[DNT] Lose Stability (major)"] = {
451400,
},
["[DNT] WQ Summon Skardyn T2"] = {
451401,
},
["Invasive Sporecap (DNT)"] = {
451404,
},
["Blocker Aura 3 [DNT]"] = {
451416,
},
["Dark behemoth"] = {
451417,
},
["Autographed Strategy Manual"] = {
451418,
},
["Just a Bag of Wax"] = {
451419,
},
["Gossamer Barrage"] = {
451423,
451426,
451427,
451428,
451429,
},
["Succeed Job"] = {
451424,
},
["11.0 Delves - Fungarian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
451431,
},
["Acclamation"] = {
451432,
451433,
},
["Majesty of the Phoenix"] = {
451440,
453329,
},
["[DNT] Depositing Aura"] = {
451444,
},
["[DNT] Ore Deposited"] = {
451446,
},
["[DNT] Ore Deposit Visual"] = {
451449,
},
["Martial Mixture"] = {
451454,
451457,
},
["Murgle-whirl!"] = {
451461,
451464,
},
["Ordered Elements"] = {
451462,
451463,
451754,
},
["Viscous Restoration"] = {
451473,
},
["Purgle-purge!"] = {
451474,
451475,
},
["Beetle Breach [DNT]"] = {
451482,
451537,
},
["Breaching Tunnel"] = {
451483,
},
["Brawler's Intensity"] = {
451485,
},
["Sureki Skyrazor"] = {
451486,
},
["Retrained Skyrazor"] = {
451487,
},
["[PH] NerubianWarbeastMount (Orange)"] = {
451488,
},
["Siesbarg"] = {
451489,
},
["Ascendant Skyrazor"] = {
451491,
},
["Courageous Impulse"] = {
451495,
},
["Null Slam"] = {
451496,
451532,
451533,
451543,
},
["Emerging..."] = {
451497,
},
["Burgle-burgle!"] = {
451501,
},
["Sequenced Strikes"] = {
451515,
},
["Catch Out"] = {
451516,
451517,
451519,
},
["[DNT] REMOVE Carrying Ore"] = {
451518,
},
["[DNT] Leper Gnome Setup"] = {
451520,
},
["Revolving Whirl"] = {
451524,
},
["Knowledge of the Broken Temple"] = {
451529,
451859,
},
["Crescent Steel"] = {
451530,
451531,
},
["[DNT] Ride Floating Vehicle"] = {
451535,
},
["Playful Bubble"] = {
451538,
},
["Summon Elusive Swifthoof Shalehorn"] = {
451541,
},
["Summon Elusive Cavern Borer"] = {
451542,
},
["Sentinel Watch"] = {
451546,
451564,
},
["Summon Elusive Kaheti Burrower"] = {
451547,
},
["Summon Elusive Tempestrook"] = {
451548,
},
["Summon Elusive Kaheti Skitterer"] = {
451549,
},
["Summon Elusive Smoldering Cinderbee"] = {
451550,
},
["Summon Elusive Kaheti Undercrawler"] = {
451551,
},
["Summon Elusive Shalehorn"] = {
451552,
},
["Summon Elusive Stormfathom Worm"] = {
451553,
},
["Summon Elusive Krolusk"] = {
451554,
},
["Summon Elusive Storm Wolf"] = {
451555,
},
["Summon Elusive Lurker"] = {
451556,
},
["Summon Elusive Kaheti Stoneborer"] = {
451557,
},
["Summon Elusive Stormrook"] = {
451558,
},
["Summon Elusive Steelclaw Borer"] = {
451559,
},
["Summon Elusive Razortusk Krolusk"] = {
451560,
},
["Summon Elusive Maelstrom Wolf"] = {
451561,
},
["Summon Elusive Cinderbee"] = {
451562,
},
["Loot Enabler [DNT]"] = {
451563,
},
["Web Orb"] = {
451567,
},
["Refracting Resistance"] = {
451568,
},
["Embrace the Shadow"] = {
451569,
451571,
},
["Protective Stormshroud"] = {
451570,
},
["Singularly Focused Jade"] = {
451573,
},
["Wounded in Battle"] = {
451575,
},
["Communion With Wind"] = {
451576,
},
["[DNT] Aggro Pull"] = {
451578,
},
["Throw Sparksalts"] = {
451586,
},
["Hold Book [DNT]"] = {
451587,
1250404,
1253167,
1258328,
1258412,
},
["Surveying [DNT]"] = {
451588,
},
["Lightspring"] = {
451592,
451595,
451597,
},
["Expulsion Beam"] = {
451593,
451594,
451596,
451599,
451600,
451601,
452208,
464947,
471445,
471450,
},
["Cosmetic - Smoke / Spark - Base Attachment"] = {
451603,
},
["Holy Flame"] = {
451604,
451605,
451606,
},
["Flowing Steps"] = {
451608,
},
["Web Bomb Target"] = {
451611,
},
["Twilight Flame"] = {
451612,
451613,
451617,
},
["Twilight Ember"] = {
451614,
451615,
451616,
},
["[DNT] Ausgazur Covered in Wax"] = {
451697,
},
["E.D.N.A. Energize"] = {
451705,
},
["Pet Disguise"] = {
451707,
451708,
},
["[DNT] Set Visual"] = {
451731,
},
["Alarm!"] = {
451732,
},
["Summon Elusive Ironhide Maelstrom Wolf"] = {
451733,
},
["Gooey Membrane"] = {
451734,
451736,
},
["Successful Interrupt"] = {
451735,
},
["[DNT] Fog Effect"] = {
451737,
},
["[DNT] Void area hazard visual"] = {
451739,
},
["Stormrider Flight Badge"] = {
451742,
451748,
451750,
},
["Earthen Tabard"] = {
451744,
451745,
451746,
451747,
451749,
},
["Ping Pet Feeder [DNT]"] = {
451756,
},
["Cratermaker"] = {
451757,
},
["Explosive Ingenuity"] = {
451760,
},
["Food Toss [DNT]"] = {
451762,
},
["Radiant Flame"] = {
451763,
451764,
1254658,
1254659,
1254660,
1254661,
1254662,
1254663,
},
["[DNT]Blue Dragon Teleport In Cosmetic"] = {
451765,
},
["Scanner Teleport [DNT]"] = {
451768,
451942,
451992,
},
["[DNT] Reset Gnomes"] = {
451772,
},
["Fire Cannonball"] = {
451775,
},
["Throw Gear"] = {
451778,
},
["Shadowvein Power Substation INVESTIGATION Credit [DNT]"] = {
451780,
},
["Infinite Horror"] = {
451782,
451790,
451791,
451794,
451795,
451796,
451801,
},
["Dim Ritual"] = {
451783,
451784,
451785,
451788,
451789,
},
["Destroy Rubble"] = {
451786,
},
["[DNT]Braunpyke Res Cosmetic"] = {
451787,
},
["Convert Wildercloth Hat"] = {
451797,
},
["Convert Master Wildercloth Hat"] = {
451798,
},
["Abyssal Conduits"] = {
451802,
},
["Arsenic Green"] = {
451804,
451813,
},
["Bloat Burst"] = {
451814,
451815,
},
["[DNT] hazard stop ping"] = {
451819,
},
["Sticky Storm"] = {
451820,
451834,
451841,
},
["Apply Stormbound Armor Kit"] = {
451821,
451824,
451825,
},
["Pulverizing Slam"] = {
451822,
},
["Dual Threat"] = {
451823,
451835,
451839,
},
["Apply Defender's Armor Kit"] = {
451826,
451827,
451828,
},
["Apply Dual Layered Armor Kit"] = {
451829,
451830,
451831,
},
["Cataclysmic Evolution"] = {
451832,
452488,
},
["Restored Coffer Key"] = {
451838,
453185,
1219467,
1239571,
1254739,
1269905,
1269906,
1280013,
},
["Devour Matter"] = {
451840,
451847,
},
["Roof Rockets"] = {
451842,
451852,
},
["Deephaul Ravine Quest"] = {
451844,
},
["Aberrant Alacrity"] = {
451845,
},
["The Assembly of the Deeps Rare Delve Key Purchased"] = {
451846,
},
["Royal Purple"] = {
451850,
451851,
},
["Carmine Red"] = {
451853,
451863,
},
["[DNT]Holy Cosmetic Missiles"] = {
451855,
451858,
},
["[DNT] Aemyra Gossip Script"] = {
451857,
},
["Aberrant Shadows"] = {
451866,
},
["[DNT] Wagon Event Wave 1"] = {
451867,
451870,
},
["Mass Tremor"] = {
451871,
},
["Spontaneous Combustion"] = {
451875,
},
["Crab-Guiding"] = {
451876,
},
["Blue Lightning"] = {
451877,
451885,
},
["Chum The Waters"] = {
451878,
},
["[DNT] Wagon Event Active"] = {
451879,
},
["Assemble Bot"] = {
451883,
451890,
},
["Yellow Ochre"] = {
451889,
451891,
},
["Grimweave Orb"] = {
451893,
451913,
451936,
452041,
452045,
},
["Aberrant Empowerment"] = {
451895,
},
["[DNT]Grand Gluttony Energy"] = {
451899,
},
["Spark Bolt"] = {
451900,
},
["Surekian Gavel (ground visual)"] = {
451907,
},
["Wax Ward"] = {
451924,
},
["Beledar's Grace"] = {
451929,
451930,
451931,
},
["Azerite Surge: III"] = {
451934,
},
["Fishing Journal - Learn - Dilly-Dally Dace"] = {
451935,
},
["Umbral Wind"] = {
451939,
456539,
},
["[DNT] Wagon Event Credit"] = {
451941,
},
["Jade Swiftness"] = {
451943,
},
["Fishing Journal - Learn - Bloody Perch"] = {
451944,
},
["Fishing Journal - Learn - Crystalline Sturgeon"] = {
451945,
},
["Fishing Journal - Learn - Bismuth Bitterling"] = {
451946,
},
["Fishing Journal - Learn - Dornish Pike"] = {
451947,
},
["Fishing Journal - Learn - Quiet River Bass"] = {
451948,
},
["Fishing Journal - Learn - Arathor Hammerfish"] = {
451949,
},
["Fishing Journal - Learn - Azj-Kahet Slum Shark"] = {
451950,
},
["Fishing Journal - Learn - Goldengill Trout"] = {
451951,
},
["Fishing Journal - Learn - Nibbling Minnow"] = {
451952,
},
["Fishing Journal - Learn - Pale Huskfish"] = {
451953,
},
["Fishing Journal - Learn - Regal Dottyback"] = {
451954,
},
["Fishing Journal - Learn - Roaring Anglerseeker"] = {
451955,
},
["Fishing Journal - Learn - Specular Rainbowfish"] = {
451956,
},
["Fishing Journal - Learn - Whispering Stargazer"] = {
451957,
},
["Fishing Journal - Learn - Sanguine Dogfish"] = {
451958,
451967,
},
["Fishing Journal - Learn - Spiked Sea Raven"] = {
451959,
},
["Fishing Journal - Learn - Queen's Lurefish"] = {
451960,
},
["Fishing Journal - Learn - Cursed Ghoulfish"] = {
451961,
},
["Fishing Journal - Learn - Kah, King of the Deeps"] = {
451962,
},
["Fishing Journal - Learn - Entry"] = {
451969,
},
["Lava Fist"] = {
451971,
455136,
},
["Cancel Chunky Viscera"] = {
451973,
},
["Summon Kobyss Monsters"] = {
451979,
},
["Kreeg's Hardy Draught"] = {
451981,
},
["Practice Ravager"] = {
451985,
451987,
451988,
},
["[DNT] Courier Hazard Knockdown"] = {
451986,
},
["[DNT] Apply knockdown area trigger"] = {
451990,
},
["Random Mount - Periodic [DNT]"] = {
451995,
},
["Forge Axe"] = {
451996,
452017,
},
["Viscous Overflow"] = {
451997,
},
["[DNT] Ride River Raft"] = {
451998,
},
["Light Fragment"] = {
451999,
452001,
453956,
454051,
454299,
},
["[DNT] Summon River Raft"] = {
452000,
},
["Encourage!"] = {
452002,
},
["Reset Pipe Puzzle"] = {
452006,
},
["Ribbon"] = {
452010,
},
["[DNT] Shadowy Effect"] = {
452011,
},
["Recently Encouraged"] = {
452015,
},
["[DNT] Push Kobyss Loot"] = {
452020,
},
["Arcane Phoenix - Dissolve Spell - In"] = {
452021,
},
["Play Failure Sound - Sad or Annoyed"] = {
452022,
},
["Oppressive Flames"] = {
452023,
452024,
},
["Play Success Sound - Happy"] = {
452026,
},
["Ensemble: Earthen Copper Regalia"] = {
452029,
},
["Storm Pounce"] = {
452031,
452033,
452035,
452044,
},
["Dark Swipe"] = {
452032,
},
["[DNT]Large Egg Collision"] = {
452038,
452856,
},
["Harvesting Innards"] = {
452040,
},
["Arcane Phoenix - Dissolve Spell - State Out"] = {
452042,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay"] = {
452046,
},
["[DNT] Conversation Ping - Longer Delay"] = {
452047,
},
["[DNT] Bungee Jump 01"] = {
452051,
},
["[DNT] Bungee Jump 02"] = {
452052,
},
["[DNT] Bungee Jump"] = {
452053,
},
["Viscous Coagulation"] = {
452054,
},
["[DNT] Raft Motor Cosmetic"] = {
452074,
},
["Surekian Decapitator"] = {
452084,
452085,
452090,
452167,
},
["[DNT]Twilight Drake RP"] = {
452087,
},
["Zee-Zee Restarts Power Station"] = {
452088,
},
["11.0 Z2 - Max Level - Q8 - PING - Dagran Inside Station Conversation 2"] = {
452089,
},
["Viscous Manipulation"] = {
452091,
},
["[DNT] Lisky is with Player"] = {
452092,
},
["[DNT] Cancel Lisky is with player aura"] = {
452093,
},
["[DNT] Drake Trap Area Trigger"] = {
452095,
},
["[DNT] Jump In Place"] = {
452097,
452102,
},
["Congealed Darkness"] = {
452099,
},
["Steam Summon [DNT]"] = {
452106,
452110,
},
["Classic Timewalking Marker"] = {
452107,
472070,
},
["In Sync"] = {
452108,
},
["Defended"] = {
452111,
},
["Memory of Myself"] = {
452114,
},
["Grim Fang"] = {
452118,
},
["[DNT] Deactivate Console"] = {
452427,
},
["[DNT] \"Special Assignment: A Pound of Cure\" - Stalactite Rockets 03 - Stalactite Falls"] = {
452120,
},
["Animate Shadows"] = {
452121,
452127,
452144,
452145,
},
["Randomly Select Elite Eel"] = {
452122,
},
["[DNT] Trigger Conversation"] = {
452123,
},
["Randomly Select Elite Slime Skeleton"] = {
452124,
},
["Randomly Select Elite Crab"] = {
452125,
},
["[DNT]I'm Listening"] = {
452126,
},
["[DNT]Get outta here!"] = {
452129,
},
["Randomly Select Elite Makrura"] = {
452131,
},
["Randomly Select Elite Salamanther"] = {
452132,
},
["[DNT] Carrying Gear Aura"] = {
452138,
},
["Give 'Em The Boot!"] = {
452142,
},
["Nerubian Gravestone"] = {
452143,
},
["Egg Sac"] = {
452146,
452251,
452842,
452846,
452847,
452848,
452850,
},
["[DNT]Stop Yapping"] = {
452147,
},
["Rigorous Jab"] = {
452151,
},
["That Was Too Easy!"] = {
452152,
},
["Candlelight Shield"] = {
452153,
},
["Raging Pitchfork"] = {
452158,
},
["Chemical Splash"] = {
452160,
},
["Mending Web"] = {
452162,
},
["Surekian Decapitator (ground visual)"] = {
452163,
},
["Doom Dirge"] = {
452164,
},
["Deafening Shriek"] = {
452169,
452176,
472980,
},
["Silksong"] = {
452171,
},
["Infused Fire-Honey Milk"] = {
452172,
452182,
452202,
},
["[DNT] Placeholder Derby Aura"] = {
452175,
},
["Fervent Charge"] = {
452177,
452178,
},
["10.2.7 - Troll - Heritage - Northern Stranglethorn - Ward of Laze (ZCS)"] = {
452179,
},
["[DNT] Bubble Illusion"] = {
452180,
452181,
},
["Wizened Wit"] = {
452183,
},
["Expulsion Protocol"] = {
452186,
},
["Leysight"] = {
452187,
},
["Bag of Angry Fungus"] = {
452191,
452197,
452199,
452200,
},
["Leydrinker"] = {
452196,
453758,
},
["Eureka"] = {
452198,
},
["Bursting with Light"] = {
452203,
},
["Light Burst"] = {
452204,
452206,
},
["[DNT]Black Blood Nozzle On"] = {
452211,
},
["Selected Dragonflight"] = {
452212,
452213,
},
["Anomalous Scan"] = {
452214,
},
["[DNT] Player Can See Ausgazur's Gems - Aura"] = {
452216,
},
["[DNT] AFK Aura - Checking"] = {
452217,
},
["Thundo"] = {
452223,
},
["Cosmetic - Reading Book - All Races [DNT]"] = {
452224,
454034,
},
["Spiderfling"] = {
452227,
},
["Spidersting"] = {
452229,
},
["[DNT]Medium Egg Collision"] = {
452234,
452853,
},
["Preyseeker's Shriek"] = {
452235,
},
["[DNT] Spawn Fog Ambusher"] = {
452236,
},
["Bloodcurdle"] = {
452237,
452239,
452245,
452299,
452313,
},
["[DNT] REMOVE courier auras"] = {
452238,
},
["[DNT] Spooked Cow -  Ping Spell"] = {
452240,
},
["[DNT] Roaming Mongrel -  Ping Spell"] = {
452241,
456316,
},
["Build Stall [DNT]"] = {
452246,
460232,
},
["Approach RP"] = {
452249,
},
["Black Blood Vial"] = {
452261,
452262,
452263,
},
["Creature Eating/Chopping"] = {
452264,
453001,
453004,
},
["Cancel all Auras [DNT]"] = {
452265,
},
["Tier ??"] = {
452267,
1260977,
},
["[DNT]Personal Tabard Kill Credit Spell"] = {
452268,
},
["Deepgrove Rose"] = {
452269,
},
["Quickchange Artist"] = {
452271,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Talk and Talk"] = {
452273,
},
["Aberrant Visions"] = {
452279,
},
["[DNT] Theater Area Trigger"] = {
452281,
},
["Titan Containment [DNT]"] = {
452282,
},
["[DNT] Sit + Eat Meat"] = {
452283,
1294730,
},
["Locus Transference"] = {
452286,
452292,
},
["Strand of the Lord"] = {
452288,
},
["Enslave Earth"] = {
452294,
},
["[DNT] Z'kaxt Area Trigger"] = {
452295,
},
["[DNT] Tox Area Trigger"] = {
452296,
},
["[DNT] Van'atka Area Trigger"] = {
452297,
},
["[DNT] Kahtex Area Trigger"] = {
452298,
},
["Mount Matches"] = {
452302,
},
["Cosmetic - Sleep Zzz - Break on Combat"] = {
452303,
},
["Heritage of the Earthen"] = {
452304,
},
["Blessed Bladework"] = {
452306,
452308,
452309,
},
["Sign of the Past"] = {
452307,
},
["Infected Expulsion"] = {
452314,
452317,
452320,
},
["[DNT] Dummy Aura - Ribbon obtained"] = {
452322,
},
["Mount Assistance"] = {
452324,
452327,
},
["[DNT] Flap"] = {
452329,
},
["Bolt Rain"] = {
452334,
},
["Thunder Bolt"] = {
452335,
},
["Strand of the Ascended"] = {
452337,
},
["[DNT] Kobyss Pause Animation"] = {
452338,
},
["Lightsurge"] = {
452339,
452340,
},
["[DNT] Arathi Pause Animation"] = {
452342,
},
["[DNT] Eyes Aura"] = {
452344,
},
["[DNT] Earthen Pause Animation"] = {
452345,
},
["Eyes Aura [DNT]"] = {
452346,
},
["They're Watching..."] = {
452347,
},
["[DNT] Nerubian Pause Animation"] = {
452348,
},
["Aberrant Horror"] = {
452350,
},
["[DNT] Human Pause Animation"] = {
452352,
},
["[DNT] Goblin Pause Animation"] = {
452353,
},
["[DNT] Orc Pause Animation"] = {
452354,
},
["[DNT] Player Control - Aura - Disable Health Regen"] = {
452355,
},
["[DNT] Draenei Pause Animation"] = {
452357,
},
["[DNT]Flag Personal Tabard Tracking Quest"] = {
452358,
},
["Strand of the Queen"] = {
452360,
},
["Strand of the Sundered"] = {
452361,
452365,
452366,
452800,
452801,
452804,
},
["Summon Savagetalon"] = {
452362,
},
["[DNT] DEPRECATED"] = {
452364,
},
["Strand of the Sage"] = {
452367,
},
["Not Attacking Aura [DNT]"] = {
452373,
},
["Stiff Strike"] = {
452378,
},
["Storm Defender's Axe"] = {
452381,
},
["[DNT]Void Rock smoke"] = {
452383,
},
["Combine Fuel Shards"] = {
452385,
},
["Stomp Beetles - Damage Spell [DNT]"] = {
452386,
},
["Rider of the Apocalypse - Dissolve Spell - In - Frost"] = {
452387,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Special Egg"] = {
452388,
},
["Rider of the Apocalypse - Dissolve Spell - Out - Frost"] = {
452390,
},
["Rider of the Apocalypse - Dissolve Spell - In - BLOOD"] = {
452391,
},
["Rider of the Apocalypse - Dissolve Spell - Out - BLOOD"] = {
452393,
},
["Rider of the Apocalypse - Dissolve Spell - In - DECAY"] = {
452394,
},
["[DNT] Wagon Event Wave 2"] = {
452396,
452397,
},
["[DNT] Wagon Event Wave 3"] = {
452398,
452399,
},
["[DNT] Create Gales"] = {
452400,
},
["Wave of Debilitation"] = {
452403,
453263,
},
["Pursuit of Angriness"] = {
452404,
},
["Focused Hatred"] = {
452405,
},
["Set Fire to the Pain"] = {
452406,
453286,
},
["Improved Soul Rending"] = {
452407,
},
["Violent Transformation"] = {
452409,
},
["Enduring Torment"] = {
452410,
453314,
},
["Untethered Fury"] = {
452411,
},
["Student of Suffering"] = {
452412,
453236,
453239,
},
["Monster Rising"] = {
452414,
452550,
},
["Demonic Intensity"] = {
452415,
},
["Scorpion Explosion"] = {
452417,
},
["[DNT] Dynamite Summon"] = {
452420,
},
["Earthen Explosives"] = {
452421,
},
["Study Notes"] = {
452422,
},
["[DNT] Activate Console"] = {
452426,
},
["11.0 Delves - Kobyss - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452431,
},
["Thundering Bolt"] = {
452445,
},
["Weave-Rat Caches"] = {
452446,
},
["Treasure: Weave-Rat Caches"] = {
452447,
},
["Rapid Summoning"] = {
452450,
},
["Rider of the Apocalypse - Dissolve Spell - Out - DECAY"] = {
452453,
},
["Rider of the Apocalypse - Dissolve Spell - In - UNHOLY"] = {
452455,
},
["Plant Bug"] = {
452465,
452510,
},
["Rider of the Apocalypse - Dissolve Spell - Out - UNHOLY"] = {
452467,
},
["Restoring Earth"] = {
452468,
},
["Mending the Cracks"] = {
452469,
},
["Basket of Draconic Flowers"] = {
452473,
},
["[DNT] Ward Stone Aura 01"] = {
452477,
},
["[DNT] Ward Stone Aura 02"] = {
452478,
},
["[DNT] Ward Stone Aura 03"] = {
452479,
},
["Ruby Blossom"] = {
452480,
},
["Azure Lily"] = {
452481,
},
["Viridian Bloom"] = {
452482,
},
["Obsidian Iris"] = {
452483,
},
["Time-Touched Daisy"] = {
452484,
},
["Fel Desolation"] = {
452486,
},
["Consuming Fire"] = {
452487,
456640,
},
["Sigil of Doom"] = {
452490,
462030,
469991,
},
["Fight Through the Flames"] = {
452494,
},
["Abyssal Gaze"] = {
452497,
},
["[DNT] Caught That Kills You"] = {
452500,
},
["Caught That Kills You"] = {
452501,
},
["Dark Fervor"] = {
452502,
},
["Interface Assignment"] = {
452504,
464242,
464243,
464244,
464245,
464246,
464247,
},
["Weaver's Parcel"] = {
452505,
},
["General's Warchest"] = {
452507,
},
["Hero Memorials"] = {
452508,
},
["Bounties & Memorials"] = {
452509,
},
["[DNT] Shalewing"] = {
452512,
},
["Earthen Ire"] = {
452514,
452518,
452890,
},
["[DNT] Greench Died"] = {
452517,
},
["Inventor's Guile"] = {
452519,
},
["Summon Stoneborn Colossus"] = {
452520,
},
["Summon Queen's Enforcer"] = {
452521,
},
["Vizier's Coffers"] = {
452522,
},
["Diplomatic Exchange"] = {
452523,
},
["Disruption & Excavation"] = {
452525,
},
["Cocooned - TESTING [DNT]"] = {
452527,
},
["Summon Ancient  T3"] = {
452531,
},
["Magical Mischief"] = {
452533,
1236603,
},
["Summon Ancient Watcher"] = {
452534,
},
["Ethereal Sphere"] = {
452535,
452547,
452554,
},
["Hand of Fate"] = {
452536,
},
["Fatebound Coin (Tails)"] = {
452538,
452917,
},
["Fatebound Coin"] = {
452542,
452544,
452555,
452557,
452558,
452559,
452740,
452741,
452742,
453010,
453012,
453014,
453016,
},
["[DNT]Dead Red Dragon"] = {
452549,
},
["Flag Timer"] = {
452551,
},
["Summon Corrupted Soul"] = {
452553,
},
["Summon Dark Sentinel"] = {
452564,
},
["Gruesome Intellect"] = {
452565,
},
["Retch Refuse"] = {
452567,
},
["Eligibility Aura [DNT]"] = {
452569,
1312040,
},
["Start Event for Linked Quests [DNT]"] = {
452572,
454457,
467495,
468217,
469157,
474458,
1213953,
1216899,
1219106,
1269177,
1269344,
1270106,
},
["[DNT]Grim Batol Elementalist RP Channel"] = {
452577,
},
["Lumberjack Freed [DNT]"] = {
452579,
},
["[DNT]Rain of Fire RP"] = {
452580,
452581,
},
["[DNT] grant item: mangled taro"] = {
452582,
},
["Grabbing Taro"] = {
452585,
},
["[DNT] grant item: pristine taro"] = {
452586,
},
["Grabbing taro"] = {
452587,
},
["[DNT]Lava Burst"] = {
452588,
452589,
452628,
452629,
452630,
452631,
},
["Grant Kill Credit + item: garlic collected [DNT]"] = {
452590,
},
["Spool of Eternal Thread"] = {
452591,
457985,
457989,
457992,
457994,
457995,
457996,
},
["[DNT]Lava Hand Visual"] = {
452627,
},
["Grant Kill Credit: Sous progress [DNT]"] = {
452632,
},
["Peel Garlic"] = {
452633,
},
["Cube Taro"] = {
452634,
},
["Mince Herbs"] = {
452635,
},
["Chop Chard"] = {
452636,
},
["Ask Question: Cave?"] = {
452637,
},
["Ask Question: Recipe?"] = {
452638,
},
["Ask Question: Vegetables?"] = {
452639,
},
["[DNT] Sous override"] = {
452640,
},
["Grant Kill Credit: Question asked [any] [DNT]"] = {
452641,
},
["Frayfeather Hippogryph"] = {
452643,
},
["Area Trigger visual (Circle + Arrow) [DNT]"] = {
452644,
},
["Amani Hunting Bear"] = {
452645,
},
["[DNT] \"Here's the Plan\" - Listen to Faerin - Gossip Controller Aura"] = {
452646,
},
["Summon Portable Profession Possibility Projector"] = {
452647,
},
["KC: Helped Small - House [DNT]"] = {
452648,
},
["[DNT] Credit: Fog Dispersed"] = {
452652,
},
["Alchemist's Lab Bench"] = {
452655,
},
["Antifogmatic"] = {
452657,
},
["Call Klanker!"] = {
452658,
452659,
},
["Memory Appear"] = {
452660,
452663,
},
["Ride Klanker"] = {
452662,
},
["[DNT]Cosmetic Black Blood Missile - Small"] = {
452668,
},
["[DNT] cooking done ping"] = {
452669,
},
["[DNT]Cosmetic Black Blood Missile"] = {
452670,
},
["Concentrated Burst"] = {
452671,
},
["Water Pulse Trap (DNT)"] = {
452672,
},
["Blacksmith's Forge"] = {
452673,
},
["Enchanter's Lectern"] = {
452674,
},
["Tinker's Workbench"] = {
452675,
},
["Scribe's Drafting Table"] = {
452676,
},
["Jeweler's Bench"] = {
452677,
},
["Leatherworker's Tool Bench"] = {
452678,
},
["Tailor's Work Table"] = {
452679,
},
["[DNT] Credit: Start Maintenance"] = {
452680,
},
["[DNT] Danagh Summon"] = {
452682,
},
["[DNT] Maintain Danagh Summon"] = {
452683,
},
["Event if Ch3 Q06.5 Both Completed [DNT]"] = {
452690,
},
["[DNT]Cosmetic Black Blood Missile - Medium"] = {
452691,
},
["[DNT]Cosmetic Black Blood Missile - Large"] = {
452692,
},
["[DNT] Spawn Ooze Send Event"] = {
452695,
},
["[DNT] Cancel Maintenance Auras"] = {
452696,
},
["Cooking Fire Hazard"] = {
452697,
},
["[DNT] Volatile Barrel"] = {
452700,
},
["Cover Pulse (DNT)"] = {
452703,
452704,
},
["Misty"] = {
452706,
},
["[DNT] Summon Guardian: Cave Chef"] = {
452709,
452710,
},
["Craggles"] = {
452711,
},
["Arcane Phoenix - Dissolve Delay and Transport"] = {
452714,
},
["Dragonblight - Webbed Crusader Scenario Aura"] = {
452717,
},
["11.0 Delves - Kobyss - Slippery Syphoner - Submerge and Emerge (Hufton)"] = {
452726,
},
["[DNT] Player In Cave"] = {
452728,
},
["Domineering Gore"] = {
452730,
},
["Webbed Crusader Death - Summon Freed Crusader"] = {
452731,
},
["[DNT] Shortcut 01"] = {
452732,
},
["Webbed Crusader Death - Summon Ambusher"] = {
452734,
},
["Ironstrider Support"] = {
452735,
},
["[DNT] first taro pull ping"] = {
452744,
},
["Fake Bubble (DNT)"] = {
452747,
},
["Summon Elusive Gargantuan Stormscale"] = {
452749,
},
["Necrotic Bubble"] = {
452750,
},
["[DNT]Dead Red Dragon Center"] = {
452751,
},
["Transform (DNT)"] = {
452756,
},
["Air Sanctuary (DNT)"] = {
452758,
453195,
},
["[DNT] Cosmetic - AI Face Target"] = {
452759,
},
["Scrabbling!"] = {
452762,
453032,
},
["Radiant Blow"] = {
452764,
},
["Nap"] = {
466728,
},
["Heartseeking Health Injector"] = {
452767,
452831,
452832,
452833,
452871,
},
["[PH] NerubianBeetleLargeMount (Blue)"] = {
452768,
},
["[DNT]Shadow Channel Beam (Sparring)"] = {
452770,
},
["[DNT] Cancel Gear Carry"] = {
452771,
},
["Summon Elusive Gloomstinger"] = {
452773,
},
["Test Slot"] = {
452775,
452783,
},
["Summon Elusive Terrorwing Stinger"] = {
452776,
},
["[PH] NerubianBeetleLargeMount (Green)"] = {
452777,
},
["Ivory Goliathus"] = {
452779,
},
["[PH] NerubianBeetleLargeMount (Purple)"] = {
452780,
},
["Otherworldly Rage"] = {
452785,
},
["Summon Elusive Kaheti Battle Tank"] = {
452787,
},
["[DNT] Bountiful"] = {
452796,
463584,
463585,
463586,
463587,
463588,
463589,
463590,
463591,
463592,
463593,
463594,
466981,
469986,
1226982,
1240040,
},
["Catalyze Mutation"] = {
452802,
453960,
},
["[DNT] Sparring Shadow Periodic Aura"] = {
452805,
},
["[DNT] Pause Wave Aura"] = {
452807,
},
["[DNT] Creator Pause Ping"] = {
452808,
},
["[DNT] Creator Start Ping"] = {
452809,
},
["Shifting Carapace"] = {
452810,
452812,
452813,
},
["Jump to Point"] = {
452811,
},
["[DNT] machine despawn ping"] = {
452814,
},
["Whitemane's Horse"] = {
452817,
},
["Caustic Globule"] = {
452818,
1289201,
1289993,
1290338,
},
["Memory of Ancient Weapons"] = {
452819,
452859,
453554,
},
["Mograine's Horse"] = {
452820,
},
["Memory VFX"] = {
452821,
},
["Nazgrim's Horse"] = {
452822,
},
["Trollbane's Horse"] = {
452823,
},
["Z2 - World Boss Area Trigger Aura"] = {
452825,
},
["Emptiness of the Void Targeting [DNT]"] = {
452826,
},
["[DNT] DONATE 5 Carrying Ore"] = {
452827,
},
["Emptiness of the Void visual  [DNT]"] = {
452829,
},
["Showoff (Spark/Machine Speaker)>Applaud [DNT]"] = {
452836,
},
["AMP Unit Condition Test Spell [DNT]"] = {
452838,
},
["Befriend Lynx"] = {
452841,
},
["Handing out Flyer"] = {
452849,
1306980,
},
["[DNT]Small Egg Collision"] = {
452854,
452855,
},
["Face Grab"] = {
452858,
452875,
452877,
},
["Corpse Catcher [DNT]"] = {
452861,
452864,
},
["Tinkers"] = {
452863,
},
["[DNT] Honey Barrel Spawn Conditional Visuals"] = {
452866,
},
["Fearbreaker's Echo"] = {
452867,
452872,
},
["Overclocked S.E.L.F.I.E. Camera"] = {
452869,
},
["Earthen Delivery Drill"] = {
452870,
452929,
452944,
452948,
452949,
},
["[DNT] Workshop Area Trigger"] = {
452873,
},
["[DNT] Machine Console Explosion"] = {
452874,
},
["[DNT] World State Script - Public Event - Skardyn Swarm Absorb Increment"] = {
452876,
},
["[DNT] Dead Dragon Visual"] = {
452879,
},
["Poison Storm"] = {
452881,
},
["Steam Nova"] = {
452884,
},
["[DNT] Puppet"] = {
452885,
},
["[DNT] murroch inkeeper movekit replacement"] = {
452889,
},
["Heartseeking Health Injector {TEST}"] = {
452891,
},
["[DNT] Puppet Strings"] = {
452892,
452908,
455442,
},
["[DNT] Cosmetic - Nerubian Carriage Reins to Beetle"] = {
452893,
},
["Demonic Tactics"] = {
452894,
},
["[DNT] Player Vehicle for Mole"] = {
452899,
},
["Heartseeking Health Injector {TEST2}"] = {
452900,
},
["Complete Objectives [DNT]"] = {
452901,
1303867,
},
["Swift Artifice"] = {
452902,
},
["[DNT]Bugs Be Upon Ye"] = {
452906,
},
["Crushing Jaws"] = {
452910,
},
["Affectionate"] = {
452911,
452931,
},
["Stone Blood Venom"] = {
452912,
},
["Lamplighter's Protection"] = {
452915,
452918,
},
["Fatebound Coin (Heads)"] = {
452923,
456479,
},
["[DNT] Cosmetic - Purple Web Beam"] = {
452925,
},
["Demonic Healthstone"] = {
452930,
},
["Skardyn Transformation"] = {
452933,
},
["[DNT]Achievement Tracker"] = {
452935,
1246717,
1272859,
},
["Triangulation Matrix"] = {
452940,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
452942,
},
["11.0 Delves - Kobold - NPCs Interact - Ad on Aura - Roar and Cower (Hufton)"] = {
452950,
},
["[DNT] Boss Golem Cosmetic"] = {
452951,
},
["[DNT] Murroch inkeeper ping"] = {
452952,
},
["Webbing [DNT]"] = {
452964,
},
["[DNT] Ogre Warlock Channel"] = {
452973,
},
["[DNT] AOE Cower"] = {
452974,
452975,
},
["Fury of the Roots"] = {
452977,
452983,
453031,
453106,
453368,
453415,
},
["[DNT] Corrupted Egg Periodic Aura"] = {
452979,
},
["Voidquake"] = {
452980,
452981,
},
["Create Demonic Healthstone"] = {
452982,
452987,
},
["[DNT] Lisky and Skorthuz walk off (SRO)"] = {
452984,
},
["[DNT]Void Beam Channel"] = {
452991,
},
["Cogwalker Support"] = {
452992,
},
["Call R-K-MEDES!"] = {
452995,
},
["[DNT] Web Orb"] = {
452996,
},
["Energized Familiar"] = {
452997,
454020,
},
["Improved Touch of the Magi"] = {
453002,
},
["[DNT] Lihtgat Eating"] = {
453006,
},
["Nerubian Swarmer - Carry Spool [DNT]"] = {
453008,
},
["[DNT] Murroch repair dialogue 1"] = {
453011,
},
["[DNT] Energy Reading Override"] = {
453023,
},
["[DNT]  Energy Reading Area Trigger Aura"] = {
453026,
},
["Constrained Rage"] = {
453027,
},
["Fire from Above"] = {
453030,
},
["Call Down Beam Visual"] = {
453033,
},
["Volatile Agony"] = {
453034,
453035,
},
["Potion Bomb Explosion"] = {
453039,
},
["Conductive Pursuit"] = {
453041,
453042,
453048,
453052,
},
["Clearing..."] = {
453047,
},
["[DNT] Mist Channel"] = {
453058,
},
["[DNT] Summon Cogwalker"] = {
453060,
},
["[DNT] Maintain Cogwalker Summon"] = {
453061,
},
["Void-tinged Slam"] = {
453062,
453064,
},
["Bandana [DNT]"] = {
453065,
},
["Empowered Unstable Affliction"] = {
453070,
453077,
},
["Gooey Volley"] = {
453073,
},
["Dalaran Sewer Turtle"] = {
453076,
},
["Knockback + 3 sec stun [DNT]"] = {
453078,
},
["Improved Shadow Bolt"] = {
453080,
},
["Relinquished"] = {
453083,
},
["Expel Ooze"] = {
453084,
453088,
453093,
},
["Summon Balloon [DNT]"] = {
453089,
453111,
453312,
460186,
460188,
460189,
},
["Honey Puddle"] = {
453098,
453101,
},
["[DNT] Cosmetic - Ascended Nerubian Eating Leech"] = {
453104,
},
["Summoner's Embrace"] = {
453105,
},
["Jagged Rock"] = {
453116,
453119,
453121,
},
["[DNT] Puppetmaster Web Beam"] = {
453127,
},
["Kobyss Puzzle (DNT)"] = {
453128,
},
["Lob Glob"] = {
453129,
453130,
473918,
473921,
473923,
473933,
},
["Caustic Glob"] = {
453131,
},
["Rewards Cutoff"] = {
453132,
},
["[DNT] Fury of N'Zoth"] = {
453133,
453186,
},
["[DNT] Q03 Draenei Conversation"] = {
453134,
},
["Wrapped Spool"] = {
453135,
1232286,
},
["[DNT] Q03 Goblin Conversation"] = {
453136,
},
["[DNT] Q03 Human Conversation"] = {
453137,
},
["[DNT] Q03 Orc Conversation"] = {
453138,
},
["Cancel Puzzle (DNT)"] = {
453139,
462932,
1216663,
},
["Collapsing Night"] = {
453140,
453141,
453153,
453154,
453171,
453173,
453184,
},
["[DNT] murroch saurolisk ping area"] = {
453143,
},
["Cindervenom Barrage"] = {
453144,
453145,
},
["[DNT] Cogwalker Anim Replacement"] = {
453148,
},
["Gossamer Webbing"] = {
453149,
453152,
},
["[DNT] Cogwalker Mount Anim Replacement"] = {
453150,
},
["[DNT] Cogwalker Anim Replacement Auras"] = {
453151,
},
["Cool Glasses"] = {
453155,
},
["Beledar's Attunement"] = {
453156,
},
["Cave Spelunker's Torch"] = {
453163,
},
["Necrotic Sting"] = {
453164,
453174,
},
["Cunning Cruelty"] = {
453172,
},
["Jump Defense Point"] = {
453178,
},
["Contribute Wax"] = {
453180,
},
["[DNT]Smokey Soil"] = {
453181,
},
["Fracturing Crags"] = {
453187,
453188,
453190,
453192,
},
["Fungi Fireball"] = {
453191,
},
["Silver Linin' Scepter"] = {
453193,
},
["Necro Warning (DNT)"] = {
453197,
},
["Ejecting Tremor"] = {
453200,
1217608,
},
["[DNT] Q04 Beckon Conversation"] = {
453201,
},
["Crush Windpipe"] = {
453202,
453203,
453262,
},
["[DNT] Cindering Wounds"] = {
453204,
},
["Lingering Effluvia"] = {
453211,
453377,
},
["Obsidian Beam"] = {
453212,
453213,
453214,
453275,
453310,
},
["Commendation of the Thorium Brotherhood"] = {
453215,
},
["Commendation of the Zandalar Tribe"] = {
453217,
},
["Commendation of the Defilers"] = {
453218,
},
["Commendation of the League of Arathor"] = {
453219,
},
["Commendation of the Argent Dawn"] = {
453220,
},
["Commendation of the Timbermaw Hold"] = {
453221,
},
["Commendation of the Wintersaber Trainers"] = {
453223,
},
["Commendation of the Ravasaur Trainers"] = {
453225,
},
["Commendation of the Frostwolf Clan"] = {
453226,
},
["Commendation of the Stormpike Guard"] = {
453227,
},
["Commendation of the Hydraxian Waterlords"] = {
453228,
},
["Commendation of the Warsong Outriders"] = {
453229,
},
["Commendation of the Silverwing Sentinels"] = {
453230,
},
["Commendation of the Brood of Nozdormu"] = {
453231,
},
["[DNT] Player Can Move Through Cave Door"] = {
453238,
},
["Root Renewal"] = {
453242,
453252,
},
["Bursting Coagulum"] = {
453247,
},
["Savage Ebony Battle Turtle"] = {
453255,
},
["Ride [DNT]"] = {
453256,
459719,
},
["Lil' Flameo"] = {
453266,
},
["[DNT] Fog Beast Effect"] = {
453269,
},
["Trungally Spore Bomb"] = {
453273,
453291,
453292,
},
["Reset Alchemy Cooldowns"] = {
453274,
},
["Personal Phase Aura [DNT]"] = {
453276,
},
["Trungally Spores"] = {
453277,
},
["Arathor Courier's Satchel"] = {
453281,
},
["Captain of the Sureki"] = {
453287,
453288,
},
["[DNT] Wicklighter Stand anim change"] = {
453296,
},
["Engaging Return Protocols"] = {
453299,
},
["Summon Cogwalker"] = {
453300,
453301,
},
["Massive Sapphire Chunk"] = {
453304,
},
["Tied Up (DNT)"] = {
453308,
},
["Silkent Shot"] = {
453309,
},
["The Professor's Pentagold Prism"] = {
453313,
},
["Bountiful!"] = {
453315,
},
["Ejected From City"] = {
453316,
453351,
453819,
459043,
459044,
},
["Webbed Up"] = {
453317,
453318,
453349,
453818,
459041,
},
["Nerubian Swarmer - Carry Scroll [DNT]"] = {
453322,
},
["Sugar Shrooms"] = {
453324,
},
["Abandoned Loot"] = {
453325,
},
["Teleport: Awakening Machine"] = {
453336,
460387,
},
["Teleport: Awakening Vestibule"] = {
453337,
},
["[DNT] Arbauch's Ward Visual"] = {
453347,
},
["Web Visuals Despawn [DNT]"] = {
453361,
},
["Clear Web Cocoon [DNT]"] = {
453363,
},
["Clear Web Visuals [DNT]"] = {
453364,
},
["Web Eject [DNT]"] = {
453365,
},
["Achievement Listener"] = {
453370,
},
["Awful [DNT]"] = {
453378,
},
["Shut Down Personal Phase [DNT]"] = {
453379,
},
["Poor [DNT]"] = {
453380,
},
["Erosion-Polished Slate"] = {
453381,
},
["Ok [DNT]"] = {
453382,
},
["Good [DNT]"] = {
453383,
},
["Memory of Thorns"] = {
453386,
453390,
453396,
453559,
},
["[DNT] Ping Cogwalker - Walkoff"] = {
453389,
},
["Eradicator's Mark"] = {
453391,
453392,
454666,
454673,
454677,
},
["[DNT] Tending the Bar"] = {
453397,
},
["Memory of a Frenzied Battle"] = {
453401,
453410,
},
["[DNT] Final Vanishing Stalker Slain"] = {
453402,
},
["Whirling Fire"] = {
453405,
},
["Whirling Water"] = {
453407,
465843,
},
["Whirling Air"] = {
453409,
},
["Launch Quest - The Dragon Isles Await [DNT]"] = {
453412,
453519,
465294,
465296,
},
["Finalize Dish [DNT]"] = {
453414,
},
["Pulling weeds..."] = {
453417,
},
["Buttercup Hologram"] = {
453419,
},
["Shut Down set Ping Aura [DNT]"] = {
453421,
},
["Check for Players [DNT]"] = {
453422,
},
["[DNT] Scenario - Send Event - Progress Increment 3"] = {
453423,
},
["Feeling the Side Effects"] = {
453425,
453427,
},
["Mean Streak"] = {
453428,
},
["Volatile Ooze"] = {
453429,
453431,
},
["Icy Explosion"] = {
453432,
},
["Nerubian Priest - Hold Scroll [DNT]"] = {
453434,
},
["Lava Drench"] = {
453435,
453437,
},
["Goblin Ice Mine"] = {
453436,
453438,
},
["Unstable Presence"] = {
453439,
453442,
},
["[DNT]Dummy Test"] = {
453446,
},
["Vanguard of Justice"] = {
453451,
},
["Edge Case"] = {
453457,
},
["Recently Punished"] = {
453463,
},
["Summon Rook [DNT]"] = {
453470,
},
["Speak to Shipwright [DNT]"] = {
453476,
},
["Remove Cocoon [DNT]"] = {
453479,
},
["[DNT] Summon Mineral Elemental"] = {
453480,
},
["Gone with the Wind"] = {
453481,
},
["11.0 Delves - Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
453483,
},
["Memory of Sustained Life"] = {
453485,
453486,
453557,
},
["Recalibrated Safety Fuses"] = {
453488,
},
["[DNT] Drain Corpse"] = {
453489,
},
["Memory of Cheated Death"] = {
453490,
453492,
453555,
},
["Car Phone"] = {
453491,
},
["Deathstalker"] = {
453494,
},
["Decay Spread (DNT)"] = {
453495,
},
["[DNT] Questline Complete Send Event"] = {
453500,
},
["Shroom Destroyed (DNT)"] = {
453502,
},
["11.0 Delves - Nerubian - Submerge and Emerge (Hufton)"] = {
453504,
},
["Sureki Shockwaves"] = {
453507,
453509,
},
["Pocket Grenade"] = {
453510,
453782,
},
["Decay Swirl"] = {
453511,
453512,
453514,
},
["Decay Slam"] = {
453513,
},
["[DNT] Summon Alternative Vignette Stalker"] = {
453515,
},
["[DNT] Start Scenario - Silithus"] = {
453516,
},
["Radiant Chord Toy"] = {
453517,
},
["Shadowcaster"] = {
453518,
},
["[DNT] Scenario - Send Event - Mid Boss Kill Credit"] = {
453520,
},
["Bloodletting Rend"] = {
453551,
},
["Memory of Frenzied Battle"] = {
453552,
},
["Dyed Royal Purple"] = {
453558,
},
["Dyed Carmine Red"] = {
453561,
},
["Dyed Arsenic Green"] = {
453566,
},
["Pact of the Ered'ruin"] = {
453568,
},
["[PH] Erupting Protection Seal"] = {
453569,
},
["[PH] Arathor Armor Patch"] = {
453570,
},
["[PH] Crystal Gazer's Gauntlets"] = {
453571,
},
["Beledar's Blessing"] = {
453572,
466607,
466608,
466612,
},
["[PH] Avoiding Grasp"] = {
453574,
},
["[PH] Entangled Claymore"] = {
453576,
},
["Bone Chilling Shout"] = {
453577,
},
["[DNT] Get POI Bunnies"] = {
453578,
},
["Scrape"] = {
453580,
},
["Thwap!"] = {
453588,
453591,
},
["Doomguard"] = {
453590,
1251979,
},
["Blood Walking"] = {
453595,
},
["[DNT] The Black Blood Power Bar Color"] = {
453596,
},
["Draw!"] = {
453597,
},
["Arcane Debilitation"] = {
453598,
453599,
},
["Aether Attunement"] = {
453600,
453601,
453602,
458388,
1243307,
},
["Ping Victory (DNT)"] = {
453603,
},
["Munchies"] = {
453604,
},
["Extermination Protocol"] = {
453611,
453612,
},
["Pet-Sized Candle"] = {
453621,
},
["Monk Brewmaster 11.0 Class Set 2pc"] = {
453623,
},
["Monk Brewmaster 11.0 Class Set 4pc"] = {
453624,
},
["Monk Windwalker 11.0 Class Set 4pc"] = {
453625,
454505,
},
["Monk Windwalker 11.0 Class Set 2pc"] = {
453626,
},
["Monk Mistweaver 11.0 Class Set 4pc"] = {
453627,
},
["Monk Mistweaver 11.0 Class Set 2pc"] = {
453628,
},
["Death Knight Blood 11.0 Class Set 2pc"] = {
453629,
},
["Death Knight Blood 11.0 Class Set 4pc"] = {
453630,
},
["Death Knight Frost 11.0 Class Set 4pc"] = {
453631,
},
["Death Knight Unholy 11.0 Class Set 4pc"] = {
453632,
},
["Death Knight Unholy 11.0 Class Set 2pc"] = {
453633,
},
["Death Knight Frost 11.0 Class Set 2pc"] = {
453634,
},
["Warrior Arms 11.0 Class Set 2pc"] = {
453636,
},
["Warrior Arms 11.0 Class Set 4pc"] = {
453637,
},
["Warrior Fury 11.0 Class Set 4pc"] = {
453638,
},
["Warrior Fury 11.0 Class Set 2pc"] = {
453639,
},
["Warrior Protection 11.0 Class Set 2pc"] = {
453640,
},
["Warrior Protection 11.0 Class Set 4pc"] = {
453641,
},
["Warlock Affliction 11.0 Class Set 4pc"] = {
453642,
},
["Warlock Affliction 11.0 Class Set 2pc"] = {
453643,
},
["Warlock Demonology 11.0 Class Set 2pc"] = {
453644,
},
["Warlock Demonology 11.0 Class Set 4pc"] = {
453645,
},
["Warlock Destruction 11.0 Class Set 4pc"] = {
453646,
},
["Warlock Destruction 11.0 Class Set 2pc"] = {
453647,
},
["Hunter Marksmanship 11.0 Class Set 2pc"] = {
453648,
},
["Hunter Marksmanship 11.0 Class Set 4pc"] = {
453650,
},
["Hunter Beast Mastery 11.0 Class Set 4pc"] = {
453651,
},
["Hunter Survival 11.0 Class Set 2pc"] = {
453652,
},
["Hunter Survival 11.0 Class Set 4pc"] = {
453653,
},
["Hunter Beast Mastery 11.0 Class Set 2pc"] = {
453654,
},
["Paladin Retribution 11.0 Class Set 2pc"] = {
453655,
},
["Paladin Retribution 11.0 Class Set 4pc"] = {
453656,
},
["Paladin Protection 11.0 Class Set 2pc"] = {
453657,
},
["Paladin Holy 11.0 Class Set 2pc"] = {
453658,
},
["Paladin Holy 11.0 Class Set 4pc"] = {
453659,
},
["[DNT] Shortcut 1 Progress"] = {
453661,
},
["Paladin Protection 11.0 Class Set 4pc"] = {
453662,
},
["Druid Guardian 11.0 Class Set 4pc"] = {
453664,
},
["Druid Guardian 11.0 Class Set 2pc"] = {
453665,
},
["Druid Balance 11.0 Class Set 2pc"] = {
453666,
},
["Druid Balance 11.0 Class Set 4pc"] = {
453667,
},
["Druid Restoration 11.0 Class Set 4pc"] = {
453668,
},
["Druid Restoration 11.0 Class Set 2pc"] = {
453669,
},
["Druid Feral 11.0 Class Set 2pc"] = {
453670,
},
["Evoker Augmentation 11.0 Class Set 4pc"] = {
453671,
456220,
456221,
},
["Evoker Augmentation 11.0 Class Set 2pc"] = {
453672,
},
["Evoker Preservation 11.0 Class Set 2pc"] = {
453673,
},
["Evoker Preservation 11.0 Class Set 4pc"] = {
453674,
},
["Evoker Devastation 11.0 Class Set 4pc"] = {
453675,
},
["Evoker Devastation 11.0 Class Set 2pc"] = {
453676,
},
["Priest Holy 11.0 Class Set 2pc"] = {
453677,
},
["Priest Holy 11.0 Class Set 4pc"] = {
453678,
},
["Priest Discipline 11.0 Class Set 4pc"] = {
453679,
},
["Priest Discipline 11.0 Class Set 2pc"] = {
453680,
},
["Priest Shadow 11.0 Class Set 2pc"] = {
453681,
},
["Priest Shadow 11.0 Class Set 4pc"] = {
453682,
},
["Shaman Elemental 11.0 Class Set 2pc"] = {
453684,
},
["Shaman Elemental 11.0 Class Set 4pc"] = {
453685,
},
["[DNT] Accepting Donations"] = {
453686,
},
["Absolute Murder"] = {
453687,
453693,
},
["Ferocity of F'harg"] = {
453704,
},
["Shaman Restoration 11.0 Class Set 2pc"] = {
453705,
},
["Shaman Restoration 11.0 Class Set 4pc"] = {
453706,
},
["Demon Hunter Vengeance 11.0 Class Set 2pc"] = {
453707,
},
["Shaman Enhancement 11.0 Class Set 4pc"] = {
453708,
},
["Soggy Smash"] = {
453709,
},
["Demon Hunter Vengeance 11.0 Class Set 4pc"] = {
453710,
},
["Demon Hunter Havoc 11.0 Class Set 2pc"] = {
453711,
454616,
},
["Demon Hunter Havoc 11.0 Class Set 4pc"] = {
453712,
454626,
},
["Rogue Assassination 11.0 Class Set 2pc"] = {
453713,
},
["Rogue Assassination 11.0 Class Set 4pc"] = {
453714,
},
["Rogue Outlaw 11.0 Class Set 2pc"] = {
453715,
},
["Rogue Subtlety 11.0 Class Set 2pc"] = {
453716,
},
["Rogue Subtlety 11.0 Class Set 4pc"] = {
453717,
},
["Rogue Outlaw 11.0 Class Set 4pc"] = {
453718,
},
["Mage Frost 11.0 Class Set 2pc"] = {
453719,
},
["Mage Frost 11.0 Class Set 4pc"] = {
453720,
},
["Mage Fire 11.0 Class Set 4pc"] = {
453721,
},
["Mage Fire 11.0 Class Set 2pc"] = {
453722,
},
["Mage Arcane 11.0 Class Set 2pc"] = {
453723,
},
["Mage Arcane 11.0 Class Set 4pc"] = {
453724,
},
["[DNT] Bombing Run Drake Guard Tracking Aura"] = {
453725,
},
["Word of Supremacy"] = {
453726,
},
["Everburning Ignition"] = {
453727,
453734,
453762,
453764,
453765,
453796,
453797,
453836,
453837,
453838,
453839,
},
["Heightened Alteration"] = {
453729,
},
["Radiant Song"] = {
453731,
},
["Briny Vomit"] = {
453732,
453733,
453747,
453748,
453757,
453760,
453761,
},
["Kelpsplosion"] = {
453735,
453736,
453738,
453745,
453749,
458788,
},
["Kick Salt"] = {
453739,
},
["Faithful Dog"] = {
453741,
},
["Aerial Defense Orbs"] = {
453742,
453743,
453750,
453756,
453767,
},
["Quickwick Quick Candle Kit"] = {
453753,
453759,
},
["Holyfire Smite"] = {
453763,
},
["Holyfire Nova"] = {
453766,
},
["Leydrinker Echo"] = {
453770,
457507,
},
["Kill Credit: Kick Salt"] = {
453775,
},
["Titanic Flames"] = {
453776,
},
["Manifested Power"] = {
453783,
},
["Earthen Ordinant's Ramolith"] = {
453785,
},
["[DNT] Nerubian Carry Food Tray 01"] = {
453794,
},
["Empowered Surges"] = {
453799,
},
["Gathering Tools"] = {
453812,
463323,
},
["Concealed Chaos Component"] = {
453813,
453817,
455326,
},
["[DNT] Cruisin' for a Bruisin'"] = {
453815,
453816,
453831,
},
["Royal Thread"] = {
453820,
453825,
},
["Concealed Chaos Cooldown"] = {
453823,
},
["Energy Cycle"] = {
453828,
},
["Awakening Calling"] = {
453840,
453841,
},
["Abort Conversations [DNT]"] = {
453842,
469374,
},
["Concentrated Infusion"] = {
453844,
},
["Resonant Energy"] = {
453845,
453846,
453850,
},
["Periodic Webbing Aura [DNT]"] = {
453853,
},
["Mountain Jump"] = {
453854,
453855,
},
["Webbed Victim"] = {
453856,
},
["Ocean's Reckoning"] = {
453863,
453871,
455635,
},
["[DNT] Donating Aura"] = {
453866,
},
["Trade Inspector"] = {
453873,
},
["Regurgitate Souls"] = {
453875,
453882,
453885,
453892,
453965,
455667,
},
["Militant Green"] = {
453876,
453878,
453879,
},
["Cinderbrew Reserve"] = {
453877,
453971,
},
["[DNT] Alhainr Flower Aura"] = {
453881,
454604,
},
["Cancel Ribbon Spell Override Aura [DNT]"] = {
453886,
},
["Silkspin"] = {
453888,
453889,
},
["[DNT] Alhainr Ghost Effect"] = {
453890,
},
["Informing"] = {
453893,
},
["Midnight Purple"] = {
453894,
},
["[DNT] REMOVE Donating Aura"] = {
453895,
},
["Haranir Transform"] = {
453896,
456427,
468982,
474041,
},
["Sporesong"] = {
453897,
453945,
453946,
453976,
454417,
454597,
1222734,
1222738,
},
["See Harronir Transformed Phase"] = {
453903,
},
["[DNT] Tornado"] = {
453904,
},
["Huge Foot Kick"] = {
453906,
},
["Demonic Brutality"] = {
453908,
},
["Wobbles"] = {
453913,
},
["Port to Zandalar [DNT]"] = {
453914,
462349,
},
["Port to Depot [DNT]"] = {
453915,
462345,
},
["Perfected Form"] = {
453917,
},
["Incessant Screams"] = {
453918,
453936,
453943,
},
["Cosmic Infusion"] = {
453920,
1234571,
},
["Sovereign Finery Chest"] = {
453922,
455871,
},
["Coppers"] = {
453923,
},
["[DNT] Shortcut 1 Activation"] = {
453928,
},
["Adventurer's Warbound Battlegear Drop"] = {
453929,
},
["Skeleton King Outfit"] = {
453930,
},
["Superstar"] = {
453932,
},
["Purchaseable Restored Coffer Key"] = {
453933,
467093,
1224304,
},
["Discounted Restored Coffer Key"] = {
453934,
467087,
},
["Hatching..."] = {
453937,
},
["Web Shackled"] = {
453941,
},
["Mini ToS [DNT]"] = {
453952,
},
["Golden Lord Outfit"] = {
453961,
},
["Resonance Crystal Lump"] = {
453963,
467198,
},
["Sanguine Aristocrat Outfit"] = {
453966,
},
["Warmother's Cry"] = {
453967,
},
["Sanguine Rage"] = {
453972,
},
["[DNT]Shadow Visual"] = {
453973,
},
["Web Beam - Guard to Prisoners[DNT]"] = {
453974,
},
["Bubble Visual [DNT]"] = {
453975,
},
["Summon D.O.G.G.O."] = {
453977,
},
["D.O.G.G.O."] = {
453978,
453979,
453988,
},
["Mass Summon Cuddles"] = {
453980,
},
["[DNT] Alhainr Nature Dissolve"] = {
453982,
},
["Dosing With Potion"] = {
453985,
},
["[DNT] Stomp Slime"] = {
453991,
},
["[DNT] Despawn Summoned Spores"] = {
453992,
},
["Recently Dosed"] = {
453996,
},
["Willbreaker Burst"] = {
453997,
},
["Alhainr's Grasp"] = {
453998,
},
["Sustained Potency"] = {
454001,
454002,
},
["Sleepy D.O.G.G.O."] = {
454005,
},
["Boiling Lava"] = {
454013,
454215,
454216,
},
["[DNT] Faerin Sheathe"] = {
454018,
},
["Stormcaller"] = {
454021,
},
["[DNT] Nature Dissolve Out + Transform Invis Stalker"] = {
454031,
},
["Special Assignment Unlocked"] = {
454041,
468772,
1240182,
1258416,
1271554,
1277255,
1278022,
1289808,
},
["Radiant Chords"] = {
454043,
},
["Barrel Collected [DNT]"] = {
454045,
},
["Tunnel Collapsed [DNT]"] = {
454046,
},
["Generic Ride Aura Seat 1 (DNT)"] = {
454048,
},
["Luch Convo (DNT)"] = {
454054,
},
["Hearty Refreshment"] = {
454094,
454096,
462660,
1233738,
1233739,
1233740,
1233741,
1233742,
1233743,
1233744,
1233745,
1233746,
1233747,
1233748,
1233749,
1233750,
1233751,
1233752,
1233753,
1233754,
1233755,
1233756,
1233757,
1233758,
1233759,
1233760,
1233761,
1233762,
1233763,
1233764,
1233765,
1233766,
1233767,
1233768,
1233769,
1233770,
1305159,
},
["Hearty Well Fed"] = {
454188,
462180,
462181,
462182,
462183,
462184,
462185,
462186,
462187,
462188,
462189,
462190,
462191,
462192,
462193,
462194,
462195,
462196,
462197,
462198,
462199,
462200,
462201,
462202,
462203,
462204,
462205,
462206,
462207,
462208,
462209,
462210,
1232076,
1232078,
1232080,
1232082,
1233703,
1233704,
1233705,
1233706,
1233707,
1233708,
1233709,
1233710,
1233711,
1233712,
1233713,
1233714,
1233715,
1233716,
1233717,
1233718,
1233719,
1233720,
1233721,
1233722,
1233723,
1233724,
1233725,
1233726,
1233727,
1233728,
1233729,
1233730,
1233731,
1233732,
1233733,
1284641,
1284642,
1284643,
1284644,
1284647,
1284648,
1284649,
1284650,
1285644,
1305150,
1305153,
1305155,
1305157,
},
["11.0 Delves - Order of Night - NPCs Interact - Ad on Aura - Force Choke and Strangle (Hufton)"] = {
454190,
},
["Muck Charge"] = {
454198,
454201,
454205,
454206,
454212,
454213,
454304,
},
["Call Thunderstorm"] = {
454200,
454202,
},
["Regenerative Rootbind"] = {
454211,
1308661,
},
["Cosmetic - Frozen Anim Book Read"] = {
454218,
},
["Teach Engineering Schematic (DNT)"] = {
454222,
454223,
454224,
454225,
454226,
454227,
454228,
454229,
454230,
454231,
454232,
454233,
454234,
454235,
454236,
454237,
454238,
454239,
454240,
454241,
454242,
454243,
454244,
454245,
454246,
454247,
454248,
454249,
454250,
454251,
454252,
454253,
454254,
454255,
454256,
454257,
454258,
454259,
454260,
454261,
454262,
454263,
454264,
454265,
454266,
454267,
454268,
454269,
454270,
454271,
454272,
454273,
454274,
454275,
454276,
454277,
454278,
454279,
454280,
454281,
459300,
461726,
},
["Raging Lava"] = {
454283,
},
["[DNT] Lava Pit Visual"] = {
454284,
},
["Tempted Fate"] = {
454286,
},
["Void Missile - Cosmetic"] = {
454290,
454298,
1214007,
1214547,
1245590,
1258980,
},
["Earthen Plumber's Pipe"] = {
454291,
},
["[DNT] Cosmetic - Desaturate, Vertex (HCR)"] = {
454302,
},
["[DNT] Force Summoner to Cast Radiant Crystal"] = {
454303,
},
["[DNT] Clear"] = {
454306,
},
["[DNT]Check Aura"] = {
454307,
},
["Hold Chest"] = {
454309,
},
["Barbed Webs"] = {
454311,
},
["[DNT] Thunderstorm Allowance"] = {
454313,
},
["Standing on the Tracks [DNT]"] = {
454315,
},
["Big Cat Whistle"] = {
454320,
454490,
},
["Bog Trap"] = {
454340,
454724,
454742,
},
["[PH]Aura >=75"] = {
454346,
},
["[PH]75>Aura >=50"] = {
454347,
},
["[PH]50>Aura >=25"] = {
454348,
},
["Charm of the Flame"] = {
454349,
454354,
454356,
},
["Radiant Glory"] = {
454353,
458359,
462048,
},
["Surging Currents"] = {
454372,
454376,
},
["Searing Sludge"] = {
454374,
},
["Improved Malefic Rapture"] = {
454378,
},
["Thundering Crash"] = {
454383,
454384,
454386,
},
["Reset Engineering Cooldowns"] = {
454387,
},
["Cursed Pickaxe"] = {
454396,
454404,
454405,
461368,
},
["Exquisite Weavercloth Bolt"] = {
454397,
},
["Jump to Platform"] = {
454402,
},
["Unga"] = {
454403,
454415,
454420,
454458,
},
["Click Spider Silk Grub"] = {
454406,
},
["[DNT] 11.0 Z5 - Cosmetic - 11GFX_Web_BuffChest_State"] = {
454407,
},
["Create Hand"] = {
454409,
469459,
},
["Create Head"] = {
454410,
469458,
},
["Create Waist"] = {
454413,
469455,
},
["Create Wrist"] = {
454414,
469454,
},
["Grub fear aura [DNT]"] = {
454416,
454418,
},
["Deal Fate"] = {
454419,
454421,
},
["The Severed Satchel"] = {
454431,
455548,
},
["Inexorable March"] = {
454432,
},
["Death's Arrival"] = {
454433,
457333,
457343,
},
["Destiny Defined"] = {
454435,
},
["Stinky Vomit"] = {
454440,
},
["Becoming an Algari Angler"] = {
454441,
},
["Fishing Skill and You"] = {
454442,
},
["Quiet River Bass"] = {
454443,
},
["[DNT] WTF Storm"] = {
454444,
},
["[DNT] Droghun Cosmetic Cast"] = {
454449,
},
["[DNT] Highlight"] = {
454452,
1297325,
},
["[DNT] Clear the Bar"] = {
454456,
454459,
},
["[DNT] Gather Fuel Complete Credit"] = {
454460,
},
["Complete Event for Linked Quests [DNT]"] = {
454461,
469203,
},
["Bunga"] = {
454463,
},
["Flight Master (DNT)"] = {
454470,
},
["Airship: Wings 05 - Lantern Wing"] = {
454473,
},
["Airship: Back 02 - Multi-Exhaust"] = {
454474,
},
["Airship: Front 05 - Lantern"] = {
454475,
},
["Airship: Top 03 - Zeppelin"] = {
454476,
},
["Skardyn Jump - Rear Chasm 01 [DNT]"] = {
454477,
},
["Airship: Body Color 01 - Brown"] = {
454478,
},
["Skardyn Jump - Rear Chasm 02 [DNT]"] = {
454479,
},
["Rain of the Crusade"] = {
454481,
454486,
454487,
454500,
},
["[DNT] Wardstone Death"] = {
454482,
},
["August Blessing"] = {
454483,
454494,
},
["One With the Wind"] = {
454484,
},
["Tiger Strikes"] = {
454485,
},
["Twilight-Spiced Grouper"] = {
454497,
455542,
},
["Tiger's Ferocity"] = {
454502,
454508,
},
["Malformed Sundering"] = {
454521,
},
["[DNT] Skardyn Kill Counter"] = {
454532,
456837,
},
["Theater Troupe: CANCEL OPT-IN Aura [DNT]"] = {
454538,
},
["Pile of Barrels VFX [DNT]"] = {
454540,
},
["Rubble Spawned [DNT]"] = {
454545,
},
["Improved Ciphers"] = {
454547,
},
["Improved Milling"] = {
454548,
},
["Improved Inks"] = {
454549,
},
["Improved Contracts"] = {
454550,
},
["Improved Missives"] = {
454551,
},
["Improved Vantus Runes"] = {
454552,
},
["Amateur Actor's Chest"] = {
454553,
},
["Novice Actor's Chest"] = {
454554,
},
["Expert Actor's Chest"] = {
454555,
},
["Kissing"] = {
454567,
},
["Throw Goblet"] = {
454572,
454573,
},
["Throw Tapestry"] = {
454574,
454575,
},
["Waxbeard Charge No Provoke [DNT]"] = {
454581,
},
["Skiff Flight"] = {
454582,
},
["[DNT] Choice Complete Credit"] = {
454590,
463432,
},
["Devouring Pursuit"] = {
454596,
454598,
454599,
},
["Carrying Oil Barrel"] = {
454601,
},
["Template Aura Fixer"] = {
454603,
},
["Kill Passenger [DNT]"] = {
454607,
},
["[DNT] Dead Shredder Flower Cosmetc"] = {
454608,
454623,
454624,
},
["Mechanical Failure"] = {
454614,
454615,
454643,
454644,
},
["Blade Rhapsody"] = {
454628,
454665,
},
["Toggle Scrap Magnet"] = {
454631,
},
["Flag Tracking  Quest [DNT]"] = {
454635,
},
["Noon"] = {
454637,
},
["Devouring Chorus"] = {
454638,
},
["[DNT] Dead Shredder Flower Cosmetic"] = {
454640,
},
["[DNT] Question 1 Icon Highlight"] = {
454641,
},
["[DNT] Question 2 Icon Highlight"] = {
454642,
},
["[DNT] Question 3 Icon Highlight"] = {
454645,
},
["VFX - Pile of Barrels Explosion [DNT]"] = {
454646,
},
["[DNT] remove highlight auras"] = {
454648,
},
["VFX - Rocks Falling [DNT]"] = {
454651,
},
["Barrel Explosion [DNT]"] = {
454652,
},
["Show Blast Radius"] = {
454654,
1232886,
1263829,
},
["[DNT] Alpha 12 Percent"] = {
454655,
},
["[DNT] Alpha 24 Percent"] = {
454656,
},
["[DNT] Alpha 36 Percent"] = {
454657,
},
["[DNT] Alpha 48 Percent"] = {
454658,
},
["[DNT] Alpha 60 Percent"] = {
454659,
},
["[DNT] Alpha 72 Percent"] = {
454660,
},
["[DNT] Alpha 84 Percent"] = {
454661,
},
["[DNT] Alpha 96 Percent"] = {
454662,
},
["[DNT] Summon Alhainr Ghost on Loot"] = {
454672,
},
["Skardyn Jump - Through Camp 02 [DNT]"] = {
454674,
},
["Earth Nova"] = {
454675,
},
["Skardyn Jump - Through Camp 01 [DNT]"] = {
454676,
},
["Skardyn Swarm - Jump Charge Ground Impact"] = {
454678,
},
["<DNT> Arrow"] = {
454681,
455475,
},
["Startouched Furline"] = {
454682,
},
["Oration"] = {
454689,
},
["Teleport to Ground Floor [DNT]"] = {
454692,
},
["Rise From Ash"] = {
454693,
},
["[DNT] Alpha 0 Percent"] = {
454695,
},
["[DNT] Ping Spawngroup"] = {
454696,
1256511,
1290356,
},
["Spinning Webs"] = {
454700,
454722,
454751,
},
["Hardened Crust"] = {
454705,
},
["[DNT] Idle Check"] = {
454712,
456978,
457009,
},
["Can See Lynx Treasure [DNT]"] = {
454713,
},
["Cat on a Walk [DNT]"] = {
454717,
},
["Wild Tantrum"] = {
454718,
454719,
},
["[DNT] Kill Me Ping"] = {
454723,
},
["Gravity Shatter"] = {
454725,
1229033,
1231937,
1238713,
1238726,
},
["Lynx Holding Meat"] = {
454727,
},
["Zoomies"] = {
454729,
454732,
454736,
458133,
},
["Providing Warmth"] = {
454733,
},
["Rattling Bag'o'gold"] = {
454738,
1282128,
},
["[DNT] Cosmetic - Nerubian Carry Food Tray 04"] = {
454739,
},
["Friendly Size"] = {
454740,
},
["Slobber"] = {
454741,
},
["Distributing ticket"] = {
454743,
},
["Emberstorm"] = {
454744,
},
["[DNT] Cosmetic - Nerubian Carry Food Cocktails"] = {
454745,
},
["Whoopsie Bite"] = {
454764,
},
["Summoning (DNT)"] = {
454768,
},
["Teleport to the Archives (MA)"] = {
454773,
},
["Soulfuse"] = {
454774,
},
["Teleport Back to Dornogal (MA)"] = {
454775,
},
["[DNT] Cosmetic - Nerubian Mechanic - Suspension Web - Beam - 30' Range"] = {
454777,
},
["[DNT] Hallowfall Crystal Inverse Sound Squisher"] = {
454779,
},
["Powered Up (DNT)"] = {
454781,
1217854,
},
["Stomping Shoes (DNT)"] = {
454784,
},
["Defibrillation"] = {
454791,
},
["Lightning Sheath"] = {
454792,
},
["Free Lamplighter from Webs [DNT]"] = {
454797,
},
["Mindtap"] = {
454798,
},
["Flickering Flame Holder"] = {
454799,
454954,
454961,
},
["[DNT] Kill Credit Scanner 3"] = {
454800,
},
["Engineering Bag"] = {
454801,
},
["Alchemy Bag"] = {
454802,
},
["Jewelcrafting Bag"] = {
454803,
},
["Mining Bag"] = {
454804,
},
["[DNT] Alhainr Summon Flowers"] = {
454805,
},
["[DNT] Alhainr Flower Aura - Targeting"] = {
454806,
},
["[DNT] Throw Mole"] = {
454811,
},
["[DNT] Mole Bite Cosmetic"] = {
454812,
},
["Vine Beam [DNT]"] = {
454814,
},
["Hammer of Opportunity"] = {
454817,
454849,
454850,
454852,
},
["Swarm of Beetles"] = {
454818,
},
["Stone Beam [DNT]"] = {
454819,
},
["[DNT] Mole Rides Player"] = {
454820,
},
["Subduing Grasp"] = {
454822,
454824,
},
["Vicious Nibbling"] = {
454825,
},
["[DNT] Kick Out Blocker Aura"] = {
454827,
},
["[DNT] Ping Mole Trap"] = {
454828,
},
["[DNT] Mole Trap Area Trigger"] = {
454829,
},
["Baron Braunpyke Start Energy"] = {
454834,
},
["[DNT] Mole Rider Count"] = {
454836,
},
["Shaman Enhancement 11.0 Class Set 2pc"] = {
454838,
},
["Druid Feral 11.0 Class Set 4pc"] = {
454839,
},
["Infectious Claws"] = {
454840,
454841,
},
["Null Magic"] = {
454842,
},
["Missed 'Em by That Much"] = {
454843,
454847,
},
["[DNT] Decrement Mole Count on Creator"] = {
454846,
},
["Vestigial Shell"] = {
454851,
},
["[DNT] Beekeeper Room Audio Aura"] = {
454853,
},
["Can See Smuggler Treasure [DNT]"] = {
454854,
},
["Title Card [DNT]"] = {
454855,
},
["[DNT] Cancel Vicious Nibbling"] = {
454856,
},
["Vivacity"] = {
454857,
454859,
455391,
463611,
},
["Infectious Wound"] = {
454860,
472330,
},
["Scorching Beam"] = {
454861,
},
["Vivacity of Fire"] = {
454862,
},
["Lesser Anti-Magic Shell"] = {
454863,
},
["Earthen Skewers"] = {
454864,
454870,
454872,
},
["Create Key [DNT]"] = {
454869,
},
["<DNT> Cancel Arrow 1"] = {
454874,
},
["Takt'ik-al Webbing"] = {
454876,
},
["Takt'ik Bolt"] = {
454877,
},
["Glyph of Jab"] = {
454885,
468603,
},
["Takt'ik Slash"] = {
454888,
},
["[DNT] Kill Credit 02"] = {
454892,
},
["[DNT] Kill Credit 01"] = {
454893,
},
["[DNT] Kill Credit 03"] = {
454894,
},
["Raise Hand"] = {
454895,
454896,
454898,
},
["Tesla Tower"] = {
454899,
},
["Tesla Lash"] = {
454900,
},
["Sundered Wrath"] = {
454901,
454902,
454903,
454904,
454906,
},
["Carrying Tesla Coil"] = {
454908,
},
["Deploy Tesla Coil"] = {
454909,
},
["[DNT] Mole Nibble Effect"] = {
454913,
},
["[DNT] Remove Items 01"] = {
454914,
},
["[DNT] Remove Items 02"] = {
454915,
},
["[DNT] Remove Items 03"] = {
454916,
},
["[DNT] Low Harmony"] = {
454918,
},
["Voltaic Surge"] = {
454919,
},
["Classic  Timewalking Marker"] = {
454925,
},
["Bile Buildup"] = {
454927,
454944,
},
["Tiger's Strength"] = {
454943,
},
["Web-Vandal's Spinning Wheel"] = {
454947,
454956,
},
["Skewer Flesh"] = {
454951,
},
["Kill Credit: Tap List [DNT]"] = {
454952,
},
["Rumble - Sound"] = {
454955,
},
["Fell Prey"] = {
454957,
},
["Spawn Shadow Reward [DNT]"] = {
454958,
454959,
},
["Rumble - Sound + Visual"] = {
454960,
},
["Harmonic Note"] = {
454963,
454966,
458031,
458063,
458064,
},
["Greater Harmonic Note"] = {
454964,
454971,
},
["A One-Earthen Show"] = {
454967,
},
["Center Stage"] = {
454968,
},
["Memory of the Monastery"] = {
454969,
454970,
},
["[DNT] Lightspark Report Choice"] = {
454972,
},
["Spoken to (DNT)"] = {
454973,
},
["Mushroom (DNT)"] = {
454974,
},
["Vivacity of Shadow"] = {
454975,
},
["Vivacity of Nature"] = {
454976,
},
["Vivacity of Frost"] = {
454977,
},
["Vivacity of Light"] = {
454978,
},
["Vivacity of Arcane"] = {
454979,
},
["Vivacity of Force"] = {
454980,
},
["Vivacity of the Faire"] = {
454982,
},
["Arcane Reach"] = {
454983,
},
["Summon Derill [DNT]"] = {
454984,
},
["Maintain Summon: Derill [DNT]"] = {
454985,
},
["[DNT] 11.0 Z1 - Giant Robot - Scorching Beam - 1 (RPS)"] = {
454992,
},
["[DNT] Surge Forward Hint"] = {
454993,
},
["[DNT] Whirling Surge Hint"] = {
454996,
},
["Algari Competitor's Pickaxe"] = {
454997,
},
["Algari Competitor's Dagger"] = {
454998,
},
["Algari Competitor's Scepter"] = {
454999,
},
["Algari Competitor's Shield"] = {
455000,
},
["Algari Competitor's Axe"] = {
455001,
},
["Algari Competitor's Skewer"] = {
455002,
},
["Algari Competitor's Greatsword"] = {
455003,
},
["Algari Competitor's Sword"] = {
455004,
},
["Algari Competitor's Rifle"] = {
455005,
},
["Algari Competitor's Lamp"] = {
455006,
},
["Algari Competitor's Pillar"] = {
455007,
},
["Algari Competitor's Staff"] = {
455008,
},
["Guardian's Tenacity"] = {
455011,
},
["<DNT> Marker"] = {
455014,
},
["[DNT] Scorching Beam Aura"] = {
455015,
},
["Wicked Dive"] = {
455016,
455027,
463272,
463274,
1309655,
1309701,
1309704,
},
["Cancel Auras By Label"] = {
455017,
},
["[DNT] Force Cast Auras"] = {
455018,
},
["WoW's Anniversary"] = {
455020,
},
["[DNT] Q03a/b/c - Quest Accept Conversation"] = {
455024,
},
["Ensnaring Net"] = {
455026,
455032,
},
["Despawn Summon"] = {
455030,
470536,
},
["Darkness from Light"] = {
455033,
},
["Summon Prickles"] = {
455035,
455036,
},
["Summon Fluffy"] = {
455037,
455038,
},
["Summon Twinkle"] = {
455039,
455040,
},
["Summon Gustavo"] = {
455041,
455042,
},
["Strike At Dawn"] = {
455043,
},
["Pickup Flag"] = {
455045,
},
["Blessings of the Bronze Dragonflight"] = {
455050,
465631,
},
["Start Job"] = {
455055,
460809,
460922,
1224372,
},
["Eat Grub Achievement Aura [DNT]"] = {
455063,
},
["Knitty Naggy"] = {
455065,
},
["Ping Caterpillar [DNT]"] = {
455067,
},
["Ravenous Web Bolt"] = {
455069,
},
["Power of the Forest"] = {
455070,
},
["Rapid Injection"] = {
455072,
},
["Infested with Spores"] = {
455073,
},
["Festerbloom Call [DNT]"] = {
455074,
},
["Free Pets [DNT]"] = {
455076,
},
["Scarab Lord's Perseverance"] = {
455078,
455080,
},
["Black Ox Adept"] = {
455079,
},
["Heightened Guard"] = {
455081,
},
["[DNT] Fog collector canceled warning"] = {
455082,
},
["Shattershell Scarab Energize"] = {
455083,
},
["Portal NPC appearance - BC"] = {
455087,
455106,
},
["Storm Swell"] = {
455088,
455089,
},
["Ride Thread"] = {
455092,
},
["[DNT] Golf Ball + Arrows"] = {
455095,
},
["Arc Discharge"] = {
455096,
455097,
470532,
},
["Light Halo"] = {
455100,
},
["Crushing Waves"] = {
455102,
455133,
455155,
},
["Portal NPC appearance - DF"] = {
455103,
},
["Portal NPC appearance - WoD"] = {
455105,
},
["Mote of Energy"] = {
455107,
},
["Scorching Volley"] = {
455108,
},
["[DNT] Goblin Mole Cosmetic"] = {
455109,
},
["Blazing Fury"] = {
455111,
455116,
455119,
455121,
455124,
},
["Portal NPC appearance - MoP"] = {
455112,
},
["Portal NPC appearance - Legion"] = {
455113,
},
["Portal NPC appearance - BFA"] = {
455114,
},
["Portal NPC appearance - SL"] = {
455115,
},
["[DNT] Goblin Summon Mole Passenger"] = {
455118,
},
["Dark Tide"] = {
455120,
455125,
455127,
455128,
455175,
455275,
},
["Permafrost Lances"] = {
455122,
460590,
},
["Conductive Energy"] = {
455123,
},
["Awakening Storms"] = {
455129,
455130,
462131,
1238133,
},
["Shadowheart"] = {
455131,
},
["Blessing of the Phoenix"] = {
455134,
455137,
},
["Menacing Magus"] = {
455135,
},
["Elixir of Determination"] = {
455139,
455179,
455180,
},
["[DNT]Truffle Scented"] = {
455142,
},
["Acrobatic Strikes"] = {
455143,
455144,
},
["[DNT] Collect Page"] = {
455145,
455151,
},
["Adopt Marbleheart Ramolith"] = {
455146,
},
["Restarting the Console"] = {
455149,
},
["(DNT) Puzzle Solved, Credit"] = {
455150,
},
["Vicious Crunch"] = {
455153,
},
["[DNT]Energize Purple"] = {
455154,
},
["Call Brood"] = {
455158,
455164,
},
["Night Haze"] = {
455159,
},
["[DNT] Page Visual"] = {
455160,
},
["[DNT]Energize"] = {
455161,
460175,
1216506,
1216984,
1263535,
1283128,
},
["Vivacious Vengeance"] = {
455163,
},
["[DNT] EPE RTC"] = {
455165,
},
["Underworld Guide"] = {
455171,
455172,
},
["[DNT]Energize Start"] = {
455173,
460179,
1216507,
1216983,
},
["Volcanic Crash"] = {
455174,
455178,
455181,
},
["Mind Slurp"] = {
455184,
},
["Vivacious Wave"] = {
455185,
},
["Vivacious Destruction"] = {
455187,
},
["Annihilation Barrage"] = {
455188,
455196,
455198,
456148,
},
["[DNT] Necropolis Visuals"] = {
455189,
456857,
},
["Deathbud"] = {
455190,
455192,
455230,
455231,
},
["[DNT] Thick Fog Aura"] = {
455193,
},
["Look At Me! (DNT)"] = {
455194,
},
["Mind Slurped"] = {
455197,
455283,
},
["[DNT] Antifogmatic Override Aura"] = {
455200,
},
["Congealed Voidflesh"] = {
455201,
},
["Mine Crush"] = {
455202,
455203,
},
["Advert Follow"] = {
455205,
},
["Dismounting Surge"] = {
455207,
},
["[DNT] Kill Credit Golf Ball"] = {
455208,
},
["Poison Trap (DNT)"] = {
455210,
},
["Feeding Snack"] = {
455215,
},
["Tainted Waters"] = {
455219,
455220,
},
["Draining Blows"] = {
455223,
},
["[DNT] Tidal Guardian Lightning Cosmetic"] = {
455224,
},
["Crystals"] = {
455225,
455226,
},
["[DNT] Bunny Ping"] = {
455235,
},
["[DNT] Suspicious Rock Rumble"] = {
455240,
},
["The Storm Peaks"] = {
455241,
},
["Dragonblight - Lumber - Scenario Aura [DNT]"] = {
455243,
},
["Mod Speed 500%"] = {
455244,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Dyed Silk Spool - Random Color"] = {
455246,
},
["Carrying Suspiciously Light Lumber"] = {
455247,
},
["Lumber Swing"] = {
455248,
},
["[DNT] Big Arrows"] = {
455254,
},
["Agglomerate"] = {
455256,
},
["Stormheim"] = {
455257,
},
["Val'sharah"] = {
455258,
},
["Tiragarde Sound"] = {
455259,
472122,
},
["Sporefield"] = {
455260,
455278,
455298,
455302,
},
["Drustvar"] = {
455261,
1262217,
},
["Stormsong Valley"] = {
455262,
},
["Revendreth"] = {
455264,
},
["Ardenweald"] = {
455265,
},
["Zereth Mortis"] = {
455266,
},
["[DNT] Cask-cruncher Landing Knockback"] = {
455270,
},
["Ohn'ahran Plains"] = {
455271,
},
["Gift of Pure Flame"] = {
455272,
455429,
},
["Abyssal Punch"] = {
455273,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Spool04"] = {
455276,
},
["[DNT] Spook Eagles - Ping Spell"] = {
455280,
},
["[DNT] Cask-cruncher Leap"] = {
455282,
},
["[DNT] High Jump"] = {
455285,
455286,
1217543,
},
["Infested Bite"] = {
455287,
},
["Sweet Eclipse"] = {
455290,
455297,
455541,
},
["Ancient Construct"] = {
455291,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry Crate 02"] = {
455292,
},
["Total Healing Done"] = {
455294,
},
["Depositing..."] = {
455295,
455303,
},
["Total Damage Done"] = {
455296,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn06"] = {
455299,
},
["[DNT]Remove Potion Overrides"] = {
455300,
},
["Personal Healing Done to Icarus"] = {
455306,
},
["[DNT] Cogwalker Projection pt 2"] = {
455309,
},
["[DNT] Q01 - Abandon Cover Spell"] = {
455311,
},
["Personal Damage Done to Icarus"] = {
455312,
},
["Revitalizing Poison"] = {
455313,
},
["[DNT] Cogwalker Projection pt 1"] = {
455319,
},
["Until Canceled Uber DoT"] = {
455320,
},
["Lumber Hit"] = {
455321,
},
["[DNT] Q03a/b - Accept Spell"] = {
455324,
},
["Darkstem Stew"] = {
455325,
455331,
455335,
},
["Revealed Chaos Mine"] = {
455327,
455328,
},
["Delver's Determination"] = {
455329,
1249691,
},
["Silverbrook Curse"] = {
455330,
},
["Barreling Through!"] = {
455333,
},
["Uppies!"] = {
455336,
455342,
455343,
},
["Pick Pocket: Bubbling Wax"] = {
455337,
},
["Interact 2 [DNT]"] = {
455341,
},
["Total Healing Done to Icarus"] = {
455347,
},
["Total Damage Done to Icarus"] = {
455348,
},
["Interact 1 [DNT]"] = {
455349,
},
["Kx's Frost"] = {
455351,
},
["Serrated Bone Spikes"] = {
455352,
},
["Summon Elusive Razormouth Steelhide"] = {
455353,
},
["[DNT] Holding Bell"] = {
455356,
},
["Nx's Shadow"] = {
455361,
455362,
455364,
},
["Queen's Proclamation"] = {
455363,
},
["Dark Detonation"] = {
455374,
461480,
},
["[DNT] Time Extra Action"] = {
455379,
455381,
455382,
},
["Sprocket Punch"] = {
455380,
},
["Toxic Touch"] = {
455384,
},
["Pheromone Clouds"] = {
455385,
},
["Doomed Bidding"] = {
455386,
},
["Abyssal Reverberation"] = {
455387,
455416,
},
["Symbiosis"] = {
455392,
455534,
455535,
455536,
455537,
463232,
463610,
},
["Foul Infections"] = {
455396,
},
["Festering Scythe"] = {
455397,
458123,
458128,
459238,
1235165,
1241077,
1241719,
1241732,
},
["Decomposition"] = {
455398,
458233,
458264,
},
["[DNT] Generic - RP - General Trigger: 32 - Area Trigger (ELM)"] = {
455405,
},
["11.0 Delves - Evolved Nerubian - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
455407,
},
["Earthen Flag"] = {
455409,
},
["Blocker Aura 2 [DNT]"] = {
455410,
},
["Blocker Aura 1 [DNT]"] = {
455411,
1243377,
},
["Crystal Visual"] = {
455412,
},
["Atrophic Debasment"] = {
455415,
455598,
},
["[DNT] Tadpole Freed Counter"] = {
455418,
},
["Spelunker's Waning Candle"] = {
455419,
},
["Spelunker's Candle"] = {
455420,
455427,
455440,
455444,
},
["Soothing..."] = {
455421,
},
["Freed Tadpoles"] = {
455422,
},
["[DNT] Test Mana-Tombs"] = {
455423,
},
["Exquisitely Eviscerated Muscle"] = {
455424,
},
["Summon Tadpoles"] = {
455425,
},
["Illusive Kobyss Lure"] = {
455426,
},
["Barrier Diffusion"] = {
455428,
},
["Harpoon Strike"] = {
455430,
},
["Harpoon Impact"] = {
455431,
1253047,
1293624,
1293638,
1293640,
1293643,
1293647,
},
["Shining Arathor Insignia"] = {
455432,
455433,
455434,
},
["Candle Confidant"] = {
455435,
455445,
455448,
455453,
},
["Unstable Power Suit Core"] = {
455436,
455441,
455454,
455455,
455456,
},
["Restricted Targeting"] = {
455439,
},
["Light Up!"] = {
455443,
455480,
},
["Siphoning Lightbrand"] = {
455446,
},
["Not-So-Gentle Flame"] = {
455447,
455479,
},
["Mark of Shatug"] = {
455449,
},
["Mark of F'harg"] = {
455450,
},
["Quickwick's Quick Trick Wick Walk"] = {
455451,
},
["Kaheti Shadeweaver's Emblem"] = {
455452,
455467,
},
["Lethal Preservation"] = {
455461,
455466,
455470,
455474,
},
["Kaheti Shadeweaver's Dark Ritual"] = {
455464,
},
["Summon Gloomhound"] = {
455465,
},
["Siphoned Light"] = {
455468,
},
["Stinky Dire Candle"] = {
455472,
},
["[DNT] Pause Anim"] = {
455473,
455492,
},
["<DNT> Cancel Arrow 2"] = {
455477,
},
["<DNT> Cancel All Arrows"] = {
455478,
460837,
1233032,
},
["Noisome Wax"] = {
455481,
},
["Overpowering Might"] = {
455483,
},
["Detachable Fang"] = {
455484,
},
["Lethal Blows"] = {
455485,
},
["Gloom Slash"] = {
455489,
455491,
},
["Bloody Rampage"] = {
455490,
},
["Arathi Book Collection"] = {
455494,
},
["Deep Thirst"] = {
455495,
},
["Delay Credit Trigger [DNT]"] = {
455497,
455498,
},
["Expert Strategist"] = {
455499,
},
["Goldenglow Censer"] = {
455500,
},
["Brutal Follow-Up"] = {
455501,
},
["[DNT] Summon Wasp"] = {
455505,
},
["Dummy Ping Gossip [DNT]"] = {
455510,
},
["Lifeless Necrotic Relic"] = {
455511,
455512,
455514,
455516,
456699,
458279,
459092,
459093,
459094,
459095,
459096,
459097,
459098,
459099,
459100,
459101,
459102,
459103,
459104,
459105,
459106,
},
["Woven Dawn"] = {
455521,
455522,
457627,
},
["Woven Dusk"] = {
455523,
457628,
457630,
457655,
},
["Dawnweaving"] = {
455526,
455527,
},
["Duskweaving"] = {
455529,
455530,
},
["[DNT] Test Underbog"] = {
455540,
},
["Blossoming Delight"] = {
455544,
},
["Venomous Spines"] = {
455546,
},
["[DNT] Shurrai Weapon"] = {
455547,
},
["[DNT] Shredder Launch"] = {
455550,
},
["[DNT] Ride Shredder"] = {
455556,
},
["[DNT] Ride Shredder - Aura"] = {
455557,
},
["Column of Wind"] = {
455558,
},
["Highly Explosive"] = {
455559,
455560,
455562,
455565,
455567,
455568,
469386,
470033,
},
["Earthrage"] = {
455564,
},
["Fiendish Oblation"] = {
455569,
},
["The Houndmaster's Gambit"] = {
455572,
455611,
455615,
455621,
},
["Poised Shadows"] = {
455573,
},
["Top Hat"] = {
455574,
1305997,
},
["Blood Invocation"] = {
455576,
},
["Bolstering Shadows"] = {
455577,
},
["[DNT] Catch a Ride - Ping Prospera"] = {
455582,
},
["Doom Eternal"] = {
455585,
},
["Alhainr's Skull"] = {
455591,
},
["[DNT] Deepsflayer Patrol Ping Spell"] = {
455592,
},
["Time Lost Relic"] = {
455597,
456659,
459067,
459068,
459071,
459072,
459075,
459076,
},
["[DNT] Scenario: Codex of Chromie Queue"] = {
455600,
},
["Relicblood of Zekvir"] = {
455601,
456682,
456684,
456685,
456686,
459134,
459135,
459136,
459137,
459138,
459140,
459141,
459142,
459143,
459144,
459146,
459147,
459148,
459149,
459150,
},
["Relic of Sentience"] = {
455602,
456708,
459108,
459109,
459112,
459113,
459116,
459117,
},
["Niffen's Aid"] = {
455606,
455612,
1242351,
1242354,
},
["[DNT] Shurrai Energy"] = {
455608,
},
["Crankshaft Assault"] = {
455613,
455644,
},
["Call Niffen (DNT)"] = {
455614,
},
["[DNT] Cosmetic - 11GFX Web Root State - Base"] = {
455616,
},
["Geezle Gigazap"] = {
455618,
},
["Triangulating"] = {
455620,
},
["[DNT] Triangulating VFX Small"] = {
455623,
},
["[DNT] Q01ab Accept Event"] = {
455624,
},
["[DNT] Triangulating VFX Large"] = {
455625,
},
["Show Cinderhoney [DNT]"] = {
455627,
},
["[DNT] Q06ab Accept Conversation"] = {
455628,
},
["[DNT] Q07ab Accept Conversation"] = {
455629,
},
["Rough Winds"] = {
455631,
},
["Glowglow Cap"] = {
455632,
},
["[DNT] Summon Triangulation Matrix"] = {
455633,
},
["[DNT] Triangulation Enemies Ping"] = {
455637,
},
["[DNT] Triangulation Enemies Aura"] = {
455638,
},
["Shroud of the Drowned"] = {
455639,
455642,
},
["Shadowed Essence"] = {
455640,
455643,
455653,
455654,
455966,
},
["[DNT] Widget Controller"] = {
455645,
},
["Unbothered and Moisturized"] = {
455646,
},
["Empowered Legion Strike"] = {
455647,
},
["Appropriate Stolen Skiff"] = {
455648,
455652,
},
["Sanguine Wave"] = {
455655,
},
["Dark Embrace"] = {
455656,
},
["[DNT] Clean Up Q80566"] = {
455658,
},
["Riding Stolen Skiff"] = {
455659,
},
["Grasping Shadows"] = {
455662,
458840,
459541,
1225385,
},
["Igntion Satchel"] = {
455663,
},
["History Finder"] = {
455665,
},
["[DNT] Cogwalker Close to Rubble Ping"] = {
455668,
},
["[DNT] Force Summoner to Ping Energy Reading Bunny"] = {
455672,
},
["[DNT] Ping Energy Reading Bunny + Cogwalker"] = {
455673,
},
["Echo of the Azj'Aqir"] = {
455674,
},
["Scaling Skill Test (DNT)"] = {
455675,
},
["Assault From Below"] = {
455676,
455682,
455686,
},
["Umbral Lattice"] = {
455679,
},
["Curio"] = {
455680,
456522,
456525,
},
["Intuition"] = {
455681,
455683,
1223797,
1223798,
1223799,
},
["[DNT] Read Scroll Statue"] = {
455684,
},
["[DNT] Name Override: Dormant Golem"] = {
455685,
},
["Grant Kill Credit: History found (any) [DNT]"] = {
455687,
},
["Prof Gear Skill Bonus (DNT)"] = {
455688,
455689,
455690,
455691,
455692,
455693,
455694,
455695,
455696,
455697,
455698,
455699,
455700,
455701,
455702,
455703,
455704,
455705,
455706,
455707,
455708,
455709,
455710,
455711,
455712,
455713,
455714,
455715,
455716,
455717,
455718,
455719,
455720,
455721,
455722,
455723,
455724,
455725,
455726,
455727,
455728,
455729,
455730,
455731,
455732,
455733,
455734,
455735,
455736,
455737,
455738,
455739,
455740,
455741,
455742,
455743,
455744,
455745,
455746,
455747,
455748,
455749,
455750,
455751,
455752,
455753,
455754,
455755,
455756,
455757,
455758,
455759,
455760,
455761,
455762,
455763,
455764,
455765,
455766,
455767,
455768,
455769,
455770,
455771,
455772,
455773,
455774,
455775,
455776,
455777,
455778,
455779,
455780,
455781,
455782,
455783,
455784,
455785,
455786,
455787,
455788,
455789,
455790,
455791,
1234137,
1234138,
1234139,
1234140,
1234141,
1234142,
1234143,
1234144,
1234145,
1234146,
1234147,
1234148,
1234149,
1234150,
1234151,
1234152,
1234153,
1234154,
1234155,
1234156,
1234157,
1234158,
1234159,
1234160,
1234161,
1234162,
1234163,
1234164,
1234165,
1234166,
1234167,
1234168,
1234169,
1234170,
1234171,
1234172,
1234173,
1234174,
1234175,
1234176,
1234177,
1234178,
1234179,
1234180,
1234181,
1234182,
1234183,
1234184,
1234185,
1234186,
1234187,
1234188,
1237933,
1237934,
1237935,
},
["Voidfield (DNT)"] = {
455792,
1218001,
},
["Enshrouding Darkness"] = {
455793,
},
["Whispers of The Silken Court"] = {
455794,
455796,
455798,
455807,
455811,
},
["[DNT] Void Dissolve + Transform Invis Stalker"] = {
455795,
},
["Cenarius' Might"] = {
455797,
455801,
},
["Curse of Tendrils"] = {
455800,
455802,
455806,
},
["Call Rift"] = {
455809,
},
["Smash Cabbage"] = {
455812,
},
["Hold Bag [DNT]"] = {
455813,
1219444,
1253291,
},
["Harvest Cabbage"] = {
455815,
},
["Light's Mantle"] = {
455818,
},
["Harvester's Interdiction"] = {
455819,
},
["Uncommon Treasure"] = {
455820,
455840,
},
["Interdictive Injection"] = {
455821,
},
["Rare Treasure"] = {
455826,
},
["Epic Treasure"] = {
455827,
},
["Algari Weaverline"] = {
455829,
455830,
455832,
456706,
},
["Give Severed Threads Rep [DNT]"] = {
455833,
},
["[DNT]Summon Neurbians"] = {
455834,
},
["Give Assembly of the Deeps Rep [DNT]"] = {
455835,
},
["Give Council of Dornogal Rep [DNT]"] = {
455836,
},
["Give Hallowfall Arathi Rep [DNT]"] = {
455837,
},
["[DNT]Unnamed Beetle Summon"] = {
455844,
},
["Truffle Digging with a Stagshell"] = {
455845,
},
["Battered and Bruised"] = {
455847,
},
["Mark of Paranoia"] = {
455849,
},
["Mark of Rage"] = {
455850,
},
["Unstable Formation"] = {
455854,
455856,
},
["Dissolving Stomp"] = {
455860,
},
["Fish Smack"] = {
455866,
},
["[DNT] Caustic Drone"] = {
455867,
},
["Bioactive Spines"] = {
455870,
457599,
},
["Tiny Form"] = {
455874,
},
["Reformation Nova"] = {
455878,
},
["Resonant Torrent"] = {
455879,
455883,
},
["[DNT] Clear Quest - Go Take Candle!"] = {
455880,
},
["Find The Cache"] = {
455882,
456056,
456063,
456066,
456071,
456075,
456080,
456085,
456093,
456096,
456099,
456104,
463929,
},
["[DNT] Weave-Rat Control - Resume Ping"] = {
455886,
},
["Voltaic Stormcaller"] = {
455887,
455888,
},
["[DNT] Weave-Rat Control - Area Trigger"] = {
455889,
463996,
},
["[DNT] Weave-Rat Control - Summon"] = {
455890,
456055,
456062,
456065,
456070,
456074,
456079,
456084,
456092,
456095,
456098,
456103,
463993,
464012,
464013,
464014,
464015,
464016,
464018,
464019,
464020,
464021,
464022,
464023,
},
["Azerite Strike"] = {
455893,
},
["Burning Charge"] = {
455894,
},
["Mark Checker"] = {
455897,
455898,
},
["Gut Stab"] = {
455901,
1283406,
},
["Seeping Goop"] = {
455904,
},
["Scalding Breath"] = {
455909,
455913,
},
["Voltaic Stormstrike"] = {
455910,
},
["[DNT] Weave-Rat Control - Stop Ping"] = {
455911,
},
["Congealed Goop"] = {
455914,
455915,
},
["[DNT] Weave-Rat Control - Summon Object"] = {
455919,
456054,
456060,
456064,
456067,
456073,
456077,
456082,
456090,
456094,
456097,
456102,
},
["Precision Impale"] = {
455923,
455925,
455926,
455930,
},
["Return to the Lair"] = {
455927,
455929,
459289,
},
["Shadow Sting"] = {
455937,
455938,
},
["Commander's Carapace"] = {
455939,
456119,
},
["[DNT] Steam Aura"] = {
455942,
},
["Corrupted Belch"] = {
455943,
},
["Patching"] = {
455944,
469296,
1289298,
},
["Absolute Serenity"] = {
455945,
456499,
},
["[DNT] Patching SFX Aura"] = {
455947,
},
["[DNT] Patching SFX Periodic"] = {
455948,
},
["Stolen Light Bomb"] = {
455957,
455958,
},
["[DNT] Test Blood Furnace"] = {
455963,
},
["[DNT] Boss Cave Area Aura"] = {
455968,
},
["Fractured Stone"] = {
455971,
},
["[DNT] Danagh Holding Mem Gem"] = {
455973,
},
["[DNT] Console Sparks"] = {
455980,
1221056,
},
["Repairing Console"] = {
455981,
456001,
456002,
456004,
456005,
456006,
},
["Finding a Cache"] = {
455982,
463933,
},
["Shard Shower"] = {
455984,
455985,
455986,
456091,
},
["[DNT] Ping Chive: Dig Spot A"] = {
455988,
},
["Frostbane"] = {
455993,
1228433,
1228436,
1228440,
1228443,
1229279,
1229310,
1229311,
1229520,
1264028,
},
["Fixed in Time"] = {
455995,
},
["Shattered Frost"] = {
455996,
},
["Anub'arash Start Energy"] = {
455997,
},
["[DNT] Q05a+b Complete Ping"] = {
456000,
},
["Progression Tracker"] = {
456003,
},
["[DNT] Smoke and Sparks on Console"] = {
456007,
456029,
456030,
456031,
456032,
456033,
},
["Repair Possibility Projector"] = {
456017,
},
["Take to the Skies - Beginnings"] = {
456020,
},
["[DNT] summon Chive"] = {
456022,
},
["[DNT] maintain summon Chive"] = {
456023,
},
["Derby Dasher"] = {
456024,
},
["[DNT] Set Pact Levels, All"] = {
456025,
},
["[DNT] Weave-Rat Control - Aura Cancel"] = {
456026,
},
["Fishing Trophy"] = {
456034,
},
["Zoom-Zoom Safety Glider"] = {
456035,
},
["Zoom-Zoom Booster Pack"] = {
456036,
456041,
},
["Zekvir's Influence"] = {
456037,
464346,
},
["Zoom-Zoom Dive"] = {
456039,
456040,
},
["Take to the Skies - Comfortable Aloft"] = {
456042,
},
["Take to the Skies - Beyond Infinity"] = {
456043,
},
["[DNT] Test The Botanica"] = {
456050,
},
["Rak-Ush Stagshell World Quests Unlocked"] = {
456051,
},
["[DNT] Spawn Reverse Cast"] = {
456059,
},
["[DNT] Summoner Cosmetic Channel"] = {
456061,
},
["Crusty Darkmoon Card"] = {
456068,
},
["Tacky Threads"] = {
456072,
460789,
460798,
460799,
460808,
},
["Abyssal Languish"] = {
456101,
},
["Polymorphic Translation: Nerubian"] = {
456122,
},
["Yearning For The Sky"] = {
456123,
},
["Barbed Carapace"] = {
456124,
},
["Poison Jab"] = {
456125,
456198,
},
["Algari Seekerthread"] = {
456126,
},
["Algari Anglerthread"] = {
456127,
},
["Throwing Spices"] = {
456129,
},
["Spawn Illusions"] = {
456130,
456131,
456132,
},
["Remove Electrifying [DNT]"] = {
456134,
},
["Ocean Breath"] = {
456135,
456136,
},
["Volcanic Upsurge"] = {
456142,
},
["What is an Algari Weaverline?"] = {
456150,
},
["Fishing Journal - Learn - What is an Algari Weaverline?"] = {
456151,
},
["Seekerthread"] = {
456152,
},
["Fishing Journal - Learn - Seekerthread"] = {
456153,
},
["Anglerthread"] = {
456154,
},
["Fishing Journal - Learn - Anglerthread"] = {
456155,
},
["Skillful Chum"] = {
456156,
1303623,
},
["Bloody Chum"] = {
456157,
458864,
},
["[DNT] Summon History Holder"] = {
456160,
},
["Half Teleported"] = {
456163,
},
["[DNT] History attachment: brick"] = {
456165,
},
["Local - Routine Maintenance - Feign Death (Sitting) [DNT]"] = {
456166,
},
["[DNT] poof"] = {
456167,
},
["[DNT] Arbauch Holo Effect"] = {
456168,
},
["Subterranean Eruption"] = {
456171,
456172,
},
["Scanning Anomaly"] = {
456173,
},
["[DNT]Grim Batol Death Plane Teleport"] = {
456175,
456196,
},
["Erratic Transposition"] = {
456176,
},
["[DNT] history de-summon ping"] = {
456178,
},
["Mereldar Fishing Derby"] = {
456180,
},
["Fishing Journal - Learn - Mereldar Fishing Derby"] = {
456181,
},
["Fury of the Crusade"] = {
456183,
},
["Push Loot + Complete Quest"] = {
456185,
},
["[DNT] Golem Holding Memory Gem"] = {
456191,
},
["Vaelisia Ping (DNT)"] = {
456192,
},
["[DNT] Generic - Knockback (Points: 50, Horizontal Speed: 150) with Knockdown Visual"] = {
456199,
},
["Isle of Dorn"] = {
456200,
456588,
459835,
},
["The Ringing Deeps"] = {
456201,
456589,
459814,
},
["Hallowfall"] = {
456202,
456590,
},
["Azj-Kahet"] = {
456203,
456591,
},
["Double Pincer"] = {
456211,
},
["Gorribal's Brand"] = {
456214,
},
["Ghoulfish Curse"] = {
456216,
},
["[DNT] Arbauch Cogwalker Interact"] = {
456217,
},
["[DNT]Very Hungry Ploughworm"] = {
456218,
},
["Activate Recombobulatron"] = {
456225,
},
["Ocean Swell"] = {
456229,
},
["Spew Voidflesh"] = {
456233,
},
["Climbing Counter"] = {
456234,
},
["Stinging Delirium"] = {
456235,
456245,
},
["Cryogenic Chamber"] = {
456237,
456370,
456371,
},
["Hyperpyrexia"] = {
456238,
458169,
},
["[DNT] kobold rummaging visual"] = {
456239,
},
["The Long Winter"] = {
456240,
},
["Voidstomp"] = {
456243,
},
["Discombobulated"] = {
456247,
1216627,
},
["Despawn Clones, Cancel Conversations, Update Phases"] = {
456248,
},
["Teleporter Mishap"] = {
456251,
456260,
},
["Chain Corruption"] = {
456253,
},
["Claw Crush"] = {
456257,
456258,
},
["Firefly Beacon"] = {
456259,
462638,
462639,
},
["[DNT] Final Sting"] = {
456264,
},
["Severing Thrash"] = {
456265,
},
["Climbing Success"] = {
456266,
},
["Hurry Hurry!"] = {
456267,
},
["Climbing Checker"] = {
456268,
},
["Kelp Fist"] = {
456269,
},
["Snap Induction"] = {
456270,
},
["Heroic Slash"] = {
456284,
},
["Duel Play Completed"] = {
456285,
},
["Odyssey Play Completed"] = {
456287,
},
["Comedy Play Completed"] = {
456288,
},
["Melodrama Play Completed"] = {
456289,
},
["Tragedy Play Completed"] = {
456290,
},
["Overseer's Volley"] = {
456292,
456298,
},
["Overload Webbed Ore Deposit"] = {
456294,
},
["Summon Spindlespiders"] = {
456296,
},
["[DNT] Summon Superfan"] = {
456299,
},
["[DNT] Speed - Spawn Spell"] = {
456300,
},
["[DNT] Superfan Waiting"] = {
456304,
},
["[DNT]Despawn Ping"] = {
456305,
},
["Spindlespider"] = {
456307,
},
["Infernal Fragmentation"] = {
456310,
},
["\"History Detector\""] = {
456313,
},
["[DNT] History Finder override aura"] = {
456314,
},
["Grimweave Bombardment"] = {
456317,
456324,
456329,
},
["[DNT] Evil Goat Trigger Aura"] = {
456318,
},
["Darkening Strike"] = {
456319,
},
["Darkfire Nova"] = {
456321,
},
["Poison Skewer"] = {
456326,
},
["Clump Wax"] = {
456331,
},
["[DNT] Say Chive found something"] = {
456334,
},
["[DNT] It's a...."] = {
456335,
},
["[DNT] Rock!"] = {
456336,
},
["[DNT] Debuff Kill Credit"] = {
456345,
},
["Summon Zombie Horde"] = {
456350,
456351,
},
["Delve Seaon Credit (DNT)"] = {
456353,
},
["[DNT] Achievement Credit: Wave 10"] = {
456354,
},
["[DNT] Q06b Kill Credit"] = {
456355,
},
["Empower Minions"] = {
456362,
},
["Cancel Scene (DNT)"] = {
456365,
467581,
},
["Create Clump O' Wax"] = {
456367,
},
["Normalizing"] = {
456390,
},
["[DNT] Cave Aura"] = {
456391,
},
["Normalize"] = {
456392,
},
["Wary Angler"] = {
456407,
},
["Throw Ghoulfish"] = {
456408,
},
["[DNT] Ping Chive: Dig Spot B"] = {
456415,
},
["[DNT] Ping Chive: Dig Spot C"] = {
456416,
},
["[DNT] Ping Chive: Dig Spot D"] = {
456417,
},
["[DNT] Ping Chive: Dig Spot E"] = {
456418,
},
["[DNT] Ping Chive: Dig Spot F"] = {
456419,
},
["Shattering Sweep"] = {
456420,
458277,
458295,
464442,
},
["Archaic Quandary"] = {
456421,
456422,
456423,
},
["[DNT] Titan Aura"] = {
456424,
},
["Vile Vial of Kaheti Bile"] = {
456431,
456442,
},
["[DNT] Old shell!"] = {
456432,
},
["[DNT] Clay pot!"] = {
456433,
},
["[DNT] Bit of wood!"] = {
456434,
},
["[DNT] Land mine!"] = {
456435,
},
["[DNT] Ping Fuel Bunny 01 for Credit"] = {
456436,
},
["[DNT] Rope?"] = {
456437,
},
["[DNT] Ping Fuel Bunny 02 for Credit"] = {
456439,
},
["[DNT] Ping Fuel Bunny 03 for Credit"] = {
456440,
},
["Clumb Wax"] = {
456441,
},
["Vile Vial's Bile"] = {
456444,
},
["RedBerry Credit [DNT]"] = {
456446,
},
["[DNT] History attachment: shells"] = {
456448,
},
["Arcane Dome"] = {
456450,
1293036,
1293038,
1293039,
1304372,
},
["[DNT] History attachment: clay pot"] = {
456454,
},
["[DNT] History attachment: wood"] = {
456455,
},
["[DNT] History attachment: land mine"] = {
456456,
},
["[DNT] History attachment: rope"] = {
456457,
},
["Leaving Area Warning"] = {
456460,
},
["[DNT]Abductor Web Beam"] = {
456462,
},
["Citrusy Zing"] = {
456464,
},
["Nicky Wave Start Ping [DNT]"] = {
456465,
},
["Cart Exhaustion"] = {
456466,
},
["Channel (DNT)"] = {
456467,
456500,
456527,
456528,
462900,
},
["Steelstrike - Spawn Aura"] = {
456469,
},
["[DNT] Clive tosses landmine"] = {
456475,
},
["Frostfire Essence"] = {
456476,
456534,
},
["[DNT] Cosmetic - Fire Wings"] = {
456490,
},
["Elemental (DNT)"] = {
456495,
},
["Brute Force Idol"] = {
456497,
456498,
456517,
456520,
457967,
458460,
458461,
458462,
458463,
458464,
458465,
458466,
458467,
458468,
458469,
458470,
458471,
458472,
458473,
458474,
459528,
},
["Acid-Pocked Egg"] = {
456501,
},
["Warped Egg"] = {
456502,
},
["Chittering Egg"] = {
456503,
},
["Vile Egg"] = {
456504,
},
["[DNT] delayed kill credit: history found"] = {
456507,
},
["[DNT] Cosmetic - Body All Blue"] = {
456508,
},
["[DNT] Ping Chive: Dig Spot MONSTER"] = {
456510,
},
["KC: Summon Evil Twin Backup"] = {
456512,
},
["Fragile Prison"] = {
456518,
},
["Light Wick"] = {
456523,
},
["Combat Curios"] = {
456542,
},
["Utility Curios"] = {
456543,
},
["Pileus Delight"] = {
456572,
},
["Tasty Pocket Tart"] = {
456573,
},
["Perceptive Chum"] = {
456586,
1303624,
},
["Royal Chum"] = {
456587,
},
["Huskfish Treasure"] = {
456592,
},
["Slow it Down!"] = {
456593,
},
["Slowed Down"] = {
456594,
},
["Whispers of the Deep"] = {
456595,
458863,
},
["Goldengill Blessing"] = {
456596,
},
["Collecting Dull Gemstone"] = {
456597,
},
["[DNT] Enemy Wave Alive Aura"] = {
456599,
},
["[DNT] Enemy Wave Alive Area Trigger"] = {
456600,
},
["[DNT] Question"] = {
456602,
},
["Grant Kill Credit: Gem treated [DNT]"] = {
456603,
},
["[DNT] Gem treatment override aura"] = {
456604,
},
["Heat Treatment"] = {
456605,
},
["Linked Circuit"] = {
456606,
456607,
},
["[DNT] gem summon"] = {
456608,
},
["Heat Treating Gem"] = {
456610,
},
["Queue for the Queen Ansurek"] = {
456613,
},
["[DNT] Gem Jump"] = {
456616,
},
["Winner Announcement [DNT]"] = {
456618,
},
["[DNT] Fouled Coolant Spawn"] = {
456621,
},
["[DNT] Memory Leak Spawn"] = {
456622,
},
["Placing Matrix"] = {
456624,
456631,
456633,
},
["Ride Pummeler"] = {
456625,
460112,
},
["Many Bullets"] = {
456627,
456630,
456634,
456689,
},
["[DNT] Ping Gem: Aura expired"] = {
456628,
},
["Keep Out!"] = {
456632,
456650,
},
["Royal Webbing"] = {
456636,
456638,
456646,
456647,
},
["[DNT] Cosmetic - Submerge Emerge (Cave Borer)"] = {
456644,
},
["[DNT] Lava Summon"] = {
456645,
},
["Miniature"] = {
456651,
459049,
459053,
459058,
472184,
},
["Voltaic Stormsurge"] = {
456652,
},
["Bag of Helpful Goods"] = {
456660,
},
["[DNT] Root Mount"] = {
456661,
},
["Time Warped"] = {
456666,
459064,
459069,
459073,
},
["Channel Bubbles"] = {
456667,
},
["[DNT] Rallying Cry"] = {
456669,
},
["[DNT] Serrated Axe"] = {
456670,
},
["[DNT] Test Magisters' Terrace"] = {
456674,
},
["[DNT] Flag Intro Quests"] = {
456687,
},
["Bloodstained Blessing"] = {
456688,
459133,
459139,
459145,
},
["[DNT] Gem pickup summon"] = {
456693,
},
["Obsidian Stomp"] = {
456696,
456697,
456701,
},
["Unholy Commander"] = {
456698,
},
["Rising Wrath"] = {
456700,
},
["[DNT] Codex Appearance"] = {
456705,
},
["Fury Slam"] = {
456714,
},
["Phase Walking"] = {
456717,
},
["Shadow Wound"] = {
456719,
},
["Cold Trap"] = {
456722,
},
["[DNT] Fire the Missiles"] = {
456724,
463317,
},
["Power of Friendship!"] = {
456726,
456923,
456924,
456925,
456926,
456928,
},
["Stumbled!"] = {
456727,
},
["Hounds of War!"] = {
456731,
456732,
},
["[DNT] \"Here's the Plan\" - Faerin's Shield Worn by Invisible Stalker"] = {
456733,
},
["Hydroshell Regeneration"] = {
456735,
},
["[DNT] Taxi Nodes Unlock"] = {
456738,
},
["Ethereal Vision"] = {
456739,
},
["[DNT] Achievement Credit: Wave 20"] = {
456741,
},
["[DNT] Achievement Credit: Wave 30"] = {
456742,
},
["[DNT] Achievement Credit: Wave 40"] = {
456743,
},
["[DNT] Achievement Credit: Wave 50"] = {
456744,
},
["Looted [DNT]"] = {
456749,
},
["Returning to the Flame"] = {
456750,
},
["Corrupting Tentacle"] = {
456752,
},
["Super Flamestrike!"] = {
456753,
},
["Battle Roar!"] = {
456755,
},
["Grab Viscera"] = {
456757,
},
["Heightened Wrath"] = {
456759,
},
["[DNT] Zone Selected"] = {
456761,
},
["Totem Rage!"] = {
456763,
},
["Twilight Wind"] = {
456765,
456769,
456773,
},
["[DNT] Zone 1 Selected"] = {
456768,
},
["Carrying Faerin's Shield"] = {
456771,
},
["[DNT] Zone 2 Selected"] = {
456774,
},
["[DNT] Zone 3 Selected"] = {
456775,
},
["[DNT] Zone 5 Selected"] = {
456776,
},
["Light's Gambit Local Story Version"] = {
456785,
},
["[DNT] Flag Intro + TP to Dornogal"] = {
456787,
},
["Splash!"] = {
456788,
456789,
456792,
456793,
472688,
1215906,
1215908,
1298522,
1298523,
1304370,
},
["Forged Legend's Pennant"] = {
456798,
},
["Suzie's Barbecuer"] = {
456800,
},
["[DNT] Cosmetic Channel - Chromie Channels at Codex"] = {
456802,
},
["Calamitous Crash"] = {
456803,
},
["Glimmerling Gatherer"] = {
456805,
},
["Rocket Hop Pack"] = {
456807,
456809,
},
["Totem Power!"] = {
456808,
456821,
},
["E.D.N.A Start Energy"] = {
456814,
},
["Tremorfist Barrage"] = {
456817,
456818,
},
["[DNT] Conversation: Codex Unstable"] = {
456819,
},
["Waxbeard RP Intro [DNT]"] = {
456822,
},
["Orweyna's Wings"] = {
456824,
456922,
460596,
460598,
461167,
},
["[DNT] Conversation: Codex Break Knockback"] = {
456825,
},
["Paint the Town [DNT]"] = {
456826,
},
["[DNT] Conversation: Cancel Chromie Cast at Codex"] = {
456827,
},
["[DNT] Conversation: Cancel Codex Unstable Cosmetic"] = {
456828,
},
["[DNT] TP to Dornogal Delver's Headquarters"] = {
456832,
},
["Bubble Heal!"] = {
456833,
},
["Paint The Town"] = {
456834,
},
["Shroud from Beyond"] = {
456843,
},
["[DNT] Glimmer Moth Despawn"] = {
456846,
},
["Kick Dirt"] = {
456847,
},
["Macro-Missile Massacre"] = {
456856,
456903,
456934,
456935,
456944,
457106,
457138,
457141,
},
["[DNT] Hannan's Scythe"] = {
456860,
},
["Earwax Bolt"] = {
456862,
},
["Frost Bombs"] = {
456863,
456870,
456871,
},
["Grounding Web"] = {
456867,
},
["Azeroth's Pain"] = {
456872,
456887,
456890,
460807,
},
["Hidden Fear Aura [DNT]"] = {
456876,
},
["2 Hammer of Opportunity"] = {
456878,
},
["Enmrgl!"] = {
456883,
1257926,
},
["Royal Silkwing"] = {
456885,
},
["[DNT]Ping Swarms"] = {
456886,
},
["Dimensional Transfer"] = {
456894,
},
["Atrophic Volley"] = {
456895,
},
["Forge Mace"] = {
456900,
456901,
},
["Forge Swords"] = {
456902,
456904,
},
["Cerebral Sweep"] = {
456905,
1218051,
},
["Necklace Visual [DNT]"] = {
456906,
},
["[DNT] Q07b Kill Credits"] = {
456908,
},
["Kobold Tunnel Destroyed"] = {
456909,
457047,
},
["Kalec Anim [DNT]"] = {
456911,
},
["Splattered"] = {
456912,
1282272,
},
["[DNT] Clean Up Q82143"] = {
456914,
},
["[DNT] Q80566 On Accept"] = {
456915,
},
["[DNT] Sparkles and Glow (SRO)"] = {
456916,
1226087,
},
["Scouting Mission"] = {
456918,
},
["[DNT] Scout Mission Time"] = {
456919,
},
["[DNT] Zone 2 Bread Crumb Completed Organically"] = {
456929,
},
["[DNT] Zone 3 Bread Crumb Completed Organically"] = {
456930,
},
["[DNT] Scouting Map Zone 2 Abandon"] = {
456931,
},
["[DNT] Scouting Map Zone 3 Abandon"] = {
456932,
},
["Shadow Leer"] = {
456938,
},
["Blistering Atrophy"] = {
456939,
},
["Fiendish Cruelty"] = {
456943,
1245633,
1245664,
},
["Demonfire Mastery"] = {
456946,
},
["[DNT] Scouting Map Zone 1 Abandon"] = {
456953,
},
["Gift of the Sun King"] = {
456954,
},
["[DNT] Zone 1 Bread Crumb Completed Organically"] = {
456955,
},
["Become Well Fed"] = {
456961,
1219179,
},
["Teleport to Pocket Dimension (DNT)"] = {
456964,
},
["Screen Effect (DNT)"] = {
456974,
},
["[DNT] Nerubian Sage - Cosmetic - Read"] = {
457000,
},
["[DNT] Moth Killcredit"] = {
457011,
},
["[DNT] Complete Easy Tracking Quest"] = {
457014,
},
["[DNT] Complete Medium Tracking Quest"] = {
457015,
},
["[DNT] Complete Hard Tracking Quest"] = {
457016,
},
["Island Event Choice"] = {
457024,
459846,
},
["Cancel Ribbon votes aura [DNT]"] = {
457045,
},
["[DNT] Scenario - Send Event - Progress Increment 5"] = {
457050,
},
["[DNT] Scenario - Send Event - Progress Increment 10"] = {
457051,
},
["Deathstalker's Mark"] = {
457052,
457129,
457157,
1273061,
},
["Hunt Them Down"] = {
457054,
457193,
},
["Singular Focus"] = {
457055,
457236,
1269406,
},
["Darkest Night"] = {
457058,
457280,
469637,
},
["Flame Rift [NYI]"] = {
457059,
},
["Lessons of Space-Time [NYI]"] = {
457060,
},
["Waxbeard Carts/Adds VO [DNT]"] = {
457061,
},
["Shroud of Night"] = {
457063,
},
["Unstable Rifts"] = {
457064,
},
["Did you win?"] = {
457065,
},
["Momentum of Despair"] = {
457067,
457115,
},
["Follow the Blood"] = {
457068,
},
["Towel in Hand [DNT]"] = {
457069,
},
["Harmonize"] = {
457072,
457101,
1245447,
1245926,
},
["Weapon on Shoulder"] = {
457084,
1304363,
},
["<DNT> Arrow to Destination"] = {
457086,
457092,
457098,
460811,
460836,
463664,
464081,
464101,
470378,
470386,
470716,
470886,
470917,
470982,
471134,
471252,
471324,
471371,
471493,
471601,
472031,
473590,
473600,
473603,
473604,
473605,
473606,
473607,
473608,
473609,
473610,
473611,
474263,
474426,
474454,
474509,
1222339,
1222856,
},
["[DNT] Nerubian Sage - Cosmetic - Scrolls"] = {
457087,
},
["Waxbeard Shut Up Aura [DNT]"] = {
457089,
},
["Nascent Magma"] = {
457090,
457260,
},
["<DNT> Cancel Arrow to Destination"] = {
457095,
457099,
457100,
463665,
464084,
464102,
470380,
470389,
470717,
470891,
470919,
470983,
471135,
471253,
471325,
471372,
471494,
471602,
472032,
473591,
473601,
473612,
473613,
473614,
473615,
473616,
473617,
473618,
473619,
473620,
1222342,
1225206,
1233033,
1233034,
1233035,
1233036,
1233043,
1233045,
1233046,
1233047,
1233048,
1233052,
1233053,
1233054,
1233056,
1233057,
1233058,
1233059,
1233060,
1233061,
1233062,
1233064,
1233065,
},
["[DNT] Push Guard Signpost Bark"] = {
457109,
},
["Death Anim Waxbeard [DNT]"] = {
457113,
},
["Indiscriminate Flames"] = {
457114,
},
["Moving Target"] = {
457116,
474293,
474296,
},
["<DNT> Aura"] = {
457121,
},
["[DNT] Shurrai Jump"] = {
457139,
},
["Blackwater Cannon"] = {
457140,
1213602,
},
["[DNT] Nerubian Sage - Cosmetic - Spools"] = {
457142,
},
["Fury of the Aspect"] = {
457145,
},
["[DNT] Wagon Beckon Ping"] = {
457147,
},
["Blackwater Blast"] = {
457148,
},
["Forged Flag of Victory"] = {
457156,
},
["Dark Strikes"] = {
457166,
457168,
},
["[DNT] Book Beetle - Cosmetic - Books"] = {
457182,
},
["[DNT] Summon Skitterlings Master"] = {
457184,
},
["[DNT] Summon Nerubians Master"] = {
457185,
},
["[DNT]Thread Beetle - Cosmetic - Spools"] = {
457188,
},
["Icy Vigor"] = {
457189,
},
["[DNT] Collect Fragment"] = {
457190,
457197,
464145,
464148,
464169,
464170,
464171,
464172,
464173,
464174,
464175,
},
["[DNT] Clean Up Q80565"] = {
457194,
},
["[DNT] Q80565 On Accept"] = {
457195,
},
["[DNT] Scroll Beetle - Cosmetic - Spools"] = {
457196,
},
["Flow of Battle"] = {
457257,
457271,
},
["[DNT] Unseeming Enemy Active Aura"] = {
457261,
},
["[DNT] Cancel Unseeming Enemy Aura"] = {
457262,
},
["Azeroth's Rage"] = {
457265,
457275,
457277,
457279,
},
["[DNT] Fragment Visual"] = {
457270,
1213184,
},
["Anub'zekt Insect RP 2 [DNT]"] = {
457274,
},
["Here's a Boost!"] = {
457276,
464168,
467063,
},
["[DNT] Fragment Event Dome Visuals"] = {
457278,
},
["Serrated Shark Tooth"] = {
457304,
},
["[DNT] send boss spawn event on fail"] = {
457318,
},
["[DNT] Shurrai Land"] = {
457320,
},
["Rage Vortex"] = {
457328,
457337,
},
["[DNT] Shurrai Spawn Cleanup"] = {
457330,
},
["[DNT] Test The Nexus"] = {
457340,
},
["Sons of Flame"] = {
457341,
457348,
},
["Listen In"] = {
457345,
460991,
},
["[DNT] Summon Hot Rod 1"] = {
457346,
},
["Marked for Harvest"] = {
457354,
457357,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn05"] = {
457356,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn04"] = {
457360,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn03"] = {
457392,
},
["Ensemble: Earthen Adventurer's Copper Drapery"] = {
457395,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Urn02"] = {
457396,
},
["Regurgitate Honey"] = {
457398,
457462,
},
["Wariness"] = {
457399,
},
["Hearty Zesty Nibblers"] = {
457401,
},
["Hearty Ginger-Glazed Fillet"] = {
457402,
},
["Hearty Salty Dog"] = {
457403,
},
["Hearty Deepfin Patty"] = {
457404,
},
["Hearty Sweet and Spicy Soup"] = {
457405,
},
["Hearty Fish and Chips"] = {
457406,
},
["Hearty Salt Baked Seafood"] = {
457407,
},
["Hearty Marinated Tenderloins"] = {
457408,
},
["Hearty Sizzling Honey Roast"] = {
457409,
},
["Hearty Stuffed Cave Peppers"] = {
457410,
},
["Hearty Angler's Delight"] = {
457411,
},
["Hearty Rib Stickers"] = {
457412,
},
["Hearty Meat and Potatoes"] = {
457413,
},
["Hearty Sweet and Sour Meatballs"] = {
457414,
},
["Hearty Tender Twilight Jerky"] = {
457415,
},
["Hearty Chippy Tea"] = {
457416,
},
["Hearty Mycobloom Risotto"] = {
457417,
},
["Hearty Tier 1 Meal"] = {
457418,
},
["Hearty Tier 2 Meal"] = {
457419,
},
["Zekvir's Corruption"] = {
457421,
},
["Grant Kill Credit: Earthen Tool [DNT]"] = {
457422,
},
["Conjure Sandstorm"] = {
457423,
},
["Unstable Whispers"] = {
457426,
},
["Summoning Spoils"] = {
457429,
463997,
},
["[DNT]Can Ride Hotrod"] = {
457433,
},
["Conjure Dustdevil"] = {
457434,
},
["Ensemble: Plunderlord's Radiant Finery"] = {
457435,
},
["Nether Summons"] = {
457438,
},
["[DNT] Hotrod Disable"] = {
457439,
},
["Tide Storms"] = {
457442,
},
["Devours"] = {
457445,
},
["Viscous Ejection"] = {
457451,
457460,
},
["Weapons of Conquest: Controller"] = {
457453,
},
["Weapons of Conquest: On Aura Removed Start Quest"] = {
457454,
},
["Zekvir's Grasp"] = {
457457,
},
["[DNT] Ride Recitation Seat Vehicle"] = {
457463,
},
["[DNT] Nerubian Sage - Cosmetic - Read - T3"] = {
457466,
},
["Umbral Fountain"] = {
457470,
457498,
457501,
},
["Return from Queen Ansurek"] = {
457471,
1214080,
},
["Unbroken"] = {
457473,
},
["Summon Ping [DNT]"] = {
457474,
457477,
},
["Tidecaller's Guard"] = {
457481,
457493,
457496,
},
["Hearty Tier 4.2 Meal"] = {
457482,
},
["[DNT] Maintain Stool Summon"] = {
457483,
},
["Grizzly Hills Packmaster"] = {
457485,
},
["[DNT] Recitation Stool Summon"] = {
457486,
},
["Hearty Everything Stew"] = {
457487,
},
["Wings of Shattered Sorrow"] = {
457489,
},
["[DNT] Create Conversation + Give Item"] = {
457492,
},
["Unravel Thread"] = {
457497,
457500,
457634,
457635,
},
["Piledriver"] = {
457506,
},
["[DNT] Cosmetic Elemental Shrink"] = {
457508,
457556,
},
["Jar of Pickles"] = {
457509,
},
["Voidrending Shot"] = {
457510,
457511,
1220779,
1220780,
},
["Sanguine Stratagem"] = {
457512,
},
["Zekvir's Infestation"] = {
457516,
457519,
},
["[DNT] Nizrek Trail"] = {
457523,
},
["Hold Teacup [DNT]"] = {
457527,
},
["Hearty Fiery Fish Sticks"] = {
457528,
},
["Alleria's Aid"] = {
457543,
457545,
},
["[DNT] Artifact Dig Treasure"] = {
457554,
457760,
457762,
457764,
457766,
457770,
457774,
457776,
457778,
457780,
457783,
457785,
},
["Conjure Water Globe"] = {
457557,
},
["Dark Web Connection"] = {
457564,
},
["Spew Water Globes"] = {
457565,
},
["Freezing Confinement"] = {
457567,
},
["Teleport Back (DNT)"] = {
457568,
},
["Archaic Revelation"] = {
457577,
457579,
457580,
},
["[DNT] Cosmetic - Nerubian Skitterling Eating Leech"] = {
457581,
},
["Lexicon of Mysteries"] = {
457587,
457596,
},
["Initiate Defense Protocol"] = {
457588,
},
["Enveloped in Light"] = {
457589,
457590,
457662,
462637,
462643,
463438,
463439,
463440,
463442,
},
["Bile-Soaked Viscera"] = {
457597,
457598,
457900,
},
["Vantus Rune: Ulgrax the Devourer"] = {
457610,
457611,
},
["Queen Summon - Sound Only"] = {
457631,
},
["[DNT] Check Remove Extra Tunic"] = {
457632,
},
["Cloudrook Updraft"] = {
457636,
457637,
},
["[DNT] In Recitation Seat"] = {
457638,
},
["[DNT] Cancel: In Recitation Seat"] = {
457639,
},
["[DNT] Ping Creator for In Seat Aura"] = {
457640,
},
["[DNT] Recitation Seat Sparkle"] = {
457644,
},
["Plunderlord's Golden Crocolisk"] = {
457650,
},
["Light's Gambit camera"] = {
457653,
},
["Keg Leg's  Radiant Crocolisk"] = {
457654,
},
["Plunderlord's Midnight Crocolisk"] = {
457656,
},
["Searing Ember"] = {
457657,
457658,
1254645,
1254649,
},
["Plunderlord's Weathered Crocolisk"] = {
457659,
},
["[DNT] Excavating - Ping"] = {
457670,
470720,
},
["[DNT]Valion Charge To Ground"] = {
457671,
},
["[DNT] Steam and Fire Elemental Battle - Ping Spell"] = {
457672,
},
["[DNT] Excavating Treasure"] = {
457682,
457759,
457761,
457763,
457765,
457769,
457773,
457775,
457777,
457779,
457782,
457784,
},
["Sureki Zealot's Insignia"] = {
457683,
},
["Sureki Zealot's Oath"] = {
457684,
457686,
},
["Bilgewater Bravery"] = {
457685,
457687,
},
["Claudius"] = {
457689,
},
["Newborn Cloudrook FX"] = {
457691,
},
["(DNT) Kill Credit: Portal Stabilized"] = {
457701,
},
["(DNT) Kill Credit: Portal 02 Stabilized"] = {
457702,
},
["(DNT) Kill Credit: Portal 03 Stabilized"] = {
457703,
},
["Other You [DNT]"] = {
457714,
1253073,
},
["Maelstrom Surge"] = {
457727,
},
["Sparking Cinders"] = {
457728,
457729,
},
["Successful Trip"] = {
457731,
},
["[DNT] Debug Profession Stats"] = {
457732,
},
["Homebrewed Blink Vial"] = {
457733,
},
["Heat Shimmer"] = {
457735,
458964,
},
["Shadow Teleport Visual Only [DNT]"] = {
457736,
},
["Squirming Swarm Sac"] = {
457737,
457740,
},
["Fel Damage"] = {
457741,
},
["[DNT] Excavating"] = {
457743,
},
["Elemental Fusion Bomb"] = {
457757,
},
["Leave this place"] = {
457758,
},
["EXPLOSION"] = {
457768,
458421,
},
["Showoff (Arcane)>Applaud [DNT]"] = {
457772,
},
["Reading Aloud"] = {
457786,
},
["Stolen Skiff"] = {
457790,
457798,
},
["Kill Credit: Bombing Run"] = {
457791,
},
["Summon Frenzied Swarmbot"] = {
457793,
},
["Summon Tactical Swarmbot"] = {
457794,
},
["Summon Utility Swarmbot"] = {
457795,
},
["Ferocious Attack"] = {
457796,
},
["Resupplied"] = {
457797,
},
["Deployable Battle Supplies"] = {
457800,
458829,
},
["Ritual Burn"] = {
457804,
457813,
1297624,
},
["[DNT] Unseeming Shift - Check"] = {
457807,
},
["Wind-Wrangling Spire"] = {
457808,
},
["[DNT] Nerubian - Carry Full Extractor Bulb"] = {
457809,
},
["Skitterling - Carry Full Extractor Bulb [DNT]"] = {
457810,
},
["[DNT] Cosmetic - Nerubian Beetle - Carry 11NB_Nerubian_Special_ExtractorMachine01_Bulb01"] = {
457811,
},
["Seal of the Poisoned Pact"] = {
457815,
457918,
},
["Cosmetic - Reading"] = {
457822,
},
["Carrying Hand of Gob Beacon"] = {
457837,
},
["Deploy Hand of Gob"] = {
457838,
},
["Hand of Gob"] = {
457839,
457840,
457841,
},
["Beacon Laser - Cosmetic"] = {
457842,
},
["Incite Workers"] = {
457853,
},
["Lurking Impale"] = {
457858,
457867,
457868,
457869,
},
["Halt!"] = {
457875,
},
["Acidic Carapace"] = {
457877,
},
["[DNT] Q07 Accept Event"] = {
457879,
},
["Kaheti Memorial"] = {
457888,
457889,
457890,
457891,
457892,
457893,
457894,
457895,
457896,
457897,
457898,
457899,
},
["[DNT] 11.0 Z3 Hallowfall - Wasp/Bear Fighting Trigger Spell"] = {
457903,
457905,
},
["[DNT] Have Played Light's Gambit"] = {
457904,
},
["Wind at Your Back"] = {
457913,
},
["Deployable Wind-Wrangling Spire"] = {
457916,
},
["[DNT]Empowered Blood Parasites"] = {
457923,
},
["Fresh Recovery"] = {
457924,
},
["Venomous Potential"] = {
457925,
},
["Deployable Recovery Station"] = {
457926,
},
["Venom Shock"] = {
457928,
},
["Recovery Keg"] = {
457929,
},
["[DNT] Give Access Aura to Threat List"] = {
457930,
},
["[DNT] Access Aura"] = {
457931,
},
["Leaving"] = {
457935,
},
["Stifling Echo"] = {
457938,
},
["[DNT] Force Summon Reward to Threat List"] = {
457940,
},
["Web Terrors"] = {
457943,
},
["[DNT] Delay Reward Summon"] = {
457944,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_BookStack01"] = {
457946,
},
["Limb-shredder Tornado"] = {
457947,
457948,
},
["Zekvir's Watchful Gaze"] = {
457951,
457955,
457962,
},
["Jaina Portal [DNT]"] = {
457953,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_ScrollStack01"] = {
457957,
},
["[DNT] World State Script - Skardyn Swarm - Breaker Complete Tally"] = {
457963,
},
["[DNT]Egg Glow"] = {
457964,
},
["Summon Hot Rod"] = {
457968,
},
["[DNT] Summon Grimla"] = {
457970,
},
["Zekvir's Fury"] = {
457971,
457973,
},
["[DNT] Decrease Unseeming Enemy Aura"] = {
457976,
},
["Summon Heavy Cannon"] = {
457980,
458851,
},
["Minor Spool of Eternal Thread"] = {
457983,
},
["Lesser Spool of Eternal Thread"] = {
457984,
},
["Greater Spool of Eternal Thread"] = {
457986,
},
["Mass Hallucination"] = {
457987,
},
["Seeping Fragment"] = {
457988,
458013,
},
["Gluttonous Upheaval"] = {
457990,
457993,
458001,
458002,
458066,
1236576,
1236579,
1236580,
1236581,
1236582,
},
["[DNT] On Aura Removed Start Quest"] = {
457999,
},
["Mind Claw"] = {
458003,
458004,
},
["[DNT] Cosmetic Spawn"] = {
458009,
458026,
},
["Breaker Beam"] = {
458012,
},
["[DNT] Seeping Fragment"] = {
458014,
458159,
},
["Call adventurers [DNT]"] = {
458020,
},
["Call Liadrin [DNT]"] = {
458022,
},
["Guard Technique [DNT]"] = {
458023,
},
["Blade Technique [DNT]"] = {
458025,
},
["Malefic Touch"] = {
458029,
458131,
},
["Call Dezco [DNT]"] = {
458030,
},
["Call Kyron [DNT]"] = {
458032,
},
["Circle Visual"] = {
458033,
458042,
},
["Improved Haunt"] = {
458034,
},
["Malign Omen"] = {
458041,
458043,
},
["[DNT] Spook Beetles - Ping Spell"] = {
458047,
},
["Semi-Deluxe Noggenfogger Elixir"] = {
458049,
458052,
458484,
458485,
458486,
464297,
464299,
464300,
},
["Teleport to Azj-Kahet (DNT)"] = {
458051,
},
["Water Shredder"] = {
458057,
458058,
458059,
458060,
458061,
},
["[DNT] 11.0 Z1 - Opalcreg - Opalcreg Worker Saved (DRM)"] = {
458062,
},
["[DNT] 11.0 Z1 - Opalcreg - Q05 - Opalcreg Worker (DRM)"] = {
458065,
},
["Seafury Tempest"] = {
458069,
460072,
470516,
},
["Crust Burst"] = {
458077,
458084,
458085,
458108,
},
["Stormrider's Charge"] = {
458079,
458082,
458083,
458088,
458089,
458130,
458254,
},
["Bounding Slam"] = {
458080,
458086,
},
["[DNT] Bile-Soaked Viscera"] = {
458081,
},
["Stalker's Bladework"] = {
458097,
},
["[DNT]Critter Despawn Aura"] = {
458100,
},
["Lives Remaining"] = {
458103,
},
["[DNT] NPC Ride Hotrod"] = {
458105,
},
["Glacial Slash"] = {
458106,
},
["Remote Warband Bank Summon CD Reduction 1 (DNT)"] = {
458109,
},
["Remote Warband Bank Summon CD Reduction 2 (DNT)"] = {
458110,
},
["[DNT] Wait a Minute Ping"] = {
458111,
},
["Haunting Roar"] = {
458113,
1281545,
1290801,
},
["[DNT] Wait a Minute Distract"] = {
458114,
},
["Grasping Maul"] = {
458115,
1281547,
},
["Punt Object"] = {
458118,
458121,
},
["Hunter's Footwork"] = {
458122,
458124,
458126,
},
["[DNT] Summon Convoy Treasure"] = {
458127,
},
["Silken Square Pheromones"] = {
458132,
},
["[DNT] Test Sky"] = {
458134,
1284542,
},
["Ping Catnapper [DNT]"] = {
458135,
},
["[DNT] Pheromone SFX Aura"] = {
458137,
},
["Phero-Escape"] = {
458140,
458142,
458144,
},
["[DNT] Ping Waiting Miner Queue"] = {
458143,
},
["Vizier's Influence"] = {
458146,
},
["Searing Volley"] = {
458147,
},
["Cascading Geyser"] = {
458149,
458157,
458165,
458181,
458185,
},
["Polymorph Poultice"] = {
458155,
458162,
},
["Weaver's Facade"] = {
458164,
},
["Grand Rampart"] = {
458167,
},
["Favorable Citizen"] = {
458170,
},
["Venom Dahn's Webscrub"] = {
458171,
},
["Call CFP [DNT]"] = {
458172,
},
["General's Insight"] = {
458174,
},
["General's Expertise"] = {
458175,
},
["[DNT] Convoy Treasure - Dummy to PC"] = {
458177,
},
["Queen's Pheromone"] = {
458178,
459199,
},
["Rumor Map: Espionage"] = {
458179,
},
["Web Pet Leash"] = {
458182,
},
["Treasure Map: Weave-Rat Cache"] = {
458186,
},
["Rumor Map: Bounties"] = {
458187,
},
["Treasure Map: Forgotten Memorial"] = {
458188,
},
["Rumor Map: Disruption"] = {
458189,
},
["Treasure Map: Kaheti Excavation"] = {
458190,
},
["Shellguard"] = {
458192,
458215,
458216,
},
["Tidal Outrage"] = {
458193,
458206,
},
["Tala's Voidshell"] = {
458198,
458199,
},
["[DNT] Ouchpatcher Hock Hat Visual"] = {
458203,
},
["[DNT] Drendar Cosmetic Aura"] = {
458208,
},
["Overcharged Lasers"] = {
458209,
458217,
458220,
458695,
},
["Bed [DNT]"] = {
458210,
},
["Protector's Bolt [DNT]"] = {
458227,
},
["Royal Silkwing Nest"] = {
458229,
458230,
},
["Zekvir's Verve"] = {
458238,
458243,
},
["Cosmic Protection"] = {
458247,
458262,
},
["Call Fareeya [DNT]"] = {
458251,
},
["Frost Channeling (DNT)"] = {
458255,
},
["Frothing Spray"] = {
458256,
458260,
},
["Torn from Reality"] = {
458265,
458362,
},
["Surging Bolt"] = {
458266,
458267,
},
["Cosmic Simulacrum"] = {
458272,
458340,
460452,
460453,
},
["Uncalibrated Sparks"] = {
458288,
},
["Death Swell"] = {
458289,
},
["Darkrift Explosion"] = {
458293,
458304,
},
["<DNT> Stage 1"] = {
458294,
458330,
458334,
},
["Call Stelin [DNT]"] = {
458296,
},
["<DNT> Stage 2"] = {
458297,
458331,
458336,
},
["<DNT> Stage 3"] = {
458298,
458332,
458337,
},
["<DNT> Stage 4"] = {
458299,
458333,
458338,
},
["Ping Ball [DNT]"] = {
458300,
},
["Gloom Conduit"] = {
458301,
458303,
458356,
468584,
},
["Captain Garrick"] = {
458306,
},
["[DNT] Venomous Crunch"] = {
458307,
},
["Clam Digging"] = {
458308,
},
["Warlord Breka Grimaxe"] = {
458309,
},
["Crenna Earth-Daughter"] = {
458313,
},
["Henry Garrick"] = {
458314,
},
["Random"] = {
458315,
458317,
458341,
458379,
458380,
},
["Ball Roll [DNT]"] = {
458316,
},
["Titanic Impact"] = {
458319,
458320,
458327,
458329,
},
["Follower"] = {
458324,
},
["Evasive Dance"] = {
458325,
},
["<DNT> Dummy"] = {
458326,
459324,
},
["[DNT] Summon Renzik"] = {
458328,
},
["Diamond Mechsuit"] = {
458335,
},
["[DNT] Summon Gazlowe"] = {
458339,
},
["Meredy Huntswell"] = {
458342,
},
["Shuja Grimaxe"] = {
458346,
},
["Austin Huxworth"] = {
458348,
},
["Kybel"] = {
458349,
},
["Attack NPC [DNT]"] = {
458360,
},
["Summon Hotrod, Reset 1"] = {
458363,
},
["[DNT] \"Here's the Plan\" - Backup \"Listen to Faerin\" Conversation"] = {
458367,
},
["Thorned"] = {
458372,
458376,
458483,
459154,
},
["Mounted Defense"] = {
458374,
},
["Magi's Spark Echo"] = {
458375,
},
["[DNT] Female Earthen/Dwarf Taking Notes"] = {
458385,
463562,
},
["Even You Have Limits"] = {
458386,
},
["Dreadful Fumes"] = {
458406,
458408,
},
["Goring Horn"] = {
458409,
},
["Despawn Clones, Cancel Conversations, Update Phases, Leave Vehicles"] = {
458420,
},
["Grease Palm"] = {
458422,
},
["Slice!"] = {
458424,
},
["Looted Treasure (DNT)"] = {
458427,
472947,
472971,
472972,
1231246,
1232211,
1235217,
},
["Lotus Infusion"] = {
458431,
},
["Dark Horn"] = {
458434,
},
["Inspired Intellect"] = {
458437,
},
["Nerub-ar Air Traffic Control"] = {
458440,
},
["[DNT] Awakening The Machine - Wave Reward"] = {
458453,
},
["Hobgoblin Crate Hold [DNT]"] = {
458457,
},
["Vile Tincture"] = {
458475,
},
["Thrombotic Tincture"] = {
458476,
},
["Override Mana Bar Color - Red"] = {
458490,
},
["11.0 Z1 - Max Level - Spell - TEST (RPS)"] = {
458495,
},
["Venom Blades"] = {
458504,
458505,
},
["[DNT] 11.0 Z1 - Max Level - 05 - Lufsela Totem Backpack (RPS)"] = {
458506,
},
["Rebinding"] = {
458507,
},
["Cosmic Tear"] = {
458509,
},
["[DNT] Generic - Creature - Alpha Fade Out (1 sec) - Immune + Uninteractible - Combat/Move Interrupts"] = {
458511,
},
["[DNT] Faction Change Cleanup"] = {
458515,
},
["Luminous Nerubian Catalyst Stone"] = {
458517,
},
["Ride Skittershaw"] = {
458518,
458546,
},
["[DNT] World State Script - Skardyn Swarm - Breaker EAST Complete"] = {
458519,
},
["[DNT] Faction Change Timeline Fix"] = {
458520,
},
["[DNT] World State Script - Skardyn Swarm - Breaker CENTER Complete"] = {
458521,
},
["[DNT] World State Script - Skardyn Swarm - Breaker WEST Complete"] = {
458522,
},
["Breaker ANY Complete Credit"] = {
458543,
},
["Anub'arash Plushy"] = {
458562,
458622,
},
["Takazj's Favorite Candy"] = {
458596,
458779,
},
["Binding Song"] = {
458602,
458606,
458763,
458766,
},
["Resist the Song"] = {
458607,
},
["Plushy Extra Button"] = {
458609,
},
["Delver's Pouch of Valorstones"] = {
458611,
},
["Delver's Pouch of Reagents"] = {
458612,
},
["Delver's Pouch of Resonance Crystals"] = {
458613,
},
["Delver's Pouch of Gold"] = {
458614,
},
["Throw Plushy"] = {
458615,
},
["Molten Fangs"] = {
458616,
458625,
},
["[DNT]Slime Burst"] = {
458618,
},
["No Place Like Home"] = {
458619,
},
["Ferociousness"] = {
458623,
},
["Let them Cook"] = {
458627,
},
["Frying Pan Spawn [DNT]"] = {
458640,
458647,
},
["[DNT] Party Test Spell"] = {
458641,
},
["Hot Hot Hot!"] = {
458644,
},
["Sonic Scrambler"] = {
458645,
458655,
458772,
},
["Curse Fog"] = {
458646,
458648,
},
["Sunflower - Spawn Aura"] = {
458652,
},
["Auralia - Spawn Aura"] = {
458658,
},
["Bo"] = {
458660,
},
["Panhandled"] = {
458661,
},
["Captured Arathi"] = {
458663,
},
["Captured Waxtail"] = {
458664,
},
["Captured Oathsworn"] = {
458665,
},
["Arcane Lasers"] = {
458686,
458693,
458700,
458716,
458787,
458794,
459235,
},
["Call Auralia [DNT]"] = {
458691,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 3"] = {
458696,
},
["Vantus Rune: The Bloodbound Horror"] = {
458701,
458709,
},
["Vantus Rune: Sikran, Captain of the Sureki"] = {
458702,
458710,
},
["Vantus Rune: Rasha'nan"] = {
458703,
458711,
},
["Vantus Rune: Broodtwister Ovi'nax"] = {
458704,
458712,
},
["Vantus Rune: Nexus-Princess Ky'veza"] = {
458705,
458713,
},
["Vantus Rune: The Silken Court"] = {
458706,
458714,
},
["Vantus Rune: Queen Ansurek"] = {
458707,
458715,
},
["Call Sunflower [DNT]"] = {
458708,
},
["Call Skitter [DNT]"] = {
458723,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 3"] = {
458727,
},
["Tier ?"] = {
458732,
1260976,
},
["Void-touched Carapace"] = {
458735,
},
["Call Rannan  [DNT]"] = {
458736,
},
["Venture Co. Disguise"] = {
458737,
},
["Ossified Vitriol"] = {
458744,
458745,
},
["[DNT] Elemental Channel"] = {
458751,
},
["Sulfuric Bolt"] = {
458770,
},
["Candy Extra Button"] = {
458773,
},
["Throw Candy"] = {
458774,
},
["Love Detection Aura"] = {
458789,
},
["Call Ravagelings"] = {
458792,
458795,
},
["Cancel Bond of Friendship"] = {
458797,
},
["Overcharged Earth"] = {
458799,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 01 - Periodic Dummy --> Seat 4"] = {
458801,
},
["[DNT] 11.0 Z5 - Achievement - \"Skittershaw Spin\" - 02 - Success --> Seat 4"] = {
458802,
},
["[DNT] 11.0 Z1 - Earthen Shoveling (RPS)"] = {
458803,
},
["Searing Rebuke"] = {
458804,
},
["Mix Noggenfogger Deluxe"] = {
458811,
},
["Everlasting Noggenfogger Elixir"] = {
458812,
},
["Interviewee Name Change [DNT]"] = {
458815,
},
["[DNT] Trigger Laugh"] = {
458817,
458892,
458893,
458895,
},
["Title: Witness of the Kirin Tor"] = {
458818,
},
["Reverse Ping Test [DNT]"] = {
458823,
458824,
},
["Visual: Unsheathe + Ready 2h"] = {
458825,
},
["Ethereal Rampage"] = {
458826,
459002,
},
["Reverse Ping [DNT]"] = {
458827,
458828,
458847,
463595,
463596,
472665,
472666,
1229281,
1229282,
1249159,
1249160,
1255436,
1255437,
},
["Shadowspin"] = {
458834,
458836,
},
["Supression Burst"] = {
458838,
458844,
458845,
},
["[DNT] 11.0 Z5 - Arathi's End - Cosmetic Void Channeling"] = {
458839,
},
["Administering Test"] = {
458852,
},
["Throw Weapon [DNT]"] = {
458858,
},
["Derby Mark"] = {
458859,
},
["IGNORE AI BRAIN"] = {
458861,
},
["Jetpack-in-a-Box"] = {
458865,
},
["Lurking Call"] = {
458866,
458867,
458868,
458869,
458870,
458871,
},
["Energized Freedom"] = {
458887,
},
["[DNT] Spawn Ravageling Visual"] = {
458889,
},
["Ravaging Frenzy"] = {
458891,
},
["[DNT] Trigger Alliance Laughter"] = {
458894,
},
["[DNT] Trigger Horde Laughter"] = {
458896,
},
["[DNT] Ping Gem: Aura interrupted"] = {
458899,
},
["<Candles> [DNT]"] = {
458900,
},
["[DNT] gem treatment fail"] = {
458901,
},
["[DNT] Gem Jump to slime"] = {
458903,
},
["Egg Swell (DNT)"] = {
458906,
},
["[DNT] slime gem attachment"] = {
458908,
},
["Abandon Blocker Aura [DNT]"] = {
458914,
},
["Ironclaw Enhanced Tool"] = {
458929,
458930,
458931,
},
["Ironclaw Sharpened Weapon"] = {
458932,
458933,
458934,
},
["Ironclaw Weighted Weapon"] = {
458935,
458936,
458937,
},
["[DNT] Stormrook Overloaded Override - Narrow Cone"] = {
458957,
},
["Illusion Dissolve"] = {
458977,
},
["Ensemble: Ragged Harvest Golem"] = {
458981,
},
["[DNT] Test Gundrak"] = {
458995,
},
["[DNT] Slime drops gem visual"] = {
458997,
},
["Rush of Freedom"] = {
459001,
},
["Tampering"] = {
459007,
459008,
459010,
459011,
1263624,
},
["Web - Expand and Shrink"] = {
459014,
},
["Jetpack-Out-of-a-Box"] = {
459017,
459045,
463760,
},
["Cheer Alliance"] = {
459018,
459019,
459020,
},
["Ensemble: Patched Harvest Golem"] = {
459021,
},
["Terrace of Majesty"] = {
459023,
},
["Websplode (DNT)"] = {
459040,
},
["Kill Slimes"] = {
459042,
},
["Push Cart"] = {
459047,
459048,
},
["Summon Ore Cart"] = {
459057,
459062,
},
["Leave Box"] = {
459063,
},
["Backup Credit [DNT]"] = {
459077,
1255895,
},
["Roar Horde"] = {
459078,
459079,
459080,
},
["Ensemble: Grimy Harvest Golem"] = {
459081,
},
["Ensemble: Battered Harvest Golem"] = {
459082,
},
["Clear All Shapeshifts, Transforms and Mirror Images - Self [DNT]"] = {
459084,
},
["[DNT] Wagon Bot Aura"] = {
459167,
},
["[DNT] Parachute Failsafe"] = {
459169,
},
["Val'kyr Massacre"] = {
459171,
459490,
459493,
},
["Add Keystone Affix: Focused"] = {
459174,
},
["Add Keystone Affix: Thorned"] = {
459175,
},
["Add Keystone Affix: Reckless"] = {
459176,
},
["Add Keystone Affix: Attuned"] = {
459177,
},
["[DNT] Earthen Laborer Carry Cosmetic"] = {
459180,
},
["[DNT] Wagon Hauler Summon"] = {
459181,
},
["[DNT] Wagon Maintain Hauler Summon"] = {
459182,
},
["Nerubian Gemweaver"] = {
459187,
},
["Hand of Reshkigaal"] = {
459193,
},
["[DNT] Summon Hot Rod 2"] = {
459201,
},
["[DNT]Summon Hot Rod 2"] = {
459202,
},
["[DNT] Summon Grimla 2"] = {
459203,
},
["[DNT] Summon Renzik 2"] = {
459204,
},
["[DNT] Summon Gazlowe 2"] = {
459205,
},
["Reinforced Wax Plating"] = {
459206,
},
["Partially-Charged Hologem"] = {
459211,
},
["[DNT] Wagon Test Aura"] = {
459212,
},
["[DNT] Ride Bot Hauler Wagon"] = {
459213,
},
["[DNT] Attack Players"] = {
459219,
459225,
},
["Scroll of Momentum"] = {
459222,
459227,
},
["Building Momentum"] = {
459224,
},
["[DNT] Dome Visuals"] = {
459226,
},
["Full Momentum"] = {
459228,
},
["High-Velocity Impact"] = {
459231,
},
["[DNT] RP Chat Bubble on Alleria"] = {
459237,
460447,
},
["[DNT] Rappelling Cosmetic"] = {
459243,
},
["Slain - Convoy Guard"] = {
459249,
},
["[DNT] Radlock End Battle Knockback 1. Target Discovery"] = {
459252,
},
["Boss End Battle Knockback 2. Knockback"] = {
459253,
464208,
},
["Loader Signal"] = {
459254,
459263,
},
["[DNT] Pause Aura"] = {
459257,
},
["[DNT] Ping Spawngroup 02"] = {
459259,
},
["[DNT] Cosmetic - Nerubian Skitterling - Carry 11NB_Nerubian_Alchemy_Glass01_Full01"] = {
459260,
},
["Slain - Skittershaw"] = {
459262,
},
["Kobold Carry Goods [DNT]"] = {
459265,
},
["Say Ping [DNT]"] = {
459268,
459270,
},
["Cosmic Shards"] = {
459273,
},
["Empowering Coalescence"] = {
459281,
},
["Enter the Ringing Deeps"] = {
459287,
},
["[DNT] Ritual Preparation Visuals"] = {
459294,
},
["[DNT] Test Halls of Lightning"] = {
459297,
},
["[DNT] Ritual Summoning VFX"] = {
459298,
},
["Bottled Brilliance"] = {
459299,
},
["[DNT] Lich Spawn Visuals"] = {
459301,
},
["[DNT] Teleport Out of Scenario Anytime"] = {
459304,
},
["KC: Candle Crown [DNT]"] = {
459306,
},
["Web Spreaders"] = {
459307,
1224766,
},
["The Ascending Reach"] = {
459311,
},
["Summon Hotrod, Reset 2"] = {
459317,
},
["[DNT] Pressure Plate Active VFX"] = {
459319,
},
["[DNT] Cancel Channel"] = {
459323,
},
["Kili-zar Arena"] = {
459325,
},
["[DNT] Spawn Bubble"] = {
459326,
},
["[DNT] Summon Hot Rod 3"] = {
459327,
},
["[DNT] Bubble Aura"] = {
459328,
},
["[DNT]Summon Hot Rod 3"] = {
459329,
},
["[DNT] Summon Grimla 3"] = {
459330,
},
["[DNT] Summon Renzik 3"] = {
459331,
},
["[DNT] Summon Gazlowe 3"] = {
459332,
},
["[DNT] Despawn Bubble"] = {
459336,
},
["Timerunner's Mastery"] = {
459337,
},
["[DNT] Summoner Missile"] = {
459339,
},
["[DNT]Rappeling Rope Channel (current target, Spell Hand Left caster, Chest target)"] = {
459346,
},
["Broodmother's Cry"] = {
459347,
459348,
459355,
},
["[DNT] Timeline Scene: Stay a While - Magni & Dagran"] = {
459351,
},
["Titan Despawn"] = {
459353,
},
["Kordac Combat Start RP [DNT]"] = {
459356,
},
["Stop Climbing"] = {
459357,
},
["Activating Shadecaster"] = {
459363,
459364,
459366,
},
["[DNT] Acid Spit"] = {
459368,
},
["Perpetual Unstability"] = {
459376,
459461,
},
["Blood Globule"] = {
459379,
1300981,
},
["Coalesced Shadow"] = {
459391,
},
["Critical Condition"] = {
459404,
},
["Ravenous Afflictions"] = {
459440,
},
["Internal Hemorrhage"] = {
459444,
},
["Riding the Bike"] = {
459445,
},
["Overseer's Desk"] = {
459446,
459447,
},
["Padded Armor"] = {
459450,
},
["<DNT> Burst of Experience"] = {
459451,
},
["[DNT] Shortcut 02"] = {
459454,
},
["Scout's Instincts"] = {
459455,
},
["[DNT] Shortcut 2 Progress"] = {
459458,
},
["[DNT] Shortcut 2 Activation"] = {
459459,
},
["Tar-Coated Bindings"] = {
459460,
},
["Leaping Charge"] = {
459464,
},
["Ghillie Suit"] = {
459466,
459468,
459470,
},
["Wild Magic Visual [DNT]"] = {
459476,
1304356,
},
["[DNT] Web Visual"] = {
459477,
},
["[DNT] Award Participation - 150"] = {
459480,
},
["[DNT] Quest Abandon"] = {
459482,
462605,
462977,
464573,
465793,
1239092,
1266138,
1266141,
1266416,
1266636,
1267109,
1277541,
1280080,
},
["[DNT] Mount Up on Supercharged Rook - South"] = {
459483,
470683,
},
["[DNT] Mount Up on Supercharged Rook - East"] = {
459484,
},
["Moment of Opportunity"] = {
459488,
1267208,
},
["[DNT] Ping Robot"] = {
459491,
},
["[DNT] Cancel Ping"] = {
459492,
},
["Reno's Random Root"] = {
459500,
},
["Reno's Random Stun"] = {
459501,
},
["Serrated Tips"] = {
459502,
},
["Reno's Random Bomb"] = {
459503,
},
["Caustic Bomb"] = {
459504,
459505,
459510,
459516,
},
["Kindling Flare"] = {
459506,
},
["Territorial Instincts"] = {
459507,
462153,
},
["[DNT] Summon Infiltrator"] = {
459511,
},
["[DNT] Dueling Enemies"] = {
459513,
459514,
},
["Emergency Salve"] = {
459517,
459521,
},
["Dismount Rider [DNT]"] = {
459518,
},
["Jump Charge Nearby"] = {
459519,
},
["[DNT] Lower Stability by 2"] = {
459520,
},
["Weaver's Loom"] = {
459523,
},
["Fatal Arrow"] = {
459524,
459772,
459773,
},
["Woven Burst"] = {
459525,
459526,
},
["Unnatural Causes"] = {
459527,
459529,
},
["Infiltrator's Shroud"] = {
459531,
},
["Trigger Finger"] = {
459534,
},
["[DNT] Test Shattered Halls"] = {
459536,
},
["[DNT] Test Forge of Souls"] = {
459540,
},
["Specialized Arsenal"] = {
459542,
},
["[DNT] Test Utgarde Keep"] = {
459543,
},
["[DNT] Test Azjol-Nerub"] = {
459544,
},
["No Hard Feelings"] = {
459546,
459547,
},
["[DNT] Wold Shutdown"] = {
459548,
},
["[DNT] Explosion Cosmetic"] = {
459551,
459553,
1304355,
},
["[DNT] Gazlowe Throws Toolbox"] = {
459557,
459558,
},
["Phantom Reach"] = {
459559,
},
["Find Tool"] = {
459563,
1224323,
1224326,
},
["Venom's Bite"] = {
459565,
},
["Mega-Savor 21 Thou-Plus"] = {
459568,
},
["[DNT]Rappeling Rope Channel (current target, Chest caster, Chest target)"] = {
459570,
},
["Basilisk Collar"] = {
459571,
459575,
459597,
},
["[DNT] Hail Wagon"] = {
459573,
},
["Bilgewater Auto-Grappler"] = {
459577,
463907,
},
["[DNT] Cosmetic - Balloon String - Base --> Chest Blood Back"] = {
459578,
},
["[DNT] Summon Stationary Murloc Balloon (ELM)"] = {
459579,
},
["[DNT] Deed Thrown"] = {
459580,
459581,
468220,
},
["Acquiring Gallagio Deed"] = {
459582,
},
["[DNT] Acquire Deed"] = {
459583,
},
["Fatal Aim"] = {
459585,
},
["Mega-Savor 21 Thou-Plus-ing"] = {
459588,
1224351,
},
["Make Folks Talk"] = {
459629,
459630,
462598,
462599,
1227046,
1227047,
},
["Nerubian Anvil"] = {
459631,
459633,
},
["Holding Arathi Mug [DNT]"] = {
459634,
},
["Chitinous Plating"] = {
459637,
459638,
},
["[DNT] Wounded"] = {
459639,
1231787,
},
["[DNT] Notoriety Treasures - Trading Post Hook"] = {
459641,
},
["[DNT] Notoriety Rumor Task - Trading Post Hook"] = {
459642,
},
["[DNT] Notoriety Caravan - Trading Post Hook"] = {
459643,
},
["[DNT] Waterbending"] = {
459644,
},
["Cosmetic - Slime Trash"] = {
459645,
},
["[DNT] Shortcut 03"] = {
459647,
},
["[DNT] Coreway Transition"] = {
459650,
1279942,
},
["[DNT] Zipline beam visual"] = {
459651,
},
["[DNT] Shortcut 3 Progress"] = {
459653,
},
["[DNT] Shortcut 3 Activation"] = {
459654,
},
["Sureki Royal Jewel"] = {
459655,
459664,
},
["[DNT] RP Chat Bubble on Anduin"] = {
459657,
},
["[DNT] Conversation: Start 01"] = {
459659,
},
["Mix Noggenfogger Deluxe Maintain [DNT]"] = {
459662,
},
["[DNT] Cancel Summon Veteran Slimediver"] = {
459663,
},
["[DNT] Broken Heart"] = {
459665,
},
["[DNT] cancel zipline aura"] = {
459675,
},
["Maddening Perfection"] = {
459676,
},
["Phase Cage"] = {
459677,
},
["[DNT] Map Purchase Check"] = {
459680,
},
["One with the Fungus"] = {
459686,
459707,
},
["Explosive Venom"] = {
459689,
},
["Thundering Hooves"] = {
459693,
},
["Kill Credit: Delivery Goblin 1"] = {
459696,
},
["Kill Credit: Delivery Goblin 2"] = {
459697,
},
["Kill Credit: Delivery Goblin 3"] = {
459698,
},
["[DNT]Klaskin Is Close Enough"] = {
459704,
},
["Guardians Aura [DNT]"] = {
459708,
},
["[DNT]Cancel Klaskin Close Enough"] = {
459711,
},
["Summon Gazlowe [DNT]"] = {
459715,
},
["Summon Renzik [DNT]"] = {
459716,
470506,
},
["Necrotic Cauldron"] = {
459720,
},
["[DNT] Scatter Treasure"] = {
459721,
459723,
459763,
459764,
},
["Reset Piping"] = {
459724,
},
["Molten Embers"] = {
459725,
},
["Huntmaster's Call"] = {
459730,
459731,
},
["[DNT] Investigate"] = {
459732,
474674,
474675,
474676,
},
["Summon Fenryr"] = {
459733,
459735,
},
["Summon Hati"] = {
459738,
459739,
},
["Phase Trap [DNT]"] = {
459740,
},
["Contagious Reagents"] = {
459741,
},
["[DNT] Clear Paperwork"] = {
459742,
},
["Black Blood Container"] = {
459744,
},
["[DNT] Conversation: Start 02"] = {
459745,
},
["[DNT] Conversation: Start 03"] = {
459746,
},
["Teleport to near Stormwind Harbor"] = {
459749,
459750,
459752,
},
["Boomball"] = {
459754,
465484,
465557,
1221380,
},
["Teleport to Dranosh'ar Blockade"] = {
459765,
459766,
459767,
},
["[DNT] Earthen Carry Cosmetic Random"] = {
459770,
463612,
},
["[DNT] Trigger Spell"] = {
459774,
},
["Pop [DNT]"] = {
459775,
1233275,
1233276,
},
["Cosmic Residue"] = {
459782,
459785,
459831,
},
["Penetrating Shots"] = {
459783,
},
["Golden Ashes of Al'ar"] = {
459784,
},
["Ash Pile [DNT]"] = {
459786,
1225799,
},
["[DNT] Horde Skiff Crates"] = {
459788,
},
["[DNT] Horde Carry"] = {
459795,
},
["Rapid Fire Barrage"] = {
459800,
},
["Small Game Hunter"] = {
459802,
},
["[DNT] Quest Phase Interaction"] = {
459804,
},
["Power of the Thunder King"] = {
459809,
},
["Aiding Goblin"] = {
459812,
459815,
459816,
459817,
},
["[DNT] Enter Coreway Hall"] = {
459813,
},
["Severed Strands"] = {
459819,
462513,
462517,
462875,
474748,
},
["Send Events [DNT]"] = {
459820,
1232139,
1232912,
},
["[DNT] Ballista fire"] = {
459825,
},
["[DNT] Ballista area trigger"] = {
459826,
},
["Sulfur-Lined Pockets"] = {
459828,
459830,
459834,
},
["Absorbing Engineers"] = {
459833,
459836,
},
["Darting Hurricane"] = {
459839,
459841,
},
["Companion Progression Grant"] = {
459840,
1222901,
},
["Driving Punch"] = {
459842,
},
["Grenade Juggler"] = {
459843,
470488,
470492,
1253246,
},
["Skewering Spikes"] = {
459849,
459852,
459853,
470388,
470399,
470402,
},
["[DNT] Credit send batch 2"] = {
459855,
},
["[DNT] Credit send Batch 3"] = {
459856,
},
["Add Page"] = {
459857,
459858,
},
["Teleport - Earthcrawl Mines (DNT)"] = {
459860,
},
["Teleport - Fungal Folly (DNT)"] = {
459863,
},
["Teleport - Kriegval's Rest (DNT)"] = {
459865,
},
["Teleport - Dread Pit - (DNT)"] = {
459866,
},
["Teleport - The Waterworks- (DNT)"] = {
459867,
},
["Merciless Blow"] = {
459868,
459870,
1217375,
1243770,
1249859,
},
["Teleport - The Sinkhole - (DNT)"] = {
459869,
},
["Teleport - Mycomancer Cavern - (DNT)"] = {
459871,
},
["Teleport - Nightfall Sanctum - (DNT)"] = {
459872,
},
["Vendor Stalker [DNT]"] = {
459873,
},
["Teleport - Skittering Breach - (DNT)"] = {
459874,
},
["Symbiotic Adrenaline"] = {
459875,
},
["Teleport - Spiral Weave - (DNT)"] = {
459876,
},
["[DNT] High Hollows Proximity Convo"] = {
459879,
},
["Teleport - The Underkeep- (DNT)"] = {
459880,
},
["Teleport - Tak-Rethan Abyss - (DNT)"] = {
459882,
470816,
},
["[DNT] Block Out Of Bounds"] = {
459883,
},
["Sic 'Em"] = {
459920,
461409,
1253137,
1253138,
},
["Relentless Primal Ferocity"] = {
459922,
459962,
},
["Shadowsilk Curse"] = {
459923,
},
["Reaping Claws"] = {
459925,
},
["[DNT] Clear Hint Credit"] = {
459927,
462410,
463741,
465105,
465258,
468696,
469126,
472092,
},
["Carrying Plank"] = {
459928,
},
["[DNT] Horde Mug"] = {
459929,
},
["GBBG Scanner"] = {
459930,
},
["Sifting Through Muck"] = {
459935,
},
["Outland Venom"] = {
459939,
459941,
459954,
},
["Call Bikers"] = {
459943,
},
["[DNT] Summon Bikers"] = {
459945,
},
["Jetpack Joyride"] = {
459946,
471596,
471597,
},
["[DNT] Update Phases and Zone Auras"] = {
459947,
},
["Play Scene [MMD]"] = {
459951,
460128,
},
["Flanker's Advantage"] = {
459964,
},
["Costume Change: Kobold"] = {
459965,
},
["Costume Change: Earthen General"] = {
459966,
},
["(DNT) Credit for Map Choice"] = {
459967,
},
["Costume Change: Lamplighter"] = {
459968,
},
["[DNT] Alliance Carry"] = {
459970,
},
["[DNT]Rappeling Rope Cosmetic (caster hand left to caster hand right)"] = {
459972,
1304343,
},
["[DNT] cancel Carrying Plank aura"] = {
459973,
},
["Bomb Voyage!"] = {
459974,
459978,
464841,
},
["Winner BCT [DNT]"] = {
459979,
},
["Pre-mount BCT [DNT]"] = {
459980,
},
["[DNT] Ping Clone"] = {
459981,
},
["Kodo Tranquilizer"] = {
459983,
},
["Kill Credit: Shipment Searched"] = {
459984,
},
["Manipulation"] = {
459985,
1262062,
},
["Surging Swarm"] = {
459986,
},
["Devilsaur Tranquilizer"] = {
459991,
},
["Hot Wheels"] = {
459994,
459995,
459997,
459999,
460014,
460021,
460022,
466368,
466373,
1217853,
1217855,
1217858,
1217936,
1217939,
1217940,
},
["Bilge Rat Banner"] = {
459996,
},
["[DNT]Snail Drogbar 1"] = {
460000,
},
["[DNT] Boss Above Ground"] = {
460007,
},
["[DNT] Summon Skitterling 01"] = {
460009,
},
["[DNT] Summon Skitterling 02"] = {
460010,
},
["[DNT] Summon Skitterling 03"] = {
460011,
},
["[DNT]Snail Drogbar 2"] = {
460012,
},
["G-99 Breakneck"] = {
460013,
1215279,
1215281,
1218373,
1218376,
1225618,
},
["[DNT] Clone Cleanup"] = {
460015,
},
["[DNT] Summon Nerubian 01"] = {
460016,
},
["[DNT] Summon Nerubian 02"] = {
460017,
},
["Costume Change: Kobyss"] = {
460019,
},
["Brace"] = {
460020,
1281377,
},
["Roiling Bile"] = {
460023,
},
["Costume Change: Earthen Hero"] = {
460025,
},
["Costume Change: Skardyn"] = {
460029,
},
["Celebratory FX [DNT]"] = {
460030,
},
["(DNT) Kalecgos Arrives"] = {
460032,
},
["Beetle Swarm"] = {
460034,
460047,
460048,
460050,
},
["Inquire About Job Satisfaction"] = {
460037,
460042,
},
["Shock Maintenance"] = {
460044,
460046,
460061,
460454,
460489,
469273,
469428,
1215374,
1215773,
1215791,
1215792,
},
["Phase Shift [DNT]"] = {
460052,
},
["Picking Up Pick"] = {
460054,
},
["[DNT] Pickaxe Interact"] = {
460055,
460078,
},
["Claw Bash"] = {
460057,
},
["[DNT] Buried Object"] = {
460062,
460067,
460068,
460069,
460071,
},
["Aerial Onslaught"] = {
460063,
460065,
},
["[DNT] Torch Activation"] = {
460066,
},
["Doom Storm"] = {
460075,
460193,
462394,
462450,
462463,
462464,
463051,
472449,
472450,
472452,
472454,
},
["Slot Mining"] = {
460077,
1224373,
},
["AMP Test Spell 3 [DNT]"] = {
460079,
},
["Mining Slots"] = {
460080,
},
["Unbound Legend's Pennant"] = {
460082,
},
["Unbound Strategist's Pennant"] = {
460083,
},
["Real Thing"] = {
460088,
460117,
},
["[DNT] AOE Snap"] = {
460089,
},
["[DNT] AOE Snapping"] = {
460090,
},
["Checking Leaderboard"] = {
460091,
},
["[DNT] Check Leaderboard"] = {
460093,
},
["For Da Horde"] = {
460095,
},
["Kill Anything Dat Squirms!"] = {
460096,
},
["Vol'jin Costume"] = {
460097,
},
["[DNT] Ride Boat"] = {
460098,
},
["[DNT] Detective Transition"] = {
460101,
},
["Earth Slam"] = {
460102,
},
["Burn Poster"] = {
460104,
},
["Tusks of Mannoroth"] = {
460105,
},
["Lok'tar Ogar!"] = {
460113,
460713,
},
["What Magic Is This?"] = {
460114,
},
["Be Gone"] = {
460115,
},
["Tune-Up"] = {
460116,
465953,
},
["Crafting Order - Kill Credit"] = {
460118,
},
["[DNT] Debt Marker Collected"] = {
460121,
},
["Carry Canister"] = {
460125,
468668,
469892,
},
["Give Debt Marker"] = {
460131,
},
["Explosive Treasure"] = {
460132,
},
["Give Back Debt Markers"] = {
460137,
460139,
460141,
1221439,
1221440,
},
["Crawler Mine Swarm"] = {
460138,
},
["Khadgar Costume"] = {
460147,
},
["Together, We Fight!"] = {
460148,
},
["Stop That"] = {
460149,
},
["Genn Greymane Costume"] = {
460151,
},
["This One's Mine!"] = {
460154,
},
["You Cannot Hide From Me!"] = {
460155,
},
["Jumpstart"] = {
460156,
460158,
462314,
469974,
1213591,
},
["E.M.P. Mortar"] = {
460159,
460163,
460165,
460178,
},
["Foul Exhaust"] = {
460164,
469993,
},
["Gallywix Costume"] = {
460166,
},
["Let That Be A Lesson To Ya!"] = {
460167,
},
["I Own This Town"] = {
460168,
},
["Say Hello To My Little Friend!"] = {
460169,
},
["Pay-Line"] = {
460181,
460418,
460424,
460427,
460619,
460620,
460621,
460635,
460638,
460660,
460672,
460674,
460779,
467942,
469982,
471407,
471408,
471411,
471414,
471415,
1215351,
1215352,
1215353,
},
["Play Scene [MMC]"] = {
460192,
},
["Prehistoric Comet"] = {
460196,
460202,
460204,
460206,
460224,
460225,
460226,
460227,
},
["[DNT] Time Dissolve In"] = {
460197,
},
["[DNT]Priory Entrance Conversation"] = {
460207,
},
["[DNT]Priory Entrance Conversation B"] = {
460208,
},
["[DNT]Priory Entrance Conversation C"] = {
460209,
460210,
},
["[DNT]Priory Dailcry LTs Defeated"] = {
460211,
},
["[DNT]Priory Dailcry Defeated"] = {
460212,
},
["Shadowgate"] = {
460213,
460366,
460367,
460368,
460369,
460370,
460377,
461496,
461779,
462305,
462489,
},
["[DNT]Priory Braunpyke Defeated"] = {
460214,
},
["[DNT]Priory Braunpyke Defeated B"] = {
460215,
},
["[DNT]Priory Braunpyke Resurrected"] = {
460216,
},
["[DNT]Priory Murrpray Defeated"] = {
460217,
},
["Shadowy Distortion"] = {
460218,
},
["[DNT]Priory Murrpray Defeated B"] = {
460219,
},
["Important NPC [DNT]"] = {
460231,
},
["Washed Ashore"] = {
460233,
460236,
},
["[DNT] Summon Pit Crew"] = {
460237,
460238,
473643,
},
["Light Waxling"] = {
460239,
},
["[DNT] Noggenfogger's Recommendation"] = {
460242,
460243,
468883,
},
["[DNT] Bungee Jump Summon"] = {
460244,
460274,
460384,
460441,
},
["[DNT] Bungee Jump Ride"] = {
460245,
},
["[DNT] Create Recommendation"] = {
460246,
},
["Fog Veil"] = {
460250,
},
["Gritstorm"] = {
460251,
},
["<DNT> Invisible then Fade In [Earth]"] = {
460252,
},
["[DNT] Gain Review Cards"] = {
460253,
},
["Request Diner Review Cards"] = {
460255,
},
["[DNT] Bungee Jump Beam"] = {
460256,
460270,
},
["[DNT] Create Diner Card"] = {
460257,
460260,
},
["Retrieve Diner Cards"] = {
460259,
},
["Mote of Unrelenting Rage"] = {
460261,
460263,
460272,
},
["[DNT] fog field visual"] = {
460264,
},
["<DNT> Invisible - Teleport FX on cast then Fade In [Earth]"] = {
460268,
},
["Teleporting to Silithus"] = {
460271,
},
["Rising Dragon Sweep"] = {
460276,
460280,
},
["[DNT] Aemyra Gossip Reply"] = {
460279,
460284,
460292,
460293,
460294,
460295,
460296,
460297,
460299,
460300,
460301,
460302,
},
["[DNT] Stealth field Progress"] = {
460283,
},
["Delver's Bounty"] = {
460285,
460823,
460824,
460825,
460826,
460829,
460830,
460831,
473218,
1246363,
},
["[DNT] Stealth field Activation"] = {
460287,
},
["[DNT] 11.0 Z1 - Max Level - Fight Circle Chosen - Kor (RPS)"] = {
460307,
},
["Ousting Fragments"] = {
460308,
460311,
460315,
},
["Looted Priceless Pumpkin (DNT)"] = {
460309,
},
["[DNT] Ride Abandoned Minecart"] = {
460317,
},
["[DNT] Activate Dummy Scanner"] = {
460318,
},
["[DNT] Deactivate Dummy Scanner"] = {
460319,
},
["[DNT] Despawn Bungee Target Summon"] = {
460326,
},
["Ride Vehicle - Seat 2 - Dark Iron from Above"] = {
460333,
},
["[DNT] Orweyna Bat Form Transform"] = {
460334,
1234234,
1234240,
},
["Ride Vehicle - Seat 3 - Dark Iron from Above [DNT]"] = {
460336,
},
["Pick Vehicle Seat Checking Creator [DNT]"] = {
460337,
},
["Toxic Effusion"] = {
460347,
460348,
460349,
460350,
},
["Mote of Overwrought Paranoia"] = {
460356,
460357,
463502,
},
["Void Degeneration"] = {
460358,
460359,
},
["Skittering Leap Avoidance"] = {
460361,
},
["Dimensional Bounds"] = {
460378,
},
["Summon Orweyna"] = {
460397,
460398,
1264634,
},
["Varian Wrynn Costume"] = {
460404,
},
["[DNT] Bungee Jump Cooldown"] = {
460405,
},
["Volatile Sparks"] = {
460409,
460420,
},
["The Game Has Changed"] = {
460410,
},
["Back Where You Came From!"] = {
460411,
},
["[DNT] Interrogation Aura"] = {
460412,
},
["[DNT] In cave Entrance"] = {
460414,
},
["[DNT] Abandon Bungee and Jump"] = {
460419,
},
["(DNT) Complete Objectives, Clear Props"] = {
460421,
},
["Binding Webs Edge"] = {
460425,
},
["[DNT] Beledar's Influence"] = {
460428,
},
["Machine Oil"] = {
460429,
},
["Dissolve (DNT)"] = {
460434,
},
["[DNT] Found Scrapes"] = {
460437,
},
["High Roller!"] = {
460444,
},
["[DNT] Red Exclamation"] = {
460451,
},
["Activate B.I.R.D."] = {
460463,
},
["Deactivate B.I.R.D."] = {
460467,
},
["Hand of Provocation"] = {
460468,
463161,
463164,
},
["The Big Hit"] = {
460472,
},
["Shocking Field"] = {
460474,
460576,
461008,
461021,
471745,
471746,
1216655,
},
["(DNT) Complete Objectives, Clear Props 2"] = {
460479,
},
["(DNT) Complete Objectives, Clear Props 3"] = {
460483,
},
["Toss Ingredients"] = {
460484,
460832,
460834,
1214692,
1214701,
},
["(DNT) Ingredients Credit"] = {
460488,
1214710,
},
["E.N.H.A.N.C.E."] = {
460491,
},
["Weapon Safety Compliance Scan"] = {
460493,
},
["Uploadin' the Datas"] = {
460495,
},
["System Integrity Metric"] = {
460497,
},
["De-Energize [DNT]"] = {
460498,
460919,
},
["Bucket Armor"] = {
460518,
460519,
},
["Camouflaging Bucket"] = {
460520,
},
["Blackhand Costume"] = {
460524,
},
["Thieving Strike"] = {
460525,
},
["The Furnace Will Consume You!"] = {
460526,
},
["[DNT] Maintenance"] = {
460528,
460617,
1304336,
},
["That's All You Can Muster?"] = {
460530,
},
["Harnessed Starlight"] = {
460531,
},
["Burn - You Will All BURN!"] = {
460532,
},
["Depleted Starlight"] = {
460536,
},
["Gul'dan Costume"] = {
460538,
},
["Rid Me Of These Pests!"] = {
460539,
},
["Costume Change: Nerubian"] = {
460540,
},
["Costume Change: Machine Speaker"] = {
460541,
},
["Let The Endgame Begin!"] = {
460542,
},
["Illegal Polish"] = {
460544,
},
["Velen Costume"] = {
460546,
},
["Carrying Spanner"] = {
460547,
},
["All Unite Under The Light"] = {
460548,
},
["Show Yourselves!"] = {
460549,
},
["Durotan Costume"] = {
460552,
},
["[DNT] RP Chat Bubble on Turalyon"] = {
460554,
},
["Reckless Brother!"] = {
460559,
},
["Kael'thas Costume"] = {
460563,
},
["This Was Child's Play"] = {
460564,
},
["Merely A Setback"] = {
460565,
},
["Arthas Costume"] = {
460570,
},
["Triple-Strength Cinderbrew"] = {
460571,
460579,
460606,
},
["Frostmourne Hungers..."] = {
460572,
},
["How Long Can You Fight It?"] = {
460573,
},
["Hope Wanes..."] = {
460574,
},
["Hardened Battlelynx"] = {
460575,
},
["Tirion Costume"] = {
460578,
},
["You Must Become... The Ashbringer..."] = {
460580,
},
["Help... Me..."] = {
460581,
},
["Felonious Fungus"] = {
460584,
},
["Professor Putricide Costume"] = {
460586,
},
["Great News, Everyone!"] = {
460588,
},
["That Was Unexpected!"] = {
460589,
},
["Mechanical Breakdown"] = {
460603,
},
["Unattended Contraband"] = {
460604,
},
["[DNT] Cosmetic - Drink In Chair"] = {
460611,
},
["Garrosh Hellscream Costume"] = {
460626,
},
["I Cannot Be Defeated"] = {
460627,
},
["I Am Your Death"] = {
460628,
},
["[DNT] Kill Tracker Visual"] = {
460634,
},
["Chen Stormstout Costume"] = {
460644,
},
["Children! Behave Yourselves!"] = {
460645,
},
["Oh. Are We There Already?"] = {
460646,
},
["Let's Roll!"] = {
460647,
},
["Teleport to Station [DNT]"] = {
460650,
},
["Captain Lancekat"] = {
460655,
460678,
460679,
465886,
465894,
},
["[DNT] Cosmetic Aura"] = {
460662,
460667,
460924,
460929,
467781,
467853,
467858,
1224651,
1224652,
1224686,
1227651,
1263896,
1270401,
1270410,
1270415,
1270417,
1270433,
1275628,
1275629,
1277253,
1277254,
1287457,
1301086,
},
["Chillburst Toss"] = {
460668,
1214847,
1223814,
1239307,
},
["Big Bada BOOM!"] = {
460669,
460781,
460854,
460867,
472664,
473524,
473526,
1221452,
1221454,
},
["Lightning Strike Ground Current"] = {
460670,
},
["Torn From Reality"] = {
460675,
},
["For The Alliance!"] = {
460680,
},
["You Need To Stop"] = {
460681,
},
["Anduin Wrynn Costume"] = {
460682,
},
["Summon Caretaker"] = {
460689,
},
["HELP!"] = {
460691,
},
["This Is The Price You Pay!"] = {
460695,
},
["Cosmic Simulacrum Ping"] = {
460696,
},
["RETREAT!"] = {
460701,
},
["Cosmic Simulacrum Ping (Movement)"] = {
460702,
},
["This Is Too Far!"] = {
460704,
},
["Baine Bloodhoof Costume"] = {
460705,
},
["Ebonhorn Costume"] = {
460706,
},
["[DNT] Cover Summon Caretaker"] = {
460707,
},
["We Should Really Keep Moving"] = {
460708,
},
["Together, We Will Banish Your Darkness!"] = {
460709,
},
["Saurfang Costume"] = {
460710,
},
["We Are The True Might Of Kalimdor"] = {
460711,
},
["I'm Too Old For This Nonsense"] = {
460712,
},
["Tyrande Costume"] = {
460714,
},
["Our Foes Will Know Our Fury"] = {
460715,
},
["Elune-adore"] = {
460716,
},
["We Will Kill Them All"] = {
460717,
},
["Magni Costume"] = {
460718,
},
["Send Event, trigger spell with delay [DNT]"] = {
460719,
460721,
},
["I'm Gonna Be Needin' Me Hammer"] = {
460722,
},
["That Doesnae Sound Good..."] = {
460723,
},
["Fight For Azeroth"] = {
460729,
},
["What News?"] = {
460730,
},
["Bolvar Costume"] = {
460731,
},
["Summon Stonebound"] = {
460732,
},
["[DNT] Cover Summon Stonebound"] = {
460733,
},
["Summon Depths Worker"] = {
460734,
},
["[DNT] Cover Summon Deeps Worker"] = {
460735,
},
["Summon Peacekeeper"] = {
460736,
},
["[DNT] Cover Summon Peacekeeper"] = {
460737,
},
["Summon Artisan"] = {
460738,
},
["[DNT] Cover Summon Artisan"] = {
460739,
},
["Summon Stormrider"] = {
460740,
},
["[DNT] Cover Summon Stormrider"] = {
460741,
},
["Summon Machine Speaker"] = {
460743,
},
["[DNT] Cover Summon Machine Speaker"] = {
460744,
},
["Summon Archivist"] = {
460745,
},
["[DNT] Cover Summon Archivist"] = {
460746,
},
["Summon Freysworn"] = {
460747,
},
["[DNT] Cover Summon Freysworn"] = {
460748,
},
["[DNT] Candle King Ambushes Player at Dungeon - Cancel"] = {
460775,
},
["[DNT] Summon Enzo"] = {
460777,
},
["[DNT] Maintain Summon: Enzo"] = {
460778,
},
["[DNT] Biker Wall Aura"] = {
460780,
},
["[DNT] Player Out of Bounds"] = {
460785,
},
["[DNT] Hologram On"] = {
460786,
1303003,
},
["Deflagration"] = {
460787,
460812,
460814,
461994,
},
["[DNT] Delayed Torch Activation"] = {
460792,
},
["Hologram Emitter"] = {
460796,
},
["Camera Shake - Small, subtler"] = {
460797,
},
["Theater Troupe: CANCEL FALLBACK TIMER Aura [DNT]"] = {
460801,
},
["Update Zone Auras [DNT]"] = {
460810,
},
["[DNT] Skip Level Up Campaign"] = {
460816,
},
["Orweyna's Mark"] = {
460817,
},
["Uncovered Bounty"] = {
460818,
},
["[DNT] Cosmetic Aura - Blood Smash"] = {
460828,
460833,
},
["Cosmetic Wind"] = {
460841,
},
["[DNT] Skip Level Up Campaign + Launch Bread Crumb"] = {
460843,
},
["Cauldron Explosion (DNT)"] = {
460849,
},
["[DNT] Summon Sandworm"] = {
460853,
},
["[DNT] Rocket Shooter"] = {
460855,
1215472,
1215476,
},
["[DNT] Nerubian Cosmetic Aura"] = {
460857,
},
["Surveillance Target [DNT]"] = {
460861,
},
["Enhance Enable [DNT]"] = {
460870,
},
["Beach Trigger [DNT]"] = {
460874,
},
["Platform Trigger [DNT]"] = {
460875,
},
["Cave Trigger [DNT]"] = {
460876,
},
["[DNT] Match Minigame Visuals"] = {
460877,
},
["[DNT] Glow - All Classes"] = {
460882,
},
["[DNT] Heroes of Old Bronze Shader"] = {
460888,
},
["Superheated Coil"] = {
460891,
472938,
},
["Summon Fel Hunter (MA)"] = {
460897,
},
["Warband Bank Distance Inhibitor"] = {
460905,
465226,
},
["<DNT> On Task"] = {
460908,
},
["<DNT> Start Job"] = {
460911,
460915,
},
["Learn Warband Bank Distance Inhibitor (DNT)"] = {
460917,
465207,
},
["Unsteady Weaving"] = {
460920,
},
["<DNT> Cancel Task"] = {
460921,
},
["[DNT] Cosmetic Blood Pool"] = {
460934,
1304333,
},
["Talk to Lorewalker Cho"] = {
460935,
473765,
474136,
1215622,
},
["Exit Lorewalking"] = {
460937,
467538,
472432,
1271818,
1285819,
},
["[DNT] Data Bank"] = {
460943,
},
["Azerite Vein"] = {
460944,
},
["Mine Azerite"] = {
460945,
460946,
},
["[DNT] Data Brain"] = {
460947,
},
["[DNT] Check Paladins"] = {
460948,
},
["[DNT] Check Mages"] = {
460949,
},
["[DNT] Class Check Success"] = {
460950,
},
["[DNT] Check Warriors"] = {
460951,
},
["[DNT] Check Rogues"] = {
460952,
},
["[DNT] Check Hunters"] = {
460953,
},
["[DNT] Check Warlocks"] = {
460954,
},
["[DNT] Check Druids"] = {
460955,
},
["[DNT] Check Shamans"] = {
460956,
},
["[DNT] Check Priests"] = {
460957,
},
["[DNT] Boss Emote Passed Points 0 @ 300 yds"] = {
460958,
},
["[DNT] Spawn Warning"] = {
460959,
},
["Calibrate"] = {
460961,
},
["Flash!"] = {
460967,
460968,
},
["Examine Prototype"] = {
460969,
},
["Level-up Campaign Skip"] = {
460971,
},
["Shine"] = {
460972,
},
["Dark Lined Cuirass"] = {
460973,
460985,
},
["Theotar Costume"] = {
460978,
},
["Would You Care For A Spot Of Tea?"] = {
460979,
},
["How Rude!"] = {
460980,
},
["Denathrius Costume"] = {
460981,
},
["Ominous Laugh"] = {
460982,
},
["Well, What Have We Here?"] = {
460983,
},
["Clone Actionset"] = {
460986,
},
["(DNT) Water Elemental - Summon"] = {
460987,
},
["[DNT]Kill everything"] = {
460993,
},
["Jaina Summons Water Elemental [DNT]"] = {
460994,
},
["[DNT] Teleport to Zee-Zee Start Location"] = {
460995,
},
["Wrathion Costume"] = {
460996,
},
["Well Then. Let Us Get This Over With"] = {
460997,
},
["[DNT] Teleport + Fade to Black"] = {
460998,
468192,
468307,
},
["Ugh! I've Got Muck In My Boots. Disgusting!"] = {
460999,
},
["[DNT] Energy Override"] = {
461000,
},
["(DNT) Maintain Water Elemental"] = {
461001,
},
["Nozdormu Costume"] = {
461002,
},
["Another Time, Perhaps"] = {
461003,
},
["Time Is Of The Essence, Champion"] = {
461004,
},
["Kalecgos Costume"] = {
461007,
},
["Not Today!"] = {
461009,
},
["Fair Skies And Strong Winds"] = {
461010,
},
["Heated Hearthstone Hustle - On Accept"] = {
461011,
},
["Screen Effect - Abandon ZZ Vehicle and Return [DNT]"] = {
461012,
},
["Cosmetic - Reading - Upper Only [DNT]"] = {
461014,
},
["Dark Iron From Above - Abandon [DNT]"] = {
461015,
},
["Controlling the Water Elemental"] = {
461016,
},
["Story Node"] = {
461017,
},
["Empowered Frost Nova"] = {
461018,
},
["[DNT] Skip NO - Brann Response"] = {
461023,
},
["Bubble Geyser/Relic Hoarder"] = {
461024,
},
["[DNT] Skip YES - Brann Response"] = {
461025,
},
["(DNT) Summon Raging Gemsplitter"] = {
461026,
},
["Call Upon"] = {
461044,
},
["(DNT) Ping Elemental"] = {
461045,
},
["Spin To Win!"] = {
461060,
471720,
472102,
472180,
472181,
472182,
},
["Quiet Contemplation"] = {
461063,
},
["Operator Candle"] = {
461066,
},
["Fraud Detected!"] = {
461068,
464776,
},
["Lightning Swirl"] = {
461081,
461085,
},
["Reward: Shock and Flame"] = {
461083,
464772,
},
["Reward: Shock and Bomb"] = {
461091,
464801,
},
["Jaina Costume"] = {
461094,
},
["You Asked For It"] = {
461095,
},
["Bubble Geyser"] = {
461096,
},
["Reward: Coin and Shock"] = {
461101,
464809,
},
["Favor of the Old Gods"] = {
461112,
},
["The Swaying Span"] = {
461118,
461119,
467091,
},
["Lost Favor"] = {
461122,
},
["Cone of Webs - Silken Chain Weaver copy [DNT]"] = {
461136,
},
["Alleria's Void Portal [DNT]"] = {
461149,
},
["[DNT] Eye VFX"] = {
461157,
},
["[DNT] Eye Gouge"] = {
461159,
461160,
461161,
461162,
},
["[DNT] Lufsela speaks in unison"] = {
461169,
},
["(DNT) Kill Credit Repair Refiners"] = {
461171,
},
["Relic Hoarder"] = {
461175,
461182,
461184,
461186,
461204,
},
["Reward: Flame and Bomb"] = {
461176,
464804,
},
["Phase 2 Start Spell"] = {
461194,
},
["Phase 3 Start Spell"] = {
461195,
},
["Anub'arash Energize P2"] = {
461198,
},
["[DNT]11.0 Battle Pet Items and Unlock"] = {
461199,
},
["Skeinspinner Takazj Energize P2"] = {
461200,
},
["Skeinspinner Takazj Energize P3 First Loop"] = {
461201,
},
["Empowered Time Warp"] = {
461202,
},
["[DNT] Cancel Glow"] = {
461210,
},
["[DNT] Pre-Event Cosmetic Visuals"] = {
461211,
464093,
},
["Anub'arash Energize P3"] = {
461212,
},
["Skeinspinner Takazj Energize P3 Second Loop"] = {
461213,
},
["[TEMPLATE] UI Event Toast"] = {
461222,
},
["Light (DNT)"] = {
461234,
},
["Summon Emerge"] = {
461236,
},
["Vicious Spiderling Emerge"] = {
461238,
},
["Charged Missiles"] = {
461251,
1221926,
},
["(DNT) Kill Credit: Memento Placed"] = {
461255,
},
["Summon Boats (DNT)"] = {
461259,
},
["Consortium's Bauble"] = {
461260,
},
["Brainstorm"] = {
461261,
461531,
473304,
473307,
473309,
1214748,
1215423,
1215424,
1217227,
},
["Nether Flux"] = {
461264,
1233443,
1233452,
},
["Truth Prevails"] = {
461273,
461529,
461546,
},
["Low Power Aura [DNT]"] = {
461274,
},
["Explode [DNT]"] = {
461275,
473755,
},
["Teleport to Undermine [DNT]"] = {
461277,
},
["Carrying Towels [DNT]"] = {
461286,
1304326,
},
["Liberation"] = {
461287,
461471,
1242230,
1256761,
},
["Emote Kneel Proto Ram [DNT]"] = {
461296,
},
["Carrying Scrap"] = {
461310,
},
["Scrap Collector"] = {
461311,
},
["[DNT] Fighting"] = {
461319,
},
["[DNT] Scrap VFX"] = {
461320,
},
["Pickup Scrap"] = {
461321,
},
["Start Conversation: Khadgar and Jaina Summon Boats (DNT)"] = {
461331,
},
["(DNT) Kill Credit: Player Picked Items"] = {
461332,
},
["Torch of Pyrreth"] = {
461356,
},
["Ensemble: Eternal Nemesis Raiment"] = {
461365,
},
["Ensemble: Eternal Judgment Armor"] = {
461366,
},
["Ensemble: Eternal Bloodfang Armor"] = {
461367,
},
["Ensemble: Eternal Battlegear of Wrath"] = {
461369,
},
["Ensemble: Eternal Battlegear of the August Acolyte"] = {
461370,
},
["Ensemble: Earth-Warder's Eternal Armor"] = {
461371,
},
["Ensemble: Dragonstalker's Eternal Armor"] = {
461372,
},
["Ensemble: Eternal Ten Storms Armor"] = {
461374,
},
["Ensemble: Eternal Vestments of Transcendence"] = {
461375,
},
["Ensemble: Eternal Netherwind Regalia"] = {
461376,
},
["Ensemble: Eternal Stormrage Armor"] = {
461377,
},
["Ensemble: Netherstalker's Eternal Armor"] = {
461378,
},
["Ensemble: Pale Rider's Eternal Armor"] = {
461379,
},
["Apply Phase [DNT]"] = {
461380,
},
["Cosmic Simulacrum Ping (Damage)"] = {
461385,
},
["Reward: Flame and Coin"] = {
461389,
464806,
},
["Flame and Coin"] = {
461390,
},
["Stormwind"] = {
461393,
470994,
},
["Reward: Coin and Bomb"] = {
461395,
464810,
},
["[DNT][DNT] Sad Face Aura"] = {
461398,
},
["[DNT] UI Event Toast"] = {
461399,
461400,
461410,
461411,
461412,
461413,
461414,
461415,
461416,
1215264,
1215293,
1215294,
1215295,
1215296,
1215297,
1215298,
1215299,
1215300,
1215301,
1215302,
1215303,
},
["Collapsing Nova"] = {
461401,
},
["Campaign [DNT]"] = {
461417,
},
["[DNT] Bounty Rumor - Completion"] = {
461418,
},
["[DNT] Bounty Rumor - Accept"] = {
461419,
},
["[DNT] Espionage Rumor - Accept"] = {
461420,
},
["[DNT] Espionage Rumor - Completion"] = {
461421,
},
["[DNT] Disruption Rumor - Accept"] = {
461422,
},
["[DNT] Disruption Rumor - Completion"] = {
461423,
},
["Convoy Conversation Timer [DNT]"] = {
461427,
},
["Quest Convo Push [DNT]"] = {
461428,
},
["Stagshell Pheromones - Triggered [DNT]"] = {
461429,
},
["Flyer Pheromone - Triggered [DNT]"] = {
461430,
},
["Anti-Gallywix Pamphlet"] = {
461431,
},
["(DNT) Items Placed Kill Credit"] = {
461435,
},
["KC: Talk to Gnawbles"] = {
461436,
},
["Free Wax"] = {
461440,
},
["Debug Vehicle Power [DNT]"] = {
461441,
},
["Portal to Dornogal"] = {
461443,
},
["Create Pamphlet [DNT]"] = {
461445,
},
["Reading Pamphlet"] = {
461448,
466422,
},
["(DNT) Toss Spanner Credit"] = {
461449,
},
["(DNT) Toss Bolts Credit"] = {
461450,
},
["Ruby Chip"] = {
461451,
},
["(DNT) Carry Kaja Credit"] = {
461452,
},
["Resonant Orbs"] = {
461453,
},
["Speed Bonus [DNT]"] = {
461455,
},
["Energy Reconstitution"] = {
461457,
},
["Surging Heat"] = {
461460,
},
["Object Purchased"] = {
461462,
},
["Conditioned Kneel [DNT]"] = {
461468,
},
["Explosive Escape"] = {
461472,
461473,
},
["Rolling Rubbish"] = {
461479,
461536,
464733,
465344,
465434,
465621,
465622,
465623,
465624,
465625,
465742,
465744,
465745,
465746,
465840,
465842,
467736,
1217684,
1217686,
1218325,
1218326,
1218327,
},
["Nola's Prayer"] = {
461481,
},
["[DNT] Nola's Last Wish"] = {
461483,
},
["Cultivated Poisons"] = {
461487,
461492,
461501,
461504,
461507,
461950,
},
["Diminucap Spores"] = {
461488,
},
["Pick up Bomb"] = {
461494,
},
["Pick up Hand of Gob Beacon"] = {
461495,
},
["Pick up Tesla"] = {
461497,
},
["Rope Pull"] = {
461503,
},
["Flame [DNT]"] = {
461509,
},
["Mushroom Visual [DNT]"] = {
461514,
},
["Static Cloud"] = {
461515,
},
["Water Visual [DNT]"] = {
461527,
},
["Seen!"] = {
461539,
},
["Trash Pile"] = {
461545,
464850,
464859,
},
["Armament Removal"] = {
461547,
},
["[DNT] Entry Sound"] = {
461548,
},
["More Rubbish"] = {
461549,
},
["[DNT][DNT] Detect Sad Face Aura"] = {
461550,
},
["Blood Eruption"] = {
461553,
},
["Alexstrasza Costume"] = {
461556,
},
["Embrace Hope"] = {
461557,
},
["Do You Think I Have Big Mom Energy?"] = {
461558,
},
["Do You Not See?"] = {
461560,
},
["Sylvanas Costume"] = {
461561,
},
["Convenient"] = {
461562,
},
["We Will Bring The Alliance To Its Knees"] = {
461563,
},
["Alyx Zone [DNT]"] = {
461568,
},
["[DNT] Achievement Dummy"] = {
461573,
},
["Oozing Smash"] = {
461577,
461842,
461923,
461989,
},
["Ja'serah Starting Energy"] = {
461582,
},
["Nerubian Air Traffic Control"] = {
461583,
},
["Boon of the Earthborn"] = {
461584,
461589,
},
["Corpse Catcher Teleport [DNT]"] = {
461585,
},
["Corpse Catcher Trigger [DNT]"] = {
461586,
},
["Ah, My Loyal Hero"] = {
461592,
},
["I Always Hit My Mark"] = {
461593,
},
["Mix Noggenfogger Deluxe Convo [DNT]"] = {
461595,
},
["You Had Your Chance To Run"] = {
461597,
},
["I Know What Must Be Done"] = {
461599,
},
["Cataloger Complete"] = {
461603,
461609,
461610,
461611,
465617,
465618,
465619,
465620,
},
["Kill Credit - Basalteous"] = {
461612,
},
["Tough Battle"] = {
461639,
},
["Nature Healing"] = {
461703,
},
["(DNT) Summon Jazz Mokkitz"] = {
461732,
},
["[DNT] Despawn Enzo"] = {
461745,
},
["Gatling Wand"] = {
461757,
461759,
461774,
},
["R.P.G.G."] = {
461780,
461790,
461792,
461793,
1216038,
1216039,
1216040,
},
["Jump! (DNT)"] = {
461786,
},
["Deadly Reaction"] = {
461788,
},
["[DNT][DNT] Fear Face Aura"] = {
461794,
},
["[DNT][DNT] Mad Face Aura"] = {
461795,
},
["Glyph of Dread"] = {
461799,
461831,
461834,
461846,
},
["Shrunk!"] = {
461800,
463881,
466065,
1249009,
},
["[DNT][DNT] Detect Mad Face Aura"] = {
461802,
},
["[DNT][DNT] Detect Fear Face Aura"] = {
461803,
},
["[DNT][DNT] Need Item Aura"] = {
461804,
},
["[DNT][DNT] Detect Need Item Aura"] = {
461806,
},
["(DNT) Instakill T0"] = {
461811,
},
["Sending Signals"] = {
461816,
},
["Feed Noggenfogger Deluxe"] = {
461823,
},
["Web Bomb Checker"] = {
461832,
},
["(DNT) De-Summon QG Jazz"] = {
461835,
},
["[DNT] Whispers of Xal'atath"] = {
461837,
},
["Phase Stun"] = {
461838,
464121,
},
["Trigger Stun [DNT]"] = {
461840,
},
["Dreadbolt"] = {
461843,
461844,
},
["[DNT]Xal'atath Keystone Start"] = {
461847,
},
["Weekly Activity"] = {
461848,
1239744,
},
["Xal'atath's Betrayal"] = {
461852,
},
["Xal'atath's Bargain"] = {
461870,
},
["[DNT] Summon Ooze"] = {
461871,
},
["Seeping Transfusion"] = {
461876,
},
["Axe Strike"] = {
461882,
},
["Fire Bolt!"] = {
461883,
461912,
},
["Man Ballista"] = {
461887,
},
["Forging a Pact"] = {
461898,
},
["Credit Validation [DNT]"] = {
461901,
462651,
},
["Shadowing"] = {
461908,
},
["[DNT]Xal'atath Timer Failed"] = {
461909,
},
["Loaded"] = {
461911,
},
["Call for Caustic Bolt"] = {
461915,
},
["Xal'atath's Bargain: Ascendant"] = {
461916,
461918,
461930,
461935,
461936,
1272893,
},
["[DNT]Xal'Atath Dissolve In"] = {
461952,
461987,
},
["Call for Frostshard Bolt"] = {
461954,
},
["Call for Barbed Bolt"] = {
461955,
},
["Caustic Bolt"] = {
461963,
461964,
462002,
462024,
471178,
},
["[DNT] 11.0 Raid - Sound Squisher"] = {
461965,
471295,
},
["Accurately Costumed"] = {
461967,
},
["Cancel Fade Out + In (Until Canceled)"] = {
461969,
},
["[DNT]Xal'Atath Dissolve Out"] = {
461979,
461988,
},
["Warband Contract"] = {
461991,
},
["[DNT] Hardhead Mole Defeated Cosmetic"] = {
461995,
},
["[DNT][DNT] You've Got Mail Aura"] = {
461996,
},
["[DNT][DNT] Detect You've Got Mail Aura"] = {
461997,
},
["[DNT] Jetpack Flames"] = {
462000,
},
["Spark of Legacies"] = {
462005,
},
["Frostshard Bolt"] = {
462006,
462016,
462025,
471179,
},
["[DNT][DNT] Remove Mail Aura"] = {
462013,
},
["Barbed Bolt"] = {
462017,
462018,
462026,
471180,
},
["(DNT) Weaken Enemy Spell Override"] = {
462019,
},
["Azj-Kahet's Whisper"] = {
462028,
462029,
},
["Implosive Trap"] = {
462031,
462032,
462033,
},
["Dungeon"] = {
462046,
1242420,
},
["Cosmetic Zaps [DNT]"] = {
462047,
},
["Darktide Pebble"] = {
462051,
462060,
},
["Happy Rock"] = {
462052,
},
["Kill Credit: Queen Ansurek"] = {
462054,
},
["Sunspark Candle"] = {
462056,
462057,
},
["Bugburn Candle"] = {
462120,
462124,
},
["Bubbling Mycobloom Culture"] = {
462121,
},
["Petal Powder"] = {
462122,
},
["Smothered Light"] = {
462129,
},
["Kneel Channel"] = {
462133,
},
["Dragon Isles Scouting Map"] = {
462136,
},
["Dispatch (Coup de Grace)"] = {
462140,
462239,
462240,
},
["Lampyridae Lure"] = {
462145,
},
["Ebb of Energy"] = {
462147,
},
["Hone the Movement"] = {
462152,
},
["Use Healthstone"] = {
462156,
},
["Grant Healthstone [DNT]"] = {
462157,
},
["Terrible Visage"] = {
462158,
462159,
},
["Mucky Rock"] = {
462169,
},
["Summon Ordained"] = {
462170,
},
["[DNT] Cover Summon Ordained"] = {
462171,
},
["Best Friend"] = {
462172,
462173,
},
["Food and Drink"] = {
462177,
},
["Hearty Sushi Special"] = {
462211,
},
["Hearty Feast of the Divine Day"] = {
462212,
},
["Hearty Feast of the Midnight Masquerade"] = {
462213,
},
["Blazing Shadowflame"] = {
462216,
462219,
462220,
},
["[DNT][DNT] Happy Face Aura"] = {
462217,
},
["[DNT][DNT] Detect Happy Face Aura"] = {
462218,
},
["Corrosive Spittle"] = {
462231,
462232,
462233,
1240565,
1240566,
1240567,
},
["Eviscerate (Coup de Grace)"] = {
462241,
462242,
462243,
462244,
462247,
462248,
},
["Blood Discharge"] = {
462267,
463897,
464604,
464605,
464610,
464612,
464615,
464616,
},
["Carrying Caustic Bolt"] = {
462269,
},
["Carrying Frostshard Bolt"] = {
462270,
},
["Carrying Barbed Bolt"] = {
462271,
},
["[DNT] Gun"] = {
462284,
},
["Corpse Phase Viewer Aura [DNT]"] = {
462288,
},
["Corpse Phase Enabler Aura [DNT]"] = {
462290,
},
["[DNT][DNT] Needs Information Aura"] = {
462291,
},
["[DNT][DNT] Detect Needs Information Aura"] = {
462292,
},
["Trigger Phase Trap"] = {
462296,
462297,
462298,
462304,
464217,
464221,
},
["Kalecgos' Mirror Images"] = {
462300,
},
["[DNT]Place Retainer - Dog"] = {
462301,
},
["[DNT][DNT] 95.0 - Housing - Summon Dog Aura (RPS)"] = {
462303,
},
["The Unseeming"] = {
462306,
},
["Scrying for Survivors"] = {
462313,
},
["Arachnophobia Confirmation [DNT]"] = {
462315,
},
["Igneous Crystallization"] = {
462320,
462326,
462328,
462329,
462330,
},
["Seeping"] = {
462327,
462332,
468485,
},
["Small Ebb"] = {
462336,
},
["Small Flow"] = {
462338,
},
["[DNT] Finale Client Scene - will watch cutscene kill credit"] = {
462339,
},
["Cyrce's Circlet"] = {
462342,
468666,
1215495,
1281243,
},
["Ambush! (DNT)"] = {
462343,
},
["Living Magma"] = {
462346,
462348,
469762,
469764,
},
["Bomb-and-Chain"] = {
462347,
462436,
462437,
462451,
},
["Grant Crystalforged Cauldron"] = {
462350,
},
["Roiling Magma"] = {
462351,
462352,
},
["Elemental Resistance"] = {
462368,
462568,
},
["Phase Trap"] = {
462382,
1246577,
1246724,
},
["Nerub-ar Finery Catchup"] = {
462389,
462390,
},
["[DNT] Kill Credit - Progress Bar"] = {
462406,
464959,
465103,
465257,
},
["Potion of Comprehend Rats"] = {
462407,
},
["Ancient Runes"] = {
462413,
462414,
462417,
},
["[DNT] Thoughtful Pursuits - Give Crystal Ocular Lenses"] = {
462420,
},
["[DNT]Q01 Proxy Convo"] = {
462421,
},
["[DNT]Q01 Accept Convo & Event Push"] = {
462427,
},
["[DNT] Gain Renown Rank"] = {
462431,
},
["Seahorn Credit [DNT]"] = {
462432,
462433,
},
["First Ascendant"] = {
462440,
},
["Bilge Rat Supply Chest"] = {
462442,
},
["Preeminence"] = {
462443,
},
["[DNT] Cancel Prismatic Codex"] = {
462444,
},
["[DNT] Thoughtful Pursuits - Give Thought Calculating Apparatus"] = {
462446,
},
["[DNT]Despawn self"] = {
462447,
},
["[DNT] Thoughtful Pursuits - Give Downy Helmet Liner"] = {
462448,
},
["RestartQuest [DNT]"] = {
462452,
},
["Reactive Warding"] = {
462454,
462477,
462479,
},
["[DNT] Earthen Metal Bar Cosmetic Aura"] = {
462456,
},
["[DNT]Q04 Copters Destroyed"] = {
462458,
},
["Entrepreneur Inc."] = {
462465,
464720,
},
["[DNT] General - Level 5 Unlock"] = {
462466,
},
["[DNT] General - Level 6 Unlock"] = {
462468,
},
["[DNT] General - Level 7 Unlock"] = {
462470,
},
["[DNT] General - Level 8 Unlock"] = {
462471,
},
["[DNT] Vizier - Level 5 Unlock"] = {
462473,
},
["[DNT] Vizier - Level 6 Unlock"] = {
462474,
},
["[DNT] Vizier - Level 7 Unlock"] = {
462475,
},
["[DNT] Vizier - Level 8 Unlock"] = {
462476,
},
["Benatauk Zone [DNT]"] = {
462483,
},
["Nerubian Flyers Scene Static (DNT)"] = {
462487,
},
["[DNT] Weaver - Level 5 Unlock"] = {
462490,
},
["[DNT] Weaver - Level 6 Unlock"] = {
462491,
},
["[DNT] Weaver - Level 7 Unlock"] = {
462492,
},
["[DNT] Weaver - Level 8 Unlock"] = {
462493,
},
["[DNT] Ready to Interact"] = {
462496,
},
["Ruby Gift"] = {
462499,
},
["Imbued Iron Energy"] = {
462500,
},
["[DNT] Summon Inventor"] = {
462502,
},
["[DNT] Maintain Summon Inventor"] = {
462503,
},
["[DNT] Cancel Summon Inventor"] = {
462507,
},
["Dark Prayer"] = {
462508,
462510,
462511,
462640,
462663,
464291,
472235,
},
["[DNT][DNT] Hearts"] = {
462512,
},
["Howl of the Pack"] = {
462515,
},
["Cancel Rats Transform [DNT]"] = {
462524,
},
["Roaring War-Queen's Citrine"] = {
462526,
462964,
469397,
},
["Seabed Leviathan's Citrine"] = {
462527,
462963,
468990,
},
["Legendary Skipper's Citrine"] = {
462528,
462962,
},
["Mariner's Hallowed Citrine"] = {
462530,
462960,
},
["Old Salt's Bardic Citrine"] = {
462531,
462959,
},
["Storm Sewer's Citrine"] = {
462532,
462958,
468422,
},
["Windsinger's Runed Citrine"] = {
462534,
465963,
},
["Fathomdweller's Runed Citrine"] = {
462535,
465962,
},
["Stormbringer's Runed Citrine"] = {
462536,
465961,
},
["Undersea Overseer's Citrine"] = {
462538,
462953,
},
["Squall Sailor's Citrine"] = {
462539,
462952,
},
["Thunderlord's Crackling Citrine"] = {
462540,
462951,
},
["Cosmic Rupture"] = {
462541,
462552,
462554,
462558,
462562,
462578,
462579,
},
["No Combat Despawn"] = {
462544,
},
["[DNT] Can Start Q05 Conversation"] = {
462550,
},
["Caustic Bolts"] = {
462551,
},
["[DNT] Start Q05 Conversation"] = {
462557,
},
["11.1 - LS03 - Ping Humphrey for Rat Transform Conv [DNT]"] = {
462559,
},
["Cosmic Fallout"] = {
462564,
462566,
462567,
},
["[DNT] High Hollows NPC Convo Proximity"] = {
462571,
},
["Portal to Twilight Highlands"] = {
462573,
},
["11.1 - LS03 - Ping Alley Rat for Gossip Response [DNT]"] = {
462574,
},
["[DNT]Q06 Proxy Convo"] = {
462575,
},
["Arachnophile Spectacles"] = {
462576,
},
["White Water"] = {
462587,
},
["Mod Scale 80%"] = {
462591,
},
["Mod Scale 60%"] = {
462592,
},
["Pre-Expert Goldmine"] = {
462595,
},
["[DNT] In RP Combat"] = {
462597,
},
["Breakable WA2HIdle"] = {
462601,
},
["Mod Scale 20%"] = {
462602,
},
["[DNT] Arena Leash Trigger"] = {
462604,
},
["11.1 - LS03 - Ping Objective Rat for Quest Complete [DNT]"] = {
462606,
},
["Barbed Bolts"] = {
462607,
},
["Frostshard Bolts"] = {
462608,
},
["[DNT] Generic Dummy: Show Quest Item in Quest Frame"] = {
462610,
471084,
},
["Here Fishy!"] = {
462612,
},
["Can Load Ballista"] = {
462613,
},
["Signal Flare Cosmetic"] = {
462616,
},
["Swooning"] = {
462617,
},
["Portal to Silvermoon"] = {
462618,
1234255,
1258128,
1262778,
1278017,
1286187,
},
["Break Outttt!"] = {
462624,
},
["Reaching Into the Portal"] = {
462625,
462731,
},
["Reduce Size - Cosmetic - Kevin Is Hungry"] = {
462626,
},
["RP Chat Bubble on Moira (MMD)"] = {
462629,
},
["Hot Dog On a Stick"] = {
462641,
},
["Enveloped in Darkness"] = {
462642,
462646,
463441,
463443,
},
["[DNT] Arena Leash Cosmetics"] = {
462645,
},
["[DNT] Dummy Cosmetic Aura (KGR)"] = {
462648,
471261,
},
["Voidbinding"] = {
462661,
},
["[DNT]Shield"] = {
462662,
1279221,
},
["[DNT]Despawn Explosion"] = {
462669,
},
["Xal'atath's Bargain: Voidbound"] = {
462670,
462671,
462828,
463409,
463410,
1263417,
1263419,
1263422,
1272895,
},
["Wax Grab"] = {
462672,
462676,
},
["Aqua Beam [DNT]"] = {
462680,
},
["Crystal of Oblivion"] = {
462681,
463693,
463703,
463770,
464002,
465532,
474316,
474324,
},
["Hitting Up Lil Wick"] = {
462682,
462683,
},
["Disoriented (DNT)"] = {
462688,
},
["Spontaneous Explosion"] = {
462690,
462706,
},
["Commune With Azeroth"] = {
462694,
462702,
463302,
},
["[DNT] Applying Honey Salve - Sound"] = {
462703,
},
["Lil Wick Out"] = {
462705,
},
["Rich Wax Vein"] = {
462732,
462738,
462749,
462751,
},
["Lil Wick"] = {
462733,
},
["Blood-Infused Strikes"] = {
462735,
},
["Black Blood Wound"] = {
462737,
},
["(DNT) Complete Objectives, Clear Portals"] = {
462740,
},
["Thunderstrike Ward"] = {
462742,
462757,
462760,
},
["Skardyn Swarm"] = {
462743,
},
["Alice Grillspark Name [DNT]"] = {
462745,
},
["Frequency Fury"] = {
462747,
},
["Stone and Rock"] = {
462756,
462809,
462924,
},
["Encasing Cold"] = {
462762,
1258862,
},
["Arctic Snowstorm"] = {
462764,
462765,
462767,
},
["RP Chat Bubble on Moira (MMC)"] = {
462766,
},
["Trial of Burning Light"] = {
462768,
462783,
},
["RP Chat Bubble on Magni (MDH)"] = {
462769,
},
["Surveying Beam"] = {
462770,
462771,
462776,
},
["Malfunctioning Defense Turret"] = {
462772,
462782,
462786,
462794,
462795,
},
["Note Read Credit"] = {
462773,
},
["Reading..."] = {
462774,
},
["Targeting Trigger (DNT)"] = {
462775,
462777,
462789,
1232063,
},
["Ascending Air"] = {
462791,
},
["Enhanced Imbues"] = {
462796,
},
["Send Event (DNT)"] = {
462798,
1236997,
1240346,
},
["Dispel Polymorph"] = {
462801,
},
["Create Kaja Can [DNT]"] = {
462805,
},
["Vizier's Supremacy"] = {
462806,
},
["Weaver's Prodigy"] = {
462810,
},
["[DNT] Quiet Suicide"] = {
462812,
1232041,
},
["[DNT] Player Detection"] = {
462819,
1217757,
},
["General's Bulwark"] = {
462821,
462823,
},
["Cracked Carapace"] = {
462822,
1279516,
1280275,
},
["Breakable WAGuardStand 02"] = {
462825,
},
["0.x.x - Quest - Template - Uproot Interact (Copy Me) [DNT]"] = {
462829,
},
["Firelord's Shield"] = {
462836,
},
["Cosmetic - WABound02 (With Shackles) Breakable"] = {
462837,
},
["Fusion of Elements"] = {
462840,
},
["Broodmother's Barrier"] = {
462842,
},
["Lich King's Bulwark"] = {
462849,
},
["Skyfury"] = {
462854,
465660,
465661,
},
["Pot Shot"] = {
462859,
},
["Elemental Unity"] = {
462866,
},
["Everlasting Elements"] = {
462867,
},
["Queen's Coffers"] = {
462874,
},
["Abandon Titan Contaiment [DNT]"] = {
462876,
},
["Summon Handsome Crog"] = {
462878,
},
["Handsome Crog"] = {
462880,
},
["Arcane Entanglement"] = {
462884,
},
["Cemetery Override (DNT)"] = {
462886,
},
["[DNT] Arcane Dome"] = {
462888,
1273122,
},
["[DNT] Idol Active But Mounted"] = {
462889,
},
["Create Garrison: Artifact, Alliance"] = {
462919,
},
["Create Garrison: Artifact, Horde"] = {
462920,
},
["[DNT] Medpack"] = {
462930,
},
["Throw Medpack"] = {
462931,
},
["Aracnoshape"] = {
462934,
},
["Routine Maintenance"] = {
462936,
462938,
},
["Gizmo the Pure"] = {
462942,
},
["[DNT] Area Triggers"] = {
462945,
1267071,
},
["[DNT] Run Detection"] = {
462946,
},
["Spawn of Bael'Gar"] = {
462966,
462967,
},
["Molten Heart"] = {
462968,
463115,
463130,
463149,
},
["Giant Strike"] = {
462974,
466824,
},
["Lesser Primal Storm Elemental"] = {
462990,
},
["Lesser Primal Fire Elemental"] = {
462991,
},
["Lesser Fire Elemental"] = {
462992,
},
["Lesser Storm Elemental"] = {
462993,
},
["Black Blood Infusion"] = {
462998,
},
["Waxy Motherload"] = {
463015,
463016,
463017,
463018,
463019,
463020,
463023,
},
["Already Got Normal Reward"] = {
463021,
},
["Gigantic Grrloc"] = {
463025,
},
["Kill Credit to Party [DNT]"] = {
463046,
},
["Kill Credit to Self [DNT]"] = {
463047,
},
["Bellowing Slam"] = {
463052,
},
["Steelshard Grenade"] = {
463055,
},
["Bloodthirsty Cackle"] = {
463058,
463061,
464996,
},
["Entropic Empowerment"] = {
463062,
},
["Loyal"] = {
463070,
},
["[DNT] You've done it now"] = {
463072,
},
["Worldsoul Motes"] = {
463076,
463089,
},
["Parrlok"] = {
463079,
},
["Earthshaking Charge"] = {
463081,
463084,
463088,
463093,
463094,
463099,
},
["[DNT] Form Bounds Trigger"] = {
463091,
},
["[DNT] Applying Elemental Salve - Sound"] = {
463097,
},
["[DNT] Find Friend"] = {
463106,
463107,
},
["Cast Queue: Relic of Uldum"] = {
463114,
},
["Disentangling"] = {
463125,
},
["Coldflame Tempest"] = {
463133,
},
["Meadery Transition [DNT]"] = {
463147,
},
["Gummi"] = {
463148,
},
["Cast Queue: Brann's Epic Egg"] = {
463151,
},
["Snapping Leash"] = {
463153,
},
["Kaheti Excavation"] = {
463166,
},
["Buoyed"] = {
463167,
1217135,
},
["EZ-Thro Dynamite III"] = {
463169,
469796,
},
["Windy Vortex"] = {
463170,
},
["Mana Bomb Channel - Scroll  (DNT)"] = {
463172,
},
["[DNT] Artifact Fragments Found"] = {
463174,
},
["Stag Flip"] = {
463176,
},
["(DNT) Mana Bomb Puzzle Solved"] = {
463180,
},
["Fiery Ricochet"] = {
463182,
463183,
},
["Mass Bombardment"] = {
463184,
463185,
},
["[DNT] Attempt Dig"] = {
463187,
},
["[DNT] See"] = {
463188,
},
["[DNT] Dig"] = {
463189,
},
["Cast Queue: Ancient Weapon Oil"] = {
463197,
},
["Protector of the Mists"] = {
463208,
},
["Max A fx Test - Defile"] = {
463211,
},
["Expeditionary Spoils"] = {
463212,
463213,
},
["Break Shell"] = {
463216,
463222,
},
["Anima Slash"] = {
463217,
},
["Wind Door"] = {
463225,
},
["Abandon Vehicle and Return [DNT]"] = {
463226,
},
["Splintered"] = {
463227,
1241149,
},
["Waterwalking"] = {
463229,
463231,
1216701,
},
["Cast Queue: Gryphadin's Battle Harness"] = {
463234,
},
["(DNT) Kill credit: Artifacts Destroyed"] = {
463235,
},
["Mist Ward"] = {
463236,
463256,
463257,
},
["11.0 Z2 - Max Level - CH3 - Q2 - Player Detected - INSIDE BAY 2. PING BACK TO VEHICLE"] = {
463237,
},
["Inside Bay - Teleport and Screen Effect [DNT]"] = {
463238,
},
["Inside Bay - Teleport to Pipe 1 [DNT]"] = {
463239,
},
["Major Ability CDR"] = {
463240,
463241,
},
["Thrillbot 9000"] = {
463242,
},
["Steam Boost"] = {
463243,
463246,
},
["Chillbot 9000"] = {
463251,
},
["Assist Orweyna"] = {
463259,
463279,
463282,
463284,
463421,
1219529,
},
["Assisting Orweyna"] = {
463260,
463280,
463281,
463283,
},
["Play Video [DNT]"] = {
463263,
474079,
},
["[DNT] Reward Credit: Wave 5"] = {
463264,
},
["[DNT] Reward Credit: Wave 10"] = {
463266,
},
["[DNT] Reward Credit: Wave 15"] = {
463267,
},
["[DNT] Reward Credit: Wave 20"] = {
463268,
},
["Unlock Pacts"] = {
463271,
},
["Nature Cosmetic [DNT]"] = {
463277,
},
["[DNT] Terrors of Old Bronze Shader"] = {
463286,
},
["[DNT] Pre-Event Cosmetic Visuals (Boss)"] = {
463287,
},
["[DNT] Kel'Thuzad Spawn In"] = {
463288,
},
["[DNT] Chromie Cast Cosmetic"] = {
463289,
},
["[DNT] No Fall Damage"] = {
463290,
1237185,
},
["[DNT] Collect Projection"] = {
463291,
463292,
},
["[DNT] Player Choice"] = {
463296,
1225212,
},
["[DNT] Complete Quest"] = {
463305,
463306,
463309,
},
["[DNT] Weave-Rat Cache Complete"] = {
463314,
},
["Shutdown Personal Phase"] = {
463319,
},
["Orweyna Roots Spell Maintain [DNT]"] = {
463321,
463337,
},
["[DNT] Grant Talent"] = {
463326,
},
["Dubious Vitality"] = {
463329,
},
["Orweyna Ritual"] = {
463333,
463340,
},
["Ability: Woven Cocoon"] = {
463343,
},
["City Rumors"] = {
463344,
463372,
463385,
},
["Pheromones: High Hollows"] = {
463345,
463386,
},
["Treasures: Weave-Rat Caches"] = {
463346,
},
["[DNT]Cancel Orweyna Summon Aura"] = {
463347,
},
["The Weaver's Request"] = {
463348,
},
["Notoriety Pays Off"] = {
463349,
463378,
463390,
},
["AI Objective Found"] = {
463350,
},
["Tempest Overload"] = {
463351,
},
["World Buff: Weaver's Prodigy"] = {
463354,
},
["The Weaver's Legacy"] = {
463355,
},
["Mount: Widow's Undercrawler"] = {
463358,
},
["Title: Silksinger"] = {
463359,
},
["Spymaster's Severed Thread"] = {
463360,
463493,
},
["World Buff: Weaver's Tutelage"] = {
463361,
},
["[DNT] Create Trait Config"] = {
463363,
463566,
463567,
1278802,
1279717,
1279726,
1284177,
1291789,
},
["Potion of Intense Emotions"] = {
463364,
},
["Potion of Truth"] = {
463368,
},
["Rasha'nan"] = {
463369,
463398,
},
["Test Marker"] = {
463370,
},
["Ability: Heavy Ordnance"] = {
463371,
},
["Pheromones: The Skeins"] = {
463374,
},
["Treasures: Forgotten Memorials"] = {
463375,
},
["The General's Order"] = {
463376,
},
["World Buff: General's Phalanx"] = {
463377,
},
["World Buff: General's Bulwark"] = {
463379,
},
["The General's Conviction"] = {
463380,
},
["Mount: Heritage Undercrawler"] = {
463381,
},
["Title: Anub"] = {
463382,
},
["Crypt Lord's Severed Thread"] = {
463383,
463497,
},
["Ability: Unstable Concoction"] = {
463384,
},
["Treasures: Kaheti Excavations"] = {
463387,
},
["The Vizier's Entreaty"] = {
463388,
},
["World Buff: Vizier's Savvy"] = {
463389,
},
["World Buff: Vizier's Supremacy"] = {
463391,
},
["The Vizier's Resolve"] = {
463392,
},
["Mount: Royal Court Undercrawler"] = {
463393,
},
["Title: Hand of the Vizier"] = {
463394,
},
["Executor's Severed Thread"] = {
463395,
463498,
},
["[DNT] Zone Aura: Data Clean Up"] = {
463401,
468567,
1217006,
},
["Rock Reviver"] = {
463405,
463623,
463947,
474679,
1216891,
1216896,
},
["Infusion of Frost"] = {
463408,
},
["Cosmetic - Teleport - Bomb (Bigger)"] = {
463411,
},
["Frost Glob"] = {
463418,
463419,
463420,
},
["Bad Monkey"] = {
463427,
463431,
464124,
},
["[DNT] Confirmation"] = {
463450,
463451,
463452,
463453,
463454,
},
["Enrage Countdown Hidden Aura [DNT]"] = {
463456,
},
["11.1 - LS03 - Ping Alice the Rat for Non Rat Gossip Response [DNT]"] = {
463458,
},
["Apex of Entropy"] = {
463459,
},
["Has Aura 01 - Crystal (DNT)"] = {
463460,
},
["Entropic Vulnerability"] = {
463461,
},
["Cancel Aura - 01 - Crystals (DNT)"] = {
463463,
},
["Seismic Vulnerability"] = {
463464,
},
["[DNT] Flag quest"] = {
463467,
},
["[DNT] Fog Cave Teleport Safety"] = {
463468,
},
["Summon Flame Geyser"] = {
463470,
463486,
463515,
},
["Dying Flare"] = {
463472,
},
["[DNT] Dodge"] = {
463474,
},
["Has Aura 02 - Necklace (DNT)"] = {
463476,
},
["[DNT][DNT] Remove Beans from Inventory"] = {
463477,
},
["Has Aura 03 - Notes (DNT)"] = {
463478,
},
["Cancel Aura - 02 - Necklace (DNT)"] = {
463479,
},
["Cancel Aura - 03 - Notes (DNT)"] = {
463480,
},
["Notorious Thread's Hearthstone"] = {
463481,
},
["Souvenir Seafarer's Hat"] = {
463483,
},
["[DNT] Gray Exclamation"] = {
463485,
},
["Cancel Aura - All Props (DNT)"] = {
463494,
},
["Scorching Wind"] = {
463495,
463501,
463505,
463644,
463977,
},
["Vision Threshold"] = {
463508,
},
["Weaver's Lair Profession Table"] = {
463509,
463510,
},
["[DNT] Button"] = {
463511,
},
["Rumor Map"] = {
463513,
},
["Rumor Map Bundle"] = {
463514,
},
["Pact Treasure Map"] = {
463516,
},
["Treasure Map Bundle"] = {
463517,
},
["[DNT] Flavor - Holding Ingot"] = {
463521,
},
["Prismatic Blessing"] = {
463525,
},
["Ruby Blessing"] = {
463526,
463528,
},
["[DNT] Earthen Pitchfork Shoveling"] = {
463527,
},
["[DNT] Flavor - Holding Gem"] = {
463530,
},
["Flex! [DNT]"] = {
463532,
},
["Flex!"] = {
463533,
},
["Obsidian Blessing"] = {
463534,
},
["[DNT] Inspect Gem"] = {
463535,
},
["[DNT] Incorrect"] = {
463538,
463727,
},
["Stomped!"] = {
463539,
},
["[DNT] Alarm Visual"] = {
463540,
},
["Emerald Blessing"] = {
463541,
463542,
},
["[DNT]Kordac Energy"] = {
463544,
},
["Azure Blessing"] = {
463545,
},
["Arcane Interference"] = {
463547,
},
["1"] = {
463549,
463551,
},
["<DNT> Flag Tracking Quest"] = {
463559,
1243964,
1277864,
1277865,
1277866,
1277867,
},
["[DNT] Update Name"] = {
463575,
},
["Show Experience Bar"] = {
463583,
},
["Health Balancer [DNT]"] = {
463601,
},
["Coalescing Poison"] = {
463602,
463603,
},
["[DNT] UI Dummy Spell"] = {
463614,
},
["Coffee"] = {
463616,
},
["The Weaver's Trove"] = {
463619,
},
["Summon Restless Pebbles"] = {
463630,
},
["Delete Items (DNT)"] = {
463635,
463636,
},
["Steam Immunity"] = {
463637,
},
["Elemental Revival"] = {
463642,
},
["Tear Down This Garish Statue"] = {
463646,
1213781,
1224128,
},
["Void Stealth [DNT]"] = {
463647,
},
["Statue Kill Credit [DNT]"] = {
463648,
},
["Dummy Ping - Current Target [DNT]"] = {
463650,
1217465,
},
["AICast - Current Target [DNT]"] = {
463651,
1217466,
},
["[DNT] Coward Trigger"] = {
463653,
},
["Summon Hot Air Balloon [DNT]"] = {
463654,
1217467,
},
["Summon Aysa [DNT]"] = {
463655,
1217488,
},
["[DNT] Flag"] = {
463656,
464263,
464264,
464265,
464266,
1269781,
1282290,
1302814,
1302828,
1302855,
},
["[DNT] Unflag"] = {
463657,
1218065,
},
["Observed"] = {
463658,
},
["The General's Trove"] = {
463659,
},
["Reverse Cast Ride Vehicle, Seat 2 [DNT]"] = {
463660,
1217471,
},
["[DNT]Affix Version Picker"] = {
463662,
},
["[DNT] Silithus Skybox"] = {
463666,
},
["The Vizier's Trove"] = {
463668,
},
["Play Conversation (DNT)"] = {
463671,
},
["Input Sequence"] = {
463672,
470840,
470841,
},
["Pull It Down!"] = {
463675,
},
["[DNT]Enemy Targeter"] = {
463687,
},
["Vehicle Ride - Dummy Ping [DNT]"] = {
463688,
1217468,
},
["Vehicle Ride - Teleport [DNT]"] = {
463689,
1217492,
},
["[DNT]Orb Summoner"] = {
463690,
},
["[DNT] Treasure Found"] = {
463702,
},
["Crystal Of Oblivion"] = {
463704,
463705,
},
["2"] = {
463707,
463716,
},
["3"] = {
463708,
463717,
},
["4"] = {
463709,
463718,
},
["5"] = {
463710,
463719,
},
["6"] = {
463711,
463720,
},
["7"] = {
463712,
463721,
},
["8"] = {
463713,
463722,
},
["9"] = {
463714,
463723,
},
["[DNT] Kill Drone"] = {
463729,
},
["Coagulating Blood"] = {
463730,
},
["(DNT) Jaina Summons Boats"] = {
463735,
},
["[DNT] RP Chat Bubble on Moira"] = {
463739,
},
["Provoked!"] = {
463742,
},
["Reverse Cast Ride Vehicle, Seat 3 [DNT]"] = {
463744,
1217472,
},
["Reverse Cast Ride Vehicle, Seat 4 [DNT]"] = {
463745,
1217477,
},
["[DNT] Profession Table"] = {
463747,
463783,
463788,
463791,
463792,
463793,
463794,
463795,
},
["Starry-Eyed Goggles"] = {
463749,
},
["[DNT] NPC Cast Cosmetic - Transform"] = {
463751,
},
["Blowout"] = {
463753,
463754,
},
["Shrink Spark Missile Cover Targeting (DNT)"] = {
463759,
},
["Shrink Spark Missile Periodic Trigger (DNT)"] = {
463761,
},
["Accept Gazlowe Quests [DNT]"] = {
463763,
},
["Turn In Both Bilgewater Quests [DNT]"] = {
463764,
},
["Executive Package"] = {
463769,
463899,
},
["Xal'atath's Bargain: Oblivion"] = {
463774,
463927,
463928,
472287,
472288,
472300,
},
["Skiffrider Knockback Area [DNT]"] = {
463776,
},
["Lightning Bash"] = {
463798,
466178,
1217918,
1217933,
},
["Zapbolt"] = {
463800,
463803,
470056,
470064,
470129,
474712,
},
["(DNT) Spanner Carry Credit"] = {
463801,
},
["(DNT) Hold Down Ray Gun"] = {
463802,
},
["Summon Restless Stones"] = {
463807,
},
["Arms Execute FX Test"] = {
463814,
463815,
},
["Fury Execute FX Test"] = {
463816,
463818,
},
["Fury Execute Off-Hand FX Test"] = {
463817,
},
["Chemical Pool"] = {
463831,
464473,
464489,
},
["Poison Mist"] = {
463833,
463837,
},
["Thunderdrum Salvo"] = {
463840,
463900,
463909,
463910,
463912,
463913,
466224,
474322,
},
["Lethal Attraction"] = {
463847,
463848,
463849,
464609,
},
["Golem Overdrive"] = {
463852,
463853,
},
["Bird Scanning [DNT]"] = {
463857,
},
["Summon Chen [DNT]"] = {
463862,
1217489,
},
["Summon Li Li [DNT]"] = {
463863,
1217490,
},
["[DNT] Construct Table"] = {
463878,
},
["[DNT] Numbers"] = {
463879,
},
["Carrying Kaja'mite"] = {
463880,
},
["Holding the Ray Gun"] = {
463882,
},
["[DNT] Anima Echo"] = {
463885,
},
["Crumbling Ceiling"] = {
463891,
},
["Haywire Spark"] = {
463894,
464531,
},
["[DNT] RTC + Teleport"] = {
463902,
},
["[DNT] Summon Maru"] = {
463915,
},
["[DNT] Maintain Summon: Maru"] = {
463916,
},
["Ping Release [DNT]"] = {
463917,
465974,
},
["Lingering Electricity"] = {
463919,
463925,
473991,
},
["Generic - Scale NPC by 50%"] = {
463920,
},
["Generic - Scale NPC by 20%"] = {
463921,
},
["Testing the Drill"] = {
463922,
},
["Lorewalking Choice"] = {
463923,
},
["[DNT] Quest Start"] = {
463924,
469904,
469905,
469906,
469907,
469908,
469909,
469910,
469911,
469912,
469913,
469914,
},
["Launch Xal'atath"] = {
463926,
463932,
467482,
467493,
472434,
472435,
1214051,
1285470,
1285737,
1285749,
1285850,
},
["Return to Chromie"] = {
463934,
463935,
463937,
463938,
472149,
},
["Thimble's Nimble Pheromones"] = {
463940,
463954,
},
["[DNT] Teleport to Tirisfal"] = {
463941,
473061,
},
["Lorewalking"] = {
463943,
467444,
467445,
1216497,
},
["Releasing Steam"] = {
463949,
},
["Partially Shrunk"] = {
463950,
},
["[DNT] Orweyna Transform to Bat"] = {
463953,
},
["Fire Glob"] = {
463956,
463974,
},
["Boss Emote [DNT]"] = {
463959,
463982,
463985,
463986,
464491,
1213861,
1222935,
1225628,
1225866,
1233031,
1237845,
1250560,
1269332,
1271236,
1271262,
},
["Hot Dog! [DNT]"] = {
463962,
},
["Periodic Emotes [DNT]"] = {
463963,
463964,
},
["[DNT] Orweyna Transform to Normal"] = {
463969,
},
["Boo"] = {
463976,
463978,
463979,
},
["[DNT] Teleport to Nyalotha"] = {
463980,
473065,
},
["Answering the Call"] = {
463984,
1232933,
1290448,
},
["Jailbreak"] = {
463988,
},
["[DNT] Scenario - On Added"] = {
463990,
},
["Distributed Denial"] = {
463992,
464030,
},
["Dropped Packet"] = {
463994,
464712,
},
["Check for Player Distance (DNT)"] = {
463998,
},
["Trigger Play Scene Delay [DNT]"] = {
464017,
1225409,
1305915,
},
["Proc Test (DNT)"] = {
464026,
},
["B.I.R.D. Watching"] = {
464032,
464039,
},
["Fungal Footpads (DNT)"] = {
464033,
},
["Scanning in Progress"] = {
464034,
464042,
},
["Fragmented Time"] = {
464041,
464115,
},
["The Finer Things Complete Spell"] = {
464045,
},
["Goblin Crate Hold [DNT]"] = {
464048,
},
["Delayed Convo [DNT]"] = {
464053,
464054,
},
["[DNT] Trash Pile"] = {
464058,
464842,
},
["[DNT] Correct"] = {
464061,
1219426,
},
["Stab of Rubenstein"] = {
464064,
},
["[DNT] Conveyor Weapon FX Test"] = {
464066,
464068,
464085,
},
["[DNT][DNT] Rep with Meerah"] = {
464067,
464069,
464070,
464071,
},
["(DNT) Throw Spanner Dummy"] = {
464072,
},
["[DNT] Conveyor Weapon Cannon FX Test"] = {
464074,
464075,
464076,
},
["[DNT][DNT] Reset Rep with Meerah"] = {
464077,
},
["(DNT) Throw Spanner Collect"] = {
464078,
},
["(DNT) Throw Bolt Dummy"] = {
464079,
},
["(DNT) Throw Bolt Collect"] = {
464080,
},
["Chuck Hot Dog"] = {
464082,
},
["Chuck Burger"] = {
464083,
},
["<DNT> teleport"] = {
464089,
},
["Wind Tunnel Visuals"] = {
464092,
464290,
464292,
464318,
464326,
464355,
1219306,
},
["(DNT) Replace Shrunk! with Partially Shrunk"] = {
464094,
},
["Knocked Out [DNT]"] = {
464095,
},
["[DNT]Q05 Cache Proxy Convo"] = {
464096,
},
["[DNT] Lorewalking Icon"] = {
464097,
},
["Carry Target Visual (Circle + Arrow) [DNT]"] = {
464098,
},
["Burger! [DNT]"] = {
464100,
},
["[DNT] Skyriding Treasure Test (DELETE ME WHEN DONE)"] = {
464103,
},
["Helping Joel Hotrocket"] = {
464104,
},
["Helping Cole Hotrocket"] = {
464105,
},
["Relic of Crystal Connections"] = {
464106,
},
["<DNT> Cancel Auras"] = {
464107,
},
["Sands of Power"] = {
464111,
464118,
},
["Portal to Dragon Isles"] = {
464117,
464137,
},
["Noise Pollution"] = {
464120,
465570,
465573,
465795,
1216986,
1221226,
1221236,
},
["Jawsplosion"] = {
464140,
465114,
469452,
},
["Opalcreg on accept"] = {
464143,
},
["[DNT]Reinforced"] = {
464144,
},
["[DNT]Vicious Bite"] = {
464152,
},
["Maintain Summon - Aysa [DNT]"] = {
464160,
464161,
},
["Maintain Summons - Aysa and Ji [DNT]"] = {
464162,
464864,
},
["[DNT] Floating Projections Jumpad Visuals"] = {
464167,
},
["[DNT] Dissolve Test"] = {
464177,
},
["[DNT] Worldsoul Memory Score Aura"] = {
464178,
},
["[DNT] Add 3 Points to Worldsoul Memory Score"] = {
464184,
},
["Counter Block [DNT]"] = {
464186,
},
["Summon Elemental Rumble (DNT)"] = {
464187,
},
["[DNT] Add 5 Points to Worldsoul Memory Score"] = {
464190,
},
["[DNT] Add 10 Points to Worldsoul Memory Score"] = {
464193,
},
["[DNT] Targeting Functionality Test Pt1 (DELETE ME)"] = {
464195,
},
["[DNT] Worldsoul Memory Reward"] = {
464196,
},
["RP Chat Bubble on Lufsela"] = {
464197,
},
["[DNT] Add 1 Point to Worldsoul Memory Score"] = {
464201,
},
["Pact Treasure Map Bundle"] = {
464202,
464203,
464204,
},
["[DNT]Q013 Proxy Convo"] = {
464207,
},
["[DNT] RP Chat Bubble on Dagran in Vault of Mem"] = {
464211,
},
["[DNT] RP Chat Bubble on Merrix at Coreway"] = {
464213,
},
["Kill Credit and Push ActionSet [DNT]"] = {
464215,
},
["[DNT] Clean Up Worldsoul Memory Reward"] = {
464216,
},
["Ray Gun Explodes Knockbback (DNT)"] = {
464219,
},
["Dark Heart"] = {
464235,
1233494,
1233498,
1233503,
1234332,
1234339,
1234340,
1234341,
1234342,
1234439,
1235511,
1235512,
1240845,
},
["Kaja Beam [DNT]"] = {
464237,
},
["Event + Convo [DNT]"] = {
464239,
},
["Hot Garbage"] = {
464248,
464249,
},
["[DNT] Stay Awhile"] = {
464252,
1224876,
1225770,
1250233,
1286646,
},
["Rocket Drill"] = {
464261,
},
["[DNT][DNT] Rep with Roasts and Boasts"] = {
464272,
},
["Quintained"] = {
464273,
},
["KC: Joust Target [DNT]"] = {
464276,
},
["Mole Steed"] = {
464278,
464295,
464314,
},
["Season Widget (DNT)"] = {
464281,
1283626,
1283644,
1283675,
1283685,
},
["[DNT] No Placer Facing"] = {
464283,
},
["[DNT] Teleport to BfA"] = {
464284,
466484,
466485,
473062,
473063,
},
["[DNT] Weapons Stockpile Stalker"] = {
464293,
464303,
},
["Weapons Stockpile Explosion"] = {
464294,
},
["Arsenal: Crests of the Kingdom"] = {
464296,
},
["[DNT] GO"] = {
464316,
},
["[DNT] RESET"] = {
464317,
},
["[DNT]Kneel and Use - 2s"] = {
464321,
},
["Slime Jousted"] = {
464322,
},
["[DNT]Carry Barrel"] = {
464323,
},
["Carry Barrel [DNT]"] = {
464324,
1253507,
},
["[DNT]Carry Torch"] = {
464325,
},
["[DNT] Jetpack Cosmetics"] = {
464328,
},
["Bitter Cold"] = {
464340,
464341,
466326,
},
["Power Word: Respite"] = {
464344,
},
["Open Firelands Portals"] = {
464372,
},
["Summon Burning Spirit"] = {
464373,
464374,
465000,
470486,
470487,
},
["Summon Flamewalker"] = {
464377,
464378,
},
["Summon Firestarter"] = {
464380,
464381,
470247,
},
["Explosive Impact"] = {
464382,
464918,
1215025,
1215026,
1215042,
},
["Blazing Shrapnel"] = {
464392,
},
["Fireburst Grenade"] = {
464394,
467415,
},
["Electromagnetic Sorting"] = {
464399,
464559,
464589,
465453,
},
["[DNT] Durability Checker"] = {
464400,
},
["Keeper's Flame"] = {
464417,
},
["Highlight Aura (DNT)"] = {
464419,
},
["Commanding Aura"] = {
464425,
464426,
},
["Firing Line"] = {
464431,
466658,
466663,
467419,
467423,
469940,
469943,
469944,
},
["Premonition (DNT)"] = {
464432,
},
["[DNT] High Durability"] = {
464433,
},
["[DNT] Medium Durability"] = {
464434,
},
["[DNT] Low Durability"] = {
464435,
},
["Cosmetic Sleep [DNT]"] = {
464440,
1223526,
},
["Orgrimmar"] = {
464441,
470995,
},
["Harmonious Salutations Bear"] = {
464443,
},
["Small Garbage Pile"] = {
464447,
},
["[DNT] Haulbot Helmet"] = {
464454,
},
["[DNT] Anima Echo - No Fade"] = {
464455,
},
["[DNT][DNT] Rep with Lillistrasza"] = {
464457,
},
["Feeding Insurance [DNT]"] = {
464458,
},
["[DNT] Light"] = {
464461,
464462,
464463,
464464,
464465,
1280938,
1286632,
1318299,
},
["Out of Bounds Missile"] = {
464471,
1216288,
},
["[DNT] Anima Echo Area"] = {
464472,
},
["Flame Symbol"] = {
464475,
472812,
},
["Shock Symbol"] = {
464476,
472813,
},
["Fanfare"] = {
464479,
468360,
},
["[DNT]Death and Decay"] = {
464481,
464503,
},
["Coin Symbol"] = {
464482,
472811,
},
["Populate Conveyor Belt"] = {
464483,
},
["Bomb Symbol"] = {
464484,
472809,
},
["(DNT) Knockback Self"] = {
464490,
1216098,
},
["Congealing Languor"] = {
464502,
464510,
},
["[DNT] A Winner Is You"] = {
464511,
},
["KC: Mole-nure [DNT]"] = {
464519,
},
["[DNT] Has Rope"] = {
464520,
},
["[DNT] Statue Interact"] = {
464521,
},
["Drain Spittle"] = {
464523,
464526,
},
["KC: Polish Treasure [DNT]"] = {
464524,
},
["The General's Standard"] = {
464533,
},
["[DNT]Ping Lumberjack"] = {
464535,
},
["Catalyst Widget (DNT)"] = {
464537,
},
["Sparring Challenge"] = {
464539,
465131,
465134,
1214484,
1214496,
1230946,
1230947,
1254103,
},
["Portal to Mechagon Island"] = {
464540,
},
["DNT Beledar's Blessing"] = {
464541,
464542,
464545,
464546,
},
["Shrink Spark Missile Cover (DNT)"] = {
464543,
},
["Sparring Victory"] = {
464544,
},
["Portal to Maldraxxus"] = {
464547,
1215143,
},
["Negation Symbol"] = {
464549,
},
["Vehicle Ride - Fade to Black [DNT]"] = {
464550,
1217491,
},
["Ray Gun Explodes Visual (DNT)"] = {
464551,
},
["Shocking Demise"] = {
464552,
},
["Scatter Items Visual Spanner (DNT)"] = {
464553,
},
["Shock Icon"] = {
464554,
472095,
},
["Scatter Items Visual Bolts (DNT)"] = {
464556,
},
["Open Delves Page (DNT)"] = {
464557,
1281718,
1281719,
1281720,
1284068,
1295047,
},
["Brush"] = {
464561,
},
["[DNT] Clear Hint Credit - Day 2"] = {
464562,
},
["Command the Dead"] = {
464563,
464564,
464565,
464566,
464567,
464568,
464569,
},
["Toe-Slash"] = {
464570,
},
["Dance Aura (DNT)"] = {
464578,
},
["Hobgoblin Kaja Hold [DNT]"] = {
464580,
},
["Blunderblast"] = {
464581,
},
["Unreliable Goblin Waveshredder"] = {
464582,
},
["Spotlight [DNT]"] = {
464583,
},
["Sound Cloud"] = {
464584,
1213817,
},
["Spotlight Small [DNT]"] = {
464585,
},
["[DNT] Echoes Visible Aura"] = {
464596,
},
["[DNT] Cancel: Echoes Visible Aura"] = {
464598,
},
["[DNT]Complete Tracking Quest"] = {
464599,
},
["Lance Charge"] = {
464600,
},
["Grog Bomb"] = {
464601,
},
["[DNT][DNT] Remove Sacks from Inventory"] = {
464602,
},
["[DNT] Take Ring"] = {
464603,
},
["[DNT] Surveying Override"] = {
464606,
465358,
},
["Cosmetic - Chef Hat [DNT]"] = {
464617,
},
["Note Cast"] = {
464632,
},
["Spiritual Incense"] = {
464634,
},
["Knife Cast"] = {
464635,
},
["Lingering Toxin"] = {
464643,
464646,
},
["Forceful Hydroblast"] = {
464647,
},
["Spinning Reels"] = {
464648,
464654,
464656,
464680,
464681,
464683,
464684,
464685,
464686,
464867,
465314,
465315,
465316,
465317,
465819,
465984,
1214554,
1214561,
1215918,
},
["Pausing for Effect"] = {
464649,
},
["Resume"] = {
464652,
},
["Flame Reels"] = {
464660,
},
["Rage-Filled Idol"] = {
464661,
464662,
464664,
464665,
464693,
464694,
464695,
464777,
464778,
464781,
464782,
464783,
464784,
464785,
464786,
464787,
464788,
464789,
464790,
464791,
464792,
464793,
464794,
464795,
},
["11.1 - LS03 - Q05 Ping Humphrey Quest Complete [DNT]"] = {
464663,
},
["Shock Reels"] = {
464668,
},
["Coin Reels"] = {
464670,
},
["Bomb Reels"] = {
464671,
},
["Challenging Squeal"] = {
464672,
},
["Negation Reels"] = {
464674,
},
["Bakar Pup Summon [DNT]"] = {
464676,
469916,
},
["Rage Reels"] = {
464677,
},
["Channel: Carry Potion  [DNT]"] = {
464678,
},
["Alice Note Read Credit [DNT]"] = {
464687,
},
["Carry Dog Toy [DNT]"] = {
464688,
},
["Escort Clean Up"] = {
464691,
},
["Gold Token"] = {
464698,
},
["Golems Offline"] = {
464699,
},
["Hot Air Balloon"] = {
464704,
464706,
},
["Golden Ticket"] = {
464705,
},
["Reset the Wheels"] = {
464707,
},
["Soar Squadron"] = {
464708,
},
["Brutal Headbutt"] = {
464710,
},
["[DNT]Ping Danath and Faerin"] = {
464713,
},
["[DNT]Danath Walk Kill Credit"] = {
464714,
},
["Ripsnoodle"] = {
464721,
},
["Skedgit Cinderbangs"] = {
464722,
},
["Ethereal Teleport Out [DNT]"] = {
464724,
},
["Sharpen Spines"] = {
464739,
},
["[DNT] Crystal Fragment"] = {
464740,
},
["Start the Wheels"] = {
464742,
},
["Scurvy Slash"] = {
464744,
},
["Clear the Wheels"] = {
464745,
},
["Shovel Pull"] = {
464747,
468227,
468230,
},
["[DNT] Echo Trail Aura"] = {
464751,
},
["Ripsnoodle's Slow Fall"] = {
464752,
468262,
},
["Rally Crew"] = {
464753,
},
["Squadron - Inactive"] = {
464754,
},
["Squadron - Enabled"] = {
464755,
},
["Baleful Bellow"] = {
464757,
},
["Wingman"] = {
464758,
464759,
},
["[DNT]Ping Danath"] = {
464760,
},
["[DNT]Aura to See Danath"] = {
464762,
},
["[DNT]Cancel Danath Aura"] = {
464763,
},
["[DNT][DNT] Destroy Small Bag and Make Beans"] = {
464764,
},
["[DNT][DNT] Destroy Medium Bag and Make Beans"] = {
464766,
},
["[DNT][DNT] Destroy Large Bag and Make Beans"] = {
464767,
},
["Fury of the Firelands"] = {
464769,
468304,
470493,
},
["[DNT]Ping Danath CLone"] = {
464770,
},
["Summon Portal Anchors"] = {
464771,
464812,
},
["[DNT]Ping Faerin"] = {
464774,
464832,
},
["Open Firelands Portal"] = {
464775,
},
["Strengthen Cyrce's Circlet"] = {
464797,
},
["Brrrgl"] = {
464798,
},
["Lingering Fallout"] = {
464799,
464800,
},
["Accept the Deathblow"] = {
464807,
464813,
},
["Gill'el"] = {
464808,
},
["Deliver the Deathblow"] = {
464811,
464952,
464979,
468504,
468596,
},
["Goldmine's Getaway Wheels"] = {
464814,
464816,
465218,
465220,
471556,
473079,
},
["[DNT] Kill and Knockback from Dest"] = {
464815,
464818,
464823,
464828,
},
["Loot Radar"] = {
464820,
},
["Target Ping [DNT]"] = {
464821,
},
["Skarmorak Defeated"] = {
464824,
},
["Large Garbage Pile"] = {
464826,
466006,
},
["E.D.N.A. Defeated"] = {
464827,
},
["[DNT] Grant Quest from Gossip"] = {
464830,
},
["Polished Gallybux"] = {
464833,
},
["Rusty Gallybux"] = {
464834,
},
["Gilded Gallybux"] = {
464835,
},
["Greased Gallybux"] = {
464836,
},
["Bloody Gallybux"] = {
464837,
},
["Root [DNT]"] = {
464838,
1239344,
1270519,
},
["Darkfuse Rider"] = {
464843,
464845,
1219508,
1219509,
},
["Darkfuse Pursuit Mech"] = {
464844,
464846,
},
["Look Back"] = {
464848,
},
["Look Forward"] = {
464849,
470961,
470962,
},
["Burrowed"] = {
464851,
1213885,
1285935,
},
["Garbage Pile"] = {
464853,
464854,
464856,
},
["[DNT] Doomsplosive"] = {
464857,
},
["Discarded Doomsplosive"] = {
464858,
464863,
464865,
1217977,
},
["Maintain Summon - Ji [DNT]"] = {
464860,
464861,
},
["DNT Fishing Lure Dummy"] = {
464862,
},
["[DNT] Emote"] = {
464866,
1258373,
1258374,
1258375,
1258756,
1258758,
1258759,
1258760,
1258774,
1284951,
1286126,
1292329,
1292330,
1292331,
1298160,
1298162,
1298163,
1298169,
1298170,
1298171,
1298173,
1298174,
1298175,
1298178,
1298179,
1298180,
1298181,
1298186,
1298187,
1298188,
1298189,
1298190,
1298191,
1298192,
1298193,
1298194,
1298195,
1298196,
1298197,
1298198,
1298200,
1298201,
1298254,
1298255,
1298256,
1298259,
1298260,
1298275,
1298276,
1298283,
1298285,
1298286,
1298287,
1298310,
1298311,
1298316,
1298319,
1298320,
1298324,
1298342,
1298347,
1298350,
1298351,
1298352,
1298353,
1298354,
1298355,
1306442,
1306443,
1306444,
1306445,
1306446,
1315802,
1316090,
1316091,
1316095,
1316096,
1316282,
1316284,
1316285,
1316286,
1320884,
1320885,
1330342,
1330344,
1330347,
},
["Blood-Infused Heartpiercer"] = {
464870,
464871,
},
["Bombworks"] = {
464875,
},
["Goblin Drink  KajaCola [DNT]"] = {
464878,
},
["Neural Enlarger"] = {
464886,
},
["Web Wall"] = {
464897,
},
["Goblin Sign hold [DNT]"] = {
464899,
},
["[DNT] Grip"] = {
464914,
},
["Lantha Shadeborne"] = {
464927,
},
["Tenebrous Strike"] = {
464928,
},
["Empowering Stream"] = {
464934,
},
["Operational"] = {
464940,
},
["Crystalline Displacement"] = {
464953,
},
["[DNT] Complete Quest Nearby"] = {
464954,
},
["Beseech Favor"] = {
464955,
464956,
464957,
464964,
464965,
465002,
},
["Lucas TEST Spell [DNT]"] = {
464960,
},
["[DNT] Send Event - Q02a+b Completed"] = {
464962,
},
["Miasmal Stream"] = {
464966,
},
["Write Letter Sound [DNT]"] = {
464971,
},
["Disable (DNT)"] = {
464974,
},
["[DNT] Q03 Accept"] = {
464975,
},
["Goblin hold luggage [DNT]"] = {
464976,
},
["[DNT] Burning Oil"] = {
464977,
},
["Malefic Effluence"] = {
464984,
},
["Distortion Pulse"] = {
464990,
},
["[DNT] Goblin Hold Broom + Sweep"] = {
464994,
},
["Document"] = {
465001,
468209,
474054,
1221221,
1262502,
},
["Documenters Camera"] = {
465004,
465005,
468058,
468060,
474055,
474056,
1221222,
1221223,
},
["Conversation Aura: Exclaim>Laugh/Yes/No [DNT]"] = {
465008,
},
["Explosive Gaze"] = {
465009,
465010,
466491,
467868,
467870,
},
["Goblin hold luggage or sack [DNT]"] = {
465014,
},
["Goblin Hold Clipboard/notes/paper [DNT]"] = {
465020,
},
["Goblin Hold Clipboard/notes/paper + write [DNT]"] = {
465021,
},
["Gibbering Roar"] = {
465030,
465033,
},
["[DNT] Cleaning Rubble"] = {
465034,
},
["[DNT] Rat Tricks"] = {
465037,
465038,
465039,
465040,
},
["The Moneymaker"] = {
465041,
},
["[DNT] Fortune Marker - 00 - Main"] = {
465044,
},
["[DNT] Fortune Marker - 01 - Suit: Air"] = {
465045,
},
["[DNT] Fortune Marker - 01 - Suit: Fire"] = {
465046,
},
["[DNT] Fortune Marker - 01 - Suit: Frost"] = {
465047,
},
["[DNT] Fortune Marker - 01 - Suit: Earth"] = {
465048,
},
["Aggro Radius [DNT]"] = {
465049,
},
["Xal'atath's Bargain: Devour"] = {
465051,
465052,
465185,
465187,
1272896,
},
["[DNT] Generic - Devourer Beam"] = {
465053,
},
["[DNT][DNT] Boss Emote at Self"] = {
465054,
},
["Let Him Have It"] = {
465055,
465058,
},
["Magma Clap"] = {
465065,
465067,
465068,
465321,
},
["Iron Brand"] = {
465070,
},
["Sundering Bash"] = {
465071,
465102,
},
["Magma Shower"] = {
465072,
465073,
465074,
465329,
},
["Call Imperial Guard"] = {
465077,
465078,
465556,
465558,
},
["Call Twilight's Hammer Ambassador"] = {
465079,
465081,
465126,
},
["Summon Fireguard Destroyer"] = {
465099,
465100,
},
["[DNT] AreaTrigger Visual"] = {
465104,
465227,
1287015,
1289988,
1294031,
1294520,
},
["[DNT] Skylance"] = {
465106,
465121,
},
["[DNT] Play Soundkit"] = {
465107,
1218251,
1224519,
1232217,
1242038,
1242077,
1291334,
},
["[DNT] War Tank Intro"] = {
465109,
},
["Ping Ringleader [DNT]"] = {
465113,
},
["HobGoblin KajaCola Hold [DNT]"] = {
465115,
},
["[DNT] Remove Reliquary Seal"] = {
465116,
},
["Rat On a Stick"] = {
465125,
},
["Earthen Allied Race"] = {
465129,
},
["Fiery Wave"] = {
465130,
465446,
465466,
465467,
470223,
470301,
471694,
1222312,
},
["Rat On a LONG Stick"] = {
465133,
},
["Rift Essence"] = {
465136,
465140,
1280330,
},
["[DNT] Force Player Forward"] = {
465137,
},
["Eject Say [DNT]"] = {
465138,
},
["Dead Say [DNT]"] = {
465139,
},
["[DNT] Grilling"] = {
465142,
1224606,
},
["[DNT] Anima Echo v2"] = {
465143,
},
["[DNT] Conversation Ping - Longer Delay - Longer Range"] = {
465144,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT] Longer Delay -Longer Range"] = {
465145,
},
["Planting Bait..."] = {
465148,
},
["Shrinking Device Impact"] = {
465150,
470318,
1221353,
},
["11.1 - LS04 - Teleport Up from Sewer"] = {
465151,
},
["[DNT]Dummy Ping"] = {
465152,
},
["Throw Shrinking Device"] = {
465153,
465154,
470319,
470320,
1221354,
1221355,
},
["Coin and Bomb"] = {
465156,
465158,
},
["Flame and Bomb"] = {
465159,
465160,
},
["[DNT]Cave Stalker Trigger"] = {
465161,
},
["Warp (DNT)"] = {
465162,
465164,
},
["One-Armed Bandit"] = {
465163,
},
["Big Finish"] = {
465165,
465167,
466203,
1214182,
1214183,
},
["Grievous Thrashing"] = {
465166,
465168,
465174,
465177,
465189,
465272,
},
["[DNT]Drill Captain Say Random"] = {
465169,
},
["Goblin Gravi-Gun"] = {
465170,
465171,
},
["Blistering Show"] = {
465176,
469415,
469417,
469420,
469422,
},
["[DNT]Ingest Black Blood"] = {
465178,
},
["Goblin Push Cart [DNT]"] = {
465181,
},
["Boar Rush"] = {
465186,
465188,
},
["Bloodbind"] = {
465190,
},
["[DNT] Footprint Credit - South"] = {
465197,
},
["[DNT] Southern Trail Credit"] = {
465198,
},
["[DNT] Footprint Credit - North"] = {
465199,
},
["Convo Launcher [DNT]"] = {
465206,
468822,
},
["[DNT] Shahata Stealth"] = {
465208,
},
["Avatar of Ragnaros"] = {
465209,
},
["Beseech the Firelord"] = {
465210,
466332,
470598,
},
["Rescue Tenant [DNT]"] = {
465215,
},
["Goldmine's Totems [NYI]"] = {
465216,
465217,
},
["Boomballs"] = {
465219,
1219493,
},
["Brave Boon"] = {
465222,
},
["Blood Tithe"] = {
465223,
1305444,
1306199,
1306200,
1306201,
1306305,
1306317,
1306727,
},
["Vascular Rupture"] = {
465228,
},
["Sonic Ba-Boom"] = {
465232,
},
["Trader's Gilded Brutosaur"] = {
465235,
},
["[DNT]Accept Tour Kill Credit"] = {
465241,
},
["[DNT]Tour Credit 2"] = {
465242,
},
["[DNT]Ping Faerin Nials Danath and Brewston to Walk"] = {
465243,
},
["[DNT]Ping Brewston Faerin to Walk Tour 2"] = {
465244,
},
["Gravitational Heavyfication"] = {
465245,
465291,
465293,
},
["Leg Rip"] = {
465247,
},
["Sanguine Rejuvenation"] = {
465249,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
465253,
},
["Report to Monte Gazlowe"] = {
465254,
},
["Introduce Yourself to Rosebud"] = {
465255,
465409,
468194,
468202,
1223616,
},
["Foundation 1 - Spawn Aura"] = {
465256,
},
["Set Data"] = {
465259,
465260,
467726,
467727,
467728,
467729,
469068,
469070,
469073,
469079,
469080,
469081,
469082,
472943,
472958,
472959,
472960,
472961,
472962,
473397,
474035,
474036,
474037,
474038,
474039,
474040,
474045,
474046,
474047,
474048,
474049,
474050,
474051,
474254,
1216578,
1216579,
1216580,
1216581,
1216582,
1216583,
1216584,
1216585,
1216586,
1216587,
1219674,
1220451,
1220452,
1220453,
1220454,
1220456,
1220457,
1220459,
1220460,
1220461,
1220462,
1220463,
1220464,
1220465,
1220466,
1220471,
1220473,
1220474,
1220475,
1220476,
1220477,
1220478,
1220479,
1220480,
1221118,
1221119,
1221120,
1221121,
1221122,
1221123,
1225241,
1226447,
1235989,
1253730,
1253737,
},
["Perforate Flesh"] = {
465261,
465370,
},
["Heart Shot"] = {
465271,
},
["Dam Water"] = {
465279,
468261,
468975,
},
["Searching Contraband"] = {
465282,
},
["[DNT] Summon Crab"] = {
465288,
},
["[DNT] Summon Gnome"] = {
465299,
},
["[DNT] Clean-Up Bikes"] = {
465300,
},
["Showing Brewston's Seal"] = {
465303,
},
["Cheat to Win!"] = {
465309,
},
["Bodyguard Protection"] = {
465310,
},
["[DNT] Ping Bikers"] = {
465311,
},
["Playing Ball"] = {
465312,
473391,
1217088,
},
["Hot Hot Heat"] = {
465322,
465325,
465388,
465457,
},
["Rabid Charge"] = {
465328,
471442,
},
["[DNT]Send Event - End of Tour Quest"] = {
465331,
},
["Maintain Summon - Mr. Crane [DNT]"] = {
465332,
465333,
},
["[DNT]Aura to See Brewston Leave"] = {
465334,
},
["[DNT]Cancel Brewston See Aura"] = {
465335,
},
["Anima Vacuum"] = {
465336,
465340,
1221227,
1221228,
1249897,
1249905,
},
["[DNT] Final Echoes Visible"] = {
465342,
},
["Bloody Demise"] = {
465343,
1310571,
},
["[DNT] Jump Up"] = {
465345,
},
["Sorted"] = {
465346,
1218180,
},
["Maintain Summon - Jojo [DNT]"] = {
465348,
465349,
465350,
},
["Within Respawn Point"] = {
465353,
},
["[DNT] Summon Earthen Barricade"] = {
465355,
},
["[DNT] Build Barricade"] = {
465356,
},
["Daily Reading"] = {
465357,
},
["[DNT] Attune Credit"] = {
465361,
},
["[DNT] Empower Credit"] = {
465364,
},
["Curse of Locusts"] = {
465369,
465373,
466164,
466166,
466181,
},
["Flashbang Grenade"] = {
465371,
465372,
465375,
465378,
},
["[ph] Tank Mechanic"] = {
465381,
465382,
465428,
465442,
465454,
465493,
},
["[DNT][DNT] Create Lawn Gnome"] = {
465383,
},
["Reshii Ribbon"] = {
465386,
},
["Cluster Missiles"] = {
465387,
},
["[DNT] Ossirian Crystal"] = {
465390,
},
["[DNT] Jump Back 2 yd"] = {
465391,
},
["Crystal Weakness"] = {
465392,
466087,
},
["[DNT]Cain Tubal Event"] = {
465393,
},
["[DNT]Sheryl Grantower Event"] = {
465394,
},
["[DNT]Jacob Davis Event"] = {
465395,
},
["[DNT]Lily Gilbreath Event"] = {
465396,
},
["[DNT]Luma Noss Event"] = {
465397,
},
["[DNT]Matthew Fernigold Event"] = {
465398,
},
["[DNT][DNT] Create Tea Set"] = {
465399,
},
["[DNT]Eleanor Furthson Event"] = {
465400,
},
["[DNT] Jump Forward 2 yd"] = {
465401,
},
["[DNT] Player in Boss Cave"] = {
465405,
},
["Throw Away"] = {
465406,
},
["Rapid Construction"] = {
465407,
465408,
},
["Maintain G.O.L.E.M. [DNT]"] = {
465415,
465416,
},
["[DNT] Spawn Crystal"] = {
465419,
},
["[DNT] Summon Echo Surveyor"] = {
465422,
},
["[DNT] Attuning Credit"] = {
465423,
},
["[DNT] Attuning Force Demon Creator Cast"] = {
465425,
},
["Throw Brick"] = {
465426,
},
["[DNT] World Quest Cooldown Aura"] = {
465427,
},
["Shoot me"] = {
465429,
},
["[DNT] High Ground Cancel"] = {
465431,
1224904,
},
["Linked Machines"] = {
465432,
465474,
465482,
473182,
473186,
473187,
473195,
474667,
1215347,
1215348,
1223399,
1223402,
},
["[DNT] Pet Saver"] = {
465433,
1222084,
},
["[DNT][DNT] Added to Calendar"] = {
465435,
},
["[DNT] Jump to Chair"] = {
465436,
},
["[DNT] Q07a+b Complete Ping"] = {
465437,
},
["[DNT]Send Event - Faerin Tour Accept"] = {
465443,
},
["Ultimate Armor Mk II"] = {
465444,
},
["[DNT]Faerin Tour Accept Phase Kill Credit"] = {
465445,
},
["[DNT]Pickpocket Pouch Kill Credit"] = {
465450,
},
["Summon Water and Earth Spirits [DNT]"] = {
465452,
},
["Shovel Proc Counter [DNT]"] = {
465458,
},
["Shoveling Trash"] = {
465460,
465465,
},
["SCRAP Started"] = {
465473,
},
["Returning Valuable..."] = {
465475,
},
["[DNT]Cower Aura"] = {
465476,
467104,
},
["Houndmaster Dies"] = {
465477,
},
["[DNT]Ping Alveria to Fight"] = {
465479,
466645,
},
["[DNT] Riding the Bike"] = {
465480,
},
["[DNT] Bubbles Jump"] = {
465486,
},
["Bubbles Smash"] = {
465487,
},
["Dig through Trash [DNT]"] = {
465490,
465491,
},
["Fire Event [DNT]"] = {
465494,
465525,
465526,
},
["Energy Controller [DNT]"] = {
465498,
470046,
},
["Paparazzi Camera"] = {
465500,
},
["Documenting Camera"] = {
465501,
1249945,
},
["[DNT]Faerin Caught Someone"] = {
465513,
},
["[DNT]Spar"] = {
465514,
},
["[DNT]Spar 1"] = {
465515,
},
["[DNT]Moving to Danath"] = {
465516,
},
["[DNT] Echo Surveyor Location Marker"] = {
465517,
},
["Arsenal: Golden Crests of the Kingdom"] = {
465518,
},
["Putter"] = {
465519,
},
["Increment Objective [DNT]"] = {
465520,
1213283,
1213774,
1213801,
},
["Ready Putter"] = {
465523,
},
["Intense Watching"] = {
465524,
},
["Caddie Crate"] = {
465527,
},
["Wilting Rain"] = {
465529,
465530,
465531,
},
["Crystal Reading"] = {
465533,
466585,
466586,
},
["[DNT]Joseph Say Random"] = {
465535,
},
["<DNT> WoW Anniversary"] = {
465536,
},
["[DNT]Joseph Speak"] = {
465537,
},
["Clear Paperwork"] = {
465543,
},
["Putt"] = {
465554,
},
["Drive"] = {
465555,
},
["[DNT]Move Downstairs Kill Credit"] = {
465560,
},
["[DNT]Move Upstairs Kill Credit"] = {
465564,
},
["Contribute To Shuddering Hollow"] = {
465565,
465578,
},
["[DNT] Marty Throws Deed"] = {
465566,
},
["Goblin Eat Hot Dog [DNT]"] = {
465569,
},
["Contribute To The Drain"] = {
465572,
465669,
},
["Contribute To The Flooded Lair"] = {
465574,
465671,
},
["Mod Scale 30%"] = {
465575,
},
["Hole-In-One"] = {
465577,
465579,
},
["Scattered Payout"] = {
465580,
465583,
473362,
473363,
473364,
473365,
473374,
473375,
},
["[DNT] Intro Quest Complete"] = {
465581,
},
["Explosive Jackpot"] = {
465587,
465687,
465688,
465690,
},
["Goblin Drink Pineapple Tiki [DNT]"] = {
465598,
1214005,
1225304,
},
["Battery Discharge"] = {
465599,
465602,
465603,
1214538,
1216607,
1216610,
1216611,
1216612,
},
["Battery Bolt"] = {
465604,
},
["Rolled!"] = {
465611,
},
["Garbage Disposal"] = {
465612,
},
["Destroy Item [DNT]"] = {
465613,
},
["Ensnaring Shot"] = {
465615,
1218635,
},
["Bronze Celebration Title: Grizzly Hills Hiker"] = {
465629,
},
["Bronze Celebration Title: Plaguelands Survivor"] = {
465630,
},
["[DNT]Throngus Unsheath"] = {
465632,
},
["<DNT> Daily Credit"] = {
465633,
465634,
465635,
465636,
465640,
470950,
470955,
470959,
1248217,
},
["[DNT] Dummy Cosmetic Aura - Mounted  (KGR)"] = {
465637,
},
["Floating Around"] = {
465638,
},
["Blizzard Bling"] = {
465642,
},
["Anniversary Balloons"] = {
465643,
},
["Light Blue Balloon"] = {
465644,
},
["Dark Blue Balloon"] = {
465645,
},
["Gold Balloon"] = {
465646,
},
["Play Scene [ETS]"] = {
465656,
},
["[DNT] Trash Delivery"] = {
465662,
465728,
465731,
465732,
},
["[DNT] Dump Trash"] = {
465665,
},
["Sparkslam"] = {
465666,
},
["[DNT] Ground Pick Up"] = {
465667,
465670,
465678,
},
["[DNT][DNT] Rep with Flynn"] = {
465673,
},
["[DNT][DNT] Rep with Lillistrasza - No Hearts"] = {
465676,
},
["[DNT][DNT] Player Has Danced for Lilli"] = {
465677,
},
["[DNT][DNT] Gifted"] = {
465679,
},
["Surprise Inspection"] = {
465680,
465681,
465682,
},
["[DNT] Talk to Chromie"] = {
465689,
},
["Challenge Mode - Disable Periodic Affix"] = {
465692,
},
["Dracthyr Custodian - Spawn Aura"] = {
465695,
},
["Capture Device"] = {
465697,
471229,
471338,
},
["Dracthyr Movie"] = {
465698,
},
["Carrion's Call"] = {
465701,
465704,
465705,
465707,
},
["AI Brain - Riding Vehicle (DNT)"] = {
465708,
1226335,
1226336,
1226337,
},
["Dracthyr Custodian - Spawn Aura - Alliance"] = {
465709,
},
["Summon Wretched Hyena"] = {
465711,
},
["Summon Corpse Bird"] = {
465712,
},
["Wattage"] = {
465713,
},
["Test Ring"] = {
465714,
},
["Stunning Burst"] = {
465715,
465772,
465773,
},
["Dreadful Shriek"] = {
465718,
},
["Blessing of Waterwalking"] = {
465722,
},
["Song of Discord"] = {
465723,
},
["Chains of Torment"] = {
465724,
},
["Resilient Roar"] = {
465740,
465749,
},
["Garbage Dump"] = {
465741,
465743,
},
["Muffled Doomsplosion"] = {
465747,
},
["Beak Gouge"] = {
465751,
},
["Seal Slam"] = {
465752,
},
["Stunner Cosmetic"] = {
465753,
},
["Stasis Dracthyr - Spawn Aura"] = {
465756,
},
["Shell Ward"] = {
465758,
},
["Event if Still Upstairs [DNT]"] = {
465759,
},
["Rig the Game!"] = {
465761,
465769,
},
["[DNT]Fox Friends"] = {
465762,
},
["Scorching Fumes"] = {
465763,
},
["Maintenance Cycle"] = {
465765,
},
["Rolling Coal"] = {
465767,
465770,
},
["[DNT] Spawn Litterlings"] = {
465768,
},
["Crab Dance"] = {
465771,
},
["Override Sequence"] = {
465776,
465777,
467183,
},
["[DNT] Sniper Cosmetic"] = {
465778,
},
["Slot Machine"] = {
465792,
466089,
466214,
466216,
466217,
466218,
},
["Chomping Jaws"] = {
465796,
},
["Complete return objective"] = {
465800,
},
["Cliffreach Poison"] = {
465804,
},
["Destroy Magic"] = {
465805,
},
["[PH] Hover Loop"] = {
465809,
},
["[PH] Hover Loop Cancel"] = {
465810,
},
["Maternal Rage"] = {
465811,
},
["[DNT] Reset Factions"] = {
465812,
},
["Lethargic Venom"] = {
465813,
},
["Scything Cleave"] = {
465815,
},
["[DNT] Client - Dauntless Bombardment"] = {
465816,
},
["Dauntless Departure"] = {
465817,
472311,
},
["Spawned (DNT)"] = {
465818,
},
["Crossfire"] = {
465822,
465824,
465826,
},
["The Reel Deal"] = {
465823,
465825,
},
["Warp Blood"] = {
465827,
465830,
467906,
467937,
},
["[DNT] Scenario - Generic Object Interact - Credit"] = {
465831,
},
["Porcine Tenacity"] = {
465832,
},
["Colossal Clash"] = {
465833,
465837,
465863,
465872,
465873,
468234,
469580,
469778,
469781,
469784,
469847,
470032,
470034,
470044,
473201,
473202,
1218441,
1219076,
1220626,
1220627,
1222074,
1222076,
},
["High Priest [DNT]"] = {
465834,
465987,
},
["Summon Ingredient Quest Giver [DNT]"] = {
465838,
},
["Maintain Ingredient Quest Giver [DNT]"] = {
465839,
},
["Crabby"] = {
465844,
465845,
},
["Play Scene [ARS]"] = {
465846,
},
["Bombshell"] = {
465847,
466007,
1219588,
1219627,
1219628,
},
["[DNT] Temporal Distortion"] = {
465850,
467888,
1221671,
1235851,
},
["Dummy plant attack"] = {
465852,
},
["\"Dogg-Saron\" Costume"] = {
465854,
},
["Coalesce Blood"] = {
465862,
465866,
465867,
469088,
469092,
},
["[DNT] Start conversation"] = {
465868,
465892,
466057,
466257,
466321,
471277,
471278,
471279,
471280,
472425,
472426,
472807,
472879,
472945,
472969,
1218070,
1238280,
1262498,
1270387,
1272379,
1272449,
1286080,
1286259,
1286262,
1286412,
1286420,
1286979,
1287001,
1287052,
1287053,
1287308,
1287313,
1287340,
1287344,
1287346,
1287400,
1287467,
1291363,
1291364,
1292906,
1322752,
},
["Arathi Cannon"] = {
465869,
},
["Caustic Spit"] = {
465870,
},
["Blood Blast"] = {
465871,
},
["Event if Player drops off before accepting quest [DNT]"] = {
465877,
},
["Launch Ethereals"] = {
465880,
468532,
468534,
468535,
468536,
469036,
1214124,
},
["Destructive Roar"] = {
465881,
},
["[DNT] Summon Beholder"] = {
465883,
},
["Arathi Entertainer's Flame"] = {
465887,
465888,
466386,
1231504,
},
["[DNT][DNT] Roasts and Boasts Contribution"] = {
465890,
},
["[DNT] Check Death Knights"] = {
465895,
},
["[DNT] Check Monks"] = {
465896,
},
["[DNT] Check Demon Hunters"] = {
465897,
},
["[DNT] Check Evokers"] = {
465898,
},
["[DNT] - Destroy Item"] = {
465899,
465900,
466037,
466038,
},
["On Dance Proc (DNT)"] = {
465902,
465903,
},
["Burning Gale"] = {
465904,
466375,
466888,
467040,
467041,
469611,
472124,
1217795,
},
["[DNT] Despawn Oil and Smoke"] = {
465906,
},
["[DNT] Cosmic Void"] = {
465908,
},
["Gravi-Gunk"] = {
465917,
},
["Big Bad Buncha Bombs"] = {
465938,
465952,
466029,
466148,
467373,
467374,
467934,
1223862,
1223946,
1224115,
1230353,
},
["Gravi-Grip"] = {
465942,
465950,
465951,
465955,
465958,
466048,
466051,
},
["Flaming Updraft"] = {
465954,
465956,
466556,
466559,
},
["Ignited Embers"] = {
465957,
467120,
472118,
472121,
},
["[DNT] Generic Large Creature Poof"] = {
465959,
},
["[DNT] Bronze Vertical Impact"] = {
465960,
},
["[DNT] Bronze Nova Low"] = {
465965,
},
["Charge Batteries"] = {
465966,
},
["[DNT] Talking Head: Scenario"] = {
465970,
472129,
472131,
472132,
472134,
472135,
472136,
472137,
472138,
472139,
472140,
472141,
472142,
472143,
472144,
472145,
1215804,
1215805,
1215808,
1215811,
1215812,
},
["Turbo Bolt"] = {
465978,
465980,
465982,
466088,
466121,
1219724,
},
["Lucky 7 Reels"] = {
465983,
},
["Eco-Friendly"] = {
465989,
466763,
1214248,
1215326,
1223339,
},
["[DNT] Teleport to Netherstorm"] = {
465993,
},
["[DNT] Scrubbing"] = {
465995,
},
["[DNT] Fixate Enabled"] = {
465997,
},
["Crimson Armored Growler"] = {
465999,
},
["Darkfuse Chompactor"] = {
466000,
},
["Blackwater Bonecrusher"] = {
466001,
},
["Violet Armored Growler"] = {
466002,
},
["[DNT] Trigger Radius"] = {
466008,
},
["Flarendo the Furious"] = {
466011,
},
["Thunderdrum Misfire"] = {
466012,
},
["Ochre Delivery Rocket"] = {
466013,
},
["Steamwheedle Supplier"] = {
466014,
},
["The Topskimmer Special"] = {
466016,
},
["Innovation Investigator"] = {
466017,
},
["Darkfuse Demolisher"] = {
466018,
},
["Blackwater Shredder Deluxe Mk 2"] = {
466019,
},
["Personalized Goblin S.C.R.A.P.per"] = {
466020,
},
["Violet Goblin Shredder"] = {
466021,
},
["Venture Co-ordinator"] = {
466022,
},
["Asset Advocator"] = {
466023,
},
["Bilgewater Bombardier"] = {
466024,
},
["Margin Manipulator"] = {
466025,
},
["Salvaged Goblin Gazillionaire's Flying Machine"] = {
466026,
},
["Darkfuse Spy-Eye"] = {
466027,
},
["Mean Green Flying Machine"] = {
466028,
},
["[DNT] Idol Disabled"] = {
466032,
},
["[DNT] Torch Disabled"] = {
466033,
},
["[DNT] Cap Disabled"] = {
466034,
},
["Respecting the Theater"] = {
466035,
},
["Undead Dog Breath"] = {
466043,
},
["Corpsefire"] = {
466044,
466045,
},
["Concentrate Surge"] = {
466050,
},
["Brann Bronzebeard"] = {
466052,
},
["Robot"] = {
466053,
},
["Void Excursion [DNT]"] = {
466055,
},
["Gravitational Shift"] = {
466056,
},
["Summon Void Glass"] = {
466059,
},
["Deathfire Burst"] = {
466060,
},
["X-treme Fire Blaster"] = {
466067,
466068,
466069,
471703,
},
["Slime Hat"] = {
466070,
},
["Summon Void Shards"] = {
466074,
},
["name :D"] = {
466082,
},
["On Combat Proc (DNT)"] = {
466085,
466090,
466092,
1284750,
},
["Spell: 12.0 Housing - Prototype - NPCs Interact - Ad on Aura - Play with Dog (Hufton)"] = {
466099,
},
["Musken Charge"] = {
466101,
466102,
},
["Activate Defenses"] = {
466105,
},
["Cherry Bomb"] = {
466110,
466112,
466119,
466180,
},
["Red Chip Defense"] = {
466114,
466162,
466163,
466184,
466281,
466292,
466360,
466363,
466399,
466439,
466450,
466458,
466461,
466478,
},
["Carrying Shipment"] = {
466115,
466567,
},
["[DNT] Lightning Floor Visuals"] = {
466120,
1225007,
},
["AI Brains - UseStanding Breakable (DNT)"] = {
466125,
},
["[DNT] Invisible Walls Visuals"] = {
466127,
},
["[DNT]Taskmaster Captain Say Random"] = {
466130,
},
["On Quest Accept - Outcast Hizfran"] = {
466131,
466318,
},
["Delver's Gob-Trotter"] = {
466133,
},
["[DNT] Summon Mishi"] = {
466135,
466267,
466268,
466274,
466275,
466510,
466512,
471376,
471561,
472871,
472872,
1213888,
1213889,
1222138,
1222139,
1222171,
1222172,
1238131,
1239771,
1239772,
1240186,
1240209,
1258272,
1258274,
1292881,
1292883,
1293409,
1293410,
},
["Ask Lorewalker Cho a Question"] = {
466138,
},
["Prized Gladiator's Fel Bat"] = {
466144,
},
["Vicious Electro Eel"] = {
466145,
466146,
},
["Biggest Baddest Bomb Barrage"] = {
466151,
1218546,
1218550,
1218554,
1218556,
},
["Bad Belated Boom"] = {
466153,
},
["Blast Burns"] = {
466154,
},
["Sapper's Satchel"] = {
466155,
466158,
},
["[DNT] Spawn Crystal With Delay"] = {
466157,
},
["[DNT] Check Crystals"] = {
466159,
},
["Residual Crystal Energy"] = {
466160,
},
["1500-Pound \"Dud\""] = {
466165,
466185,
466204,
466248,
466251,
468190,
468200,
},
["Blue Chip Defense"] = {
466167,
466168,
466174,
466205,
466284,
466285,
466288,
},
["Gold Chip Defense"] = {
466170,
466171,
466176,
466209,
466238,
},
["Purple Chip Defense"] = {
466172,
466173,
466175,
466207,
466278,
466280,
},
["Bluedoo"] = {
466179,
},
["Curse of Boils"] = {
466182,
466186,
466187,
466191,
},
["Thunder Punch"] = {
466188,
466189,
466190,
466197,
},
["FX - Test - ScreenEffect - Brennan"] = {
466192,
},
["AI Brains - Sit Breakable (DNT)"] = {
466194,
},
["Kill Credit - Priest Ritual"] = {
466198,
474705,
474707,
},
["AI Brains - Eat  Breakable (DNT)"] = {
466201,
},
["AI Brains - Kneel - Breakable (DNT)"] = {
466202,
},
["AI Brains - Talk - Breakable (DNT)"] = {
466206,
},
["AI Brains - Idle - Breakable (DNT)"] = {
466208,
1284803,
1284809,
},
["AI Brains - Kneel + UseStanding Breakable (DNT)"] = {
466210,
},
["Channeling Void Essence"] = {
466212,
},
["AI Brains - WALean Breakable (DNT)"] = {
466213,
},
["AI Brains - Read Breakable (DNT)"] = {
466215,
},
["[DNT] Jump to hiding spot"] = {
466221,
},
["AI Brains - Fishing Breakable (DNT)"] = {
466222,
},
["Boomballing"] = {
466225,
},
["Choice Menu [DNT]"] = {
466226,
},
["Hole Flag"] = {
466231,
},
["Clear All [DNT]"] = {
466232,
1230199,
},
["Wire Transfer"] = {
466235,
1218418,
1218419,
},
["[DNT] Cast on Player - Jump and Hide"] = {
466237,
},
["Trash Collection"] = {
466239,
466244,
470445,
470446,
},
["Gray"] = {
466241,
},
["Focused Detonation"] = {
466246,
1217291,
},
["[DNT][DNT] Daily Hint Timeout"] = {
466250,
},
["[DNT][DNT] Daily Hint"] = {
466253,
},
["Knockback 499"] = {
466260,
},
["Dark Iron Bombs"] = {
466265,
},
["[DNT][DNT] Rain"] = {
466271,
},
["Detangle"] = {
466282,
},
["[DNT] Teleport to Vol'dun"] = {
466287,
466289,
},
["Explosive Drive"] = {
466290,
},
["[DNT] Rollable Garbage"] = {
466295,
466300,
},
["[DNT] More Rubbish"] = {
466297,
},
["[DNT] Teleport to Crucible of Storms"] = {
466301,
473064,
},
["Learn Warband Map to Everywhere All At Once (DNT)"] = {
466302,
466304,
},
["Zapbolt Visual 50% Alpha [DNT]"] = {
466305,
},
["[DNT] Avoidance Warning"] = {
466306,
},
["[DNT]Barrel of Tar Kill Credit"] = {
466309,
},
["Move Spot 01  (DNT)"] = {
466310,
},
["[DNT] Dormant"] = {
466315,
469698,
},
["[DNT] Show teleport option"] = {
466320,
},
["[DNT] Summon and sit in bench vehicle"] = {
466322,
466323,
1258858,
1258860,
},
["[DNT] Summon Bench"] = {
466324,
1239703,
1248059,
1289549,
},
["Return to the Story"] = {
466325,
},
["Electrified Lock"] = {
466327,
1222872,
1222876,
1222877,
1222878,
},
["Zagging Zizzler"] = {
466338,
},
["Scatterblast Canisters"] = {
466340,
466345,
466419,
471603,
1213156,
},
["Fused Canisters"] = {
466341,
466344,
466489,
466577,
},
["Tick-Tock Canisters"] = {
466342,
466578,
466580,
466581,
1223680,
1229328,
},
["Line Is Open (DNT)"] = {
466346,
},
["[DNT][DNT] Cosmetic - Hold Drink"] = {
466347,
},
["Move Spot 02  (DNT)"] = {
466348,
},
["Move Spot 03  (DNT)"] = {
466349,
},
["Move Spot 04  (DNT)"] = {
466350,
},
["Move Spot 05  (DNT)"] = {
466351,
},
["Radiant Presence"] = {
466352,
},
["Ping Line Owner (DNT)"] = {
466353,
},
["(DNT) Talk to Jazz Kill Credit"] = {
466358,
},
["Rocket Line Trigger"] = {
466359,
},
["[DNT] Idle"] = {
466361,
},
["Moment of Twilight"] = {
466371,
},
["Head Honcho"] = {
466376,
466679,
468927,
471055,
1215785,
1218994,
1221858,
1222407,
},
["Moxie"] = {
466377,
466385,
},
["Taking Charge"] = {
466378,
466433,
},
["Volcanic Stone"] = {
466382,
470646,
470661,
470662,
470663,
470664,
470666,
},
["Arrived in Line (DNT)"] = {
466383,
},
["Portal to K'aresh"] = {
466384,
},
["[DNT] Big Wind"] = {
466389,
},
["[DNT]Crash Lightning"] = {
466392,
},
["[UNUSED] Fire Laser"] = {
466397,
},
["Well Fed & Inspired"] = {
466400,
},
["[DNT] Soul"] = {
466401,
},
["[DNT]Faerin Summon 1"] = {
466402,
},
["[DNT] Maw 1"] = {
466403,
},
["[DNT]Faerin Tour 1 Maintain Summons"] = {
466404,
},
["[DNT] Maw 2"] = {
466405,
},
["Move Spot 06  (DNT)"] = {
466406,
},
["[DNT]Cancel Faerin Summon 1"] = {
466407,
},
["Move Spot 07  (DNT)"] = {
466408,
},
["[DNT] Item"] = {
466409,
},
["Move Spot 08 (DNT)"] = {
466410,
},
["Move Spot 09 (DNT)"] = {
466412,
},
["Move Spot 10 (DNT)"] = {
466413,
},
["[DNT] Success"] = {
466414,
1266956,
1266958,
},
["[DNT] Spirit Satisfied"] = {
466415,
},
["Ephemeral Stasis"] = {
466417,
466466,
},
["Line Advertisement (DNT)"] = {
466418,
466426,
},
["Unstable Rocket"] = {
466423,
466481,
},
["Line Holder (DNT)"] = {
466424,
},
["Hotel Line Trigger"] = {
466425,
},
["[DNT] Clear Cooldowns"] = {
466428,
},
["Stink Cloud"] = {
466429,
},
["Black Blood Bite"] = {
466432,
},
["Lock Rewired"] = {
466441,
1222871,
1222873,
1222874,
1222875,
},
["Head Honcho: Mug"] = {
466459,
},
["Head Honcho: Zee"] = {
466460,
},
["[DNT] Xal'aport"] = {
466463,
466465,
},
["Unstable Rocketpack"] = {
466464,
},
["Frostshatter Boots"] = {
466470,
466476,
1221079,
1223236,
1232971,
},
["[DNT]Brewston Area Trigger Kill Credit"] = {
466474,
},
["Frostshatter Spear"] = {
466477,
466480,
1224674,
},
["[DNT]Ping Faerin when Meeting Brewston"] = {
466479,
},
["Ethereal Ghost Vis [DNT]"] = {
466482,
},
["[DNT]Bag of Parcels Spawntracking Credit"] = {
466483,
},
["[DNT] Cosmetic - Fire Wings, Small"] = {
466487,
466488,
},
["[Do not Use][DNT]Spinning Strike"] = {
466490,
466547,
466561,
466568,
466569,
466570,
466616,
468154,
},
["Molten Hand"] = {
466492,
466493,
},
["Hydra Chill"] = {
466495,
},
["[ph] Detonate Bomb"] = {
466497,
},
["Shadow Word: Nemesis"] = {
466502,
466504,
470604,
},
["Defibrillators"] = {
466506,
},
["Detonate Fire Bomb"] = {
466507,
},
["Stormfury Finger Gun"] = {
466508,
466509,
467253,
470245,
1221302,
1223254,
1225931,
1225933,
},
["Stormfury Cloud"] = {
466515,
466516,
466517,
468052,
471023,
471031,
},
["Molten Gold Knuckles"] = {
466518,
466519,
467201,
},
["[DNT] Teleport to Drustvar"] = {
466522,
466523,
1238159,
1238160,
},
["Metal Sheet"] = {
466524,
},
["Hype the Band"] = {
466527,
466534,
1218082,
1218083,
},
["Inspired Champion"] = {
466529,
},
["Goblin-guided Rocket"] = {
466532,
467379,
467380,
467381,
467418,
468817,
1216188,
},
["Unstable Crawler Mines"] = {
466536,
466537,
466538,
466539,
466540,
466541,
466573,
466597,
469061,
469062,
472061,
472339,
472446,
472458,
},
["[DNT]Speak With Citizen"] = {
466543,
},
["Ping Golem - Deliver Crates [DNT]"] = {
466548,
},
["[DNT]Guardian Faerin Leaves"] = {
466551,
},
["AI Brains - Rude (DNT)"] = {
466553,
},
["I Am a Gnome"] = {
466554,
},
["Cleanup After Cutscene FWO [DNT]"] = {
466557,
},
["[Do not Use][DNT]PH.Donut Shaped"] = {
466563,
},
["Ping Golem - Pick Up Crates [DNT]"] = {
466564,
},
["Flail Arms"] = {
466566,
},
["Ping Golem - Open Slime Valve [DNT]"] = {
466572,
},
["Lil'Doomy"] = {
466575,
},
["Lil'Kaz"] = {
466576,
},
["[DNT] Check for Tichs"] = {
466582,
},
["Reset Phase + Teleport out of Vault [DNT]"] = {
466584,
},
["[DNT][DNT] Cloudy"] = {
466587,
},
["Electric Bolt"] = {
466588,
},
["Explosive Ordnance Disposal"] = {
466590,
466591,
466592,
},
["Toss Egg"] = {
466593,
1284661,
},
["[DNT] All Complete"] = {
466598,
},
["Void Laser"] = {
466602,
},
["[ph] Void Triple Laser Line"] = {
466605,
},
["Activating..."] = {
466614,
466894,
466912,
},
["Protective Plating"] = {
466615,
471500,
},
["[DNT]Ping Mage to Open Portal"] = {
466617,
},
["Teleport to the Arathi Highlands"] = {
466618,
},
["KCtP: Creating Portal [DNT]"] = {
466621,
},
["Worldsoul Memory Dismount [DNT]"] = {
466623,
},
["Shredder Fuel"] = {
466628,
466644,
466649,
},
["[DNT][Do not use]Wreckless Leap"] = {
466633,
466664,
1216863,
1216864,
1216865,
1216866,
},
["[DNT] Ping Cho"] = {
466635,
468385,
468386,
472966,
},
["[DNT]Geyarah Wall Walk"] = {
466636,
},
["[DNT]Geyarah Walk Kill Credit"] = {
466637,
},
["[DNT]Faerin Summon 2"] = {
466641,
},
["[DNT]Faerin Tour 2 Maintain Summons"] = {
466642,
},
["[DNT]Cancel Faerin Summon 2"] = {
466643,
},
["Vexie's Pit Whistle"] = {
466646,
},
["RP Chat Bubble on Arathi Crafter"] = {
466648,
},
["Teleport: Tanaris"] = {
466651,
},
["Pitbot Geardo"] = {
466652,
},
["Fuel Low"] = {
466654,
},
["Fuel Empty"] = {
466656,
},
["Void Rocket Barrage"] = {
466657,
466659,
466660,
466661,
},
["[Do not Use][DNT]PH.Cone"] = {
466667,
466702,
466714,
467733,
469669,
},
["Scrapfield 9001"] = {
466671,
},
["Scrapfield Vortex"] = {
466673,
},
["Portal to Stormsong Valley"] = {
466678,
},
["House of Cards"] = {
466680,
466681,
},
["Race Times: Skyrocketing Sprint"] = {
466683,
},
["Race Times: The Heaps Leap"] = {
466684,
},
["Race Times: Scrapshop Shot"] = {
466685,
},
["Race Times: Rags to Riches Rush"] = {
466686,
},
["Chromebustible Bomb Suit"] = {
466693,
466810,
1217184,
},
["Slime Spout [DNT]"] = {
466694,
},
["Melt Down"] = {
466695,
466703,
466710,
},
["Faceless One [DNT]"] = {
466696,
472211,
472212,
1215309,
},
["Ping Golem - Defend Gart[DNT]"] = {
466697,
},
["[DNT]Leaving Fight STRING ID"] = {
466698,
},
["Ping Golem - Follow [DNT]"] = {
466699,
},
["Charge Echo"] = {
466700,
},
["[DNT]Danath Start Conversation"] = {
466701,
},
["[DNT]Cancel Faerin Summon After Fight"] = {
466705,
},
["Phase Two"] = {
466706,
1293480,
1293481,
},
["Jetpack to Exotics Market"] = {
466707,
470853,
},
["[DNT]Ping Guardian Faerin"] = {
466708,
},
["Old God"] = {
466712,
467277,
467284,
472348,
1237902,
},
["[DNT] K'aresh Trust Renown Unlock"] = {
466720,
},
["Sentry Totem"] = {
466721,
466724,
466910,
466922,
466997,
467010,
471707,
471718,
473632,
473633,
474294,
474297,
474300,
474696,
},
["Blowout!"] = {
466722,
468026,
470405,
1221231,
},
["Dumpster Dive"] = {
466725,
466737,
466742,
466743,
},
["Conversation send if Condition Met [DNT]"] = {
466727,
467398,
467515,
1216768,
1216903,
1220523,
1223609,
1224578,
},
["[DNT] Leave"] = {
466729,
},
["Path of the Chosen"] = {
466732,
466734,
466735,
466736,
467321,
471455,
471456,
472234,
472259,
1233662,
1237819,
},
["[DNT]Thoradin's Wall Send Event"] = {
466741,
},
["[DNT]Danath Faerin Wall Tracker Kill Credit"] = {
466744,
},
["Junkyard Smash"] = {
466750,
},
["Venting Heat"] = {
466751,
466752,
1216775,
1228032,
},
["Shatter Cave Entrance"] = {
466755,
},
["Kill Credit: Cave Collapse DNT"] = {
466757,
},
["Goblin Escape"] = {
466758,
},
["Beta Launch"] = {
466765,
},
["Ensemble: Prowler's Midnight Headgear"] = {
466766,
},
["[ph] Intermission Start Push"] = {
466767,
466780,
1225050,
},
["Red Casino Chip"] = {
466768,
466770,
},
["Ve'nari Communicator"] = {
466769,
466817,
467242,
467243,
},
["RP Chat Bubble on Angorla"] = {
466773,
},
["Ensemble: Prowler's Azure Headgear"] = {
466775,
},
["Ensemble: Prowler's Sepia Headgear"] = {
466776,
},
["Ensemble: Prowler's Grassy Headgear"] = {
466777,
},
["Ensemble: Prowler's Cloudy Headgear"] = {
466778,
},
["Ensemble: Prowler's Deep Headgear"] = {
466779,
},
["Ensemble: Prowler's Camo Headgear"] = {
466781,
},
["Ensemble: Prowler's Brick Headgear"] = {
466782,
},
["Ensemble: Prowler's Lively Headgear"] = {
466783,
},
["Ensemble: Prowler's Faded Headgear"] = {
466784,
},
["Ensemble: Prowler's Icy Headgear"] = {
466785,
},
["Ensemble: Prowler's Pink Headgear"] = {
466786,
},
["Ensemble: Prowler's Carrot Headgear"] = {
466787,
},
["Blue Casino Chip"] = {
466788,
466795,
},
["Ensemble: Prowler's Rosy Headgear"] = {
466789,
},
["Ensemble: Prowler's Plum Headgear"] = {
466790,
},
["Ensemble: Prowler's Crimson Headgear"] = {
466791,
},
["Ensemble: Prowler's Violet Headgear"] = {
466792,
},
["Ensemble: Prowler's Aquatic Headgear"] = {
466793,
},
["Ensemble: Prowler's Snowy Headgear"] = {
466796,
},
["Ensemble: Prowler's Sunny Headgear"] = {
466797,
},
["Purple Casino Chip"] = {
466798,
466801,
},
["Gold Casino Chip"] = {
466803,
466805,
},
["Chaos-Forged Gryphon"] = {
466811,
},
["Chaos-Forged Hippogryph"] = {
466812,
},
["[DNT]Phase Out Marrin Conversation"] = {
466813,
466816,
},
["[DNT]Phase Out Faerin Gives Chase"] = {
466814,
466818,
},
["[DNT]Start Marrin Conversation"] = {
466815,
},
["[DNT] Ping Guardian Earthen"] = {
466822,
472058,
},
["Experimental Vials"] = {
466825,
466828,
466829,
466830,
466833,
466839,
466844,
466847,
466848,
},
["[DNT] Debug Active Bikers"] = {
466826,
},
["`Launch"] = {
466827,
},
["Ping Golem - Golem Breaks [DNT]"] = {
466831,
},
["Start Conversation + Ping Guardian [DNT]"] = {
466832,
},
["Shock Barrage"] = {
466834,
466955,
},
["Power Smash"] = {
466835,
466836,
466837,
472215,
},
["Chaos-Forged Dreadwing"] = {
466838,
},
["Chaos-Forged Wind Rider"] = {
466845,
},
["Windworn"] = {
466846,
},
["Cleanup Crew"] = {
466849,
},
["Plunk"] = {
466852,
466856,
},
["I'm In The Band!"] = {
466854,
},
["Lights!"] = {
466855,
474164,
474173,
474177,
474178,
},
["[DNT]Cancel Combat Phase"] = {
466861,
},
["[ph] Beam Trigger"] = {
466862,
},
["Summon Invasive Worms [DNT]"] = {
466864,
},
["Echoing Chant"] = {
466866,
},
["Avian Specialization"] = {
466867,
},
["Breath of Shadow"] = {
466868,
467218,
467220,
472217,
},
["Spotter's Mark"] = {
466872,
471429,
1215057,
1219616,
1223759,
},
["Add Keystone Affix: Xal'atath's Bargain: Ascendant"] = {
466873,
},
["Add Keystone Affix: Xal'atath's Bargain: Voidbound"] = {
466874,
},
["Add Keystone Affix: Xal'atath's Bargain: Oblivion"] = {
466875,
},
["Add Keystone Affix: Xal'atath's Bargain: Devour"] = {
466876,
},
["Add Keystone Affix: Xal'atath's Guile"] = {
466877,
},
["Sea Squall"] = {
466878,
466893,
},
["Add Keystone Affix: Challenger's Peril"] = {
466879,
},
["[DNT] Floating Projections Bronze Effects"] = {
466884,
},
["Black Bloodstream"] = {
466889,
467031,
},
["More Trianbell"] = {
466897,
},
["Backup Vocals"] = {
466898,
},
["Spell Cast if Condition Met [DNT]"] = {
466899,
467244,
474043,
474202,
1225180,
1225184,
1225185,
},
["Roadie Operations"] = {
466900,
},
["Harrier's Cry"] = {
466904,
},
["Loose Grip On Reality"] = {
466905,
},
["Stimulant"] = {
466908,
466929,
},
["NO ENCORES"] = {
466911,
466915,
470469,
},
["Runecaster's Eye"] = {
466916,
466917,
470857,
470864,
470865,
470892,
471858,
472051,
473750,
473751,
},
["[DNT] Floating Projections Area Trigger"] = {
466923,
467067,
},
["N.U.K.U.L.A.R Device"] = {
466925,
466927,
467520,
},
["Kill credit [DNT]"] = {
466928,
1214242,
1219736,
1272184,
},
["[ph] Stop Belt Periodic"] = {
466933,
},
["Mulligan"] = {
466934,
},
["[Do not Use][DNT]Ferocious Groundbreaker"] = {
466935,
468196,
471730,
471748,
471848,
},
["Play Scene [GTS]"] = {
466936,
},
["Emergency Teleporter"] = {
466946,
},
["Bail Out!"] = {
466949,
},
["[DNT]Update Phase Self"] = {
466952,
},
["[DNT]Phase out Faerin"] = {
466953,
},
["Ego Check"] = {
466956,
466958,
467011,
1222542,
1223995,
1225926,
},
["Faulty Zap"] = {
466961,
466979,
466984,
466989,
467020,
467044,
467048,
467075,
467108,
467113,
467123,
467131,
467133,
},
["[DNT] Maintain Phase"] = {
466962,
},
["Gold Knuckles"] = {
466976,
},
["RP Chat Bubble on Goblin Crafter"] = {
466988,
},
["[DNT]Ready 1H Breakable"] = {
466993,
},
["Sludge Pulse"] = {
466994,
467000,
},
["Accept Gazlowe Quest [DNT]"] = {
466995,
},
["Launch Quest [DNT] NOT USED"] = {
466996,
},
["[DNT]Flagging Loyalist"] = {
466998,
},
["[DNT]Frightened Citizen"] = {
466999,
},
["[DNT]Destroy Weapon Caches"] = {
467001,
},
["Void Surging"] = {
467007,
},
["Ping Golem - Into Workshop[DNT]"] = {
467009,
},
["[DNT] Stone"] = {
467014,
},
["[DNT] Collect Legal Papers"] = {
467016,
},
["[DNT] Collect Legal Book"] = {
467017,
},
["[DNT] Collect Battle Plan"] = {
467018,
},
["[DNT] Moving Stone"] = {
467019,
},
["[DNT]Ambush Faerin Phase"] = {
467022,
},
["Generic - Alpha 0% [DNT]"] = {
467023,
},
["Kaja'Cola Carrier"] = {
467024,
1214434,
1214698,
1214699,
1214700,
1214703,
1214705,
1214707,
1248402,
},
["Goblomagnetic Bouncing Grenade"] = {
467026,
1215588,
1215594,
1215598,
1215627,
1215659,
1215795,
1215796,
1215797,
1215798,
1215799,
1215800,
1219018,
},
["[DNT]Phase Out Ambush"] = {
467027,
},
["Impact Conversion Matrix"] = {
467029,
1215304,
1215308,
1215341,
1215359,
1215426,
1215530,
1215542,
1215587,
1215631,
1215861,
1215863,
1215864,
1215919,
1215921,
1215928,
1216075,
},
["Egg Fire"] = {
467032,
},
["L00T RAID-R"] = {
467033,
468187,
468233,
473679,
1213486,
1213487,
1213488,
1213493,
1213494,
1213495,
1219068,
},
["Reverse Engineered Goblin Death Bomb"] = {
467034,
1214930,
1214932,
1214972,
1214975,
1214994,
1215105,
1215106,
1215107,
1215108,
1215109,
1215110,
1215111,
1215112,
1215114,
1215115,
1215116,
1215117,
1215118,
1215119,
1215120,
},
["Comically Large Magnet"] = {
467035,
1215268,
1215273,
1215942,
1215946,
1215947,
1215948,
1215950,
1215951,
},
["Biofuel Rocket Gear"] = {
467036,
1214882,
1216676,
1216677,
1216678,
1216680,
1216681,
1216682,
},
["Pinged Augment Chip"] = {
467037,
1214502,
1214796,
1214802,
1214814,
1214827,
1214902,
1214903,
1214904,
1214905,
1214906,
1214907,
1227114,
},
["[DNT] Push Loot: Decoded Notes"] = {
467039,
},
["Carry Garbage (Goblin)"] = {
467043,
},
["Sludge Puddle"] = {
467046,
467051,
},
["Greater Shell Ward"] = {
467054,
},
["Modify Aura Stacks [DNT]"] = {
467062,
},
["Checked Ego"] = {
467064,
1220835,
},
["Reef Rage"] = {
467065,
},
["Drain Crystal"] = {
467069,
},
["Last Embers"] = {
467070,
},
["Ride to Court"] = {
467071,
467072,
467074,
471039,
},
["Goblin Airship: Body Color 01 - Green"] = {
467076,
},
["Ve'nari Package Delivery"] = {
467078,
},
["Goblin Airship: Top 01 - Balloon"] = {
467080,
},
["Goblin Airship: Front 01 - Harpoon"] = {
467081,
},
["Goblin Airship: Back 01 - Pipes"] = {
467082,
},
["Goblin Airship: Wings 01 - Flamethrower"] = {
467083,
},
["Veteran's Warbound Battlegear Drop"] = {
467089,
1224320,
},
["Warband Campsite - Nightfall Sanctum"] = {
467092,
},
["Lingering Voltage"] = {
467094,
467128,
1216966,
1217120,
1217122,
1217126,
1219022,
},
["Fixing Crystal"] = {
467095,
},
["Delve-O-Bot 7001"] = {
467097,
},
["[DNT]Flagging Soldier Visual"] = {
467102,
},
["[DNT]Ready 1H Aura"] = {
467110,
},
["Socket Ring"] = {
467111,
},
["Kill Credit: Socket Ring"] = {
467112,
},
["[DNT] Kill Credit: Unsocket Ring"] = {
467114,
},
["Unsocket Ring"] = {
467115,
},
["Alaenra's Guardian"] = {
467118,
467119,
},
["Forever Chemicals"] = {
467121,
467124,
467138,
},
["[DNT] Dead"] = {
467122,
1256365,
1271891,
},
["Faceless One"] = {
467134,
},
["After Supply Crate, Ping Nearby Creature [DNT]"] = {
467139,
},
["Overcharged Bolt"] = {
467148,
467149,
467150,
},
["Bronze Celebration Title: Classic Enthusiast"] = {
467151,
},
["Bronze Celebration Title: Outland Enthusiast"] = {
467152,
},
["Bronze Celebration Title: Northrend Enthusiast"] = {
467153,
},
["Bronze Celebration Title: Cataclysm Enthusiast"] = {
467154,
},
["Bronze Celebration Title: Pandaria Enthusiast"] = {
467155,
},
["Bronze Celebration Title: Draenor Enthusiast"] = {
467156,
},
["Bronze Celebration Title: Broken Isles Enthusiast"] = {
467157,
},
["Bronze Celebration Title: Zandalar Enthusiast"] = {
467158,
},
["Bronze Celebration Title: Kul Tiras Enthusiast"] = {
467159,
},
["Bronze Celebration Title: Shadowlands Enthusiast"] = {
467160,
},
["Bronze Celebration Title: Dragon Isles Enthusiast"] = {
467161,
},
["Pressing Button"] = {
467162,
},
["[DNT] Stink Smoke"] = {
467163,
},
["[DNT] Sparklesmoke"] = {
467164,
},
["[DNT] Aggro Enemy"] = {
467165,
471559,
1246255,
},
["Bone Thumper Barrage"] = {
467168,
467169,
467170,
467171,
467172,
467173,
467174,
467175,
},
["Bottle Service"] = {
467178,
467179,
467180,
},
["Override Failure"] = {
467185,
},
["Attempt Override"] = {
467186,
},
["[DNT] Dramatic Failure"] = {
467187,
},
["An Egg?"] = {
467188,
},
["[DNT] Bird's Tail Complete"] = {
467196,
},
["[DNT] Show Complete"] = {
467197,
},
["Botanist Ping (DNT)"] = {
467200,
},
["Golden Drip"] = {
467202,
},
["Molten Reign"] = {
467210,
467212,
467213,
467215,
},
["Swift as the Hunt"] = {
467222,
1215315,
1215316,
},
["Solid Gold"] = {
467225,
},
["Placing in Jar"] = {
467228,
},
["Queen in a Jar [DNT]"] = {
467229,
},
["Crap Shoot"] = {
467231,
},
["Summon Queen [DNT]"] = {
467232,
},
["Riddled Darkness"] = {
467234,
467236,
467238,
},
["[DNT]Healing Potion Kill Credit"] = {
467240,
},
["[DNT] Cosmetic - Sleep Zzz Breakable Death Anim"] = {
467245,
},
["Killer Discount"] = {
467246,
467247,
},
["Sigil of the Spellbreaker"] = {
467248,
},
["Mister Pick-Me-Up"] = {
467250,
467251,
474743,
474753,
},
["Slime-Covered!"] = {
467252,
},
["[DNT] Cosmetic Fel Transform"] = {
467254,
},
["Sanity Decrease (DNT)"] = {
467256,
467257,
467258,
},
["Cancel Loose Grip On Reality"] = {
467261,
},
["Lowering Insanity"] = {
467262,
},
["Insanity Break"] = {
467272,
},
["Incinerating"] = {
467273,
},
["Shattering Strikes"] = {
467274,
},
["Explosive Victory"] = {
467285,
467292,
},
["Experimental Go-Pack"] = {
467294,
467295,
469806,
469807,
469809,
469820,
1216418,
},
["[DNT] Cyan Beam"] = {
467296,
},
["Protection (DNT)"] = {
467298,
},
["[DNT]Signet Ring Answer Kill Credit"] = {
467299,
},
["Use the Invention!"] = {
467300,
},
["Spectral Summon"] = {
467302,
467313,
},
["Busted Open!"] = {
467303,
1215801,
},
["[DNT] FX - Hype Hustle!"] = {
467305,
},
["Rushing Wind Kick"] = {
467307,
468179,
1250554,
1250566,
1269159,
},
["Create Invention [DNT]"] = {
467308,
},
["[DNT]Refuge Joseph Say Random"] = {
467311,
},
["Feed the Queen"] = {
467314,
},
["[DNT] Debug - Blaring Drop"] = {
467315,
},
["Jade Empowerment"] = {
467316,
467317,
},
["Incorporeal Feedback"] = {
467319,
},
["[DNT]Alveria STOP PLEASE"] = {
467322,
},
["[DNT]Alveria CALM YOURSELF"] = {
467323,
},
["Ghostly Affliction"] = {
467327,
467336,
467337,
467338,
467391,
},
["Ping Pitz - Golem Breaks [DNT]"] = {
467339,
},
["[DNT] Knife"] = {
467340,
},
["Ingredient B - Invention [DNT]"] = {
467342,
},
["[DNT] Lorewalking Teleport to Capital"] = {
467344,
1238290,
},
["Canisters"] = {
467371,
467372,
1230346,
},
["[DNT] Forging Hammer"] = {
467377,
},
["Place Void Bait"] = {
467384,
},
["Earthen Toolbox"] = {
467392,
},
["Void Boss Explosion"] = {
467393,
},
["Gob-Glider"] = {
467395,
},
["[DNT] Battlefield Creature LOD Cover Spell"] = {
467396,
},
["Compelling Banishment"] = {
467397,
467433,
467434,
467517,
473681,
},
["[DNT] Demon"] = {
467402,
},
["Backtrace the Signal"] = {
467406,
467408,
470518,
470519,
1218636,
1219648,
},
["[DNT] Enforce LOD 1 - Allow Dead"] = {
467416,
},
["[DNT] Enforce LOD 2 - Allow Dead"] = {
467417,
},
["Captured Stalker"] = {
467420,
},
["Creeper Lasso: Area Trigger Dummy"] = {
467421,
},
["Creeper Lasso: Interaction Spell"] = {
467429,
},
["Tagging"] = {
467431,
},
["[DNT] Abandoned"] = {
467435,
},
["Another Happy Landing"] = {
467436,
467438,
467439,
467462,
},
["[DNT] Scenario Completed Aura"] = {
467440,
},
["Cement Shoes"] = {
467441,
1219399,
1219400,
},
["NoCho"] = {
467455,
},
["[DNT] Scenario - Show Player Score"] = {
467456,
},
["Rings of Fire"] = {
467458,
467463,
467464,
},
["Summon Delve-O-Bot 7001"] = {
467465,
467470,
},
["Mister Lock-N-Stalk"] = {
467469,
467485,
1215637,
},
["Yipee!"] = {
467481,
},
["Arathi Crystal Box"] = {
467490,
},
["Precision Blasting"] = {
467492,
},
["Pow-Arr Wash"] = {
467496,
467618,
1220433,
},
["Mass Destruction"] = {
467497,
1215733,
1249423,
1249424,
1249425,
1249433,
1249449,
1249453,
1251237,
},
["Sonic Crush"] = {
467501,
467510,
467560,
467564,
467565,
},
["N.U.K.U.L.A.R Target Painter"] = {
467516,
471518,
},
["Netherward"] = {
467521,
},
["Blaring Drop"] = {
467537,
467580,
467583,
467584,
467991,
467992,
473260,
1217928,
},
["Path of the Waterworks"] = {
467546,
},
["Path of the Azerite Refinery"] = {
467553,
467555,
},
["[DNT]Ping Faerin Soldier and Beggar (LAG)"] = {
467556,
},
["[DNT]Ping Faerin Sermon"] = {
467557,
},
["Dynamo"] = {
467558,
},
["[DNT] Anima Echo w/ Sparkles"] = {
467569,
},
["[DNT] Debug - Clear Mythic Shield"] = {
467573,
},
["Sickening Cloud"] = {
467574,
467576,
},
["11.0.7 Void Zone - Player Control - Take the Reins"] = {
467579,
},
["Volatile Void Shard"] = {
467585,
467587,
},
["Poised to Pounce"] = {
467589,
467593,
},
["Launch Elves"] = {
467590,
467591,
467592,
1214128,
1229053,
1285851,
},
["Void Shard Detonation"] = {
467594,
},
["Zombie Stomp"] = {
467596,
467597,
},
["Shadowforge Torch"] = {
467601,
467607,
467622,
},
["Sound Cannon"] = {
467602,
467606,
467615,
469380,
},
["[DNT] Laser Temp Cosmetics"] = {
467610,
},
["Mind Barrier"] = {
467616,
},
["[DNT] Spellvis for Scent Trail"] = {
467617,
},
["[DNT] End of Any Story"] = {
467625,
},
["Ready to Rip"] = {
467626,
467628,
},
["[DNT] End of Story 01"] = {
467627,
},
["[DNT] End of Story 02"] = {
467629,
},
["[DNT] End of Story 03"] = {
467630,
},
["Aethervision"] = {
467633,
467634,
467636,
},
["Doubling Down"] = {
467635,
},
["Horrible Howl"] = {
467639,
},
["Shadowforge Brazier"] = {
467640,
467643,
467645,
467649,
469950,
},
["The Bell Tolls"] = {
467644,
1232992,
},
["[Do not use][DNT]Whirlwind"] = {
467648,
467653,
467701,
468967,
471719,
471743,
},
["[DNT] Aggro Collector"] = {
467658,
},
["[DNT] Warning Collector"] = {
467660,
},
["Warning Knockback"] = {
467662,
},
["Collector's Warning"] = {
467664,
},
["Swelling Tide"] = {
467665,
},
["Ensemble: Crimson Aspirant's Cloth Armor"] = {
467668,
},
["Ensemble: Crimson Aspirant's Leather Armor"] = {
467669,
},
["Ensemble: Crimson Aspirant's Mail Armor"] = {
467670,
},
["Ensemble: Crimson Aspirant's Plate Armor"] = {
467671,
},
["Ensemble: Crimson Gladiator's Death Knight Armor"] = {
467672,
},
["Ensemble: Crimson Gladiator's Demon Hunter Armor"] = {
467673,
},
["Ensemble: Crimson Gladiator's Druid Armor"] = {
467674,
},
["Ensemble: Crimson Gladiator's Evoker Armor"] = {
467675,
},
["Ensemble: Crimson Gladiator's Hunter Armor"] = {
467676,
},
["Ensemble: Crimson Gladiator's Mage Armor"] = {
467677,
},
["Ensemble: Crimson Gladiator's Monk Armor"] = {
467678,
},
["Ensemble: Crimson Gladiator's Paladin Armor"] = {
467679,
},
["Ensemble: Crimson Gladiator's Priest Armor"] = {
467680,
},
["Ensemble: Crimson Gladiator's Rogue Armor"] = {
467681,
},
["Ensemble: Crimson Gladiator's Shaman Armor"] = {
467682,
},
["Ensemble: Crimson Gladiator's Warlock Armor"] = {
467683,
},
["Ensemble: Crimson Gladiator's Warrior Armor"] = {
467684,
},
["Elite Ensemble: Crimson Gladiator's Death Knight Armor"] = {
467685,
},
["Elite Ensemble: Crimson Gladiator's Demon Hunter Armor"] = {
467686,
},
["Elite Ensemble: Crimson Gladiator's Druid Armor"] = {
467687,
},
["Elite Ensemble: Crimson Gladiator's Evoker Armor"] = {
467688,
},
["Elite Ensemble: Crimson Gladiator's Hunter Armor"] = {
467689,
},
["Elite Ensemble: Crimson Gladiator's Mage Armor"] = {
467690,
},
["Elite Ensemble: Crimson Gladiator's Monk Armor"] = {
467691,
},
["Elite Ensemble: Crimson Gladiator's Paladin Armor"] = {
467692,
},
["Elite Ensemble: Crimson Gladiator's Priest Armor"] = {
467693,
},
["Elite Ensemble: Crimson Gladiator's Rogue Armor"] = {
467694,
},
["Elite Ensemble: Crimson Gladiator's Shaman Armor"] = {
467695,
},
["Elite Ensemble: Crimson Gladiator's Warlock Armor"] = {
467696,
},
["Elite Ensemble: Crimson Gladiator's Warrior Armor"] = {
467697,
},
["Arsenal: Crimson Aspirant's Weapons"] = {
467698,
},
["Arsenal: Crimson Gladiator's Weapons"] = {
467699,
},
["Elite Arsenal: Crimson Gladiator's Weapons"] = {
467700,
},
["Mechanical Suit ZX-11100"] = {
467705,
},
["[DNT]Refuge Point Entrance Kill Credit"] = {
467707,
},
["Diggy Doink"] = {
467709,
},
["[DNT]Aelthayste Walk Event"] = {
467710,
},
["Righteous Strike"] = {
467717,
},
["Bleak Arrows"] = {
467718,
467749,
},
["Take the Reins"] = {
467722,
467833,
467864,
},
["Mechalizard Line"] = {
467734,
467744,
},
["Canonized"] = {
467750,
467759,
467761,
},
["Deploy Mole Machine"] = {
467755,
467756,
467757,
467758,
469955,
471465,
},
["[DNT] Debug - Spawn TRAP (Zero Power)"] = {
467760,
},
["Wayward Vrykul's Lantern"] = {
467767,
472360,
},
["[DNT] Debug - Spawn TRAP (Half Power)"] = {
467770,
},
["Virtuous Vigor"] = {
467771,
},
["New Delve Companion"] = {
467772,
},
["Pious Pursuit"] = {
467773,
467779,
467780,
1224540,
1224541,
},
["Capo's Molten Knuckles"] = {
467774,
473626,
},
["Team Flarendo"] = {
467775,
1221293,
},
["Job's Done!"] = {
467776,
},
["Team Torq"] = {
467783,
1221300,
},
["Overdrive Pylon"] = {
467784,
1215531,
1215548,
1215556,
1215807,
1215819,
1215820,
1215822,
1215823,
1215824,
1222985,
1222986,
1222987,
},
["Gorilla Line"] = {
467785,
},
["Summon Scene (DNT)"] = {
467786,
},
["[DNT] Debug - Spawn TRAP (Near MAX Power)"] = {
467791,
},
["[DNT] Lorewalking Teleport to Drustvar"] = {
467795,
},
["Teleport: The Waterworks"] = {
467798,
},
["Summon Mana Ray"] = {
467806,
},
["Set Keystone Map: Operation: Floodgate"] = {
467808,
},
["[DNT] Lorewalking Teleport to Freehold"] = {
467812,
},
["Intercepting Charge"] = {
467815,
1277785,
},
["[Do not Use][DNT]Chase"] = {
467816,
},
["[DNT] Lorewalking Teleport to Vol'dun"] = {
467825,
},
["11.0.7 Void Zone - Immobilize"] = {
467838,
},
["Summon Golem[DNT]"] = {
467842,
},
["[DNT] Echo Area Visual"] = {
467843,
},
["Oil Coated"] = {
467848,
},
["[DNT] Summon Xal'atath"] = {
467850,
},
["Holding Void Bomb"] = {
467851,
},
["[ph] Detonate Void Bomb"] = {
467854,
},
["Faction Override - Horde (DNT)"] = {
467855,
},
["[DNT] Void Sapperbot - Spawn Cosmetics"] = {
467856,
},
["Take Back the Reins"] = {
467857,
467859,
},
["Sunrise Sudser"] = {
467860,
467865,
467872,
467874,
467979,
467984,
},
["Food Fight"] = {
467862,
467876,
},
["Waggle Dance"] = {
467867,
467977,
467980,
},
["Wastelander Trap"] = {
467869,
},
["[DNT] Kill Guard"] = {
467878,
},
["[DNT] Arcane Shot Cosmetic - Impact"] = {
467881,
},
["Undead Call"] = {
467886,
468018,
468022,
},
["Omnom"] = {
467887,
},
["Penitent Charge"] = {
467890,
467915,
1300843,
1300849,
1300850,
1300851,
1301141,
},
["Gift of the Life-Binder"] = {
467892,
},
["[DNT] Wind Dissolve + Transform Invis Stalker"] = {
467893,
},
["Antorus, the Burning Throne"] = {
467894,
},
["Anti Gravity Zone"] = {
467895,
467898,
},
["Ebon Bowstring"] = {
467897,
},
["Flarendo's Biggest Fan"] = {
467901,
},
["Torq's Biggest Fan"] = {
467903,
},
["ENHANCE"] = {
467904,
467905,
},
["Festering Void"] = {
467907,
},
["Void Claw"] = {
467908,
},
["Bleak Powder"] = {
467911,
467912,
467913,
467914,
467922,
472084,
},
["Poison-Soaked"] = {
467918,
},
["Hotrod Chest"] = {
467920,
},
["Rekindled Duty"] = {
467921,
467932,
467933,
},
["Void Rift Dispel"] = {
467923,
},
["Overstuffed"] = {
467924,
467925,
},
["Livewire"] = {
467926,
467927,
467928,
468021,
472982,
472988,
472993,
473005,
473020,
},
["Sustaining Water"] = {
467931,
},
["Purifying Storm"] = {
467935,
468546,
},
["Mechalizard Defeated"] = {
467940,
},
["Ensemble: Obsidian Aspirant's Cloth Armor"] = {
467943,
},
["Ensemble: Obsidian Aspirant's Leather Armor"] = {
467944,
},
["Ensemble: Obsidian Aspirant's Mail Armor"] = {
467945,
},
["Ensemble: Obsidian Aspirant's Plate Armor"] = {
467946,
},
["Ensemble: Obsidian Gladiator's Death Knight Armor"] = {
467947,
},
["Ensemble: Obsidian Gladiator's Demon Hunter Armor"] = {
467948,
},
["Ensemble: Obsidian Gladiator's Druid Armor"] = {
467949,
},
["Ensemble: Obsidian Gladiator's Evoker Armor"] = {
467950,
},
["Ensemble: Obsidian Gladiator's Hunter Armor"] = {
467951,
},
["Ensemble: Obsidian Gladiator's Mage Armor"] = {
467952,
},
["Ensemble: Obsidian Gladiator's Monk Armor"] = {
467953,
},
["Ensemble: Obsidian Gladiator's Paladin Armor"] = {
467954,
},
["Ensemble: Obsidian Gladiator's Priest Armor"] = {
467955,
},
["Ensemble: Obsidian Gladiator's Rogue Armor"] = {
467956,
},
["Ensemble: Obsidian Gladiator's Shaman Armor"] = {
467957,
},
["Ensemble: Obsidian Gladiator's Warlock Armor"] = {
467958,
},
["Ensemble: Obsidian Gladiator's Warrior Armor"] = {
467959,
},
["Elite Ensemble: Obsidian Gladiator's Death Knight Armor"] = {
467960,
},
["Elite Ensemble: Obsidian Gladiator's Demon Hunter Armor"] = {
467961,
},
["Elite Ensemble: Obsidian Gladiator's Druid Armor"] = {
467962,
},
["Elite Ensemble: Obsidian Gladiator's Evoker Armor"] = {
467963,
},
["Elite Ensemble: Obsidian Gladiator's Hunter Armor"] = {
467964,
},
["Elite Ensemble: Obsidian Gladiator's Mage Armor"] = {
467965,
},
["Elite Ensemble: Obsidian Gladiator's Monk Armor"] = {
467966,
},
["Elite Ensemble: Obsidian Gladiator's Paladin Armor"] = {
467967,
},
["Elite Ensemble: Obsidian Gladiator's Priest Armor"] = {
467968,
},
["Elite Ensemble: Obsidian Gladiator's Rogue Armor"] = {
467969,
},
["Elite Ensemble: Obsidian Gladiator's Shaman Armor"] = {
467970,
},
["Elite Ensemble: Obsidian Gladiator's Warlock Armor"] = {
467971,
},
["Elite Ensemble: Obsidian Gladiator's Warrior Armor"] = {
467972,
},
["Arsenal: Obsidian Gladiator's Weapons"] = {
467973,
467974,
},
["s[DNT] chloe movement force test"] = {
467981,
},
["Rescuing Judge Landro"] = {
467985,
467986,
468007,
468010,
1223583,
},
["Undermine Gangster Disguise"] = {
467987,
},
["[DNT] Codex Spawn Cosmetic Visual"] = {
467989,
},
["Gorilla Defeated"] = {
467993,
},
["Soul Sheer"] = {
467996,
},
["Bubbling Rush"] = {
468002,
},
["[DNT] Sonic Screen FX"] = {
468004,
470394,
},
["[UNUSE]Throw Axe"] = {
468005,
468024,
468032,
},
["Elite Arsenal: Obsidian Gladiator's Weapons"] = {
468006,
},
["[DNT] Codex Overloaded Cosmetic Visual"] = {
468011,
468014,
468015,
468020,
},
["<DNT> Trading Post Credit"] = {
468013,
},
["Back Strapped Missile"] = {
468016,
},
["Runecaster's Stormbound Rune"] = {
468033,
472636,
472637,
},
["Darktide Wavebender's Orb"] = {
468034,
472336,
472337,
},
["Cursed Pirate Skull"] = {
468035,
472228,
472232,
},
["[DNT] Chromie Stabilize Codex"] = {
468036,
},
["Triumphant Satchel of Carved Undermine Crests"] = {
468040,
},
["Ping Bees (DNT)"] = {
468042,
},
["[DNT] Chromie Maintains Codex: Chromie"] = {
468043,
},
["Celebratory Pack of Runed Undermine Crests"] = {
468045,
},
["[DNT] Trading Post Credit"] = {
468047,
1219007,
1288423,
1288435,
},
["Ping Bees Done (DNT)"] = {
468051,
},
["Rallying Bellow"] = {
468053,
468059,
468070,
468134,
468221,
469804,
469832,
470867,
472043,
472044,
472045,
472046,
1251211,
1251464,
1251472,
1283271,
},
["Goblin Grapnel"] = {
468063,
468064,
},
["Junkmaestro's Magnetomech"] = {
468068,
},
["Up and Away"] = {
468073,
},
["Leap from Zeppelin"] = {
468081,
},
["[DNT] Send Event - Q02 Accepted"] = {
468082,
},
["[DNT] Beckon"] = {
468083,
},
["Ensemble: Verdant Aspirant's Cloth Armor"] = {
468085,
},
["Ensemble: Verdant Aspirant's Leather Armor"] = {
468086,
},
["Ensemble: Verdant Aspirant's Mail Armor"] = {
468087,
},
["Ensemble: Verdant Aspirant's Plate Armor"] = {
468088,
},
["Ensemble: Verdant Gladiator's Death Knight Armor"] = {
468089,
},
["Ensemble: Verdant Gladiator's Demon Hunter Armor"] = {
468090,
},
["Ensemble: Verdant Gladiator's Druid Armor"] = {
468091,
},
["Ensemble: Verdant Gladiator's Evoker Armor"] = {
468092,
},
["Ensemble: Verdant Gladiator's Hunter Armor"] = {
468093,
},
["Ensemble: Verdant Gladiator's Mage Armor"] = {
468094,
},
["Ensemble: Verdant Gladiator's Monk Armor"] = {
468095,
},
["Ensemble: Verdant Gladiator's Paladin Armor"] = {
468096,
},
["Ensemble: Verdant Gladiator's Priest Armor"] = {
468097,
},
["Ensemble: Verdant Gladiator's Rogue Armor"] = {
468098,
},
["Ensemble: Verdant Gladiator's Shaman Armor"] = {
468099,
},
["Ensemble: Verdant Gladiator's Warlock Armor"] = {
468100,
},
["Ensemble: Verdant Gladiator's Warrior Armor"] = {
468101,
},
["Elite Ensemble: Verdant Gladiator's Death Knight Armor"] = {
468102,
},
["Elite Ensemble: Verdant Gladiator's Demon Hunter Armor"] = {
468103,
},
["Elite Ensemble: Verdant Gladiator's Druid Armor"] = {
468104,
},
["Elite Ensemble: Verdant Gladiator's Evoker Armor"] = {
468105,
},
["Elite Ensemble: Verdant Gladiator's Hunter Armor"] = {
468106,
},
["Elite Ensemble: Verdant Gladiator's Mage Armor"] = {
468107,
},
["Elite Ensemble: Verdant Gladiator's Monk Armor"] = {
468108,
},
["Elite Ensemble: Verdant Gladiator's Paladin Armor"] = {
468109,
},
["Elite Ensemble: Verdant Gladiator's Priest Armor"] = {
468110,
},
["Elite Ensemble: Verdant Gladiator's Rogue Armor"] = {
468111,
},
["Elite Ensemble: Verdant Gladiator's Shaman Armor"] = {
468112,
},
["Elite Ensemble: Verdant Gladiator's Warlock Armor"] = {
468113,
},
["Elite Ensemble: Verdant Gladiator's Warrior Armor"] = {
468114,
},
["Arsenal: Verdant Gladiator's Weapons"] = {
468115,
468116,
},
["Elite Arsenal: Verdant Gladiator's Weapons"] = {
468117,
},
["Resonant Echoes"] = {
468119,
468120,
472714,
1213814,
1218694,
1221441,
},
["Lost in Thought"] = {
468122,
1293351,
},
["Ask a Question"] = {
468124,
1215711,
1242675,
1263291,
1281995,
1295002,
1295242,
1295250,
1295326,
1322965,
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
["[DNT] Debug - Amplification Sequence"] = {
468132,
},
["[DNT] Tracking: Identified Rogue's Thistle"] = {
468137,
},
["[DNT] Tracking: Identified Banana Rum Berries"] = {
468138,
},
["[DNT] Tracking: Identified Fire Breathing Chili Sac"] = {
468139,
},
["[DNT] Tracking: Identified Koatin's OIl"] = {
468140,
},
["[DNT] Tracking: Identified Deadwind Catfish"] = {
468141,
},
["[DNT] Tracking: Identified Giant Growth Fish"] = {
468142,
},
["[DNT] Tracking: Identified Sholazar Nettles"] = {
468143,
},
["[DNT] Tracking: Identified Highland Crawdaddies"] = {
468144,
},
["Burning Boo-Boo"] = {
468145,
},
["Pouch of Weathered Undermine Crests"] = {
468148,
},
["[DNT] Ping Duelist Boss"] = {
468150,
},
["Satchel of Carved Undermine Crests"] = {
468151,
474279,
},
["Pack of Runed Undermine Crests"] = {
468153,
},
["Glorious Cluster of Gilded Undermine Crests"] = {
468158,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Full Path Version"] = {
468160,
},
["11.1 UM - LS03 - Q02 - CREDIT: Rat Underground Travel"] = {
468161,
},
["Leviathan Axe"] = {
468162,
473656,
},
["Generic - Alpha 0% - No Aggro (30s) [DNT]"] = {
468163,
},
["Hand Over Gallagio Deed"] = {
468171,
470946,
},
["Buckshot Blast"] = {
468173,
468176,
468933,
},
["[DNT] Summon Voidfire"] = {
468178,
},
["Chopped Liver"] = {
468180,
468182,
},
["Reven"] = {
468186,
},
["11.1 UM - LS03 - Q02 - Alley -> Vendor Abbreviated Path Version"] = {
468188,
},
["Rat Burrow - Alpha 0% - No Aggro (30s) [DNT]"] = {
468189,
},
["[DNT] Teleport to Burrow Exit"] = {
468191,
},
["What's That Ticking?"] = {
468193,
},
["Vehicle Knockback"] = {
468203,
},
["Timbered Sky Snake"] = {
468205,
},
["Incendiary Fire"] = {
468207,
468214,
468216,
468223,
468486,
468487,
468489,
468490,
},
["Vulnerability Detected"] = {
468210,
1213370,
1213371,
1213372,
},
["[DNT]Zeppelin"] = {
468212,
},
["Using Invention"] = {
468213,
},
["Timbered Sky Snakelet"] = {
468228,
},
["Slashing Prices"] = {
468229,
},
["Sunken Surge"] = {
468231,
468232,
468250,
},
["[DNT]Switch Phase"] = {
468238,
},
["[Do not Use][DNT]Explosive Smash"] = {
468239,
},
["Throw Leftovers [DNT]"] = {
468241,
},
["Check Location"] = {
468243,
468244,
468419,
468420,
468423,
468424,
},
["Looking for a New Hive Location"] = {
468251,
},
["[Do not Use][DNT]PH.Summon"] = {
468257,
},
["Throw Oil [DNT]"] = {
468259,
},
["Throw Wrench [DNT]"] = {
468265,
},
["Dam!"] = {
468276,
468608,
},
["Put Your Feet Up!"] = {
468290,
},
["Comfy Lawn Chair"] = {
468291,
},
["Unpolished"] = {
468292,
},
["[DNT] Pillow"] = {
468296,
},
["Azeroth's Resolve"] = {
468302,
},
["[DNT]Place Posters Kill Credit"] = {
468305,
},
["11.1 UM - LS03 - Q02 - Vendor -> Alley Abbreviated Path Version"] = {
468306,
},
["[DNT] Teleport to Burrow Entrance"] = {
468308,
},
["Fishcan's Favor"] = {
468311,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Azerite Powder [DNT]"] = {
468313,
},
["\"Applied Mixology\" - Use Azerite Powder Controller [DNT]"] = {
468319,
},
["Explusion Beam"] = {
468326,
},
["Karazhan Syphoner"] = {
468338,
},
["Searching through Pack..."] = {
468340,
},
["[DNT] Hey Everyone"] = {
468346,
},
["Enchanted Spellweave Carpet"] = {
468353,
},
["Mind Hack"] = {
468355,
},
["\"Applied Mixology\" - Use Mana Cell Energy Controller [DNT]"] = {
468356,
},
["\"Applied Mixology\" - Use Void Essence Controller [DNT]"] = {
468357,
},
["Activating Rift"] = {
468366,
},
["Mark of the Hunted"] = {
468370,
468371,
},
["Ride Chair"] = {
468374,
1252023,
1264958,
},
["Conversation Aura: Talk/Question/Salute [DNT]"] = {
468384,
},
["[DNT]Ping Goblin HOA for Chance Say Random"] = {
468389,
},
["The Speaker Scene"] = {
468390,
},
["Pin Cushion"] = {
468392,
},
["[DNT] Subwoofer Visual State"] = {
468396,
},
["Queen's Guardian [DNT]"] = {
468402,
468403,
},
["Brutal Impale"] = {
468405,
},
["Queen Update"] = {
468406,
468410,
},
["Ping Queen"] = {
468413,
},
["Bullseye Windblast"] = {
468421,
468429,
468435,
468444,
474736,
474739,
474749,
474762,
474769,
734277,
1213180,
1251788,
1251798,
1280001,
},
["Ranger's Bullseye"] = {
468426,
},
["Barrel of Goodies"] = {
468432,
468437,
472292,
},
["Billowing Wind"] = {
468439,
468440,
468442,
471805,
1213229,
1213233,
1279961,
1279996,
},
["Bark!"] = {
468449,
1238814,
1241247,
},
["Beyond the Grave"] = {
468450,
1289360,
},
["Sanctum of Domination"] = {
468451,
},
["Bear the Burden"] = {
468454,
},
["[DNT] Despawn Passengers"] = {
468470,
},
["[DNT] Anima Echo v3"] = {
468476,
},
["[DNT] Wayshrine Sparkle"] = {
468480,
},
["Infusing New Energy Drink"] = {
468496,
},
["[DNT] Floating Book Aura"] = {
468497,
},
["Axe Proof"] = {
468501,
},
["[DNT] Soulbinder Boss Cosmetic"] = {
468502,
},
["[DNT] Cultivated Poisons"] = {
468506,
},
["Alleria Windrunner"] = {
468510,
468511,
1236216,
1241842,
1279163,
1279170,
1279171,
1282498,
},
["[DNT] Trading Post Tracking - Photo Booth"] = {
468514,
},
["[DNT] Trading Post Tracking - Vista Point Prop"] = {
468515,
},
["\"Applied Mixology\" - Azerite Powder Use Visual [DNT]"] = {
468516,
},
["[DNT] Aura Animkit - Open -> Stand Loop"] = {
468517,
},
["Miasmal Lash"] = {
468518,
},
["\"Applied Mixology\" - Mana Cell Energy Use Visual [DNT]"] = {
468519,
},
["Vortex Storm"] = {
468520,
468521,
468524,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Mana Cell Energy [DNT]"] = {
468522,
},
["[DNT] Echo Device Missile Cosmetic"] = {
468525,
},
["\"Applied Mixology\" - Void Essence Use Visual [DNT]"] = {
468527,
},
["\"Applied Mixology\" - Finalize the concoction - Kill Credit with Label - Void Essence [DNT]"] = {
468529,
},
["[DNT] Echo Device Trail Scene"] = {
468530,
},
["[DNT] Boost Bunny Aura"] = {
468542,
},
["ReverseCast: Challenge Alpha [DNT]"] = {
468547,
468548,
},
["Ready to Burst"] = {
468549,
},
["[DNT] Trading Post Traker - Anniversary Title Obtained"] = {
468550,
},
["Summon Locus-Walker"] = {
468551,
},
["Repulse"] = {
468561,
1245888,
1250968,
1263528,
1269902,
1332069,
1332070,
},
["Not Quite Dead"] = {
468565,
},
["Forged Hope"] = {
468566,
},
["Ironfel Strike"] = {
468569,
},
["Herald of the Storms"] = {
468571,
},
["Wet"] = {
468573,
},
["Designed Disaster"] = {
468575,
468802,
468818,
468820,
470484,
},
["Shattering Sweep [DNT]"] = {
468576,
468577,
},
["Double Smash"] = {
468579,
468580,
},
["[DNT] Quest End/Abandoned"] = {
468582,
},
["[DNT] Cone Slash"] = {
468583,
},
["Empowering Lash"] = {
468585,
},
["[DNT] Trading Post Tracker - HS Game Complete"] = {
468586,
},
["Naga Curse"] = {
468589,
},
["[DNT] Darkfuse Demolitionist Cosmetic"] = {
468599,
},
["Dam Rubble"] = {
468604,
468606,
},
["Glyph of Tiger Palm"] = {
468605,
},
["Playing Ball [DNT]"] = {
468607,
473392,
1217089,
},
["Glyph Dummy Aura"] = {
468609,
},
["Cleanup After Cutscene MCS [DNT]"] = {
468610,
},
["[DNT]In Chains"] = {
468612,
},
["Leaping Spark"] = {
468613,
468616,
468618,
468619,
468647,
468648,
468844,
468845,
1218598,
},
["Defiant Roar"] = {
468617,
},
["Greater Tear"] = {
468623,
},
["Greater Rip"] = {
468624,
},
["Charged Conduit"] = {
468625,
},
["[DNT] Water Cosmetic"] = {
468628,
},
["[DNT] Set World State"] = {
468629,
},
["KC: Civilian Rescued [DNT]"] = {
468634,
},
["[DNT] Tripwire"] = {
468636,
1242833,
1257118,
},
["[DNT] Tripwire Beam"] = {
468637,
},
["Wastelander Tripwire"] = {
468640,
},
["[DNT]Q01 Belx Proxy Convo"] = {
468641,
},
["[DNT] Ping Tripwire Creator"] = {
468642,
1257120,
},
["[DNT] Attune Fizzle"] = {
468645,
},
["[DNT] Attune Success"] = {
468646,
},
["Disarming Tripwire"] = {
468650,
},
["Black Blood Bombardment"] = {
468651,
470302,
},
["Indicating"] = {
468652,
},
["[DNT]Summon Keets"] = {
468657,
},
["Elemental Carnage"] = {
468658,
468660,
472312,
},
["[DNT]Keets Explsion"] = {
468662,
},
["Elemental Calamity"] = {
468663,
468665,
},
["[DNT]Keets Explosion Do Not Use"] = {
468664,
},
["[DNT]Explosion Effect"] = {
468669,
},
["Blackrock Depths (Normal Raid)"] = {
468675,
468676,
},
["Crabsplosion"] = {
468679,
468680,
},
["[DNT] Attune Explode"] = {
468681,
},
["Augmented Crystal Scanner"] = {
468682,
471161,
},
["Boomerang Wrench"] = {
468691,
},
["Dark Iron Dynamite"] = {
468692,
468795,
468796,
},
["Uncontrolled Destruction"] = {
468694,
469708,
},
["Snakeskin Quiver"] = {
468695,
},
["[DNT]Darkfuse Smuggler Attack"] = {
468699,
},
["Serpentine Strikes"] = {
468701,
1282710,
},
["[DNT] Can See Renzik and Gazlowe End Loc 2"] = {
468702,
},
["Serpentine Ryhthm"] = {
468703,
},
["Serpentine Blessing"] = {
468704,
},
["[DNT] Floating Projections Bronze Effects - Tanaris"] = {
468706,
},
["[DNT] Chromie Changes Codex CDI"] = {
468708,
},
["[DNT]Summon Glizza"] = {
468709,
},
["[DNT]Summon Razi"] = {
468711,
},
["[DNT] Pamsy's Crew"] = {
468712,
},
["[DNT] Chromie Changes Codex CDI - Passenger"] = {
468715,
},
["Icky Sticky Slime"] = {
468716,
468721,
},
["Astral Ignition"] = {
468717,
},
["Balloon Burst (DNT)"] = {
468718,
474648,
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
["Plant Seaforium Charge"] = {
468724,
468726,
},
["Seaforium Charge"] = {
468727,
},
["Mug Taking Charge"] = {
468728,
},
["Gooey Slam"] = {
468730,
468734,
},
["[DNT] Summon Gold-Crazed Creatures"] = {
468731,
},
["Unpacking Lost & Found Chest"] = {
468732,
},
["Hammerfall Horn"] = {
468739,
},
["[DNT] Push Loot: Lost & Found Chest"] = {
468742,
},
["Whirling Stars"] = {
468743,
},
["[DNT] Ping Vrykul Area Trigger"] = {
468744,
},
["Crystalline Force"] = {
468745,
},
["Bazooka Visual (DNT)"] = {
468752,
},
["[DNT] Crystalline Zap Visual"] = {
468753,
},
["Crystalline Zap"] = {
468754,
},
["Bazooka Blast"] = {
468755,
468756,
1225223,
},
["Bazooka Ping (DNT)"] = {
468760,
},
["Splatter Stomp"] = {
468765,
},
["[DNT] Ping Inert Guard Area Trigger"] = {
468786,
},
["Vrykul Spawn [DNT]"] = {
468787,
},
["[DNT] Cosmetic - Rummage Dirt"] = {
468788,
},
["Gigadeath"] = {
468791,
},
["Zee Taking Charge"] = {
468794,
},
["Green Sash"] = {
468797,
},
["Cheating"] = {
468801,
},
["Viscous Upheaval"] = {
468803,
},
["[DNT] Ride Mana Ray"] = {
468804,
470256,
},
["Gigazap"] = {
468811,
468812,
468813,
468815,
468824,
468831,
468863,
469083,
469084,
},
["Blow Up"] = {
468814,
},
["[DNT] Ping Duelists"] = {
468819,
},
["[DNT] Ping Duelists - On Death/Leave Combat"] = {
468821,
},
["Turn Shadow"] = {
468827,
},
["[DNT] Kill Credit: Open Chest"] = {
468834,
},
["[DNT]Q02 Turn In Proxy Convo"] = {
468835,
},
["Leaping Sparks"] = {
468841,
468846,
},
["Cheer on Cast [DNT]"] = {
468847,
},
["Sodie Pop"] = {
468855,
468857,
},
["[DNT]Flag Tracking Quest - Cauldron"] = {
468856,
},
["[DNT]Flag Tracking Quest - Abandoned Toolbox"] = {
468858,
},
["[DNT]Flag Tracking Quest - Unsupervised Takeout"] = {
468859,
},
["[DNT]Flag Tracking Quest - Golf Club"] = {
468860,
},
["[DNT]Flag Tracking Quest - Cocktail"] = {
468861,
},
["[DNT]Flag Tracking Quest - Kaja Cooler"] = {
468864,
},
["[DNT]Flag Tracking Quest - Barbecue"] = {
468865,
},
["[DNT]Flag Tracking Quest - Cards"] = {
468866,
},
["DeLux L-A-Vator"] = {
468868,
},
["[DNT] Use Spring Taxi"] = {
468870,
468871,
},
["Red Asphalt"] = {
468872,
469794,
469829,
1263617,
},
["Summon Vrykul [DNT]"] = {
468876,
469366,
},
["Double Whammy Shot"] = {
468877,
469490,
469491,
469601,
1220398,
1220399,
1220447,
1223085,
},
["Xal'atath teleporting"] = {
468878,
},
["Quake and Quell"] = {
468886,
468907,
468920,
470656,
},
["\"Market Research\" - Hips Stand and Drink [DNT]"] = {
468905,
},
["Memoric Awakening"] = {
468906,
1217307,
},
["[DNT]Summon 3 Minus Slimes"] = {
468910,
},
["[DNT]Summon Random Slimes"] = {
468911,
},
["Ear Splitter"] = {
468915,
},
["[DNT] Stave Bunny - Maintain Summon"] = {
468916,
},
["[DNT] Stave Bunny - Summon"] = {
468917,
},
["[DNT] Start Heaps Arrival Conversation"] = {
468918,
},
["[DNT]Summon 2 Regular Slimes"] = {
468921,
},
["[DNT]Summon 1 Big Slime"] = {
468922,
},
["Relentless Order"] = {
468931,
468935,
},
["Wrench Wallop"] = {
468932,
},
["Sunseeker Mushroom"] = {
468936,
468938,
1280212,
},
["[DNT] Abandoned Quest: Lost & Found"] = {
468937,
},
["[DNT] In Own Plot"] = {
468939,
},
["SILENCE!"] = {
468940,
},
["Unsealing"] = {
468941,
1223691,
1223692,
1265303,
},
["[DNT] Stave Bunny Target - Maintain Summon"] = {
468943,
},
["[DNT] Stave Bunny Target - Summon"] = {
468944,
},
["Vrykul Spawn Memory Test [DNT]"] = {
468950,
},
["[DNT] Teleport Random"] = {
468956,
},
["Look Down"] = {
468957,
},
["Wonder Ball"] = {
468958,
468968,
468970,
473032,
473040,
},
["Astronomical Impact"] = {
468960,
},
["[Do not use][DNT]Ferocious Slam"] = {
468972,
},
["Berserk [DNT]"] = {
468973,
},
["Break It Up"] = {
468979,
468989,
468991,
468995,
470973,
},
["Shrieking Decibels"] = {
468980,
470701,
},
["[DNT] Remove Item: Well-Worn Journal"] = {
468992,
},
["[DNT]Phase Joseph Kill Credit"] = {
468996,
},
["[DNT] Spawn Wave Bunnies"] = {
468998,
},
["Wailing Pipes"] = {
469001,
469002,
},
["Shadowguard Cannon"] = {
469003,
},
["Hail of Stars"] = {
469004,
},
["[DNT] Remove Item: Jade Amulet"] = {
469007,
},
["Shadowguard Skiff"] = {
469011,
},
["[DNT] Remove Item: Potion Bottle"] = {
469013,
},
["Ralia Dreamchaser"] = {
469014,
},
["Maintain Ingredient Quest Giver"] = {
469017,
},
["[DNT] Remove Item: Mechanical Mouse"] = {
469018,
},
["[DNT] Remove Item: Ivory Locket"] = {
469019,
},
["[DNT] Mech Electric VFX"] = {
469022,
1217966,
},
["[DNT] Q07a - Echoes Visible"] = {
469027,
},
["Symphony of Screams"] = {
469030,
},
["Gaze of Terror"] = {
469031,
469032,
},
["Shadow Word: Anxiety"] = {
469034,
469035,
469099,
471266,
471268,
},
["Dread Crescendo"] = {
469038,
},
["Pang of Panic"] = {
469039,
},
["[DNT] Echo Surveyor Blastoff"] = {
469040,
},
["Agonizing Torture"] = {
469041,
469074,
469108,
469117,
469124,
},
["[DNT] Interrupt Proc"] = {
469042,
},
["Searing Shrapnel"] = {
469043,
469052,
472333,
},
["Apply Goblin Mask [DNT]"] = {
469044,
},
["Bronze Celebration Title: Molten Core Prospector"] = {
469046,
},
["Bronze Celebration Title: Karazhan Graduate"] = {
469048,
},
["[DNT] Board Game Cosmetic"] = {
469050,
},
["On Quest Accept - Alleria Windrunner"] = {
469071,
},
["Frozen Shadows"] = {
469072,
},
["[DNT] Battlefield Explosion - Trigger Random Explosion"] = {
469078,
},
["[DNT] Battlefield Explosion - 001"] = {
469089,
},
["Luminous Ward"] = {
469095,
469098,
},
["[DNT] Can Start Q07/08 Conversation"] = {
469096,
},
["[DNT] Start Q07/08 Conversation"] = {
469097,
},
["[DNT] Trigger on Missle"] = {
469100,
},
["[DNT] Battlefield Explosion - 002"] = {
469102,
},
["[DNT] Battlefield Explosion - 003"] = {
469103,
},
["[DNT] Battlefield Explosion - 004"] = {
469104,
},
["Vrykul Rune"] = {
469109,
469111,
},
["[DNT] Battlefield Explosion - 005"] = {
469116,
},
["[DNT]Q09 Proxy Convo"] = {
469118,
},
["Face Melt"] = {
469119,
},
["Crystalline Absence"] = {
469120,
},
["[DNT] Chromie Transforms"] = {
469125,
},
["Power Chord"] = {
469136,
469137,
},
["[DNT] Close to Durzan"] = {
469164,
},
["[DNT] Cancel Close to Durzan"] = {
469165,
},
["\"Market Research\" - Bakishroth Clone Name Change [DNT]"] = {
469171,
},
["[DNT] Tuning Stave Bunny Visual"] = {
469175,
},
["[DNT] Can Start Q010/011 Conversation"] = {
469176,
},
["[DNT] Start Q010/011 Conversation"] = {
469177,
},
["[DNT] Summon Stave"] = {
469178,
},
["[DNT] Maintain - Summon Stave"] = {
469179,
},
["\"An Eye for Trouble\" - Bakishroth the Empowered Flavor Beam [DNT]"] = {
469185,
},
["Mechanical Debris"] = {
469192,
},
["J-16 Buster Rocket Tag"] = {
469196,
},
["[DNT]Q013 Turn In Proxy Convo"] = {
469197,
},
["J-16 Buster Rocket"] = {
469200,
469281,
469282,
},
["Salvage from Above!"] = {
469205,
469408,
},
["[DNT]Chain Beam"] = {
469207,
},
["Brutal Club"] = {
469213,
469214,
469215,
1219406,
1219407,
1219418,
1219419,
},
["[DNT] Visiting Neighbor Plot"] = {
469226,
},
["Cleanup After Cutscene FWT [DNT]"] = {
469240,
},
["Cleanup After Cutscene FID [DNT]"] = {
469241,
},
["Sample Toss"] = {
469242,
469243,
},
["[DNT] Summon Guard"] = {
469244,
},
["[DNT] Ping Big Kinook"] = {
469249,
},
["[DNT] Ping Lorewalker Cho"] = {
469250,
},
["[DNT] Ping Maru"] = {
469251,
},
["[DNT] Ping Reshad"] = {
469252,
},
["[DNT] Ping Jepetto"] = {
469253,
},
["Letters"] = {
469255,
469256,
},
["[DNT] Inert Area Trigger"] = {
469264,
469267,
469268,
469269,
},
["Amped"] = {
469272,
469274,
},
["[DNT] Summon Companion"] = {
469275,
},
["Worthy Sacrifice"] = {
469279,
469283,
},
["Giga Coils"] = {
469286,
469293,
469295,
1219100,
1224378,
},
["[DNT] Leaky Gasket Interact"] = {
469288,
469289,
},
["Giga Blast"] = {
469290,
469326,
469327,
471341,
471619,
1217953,
1218433,
},
["Summon Hyena - Sound Only"] = {
469291,
},
["Summon T0 Slime (3) [DNT]"] = {
469292,
},
["Summon T1 Slime (1) [DNT]"] = {
469294,
},
["Sabotaged Controls"] = {
469297,
1220669,
1220848,
},
["Summon Corpse Bird - Sound Only"] = {
469298,
},
["Spawn Debris"] = {
469300,
469323,
},
["Steed of Liberty"] = {
469304,
},
["Carrying Fireworks"] = {
469307,
},
["[DNT] Combat Role Unset"] = {
469310,
},
["[DNT] No Curio Selected"] = {
469315,
},
["Stand Against Evil"] = {
469317,
},
["Purging Blaze"] = {
469318,
469572,
},
["Fireworks Vehicle"] = {
469319,
},
["Righteous Protection"] = {
469321,
},
["Light's Countenance"] = {
469325,
},
["Ingredient A - Visuals"] = {
469336,
},
["Sacred Strength"] = {
469337,
},
["Infused Cinderbrew"] = {
469338,
},
["Web-Wrapped Axe"] = {
469339,
},
["Shattering Reverb"] = {
469340,
},
["Gravekeeper's Axe"] = {
469341,
},
["Opal Lily"] = {
469342,
},
["Jade Pearl"] = {
469343,
},
["Molten Thunder"] = {
469344,
469346,
1220842,
},
["[DNT] Shadowcrown Suicide Spell"] = {
469354,
},
["Giga Bomb"] = {
469359,
469361,
1218983,
1218984,
1226627,
},
["Charged Giga Bomb"] = {
469360,
469362,
469373,
469390,
469395,
1218500,
},
["Fling Giga Bomb"] = {
469363,
471592,
1226597,
1226633,
1226634,
},
["[DNT] Trigger on Missile"] = {
469367,
},
["I'm Dead !(DNT)"] = {
469368,
},
["Explosive Payload"] = {
469375,
469377,
469378,
469384,
469592,
470047,
470049,
470158,
},
["Carrying Boomball!"] = {
469381,
469412,
},
["Poke Boomball"] = {
469383,
1225112,
1225119,
1225120,
1225121,
},
["Carried Giga Bomb"] = {
469387,
},
["Perforating Wound"] = {
469391,
469393,
},
["Heavy Bass"] = {
469392,
},
["11.1 Undermine - WQ - Simple 07 - Bilgewater - Credit and Aura Remove [DNT]"] = {
469394,
},
["Return Boomball - COSMETIC"] = {
469398,
},
["Reverberating Ad-Lib"] = {
469399,
},
["[DNT] Wastelanders Dissolve Out"] = {
469401,
},
["[DNT] Sand Camera Effect"] = {
469402,
},
["[DNT] Sand Dissolve Long"] = {
469403,
},
["Giga BOOM!"] = {
469404,
1223905,
},
["Shoutout!"] = {
469405,
},
["[DNT] Wastelanders Dissolve Out - No Anim"] = {
469406,
},
["[DNT] Moira Thaurissan"] = {
469407,
469418,
469437,
469448,
469450,
469501,
469502,
469503,
469504,
469505,
469506,
469507,
469508,
469509,
469510,
469511,
469512,
469513,
469514,
469515,
469516,
469517,
469518,
469519,
469520,
469522,
469523,
469524,
469525,
469526,
469527,
469528,
469529,
469530,
469531,
469532,
469533,
469534,
469535,
469536,
469538,
469539,
469540,
469541,
469542,
469543,
469544,
469545,
469546,
469547,
469549,
469550,
469551,
469552,
469553,
469554,
469555,
469556,
469557,
469558,
469559,
469560,
469561,
469562,
469563,
},
["Divine Spurs"] = {
469409,
},
["A Just Reward"] = {
469411,
469413,
},
["Lightbearer"] = {
469416,
469421,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Kelsey"] = {
469419,
},
["[DNT] Tracking Quest: Learn Where Cooktholomew Bunked from Mrs.G"] = {
469423,
},
["Remove Costume"] = {
469424,
},
["Resonant Wave"] = {
469425,
469426,
469427,
470964,
471221,
},
["Resonant Waves"] = {
469429,
},
["Cyrce's Zephyr"] = {
469431,
470168,
},
["[DNT] Cosmetic - Emote Reading Book [5sec]"] = {
469432,
},
["[DNT] Force Kelsey Yance: Read a Book"] = {
469438,
},
["Inspired Guard"] = {
469439,
},
["Holy Reprieve"] = {
469445,
},
["Absolute Aegis"] = {
469447,
},
["PH.Cone"] = {
469449,
},
["[DNT] In Area"] = {
469451,
},
["Ingredient B - Visuals"] = {
469453,
},
["Ingredient C - Visuals"] = {
469462,
},
["[DNT] Fortune Marker - 02 - Face: 01 Ace"] = {
469464,
},
["[DNT] Fortune Marker - 02 - Face: 02 Two"] = {
469465,
},
["[DNT] Fortune Marker - 02 - Face: 03 Three"] = {
469466,
},
["[DNT] Fortune Marker - 02 - Face: 04 Four"] = {
469467,
},
["Ingredient D - Visuals"] = {
469468,
},
["[DNT] Fortune Marker - 02 - Face: 05 Five"] = {
469469,
},
["[DNT] Fortune Marker - 02 - Face: 06 Six"] = {
469470,
},
["[DNT] Fortune Marker - 02 - Face: 07 Seven"] = {
469471,
},
["[DNT] Fortune Marker - 02 - Face: 08 Eight"] = {
469472,
},
["Black Trickshot"] = {
469473,
469474,
469594,
469595,
469625,
},
["Divine Reach"] = {
469476,
},
["[DNT] Low Breath Warning"] = {
469477,
},
["Sludge Claws"] = {
469478,
469479,
469480,
472878,
},
["[DNT][DNT] Earthen Female Spyglass"] = {
469482,
},
["[DNT] Wastelander Dissolve In"] = {
469483,
},
["[DNT] Crate"] = {
469485,
},
["[DNT] Writ-weaver Dissolve In"] = {
469488,
},
["[DNT] Summoner Reverse Cast"] = {
469494,
},
["[DNT] Ping Stave Bunnies"] = {
469495,
},
["Cave Aura"] = {
469498,
469500,
},
["Righteous Slash"] = {
469564,
469568,
},
["[DNT] Hammering"] = {
469565,
469567,
1260350,
},
["Sound Check"] = {
469573,
469631,
},
["[DNT][DNT] Random Teleport"] = {
469574,
},
["Inhyldir the Cursed"] = {
469589,
469590,
},
["[DNT] Ale Spill"] = {
469591,
469603,
},
["[DNT] Wastelanders Dissolve Out 02"] = {
469596,
},
["[DNT] Wind Dissolve + Transform Invis Stalker - Fast"] = {
469598,
},
["[DNT] Mopping"] = {
469600,
},
["Flaming Twisters"] = {
469608,
469621,
469633,
470175,
470190,
470212,
1251260,
1283558,
1283559,
1283561,
1283566,
1310119,
},
["Door VFX"] = {
469609,
},
["Shadow Fang"] = {
469610,
},
["Tempered Banner of the Algari"] = {
469612,
},
["Prized Banner of the Algari"] = {
469613,
},
["Unbound Banner of the Algari"] = {
469614,
},
["[Season] Banner of the Algari"] = {
469615,
},
["Forged Champion's Prestigious Banner"] = {
469616,
},
["Prized Champion's Prestigious Banner"] = {
469617,
},
["Astral Champion's Prestigious Banner"] = {
469618,
},
["[Season] Champion's Prestigious Banner"] = {
469619,
},
["Creeping Shadow"] = {
469620,
},
["Carry Mini Amp"] = {
469639,
},
["Drop Mini Amp"] = {
469640,
469641,
},
["Watering Plant"] = {
469643,
},
["Weapon Test"] = {
469645,
},
["Orweyna's Fury"] = {
469649,
469747,
469810,
473911,
473952,
473968,
},
["Too Much Hype..."] = {
469650,
469662,
1218045,
},
["Destructive Roots"] = {
469654,
},
["Potion Progress"] = {
469655,
},
["Remove a Stack [DNT]"] = {
469656,
1270698,
1270777,
},
["Ensemble: Coldarra Spellbinder's Regalia"] = {
469657,
},
["Jotunheim Berserker's Battleplate"] = {
469658,
},
["Ymirjar Deathbringer's Battleplate"] = {
469659,
},
["Ensemble: Brunnhildar Scout's Kit"] = {
469660,
},
["Ensemble: Drakkari Stalker's Trappings"] = {
469661,
},
["Ensemble: Shadowmoon Warlock's Vestments"] = {
469663,
},
["Ensemble: Auchenai Priest's Raiment"] = {
469664,
},
["Ensemble: Telhamant Anchorite's Raiment"] = {
469665,
},
["Ensemble: Boulderfist Mystic's Battlegear"] = {
469666,
},
["Ensemble: Cenarion Mender's Battlegear"] = {
469667,
},
["Echo Distortion"] = {
469671,
469705,
},
["Beating"] = {
469692,
},
["[DNT] Brawl Aura"] = {
469693,
},
["Throw Ale"] = {
469694,
469695,
},
["[DNT]Stomp Termite"] = {
469696,
},
["[DNT]Termite Aura"] = {
469697,
},
["Tempered in Battle"] = {
469701,
469703,
469704,
469814,
469822,
},
["Grapple Hold"] = {
469702,
},
["Uncontrolled Burn"] = {
469715,
469719,
},
["[DNT] Invisible Vehicle"] = {
469720,
},
["Backwash"] = {
469721,
469811,
469812,
},
["Mind Torrent"] = {
469722,
469723,
469724,
},
["Giga Controls"] = {
469725,
469726,
469728,
469740,
470098,
1224019,
1225164,
},
["Cancel Arc Emitter [DNT]"] = {
469727,
},
["[DNT] Surveyor Destroy"] = {
469738,
},
["[DNT] Echo Surveyor Object Attachment"] = {
469745,
},
["[DNT] Balloon Aura - Trading Post - Light Blue"] = {
469748,
},
["Holding Firework"] = {
469749,
},
["Ingredient Needed!"] = {
469750,
},
["[DNT] Balloon Aura - Trading Post - Light Blue - Trading Post Credit"] = {
469751,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue - Trading Post Credit"] = {
469752,
},
["[DNT] Balloon Aura - Trading Post - Bronze - Trading Post Credit"] = {
469755,
},
["[DNT] Balloon Aura - Trading Post - Gold - Trading Post Credit"] = {
469756,
},
["[DNT] Balloon Aura - Trading Post - Dark Blue"] = {
469757,
},
["[DNT] Balloon Aura - Trading Post - Bronze"] = {
469760,
},
["[DNT] Balloon Aura - Trading Post - Gold"] = {
469763,
},
["Cauterizing Magma"] = {
469765,
},
["Giga Bomb Detonation"] = {
469767,
469795,
469808,
},
["Heart of Roccor"] = {
469768,
},
["Iron Strength"] = {
469769,
},
["Blessed Calling"] = {
469770,
},
["Lead the Charge"] = {
469780,
},
["Cosmetic - Goo Spash (Green) [DNT]"] = {
469782,
},
["Cosmetic - Goo Spash (Purple) [DNT]"] = {
469783,
},
["Cosmetic - Goo Spash (Blue) [DNT]"] = {
469785,
},
["11.1 Undermine - Bilgewater - Simple 06 - Cancel Firework Aura"] = {
469786,
},
["Cosmetic - Goo Spash (Red) [DNT]"] = {
469787,
},
["[DNT] Dance Party"] = {
469790,
},
["[DNT]Gryphon Corruption Beam"] = {
469791,
},
["For the Alliance"] = {
469801,
472307,
1267100,
},
["Pocket Sand"] = {
469802,
},
["Bubble Burp"] = {
469816,
469818,
},
["Badaboom"] = {
469824,
},
["[DNT] Blood Stain Visual"] = {
469826,
},
["Transcribing Scientific Data"] = {
469827,
},
["Story Attendance - Story 01"] = {
469830,
},
["Mega Lava Barrage"] = {
469833,
469835,
469842,
469851,
469864,
},
["Entranced!"] = {
469834,
472298,
472299,
1218351,
},
["Anim Replacement - WAWalk over Walk"] = {
469836,
},
["Story Attendance - Story 02"] = {
469837,
},
["Story Attendance - Story 03"] = {
469838,
},
["[DNT]Gryphon Visual Spell"] = {
469839,
},
["Customspell02 > Customspell04 [DNT]"] = {
469844,
},
["Sentinel - Owl - Dissolve In"] = {
469845,
},
["Sentinel - Owl - State Out"] = {
469846,
},
["[DNT] Debug"] = {
469852,
},
["|cffFFD200Drop Candle"] = {
469853,
},
["|cffFFD200Drop Air Totem"] = {
469854,
},
["[DNT] Barge Visual"] = {
469856,
},
["[DNT] Ride Barge - Pt 3"] = {
469860,
},
["[DNT] Ride Barge - Pt 2"] = {
469861,
},
["[DNT] Ride Barge - Pt 0"] = {
469862,
},
["[DNT] Ride Barge - Pt 1"] = {
469863,
},
["Blackrock Depths (LFR Raid)"] = {
469866,
469867,
469868,
},
["Reaper's Onslaught"] = {
469870,
},
["Lightning Pulse"] = {
469871,
},
["Swift Steady Flight"] = {
469875,
},
["Barbed Scales"] = {
469880,
},
["Refining Fire"] = {
469882,
469883,
},
["Authoritative Rebuke"] = {
469886,
},
["Eye of Kezan"] = {
469888,
469889,
},
["Frostfire Shard"] = {
469890,
},
["Leveling Earth"] = {
469894,
},
["[DNT] Crystalline Charge Visual"] = {
469896,
},
["Crystalline Charge"] = {
469897,
},
["Fel Hunger"] = {
469898,
},
["Scrap Dump"] = {
469900,
469901,
},
["[DNT] FX"] = {
469902,
},
["Golem Gearbox"] = {
469915,
},
["Winding Up"] = {
469917,
1300670,
},
["Dope'rel's Calling Rune"] = {
469922,
},
["[DNT] Fireworks"] = {
469923,
},
["Ghostly Ambush"] = {
469924,
},
["Molten Ironfoe"] = {
469933,
},
["Magma Strike"] = {
469934,
469935,
},
["Guiding Stave of Wisdom"] = {
469936,
},
["Guided By Critical Strike"] = {
469937,
},
["Guided By Haste"] = {
469938,
},
["Guided By Mastery"] = {
469941,
},
["Guided By Versatility"] = {
469942,
471531,
},
["Lingering Grace"] = {
469945,
469946,
469947,
469948,
},
["[DNT] Barge Interact"] = {
469949,
},
["Fiery Spike"] = {
469951,
},
["[DNT] General Angerforge"] = {
469953,
},
["Lightning-Infused"] = {
469956,
},
["<DNT> Tier 2 Set"] = {
469958,
},
["[DNT]Teleport Void Fragment"] = {
469960,
469961,
},
["Pulsating Void"] = {
469963,
469964,
472681,
},
["Fractured"] = {
469965,
469966,
469967,
},
["[DNT] Wounded Ray"] = {
469969,
},
["[DNT] Warp Stalker Emerge"] = {
469972,
},
["Give Lime [DNT]"] = {
469973,
},
["[DNT] Shahata - Summon"] = {
469975,
},
["[DNT] Shahata - Maintain Summon"] = {
469976,
},
["On the Job"] = {
469977,
},
["[DNT] Summon Shahata + Bunny"] = {
469978,
},
["[DNT] Spawn Warpstalker"] = {
469979,
},
["Holding Drink [DNT]"] = {
469980,
},
["Kill-o-Block Barrier"] = {
469981,
472481,
1214843,
1214850,
1215504,
},
["[DNT]Rouse Worker"] = {
469983,
},
["Toughened Tempest Pelt"] = {
469989,
},
["[DNT][DNT] Select Scenario Step"] = {
470000,
},
["Tropical Splash"] = {
470008,
},
["Heroic Kick"] = {
470013,
},
["Summon Subwoofer"] = {
470019,
},
["Signature Spell"] = {
470021,
},
["[DNT] Dawnbreaker Interior Player Remover"] = {
470023,
470030,
},
["Echo Stomp"] = {
470025,
473689,
},
["Razorchoke Vines"] = {
470038,
470039,
470041,
470043,
472794,
472819,
472858,
473508,
},
["Crystal Slam"] = {
470040,
},
["Torq's Big Red Button"] = {
470042,
470286,
},
["Periodic Check (DNT)"] = {
470045,
},
["Energy to 0 [DNT]"] = {
470048,
},
["S.A.D."] = {
470055,
},
["Voltaic Blaze"] = {
470057,
1259101,
},
["Fortify"] = {
470062,
},
["Coalescing Water"] = {
470076,
470077,
},
["[DNT] Crash - Fade to Black"] = {
470083,
},
["[DNT] Phase Transition Cover"] = {
470084,
},
["Marking Bingo Card"] = {
470086,
},
["Molten Gold Pool"] = {
470088,
470089,
1218432,
},
["Divided Duo"] = {
470090,
470091,
},
["[DNT] Reliquary Cosmetic Attachment"] = {
470093,
},
["Unstable Prototype"] = {
470096,
470097,
470102,
470106,
470298,
470324,
470329,
470390,
470400,
473664,
473667,
474252,
1216404,
},
["Breaking Control"] = {
470110,
1219273,
},
["[DNT] Cosmetic Channel Effect"] = {
470111,
},
["[DNT] Exit Mount Spell"] = {
470114,
1231026,
},
["[DNT] Disable Auto Attack"] = {
470115,
},
["Chasting Strike"] = {
470116,
},
["Toy Sword and Shield"] = {
470119,
},
["Warglaive of Azzinoth"] = {
470130,
},
["[DNT]Flag Tracking Quest - Unexploded Firework"] = {
470133,
},
["Deliver Newspaper"] = {
470135,
470139,
},
["Falling Grace"] = {
470137,
470138,
},
["Informed Citizen - Name Override [DNT]"] = {
470140,
},
["Cosmetic - Reading Scroll, Upper Only"] = {
470141,
},
["Mug"] = {
470142,
},
["Little Sawblade"] = {
470143,
},
["Malinformed Citizen - Name Override [DNT]"] = {
470145,
},
["[DNT] Lightning Teleport Visual"] = {
470148,
},
["Latched On"] = {
470154,
},
["[DNT] Teleport to Ground"] = {
470155,
},
["Gruesome Wound"] = {
470159,
},
["Magma Infusion"] = {
470164,
},
["Superjuiced"] = {
470167,
},
["Thieves of the Siren"] = {
470169,
},
["Wings of the Siren"] = {
470170,
},
["Bomb Squad"] = {
470172,
473075,
473077,
473078,
},
["[DNT]Flag Tracking Quest - Inert Plunger Activated"] = {
470174,
},
["Tidal Channel"] = {
470178,
},
["Surging Tempest"] = {
470183,
},
["[DNT] Test Black Rook Hold"] = {
470185,
},
["Act 1 - Q04a/b - Quest Accept Conversation [DNT]"] = {
470189,
},
["Bird Purchase Confirmed [DNT]"] = {
470192,
470193,
},
["Bird Purchase Maintain [DNT]"] = {
470195,
},
["Bird Summon [DNT]"] = {
470196,
},
["Blessing of the Seadweller"] = {
470197,
},
["Fire Fleas"] = {
470200,
470209,
470228,
},
["Shock Tether"] = {
470202,
},
["Hurl Magma"] = {
470210,
},
["Corrosive Heat"] = {
470211,
},
["Magic Missile"] = {
470215,
},
["Harrowing Grasp"] = {
470217,
},
["Whispering Madness"] = {
470221,
},
["Shadowflame Burn"] = {
470225,
},
["Heretical Magma"] = {
470227,
},
["Shadowlava Channel"] = {
470229,
},
["Divine Message"] = {
470231,
},
["Bird Purchase Event [DNT]"] = {
470232,
},
["Blackwater Net"] = {
470236,
},
["Flea Dip"] = {
470238,
},
["Arathi Airship"] = {
470239,
},
["Dark Curse"] = {
470243,
},
["Summon Firestarters"] = {
470244,
},
["Zoomies!"] = {
470248,
470251,
470252,
470253,
470254,
},
["[DNT] Empowering Visual"] = {
470249,
},
["Frantic Punch"] = {
470250,
},
["Pained by Vision"] = {
470255,
},
["[DNT] Cosmetics"] = {
470268,
},
["[DNT] Teleport to Store Location"] = {
470275,
},
["Black Goo"] = {
470276,
},
["Spew Sludge"] = {
470277,
},
["[DNT] Q04a+b Complete Conv"] = {
470278,
},
["[DNT] Interact Condition Test Spell"] = {
470281,
},
["Summon Seahorn"] = {
470282,
470283,
},
["[DNT] Interact Condition Test Interaction Spell"] = {
470285,
},
["Muck Bolt"] = {
470290,
},
["Maw Walk"] = {
470291,
470292,
470293,
},
["[DNT] Intimidation"] = {
470299,
},
["Swarm Spin"] = {
470303,
},
["[DNT] Trigger Aura"] = {
470304,
},
["Forced Evulsion"] = {
470308,
470321,
},
["Serving Food"] = {
470309,
470311,
},
["Flea Dip Barrel Controler"] = {
470313,
},
["Flea Dip Barrel Usage Counter"] = {
470315,
},
["Unsolved Amethyst Runelock"] = {
470322,
},
["Back Off"] = {
470323,
470333,
471872,
471892,
471929,
1213798,
1213799,
},
["Explosive Demise"] = {
470330,
},
["Frenzied Burrow"] = {
470335,
470336,
470339,
470357,
},
["Cancel Serving Food [DNT]"] = {
470342,
},
["Supercharger"] = {
470347,
},
["Crashing Surge"] = {
470351,
1293210,
},
["Gallywix"] = {
470365,
470444,
471584,
1214768,
1215244,
1215249,
1219113,
1219127,
1219128,
1219129,
1219130,
1219131,
1219132,
1219133,
1219134,
1219135,
1219136,
1219137,
1219138,
1219139,
1219140,
1219141,
1219142,
1219143,
1219144,
1219145,
1219146,
1219147,
1219148,
1219149,
1219151,
1219152,
1219282,
1222953,
1223277,
1223363,
1223393,
1223406,
1223408,
1223659,
1225712,
1225720,
1225721,
1225722,
1229312,
1229324,
1230798,
1241430,
},
["Water Sphere"] = {
470371,
470372,
1293208,
1293209,
},
["Trash Piledrive"] = {
470382,
470384,
470385,
470393,
470906,
},
["Alarming Screech"] = {
470397,
},
["Hitting buttons!"] = {
470404,
},
["Freed Citizen"] = {
470407,
},
["Excavating [DNT]"] = {
470408,
470571,
},
["Posing for Painting"] = {
470410,
},
["Cosmetic - Explode, then Burn (Small) [DNT]"] = {
470413,
},
["Kill Credit: Posed for Painting [DNT]"] = {
470417,
},
["Assisted Highlighting Elemental"] = {
470418,
},
["Lightning Bolt Highlight"] = {
470419,
},
["Chain Lightning Highlight"] = {
470420,
},
["Flame Shock Highlight"] = {
470421,
},
["Lava Burst Highlight"] = {
470422,
},
["Earth Shock Highlight"] = {
470423,
},
["Earthquake Highlight"] = {
470424,
},
["Stormkeeper Highlight"] = {
470425,
},
["Storm Elemental Highlight"] = {
470426,
},
["Ascendance Highlight"] = {
470427,
},
["Blood Visual [DNT]"] = {
470428,
},
["Summon Zoatroids"] = {
470429,
470430,
470580,
},
["Delver's Journey EXP"] = {
470431,
1258137,
1309854,
},
["Conversing"] = {
470432,
},
["Eldritch Power"] = {
470433,
},
["Final Mile Delivery"] = {
470434,
},
["[DNT] Reliquary Cosmetic Attachment - No Bubble"] = {
470436,
},
["[DNT] Projection Cosmetic"] = {
470437,
},
["[DNT] Knowledge"] = {
470439,
},
["[DNT] Fennad Chain - Left"] = {
470440,
},
["[DNT] Fennad Chain - Right"] = {
470443,
},
["Compact Trash"] = {
470447,
471175,
471177,
471289,
},
["[DNT] Stay A While Aura"] = {
470448,
},
["<DNT> Launch Player Choice Menu"] = {
470450,
},
["Act 1 - Q04+ - Area - Oztan Isle - Summon Arator [DNT]"] = {
470452,
},
["Act 1 - Q04+ - Oztan Isle - Summoned Arator Guardian Aura [DNT]"] = {
470456,
},
["Hunting with a Fox"] = {
470461,
470463,
470482,
},
["Disassemble Armor"] = {
470464,
470465,
},
["Reassemble Armor"] = {
470467,
},
["[DNT] Wind Effect"] = {
470470,
},
["Holyfire Strike"] = {
470471,
},
["Scorching Penance"] = {
470472,
},
["Web Strike"] = {
470473,
},
["Sticky Tether"] = {
470474,
},
["[DNT] Cancel All Barge Auras"] = {
470476,
},
["Acid Corrosion"] = {
470477,
},
["Kill"] = {
470483,
470501,
},
["[DNT] Trading Post Kill Credit"] = {
470485,
},
["Wicked Throw"] = {
470489,
},
["Unrelenting Storms"] = {
470490,
470491,
},
["Dispense Bomblets"] = {
470498,
470499,
470502,
470504,
},
["Guardian Aura [DNT]"] = {
470505,
470577,
},
["[DNT] Maw - Arator Guardian Aura"] = {
470507,
},
["[DNT] Area - The Maw - Summon Arator"] = {
470508,
},
["Resplendent Guardian"] = {
470511,
},
["Leave the Storm"] = {
470514,
470530,
471413,
},
["Web Grip"] = {
470515,
470561,
470563,
470565,
470567,
470569,
470576,
470583,
470584,
470585,
470586,
470708,
470711,
},
["Triangulate the Signal"] = {
470520,
1219637,
1219638,
},
["Exit Storm"] = {
470521,
1216157,
},
["Defuse Bomb"] = {
470522,
470525,
470526,
470527,
470528,
470529,
},
["Storm Approaches"] = {
470523,
},
["Hunt Cancel [DNT]"] = {
470524,
},
["[DNT] Luke Geoset Change Test"] = {
470531,
},
["Suzie Boltwrench"] = {
470533,
},
["Channel: Earth Beam to Target [DNT]"] = {
470539,
},
["Twinleaf"] = {
470540,
},
["Ping Renzik [DNT]"] = {
470544,
},
["Improved Swiftmend"] = {
470549,
},
["Missile: Earth [DNT]"] = {
470550,
},
["Channel: Holy Beam to Target [DNT]"] = {
470551,
1225373,
1259354,
},
["Missile: Holy [DNT]"] = {
470552,
},
["Channel: Lava Beam to Target [DNT]"] = {
470553,
},
["Missile: Lava [DNT]"] = {
470554,
},
["Channel: Lightning Beam to Target [DNT]"] = {
470555,
},
["Missile: Lightning [DNT]"] = {
470557,
},
["12.0 Z2 - BESTIARY SPAWNS ACTIVE"] = {
470560,
},
["Renewing Surge"] = {
470562,
},
["Command Mine"] = {
470564,
},
["Choking on Smoke [DNT]"] = {
470572,
470573,
},
["Summon Alleria [DNT]"] = {
470578,
},
["Inspected [DNT]"] = {
470589,
},
["Frostfire Burst"] = {
470596,
},
["Shadow Word: Necrosis"] = {
470599,
470600,
470601,
470625,
},
["Lingering Necrosis"] = {
470603,
},
["Radiant Infusion"] = {
470605,
470606,
470607,
470623,
},
["Radiant Burn"] = {
470608,
},
["Mind Shattering Screams"] = {
470609,
},
["Mind Shattering Scream"] = {
470610,
470611,
470615,
470616,
470617,
470618,
470619,
470620,
},
["Festering Necrosis"] = {
470624,
},
["Arcane Thorns"] = {
470628,
},
["Searing Dagger"] = {
470634,
470636,
},
["Volcanic Volley"] = {
470649,
470650,
470651,
470652,
},
["Magma Shock"] = {
470658,
},
["Forced Induction"] = {
470668,
},
["Goblin Gearbox"] = {
470673,
},
["Goblin Mechano-Core"] = {
470674,
},
["Noggenfogger Utimate Deluxe"] = {
470675,
},
["[DNT] Detective Vision Test"] = {
470681,
},
["[DNT] Detective Vision Target"] = {
470682,
},
["Greasefire Blast"] = {
470684,
},
["Mech-a-Zoomies"] = {
470686,
470691,
470693,
470695,
},
["Summon Bound Voidminion"] = {
470689,
},
["Hijacking"] = {
470694,
},
["Void Incursion"] = {
470697,
},
["[DNT] Winner Name Callout"] = {
470699,
470822,
},
["Sparkbolt"] = {
470706,
},
["Ping Alleria [DNT]"] = {
470707,
1221567,
1221569,
},
["<DNT> Arrow to Destination - T07"] = {
470709,
},
["<DNT> Cancel Arrow to Destination - T07"] = {
470710,
1233037,
},
["Snuffling Weekly Tracker<DNT>"] = {
470714,
},
["Kill Credit: Fruit Jumped On (ERW)"] = {
470718,
},
["Jump on Fruit - Proc [DNT]"] = {
470721,
470767,
},
["Act 1 - Q04a - Combat Conversation Area Trigger [DNT]"] = {
470722,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Dance and Applaud (Hufton)"] = {
470725,
},
["Gleaming Shatter"] = {
470726,
},
["Jump Smash"] = {
470727,
470756,
},
["Gas Diffuser"] = {
470734,
470740,
},
["Jump on Fruit - Boss Emote [DNT]"] = {
470741,
},
["<DNT> Fear Nearby"] = {
470742,
},
["<DNT> Knockback"] = {
470751,
471446,
1272064,
},
["<DNT> Bounce Nearby"] = {
470752,
},
["Ping Targets [DNT]"] = {
470754,
1239515,
1266119,
1295758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 1"] = {
470757,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 3"] = {
470758,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - Discount 2"] = {
470759,
},
["Ablation Beam"] = {
470760,
470761,
470794,
},
["Wonderball"] = {
470762,
473034,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 1"] = {
470763,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 3"] = {
470764,
},
["11.0 Renown - Delves - Purchasable Rare Delve Key - 2"] = {
470765,
},
["Kaja'mite Fists"] = {
470766,
},
["Cosmetic - BarPatronStand and Drink Breakable (Draenei Female, Bar Drink)"] = {
470768,
},
["[Do not Use][DNT]Earth Trap"] = {
470769,
470780,
470787,
470809,
470812,
470834,
470835,
472495,
472496,
472497,
472498,
472499,
},
["<DNT> Arrow to Destination - T08"] = {
470770,
},
["<DNT> Cancel Arrow to Destination - T08"] = {
470771,
1233038,
},
["Kaja'bite"] = {
470772,
},
["<DNT> Arrow to Destination - T09/T16"] = {
470774,
},
["<DNT> Cancel Arrow to Destination - T09/T16"] = {
470775,
1233039,
1233044,
},
["Tedious Chatter"] = {
470776,
470801,
},
["Align Crystals"] = {
470777,
470779,
},
["[DNT] Loot Real Eel"] = {
470799,
470802,
},
["[DNT] Soul Sickness"] = {
470803,
},
["11.1 Delves - Goblin - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
470805,
},
["<DNT> Cancel Gas Diffuser Aura"] = {
470811,
},
["<DNT> Cancel Arrow to Destination AND Cancel Aura"] = {
470813,
470887,
470924,
470992,
474266,
1233040,
1233042,
},
["[DNT] UIAction Test"] = {
470819,
},
["Pluck Out Singing Citrine"] = {
470821,
},
["Noxious Ooze"] = {
470831,
470839,
470843,
},
["Spawn cast [DNT]"] = {
470838,
},
["Slobber Volley"] = {
470845,
470846,
470847,
},
["[Do not Use][DNT]Wild Bite"] = {
470851,
},
["Kill Credit: Crystal Aligned (ERW)"] = {
470852,
},
["Bloodthrower"] = {
470855,
473840,
1215532,
1215537,
},
["Phase Lock"] = {
470861,
470862,
},
["Remove Hero of the People"] = {
470863,
},
["AI Say To Player (Override Points) to Demon Creator"] = {
470869,
},
["Goblin Work [DNT]"] = {
470870,
},
["Festering Uppercut"] = {
470873,
},
["RP Chat Bubble on Xal'atath [DNT]"] = {
470874,
1217182,
1235748,
},
["Xal'atath Broken Dome Stay Awhile Heard [DNT]"] = {
470875,
},
["Flea Infestation"] = {
470877,
},
["Dramatic Entrance"] = {
470878,
1251293,
1251350,
},
["Reshii Cloak"] = {
470879,
},
["Generic: Root Self for 10 Seconds (Hufton)"] = {
470880,
},
["Engine: The Pozzik Standard"] = {
470881,
},
["Engine: GNZ Airmaster 9000"] = {
470882,
},
["Engine: G77C Ultra"] = {
470883,
},
["Open the Garage"] = {
470884,
},
["Transition Start Spell [DNT]"] = {
470885,
},
["Handling Extra Fireworks"] = {
470888,
},
["[DNT] Forge Device"] = {
470893,
},
["<DNT> Area Trigger Visibility - O2a"] = {
470894,
},
["<DNT> Area Trigger Visibility - O2b"] = {
470896,
},
["<DNT> Area Trigger Visibility - O2c"] = {
470897,
},
["<DNT> Cancel Arrow - O2a"] = {
470898,
},
["<DNT> Cancel Arrow - O2b"] = {
470899,
},
["<DNT> Cancel Arrow - O2c"] = {
470900,
},
["<DNT> Cancel All Auras and Channels - T11 - Party Time"] = {
470901,
1233041,
},
["Phantom Strikes"] = {
470902,
470903,
1239906,
1239907,
},
["[DNT] Placed Crystal Scanner"] = {
470904,
},
["Fireworks Dispensed"] = {
470905,
},
["Gaol Break"] = {
470910,
},
["Notarizing Document"] = {
470911,
},
["Razeshi B."] = {
470914,
},
["Newspaper Bundle"] = {
470920,
},
["<DNT> Cancel Newspaper Delivery Aura"] = {
470921,
},
["Paper Delivered Ping"] = {
470922,
},
["Daily Break - Springhost"] = {
470927,
},
["Wheels: Tread-B-Gon"] = {
470928,
},
["Wheels: 22H Slicks"] = {
470929,
},
["Wheels: GE86 Advance"] = {
470931,
},
["Turbo: Wildfuel Mk. 0"] = {
470932,
},
["Collect Notarized Deed"] = {
470933,
},
["Turbo: Handcrank"] = {
470934,
},
["Turbo: Steamboil"] = {
470935,
},
["Air Superiority"] = {
470937,
},
["Basic Horn"] = {
470938,
},
["The Buzzer"] = {
470939,
1223295,
},
["The Whole Brass Band"] = {
470940,
1223299,
},
["The Ol' Low-and-Slow"] = {
470941,
1223294,
},
["Maniacal Melodies"] = {
470942,
1223296,
},
["Feathered Frenzy"] = {
470943,
},
["Aspect of the Hydra"] = {
470945,
},
["[DNT] Costumed"] = {
470951,
},
["Shear Power"] = {
470952,
},
["[DNT] Ice Rink"] = {
470956,
},
["[DNT] Scarab Gong Cooldown"] = {
470958,
},
["Rattling"] = {
470960,
},
["Thumping"] = {
470965,
},
["Dragon Stomp"] = {
470967,
},
["Glyph of Arcane Familiar"] = {
470970,
470971,
},
["[DNT] Unbound Dissolve Out 2 sec"] = {
470972,
},
["<DNT> Learn Mount"] = {
470975,
},
["Lightning Ward"] = {
470976,
},
["Overcharged Electro-Blast"] = {
470979,
},
["Corrosive Flatulence"] = {
470981,
},
["Transit Authority Privateer"] = {
470984,
},
["Vehicle Hit Ping"] = {
470985,
},
["Dumpster Diving"] = {
470986,
470988,
470989,
},
["[DNT] Void Heart Cosmetic"] = {
470987,
471158,
},
["<DNT> Cancel Vehicle Mod Aura"] = {
470991,
},
["Biodome Stabilizer"] = {
470993,
},
["Soul-Scribe's Allowance"] = {
470996,
},
["[DNT] High Priest Cosmetic"] = {
470997,
},
["[DNT] High Priest Attach Cosmetic"] = {
470998,
},
["Midnight Alchemy"] = {
471003,
471016,
},
["Midnight Blacksmithing"] = {
471004,
471017,
},
["Midnight Cooking"] = {
471005,
471018,
1257771,
},
["Midnight Enchanting"] = {
471006,
471019,
},
["Midnight Engineering"] = {
471007,
471020,
},
["Midnight Fishing"] = {
471008,
471021,
1257770,
},
["Midnight Inscription"] = {
471010,
471025,
},
["Midnight Jewelcrafting"] = {
471011,
471026,
},
["Midnight Leatherworking"] = {
471012,
471027,
},
["Midnight Mining"] = {
471013,
471028,
},
["Midnight Skinning"] = {
471014,
471029,
},
["Midnight Tailoring"] = {
471015,
471030,
},
["Midnight Herbalism"] = {
471022,
},
["Act 2 - Q01 - K'aresh - Summoned Arator Guardian Aura [DNT]"] = {
471033,
},
["Act 2 - Q01 - Area - K'aresh - Summon Arator [DNT]"] = {
471035,
},
["Notarizing Deed"] = {
471049,
},
["Following the Song"] = {
471053,
471054,
471474,
},
["Flarendo's Pilot Light"] = {
471057,
471142,
},
["Geargrinder's Remote"] = {
471058,
471059,
},
["K'areshi Gateway"] = {
471060,
471061,
471062,
},
["Best-in-Slots"] = {
471063,
},
["Highlight Blocker [DNT]"] = {
471065,
1229284,
},
["Traditional Ascendance"] = {
471066,
},
["Glyph of Traditional Ascendance"] = {
471067,
},
["[DNT] Dig Override"] = {
471068,
},
["[DNT] Crystal Scanner Missile"] = {
471069,
},
["Boom Dogs"] = {
471070,
471071,
471072,
},
["Alleria's Void Hunter Trap"] = {
471079,
},
["Defunct Warble"] = {
471081,
471082,
},
["Ankle Snapper"] = {
471088,
471467,
471470,
471477,
},
["Equip Fishing Rod"] = {
471090,
},
["Gastric Destruction"] = {
471091,
471093,
},
["<DNT> Arrow to Destination - T14 - O1"] = {
471092,
},
["Pet 1"] = {
471094,
},
["Binoculars [DNT]"] = {
471095,
1228099,
1258397,
},
["Pet 2"] = {
471099,
},
["Pet 3"] = {
471100,
},
["[DNT] Root Cosmetic"] = {
471101,
},
["<DNT> Cancel Arrow to Destination - T14 - 01"] = {
471104,
},
["CANCEL Pet 1"] = {
471105,
},
["CANCEL Pet 2"] = {
471106,
},
["CANCEL Pet 3"] = {
471107,
},
["<DNT> Arrow to Destination - T14 - O2a"] = {
471110,
},
["<DNT> Cancel Arrow to Destination - T14 - 02a"] = {
471111,
},
["<DNT> Arrow to Destination - T14 - O2b"] = {
471112,
},
["<DNT> Cancel Arrow to Destination - T14 - 02b"] = {
471113,
},
["<DNT> Arrow to Destination - T14 - O2c"] = {
471114,
},
["<DNT> Cancel Arrow to Destination - T14 - 02c"] = {
471115,
},
["<DNT> Cancel Arrow to Destination AND Cancel Auras"] = {
471116,
},
["[DNT] Push ActionSet O2a - Food Stall Vendor"] = {
471119,
},
["[DNT] Push ActionSet O2b - Cherry Garcia"] = {
471120,
},
["Grunch"] = {
471121,
},
["[DNT] Push ActionSet O2c - Skedgit Cinderbangs"] = {
471122,
},
["Agent of the Siren"] = {
471123,
},
["Contract: The Cartels of Undermine"] = {
471128,
471130,
471131,
471132,
},
["Character Clean Up Action"] = {
471129,
},
["[DNT] Waterwalk"] = {
471133,
},
["pscar test trinket 2"] = {
471140,
},
["[DND] Greench Pet Summon"] = {
471144,
},
["Erasing"] = {
471157,
},
["Soul-Sick"] = {
471159,
},
["Act 2 - Q03 - Group Stealth 01 - Alleria's Stealth Area Trigger [DNT]"] = {
471171,
},
["(DNT) Lightning Beam"] = {
471172,
},
["Bargus Collapse Cave"] = {
471173,
},
["[DNT] Rune VFX"] = {
471184,
},
["Wailing Horribly"] = {
471187,
},
["Repairing Battery"] = {
471191,
1223933,
},
["Thief of the Siren"] = {
471192,
},
["<DNT> Tutorial"] = {
471196,
},
["<DNT> Maintain Area Trigger"] = {
471201,
},
["Missile: Posion [DNT]"] = {
471202,
},
["Channel: Poison Beam to Target [DNT]"] = {
471203,
1270396,
1286540,
},
["Channel: Necromancy Beam To Target [DNT]"] = {
471204,
1223649,
},
["Missile: Nercromancy [DNT]"] = {
471205,
},
["Missile: Water [DNT]"] = {
471207,
},
["Channel: Water Beam to Target [DNT]"] = {
471208,
},
["[DNT] Ringing Deeps to Undermine"] = {
471209,
1213686,
},
["Junkmaestro's Mega Magnet"] = {
471211,
471212,
1219661,
1219662,
},
["Gallagio Bottle Service"] = {
471213,
471214,
},
["[DNT] Reshii Cloak Bark"] = {
471215,
},
["Tiny Tussle"] = {
471218,
471219,
471714,
471716,
471721,
471723,
471724,
471725,
471756,
471757,
1215497,
1215869,
1215933,
1215938,
1215944,
1215945,
1215952,
1218235,
1218242,
1220991,
1220997,
1220999,
1221000,
1221006,
1221824,
1221825,
1221826,
},
["On Quest Accept - Xal'atath"] = {
471220,
},
["Cliffreach Lightning"] = {
471223,
},
["Gatling Cannon"] = {
471225,
1224669,
},
["[DNT] Capture Device - Impact"] = {
471230,
},
["Lightning Fang"] = {
471232,
},
["[DNT] Capture Device - Channel, Self"] = {
471233,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Arator [DNT]"] = {
471234,
},
["Act 2 - Q03 - Area - Fracture of Laacuna - Summon Alleria [DNT]"] = {
471235,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Alleria Guardian Aura [DNT]"] = {
471237,
},
["[DNT] Capture Device - Dissolve"] = {
471238,
},
["Act 2 - Q03 - Fracture of Laacuna - Summoned Arator Guardian Aura [DNT]"] = {
471239,
},
["Guardian Storm"] = {
471240,
471241,
},
["Harvest Scrap"] = {
471243,
471254,
471255,
471260,
471292,
},
["Light Dash(DNT)"] = {
471244,
},
["Dissolution"] = {
471246,
},
["[DNT] Flag Tracking Quest - Flame Gasket Closed"] = {
471248,
},
["[DNT] Flag Tracking Quest - Simple 05 - Treasure Looted"] = {
471249,
},
["[DNT]Flag Tracking Quest - Plunger Looted"] = {
471250,
},
["Hawker Cosmetic"] = {
471251,
},
["Golf Fling"] = {
471256,
},
["Heads-Up Shot"] = {
471257,
},
["Infused Bolt"] = {
471258,
},
["Void Anti-Air"] = {
471262,
},
["Act 2 - Q03 - Spy on Shadowlord Vesheen - Kill Credit to Player Only [DNT]"] = {
471281,
},
["Stormtouched Claw"] = {
471282,
},
["Act 2 - Q03 - Alleria's Void Portal - Teleport to Quest Completion [DNT]"] = {
471284,
},
["Lightning Frenzy"] = {
471285,
},
["[DNT] Capture Device - Override Aura"] = {
471288,
},
["Hulking Flail"] = {
471293,
1232794,
},
["[DNT] Spellvis for Fireworks Hat"] = {
471297,
},
["Blisterizer Mk. II"] = {
471299,
471308,
},
["[DNT] Zuldazar To Undermine"] = {
471300,
},
["Void Metamorphosis"] = {
471306,
473671,
1217605,
1217607,
1225789,
1261907,
},
["Windy State [DNT]"] = {
471307,
},
["[DNT] Undermine to Zuldazar"] = {
471310,
1213698,
},
["Grabbing desperately"] = {
471312,
471328,
},
["[DNT] Undermine to Ringing Deeps"] = {
471314,
1213682,
},
["Vile Contamination"] = {
471316,
473602,
},
["Steeled Mind 1"] = {
471317,
},
["Steeled Mind 2"] = {
471318,
},
["Steeled Mind 3"] = {
471320,
},
["Steeled Mind 4"] = {
471321,
},
["Steeled Mind 5"] = {
471322,
},
["Act 2 - Q03 - Devouring Seeker - Stealth Detection Circle [DNT]"] = {
471326,
},
["[DNT] Assist Crew - Wave Trigger Ping (REM)"] = {
471329,
},
["[DNT] Flag Tracking Quest - Simple 03 - Treasure Looted"] = {
471330,
},
["[DNT] Reverse Ping Player"] = {
471331,
},
["[DNT] Ping Importer"] = {
471332,
},
["PH.Throw Axe"] = {
471334,
},
["Insta-Bush 9000"] = {
471336,
},
["Push Actionset - Suggest Names 01 [DNT]"] = {
471339,
},
["Push Actionset - Suggest Names 02 [DNT]"] = {
471340,
},
["Push Actionset - Suggest Names 03 [DNT]"] = {
471343,
},
["On Target"] = {
471348,
474257,
},
["Fishing Journal - Learn - \"Gold\" Fish"] = {
471349,
},
["Obsidian Arrowhead"] = {
471350,
},
["Juice It!"] = {
471352,
},
["[DNT] Spellvis for Tub Fire"] = {
471353,
},
["Learn Transmog: Swabbie's Shovel"] = {
471354,
},
["Learn Transmog: Swabbie's Oar"] = {
471356,
471357,
},
["Lightning Rage"] = {
471358,
471370,
},
["\"Gold\" Fish"] = {
471359,
},
["Quest Completion"] = {
471360,
},
["No Winner BCT [DNT]"] = {
471362,
},
["Undermine"] = {
471365,
},
["Tensile Bowstring"] = {
471366,
},
["[DNT] Flag Tracking Quest - Simple 06 - Treasure Looted"] = {
471367,
},
["Blair's \"Gold\" Fish Exchange"] = {
471368,
},
["Precision Detonation"] = {
471369,
474199,
},
["Learn Transmog: Plunderlord's Stormridden Neck-Serverer"] = {
471377,
},
["Learn Transmog: Plunderlord's Stormridden Rapier"] = {
471378,
},
["Learn Transmog: Plunderlord's Stormridden Cutlass"] = {
471379,
},
["Learn Transmog: Plunderlord's Stormridden Sigil"] = {
471380,
},
["Learn Transmog: Plunderlord's Stormridden Hand Cannon"] = {
471381,
},
["Test Pilot's Go-Pack"] = {
471383,
},
["Learn Transmog: First Mate's Dashing Cap"] = {
471384,
},
["Learn Transmog: First Mate's Dashing Headgear"] = {
471385,
},
["Learn Transmog: Plunderlord's Stormridden Tricorne"] = {
471386,
},
["Learn Transmog: Plunderlord's Old Eye Patch"] = {
471387,
},
["Learn Transmog: Plunderlord's Old Hat"] = {
471388,
},
["Learn Transmog: Plunderlord's Stormridden Spaulders"] = {
471389,
},
["Learn Transmog: Plunderlord's Stormridden Drapery"] = {
471390,
},
["Learn Transmog: Plunderlord's Stormridden Waistcoat"] = {
471391,
},
["Learn Transmog: Plunderlord's Stormridden Cuffs"] = {
471392,
},
["Learn Transmog: Plunderlord's Stormridden Pilferers"] = {
471393,
},
["Learn Transmog: Plunderlord's Stormridden Cinch"] = {
471395,
},
["Learn Transmog: Plunderlord's Stormridden Trousers"] = {
471396,
},
["Learn Transmog: Plunderlord's Stormridden Muckscrapers"] = {
471397,
},
["Summon Drone"] = {
471398,
1216105,
},
["Unrelenting CAR-nage"] = {
471403,
471506,
471507,
471508,
471509,
471510,
471849,
471853,
},
["Blackwater Pirate"] = {
471404,
472090,
},
["[DNT] Stomp Dust"] = {
471405,
},
["[DNT] Roller Ball"] = {
471406,
},
["[DNT] Strange Storm"] = {
471409,
},
["Despawn Drone"] = {
471410,
},
["Storm-Tossed"] = {
471412,
},
["Infused Claw"] = {
471416,
471417,
},
["Act 2 - Q03 - Gloom Hunter Transform + Name [DNT]"] = {
471418,
},
["[DNT] Curious Cloud"] = {
471420,
},
["[DNT] Ping Cloud Bunny"] = {
471422,
},
["Dark Coating"] = {
471423,
1216557,
},
["Focused Storm"] = {
471424,
471425,
},
["Focused Barrage"] = {
471426,
},
["Improved Streamline"] = {
471427,
},
["Accuracy By Volume"] = {
471428,
},
["[DNT] Spellvis for Suspicious Book"] = {
471430,
},
["Channel: Broker Beam to Target [DNT]"] = {
471431,
1249241,
},
["[NYI] Nitro Boost"] = {
471448,
},
["Curse of Lost Legacy"] = {
471449,
},
["Enter Riot Phase [DNT]"] = {
471451,
},
["Exit Riot Phase [DNT]"] = {
471452,
},
["<DNT> Test Bar"] = {
471457,
},
["Boltwrench Broiler"] = {
471459,
471460,
471463,
471486,
},
["Player Copy [DNT]"] = {
471469,
471471,
471472,
472685,
472687,
472689,
1231068,
1231069,
1231071,
1231177,
1231180,
},
["Using Controller [DNT]"] = {
471475,
},
["Missile: Cosmic Void [DNT]"] = {
471476,
},
["Channel: Cosmic Void Beam to Target [DNT]"] = {
471478,
1231209,
1240150,
1256248,
1259353,
1263864,
1269129,
1269131,
1269132,
1269133,
1269147,
1278122,
1286609,
},
["Sparklesnap"] = {
471479,
473464,
},
["Learn Spell: Sparklesnap"] = {
471488,
},
["[DNT]Cosmic spawn missile"] = {
471489,
472796,
472826,
},
["Firelight Blast"] = {
471490,
},
["Ursol's Warding"] = {
471491,
471492,
},
["Slime Bubble [DNT]"] = {
471496,
},
["Lasting Words"] = {
471504,
},
["[DNT] Ghost Purple"] = {
472438,
},
["Act 2 - Q05a - Ancestral K'areshi Relic repossessed Kill Credit [DNT]"] = {
471515,
},
["<DNT> Energize"] = {
471519,
},
["<DNT> Energize Aura"] = {
471520,
},
["Sign of the Explorer"] = {
471521,
},
["Glyph of Energetic Ascendance"] = {
471527,
},
["Energetic Ascendance"] = {
471528,
},
["Act 2 - Q05a/b - Quest Accept Conversation [DNT]"] = {
471529,
},
["[DNT] Ambush Jump"] = {
471532,
471533,
471534,
471540,
},
["Timely Buzzbee"] = {
471538,
},
["Cancel Beam [DNT]"] = {
471539,
},
["Mug's Moxie Jug"] = {
471548,
474376,
},
["Flickering Lantern"] = {
471549,
},
["Summon: Void Spark [DNT]"] = {
471550,
},
["Enhance Zone [DNT]"] = {
471551,
471558,
},
["Channel: Necromancy Nova (Low) [DNT]"] = {
471552,
},
["Crates [DNT]"] = {
471553,
},
["Phase Diving"] = {
471554,
474435,
1214374,
1220442,
1228066,
1230109,
1232207,
1232742,
1236571,
1236777,
1237673,
1237674,
1237781,
1237787,
1240870,
1243380,
},
["King of Carnage"] = {
471557,
1220677,
1220733,
},
["Leash Area Trigger [DNT]"] = {
471560,
},
["Thrayir, Eyes of the Siren"] = {
471562,
},
["Reverb Radio"] = {
471567,
},
["Void Spark - Destroyed [DNT]"] = {
471569,
},
["[DNT]Player Ping"] = {
471581,
471582,
},
["Mobilize Mechadrones"] = {
471585,
471593,
471595,
472036,
472038,
472103,
472109,
472110,
472349,
472862,
473386,
473839,
},
["Act 2 - Q07 - Alleria Throw Trap 01 - Throw [DNT]"] = {
471586,
},
["Act 2 - Q07 - Alleria Throw Trap 03 - Demon Creator Summon Personal Invis Trap [DNT]"] = {
471589,
},
["Riot!"] = {
471590,
},
["Enter Combat Phase [DNT]"] = {
471591,
},
["Cosmetic - Oily Smoke with Sparks (Chest)"] = {
471599,
},
["Ironforge Express"] = {
471605,
473705,
1293516,
},
["Xal'athat's Gaze"] = {
471606,
472492,
472493,
},
["[DNT] Xal'athat's Gaze"] = {
471607,
},
["Teleport to Ironforge"] = {
471608,
},
["Broker Disguise"] = {
471610,
},
["[DNT] Bee on Head"] = {
471612,
},
["[DNT] Despawn Clone"] = {
471613,
},
["[DNT] Freeze Tag - Vulpin Cosmetics"] = {
471615,
},
["Arena Boss Death Tracker"] = {
471617,
},
["[DNT] Exhaust Vents Missiles"] = {
471618,
},
["Storm Rush"] = {
471620,
471621,
471622,
},
["Dummy Aura - Disable Costume VOs [DNT]"] = {
471624,
},
["Combo Attack"] = {
471633,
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
471636,
471644,
471680,
471682,
471683,
471717,
471752,
471753,
471754,
471844,
471861,
472353,
472390,
472391,
472392,
472393,
472394,
472395,
472396,
472397,
472398,
472399,
472400,
472401,
472402,
472403,
472406,
472407,
472408,
472409,
472410,
472416,
472417,
472424,
472881,
1214831,
1214832,
},
["[DNT] Xal'atath's Gaze"] = {
471637,
471642,
},
["[DNT] Biker Weapons Destroyed Kill Credit"] = {
471639,
},
["Inferno-Blaster 3000"] = {
471640,
471647,
},
["Act 2 - Q07 - Combat Start Area Trigger [DNT]"] = {
471649,
},
["[DNT] Accept Conversation"] = {
471651,
1220505,
1221777,
1223734,
1224010,
1272857,
1284000,
1285062,
},
["Broadcast Orders"] = {
471652,
471659,
1216413,
},
["Climbing Power"] = {
471654,
},
["Launch Lich King"] = {
471655,
471656,
471657,
471658,
1214132,
1285800,
},
["Raised Guard"] = {
471660,
},
["Sustained Volley"] = {
471663,
471670,
471674,
471677,
471678,
},
["Swift as the Night"] = {
471664,
471672,
472224,
472226,
472227,
},
["Offensive: Celestial Barrage"] = {
471665,
},
["Slimy Membrane"] = {
471669,
},
["Crimson Grenade"] = {
471671,
},
["Depth's Grasp Immunity"] = {
471676,
},
["Ve'nari's Portation Tag"] = {
471679,
1220617,
1224021,
},
["Strength of the Deep"] = {
471681,
},
["On Quest Accept - Flying Segment"] = {
471686,
},
["ThermaCell"] = {
471687,
471688,
},
["Power Plant"] = {
471689,
471690,
},
["ElectroShield-3000"] = {
471692,
},
["Overclock!"] = {
471693,
},
["Hooktalon"] = {
471696,
},
["Learn Spell: Hooktalon"] = {
471697,
},
["Act 2 - Q07 - Summon Shadowlord Vesheen [DNT]"] = {
471700,
},
["Act 2 - Q07 - Summon Arator [DNT]"] = {
471702,
},
["Silenced Rocket Launcher"] = {
471704,
471705,
471709,
},
["[DNT] Force Cast Clone Despawn"] = {
471710,
},
["[DNT] Test Sound Gold Bolt Small"] = {
471712,
},
["[DNT] Test Sound Gold Bolt Medium"] = {
471713,
},
["Coral Regrowth"] = {
471732,
},
["Restorative Algae"] = {
471733,
},
["[DNT] Test Sound Gold Bolt"] = {
471735,
},
["Jettison Kelp"] = {
471736,
471738,
471739,
471740,
1217456,
},
["[DNT] Test Sound Gold Channel Omni"] = {
471737,
},
["Sea Breath"] = {
471744,
},
["Learn Spell: Plunderlord's Midnight Crocolisk"] = {
471747,
},
["Thermal Battery"] = {
471749,
471856,
471869,
},
["Portentous Present"] = {
471751,
},
["Emperor's Favor"] = {
471761,
},
["Ensemble: Forged Aspirant's Cloth Armor"] = {
471764,
},
["Ensemble: Forged Aspirant's Leather Armor"] = {
471765,
},
["Ensemble: Forged Aspirant's Mail Armor"] = {
471766,
},
["Ensemble: Forged Aspirant's Plate Armor"] = {
471767,
},
["Ensemble: Forged Gladiator's Death Knight Armor"] = {
471768,
},
["Ensemble: Forged Gladiator's Demon Hunter Armor"] = {
471769,
},
["Ensemble: Forged Gladiator's Druid Armor"] = {
471770,
},
["Ensemble: Forged Gladiator's Evoker Armor"] = {
471771,
},
["Ensemble: Forged Gladiator's Hunter Armor"] = {
471772,
},
["Ensemble: Forged Gladiator's Mage Armor"] = {
471773,
},
["Ensemble: Forged Gladiator's Monk Armor"] = {
471774,
},
["Ensemble: Forged Gladiator's Paladin Armor"] = {
471775,
},
["Ensemble: Forged Gladiator's Priest Armor"] = {
471776,
},
["Ensemble: Forged Gladiator's Rogue Armor"] = {
471777,
},
["Ensemble: Forged Gladiator's Shaman Armor"] = {
471778,
},
["Ensemble: Forged Gladiator's Warlock Armor"] = {
471779,
},
["Ensemble: Forged Gladiator's Warrior Armor"] = {
471780,
},
["Ensemble: Elite Forged Gladiator's Death Knight Armor"] = {
471781,
},
["Ensemble: Elite Forged Gladiator's Demon Hunter Armor"] = {
471782,
},
["Ensemble: Elite Forged Gladiator's Druid Armor"] = {
471783,
},
["Ensemble: Elite Forged Gladiator's Evoker Armor"] = {
471784,
},
["Ensemble: Elite Forged Gladiator's Hunter Armor"] = {
471785,
},
["Ensemble: Elite Forged Gladiator's Mage Armor"] = {
471786,
},
["Ensemble: Elite Forged Gladiator's Monk Armor"] = {
471787,
},
["Ensemble: Elite Forged Gladiator's Paladin Armor"] = {
471788,
},
["Ensemble: Elite Forged Gladiator's Priest Armor"] = {
471789,
},
["Ensemble: Elite Forged Gladiator's Rogue Armor"] = {
471790,
},
["Ensemble: Elite Forged Gladiator's Shaman Armor"] = {
471791,
},
["Ensemble: Elite Forged Gladiator's Warlock Armor"] = {
471792,
},
["Ensemble: Elite Forged Gladiator's Warrior Armor"] = {
471793,
},
["Ensemble: Prized Aspirant's Cloth Armor"] = {
471794,
},
["Ensemble: Prized Aspirant's Leather Armor"] = {
471795,
},
["Ensemble: Prized Aspirant's Mail Armor"] = {
471796,
},
["Learn Spell: Parley (Pet)"] = {
471799,
},
["Race Times: Breakneck Bolt"] = {
471801,
},
["Race Times: Junkyard Jaunt"] = {
471802,
},
["Race Times: Casino Cruise"] = {
471803,
},
["Race Times: Sandy Scuttle"] = {
471804,
},
["Turbulent Arrows"] = {
471810,
472635,
474681,
1253977,
},
["Firecracker"] = {
471811,
},
["Ensemble: Prized Aspirant's Plate Armor"] = {
471812,
},
["Ensemble: Prized Gladiator's Death Knight Armor"] = {
471813,
},
["Ensemble: Prized Gladiator's Demon Hunter Armor"] = {
471814,
},
["Ensemble: Prized Gladiator's Druid Armor"] = {
471815,
},
["Ensemble: Prized Gladiator's Evoker Armor"] = {
471816,
},
["Ensemble: Prized Gladiator's Hunter Armor"] = {
471817,
},
["Ensemble: Prized Gladiator's Mage Armor"] = {
471818,
},
["Ensemble: Prized Gladiator's Monk Armor"] = {
471819,
},
["Ensemble: Prized Gladiator's Paladin Armor"] = {
471820,
},
["Ensemble: Prized Gladiator's Priest Armor"] = {
471821,
},
["Ensemble: Prized Gladiator's Rogue Armor"] = {
471822,
},
["Ensemble: Prized Gladiator's Shaman Armor"] = {
471823,
},
["Ensemble: Prized Gladiator's Warlock Armor"] = {
471824,
},
["Ensemble: Prized Gladiator's Warrior Armor"] = {
471825,
},
["Ensemble: Elite Prized Gladiator's Death Knight Armor"] = {
471826,
},
["Ensemble: Elite Prized Gladiator's Demon Hunter Armor"] = {
471827,
},
["Ensemble: Elite Prized Gladiator's Druid Armor"] = {
471828,
},
["Ensemble: Elite Prized Gladiator's Evoker Armor"] = {
471829,
},
["Ensemble: Elite Prized Gladiator's Hunter Armor"] = {
471830,
},
["Ensemble: Elite Prized Gladiator's Mage Armor"] = {
471831,
},
["Ensemble: Elite Prized Gladiator's Monk Armor"] = {
471832,
},
["Ensemble: Elite Prized Gladiator's Paladin Armor"] = {
471833,
},
["Ensemble: Elite Prized Gladiator's Priest Armor"] = {
471834,
},
["Ensemble: Elite Prized Gladiator's Rogue Armor"] = {
471835,
},
["Ensemble: Elite Prized Gladiator's Shaman Armor"] = {
471836,
},
["Ensemble: Elite Prized Gladiator's Warlock Armor"] = {
471837,
},
["Ensemble: Elite Prized Gladiator's Warrior Armor"] = {
471838,
},
["Repair Wiring"] = {
471841,
471845,
},
["Violent Percolation"] = {
471843,
471846,
471847,
471850,
471854,
471855,
471857,
},
["Siphoning Memories"] = {
471859,
},
["On Quest Accept - Ch2 - start"] = {
471866,
},
["RP Scene 0002 Convo"] = {
471871,
},
["[DNT] Inspect Crystal"] = {
471873,
},
["Emerge VFX"] = {
471874,
},
["Howl of the Pack Leader"] = {
471876,
471877,
471878,
472324,
472325,
1223786,
},
["RP Scene No Casino Convo"] = {
471880,
},
["Wyvern's Cry"] = {
471881,
1222271,
},
["Hiding Away"] = {
471882,
},
["RP Scene Wrong Way Convo"] = {
471883,
471884,
471885,
471886,
471887,
471888,
},
["RP Scene 0003 Convo"] = {
471890,
},
["Mod Scale 95-105%"] = {
471891,
},
["Wily Rat"] = {
471893,
},
["Lab Rat"] = {
471895,
},
["Acid-Drenched Rat"] = {
471896,
},
["Underroach"] = {
471897,
},
["Alchemical Runoff"] = {
471898,
1221526,
},
["Cruncher"] = {
471899,
},
["Goggles"] = {
471900,
},
["Scruff"] = {
471901,
},
["Foreman"] = {
471902,
},
["Grinner"] = {
471903,
},
["Eepy"] = {
471904,
},
["Throw Junk [DNT]"] = {
471905,
},
["Junk with Potential"] = {
471906,
},
["Mutt"] = {
471907,
},
["Venture Crab"] = {
471908,
},
["Bombshell Crab"] = {
471909,
},
["Cave Crab"] = {
471910,
},
["Kaja Crab"] = {
471911,
},
["Tropical Frog"] = {
471912,
},
["Just Trash"] = {
471913,
},
["Paleshell Crab"] = {
471917,
},
["Rocketfist"] = {
471918,
},
["Blackwater Kegmover"] = {
471920,
},
["Venture Companyman"] = {
471921,
},
["Mr. DELVER"] = {
471922,
1213429,
},
["Personal-Use Sapper"] = {
471923,
},
["Steamwheedle Flunkie"] = {
471924,
},
["Bilgewater Junkhauler"] = {
471925,
},
["Leaking Pipe"] = {
471928,
473212,
},
["Dissolving Spray"] = {
471931,
473328,
},
["Varmint Mark II"] = {
471932,
},
["Fun-Size Flarendo"] = {
471933,
},
["Lime Roboclucker"] = {
471934,
},
["Mega-Mecha Gorilla"] = {
471935,
},
["Ultrahopper EX"] = {
471937,
},
["Crimson Mechasaur"] = {
471939,
},
["Professor Punch"] = {
471940,
},
["Mechagopher"] = {
471941,
},
["Wavebreaker Mechasaur"] = {
471942,
},
["Spring-Loaded Ribbitron"] = {
471943,
},
["Viridian Mechasaur"] = {
471944,
},
["Tiny Torq"] = {
471945,
},
["Iron Chick"] = {
471946,
},
["Crocolopulence"] = {
471948,
},
["RP Scene 0004 Convo"] = {
471949,
},
["RP Scene 0005 Convo"] = {
471950,
},
["Traveling Flames"] = {
471953,
471957,
471992,
474731,
1223999,
},
["RP Scene 0006 Convo"] = {
471955,
},
["RP Scene Halfway Convo"] = {
471956,
},
["RP Scene 0007 Convo"] = {
471958,
471989,
},
["Ensemble: Astral Aspirant's Cloth Armor"] = {
471959,
},
["Ensemble: Astral Aspirant's Leather Armor"] = {
471960,
},
["Ensemble: Astral Aspirant's Mail Armor"] = {
471961,
},
["Ensemble: Astral Aspirant's Plate Armor"] = {
471962,
},
["Ensemble: Astral Gladiator's Death Knight Armor"] = {
471963,
},
["Ensemble: Astral Gladiator's Demon Hunter Armor"] = {
471964,
},
["Ensemble: Astral Gladiator's Druid Armor"] = {
471965,
},
["Ensemble: Astral Gladiator's Evoker Armor"] = {
471966,
},
["Ensemble: Astral Gladiator's Hunter Armor"] = {
471967,
},
["Ensemble: Astral Gladiator's Mage Armor"] = {
471968,
},
["Ensemble: Astral Gladiator's Monk Armor"] = {
471969,
},
["Ensemble: Astral Gladiator's Paladin Armor"] = {
471970,
},
["Ensemble: Astral Gladiator's Priest Armor"] = {
471971,
},
["Ensemble: Astral Gladiator's Rogue Armor"] = {
471972,
},
["Ensemble: Astral Gladiator's Shaman Armor"] = {
471973,
},
["Ensemble: Astral Gladiator's Warlock Armor"] = {
471974,
},
["Ensemble: Astral Gladiator's Warrior Armor"] = {
471975,
},
["Ensemble: Elite Astral Gladiator's Death Knight Armor"] = {
471976,
},
["Ensemble: Elite Astral Gladiator's Demon Hunter Armor"] = {
471977,
},
["Ensemble: Elite Astral Gladiator's Druid Armor"] = {
471978,
},
["Ensemble: Elite Astral Gladiator's Evoker Armor"] = {
471979,
},
["Ensemble: Elite Astral Gladiator's Hunter Armor"] = {
471980,
},
["Ensemble: Elite Astral Gladiator's Mage Armor"] = {
471981,
},
["Ensemble: Elite Astral Gladiator's Monk Armor"] = {
471982,
},
["Ensemble: Elite Astral Gladiator's Paladin Armor"] = {
471983,
},
["Ensemble: Elite Astral Gladiator's Priest Armor"] = {
471984,
},
["Ensemble: Elite Astral Gladiator's Rogue Armor"] = {
471985,
},
["Ensemble: Elite Astral Gladiator's Shaman Armor"] = {
471986,
},
["Ensemble: Elite Astral Gladiator's Warlock Armor"] = {
471987,
},
["Ensemble: Elite Astral Gladiator's Warrior Armor"] = {
471988,
},
["Bear Summon"] = {
471990,
471993,
1225858,
},
["RP Scene 0008 Convo"] = {
471991,
},
["RP Scene 0009 Convo"] = {
471994,
},
["Gold Tooth Bite"] = {
471996,
472069,
},
["Light and Shadow"] = {
471997,
471998,
472000,
},
["Global - Replace Stand With ReadyUnarmed (Spawn)"] = {
472003,
},
["Global - Replace Stand With Ready2H (Spawn)"] = {
472004,
},
["RP Scene 0010 Convo"] = {
472007,
},
["RP Scene 0011 Convo"] = {
472008,
},
["Arsenal: Forged Aspirant's Weapons"] = {
472010,
},
["Arsenal: Forged Gladiator's Weapons"] = {
472011,
},
["Arsenal: Elite Forged Gladiator's Weapons"] = {
472012,
},
["Arsenal: Prized Aspirant's Weapons"] = {
472013,
},
["Arsenal: Prized Gladiator's Weapons"] = {
472014,
},
["Arsenal: Elite Prized Gladiator's Weapons"] = {
472015,
},
["RP Scene 0012 Convo"] = {
472016,
},
["Undermine Stockpile"] = {
472017,
},
["Energetic Gluttony"] = {
472019,
},
["Arsenal: Astral Aspirant's Weapons"] = {
472021,
},
["Arsenal: Astral Gladiator's Weapons"] = {
472022,
},
["Arsenal: Elite Astral Gladiator's Weapons"] = {
472023,
},
["RP Scene 0013 Convo"] = {
472024,
},
["RP Scene 0014 Convo"] = {
472025,
},
["Void Spark - Complete [DNT]"] = {
472026,
},
["RP Scene 0015 Convo"] = {
472027,
},
["Blood-B-Gone"] = {
472028,
472177,
472179,
472183,
472193,
472203,
1219478,
1222347,
},
["RP Scene 0016 Convo"] = {
472029,
},
["RP Scene 0017 Convo"] = {
472033,
},
["RP Scene 0018 Convo"] = {
472034,
},
["RP Scene 0019 Convo"] = {
472037,
},
["[DNT] Xal'aport on Player"] = {
472040,
},
["[Do not use][DNT]Intrepid Strike"] = {
472055,
},
["Hot Mess"] = {
472056,
472057,
},
["Singing Runes"] = {
472065,
},
["Locked In: Shock"] = {
472075,
},
["Locked In: Coin and Bomb"] = {
472076,
},
["Unstable Haste"] = {
472077,
472085,
472086,
},
["Locked In: Flame"] = {
472078,
},
["Locked In: Coin"] = {
472079,
},
["Locked In: Bomb"] = {
472080,
},
["Locked In: Coin and Shock"] = {
472082,
},
["Locked In: Flame and Bomb"] = {
472083,
},
["Locked In: Flame and Coin"] = {
472087,
},
["Locked In: Shock and Bomb"] = {
472088,
},
["Locked In: Shock and Flame"] = {
472089,
},
["Raise Skeletons"] = {
472093,
472105,
472106,
472107,
472108,
472119,
472147,
},
["[PH] Strengthen Cyrce's Circlet - REUSE"] = {
472099,
},
["Goblin Boss"] = {
472100,
472101,
1216936,
},
["Debilitating Blow"] = {
472111,
},
["Not Locked In"] = {
472123,
},
["Turbo-Drain 5000"] = {
472125,
472127,
472350,
472580,
},
["Singular Sanitation Expertise 3"] = {
472152,
},
["The Big Shot"] = {
472153,
472169,
1322569,
},
["Commanding Roar [PH]"] = {
472155,
},
["Astral Gladiator's Fel Bat"] = {
472157,
},
["Singular Sanitation Expertise 2"] = {
472160,
},
["Expansive Mind 2"] = {
472163,
},
["Expansive Mind 3"] = {
472164,
},
["Mind Pulse"] = {
472165,
},
["Scrapfield 9001 Overload"] = {
472167,
},
["[DNT] Ping Bargus"] = {
472168,
472690,
},
["Scrapfield 9001 Recharging"] = {
472170,
472171,
},
["Scrapfield 9001 Imminent Overload"] = {
472172,
},
["[DNT] Awaken Construct"] = {
472176,
},
["Breaking Vesheen's Will"] = {
472192,
},
["Spotty"] = {
472194,
},
["Stormcast"] = {
472198,
472199,
472207,
},
["[DNT] Guide Flame"] = {
472200,
},
["[DNT] Guide Flame - Visual"] = {
472201,
},
["[DNT][DNT] Kill Aura Credit Test - Desolace"] = {
472202,
},
["Deploy Lifterbot"] = {
472204,
472206,
472208,
},
["[DNT][DNT] Desolace Credit Check"] = {
472205,
},
["[DNT] Flag Tracking Quest 01"] = {
472209,
},
["Redeployment Module"] = {
472219,
1215463,
1217281,
},
["Blistering Spite"] = {
472220,
472222,
1221259,
1221791,
},
["Goldmine's Sketchy Water Totem"] = {
472221,
},
["Galvanized Spite"] = {
472223,
472225,
1221256,
1221790,
},
["Goldmine's New Earth Totem"] = {
472230,
},
["Blastburn Roarcannon"] = {
472231,
472233,
472237,
472242,
473154,
473219,
474602,
1218505,
1220510,
},
["Empowering Alleria"] = {
472240,
},
["[DNT] - disable flying"] = {
472249,
},
["Empower Alleria"] = {
472250,
},
["Pollutants Quarantined"] = {
472251,
472252,
},
["Lunar Launcher"] = {
472253,
},
["add decor item test"] = {
472255,
},
["Goldmine's Repaired Fire Totem"] = {
472260,
},
["Survive Void Storm!"] = {
472262,
},
["Act 2 - Q08 - Void storm survived 04 - Trigger Spell on Missile Impact [DNT]"] = {
472268,
1221323,
},
["Act 2 - Q08 - Void storm survived 06 - Kill Credit with Label to Player Only [DNT]"] = {
472272,
},
["Reinforce Armor"] = {
472273,
},
["Carrying De-Pollutant"] = {
472275,
},
["Throw De-Pollutant"] = {
472276,
},
["[DNT] Raz'ida CDI change"] = {
472278,
},
["Stomp Trigger [DNT]"] = {
472279,
472280,
},
["Carrying Pollutants"] = {
472281,
},
["Pickup Trigger [DNT]"] = {
472282,
472283,
},
["Small Visual [DNT]"] = {
472285,
},
["Large Visual [DNT]"] = {
472286,
},
["Excitement"] = {
472291,
1214164,
},
["Sparkblast Ignition"] = {
472295,
472296,
472297,
472306,
1214687,
1218338,
},
["Flame Icon"] = {
472308,
},
["Coin Icon"] = {
472309,
},
["Bomb Icon"] = {
472310,
},
["[DNT] Clear Zaps"] = {
472313,
},
["Act 2 - Q08 - Area - Shan'dorah - Summon Arator [DNT]"] = {
472314,
},
["Act 2 - Q08 - Arator's Resist Vesheen's Power Area Trigger [DNT]"] = {
472316,
},
["Assist Arator"] = {
472318,
},
["11.0 Delves - Nerubian01 - Stuck Goblin Flailing (Hufton)"] = {
472319,
},
["Veteran of Ironforge"] = {
472321,
472650,
473169,
473233,
473234,
473237,
473241,
473250,
1223582,
},
["[NYI] Lasso Ability"] = {
472322,
},
["Resisting Vesheen's Power"] = {
472328,
472344,
},
["Resentful Strike"] = {
472329,
},
["Surveyed Ground"] = {
472338,
},
["[DNT] Brother 01 Credit"] = {
472341,
},
["[DNT] Brother 02 Credit"] = {
472342,
},
["[DNT] Brother 03 Credit"] = {
472343,
},
["Shock and Bomb"] = {
472346,
472347,
473030,
473140,
473141,
},
["Pacifist Rig"] = {
472351,
473021,
473031,
473033,
473041,
473045,
473048,
473055,
1213551,
1215044,
1215045,
1215050,
1215052,
1215054,
1215240,
1215958,
1215959,
1215960,
1215962,
1215963,
1215964,
1215970,
1221255,
1221261,
1221264,
1221285,
1221286,
1232541,
1232542,
1232684,
1232696,
1233162,
},
["Dire Summons"] = {
472352,
},
["Divine Procession"] = {
472361,
},
["Brann's Point of View"] = {
472362,
472422,
472964,
},
["[DNT] Unseeming Shift - +5 Stacks"] = {
472363,
},
["Get Out Of There!"] = {
472365,
},
["Don't Stand In Those Webs"] = {
472366,
},
["Act 2 - Q08 - Arator Halfway to Shadowlord Vesheen 02 - Conversation [DNT]"] = {
472367,
},
["Johnny Awesome"] = {
472369,
},
["Goldmine's Overused Air Totem"] = {
472371,
},
["Oil Splash [DNT]"] = {
472372,
},
["Counter Check [DNT]"] = {
472373,
472377,
1215764,
1215765,
1215777,
1215778,
},
["Completion Event [DNT]"] = {
472375,
1215763,
1215780,
},
["Preload (DNT)"] = {
472376,
472379,
473167,
473174,
473175,
1286940,
},
["Pause Story"] = {
472380,
},
["Missile [DNT]"] = {
472382,
1215935,
1232340,
},
["[DNT] Unbound Dissolve Out 3 sec"] = {
472383,
},
["[DNT] Flickering Lantern - NPC"] = {
472385,
},
["[DNT] Treasure - Complex 01 Complete"] = {
472386,
},
["Conductive Surge"] = {
472389,
},
["Holding Clothes [DNT]"] = {
472427,
},
["Piercing Force Implosion"] = {
472428,
1244993,
},
["Holding Cards [DNT]"] = {
472429,
},
["Holding Pool Floaties [DNT]"] = {
472430,
},
["Evangelism"] = {
472433,
},
["[DNT] Sahra Color"] = {
472436,
},
["[DNT] Ghost Blue"] = {
472437,
},
["Living Rose"] = {
472439,
},
["Web Hook Test"] = {
472441,
472444,
},
["[DNT] Inner Sanctum Arcane Storm"] = {
472442,
},
["Hey Buddy!"] = {
472445,
},
["Carrying an Unconscious Goblin"] = {
472448,
},
["Cosmetic - Goblin - Sleep (Dead Anim+ZzZ)"] = {
472451,
},
["Bunny Arrow Visual"] = {
472455,
472473,
472494,
473588,
},
["Comfy Hat"] = {
472456,
1283801,
},
["Missile Loader"] = {
472460,
},
["Darkfuse Re-Grabber"] = {
472461,
472462,
},
["Grappling-Grabber 9000"] = {
472464,
},
["[DNT] Rage"] = {
472469,
},
["Vile Fuel"] = {
472474,
472475,
472510,
472511,
},
["Ursine Fury"] = {
472476,
472478,
},
["Ensemble: Truly Heartfelt Shoulders"] = {
472477,
},
["Love Witch's Sweeper"] = {
472479,
},
["DPS Modifiers"] = {
472483,
1266068,
1266075,
},
["Activating Gateway"] = {
472486,
},
["Silvermoon Sweeper"] = {
472487,
},
["Twilight Witch's Sweeper"] = {
472488,
},
["Sky Witch's Sweeper"] = {
472489,
},
["Hiring"] = {
472491,
472612,
472613,
472614,
},
["[DNT]Radiant Light Cancel Flying Aura"] = {
472502,
},
["[DNT] Drain Reshii"] = {
472503,
},
["Ensemble: Sky Witch's Heartfelt Shoulders"] = {
472509,
},
["Ensemble: Twilight Witch's Heartfelt Shoulders"] = {
472514,
},
["Vantus Rune: Undermine"] = {
472516,
1222234,
1222239,
},
["Vantus Rune: Liberation of Undermine"] = {
472517,
472534,
472535,
472951,
},
["[DNT] Lifeless"] = {
472520,
},
["Vantus Rune: Chrome King Gallywix"] = {
472521,
472591,
},
["11.1 Delves - Nerubians01 - V05 - Hookshot: Pt 2. Jump Charge (Hufton)"] = {
472522,
},
["Envenomed Fangs"] = {
472525,
472539,
},
["Earthshaker Gaol"] = {
472528,
472542,
472545,
472551,
472630,
472631,
474461,
1213676,
1215760,
1220769,
1221060,
},
["Act 2 - Q10 - Maw Gateway used 01 - Despawn Personal Invis Clones + AICast [DNT]"] = {
472529,
},
["[DNT] Crackling Activation"] = {
472530,
},
["Infuse Void"] = {
472531,
472533,
},
["Deth Lazor'd"] = {
472532,
1216151,
},
["Marmaduke"] = {
472536,
},
["Arrow Rain"] = {
472537,
472546,
472548,
472556,
472567,
472570,
472632,
472634,
472668,
474668,
474669,
474671,
474686,
1216449,
1216450,
1216451,
1216454,
1279950,
1279967,
1280012,
1297810,
1297811,
1297812,
},
["Vantus Rune: Vexie and the Geargrinders"] = {
472541,
472604,
},
["Player Launch"] = {
472543,
},
["Volatile Void"] = {
472547,
472549,
},
["Fury of the Wyvern"] = {
472550,
472552,
},
["Control Defuser"] = {
472557,
472646,
},
["Clearing Trash"] = {
472565,
472657,
474166,
},
["Smash Yellow Button"] = {
472572,
},
["Smash Red Button"] = {
472573,
},
["Smash Green Button"] = {
472574,
},
["Smash Blue Button"] = {
472575,
},
["Gazlowe Hold Clipboard/notes/paper + write [DNT]"] = {
472579,
},
["Green Visual [DNT]"] = {
472581,
},
["Blue Visual [DNT]"] = {
472582,
},
["Red Visual [DNT]"] = {
472583,
},
["Yellow Visual [DNT]"] = {
472584,
},
["Submerged [DNT]"] = {
472585,
1229742,
},
["Defusing Protocol"] = {
472587,
},
["Failure Damage [DNT]"] = {
472588,
},
["Arcane Radiation"] = {
472589,
472767,
1219248,
},
["Manifest Void"] = {
472590,
472667,
474416,
474417,
474418,
},
["Vantus Rune: Mug'Zee, Heads of Security"] = {
472592,
472598,
},
["Vantus Rune: One-Armed Bandit"] = {
472593,
472599,
},
["Vantus Rune: Sprocketmonger Lockenstock"] = {
472594,
472600,
},
["Vantus Rune: Stix Bunkjunker"] = {
472595,
472601,
},
["Vantus Rune: Rik Reverb"] = {
472596,
472602,
},
["Vantus Rune: Cauldron of Carnage"] = {
472597,
472603,
},
["[DNT] Wounded Broker Effect"] = {
472605,
},
["Replacement Hat"] = {
472624,
},
["11.1 Delves - Nerubians01 - V05 - Squishy Grub (Hufton)"] = {
472638,
},
["Hogstrider"] = {
472639,
472640,
},
["Deploy Profit M.A.X.-Miner 9000"] = {
472641,
472643,
472644,
472645,
472851,
},
["Test Hotfix bug 10/2/24"] = {
472655,
},
["Shakedown"] = {
472659,
1224443,
},
["Gust Strike"] = {
472663,
},
["Bolt Gale"] = {
472671,
472672,
472682,
472691,
474528,
474552,
1282886,
1282893,
1282895,
1282911,
1283130,
},
["Holding Remote Control [DNT]"] = {
472680,
472698,
1215166,
},
["Launched Player"] = {
472684,
},
["Strut Your Stuff"] = {
472693,
},
["Empower Creation"] = {
472700,
},
["Helper"] = {
472701,
},
["Rip Reality"] = {
472704,
472854,
472860,
472864,
},
["Backpack"] = {
472705,
},
["Umbral Wave"] = {
472706,
474422,
474423,
474425,
1214546,
1214550,
1214608,
},
["Shell Cover"] = {
472707,
472708,
472710,
},
["Repeatable Event - Dastardly Duos - Score Placard"] = {
472711,
},
["Up the Ante"] = {
472718,
472720,
472721,
},
["Slicked Shoes"] = {
472719,
},
["Cracker"] = {
472725,
},
["Horsehair Tether"] = {
472729,
472731,
},
["Debilitating Shriek"] = {
472732,
472733,
472736,
472739,
472791,
474170,
1219491,
},
["S4F3-T Inspection"] = {
472737,
472748,
},
["Pulling Cracker"] = {
472738,
},
["Lead From the Front"] = {
472743,
},
["Splattering Spew"] = {
472745,
472746,
472747,
472754,
472758,
474129,
},
["The Breaker's Song"] = {
472752,
},
["Slice into Bug Bits"] = {
472756,
},
["Toss Goblin Crate"] = {
472760,
},
["Void Extraction"] = {
472764,
1322632,
},
["Slimy Splatter"] = {
472768,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Fast"] = {
472769,
},
["Container of Highly Profitable Sludge"] = {
472770,
},
["[DNT] Anima Dissolve + Transform Invis Stalker - Slow"] = {
472771,
},
["Crate of Somewhat Profitable Sludge"] = {
472772,
},
["Box of Lightly Profitable Sludge"] = {
472773,
},
["[DNT] Imbedded Crystal"] = {
472774,
},
["Leak Visual [DNT]"] = {
472775,
},
["Gunk Splatter"] = {
472776,
472777,
},
["Spark Visual [DNT]"] = {
472778,
},
["Respects"] = {
472779,
},
["Outline Validation [DNT]"] = {
472780,
},
["Token: Shock"] = {
472783,
},
["Spiteful Zapbolt"] = {
472784,
},
["Holding Scrolls"] = {
472786,
},
["Tempest Charged"] = {
472787,
},
["[DNT] Firebud Pollen Collect"] = {
472788,
},
["Summon Flametouched Mana Ray [DNT]"] = {
472789,
},
["Heaving Yank"] = {
472792,
472793,
472795,
472817,
472818,
472822,
472825,
472827,
472829,
472831,
472836,
472840,
474080,
474286,
474313,
1215845,
1219609,
1253305,
1269927,
1269932,
1270114,
1299667,
},
["COSMETIC - Flametouched Mana Ray [DNT]"] = {
472797,
},
["Grand Brann Slam"] = {
472803,
473634,
473645,
473646,
1213202,
},
["Kill Credit: Tablet"] = {
472804,
},
["Innervating Siphon"] = {
472808,
},
["[DNT] Unraveling Cosmetic"] = {
472810,
},
["Profit M.A.X.-Miner 9000"] = {
472814,
},
["Flamethrower DoT"] = {
472816,
},
["Channel: Carry Sack [DNT]"] = {
472820,
},
["[DNT] Issam Cosmetic"] = {
472823,
},
["Token: Flame"] = {
472828,
},
["Coin"] = {
472830,
},
["Token: Coin"] = {
472832,
},
["Token: Bomb"] = {
472837,
},
["Incendiary Bombardment"] = {
472839,
472844,
472845,
472846,
472847,
},
["Whiffed Yank"] = {
472841,
},
["Razorchoke Rupture"] = {
472843,
},
["Neat Rope Trick"] = {
472848,
473716,
473721,
474076,
},
["Insert Bomb Token"] = {
472868,
},
["Utility: Void Tear"] = {
472869,
},
["Explorer's Survival Journal"] = {
472873,
472874,
},
["Proximity Charge"] = {
472875,
472884,
472887,
472890,
},
["Clean up all spawns"] = {
472876,
},
["Insert Shock Token"] = {
472882,
},
["Undermine Arena Reaction Trigger - Low Health"] = {
472883,
},
["Undermine Arena Reaction Trigger"] = {
472885,
},
["Insert Flame Token"] = {
472886,
},
["Bone Hack"] = {
472888,
474065,
},
["Insert Coin Token"] = {
472889,
},
["Undermine Arena VO Cooldown Aura"] = {
472905,
},
["G.R.A.V. Glove"] = {
472908,
472909,
472914,
473039,
473044,
473050,
},
["80 Percent Health"] = {
472911,
},
["Undermine Arena VO Cooldown Aura Player Death"] = {
472913,
},
["[DNT] Ping Ritual Site"] = {
472925,
},
["[DNT] Arcane Meltdown"] = {
472926,
},
["Earth Warden"] = {
472929,
},
["Hunter - Pack Leader - Bear Summon - Dissolve"] = {
472934,
},
["[DNT] Ping Wastelanders for Barks"] = {
472936,
},
["Shock and Flame"] = {
472944,
472948,
473139,
},
["[DNT] Arcane Explosion on Stave"] = {
472946,
},
["Random Arcane Visual Effect"] = {
472949,
1215890,
1269287,
1278071,
1278239,
},
["Random Arcane Beam Visual"] = {
472950,
1215891,
},
["Nemesis Strongbox"] = {
472952,
1239535,
1270179,
},
["Cast Spell if Condition Met [DNT]"] = {
472963,
},
["Vehicle Bar - Forward"] = {
472968,
},
["Latch"] = {
472970,
473006,
473007,
473008,
},
["Kill Credit Timer 01 [DNT]"] = {
472973,
},
["Kill Credit Timer 02 [DNT]"] = {
472976,
},
["[DNT] Boss Channeling Visual"] = {
472977,
},
["Burnnnn!"] = {
472989,
},
["Clear Lorewalking"] = {
472996,
472998,
473000,
473001,
473759,
1256716,
1258360,
1285044,
1285664,
1285926,
},
["Portal to Mmarl"] = {
472997,
},
["Dynamite-Laden Coil"] = {
472999,
473027,
},
["Premium Currency Coil"] = {
473002,
},
["[DNT] Mech Debuff"] = {
473003,
},
["[DNT] Q02a+b Complete Ping"] = {
473004,
},
["Explosive Shrapnel"] = {
473009,
},
["Premium Currency"] = {
473017,
},
["Ensemble: Shining Vestments of the Heavens"] = {
473025,
},
["Ensemble: Radiant Vestments of the Heavens"] = {
473026,
},
["Coin and Shock"] = {
473029,
473142,
473143,
474664,
},
["Dominating Beats"] = {
473035,
473037,
1216646,
},
["Skewering Root"] = {
473046,
473047,
},
["Rushing Tide"] = {
473051,
473052,
},
["Seeking Refreshments"] = {
473056,
},
["Gorey Bite"] = {
473067,
},
["Corpse Cleaner"] = {
473069,
},
["Awaken the Swamp"] = {
473070,
473081,
},
["Sanguine Spew"] = {
473071,
473076,
},
["Boiling Black Blood"] = {
473072,
},
["Entertaining!"] = {
473073,
},
["[DNT] Blocker"] = {
473083,
473084,
1247021,
1249082,
},
["[DNT] Distance Tracker"] = {
473085,
473367,
473368,
1229071,
},
["Leaky Acid"] = {
473086,
},
["Nesting Bombshells"] = {
473087,
},
["Rabid Flamingos"] = {
473088,
},
["Expired Food"] = {
473089,
},
["Cleanup A [DNT]"] = {
473094,
1218676,
1218677,
},
["Cleanup B [DNT]"] = {
473095,
1218678,
1218679,
},
["Cleanup C [DNT]"] = {
473097,
1218680,
1218681,
},
["Cleanup D [DNT]"] = {
473098,
1218682,
1218683,
},
["Cleanup E [DNT]"] = {
473099,
1218684,
1218685,
},
["Cleanup F [DNT]"] = {
473100,
1218686,
1218687,
},
["Cleanup G [DNT]"] = {
473101,
1218688,
1218689,
},
["Validation Aura - Credit [DNT]"] = {
473102,
},
["Mudslide"] = {
473112,
473114,
473116,
473126,
1217802,
},
["Swabbie's Shovel"] = {
473118,
},
["Swabbie's Oar"] = {
473120,
},
["Plunderlord's Stormridden Neck-Severer"] = {
473121,
},
["Plunderlord's Stormridden Rapier"] = {
473122,
},
["Plunderlord's Stormridden Cutlass"] = {
473123,
},
["Plunderlord's Stormridden Sigil"] = {
473124,
},
["Plunderlord's Stormridden Hand Cannon"] = {
473125,
},
["Rock Hound Mica"] = {
473127,
},
["Pillaged Parrot"] = {
473128,
},
["[DNT] TP To Player"] = {
473129,
},
["[DNT] Arcane Meltdown - NPC"] = {
473130,
},
["Bomb Pile"] = {
473132,
1214345,
},
["Aura [DNT]"] = {
473136,
},
["Soweezi's Vintage Waveshredder"] = {
473137,
},
["Crystal Matrix Alignment"] = {
473145,
},
["Complete Siren Isle Puzzle [DNT]"] = {
473146,
},
["Pilot Light Charging"] = {
473147,
},
["Explored (DNT)"] = {
473151,
},
["Rock-in-a-Bottle"] = {
473162,
473163,
},
["Hyper Coil"] = {
473164,
},
["Rapid Extraction"] = {
473168,
473176,
473177,
},
["Greasy Well Fed"] = {
473173,
473181,
473183,
473184,
},
["Voltaic Streak"] = {
473178,
},
["Knuckle Duster"] = {
473179,
},
["Bronze Goblin Waveshredder"] = {
473188,
},
["Azerite Eruption"] = {
473196,
473198,
1213138,
1227386,
},
["Placing trophy"] = {
473204,
1226254,
1226257,
1226258,
},
["Eerie Presence"] = {
473206,
},
["Rune Shatter"] = {
473207,
},
["Summon Slimes [DNT]"] = {
473208,
},
["Thwacked!"] = {
473209,
},
["Activating - Rune Shatter"] = {
473210,
},
["Boomstick Blitz"] = {
473211,
},
["[DNT] Summon Void Creeper"] = {
473213,
473731,
},
["[DNT] Transform non party members"] = {
473225,
},
["Maximum Output"] = {
473227,
},
["Summon Hotrod, Reset 3"] = {
473231,
},
["[DNT] Summon Distressed Fox"] = {
473236,
},
["Rally Supporters"] = {
473239,
},
["Headline Slam"] = {
473242,
473243,
473246,
},
["RP Scene 0001 Jetpacks"] = {
473247,
},
["[DNT] Spellguard Aura"] = {
473249,
},
["[DNT]TEST - Instant Mana Burn"] = {
473252,
},
["[DNT] Red Caution"] = {
473255,
},
["[DNT] INSTANT Power Burn Test AreaTrigger"] = {
473256,
},
["Crowd Dispersal"] = {
473258,
},
["Summon Bound Creeper"] = {
473272,
},
["Summon Bound Observer"] = {
473274,
},
["Activate Inventions!"] = {
473276,
1215199,
1221320,
},
["Bronzebeard's Brown Bear"] = {
473280,
473281,
473521,
473703,
1222803,
1222804,
},
["Wave Scrambler 2000"] = {
473282,
},
["Hazardous Wreckage"] = {
473284,
},
["Excessive Electrification"] = {
473287,
},
["Walk and Talk [DNT]"] = {
473292,
},
["[DNT] Boss Aura"] = {
473296,
},
["Wanderer Liu"] = {
473300,
},
["[DNT] Geological Report"] = {
473301,
},
["Landlubber"] = {
473303,
},
["[DNT] Technician Report"] = {
473305,
},
["[DNT] Botanical Report"] = {
473306,
},
["[DNT] Reverse Cast Petting"] = {
473308,
},
["[DNT] Spellvis for Croc Trophy"] = {
473310,
},
["[DNT] Spellvis for Rat Trophy"] = {
473311,
},
["[DNT] Spellvis for Captain Trophy"] = {
473318,
},
["Bear Dressing"] = {
473326,
},
["Move Position [DNT]"] = {
473329,
},
["Viscous Muck"] = {
473330,
473332,
473343,
},
["\"Applied Mixology\" - Arcane Swirly State Visual [DNT]"] = {
473334,
},
["Amplified Blitz"] = {
473335,
},
["Hide Feedback Effects (DNT)"] = {
473336,
},
["\"Applied Mixology\" - Azerite Swirly State Visual [DNT]"] = {
473337,
},
["\"Applied Mixology\" - Void Swirly State Visual [DNT]"] = {
473339,
},
["Wyvern Dressing"] = {
473340,
},
["the Treasured"] = {
473341,
},
["Set Bit [DNT]"] = {
473344,
},
["Voidstorm [DNT]"] = {
473345,
1223300,
},
["Periodic Black Blood Missile"] = {
473346,
},
["Blood Release"] = {
473347,
473348,
1270258,
1270261,
},
["Electrocrush"] = {
473351,
473836,
473838,
},
["Pheromone Disperser"] = {
473352,
473353,
474033,
474034,
},
["Listen in"] = {
473360,
},
["[DNT] Container 1 Filled"] = {
473361,
},
["Portal to Westfall"] = {
473366,
474319,
},
["Eagle's Accuracy"] = {
473369,
},
["[DNT] Artifact Ping"] = {
473371,
473372,
473373,
},
["Forking Voltage"] = {
473376,
},
["Bullet Hell"] = {
473378,
},
["Target Acquisition"] = {
473379,
},
["[DNT] Artifact Visible"] = {
473381,
},
["No Scope"] = {
473385,
},
["Scrap Shot"] = {
473388,
1218448,
},
["Warding Void"] = {
473389,
},
["[DNT] Void Barrier"] = {
473393,
},
["Reconfiguring for Spell Casting"] = {
473400,
},
["Reconfiguring for Melee Combat"] = {
473401,
},
["Cheating!"] = {
473402,
},
["G.O.L.E.M Jr."] = {
473407,
},
["Mine Field"] = {
473415,
},
["Inspect Crystal"] = {
473418,
},
["Summon Alleria During Attack"] = {
473422,
},
["Alleria during Attack"] = {
473423,
},
["Following the Darkness"] = {
473430,
},
["Go-Go Juice"] = {
473434,
},
["Validation Aura - Recent [DNT]"] = {
473437,
},
["High Explosive Rockets"] = {
473440,
},
["Teleport - Gate of the Setting Sun"] = {
473442,
473542,
},
["Teleport - Mogu'Shan Palace"] = {
473444,
473559,
},
["Teleport - Scarlet Halls"] = {
473445,
473560,
},
["Teleport - Scarlet Monastery"] = {
473446,
473562,
},
["Teleport - Scholomance"] = {
473447,
473563,
},
["Teleport - Shado-Pan Monastery"] = {
473452,
473564,
},
["Teleport - Siege of Niuzao Temple"] = {
473455,
473565,
},
["Teleport - Stormstout Brewery"] = {
473456,
473566,
},
["Teleport - Temple of the Jade Serpent"] = {
473457,
473567,
},
["Teleport - Mogu'Shan Vaults"] = {
473458,
473569,
},
["Teleport - Heart of Fear"] = {
473460,
473571,
},
["Summon Wyvern - FX"] = {
473461,
},
["Teleport - Terrace of Endless Spring"] = {
473462,
473572,
},
["Teleport - Throne of Thunder"] = {
473463,
473573,
},
["Teleport - Siege of Orgrimmar"] = {
473465,
473575,
},
["Putrigill Stench"] = {
473468,
},
["11.2 K'aresh - LS06 - Q03 - Flamethrower Backpack (SMART)"] = {
473470,
},
["Cancel Following The Darkness"] = {
473471,
},
["Jani's Trashpile"] = {
473472,
},
["Pungent Putrigill"] = {
473474,
473475,
},
["Active Event [DNT]"] = {
473483,
},
["Wave Start Backup [DNT]"] = {
473484,
},
["Wave Start Backup Credit [DNT]"] = {
473485,
},
["Wave 1 Complete Ping [DNT]"] = {
473486,
},
["Overloading the Siphon"] = {
473489,
},
["From Death, Life"] = {
473491,
1221200,
},
["Spin the Reels"] = {
473492,
},
["Bad Medicine"] = {
473494,
1244943,
},
["Recently Cheated"] = {
473497,
},
["Ride the Skypiercer"] = {
473502,
473503,
},
["Wave 2 Complete Ping [DNT]"] = {
473505,
},
["Soaked in Oil"] = {
473507,
},
["Wave 3 Complete Ping [DNT]"] = {
473509,
},
["Wave 4 Complete Ping [DNT]"] = {
473511,
},
["Feast of the Damned"] = {
473513,
1215984,
},
["Kill Credit: Waves Complete [DNT]"] = {
473514,
473517,
473528,
},
["[DNT] Intro - Swap Amps"] = {
473515,
},
["Shhhhhh!"] = {
473518,
},
["Windrunner Quiver"] = {
473523,
},
["Empty Tank"] = {
473531,
1214332,
},
["Flurry of Punches"] = {
473539,
473541,
},
["Well of Darkness"] = {
473540,
473576,
1222949,
1223803,
1223804,
},
["[DNT] Arathi Sprinter"] = {
473543,
},
["[DNT] Player Appearance Aura - Tier 4"] = {
473545,
},
["Sleepy Liu"] = {
473547,
},
["Nullbomb"] = {
473548,
1219334,
},
["B.B.B.F.G."] = {
473549,
473594,
473637,
473651,
1217652,
1217653,
1217743,
1217748,
1217751,
1218403,
},
["[DNT] Unreliable Goblin Waveshredder"] = {
473578,
},
["[DNT] Unreliable Goblin Waveshredder Explosion"] = {
473580,
},
["Elevator Down"] = {
473582,
},
["Departing Runes"] = {
473585,
},
["Vault Departure"] = {
473586,
},
["Carry Battery"] = {
473587,
473807,
},
["Carrying Battery"] = {
473592,
1294429,
},
["Holding Sniper Rifle"] = {
473593,
},
["Treasure!"] = {
473597,
},
["Count Aura [DNT]"] = {
473599,
},
["Event Checker [DNT]"] = {
473623,
},
["Abandon To the Veiled Market [DNT]"] = {
473625,
},
["Dark Walker"] = {
473627,
},
["Throw Charged Battery"] = {
473628,
473711,
473712,
},
["Event Choice Debugger [DNT]"] = {
473635,
},
["High Maintenance"] = {
473636,
473638,
},
["Fierce Slash"] = {
473640,
},
["Phial Toss"] = {
473642,
473644,
473647,
},
["Shattered Phial"] = {
473648,
473649,
},
["Scrapbomb"] = {
473650,
473652,
473653,
473654,
1213681,
1214083,
1217753,
1217755,
1217765,
1217773,
},
["Hype Fever!"] = {
473655,
473797,
1218060,
},
["Void Spear"] = {
473661,
1223889,
},
["Pulsing Shriek"] = {
473663,
473668,
473672,
},
["[DNT] Lorewalking Teleport to Stormwind"] = {
473665,
},
["Prismatic Disc"] = {
473675,
},
["Bear Charge"] = {
473677,
473678,
},
["Bear Stomp"] = {
473680,
473706,
474124,
},
["[DNT] Cosmetic Object"] = {
473682,
},
["Cogstorm"] = {
473684,
473686,
},
["Kinetic Explosive Gel"] = {
473688,
473690,
473713,
473719,
},
["Spanner Slam"] = {
473691,
},
["[DNT] Power Gain Lockout"] = {
473692,
},
["Electro-Charged Gadgets"] = {
473707,
473708,
473709,
473710,
473720,
474082,
474357,
1215335,
},
["Electro-Charged Pistol"] = {
473718,
1216179,
},
["[DNT] Tool Rack Visual"] = {
473723,
473732,
473733,
473734,
473735,
},
["Hazard Counter [DNT]"] = {
473727,
},
["Hazard Counter - Remove [DNT]"] = {
473730,
},
["[DNT] Crash Explosion"] = {
473736,
473737,
},
["Damaged Explosives"] = {
473738,
},
["Meeksi Rufflefur"] = {
473739,
},
["Total Darkness"] = {
473740,
473769,
},
["Meeksi Softpaw"] = {
473741,
},
["Meeksi Rollingpaw"] = {
473743,
},
["Meeksi Teatuft"] = {
473744,
},
["Meeksi Brewthief"] = {
473745,
},
["Using force"] = {
473746,
},
["Turning Console On - AIcast"] = {
473749,
},
["Swift Kick"] = {
473753,
},
["Launch Training"] = {
473760,
473761,
473762,
},
["pause for chat [DNT]"] = {
473766,
473771,
1217662,
},
["The Getaway - Denouement"] = {
473767,
},
["Kill Credit - Biome D-28"] = {
473768,
},
["Stomp Fire"] = {
473770,
},
["Cleaving Slice"] = {
473772,
},
["Searching Trash Bag"] = {
473773,
},
["[DNT] Abandon Teleport Pt 2 (JBO)"] = {
473774,
1214184,
},
["Turning Console On"] = {
473775,
},
["Fetid Spew"] = {
473776,
473782,
473784,
473786,
},
["Cobalt Clockwork Attire"] = {
473777,
},
["Golden Clockwork Attire"] = {
473778,
},
["Green Clockwork Attire"] = {
473779,
},
["Violet Clockwork Attire"] = {
473780,
},
["Use Force - AIcast"] = {
473783,
},
["Rescued the Cat!"] = {
473785,
},
["Fetid Bile"] = {
473788,
473789,
},
["Hold Umbrella"] = {
473790,
},
["Hype Hustle"] = {
473791,
},
["Taplist Aura [DNT]"] = {
473792,
},
["Hype Hustle!"] = {
473793,
473796,
},
["Poison Blades"] = {
473794,
473795,
},
["Spawn Rare [DNT]"] = {
473798,
},
["SCRAP Ended"] = {
473799,
},
["Cleanup [DNT]"] = {
473800,
556605,
1231274,
1257082,
1264282,
},
["Hazard Starts [DNT]"] = {
473801,
},
["Hazard Ends [DNT]"] = {
473802,
},
["Enemies Spawn [DNT]"] = {
473803,
},
["One Minute Warning [DNT]"] = {
473804,
473805,
},
["Drop Battery"] = {
473808,
473809,
},
["Aura of Zealotry"] = {
473810,
473812,
473813,
473814,
473815,
473818,
473819,
473820,
473822,
473823,
473824,
473826,
473827,
473828,
1214919,
1223890,
1223891,
1223893,
1223894,
},
["Offensive: Aura of Zealotry"] = {
473811,
},
["Zealot's Smite"] = {
473816,
473817,
473821,
473825,
1214911,
},
["Channeling Void"] = {
473829,
},
["Summon Narathe"] = {
473833,
},
["Narathe's Protection"] = {
473834,
1221590,
},
["Portside Winds"] = {
473842,
},
["Starboard Winds"] = {
473843,
},
["Shadowrive"] = {
473845,
473864,
473867,
473868,
473899,
473902,
473915,
473916,
1253800,
},
["Savage Alabaster Battle Turtle"] = {
473861,
},
["Glob Stomp"] = {
473876,
},
["Globbed"] = {
473878,
},
["Gold Counter [DNT]"] = {
473889,
473890,
473891,
473892,
473893,
},
["Reglobify"] = {
473895,
473903,
473913,
1297306,
1297309,
1297310,
},
["Globsorption Shield"] = {
473904,
1297307,
},
["Ancient of Lore"] = {
473909,
},
["Oil Splatter"] = {
473910,
},
["Placing Void Defense Matrix"] = {
473917,
},
["Expel Slime"] = {
473924,
473925,
473927,
},
["Green Clockwork Contraptions Collection"] = {
473926,
},
["Fel Pursuit"] = {
473928,
473969,
473986,
473987,
473988,
1218185,
1223664,
1223665,
1223668,
1224285,
},
["Bot Shovel [DNT]"] = {
473929,
},
["Bot Activated [DNT]"] = {
473936,
},
["Channel: Cosmic Void Hands [DNT]"] = {
473938,
1251891,
},
["Channel: Cosmic Void Ball (With Pool) [DNT]"] = {
473939,
},
["Channel: Cosmic Void Beam From Target [DNT]"] = {
473940,
},
["Channel: Cosmic Void Ball [DNT]"] = {
473941,
1220606,
},
["Wind-Up Wuffi"] = {
473942,
},
["Wind-Up Woofer"] = {
473945,
},
["Essence Pillage"] = {
473949,
473950,
},
["\"Ducky Friend\""] = {
473953,
},
["Deploy Flame Laser"] = {
473954,
473955,
},
["[DNT] Scene: Play Cinematic"] = {
473956,
},
["Card Shark"] = {
473961,
473964,
473973,
},
["Essence Search"] = {
473967,
},
["[DNT] Lorewalking Teleport to Orgrimmar"] = {
473971,
},
["Kobold Priest Friend"] = {
473974,
},
["Kaja'Cola X-Treme"] = {
473977,
},
["Kaja'Cola X-Treme Mega-Can"] = {
473978,
},
["Multi-Pack of Kaja'Cola"] = {
473980,
473981,
473985,
},
["Protective Bark"] = {
473992,
},
["Black Blood Bolt"] = {
473993,
},
["Orgrimmar Express"] = {
473999,
474000,
1293517,
},
["Drill Quake"] = {
474004,
},
["Spew Blood"] = {
474008,
},
["[DNT]Copy Appearance"] = {
474010,
474063,
},
["[DNT]Move to boss"] = {
474011,
},
["[DNT]Trigger"] = {
474012,
1219613,
1219614,
},
["[ph]Trigger effect"] = {
474014,
},
["Complainer Container 9000"] = {
474020,
474058,
},
["Ultra-Pasteurized Flesh Substitute"] = {
474023,
474027,
1220579,
},
["Sit on Crate"] = {
474024,
474139,
1215460,
1223054,
1244066,
1244080,
1281675,
},
["Arathi Crate"] = {
474025,
},
["Customer Retrival Harpoons"] = {
474029,
474030,
},
["Void Crush"] = {
474031,
474032,
1239663,
1239667,
1240989,
},
["Residual Void Energy"] = {
474044,
},
["Hillsbrad Express"] = {
474066,
474077,
474078,
},
["Cast Queue: Bronzebeard's Brown Bear"] = {
474067,
},
["Noxious Spew"] = {
474069,
474072,
},
["Cast Queue: Lightning Link"] = {
474070,
},
["Bot Cleanup [DNT]"] = {
474071,
},
["Teleport to Hillsbrad"] = {
474073,
},
["Heaving Chop"] = {
474075,
},
["Black Blood Collector"] = {
474081,
474083,
474090,
474167,
474172,
474288,
474290,
},
["Prismatic Snapdragon"] = {
474086,
},
["11.1 Delves - Nerubians01 - V05 - Stuck Goblin Web Shackles (Hufton)"] = {
474088,
},
["Purify Candle"] = {
474091,
474093,
474094,
474120,
},
["Septic Swell"] = {
474092,
474098,
474125,
},
["Waste Management License"] = {
474096,
},
["Trash Knockback"] = {
474097,
},
["Hallowfall Supply Cache"] = {
474100,
},
["Blood Missile 3"] = {
474101,
},
["Curse of Darkness"] = {
474102,
474105,
474151,
1215803,
1215849,
1219505,
1253834,
},
["Teal Snapdragon Treat"] = {
474103,
},
["Muddy Snapdragon Treat"] = {
474106,
},
["Inky Snapdragon Treat"] = {
474108,
},
["Kaja'Cola-braised Snapdragon Treat"] = {
474109,
},
["Storminfused Snapdragon Treat"] = {
474110,
},
["Royal Snapdragon Treat"] = {
474111,
},
["Crimson Snapdragon Treat"] = {
474112,
},
["Sandy Snapdragon Treat"] = {
474113,
},
["Mechmastermind's Canisters"] = {
474119,
474130,
474140,
1216391,
},
["Call Galefeather"] = {
474121,
474372,
474603,
474644,
474645,
474650,
474651,
474652,
},
["Repeatable Event - Dastardly Duos - Score Placard - bunny"] = {
474128,
},
["[DNT]Cosmic"] = {
474132,
},
["[DNT] Camp Assignment - Complete Spell"] = {
474137,
},
["11.1.7 Lorewalking - Elves - Kill Credit - Teldrassil Quests (NJS)"] = {
474138,
},
["Put Down Hallowfall Crate"] = {
474144,
},
["Throw Hallowfall Crate"] = {
474145,
},
["Noire Royal"] = {
474147,
1215104,
1215125,
1215147,
},
["Mass Blooming"] = {
474149,
},
["Warbreaker FX TEST"] = {
474158,
},
["Viscous Bite"] = {
474160,
},
["Ruinous Shriek"] = {
474163,
},
["Waste"] = {
474165,
},
["Drop Black Blood"] = {
474200,
474205,
},
["Toxic Additives"] = {
474203,
474209,
474211,
474212,
},
["Create Transcribed Kul Tiran Journal"] = {
474207,
},
["Barely Holding Together"] = {
474215,
474216,
},
["[DNT]Generic Power Bar Color - Purple/Shadow"] = {
474225,
},
["Illicit Infusion"] = {
474238,
1216919,
1217464,
1230289,
1230557,
1230560,
},
["Empty Stomach"] = {
474251,
},
["[UNUSED] Innovation Volunteer"] = {
474255,
474258,
474259,
474261,
474262,
},
["Kirin Tor Campaign Countdown Widget (DNT)"] = {
474256,
},
["Overload Turrets"] = {
474264,
},
["<DNT> Arrow to Destination 2"] = {
474265,
},
["<DNT> Cancel ALL Arrow to Destination AND Cancel Aura"] = {
474267,
474442,
474455,
474510,
1222858,
1233049,
1233050,
1233051,
},
["Pile of Barrels of Tar VFX [DNT]"] = {
474269,
},
["Drillstrike"] = {
474271,
},
["Kill Credit: Door Rune"] = {
474281,
},
["Unstable Formula"] = {
474282,
474283,
},
["Call Peon"] = {
474284,
},
["Moxie Frenzy"] = {
474285,
},
["Flywheel"] = {
474289,
474291,
474301,
474302,
},
["Put Down Barrel of Tar"] = {
474299,
},
["Cast Portal [DNT]"] = {
474303,
},
["Absolute Darkness"] = {
474305,
},
["Instant Kill"] = {
474307,
},
["Abyssal Grasp"] = {
474312,
474314,
474317,
474320,
474321,
474325,
474326,
474329,
474332,
1283937,
1283940,
1283941,
1283943,
1283945,
1303400,
1303406,
1303593,
1303595,
},
["[DNT] Reset Camp Assignment Quest Spell"] = {
474323,
},
["ReverseCast: Challenge Matriarch [DNT]"] = {
474327,
474328,
},
["Blood Bath"] = {
474335,
},
["Shreddation"] = {
474336,
474337,
1219721,
},
["Rage Generation"] = {
474340,
},
["Refueling Protocol"] = {
474345,
},
["Kill Credit - Amirdrassil Quests (NJS)"] = {
474348,
},
["Shreddation Sawblade"] = {
474350,
474351,
},
["Lightning Link"] = {
474355,
1215128,
},
["[DNT]Void Wall"] = {
474358,
},
["Deploy Drones"] = {
474360,
474361,
474362,
},
["[DNT]Cosmetic Void Channel"] = {
474363,
},
["Fel Crazed"] = {
474365,
1229433,
},
["Lost Mind Follow Advert"] = {
474368,
},
["Push & Shove"] = {
474389,
},
["[DNT] Hold Device"] = {
474392,
},
["[DNT] Fishing Pole"] = {
474394,
},
["Gear Grinder"] = {
474406,
},
["[DNT] Knockup Hole Cosmetics"] = {
474409,
},
["Optional Credit [DNT]"] = {
474411,
},
["Spread Ashes"] = {
474413,
},
["Energy Absorber"] = {
474415,
},
["Delver's Disguise"] = {
474420,
},
["Canister Radiation"] = {
474424,
},
["Repeatable Event - Dastardly Duos - Prop - Palm Tree 01"] = {
474427,
},
["Force Stand [DNT]"] = {
474428,
},
["Spreading Ashes"] = {
474433,
474443,
},
["Repeatable Event - Dastardly Duos - Prop - destroyed"] = {
474434,
},
["Conversation Start if Condition Met [DNT]"] = {
474439,
1214249,
1214266,
1224127,
},
["Cunning"] = {
474440,
},
["Feather Feet"] = {
474441,
},
["[DNT] zzVO - Test"] = {
474445,
},
["Nemesis Invader Repelled"] = {
474446,
1255265,
},
["Canister Detonation"] = {
474447,
},
["Rumbling Impact"] = {
474448,
},
["[DNT] Cast Around a Player"] = {
474450,
474452,
},
["Mega Blast"] = {
474451,
474453,
},
["Fingers of Gul'dan"] = {
474457,
474462,
1218203,
},
["So Fancy!"] = {
474460,
474468,
},
["Restorative Zap"] = {
474463,
},
["Slightly Irradiated"] = {
474467,
474470,
},
["Abyssal Grasp Immunity"] = {
474469,
},
["Gallagio Goon"] = {
474471,
},
["Well-Crafted Lockbox"] = {
474472,
474474,
},
["Lure of the Void"] = {
474475,
474482,
},
["Start Energy"] = {
474477,
1253889,
1253919,
},
["Refuel Energize"] = {
474479,
},
["Unstable Mech"] = {
474480,
},
["Energizer"] = {
474488,
},
["Freshly Toweled"] = {
474491,
474493,
},
["Repulsing Slam"] = {
474496,
},
["Kill Credit - Thalyssra Quests (NJS)"] = {
474505,
},
["Crowd Clearer"] = {
474514,
474517,
},
["Heartstop Poison"] = {
474515,
1216589,
1216590,
1223560,
1223607,
1266545,
},
["Diving Suit"] = {
474520,
474533,
},
["Wraithgrasp Hand"] = {
474522,
474523,
474531,
474537,
},
["Grievous Wounds"] = {
474526,
1223676,
1253954,
1278133,
1303804,
},
["Kill Credit - Stellagosa (NJS)"] = {
474529,
},
["Circle of the Wild"] = {
474530,
},
["Super Fly"] = {
474535,
1218205,
},
["Repeatable Event - Dastardly Duos - Prop - Get Hit"] = {
474538,
},
["Circle of the Heavens"] = {
474541,
},
["Bear Vigor"] = {
474542,
},
["Murder in a Row"] = {
474545,
474635,
474714,
474737,
474740,
474763,
734276,
1218347,
1218348,
1222598,
1227012,
1323829,
},
["[DNT] Summon Boss"] = {
474547,
474549,
1294513,
1295549,
},
["Shaken Earth"] = {
474551,
474554,
},
["Repeatable Event - Dastardly Duos - Prop - Planter 01"] = {
474555,
},
["[DNT] Black Blood Crates Back Attached"] = {
474556,
},
["Silver Gearglider"] = {
474560,
},
["Pilfered Gearglider"] = {
474566,
},
["[DNT] Noise Pollution"] = {
474569,
1213706,
},
["Greater Implosion"] = {
474575,
474647,
474649,
},
["Repeatable Event - Dastardly Duos - Prop - Palm Light"] = {
474597,
},
["Send Event, 1A and 1B Accepted"] = {
474598,
},
["Kill Credit - Runas Quests (NJS)"] = {
474604,
},
["Pneumatic Boots"] = {
474630,
},
["Blood Elves Teleport: Accept [DNT]"] = {
474632,
},
["Kill Credit - Lor'themar (NJS)"] = {
474636,
},
["Lunar Festival Attire"] = {
474638,
},
["Lunar Festival Attire - Pink"] = {
474639,
},
["Lunar Festival Attire - Purple"] = {
474640,
},
["Lunar Festival Attire - Teal"] = {
474641,
},
["[DNT] Blood of K'aresh Crust"] = {
474642,
},
["Utility: Call Galefeather"] = {
474653,
},
["[DNT] Trigger Delay"] = {
474661,
474720,
},
["[DNT] Send Event + Blocker"] = {
474663,
},
["Aessina's Renewal"] = {
474678,
474683,
},
["Electro-Charged Pulse"] = {
474687,
},
["Unlock Grumpling"] = {
474688,
},
["Kill Credit - Dentaria (NJS)"] = {
474689,
},
["Summon Grumpling"] = {
474690,
},
["Summon Grumplings"] = {
474691,
},
["Kill Credit - Auspicious Gathering"] = {
474692,
},
["[DNT] Test Sound Goblin Energy Large"] = {
474693,
},
["[DNT] Test Sound Goblin Energy Medium"] = {
474694,
},
["[DNT] Test Sound Goblin Energy Small"] = {
474695,
},
["[DNT] Test Sound Goblin Energy Channel Omni"] = {
474697,
},
["Poison Snail"] = {
474700,
474702,
1217352,
},
["Poisonous Snail"] = {
474709,
},
["The Best Offense"] = {
474710,
},
["[DNT] Repeatable Quest Active Aura"] = {
474718,
},
["[DNT] Talking Head: Repeatable"] = {
474719,
474732,
474733,
474734,
474735,
},
["Void Cleansed"] = {
474725,
},
["Someone's Influence"] = {
474726,
},
["Demon Aura"] = {
474741,
},
["Inhyldir's Rush"] = {
474745,
},
["Solitary Companion"] = {
474746,
474747,
474751,
},
["0.x.x - Quest - Template - Placeholder Scrolling Text RTC (Copy Me) [DNT]"] = {
474752,
},
["Electro-Charged Shield"] = {
474755,
1222948,
},
["Renzik and Gazlow Scene"] = {
474761,
},
["Delve Bountiful Debug (DNT)"] = {
474764,
},
["Same-Day Delivery"] = {
474765,
474766,
556607,
},
["Summon Vehicle [DNT]"] = {
474770,
},
["Succubus Focus"] = {
734275,
1213827,
},
["Shining Revelation"] = {
936051,
1049296,
},
["Fel-Infused Freight"] = {
1201553,
1217099,
1217100,
1219631,
},
["Frighten Cliffreach Cub"] = {
1213135,
},
["Scared Wyvern Cub Aura"] = {
1213137,
},
["Pulsing Azerite"] = {
1213142,
},
["Rotting Acid"] = {
1213150,
1213151,
1213152,
},
["Electrified Floor"] = {
1213153,
1213154,
},
["Score [DNT]"] = {
1213158,
1213186,
},
["Gold Return"] = {
1213162,
},
["Harpoon Impale"] = {
1213168,
},
["Traveling Gold 01 (DNT)"] = {
1213173,
1213183,
1213185,
1213187,
},
["Gold Missile to Boss (DNT)"] = {
1213178,
},
["Harpoon Recharge"] = {
1213179,
1213182,
},
["Repressurize Harpoon"] = {
1213181,
},
["Golden Aura"] = {
1213193,
},
["[DNT] Unstable Prototype Countdown"] = {
1213194,
},
["Golden Hubris"] = {
1213195,
1213197,
1213198,
1227600,
},
["Sniper Rifle Visual [DNT]"] = {
1213199,
},
["Take Fragment"] = {
1213203,
1213216,
1213217,
1213219,
},
["Experimental Failure"] = {
1213205,
},
["Spinning Blade (DNT)"] = {
1213206,
},
["Enchanted Gold"] = {
1213239,
},
["[DNT] Ping Nearby"] = {
1213249,
1214074,
1223228,
1237126,
},
["Drill Piercer"] = {
1213270,
},
["Unstable Excavation"] = {
1213285,
1213320,
},
["Harppon Cannon"] = {
1213286,
1213348,
},
["Pressurizing Tank"] = {
1213292,
},
["Override Test [DNT]"] = {
1213302,
},
["Dr. Scrapheal"] = {
1213303,
1213423,
1213424,
1213431,
1214057,
1214140,
1214908,
},
["Flashbang"] = {
1213327,
},
["Classic Delving Phrase"] = {
1213330,
},
["Attached"] = {
1213337,
1215597,
},
["Glass"] = {
1213338,
1217728,
1217729,
},
["Manual Shutdown"] = {
1213345,
},
["Mr. DELVER Pilot"] = {
1213350,
1220967,
1220969,
},
["Scream Saw"] = {
1213354,
},
["Kill Credit - Void Elf Quests (NJS)"] = {
1213359,
},
["Alpha Build"] = {
1213363,
},
["Faction Override - Alliance (DNT)"] = {
1213368,
1216062,
1216164,
},
["[DNT] Forge Gather"] = {
1213373,
},
["Massive Shock"] = {
1213374,
},
["RP Chat Bubble on Gazlowe"] = {
1213378,
},
["Electro-Magnetic Pulse"] = {
1213380,
},
["[DNT] Book"] = {
1213382,
1214291,
},
["Destroyed (DNT)"] = {
1213389,
},
["Generating Electricity (DNT)"] = {
1213394,
},
["Ping Cranky Nan - Pick Up Crates [DNT]"] = {
1213399,
},
["Ping Pitz - Pick Up Crates [DNT]"] = {
1213404,
},
["Felfire Orb"] = {
1213409,
1220578,
1220580,
1263156,
},
["Ping Hostage"] = {
1213416,
},
["Archivist's Codex"] = {
1213428,
},
["Strong Eyes"] = {
1213430,
},
["Funhouse Lens"] = {
1213432,
1213433,
1213434,
1214603,
},
["Hold Clipboard and Quill"] = {
1213435,
1217298,
1224427,
},
["Goo-blin Grenade"] = {
1213436,
1213437,
1213438,
1214609,
},
["WoW Remix: Legion"] = {
1213439,
},
["[DNT] Conveyor Area Trigger Visual"] = {
1213468,
1213472,
1213475,
},
["Dark Slug"] = {
1213469,
},
["Me Go Mad"] = {
1213497,
1217971,
},
["Attach"] = {
1213508,
1215345,
1215599,
},
["Glyph of the Twilight Pistol Shot"] = {
1213512,
1213567,
1213581,
},
["Glyph of the Gilded Pistol Shot"] = {
1213514,
1213568,
1213582,
},
["Glyph of the Admiral's Pistol Shot"] = {
1213515,
1213569,
1213583,
},
["Glyph of the Ashvane Pistol Shot"] = {
1213517,
1213556,
1213561,
},
["Song of Faith"] = {
1213528,
},
["Teleport to Undermine"] = {
1213535,
},
["[DNT] Can Travel Across Districts"] = {
1213542,
},
["Energizing Rift"] = {
1213543,
},
["Evergreen Glyph Template"] = {
1213549,
},
["Automatic Footbomb Dispenser"] = {
1213554,
1214572,
1214573,
1214581,
1214600,
1214604,
1214624,
1214667,
1216123,
1216129,
1216130,
1216169,
1216176,
1216177,
1225790,
1225791,
1234022,
1234025,
1234026,
1234217,
1248362,
1248372,
1248374,
},
["Mechasaur EZ-Build Kit"] = {
1213555,
1215339,
1215365,
1215366,
1215367,
1215368,
1215369,
1215370,
},
["Sacred Observation"] = {
1213557,
},
["Glyph of the Bloodsail Pistol Shot"] = {
1213570,
1213584,
},
["Canister"] = {
1213585,
1217284,
1217285,
1281743,
},
["Vehicle Ride - Create Conversation [DNT]"] = {
1213590,
1217478,
},
["Perfectly-Honed Instincts"] = {
1213597,
},
["Sacred Interpretation"] = {
1213612,
1213974,
},
["Electro-Discharge"] = {
1213614,
1213618,
},
["Stealth Burst"] = {
1213615,
1213703,
1284123,
},
["22H Slicks"] = {
1213620,
},
["Rocket Rain"] = {
1213621,
1213642,
1213648,
1213654,
1213667,
1213668,
},
["Delver's Starter Kit"] = {
1213630,
1246296,
1269869,
1298425,
},
["Delver's Cosmetic Surprise Bag"] = {
1213632,
1246295,
1269871,
1298426,
1316982,
},
["Devourer Demon Hunter"] = {
1213636,
1256964,
1256968,
},
["Big Smashy"] = {
1213641,
},
["Electric Fields"] = {
1213652,
},
["Unsatisfied Customer"] = {
1213658,
},
["Decorative Yard Flamingo"] = {
1213663,
},
["Toxinscourge"] = {
1213671,
},
["Poltergeist Chase"] = {
1213672,
1213677,
1213684,
1213849,
1213855,
1213872,
},
["[DNT] Stealth Walk Anim Replacement"] = {
1213685,
},
["[DNT] Zuldazar to Undermine"] = {
1213687,
},
["Molten Phlegm"] = {
1213688,
1213690,
1214035,
},
["[DNT] Zeppelin Targeting Trigger"] = {
1213693,
},
["Earthcrusher"] = {
1213694,
1213695,
1215850,
1215852,
},
["Add Decor 404 To Storage"] = {
1213697,
},
["Unanswered Call"] = {
1213700,
1213838,
1289686,
1289687,
1289704,
},
["Zeppelin Barrage"] = {
1213704,
1213772,
1213790,
},
["Tear It Down"] = {
1213707,
},
["[UNUSED] Jumbo Void Laser"] = {
1213750,
},
["Sacredite's Compass"] = {
1213753,
},
["Core Recycling Unit"] = {
1213757,
1213758,
1213760,
1214704,
1214741,
},
["Emergency Heal Bot"] = {
1213764,
},
["AI Brains - Talk, Question, Yes, No - Pt 02  [DNT]"] = {
1213765,
1282473,
},
["AI Brains - Talk, Question, Yes, No - Pt 01 - Breakable [DNT]"] = {
1213766,
1284816,
},
["Archivists Observation"] = {
1213767,
},
["[UNUSED] Black Blood Boo-Boo"] = {
1213768,
},
["KC: Bilgewater Boss Spawn [DNT]"] = {
1213769,
},
["KC: Steamwheedle Boss Spawn [DNT]"] = {
1213770,
},
["Hopeless Curse"] = {
1213776,
1289690,
},
["Bark Trigger [DNT]"] = {
1213777,
},
["Spiritual Presence"] = {
1213779,
1213780,
1250990,
1265128,
},
["Cancel Quest (DNT)"] = {
1213782,
},
["Tower"] = {
1213783,
},
["Throw Goods [DNT]"] = {
1213784,
},
["Tear it Down"] = {
1213785,
1289689,
},
["[DNT] Unstable Prototype Ground State"] = {
1213786,
},
["Conversation Post Teleport [DNT]"] = {
1213788,
1215650,
1215653,
1215656,
1215662,
1215665,
1215668,
},
["FX Testing - Player Shader [DNT]"] = {
1213793,
},
["Dyed Green"] = {
1213794,
1214330,
},
["Dyed Purple"] = {
1213796,
1214333,
},
["Bloodbathe"] = {
1213797,
1213832,
},
["Nailed"] = {
1213803,
},
["Nailgun"] = {
1213805,
},
["Can Metamorphosis"] = {
1213809,
},
["AI Brains - WALean01 Breakable (DNT)"] = {
1213811,
},
["Siphon - COSMETIC [DNT]"] = {
1213812,
},
["[DNT] Broker Read Scroll"] = {
1213819,
1213979,
},
["Crackleroar"] = {
1213821,
},
["Dye Hard"] = {
1213823,
1213824,
1213825,
},
["Skitterbite"] = {
1213831,
},
["Kill Credit - Magic Message (NJS)"] = {
1213835,
},
["Repeatable Event - Dastardly Duos - Trash - Highlight"] = {
1213836,
},
["Energy Lock"] = {
1213837,
1213847,
1213856,
1252116,
1252137,
},
["Ensemble: Unkindled Waxweave Panoply"] = {
1213839,
},
["Ensemble: Myconic Shell"] = {
1213840,
},
["Energy Ball"] = {
1213841,
1270479,
1270481,
1270483,
},
["Ensemble: Chains of the Stygian Sea"] = {
1213842,
},
["Ensemble: Aegis of Hidden Stars"] = {
1213843,
},
["FF - Devourer Attack - 3 - Boss Spawn - COSMETIC"] = {
1213846,
},
["Mail Overflow"] = {
1213857,
},
["Arsenal: Hallowfall Weaponry"] = {
1213858,
},
["Oily Outrage"] = {
1213859,
1213860,
1214576,
},
["Geardo's Fiery Exit"] = {
1213865,
},
["Ta Ta"] = {
1213867,
1213868,
},
["11.2 K'aresh - Tazavesh - Treasure - Complex 03 - Area Trigger Visual [DNT]"] = {
1213876,
},
["[DNT]Flamethower Stalker Fixate"] = {
1213877,
1213878,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213882,
},
["Distribute Mail"] = {
1213883,
1213911,
1213920,
1213942,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213887,
},
["[DNT] Hold Luggage"] = {
1213899,
},
["Teatuft Tamer"] = {
1213903,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213905,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213913,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213919,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213921,
},
["Wretched Spew"] = {
1213928,
1213932,
1213959,
1213961,
},
["Fullbelly Rollingpaw"] = {
1213933,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 01 - Override Spells [DNT]"] = {
1213940,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 03 - Mail Distributed Aura [DNT]"] = {
1213943,
},
["Disperse Crowd"] = {
1213950,
},
["Ride Unreliable Goblin Waveshredder"] = {
1213954,
},
["Molten Cannon"] = {
1213965,
1213969,
1214043,
1216244,
1216275,
},
["Black Blood Cannon"] = {
1213966,
1214025,
},
["Archival Protocol"] = {
1213973,
},
["Hymn of Flame"] = {
1213975,
},
["[DNT] The Cartels of Undermine Renown Unlock"] = {
1213980,
},
["Darkfuse Explosives"] = {
1213981,
1213982,
},
["[DNT] Market Inspector Cosmetic"] = {
1213983,
},
["[DNT] Inspector Read Scroll"] = {
1213984,
},
["[DNT] Gazlowe Tinkering"] = {
1213985,
},
["Darkfuse Detonation"] = {
1213988,
},
["[DNT] Panic Portal"] = {
1213989,
},
["Voltaic Image"] = {
1213990,
1213991,
1213992,
1213993,
1213994,
1214009,
1214024,
1214513,
1215965,
1218613,
1224492,
},
["[DNT] Shady Deal Interrupt"] = {
1213995,
},
["Electro-Shield"] = {
1214000,
},
["Goblin Eat Hot Dog, Sit Chair [DNT]"] = {
1214014,
},
["Freeze Out"] = {
1214015,
},
["11.2 - FF - Devourer Attack - COSMETIC - Shadow Impact"] = {
1214018,
},
["Loose Hook"] = {
1214023,
},
["Carrying Web Bomb"] = {
1214026,
},
["Destroy Assault Targets"] = {
1214030,
1214031,
},
["Ethereal Shackles"] = {
1214032,
1214034,
1214038,
1282054,
1282055,
},
["Storm-Singed Plunder"] = {
1214033,
},
["Power Connected"] = {
1214044,
},
["Generic - Despawn if Aura Expired [DNT]"] = {
1214047,
},
["Divert Energy to Shields"] = {
1214052,
1217667,
},
["Treasure - Complex 03 - Mail Chute 01 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214054,
},
["Brewston's Deputies"] = {
1214056,
},
["Goblin Hold KajaCola and Talk [DNT]"] = {
1214062,
},
["[DNT] Take Meat"] = {
1214064,
},
["[DNT] Ping Gazlowe"] = {
1214065,
},
["Call Flock"] = {
1214078,
1214084,
},
["Territorial Shriek"] = {
1214099,
},
["Treasure - Complex 03 - Mail Chute 02 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214103,
},
["Treasure - Complex 03 - Mail Chute 03 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214104,
},
["Treasure - Complex 03 - Mail Chute 04 - Distribute Mail 02a - Activate Object [DNT]"] = {
1214105,
},
["Undermine - Kajamite - Caster"] = {
1214106,
},
["Undermine - Kajamite - Melee"] = {
1214107,
},
["Undermine - Kajamite - Ranged"] = {
1214108,
},
["Undermine - Cartels - Ranged"] = {
1214109,
},
["Undermine - Cartels - Caster"] = {
1214111,
},
["Undermine - Cartels - Melee"] = {
1214112,
},
["[DNT] Ping Nearby Cops"] = {
1214113,
},
["[DNT] Rat!"] = {
1214114,
1214121,
1218545,
1218547,
1218548,
},
["Summon Undermine - Kajamite - Personal Boss"] = {
1214116,
},
["Summon Undermine - Cartels - Personal Boss"] = {
1214119,
},
["Ascendant Power"] = {
1214123,
1220717,
},
["Puntable Timb Bomb"] = {
1214126,
},
["[DNT] Maintain Summon Rat!"] = {
1214127,
},
["Rat-tastic Tunes"] = {
1214129,
1214134,
},
["Timed Explosion"] = {
1214130,
},
["Combine Mega-Mecha Powers"] = {
1214131,
},
["Blazing Impact"] = {
1214133,
1217351,
},
["Make It Rain!"] = {
1214135,
},
["Treasure - Complex 03 - P.O.S.T. Master 2.0 Teleport Back Impact [DNT]"] = {
1214141,
},
["Yuletide Dreams"] = {
1214142,
},
["Time Bomb Launcher"] = {
1214147,
1214148,
1214149,
1217885,
},
["The Jastor Diamond"] = {
1214161,
1214822,
},
["Weapons [DNT]"] = {
1214167,
},
["[DNT] Give Snapdragon Treat"] = {
1214175,
},
["Torch Light"] = {
1214180,
},
["Abandon Teleport[DNT]"] = {
1214186,
},
["OLD OLD"] = {
1214189,
},
["Eruption Stomp"] = {
1214190,
1221383,
},
["Test Removal (DNT)"] = {
1214191,
},
["Load Web"] = {
1214192,
},
["Mailroom Flavor - Mail Chute 01 - Activate Object [DNT]"] = {
1214193,
},
["Summon Object (DNT)"] = {
1214194,
},
["Mailroom Flavor - Mail Chute 02 - Activate Object [DNT]"] = {
1214195,
},
["Mailroom Flavor - Mail Chute 03 - Activate Object [DNT]"] = {
1214196,
},
["Mailroom Flavor - Mail Chute 04 - Activate Object [DNT]"] = {
1214197,
},
["Stolen Goods"] = {
1214202,
1214231,
},
["Seal Relic"] = {
1214203,
1216190,
},
["Dark Fumes"] = {
1214209,
},
["11.1 Delves - Nerubians04 - V05 - Pickup Object + Load Ballista: Summon Object (Hufton)"] = {
1214211,
},
["[DNT]Bronze Dragon Sleep Aura"] = {
1214212,
},
["Cratering"] = {
1214217,
1214222,
1214226,
},
["Captured!"] = {
1214221,
1224385,
},
["Remote Teleporter"] = {
1214227,
},
["Learn Warband Scene Test"] = {
1214228,
},
["Armageddon-class Plating"] = {
1214229,
},
["Remote Button (DNT)"] = {
1214230,
1225846,
},
["Ping Supporter Proximity [DNT]"] = {
1214232,
},
["Root Aura Bunny Aura [DNT]"] = {
1214235,
},
["Root Wall"] = {
1214237,
},
["Harden Shell"] = {
1214238,
},
["[DNT] Crab Spawn"] = {
1214243,
},
["[DNT] Covered in Kaja'mite"] = {
1214247,
},
["Kaja'Might"] = {
1214250,
1214252,
},
["Taking Orders"] = {
1214253,
},
["Ping Ottuk (DNT)"] = {
1214255,
},
["Elated!"] = {
1214260,
},
["Mindblast Beam"] = {
1214262,
1214344,
},
["Slime Geyser"] = {
1214264,
},
["Black Bloodsplatter"] = {
1214265,
1214267,
},
["Land Effect Chooser"] = {
1214277,
},
["Black Blood Beam Cosmetic"] = {
1214282,
},
["Sacredite's Ledger"] = {
1214287,
},
["Forgemaster's Focus"] = {
1214288,
},
["Void Collector"] = {
1214311,
1214312,
},
["Void Spore Collector"] = {
1214316,
},
["Grounding Bolt"] = {
1214317,
1214318,
1214319,
1214320,
},
["Removing Shadowguard Device"] = {
1214321,
},
["Miniature Shards of Amorphous Relic"] = {
1214334,
},
["[DNT] Destroy Items"] = {
1214335,
1214461,
1221459,
1221460,
1224575,
1246565,
},
["Shard of Porcelain Arrowhead Idol"] = {
1214336,
},
["Plant Bombs"] = {
1214337,
},
["Bomb Pile Explosion"] = {
1214338,
1214341,
1214343,
},
["Shards of the Not-So-Unbreakable Iron Idol"] = {
1214339,
},
["Curio Shards"] = {
1214342,
},
["Revolution!"] = {
1214346,
},
["Treasure (DNT)"] = {
1214348,
1214356,
1248331,
},
["Massive Shards of Amorphous Relic"] = {
1214350,
},
["Hobgoblin Crate Hold (Top Only) [DNT]"] = {
1214353,
},
["[DNT] Game Points"] = {
1214354,
},
["Ephemera Shift"] = {
1214358,
1214367,
},
["Loading Ballista"] = {
1214359,
1254325,
},
["Goblin  Chest (DNT)"] = {
1214360,
},
["Black Bloodwave"] = {
1214363,
1214412,
},
["Ping AWAY [DNT]"] = {
1214368,
},
["TOTAL DESTRUCTION!!!"] = {
1214369,
1214448,
1214590,
1230347,
},
["[DNT] Cancel Maintain Danagh Summon"] = {
1214375,
},
["Holding Chon's Brew"] = {
1214396,
1214516,
1214517,
},
["Sanguine Regeneration"] = {
1214404,
},
["Holding Chen's Brew"] = {
1214420,
1214514,
1214515,
},
["Repeatable Event - Dastardly Duos - First Run - Quest Credit"] = {
1214431,
},
["Setting dial"] = {
1214433,
},
["Ensemble: Rune Scribe's Vestments"] = {
1214435,
},
["Ensemble: Bloodscout Outfit"] = {
1214436,
},
["Ensemble: Hydraflayer Regalia"] = {
1214437,
},
["Ensemble: Tidecrasher Armor"] = {
1214438,
},
["Ensemble: Adventurous Lamplighter's Attire"] = {
1214439,
},
["Ensemble: Sacred Wayfarer's Attire"] = {
1214441,
},
["Demonfire Infusion"] = {
1214442,
},
["Ensemble: Paradise Beach Loungewear"] = {
1214443,
},
["Ensemble: Sun-Soaked Clothing"] = {
1214444,
},
["Ensemble: Rusty Bruiser's Outfit"] = {
1214445,
},
["Ensemble: Southsea Cruise Loungewear"] = {
1214446,
},
["Ensemble: Salvage Rig Garments"] = {
1214447,
},
["[DNT] Give Meat"] = {
1214449,
},
["Ensemble: Awakened Ambassador's Uniform"] = {
1214450,
},
["Setting Dial"] = {
1214452,
},
["Arthas Transform [DNT]"] = {
1214456,
1216626,
1218333,
},
["Bloodtwist"] = {
1214458,
1214812,
},
["Trickshot"] = {
1214464,
1214468,
},
["Ping RETURN [DNT]"] = {
1214465,
},
["Void Leash"] = {
1214469,
1247512,
1250719,
1282779,
1282783,
},
["Healing Prayer"] = {
1214471,
},
["Training Strike"] = {
1214474,
},
["Prince's Pride"] = {
1214476,
},
["Expert Backhand"] = {
1214478,
},
["Sinister Coatings"] = {
1214483,
},
["Bloody Assault"] = {
1214486,
},
["Awaiting Service"] = {
1214487,
},
["Ensemble: Bilgeswabby's Garb"] = {
1214488,
},
["Ensemble: Pilfered Mariner's Garb"] = {
1214489,
},
["Ensemble: Salt-Stained Garb"] = {
1214490,
},
["Scathing Review"] = {
1214492,
1257877,
1257981,
},
["Not on Fire"] = {
1214498,
},
["Goblin Sign hold and Sit [DNT]"] = {
1214499,
},
["Gorecannon"] = {
1214503,
1214505,
},
["Goblin Ingenuity"] = {
1214504,
},
["Portal Effect: Voidstorm"] = {
1214506,
},
["Portal: Voidstorm"] = {
1214507,
1225695,
},
["Workplace Accident"] = {
1214508,
1217992,
1227480,
},
["Void Portal [DNT]"] = {
1214511,
1245870,
},
["Hold Pouch [DNT]"] = {
1214518,
},
["Desk-in-a-Box"] = {
1214519,
},
["Feasting Void"] = {
1214523,
},
["[DNT] Testing Dummy Anim Kit"] = {
1214524,
1233083,
1233087,
},
["Turn to Phase Energy"] = {
1214525,
1214526,
},
["Phase Observant"] = {
1214528,
},
["Act 1 - Q03 - Play Scene - RTC - \"Vereesa's Radiant Song Vision\" [DNT]"] = {
1214534,
},
["[DNT] Flight Path: Explosion"] = {
1214542,
},
["Missile: Shadow Void [DNT]"] = {
1214543,
},
["Reels"] = {
1214544,
},
["Dulux Bluesberry Blast"] = {
1214551,
1248417,
},
["Hot Dog On a LONG Stick"] = {
1214552,
},
["Stun Reels"] = {
1214553,
},
["Omega Oyster Outbreak"] = {
1214555,
1248415,
},
["Ultimate Orange O-pocalypse"] = {
1214556,
1248410,
},
["Explosive Fixation"] = {
1214558,
1214562,
},
["Skull Reels"] = {
1214560,
},
["[DNT] Skitterling Roll"] = {
1214563,
1214569,
},
["Channel: Shadow Void Beam to Target [DNT]"] = {
1214564,
},
["Channel: Shadow Void Beam From Target [DNT]"] = {
1214565,
},
["Channel: Shadow Void Ball [DNT]"] = {
1214566,
},
["Channel: Cosmic Shadow Ball (With Pool) [DNT]"] = {
1214567,
},
["Channel: Shadow Void Hands [DNT]"] = {
1214568,
},
["[DNT] ReadyRifle anim replacement"] = {
1214571,
1215024,
},
["Supreme Mangoro Madness"] = {
1214574,
1248416,
},
["Kaja Classic Original Taste"] = {
1214575,
1248409,
},
["Kaja'Cola Energy Crash"] = {
1214577,
1248411,
},
["Kaja'Cola Sugar Rush"] = {
1214578,
1248412,
},
["Kaja'Cola Flavor Surge"] = {
1214579,
1248413,
},
["Kaja'Cola Sweetness Spike"] = {
1214580,
1248414,
},
["Void Mote"] = {
1214582,
1214610,
1214619,
},
["Introducing the Goblin Guard Deluxe!"] = {
1214585,
},
["Turbulent Runekey"] = {
1214587,
},
["Cyclonic Runekey"] = {
1214588,
},
["Torrential Runekey"] = {
1214589,
},
["Whirling Runekey"] = {
1214592,
},
["Thunderous Runekey"] = {
1214593,
},
["Kaja'Cola Fan Badge"] = {
1214596,
},
["Void Mote A"] = {
1214597,
},
["Goblin Snorkel"] = {
1214605,
},
["Summon Fel Worm"] = {
1214606,
1214613,
},
["Bigger Badder Bomb Blast"] = {
1214607,
1214611,
1214616,
1214642,
1216444,
1216445,
},
["Cancel Aura: Carrying an Unconscious Goblin"] = {
1214615,
},
["(DNT) Override - Put Down the Goblin"] = {
1214617,
},
["Whooping Rally"] = {
1214620,
1214625,
},
["Pool Bomb"] = {
1214621,
},
["Putting Down"] = {
1214626,
},
["Void Mote Socket"] = {
1214627,
},
["Bounce Pad"] = {
1214633,
1214635,
1214639,
1214648,
},
["Gold Slide"] = {
1214643,
},
["Fel Light"] = {
1214646,
},
["Aggravating Growl"] = {
1214656,
},
["Bloody Smash"] = {
1214657,
},
["Gold!"] = {
1214660,
},
["Premium Shield Tech"] = {
1214670,
1214672,
},
["Azerite Aftershock"] = {
1214673,
},
["Kaja'mite Bolt"] = {
1214674,
},
["Shake and Spray"] = {
1214677,
},
["[DNT] Evolved Spawn Spell"] = {
1214678,
},
["Pickaxe Smack"] = {
1214679,
},
["[DNT] Snapdragon Progress Update"] = {
1214684,
},
["Electro-Charged Weapons"] = {
1214689,
},
["[DNT] Teleporter: Set Data Element"] = {
1214709,
},
["[DNT] Devour"] = {
1214721,
1217636,
},
["Ping Supporter Gossip [DNT]"] = {
1214723,
},
["Spray Medicine"] = {
1214729,
1214732,
},
["Demoralizing Taunt"] = {
1214738,
1214739,
},
["Overloaded Rockets"] = {
1214749,
1214750,
1214755,
1214756,
1214757,
1214758,
1214759,
1214760,
1214761,
1214762,
1214763,
1214764,
1214765,
1214766,
1214767,
1226489,
},
["Faulty Archivist's Orb"] = {
1214753,
},
["Work on Molten Ore (Dwarf/Earthen Male) [DNT]"] = {
1214769,
},
["[DNT] Prologue Skip Prompt"] = {
1214773,
1301622,
1301624,
1301628,
1311820,
},
["Goblin Hold Candle and Talk [DNT]"] = {
1214775,
},
["Maximum Distortion"] = {
1214780,
1214801,
},
["Goblin Hold Potion and Talk [DNT]"] = {
1214782,
},
["Transmogrify"] = {
1214783,
1214790,
1214794,
},
["Goblin Hold Dynamite and Talk [DNT]"] = {
1214786,
},
["Mechano-Core Amplifier"] = {
1214787,
1214806,
1214807,
1214808,
1214810,
1216035,
1216036,
},
["Summon Arthas Bunny [DNT]"] = {
1214791,
},
["Summon Arthas Speaker [DNT]"] = {
1214792,
},
["Repeatable Event - Dastardly Duos - Mob - Damage Tracker"] = {
1214793,
},
["Rowdy Crowd (DNT)"] = {
1214795,
1220486,
},
["Cancel Aura: Spray Medicine"] = {
1214797,
},
["Energy form"] = {
1214803,
},
["Drill Slam"] = {
1214804,
},
["[DNT] Summoning Dead Meat AI Advert"] = {
1214815,
},
["Lich King Transform [DNT]"] = {
1214816,
1215338,
1218632,
1218639,
1241426,
},
["Enter Anti-Anti-Freeze Shredder"] = {
1214820,
1214821,
},
["I Did That!"] = {
1214823,
},
["No, I Did That!"] = {
1214826,
},
["Feedback Nullifier"] = {
1214829,
},
["[DNT] A Threatening Letter"] = {
1214833,
},
["Heave Container"] = {
1214834,
},
["Three Dimensional Bioprinter"] = {
1214836,
1214852,
1214857,
1214864,
1214873,
1215232,
1215247,
1215248,
1215251,
1215253,
1215254,
1215255,
1215256,
1215257,
1215258,
1216399,
1216401,
},
["Chillburst Bomb"] = {
1214837,
},
["Chillburst"] = {
1214838,
1214984,
},
["[DNT] Interrupt Proc Checker"] = {
1214840,
},
["[DNT] Misplaced Work Order"] = {
1214841,
},
["Filthy Pool"] = {
1214842,
1214845,
},
["[DNT] Extractor Drill X-78 Safety Guide"] = {
1214846,
},
["Winds of Mysterious Fortune"] = {
1214848,
1287282,
},
["Empty Nest"] = {
1214849,
},
["Piloting Shredder"] = {
1214854,
},
["Chillburst Detonate"] = {
1214855,
1214870,
},
["Paint: Neutral"] = {
1214860,
},
["Paint: Body Roll Blue"] = {
1214861,
},
["Paint: Goblin Green"] = {
1214862,
},
["Anti-Anti-Freeze Missile"] = {
1214863,
1214877,
},
["Paint: Redlining Red"] = {
1214865,
},
["Paint: Yellow Cake Yellow"] = {
1214866,
},
["Pyro Party Pack"] = {
1214872,
1214878,
1214910,
},
["Violent Manifestation"] = {
1214874,
},
["Chilled Steps"] = {
1214889,
},
["Biofuel"] = {
1214892,
1216666,
1216667,
1216668,
1248433,
},
["Concussion"] = {
1214893,
1310321,
},
["Low Gravity"] = {
1214896,
1246566,
},
["[DNT] Rocket Drill Safety Manual"] = {
1214898,
},
["[DNT] Second Half of Noggenfogger's Journal"] = {
1214899,
},
["[DNT] First Half of Noggenfogger's Journal"] = {
1214912,
},
["<DNT> Cover Spell"] = {
1214914,
},
["Repeatable Event - Dastardly Duos - Score - Current (during fight)"] = {
1214915,
},
["[DNT] Gallywix's Notes"] = {
1214916,
},
["Nightfall Skyreaver"] = {
1214920,
},
["Collect Canister"] = {
1214923,
},
["Slug Breath"] = {
1214926,
1216468,
1216469,
},
["[DNT] Skip: 9.0 Campaign"] = {
1214929,
},
["One of a Kind"] = {
1214933,
},
["Double Trouble"] = {
1214934,
},
["Jackpot"] = {
1214937,
},
["Blastmaster3000"] = {
1214939,
1214941,
1214945,
1215195,
},
["Ur'zul Fleshripper"] = {
1214940,
},
["Dredgequake"] = {
1214943,
1214952,
},
["Broodling of Sinestra"] = {
1214946,
},
["Invoke Spirit"] = {
1214950,
},
["Decisive Punch"] = {
1214953,
},
["Decisive Sweep"] = {
1214954,
},
["Illicit Rain"] = {
1214961,
1214962,
1214968,
1216938,
},
["[DNT] Boss Check"] = {
1214973,
},
["Copper-Maned Quilen"] = {
1214974,
},
["[DNT] Engulfing Flames"] = {
1214976,
1214983,
1214999,
},
["Surging Arc"] = {
1214991,
},
["Vermincide"] = {
1214992,
1214995,
1214997,
1214998,
1215000,
},
["Instrument"] = {
1215001,
},
["Map"] = {
1215003,
1224752,
},
["Horn of the High Seas"] = {
1215004,
1215008,
},
["Energy Form destroyed"] = {
1215005,
},
["Lightning Turret"] = {
1215006,
1218299,
},
["Energy Form destroyed - Teleport"] = {
1215007,
},
["Activate Slimetanker"] = {
1215009,
},
["Bomb Potion"] = {
1215011,
},
["Riding Slimetanker"] = {
1215012,
},
["Cosmetic - Hold Book"] = {
1215013,
},
["Abandon Cleanup [DNT]"] = {
1215014,
1226989,
1229297,
},
["This One, Boss?"] = {
1215015,
},
["Power Pulse"] = {
1215017,
},
["Vacuum Slime"] = {
1215018,
1215019,
1215020,
1223213,
},
["Ohn'ahran Winds"] = {
1215021,
},
["Mote Creation"] = {
1215027,
1243126,
},
["Mote Creation A"] = {
1215028,
},
["Mote Creation B"] = {
1215029,
},
["Mote Creation C"] = {
1215030,
},
["Mote Creation D"] = {
1215031,
},
["Killer Mark"] = {
1215032,
},
["Long Fuse Missiles"] = {
1215033,
1215036,
1215037,
1215056,
1215058,
1215060,
1215062,
},
["Recently Stole Credit"] = {
1215043,
},
["Dead Slime [DNT]"] = {
1215046,
},
["Summon Puddle [DNT]"] = {
1215047,
},
["11.1 Delves - Nerubians01 - V05: TNT Barrel - Bot Ignore + Barrel Health (Hufton)"] = {
1215049,
},
["LifeLink Emergency Activator"] = {
1215051,
1215066,
},
["Platinum Pummel"] = {
1215065,
},
["Push Test (DNT)"] = {
1215069,
},
["RTC - Cancel All Player Actions (DNT)"] = {
1215070,
},
["Boosting Unlocked"] = {
1215077,
},
["<DNT> Small Selected"] = {
1215079,
},
["Pacifistic Rocket"] = {
1215080,
1226609,
1226611,
1226612,
1226613,
1226614,
1226616,
1226617,
1226645,
},
["<DNT> Medium Selected"] = {
1215081,
},
["<DNT> Large Selected"] = {
1215083,
},
["Darkfuse Cocktail"] = {
1215084,
},
["Pacifire"] = {
1215086,
1215982,
},
["[DNT] Electrified Water"] = {
1215088,
},
["Evasive Tactics"] = {
1215090,
},
["11.1 Class Set - Ranged DPS - 2PC"] = {
1215097,
},
["[DNT] In Rift Event"] = {
1215098,
},
["Steeled Mind - Stormwind"] = {
1215113,
},
["[DNT] Rat Knife"] = {
1215123,
},
["Completion Cleanup [DNT]"] = {
1215126,
1215131,
},
["Silencing Potion"] = {
1215127,
1215134,
1215135,
1215272,
1215276,
1215287,
},
["Pacifist Landing"] = {
1215129,
},
["Mage Fire 11.1 Class Set 2pc"] = {
1215132,
},
["Mage Frost 11.1 Class Set 2pc"] = {
1215133,
},
["Mage Arcane 11.1 Class Set 2pc"] = {
1215136,
},
["Steeled Mind - Orgrimmar"] = {
1215138,
},
["Pacifire-Spitter"] = {
1215139,
},
["Golden Parachute"] = {
1215140,
1215144,
1215149,
},
["Spilled Drink"] = {
1215153,
1215154,
1215158,
1215833,
},
["Invisibility [DNT]"] = {
1215162,
},
["Black Blood Parasite"] = {
1215165,
},
["[DNT] Void Zone - Player Drop - Spawn Initial Spell"] = {
1215169,
},
["Dugg Guardian [DNT]"] = {
1215170,
1215171,
},
["[DNT]Energy Gain"] = {
1215172,
1229345,
},
["Equipment Spot [DNT]"] = {
1215173,
},
["KCtP: Request Delivered [DNT]"] = {
1215175,
},
["Too-Safe Equipment Locator"] = {
1215178,
},
["Equipment Ping [DNT]"] = {
1215181,
1215182,
1215183,
1215184,
1215185,
1215186,
},
["Disintegration Ray"] = {
1215197,
1215226,
1215228,
1215830,
},
["The Illicit Rain's Stars"] = {
1215203,
},
["RP Scene 0013 War Tank Crash"] = {
1215207,
},
["Sabotage Zone"] = {
1215208,
1215209,
},
["Expedition Compass"] = {
1215211,
},
["Priory Censer"] = {
1215214,
},
["Arathi Tinderbox"] = {
1215215,
},
["Airship Blueprints"] = {
1215216,
},
["Lamplighter's Torch"] = {
1215217,
},
["Freysworn River Globe"] = {
1215219,
},
["Handheld Astroglobe"] = {
1215220,
},
["[DNT] Cancel Cosmetic Beams"] = {
1215221,
},
["[DNT] Om'nil Aura"] = {
1215223,
},
["Hover Cosmetic"] = {
1215224,
},
["[DNT] Whirlwind Knockback Fall Damage"] = {
1215225,
},
["Repeatable Event - Dastardly Duos - Player - Triggers and No Dur Loss"] = {
1215233,
},
["Quest Push: O'Thanagor [DNT]"] = {
1215234,
},
["Blue Nova - Transmitting"] = {
1215237,
},
["Papa's Prized Putter"] = {
1215238,
1215321,
},
["Divinity"] = {
1215241,
1216314,
},
["WQ - Complex 03 - Throw Mail at Mailbox [DNT]"] = {
1215243,
},
["Eternal Sanctity"] = {
1215245,
},
["[DNT] Oculeth Hungers"] = {
1215246,
},
["Ensemble: Vestments of the Twisted Grove"] = {
1215252,
},
["Ensemble: Twilight Zealot's Battleplate"] = {
1215261,
},
["Ensemble: Twilight Hunter's Guise"] = {
1215262,
},
["Ensemble: Twilight Acolyte's Regalia"] = {
1215263,
},
["Dispersing Light"] = {
1215265,
1215266,
},
["Energy Form spawn - Teleport"] = {
1215269,
},
["Discarded Plating"] = {
1215274,
},
["Holy Celerity"] = {
1215275,
},
["Comically Large Shield"] = {
1215277,
1215331,
},
["Repeatable Event - Dastardly Duos - Open Gate"] = {
1215280,
},
["Repeatable Event - Dastardly Duos - Close Gate"] = {
1215282,
},
["Interrupting Potion Visual (DNT)"] = {
1215283,
},
["Reach of N'Zoth"] = {
1215284,
1215285,
},
["Locate Too-Safe Equipment"] = {
1215286,
},
["[DNT] Event Kill Count Increaser"] = {
1215290,
},
["[DNT] Event Kill Count Tracker Aura"] = {
1215291,
},
["Prototype Heroism Canister"] = {
1215305,
1215320,
},
["Ensemble: Karabor Priest's Vestments"] = {
1215307,
},
["Ensemble: Shattrath Artificer's Regalia"] = {
1215310,
},
["Ensemble: Gorgrond Cragstalker's Hunting Gear"] = {
1215311,
},
["Location Credit [DNT]"] = {
1215312,
},
["Ensemble: Shadowmoon Anchorite's Guardplate"] = {
1215314,
},
["Mech-Friend Maya"] = {
1215317,
},
["Repeatable Event - Dastardly Duos - Time Remaining Widget"] = {
1215318,
},
["Priest Holy 11.1 Class Set 2pc"] = {
1215319,
},
["[DNT] Summon Lieutenant"] = {
1215322,
},
["TEST invisible (Hufton)"] = {
1215323,
},
["[DNT] Summon Local Boss"] = {
1215324,
},
["Roiling Energy"] = {
1215325,
},
["Shield Alert Version 0.76"] = {
1215327,
1215328,
1215332,
1215334,
},
["[DNT] Stabilizing Beam"] = {
1215330,
},
["<DNT> Unlock Hotrod"] = {
1215333,
},
["Papa Would Be Proud"] = {
1215336,
},
["Clanker Bomb"] = {
1215337,
},
["Ensemble:  Invasion Stalker's Guise"] = {
1215340,
},
["Ensemble:  Broken Shore Battlemender's Gear"] = {
1215342,
},
["Ensemble:  Drake Hunter's Kit"] = {
1215343,
},
["Ensemble: Drekirjar Warrior's Battlegear"] = {
1215344,
},
["Insurance!"] = {
1215349,
1215354,
1215503,
1215515,
1215518,
1215534,
1215535,
1215539,
1215540,
1215544,
1215545,
1215550,
1215553,
1217013,
},
["Chaotic Overflow"] = {
1215350,
},
["Atomic Regoblinator"] = {
1215362,
},
["Atomically Regoblinated"] = {
1215363,
},
["Present Cold Ones"] = {
1215364,
},
["Kaja'Cola Enthusiast"] = {
1215373,
},
["Thistle Twist"] = {
1215381,
},
["Suntouched Special Reserve"] = {
1215386,
1219516,
1219517,
1219518,
1223585,
},
["Impatient Patron"] = {
1215398,
},
["Drink Missile"] = {
1215399,
},
["Mecha Stomp"] = {
1215401,
1215403,
},
["Ensemble: Awakened Earthen Regalia"] = {
1215407,
},
["Ensemble: Stonebound Earthen Regalia"] = {
1215408,
},
["Gunk Bolt"] = {
1215414,
},
["Sticky Sludge"] = {
1215415,
1216729,
},
["[DNT]Sleep Aura"] = {
1215416,
},
["Zeppelin Rope"] = {
1215419,
},
["Archivist's Chassis"] = {
1215422,
},
["Machinist's Lantern"] = {
1215458,
},
["Glittering Gemstone"] = {
1215459,
},
["Awakened Supply Crate"] = {
1215461,
},
["Archivist's Databank"] = {
1215462,
},
["[DNT] Phase Crystal"] = {
1215466,
},
["[DNT] Phase Diving Summon"] = {
1215469,
1217497,
},
["Glittering Vault Shard"] = {
1215470,
1216785,
},
["[DNT] Summon Missile"] = {
1215471,
1254549,
},
["Wind Runners"] = {
1215478,
},
["[DNT] Summon Reinforcements"] = {
1215479,
},
["<DNT> Highlight Mount Aura"] = {
1215480,
},
["<DNT> Driving"] = {
1215483,
},
["Vorpal Strike"] = {
1215487,
},
["<DNT> Point to DRIVE"] = {
1215489,
},
["<DNT> Area Trigger Indicator"] = {
1215493,
1219618,
1219632,
1219652,
},
["Priest Discipline 11.1 Class Set 2pc"] = {
1215500,
},
["Druid Restoration 11.1 Class Set 2pc"] = {
1215502,
},
["Signal Cronies"] = {
1215521,
1215522,
1215523,
1216434,
1216437,
1216438,
1217661,
1230645,
1230651,
},
["<DNT> Cancel Aura"] = {
1215525,
},
["[DNT]Croney Leap"] = {
1215526,
1215528,
1215570,
},
["<DNT> Drifting"] = {
1215527,
},
["Paladin Holy 11.1 Class Set 2pc"] = {
1215533,
},
["Shaman Restoration 11.1 Class Set 2pc"] = {
1215538,
},
["Monk Mistweaver 11.1 Class Set 2pc"] = {
1215543,
},
["Screw Up"] = {
1215547,
1216508,
1216509,
1216511,
1216513,
},
["Evoker Preservation 11.1 Class Set 2pc"] = {
1215549,
},
["<DNT> Disable Jobs"] = {
1215552,
},
["Unarmed Fury"] = {
1215560,
},
["Imminently Exploding Fireworks"] = {
1215564,
},
["<DNT> Detect Turbo"] = {
1215565,
},
["Cut the Wire!"] = {
1215566,
},
["<DNT> Not On Job"] = {
1215571,
},
["Mana Vents"] = {
1215572,
1215573,
},
["Mechasaur Ez-Build Kit"] = {
1215574,
1215580,
1215581,
},
["<DNT> Highlight Boost Small"] = {
1215575,
},
["Explosive Present"] = {
1215577,
1215584,
1215618,
},
["<DNT> Highlight Boost"] = {
1215579,
},
["<DNT> Highlight Boost Medium"] = {
1215582,
},
["<DNT> Highlight Boost Large"] = {
1215583,
},
["Faulty Wiring"] = {
1215591,
1215595,
},
["[DNT]Arena Boss Energy"] = {
1215593,
},
["[DNT]Arena Boss Energy (Rage)"] = {
1215596,
},
["Cycle of Predation"] = {
1215601,
},
["Exploding Fireworks"] = {
1215603,
1215604,
},
["<DNT> Lock Mount"] = {
1215606,
},
["Monk Mistweaver 11.1 Class Set 4pc"] = {
1215609,
},
["Evoker Preservation 11.1 Class Set 4pc"] = {
1215610,
},
["Shaman Restoration 11.1 Class Set 4pc"] = {
1215611,
},
["Thinking"] = {
1215612,
},
["Paladin Holy 11.1 Class Set 4pc"] = {
1215613,
},
["Ready to Order"] = {
1215614,
},
["Druid Restoration 11.1 Class Set 4pc"] = {
1215619,
},
["Priest Discipline 11.1 Class Set 4pc"] = {
1215621,
1217031,
},
["Priest Holy 11.1 Class Set 4pc"] = {
1215623,
},
["Mage Arcane 11.1 Class Set 4pc"] = {
1215624,
},
["Mage Frost 11.1 Class Set 4pc"] = {
1215629,
},
["Mage Fire 11.1 Class Set 4pc"] = {
1215632,
},
["Hunter Marksmanship 11.1 Class Set 2pc"] = {
1215633,
},
["Hunter Beast Mastery 11.1 Class Set 2pc"] = {
1215634,
},
["Hobgoblin Paint Bucket Hold [DNT]"] = {
1215640,
1215648,
},
["Door!"] = {
1215641,
1215642,
1215643,
1216670,
1216672,
1216673,
1221367,
1221368,
1221369,
},
["Hunter Beast Mastery 11.1 Class Set 4pc"] = {
1215644,
},
["Hunter Marksmanship 11.1 Class Set 4pc"] = {
1215645,
},
["Take Order"] = {
1215646,
},
["Repeatable Event - Dastardly Duos - Powerup - Time Bomb (UNUSED)"] = {
1215649,
},
["Target Designator"] = {
1215672,
},
["Shaman Elemental 11.1 Class Set 2pc"] = {
1215675,
},
["Shaman Elemental 11.1 Class Set 4pc"] = {
1215676,
},
["Sludge Bomb"] = {
1215677,
1215684,
1215686,
},
["Warlock Affliction 11.1 Class Set 2pc"] = {
1215678,
},
["Warlock Demonology 11.1 Class Set 2pc"] = {
1215679,
},
["Warlock Destruction 11.1 Class Set 2pc"] = {
1215680,
},
["Warlock Destruction 11.1 Class Set 4pc"] = {
1215681,
},
["Warlock Demonology 11.1 Class Set 4pc"] = {
1215682,
1217647,
},
["Warlock Affliction 11.1 Class Set 4pc"] = {
1215683,
1219036,
},
["Evoker Devastation 11.1 Class Set 2pc"] = {
1215687,
},
["Evoker Augmentation 11.1 Class Set 2pc"] = {
1215689,
},
["Precision Targeting"] = {
1215690,
},
["Evoker Augmentation 11.1 Class Set 4pc"] = {
1215691,
},
["Evoker Devastation 11.1 Class Set 4pc"] = {
1215692,
},
["Gunk Blast"] = {
1215693,
},
["Druid Balance 11.1 Class Set 2pc"] = {
1215695,
},
["Druid Balance 11.1 Class Set 4pc"] = {
1215698,
},
["Priest Shadow 11.1 Class Set 2pc"] = {
1215702,
},
["Priest Shadow 11.1 Class Set 4pc"] = {
1215703,
},
["Pulsing Darkness"] = {
1215705,
1215706,
1223211,
1223212,
},
["Paladin Retribution 11.1 Class Set 2pc"] = {
1215707,
},
["Paladin Retribution 11.1 Class Set 4pc"] = {
1215709,
},
["Shaman Enhancement 11.1 Class Set 2pc"] = {
1215710,
},
["Shaman Enhancement 11.1 Class Set 4pc"] = {
1215712,
},
["Warrior Arms 11.1 Class Set 2pc"] = {
1215713,
},
["Warrior Fury 11.1 Class Set 2pc"] = {
1215714,
},
["Warrior Fury 11.1 Class Set 4pc"] = {
1215715,
},
["Warrior Arms 11.1 Class Set 4pc"] = {
1215716,
},
["Monk Windwalker 11.1 Class Set 2pc"] = {
1215717,
},
["Monk Windwalker 11.1 Class Set 4pc"] = {
1215718,
},
["Rogue Assassination 11.1 Class Set 2pc"] = {
1215719,
},
["Rogue Outlaw 11.1 Class Set 2pc"] = {
1215720,
},
["Rogue Subtlety 11.1 Class Set 2pc"] = {
1215721,
},
["Rogue Subtlety 11.1 Class Set 4pc"] = {
1215722,
},
["Rogue Assassination 11.1 Class Set 4pc"] = {
1215724,
},
["Rogue Outlaw 11.1 Class Set 4pc"] = {
1215725,
},
["Death Knight Unholy 11.1 Class Set 2pc"] = {
1215726,
},
["Death Knight Frost 11.1 Class Set 2pc"] = {
1215727,
},
["Death Knight Unholy 11.1 Class Set 4pc"] = {
1215728,
},
["Death Knight Frost 11.1 Class Set 4pc"] = {
1215729,
1222722,
},
["Hunter Survival 11.1 Class Set 2pc"] = {
1215730,
},
["Demon Hunter Havoc 11.1 Class Set 2pc"] = {
1215731,
},
["Necessary Sacrifice"] = {
1215732,
1217055,
},
["Druid Feral 11.1 Class Set 2pc"] = {
1215734,
},
["Druid Feral 11.1 Class Set 4pc"] = {
1215735,
},
["[DNT]Arena Boss Tracking Aura"] = {
1215746,
},
["Final Will"] = {
1215747,
1215748,
},
["[DNT]Generic Power Override Energy -> Mana"] = {
1215749,
},
["[DNT]Generic Power Override Energy -> Rage"] = {
1215750,
},
["[DNT] Curious Cloud - Area Trigger Impact"] = {
1215751,
},
["[DNT] Cosmetic Arcane Beam"] = {
1215754,
1247278,
},
["Quenched Mosswool"] = {
1215759,
},
["Charge Accumulated"] = {
1215761,
1215770,
},
["[DNT] grant item: Harvested Energy"] = {
1215767,
},
["Goblomagnetic Impact"] = {
1215768,
},
["[DNT] Run Away"] = {
1215769,
1215771,
1215802,
1215876,
1253876,
1257660,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
