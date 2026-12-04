local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Keep It Rolling"] = {
381989,
},
["Summarily Dispatched"] = {
381990,
},
["10.0 Explorers - Ch1Q3 - Naleidea Offers Next Steps and then Leaves"] = {
381992,
},
["10.0 Explorers - Ch1Q4 - Naleidea Offers Next Steps and then Leaves"] = {
381994,
},
["10.0 Explorers - Ch1Q5 - Naleidea Offers Next Steps and then Leaves"] = {
381995,
},
["Reunion Scene (DNT)"] = {
381997,
},
["Otter Water Jump (DNT)"] = {
381999,
},
["Scalding Chomp"] = {
382002,
382005,
},
["Quaking Cavern [DNT]"] = {
382004,
},
["Cave In [DNT]"] = {
382006,
},
["Throwing Haephesta's Pickaxe"] = {
382013,
},
["Abandon Q66729 (DNT)"] = {
382014,
},
["Petting..."] = {
382016,
},
["Veiltouched"] = {
382017,
},
["Tidal Overflow"] = {
382018,
},
["Earthliving Weapon"] = {
382021,
382022,
382023,
382024,
},
["Improved Flametongue Weapon"] = {
382027,
382028,
},
["Water Totem Mastery"] = {
382030,
},
["Rannan upgrades the R.A.D."] = {
382031,
},
["Echo Chamber"] = {
382032,
},
["Surging Shields"] = {
382033,
},
["J.A.M."] = {
382034,
},
["Summon Tinnak [DND]"] = {
382037,
},
["Surging Elements"] = {
382042,
382043,
},
["Continuous Waves"] = {
382046,
},
["[DNT] Spectral Camera"] = {
382047,
},
["Umbrelskul's Fissured Heart"] = {
382052,
},
["Unstable Arcane"] = {
382055,
},
["Quest Controls [DNT]"] = {
382057,
},
["Uldaman Disturbance"] = {
382059,
},
["Aerial Defense"] = {
382060,
},
["Command: Seek"] = {
382061,
382070,
382077,
382121,
384982,
},
["Summon: Survey Disc [DNT]"] = {
382063,
},
["Croaker Name Override [DNT]"] = {
382064,
},
["Eject Swog Barrel"] = {
382065,
},
["Pulling Swoglet"] = {
382068,
},
["Chiming Energies"] = {
382074,
},
["Humming Energies"] = {
382075,
},
["Singing Energies"] = {
382076,
},
["Incarnate's Mark of Earth"] = {
382078,
},
["Incarnate's Mark of Frost"] = {
382079,
},
["Incarnate's Mark of Fire"] = {
382080,
},
["Inspired by Earth"] = {
382081,
},
["Inspired by Frost"] = {
382082,
},
["Inspired by Flame"] = {
382083,
},
["Pest Fogger"] = {
382084,
383079,
389146,
392624,
392625,
},
["Primalist Oathsworn"] = {
382085,
},
["Electrified Shocks"] = {
382086,
382089,
},
["Improve Harpoon Rope [DND]"] = {
382088,
},
["Alchemically Inspired"] = {
382093,
},
["Concussive Force"] = {
382094,
},
["Weeding [DNT, UNUSED]"] = {
382099,
},
["Conduit Lightning"] = {
382100,
},
["Ancient Black Tome"] = {
382104,
384144,
385183,
385207,
},
["Brimming Life-Pod"] = {
382108,
384646,
385999,
},
["Sentry Bolt"] = {
382111,
},
["Festering Splinter"] = {
382112,
385830,
385838,
},
["Geyser Knock Up"] = {
382115,
},
["Idol of Pure Decay"] = {
382116,
388603,
388606,
388608,
388611,
},
["[DNT] The Duck's Hat"] = {
382117,
},
["Frenzying Signoll Flare"] = {
382119,
395874,
395875,
},
["Primal Fulmination"] = {
382120,
},
["Power Theft"] = {
382126,
},
["Crystalline Web"] = {
382130,
394618,
},
["Diamond Deathsnare"] = {
382132,
397405,
397407,
397510,
397511,
397746,
},
["Elemental Stance: Ice"] = {
382133,
},
["Elusive Creature Bait"] = {
382134,
383132,
},
["Cancel Knockback"] = {
382138,
},
["Homeland Raid Horn"] = {
382139,
387777,
},
["Resonating Matrix"] = {
382141,
383888,
384037,
384792,
},
["Inferno Deck"] = {
382147,
},
["Egg Sparkles [DNT]"] = {
382158,
},
["Call Appreciative Critter"] = {
382159,
},
["Caregiver's Watch"] = {
382161,
},
["Summon Hunting Party"] = {
382163,
382164,
},
["[DNT] Pose"] = {
382165,
},
["[DND] Reclaimed Supplies Credit"] = {
382166,
},
["Party Swog"] = {
382170,
},
["Herd Sheep"] = {
382176,
},
["Arcane Crush"] = {
382179,
388332,
423688,
1230093,
},
["Critter Feast Spawn"] = {
382180,
},
["Teleport to Embassy [DNT]"] = {
382181,
},
["Impending Gloom"] = {
382182,
},
["Given Care"] = {
382183,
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
["Search for Power"] = {
382188,
},
["Summon Ravenous Wind"] = {
382189,
},
["Search for Allies"] = {
382190,
},
["Improved Primordial Wave"] = {
382191,
},
["Search for Danger"] = {
382192,
},
["Survey Disc"] = {
382193,
},
["Ancestral Wolf Affinity"] = {
382197,
},
["Jump: Dragonriders (JDA)"] = {
382199,
},
["Start RTC: Dragonriders [DNT]"] = {
382200,
},
["Totemic Focus"] = {
382201,
1249675,
},
["Jump Down (JDA)"] = {
382203,
},
["Jump: Djaradin (JDA)"] = {
382204,
},
["Jump: Primalists (JDA)"] = {
382205,
},
["Start RTC: Djaradin [DNT]"] = {
382206,
},
["Start RTC: Primalists [DNT]"] = {
382207,
},
["Clear CDs [DNT]"] = {
382210,
382211,
},
["Winds of Al'Akir"] = {
382215,
382216,
},
["Broad Stomp"] = {
382233,
},
["Lethality"] = {
382238,
1259922,
},
["Cold Blooded Killer"] = {
382245,
},
["Burning Book"] = {
382248,
},
["[DNT] Crystal Beam - East - 2 - UI Override Button"] = {
382254,
},
["[DND] Winter Veil Tree Area Trigger"] = {
382255,
},
["Arcane Dusting"] = {
382259,
},
["Fast Footwork"] = {
382260,
},
["Orb of Devastation"] = {
382261,
382262,
418112,
},
["Dummy aura - argali clone applies aura that is despawn timer, 10 sec [DNT]"] = {
382263,
},
["Temporal Theft"] = {
382264,
382279,
},
["Vehement Charge"] = {
382265,
382267,
382274,
382276,
382277,
382278,
},
["Wrangle Proto-Drake Regen"] = {
382271,
},
["[DNT] Console Activate"] = {
382273,
},
["Consecrated Blade"] = {
382275,
382522,
404834,
407475,
462970,
},
["[DNT] Spark Waiting"] = {
382283,
},
["[DNT] Flag Achievement Tracking Quest"] = {
382284,
},
["[DNT] Summon Trilvarus"] = {
382285,
},
["Place Flag"] = {
382287,
388269,
1275626,
},
["Cartographer's Flag"] = {
382288,
},
["Quick Witted"] = {
382297,
},
["[DNT] Ritual Olias Rivershaw"] = {
382304,
},
["Arcanocrystalized"] = {
382307,
382963,
},
["Empowered Stomp"] = {
382308,
},
["Ancestral Awakening"] = {
382309,
382311,
},
["Fisher Photo Eligibility [DNT]"] = {
382313,
382314,
},
["Improved Earthliving Weapon"] = {
382315,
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
384434,
386507,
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
385939,
385942,
386127,
386136,
},
["High Intensity Thermal Scanner"] = {
382326,
386152,
386153,
386154,
386156,
386157,
386158,
386159,
},
["Bundle of Fireworks"] = {
382327,
},
["S.A.V.I.O.R."] = {
382328,
385817,
385819,
385820,
394109,
394114,
},
["Khaz'gorite Fisherfriend"] = {
382329,
},
["Creature Combustion Canister"] = {
382330,
386690,
386691,
386768,
386771,
386776,
386790,
386792,
386835,
386836,
386837,
386838,
},
["D.U.C.K.O.Y."] = {
382331,
386273,
386279,
386313,
386315,
},
["Sticky Warp Grenade"] = {
382333,
384534,
384535,
384536,
384537,
384607,
384608,
386551,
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
384496,
384501,
384515,
384516,
384518,
384519,
},
["Tinker: Grounded Circuitry"] = {
382344,
},
["Assorted Safety Fuses"] = {
382345,
},
["Haphazardly Tethered Wires"] = {
382346,
},
["Witherbolt"] = {
382347,
382410,
382412,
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
385347,
415446,
},
["I.W.I.N. Button Mk10"] = {
382353,
384068,
384071,
},
["Suspiciously Ticking Crate"] = {
382354,
},
["EZ-Thro Creature Combustion Canister"] = {
382355,
386839,
386840,
386841,
386842,
386843,
386844,
},
["EZ-Thro Gravitational Displacer"] = {
382356,
386582,
386584,
386585,
386587,
386588,
386589,
},
["EZ-Thro Primal Deconstruction Charge"] = {
382357,
386521,
386523,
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
386322,
386324,
386364,
386365,
386366,
386367,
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
["Rummage Through Scrap"] = {
382374,
},
["Handful of Serevite Bolts"] = {
382375,
},
["Shock-Spring Coil"] = {
382376,
},
["Everburning Blasting Powder"] = {
382377,
},
["Greased-Up Gears"] = {
382378,
},
["Arclight Capacitor"] = {
382379,
},
["Reinforced Machine Chassis"] = {
382380,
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
385765,
385860,
385885,
385886,
385891,
385892,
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
["Conversation Aura: Talk/Point/Roarr [DNT]"] = {
382409,
},
["Awakened Chill"] = {
382414,
384694,
385811,
},
["Refreshing Dance"] = {
382415,
384613,
384615,
384624,
384682,
384684,
},
["Black Dragon Ghost Cosmetic [DNT]"] = {
382420,
},
["Spiteful Stormbolt"] = {
382426,
},
["Grand Banquet of the Kalu'ak"] = {
382427,
},
["Grudge"] = {
382428,
388550,
},
["Ruby Harpoon"] = {
382429,
},
["Sanctification"] = {
382430,
382492,
424616,
424622,
432977,
433671,
},
["[DND] Tool Visual"] = {
382432,
},
["Rotchanting Totem"] = {
382435,
},
["Porcupine Hide Emote [DNT]"] = {
382438,
},
["[DNT] Fire Prof Gear Conversation"] = {
382439,
},
["Rotchant"] = {
382444,
382448,
},
["[DNT] Launch Boulder"] = {
382451,
},
["Jar of Excess Slime"] = {
382452,
383129,
},
["[DNT] Warn Flyer"] = {
382453,
},
["Interrupting Strike"] = {
382454,
1320361,
},
["Smoldering Inferno"] = {
382455,
},
["[DNT] Tuskarr Kite Master"] = {
382456,
},
["[DNT] Olias Finish Ritual"] = {
382457,
},
["Resonant Aftermath"] = {
382458,
},
["[DNT] Hit by Rock"] = {
382464,
},
["Powering Tool"] = {
382465,
},
["One With The Isles"] = {
382466,
},
["[DNT] Summon Spark"] = {
382467,
},
["[DNT] Spark Maintain"] = {
382468,
},
["[DNT] Investigate Spark"] = {
382469,
},
["Sheep Run Away"] = {
382470,
383566,
},
["Axebeak Holding Fruit [DNT]"] = {
382472,
},
["[DNT] Luna Periodic Test"] = {
382473,
},
["Decay Surge"] = {
382474,
},
["10.0 Quest - Plains - Toy - Rock of Appreciation - Summon - Feast of Appreciation - Feast"] = {
382475,
},
["Nibbling"] = {
382477,
},
["Rigid Ice"] = {
382481,
},
["Living Stream"] = {
382482,
},
["[DNT] Cancel Follow"] = {
382485,
382491,
},
["[DNT] Pandaren Kite Master"] = {
382486,
},
["Cosmetic: Wind Vortex [DNT]"] = {
382487,
385937,
},
["Tome of Antonidas"] = {
382490,
},
["Tome of Rhonin"] = {
382493,
},
["Channel: Earth to Multiple Targets [DNT]"] = {
382494,
},
["Cosmetic: Earth State [DNT]"] = {
382495,
},
["Anomaly Detection Mark I"] = {
382498,
382499,
},
["Target Objects [DNT]"] = {
382500,
},
["Mechanism Bypass"] = {
382501,
382502,
},
["Dark Brew"] = {
382504,
},
["Toddy's Torch [DNT]"] = {
382510,
},
["Shadowed Finishers"] = {
382511,
},
["Improved Find Weakness"] = {
382512,
},
["Without a Trace"] = {
382513,
},
["Grace of Wind"] = {
382516,
},
["Furious Blows"] = {
382529,
390354,
},
["[DNT] Scaps Pot Stuck on Head"] = {
382531,
},
["Vehicle Defense (DNT)"] = {
382534,
382535,
382635,
382637,
},
["[DNT] Ooze Explosion"] = {
382540,
},
["Yes to Picking Up Kit [DNT]"] = {
382543,
},
["Primalist Death [DNT]"] = {
382544,
421410,
},
["Tharohn channeling to console"] = {
382546,
},
["Powered Tool"] = {
382547,
},
["[DNT] Charged Focus"] = {
382548,
},
["Pain and Gain"] = {
382549,
382551,
},
["Passing Seasons"] = {
382550,
},
["Improved Ironbark"] = {
382552,
},
["Ragestorm"] = {
382555,
382556,
},
["Temporarily Pacified"] = {
382557,
},
["Egg Wagon Post Summon Ping [DNT]"] = {
382560,
},
["Mass Ice Barrier"] = {
382561,
},
["Sad Kits [DNT]"] = {
382562,
},
["[DNT] Thomas New Bottle Cleanup"] = {
382568,
},
["Reduplication"] = {
382569,
},
["Bugstorm"] = {
382570,
382572,
},
["Blessing of Tyr"] = {
382573,
382578,
},
["Scorn of Tyr"] = {
382576,
},
["Photo Spot Visual 1 [DNT]"] = {
382594,
},
["Blink Shot"] = {
382598,
382617,
384287,
},
["Photo Spot Visual 2 [DNT]"] = {
382599,
},
["Photo Spot Visual 3 [DNT]"] = {
382600,
},
["Summons Wind Eagles (DNT)"] = {
382603,
},
["Spirit touched"] = {
382605,
},
["Arcane Explosion - Rannan"] = {
382606,
},
["Camera Use Silence [DNT]"] = {
382608,
},
["[DNT] Conversation Ping"] = {
382610,
393409,
422472,
427571,
448289,
465441,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 1)"] = {
382619,
},
["[DNT] Ping Boat 1"] = {
382626,
},
["[DNT] Dropping Bronze Crystal"] = {
382629,
},
["Start Flowers Conversation [DNT]"] = {
382631,
},
["Start Seeds Conversation [DNT]"] = {
382633,
},
["Start Fruit Conversation [DNT]"] = {
382636,
},
["[DNT] Chance to Start Conversation"] = {
382641,
},
["Kill Credit: Deaddrop Dropped [DNT]"] = {
382643,
},
["Summon Spheres (DNT)"] = {
382651,
},
["Spiraling Tempest"] = {
382656,
382658,
},
["Cosmetic - Bear Swipe (DNT)"] = {
382659,
},
["Channel: Hold Dragon Tablet (+Broom) [DNT]"] = {
382660,
},
["Channel: Control Magical Tools (Arcane) [DNT]"] = {
382661,
},
["[DNT] Spark Transition"] = {
382664,
},
["Lightning Beam (DNT)"] = {
382665,
},
["Arcane Beam (DNT)"] = {
382666,
},
["Raszageth Missile"] = {
382668,
},
["Raszageth Ping (DNT)"] = {
382669,
},
["Gale Arrow"] = {
382670,
386016,
386017,
386020,
386023,
386035,
386037,
392151,
},
["Storm Sphere (DNT)"] = {
382672,
382675,
},
["Storm Explosion"] = {
382673,
},
["Storm Target Ping (DNT)"] = {
382674,
},
["Summon Ruby Whelp"] = {
382680,
382681,
},
["[DNT] Tuskarr kid wearing gnoll backpack"] = {
382689,
},
["[DNT] Trainee Spawn RP"] = {
382690,
},
["Set Health 33%, Stop Regen - Self [DNT]"] = {
382691,
1224455,
},
["[DNT] Gnoll Kid Wear Glasses"] = {
382693,
},
["Bulwark Slam"] = {
382696,
},
["World RP Complete"] = {
382697,
382698,
383099,
393794,
394086,
394089,
},
["End of RTC: Raszageth [DNT]"] = {
382699,
},
["World RP Restriction Aura"] = {
382703,
},
["Mend Scales"] = {
382704,
},
["World RP Cancel Aura"] = {
382706,
},
["Volcanic Guard"] = {
382708,
397010,
425030,
430029,
430031,
},
["Deck: On Cooldown"] = {
382716,
},
["10.0 Summon Invisible Waypoint on Self"] = {
382718,
},
["Smoldering Damage"] = {
382719,
},
["[DNT] Call for help"] = {
382722,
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
["Brain Freeze!"] = {
382730,
},
["Dragon Fruit Energy"] = {
382733,
392721,
},
["Air Guard"] = {
382734,
},
["Joined by Zorig"] = {
382736,
},
["Defensive Reflexes"] = {
382741,
},
["Take 'em by Surprise"] = {
382742,
385907,
430035,
},
["[DNT] Start Conversation 2"] = {
382743,
},
["[DNT] Chance to Start Conversation 2"] = {
382744,
},
["DNT Sanity Check Voracious Hunger"] = {
382745,
},
["Improved Main Gauche"] = {
382746,
},
["Goopy Lash"] = {
382749,
},
["Mana Addicted"] = {
382750,
},
["[DNT] Anti-Air in Range"] = {
382751,
401267,
},
["Darkmoon Deck: General On Cooldown"] = {
382752,
},
["In Their Sights"] = {
382753,
},
["Temporal Attunement [DNT]"] = {
382754,
382770,
},
["Summon Zorig"] = {
382757,
},
["Conversation Aura: Talk Only [DNT]"] = {
382759,
},
["Conversation Amongst Everyone!"] = {
382760,
},
["Casting Net"] = {
382762,
},
["Crushing Force"] = {
382764,
},
["Kill and Talk!"] = {
382769,
},
["Dead but In Love!"] = {
382771,
},
["[DNT] Door Beam - 1 - Area Trigger"] = {
382772,
},
["[DNT] Door Beam - 2 - UI Override Button"] = {
382773,
},
["[DNT] Anti-Air Marker"] = {
382774,
},
["Create Fabric Scrap Conversation 1 [DNT]"] = {
382775,
},
["Protective Mist"] = {
382777,
412972,
},
["Burning Bark"] = {
382778,
383060,
},
["Create Conversation [DNT]"] = {
382779,
383968,
409806,
410062,
410064,
410187,
467309,
467310,
1270647,
1306926,
},
["[DNT] Cancel Zorig Summons"] = {
382781,
},
["Transform: Visage -> Dragon (Red) [DNT]"] = {
382784,
382785,
},
["Decay Claws"] = {
382787,
},
["Awakened Control"] = {
382788,
},
["Kill Them With Love!"] = {
382789,
},
["Arcane Tender Arcane channeling"] = {
382793,
},
["Restless Crew"] = {
382794,
394801,
},
["Scene: Dragons Arrival [DNT]"] = {
382797,
},
["Withering Contagion"] = {
382798,
382802,
382808,
383087,
},
["Accumulative Shielding"] = {
382800,
},
["Signal Flare (Red Dragon) [DNT]"] = {
382804,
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
["Shiverweb Broodling"] = {
382811,
},
["Wrathion & Ebyssian 01"] = {
382815,
},
["Wrathion & Ebyssian 02"] = {
382816,
},
["Windwhipped"] = {
382817,
},
["Summon Lillistrazsa [DNT]"] = {
382818,
382819,
},
["Windgraced"] = {
382821,
},
["Titanic Overload"] = {
382822,
},
["Temporal Velocity"] = {
382824,
382826,
384360,
},
["Tyrhold Conduit"] = {
382825,
},
["Escorting Happy Duck"] = {
382828,
},
["Arcane Expunge"] = {
382829,
},
["Summon Lunker (BIGGER Lava)"] = {
382831,
},
["Cosmetic - Breath Bubbles (Bigger)"] = {
382834,
},
["Ace of Fire"] = {
382835,
},
["Brutalize"] = {
382836,
1300243,
1300244,
},
["Two of Fire"] = {
382837,
},
["Three of Fire"] = {
382838,
},
["Four of Fire"] = {
382839,
},
["Five of Fire"] = {
382840,
},
["Six of Fire"] = {
382841,
},
["Seven of Fire"] = {
382842,
},
["Eight of Fire"] = {
382843,
},
["Ace of Frost"] = {
382844,
},
["Two of Frost"] = {
382845,
},
["Three of Frost"] = {
382846,
},
["Four of Frost"] = {
382847,
},
["Five of Frost"] = {
382848,
},
["Six of Frost"] = {
382849,
},
["Seven of Frost"] = {
382850,
},
["Eight of Frost"] = {
382851,
},
["Ace of Earth"] = {
382852,
},
["Two of Earth"] = {
382853,
},
["Three of Earth"] = {
382854,
},
["Four of Earth"] = {
382855,
},
["Five of Earth"] = {
382856,
},
["Six of Earth"] = {
382857,
},
["Seven of Earth"] = {
382858,
},
["Eight of Earth"] = {
382859,
},
["Ace of Air"] = {
382860,
},
["Two of Air"] = {
382861,
},
["Three of Air"] = {
382862,
},
["Four of Air"] = {
382863,
},
["Five of Air"] = {
382864,
},
["Six of Air"] = {
382865,
},
["Seven of Air"] = {
382866,
},
["Eight of Air"] = {
382867,
},
["Earthsplitter"] = {
382868,
382870,
384960,
385193,
385339,
388095,
392115,
395904,
1217562,
1217563,
1217584,
1217603,
1299145,
},
["Cannon Sphere (DNT)"] = {
382869,
},
["Arcane Cannon"] = {
382871,
},
["Unlock Chest Object [DNT]"] = {
382873,
398607,
405385,
},
["[DNT] Generic Pick a Spell by Random Luck"] = {
382874,
},
["Set Health 5%, Stop Regen - Self [DNT]"] = {
382875,
},
["Temporally Displaced"] = {
382879,
},
["Slice of Cake"] = {
382882,
},
["Siphon Decay"] = {
382883,
382887,
},
["Delighted!"] = {
382885,
},
["Siphoned Decay"] = {
382891,
},
["Transform: Dragon -> Visage (Red) [DNT]"] = {
382892,
382893,
},
["One-Handed Weapon Specialization"] = {
382895,
},
["Two-Handed Weapon Specialization"] = {
382896,
},
["Transform: Visage -> Dragon (Blue) [DNT]"] = {
382898,
382901,
},
["Steria Knock Down [DNT]"] = {
382899,
},
["Dual Wield Specialization"] = {
382900,
},
["[DNT] Start Conversation 3"] = {
382902,
},
["[DNT] Chance to Start Conversation 3"] = {
382903,
},
["Transform: Visage -> Dragon (Black) [DNT]"] = {
382905,
382917,
},
["Water Elemental Visual [DNT]"] = {
382906,
},
["[DNT] Kill Credit - Sundered Flame Clue Found"] = {
382907,
},
["Building Structure"] = {
382911,
},
["Bronzescale Deckbox"] = {
382913,
},
["Defense Cleanup (DNT)"] = {
382914,
},
["Q70041 Abandoned (DNT)"] = {
382915,
},
["Transform: Visage -> Dragon (Green) [DNT]"] = {
382918,
382919,
},
["Transform: Visage -> Dragon (Bronze) [DNT]"] = {
382920,
382921,
},
["Transform: Visage -> Dragon (Generic) [DNT]"] = {
382923,
382924,
},
["Transform: Dragon -> Visage (Blue) [DNT]"] = {
382926,
382927,
},
["Transform: Dragon -> Visage (Black) [DNT]"] = {
382928,
382929,
406061,
406062,
},
["Transform: Dragon -> Visage (Green) [DNT]"] = {
382930,
382931,
},
["Transform: Dragon -> Visage (Bronze) [DNT]"] = {
382933,
382934,
},
["Set Health 50%, Stop Regen - Self [DNT]"] = {
382935,
},
["Transform: Dragon -> Visage (Generic) [DNT]"] = {
382936,
382937,
},
["Adaptive Teachings"] = {
382938,
},
["Reinforced Plates"] = {
382939,
},
["[DNT] Follow Me"] = {
382942,
},
["Deft Experience"] = {
382944,
383295,
389308,
},
["Eating Soup"] = {
382945,
388735,
412688,
412715,
424589,
1277452,
},
["Wild Strikes"] = {
382946,
392778,
},
["Ancestral Defense"] = {
382947,
},
["Piercing Challenge"] = {
382948,
},
["[DNT] Sound - Force Anim Fidget Test"] = {
382951,
},
["Kill Credit: Majordomo [DNT]"] = {
382952,
},
["Conversation Aura: Talk/Point [DNT]"] = {
382955,
},
["Darkmoon Deck: Inferno"] = {
382957,
},
["Dragonflight Darkmoon Deck Shuffler (DNT)"] = {
382958,
},
["Fishing KID"] = {
382962,
},
["Test Spell - Trigger"] = {
382964,
},
["Kul Tiras and Zandalar Prospecting"] = {
382973,
},
["Legion Prospecting"] = {
382975,
},
["Pandaria Prospecting"] = {
382977,
},
["Cataclysm Prospecting"] = {
382978,
},
["Northrend Prospecting"] = {
382979,
},
["Outland Prospecting"] = {
382980,
},
["Dragon Isles Milling"] = {
382981,
},
["Shadowlands Milling"] = {
382982,
},
["Channel: Earth Pool + Throw Gems [DNT]"] = {
382983,
},
["Kul Tiras and Zandalar Milling"] = {
382984,
},
["Legion Milling"] = {
382986,
},
["Draenor Milling"] = {
382987,
},
["Pandaria Milling"] = {
382988,
},
["Cataclysm Milling"] = {
382989,
},
["Northrend Milling"] = {
382990,
},
["Outland Milling"] = {
382991,
},
["Channel: Earth Pool + Throw Gems - Missile [DNT]"] = {
382992,
},
["Classic Milling"] = {
382994,
},
["Classic Prospecting"] = {
382995,
},
["Exclusion Aura [dnt]"] = {
382999,
383000,
383001,
},
["Exclusion Aura Cancel [dnt]"] = {
383002,
383003,
383004,
},
["Chrono Loop"] = {
383005,
},
["Kill Credit: Infirmary Firmed [DNT]"] = {
383006,
},
["Elemental Orbit"] = {
383010,
},
["Creation Core"] = {
383012,
},
["Poison Cleansing"] = {
383014,
383015,
403922,
},
["Tranquil Air Totem"] = {
383019,
},
["Tranquil Air"] = {
383020,
395129,
},
["Channel: Bronze Beam to Target (From Base to Base) [DNT]"] = {
383021,
},
["Time Tumble"] = {
383022,
},
["Spin! [DNT]"] = {
383023,
},
["time trouble [DNT]"] = {
383024,
},
["Dull Spined Clam"] = {
383026,
},
["Warning: Sendrax Despawned [DNT]"] = {
383028,
},
["Rewind Damage"] = {
383033,
},
["Lethanak's Sword [DNT]"] = {
383035,
},
["Ping: Convo 2 [DNT]"] = {
383036,
},
["Ping: Convo 3 [DNT]"] = {
383037,
},
["Strange Whispers [DNT]"] = {
383038,
383042,
},
["Strange Whispers"] = {
383039,
},
["Whispers [DNT]"] = {
383040,
383041,
394996,
394997,
394998,
394999,
},
["Darkmoon Booster Pack"] = {
383058,
},
["Prepare Growing Hoard of Draconic Delicacies"] = {
383063,
},
["Construction Window: Growing Hoard of Draconic Delicacies"] = {
383064,
},
["Snoozing with Duckie"] = {
383065,
},
["Aura: Jeb's Climbing Gear [DNT]"] = {
383066,
},
["Raging Kin"] = {
383067,
},
["Sibling Solidarity"] = {
383068,
},
["Shattering Impact"] = {
383070,
383073,
},
["Play RTC: Alexstrasza Meet [DNT]"] = {
383074,
},
["Grant Row Abiltiies"] = {
383077,
},
["[DND] Summon Area Trigger Bunny 01"] = {
383080,
},
["Maruuk Cooking Pot"] = {
383081,
},
["Barbaric Training"] = {
383082,
},
["Break Prison"] = {
383083,
},
["Water Surge"] = {
383084,
},
["[DND] Quest Complete"] = {
383085,
},
["Aileron Seamoth Lure"] = {
383090,
383093,
},
["[DND] Summon Mover"] = {
383091,
},
["Arcane Warding"] = {
383092,
},
["Islefin Dorado Lure"] = {
383094,
383095,
},
["Sludge Strike"] = {
383097,
},
["[DNT] Decay Beam"] = {
383100,
387882,
1315973,
1315999,
},
["Strangling Seaweed"] = {
383102,
383105,
448162,
448166,
448167,
448173,
},
["[DNT] Decay Channeler"] = {
383109,
},
["Contribute Ingredients - Hoard of Draconic Delicacies (DNT)"] = {
383110,
383111,
383114,
383117,
383118,
383119,
383120,
383122,
383123,
383125,
383126,
383127,
},
["[DNT] RP Ping"] = {
383112,
383134,
383140,
433484,
},
["Siphoning Ritual"] = {
383113,
},
["Concussive Blows"] = {
383115,
383116,
383124,
},
["[DNT] Honorary Dryad"] = {
383131,
},
["Call of Life"] = {
383133,
383135,
},
["Speed of Flight"] = {
383137,
383437,
383438,
397214,
421983,
1264115,
},
["Channel: Hold Molten Ore in Tongs [DNT]"] = {
383142,
},
["Curse of Debilitation"] = {
383143,
},
["[DNT] Kill Credit Jimothy"] = {
383144,
},
["[DNT] Kill Credit Jimothy Main"] = {
383145,
},
["Completed Hoard of Draconic Delicacies"] = {
383146,
},
["Decay Infusion"] = {
383147,
383156,
383161,
},
["Divine Spark"] = {
383153,
},
["Improved Sweeping Strikes"] = {
383155,
},
["[DNT] Despawn Clones - 2"] = {
383157,
},
["Webby Prison"] = {
383158,
383752,
},
["Crashing Tsunami"] = {
383159,
383204,
383218,
387357,
387598,
387599,
387634,
388712,
427888,
427893,
},
["Azure Arcanic Amplifier"] = {
383166,
},
["[DND] Area Trigger Triggered Spell"] = {
383167,
},
["Azure Amplification"] = {
383168,
},
["Lucky Horseshoe"] = {
383169,
},
["Attack1H>Death [DNT]"] = {
383170,
383176,
},
["Salute>SitGround Cycle [DNT]"] = {
383175,
},
["Shout>CustomSpell01 [DNT]"] = {
383179,
},
["ReadyUnarmed>ReadyUnarmed [DNT]"] = {
383180,
},
["Bow>Sleep Cycle [DNT]"] = {
383181,
},
["Dig to Freedom"] = {
383183,
},
["Conversation Aura: Centaur with Dog [DNT]"] = {
383184,
},
["Mystic Enlightenment"] = {
383186,
383189,
383190,
384258,
384293,
387721,
387722,
387725,
387727,
},
["Yeti Sitting [DNT]"] = {
383187,
},
["Personal Shell"] = {
383188,
},
["Charged Soles"] = {
383201,
},
["Conversation Aura: Talk/Exclamation [DNT]"] = {
383207,
},
["Dummy Aura - For Sound - Apply Aura [DNT]"] = {
383209,
1222416,
},
["Channel: Read Floating Book (Dragon) (RedFX) [DNT]"] = {
383210,
},
["Dummy Aura - For Sound - Cancel Aura [DNT]"] = {
383211,
},
["Regrettably Well Fed"] = {
383212,
},
["\"Refreshment\""] = {
383213,
},
["Khadgar Beam (DNT)"] = {
383214,
},
["Channel: Hold Planter [DNT]"] = {
383215,
},
["Exhilarating Blows"] = {
383219,
383226,
391960,
391962,
},
["Churnbelly Tea Vomit Effect (DNT)"] = {
383220,
383221,
},
["Swift Justice"] = {
383228,
},
["Snail Explosion"] = {
383229,
},
["[DND] Mover Periodic and Visual"] = {
383230,
},
["[DNT] AIcast Throw Rock"] = {
383234,
383239,
383246,
},
["Saliva Salvo"] = {
383236,
383238,
383240,
395860,
395861,
395862,
},
["Molten Gash"] = {
383237,
},
["See Time Capsule [DNT]"] = {
383244,
},
["Channeling Temporal Energy"] = {
383245,
},
["Conversation Aura: Talk/Roar/Laugh [DNT]"] = {
383247,
},
["[DNT] Summon Bronze Crystal Chunks - 4a"] = {
383248,
},
["Roar>Laugh [DNT]"] = {
383250,
},
["[DNT] Summon Bronze Crystal Chunks - 2a"] = {
383251,
},
["[DNT] Summon Bronze Crystal Chunks - 1"] = {
383252,
},
["[DNT] Weapon Rack Selector"] = {
383253,
},
["[DNT] In Gauntlet"] = {
383255,
},
["Well Armed"] = {
383257,
},
["[DNT] Summon Bronze Crystal Chunks - 2b"] = {
383258,
},
["Swift Crusader"] = {
383259,
},
["[DNT] Summon Bronze Crystal Chunks - 2c"] = {
383260,
},
["Blade of Condemnation"] = {
383263,
},
["Summon Bakar"] = {
383265,
383266,
396382,
396385,
},
["Dragon Riding: AdvFlyRoll [DNT]"] = {
383267,
},
["Tuskarr Dinghy"] = {
383268,
383279,
},
["[DNT] Gauntlet Controller Aura"] = {
383273,
},
["Summon Ohuna"] = {
383277,
383278,
388720,
388763,
395193,
395198,
},
["Hidden Opportunity"] = {
383281,
},
["Riding Dragon"] = {
383284,
},
["Summon Dragon Red"] = {
383285,
},
["Bloodborne"] = {
383287,
385703,
385704,
1265406,
},
["[DNT] Summon Sled"] = {
383288,
383289,
392313,
404692,
404702,
466136,
},
["Reaping Swings"] = {
383293,
},
["Summon Sled, Reset"] = {
383294,
},
["Critical Thinking"] = {
383297,
389306,
392776,
},
["Molten Brand"] = {
383298,
383301,
421597,
421606,
421608,
},
["Rafting Wake"] = {
383299,
},
["Improved Maelstrom Weapon"] = {
383303,
},
["Create Time Capsule [DNT]"] = {
383306,
},
["Reinforced Armaments"] = {
383308,
},
["Obsidian Cache"] = {
383309,
},
["[DNT] Kid Ride Sled (with you)"] = {
383318,
},
["Cavalier Dragonrider Rider"] = {
383319,
},
["[DND] Summon Visual"] = {
383321,
},
["Darkmoon Deck Box: Inferno"] = {
383325,
},
["Reckless Dragonrider Rider"] = {
383326,
},
["On Transport"] = {
383330,
},
["Emberscale Deckbox"] = {
383333,
},
["Inner Grace"] = {
383334,
383335,
},
["Azurescale Deckbox"] = {
383336,
},
["Jetscale Deckbox"] = {
383337,
},
["Valor in Victory"] = {
383338,
},
["Sagescale Deckbox"] = {
383339,
},
["Holy Blade"] = {
383342,
},
["Swashbuckling Dragonrider Rider"] = {
383348,
},
["Dragon Riding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
383349,
},
["Tireless Energy"] = {
383352,
},
["[DNT] Kill Credit - Wounded Soldier Healed"] = {
383355,
},
["[DNT] Giant Despawn"] = {
383357,
},
["Skyriding Charges"] = {
383359,
},
["Liadrin's Fury"] = {
383361,
383362,
},
["Summon Emerald Whelp"] = {
383364,
383370,
},
["Summon Azure Whelp"] = {
383365,
383372,
},
["Eject Override"] = {
383368,
},
["Throw Snowball!"] = {
383369,
},
["Gyrocopter Controls"] = {
383371,
386969,
},
["Time Portal [DNT]"] = {
383373,
383393,
383400,
383413,
},
["Qalashi Goulash"] = {
383374,
383376,
383403,
},
["Evil You"] = {
383377,
383398,
383589,
},
["Remove ALL Gear Auras [DNT]"] = {
383380,
},
["Waking Shores"] = {
383382,
455269,
},
["Rotting Surge"] = {
383385,
383387,
383390,
383392,
383399,
},
["Azure Span"] = {
383386,
455268,
},
["Feel the Burn"] = {
383391,
383395,
},
["Nature Blast"] = {
383397,
383401,
},
["[DNT] Centaur Hyped"] = {
383402,
},
["Evil you"] = {
383408,
},
["Celebration [DNT]"] = {
383411,
469971,
},
["Bogthwottle's Shrinky-Do"] = {
383416,
},
["Exposition - Area Trigger [DNT]"] = {
383417,
},
["Primal Ice Elemental"] = {
383422,
},
["Dracthyr Wings Close [DNT]"] = {
383425,
},
["Magical Snap"] = {
383426,
383428,
},
["Crystal Collector Connection"] = {
383431,
},
["Sealing Flames"] = {
383432,
383433,
383435,
},
["[DNT] Get Pulled"] = {
383434,
392328,
},
["R.A.D. Kill bunny"] = {
383436,
},
["Blunt Instruments"] = {
383442,
},
["Turn the Tide"] = {
383444,
383448,
},
["Whelp Training"] = {
383450,
383453,
383475,
383483,
},
["Arachnophobia Accessibility Test (DNT)"] = {
383463,
},
["Dragonriding: AdvFlyFlapBig [DNT]"] = {
383464,
},
["R.A.D.D.E.R. Kill bunny"] = {
383467,
},
["Invigorating Fury"] = {
383468,
385174,
},
["Radiant Decree"] = {
383469,
384052,
},
["Static Shackles"] = {
383477,
},
["Wild Truffle"] = {
383480,
383487,
392749,
},
["Smash Evil"] = {
383488,
},
["[DNT] Ping Dragon"] = {
383494,
},
["[DNT] Dragon Crystal Reverse Missile - West"] = {
383495,
},
["Empowered Storm"] = {
383496,
387191,
391713,
},
["Evil Smashed"] = {
383497,
},
["Reaction Minigame (DNT)"] = {
383498,
383500,
383505,
383557,
398934,
},
["[DNT] Set Health 50%, Stop Regen - Self"] = {
383506,
},
["Button 01"] = {
383507,
},
["Button 02"] = {
383508,
},
["Button 03"] = {
383509,
},
["Bundle O' Cards: Dragon Isles"] = {
383512,
},
["[DNT] Time Pull Complete - West"] = {
383514,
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
["[DNT] Crystal Beam - West - 2 - UI Override Button"] = {
383518,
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
385581,
385582,
385583,
396142,
396143,
396144,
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
["Antler Strike Tree (DNT)"] = {
383537,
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
["Dracthyr Wings Close R ONLY [DNT]"] = {
383553,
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
["Dracthyr Wings Close L ONLY [DNT]"] = {
383559,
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
["[DNT] Push Loot"] = {
383568,
463299,
464882,
469280,
473302,
473498,
473499,
473501,
473717,
1242700,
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
454928,
454929,
454930,
},
["Contract: Dragonscale Expedition"] = {
383593,
384468,
384469,
384470,
},
["Fishing Pool - VFX [DNT]"] = {
383594,
},
["Featherless"] = {
383598,
},
["Surrounding Storm"] = {
383600,
383601,
},
["Improved Scorch"] = {
383604,
383608,
},
["Frenzied Flurry"] = {
383605,
},
["Summon Elusive Elder Armoredon"] = {
383607,
},
["[DNT]Titan Ward Orb Reactivation Impact"] = {
383609,
},
["RIP SPINE"] = {
383611,
383612,
},
["Summon Elusive Rimeclaw Bear"] = {
383615,
},
["Summon Elusive Elder Slyvern"] = {
383617,
},
["[DNT] Override Security"] = {
383619,
},
["Summon Elusive Elder Rockfang"] = {
383620,
},
["Summon Elusive Storm Lizard"] = {
383621,
},
["Summon Elusive Prime Salamanther"] = {
383622,
},
["Shiverweb Queen Cosmetic [DNT]"] = {
383623,
},
["Summon Elusive Magmammoth Bull"] = {
383624,
},
["Duck Alarm [DNT]"] = {
383625,
},
["Summon Elusive Slyvern"] = {
383626,
},
["Summon Elusive Ottuk"] = {
383627,
},
["Summon Elusive Stonegazer"] = {
383628,
},
["Summon Elusive Bull"] = {
383629,
},
["Summon Elusive Crystalspine"] = {
383630,
},
["Summon Elusive Hornstrider"] = {
383631,
},
["Summon Elusive Ohuna"] = {
383632,
},
["Summon Elusive Feral Bakar"] = {
383633,
},
["Summon Elusive Rockfang"] = {
383635,
},
["Duck Feathers [DNT]"] = {
383636,
},
["Channel: Water Spout [DNT]"] = {
383638,
},
["Summon Elusive Snapdragon"] = {
383639,
},
["Summon Elusive Fiery Dreadsquall"] = {
383640,
},
["Summon Elusive Magmammoth"] = {
383641,
},
["Summon Elusive Lava Phoenix"] = {
383642,
},
["Summon Elusive Thunder Lizard"] = {
383643,
},
["Summon Elusive Proto Dragon"] = {
383644,
},
["Summon Elusive Vorquin"] = {
383645,
},
["Summon Elusive Salamanther"] = {
383646,
},
["Summon Elusive Prime Proto Dragon"] = {
383647,
},
["Refine Serevite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383649,
},
["Molten Army"] = {
383651,
383656,
385831,
},
["Tempered Flames"] = {
383659,
},
["Improved Arcane Missiles"] = {
383661,
},
["Game Complete!"] = {
383662,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting"] = {
383664,
},
["Incendiary Eruptions"] = {
383665,
},
["Holding Bottles [DNT]"] = {
383667,
},
["[DND] Area Trigger Tripped Impact"] = {
383672,
},
["[DND] Area Trigger Low Display"] = {
383674,
},
["Impetus"] = {
383676,
383677,
393939,
},
["Cosmetic - Cancel -  Reading Book, Dragon Tome, No frills, Sitting"] = {
383678,
},
["Granite Breath"] = {
383683,
383688,
383689,
},
["Summon War Ohuna"] = {
383690,
},
["Improved Blackout Kick"] = {
383695,
},
["Cosmetic - Reading Book, Dragon Tome, No frills, Sitting, 20 seconds [DNT]"] = {
383699,
},
["Fatal Mark"] = {
383704,
383706,
},
["[DNT] Set Health 75-85%, Stop Regen - Self"] = {
383708,
},
["[DNT]Titan Ward Ball Kill Credit 2"] = {
383713,
},
["[DNT]Titan Ward Ball Kill Credit 3"] = {
383715,
},
["Burning Corpses"] = {
383716,
},
["Corralled"] = {
383717,
403256,
},
["Fallen"] = {
383718,
},
["[DNT] Kill Credit - Night Elf Healed"] = {
383723,
},
["[DNT] Temporal Deceleration - NPC - 1"] = {
383727,
},
["[DNT] Archmage Cleary Area Trigger"] = {
383732,
},
["Stay a While"] = {
383734,
383737,
383740,
384091,
400902,
400903,
404337,
404338,
410989,
417802,
436178,
441114,
449068,
453613,
},
["Artillery Ready"] = {
383738,
386095,
},
["Turtle Explosion"] = {
383742,
},
["[DNT] Temporal Deceleration - Crystal - 1"] = {
383744,
},
["Artist's Easel"] = {
383746,
384125,
384131,
384544,
385178,
},
["Summon Artisan's Consortium Courier"] = {
383747,
},
["Bottle of Spiraling Winds"] = {
383751,
},
["[DNT]Investigate Wards Kill Credit"] = {
383755,
},
["Spiraling Winds"] = {
383756,
},
["Spiraling Winds Stack Decrement"] = {
383758,
},
["Draconic Treatise on Inscription"] = {
383759,
},
["Unleashed Lifeflame"] = {
383761,
},
["Bitter Immunity"] = {
383762,
},
["Stay a While - Player (Reverse Cast) [DNT]"] = {
383763,
},
["Darkmoon Deck Box: Rime"] = {
383767,
},
["Bear Eat Corpse - Blood Spatter (DNT)"] = {
383769,
},
["Darkmoon Deck Box: Dance"] = {
383770,
},
["S.E.L.F.I.E."] = {
383771,
},
["Darkmoon Deck Box: Watcher"] = {
383772,
},
["Algeth'ar Puzzle Box Trigger"] = {
383777,
},
["[DNT] Dispel Rowdy in small radius"] = {
383778,
},
["Pet Slyvern Kit"] = {
383779,
},
["Algeth'ar Puzzle"] = {
383781,
},
["[DNT] Focusing"] = {
383784,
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
["Refine Serevite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383792,
},
["Refine Draconium |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383793,
},
["Command Taivan"] = {
383794,
},
["Refine Draconium |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383795,
},
["Refine Khaz'gorite |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
383796,
},
["Refine Khaz'gorite |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
383797,
},
["Emerald Coach's Whistle"] = {
383798,
398396,
},
["Time To Shine!"] = {
383799,
},
["Star Coach!"] = {
383803,
},
["Blazebound Barrier"] = {
383804,
1308636,
},
["Blazebound"] = {
383805,
},
["[DNT] Kill Credit - Crowd Healed"] = {
383806,
},
["Channel: Tinker Titan Orb Seated [DNT]"] = {
383807,
},
["[DNT] Rift Channel"] = {
383808,
},
["Create Conversation - Peppers [DNT]"] = {
383809,
},
["Ruby Whelp Shell"] = {
383812,
389843,
},
["Sleepy Ruby Warmth"] = {
383813,
},
["Lobbing Fire Nova"] = {
383814,
390234,
},
["Dreamscape Prism"] = {
383815,
},
["Dreamwalking"] = {
383816,
414271,
},
["Bushwhacker's Compass"] = {
383817,
},
["The Path to Survival??"] = {
383818,
},
["[DNT] Sentry Visuals"] = {
383822,
},
["Rally the Clan"] = {
383823,
383824,
},
["In Fishing Hole: River [DNT]"] = {
383826,
},
["Tier 1 Lootable [DNT]"] = {
383827,
386900,
387087,
387100,
},
["Tier 2 Lootable [DNT]"] = {
383828,
386899,
387088,
387099,
},
["Net Cooldown Aura [DNT]"] = {
383829,
386898,
387089,
387098,
},
["Possess Yanikkutte [DND]"] = {
383830,
},
["Transform: Yanikkutte [DND]"] = {
383831,
},
["Possess Korave [DND]"] = {
383834,
},
["Transform: Korave [DND]"] = {
383835,
},
["Accelerated Reconstruction"] = {
383836,
},
["Ablative Barrier"] = {
383840,
384020,
389726,
},
["Draconic Treatise on Engineering"] = {
383844,
},
["Taivan Cooldown"] = {
383847,
},
["Frenzied Enrage"] = {
383848,
},
["Corrupted Quasar"] = {
383850,
383851,
383983,
},
["Improved Rampage"] = {
383856,
},
["Invigorating Takedown"] = {
383857,
383859,
385472,
},
["Hyperthermia"] = {
383860,
383874,
1242220,
},
["Initial Health"] = {
383861,
},
["Summon Droplet"] = {
383864,
},
["Lava Dart"] = {
383866,
},
["Partially Digested"] = {
383875,
},
["Boundless Judgment"] = {
383876,
383970,
405278,
},
["Vomit Summon"] = {
383878,
},
["Command Taivan to Herd"] = {
383879,
},
["Command Taivan to Confront"] = {
383881,
386972,
},
["Fury of the Sun King"] = {
383883,
},
["Raging Armaments"] = {
383889,
388049,
},
["[DNT] Dragonspawn Holding Paper"] = {
383914,
},
["Furious Ragefeather"] = {
383920,
387800,
389407,
},
["Create Nightborne Wine [DNT]"] = {
383924,
383933,
383938,
383943,
383946,
},
["Bound by Fire and Blaze"] = {
383926,
},
["Pick up"] = {
383927,
},
["Wayfarer's Iron Torch"] = {
383929,
},
["Merithra's Watch to Shady Sanctuary Taxi Down"] = {
383930,
},
["Globe of Jagged Ice"] = {
383931,
388931,
433824,
},
["Earth-Warden's Forge"] = {
383932,
},
["Water's Beating Heart"] = {
383934,
432692,
},
["Shady Sanctuary to Merithra's Watch Up"] = {
383937,
},
["Healing Torchlight"] = {
383939,
},
["Crumbling Power"] = {
383941,
},
["[DNT] Activate All Buildings"] = {
383942,
},
["[DNT] Dragonspawn Painting"] = {
383945,
383973,
},
["Quest End Scene (DNT)"] = {
383947,
},
["Lunedane to Shady Sanctuary Taxi Up"] = {
383948,
},
["Shady Sanctuary to Lunedane Taxi Down"] = {
383949,
},
["Dragon Games Equipment"] = {
383950,
386692,
386708,
386709,
386711,
386712,
386713,
},
["Reactive Spark"] = {
383952,
383955,
},
["Harrowing Howl"] = {
383953,
385479,
385636,
},
["Private conversation"] = {
383961,
383962,
383963,
},
["[DNT] Conversation: Brawl"] = {
383964,
},
["Slow Burn"] = {
383967,
393036,
393037,
},
["Hailbombs"] = {
383972,
383982,
384022,
384024,
396042,
},
["Summon Rising Tempest"] = {
383975,
1264338,
},
["Hoof Punch"] = {
383976,
},
["Arcane Tempo"] = {
383980,
383997,
},
["Calamitous Lightning"] = {
383981,
},
["Summon Elusive Elder Drake"] = {
383987,
},
["Summon Elusive Elder Frigidpelt"] = {
383988,
},
["Quest Launch Restriction Aura"] = {
383990,
},
["Summon Projection of Tyr"] = {
383998,
},
["[DNT] Sandy Death"] = {
383999,
384000,
},
["Dwarven Barrage"] = {
384003,
384004,
},
["Summon Peppers [DNT]"] = {
384008,
},
["Raw Zandali Chilis"] = {
384009,
390482,
},
["Dracthyr Wings Close R ONLY Seated [DNT]"] = {
384010,
},
["Create Charred Peppers [DNT]"] = {
384011,
},
["Restock Fish"] = {
384012,
386887,
},
["Race Opponent Scene"] = {
384013,
},
["Static Surge"] = {
384014,
384015,
384016,
384021,
},
["Channel: Tinker Titan Orb [DNT]"] = {
384023,
},
["Wildfeather's Water Splash"] = {
384025,
},
["Expel Shards"] = {
384026,
384031,
384032,
},
["Firefall"] = {
384033,
384035,
384038,
406689,
},
["Fish Missile"] = {
384034,
},
["Force Cast Fish Missile"] = {
384040,
},
["Strategist"] = {
384041,
},
["Supercollide-O-Tron"] = {
384044,
384061,
384735,
385021,
454749,
},
["Core Fragmentation"] = {
384048,
384054,
384096,
384251,
},
["Outrageous"] = {
384049,
},
["Price of Power"] = {
384050,
},
["[DNT] Kill Credit: Get Raw Peppers"] = {
384055,
},
["Zandalari Male Hold Peppers [DNT]"] = {
384059,
},
["Illuminated Thoughts"] = {
384060,
},
["Raptor's Quickness"] = {
384062,
384084,
385469,
},
["Enduring Alacrity"] = {
384063,
},
["Crushing Quartz"] = {
384065,
},
["Focused Vigor"] = {
384067,
},
["Impenetrable Wall"] = {
384072,
},
["Summon Pet Wind Eagle - Stablemaster"] = {
384075,
},
["[DNT] Firestorm"] = {
384078,
},
["Crystal Smash"] = {
384079,
450037,
1251532,
},
["Plane Displacer"] = {
384081,
454748,
},
["Titanic Throw"] = {
384090,
},
["Charge Target Creature"] = {
384093,
},
["Translocation Book Cosmetic"] = {
384094,
},
["Alarm-O-Turret"] = {
384098,
384119,
384122,
454747,
},
["Berserker Shout"] = {
384100,
384102,
},
["Arcane Barrier Disrupted"] = {
384101,
},
["[DNT] Reset Counter"] = {
384103,
},
["[DNT] Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
384105,
},
["Shield Energy"] = {
384108,
},
["Wrecking Throw"] = {
384110,
394354,
},
["The Cartographer's Calipers"] = {
384112,
},
["Stormslash"] = {
384113,
384117,
},
["Precision Blast"] = {
384114,
},
["Vestigial Murmur"] = {
384116,
},
["[DNT] Attack"] = {
384123,
384188,
384189,
429624,
1253695,
1253701,
1266152,
1266155,
1266156,
1266164,
1266189,
1287921,
},
["Armored to the Teeth"] = {
384124,
},
["Precision Restoration"] = {
384126,
},
["[DNT] Detect Scorchling"] = {
384127,
},
["Eldritch Burst"] = {
384128,
},
["Avian Alacrity"] = {
384130,
},
["Overwhelming Energy"] = {
384132,
384625,
},
["[DNT] Timeline: Primalist RP"] = {
384133,
},
["Interact  (Summon Trained Magamammoth )"] = {
384137,
392830,
392831,
392834,
},
["[DNT] Despawn Clones - 1"] = {
384142,
},
["Overflowing Maelstrom"] = {
384143,
384669,
410681,
},
["Focused Maelstrom"] = {
384146,
},
["Phase Blocker For Walk Back to Original Position [DNT]"] = {
384147,
},
["Raging Maelstrom"] = {
384149,
},
["Shikaar Mentorship: Haste"] = {
384156,
},
["Strike Twice"] = {
384157,
384177,
},
["Mote of Combustion"] = {
384158,
384161,
},
["Shikaar Mentorship: Critical Strike"] = {
384159,
},
["Executioner's Will"] = {
384162,
384173,
406937,
406940,
},
["Breath of the Plains"] = {
384163,
},
["Create Conversation - Spawn Crabs [DNT]"] = {
384164,
},
["Favor of the Plains"] = {
384165,
},
["Scene Transition (DNT)"] = {
384167,
},
["Shikaar Mentorship: Versatility"] = {
384168,
},
["Shikaar Mentorship: Mastery"] = {
384169,
},
["[DNT]Refti Run Away"] = {
384170,
},
["Create Item: Vapors"] = {
384171,
},
["Earthen Fury"] = {
384172,
387864,
388292,
},
["Master of Flame"] = {
384174,
1217750,
},
["Holding Cooked Meat [DNT]"] = {
384175,
},
["[DNT] Channel Arcane Beam"] = {
384180,
384439,
389643,
},
["Peppers Name Override [DNT]"] = {
384181,
},
["Purifying Breeze"] = {
384182,
384281,
384282,
384285,
385440,
},
["Warding Winds"] = {
384183,
387081,
},
["Quickening Gale"] = {
384184,
387080,
},
["[DNT] Channel Staff"] = {
384190,
},
["Shikaari Huntress' Arrowhead"] = {
384191,
},
["Vantus Rune: Eranog"] = {
384192,
384195,
384200,
384201,
384202,
384203,
},
["Shikaari Huntress' Skill"] = {
384193,
},
["Cinderbolt"] = {
384194,
384197,
1305860,
},
["Channel: Read Floating Book (Dragon) (BronzeFX) [DNT]"] = {
384196,
409191,
},
["Ping Dracthyr (DNT)"] = {
384204,
},
["Vantus Rune: Terros"] = {
384205,
384206,
384207,
384208,
384209,
384210,
},
["Vantus Rune: The Primal Council"] = {
384211,
384212,
384213,
384215,
384216,
},
["Vantus Rune: Amirdrassil"] = {
384214,
425358,
},
["Vantus Rune: Sennarth, The Cold Breath"] = {
384217,
384218,
384219,
384220,
384221,
384222,
},
["Vantus Rune: Dathea, Ascended"] = {
384224,
384225,
384226,
384227,
384228,
384229,
},
["Vantus Rune: Broodkeeper Diurna"] = {
384230,
384231,
384232,
384233,
384234,
384235,
},
["Vantus Rune: Kurog Grimtotem"] = {
384236,
384237,
384238,
384239,
384240,
384241,
},
["Vantus Rune: Raszageth"] = {
384242,
384243,
384244,
384245,
384246,
384247,
},
["Magma Toss"] = {
384250,
384253,
},
["10.0 Sound Effect Aura 1 - Strangle - Vehicle Test"] = {
384254,
},
["Changing Talents"] = {
384255,
},
["Magma Pot"] = {
384256,
},
["Grab Core Fragment"] = {
384259,
},
["Apply Boost Button"] = {
384263,
},
["Grounded Circuitry"] = {
384266,
395598,
395599,
395600,
},
["Emerald Grief"] = {
384270,
},
["Teleport back to statue"] = {
384274,
400326,
},
["[DNT] Cancel Emerald Grief"] = {
384275,
},
["Cascading Power"] = {
384276,
},
["Core Fragment"] = {
384278,
},
["Invigorating Powder"] = {
384280,
},
["[DNT] Dead - Resurrect Aura"] = {
384283,
434445,
},
["[DNT] Arcane Stack Aura"] = {
384288,
},
["Smorf's Ambush"] = {
384290,
},
["Alpha Storm Blast"] = {
384291,
},
["Siki's Ambush"] = {
384294,
},
["Lightning-Tipped Strike"] = {
384296,
},
["Deliver Supplies"] = {
384297,
384328,
384402,
},
["Zen Charge"] = {
384299,
384301,
384387,
384429,
384504,
384570,
},
["Barf's Ambush"] = {
384302,
384325,
386168,
},
["Mini Pet Heart [DNT]"] = {
384303,
},
["Black Fireflight"] = {
384310,
384313,
},
["Bronze Fireflight"] = {
384311,
384314,
},
["[DNT] Rejuvenation"] = {
384322,
},
["Roll Snail"] = {
384323,
384407,
},
["Projection Activates (Cosmetic)"] = {
384324,
385785,
},
["[DNT]Water Elemental Channel Titan Temple"] = {
384326,
},
["Final Surge"] = {
384329,
384332,
384333,
},
["Fish out of Water Instakill"] = {
384330,
},
["Smoky poof - area vfx [DNT]"] = {
384334,
},
["No NPC Damage Below Override Points% - Test (ERR)"] = {
384335,
},
["Tinker Safety Fuses"] = {
384338,
},
["OnLunkerr Handler (Harpooned Cosmetic!)"] = {
384339,
},
["Witness Rellen [DNT]"] = {
384342,
384563,
384589,
},
["[DNT]Water  Elementals Throwing Things"] = {
384344,
},
["[DNT] Cauldron Vis"] = {
384345,
},
["Elemental Weapons"] = {
384355,
408390,
},
["Swirling Maelstrom"] = {
384359,
},
["Bloodsurge"] = {
384361,
384362,
1254826,
},
["[DNT] Time-Crazed"] = {
384381,
},
["Aw, Rats!"] = {
384383,
},
["Miniature Mistake"] = {
384384,
},
["Icy Swipe"] = {
384385,
},
["Aura Required [DNT]"] = {
384386,
392824,
446633,
},
["Witness Rellen"] = {
384389,
384564,
384588,
},
["Arclight Energy Surge"] = {
384393,
},
["Dislodge Battery"] = {
384394,
384399,
},
["Cancel - Aura Required [DNT]"] = {
384395,
},
["[DNT] Crafting a card"] = {
384398,
},
["Volatile Ingredients"] = {
384401,
},
["Primal Maelstrom"] = {
384405,
},
["Attack2H>CombatWound [DNT]"] = {
384408,
},
["Sparring Aura: Attack2H/1H/Wound/Dodge"] = {
384409,
},
["Eat Cooked Meat [DNT]"] = {
384410,
384432,
1217200,
},
["Static Accumulation"] = {
384411,
384437,
},
["Kill Credit: Energy Captured"] = {
384413,
},
["Capturing Energy"] = {
384414,
398044,
},
["[DNT] Dismount"] = {
384417,
400324,
434864,
},
["Create Item: Energized Bottle"] = {
384420,
},
["Smell Like Meat"] = {
384425,
},
["[UNUSED] Blaze of Glory"] = {
384431,
384433,
},
["Whirlwind Wine"] = {
384435,
},
["Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
384436,
},
["[DNT] Cauldron Vis - Cleansed"] = {
384440,
},
["Thorim's Invocation"] = {
384444,
1219461,
},
["Witch Doctor's Ancestry"] = {
384447,
},
["Burning - Periodic Damage [DNT]"] = {
384453,
},
["Standing + Fishing"] = {
384458,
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
["Molten Bristles"] = {
384471,
392218,
},
["Empowering Bubble"] = {
384475,
},
["Barrier Reinforcement"] = {
384478,
},
["Reliving the Tale of Tapionnuq"] = {
384480,
},
["[DNT] Periodic WS Check"] = {
384482,
386917,
388030,
},
["Majordomo Selistra"] = {
384483,
},
["Cosmetic Spear Stack"] = {
384484,
384488,
},
["Gumshoes"] = {
384485,
},
["Spring-Loaded Capacitor Casing"] = {
384489,
384491,
},
["Clash of Khans"] = {
384497,
},
["Twirl"] = {
384499,
384507,
},
["Just JumpCharged"] = {
384500,
1263603,
},
["[DNT] Ghost Disappear"] = {
384502,
},
["[DNT] Ping Celormu 4"] = {
384505,
418285,
},
["[DNT] Ballista Checked"] = {
384506,
},
["Gold Cloud"] = {
384509,
},
["Primal Flame"] = {
384511,
384514,
384523,
397114,
},
["Hold Bucket [DNT]"] = {
384513,
},
["Quest Accept: Cover [DNT]"] = {
384517,
437058,
},
["[DNT] Backup Teleport Item"] = {
384521,
443279,
},
["Blessing of Ohn'ara"] = {
384522,
},
["Titanic Fist"] = {
384524,
},
["Explain Yourself"] = {
384525,
384526,
384527,
},
["Watcher's Blessing"] = {
384532,
384560,
},
["Cuddle"] = {
384533,
397575,
},
["Feed Kilpi"] = {
384538,
},
["Taivan's Trumpet"] = {
384539,
},
["Carry Pool Pony"] = {
384540,
},
["Summon Kilpi"] = {
384541,
},
["[DNT] Become Teera"] = {
384542,
},
["Cozy Fur"] = {
384543,
},
["Goat Headbutt Knockback"] = {
384545,
},
["Force Cast Goat Headbutt"] = {
384546,
},
["Have Some Seafood for Kilpi"] = {
384549,
},
["[DNT] Maintain Summon Teera Vehicle"] = {
384551,
},
["[DNT]Cancel Sack Carrying Aura"] = {
384556,
},
["Create Dragonriding Traits Loadout"] = {
384557,
},
["[DND] Banner Planted Credit"] = {
384559,
},
["Feed Self"] = {
384561,
},
["[DNT] Forge Inspection"] = {
384562,
},
["Drakebreaker's Versatility"] = {
384565,
},
["[DNT]Sit Ground and Cheer"] = {
384567,
},
["Territorial Roar"] = {
384571,
},
["[DNT]Cancel Bottle Drinking Aura"] = {
384572,
},
["Channel: Look Through Spyglass (Undead Female) [DNT]"] = {
384573,
},
["Summon Sea Monster"] = {
384574,
},
["Periodic Damage - Generic [DNT]"] = {
384576,
},
["[DNT] Near the Dim Forge"] = {
384578,
},
["Deathly Gusts"] = {
384580,
384584,
384650,
384654,
},
["Dummy ping [DNT]"] = {
384582,
384593,
386358,
401259,
},
["Unbreakable Resolve"] = {
384583,
384986,
},
["Greet Kilpi [DND]"] = {
384586,
},
["Djaradin Hammer"] = {
384587,
},
["[DND] Summon Planted Banner"] = {
384592,
},
["Blood of the Khanguard"] = {
384594,
384598,
384605,
},
["Anti-Magic Bomb"] = {
384595,
384596,
384601,
},
["Ready [DNT]"] = {
384600,
},
["[DNT]Earth Elemental Channel Titan Temple"] = {
384602,
},
["Channel: Carry Explorers Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
384603,
},
["Carrying Snail"] = {
384606,
},
["Tier 1 Rank Testing (DNT)"] = {
384609,
},
["Conversation: Wrathion Getting Ready [DNT]"] = {
384610,
},
["Prodigious Savant"] = {
384612,
},
["Ornate Dragon Statue"] = {
384614,
384618,
},
["Temporal Backfire"] = {
384617,
},
["Channel: Water Spout and Earth Spikes [DNT]"] = {
384619,
},
["Quack Attack"] = {
384621,
},
["Lightning Squall"] = {
384622,
384626,
384634,
384642,
384647,
},
["Forgestomp"] = {
384623,
},
["Petting the whelpling"] = {
384627,
},
["Alpha's Command"] = {
384629,
},
["Consume Pods"] = {
384636,
},
["Trampling Hooves Speed Zone"] = {
384639,
},
["Kyrakka's Searing Embers"] = {
384649,
},
["Supernatural"] = {
384658,
},
["Decay Mist"] = {
384659,
},
["Crippling Force"] = {
384660,
384677,
},
["Granyth's Enduring Scale"] = {
384661,
433000,
434064,
434270,
},
["Forgewrought Fury"] = {
384662,
384663,
},
["Berserk: Frenzy"] = {
384668,
},
["[DNT] Cosmetic - Sleep Zzz"] = {
384670,
1236801,
1236823,
},
["Berserk: Jungle Stalker"] = {
384671,
},
["Spreading Rot"] = {
384672,
384673,
},
["Belongings Acquired [DNT]"] = {
384676,
},
["Totem Acquired [DNT]"] = {
384681,
},
["Draconium Deposit"] = {
384688,
},
["Molten Draconium Deposit"] = {
384690,
},
["Serevite Deposit"] = {
384692,
},
["Rich Draconium Deposit"] = {
384693,
},
["Blacksmithing Specialization Learned"] = {
384695,
},
["Crystalline Roar"] = {
384696,
384697,
384699,
},
["Alchemy Specialization Learned"] = {
384700,
},
["Enchanting Specialization Learned"] = {
384701,
},
["Engineering Specialization Learned"] = {
384702,
},
["Herbalism Specialization Learned"] = {
384703,
},
["Jewelcrafting Specialization Learned"] = {
384705,
},
["Skinning Specialization Learned"] = {
384708,
},
["Tailoring Specialization Learned"] = {
384709,
},
["Illusory Spell Shield"] = {
384710,
},
["Illusory Spell Scroll: Magma Missile"] = {
384711,
},
["[DNT] Check Summon Artisan's Courier"] = {
384712,
},
["[DNT] Summon Lava Snail"] = {
384714,
440027,
},
["Covered in Feathers"] = {
384715,
384920,
386950,
399338,
399340,
399341,
},
["[DNT] Summon Magma Pot"] = {
384718,
},
["[DNT] Summon Hammer"] = {
384719,
},
["[DNT] Alchemy Spec Point Mentor"] = {
384722,
},
["Storm Add Summon"] = {
384727,
384729,
},
["Uncommon, Rename Me"] = {
384731,
},
["Common, Rename Me"] = {
384732,
},
["Epic, Rename Me"] = {
384733,
},
["Smoky poof - Self [DNT]"] = {
384734,
},
["[DNT] Ping Boss"] = {
384737,
412759,
},
["Forceful Wind"] = {
384744,
},
["Forward Thrusters"] = {
384745,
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
["Summon Thunder Caller"] = {
384757,
},
["[DNT] Mirror Image"] = {
384762,
427424,
1217313,
},
["Mirrored"] = {
384763,
384807,
},
["Quack"] = {
384766,
384767,
},
["Carry Discarded Toy"] = {
384769,
},
["Drop Discarded Toy"] = {
384770,
},
["Wild Arcana Summon (DNT)"] = {
384771,
384772,
},
["On Death - Proc Wild Magic"] = {
384774,
},
["Cauldron Researcher"] = {
384785,
384786,
384788,
},
["Gathering Darkmoon Cards"] = {
384787,
},
["Razor Fragments"] = {
384790,
385638,
388998,
},
["Salvo"] = {
384791,
388909,
400456,
},
["Death - instant - self [DNT]"] = {
384793,
},
["Surprise Silkworm"] = {
384794,
},
["[DND] Summon Enchanted Debris"] = {
384795,
},
["Hunter's Avoidance"] = {
384799,
},
["Repairing Drum"] = {
384800,
384814,
},
["Resonant Key"] = {
384802,
},
["[DNT] Ping Soldier to Attack"] = {
384805,
},
["Push Alchemy Treasure"] = {
384806,
},
["Guardian Wind"] = {
384808,
385753,
},
["Seal of Charity"] = {
384810,
384815,
},
["[DNT] Humming Crystal 01"] = {
384811,
},
["[DNT] Humming Crystal 02"] = {
384812,
},
["[DNT] Humming Crystal 03"] = {
384813,
},
["Play With Food"] = {
384816,
},
["Get Played With"] = {
384817,
},
["Making Connections"] = {
384818,
},
["Slime Chest [DNT]"] = {
384819,
},
["Darkmoon Card Credit"] = {
384822,
},
["Skyrider's Compassion"] = {
384824,
388376,
},
["Throw Catnip"] = {
384825,
},
["[DND] Summon Faintly Enchanted Remains"] = {
384826,
},
["Call Hyenas"] = {
384827,
384929,
385435,
394536,
394540,
},
["[DND] Crystal Visual"] = {
384833,
},
["Cosmetic Flavor[DNT]"] = {
384835,
1234759,
},
["[DNT] Aura - Rocket Base"] = {
384836,
},
["Summon Expanded Cub"] = {
384843,
},
["Spawn Chest [DNT]"] = {
384844,
384846,
390291,
397073,
397074,
401404,
},
["[DNT]Slimed Cub Effect"] = {
384845,
},
["Bottomless Reliquary Satchel"] = {
384849,
},
["Fish Slap!"] = {
384853,
384854,
},
["Dusting Off"] = {
384855,
},
["[DND] Enchanted"] = {
384856,
},
["[DNT] Curious Glyph. Remove Item and Cancel Aura (MJS)"] = {
384857,
},
["Orb Barrage"] = {
384858,
384859,
384860,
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
["Stormsurge Totem"] = {
384881,
384888,
386427,
},
["Stormsurge Lightning"] = {
384882,
384883,
},
["Overcharged Tesla Coil Active [DND]"] = {
384884,
},
["Cutting Power Wire"] = {
384885,
384886,
384887,
},
["Place Totem"] = {
384889,
400932,
408697,
},
["I.O.U."] = {
384890,
},
["Convincingly Realistic Jumper Cables"] = {
384893,
384895,
384902,
384903,
447366,
},
["Gallop Shot"] = {
384896,
384898,
384900,
},
["Seal of Mercy"] = {
384897,
384906,
},
["Bone Bolt Volley"] = {
384899,
},
["Create Book [DNT]"] = {
384912,
404486,
},
["Recompense"] = {
384914,
384965,
385093,
395081,
397191,
},
["Nesingwary Conversation Trigger [DNT]"] = {
384915,
},
["Choking I"] = {
384923,
},
["Choking II"] = {
384925,
},
["Summon Dragon Blue"] = {
384927,
},
["Fyrakk Imprisoned"] = {
384928,
},
["[DND] Banner Target"] = {
384932,
},
["Cancel Choking I"] = {
384934,
},
["Summon Fallstrider, Reset SELF"] = {
384937,
},
["Countered"] = {
384938,
391956,
},
["Cancel Choking II"] = {
384939,
},
["Flourishing Fortune"] = {
384948,
},
["Serene Fortune"] = {
384949,
},
["Slime Spawn Aura (Dummy)"] = {
384950,
},
["Slime Spawn Aura Remove Stack (Dummy)"] = {
384951,
},
["Dragon Taxi to Throne"] = {
384954,
392402,
},
["Summon Dragon Green"] = {
384955,
},
["[DNT] Crates Visual"] = {
384956,
},
["Miasmic Seed"] = {
384957,
384962,
395247,
395249,
},
["[DNT] Attach Rope to Hornswog"] = {
384959,
},
["Guardian Vorquin"] = {
384963,
},
["Ruffle Feathers"] = {
384967,
},
["Ruffle Feathers Knockback"] = {
384968,
},
["Thunderous Words"] = {
384969,
},
["Scented Meat"] = {
384970,
},
["[DNT] Trigger Ruriq to Despawn"] = {
384983,
},
["Conversation Cleanup [DNT]"] = {
384985,
},
["Bearing a Banner"] = {
384988,
388150,
388179,
388191,
},
["Summon Dragon Bronze"] = {
384990,
},
["Harrowing Gaze"] = {
384993,
},
["Good Soup"] = {
384998,
},
["Infused With Frost"] = {
385001,
},
["Resolve Tested"] = {
385002,
},
["Infused With Earth"] = {
385004,
},
["Filling Vial"] = {
385010,
},
["Accelerated Healing"] = {
385015,
},
["Near Garden Water [DNT]"] = {
385018,
},
["Foul Bite"] = {
385023,
385024,
},
["Mechanical Speed"] = {
385030,
},
["Wind Shot"] = {
385031,
},
["Reset Cooldowns"] = {
385034,
},
["Azure Empowerment"] = {
385035,
},
["Aura Barrier (DNT)"] = {
385040,
},
["Infused With Decay"] = {
385048,
},
["Infused with Titan Energies"] = {
385049,
},
["Cosmetic [DNT]"] = {
385050,
418267,
472254,
472256,
1215839,
1239429,
},
["Permanent Feign Death (Cosmetic Only, Sleep Anim) [DNT]"] = {
385057,
},
["Odyn's Fury Off-Hand"] = {
385061,
},
["Burning Ambition"] = {
385063,
},
["Lightning Devastation"] = {
385064,
385065,
387623,
388115,
391940,
},
["Frost to Earth Jump Charge"] = {
385066,
},
["Earth to Frost Jump Charge"] = {
385067,
},
["Tending the whelping"] = {
385070,
},
["Camp-Schooled"] = {
385071,
},
["Summon Environmental Emulator"] = {
385085,
},
["Maintain Peaceful Day"] = {
385087,
},
["Battleforged"] = {
385088,
},
["Arcane Picture Mode"] = {
385089,
},
["Peaceful Day"] = {
385091,
452656,
},
["Summon Tuskarr Totem - Sound Only"] = {
385094,
397396,
},
["Arcane S.E.L.F.I.E"] = {
385095,
},
["Windburst Orb"] = {
385096,
},
["Thunderous Aftershocks"] = {
385099,
},
["[DNT] Lava Beam"] = {
385101,
396755,
},
["Snoozing"] = {
385103,
},
["Kick Machine"] = {
385105,
},
["Summon Dragon Black"] = {
385107,
},
["Draining Seed"] = {
385108,
},
["Quaking Spire"] = {
385109,
385124,
385158,
395242,
},
["Eagle Carrying Duckling [DNT]"] = {
385110,
},
["Maintain Felstorm"] = {
385112,
},
["Summon Toluiqi"] = {
385113,
385114,
},
["Majestic Armored Vorquin"] = {
385115,
},
["Silky Surprise"] = {
385116,
},
["[DNT] Ping Image"] = {
385117,
},
["[DNT] Proc Combat Ping Image"] = {
385118,
},
["Mirrored Image"] = {
385119,
},
["Arcane Air"] = {
385121,
},
["Calm Cyclone"] = {
385123,
},
["Maintain Calm Cyclone"] = {
385128,
},
["Seal of Order"] = {
385129,
},
["Armored Vorquin Leystrider"] = {
385131,
},
["Arcane Air Area Trigger (DNT)"] = {
385132,
},
["Swift Armored Vorquin"] = {
385134,
},
["Maintain Icecrown"] = {
385136,
},
["Shale Breath"] = {
385137,
},
["Ancient Dragonweave Loom"] = {
385139,
385150,
},
["Quaking Spires"] = {
385147,
},
["Burning Skies"] = {
385151,
427417,
427419,
427420,
427421,
},
["Maintain Burning Skies"] = {
385152,
},
["Crackling Vortex"] = {
385153,
385159,
385267,
},
["Maintain Twisting Nether"] = {
385162,
},
["Seal of the Crusader [NYI]"] = {
385165,
},
["Everlasting Frost"] = {
385167,
},
["[DNT] Summon Warden"] = {
385175,
},
["Ancient Dragonweave Loom Credit"] = {
385180,
},
["Overpowering Croak"] = {
385181,
385187,
},
["The Vault of the Incarnates"] = {
385182,
},
["Holding Tea Set"] = {
385184,
1232522,
},
["Stink Breath"] = {
385186,
388060,
},
["Call for Fire"] = {
385191,
},
["Stonescales"] = {
385192,
},
["Withering Rot Nova"] = {
385194,
},
["Snowball Knockback"] = {
385195,
},
["Not Yet Implemented"] = {
385196,
},
["Boomthyr Rocket Material List"] = {
385201,
},
["Whisper of the Deep"] = {
385210,
385220,
385221,
385301,
385673,
},
["Whisper of Fate"] = {
385213,
385219,
385222,
385358,
385664,
},
["Whisper of Chaos"] = {
385214,
385218,
385223,
385663,
},
["Whisper of Rage"] = {
385216,
385217,
385658,
},
["[DNT] Trigger Lava Beam"] = {
385224,
385287,
385288,
},
["Touch of Rage"] = {
385225,
385370,
},
["Lava Spray [DNT]"] = {
385226,
},
["[DNT] Rising Tempest Spawn"] = {
385227,
},
["[DNT] Kill Credit: Brawl Complete"] = {
385230,
},
["[DNT] Kill Credit (Flowery 2)"] = {
385231,
},
["On Death Effect (Cosmetic)"] = {
385232,
},
["[DNT] Always Sheathed"] = {
385235,
},
["[DNT] Respawn Geode"] = {
385236,
},
["Rushing Winds Initial Push"] = {
385237,
},
["Taxi Node: Obsidian Citadel"] = {
385238,
},
["placeholder"] = {
385240,
},
["[DNT] Summon Wraith"] = {
385241,
},
["[DNT] Teleport FROM Seat of the Aspects"] = {
385242,
},
["Holding Tablet"] = {
385244,
406947,
},
["Crackling Vortex Fixate"] = {
385245,
},
["[DNT] Despawn Geode"] = {
385259,
},
["Bestowed Ohuna Spotter"] = {
385260,
},
["Duskwing Ohuna"] = {
385262,
},
["Charged Assault"] = {
385263,
385264,
},
["Zenet Hatchling"] = {
385266,
},
["[DNT] Lava Beam Counter"] = {
385268,
385278,
385279,
},
["Air Crescendo Stun"] = {
385269,
},
["Fracturing Tremor"] = {
385270,
385280,
385284,
385355,
386680,
},
["[DNT] Respawn Counter"] = {
385271,
},
["[DNT] Kill Credit (Flowery)"] = {
385272,
},
["Rostrum Cipher"] = {
385274,
},
["Hold Ball"] = {
385275,
},
["Carrying Explosive Barrel"] = {
385289,
},
["Unstable Burst"] = {
385290,
385291,
385294,
458040,
},
["Magical Snow Sled"] = {
385297,
385298,
},
["Item Purchase Credit [DNT]"] = {
385299,
},
["Teeth Trap"] = {
385302,
385303,
},
["Recraft Equipment"] = {
385304,
389190,
389191,
389192,
389193,
389194,
389195,
389196,
425136,
425137,
425138,
425139,
425140,
425142,
425143,
434019,
471040,
471041,
471042,
471043,
471044,
471045,
471046,
471047,
},
["Create Fabric Scrap Conversation 2 [DNT]"] = {
385306,
},
["Create Fabric Scrap Conversation 3 [DNT]"] = {
385307,
},
["Violent Surge"] = {
385329,
},
["Detonating Crystal Near Death Cosmetic"] = {
385332,
},
["Pitch Dragonscale Expedition's Expedition Tent"] = {
385333,
},
["Stealth Trigger (DNT)"] = {
385334,
},
["Arcane Stealth"] = {
385335,
},
["Room for Dessert"] = {
385336,
},
["Conjure Dessert"] = {
385337,
},
["Arcane Fear"] = {
385341,
},
["Arcane Stomp"] = {
385344,
},
["[DNT] Hearthstone Bind Reporting"] = {
385345,
},
["Healing Dart"] = {
385350,
385375,
},
["Crystal Titan Ping"] = {
385357,
},
["Rotting Sickness"] = {
385361,
},
["Descend to the Source"] = {
385362,
},
["Make Gem [DNT]"] = {
385364,
385381,
},
["Warpcaster's Portal"] = {
385365,
385366,
385367,
},
["Quickened"] = {
385368,
},
["Blessing Override"] = {
385369,
},
["Arcane Appearance"] = {
385371,
385372,
405367,
405368,
},
["[DNT] Disappear"] = {
385374,
},
["Sendrax Smash [DNT]"] = {
385376,
},
["Projection Visual (Cosmetic)"] = {
385378,
},
["Arcane Stasis"] = {
385379,
388852,
393315,
393321,
393441,
393442,
393446,
393448,
403586,
460162,
1244365,
1251164,
},
["Time Skip"] = {
385384,
404977,
409464,
},
["Knockback Small [DNT]"] = {
385385,
},
["Tailstrike"] = {
385386,
385905,
},
["Summon Scout Tomul"] = {
385388,
},
["Leg Strike"] = {
385390,
},
["Temporal Hiccups"] = {
385397,
},
["[DNT] Chance to Hiccup"] = {
385398,
},
["Unleashed Destruction"] = {
385399,
388804,
},
["Summon Khansguard 1"] = {
385400,
},
["Arclight Vital Correctors"] = {
385403,
385404,
393795,
},
["Earthnertia"] = {
385407,
},
["Ouch, ouch, ouch!"] = {
385409,
},
["Afterimage"] = {
385414,
391309,
400745,
431875,
},
["Aspiration of Divinity"] = {
385416,
385417,
},
["[DNT] Alter Time Poof Visual"] = {
385418,
},
["Construct Defense Orb"] = {
385419,
},
["Breaker's Frenzy"] = {
385420,
385699,
},
["Seal of Alacrity"] = {
385425,
},
["Obduracy"] = {
385427,
},
["[DNT] Defense Orb Creation"] = {
385428,
},
["Arcane Health"] = {
385429,
},
["Arcane Golem Attack"] = {
385431,
},
["Toxic Effluvia"] = {
385442,
385451,
},
["Arcane Luck"] = {
385444,
},
["You are a Blacksmith!"] = {
385448,
385454,
},
["Seal of Might"] = {
385450,
},
["You are an Alchemist!"] = {
385452,
385453,
},
["You are an Enchanter!"] = {
385455,
385458,
},
["Exploding Map"] = {
385456,
385651,
385697,
385698,
},
["Sword Rested on Shoulder [DNT]"] = {
385457,
},
["You are an Engineer!"] = {
385459,
385592,
},
["You are an Herbalist!"] = {
385460,
385599,
},
["Storm Punch [DNT]"] = {
385461,
},
["You are a Scribe!"] = {
385465,
385596,
},
["Ping Warpcaster Delandra"] = {
385466,
},
["Summon Mana Wyrm"] = {
385467,
},
["Entering Hopper"] = {
385468,
},
["[DNT] Maintain Summons - Murloc Hopper"] = {
385470,
},
["Summon Warpcaster Delandra"] = {
385471,
},
["Revel in Madness"] = {
385473,
},
["Quest Cleanup"] = {
385474,
386068,
396705,
431759,
},
["Seeing Reason..."] = {
385477,
},
["Shady Sanctuary to Lunedane Taxi Down [PERSONAL]"] = {
385480,
},
["Rest on Weapon"] = {
385485,
},
["[DNT] Summon - Murloc Hopper"] = {
385487,
},
["[DNT] Quest Complete: Send Event"] = {
385488,
},
["The Raging Tempest"] = {
385490,
386916,
},
["Throw Conjured Dragon Whelpcake"] = {
385491,
},
["Cobalt Catch Up"] = {
385494,
},
["Summon Storm Bombarder"] = {
385495,
},
["Tyr's Shield (Area Trigger)"] = {
385496,
},
["Drink Potion [DNT]"] = {
385497,
1251318,
1252032,
1304122,
},
["Tyr's Shield (Visual)"] = {
385498,
},
["[DNT] Position Script"] = {
385499,
},
["Create Map: Ohn'ahran Plains"] = {
385500,
},
["[DNT] Timeline: Balakar Mystic"] = {
385502,
},
["Awaken Crag"] = {
385506,
385516,
386059,
386794,
},
["Breath of Neltharion"] = {
385519,
385520,
},
["[DNT] Maruuk War Stomp AI Aura"] = {
385521,
},
["Dracthyr Reaction Ping Orgrimmar [DNT]"] = {
385522,
},
["Dracthyr Reaction Aura Orgrimmar [DNT]"] = {
385523,
},
["Constricting Miasma"] = {
385527,
},
["Fishing (Nat Pagle Pole + Murloc  Bobber) [DNT]"] = {
385529,
},
["Detonating Crystals"] = {
385530,
},
["Trampling Hooves"] = {
385533,
392908,
},
["Celormu's Help"] = {
385534,
385535,
},
["Flaming Barrage"] = {
385536,
385567,
385568,
448947,
448950,
448957,
448963,
1305865,
1310625,
},
["Tapionnuq Cuddles Kilpi [DND]"] = {
385550,
},
["Channel: Lava Ball (With Pool) (VISUAL HIGHER UP) [DNT]"] = {
385552,
},
["[DNT] Centaur Spirits Ultimate AI Aura"] = {
385554,
},
["Windforce Strikes"] = {
385559,
385560,
},
["Concentrated Lightning"] = {
385561,
385563,
385564,
},
["[DNT] Cancel Centaur Ultimate AI Aura"] = {
385562,
},
["Near Raszageth"] = {
385565,
},
["[DNT] Teera Repelling Wind AI Aura"] = {
385566,
},
["Titanic Prisons"] = {
385570,
},
["Improved Overpower"] = {
385571,
},
["Improved Mortal Strike"] = {
385573,
},
["Tempest Wing"] = {
385574,
388659,
388665,
388876,
471564,
471565,
},
["Ancient Orb"] = {
385578,
385579,
385781,
},
["Illusory Spell Scroll: Chilling Wind"] = {
385584,
},
["Illusory Spell Scroll: Arcane Burst"] = {
385585,
},
["You are a Jewelcrafter!"] = {
385586,
385593,
},
["You are a Leatherworker!"] = {
385587,
385594,
},
["You are a Miner!"] = {
385588,
385595,
},
["You are a Skinner!"] = {
385589,
385597,
},
["You are a Tailor!"] = {
385590,
385598,
},
["Fire Signal Flare"] = {
385602,
},
["Professional Apprentice"] = {
385614,
},
["Illusory Spell Scroll: Whirling Breeze"] = {
385615,
},
["20% Health"] = {
385617,
419973,
},
["Summon Primalists"] = {
385618,
385630,
},
["Summon Primalist Fighter"] = {
385619,
},
["Summon Primalist Caster"] = {
385620,
},
["[DNT] A Gift for Miguel - Clean Up"] = {
385622,
385623,
},
["Eat a Marmoset [DNT]"] = {
385624,
},
["Auras of the Resolute"] = {
385633,
},
["PvP Flare Gun (DNT)"] = {
385637,
385642,
385647,
385653,
},
["Auras of Swift Vengeance"] = {
385639,
},
["Enemy Projection Visual (Cosmetic)"] = {
385640,
},
["[DNT/Unused] Present Jar"] = {
385654,
},
["Dragon Sleeps"] = {
385656,
},
["Shards of Stone"] = {
385657,
388817,
397217,
},
["Threat Ping"] = {
385661,
},
["Ohn'ahra's Grace"] = {
385665,
},
["Rejuvenating Brew"] = {
385693,
},
["[DNT/Unused] Present Dagger"] = {
385694,
},
["Ranger"] = {
385695,
},
["Flow State"] = {
385696,
390148,
1246922,
1249540,
1331597,
},
["Crumbling Elemental [DNT]"] = {
385702,
412170,
},
["[DNT/Unused] Present Watering Can"] = {
385705,
},
["Create Map: Thaldraszus"] = {
385708,
386308,
386311,
},
["Intense Focus"] = {
385709,
},
["Storm Echo"] = {
385714,
},
["[DNT] Ping - Deathwing Dead"] = {
385715,
},
["Knockback Area Trigger Aura"] = {
385717,
},
["Ruthless Marauder"] = {
385718,
470068,
470070,
},
["Stuffed Pockets"] = {
385720,
},
["Conjure Snack"] = {
385721,
},
["Silent Storm"] = {
385722,
385727,
},
["Barricade of Faith"] = {
385724,
385726,
},
["Force Cast Elemental Boss Kill"] = {
385729,
},
["Summon Snack"] = {
385730,
},
["Elemental Boss Kill Aura"] = {
385731,
},
["Swoosh!"] = {
385732,
1257917,
},
["Kill Random Target"] = {
385733,
},
["Steam Bolt"] = {
385734,
391948,
},
["Temperamental Skyclaw"] = {
385738,
},
["Coordinated Kill"] = {
385739,
389879,
},
["Sheep Burst"] = {
385740,
},
["[DNT] Flight Over - Murloc Hopper"] = {
385741,
},
["Hangry"] = {
385743,
1253981,
},
["[DNT] Cancel Summons - Murloc Hopper"] = {
385746,
},
["Always Malfunction (DNT)"] = {
385749,
},
["[DNT] Teleport Check - Murloc Hopper"] = {
385750,
},
["[DNT] Cancel Everything - Murloc Hopper"] = {
385751,
},
["Throw Conjured Boar Candy"] = {
385760,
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
["Furious Dragon Ping Djaradin"] = {
385780,
},
["Flip Table"] = {
385782,
385790,
386206,
386214,
},
["Matted Fur"] = {
385786,
385787,
},
["[DNT] Permanent Feign Death"] = {
385788,
},
["Conjured Treat"] = {
385789,
},
["Scalecracker Bonus Objective [DNT]"] = {
385791,
},
["Summon Centralized Precipitation Emitter"] = {
385792,
},
["Channel: FlySitGround [DNT]"] = {
385801,
},
["Hunting Bow"] = {
385804,
391194,
391213,
391214,
391216,
391994,
},
["Violent Whirlwind"] = {
385805,
388046,
},
["Teleport to Valdrakken"] = {
385808,
408574,
408746,
},
["Summon S.A.V.I.O.R."] = {
385809,
385968,
385969,
},
["Dire Frenzy"] = {
385810,
},
["Aerial Slash"] = {
385812,
},
["Sick and Suffering"] = {
385815,
},
["Illusory Spell Scroll: Love Charm"] = {
385822,
},
["Illusory Spell Scroll: Shadow Orb"] = {
385823,
},
["Decay Burst"] = {
385828,
423687,
423692,
423694,
},
["Override Energy Display"] = {
385829,
},
["Send Event: Summon Mana Wyrm"] = {
385837,
},
["Captain Exposition Flavor [DNT]"] = {
385839,
},
["Arcane Bravery"] = {
385841,
},
["Arcane Equalizer"] = {
385844,
385845,
385846,
385847,
397091,
},
["Release Fish"] = {
385852,
392828,
},
["Air Drop Fish"] = {
385853,
},
["Extra Button [DNT]"] = {
385854,
},
["[DNT] Professions Onboarding Skip"] = {
385855,
},
["[DNT] Personality Quiz Drop Aura"] = {
385858,
},
["Fishbolts"] = {
385859,
385861,
386167,
386339,
386557,
},
["Toxic Puffersplosion"] = {
385862,
},
["Alerted Stormsmith"] = {
385863,
385866,
385873,
},
["Arcane Puffersplosion"] = {
385865,
},
["Murky Bubble"] = {
385867,
},
["Charge of the Azmurlocs"] = {
385869,
385870,
},
["[DNT] Azmurloc Charge Called"] = {
385872,
},
["[DNT] Summon Azmurloc - 3a"] = {
385874,
},
["[DNT] Summon Azmurloc - 3b"] = {
385875,
},
["[DNT] Summon Azmurloc - 3c"] = {
385876,
},
["Fractured Spire"] = {
385879,
},
["Weekly Blocker Aura [DNT]"] = {
385880,
},
["Teachings of the Black Harvest"] = {
385881,
},
["Am Bush"] = {
385882,
},
["Maintenance"] = {
385883,
392331,
1227334,
1227335,
},
["Time-Breaching Talon"] = {
385884,
},
["Tough as Nails"] = {
385888,
385890,
},
["Agitated Initiate"] = {
385894,
385895,
385896,
},
["Earthen Devastation"] = {
385898,
385913,
},
["Kill Credit: Injured Whelp Interact"] = {
385900,
},
["[DNT] Summon Companions"] = {
385901,
},
["Umbrelskul's Fractured Heart"] = {
385902,
432699,
},
["Crystal Sickness"] = {
385903,
433522,
433768,
433786,
},
["[DNT] Ready2HL Arms only"] = {
385904,
},
["Shatter Crystals"] = {
385906,
},
["Tree Sap"] = {
385908,
385932,
},
["Maintain Rain Storm"] = {
385910,
},
["Wind-wall"] = {
385911,
},
["Maintain Snow Storm"] = {
385915,
},
["Tectonic Stomp"] = {
385916,
397219,
1228308,
},
["Me and Myself"] = {
385917,
},
["Grow and Image (DNT)"] = {
385918,
},
["Dancing Star"] = {
385919,
385921,
},
["Alerted Goliath"] = {
385920,
385922,
385927,
},
["Flow of Power"] = {
385923,
462309,
},
["[DNT] Murloc Pilot Attire"] = {
385924,
},
["Maintain Sand Storm"] = {
385926,
},
["Maintain Falling Ash"] = {
385929,
},
["Devastating Blast"] = {
385930,
},
["Fishing (Chief Telemancer Oculeth + Portal) [DNT]"] = {
385933,
},
["[DNT] RP Chat Bubble"] = {
385934,
424930,
424932,
424933,
424934,
424935,
435271,
436403,
441339,
443296,
443849,
445182,
446157,
450122,
463787,
469216,
469217,
469218,
469219,
1223636,
1226496,
1226902,
1226992,
1227101,
1227169,
1231780,
1231985,
1232092,
1232455,
1232602,
1232656,
1232658,
1232977,
1233294,
1233648,
1233696,
1233816,
1238955,
1239291,
1243688,
1243730,
1243750,
1247302,
1249978,
1250017,
1250018,
1250030,
1250245,
1260895,
1260920,
1260924,
1260925,
1277478,
1277481,
1278075,
1278077,
1278080,
1278801,
1278988,
1279620,
1289318,
1295012,
},
["[DNT] Injured Kneeling"] = {
385935,
},
["[DNT] Apply Aura"] = {
385936,
388208,
433980,
439485,
440453,
},
["Waygate Travel"] = {
385938,
386435,
392960,
},
["Escorting Lucky Duck"] = {
385941,
},
["Projectile Propulsion Pinion Windup (DNT)"] = {
385943,
},
["Spawn Chest Missile [DNT]"] = {
385944,
},
["Pepper Hammer"] = {
385945,
},
["Mrltrgglgl Flmrgle"] = {
385947,
385950,
},
["Dispelling Barrier"] = {
385955,
},
["Portal to Azure Vault Entrance"] = {
385961,
},
["Cosmetic - SitGround and WAGuard03 Breakable"] = {
385962,
},
["Cosmetic - Kneel and Channel - Green"] = {
385964,
},
["[DND] Telemantic Fishing"] = {
385967,
},
["Infusion: Frost"] = {
385972,
},
["Ley Infected"] = {
385975,
},
["Thunder Vortex"] = {
385978,
385980,
385986,
},
["Curse of Ages"] = {
385979,
386078,
1290985,
},
["Infusion: Earth"] = {
385982,
},
["Infusion: Decay"] = {
385984,
},
["Infusion: Titan"] = {
385985,
},
["Effuse Arcana"] = {
385987,
386177,
390321,
390324,
390486,
390489,
390499,
390501,
390505,
390509,
390525,
390527,
390564,
390566,
405266,
405268,
},
["[DNT]Strunraan's Tempest"] = {
385991,
387742,
},
["Trampling Hooves Speed Buff"] = {
385992,
},
["Revealing Occular"] = {
385993,
},
["Revealing Dragon's Eye"] = {
385994,
385996,
},
["Inexorable Resonance"] = {
386000,
386001,
386087,
433772,
},
["Counter Resonance"] = {
386002,
},
["Inexorable Defense"] = {
386003,
433770,
},
["Summon Khansguard 2"] = {
386004,
},
["Summon Khansguard 3"] = {
386005,
},
["Trigger Self and Summons + Phase Shift"] = {
386006,
},
["Gorloc Surfboard"] = {
386010,
386048,
},
["Shield Specialization"] = {
386011,
},
["Summon Squall"] = {
386015,
},
["Violent Dispersion"] = {
386018,
386019,
386021,
},
["Unstable Squall"] = {
386022,
},
["Enduring Defenses"] = {
386027,
},
["Brace For Impact"] = {
386029,
386030,
},
["Shark Disguise"] = {
386032,
},
["Shark!!"] = {
386036,
},
["Cancel Quest Auras [DNT]"] = {
386038,
},
["Fishes"] = {
386043,
},
["Kill Credit: Otter [DNT]"] = {
386044,
},
["Phase Disqualifier"] = {
386047,
},
["Mass Infusion"] = {
386050,
},
["Combat Phase 2 Aura"] = {
386052,
},
["The Child's Gift"] = {
386054,
},
["[DNT] Summon Bronze Crystal Chunks - 4b"] = {
386055,
},
["S.A.V.I.O.R. Sass (DNT)"] = {
386062,
},
["Frightful Roar"] = {
386063,
},
["[DNT] Maruuk Frightful Roar AI Aura"] = {
386064,
},
["Aura Kill [DNT]"] = {
386065,
},
["Plucking Quill"] = {
386066,
},
["Ping Summons to Despawn"] = {
386069,
},
["Conjure Dragon Food"] = {
386072,
},
["Improved Shield Charge"] = {
386073,
},
["Channel: Storm to Targets [DNT]"] = {
386074,
},
["Storm Stunned [DNT]"] = {
386080,
},
["[DNT] Validate on Boat"] = {
386083,
},
["[DNT] Ballistae Kill Credit"] = {
386086,
},
["Dragon Whelpcake"] = {
386089,
},
["Expanding Energy"] = {
386090,
},
["[DNT] Teera Stop Jumping AI Aura"] = {
386091,
},
["Inexorable Resonator"] = {
386092,
432995,
433759,
},
["Create Converstation"] = {
386093,
},
["Scoop Firequackers"] = {
386094,
},
["Summon Elusive Ferocious Titanfang"] = {
386098,
},
["Summon Elusive Tempest Lizard"] = {
386099,
},
["Summon Expanding Bunny"] = {
386100,
},
["Harpy's Mark"] = {
386102,
386103,
},
["Lost Tome of Tyr"] = {
386104,
},
["Curses of Enfeeblement"] = {
386105,
},
["Mod Scale +25% [DNT]"] = {
386109,
},
["Fiendish Stride"] = {
386110,
},
["Fel Pact"] = {
386113,
},
["Summon Elusive Deepwater Salamanther"] = {
386114,
},
["Staff of Prehistoria"] = {
386115,
},
["Restrained - Radza (DNT)"] = {
386117,
},
["Primalist Binding Eagle [DNT]"] = {
386123,
},
["Sparring Aura: DragonSpit (from Victim) [DNT]"] = {
386140,
},
["Proto-whelp Torment Rabbit [DNT]"] = {
386142,
},
["Summon Elusive Proto Skyterror"] = {
386143,
},
["Create Letter [DNT]"] = {
386145,
449299,
},
["Mass Conjure Food"] = {
386146,
},
["Devoured Energy"] = {
386148,
},
["Summon Elusive Cliffdweller Vorquin"] = {
386151,
},
["Read the Runes"] = {
386161,
386169,
386171,
386189,
386190,
},
["Transferring Arcana"] = {
386162,
},
["Summon Elusive Flourishing Quillbloom"] = {
386166,
},
["Subdue Spirit"] = {
386170,
},
["Mana Bombs"] = {
386173,
},
["Annihilan Training"] = {
386174,
386176,
},
["Idol of Trampling Hooves"] = {
386175,
},
["Override Area"] = {
386183,
},
["[DNT]Dapper"] = {
386184,
387454,
424711,
},
["Demonic Knowledge"] = {
386185,
},
["[DNT] Tell Summoner to Shoot Bird"] = {
386186,
},
["Eagle Bound By Primalist [DNT]"] = {
386191,
},
["Open Vessel"] = {
386193,
},
["Nesingwary Rapid Fire"] = {
386197,
},
["Fel and Steel"] = {
386200,
},
["Corrupted Mana"] = {
386201,
},
["Eagle Free of Primalist [DNT]"] = {
386205,
},
["Grind into Incense"] = {
386212,
},
["Cavestone"] = {
386215,
},
["[DNT] Answer Correct"] = {
386218,
},
["Power Override"] = {
386220,
387592,
389103,
},
["Tormented [DNT]"] = {
386221,
},
["Lightning Cudgel"] = {
386227,
386228,
},
["Primal Extraction: Fire"] = {
386230,
},
["Crossing Fate - Quest Launch [DNT]"] = {
386231,
},
["Thunderous Roar - TEST"] = {
386235,
},
["2h Combat Ready - Quest Vis (DNT)"] = {
386236,
},
["Carrying Slyvern Kits [DNT]"] = {
386238,
},
["It's Just A Coin, What Could it Cost? - Quest Launch [DNT]"] = {
386241,
},
["Summon Soulkeeper"] = {
386244,
386256,
1264329,
},
["Cleaning Shell"] = {
386249,
},
["Freed Cavestone"] = {
386250,
},
["Shikaar Training"] = {
386257,
},
["Quiver of Completely Safe Rockets"] = {
386260,
386299,
386305,
},
["Tempest Bulwark"] = {
386263,
386287,
},
["Soul Combustion"] = {
386265,
},
["Salted Fish Scraps"] = {
386267,
386278,
},
["Completely Safe Rocket Missile"] = {
386271,
386298,
386302,
},
["Titanic Wrath"] = {
386272,
397870,
},
["[DNT] Honey Plum Visual (LQM)"] = {
386280,
},
["[DNT] Summon Honey Plum"] = {
386281,
386314,
},
["Kit Auras Removed [DNT]"] = {
386282,
},
["Catalyze"] = {
386283,
399241,
},
["Champion's Might"] = {
386284,
386286,
},
["Slyvern Kit Jump [DNT]"] = {
386288,
},
["Burning Convocation"] = {
386289,
386291,
},
["[DNT] Releasing"] = {
386290,
},
["Completely Safe Rocket Blast"] = {
386296,
386297,
386301,
},
["Create Map: The Azure Span"] = {
386300,
386303,
386307,
},
["Blessing of Merithra"] = {
386304,
386326,
},
["Barrier Explosion"] = {
386310,
},
["Explosive Barrier"] = {
386312,
400977,
400978,
400979,
400980,
},
["Cat's Curiosity"] = {
386318,
395172,
},
["Swirling Gusts"] = {
386319,
},
["[DNT] Cancel Blessing of Merithra"] = {
386321,
},
["\"Aimed\" Shot"] = {
386325,
},
["Champion's Bulwark"] = {
386328,
},
["Sand Illusion"] = {
386334,
},
["Hit Self With Fruit [DNT]"] = {
386343,
},
["Revealed [DNT]"] = {
386345,
},
["Onyx Legacy"] = {
386348,
},
["[DNT] Collect Honey Plum"] = {
386351,
},
["Iridescence: Red"] = {
386353,
},
["Quaking Convocation"] = {
386354,
386370,
},
["Tide of Blood"] = {
386357,
},
["Vertex Color Black (100%) [DNT]"] = {
386359,
},
["Polymorphic Encyclopedia Cosmetic"] = {
386362,
393779,
},
["Channel: Read Floating Book (Dragon) Inherits Effects [DNT]"] = {
386369,
},
["Arcane Illusion"] = {
386372,
},
["4th Wild Arcana Power Choice"] = {
386373,
},
["Fulmination!"] = {
386374,
},
["Storming Convocation"] = {
386375,
386376,
},
["Generate Wyrmhole"] = {
386379,
},
["Ride the Wave"] = {
386382,
},
["Portal to Anywhere!"] = {
386384,
448127,
1247405,
},
["Portal to the Waking Shores"] = {
386385,
393331,
393335,
},
["Portal to Ohn'ahran Plains"] = {
386386,
},
["Portal to the Azure Span"] = {
386387,
400477,
474465,
},
["Portal to Thaldraszus"] = {
386388,
},
["Eye of the Inquisitor"] = {
386389,
},
["Portal to Active Region"] = {
386390,
},
["Sand Illusion Death"] = {
386391,
},
["Fishing (Mysterious Fisher Pole + Default  Bobber) [DNT]"] = {
386392,
},
["Eyes of the Inquisitor"] = {
386393,
386396,
},
["Battle-Scarred Veteran"] = {
386394,
386397,
456447,
457965,
457966,
},
["Destroy Item: Energized Arcana Vessel"] = {
386395,
},
["Iridescence: Blue"] = {
386399,
399370,
},
["Dragonwhelp Carry Dragonfruit [DNT]"] = {
386406,
},
["Dragonwhelp Wear Hat: Explorer's League [DNT]"] = {
386407,
},
["Peppersmelt"] = {
386412,
},
["Spicy Fish"] = {
386413,
386420,
},
["Assorted Kelp"] = {
386414,
386421,
},
["Hunk o' Blubber"] = {
386415,
386422,
},
["Nappa's Famous Tea"] = {
386416,
386423,
},
["Piping-Hot Orca Milk"] = {
386417,
386424,
},
["Ancheevies"] = {
386418,
386425,
},
["Tiny Leviathan Bone"] = {
386419,
386426,
},
["[DNT] Teera Energize"] = {
386428,
},
["[DNT] Maruuk Energize"] = {
386429,
},
["Spawning Season"] = {
386430,
},
["[DNT] Centaur Spirits Max Energy Aura"] = {
386431,
},
["Granyth Ability Selection"] = {
386432,
},
["Windsong Aura"] = {
386433,
},
["Ballista Tracking"] = {
386434,
},
["Glacial Convocation"] = {
386440,
386661,
},
["Community Feast"] = {
386441,
},
["Rolling Magma"] = {
386443,
},
["Ballista Bolt VFX [DNT]"] = {
386450,
},
["Frostbrood Proto-Wyrm"] = {
386452,
},
["Wyrmhole Generator Teleport"] = {
386453,
},
["Carrying Honey Plums"] = {
386458,
},
["[DNT] Spawn Honey Plum Randomly Nearby"] = {
386472,
},
["Primordial Surge"] = {
386474,
387622,
396484,
408686,
},
["Dig In"] = {
386480,
386483,
1286033,
1296226,
},
["Finger Pricked!"] = {
386481,
},
["KC: Destroy Totem Placed [DNT]"] = {
386484,
},
["Ancient Waygates"] = {
386485,
},
["Kill Credit: Repair the Statue"] = {
386487,
},
["Administering Medication"] = {
386489,
},
["Arcane Sparks"] = {
386492,
},
["Arcane Jackpot"] = {
386494,
},
["Take Aim with the Ballista"] = {
386496,
},
["Deck of Fate"] = {
386497,
},
["Big Kinook"] = {
386505,
},
["10.0 - FX Test -  Breath MaxA"] = {
386506,
},
["Mechanical Maestro Duck"] = {
386508,
},
["Destroy Wagon [DNT]"] = {
386512,
},
["Critical Arcana"] = {
386513,
},
["Arcane Consumption"] = {
386515,
386516,
},
["[DNT] Interrupt Immunity"] = {
386517,
},
["Enough!"] = {
386518,
386520,
},
["[DNT] Ch 4 - Combat Phase Aura Negate"] = {
386519,
},
["Maestro Duck's Orchestrion"] = {
386522,
},
["[DNT] EAB Add"] = {
386524,
},
["Null Stomp"] = {
386526,
386536,
},
["Fated Matter Fractalizer"] = {
386528,
},
["[DNT] Change Companion Color"] = {
386529,
},
["Dragonkiller Lance"] = {
386530,
386538,
},
["[DNT] EAB Area Trigger"] = {
386531,
},
["Waking Bane"] = {
386546,
386549,
},
["[DNT] Frost Shield"] = {
386550,
},
["[DNT] Summon Teera Vehicle"] = {
386552,
},
["Lightning Portal"] = {
386555,
},
["Storm Ascension"] = {
386558,
},
["Riding Taivan"] = {
386560,
},
["Clearing the Skies"] = {
386563,
386716,
},
["Weathered Explorer's Stave - Haste"] = {
386570,
},
["Weathered Explorer's Stave Proc"] = {
386572,
},
["Apply Harpoon Button"] = {
386573,
},
["Arcane Essence Choice"] = {
386574,
},
["Lubbins"] = {
386575,
},
["[DNT] Reaching Enflightenment"] = {
386576,
392965,
},
["Coached"] = {
386578,
389616,
},
["Remove Harpoon Button"] = {
386580,
},
["[DNT] Get out of the Pot"] = {
386590,
386591,
386938,
},
["[DNT] Teera Exit Vehicle Spell"] = {
386592,
},
["Ash Feather Amulet"] = {
386599,
386605,
},
["Fiendish Wrath"] = {
386601,
386702,
},
["Call Icicle"] = {
386602,
},
["Bzzzzt"] = {
386607,
},
["Primalist Binding Ohn'ahra [DNT]"] = {
386616,
},
["Desperate Pact"] = {
386619,
},
["Ash Feather"] = {
386622,
},
["Awakening Rime"] = {
386623,
386624,
},
["Cold Sleet"] = {
386625,
},
["Cosmetic: Slow Fly (20%) [DNT]"] = {
386626,
},
["Challenge Defender [DNT]"] = {
386629,
},
["Summon Cleansing Totem"] = {
386636,
},
["Keep Totem Handy [DND]"] = {
386637,
412503,
},
["Illusory Spell Scroll: Aqua Torrent"] = {
386638,
},
["Corpse Cleansed"] = {
386639,
},
["Turning the Wheel - Quest Launch [DNT]"] = {
386641,
},
["Fate's Finale - Quest Launch [DNT]"] = {
386642,
},
["Discard Totem [DND]"] = {
386643,
},
["Greater Banish"] = {
386651,
},
["Dark Accord"] = {
386659,
},
["Erupting Fissure"] = {
386660,
394154,
439021,
},
["Picking Up Vehicle Aura"] = {
386663,
},
["Ichor of Devils"] = {
386664,
},
["Tinker: Polarity Amplifier"] = {
386667,
},
["[DNT]Centaur Spirits Fight Area Visual"] = {
386668,
},
["Atmospheric Surge"] = {
386669,
386673,
386706,
},
["EZ-Thro Grease Grenade"] = {
386670,
387903,
392614,
392615,
},
["Maintain Polarity"] = {
386674,
},
["Chrono Bolt"] = {
386675,
},
["Fishing (Abu'Gar Pole + Boat Bobber) [DNT]"] = {
386676,
},
["Positively Charged"] = {
386677,
406900,
440362,
440370,
},
["Negatively Charged"] = {
386679,
406901,
440390,
440391,
},
["Activate Magnet"] = {
386681,
},
["[DNT]Lord Basilton Summon Zone Aura Version"] = {
386683,
},
["[DNT]Lord Basilton Guardian Zone Aura Version"] = {
386684,
},
["Frequent Donor"] = {
386686,
},
["Shikaar Unity"] = {
386687,
},
["Pact of Gluttony"] = {
386689,
},
["[DNT] Trade Duck for Orchestrion"] = {
386695,
},
["Crashing Ice"] = {
386700,
1291706,
},
["[DNT] 10FX Ice Beam"] = {
386703,
},
["Primal Convocation"] = {
386707,
386755,
386766,
386774,
386824,
396480,
396491,
396498,
396505,
},
["Fire Wall [DNT]"] = {
386710,
},
["Fish Head"] = {
386717,
386764,
},
["Beefed Up"] = {
386725,
},
["[DNT] 10FX Ice Beam -> STATE_OMNI"] = {
386727,
},
["Feed Beef"] = {
386728,
},
["Beef Snacks"] = {
386729,
},
["Unbridled Power"] = {
386735,
},
["Wounded Centaur [DNT]"] = {
386736,
},
["Hyper Impact"] = {
386737,
386808,
},
["Otter Pup Aura"] = {
386740,
},
["Polar Winds"] = {
386741,
386743,
},
["[DNT] Summon Rift - 5a - Arakkoa"] = {
386742,
},
["Fish Meat"] = {
386750,
386767,
},
["[DNT] Summon Rift - 1c - Quillboar"] = {
386751,
},
["[DNT] Summon Rift - 5b - Arakkoa + Timeling"] = {
386753,
},
["Fish Body"] = {
386758,
386769,
},
["Freezing Cold"] = {
386763,
386770,
394255,
431772,
},
["Pet Shardhide Brute"] = {
386772,
},
["[DNT] Spawn Kazoo Orchestrion"] = {
386779,
},
["Carry Dehydrated Otter"] = {
386780,
},
["Detonating Crystal"] = {
386783,
},
["Drop Dehydrated Ottuk Pup"] = {
386784,
386788,
},
["Cowering in Fear"] = {
386785,
},
["Drop Hydrated Ottuk Pup"] = {
386789,
},
["A.C.T."] = {
386793,
},
["Primal Transfer"] = {
386795,
},
["Channel: Carry Explorers League Supplies (Crate,Barrel,Jug,Scrolls) [DNT]"] = {
386797,
},
["Contagious Cowardice"] = {
386798,
386799,
386800,
},
["Strength Of Mountains"] = {
386801,
},
["50% health"] = {
386804,
},
["Giving Kit a Ride"] = {
386805,
},
["Overclocked Nitro Boosts"] = {
386806,
},
["Tips of Penitent Steel"] = {
386818,
388293,
388294,
388400,
},
["Free Falling"] = {
386819,
},
["Fractured Soulsight"] = {
386820,
388297,
388299,
388388,
388403,
388414,
},
["Condemned Queen's Grip"] = {
386821,
388285,
388390,
388391,
388408,
388415,
},
["Accompany Zorig"] = {
386822,
},
["Energized Barriers"] = {
386827,
386828,
},
["Event [DNT]"] = {
386829,
386830,
},
["[DNT]Assisting"] = {
386832,
},
["Channel: Hammer Molten Ore in Tongs (DWARF MALE) [DNT]"] = {
386834,
},
["Ram Challenge"] = {
386846,
},
["Net Placed Controller [DNT]"] = {
386847,
},
["Worldbreaker Membership"] = {
386848,
},
["[DNT] Talking Head Conversation 1"] = {
386851,
},
["[DNT] Talking Head Conversation 2"] = {
386852,
},
["[DNT] Talking Head Conversation 3"] = {
386853,
},
["[DNT] Talking Head Conversation 4"] = {
386854,
},
["[DNT] Talking Head Conversation 5"] = {
386856,
},
["[DNT] Talking Head Conversation 6"] = {
386857,
},
["Work on Molten Ore (Dwarf Male) [DNT]"] = {
386863,
386926,
386935,
386939,
419565,
1217587,
},
["Wrathful Minion"] = {
386864,
},
["Poison Juice"] = {
386866,
387348,
393859,
393861,
},
["Fel Resilience"] = {
386869,
},
["Brutal Companion"] = {
386870,
},
["[DNT] Necromancy Cosmetic Aura"] = {
386871,
386882,
},
["Passive Energy Gain"] = {
386873,
387593,
},
["Manasucker"] = {
386886,
386892,
},
["Iceback Sculpin"] = {
386888,
386893,
},
["Grungle"] = {
386889,
386894,
},
["Clubfish"] = {
386890,
386895,
},
["Lakkamuk Blenny"] = {
386891,
386896,
},
["Unlock Extra Net"] = {
386897,
},
["Net 04 Timer Aura [DNT]"] = {
386904,
},
["Empty the Box"] = {
386906,
},
["Yes Chef!"] = {
386907,
386908,
},
["Kick Rock"] = {
386909,
},
["Stormsurge Cloud"] = {
386912,
},
["Stormsurge Totems"] = {
386915,
},
["Raging Lightning"] = {
386918,
386919,
386920,
},
["Agonizing Corruption"] = {
386922,
},
["Channel: Work on Molten Ore (Dwarf Male) [DNT]"] = {
386924,
},
["[DNT] Play Kazoo Song"] = {
386925,
},
["Stir the Soup"] = {
386933,
386934,
},
["Unblocking"] = {
386936,
},
["Anvil and Stave"] = {
386937,
},
["[DNT] Bakar Pet"] = {
386944,
},
["Duck Leap"] = {
386955,
387030,
},
["Gratitude of the Wind"] = {
386960,
386961,
},
["Holy Crusader"] = {
386967,
403665,
},
["Cancel Command Taivan"] = {
386970,
},
["[DNT] Impact"] = {
386983,
1321838,
},
["Wind Friend"] = {
386984,
},
["Chip"] = {
386985,
},
["Cosmetic - Holding a Tiny Stick"] = {
386987,
},
["Steam Pressure!"] = {
386989,
387008,
387451,
},
["Water Pressure!"] = {
386990,
387163,
387507,
},
["Spew Magma"] = {
386991,
392283,
},
["Toxic Fume"] = {
386994,
},
["Cancel Aura - upon quest abandon [DNT]"] = {
386996,
},
["Pact of the Imp Mother"] = {
387001,
387003,
387005,
387032,
387541,
},
["Decay Spew"] = {
387006,
},
["Cosmetic - Throw Stick [DNT]"] = {
387007,
},
["Player Detection Pulse"] = {
387010,
414911,
417451,
430364,
461768,
1216234,
},
["[DNT] Area Trigger - Flavor Conversation Template"] = {
387015,
},
["Dark Harvest"] = {
387016,
387018,
1257052,
1257056,
1257065,
1270426,
},
["Pull Centaur"] = {
387020,
},
["Wind Dart"] = {
387021,
},
["Pull Centaur Beam"] = {
387031,
},
["[DNT] Awakened"] = {
387033,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Flight Master"] = {
387034,
},
["Burning Spin"] = {
387037,
},
["Fury of the Nokhud"] = {
387039,
389947,
},
["Pact of the Annihilan"] = {
387042,
1270693,
},
["Fervent Flickering"] = {
387044,
},
["Spite of the Annihilan"] = {
387048,
},
["Releasing Whelps"] = {
387051,
},
["Carry Foal"] = {
387053,
},
["Crab Dinner"] = {
387054,
},
["Mob Channel[DNT]"] = {
387055,
},
["Dropping Foal"] = {
387057,
},
["Pact of the Eredar"] = {
387061,
387062,
1270695,
},
["Bag of Furious Winds"] = {
387068,
387094,
387117,
388239,
},
["Supportive Leadership"] = {
387069,
},
["Embrace the Flames"] = {
387072,
},
["Stern Leadership"] = {
387074,
},
["Tormented Crescendo"] = {
387075,
387077,
387079,
},
["Leadership"] = {
387076,
},
["Grand Warlock's Design"] = {
387084,
},
["Improved Immolate"] = {
387093,
},
["Stomp Bittershell Hermit"] = {
387104,
},
["Bittershell Hermit Aura"] = {
387105,
},
["[DNT] Supplies Destroyed"] = {
387107,
1272250,
},
["Pilot Summon"] = {
387114,
},
["Jet Summon"] = {
387115,
},
["Bits Summon"] = {
387116,
},
["Start Conversation, 1A and 1B Completed"] = {
387119,
408249,
},
["Start Conversation, 1A and 1B Accepted"] = {
387120,
},
["Conjured Barrier"] = {
387122,
},
["[DNT] Instakill Rider"] = {
387126,
},
["[DNT] Teera Weapon Visual"] = {
387128,
},
["[DNT] Maruuk Weapon Visual"] = {
387129,
},
["Summon Lance Crew"] = {
387131,
387132,
387133,
},
["Rotten Rimefin Tuna"] = {
387136,
},
["Moving Heavy Beam"] = {
387137,
},
["Cancel Moving Heavy Debris"] = {
387138,
},
["Moving Beam"] = {
387139,
},
["Woven Chronocloth"] = {
387140,
393818,
393993,
},
["Moment of Time"] = {
387141,
},
["Unleashed Time"] = {
387142,
},
["Totemic Overload"] = {
387145,
387146,
387147,
387148,
},
["Icy Devastator"] = {
387151,
387152,
},
["Burn to Ashes"] = {
387153,
387154,
},
["Master Ritualist"] = {
387165,
},
["Raging Demonfire"] = {
387166,
},
["Boon of the Covenants"] = {
387168,
387169,
387617,
},
["Empyrean Legacy"] = {
387170,
387178,
387441,
1241358,
},
["Diabolic Embers"] = {
387173,
},
["Steamy [DNT]"] = {
387175,
},
["Drop Exhausted Hornswog"] = {
387182,
},
["Roll Hornswog"] = {
387183,
},
["Diminishing Blow"] = {
387186,
},
["Bubble Drifter"] = {
387188,
},
["[DNT] Bone Piles Visual"] = {
387190,
},
["Ensnaring Strike"] = {
387192,
},
["Wind Carving"] = {
387193,
387194,
},
["Executioner's Wrath"] = {
387196,
1265570,
1265575,
},
["[DNT] Brazier Visual"] = {
387197,
},
["Grandiose Boon"] = {
387198,
},
["Strunraan's Tempest"] = {
387199,
},
["Spark of Savagery"] = {
387201,
},
["Intense Awakening"] = {
387202,
},
["[DNT] Self Heal 100%"] = {
387203,
1224515,
},
["Moonshine Summon"] = {
387204,
},
["Beak Rend"] = {
387205,
},
["Swabbing"] = {
387206,
387562,
389052,
},
["[DNT] Necro Ash Visual"] = {
387213,
},
["[DNT] Area Trigger - Flavor Conversation - Gelikyr Post - Inn - Expedition Trio"] = {
387214,
},
["[DNT] Hidden Damage Reduction"] = {
387215,
},
["Shock Water"] = {
387216,
468661,
468723,
468741,
},
["Bronze Acceleration"] = {
387222,
},
["Unwind Injury"] = {
387224,
391542,
394806,
},
["Primal Fortitude"] = {
387225,
},
["Ping Comment"] = {
387226,
},
["Fluidity of Motion"] = {
387230,
},
["Hailstorm Armoredon"] = {
387231,
},
["Dream Bolt"] = {
387232,
397300,
419520,
419521,
425290,
425291,
1251266,
},
["Teach Taxi Nodes"] = {
387233,
},
["Spur Growth"] = {
387236,
391837,
},
["Graceful Stride"] = {
387240,
},
["Apply Visual Until Canceled"] = {
387242,
},
["Mrgl Grgl"] = {
387243,
},
["Perturbed"] = {
387248,
},
["Seized Vitality"] = {
387250,
387260,
},
["Call Tsunami"] = {
387253,
},
["Graceful Exit"] = {
387254,
387256,
},
["Breaking Ice..."] = {
387258,
},
["Riled Up"] = {
387262,
473165,
},
["Withered Eruption"] = {
387264,
454588,
},
["Natural Weapons"] = {
387267,
},
["Legacy of Coldarra"] = {
387270,
},
["Tauren Female - Holding Duck [DNT]"] = {
387272,
},
["Malevolent Visionary"] = {
387273,
453233,
},
["Throw Infused Egg [DNT]"] = {
387274,
},
["Chaos Incarnate"] = {
387275,
},
["Molten Bash"] = {
387277,
},
["Apply Reel in Button"] = {
387292,
1263606,
},
["Haunted Soul"] = {
387301,
387310,
},
["Throw Elemental Core"] = {
387309,
},
["Dragon Isles Draconic Cloth Scavenger"] = {
387313,
},
["Crimson Fire"] = {
387315,
},
["Ruby Warmth"] = {
387316,
391896,
},
["Zone of Focus"] = {
387336,
},
["Tectonic Shield"] = {
387337,
389779,
390979,
},
["Walloping Blow"] = {
387341,
387344,
},
["Tectonic Spike"] = {
387343,
398012,
},
["Bloodbound Imps"] = {
387349,
},
["Crimson Flame"] = {
387352,
394275,
},
["Turn-In Ping Summons [DNT]"] = {
387358,
},
["Meat for the Soup"] = {
387361,
387367,
387370,
},
["Infused Globule"] = {
387362,
387363,
387466,
387469,
387472,
387474,
},
["[DNT] Meat Explosion"] = {
387364,
387365,
404312,
},
["[DNT] Gravelord Safety Area Visual"] = {
387372,
},
["[DNT] Maruuk RP Visual"] = {
387374,
},
["Serevite Harpoon Head"] = {
387375,
},
["[DNT] Teera RP Visual"] = {
387376,
},
["Time Traveling"] = {
387377,
415082,
1279798,
1279800,
},
["[DNT] Cancel Aura - Time Traveling"] = {
387378,
},
["[DNT] Cancel Aura - Cooling Off"] = {
387380,
},
["Pitch Market Tent"] = {
387382,
},
["Molten Stone"] = {
387388,
389423,
},
["[DNT] Gracus' Children"] = {
387389,
},
["Autolevel up to 68 (DNT)"] = {
387404,
},
["Hungry Whelp Reverse Cast Ride Vehicle"] = {
387405,
},
["Erupting Earth"] = {
387410,
395056,
395057,
428092,
428094,
428100,
},
["Death Bolt Volley"] = {
387411,
387412,
455839,
},
["[DNT] Sewing Hat"] = {
387415,
},
["Buff Clearer [DNT]"] = {
387421,
},
["Awaken Spirits"] = {
387428,
387438,
},
["Desecrating Roar"] = {
387429,
387440,
},
["Fel Covenant"] = {
387432,
387437,
},
["Strength of the Isles"] = {
387433,
},
["Falling Water"] = {
387442,
},
["[DNT] Ping Soldiers to Final Locations"] = {
387443,
},
["[DND] Balloon Control"] = {
387444,
},
["Imp Gang Boss"] = {
387445,
387458,
1250768,
1250772,
},
["[DNT]Falling Water - Targeting"] = {
387446,
},
["S.E.A.T."] = {
387447,
},
["Recall History"] = {
387448,
387449,
387453,
387498,
},
["[DNT] Summon Falling Water"] = {
387450,
387470,
},
["Versatile Storm Lure"] = {
387459,
387460,
387461,
},
["Big Sharp Teeth"] = {
387473,
},
["Ripped through the Portal"] = {
387485,
},
["Hounds of War"] = {
387488,
},
["Teleport to Safe Loc (DNT)"] = {
387489,
387499,
387505,
},
["Antoran Armaments"] = {
387494,
387496,
1250921,
1251000,
},
["Defense Protocol"] = {
387497,
},
["Pull Intestines"] = {
387500,
416159,
},
["Pull Intestines Beam"] = {
387503,
416160,
},
["Squall Buffet"] = {
387504,
454687,
},
["Fish for the Soup"] = {
387511,
387514,
387515,
387516,
387517,
387518,
},
["Rain Meat"] = {
387513,
},
["[DNT] Otter on Head"] = {
387519,
},
["Sleath Step"] = {
387520,
},
["Return to Book"] = {
387523,
392557,
},
["Ner'zhul's Volition"] = {
387526,
421970,
},
["Spell [DNT]"] = {
387527,
388493,
399723,
399724,
399725,
399726,
401511,
463930,
1223232,
1223245,
1225379,
1225663,
1226510,
1226513,
1226514,
1226522,
1226523,
1226524,
1226526,
1226540,
1226629,
1226631,
},
["Reflective Hide"] = {
387528,
387529,
},
["Bathoras makes potion [DNT]"] = {
387531,
},
["Bathoras holding potion [DNT]"] = {
387532,
},
["Kolgar holding gem [DNT]"] = {
387533,
391418,
},
["Animate Earth"] = {
387534,
},
["[DNT]Summon Meat"] = {
387536,
416188,
420228,
},
["Infernal Command"] = {
387549,
387552,
},
["Violent Awakening"] = {
387550,
387553,
387558,
397213,
},
["Territorial"] = {
387554,
473066,
473096,
473110,
},
["Waterbolt: Target Selector [DNT]"] = {
387555,
},
["Infused Globules"] = {
387559,
388610,
388619,
},
["Mystic Vapors"] = {
387564,
},
["Focused Deluge"] = {
387571,
},
["Qalashi Carver"] = {
387572,
},
["Ride Goblin Gyrocopter"] = {
387575,
387577,
},
["Gul'dan's Ambition"] = {
387578,
387590,
},
["Give Earned Week 1 Credit"] = {
387586,
},
["Dummy ping - pings shrine invis bunny to start precast vfx [DNT]"] = {
387591,
},
["Reinforced Irontree Harpoon Handle"] = {
387594,
},
["Necrotic Eruption"] = {
387608,
387609,
387610,
387611,
387612,
395032,
474084,
474085,
474087,
474152,
1216242,
1225377,
},
["Chant of the Dead"] = {
387614,
396376,
},
["Grasp of the Dead"] = {
387615,
387616,
1252586,
1252631,
},
["Rotting Wind"] = {
387629,
436841,
},
["Soulburn: Drain Life"] = {
387630,
394810,
},
["Inspire Awe"] = {
387631,
},
["Soulburn: Demonic Circle"] = {
387633,
},
["Soulburn: Healthstone"] = {
387636,
},
["Sealed Verdict"] = {
387640,
387643,
},
["Soulburn: Health Funnel"] = {
387641,
419000,
419050,
},
["[DNT] Tuskarr Rescue Event - 001"] = {
387649,
},
["[DNT] Tuskarr Rescue Event - 002"] = {
387650,
},
["[DNT] Tuskarr Rescue Event - 003"] = {
387651,
},
["Craze Magic Overload"] = {
387653,
},
["Earthshattering Leap"] = {
387659,
387675,
387681,
387720,
387737,
393807,
},
["Cloak of Many Faces"] = {
387661,
395130,
},
["[DND] Air Elemental Channel Audio"] = {
387662,
},
["[DNT] Tuskarr Rescue Event - 004"] = {
387663,
},
["Permanent Feign Death ( Large Dark Blood Pool, no anim)"] = {
387665,
},
["Kitten Time Bubble [DNT]"] = {
387666,
},
["Volatile Earth"] = {
387668,
387684,
},
["Storm Hunter's Insignia"] = {
387671,
},
["Storm Jump"] = {
387672,
395784,
},
["[DNT] Cancel Caravan 1"] = {
387676,
393080,
},
["Flrgl Sprgl"] = {
387677,
},
["Dragonrider's Hunt"] = {
387678,
388339,
},
["Studying EZ-Thro Grease Grenade Notes"] = {
387679,
},
["Misdirection [DNT]"] = {
387682,
},
["Bronze Racing Enthusiast"] = {
387685,
},
["Steria's Spell of Obscurity"] = {
387686,
},
["[DNT] Blubberwall's Fury"] = {
387687,
},
["[DNT] Blubberwall's Charge"] = {
387688,
},
["Studying EZ-Thro Primal Deconstruction Charge Notes"] = {
387689,
},
["Unstable Elemental Confluence"] = {
387690,
387767,
387790,
387863,
387865,
387866,
387874,
387876,
387877,
388037,
388242,
},
["Studying EZ-Thro Gravitational Displacer Notes"] = {
387692,
},
["Electromagnetic Bolt 2000"] = {
387694,
388054,
},
["Flag"] = {
387695,
},
["Kneel [DNT]"] = {
387700,
},
["Say To Player [DNT]"] = {
387701,
387702,
390476,
},
["Centaur Use Sitting [DNT]"] = {
387704,
},
["[DNT] Cancel Caravan 2"] = {
387705,
393081,
},
["[DNT] Cancel Caravan 3"] = {
387706,
393082,
},
["Drink Dragon Cup"] = {
387707,
},
["Tyr's Wrath"] = {
387708,
387711,
387714,
387717,
387858,
387900,
400459,
1248710,
1248718,
1248721,
1272484,
1276831,
},
["[DNT] Treemouth defeated"] = {
387709,
},
["Carrying Carver"] = {
387710,
},
["[DNT] Gutshot defeated"] = {
387712,
},
["[DNT] Three bosses defeated"] = {
387713,
},
["This Is Gonna Hurt"] = {
387718,
},
["Blowing"] = {
387724,
387731,
},
["Slippery Mucus"] = {
387729,
},
["Ping Duckling Summons Universal (This One Works) [DNT]"] = {
387733,
},
["Tectonic Barrage"] = {
387734,
388393,
388396,
},
["Reverse Cast Ride Seat 1 - Rescue Centaur 1"] = {
387735,
},
["Eagle VFX [DNT]"] = {
387741,
},
["Call Taivan"] = {
387744,
},
["Ping sheep and summon dog - player uses whistle [DNT]"] = {
387745,
},
["Lava Emerge [DNT]"] = {
387747,
},
["[DNT] Cause a Hearth Cast"] = {
387751,
},
["Kill Credit: Historical Event"] = {
387753,
},
["Blubberwall's Fury"] = {
387754,
387756,
},
["[DNT] Player Catch Fire - Area Trigger"] = {
387757,
},
["Panacea"] = {
387761,
387763,
},
["Combat Phase 1 Aura"] = {
387771,
},
["[DNT] I Am Beam"] = {
387772,
},
["Activating Artifact Locator"] = {
387773,
},
["[DND] Jump Credit"] = {
387774,
},
["[DNT] Talk to Freshscale: Random Response"] = {
387776,
},
["Commanding Light"] = {
387781,
},
["Storm Barricade"] = {
387783,
},
["Whirlpool Visual Spell [DNT]"] = {
387785,
},
["Regenerative Magic"] = {
387787,
},
["Errant Pages"] = {
387789,
387799,
},
["Divine Glimpse"] = {
387805,
},
["Splatter!"] = {
387806,
387809,
},
["Time Manipulation"] = {
387807,
},
["Massive Boulders"] = {
387811,
387813,
387822,
387850,
387856,
},
["Timing Aura [DNT]"] = {
387816,
387817,
387818,
387819,
387820,
},
["Soul-Infused Weapon"] = {
387824,
},
["Sundering Slash"] = {
387826,
},
["Flying Fish Bone Charm"] = {
387827,
},
["Iskaaran Fishing Net"] = {
387828,
},
["Destroy Item if Item Cast [DND]"] = {
387829,
},
["Maruuk Energy Controller"] = {
387830,
},
["Iskaaran Harpoon"] = {
387831,
},
["Iskaaran Ice Axe"] = {
387832,
},
["Polished Basalt Bracelet"] = {
387833,
},
["Barrier Cosmetic"] = {
387834,
},
["Barrier Cosmetic Small"] = {
387835,
},
["Irontree Harpoon Handle"] = {
387836,
},
["[DNT] Cancel Centaur Spirits Max Energy Aura"] = {
387837,
},
["Targeting Test [DNT]"] = {
387840,
},
["[DNT] Azmerloth Teleport - Out of Bounds"] = {
387841,
},
["Astral Bomb"] = {
387843,
},
["Astral Nova"] = {
387848,
},
["Coalescing Storm"] = {
387849,
387857,
},
["Channel: Commune with Elements [DNT]"] = {
387853,
},
["Fate Barrier"] = {
387854,
387855,
},
["Pulling Hatchling"] = {
387860,
},
["Charged Strikes"] = {
387861,
},
["Disrupting Pulse"] = {
387862,
},
["Cosmetic - Beaver Kit Holding a Log [DNT]"] = {
387872,
},
["Fel Reaver Knockback"] = {
387883,
},
["Summon Healer Selbekh"] = {
387884,
},
["[DNT] Dismount Gerithus"] = {
387887,
},
["Reaver Punt"] = {
387888,
},
["Huntleader's Tactics"] = {
387889,
387890,
},
["Gracus' Children"] = {
387892,
},
["Catastrophe"] = {
387897,
419229,
419230,
419231,
419232,
1234556,
1234561,
1235770,
1235771,
1236163,
1236164,
1253769,
1255662,
1255663,
1256667,
1256676,
1258021,
1258039,
1273068,
},
["Ward"] = {
387899,
},
["Ingot Leaves - Condition Check [DNT]"] = {
387901,
},
["Consume Primal Deconstruction Charge Q2 On Fail (DNT)"] = {
387908,
},
["Astral Whirlwind"] = {
387910,
387932,
1270331,
1270340,
1270346,
1270349,
1279630,
},
["[DNT]Warding Console Activation"] = {
387925,
},
["[DNT] Nokhud Force Reaction"] = {
387926,
},
["Lingering Enlightenment"] = {
387927,
},
["Artifact Fragments (DNT)"] = {
387929,
},
["Motes of Fate"] = {
387936,
},
["[DNT] Check for Quest"] = {
387938,
},
["Override Spells"] = {
387939,
},
["Delayed Cast Override Spells"] = {
387940,
},
["Diverted Essence"] = {
387943,
387982,
387997,
388029,
388198,
388202,
397431,
},
["Throw Bear"] = {
387944,
},
["Building"] = {
387946,
387959,
387961,
388000,
388001,
388002,
1271420,
1272118,
1272129,
1272131,
1272135,
1293012,
},
["[PH] Wind Proto-Drake"] = {
387948,
},
["Celestial Shield"] = {
387955,
},
["Throw Bear Missile"] = {
387963,
},
["[DNT] Tuskarr Support"] = {
387964,
},
["Waterwhirl [DNT]"] = {
387967,
},
["[DND] Area Trigger Med Display"] = {
387968,
},
["[DND] Area Trigger High Display"] = {
387969,
},
["Celestial Forbearance"] = {
387970,
},
["Teachings of the Satyr"] = {
387972,
},
["Vehicle Activate Ladder"] = {
387978,
},
["Carry Cub"] = {
387980,
},
["Jump to Center [DNT]"] = {
387981,
},
["Illumination"] = {
387993,
414378,
},
["Puverizing Blows"] = {
387996,
},
["Unending Light"] = {
387998,
394709,
1271221,
},
["Nurishment"] = {
388003,
},
["Slaughtering Strikes"] = {
388004,
393931,
},
["Shining Savior"] = {
388005,
},
["Avenging Wrath: Might (NYI)"] = {
388006,
},
["Dissolved Defenses"] = {
388016,
},
["Cancel Taivan Ride"] = {
388021,
},
["Ancient Teachings"] = {
388023,
388024,
388025,
},
["Jadefire Teachings"] = {
388026,
467293,
},
["Lone Survivor"] = {
388039,
},
["Nature's Endurance"] = {
388042,
},
["Sentinel Owl"] = {
388045,
},
["[DNT] Waiting for High Five"] = {
388050,
},
["Time Punch: Force Normal [DNT]"] = {
388051,
395734,
},
["Azureweave Vestments"] = {
388055,
393768,
393987,
},
["Sentinel's Perception"] = {
388056,
393774,
},
["Sentinel's Protection"] = {
388057,
393777,
},
["Azureweave Vestment"] = {
388061,
388064,
},
["Run Firequackers Run!"] = {
388062,
},
["Vault Rune"] = {
388063,
388065,
388072,
},
["[DNT] Hold Cauldron"] = {
388066,
},
["[DNT] Hold Meat"] = {
388071,
388073,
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
["Ring Out Bubble"] = {
388078,
388087,
388120,
390671,
},
["Ensemble: Green Valdrakken Clothing"] = {
388079,
},
["Ensemble: Bronze Valdrakken Clothing"] = {
388080,
},
["Jump to Platform [DNT]"] = {
388082,
},
["Glacial Shield"] = {
388084,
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
["[DNT] Centaur Spirits RP Visual"] = {
388093,
},
["Destructive Wind"] = {
388100,
388101,
},
["[DNT] Out of Bounds - Safe"] = {
388102,
},
["Ritual of Desecration"] = {
388104,
389029,
395680,
},
["[DNT] Gravelord Area Trigger"] = {
388105,
},
["Soulscar"] = {
388106,
390181,
},
["Initiative"] = {
388108,
391215,
1261044,
1261108,
},
["Felfire Heart"] = {
388109,
},
["Misery in Defeat"] = {
388110,
391369,
},
["Any Means Necessary"] = {
388114,
394486,
395020,
395039,
395040,
395041,
395042,
},
["[DNT] Charge to Random Nearby Loc"] = {
388117,
},
["Know Your Enemy"] = {
388118,
},
["Skywatcher's Gaze"] = {
388119,
388142,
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
["[DNT] OnAccept Line - 1 - Ping Hopper"] = {
388143,
},
["Heard: Story 1 [DNT]"] = {
388144,
},
["Heard: Story 2 [DNT]"] = {
388145,
},
["Heard: Story 3 [DNT]"] = {
388146,
},
["Heard: Story 4 [DNT]"] = {
388147,
},
["Heard: Story 5 [DNT]"] = {
388148,
},
["Heard: Story 6 [DNT]"] = {
388149,
},
["Slippery Rock"] = {
388153,
389426,
396087,
},
["Slippery Rock: Target Selector [DNT]"] = {
388154,
},
["Unlock Next Story [DNT]"] = {
388155,
},
["Slippery Rock: Lose Grip [DNT]"] = {
388156,
},
["[DNT] Speak Line - 2 - Ping Pilot"] = {
388160,
},
["Tarjin's Next Tale"] = {
388161,
},
["Summon Lunker - Swog'ranka"] = {
388162,
},
["[DNT] Hold SOUP"] = {
388164,
},
["Maruuk Centaur Relic"] = {
388165,
388169,
},
["Dragonscale Expedition Artifact"] = {
388166,
388170,
},
["Iskaara Tuskarr Artifact"] = {
388167,
388171,
},
["Valdrakken Accord Relic"] = {
388168,
388172,
},
["Dragonriding Unlocks"] = {
388174,
},
["[DNT] OnSummon Line - Ping Pilot"] = {
388176,
413831,
413833,
},
["[DNT] Test Floating Accuracy"] = {
388178,
},
["Vault Explosion"] = {
388180,
},
["Pull Crystalspine"] = {
388181,
},
["Shard Shield"] = {
388185,
388192,
},
["[DNT] Summon Pet Musken - Stablemaster"] = {
388186,
},
["Learn Dragonriding Talents"] = {
388187,
},
["Kicking Mountain Scarab"] = {
388188,
},
["Administer Medicine Gossip Cast [DNT]"] = {
388189,
},
["[DNT] Kid Eat SOUP"] = {
388190,
},
["Jadefire Stomp"] = {
388193,
388195,
388196,
388197,
388199,
388201,
388203,
388204,
388205,
388207,
457974,
1248812,
1248815,
1268808,
},
["Shard Shield Periodic [DNT]"] = {
388194,
},
["Shard Shield Death [DNT]"] = {
388200,
},
["Stay Awhile Available [DNT]"] = {
388209,
},
["[DNT] Decay Missile Visual"] = {
388210,
},
["Gift of the Celestials"] = {
388212,
},
["Overload Elemental Deposit"] = {
388213,
},
["Shrub of Concealment"] = {
388214,
401524,
},
["Carrying Axes"] = {
388217,
},
["Calming Coalescence"] = {
388218,
388219,
388220,
},
["Beetle Tracking Aura"] = {
388221,
},
["Giant Snowball"] = {
388225,
},
["Summon Emberthal [DNT]"] = {
388226,
388227,
403554,
407450,
},
["Tuskarr Training Dummy"] = {
388229,
},
["Vexamus Energize"] = {
388230,
388462,
},
["Wear and Tear"] = {
388231,
},
["Tablet 1 Ghosts Killed Ping Summons [DNT]"] = {
388232,
},
["Gyrocopter Explosion"] = {
388233,
},
["Dummy Copy 01"] = {
388234,
},
["Dummy Copy 02"] = {
388236,
},
["Happy and Healthy"] = {
388237,
},
["Channel: Storm Eagle Drain Life [DNT]"] = {
388238,
},
["Dragonhead Eel"] = {
388240,
},
["Smoked Seaviper"] = {
388241,
},
["Indigestion..."] = {
388244,
},
["Spawn Tarasek Hauler"] = {
388246,
},
["Fragment in Hand"] = {
388247,
},
["Jagged Serevite Harpoon Head"] = {
388249,
},
["Seavine Harpoon Rope"] = {
388250,
},
["Braided Seavine Harpoon Rope"] = {
388251,
},
["Draconium Net Weights"] = {
388252,
},
["Dense Draconium Net Weights"] = {
388253,
},
["Imbu Knot"] = {
388254,
},
["Double Imbu Knot"] = {
388255,
},
["[DNT] Whelp Sauna"] = {
388256,
},
["Ensemble: Tuskarr Trader's Leather Armor"] = {
388257,
},
["Tuskarr Traveling Soup Pot"] = {
388258,
},
["Fisherman's Folly"] = {
388259,
395743,
395746,
395749,
395757,
395762,
395795,
395800,
395897,
395927,
},
["Rubbery Fish Head"] = {
388261,
},
["Blue-Covered Beanbag"] = {
388262,
},
["Iskaara Pack Sled"] = {
388263,
},
["Magical Chests of the Dragon Isles"] = {
388264,
},
["Buried Treasure and the Clues to Look For"] = {
388265,
},
["Send Event - Bellocq"] = {
388266,
},
["Second Hand Survey Tools"] = {
388267,
},
["Black Skitterbug"] = {
388268,
},
["Magically Bound Message"] = {
388270,
},
["Nefarian's Bulwark"] = {
388271,
},
["Lost Expedition Scout Packs"] = {
388272,
},
["Nefarian's Vengeance"] = {
388273,
},
["Extraction: Awakened Fire"] = {
388274,
},
["Wayfinder's Compass"] = {
388275,
},
["Cataloging Expeditions"] = {
388276,
},
["Intrepid Explorer"] = {
388278,
},
["Sturdy Expedition Shovel"] = {
388279,
},
["Extraction: Awakened Frost"] = {
388280,
},
["Extraction: Awakened Earth"] = {
388281,
},
["Extraction: Awakened Air"] = {
388282,
},
["Summon Ingot"] = {
388286,
388287,
},
["Test - Burning Chain"] = {
388289,
},
["[DND] Attempted to Reclaim Supplies"] = {
388298,
},
["Drying Out"] = {
388300,
},
["Savage Tear"] = {
388301,
},
["Raging Burst"] = {
388302,
388306,
388309,
},
["Titan Relics"] = {
388303,
},
["Frozen Trample"] = {
388305,
},
["OnLunkerr Handler (Harpooned!) (Pacify)"] = {
388307,
},
["Tablet 3 Ghost Killed Ping Summons [DNT]"] = {
388311,
},
["Tablet 3 Ping Summons [DNT]"] = {
388312,
},
["Kalec Glowy [DNT]"] = {
388313,
},
["Taivan is Moving"] = {
388315,
},
["Tinderbox"] = {
388319,
},
["Kalecgos' Aid"] = {
388320,
},
["Fractured Spires"] = {
388321,
388333,
},
["Summon Kalecgos' Mirror Image"] = {
388322,
},
["Keep Leather Ball Handy [DND]"] = {
388325,
},
["Taivan has Stopped"] = {
388326,
397183,
397201,
},
["Discard Ball [DND]"] = {
388327,
},
["Dragonrider's Cultivation"] = {
388330,
388338,
},
["Fragrant Plant Scent"] = {
388331,
},
["Overload - Hardened (DNT)"] = {
388336,
388394,
388554,
},
["Twilight Aegis"] = {
388343,
},
["Cosmetic Taxi Path Stalker"] = {
388344,
},
["Summon Lunker - Seereel"] = {
388351,
389394,
},
["Summon Lunker - Moth'go"] = {
388352,
389396,
},
["[DND] Temporary Elemental Vessel Turn In at AT"] = {
388372,
388419,
},
["Horrifying Screech"] = {
388374,
400057,
433728,
},
["Dragonrider's Compassion"] = {
388380,
},
["Tuskarr Punch"] = {
388383,
},
["Monotonous Lecture"] = {
388392,
},
["Pinned by Heavy Beam"] = {
388395,
},
["[DNT] Dead Marker"] = {
388397,
388422,
388423,
},
["[DNT] Remove Pinned by Heavy Beam"] = {
388404,
388405,
388406,
},
["Jump Into Pot"] = {
388417,
},
["Cast Away"] = {
388420,
388486,
388507,
388515,
388522,
388526,
388527,
},
["Coalescing Swells"] = {
388421,
},
["Ruinous Shroud"] = {
388431,
398817,
},
["Iskaara Soup"] = {
388434,
388441,
388442,
388443,
388444,
388445,
},
["Spirit of Sharing"] = {
388435,
388436,
388437,
388438,
388439,
388440,
},
["Stormcaller's Fury"] = {
388446,
388450,
388451,
388453,
398696,
398700,
},
["Flamethrower Torch"] = {
388464,
388465,
433178,
433433,
433707,
473036,
},
["Reapply Carrying Kit Aura and Stealth [DNT]"] = {
388466,
},
["Charred (DNT)"] = {
388470,
},
["Spark Banish - Visual Only"] = {
388476,
},
["Shaman 1 Kill Credit (DNT)"] = {
388482,
},
["Shaman 2 Kill Credit (DNT)"] = {
388483,
},
["Shaman 3 Kill Credit (DNT)"] = {
388484,
},
["Acorn Harvester"] = {
388487,
},
["Scared Dragonscale Researcher"] = {
388489,
},
["Rescuing Dragonscale Researcher"] = {
388490,
},
["Riding Along"] = {
388501,
390106,
390107,
390108,
390109,
390110,
417771,
422797,
423827,
423828,
423829,
427495,
427496,
428018,
428020,
428080,
440744,
440752,
440774,
456869,
474226,
},
["Treemouth's Festering Splinter"] = {
388503,
395175,
395178,
},
["Mending Proliferation"] = {
388508,
388509,
388510,
},
["Tea of Plenty"] = {
388517,
388524,
388525,
393988,
},
["Tea of Serenity"] = {
388518,
388519,
388520,
393460,
},
["Breaking Trap"] = {
388521,
},
["Dragons! [DNT]"] = {
388530,
396892,
},
["Send Event, 3A and 3B Accepted"] = {
388531,
},
["Kolgar holding drink [DNT]"] = {
388533,
},
["Player holding drink [DNT]"] = {
388534,
},
["Wild Flailing"] = {
388535,
388552,
449298,
449321,
449451,
},
["Swogsong"] = {
388538,
},
["Giant Roar"] = {
388542,
394362,
},
["Barkbreaker"] = {
388544,
},
["Bandaging Lubbins"] = {
388553,
},
["Simple Shot"] = {
388556,
},
["Tome of Unstable Power"] = {
388559,
388560,
388583,
389343,
391290,
432777,
433915,
433954,
433956,
433957,
433958,
434233,
},
["[DNT] Player Vehicle Summon"] = {
388561,
},
["Accumulating Mist"] = {
388564,
388566,
},
["Foal's Training Bow"] = {
388565,
},
["Branch Out"] = {
388567,
388622,
388623,
388624,
388625,
388626,
388630,
},
["Overload - Molten (DNT)"] = {
388570,
},
["Big Snowball"] = {
388573,
},
["Breaking Free (web)"] = {
388574,
},
["Meat Missiles"] = {
388575,
388584,
388605,
388971,
389273,
},
["[DNT] Push Quest - Siege on Dragonbane Keep"] = {
388576,
},
["Arcane Subterfuge [DNT]"] = {
388579,
},
["Claw Clamp"] = {
388585,
},
["Arcane Escape [DNT]"] = {
388586,
},
["Ride Along"] = {
388588,
388598,
388599,
388600,
388602,
422785,
427487,
427490,
428079,
440734,
440751,
440773,
456820,
474227,
},
["Gnoll Back Banner [DNT]"] = {
388589,
},
["Throw Riddle \"Treat\""] = {
388590,
},
["Mixing Riddle \"Treat\""] = {
388591,
},
["Peaceful Mending"] = {
388593,
},
["Binding Ice"] = {
388595,
388757,
388767,
388769,
389953,
389954,
389960,
},
["[PH] Skill Increase"] = {
388597,
},
["Echoing Reverberation"] = {
388604,
},
["[DNT] Decay Gnoll Beam"] = {
388607,
},
["MINI Projection Activates (Cosmetic)"] = {
388612,
},
["Ping Enemies"] = {
388613,
388614,
},
["Restoral"] = {
388615,
},
["Unujaak water bubble [DNT]"] = {
388617,
},
["Stormsoul"] = {
388621,
},
["Assign Vehicle"] = {
388627,
},
["Transport"] = {
388628,
392568,
},
["Passenger Override"] = {
388632,
},
["Volatile Current"] = {
388638,
388643,
388645,
388646,
388647,
388692,
389507,
389582,
389698,
389699,
},
["Regurgitated Sac of Swog Treasures"] = {
388639,
},
["Frosted Rimefin Tuna"] = {
388640,
},
["Recognize Iskaaran Fishing Net [DND]"] = {
388641,
},
["Delayed Cast Recognize Iskaaran Fishing Net [DND]"] = {
388642,
},
["Vicious Thrust"] = {
388644,
},
["Volatile Sapling"] = {
388654,
},
["Cosmetic - SitChairMed (Lower Body Anim Kit) - Breakable [DNT]"] = {
388655,
},
["Suited For Smithing"] = {
388658,
},
["Calming Presence"] = {
388664,
424526,
424530,
1234549,
},
["Channel: Sharpen Sword (T3) [DNT]"] = {
388666,
},
["Frozen Fangs"] = {
388669,
},
["Heavy Air"] = {
388671,
},
["Skyrider's Initiative"] = {
388672,
},
["Ferocity of Xuen"] = {
388674,
},
["Murloc"] = {
388675,
388678,
1291227,
1291228,
1291229,
1291230,
1292324,
},
["First bee warning [DNT]"] = {
388677,
},
["Elusive Mists"] = {
388681,
},
["Ready to Fire"] = {
388687,
},
["Greater Mrgrglhjorn"] = {
388689,
396963,
396965,
396966,
396968,
},
["Mush"] = {
388690,
},
["Hidden Key [DNT]"] = {
388693,
388995,
388999,
},
["Murloc Stampede"] = {
388694,
388695,
388719,
},
["Dragon Chair Object Activation [DNT]"] = {
388697,
},
["Frenzied Scuttle"] = {
388698,
388708,
388714,
},
["Ping Duckling Summons (This One Works) [DNT]"] = {
388700,
390141,
390143,
390146,
},
["Arcane Transference"] = {
388704,
},
["[DNT] Remove Quest Item"] = {
388705,
389528,
},
["Carrying Pelt Bundle"] = {
388709,
},
["Bewitching Bolt"] = {
388715,
},
["Water Vortex [DNT]"] = {
388718,
},
["[PH] Perception Increase"] = {
388723,
},
["Fish jump to net [DNT]"] = {
388725,
},
["[PH] Finesse Increase"] = {
388726,
},
["Trail Blazer"] = {
388729,
388733,
},
["Gorloc \"Treat\""] = {
388730,
},
["[DNT] Cosmetic Phase Aura - Drakonid"] = {
388732,
},
["[DNT] Brazier Necro Flame"] = {
388734,
},
["[DNT] Cosmetic Phase Aura - Djaradin"] = {
388736,
},
["[DNT] Brazier Soul Flame"] = {
388738,
},
["Pure Decay"] = {
388739,
393935,
},
["Ancient Concordance"] = {
388740,
389391,
},
["[DNT] I Am Pelt Bundle"] = {
388742,
},
["Arcane Inertia"] = {
388746,
388753,
388864,
},
["Kill Credit: Destroy Half Arch 1 [DNT]"] = {
388748,
},
["Kill Credit: Destroy Bone Pile [DNT]"] = {
388749,
},
["Kill Credit: Destroy Dragon Rubble [DNT]"] = {
388751,
},
["Kill Credit: Destroy Dragon Table 1 [DNT]"] = {
388752,
},
["10.0 Lowlands - Smoldering Perch - Q03 - Boss - Cygenoth Transformation (CCC)"] = {
388754,
},
["Soulseeker Arrow"] = {
388755,
},
["[DNT] Escape Rope"] = {
388756,
},
["Rogue Waves"] = {
388758,
388760,
388786,
388788,
},
["[DNT] Post Tyrhold Aura"] = {
388761,
},
["Vice Grip"] = {
388764,
1270432,
},
["Kill Credit: Destroy Half Arch 1a [DNT]"] = {
388765,
},
["Ride Ohuna"] = {
388766,
},
["Kill Credit: Destroy Dragon Table 2a [DNT]"] = {
388768,
},
["Oppressive Miasma"] = {
388770,
388773,
388777,
},
["Kill Credit: Destroy Dragon Brazier [DNT]"] = {
388771,
},
["Crabless"] = {
388774,
},
["[DNT] Granyth Energy"] = {
388776,
},
["[DNT] Granyth Energize (Fills in 27s)"] = {
388778,
},
["Way of the Crane"] = {
388779,
389325,
389328,
},
["Murloc Form"] = {
388780,
413808,
},
["Disarm Aura [DNT]"] = {
388783,
},
["Weapon Visual Kolgar [DNT]"] = {
388784,
},
["Weapon Visual Duroz [DNT]"] = {
388785,
},
["Quest Abandon: Climb (Dirt) (JDA)"] = {
388787,
},
["Dormant Lasher"] = {
388789,
},
["Doc Nanner's Urgent Message"] = {
388790,
},
["Maintain Aura: Doc Nanners [DNT]"] = {
388791,
},
["Despawn Instantly [DNT]"] = {
388792,
391010,
391355,
391364,
410665,
425520,
1279793,
},
["Kill Credit: Healed Whelp Interact"] = {
388793,
},
["Run Away [DNT]"] = {
388794,
391007,
391354,
391362,
410547,
425514,
1279782,
},
["Loaded with Pelt Bundle"] = {
388795,
},
["Draconic Recipe in a Bottle"] = {
388800,
},
["Aged Recipe in a Bottle"] = {
388802,
},
["Throw Ball Back [DND]"] = {
388803,
},
["Overjoyed"] = {
388805,
},
["Catch [DND]"] = {
388806,
},
["Storm Wall"] = {
388807,
388808,
},
["Grace of the Crane"] = {
388811,
},
["Vivacious Vivification"] = {
388812,
392883,
},
["Expeditious Fortification"] = {
388813,
},
["Ironshell Brew"] = {
388814,
},
["Arcane Enlargement"] = {
388818,
},
["Arcane Compaction"] = {
388819,
},
["Power Vacuum"] = {
388820,
388821,
388822,
454362,
},
["Cosmetic - Baby Turtle Sitting on a Log [DNT]"] = {
388823,
},
["Channel: Watering Plants [DNT]"] = {
388824,
425256,
},
["Ability Callout Arcane Eruption"] = {
388826,
},
["Enlightened Potential"] = {
388828,
},
["Explosive Elements"] = {
388829,
},
["Fury of Battle"] = {
388830,
},
["Osoria Speaks"] = {
388831,
},
["Scalding Flames"] = {
388832,
},
["Duck Standing on Turtle [DNT]"] = {
388833,
},
["Ability Callout Crystalline Roar"] = {
388834,
388836,
388837,
},
["Grieving Wail"] = {
388835,
},
["[DNT] Summon Flame Sentry"] = {
388838,
},
["Ability Callout Unleashed Destruction"] = {
388839,
},
["Ability Callout Player Death"] = {
388840,
388842,
},
["Spellbound Weapon"] = {
388841,
1270098,
},
["Widening Whirl"] = {
388846,
},
["Rapid Diffusion"] = {
388847,
},
["Crane Vortex"] = {
388848,
},
["Arcane Arrest"] = {
388851,
},
["Flashing Fists"] = {
388854,
},
["Miniature Singing Stone"] = {
388855,
388860,
388878,
388879,
388880,
388881,
396588,
},
["Touch of the Tiger"] = {
388856,
},
["Infuser Jump Charge"] = {
388859,
},
["RP Skip [DNT]"] = {
388861,
390125,
397821,
419704,
422749,
437087,
1287709,
},
["Chains of Mrgrlation"] = {
388869,
},
["[DNT] Decay Gnoll Creature Death"] = {
388871,
},
["Improved Detox"] = {
388874,
},
["Shell Cracker"] = {
388875,
},
["Kill Credit: Coneflower [DNT]"] = {
388890,
},
["Kill Credit: Shallowlily [DNT]"] = {
388891,
},
["Kill Credit: Water Vial [DNT]"] = {
388892,
},
["Arcane Stasis Cancel"] = {
388893,
},
["Brushing"] = {
388896,
1249545,
1249546,
1254957,
},
["Nokhudon Proving Grounds VO Cooldown Aura"] = {
388904,
},
["Whims of Fate"] = {
388905,
},
["Cleanup: Coneflower [DNT]"] = {
388907,
},
["Cleanup: Shallowlily [DNT]"] = {
388908,
},
["Severing Slash"] = {
388911,
388912,
},
["Stormie"] = {
388913,
},
["Push Potion [DNT]"] = {
388915,
},
["Playtest Teleport to Valdrakken"] = {
388916,
},
["Frozen Shroud"] = {
388918,
388920,
388949,
390306,
},
["Arcane Arrest Cancel"] = {
388919,
},
["Duroz Axe Stalker Appearance [DNT]"] = {
388921,
},
["Valdrakken Accord"] = {
388922,
},
["Burst Forth"] = {
388923,
},
["Stolen Totems"] = {
388926,
},
["Desperate Breath"] = {
388927,
},
["Nega-Jump"] = {
388928,
388936,
},
["Skewering Cold"] = {
388929,
389058,
389278,
389285,
389286,
},
["Writ of Critical Strike"] = {
388930,
},
["[DNT] Summon Riding Bakar"] = {
388932,
388938,
388989,
388990,
388992,
388994,
391838,
391839,
391841,
},
["Damage Taken Reduced by 90% [DNT]"] = {
388937,
1245524,
},
["Detected"] = {
388939,
},
["Vicious Ambush"] = {
388940,
388942,
388982,
388984,
},
["Weyrnrest 1st Time"] = {
388943,
},
["Siege on Dragonbane Keep"] = {
388945,
},
["Dragonriding World Quests"] = {
388947,
},
["Breaking the Ice"] = {
388948,
389317,
389319,
389323,
},
["Push Vessel [DNT]"] = {
388950,
},
["Uncontrolled Energy"] = {
388951,
},
["Bonus Supplies I"] = {
388955,
},
["Quest Line: Valdrakken Quest Line 1"] = {
388956,
},
["Riftbreath"] = {
388957,
388958,
388976,
},
["Community Feasts"] = {
388961,
},
["Foul Chomp"] = {
388962,
},
["Tuskarr Champion's Tales"] = {
388964,
},
["Everlasting Horn of Lavaswimming"] = {
388966,
},
["Quest Line: Valdrakken Quest Line 2"] = {
388967,
},
["Fishing Holes"] = {
388968,
},
["Nokhudon Proving Grounds Reaction Trigger - Low Health"] = {
388969,
},
["Nokhudon Proving Grounds Reaction Trigger"] = {
388970,
},
["Bonus Supplies II"] = {
388972,
},
["Call For Family"] = {
388974,
420776,
424701,
424787,
},
["Call Salamanther"] = {
388977,
},
["Ally of Dragons"] = {
388978,
},
["Titan-Touched Teleportation"] = {
388983,
390398,
},
["Fishing Caches"] = {
388985,
},
["Hit By \"Treat\" [DNT]"] = {
388986,
},
["Weapon Visual Duroz- Hand [DNT]"] = {
388987,
},
["Storm Blockade"] = {
388991,
389013,
389015,
},
["Alia Scene (DNT)"] = {
388993,
389004,
},
["Energy Eruption"] = {
388996,
},
["[DNT] Throw Ingots"] = {
389000,
},
["[DNT] Throw Ingot"] = {
389003,
},
["Irideus' Power Core"] = {
389005,
398052,
},
["Cancel Spells"] = {
389006,
},
["Credit: Attune the Power Core"] = {
389008,
},
["[DNT] Ping Angry Swog"] = {
389009,
},
["Kill Credit: Shallowlily Spawn [DNT]"] = {
389010,
},
["Kill Credit: Power Core Fully Attuned"] = {
389012,
},
["Odyn's Fury Modifier"] = {
389014,
},
["Wavelength Dissonance"] = {
389016,
},
["Return to Maruukai"] = {
389017,
},
["Day Blocker Aura [DNT]"] = {
389018,
},
["Bulletstorm"] = {
389019,
389020,
468880,
471419,
471574,
},
["Of Iskaara"] = {
389021,
},
["Power Core Fully Attuned"] = {
389023,
},
["Dragon Isle Champion's Tales"] = {
389024,
},
["Dual Weapon Visual Kolgar [DNT]"] = {
389025,
},
["Kill Credit: Stone With Hole [DND]"] = {
389026,
},
["Kill Credit: Strong Sea Kelp [DND]"] = {
389027,
},
["Toxic"] = {
389032,
425526,
},
["Primal Wind"] = {
389034,
},
["Spiteful Winds"] = {
389037,
389038,
389039,
},
["Summon Geode Chunks"] = {
389041,
389042,
389043,
},
["Incubating Seed"] = {
389049,
389053,
389311,
389329,
389331,
389334,
389520,
},
["Beginner's Luck"] = {
389051,
},
["Titan-Touched Portal"] = {
389057,
389127,
390400,
},
["[DNT] Summon Scale"] = {
389060,
},
["Helping Bands"] = {
389061,
},
["Kolgar Axe Stalker Appearance [DNT]"] = {
389062,
},
["Core at 20% - Start Conversation"] = {
389063,
},
["Core at 60% - Start Conversation"] = {
389064,
},
["Core at 100% - Start Conversation"] = {
389065,
},
["Apply Pull Button"] = {
389066,
},
["Pull! (cap)"] = {
389069,
},
["Kolgar Drink Beer [DNT]"] = {
389070,
},
["Trigger Summons and Cancel Hunting Party"] = {
389071,
},
["A Collection of Me"] = {
389072,
389087,
389091,
389115,
},
["Fire Hologram Recording"] = {
389073,
},
["Generous Goblin Grenade"] = {
389074,
},
["Zombified"] = {
389075,
413830,
},
["Chose Ale [DNT]"] = {
389076,
},
["Chose Wine [DNT]"] = {
389077,
},
["Chose Tea [DNT]"] = {
389078,
},
["Chose Fruity [DNT]"] = {
389079,
},
["Coin Explosion"] = {
389083,
389111,
},
["One Last Drink"] = {
389084,
389085,
},
["Bakar Bite"] = {
389086,
},
["Dragon Rider's Set"] = {
389088,
389102,
},
["Ice Hologram Recording"] = {
389089,
},
["Unbearable Odor"] = {
389090,
389107,
},
["Helping Bands Yank"] = {
389093,
},
["Wind Hologram Recording"] = {
389094,
},
["Earth Hologram Recording"] = {
389095,
},
["Cursed Frostbolt"] = {
389096,
},
["Cursed Arcane Bolt"] = {
389098,
},
["Kite Fall [DNT]"] = {
389100,
},
["Valthrux's Calamity"] = {
389101,
},
["Apply Power Core Button"] = {
389105,
},
["Kite Rope - Tuskarr [DNT]"] = {
389108,
},
["Razorwind Blessing"] = {
389114,
},
["Razorwind Talisman"] = {
389116,
},
["[DNT] End Story Ping"] = {
389121,
},
["Sheared"] = {
389122,
},
["Shearing"] = {
389123,
},
["Insert the Power Core"] = {
389124,
},
["Hornstrider Lasso"] = {
389130,
394296,
},
["Souls Freed Scene (DNT)"] = {
389132,
},
["Writ of Haste"] = {
389135,
},
["Writ of Mastery"] = {
389136,
},
["[DNT] End Story Ping - Scary"] = {
389137,
},
["Primalist Prison"] = {
389140,
389142,
389156,
},
["Fishing Net In Bounds [DNT]"] = {
389141,
},
["Echo of the Cave"] = {
389143,
},
["Blazing Torment"] = {
389144,
389148,
},
["Ottuk Ping [DNT]"] = {
389145,
},
["[DNT]Accelerated Aging"] = {
389147,
389299,
389309,
},
["Writ of Versatility"] = {
389151,
},
["Luring"] = {
389153,
394239,
},
["Butterfly Visual [DNT]"] = {
389155,
},
["Glacial Storm"] = {
389158,
389159,
389287,
389289,
},
["Create Nokhud Battlegear"] = {
389162,
397802,
397803,
},
["Timeless Sight"] = {
389165,
389169,
},
["Crab Visual [DNT]"] = {
389167,
},
["Nokhud Martial"] = {
389168,
},
["Firebreather's Cowl"] = {
389171,
389173,
},
["Hearty Musken Meal"] = {
389174,
},
["Blazing Essence"] = {
389175,
389233,
389235,
389236,
},
["Yucky"] = {
389177,
},
["Power Field"] = {
389180,
389181,
},
["Erratic Flames"] = {
389182,
389183,
389184,
389188,
391705,
},
["First Rune Touched (DNT)"] = {
389185,
},
["Rune Drawing (DNT)"] = {
389186,
},
["Kill Credit: Burden Console [DNT]"] = {
389189,
},
["Kill Credit: Vigilance Console [DNT]"] = {
389197,
},
["Kill Credit: Judgment Console [DNT]"] = {
389198,
},
["Gorloc Crystals"] = {
389199,
},
["White Bell Pigment"] = {
389200,
},
["Rapid Thaw"] = {
389204,
389205,
},
["[DNT] Transform"] = {
389206,
389207,
389208,
444613,
454707,
1300401,
},
["Frozen Portal Stone"] = {
389209,
},
["Summon Frozen Behemoth"] = {
389210,
389211,
389212,
},
["Leaping Flame"] = {
389213,
},
["Conjured Goods [DNT]"] = {
389215,
},
["Conjured Goods Stolen Area Trigger [DNT]"] = {
389216,
},
["[DNT] Bleeding Out"] = {
389217,
},
["Conjured Goods Stolen Proc [DNT]"] = {
389218,
},
["Containment Apparatus"] = {
389219,
},
["Gale Expulsion"] = {
389221,
},
["[DNT]Plant a Flower"] = {
389222,
389224,
389225,
389226,
389227,
389228,
389230,
389231,
},
["Conjured Goods Stolen Proc Event [DNT]"] = {
389223,
},
["Plant a Flower"] = {
389232,
389238,
},
["[DNT] Flower Planted"] = {
389237,
},
["[DNT] Sabellian Rep Turn-In"] = {
389241,
389256,
},
["Thunder Swipe"] = {
389242,
},
["Arcane Mana [DNT]"] = {
389248,
389252,
389340,
},
["Serrated Petals"] = {
389251,
389253,
},
["[DNT] Wrathion Rep Turn-In"] = {
389254,
389305,
},
["Wall Melted - Start Conversation"] = {
389259,
},
["[DNT]Give Fang Flap Fire Achievement"] = {
389265,
},
["IGC: Raszageth the Storm-Eater (Replay)"] = {
389281,
},
["[DNT] Incense Bowl"] = {
389282,
},
["Toss Toy Duck"] = {
389283,
389288,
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
["Voidtouched Horror"] = {
389307,
389310,
},
["Nullblast"] = {
389314,
1264295,
},
["[DNT] Yuma Stopped Walking"] = {
389315,
},
["[DNT] Teleport to Random Dragon Isles Location"] = {
389316,
389332,
389333,
389335,
389336,
389337,
389338,
389339,
389341,
389342,
389344,
389345,
389346,
389347,
389349,
389350,
389352,
389354,
389355,
390226,
},
["Ping Emberthal Summon Tablet 1 [DNT]"] = {
389318,
},
["Ping Emberthal Summon Tablet 2 [DNT]"] = {
389320,
},
["Ping Emberthal Summon Tablet 3 [DNT]"] = {
389321,
},
["Flickering Regression"] = {
389322,
401465,
},
["[DNT] Sound - Activate Test Sound Aura"] = {
389326,
},
["RP Scene Leymor Approach Convo"] = {
389330,
},
["Assassin Summon Spell Event Push"] = {
389348,
},
["RP Scene Leymor Defeat Convo"] = {
389351,
},
["[DNT] Teleport Target"] = {
389356,
},
["Echo of the Inferno"] = {
389363,
},
["RP Scene Azureblade Defeat Convo"] = {
389365,
},
["Fel Synergy"] = {
389367,
389372,
},
["RP Scene Books of Translocation Convo"] = {
389369,
},
["RP Scene Telash Defeat Convo"] = {
389370,
},
["RP Scene Umbrelskul Defeat Convo"] = {
389371,
},
["[DNT] I Am Sheep or Taivan"] = {
389373,
},
["RP Scene Wild Magic Convo"] = {
389374,
},
["3rd Year Experiment Octothorpe 302 Point 5"] = {
389375,
},
["[DNT] Summon Pickup"] = {
389377,
},
["Echo of the Depths"] = {
389378,
},
["RP Scene Telash Greywing Approach Convo"] = {
389379,
},
["RP Scene Umbreskul Approach Convo"] = {
389380,
},
["Harpoon MISSED"] = {
389381,
},
["RP Scene Azureblade Approach Convo"] = {
389382,
},
["[DNT] Kill Credit - Yak Milk Pudding Purchased"] = {
389383,
},
["Echo of the Heights"] = {
389384,
},
["Im'bunata's Blessing"] = {
389385,
},
["Emberthal Fire Channel [DNT]"] = {
389386,
},
["Magical Energy Field"] = {
389388,
},
["Im'bunata's Rage"] = {
389392,
389408,
395060,
},
["Money Fight!"] = {
389393,
},
["Standing on Riches"] = {
389399,
},
["Graceful Avoidance"] = {
389403,
389624,
389625,
389626,
},
["Regenerative Leech"] = {
389404,
389984,
389995,
389998,
},
["Homebound Speed"] = {
389405,
390001,
390002,
390004,
},
["Titan-Touched Draconium Deposit"] = {
389406,
},
["Primal Draconium Deposit"] = {
389409,
},
["Waking Stats"] = {
389410,
},
["Growing Crystals"] = {
389411,
},
["Hardened Draconium Deposit"] = {
389413,
},
["Spider Ambient Scene (DNT)"] = {
389415,
},
["Accelerated Agility"] = {
389416,
390112,
390113,
390114,
},
["Reserve of Intellect"] = {
389417,
390116,
390117,
390119,
},
["Sustained Strength"] = {
389419,
390120,
390121,
390122,
},
["Infurious Draconium Deposit"] = {
389420,
},
["Examine Explosives Clue (DNT)"] = {
389421,
},
["Yu'lon's Blessing"] = {
389422,
},
["Ohuna Companion"] = {
389429,
},
["Deterring Flame"] = {
389431,
},
["Create Spark of Ingenuity"] = {
389432,
391331,
},
["Curse of the Darktooth"] = {
389435,
},
["Ice Visual [DNT]"] = {
389436,
},
["Attuning the Power Core"] = {
389437,
},
["[DNT] Test - Wolf Mask"] = {
389440,
},
["Recalibrating..."] = {
389444,
1217248,
},
["New Core Installed"] = {
389445,
},
["Nullifying Pulse"] = {
389446,
454600,
},
["Warning Radius"] = {
389447,
},
["RP Scene Telash Defeat Teleport"] = {
389451,
},
["RP Scene Umbreskul Defeated Teleport"] = {
389452,
},
["Ice Power [DNT]"] = {
389453,
389454,
},
["[DNT] Teleporter to Academy - Area Trigger Visual"] = {
389455,
},
["Tower Teleport"] = {
389456,
},
["Surrounded by Magical Energy"] = {
389457,
},
["Draconium Seam"] = {
389458,
},
["Molten Serevite Deposit"] = {
389459,
},
["Rich Serevite Deposit"] = {
389460,
},
["Titan-Touched Serevite Deposit"] = {
389461,
},
["Primal Serevite Deposit"] = {
389462,
},
["Hardened Serevite Deposit"] = {
389463,
},
["Infurious Serevite Deposit"] = {
389464,
},
["Serevite Seam"] = {
389465,
},
["Steamy Romance Novel Signing [DNT]"] = {
389470,
},
["Hot Swog Toxin"] = {
389472,
389473,
389476,
},
["Aquanova"] = {
389474,
389475,
},
["Frozen Deluge"] = {
389477,
389482,
},
["Call the Beyond"] = {
389478,
},
["Plainsrunner's Breeze"] = {
389479,
390098,
390099,
390100,
},
["Rider's Reassurance"] = {
389480,
390102,
390103,
390104,
},
["Goal of the Searing Blaze"] = {
389481,
},
["Goal of the Rushing Winds"] = {
389483,
},
["Watcher's Loam"] = {
389484,
},
["[DNT] Spirit Form"] = {
389485,
},
["RP Scene Telash Defeated Teleport"] = {
389491,
},
["Headwind"] = {
389495,
},
["Spark of the Primals"] = {
389498,
390529,
390546,
390579,
392038,
},
["Mental Disjunction"] = {
389499,
},
["Dragonscale Expedition Insignia"] = {
389500,
389664,
395658,
396830,
},
["Red Dragonflight Pledge Pin"] = {
389501,
},
["Iskaara Tuskarr Insignia"] = {
389502,
389667,
395659,
396832,
},
["Bakar Companion"] = {
389503,
396532,
396648,
},
["Maruuk Centaur Insignia"] = {
389504,
389668,
395660,
396835,
},
["Rending Slice"] = {
389505,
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
["Arcane Flap"] = {
389509,
},
["Surrounded by Magic"] = {
389510,
},
["Bronze Dragonflight Pledge Pin"] = {
389512,
},
["Draconic Finesse"] = {
389513,
},
["Black Dragonflight Pledge Pin"] = {
389516,
},
["Heavy Hop"] = {
389517,
389524,
389529,
},
["Draconic Ingenuity"] = {
389519,
},
["Blue Dragonflight Pledge Pin"] = {
389521,
},
["Draconic Perception"] = {
389525,
},
["Stone Haymaker"] = {
389526,
},
["Enduring Scales"] = {
389527,
389535,
396590,
},
["Draconic Resourcefulness"] = {
389530,
},
["Scale Burst"] = {
389533,
434069,
},
["Fire Stomp"] = {
389534,
},
["Green Dragonflight Pledge Pin"] = {
389536,
},
["Burning Writ"] = {
389537,
390164,
390165,
390167,
390168,
396768,
},
["Kill Credit: Makko Journal Page"] = {
389538,
},
["Earthen Writ"] = {
389540,
390170,
390172,
390183,
390190,
396784,
},
["Sophic Writ"] = {
389542,
390215,
390216,
390217,
390219,
396791,
},
["Frozen Writ"] = {
389543,
390242,
390243,
390244,
390246,
396816,
},
["Wafting Writ"] = {
389546,
390247,
390248,
390249,
390251,
396818,
},
["Burning Devotion"] = {
389547,
390339,
390340,
390341,
390342,
390375,
396822,
},
["Earthen Devotion"] = {
389549,
390345,
390346,
390347,
390348,
396824,
},
["Sophic Devotion"] = {
389550,
390222,
390224,
390227,
390229,
396811,
},
["Frozen Devotion"] = {
389551,
390350,
390351,
390352,
390353,
396826,
},
["RTC: PAA (DNT)"] = {
389554,
},
["Wafting Devotion"] = {
389558,
390357,
390358,
390359,
390360,
396848,
},
["Bitter Ice"] = {
389560,
},
["Venomous Chomp"] = {
389564,
},
["[DNT] Shell basket"] = {
389565,
421372,
},
["Summon Lunker - Snufflegust"] = {
389566,
},
["Big Swipe"] = {
389567,
},
["Summon Lunker - Skald"] = {
389568,
},
["[DNT] Bazual Flying Knockback"] = {
389569,
},
["Herd Them Yourself!"] = {
389571,
389573,
},
["Close to Heart"] = {
389574,
389684,
},
["Generous Pour"] = {
389575,
389685,
},
["Profane Bargain"] = {
389576,
394747,
},
["Bounce Back"] = {
389577,
390239,
1271484,
},
["Resonant Fists"] = {
389578,
391400,
},
["Save Them All"] = {
389579,
390105,
},
["Cancel Herd Yourself"] = {
389580,
},
["Coaching"] = {
389581,
},
["[DNT]Goblin Wine Visuals"] = {
389585,
},
["[DNT] Orb Visual 2"] = {
389591,
},
["[DNT] Orb Visual 3"] = {
389593,
},
["[DNT] Yuma Turns Settogosa in to a Welp"] = {
389595,
},
["Kill Credit: Stone Fragment"] = {
389596,
},
["[DNT] Stubborn Ram Zone"] = {
389598,
},
["Kill Credit: Stone Fragment from HORNSWOG"] = {
389607,
},
["Abyss Walker"] = {
389609,
389614,
},
["Help from Above"] = {
389610,
},
["Little Friends"] = {
389611,
},
["Skybox Master"] = {
389622,
},
["Gorefiend's Resolve"] = {
389623,
},
["Shikaar Mentorship"] = {
389628,
},
["Relaxed"] = {
389629,
400592,
415842,
1269152,
1269167,
1269168,
1269170,
1269171,
},
["Soul-Eater's Gluttony"] = {
389630,
},
["Pitiful Whelp"] = {
389632,
},
["Soup Up"] = {
389635,
389642,
390128,
390150,
},
["[DNT] Drakonid Wearing Fancy Sunglasses"] = {
389639,
},
["Summon Bubbled Duckling 2 [DNT]"] = {
389646,
389647,
},
["Covered in Gore"] = {
389649,
395774,
},
["Master Handler"] = {
389654,
424558,
},
["Summon Bubbled Duckling 3 [DNT]"] = {
389656,
389657,
},
["Summon Bubbled Duckling 4 [DNT]"] = {
389658,
389661,
},
["Snake Bite"] = {
389660,
},
["Summon Bubbled Duckling 5 [DNT]"] = {
389662,
389663,
},
["Corrupted Missiles"] = {
389665,
389666,
},
["[DNT]Tina's Little Top Hat"] = {
389670,
},
["Corrupted Coil"] = {
389671,
},
["No More Friends"] = {
389672,
},
["Clenching Grasp"] = {
389679,
389681,
},
["Teleport Taken Ping Summons [DNT]"] = {
389680,
},
["Loc 2 Net 1 Controller Aura [DNT]"] = {
389689,
},
["Set Fishing Net [DNT]"] = {
389690,
},
["Collect Fishing Net [DNT]"] = {
389691,
},
["Extended Sigils"] = {
389697,
},
["Overload Molten Deposit"] = {
389700,
},
["Overload Hardened Deposit"] = {
389701,
},
["Overload Primal Deposit"] = {
389702,
},
["Overload Titan Deposit"] = {
389703,
},
["Overload Infurious Deposit"] = {
389704,
},
["Burnout Wave"] = {
389710,
},
["[DNT] Allow Shikaar Enabler"] = {
389712,
},
["Chains of Anger"] = {
389715,
},
["Tremendous Smash"] = {
389716,
},
["Crystallized Horror Spell [DNT]"] = {
389719,
},
["Calcified Spikes"] = {
389720,
391171,
},
["Extended Spikes"] = {
389721,
},
["Felfire Fist"] = {
389724,
1265751,
1265759,
},
["Cosmetic - SitHigh and Drink Breakable (10.0 Explorers Tankard)"] = {
389730,
},
["Crystal Remover"] = {
389731,
389735,
389739,
389740,
389742,
408430,
408432,
408433,
408436,
408437,
461178,
},
["Down in Flames"] = {
389732,
},
["Song of Life"] = {
389733,
393290,
393291,
393292,
393293,
},
["RTC: RTE (DNT)"] = {
389736,
},
["Destroy Evil"] = {
389737,
},
["Kill Credit: Watcher Log Create Item Only"] = {
389738,
},
["[DNT] Primalist Tomorrow Wave 01 Start"] = {
389744,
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
436533,
441562,
449004,
453050,
464288,
464289,
464675,
1252743,
1319262,
1319263,
1319264,
1319265,
1319266,
1319267,
1319268,
1326537,
},
["Strength of Arms"] = {
389757,
400198,
400803,
},
["[DNT] Primalist Tomorrow Wave 02 Start"] = {
389758,
},
["[DNT] Primalist Tomorrow Wave 03 Start"] = {
389759,
},
["[DNT] Primalist Tomorrow Wave 04 Start"] = {
389760,
},
["Malefic Affliction"] = {
389761,
389845,
},
["Illusion: Primal Mastery"] = {
389768,
390839,
},
["Disenchant Player"] = {
389769,
},
["Portal to Azure Vault Boss 02"] = {
389770,
},
["Cosmetic Aura: Lasso [DNT]"] = {
389771,
1270783,
},
["[DNT] Dissolve"] = {
389772,
419119,
1314282,
},
["Portal to Azure Vault Boss 03"] = {
389773,
},
["Dread Touch"] = {
389775,
389868,
},
["Cosmetic Aura: Rake [DNT]"] = {
389776,
},
["Illusion Sprig: Molten"] = {
389777,
},
["Poached Shark"] = {
389780,
},
["Illusory Adornment: Fire"] = {
389782,
390951,
393457,
},
["Pitch Black"] = {
389783,
},
["[DNT] Flying Aura"] = {
389784,
},
["Irideus Fragment"] = {
389785,
},
["Shortcut Portal"] = {
389786,
},
["Prey on the Weak"] = {
389788,
389806,
},
["Private Event"] = {
389793,
389795,
392679,
392680,
},
["Precise Sigils"] = {
389799,
389828,
},
["Start Timer [DNT]"] = {
389800,
401483,
},
["Sophic Amalgamation"] = {
389801,
390831,
},
["Cosmetic Aura: Jar [DNT]"] = {
389802,
},
["Heavy Tome"] = {
389804,
},
["Predatory Instincts"] = {
389808,
},
["Pyroclastic Ejection"] = {
389814,
389825,
389826,
389829,
389830,
389851,
389854,
},
["Sigil of Spite"] = {
389815,
389858,
389860,
390163,
},
["Curing Whiff"] = {
389817,
390896,
},
["Mending Breath"] = {
389818,
390941,
},
["Under Red Wings"] = {
389820,
},
["Carrying Runestone"] = {
389821,
403563,
},
["Uldaman: Push Dungeon Quest [DNT]"] = {
389822,
},
["[DNT] Hands on Hips!"] = {
389832,
},
["Cosmetic Aura: Watering Can [DNT]"] = {
389833,
394839,
},
["10.0 Dragonriding - Lithragosa Enable Passengers"] = {
389834,
},
["10.0 Dragonriding - Lithragosa Disable Passengers"] = {
389836,
},
["Kill Credit: Tuskarr Incense [DNT]"] = {
389837,
},
["Kill Credit: Fish Offering [DNT]"] = {
389838,
},
["[DNT] Dragonspawn Holding Paper - Breakable"] = {
389852,
},
["Facility Escape Door Close [DNT]"] = {
389857,
},
["Raining [DNT]"] = {
389862,
},
["Baby's Gore Burst [DNT]"] = {
389863,
},
["Ipko Spirit [DNT]"] = {
389864,
},
["Windrunner's Barrage"] = {
389866,
},
["Create Lure"] = {
389867,
389986,
},
["Bombardier"] = {
389880,
459859,
1311963,
},
["Serrated Shots"] = {
389882,
},
["Floating Rune"] = {
389883,
389884,
389885,
},
["Fire Burst (DNT)"] = {
389888,
389891,
389892,
389893,
389894,
},
["Lava Orb Summon (DNT)"] = {
389889,
},
["Obstructed Hornswog"] = {
389895,
},
["Broken Fishing Pole Stalker Appearance [DNT]"] = {
389897,
},
["Arcane Convergence"] = {
389898,
1226260,
1232413,
1232414,
1232415,
1232590,
1232596,
1232598,
1232645,
},
["[DNT] Risen Heroes Weapon Kill Credit"] = {
389901,
},
["Titan Prison Denergize"] = {
389925,
},
["Orb Visual Updater [DNT]"] = {
389939,
},
["[DNT] Clap Ping"] = {
389940,
},
["Summon Lunker (Future Feast, Poached)"] = {
389941,
},
["[DNT] Shock Water"] = {
389944,
},
["Recovering Lost Luggage [DNT]"] = {
389945,
},
["Arc Expulsion"] = {
389951,
390295,
},
["Illusion Despawn Visual [DNT]"] = {
389955,
},
["Hurt"] = {
389956,
},
["Summon Lunker (crab)"] = {
389961,
},
["[DNT] Fetter"] = {
389974,
},
["Mass Ignition"] = {
389979,
389980,
389981,
},
["Shocking Blow [NYI]"] = {
389982,
},
["[DNT] Ambush Event Conclusion"] = {
389983,
},
["Soulcrush"] = {
389985,
1242284,
},
["Primal Power"] = {
389987,
},
["[DNT] Grounding Spear"] = {
389989,
389993,
390494,
},
["[DNT] Summon Magic Broom"] = {
389990,
},
["Knowledge and Power"] = {
389991,
},
["Grim Reach"] = {
389992,
389996,
390097,
},
["[DNT] Create Thursday Item - Summon Fish - 1"] = {
389994,
},
["Shear Fury"] = {
389997,
},
["Scorching Vortex"] = {
389999,
},
["Motorcycle"] = {
390000,
},
["Frost Cyclone"] = {
390006,
390111,
390118,
},
["+4 Blacksmithing"] = {
390067,
},
["Berserker's Torment"] = {
390123,
},
["Scepter of Spectacle: Fire"] = {
390124,
390149,
391196,
},
["Ancient Waygate: Rusza'thar Reach"] = {
390126,
},
["Titan's Torment"] = {
390135,
},
["Blademaster's Torment"] = {
390138,
},
["Warlord's Torment"] = {
390140,
},
["Restless Hunter"] = {
390142,
390212,
},
["Volcanic Slam"] = {
390151,
},
["Convergence Blast"] = {
390153,
390208,
390214,
},
["Feasting Strikes"] = {
390162,
},
["Plague Mastery"] = {
390166,
},
["Burning Sweep"] = {
390169,
},
["Camp Antonidas Khadgar Meets Emberthal and Greywing"] = {
390174,
},
["[DNT] Ping Mushroom"] = {
390199,
},
["Shielding players [DNT]"] = {
390201,
},
["[DNT] Shrinking"] = {
390206,
},
["Frantic Sprint"] = {
390207,
390355,
390496,
390502,
390531,
390537,
390593,
391739,
},
["Activate Vault Rune [DNT]"] = {
390209,
},
["Overload Blood"] = {
390211,
},
["Freezing Claws"] = {
390223,
},
["Arcane Summons"] = {
390233,
},
["Scepter of Spectacle: Frost"] = {
390235,
390273,
391197,
},
["Ruptured Viscera"] = {
390236,
1247379,
1280645,
},
["Plant Mushroom"] = {
390237,
},
["Inactive Vault Rune [DNT]"] = {
390238,
},
["Eagle Training"] = {
390240,
390250,
},
["Poison-Tipped Spear"] = {
390245,
458425,
},
["Fungal Matter"] = {
390252,
},
["[DNT] Zorig goes home"] = {
390254,
},
["Trigger Explosives (DNT)"] = {
390257,
392616,
},
["Commander of the Dead"] = {
390259,
390260,
390264,
},
["Dragonriding Race Times"] = {
390261,
390429,
},
["Coil of Devastation"] = {
390270,
390271,
},
["Vile Contagion"] = {
390279,
},
["Enhanced Soar"] = {
390280,
390356,
390877,
390878,
392564,
},
["Resting with your Eagle"] = {
390281,
390282,
},
["Bubbled Duckling Weekly Blocker [DNT]"] = {
390284,
},
["Resting with your Falcon"] = {
390285,
},
["Water Emerge"] = {
390293,
441746,
},
["Shrinking Form"] = {
390300,
},
["Hardening Scales"] = {
390301,
397516,
},
["In Fishing Hole: Grimtusk [DNT]"] = {
390304,
},
["Arcane Disjunction"] = {
390305,
},
["Schedule Mail [DNT]"] = {
390307,
},
["Frigid Geysers"] = {
390323,
390327,
390328,
390331,
390332,
390333,
390334,
},
["Bird Intro Conversation"] = {
390325,
},
["Frigid Glaze"] = {
390326,
},
["Crankshot Blaster"] = {
390349,
},
["Breezy Companion"] = {
390363,
390391,
390395,
},
["[DNT] Apply Override"] = {
390369,
390477,
390729,
390733,
390737,
390741,
},
["Stabilizing Arcana"] = {
390372,
390728,
390732,
390736,
390740,
},
["Shake Jar"] = {
390374,
390478,
390503,
390726,
390727,
390730,
390734,
390738,
390742,
441961,
},
["Placeholder Talent"] = {
390376,
},
["Soar Enhancer Authorized"] = {
390379,
},
["[DNT] Titan Holographic Memory"] = {
390383,
397542,
},
["Ancient Orb Fragment"] = {
390384,
390461,
390462,
},
["Fury of the Aspects"] = {
390386,
397744,
431286,
},
["Cancel Drink Auras [DNT]"] = {
390387,
},
["Overload Elemental Herb"] = {
390392,
},
["Water Funnel [DNT]"] = {
390394,
},
["Waygate Energy"] = {
390396,
},
["Channel: Elemental Beam [DNT]"] = {
390402,
},
["10.0 Explorers - Ch1Q6 - NPCs Move for Ch2"] = {
390405,
},
["Dispel Conduit"] = {
390409,
},
["Controlled Decay"] = {
390418,
},
["Restored Titan Artifact"] = {
390420,
},
["Hail Decimation"] = {
390422,
390424,
390425,
390431,
390432,
390433,
394466,
394468,
394469,
394471,
394472,
394474,
},
["Frigid Petals"] = {
390423,
},
["10.0. Blues flying to Thladrazsuz (YGR) [DNT]"] = {
390426,
},
["Very Comfortable Pelt"] = {
390444,
},
["Begin Misty Vale Stage 2 Quests"] = {
390445,
},
["New friend"] = {
390446,
397178,
},
["Hall of Aspects Quest Accept Ping"] = {
390447,
},
["Activation Complete"] = {
390448,
},
["Spray Water [DNT]"] = {
390452,
1219703,
},
["Comfortable Pile of Pelts"] = {
390453,
},
["Titanic Shield"] = {
390454,
},
["Conversation: Zeppelin Master [DNT]"] = {
390455,
},
["Holding Crab [DNT]"] = {
390456,
},
["Titanic Speed"] = {
390457,
},
["Torrent Wielder"] = {
390458,
390459,
390517,
},
["Torrent Caller's Shell"] = {
390460,
390497,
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
["Glacial Claws"] = {
390469,
390470,
394479,
},
["Mark of the Arctic"] = {
390471,
390472,
},
["Chilling Effluence"] = {
390473,
},
["Add Vigor [DNT]"] = {
390475,
},
["Swift Dash"] = {
390481,
390485,
391738,
392592,
392629,
},
["Ancient Waygate: Skytop Observatory"] = {
390491,
},
["Cobalt Boost"] = {
390493,
},
["Venderthvan Name Override [DNT]"] = {
390495,
},
["Ancient Waygate: Vakthros"] = {
390498,
},
["Ancient Waygate: Algeth'era"] = {
390504,
},
["Wither and Decay"] = {
390508,
},
["[DNT] Entrance RP Convo"] = {
390510,
},
["Surging Earth"] = {
390511,
390512,
390513,
390514,
390541,
390542,
390543,
},
["Azure Arise"] = {
390516,
390618,
390621,
},
["Kill Credit: Watcher Log Collected + Create Item ALT"] = {
390519,
},
["[DNT] Hold Nezzie"] = {
390520,
},
["Ancient Waygate: Eon's Fringe"] = {
390522,
},
["Hot Flash"] = {
390533,
},
["Torrent Caller"] = {
390540,
},
["Surge Forward Highlight"] = {
390550,
},
["Skyward Ascent Highlight"] = {
390555,
},
["[DNT] Tremors - Targeting"] = {
390556,
},
["River Spout"] = {
390560,
391737,
},
["Diurna's Gaze"] = {
390561,
390569,
},
["Pet Saver Area Trigger"] = {
390562,
},
["The Clutchwarren"] = {
390573,
394212,
},
["Carrying Spear"] = {
390574,
},
["Paladin Hotfix Test A"] = {
390575,
390629,
},
["Paladin Hotfix Test B"] = {
390576,
390630,
},
["Goblin Landmine"] = {
390580,
398142,
401274,
401275,
},
["Exit Wrathion Check"] = {
390582,
},
["Logcutter"] = {
390583,
391736,
},
["Equip Spear"] = {
390585,
},
["Carrying Shield"] = {
390590,
},
["Monarch's Ritual Stone"] = {
390592,
390638,
390643,
390646,
390652,
390764,
390827,
390828,
390829,
390830,
390862,
390863,
390866,
390867,
390884,
390886,
390887,
390890,
},
["[DNT] Humanoid Holding Paper"] = {
390594,
},
["Web Cocoon"] = {
390609,
390791,
},
["Overload - Decay (DNT)"] = {
390611,
},
["Bone Frenzy"] = {
390613,
390624,
390805,
390819,
390836,
},
["From Darkness Comes Light"] = {
390615,
390617,
},
["Rhapsody"] = {
390622,
390636,
425500,
},
["Call to Action"] = {
390623,
},
["Ottuk Taming"] = {
390631,
},
["Improved Purify"] = {
390632,
},
["Seismic Outcry"] = {
390633,
396646,
},
["Grant +1 Currency: Renown 8"] = {
390634,
},
["Rain of Destruction"] = {
390635,
390639,
390647,
390683,
390688,
1297093,
1297102,
1297104,
1297105,
1297107,
1297118,
},
["Azure Archive Emberthal and Telash Meet Sindragosa"] = {
390637,
},
["Azure Faction"] = {
390640,
},
["Azure Fireworks"] = {
390641,
},
["Monolith Fist"] = {
390644,
394443,
396317,
428047,
},
["Grant +1 Currency: Renown 10"] = {
390645,
},
["Remove Pepper Override Spell [DNT]"] = {
390648,
},
["Resurgent Earth"] = {
390650,
390653,
},
["Unstable Crystal"] = {
390654,
},
["Stone Turtle's Blessing"] = {
390655,
},
["Grant +1 Currency: Renown 13"] = {
390656,
},
["Unstable Crystal (DNT)"] = {
390657,
},
["Grant +1 Currency: Renown 15"] = {
390658,
},
["Grant +1 Currency: Renown 17"] = {
390659,
},
["Exploding Arcana"] = {
390660,
},
["In Fishing Hole: Roaring Dragonsprings [DNT]"] = {
390662,
},
["In Fishing Hole: Tyrhold [DNT]"] = {
390663,
},
["In Fishing Hole: Burning Ascent [DNT]"] = {
390664,
},
["Grant +1 Currency: Renown 20"] = {
390665,
},
["Grant +1 Currency: Renown 23"] = {
390666,
},
["Spell Warding"] = {
390667,
},
["Improved Fade"] = {
390670,
},
["Monolith Rubble"] = {
390672,
390673,
394446,
394448,
396318,
396320,
428061,
428063,
},
["Tectonic Hunt"] = {
390678,
390679,
390680,
390681,
390801,
394430,
394431,
394432,
394433,
394434,
},
["Bright Pupil"] = {
390684,
},
["Painful Punishment"] = {
390686,
},
["Volatile Spark"] = {
390690,
},
["Loc 2 Net 2 Controller Aura [DNT]"] = {
390694,
},
["Loc 3 Net 1 Controller Aura [DNT]"] = {
390695,
},
["Loc 3 Net 2 Controller Aura [DNT]"] = {
390698,
},
["Loc 4 Net 1 Controller Aura [DNT]"] = {
390699,
},
["Loc 4 Net 2 Controller Aura [DNT]"] = {
390700,
},
["Loc 5 Net 1 Controller Aura [DNT]"] = {
390701,
},
["Loc 5 Net 2 Controller Aura [DNT]"] = {
390702,
},
["Meaty Stem"] = {
390703,
},
["Hydro Life Seed"] = {
390704,
},
["Twilight Equilibrium"] = {
390705,
390706,
390707,
},
["Flamerift"] = {
390715,
390717,
394832,
},
["Flamescale Tarasek"] = {
390716,
},
["Extra Net - Roaring Dragonsprings"] = {
390723,
},
["Overload - Frozen (DNT)"] = {
390748,
},
["Overload - Frigid (DNT)"] = {
390751,
390754,
390768,
390769,
},
["Overloaded Frost"] = {
390758,
},
["Turtle's Ritual Stone Earth Check"] = {
390762,
},
["Thunderous Energy"] = {
390763,
390817,
},
["Mammoth Crush"] = {
390766,
},
["Blessed Recovery"] = {
390767,
390771,
},
["Void Summoner"] = {
390770,
391218,
},
["Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390773,
},
["[DNT] Teleport to Camp Aylaag A"] = {
390774,
},
["[DNT] Teleport to Camp Aylaag B"] = {
390775,
},
["[DNT] Teleport to Camp Aylaag C"] = {
390776,
},
["Azure Archives Sindragosa and Telash Argue"] = {
390779,
},
["Primal Turtle's Shell"] = {
390785,
},
["Electric Spittle"] = {
390788,
},
["Summon Lunker - Primal Ice Bear"] = {
390789,
},
["10.0 Unique - Azure Span - Tuskarr - Triggered - Elite - Ice Bear (PN)"] = {
390793,
},
["Cancel Aura - Blue Dragonflight over Archives Trigger Aura [DNT]"] = {
390795,
},
["Primal Avatar Cosmetic"] = {
390796,
},
["[DNT] Summon Spiderlings"] = {
390797,
390803,
456121,
463812,
},
["Destroy Quest Item: Renown 8"] = {
390799,
},
["Rammed"] = {
390804,
},
["Destroy Quest Item: Renown 10"] = {
390807,
},
["Volatile Flameblood"] = {
390808,
392997,
},
["Destroy Quest Item: Renown 13"] = {
390810,
},
["Destroy Quest Item: Renown 15"] = {
390812,
},
["Destroy Quest Item: Renown 17"] = {
390813,
},
["Destroy Quest Item: Renown 20"] = {
390814,
},
["Destroy Quest Item: Renown 23"] = {
390815,
},
["Anim Replace [DNT]"] = {
390816,
1239425,
},
["Create Imitation Crab [DNT]"] = {
390820,
},
["Mighty Pounce"] = {
390821,
390822,
391733,
},
["Runed Draconium Rod"] = {
390823,
},
["Overload - Windswept (DNT)"] = {
390824,
390841,
390843,
},
["Runed Khaz'gorite Rod"] = {
390825,
},
["Expiation"] = {
390832,
390844,
},
["Turtle's Ritual Stone Fire Check"] = {
390833,
},
["Primal Rend"] = {
390834,
391734,
},
["Flame Turtle's Blessing"] = {
390835,
},
["Primal Turtle's Rage"] = {
390838,
},
["Pincer Poison"] = {
390840,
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
["Khadgar's Disenchanting Rod"] = {
390855,
},
["Invigorating Spores"] = {
390856,
415252,
415375,
415377,
415383,
},
["[DNT] Drake Grotto WQ - 1 - Kill Credit"] = {
390857,
},
["Summon Lunker - Primal Water Elemental"] = {
390858,
},
["Event Ping [DNT]"] = {
390859,
},
["Uplifted"] = {
390860,
},
["Wing Flurry"] = {
390861,
466820,
466840,
},
["Turtle's Ritual Stone Water Check"] = {
390868,
},
["Sea Turtle's Blessing"] = {
390869,
},
["Dance! [DNT]"] = {
390870,
390871,
390901,
},
["Rotten Graspers"] = {
390873,
390940,
},
["Opening Satchel"] = {
390875,
},
["Iskaara Watergliders"] = {
390876,
},
["Healing Chorus"] = {
390881,
390885,
},
["[DNT] Throw Net - Override Button"] = {
390882,
},
["Elemental Invigoration"] = {
390891,
},
["Forgesweep"] = {
390892,
390897,
},
["Turtle's Ritual Stone Wind Check"] = {
390898,
},
["Wind Turtle's Blessing"] = {
390899,
},
["Throw Bouquet"] = {
390907,
427700,
},
["Lingering Charge"] = {
390911,
},
["Detonation Seeds"] = {
390912,
390915,
},
["Vile Volley"] = {
390916,
390922,
390923,
390924,
392135,
395654,
},
["Primal Turtle's Touch"] = {
390917,
},
["Seed Detonation"] = {
390918,
454312,
},
["Shocking Burst"] = {
390920,
390921,
397341,
},
["Summon Cinder Hound 2"] = {
390928,
390931,
},
["Summon Cinder Hound 3"] = {
390929,
},
["Gale Claws"] = {
390930,
},
["Slippy Spittle"] = {
390934,
391740,
},
["[DNT] Spell Active Aura - Eclipse Lake WQ 02"] = {
390935,
},
["Primal Turtle's Wish"] = {
390936,
},
["[DNT] Watergliders - Override Button"] = {
390937,
},
["Agitation"] = {
390938,
},
["Summon Lunker (Future Feast)"] = {
390939,
},
["Darting Sting"] = {
390942,
390944,
},
["Electric Cataclysm"] = {
390943,
390957,
390958,
390959,
390960,
390963,
390965,
391036,
},
["[DNT] Carefree Drakerider Rider"] = {
390945,
},
["Frozen Channel: Read Floating Book (Dragon) (BlueFX) [DNT]"] = {
390946,
},
["Orison"] = {
390947,
},
["Dragonriding: Reset [DNT]"] = {
390950,
},
["Splashing Magma"] = {
390952,
390953,
390955,
390969,
390970,
},
["Crisis Management"] = {
390954,
},
["[DNT] Cancel Spells - Eclipse Lake WQ 02"] = {
390966,
},
["Prismatic Echoes"] = {
390967,
},
["Starving Frenzy"] = {
390968,
},
["Break Chains (DNT)"] = {
390973,
},
["Primal Invocation"] = {
390975,
390986,
391075,
391076,
391122,
},
["Reticle [DNT]"] = {
390976,
},
["Prayers of the Virtuous"] = {
390977,
},
["Pontifex"] = {
390980,
390989,
},
["[DNT] Cancel Net - Eclipse Lake WQ 02"] = {
390985,
},
["Shattering Earth"] = {
390990,
390997,
},
["Lightweaver"] = {
390992,
390993,
},
["Voice of Harmony"] = {
390994,
},
["RTC [DAO] Dracthyr Arrive at Orgrimmar [DNT]"] = {
390998,
},
["RTC [DAS] - Dracthyr Arrive at Stormwind [DNT]"] = {
390999,
},
["Summon Decaylets"] = {
391002,
391003,
},
["Refusal to Die"] = {
391006,
},
["Herald's Urgent Message"] = {
391008,
},
["Maintain Aura: Herald Flaps [DNT]"] = {
391009,
},
["Corsair"] = {
391012,
},
["Frigid Torrent"] = {
391019,
391020,
391021,
391022,
395873,
},
["Somewhat-Stabilized Arcana"] = {
391023,
391025,
},
["Arcana Orb"] = {
391024,
},
["Stormcloud Barrier"] = {
391031,
},
["Primal Claws"] = {
391037,
393617,
},
["Localized Blizzard"] = {
391038,
},
["Converging Atmosphere"] = {
391039,
391040,
},
["Channel: Earth Orb [DNT]"] = {
391041,
},
["Ohn'ir Windsage's Hearthstone"] = {
391042,
},
["Razorwhirl"] = {
391043,
391044,
},
["Dreadful Bleeding"] = {
391045,
},
["Pistol"] = {
391046,
391819,
},
["Happy Tuskarr Palooza"] = {
391048,
391067,
391069,
391070,
391071,
391072,
391073,
391074,
},
["Tempest Stormshield"] = {
391050,
391130,
1306373,
1306375,
1310355,
1310361,
1310363,
1311769,
},
["Earthen Ring"] = {
391051,
},
["Happy Tuskarr Fish Palooza"] = {
391052,
391053,
391059,
391060,
391061,
391062,
391063,
391064,
391065,
},
["Beast Tamer"] = {
391080,
391349,
401913,
401924,
},
["Preserving Sprout"] = {
391081,
},
["Fragmented Memory Missile [DNT]"] = {
391087,
},
["Refine Herbs - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
391088,
438811,
},
["Refine Herbs - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
391089,
438812,
},
["Large Splash"] = {
391091,
391629,
414626,
},
["Damage Selection"] = {
391096,
418124,
},
["Puncturing Impalement"] = {
391098,
391788,
},
["Dark Evangelism"] = {
391099,
},
["Avoid Selection"] = {
391100,
},
["Push Snowball"] = {
391103,
},
["Taking Axe"] = {
391105,
},
["Dreadful Presence"] = {
391107,
445268,
445275,
1258804,
1288624,
1288635,
},
["Cancel Axe [DNT]"] = {
391108,
},
["Duroz Axe Stalker Appearance 2 [DNT]"] = {
391111,
},
["Cutting Winds"] = {
391113,
391114,
391116,
391741,
},
["Protection of the Fallen Dragons"] = {
391117,
392255,
},
["Spellfrost Breath"] = {
391118,
391120,
},
["[DNT] Snowball Size"] = {
391119,
},
["Cutting Winds [DNT]"] = {
391121,
},
["Piercing Shadows"] = {
391125,
391128,
1316791,
1316802,
1316803,
1316804,
1316805,
},
["Conversation Aura: Talk/Cheer/Laugh [DNT]"] = {
391126,
},
["Conversation Aura: Talk/Laugh [DNT]"] = {
391127,
},
["[DNT] Area Aura - Drake Grotto"] = {
391131,
},
["Supreme Invocation"] = {
391132,
},
["Fish Bolts Away (cosmetic)"] = {
391135,
},
["Shoulder Slam"] = {
391136,
391143,
436652,
},
["[DNT] Centaur Chef's Hat"] = {
391139,
},
["Fish Bolts Away (cosmetic, lava)"] = {
391141,
},
["Zealot's Paragon"] = {
391142,
},
["[DNT] Dryad Waiter"] = {
391145,
},
["[DNT] Destroy Snowball"] = {
391146,
391342,
},
["Obsidian Egg Clutch"] = {
391148,
391155,
395437,
},
["[DNT] Tremor"] = {
391149,
391150,
},
["[DNT] Free Guard - Ping"] = {
391153,
},
["Rolling Ball"] = {
391157,
391360,
},
["Obsidian Whelp"] = {
391162,
391163,
391164,
391167,
391168,
391169,
391317,
391332,
391334,
395439,
},
["Bisquius Visual [DNT]"] = {
391170,
},
["[DNT] Kill Credit - Rebellious Cliffs WQ"] = {
391173,
},
["Berserk: Heart of the Lion"] = {
391174,
},
["Cosmetic - Hold Meat"] = {
391175,
},
["Enchanted Writhebark Wand"] = {
391176,
},
["Ancient Flame Volley"] = {
391177,
391180,
391182,
},
["Torch of Primal Awakening"] = {
391179,
},
["Landing RTC Blocker Aura [DNT]"] = {
391181,
},
["[DNT] Area Painting Aura - Rebellious Cliffs"] = {
391183,
},
["Landing RTC Blocker Aura Cancel [DNT]"] = {
391184,
},
["Primal Invocation Extract"] = {
391185,
},
["Stir"] = {
391187,
391188,
391190,
},
["Whelp Flame"] = {
391193,
395315,
411735,
},
["Boil"] = {
391195,
},
["Obsidian Egg Transform"] = {
391199,
391201,
},
["Seismic Ruptures"] = {
391204,
391206,
391217,
391220,
467066,
},
["[DNT] Icy Boulder"] = {
391207,
},
["Revitalizing Prayers"] = {
391208,
},
["Ping Obsidian Whelp"] = {
391210,
391211,
391212,
},
["[DNT] Storms - Not Valid For Storms"] = {
391219,
},
["Attune with Fallingwater"] = {
391222,
},
["Seated (Med Chair) Talk>Talk [DNT]"] = {
391224,
},
["Conversation Aura: Seated Talk/Exclamation [DNT]"] = {
391225,
},
["Begin Ritual Position [DNT]"] = {
391227,
},
["Maddening Touch"] = {
391228,
391232,
},
["Exclamation>Yes (Seated Med Chair) [DNT]"] = {
391229,
},
["Tarjin's Wrath"] = {
391231,
},
["Divine Service"] = {
391233,
},
["Limited Immortality Device"] = {
391239,
},
["Limited Immortality"] = {
391241,
397013,
},
["Supply-Laden"] = {
391245,
},
["Find Supply Laden Humanoids (DNT)"] = {
391248,
},
["Roll For Supply Laden (DNT)"] = {
391249,
391250,
391258,
391259,
},
["Engine of Tyr Electrified"] = {
391252,
},
["Hearty"] = {
391254,
},
["Find Supply Laden Beasts  (DNT)"] = {
391256,
},
["Throw Orb [DNT]"] = {
391262,
},
["Ice Hole Freezing [DND]"] = {
391263,
},
["Wounded 30%"] = {
391266,
},
["Earth Smite"] = {
391268,
391269,
},
["Honed Reflexes"] = {
391271,
1271964,
},
["Icy Tempest"] = {
391272,
391376,
391425,
},
["Accelerated Blade"] = {
391275,
},
["Generic - Scale NPC by 70%"] = {
391276,
},
["[DNT] Snowman!"] = {
391277,
},
["Dracthyr Starting Experience - Stormwind Gate Scene Cancel [DNT]"] = {
391278,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene Cancel [DNT]"] = {
391279,
},
["Unchecked Energy"] = {
391280,
392086,
},
["Tormented Spirits"] = {
391284,
},
["Thunderstruck Armor"] = {
391285,
},
["Slipping Hazard"] = {
391287,
},
["Pain of Death"] = {
391288,
391371,
},
["Merithra's Offering"] = {
391289,
},
["Whelp Singed"] = {
391292,
391533,
411734,
},
["Time Breaching Claw"] = {
391293,
},
["Harnessed Shadows"] = {
391296,
},
["Catharsis"] = {
391297,
391314,
391321,
405029,
},
["Crystalline Shatter"] = {
391302,
},
["Elemental Shatter"] = {
391304,
},
["Infused Fallout"] = {
391306,
391592,
396351,
396412,
396538,
},
["Spawn Cathan Nearby"] = {
391307,
},
["Building Breeze"] = {
391311,
},
["Wrapped Up In Weaving"] = {
391312,
},
["Swooping Dive"] = {
391313,
391707,
391725,
},
["Painbreaker's Psalm"] = {
391316,
391318,
391320,
},
["Explosive Reaction"] = {
391322,
396365,
},
["Nokhudon Proving Grounds VO Cooldown Aura Player Death"] = {
391325,
},
["Seismic Volley"] = {
391326,
391328,
391329,
391333,
391856,
391858,
391859,
},
["Camp Antonidas Primalist Attack Teleport"] = {
391335,
},
["Lunacy"] = {
391338,
},
["Empowered Renew"] = {
391339,
430538,
},
["Call Obsidian Whelp"] = {
391340,
},
["Powerful Gust"] = {
391341,
},
["The Boulder[DNT]"] = {
391343,
},
["[DNT] Snowball Periodic Scale"] = {
391344,
},
["The Boulder"] = {
391346,
391350,
391666,
391670,
391678,
391684,
391742,
},
["Rip and Tear"] = {
391347,
468633,
1214614,
1231388,
1240436,
1287650,
},
["Side Platform Knockback Target"] = {
391351,
},
["Receiving Fallingwater Boon Cancel"] = {
391352,
},
["Plowed"] = {
391353,
431283,
},
["Message from the Maruuk"] = {
391357,
},
["Maintain Aura: Hunting Bird [DNT]"] = {
391358,
},
["[test] Fire Breath RTPC"] = {
391361,
},
["Message from Iskaara"] = {
391365,
},
["Maintain Aura: Rowie [DNT]"] = {
391366,
},
["Rapid Recovery"] = {
391368,
},
["Camouflage Visual"] = {
391372,
},
["Apply Button for Creating the Spark"] = {
391373,
},
["[DNT] Conditioned Shiny Visual"] = {
391375,
391377,
391379,
},
["Desperate Times"] = {
391381,
},
["Hardened Soles"] = {
391383,
},
["Magmatic Pyre"] = {
391384,
},
["Molten Tear"] = {
391385,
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
["Weapon Visual Kolgar 2 [DNT]"] = {
391394,
},
["Erratic Felheart"] = {
391397,
},
["Bloodshot"] = {
391398,
},
["Surge of Insanity"] = {
391399,
409129,
},
["Mind Flay: Insanity"] = {
391401,
391403,
},
["Coated in Decay"] = {
391404,
391463,
},
["Kolgar Conditional Transform [DNT]"] = {
391405,
},
["Hochenblume"] = {
391406,
},
["[test] Empowered Spells RTPC v2"] = {
391408,
},
["Jadefire Harmony"] = {
391412,
},
["Gnoll Back Banner x3 [DNT]"] = {
391413,
},
["Sea's Grasp"] = {
391414,
461781,
},
["Lush Hochenblume"] = {
391415,
},
["[DNT] Salute!"] = {
391416,
1316701,
},
["Ocean's Motion"] = {
391417,
391426,
391744,
461784,
},
["Loreweaver's Shield TBD"] = {
391420,
},
["Ocean's Motion[DNT]"] = {
391422,
},
["Windswept Hochenblume"] = {
391431,
},
["Saxifrage"] = {
391441,
},
["[DNT] Gelikyr Overlook Ice Beam"] = {
391442,
},
["Wrath of the Sea[DNT]"] = {
391443,
391573,
461801,
},
["Bubble Poppy"] = {
391444,
},
["Wrath of the Sea"] = {
391445,
391449,
461785,
461789,
},
["Writhebark"] = {
391447,
},
["Pick Renown Quest Giver Maintain Aura [DNT]"] = {
391448,
},
["Summoned Card"] = {
391451,
},
["Palate Cleanser"] = {
391453,
},
["Wrath of the Sea [DNT]"] = {
391455,
391456,
391462,
391464,
391465,
391466,
391467,
391468,
391469,
391478,
391483,
391484,
391486,
391487,
391490,
391494,
391569,
},
["Lava Empowerment"] = {
391457,
},
["Sanguine Ground"] = {
391458,
391459,
},
["Frigid Hochenblume"] = {
391460,
},
["Slightly Icy Crystal"] = {
391461,
},
["Shattering Blow"] = {
391470,
},
["Cleansing Spores"] = {
391471,
391577,
414883,
414884,
},
["Tavio Fishing Gear Crafting"] = {
391473,
},
["Area Trigger Death Count TEST"] = {
391474,
},
["Obsidian Inhale"] = {
391482,
},
["Cancel Maintain Auras [DNT]"] = {
391485,
1279784,
},
["Reactive Dust"] = {
391488,
391570,
},
["Obsidian Inhale Trigger"] = {
391489,
},
["Rugged Slam"] = {
391491,
},
["Decayed Hochenblume"] = {
391492,
},
["Smoldering Ore"] = {
391493,
},
["Titan-Touched Hochenblume"] = {
391496,
},
["Whelp Blast"] = {
391497,
411736,
},
["Infurious Hochenblume"] = {
391498,
},
["Infurious Saxifrage"] = {
391499,
},
["Decayed Saxifrage"] = {
391500,
},
["Frigid Saxifrage"] = {
391501,
},
["Lush Saxifrage"] = {
391502,
},
["Titan-Touched Saxifrage"] = {
391503,
},
["Windswept Saxifrage"] = {
391504,
},
["Infurious Bubble Poppy"] = {
391505,
},
["Infurious Writhebark"] = {
391506,
},
["Decayed Bubble Poppy"] = {
391507,
},
["Decayed Writhebark"] = {
391508,
},
["Frigid Bubble Poppy"] = {
391509,
},
["Frigid Writhebark"] = {
391510,
},
["Lush Bubble Poppy"] = {
391511,
},
["Lush Writhebark"] = {
391512,
},
["Titan-Touched Bubble Poppy"] = {
391513,
},
["Titan-Touched Writhebark"] = {
391514,
},
["Windswept Bubble Poppy"] = {
391515,
},
["Windswept Writhebark"] = {
391516,
},
["Hunting Cheetah"] = {
391522,
391575,
},
["Escaping Cheetah"] = {
391523,
391579,
391580,
},
["Annoying Protowhelp: Target Selector [DNT]"] = {
391524,
},
["Algeti's Gaping Maw"] = {
391525,
},
["Annoying Protowhelp"] = {
391526,
},
["Superior Camouflage"] = {
391529,
},
["Fire Breath: Target Selector [DNT]"] = {
391530,
417199,
},
["Cut Hand"] = {
391531,
},
["Ambush Cover"] = {
391532,
},
["Resetting Trap"] = {
391536,
},
["Ashamane's Guidance"] = {
391538,
391548,
421440,
421442,
1244546,
},
["Poison Eruption"] = {
391539,
391611,
391617,
},
["[DNT] [IGC] Return to the Seat of the Aspects"] = {
391543,
},
["March of Darkness"] = {
391546,
391547,
},
["Overload Titan-Touched Herb"] = {
391557,
},
["Overload Infurious Herb"] = {
391558,
},
["Overload Windswept Herb"] = {
391560,
},
["Overload Frigid Herb"] = {
391562,
},
["Fishing (Tuskarr Pole + Giant Bobber) [DNT]"] = {
391563,
},
["Overload Decayed Herb"] = {
391564,
},
["Insidious Chill"] = {
391566,
391568,
},
["Oblivious"] = {
391567,
},
["Gloom Ward"] = {
391571,
},
["Draconic Tincture"] = {
391574,
391662,
},
["Reduced Aggro Aura"] = {
391576,
},
["[DNT] RP Combat aura - periodic"] = {
391583,
},
["Despawn Ice"] = {
391587,
},
["Lit [DNT]"] = {
391588,
},
["Coal-Fired Rib Rack"] = {
391589,
},
["Charred Porter"] = {
391590,
},
["Lemon Silverleaf Tea"] = {
391594,
411178,
},
["Cinna-Cinderbloom Tea"] = {
391596,
},
["Nascent Ruby Egg"] = {
391597,
391604,
391606,
391607,
394417,
394418,
394419,
394421,
394422,
},
["[DNT] Start PT Chest Scenario"] = {
391598,
},
["[DNT] Spawn PT Lootable Chest"] = {
391601,
},
["Aruunem Berrytart"] = {
391603,
},
["Budget Centaur Costume"] = {
391605,
391608,
},
["Create Concentrated Primal Infusion"] = {
391609,
},
["Binding Winds"] = {
391610,
},
["Static Buildup"] = {
391612,
},
["Stonetalon Bloom Skewer"] = {
391615,
},
["Druidic Dreamsalad"] = {
391618,
412533,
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
["Transports - Crew Runs On (DNT)"] = {
391623,
391691,
},
["Rare Vintage Arcwine"] = {
391624,
},
["Shade's Breath"] = {
391625,
},
["Captain's Caramelized Catfish"] = {
391626,
},
["Dust Kick-up"] = {
391627,
},
["Mantis Shrimp Cocktail"] = {
391628,
},
["KC: Campfire [DNT]"] = {
391630,
},
["Venrik's Goat Milk"] = {
391635,
412535,
},
["[DNT] Dust Kick-up Passenger"] = {
391636,
},
["Essence of Solethus's Shade"] = {
391637,
},
["[DNT] Cancel Dust Kick-up Passenger"] = {
391638,
},
["[DNT] Start PT Timer"] = {
391640,
},
["Seared Sea Mist Noodles"] = {
391641,
},
["Fried Emperor Wraps"] = {
391643,
},
["Frostbite's KC: Campfire Catch Up Aura [DNT]"] = {
391644,
},
["Roquefort-Stuffed Peppers"] = {
391645,
412536,
},
["Channel: Red Magic [DNT]"] = {
391646,
},
["Channel: Red Magic Enchant [DNT]"] = {
391647,
},
["Bulletslinger"] = {
391648,
},
["Sticky Bombs"] = {
391650,
404439,
404442,
1262384,
1321570,
},
["Quickfire"] = {
391651,
},
["Ancient Waygate: Shady Sanctuary"] = {
391652,
},
["Picante Pomfruit Cake"] = {
391653,
412537,
},
["Channel: Red Magic - Moving [DNT]"] = {
391654,
},
["[DNT] Elemental Spawn"] = {
391655,
394534,
},
["Ravenberry Panacotta Delight"] = {
391657,
},
["Picking Up Draconic Tincture"] = {
391658,
},
["Ice Flow"] = {
391659,
},
["Stalagmite"] = {
391660,
},
["Channel: Carry Bookstack [DNT]"] = {
391661,
391663,
},
["Moira's Choice Espresso"] = {
391664,
},
["[DNT] Squish Bug"] = {
391665,
},
["Throw Draconic Tincture"] = {
391667,
},
["Corrupted Supplies"] = {
391672,
391674,
},
["Won't Light Until RP Is Done [DNT]"] = {
391675,
},
["Destroy Foci (DNT)"] = {
391676,
},
["Draconic Mutation"] = {
391677,
},
["Enchanted Compass"] = {
391679,
},
["Channel: Read Dragon Book (SitChair) [DNT]"] = {
391680,
},
["Obsidian Might"] = {
391681,
},
["Create Primal Infusion"] = {
391682,
},
["Eating Fish [DNT]"] = {
391687,
},
["Remove 1 Waygate Energy"] = {
391692,
},
["Fine Taladorian Cheese Platter"] = {
391693,
412534,
},
["Purge Intakes"] = {
391694,
391699,
},
["Lethal Current"] = {
391696,
391711,
411001,
413562,
},
["[DNT] Self Healing Aura"] = {
391698,
},
["Double-Clawed Rake"] = {
391700,
},
["Fire Wall Protection (DNT)"] = {
391701,
},
["Gryphon Goggles & Engineering Gear [DNT]"] = {
391708,
},
["Rampant Ferocity"] = {
391709,
391710,
},
["Hold Hearthstone Card"] = {
391712,
},
["Channel: Look Through Spyglass (Gnome Female) [DNT]"] = {
391721,
},
["Somewhat Icy Crystal"] = {
391728,
},
["Moderately Icy Crystal"] = {
391729,
},
["Very Icy Crystal"] = {
391730,
},
["Typhoon Strike"] = {
391732,
400355,
},
["Kill Credit: Watcher Log Collected + Create Item - OG"] = {
391745,
},
["Kill Credit: Watcher Log Collected Credit Only"] = {
391746,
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
["Curse of the Dragon Hoard"] = {
391762,
},
["Titian Extract"] = {
391763,
},
["Magenta Titian Extract"] = {
391764,
},
["Magma Shell"] = {
391765,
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
["The Dragon's Eruption"] = {
391769,
391770,
391771,
391772,
391773,
392540,
},
["What's Cookin', Good Lookin'?"] = {
391775,
},
["Armoire of Endless Cloaks"] = {
391776,
391777,
391789,
392003,
},
["[DNT] Flag Tracking Quest: Garden Party - 0X - Start"] = {
391778,
},
["[DNT] Flag Tracking Quest: Garden Party - XX - End"] = {
391779,
},
["Wrathion's Cloak Closet"] = {
391780,
},
["Tear Open Wounds"] = {
391785,
391786,
},
["[DNT] Fish Food"] = {
391787,
},
["Seismic Stomps"] = {
391790,
391794,
391795,
391801,
391820,
391826,
391827,
391829,
391830,
393340,
},
["Fabulous Crane Cloak"] = {
391796,
},
["Dragonwhelp Wear Hat: Witch [DNT]"] = {
391797,
},
["Scepter of Spectacle: Air"] = {
391806,
393353,
393356,
},
["Scepter of Spectacle: Earth"] = {
391807,
393369,
393370,
},
["Scepter of Spectacle: Order"] = {
391808,
393373,
393375,
},
["Illusory Adornment: Frost"] = {
391809,
393410,
},
["Illusory Adornment: Air"] = {
391810,
393415,
},
["Illusory Adornment: Earth"] = {
391811,
393422,
},
["Illusory Adornment: Order"] = {
391812,
393440,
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
["Shroud of Resolve Replica"] = {
391822,
},
["Gorloc Shore Field Experiment Cancel [DNT]"] = {
391824,
},
["Xing-Ho, Breath of Yu'lon Replica"] = {
391831,
},
["Windborne Velocidrake: Silver and Blue Armor"] = {
391832,
},
["Highland Drake: Silver and Blue Armor"] = {
391834,
},
["Xing-Ho, Breath of Yu'lon"] = {
391835,
391843,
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
["Jina-Kang, Kindness of Chi-Ji Replica"] = {
391847,
},
["Windborne Velocidrake: Steel and Orange Armor"] = {
391848,
},
["Jing-Kang, Kindness of Chi-Ji"] = {
391857,
},
["Qian-Le, Courage of Niuzao Replica"] = {
391862,
},
["Qian-Le, Courage of Niuzao"] = {
391863,
},
["Cloak of Poor Choices"] = {
391868,
},
["Tendon Tear"] = {
391871,
},
["Tiger's Tenacity"] = {
391872,
391873,
391874,
},
["Frantic Momentum"] = {
391875,
391876,
},
["Cancel (DNT)"] = {
391884,
391887,
391902,
397390,
397404,
468722,
1214900,
1266304,
},
["Energized Cloak"] = {
391886,
392079,
},
["Stalag-might"] = {
391893,
391895,
391899,
391905,
391907,
391912,
391917,
391920,
391921,
391922,
391923,
391924,
391925,
391927,
391928,
391929,
391930,
391931,
391932,
391933,
391935,
391936,
391937,
391938,
391941,
391942,
391943,
391945,
},
["Powerful Purple Cloak"] = {
391897,
},
["Fist Weapon Visual - Drakonid Breaker [DNT]"] = {
391901,
},
["[DNT] Shrink"] = {
391904,
},
["Matching Black Cloak and Hood"] = {
391906,
},
["Cackling Charge"] = {
391913,
391919,
},
["Elemental Ambush"] = {
391914,
},
["Magically Magical Faerie Flower"] = {
391949,
},
["Slightly Corrupted Cloak"] = {
391950,
},
["Magically Magical Faerie Shield"] = {
391952,
},
["Magically Magical Faerie Speed"] = {
391954,
},
["Throw Water Trap"] = {
391963,
392244,
392247,
},
["Hold Stone Figure [DNT]"] = {
391966,
},
["Pipspark's Prestigious Pendant of Protection"] = {
391968,
},
["Pipspark's Wind Shield of Protection"] = {
391973,
},
["Pipspark's Wind Shield of Protection Dummy"] = {
391976,
},
["Oversurge"] = {
391977,
445030,
},
["Veinripper"] = {
391978,
},
["Carry Rock [DNT]"] = {
391981,
},
["Summon Primalist Portal"] = {
391984,
},
["Dragon Isles All Creatures Spawn Spell (DNT)"] = {
391986,
391987,
},
["Stormcharged"] = {
391989,
394572,
394581,
},
["Focused Charge"] = {
391992,
394582,
},
["Scattered Charge"] = {
391993,
392196,
394583,
395781,
},
["Entangling Bolas"] = {
391999,
},
["Raszageth Phase Transition Info Dummy"] = {
392000,
},
["Well-Fed Duckling"] = {
392001,
392004,
392005,
392157,
},
["Questline Reward: Bottled Essence"] = {
392002,
},
["Gruffy's Dented Horn"] = {
392008,
},
["Gruffy's Charge"] = {
392009,
392011,
},
["Surprise Goat"] = {
392010,
392064,
},
["Golem Smash"] = {
392013,
442924,
442928,
452009,
1239731,
},
["Seismic Pursuit"] = {
392014,
392015,
392016,
392017,
},
["Fire Weather"] = {
392018,
392028,
},
["Boiling Point"] = {
392021,
392022,
1265790,
1265968,
1265982,
},
["Sitting Djaradin"] = {
392024,
},
["[DNT] Aggro VO Check"] = {
392026,
},
["Energy Display Override"] = {
392029,
},
["Scalding Spouts"] = {
392033,
392035,
392037,
392043,
},
["Condensed Gale"] = {
392034,
392048,
392049,
},
["Dragging Shattered Orb"] = {
392039,
392040,
},
["Free Spirit"] = {
392042,
},
["Ice Weather"] = {
392044,
392045,
},
["Storm Weather"] = {
392046,
392050,
},
["[Raszageth Debug] Denergize Titan Prisons by 10%"] = {
392047,
},
["Earth Weather"] = {
392052,
392056,
},
["Dragon Battle"] = {
392057,
},
["Gong-Lu, Strength of Xuen Replica"] = {
392067,
},
["Wind - centaur flavor [DNT]"] = {
392068,
392102,
392107,
392112,
},
["Gong-Lu, Strength of Xuen"] = {
392069,
},
["Ping Fallen Spirit"] = {
392070,
},
["Spa flowers"] = {
392071,
},
["Fabulous Feathered Cloak"] = {
392074,
},
["[DNT] Ping Softpaw"] = {
392076,
},
["[DNT] Generic Sound Squisher - Object Obliterator"] = {
392077,
1294001,
},
["Icy"] = {
392078,
},
["[DNT]Energy Display Override Aura"] = {
392081,
},
["Unstable Arcane Cell"] = {
392090,
392100,
392104,
392148,
},
["Questline: Rock Climbing"] = {
392092,
},
["Questline: Cataloging"] = {
392095,
},
["Eroding Sands"] = {
392097,
},
["Ironwrought Smasher"] = {
392098,
397432,
397442,
397443,
397444,
},
["Nurturing Dormancy"] = {
392099,
392101,
392103,
},
["Roaring Sands"] = {
392106,
392113,
},
["Wearing Hot Springs Lei [DNT]"] = {
392109,
},
["[DNT] Summon Snowman Base"] = {
392114,
},
["Regenerative Heartwood"] = {
392116,
392117,
},
["[DNT] Achievement Credit - Earth"] = {
392121,
},
["[DNT] Match Size"] = {
392122,
},
["Highly Spiced Haunch"] = {
392123,
412531,
},
["Embrace of the Dream"] = {
392124,
392146,
392147,
},
["Teleport Book"] = {
392130,
392139,
},
["Vile Chomp"] = {
392131,
392132,
},
["Wearing a Mud mask [DNT]"] = {
392134,
},
["Unstable Arcane Ball"] = {
392136,
392137,
392138,
},
["[DNT] Achievement Credit - Air"] = {
392140,
},
["Lava Vents"] = {
392141,
392145,
},
["[DNT] Achievement Credit - Fire"] = {
392142,
},
["[DNT] Achievement Credit - Water"] = {
392143,
},
["[DNT]Gazebo Junk Kill Credit Spell"] = {
392144,
},
["[DNT] Despawn Aura"] = {
392154,
433387,
1295344,
},
["[DNT] Pushed Snowball"] = {
392155,
},
["Duckling Adventurer"] = {
392158,
392246,
},
["Army of the Dammed"] = {
392159,
392161,
},
["Azure Stone of Might"] = {
392164,
392165,
392166,
},
["Tirisgarde Sunday Wear"] = {
392169,
},
["Rose of the Vale"] = {
392170,
392171,
},
["DNT - Dragonscale Expedition - Rank 02 Unlock Quest"] = {
392172,
},
["DNT - Dragonscale Expedition - Rank 03 Unlock Quest"] = {
392173,
},
["DNT - Dragonscale Expedition - Rank 04 Unlock Quest"] = {
392174,
},
["DNT - Dragonscale Expedition - Rank 05 Unlock Quest"] = {
392175,
},
["DNT - Dragonscale Expedition - Rank 07 Unlock Quest"] = {
392176,
},
["DNT - Dragonscale Expedition - Rank 09 Unlock Quest"] = {
392177,
392178,
},
["DNT - Dragonscale Expedition - Rank 11 Unlock Quest"] = {
392179,
},
["DNT - Dragonscale Expedition - Rank 13 Unlock Quest"] = {
392180,
396930,
},
["DNT - Dragonscale Expedition - Rank 14 Unlock Quest"] = {
392181,
},
["DNT - Dragonscale Expedition - Rank 15 Unlock Quest"] = {
392182,
},
["DNT - Dragonscale Expedition - Rank 16 Unlock Quest"] = {
392183,
},
["DNT - Dragonscale Expedition - Rank 17 Unlock Quest"] = {
392184,
},
["DNT - Dragonscale Expedition - Rank 19 Unlock Quest"] = {
392185,
},
["DNT - Dragonscale Expedition - Rank 20 Unlock Quest"] = {
392186,
},
["DNT - Dragonscale Expedition - Rank 21 Unlock Quest"] = {
392187,
},
["DNT - Dragonscale Expedition - Rank 22 Unlock Quest"] = {
392188,
},
["DNT - Dragonscale Expedition - Rank 24 Unlock Quest"] = {
392189,
396932,
},
["DNT - Dragonscale Expedition - Rank 25 Unlock Quest"] = {
392190,
},
["Ancestral Bond"] = {
392197,
392198,
},
["Talisman of Sargha"] = {
392200,
392209,
392210,
},
["Wind Sweep"] = {
392207,
},
["Plume of the Forgotten"] = {
392208,
},
["[DNT] Get Bone"] = {
392211,
392212,
},
["[DNT] Teleport Visuals"] = {
392213,
},
["Nokhudon Training Course"] = {
392215,
},
["Gryphon's Gift"] = {
392216,
},
["[DNT] Duckling"] = {
392219,
},
["Primal Stomp"] = {
392222,
},
["Lava Volley"] = {
392227,
392229,
392230,
},
["[DNT] Fishing Rod Kill Credit"] = {
392231,
},
["[DNT] Carry Sack"] = {
392234,
},
["Seasoned Hunter's Trophy"] = {
392237,
},
["[DNT] Dracthyr Painting"] = {
392238,
},
["[DNT] Blue Dragon Missile Low"] = {
392240,
},
["Gale Protection"] = {
392241,
},
["[DNT] Wave Plush"] = {
392242,
},
["Serene Spa Glider"] = {
392245,
393800,
},
["[DNT] Get Plush"] = {
392249,
392251,
392252,
},
["Harmonious Blooming"] = {
392256,
},
["Seismic Boots"] = {
392258,
392260,
},
["Caught in Water Trap [DNT]"] = {
392259,
392266,
},
["Looking for Lunkers"] = {
392270,
},
["Hunter Versus Wild"] = {
392271,
},
["Mighty Spin"] = {
392273,
392278,
},
["Hunter's Best Friend"] = {
392275,
},
["Looking for Lunkers, cancel"] = {
392276,
},
["Broodkeeping"] = {
392277,
392292,
},
["Stone Barrage"] = {
392280,
392289,
392307,
392308,
392309,
392314,
392662,
392668,
},
["Weave"] = {
392282,
392291,
},
["Lunker Found!"] = {
392286,
},
["Aqua Barrage"] = {
392293,
392294,
392295,
},
["Sparking Spit"] = {
392298,
},
["Undergrowth"] = {
392301,
},
["Pulling Sled"] = {
392311,
},
["Luxuriant Soil"] = {
392315,
},
["Water Trap Visual [DNT]"] = {
392316,
},
["River Swim"] = {
392317,
392320,
392321,
392596,
394028,
},
["Shattering Wingslam"] = {
392323,
},
["Cataclysmic Draw"] = {
392324,
},
["Verdancy"] = {
392325,
392329,
},
["Horn Gore"] = {
392330,
392332,
},
["Water Beam [DNT]"] = {
392333,
},
["Storm Suffusion"] = {
392335,
392339,
},
["Mighty Swipe"] = {
392338,
392341,
},
["Cataclysmic Punch"] = {
392340,
392359,
392376,
},
["Clearing"] = {
392342,
412220,
459442,
1248676,
},
["Ohn Lite Drinking"] = {
392343,
},
["[DNT] Read Book"] = {
392344,
},
["[DNT] Get Book"] = {
392345,
},
["Questline Sinfall Completer [DNT]"] = {
392346,
},
["Lava Slam"] = {
392347,
392472,
},
["[DNT] Have Book"] = {
392348,
},
["Dracthyr Wearing Sunglasses [DNT]"] = {
392350,
},
["Living Mud Mask"] = {
392351,
},
["Storm's Wrath"] = {
392352,
},
["[DNT] Paige Test appearance"] = {
392353,
},
["Kill Credit: Dragonriding [DNT]"] = {
392354,
},
["Reforestation"] = {
392356,
392360,
},
["Mech Suit"] = {
392357,
392361,
},
["Kill Credit: Spear [DNT]"] = {
392358,
},
["Has Been Consumed"] = {
392362,
},
["[DNT] Subscribed to Hyena Facts"] = {
392363,
},
["Storyteller Available [DNT]"] = {
392367,
},
["Heard: Sendrax Story [DNT]"] = {
392368,
},
["Break Apart"] = {
392369,
392372,
},
["[DNT] Drakonid Magic Painting"] = {
392371,
},
["[DNT] Create Item - The Black Locus"] = {
392374,
},
["Earthen Weapon"] = {
392375,
},
["[DNT] Dracthyr Initial Login (Template Only)"] = {
392377,
},
["Lady Feathersworth"] = {
392380,
},
["Wrenching Impact"] = {
392383,
392385,
392386,
392387,
},
["Fatal Concoction"] = {
392384,
},
["Fire Maw"] = {
392394,
395292,
},
["Thunder Jaw"] = {
392395,
395303,
},
["Dragon Isles Cloth Scavenging"] = {
392396,
},
["Scroll Rack"] = {
392397,
},
["Stormcloud Detonation"] = {
392398,
392399,
1313127,
},
["Wind-Sealed Mana Capsule"] = {
392409,
392421,
},
["Beetle Thrust"] = {
392411,
392412,
},
["Beetle Charge"] = {
392413,
392414,
392416,
},
["Icy stacks"] = {
392417,
},
["Loosening the Seal"] = {
392418,
},
["Tainted Bow of Sartaq"] = {
392419,
},
["Brake the Seal"] = {
392420,
},
["Helping A Haab"] = {
392422,
392429,
},
["Wheeled Floaty Boaty Controller"] = {
392427,
},
["Awaken Earth"] = {
392436,
403209,
},
["[DNT] Shield Equipped"] = {
392437,
},
["Duckling"] = {
392439,
392441,
},
["Leather Skinning"] = {
392440,
},
["Ram's Rage"] = {
392442,
},
["Combo"] = {
392443,
392444,
392446,
392447,
392483,
395026,
},
["Scale Skinning"] = {
392445,
},
["Terrain Slam"] = {
392449,
},
["Ensemble: Glorious Dragonrider's Mail"] = {
392450,
},
["Burning Veins"] = {
392454,
},
["Angry Headbutt"] = {
392455,
392458,
},
["Chirp"] = {
392456,
},
["Angry Sprint"] = {
392459,
392460,
392461,
392462,
392464,
},
["[DNT] Fear Self"] = {
392463,
},
["[DNT] Growlbossify Success"] = {
392468,
},
["Setting Bait"] = {
392470,
},
["Infuse Earth"] = {
392474,
392519,
},
["Setting Bait Catch-Up [DNT]"] = {
392477,
392478,
392479,
},
["Lava Spin"] = {
392480,
},
["[DNT] Bow of Sartaq visual"] = {
392485,
},
["Spirit Strafe"] = {
392492,
392497,
392512,
},
["[DNT] Summon Bread"] = {
392494,
},
["[DNT] Throw Bread"] = {
392495,
},
["Ensemble: Corrupted Runelord's Regalia"] = {
392499,
},
["Ensemble: Val'sharah Protector's Battleplate"] = {
392500,
},
["[DNT] Achievement Credit - Nesingwary 001"] = {
392501,
},
["Ensemble: Sylvan Stalker's Leathers"] = {
392502,
},
["Fed Duckling"] = {
392504,
},
["Boat on Water Check"] = {
392506,
},
["Deathspeaker"] = {
392507,
},
["[DNT] Entrance Convo"] = {
392515,
},
["[DNT] Full Absorb Storm Damage"] = {
392516,
},
["Stuffed Duckling"] = {
392517,
},
["[DNT]Grimrail Assault Skip Protection"] = {
392518,
},
["Sipping Tea"] = {
392520,
392702,
1270881,
},
["Summon Dragon's Eruption"] = {
392521,
},
["Ensemble: Tidecaller's Chainmail"] = {
392522,
},
["Decharge Essence [DNT]"] = {
392523,
},
["Essence Bolt"] = {
392524,
1261997,
1262001,
},
["Swoglet Jump Charge"] = {
392525,
},
["Ensemble: Void-Bound Raiment"] = {
392526,
},
["[DNT] Climbing Gear"] = {
392527,
392544,
392546,
392547,
392548,
392549,
392550,
392552,
392553,
392554,
392555,
392556,
405310,
405311,
405312,
405314,
420308,
420309,
420310,
420311,
446316,
448181,
453610,
457661,
1255543,
1255544,
1289612,
},
["Achievement Counter"] = {
392528,
},
["Tainted Spear of Tolui"] = {
392531,
},
["[DNT] Spear of Tolui visual"] = {
392532,
},
["Helping A Haab Cancel [DNT]"] = {
392534,
},
["[DNT] Shikzar Talked To"] = {
392535,
},
["Saddened and Angered"] = {
392538,
},
["Earthen Eruption"] = {
392539,
392545,
397466,
412249,
412260,
412263,
412580,
412581,
},
["Tainted War Axe of Berke"] = {
392541,
},
["Ensemble: Void-Bound Battlegear"] = {
392551,
},
["[DNT] Find Bread (Quest)"] = {
392558,
},
["Course Starting"] = {
392559,
},
["Count Harpooners (DNT)"] = {
392560,
},
["Whirling Destruction"] = {
392561,
392563,
392565,
},
["[DNT] War Axe of Berke visual"] = {
392567,
},
["Molten Blood"] = {
392569,
392570,
407706,
410643,
410651,
1306111,
},
["Ironwrought Smasher Cosmetic"] = {
392571,
},
["Summon Primal Thunderclouds"] = {
392573,
392574,
392575,
1307502,
1307511,
},
["Thunder Blast"] = {
392576,
435222,
435607,
435615,
436793,
},
["Stonebreaking Leap"] = {
392579,
392582,
392583,
402899,
},
["[DNT] Lean with Tuskarr LAdle"] = {
392580,
},
["[DNT] Achievement Credit - Hunt Steps"] = {
392581,
},
["Essence Detector"] = {
392584,
},
["[DNT] Kill Credit: Chest Event"] = {
392585,
},
["[DNT] Cobalt Assembly Achievement Tracker"] = {
392587,
},
["[DND] Great Shot"] = {
392591,
},
["[DNT] Achievement Credit - Complete Grand Hunt"] = {
392593,
400426,
},
["Inflame Armaments"] = {
392594,
},
["Sail to Iskaara"] = {
392595,
},
["Place Bypass Code"] = {
392598,
},
["[DND] Legendary Shot"] = {
392600,
392602,
392605,
392606,
392607,
392608,
392609,
},
["Ensemble: Solemn Watchman's Garb"] = {
392601,
},
["Compendium of Love"] = {
392603,
},
["[DNT] Controller 2 hour timer"] = {
392604,
},
["Cosmetic Fire Nova with Battle Roar (DNT)"] = {
392610,
},
["[DNT] Stop Looping Anim Kit"] = {
392611,
},
["Dragonspawn Channel Omni 50%, Blue [DNT]"] = {
392617,
407862,
},
["Enjoying Hors d'Oeuvres"] = {
392618,
423222,
},
["Enjoying Fruit Platter"] = {
392619,
423218,
},
["Sipping Wine"] = {
392620,
},
["Shimmering Scales"] = {
392622,
},
["Transport Duration [DNT]"] = {
392623,
392771,
393980,
395100,
397102,
},
["[DNT]Cancel Achievement Auras"] = {
392628,
},
["Greeter Flowers Off [DNT]"] = {
392630,
},
["Pulverizing Breath"] = {
392631,
392633,
392635,
},
["Greeter Flowers On [DNT]"] = {
392632,
},
["Waiting for the Rugged Dragonscale"] = {
392634,
},
["[DNT] Dragonspawn Cooking"] = {
392637,
},
["Cauterizing Wounds"] = {
392638,
},
["Wearing Hot Springs Sunglasses [DNT]"] = {
392639,
},
["So fashionable!"] = {
392643,
},
["Cosmetic Aura: Wind Swirl [DNT]"] = {
392644,
},
["Cosmetic Aura: Earth Swirl [DNT]"] = {
392645,
},
["Targeting Dummy [DNT]"] = {
392646,
},
["Everglow Nectar"] = {
392647,
},
["Inscription Specialization Learned"] = {
392652,
},
["Leatherworking Specialization Learned"] = {
392654,
},
["Mining Specialization Learned"] = {
392655,
},
["[DNT] Flying from Archives to Assembly"] = {
392658,
392664,
392667,
},
["Devastating Hop"] = {
392660,
},
["Djaradin's Trophy Mask"] = {
392661,
392690,
},
["Releasing Hope Kite"] = {
392674,
392696,
392711,
392713,
392715,
392716,
392717,
392719,
392720,
392722,
},
["Massive Splash"] = {
392675,
},
["Perform Actionset [DNT]"] = {
392676,
},
["Ice Vortex"] = {
392681,
392682,
392684,
},
["Kite Rope [DNT]"] = {
392683,
},
["Deafening Blast"] = {
392686,
392688,
392704,
},
["[DNT]Breath of Life AI Aura"] = {
392689,
},
["Cracktooth's Trophies [DNT]"] = {
392691,
},
["Quillboar Pride"] = {
392692,
},
["Throw Poppy Flower"] = {
392693,
},
["Unique Creature Ping - 1 (DNT)"] = {
392694,
},
["Frost Chains"] = {
392695,
},
["Empty Soul Cage"] = {
392697,
},
["Seed of Renewed Souls"] = {
392700,
},
["[DNT] Frost Tomb Warning Aura"] = {
392705,
392723,
},
["Unique Creature Ping - 2 (DNT)"] = {
392706,
},
["Ensemble: Obsidian Dracthyr Battlegear Mail Armor"] = {
392707,
},
["Arctic Slam"] = {
392709,
},
["[DNT] Dragonspawn Taking Notes"] = {
392710,
},
["Frigid Spit"] = {
392724,
},
["Sleepyvine Tea"] = {
392726,
},
["Bubble Poppy Tea"] = {
392727,
},
["Raking Slice"] = {
392734,
404945,
},
["Healing Wounds"] = {
392743,
},
["AICast: Heal"] = {
392745,
},
["Heal  Effect"] = {
392746,
},
["Ensemble: Sabellian's Vestments Cloth Armor"] = {
392747,
},
["Love Heart - Generic, Low [DNT]"] = {
392748,
},
["[DNT] Training Course Tracking"] = {
392751,
392753,
392756,
392853,
},
["Launch Boost"] = {
392752,
392886,
401659,
},
["Summon Decay Totem"] = {
392754,
392755,
},
["Tempest Breath"] = {
392757,
1293154,
1293155,
1293167,
1293175,
1293176,
1293178,
},
["Elemental Shatter: Air"] = {
392761,
},
["Ram's Leap"] = {
392762,
392764,
392765,
392766,
},
["FX - Test - ScreenEffect - SK"] = {
392767,
},
["Waiting for the Defiant Dragonscale"] = {
392770,
},
["Glacial Whirlwind"] = {
392772,
392773,
392774,
392804,
},
["Cover: Gossip Option [DNT]"] = {
392775,
392805,
392809,
392813,
},
["Cruel Strikes"] = {
392777,
},
["Frothing Berserker"] = {
392792,
392793,
},
["Unique Creature Ping - 3 (DNT)"] = {
392798,
},
["Hornswald's Helping Helm"] = {
392799,
},
["Unique Creature Ping - 4 (DNT)"] = {
392801,
},
["Localized Storm Eater"] = {
392802,
},
["Disruptive Goat"] = {
392806,
392874,
},
["Disruptive Goat: Target Selector [DNT]"] = {
392807,
},
["Unique Creature Area Trigger (DNT)"] = {
392811,
},
["Elemental Shatter: Earth"] = {
392812,
},
["[DNT] Create Timed Item"] = {
392814,
},
["[DNT] Destroy Timed Item"] = {
392815,
},
["Unique Creature - Aura (DNT)"] = {
392818,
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
["Harpoon Pull, Lava"] = {
392822,
},
["Release Fish [DNT]"] = {
392823,
},
["Super Shellkhan Gang"] = {
392825,
392827,
},
["Mud Bath"] = {
392832,
392833,
392835,
392836,
395941,
},
["[DNT] Toy Spell Visual"] = {
392837,
},
["[DNT] Block Test Phys/Ranged"] = {
392839,
},
["[DNT] Block Test Phys/Magic"] = {
392840,
},
["Hungry Chomp"] = {
392841,
392855,
},
["[DNT] Block Test Phys+Fire/Magic"] = {
392842,
},
["[DNT] Block Test Phys+Fire/Ranged"] = {
392843,
},
["[DNT] Block Test Phys+Fire/Melee"] = {
392844,
},
["[DNT] Block Test Fire/Melee"] = {
392845,
},
["[DNT] Block Test Fire/Ranged"] = {
392846,
},
["[DNT] Block Test Fire/Magic"] = {
392847,
},
["[DNT] Block Test Fire/Magic - Unblockable"] = {
392848,
},
["[DNT] Block Test Phsyical/Magic - No Defense"] = {
392849,
},
["Ensemble: Void-Bound Chains"] = {
392850,
},
["[DNT] QA Test +5% Block Chance"] = {
392851,
},
["Deadly Lunge"] = {
392854,
},
["Summon Lunker (icy crab)"] = {
392861,
},
["[DNT] Cancel Conversation 1"] = {
392865,
},
["Hellish Bleat"] = {
392867,
392870,
},
["Ensemble: Void-Bound Warplate"] = {
392868,
},
["[DNT]Pull Centaur Interrupted"] = {
392872,
},
["Disruptive Goat Trigger [DNT]"] = {
392873,
},
["Pyrotechnics, Fire [DNT]"] = {
392875,
},
["[DNT] Block Test Fire/Magic - Ignores Armor"] = {
392877,
},
["[DND] Elemental Air Storm"] = {
392878,
},
["[DND] Elemental Earth Storm"] = {
392879,
},
["[DND] Elemental Fire Storm"] = {
392880,
},
["[DND] Elemental Water Storm"] = {
392881,
},
["Pyrotechnics, Storm [DNT]"] = {
392882,
},
["Frantic Foraging"] = {
392884,
},
["Bar Gossip Suppression [DNT]"] = {
392887,
},
["Picnic Panic"] = {
392889,
392892,
392893,
},
["Channel: Blue Beam to Target [DNT]"] = {
392890,
},
["[DNT] Kul Tiras Tankard Cosmetic"] = {
392895,
},
["Harden Mountain"] = {
392896,
393756,
393758,
397185,
},
["Cosmetic Water Chain Restraint - Right (DNT)"] = {
392897,
},
["Cosmetic Water Chain Restraint - Left (DNT)"] = {
392898,
},
["Vigorous Expulsion"] = {
392900,
},
["Channel: Spell Practice - Blue [DNT]"] = {
392901,
},
["[DNT]Stun Boss"] = {
392905,
408906,
},
["Spawn of the Mountain"] = {
392909,
},
["Profound Rebuttal"] = {
392910,
},
["Unwavering Spirit"] = {
392911,
},
["Lightning Shield Bunny [DNT]"] = {
392912,
},
["Goblin Trap Appearance [DNT]"] = {
392913,
},
["Divine Insight"] = {
392914,
},
["Incendiary Emergence"] = {
392926,
},
["Twice The Temper"] = {
392927,
},
["Tirion's Devotion"] = {
392928,
414720,
415299,
},
["Fire Storm Trigger (DNT)"] = {
392929,
},
["[DNT] OOB Visual"] = {
392930,
397750,
},
["Wild Ride"] = {
392932,
392933,
392934,
},
["Veneration"] = {
392938,
392939,
414407,
414408,
414411,
},
["Conversation Aura: Talk Only - upper body [DNT]"] = {
392942,
396209,
},
["Draconic Treatise on Skinning"] = {
392944,
},
["Blazing Chaos"] = {
392945,
392971,
392977,
392981,
392984,
},
["Toss Salt"] = {
392946,
392947,
},
["[DNT] Ping Slurpo to Spawn"] = {
392948,
},
["[DNT] Toss Salt"] = {
392949,
},
["Boundless Salvation"] = {
392951,
},
["Reaping Flame"] = {
392953,
392955,
},
["Defiant Kick"] = {
392957,
},
["Imbued Infusions"] = {
392961,
},
["Spell Block"] = {
392966,
},
["[DNT] Timed Aura"] = {
392968,
},
["Hold Bowl of Meat [DNT]"] = {
392969,
},
["[DNT] Spawn Enkine"] = {
392974,
},
["[DNT] Timed Aura - Check"] = {
392976,
},
["Spicy Bait"] = {
392978,
},
["[DNT] Standing in Fishing Spot"] = {
392980,
},
["Skyreach"] = {
392991,
393048,
},
["Silent Lava"] = {
392992,
},
["Path of Jade"] = {
392994,
},
["Arcanostabilized Provisions"] = {
392998,
},
["Bubble Guts"] = {
393003,
393015,
},
["Tiderush"] = {
393006,
393011,
393012,
393013,
393023,
393025,
393026,
393033,
393046,
},
["Sensitive Skin"] = {
393008,
},
["Mastery: Astral Invocation"] = {
393014,
},
["[DNT] Council Aggro 1"] = {
393016,
},
["[DNT] Council Aggro 2"] = {
393017,
},
["[DNT] Council Aggro 3"] = {
393018,
},
["Utter Fabulosity"] = {
393021,
},
["Improved Lay on Hands"] = {
393027,
},
["Ensemble: Kvaldir Scout Leathers"] = {
393028,
},
["Furious Throws"] = {
393029,
},
["Improved Holy Shield"] = {
393030,
},
["Ensemble: Helarjar Berserker Warplate"] = {
393032,
},
["Serene Flame Tea"] = {
393034,
},
["Strength in Adversity"] = {
393038,
393071,
},
["Skytouch"] = {
393047,
405044,
},
["Skytouch Exhaustion"] = {
393050,
},
["Thousandbite Piranha"] = {
393059,
},
["Cerulean Spinefish"] = {
393060,
},
["Aileron Seamoth"] = {
393061,
},
["Temporal Dragonhead"] = {
393062,
},
["Scalebelly Mackerel"] = {
393063,
},
["Islefin Dorado"] = {
393064,
},
["Shimmering Treasure"] = {
393065,
},
["Rimefin Tuna"] = {
393066,
},
["Magma Thresherl"] = {
393067,
},
["Prismatic Leaper"] = {
393068,
},
["[DNT] Ride Minecart Ready"] = {
393069,
},
["New Class Order"] = {
393070,
},
["Upgrade PvP Gear"] = {
393073,
},
["Medal of Honor"] = {
393075,
432163,
},
["Misaligned [DNT]"] = {
393077,
393078,
},
["[DNT] Caravan 1 Kill Credit"] = {
393084,
},
["[DNT] Caravan 2 Kill Credit"] = {
393085,
},
["[DNT] Caravan 3 Kill Credit"] = {
393086,
},
["Ohn'ahra's Blessing"] = {
393088,
},
["Complete Ley Line Crystal Cave Puzzle [DNT]"] = {
393090,
},
["[DNT] Drake Grotto WQ - 2 - Visual"] = {
393091,
},
["Twister Visual DNT"] = {
393092,
},
["Flex>Applaud[DNT]"] = {
393093,
},
["Ley Line Realignment"] = {
393094,
},
["Kiss>Kiss[DNT]"] = {
393095,
},
["Conversation Aura: Talk/Question/Flex/Laugh/Kiss [DNT]"] = {
393096,
},
["[DNT] Opening Aggro - Kadros - PAH"] = {
393097,
},
["Forbidden Technique"] = {
393098,
393099,
},
["[DNT] Opening Aggro - Embar - PAH"] = {
393100,
},
["[DNT] Opening Aggro - Opalfang - PAH"] = {
393101,
},
["[DNT] Opening Aggro - Dathea - PAH"] = {
393102,
},
["Aligned [DNT]"] = {
393103,
},
["[DNT] Failure - Kadros - PAH"] = {
393104,
},
["[DNT] Failure - Embar - PAH"] = {
393106,
},
["[DNT] Failure - Opalfang - PAH"] = {
393109,
},
["[DNT] Failure - Dathea - PAH"] = {
393110,
},
["[DNT] Gender Swap"] = {
393111,
},
["Draenei Male Jewel Aura [DNT]"] = {
393113,
},
["Improved Ardent Defender"] = {
393114,
},
["OnLunkerr Handler (Harpooned!) (threat reduction)"] = {
393119,
407575,
},
["Roving Cyclone"] = {
393122,
393204,
393211,
},
["Mud Eruption"] = {
393143,
393148,
393149,
393207,
393209,
},
["[DNT] Expedition Backpack"] = {
393146,
},
["Centaur Sign Language: Continue On>No [DNT]"] = {
393147,
},
["Centaur Sign Language: Quest Accept>Quest Turn In [DNT]"] = {
393150,
},
["Storm Wreath"] = {
393151,
},
["Centaur Sign Language: Give Order>Salute [DNT]"] = {
393164,
},
["Centaur Sign Language: Present>AttackBow/Shout [DNT]"] = {
393165,
},
["Conversation Aura: Centaur Sign Language [DNT]"] = {
393166,
},
["DNT - Knowledge Purchase - Valdrakken Accord"] = {
393200,
},
["DNT - Knowledge Purchase - Dragonscale Expedition"] = {
393201,
},
["DNT - Knowledge Purchase - Iskaara Tuskarr"] = {
393202,
},
["DNT - Knowledge Purchase - Maruuk Centaur"] = {
393203,
},
["Harpoon Beam Test"] = {
393205,
},
["Elemental Exhaustion"] = {
393208,
},
["Carrying Ohuna Egg"] = {
393210,
},
["Blazing Storm"] = {
393213,
393215,
393217,
},
["[DNT] Stalker: Achievement Visual"] = {
393214,
},
["Begin Misty Vale Stage 7AB Quests"] = {
393216,
},
["Hellish Bleat [DNT]"] = {
393219,
},
["Deposit Egg"] = {
393220,
},
["Path of the Watcher's Legacy"] = {
393222,
},
["Everybody Cheer!"] = {
393223,
},
["[DNT] Drakonid Lifting"] = {
393247,
393257,
393260,
396871,
396878,
},
["Raise Foul Companion"] = {
393250,
},
["Frantic Acceleration"] = {
393251,
},
["Iskaaran Apprentice"] = {
393254,
393255,
},
["Path of the Clutch Defender"] = {
393256,
},
["Direct Apprentice"] = {
393261,
},
["Path of the Windswept Plains"] = {
393262,
},
["[DNT] Dracthyr Visage F Painting"] = {
393264,
},
["Ghastly Bolt"] = {
393265,
},
["Rock Breath"] = {
393266,
408622,
413993,
413996,
414001,
414007,
414009,
},
["Path of the Rotting Woods"] = {
393267,
},
["Happy Hornswog [DNT]"] = {
393269,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 3"] = {
393272,
},
["Path of the Draconic Diploma"] = {
393273,
},
["[DNT] Worldstate Event periodic"] = {
393275,
},
["Path of the Obsidian Hoard"] = {
393276,
},
["Path of Arcane Secrets"] = {
393279,
},
["[DNT] Instruct Apprentice - Override Button"] = {
393281,
},
["Path of the Titanic Reservoir"] = {
393283,
},
["[DNT] Eclipse Lake - WQ 01 - Accept"] = {
393284,
},
["[DNT] Eclipse Lake - WQ 01 - Abandon/Complete"] = {
393286,
},
["[DNT] Achievement: Vista 10"] = {
393287,
},
["[DNT] Achievement: Vista 01"] = {
393288,
},
["Khadin's Wisdom"] = {
393294,
},
["Icewrought Dominator"] = {
393295,
},
["Frost Smite"] = {
393296,
393297,
},
["Whimpering"] = {
393301,
},
["Flame Fist"] = {
393302,
426869,
},
["Earth Barrier"] = {
393305,
},
["Flame Smite"] = {
393309,
393310,
393311,
393312,
393313,
},
["Flamewrought Eradicator"] = {
393314,
},
["[DNT]Arctic Slam AI Aura"] = {
393316,
},
["Eggs Collected"] = {
393317,
},
["Spineshell [DNT]"] = {
393318,
},
["Skullshell [DNT]"] = {
393319,
},
["Crustosteo's Skull Helmet [DNT]"] = {
393320,
},
["Ohuna Incubation"] = {
393322,
},
["[DNT] Tuskarr Apprentice Collecting"] = {
393323,
},
["Nokhud Charge"] = {
393324,
393325,
},
["Accursed Frost"] = {
393326,
},
["Frozen Breath"] = {
393327,
},
["Despawn Missiles (DNT)"] = {
393329,
},
["Obsidian Proto-Whelp"] = {
393330,
},
["Unyielding Aggression"] = {
393334,
393348,
393358,
393407,
},
["Rockslide"] = {
393336,
393350,
393351,
393362,
393386,
},
["Concentrated Storm"] = {
393337,
393532,
393533,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 4"] = {
393338,
},
["[DNT] Eclipse Lake - WQ 01 - Ping - 5"] = {
393342,
},
["Course Debug"] = {
393343,
446211,
},
["March of the Ducklings"] = {
393345,
393346,
393347,
393352,
},
["In Scenario Area"] = {
393349,
},
["[DNT] Jump to Pedestal"] = {
393354,
},
["Tranquil Spirit"] = {
393357,
},
["[DNT] Aura: In Area Trigger"] = {
393360,
397328,
397344,
},
["Concentrated Storm Essence"] = {
393365,
},
["Dehydrate"] = {
393366,
},
["Earthrending Breath"] = {
393367,
393385,
},
["Destabilization Protocol"] = {
393368,
},
["Cenarius' Guidance"] = {
393371,
393374,
393381,
393418,
},
["Nutritiously Well Fed"] = {
393372,
},
["Kill Credit: Rostrum [DNT]"] = {
393376,
},
["Checking If Player is on Rostrum: Periodic [DNT]"] = {
393377,
},
["Checking If Player is on Rostrum [DNT]"] = {
393378,
},
["[DNT] Get on the Pedestal or so help me"] = {
393383,
},
["Tracking Quest for Naming Whelp 01"] = {
393388,
},
["Tracking Quest for Naming Whelp 02"] = {
393389,
},
["Tracking Quest for Naming Whelp 03"] = {
393391,
},
["Tracking Quest for Naming Whelp 04"] = {
393392,
},
["Tracking Quest for Naming Whelp 05"] = {
393393,
},
["Searing Edge"] = {
393396,
},
["Chi Surge"] = {
393400,
393786,
},
["Cancel Convo [DNT]"] = {
393401,
408236,
408352,
408353,
408354,
408360,
408361,
408455,
409078,
409082,
409084,
409097,
409098,
409100,
409101,
409103,
409104,
409105,
409106,
409107,
409108,
409113,
409114,
409115,
420032,
424380,
425504,
429383,
429388,
432191,
432193,
432195,
432197,
432207,
432208,
432209,
432210,
432211,
432212,
432213,
432214,
432215,
444289,
445534,
449399,
1217822,
1217824,
1217830,
1220585,
1221664,
1222998,
1255840,
1255911,
1320961,
1320962,
1326848,
},
["Aura Periodic Talk>Talk (STRINGID target) [DNT]"] = {
393402,
422473,
},
["Draconium Defender"] = {
393404,
},
["Stolen Flame"] = {
393405,
},
["Quaking Slam"] = {
393406,
393419,
393420,
393436,
393437,
393472,
456942,
},
["Wind Dash"] = {
393408,
393412,
},
["Wind Dance"] = {
393413,
},
["Ursoc's Guidance"] = {
393414,
},
["Draconium Great Axe"] = {
393416,
},
["[DND] Cancel Not Valid for Storms"] = {
393423,
},
["[DNT] Ping Crystalspine Winner"] = {
393424,
},
["Flashing Claws"] = {
393427,
},
["[DNT] Ping Crystalspine Winner's pet"] = {
393428,
},
["Storm Smite"] = {
393429,
393431,
393452,
},
["Draconic Augmentation"] = {
393438,
},
["Strong Gust"] = {
393439,
},
["Crow's Nest [DNT]"] = {
393445,
393473,
},
["On Rugged Dragonscale [DNT]"] = {
393447,
},
["Volunteer for Lookout"] = {
393450,
393474,
},
["Hardened Scales"] = {
393453,
441180,
},
["Molten Belch"] = {
393454,
},
["Emerald Dreamtime"] = {
393455,
},
["Stormwrought Despoiler"] = {
393459,
},
["Disarm (visual)"] = {
393461,
},
["Race Time Announcement"] = {
393462,
393529,
},
["Savage Reprisal"] = {
393465,
},
["Don't Fight Me [DNT]"] = {
393466,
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
["Bulldoze"] = {
393476,
393478,
1266275,
1266286,
},
["On Defiant Dragonscale [DNT]"] = {
393479,
},
["Kill Zone"] = {
393480,
459919,
459921,
1232952,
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
["Reverse Trap"] = {
393507,
393508,
},
["[DNT] Whelpling Conditional Name Override"] = {
393509,
393664,
393732,
393736,
393737,
},
["Molten Pour"] = {
393510,
393511,
393512,
393526,
408635,
409091,
413075,
},
["Pretense of Instability"] = {
393515,
393516,
},
["Event if Q03a/b Both Done [DNT]"] = {
393517,
394039,
},
["Heated Stomp"] = {
393521,
393522,
393524,
393525,
393552,
},
["Rot Trap"] = {
393527,
393535,
393545,
},
["Channel: Carry Bookstack Upper [DNT]"] = {
393530,
},
["Freezing Atmosphere"] = {
393531,
393544,
},
["[DNT] Scalewatch Caverns - WQ 01 - Kill Credit"] = {
393534,
},
["Path of Fire"] = {
393537,
393539,
393546,
393548,
393567,
393577,
393578,
393581,
},
["Lava Toss"] = {
393538,
393540,
393542,
393543,
393553,
393554,
410609,
410641,
},
["10.0 Sound"] = {
393541,
},
["Gale Swipe"] = {
393547,
},
["Primal Inspiration"] = {
393549,
},
["Headwinds"] = {
393550,
393551,
},
["Chain Lightning Breath"] = {
393556,
393557,
393559,
393560,
393564,
},
["Flameshower"] = {
393569,
393588,
393593,
399690,
},
["Cindershard Igniter"] = {
393573,
393576,
},
["Flame Igniter"] = {
393582,
},
["Master's Hammer"] = {
393583,
393853,
396958,
455533,
1224093,
},
["Horn Swipe"] = {
393584,
},
["Despawn Vendor Items"] = {
393591,
},
["Vendor"] = {
393594,
1218097,
1262247,
},
["Expulse Energy"] = {
393599,
393602,
},
["Summon Fragmented Energy Core"] = {
393600,
},
["Spear of the Mountain"] = {
393601,
393610,
393615,
393616,
393619,
},
["Violent Combustion"] = {
393604,
393612,
393749,
398204,
398985,
422484,
},
["Swallow Life"] = {
393607,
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
["[DNT] Scalewatch Caverns - WQ 01 - Take Key"] = {
393625,
},
["Death Knight Unholy Class Set 2pc"] = {
393626,
},
["Death Knight Unholy Class Set 4pc"] = {
393627,
394896,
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
["Mountainous Rupture"] = {
393667,
393669,
393671,
393676,
393680,
393687,
393694,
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
["Shattered Fragment"] = {
393686,
1236704,
1236713,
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
["Conjure Boiler"] = {
393696,
394079,
394113,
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
["Warrior Arms Set 4pc"] = {
393706,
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
["Heartpiercer"] = {
393718,
},
["Seared Earth"] = {
393720,
393723,
},
["Gale Swoop"] = {
393722,
393772,
393773,
},
["Rogue Assassination Class Set 2pc"] = {
393724,
},
["Rogue Assassination Class Set 4pc"] = {
393725,
},
["Water Missile [DNT]"] = {
393726,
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
["Battle Howl"] = {
393731,
},
["Dracthyr: Azure Strike [DNT]"] = {
393733,
},
["Searing Hammer"] = {
393735,
393739,
393743,
393747,
},
["Ping Fish [DNT]"] = {
393738,
},
["Dracthyr: Pyre (Impact) [DNT]"] = {
393740,
},
["Dracthyr: Pyre [DNT]"] = {
393741,
},
["Blazing Ejections"] = {
393742,
393754,
},
["Languid Bloom"] = {
393744,
393750,
393753,
},
["Dracthyr: (TimeSpiral>ObsidianScales) [DNT]"] = {
393745,
},
["Sparring Aura: AzureStrike/Pyre/TimeSpiral/ObsidianScales [DNT]"] = {
393746,
},
["Spawns of the Mountain"] = {
393748,
},
["Fully Repair (DNT)"] = {
393757,
396604,
},
["Path of Proven Worth"] = {
393764,
},
["Path of the Grand Magistrix"] = {
393766,
},
["Event if Expansion Live [DNT]"] = {
393770,
},
["Magma Breath"] = {
393783,
393784,
},
["Adventure Mode"] = {
393788,
},
["Tinker: Arclight Vital Correctors"] = {
393796,
},
["Activated Defense Systems"] = {
393798,
},
["[DNT] Coulisa Flavor - Entrance"] = {
393805,
},
["Earth Torrent"] = {
393806,
393808,
},
["Freezing Spray"] = {
393810,
396738,
},
["Sacred Wave"] = {
393811,
456100,
456940,
},
["Frozen Web"] = {
393813,
},
["Water Spout (DNT)"] = {
393814,
},
["Short Circuitry"] = {
393815,
},
["Observation Protocol"] = {
393816,
},
["Hardened Shards"] = {
393817,
},
["Horn Swing"] = {
393820,
},
["Putting on Hot Springs Sunglasses [DNT]"] = {
393821,
},
["Internal Struggle"] = {
393822,
},
["Arclight Vital Correctors Recharging"] = {
393829,
},
["Molten Slash"] = {
393830,
393842,
},
["Freezing Venom"] = {
393835,
393843,
},
["Smothering Seashell"] = {
393836,
395652,
395655,
},
["[DNT] Force Mount into Ready Anim"] = {
393837,
},
["Qalashi Wingshredder"] = {
393839,
394390,
},
["Wrath of Ashkaz"] = {
393840,
393841,
},
["[DNT] Area Trigger - Flavor Conversation A"] = {
393844,
393845,
},
["[DNT] Area Trigger - Flavor Conversation B"] = {
393846,
393847,
},
["[DNT] Area Trigger - Flavor Conversation C"] = {
393848,
393849,
},
["[DNT] Area Trigger - Flavor Conversation D"] = {
393850,
393851,
},
["[DNT] Blind Visual"] = {
393852,
},
["Titan Jump Pad Disabled"] = {
393854,
},
["Call Sentinels"] = {
393855,
393946,
393947,
393948,
},
["Water Elemental Stomp (DNT)"] = {
393857,
},
["Water Elemental Stomp - Jump Land (DNT)"] = {
393858,
},
["[DNT]Liang Test"] = {
393860,
},
["Titan Jump Pad - Earth to Fire"] = {
393863,
},
["Tooth Trap"] = {
393864,
393865,
393867,
},
["Orb of the Obsidian Scale"] = {
393866,
393893,
393896,
},
["Improved Flash Heal"] = {
393870,
},
["[DNT] Ruby Gardener - Cosmetic"] = {
393871,
394107,
394397,
},
["Pick Renown Breadcrumb Quest Giver [DNT]"] = {
393872,
},
["Through the Nether (DNT)"] = {
393873,
},
["Emerald Isle Centaur Procession"] = {
393874,
},
["Summon Reverse Polymorphic Rune [DNT]"] = {
393875,
},
["Crashing Stomp"] = {
393876,
},
["[DNT] Ruby Gardener - Digging Action"] = {
393877,
393878,
},
["Sweeping Flames"] = {
393880,
393881,
393882,
},
["Titan Jump Pad - Fire to Earth"] = {
393883,
},
["Unshackled"] = {
393884,
},
["Zeldis Flung [DNT]"] = {
393885,
},
["Enflamed Desperation"] = {
393886,
393892,
},
["Titan Jump Pad - Earth to Frost"] = {
393887,
},
["Titan Jump Pad - Frost to Earth"] = {
393889,
},
["Reverse Card Damages"] = {
393891,
},
["Hallowed Helm"] = {
393900,
},
["Portal to Azure Vault Boss 01"] = {
393902,
},
["[DNT] All Whelpling Conditional Name Override"] = {
393904,
},
["Titanic Fragmentation"] = {
393907,
393908,
393909,
393910,
393911,
393912,
},
["Create Item [DNT]"] = {
393913,
459395,
461907,
464517,
464948,
468983,
469254,
471461,
471462,
471464,
471466,
1214510,
1219069,
1219109,
1235536,
1236297,
1236567,
1240487,
1240489,
1262031,
},
["[DNT]Molten Slash AI Aura"] = {
393916,
},
["War Orders"] = {
393933,
},
["Malfunctioning Barrier"] = {
393937,
},
["Eating Banana"] = {
393938,
},
["Starweaver"] = {
393940,
},
["Starweaver's Warp"] = {
393942,
},
["Starweaver's Weft"] = {
393944,
},
["Rattle the Stars"] = {
393954,
},
["Waning Twilight"] = {
393956,
393957,
},
["[DNT] Drakonid Sitting/Reading - Left Hand"] = {
393975,
},
["Slyvern Mount Bought [DNT]"] = {
393976,
},
["Fleeting Sands"] = {
393977,
},
["Sandless"] = {
393978,
},
["Quicksilver Sands"] = {
393979,
},
["Shuffling Sands"] = {
393985,
},
["[DNT]Stealth"] = {
393986,
393990,
393996,
394099,
394105,
},
["Temporally-Locked Sands"] = {
393989,
},
["[DNT] Hold Bomb"] = {
393992,
},
["Weary Sands"] = {
393994,
},
["Circuit Crash"] = {
393998,
},
["Redirection"] = {
393999,
},
["Sculpting Leather Finery"] = {
394001,
},
["Spark of Madness"] = {
394003,
},
["[DNT] Delayed Conditional Name"] = {
394004,
394020,
},
["A Cultivator's Colors"] = {
394005,
},
["Rockin' Mining Gear"] = {
394006,
},
["A Production-Grade Display"] = {
394007,
},
["A Looker's Charm"] = {
394008,
},
["Fishing For Attention"] = {
394009,
1303610,
},
["Dressed To Kill"] = {
394011,
},
["Glider Vehicle"] = {
394012,
},
["An Eye For Shine"] = {
394015,
},
["Artist's Duds"] = {
394016,
},
["Improved Shadow Techniques"] = {
394023,
},
["[DNT] Throw Bomb"] = {
394024,
},
["[DNT] Drop Bomb"] = {
394025,
},
["Pull Back"] = {
394034,
423199,
},
["Fun Detected"] = {
394040,
394042,
},
["Flesh Parachute"] = {
394041,
},
["[DNT] Scalewatch Caverns - WQ 01 - Give Key"] = {
394051,
},
["DNT - Iskaara Tuskarr - Rank 02 Unlock Quest"] = {
394052,
},
["Dragon Isle's Tracker"] = {
394053,
394077,
},
["Fallingwater Blessing"] = {
394054,
},
["Vanguard's Determination"] = {
394056,
},
["DNT - Iskaara Tuskarr - Rank 15 Unlock Quest"] = {
394057,
},
["Anatomical Knowledge"] = {
394059,
},
["Bee Sting"] = {
394060,
},
["[DNT] Kill Credit - Cirrus Flower"] = {
394064,
},
["Denizen of the Dream"] = {
394065,
394076,
},
["DNT - Valdrakken Accord - Rank 02 Unlock Quest"] = {
394071,
},
["[DNT] Garden Flavor - B"] = {
394075,
},
["Hitstop"] = {
394078,
394857,
395063,
397824,
},
["Friend of the Fae"] = {
394081,
394083,
},
["[DNT] Flappucino Aura"] = {
394091,
},
["Waiting for the Old Belfyr"] = {
394092,
},
["Dust in the Wind"] = {
394093,
},
["Sundered Firmament"] = {
394094,
394103,
394106,
394108,
},
["[DNT] Garden Flavor"] = {
394096,
},
["[DNT] Garden Flavor - A"] = {
394097,
},
["[DNT] Garden Flavor - C"] = {
394098,
},
["[DNT] Garden Flavor - D"] = {
394100,
},
["Aerial Charge"] = {
394102,
394129,
394368,
394687,
},
["[DNT] Flappuccino Spell Aura"] = {
394117,
},
["Event (DNT)"] = {
394118,
396057,
},
["Carrying Flowers [DNT]"] = {
394134,
},
["Holding Jar [DNT]"] = {
394135,
},
["Forge Eruption"] = {
394141,
},
["Heard [DNT]"] = {
394143,
394145,
394146,
394147,
394148,
394149,
},
["[DNT] Blazebound"] = {
394151,
},
["Boulderfists"] = {
394157,
394158,
394159,
},
["Zone Accepted"] = {
394163,
},
["[DNT] Cygenoth's True Form"] = {
394166,
},
["[DNT] Gelikyr Kids Flavor Convos"] = {
394169,
},
["Plant Dragon Isles Seed"] = {
394170,
},
["Strike Vulnerabilities"] = {
394173,
},
["Bivigosa's Blood Sausage"] = {
394174,
},
["Azureweaving"] = {
394176,
394177,
394178,
},
["[DNT] Pick Hooves"] = {
394179,
},
["Timeweaving"] = {
394180,
394181,
394182,
},
["Craft Creche Crowler"] = {
394184,
394185,
394196,
394197,
},
["Plant Decayed Dragon Isles Seed"] = {
394188,
},
["Runed Serevite Rod"] = {
394189,
},
["Pesca's Protection"] = {
394202,
},
["Fallingwater Blessing Restoration"] = {
394204,
},
["Tseg's Tenacity"] = {
394205,
},
["[DNT] Pickaxe Attack 1h Snow Poof"] = {
394206,
},
["Transmutation"] = {
394207,
},
["Plant Propagating Dragon Isles Seed"] = {
394208,
},
["[DNT] Yeti Wear Hard Construction Hat"] = {
394210,
},
["[DNT] Yeti Hold hobo Sack"] = {
394211,
},
["Propagating Seedling Cast"] = {
394213,
394231,
394236,
394247,
394248,
394249,
394250,
394251,
394252,
},
["Cruel Inspiration"] = {
394215,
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
["[DNT] Gelikyr Flavor - Self Ping"] = {
394241,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 01"] = {
394245,
},
["Cruel Epiphany"] = {
394253,
},
["Cobalt Cutthroat"] = {
394258,
394259,
},
["Throw Crab Trap"] = {
394261,
394266,
394270,
},
["Worldbreaker's Wrath"] = {
394262,
394267,
394268,
394269,
},
["Vicious Cleaving"] = {
394263,
394264,
394265,
},
["[DNT] Ensnaring Trap"] = {
394271,
},
["Plant Agitated Dragon Isles Seed"] = {
394273,
},
["Golem Stand"] = {
394274,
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
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 02"] = {
394279,
},
["Create Rousing Order"] = {
394280,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 03"] = {
394281,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 04"] = {
394282,
},
["[DNT] Dracthyr Evoker Login RTC (Post-Movie) Room 05"] = {
394283,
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
["Watery Skewer"] = {
394288,
},
["Marked for Dgrlrggrth"] = {
394291,
},
["Flame Destabilization"] = {
394293,
394295,
396894,
},
["Bubbled [DNT]"] = {
394297,
406721,
},
["Lethal Command"] = {
394298,
},
["Unstable Flame"] = {
394299,
394300,
394301,
394302,
},
["Memory of a Tormented Marshal"] = {
394304,
394305,
},
["Immovable Object"] = {
394307,
},
["Swift Death"] = {
394309,
},
["Instigate"] = {
394311,
},
["Whale Bone Tea Set"] = {
394317,
},
["Dragon Tea Set"] = {
394318,
},
["Secret Stratagem"] = {
394320,
},
["Devious Stratagem"] = {
394321,
},
["Expedition Explosives"] = {
394322,
},
["Clearing Charge"] = {
394323,
},
["Faint Glow"] = {
394335,
},
["Salty Spike"] = {
394336,
},
["Reactive Bedrock"] = {
394340,
394347,
},
["Drain Water"] = {
394345,
394348,
},
["Review Box Positive response [DNT]"] = {
394353,
},
["Rime Claw"] = {
394355,
},
["[DNT] Alvin the Anvil is, in fact, an Anvil"] = {
394363,
394364,
},
["Find The Mark"] = {
394366,
},
["[DNT] 10FX Earth Beam"] = {
394370,
},
["Hit the Mark"] = {
394371,
},
["[DNT] Eating Dragonfruit"] = {
394372,
},
["So fashionable, again!"] = {
394379,
},
["Focusing Aim"] = {
394384,
},
["Zeldis Sunglasses stolen [DNT]"] = {
394387,
},
["Bestial Barrage"] = {
394388,
},
["[DNT] Taivan has Stopped Self Version"] = {
394389,
},
["Forgotten Melodies"] = {
394392,
},
["[DNT] Hold Watering Can"] = {
394396,
},
["Ravenous Roar"] = {
394399,
},
["Limitless Potential"] = {
394402,
},
["Secondary Passenger Override"] = {
394407,
},
["Let Go"] = {
394408,
},
["Gathering Starstuff"] = {
394412,
},
["Hungering Rage"] = {
394413,
1221133,
},
["Touch the Cosmos"] = {
394414,
394451,
450356,
450360,
},
["Recently Tempered"] = {
394420,
},
["Watered!"] = {
394424,
},
["Inverted Charge"] = {
394425,
394549,
},
["Stabilize Flame"] = {
394427,
394482,
},
["Wild Nokhud Rage"] = {
394429,
},
["[DNT] Ping Gerithus"] = {
394445,
},
["Paralytic Toxins"] = {
394450,
},
["Broodkeeper's Blaze"] = {
394452,
394453,
},
["Broodkeeper's Barrier"] = {
394455,
394456,
},
["Dragon Glyph Resonance"] = {
394458,
394515,
394517,
394518,
394521,
394522,
394523,
394526,
394529,
394537,
394538,
394539,
394541,
394542,
394543,
394545,
394546,
394547,
394548,
394551,
394553,
394554,
394555,
394556,
394557,
394592,
394594,
394600,
394601,
394605,
394611,
394612,
394626,
394627,
394629,
394630,
394631,
394632,
394633,
394634,
394635,
394636,
394637,
394638,
394650,
394655,
394656,
394657,
403266,
403310,
403312,
403314,
403316,
403322,
403324,
403328,
404998,
405023,
405026,
405027,
405031,
405033,
405034,
405037,
425984,
425985,
425987,
425988,
425989,
425990,
425991,
425993,
},
["Inspired by Frost and Fire"] = {
394460,
},
["Inspired by Fire and Earth"] = {
394461,
},
["Inspired by Frost and Earth"] = {
394462,
},
["Burning Roar"] = {
394464,
395427,
398981,
},
["Earth Eruption"] = {
394470,
394473,
394476,
},
["Life Pools Landing Timeline Scene Cancel [DNT]"] = {
394481,
},
["Review Box Used [DNT]"] = {
394484,
},
["Bellowing Gust"] = {
394485,
394838,
454945,
454948,
},
["Searing Devastation"] = {
394487,
394488,
394489,
},
["Not the Boat You're Looking For"] = {
394490,
394491,
},
["Eruptive Stomp"] = {
394492,
394494,
394508,
394665,
},
["Volcanic Upheaval"] = {
394496,
394499,
394501,
394502,
394503,
462317,
462318,
462469,
},
["Bloody Healing"] = {
394504,
},
["Elemental Codex of Ultimate Power"] = {
394505,
},
["Swirling Magma"] = {
394506,
394535,
},
["Searing Plate"] = {
394509,
},
["Void Eruptions"] = {
394512,
394513,
394516,
394519,
394524,
417890,
417891,
417893,
},
["Rushing Stream"] = {
394525,
394530,
},
["Overflowing Flame"] = {
394528,
394560,
394561,
394562,
},
["Time Bender"] = {
394544,
},
["Luminous Force"] = {
394550,
},
["Lifespark"] = {
394552,
443176,
443177,
},
["Flame Detonation"] = {
394558,
394619,
},
["Vigorous Lifeblood"] = {
394559,
394570,
},
["Violent Roar"] = {
394563,
},
["Critical Growth"] = {
394565,
},
["Burgeoning Lifeblood"] = {
394571,
},
["Frigid Fury"] = {
394573,
394708,
},
["[DNT] Sit + Eat Cooked Meat"] = {
394586,
394587,
},
["Chill Out"] = {
394588,
394590,
394596,
420170,
},
["Raise Hound"] = {
394591,
},
["Grievous Roar"] = {
394598,
},
["Berserk Barrage"] = {
394604,
394606,
395612,
},
["Light Weaving"] = {
394609,
},
["Sunglasses stolen slime pulse [DNT]"] = {
394613,
},
["Zeldis Ooze found [DNT]"] = {
394617,
},
["Torc of Passed Time"] = {
394621,
},
["Shield of Absolution"] = {
394624,
},
["Rapid Charge"] = {
394639,
},
["Frozen Slam"] = {
394641,
},
["Toxic Swog"] = {
394642,
},
["Merciless Gore"] = {
394647,
},
["Rotting Spray"] = {
394649,
394654,
394659,
},
["Seismic Accumulation"] = {
394651,
},
["Greasy Guts Disease"] = {
394658,
},
["Poisonous Harvest"] = {
394660,
},
["Force: Return to Deck [DNT]"] = {
394661,
394739,
},
["Gut Spew"] = {
394662,
},
["Expel Slimes"] = {
394663,
394666,
394668,
394690,
394691,
},
["Lightspark"] = {
394667,
},
["Elemental Mastery"] = {
394670,
},
["Force: Teleport to Docks [DNT]"] = {
394671,
394742,
398440,
},
["Burst!"] = {
394675,
1273102,
1273141,
1273305,
1273306,
},
["Maelstrom of Elements"] = {
394677,
},
["[DNT] Inside The Tower"] = {
394678,
},
["Chaos Maelstrom"] = {
394679,
},
["Orb Lightning Run Away"] = {
394682,
394684,
},
["Molten Wave"] = {
394685,
394688,
394694,
},
["Overflowing Frost"] = {
394686,
394710,
394711,
394712,
},
["Awaken Soul"] = {
394692,
},
["Storm Announcement [DNT]"] = {
394695,
},
["Merithra's Blessing"] = {
394704,
1256577,
1256579,
1256581,
1256682,
1256688,
1256689,
},
["Frost Detonation"] = {
394705,
394706,
},
["Memory of Tyr"] = {
394713,
},
["Ally of the Light"] = {
394714,
394715,
},
["River's Rage"] = {
394717,
},
["Tutaqan's Commendation"] = {
394718,
},
["Damcrusher"] = {
394721,
},
["Deflecting Light"] = {
394727,
},
["Overflowing Earth"] = {
394728,
394732,
394734,
394735,
},
["Prayer Focus"] = {
394729,
},
["Totemic Inspiration"] = {
394733,
},
["Exp"] = {
394736,
},
["Vicious Sabertooth"] = {
394737,
394738,
},
["Raszageth Convo (DNT)"] = {
394740,
},
["Showdown (DNT)"] = {
394741,
},
["Messy Eating [DNT]"] = {
394744,
},
["Overflowing Storm"] = {
394748,
394751,
394752,
394753,
},
["Storm Detonation"] = {
394749,
394750,
},
["Brief Outing"] = {
394754,
},
["Khadgar's Servant"] = {
394759,
},
["Kalecgos's Aid"] = {
394760,
396403,
},
["No Mounting Aura"] = {
394761,
400539,
},
["Fluid Burst"] = {
394762,
394764,
},
["Backhand Slash"] = {
394763,
},
["Electrified Storm"] = {
394768,
394769,
394773,
},
["[DNT] Move Boss to Cosmetic Phase"] = {
394772,
},
["Cultivate"] = {
394774,
394798,
395015,
},
["Blazing Meteor"] = {
394776,
},
["Ty'Foon's Typhoon"] = {
394779,
394782,
},
["How to Train a Dragonkin"] = {
394788,
},
["Brewmaster's Rhythm"] = {
394797,
},
["Raging Cyclone"] = {
394807,
394814,
394817,
},
["Flame Jab"] = {
394811,
},
["Frost Destabilization"] = {
394818,
394825,
396898,
},
["Heated Roar"] = {
394824,
396610,
},
["[DNT] Cancel Primalist RP"] = {
394830,
},
["Let's Get Dangerous!"] = {
394831,
},
["Glyph Notify"] = {
394835,
},
["Kill Credit: Hunt Complete"] = {
394836,
},
["Earth Destabilization"] = {
394837,
394841,
396903,
},
["Unstable Earth"] = {
394842,
394844,
394846,
394847,
426920,
},
["Rock Slide"] = {
394843,
394853,
394865,
},
["Septic Wounds"] = {
394845,
},
["Maddened By Storm [DNT]"] = {
394850,
},
["Kill Credit: Dragonbane Keep Complete"] = {
394851,
},
["Encounter Defeated Bonus"] = {
394852,
395044,
395046,
395047,
395048,
},
["Storm Destabilization"] = {
394856,
394859,
396905,
},
["Unstable Storm"] = {
394860,
394862,
394866,
394867,
396821,
},
["Bronze Swoop"] = {
394861,
},
["Vile Infusion"] = {
394863,
},
["Stabilize Frost"] = {
394870,
394874,
},
["Mining Tool Equipped (DNT)"] = {
394872,
},
["Kill Credit: Feast Complete"] = {
394877,
},
["Stabilize Earth"] = {
394878,
394880,
},
["Vicious Follow-Up"] = {
394879,
},
["Stabilize Storm"] = {
394881,
394883,
},
["Kalendormu Ping"] = {
394882,
394945,
},
["Fracturing Charge"] = {
394887,
394891,
394897,
394901,
394905,
394907,
394911,
396922,
},
["Brutal Opportunist"] = {
394888,
},
["Skip Obsidian Citadel"] = {
394889,
},
["Phase: NEVER [DNT]"] = {
394892,
},
["Flame Cudgel"] = {
394893,
394898,
},
["Honed Blades"] = {
394894,
},
["Juggernaut Charge"] = {
394895,
394900,
434920,
436200,
436203,
436217,
436220,
436255,
436256,
443293,
443299,
443382,
443412,
443493,
443495,
443497,
443768,
443776,
},
["Ghoulish Infusion"] = {
394899,
},
["Burning Slam"] = {
394903,
415408,
415409,
},
["Chilling Eruption"] = {
394912,
},
["Old Gods! [DNT]"] = {
394913,
},
["Mining Gear Equipped (DNT)"] = {
394914,
},
["Reserve Shard: Transport (Horde) [DNT]"] = {
394915,
},
["[DNT] Searing Meat"] = {
394916,
},
["Reserve Shard: Transport (Alliance) [DNT]"] = {
394919,
},
["Quaking Destruction"] = {
394921,
394922,
},
["Light of Creation"] = {
394927,
395998,
},
["Heaven's Nemesis"] = {
394928,
397118,
397119,
397478,
},
["Double Dance"] = {
394930,
},
["Thrill Seeking"] = {
394931,
},
["Seething Chaos"] = {
394934,
},
["Eye of the Storm VFX"] = {
394939,
},
["Wretched Croak"] = {
394940,
394941,
394942,
},
["Kicks of Flowing Momentum"] = {
394944,
},
["Fists of Flowing Momentum"] = {
394949,
394951,
},
["[DNT] Homeward Hound Vehicle Safety"] = {
394955,
},
["Dracthyr Stylish Hat [DNT]"] = {
394957,
},
["Decrepit Souls"] = {
394958,
},
["[DNT] Earth Dissolve In"] = {
394960,
413400,
},
["Gathering Shadows"] = {
394961,
},
["[DNT] Frost Dissolve In"] = {
394962,
},
["Dark Reveries"] = {
394963,
},
["Icicle Blast"] = {
394977,
},
["Staggering Stalactites"] = {
394982,
394987,
394989,
},
["Lightweight Shiv"] = {
394983,
},
["Piercing Whispers [DNT]"] = {
394990,
},
["Observing Whispers [DNT]"] = {
394991,
},
["Maddening Whispers [DNT]"] = {
394992,
},
["Touch of Ice"] = {
394994,
},
["QA Combat Test Trinket 2 (On Use Effect)"] = {
394995,
},
["[DNT] Update Player Phase/Auras After 14 Sec"] = {
395000,
},
["[DNT] Transport: Create Area Trigger"] = {
395002,
},
["Masterful Finish"] = {
395003,
},
["Bursting Energy"] = {
395006,
},
["[DNT] Bud Check"] = {
395011,
},
["Vanguard Sword"] = {
395014,
},
["Lava Dispersion"] = {
395016,
395017,
},
["Storm Infusion"] = {
395029,
1258889,
},
["[DNT] Flying Aggro Trigger"] = {
395030,
},
["[DNT] Flyer Enters Combat - Land Near Target"] = {
395031,
452248,
},
["[DNT] Scene 02 - Conversation"] = {
395033,
},
["[DNT] Ready Dragon"] = {
395034,
},
["[DNT] Not Ready"] = {
395036,
},
["[DNT] Force to Summon Dragon"] = {
395038,
},
["Consumed Soul"] = {
395045,
},
["Scare Away"] = {
395049,
},
["Icicle Brew Spray"] = {
395050,
},
["Keep Icicle Brew Handy [DND]"] = {
395051,
},
["Channel: Earth to Target (Stunned) (Between Hands) [DNT]"] = {
395053,
},
["Molten Fire"] = {
395054,
395243,
},
["[DNT] Conversation Aura"] = {
395055,
1303305,
},
["Obsidian Stone-Blind"] = {
395058,
},
["Earth Link"] = {
395061,
},
["[DNT] Granyth Energy Drain"] = {
395070,
},
["conversation test [DNT]"] = {
395071,
},
["Infinite"] = {
395074,
401218,
404159,
404163,
404377,
404390,
404398,
404399,
404401,
404412,
404414,
404416,
404567,
405653,
407257,
408021,
410510,
410815,
412028,
412335,
412336,
413624,
413659,
415478,
416276,
416277,
416960,
421685,
427924,
},
["[DNT] Tuskarr Holding Lantern"] = {
395075,
},
["Shield Spikes"] = {
395076,
395077,
},
["Molten Disgorge"] = {
395079,
395080,
395082,
395084,
395086,
395094,
},
["[DNT]Corrupt Soul"] = {
395083,
},
["[DNT] Khadgar Ready State"] = {
395089,
},
["Whelpling"] = {
395095,
},
["Blazing Talons"] = {
395097,
},
["Waiting for Lost Arvillo"] = {
395098,
},
["Bargain Hunter"] = {
395099,
},
["Sole Strip"] = {
395103,
395104,
395105,
395106,
395107,
},
["Sola Mors"] = {
395108,
},
["Grim Gnashing"] = {
395109,
},
["Parting Skies"] = {
395110,
},
["Guarding"] = {
395111,
},
["Lavajaw"] = {
395112,
395113,
},
["Fire Burp"] = {
395115,
},
["Can Have Fallingwater Blessing Outside Misty Vale [DNT]"] = {
395120,
},
["Rumbling Quake"] = {
395121,
395125,
420149,
428140,
428143,
},
["Vapor Blast"] = {
395122,
395123,
395159,
419823,
},
["DNT - Iskaara Tuskarr - Rank 03 Unlock Quest"] = {
395138,
},
["DNT - Iskaara Tuskarr - Rank 04 Unlock Quest"] = {
395139,
397062,
},
["DNT - Iskaara Tuskarr - Rank 06 Unlock Quest"] = {
395140,
},
["DNT - Iskaara Tuskarr - Rank 07 Unlock Quest"] = {
395141,
},
["DNT - Iskaara Tuskarr - Rank 09 Unlock Quest"] = {
395142,
},
["DNT - Iskaara Tuskarr - Rank 10 Unlock Quest"] = {
395143,
},
["DNT - Iskaara Tuskarr - Rank 11 Unlock Quest"] = {
395144,
397064,
},
["DNT - Iskaara Tuskarr - Rank 12 Unlock Quest"] = {
395145,
},
["DNT - Iskaara Tuskarr - Rank 13 Unlock Quest"] = {
395146,
},
["DNT - Iskaara Tuskarr - Rank 16 Unlock Quest"] = {
395147,
},
["Call of the Wind"] = {
395148,
},
["Ebon Might"] = {
395152,
395296,
404269,
411349,
412707,
413654,
423803,
426404,
},
["Immaculate Sac of Swog Treasures"] = {
395155,
},
["Weighted Sac of Swog Treasures"] = {
395156,
},
["Sucker Punch!"] = {
395161,
},
["Proto Quake"] = {
395163,
395164,
395165,
395166,
},
["Cancel Pulling Weeds [DNT]"] = {
395170,
},
["Wearing Several Hot Springs Lei [DNT]"] = {
395171,
},
["Burning Pinch"] = {
395173,
395177,
},
["Display Campaign (DNT)"] = {
395176,
},
["Squeaky!"] = {
395179,
},
["Dragonscale Expedition Renown"] = {
395181,
},
["Reckless Abandon"] = {
395183,
396749,
},
["Herbalism Tool Equipped (DNT)"] = {
395185,
},
["Storm Burst"] = {
395203,
395204,
395206,
},
["Valdrakken Accord Renown"] = {
395209,
},
["Reckless Bleeding"] = {
395212,
},
["[DNT] Trapped Warden Cosmetic"] = {
395218,
},
["In Upper Seat of the Aspects [DNT]"] = {
395219,
},
["Shattering Flame"] = {
395222,
395224,
395225,
395226,
395227,
395228,
},
["Vendor Respawn"] = {
395223,
},
["[DNT] Kill Credit: Watched SotA IGC"] = {
395229,
},
["Tuskarr Weapon Ready [DNT]"] = {
395230,
},
["Spirit Charge"] = {
395231,
395234,
395237,
395238,
1288300,
},
["[DNT] Colossal Causality - Death Cosmetic"] = {
395232,
},
["[DNT] Bloodelf hurt"] = {
395233,
1257109,
},
["Set All Profession Skills to 100"] = {
395235,
450951,
1260024,
},
["Enkine's Fever"] = {
395240,
},
["Verdant Bolt"] = {
395244,
395245,
},
["Check Threat List for Wranglers [DNT]"] = {
395251,
},
["Churning Tempest"] = {
395254,
395259,
395262,
},
["Thundering Orbs"] = {
395256,
},
["Thundering Orb"] = {
395260,
426748,
426757,
436742,
436789,
436794,
},
["Air Empowered"] = {
395264,
},
["Iridescent Ore"] = {
395269,
},
["Arcane Onslaught"] = {
395270,
395271,
395279,
395406,
395412,
395586,
395665,
395666,
395670,
395671,
395676,
395677,
395678,
395679,
},
["Storm Intensity"] = {
395272,
395341,
},
["Electric Surge"] = {
395273,
395278,
},
["Dreambloom"] = {
395275,
},
["Turn in Convo [DNT]"] = {
395276,
},
["Teleport: Valdrakken"] = {
395277,
},
["[DNT] Player Storm Buff"] = {
395280,
},
["Curious Hide"] = {
395282,
},
["Electrified Blast"] = {
395285,
},
["Portal: Valdrakken"] = {
395286,
395289,
},
["Portal Effect: Valdrakken"] = {
395287,
},
["Cloak of Internal Fire"] = {
395290,
},
["Misshapen Cloak of Life"] = {
395293,
},
["Explorers Wagon Light Load [DNT]"] = {
395294,
},
["Titanic Slam"] = {
395299,
395301,
},
["Azure Catastrophe"] = {
395300,
395302,
395304,
395309,
395310,
395312,
395314,
395334,
395337,
395338,
395339,
},
["Fishing [DNT]"] = {
395305,
397439,
},
["[DNT] Water Channel"] = {
395307,
},
["Area Trigger: Turn In (Circle + Arrow) [DNT]"] = {
395308,
451468,
466549,
1256034,
1259642,
},
["Arcane Emanation"] = {
395319,
395343,
395348,
395597,
395740,
395741,
},
["[DNT] RP Bed Jump"] = {
395320,
},
["Skinning Tool Equipped (DNT)"] = {
395335,
},
["Wrangling Proto-drakes"] = {
395340,
},
["Remove Visible Aura [DNT]"] = {
395344,
},
["Explosive Traps"] = {
395346,
395347,
395359,
395361,
},
["Fragmented Being"] = {
395351,
395352,
395353,
},
["[DNT] Cancel Player Stormbuff"] = {
395356,
},
["Channel: Show-Off (Multiple Elements) [DNT]"] = {
395357,
},
["Maruuk Centaur Renown"] = {
395358,
},
["Freed Tuskarr"] = {
395360,
},
["Salted Wounds"] = {
395362,
395364,
},
["[DNT] Drop Toy"] = {
395365,
},
["Electric Field"] = {
395366,
395367,
},
["Repeat Defender"] = {
395368,
395370,
},
["Fishing Tool Equipped (DNT)"] = {
395369,
},
["Boss Emote to Wranglers [DNT]"] = {
395371,
},
["Protect Flynn"] = {
395373,
},
["Swirling Gale"] = {
395377,
395379,
395380,
395381,
395382,
395383,
},
["Primal Stampede"] = {
395378,
397085,
397086,
397087,
},
["Whirling Doom"] = {
395385,
395386,
395387,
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
["Breath Precast"] = {
395403,
},
["[DNT] Destroyer Death Ping"] = {
395405,
},
["Iridikron Imprisoned"] = {
395409,
},
["[DNT] Destroyer Spawn Ping"] = {
395410,
},
["Vyranoth Imprisoned"] = {
395411,
},
["Jadefire Brand"] = {
395413,
395414,
},
["Contact Medicine"] = {
395416,
395428,
},
["Improved Adrenaline Rush"] = {
395422,
395424,
},
["Grand Theft Mammoth"] = {
395425,
405751,
405752,
405759,
},
["[DNT] Cancel Trouble with Taivan Auras"] = {
395430,
},
["Shape Tempest"] = {
395433,
395435,
},
["Gunfish Boots"] = {
395436,
},
["Gunfish Boots Explosion"] = {
395438,
},
["Viscous Toads"] = {
395440,
395444,
395445,
},
["[DNT] Gunfish Boots - Override Button"] = {
395441,
},
["[DNT] Obtain Primal Bear Cub"] = {
395443,
},
["Soul Sigils"] = {
395446,
},
["Vortex Roar"] = {
395448,
395450,
395453,
395454,
},
["Interceptor"] = {
395452,
1300582,
},
["DNT - Dragonscale Expedition - Rank 06 Unlock Quest"] = {
395455,
},
["DNT - Dragonscale Expedition - Rank 08 Unlock Quest"] = {
395456,
},
["Quest Highlight Control [DNT]"] = {
395462,
},
["Updraft Blast"] = {
395464,
395480,
395486,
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
["Seal Away"] = {
395479,
395484,
395485,
395494,
395500,
},
["Relentless Winds"] = {
395489,
395491,
395759,
},
["Scornful Haste"] = {
395492,
395495,
395498,
},
["Wild Lightning"] = {
395493,
395497,
395503,
395508,
474015,
474016,
474017,
474018,
474019,
1214327,
},
["Blender"] = {
395499,
},
["[DNT] Back to the Seat of the Aspects"] = {
395502,
},
["Thundering Chaos"] = {
395504,
395509,
395511,
395513,
395514,
},
["Sluggish Adoration"] = {
395505,
395516,
395517,
395518,
395532,
395535,
},
["Time Bolt"] = {
395506,
395507,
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
["Storm-Eater"] = {
395548,
395818,
395884,
395885,
395887,
395889,
},
["Living Inferno"] = {
395551,
395553,
395554,
395556,
},
["[DNT] Cosmetic Spawn State"] = {
395566,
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
["[DNT] Generic - 10s Fear"] = {
395582,
},
["Ensemble: Unchained Gladiator's Cloth Armor"] = {
395583,
},
["Iskaara Tuskarr Renown"] = {
395584,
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
["[DNT]Hunting Party - Zone 1 - Aura - Timer"] = {
395596,
},
["Prepared Time"] = {
395601,
395602,
395603,
},
["[DNT] Rocdrop Ping"] = {
395604,
},
["Pudgepin Screech"] = {
395606,
},
["Arcane Energy [DNT]"] = {
395607,
},
["Frozen Shut"] = {
395608,
},
["Flame Shielded"] = {
395610,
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
["Bluefeather Ally"] = {
395622,
395623,
},
["Embiggening Snail"] = {
395626,
395632,
},
["[DNT] Send Event: Personal Clones"] = {
395631,
},
["[DNT] Card - Self (YGR)"] = {
395633,
},
["Horrific Conjuration [DNT]"] = {
395634,
},
["Scene [dnt]"] = {
395635,
},
["[DNT]Hunting Party - Zone 2 - Aura - Timer"] = {
395636,
},
["[DNT]Hunting Party - Zone 3 - Aura - Timer"] = {
395637,
},
["[DNT]Hunting Party - Zone 4 - Aura - Timer"] = {
395638,
},
["Horrific Conjuration"] = {
395639,
395640,
395641,
395642,
395643,
395645,
395649,
},
["Forged in Frost"] = {
395646,
},
["Fiery Surge"] = {
395647,
},
["Soggy Blast"] = {
395648,
},
["Drop Ball"] = {
395657,
},
["Shatter Illustrious Insight (DNT)"] = {
395662,
},
["Combine Lesser Illustrious Insight (DNT)"] = {
395663,
},
["[DNT] Spawn State"] = {
395664,
},
["[DNT] Active State"] = {
395672,
430425,
},
["Dummy Aura Spawn [DNT]"] = {
395673,
398822,
399936,
},
["Prepare for Battle"] = {
395675,
},
["Testing [DNT]"] = {
395682,
400609,
},
["Animate Earthen Core"] = {
395683,
395684,
},
["Brutish Bellowing"] = {
395685,
},
["Brute Energize Aura [DNT]"] = {
395689,
},
["Infused Lightning"] = {
395691,
408387,
},
["Wild Brutality"] = {
395692,
395697,
395699,
395704,
395708,
395709,
395710,
395711,
395712,
395713,
395714,
395747,
396017,
396244,
396245,
},
["Brute Energize Aura Viz [DNT]"] = {
395693,
},
["Startled Chomp"] = {
395695,
},
["Dragon Isles Crushing"] = {
395696,
},
["Lustrous Scaled Hide"] = {
395700,
},
["Assorted Arcanocrystals"] = {
395705,
},
["Dense Hide"] = {
395706,
},
["Primal Ascendance"] = {
395707,
395783,
},
["Insert Coin"] = {
395716,
},
["Selected Shadowlands"] = {
395719,
397733,
},
["Place Toy 01 T1"] = {
395720,
},
["Toy - onSpawn"] = {
395723,
},
["Arclight Cannon"] = {
395724,
395729,
397885,
},
["Gain Prize -  Toy  01"] = {
395726,
},
["Teleport: Alterac Valley"] = {
395727,
},
["Anim Replacement Set"] = {
395731,
395732,
395733,
395748,
},
["Explorer Cat Hat [DNT]"] = {
395738,
},
["Return From Finality"] = {
395739,
},
["Black Dragon's Challenge Dummy"] = {
395752,
},
["Magma Bolt Volley"] = {
395756,
},
["Molten Reforge"] = {
395763,
395764,
395765,
},
["Arclight Gear"] = {
395770,
},
["Prospect Runic Core"] = {
395772,
},
["Ice Drop Fish"] = {
395782,
},
["In Fishing Hole: Over Water [DNT]"] = {
395785,
},
["Ruby Life Pools"] = {
395786,
},
["[DNT]RP Player Range Check Area Trigger"] = {
395788,
},
["Tubular Surfboard"] = {
395789,
},
["Teleport: Frostwolf Keep"] = {
395790,
},
["Gnarly Surfboard"] = {
395791,
},
["Thrall's Hearthstone"] = {
395792,
398099,
},
["Robbed!"] = {
395794,
395858,
},
["Channel: Hold Surfboard Overhead (Kid) [DNT]"] = {
395801,
},
["Launch Player Choice"] = {
395806,
419532,
},
["Surveyor's Seasoned Hood"] = {
395807,
},
["Channel: Hold Surfboard On Side [DNT]"] = {
395808,
},
["Surveyor's Seasoned Cord"] = {
395809,
},
["Boneshattering Blow"] = {
395810,
395811,
},
["Surveyor's Seasoned Gloves"] = {
395813,
},
["Surveyor's Seasoned Pants"] = {
395814,
},
["Surveyor's Seasoned Shoulders"] = {
395815,
},
["Magmatic Core"] = {
395816,
},
["Frost Barrier"] = {
395817,
395820,
396005,
},
["Deathless Rage"] = {
395819,
},
["Blessing of Frost"] = {
395821,
395898,
},
["[DNT] Show Menu"] = {
395822,
},
["[DNT] Contribution Made (10)"] = {
395823,
},
["Jagged Cuts"] = {
395824,
395832,
},
["onInteract with Toy (cap)"] = {
395825,
},
["Severing Gore"] = {
395827,
},
["Ohn'ahra's Kiss"] = {
395830,
},
["Rending Lightning"] = {
395833,
},
["Trailblazer's Toughened Coif"] = {
395839,
},
["Channel: Surfboard On Back [DNT]"] = {
395840,
},
["Trailblazer's Toughened Chainbelt"] = {
395844,
},
["Trailblazer's Toughened Grips"] = {
395845,
},
["Trailblazer's Toughened Legguards"] = {
395847,
},
["Trailblazer's Toughened Spikes"] = {
395851,
},
["Stonefall"] = {
395854,
395856,
395857,
423912,
423915,
423916,
},
["Gunky Lash"] = {
395855,
},
["Haunting Scream"] = {
395859,
},
["Pioneer's Practiced Belt"] = {
395863,
},
["Pioneer's Practiced Cowl"] = {
395864,
},
["Pioneer's Practiced Gloves"] = {
395865,
},
["Pioneer's Practiced Leggings"] = {
395867,
},
["Pioneer's Practiced Shoulderpads"] = {
395868,
},
["Sleepy Soliloquy"] = {
395872,
},
["Wakeboarding Rope [DNT]"] = {
395876,
},
["[DNT] Spirit of Thunder Ridge Wisp Visual"] = {
395877,
},
["Explorer's Expert Gauntlets"] = {
395879,
},
["Explorer's Expert Spaulders"] = {
395880,
},
["Explorer's Expert Greaves"] = {
395881,
},
["Explorer's Expert Helm"] = {
395883,
},
["Explorer's Plate Chestguard"] = {
395886,
},
["Surf Exit [DNT]"] = {
395890,
},
["[DNT] Hornswog Chorus Event Timer - Sound Only"] = {
395891,
},
["Erupting Bedrock"] = {
395893,
395894,
395895,
395896,
398067,
},
["Frozen Stomp"] = {
395899,
},
["Steady Feet"] = {
395900,
},
["[DNT] Restrict Player Targeting"] = {
395901,
},
["Chilling Step"] = {
395902,
395903,
},
["Freezing Slice"] = {
395924,
},
["Storm's Spite"] = {
395929,
395930,
},
["Waking Air"] = {
395932,
},
["Auto-Grant Talent [DNT]"] = {
395933,
395945,
},
["Summon Necrotic Totem"] = {
395934,
395935,
},
["Waking Frost"] = {
395940,
},
["Swiping Mangle"] = {
395942,
},
["Scorching Mucus"] = {
395943,
},
["Overpowering Aura"] = {
395944,
},
["Festering Burst"] = {
395947,
395949,
395950,
},
["Searing Slime"] = {
395948,
},
["Slug Slag"] = {
395951,
},
["Manaweaving"] = {
395954,
395955,
395956,
395957,
},
["[DNT] Tuskarr Kid Wear Sunglasses"] = {
395958,
},
["Allied Wristgaurds of Companionship"] = {
395959,
},
["Waking Earth"] = {
395960,
},
["[DNT] Cancel All Private Conversations"] = {
395966,
},
["Steel Shredder"] = {
395967,
},
["Crumbling Ice"] = {
395969,
395970,
},
["Chronomancer's Blessing"] = {
395971,
},
["Time Rush"] = {
395972,
},
["Edge Highlight (Yellow) + Transparency [DNT]"] = {
395973,
},
["Wearing Snow Glare Sunglasses"] = {
395978,
},
["[DNT] Kill Credit - Harleen Cued"] = {
395979,
},
["Overheated Armaments"] = {
395982,
},
["Purifying Armaments of the Scale"] = {
395983,
},
["Properly Soupervised"] = {
395985,
},
["James's Area Trigger Test"] = {
395986,
},
["Blistering Heat Armaments"] = {
395989,
},
["Torrential Crash"] = {
395991,
},
["[DNT] Restricted Player Targeting"] = {
395995,
},
["Territorial Display"] = {
396001,
396003,
},
["Vicious Peck"] = {
396007,
456147,
},
["Tears of Pain"] = {
396008,
396009,
396010,
},
["Downward Draft"] = {
396012,
396014,
396015,
},
["Upward Draft"] = {
396016,
397362,
397365,
},
["Fit of Rage"] = {
396018,
},
["Golden Barrier"] = {
396020,
396021,
396029,
},
["Molten Spikes"] = {
396022,
},
["Incinerating Roar"] = {
396023,
},
["Molten Spike"] = {
396024,
396025,
396026,
396028,
},
["Molten Fissures"] = {
396030,
},
["Molten Fissure"] = {
396031,
},
["Greater Flamerift"] = {
396033,
396094,
396099,
},
["Calming Aura"] = {
396034,
},
["Storm Flurry"] = {
396036,
},
["Surging Blast"] = {
396037,
396038,
},
["Flamescale Captain"] = {
396039,
},
["Adamant Defense"] = {
396041,
1227345,
1240833,
},
["Close as Clutchmates"] = {
396043,
},
["Hailburst"] = {
396044,
1307297,
},
["Twisted Heart"] = {
396046,
},
["[DNT] Untargetable VFX"] = {
396048,
},
["[DNT] Play Movie - Dragonflight IKE"] = {
396049,
1240582,
},
["Turtle Bait"] = {
396053,
396095,
},
["Waking Fire"] = {
396055,
},
["Breaker's Flag of Victory"] = {
396058,
},
["Water Focusing Totem"] = {
396059,
},
["Water Focusing Totem - Deactivate"] = {
396060,
},
["Generic Focusing Totem - Deactivated"] = {
396064,
},
["Empowered Totem"] = {
396066,
},
["Earthen Spikes"] = {
396069,
},
["Cat Nap"] = {
396073,
},
["[DNT] Abandon Quest - Cancel Conversation"] = {
396080,
},
["Elemental Edema"] = {
396084,
},
["Kaja'Cola Carrier Unit"] = {
396086,
396427,
466391,
471916,
471919,
471954,
},
["Savage Leap"] = {
396089,
396091,
396093,
1267650,
1267754,
1267894,
1269914,
1269915,
},
["[DNT] Conversation - Avethyra"] = {
396090,
},
["Kaja'Cola Dispenser"] = {
396096,
396097,
},
["Kaja'Cola: Sprint"] = {
396100,
},
["Kaja'Cola: Damage"] = {
396103,
},
["Kaja'Cola: Defense"] = {
396104,
},
["Hungering Flames"] = {
396107,
},
["Update Phase Shift and Zone Auras (Demon Creator)"] = {
396110,
},
["Fetid Rain"] = {
396115,
396116,
396117,
},
["Sight of Elusive Vorquin"] = {
396118,
},
["S.A.F.E.T.Y. Duplicator 76C"] = {
396119,
401312,
},
["[DNT] Generic Sound Squisher - RTC Audio Annihilator"] = {
396120,
},
["Teleport: Grim Batol"] = {
396121,
},
["[DNT] Cancel RTC Sound Squisher Aura"] = {
396122,
},
["Teleport: The Nokhud Offensive"] = {
396123,
},
["Teleport: The Azure Vault"] = {
396125,
},
["Teleport: Algeth'ar Academy"] = {
396126,
},
["Teleport: Uldaman: Legacy of Tyr"] = {
396127,
},
["Teleport: Neltharus"] = {
396128,
},
["Teleport: Brackenhide Hollow"] = {
396129,
},
["Teleport: Halls of Infusion"] = {
396130,
},
["Teleport: Temple of the Jade Serpent"] = {
396132,
},
["Self-Heating Rations"] = {
396133,
396404,
},
["Summon Predator (DND)"] = {
396134,
},
["Banana Deflection Device"] = {
396135,
},
["Hazardous Thoughts"] = {
396136,
396137,
396138,
396139,
},
["Artistic Inspiration"] = {
396140,
},
["Completing Masterpiece"] = {
396141,
},
["Feeling of Superiority"] = {
396149,
396150,
396151,
396153,
396154,
},
["Feeling of Inferiority"] = {
396152,
},
["Primal Sharpened Weapon"] = {
396155,
396156,
396157,
},
["[DNT] Clear Beaver Dam"] = {
396160,
},
["Khaz'gorite"] = {
396162,
},
["Dragon Isles Blacksmithing Knowledge (DNT)"] = {
396163,
},
["Spirit Totem Cosmetic Effect [DNT]"] = {
396165,
},
["Elementally Charged Stone"] = {
396169,
},
["Catching Some Rays"] = {
396170,
},
["Infused Pollen"] = {
396171,
},
["Fake It 'Til You Make It"] = {
396172,
396210,
},
["Saturated Bone"] = {
396173,
},
["Sands of Temporal Perfection"] = {
396176,
},
["Dead Man's Switch"] = {
396181,
466313,
466520,
},
["Fully Ruby Feasted"] = {
396184,
},
["Augmentation Evoker"] = {
396186,
462074,
1256942,
},
["Temporal Pocket"] = {
396190,
},
["Temporal Dilation"] = {
396194,
},
["Engineering Upgrade"] = {
396199,
},
["[DNT] Ruby Food Check"] = {
396202,
},
["Throw Chow!"] = {
396203,
},
["Toxic Stimulant"] = {
396208,
396218,
},
["Interesting Gold Pile"] = {
396213,
396214,
396215,
},
["Chasing Storm"] = {
396219,
},
["[DNT] Beaver Stuck Tracker"] = {
396221,
},
["Slip Away"] = {
396224,
},
["Presence Control"] = {
396225,
},
["[DNT] Beaver Stuck Tracker - Set Five Stacks"] = {
396227,
},
["Hold Fish (DNT)"] = {
396228,
396619,
397009,
},
["[DNT] Beaver Stuck Tracker - Remove One Stack"] = {
396229,
},
["Yennu's Kite"] = {
396236,
},
["Slip Away Land (DNT)"] = {
396237,
},
["Primal Attunement"] = {
396241,
396242,
396243,
397532,
},
["Explorer's Banner"] = {
396255,
396256,
396257,
408319,
409870,
},
["Detonating Stoneslam"] = {
396264,
},
["Stoneslam Detonation"] = {
396265,
},
["Mortal Suffering"] = {
396266,
},
["Mortal Stoneslam"] = {
396267,
396268,
396269,
396271,
},
["DNT - Iskaara Tuskarr - Rank 17 Unlock Quest"] = {
396270,
},
["DNT - Iskaara Tuskarr - Rank 18 Unlock Quest"] = {
396272,
},
["DNT - Iskaara Tuskarr - Rank 19 Unlock Quest"] = {
396273,
},
["DNT - Iskaara Tuskarr - Rank 21 Unlock Quest"] = {
396274,
},
["DNT - Iskaara Tuskarr - Rank 23 Unlock Quest"] = {
396276,
},
["[DNT] Cancel Ruby Aura"] = {
396277,
},
["DNT - Iskaara Tuskarr - Rank 24 Unlock Quest"] = {
396279,
},
["Fish Out of Water (DNT)"] = {
396280,
},
["DNT - Iskaara Tuskarr - Rank 25 Unlock Quest"] = {
396281,
},
["DNT - Iskaara Tuskarr - Rank 27 Unlock Quest"] = {
396283,
},
["DNT - Iskaara Tuskarr - Rank 28 Unlock Quest"] = {
396285,
},
["DNT - Iskaara Tuskarr - Rank 29 Unlock Quest"] = {
396293,
},
["DNT - Iskaara Tuskarr - Rank 30 Unlock Quest"] = {
396294,
},
["Maintain Aura: Squire Torrick [DNT]"] = {
396295,
},
["Clandestine Message"] = {
396296,
},
["Dragons Reunited Fade (DNT)"] = {
396297,
},
["Need Sparks of Life [DNT]"] = {
396298,
},
["Gunpowder Keg"] = {
396301,
},
["Gunpowder Bomb"] = {
396307,
396308,
},
["Lionguard Ensemble"] = {
396309,
},
["[DNT] Trigger Conversation + Ping Summon"] = {
396312,
1256082,
},
["Spread Decay"] = {
396314,
},
["Storming Barrier"] = {
396315,
},
["Bola Volley"] = {
396316,
},
["[DNT] Under Lion's Pride"] = {
396321,
},
["[DNT] Teleport to Outside Titan Facility"] = {
396324,
},
["Frost Entombment"] = {
396326,
396327,
396329,
396331,
396335,
396374,
},
["Quaking Pulse"] = {
396328,
},
["Storming Blow"] = {
396330,
},
["Periodic Test [DNT]"] = {
396334,
},
["Pocket Factory"] = {
396336,
396337,
1214986,
1214993,
1216210,
1216258,
1216259,
1216351,
1216352,
1216547,
1216548,
1216549,
1216550,
},
["Sentry Blast"] = {
396341,
},
["Fatal Chomp"] = {
396353,
},
["[DNT] Has Turtle Bait"] = {
396354,
},
["Azure Dispel"] = {
396356,
396373,
},
["Cooler Than You"] = {
396358,
},
["Blinding Slash"] = {
396360,
},
["Seed Bomb"] = {
396362,
},
["Mark of Wind"] = {
396364,
},
["Frigid Torment"] = {
396366,
},
["Toxic Spray"] = {
396367,
},
["Kalecgos's Aid (DNT)"] = {
396368,
},
["Mark of Lightning"] = {
396369,
},
["Glacial Destruction"] = {
396370,
399653,
},
["Collected Seeds"] = {
396371,
},
["Convoked Power"] = {
396375,
},
["[DNT]Root Creature for Seed Bomb"] = {
396378,
},
["Slippery Salmon"] = {
396381,
},
["Bakar Bait"] = {
396383,
396387,
},
["Hardened Crystals"] = {
396384,
},
["Magma Spray"] = {
396386,
401342,
401345,
405673,
},
["Glacial Crash"] = {
396388,
},
["Glacial Hail"] = {
396393,
396394,
},
["Rustling Bush (DNT)"] = {
396397,
396433,
396636,
396655,
},
["Frigid Blizzard"] = {
396399,
396400,
396401,
},
["[DNT] Scene 07 - Conversation"] = {
396405,
396408,
},
["Slippery Speed"] = {
396407,
},
["Primal Overload"] = {
396411,
},
["Dolphins [DNT]"] = {
396413,
},
["Hurricane Blast"] = {
396415,
397109,
},
["Portal to Jade Forest"] = {
396416,
},
["Highlight (DNT)"] = {
396419,
396420,
396422,
406537,
412016,
445543,
445592,
445595,
},
["Slippery Salmon Despawn Timer (DNT)"] = {
396421,
},
["Primal Flames"] = {
396432,
},
["Recruit Minion"] = {
396436,
},
["Slip Tech"] = {
396437,
},
["[DNT] Test: Area Trigger Print"] = {
396440,
},
["Enormous Explorer's Hat"] = {
396443,
396444,
},
["Personal Space Infringer"] = {
396446,
},
["Voraxian visits a boat [DNT]"] = {
396448,
},
["Flashy Rocks Aura"] = {
396449,
},
["Butterfly Lantern"] = {
396450,
},
["[DNT] Butterfly Lantern"] = {
396453,
396456,
396458,
},
["Crystallizing Spray"] = {
396454,
},
["Ludicrous Speed Potion"] = {
396457,
},
["[DNT] Major Storms Cooldown Timer"] = {
396459,
},
["Whelp Sitting on Head [DNT]"] = {
396461,
},
["DNT - Valdrakken Accord - Rank 03 Unlock Quest"] = {
396465,
},
["Thawed Rejuvenating Spring"] = {
396466,
396472,
},
["Earthen Rupture"] = {
396467,
396474,
396488,
396489,
396495,
396496,
396503,
},
["Barrier Breach"] = {
396469,
},
["DNT - Valdrakken Accord - Rank 05 Unlock Quest"] = {
396470,
},
["Stop Kal Highlight (DNT)"] = {
396471,
},
["Stop Dispel Highlight (DNT)"] = {
396473,
},
["Primordial Bandage Scrap"] = {
396481,
},
["Selecting Drink"] = {
396482,
},
["Bubble Crash"] = {
396486,
396492,
},
["Convoked Fire"] = {
396487,
},
["DNT - Valdrakken Accord - Rank 06 Unlock Quest"] = {
396490,
},
["Convoked Frost"] = {
396494,
},
["Frozen Onslaught"] = {
396814,
396820,
1227501,
1227503,
1227518,
},
["DNT - Valdrakken Accord - Rank 07 Unlock Quest"] = {
396497,
},
["Highlight Check (DNT)"] = {
396499,
},
["Hat Toss"] = {
396500,
421669,
},
["Stonebore Rune"] = {
396501,
},
["Convoked Earth"] = {
396502,
},
["Convoked Lightning"] = {
396508,
},
["Deoxygenated Experience"] = {
396509,
},
["Clear Highlights (DNT)"] = {
396510,
},
["Dragonriding Debug Glyph Test [DNT]"] = {
396516,
},
["Throw Spear!"] = {
396528,
396531,
396838,
396841,
396842,
},
["Electrified Tripwires"] = {
396529,
396530,
396535,
396541,
396548,
},
["[DNT] Throw Spear!"] = {
396533,
396534,
396843,
},
["Dance, Dance 'Til You're Dead"] = {
396539,
},
["Cold Shoulders"] = {
396540,
},
["[DNT] Near Raven Hill Mansion"] = {
396542,
},
["Misplaced Coin Pouch"] = {
396543,
},
["Charred Ground"] = {
396544,
},
["Ipko Ghost Transform [DNT]"] = {
396547,
},
["[DNT] Send Event: Play ARTC"] = {
396554,
},
["Warbanner of Ire"] = {
396555,
396594,
397186,
},
["Thunderous Skies"] = {
396559,
},
["[DND] Quest Flag"] = {
396561,
},
["[DNT] Molten Boulder"] = {
396564,
},
["Dragons Reunited Cancel Fade (DNT)"] = {
396567,
},
["Rope Yank!"] = {
396569,
396570,
396572,
396574,
},
["Tempered Scales"] = {
396571,
},
["DNT - Valdrakken Accord - Rank 09 Unlock Quest"] = {
396573,
},
["Arcane Ice [DNT]"] = {
396576,
},
["Horn of Alacrity"] = {
396577,
396579,
396584,
396585,
396586,
396587,
},
["Shale Skin"] = {
396578,
},
["[DNT] Crystallized Steelshard Cosmetic Desaturate"] = {
396583,
},
["Sipping Kafa"] = {
396589,
},
["Teleport: Jeweled Coast"] = {
396591,
},
["Dreaming with Wistera"] = {
396593,
},
["Numbing Frost"] = {
396595,
},
["Echoes of the Storm"] = {
396597,
},
["DNT - Valdrakken Accord - Rank 10 Unlock Quest"] = {
396598,
},
["[DNT]Leave Area, play RTC2"] = {
396602,
},
["Shrieking Bleat"] = {
396605,
},
["Sparkcone"] = {
396606,
396622,
},
["Account Unlock Garrison Talents"] = {
396612,
},
["Shattering Bite"] = {
396613,
},
["Stone Venom"] = {
396614,
1298417,
1298418,
},
["Tempest Rend"] = {
396617,
},
["Flopping Tilapia"] = {
396621,
},
["Polymorph - Fancy Chair"] = {
396623,
},
["Storm Fissure"] = {
396624,
396649,
396779,
396801,
},
["Toxin Splash"] = {
396625,
},
["[DNT] Apply Override Bag of Helpful Goods"] = {
396626,
},
["Search Bag of Helpful Goods"] = {
396627,
456663,
},
["DNT - Valdrakken Accord - Rank 12 Unlock Quest"] = {
396628,
},
["Putrid Chomp"] = {
396629,
1244931,
},
["DNT - Valdrakken Accord - Rank 13 Unlock Quest"] = {
396630,
},
["DNT - Valdrakken Accord - Rank 17 Unlock Quest"] = {
396632,
},
["Summon Lunker (icy crab) - ice fishing"] = {
396633,
},
["Rustling Bush [DNT]"] = {
396634,
396662,
},
["DNT - Valdrakken Accord - Rank 18 Unlock Quest"] = {
396635,
},
["Bloody Pounce"] = {
396637,
396639,
411809,
427173,
427175,
427182,
},
["DNT - Valdrakken Accord - Rank 19 Unlock Quest"] = {
396638,
},
["Call Swoglets"] = {
396642,
},
["[DNT] Timeless Sight"] = {
396644,
},
["Wild Instinct"] = {
396645,
},
["Emerald Drowsiness"] = {
396647,
},
["[DNT]Ice Bomb Area Trigger Spell Visual"] = {
396652,
},
["DNT - Valdrakken Accord - Rank 20 Unlock Quest"] = {
396656,
},
["DNT - Valdrakken Accord - Rank 15 Unlock Quest"] = {
396657,
},
["Thundering Bolts"] = {
396659,
396660,
396661,
},
["DNT - Valdrakken Accord - Rank 21 Unlock Quest"] = {
396663,
},
["DNT - Valdrakken Accord - Rank 23 Unlock Quest"] = {
396664,
},
["Blazing Blast"] = {
396665,
401340,
},
["Slippery When Wet"] = {
396666,
396668,
},
["Hold Lots of Hearthstone Cards"] = {
396669,
},
["[DNT] Tuskarr Wear Bling Glasses"] = {
396670,
},
["DNT - Valdrakken Accord - Rank 25 Unlock Quest"] = {
396673,
},
["Rupturing Slash"] = {
396674,
404907,
},
["Hemorrhaging Rend"] = {
396675,
},
["[DNT] ] Chargath Teleport"] = {
396677,
},
["Final Gale"] = {
396681,
396691,
396929,
},
["Lost Arvillo"] = {
396683,
},
["Speedy Bugstorm"] = {
396684,
396685,
},
["Magma Nova"] = {
396689,
},
["Ambiguous Flight"] = {
396690,
},
["DNT - Valdrakken Accord - Rank 27 Unlock Quest"] = {
396692,
},
["Polymorph - Lamppost"] = {
396693,
},
["Fire Infusion [DNT]"] = {
396694,
},
["Earthbreaking Blows"] = {
396695,
396696,
396697,
},
["Offensive Alacrity Capsule"] = {
396700,
},
["DNT - Valdrakken Accord - Rank 28 Unlock Quest"] = {
396701,
},
["DNT - Valdrakken Accord - Rank 29 Unlock Quest"] = {
396702,
},
["Offer Barrel"] = {
396703,
396994,
397736,
397739,
},
["DNT - Valdrakken Accord - Rank 30 Unlock Quest"] = {
396704,
},
["[DNT]Volcano Spawn"] = {
396707,
},
["Glacial Claw"] = {
396708,
},
["[DNT]Random Arcane Effect Trigger Spell"] = {
396711,
},
["Splinterbark"] = {
396716,
},
["Flag Quest [DNT]"] = {
396726,
466227,
466228,
466229,
466230,
},
["Vault Lurker"] = {
396728,
396730,
396732,
},
["Iskaara Waterwalkers"] = {
396729,
},
["Treasure Room"] = {
396731,
398173,
408073,
1318775,
},
["[DNT] Waterwalkers - Override Button"] = {
396733,
},
["Storm Shroud"] = {
396734,
},
["Bloated Corpse"] = {
396735,
396745,
396750,
},
["[DNT]Volcanic Eruption"] = {
396736,
},
["Colossal Leap"] = {
396739,
396740,
},
["Pinch-Pinch"] = {
396742,
},
["Taivan Test [DNT]"] = {
396744,
},
["[DNT] Reward Baby Turtle"] = {
396747,
},
["Glacial Fangs"] = {
396751,
396759,
},
["Glimpse of a Dream"] = {
396753,
400736,
},
["Replay Conversation [DNT]"] = {
396754,
},
["Timeshifted"] = {
396757,
415303,
},
["Dream Manifest [DNT]"] = {
396763,
},
["Wearing Waterwalkers"] = {
396764,
},
["Icarian Flight"] = {
396765,
396772,
},
["Wearing Watergliders"] = {
396766,
},
["Remove Tinker"] = {
396767,
},
["Clear Tracking"] = {
396773,
397589,
397591,
397614,
},
["Seismic Shield"] = {
396774,
},
["Earthen Brutality"] = {
396775,
},
["Powerful Flask of Renewal"] = {
396776,
},
["Tinker Removal Kit"] = {
396777,
},
["Breakable Standing Scrubbing (Actually Loops)"] = {
396778,
},
["Frozen Shield"] = {
396780,
},
["Plenary Transposition Drive"] = {
396781,
},
["[DNT] Human Taking Notes"] = {
396785,
},
["Chilling Pursuit"] = {
396786,
396797,
396810,
397088,
397089,
397090,
},
["Protective Ward of Flames"] = {
396787,
396803,
},
["Gusting Rime"] = {
396788,
396789,
396792,
396794,
396795,
},
["Caustic Sting"] = {
396796,
},
["Arcane Spotlight"] = {
396799,
},
["[DNT] Chasing the Wind Convo Started"] = {
396800,
},
["Frozen Spring"] = {
396804,
},
["Ear-Splitting Roar"] = {
396805,
},
["Savage Gore"] = {
396807,
},
["Arcane Hoverboard"] = {
396808,
},
["Personal Invisibility"] = {
396809,
},
["Mystic Blast"] = {
396812,
},
["Polymorph - Proto-Whelp"] = {
396815,
},
["Freezing Mucus"] = {
396823,
396828,
396829,
},
["Bolt of Winter"] = {
396825,
},
["[DNT] Quest Accept: Start Conversation"] = {
396831,
1227203,
},
["[DNT]Open Arcane Tome"] = {
396833,
},
["[DNT] Summon Cecilia"] = {
396839,
396840,
},
["[DNT] Despawn Tomul Clone"] = {
396845,
},
["[DNT] Chasing the Wind backup Convo Started"] = {
396847,
},
["Extracting knowledge"] = {
396849,
},
["[DNT] Inside Raven Hill Mansion"] = {
396851,
},
["[DNT] Fire Cloud Area Trigger Spell Visual"] = {
396852,
},
["Essence Tear"] = {
396854,
422559,
},
["Azureblade Leash Trigger"] = {
396855,
},
["Hot Gas"] = {
396858,
},
["Seismic Spike"] = {
396859,
},
["Sha Empowered Claws"] = {
396860,
396862,
},
["Crystal Blast"] = {
396861,
},
["10.0.5 - Stormwind/Orgrimmar - A/H - Trading Post - Monthly - JZB [DND]"] = {
396864,
},
["Cerulean Peaflower Tea"] = {
396867,
},
["Water Bubble Burst"] = {
396874,
},
["Clessington Raven Hill Force Reaction (DNT)"] = {
396875,
},
["Steamspout"] = {
396879,
},
["[DNT]Water Bubble Reduction"] = {
396880,
},
["Steam Bulwark"] = {
396881,
396882,
},
["Seismic Destruction"] = {
396884,
396888,
},
["Small Fire (Cosmetic) (Medium)"] = {
396885,
},
["Suppress Transforms [DNT]"] = {
396886,
},
["Teleport Corpses"] = {
396893,
},
["Shattering Armaments of the Scale"] = {
396896,
},
["Fragile Armaments"] = {
396897,
},
["Cancel Blocker Aura [DNT]"] = {
396900,
1308845,
},
["Account Unlock Garrison Talents Handler"] = {
396901,
},
["Soup Scene [DNT]"] = {
396902,
},
["Jade Fire Breath"] = {
396907,
},
["Odyn's Favor"] = {
396908,
396909,
},
["Frost Infusion [DNT]"] = {
396913,
},
["Earth Infusion [DNT]"] = {
396914,
},
["Air Infusion [DNT]"] = {
396915,
},
["Water Infusion [DNT]"] = {
396916,
},
["Abandoned Hunting Supplies"] = {
396923,
},
["Auspicious Winds"] = {
396927,
},
["Call Bakar!"] = {
396928,
},
["[DNT] Ping Cecilia - Raven Hill"] = {
396933,
},
["[DNT] Bakar Companion"] = {
396935,
},
["War Mode: Get Bloody Token [DNT]"] = {
396945,
},
["Bloody Token [DNT]"] = {
396948,
},
["Enormous Explorer's Hat [DNT]"] = {
396961,
},
["Phial"] = {
396962,
431969,
},
["[DNT] In Bounds"] = {
396967,
400398,
},
["Deterrent Blast"] = {
396969,
396971,
396974,
},
["[DNT] In Bounds Heartbeat"] = {
396970,
396973,
},
["Shared A Meal"] = {
396972,
},
["Summon invis bunny [DNT]"] = {
396978,
},
["Event Skybox Master"] = {
396980,
},
["[DNT] Storm Cloud"] = {
396982,
},
["[DNT]10.0 Dungeon - Centaur - Story - Drop PC Combat"] = {
396985,
},
["Cave Whelp Conversation  Suppression [DNT]"] = {
396988,
},
["Wave Boss Spawn Ping for Event Start Backup [DNT]"] = {
396992,
397000,
},
["DNT - Valdrakken Accord - Rank 26 Unlock Quest"] = {
396996,
},
["Kill Credit: Lithragosa [DNT]"] = {
396998,
},
["Kill Credit: Celormu [DNT]"] = {
396999,
},
["Shardling Companion"] = {
397001,
397002,
},
["Throw Net!"] = {
397003,
397024,
},
["Despawn Summon [DNT]"] = {
397006,
},
["Bouncing Bass"] = {
397012,
},
["[DNT] Disable InGameNav Test"] = {
397015,
},
["White Out [DNT]"] = {
397016,
},
["[DNT] Cutting Winds Trigger Visual"] = {
397018,
},
["Unstable Icestorm"] = {
397019,
397021,
},
["Empowering Updraft Visual [DNT]"] = {
397020,
},
["Ping Generic (DNT)"] = {
397025,
},
["[DNT] Throw Net!"] = {
397026,
},
["Wind Pressure"] = {
397027,
},
["Summon Hyena"] = {
397030,
397031,
465385,
},
["Throw Hyena Chow"] = {
397032,
397033,
397042,
},
["DNT - Iskaara Tuskarr - Rank 26 Unlock Quest"] = {
397034,
},
["Aligning Matter"] = {
397035,
397036,
},
["Corporeal Tear"] = {
397040,
397041,
},
["[DNT] Summon Vanessa"] = {
397044,
397046,
},
["[DND] Alliance Firework"] = {
397047,
},
["[DND] The Storms Fury"] = {
397049,
},
["Crafting Order Vendor Controller"] = {
397053,
},
["[DNT] Freed the Tuskarr"] = {
397054,
},
["Ruby Rooibus Tea"] = {
397055,
},
["Amber Barley Tea"] = {
397056,
},
["Spawn Ping Backup [DNT]"] = {
397057,
},
["Spell Ping Backup [DNT]"] = {
397058,
},
["Leafy Green Tea"] = {
397060,
},
["Black Coffee"] = {
397061,
},
["DNT - Iskaara Tuskarr - Rank 05 Unlock Quest"] = {
397063,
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
["Complete (DNT)"] = {
397079,
397080,
397081,
397082,
397083,
397084,
397397,
446127,
},
["Impaling Horn"] = {
397092,
397094,
},
["Kelp's Clutches"] = {
397093,
397095,
},
["Teleport to Cobalt Assembly"] = {
397097,
},
["Teleport to Cobalt Library"] = {
397098,
},
["Waiting for the Young Belvo"] = {
397101,
},
["Defender's Aegis"] = {
397103,
},
["RP Scene Sundered Flame Intro"] = {
397106,
},
["RP Scene Ransacking the Vault"] = {
397107,
},
["Tidal Barrier"] = {
397108,
},
["Primal Devastation"] = {
397112,
},
["[DNT] Teach Taxi Nodes"] = {
397116,
},
["Tarasek Draught"] = {
397120,
},
["Screechflight Concoction"] = {
397121,
},
["Scrumptious Fruit"] = {
397122,
},
["Primal Blizzard [DNT]"] = {
397124,
397127,
},
["[DNT] Boulder Vehicle Area Trigger Visual"] = {
397126,
},
["Graveltation"] = {
397128,
},
["[DNT] Boulder Roll"] = {
397136,
},
["Boulder Detonation"] = {
397142,
},
["Azureblade Player Check [DNT]"] = {
397148,
397152,
},
["[DNT] Despawn Boulder"] = {
397149,
},
["[DNT] T2 Power Two"] = {
397150,
},
["[DNT] Boulder Distance Check"] = {
397153,
},
["Cosmetic Ice Chunks [DNT]"] = {
397154,
},
["[DNT]Boulder Spawn"] = {
397158,
},
["[DNT] Boulder Vehicle Aura Area Trigger (OJF)"] = {
397159,
},
["[DNT] Boulder Explosion Aura Area Trigger"] = {
397160,
},
["Dirt In Your Eye"] = {
397161,
},
["[DNT] Dirt Cloud Spell Visual"] = {
397162,
},
["[DNT] T3 Power Two"] = {
397164,
},
["Spawn Viz [DNT]"] = {
397173,
397211,
398470,
406241,
406242,
411416,
411603,
411609,
},
["[DND] Horde Firework"] = {
397176,
},
["Stalagmite Burst"] = {
397177,
},
["Flag Weekly Tracking Quest [DNT]"] = {
397184,
},
["Water 2.0 Test 000"] = {
397196,
},
["[DNT] Static Discharge"] = {
397197,
},
["Sonic Vulnerability"] = {
397210,
},
["Clear Sonic Vulnerability (DNT)"] = {
397212,
},
["[DNT] Storm Bolt"] = {
397218,
},
["Fire Empowered"] = {
397220,
},
["Earth Empowered"] = {
397221,
},
["Water Empowered"] = {
397222,
},
["Spawn Area Trigger [DNT]"] = {
397263,
},
["[DNT] Major Storm Weather"] = {
397282,
},
["[DNT] T3 Power One"] = {
397283,
},
["[DNT] T3 Power Three"] = {
397284,
},
["[DNT] T2 Power One"] = {
397285,
},
["[DNT] T2 Power Three"] = {
397286,
},
["[DNT] T1 Power One"] = {
397287,
},
["[DNT] T1 Power Two"] = {
397288,
},
["[DNT] T1 Power Three"] = {
397289,
},
["Grumble"] = {
397330,
397332,
397333,
397339,
397340,
397467,
},
["[DNT] Life Infusion"] = {
397355,
},
["[DNT] Nature Infusion"] = {
397357,
},
["Start Race: Short Duration [DNT]"] = {
397360,
},
["Ensemble: Wanderer's Rosy Trappings"] = {
397368,
},
["Ensemble: Vagabond's Rosy Threads"] = {
397371,
},
["Draft"] = {
397372,
397373,
},
["[DNT] Clear Empower Cooldown"] = {
397374,
},
["Is Target Facing Me"] = {
397375,
},
["Shattering Shroud"] = {
397382,
},
["Shattered Shroud"] = {
397384,
},
["The Drifter's Dive"] = {
397388,
},
["[DNT] Penalty Countdown"] = {
397389,
},
["Deadly Thunder"] = {
397394,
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
["Spawn FX [DNT]"] = {
397408,
},
["Dead FX [DNT]"] = {
397409,
},
["Ensemble: Wanderer's Carrot Trappings"] = {
397413,
},
["Ensemble: Vagabond's Carrot Threads"] = {
397414,
},
["[DND] Mount Spawn Check"] = {
397415,
},
["Exit Vehicle [DNT]"] = {
397416,
},
["Khadgar Arrival [DNT]"] = {
397417,
},
["Fall Down [DNT]"] = {
397418,
},
["Wind Essence"] = {
397421,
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
["[DND] Mount Despawn Check"] = {
397426,
},
["Flame Essence"] = {
397428,
},
["Earth Essence"] = {
397429,
},
["Water Essence"] = {
397430,
},
["[DNT] Despawn Gust"] = {
397436,
},
["Post Climbing [DNT]"] = {
397437,
},
["[DNT] Kill Credit: In Primalist Future"] = {
397438,
},
["Icetouched"] = {
397441,
},
["Air Manifestation"] = {
397445,
},
["Water Manifestation"] = {
397446,
},
["Earth Manifestation"] = {
397447,
},
["Fire Manifestation"] = {
397448,
1231013,
},
["[DNT] Eagle Healing Spell"] = {
397449,
397460,
397461,
397469,
},
["[DNT] Clessington Cast Nova"] = {
397452,
},
["Defias Westfall Force Reaction (DNT)"] = {
397453,
},
["Drakefire Influence"] = {
397454,
398311,
},
["Spray Acid"] = {
397455,
},
["DEPRECATED"] = {
397456,
},
["(DNT) - Generic - Water Walk - No Visual"] = {
397459,
},
["Blazing Roar"] = {
397468,
458675,
},
["[DNT] Summon Fire Lt"] = {
397472,
},
["[DNT] Summon Frost Lt"] = {
397473,
},
["[DNT] Storm Clickable Small"] = {
397484,
},
["[DNT] Wind Buff Aura"] = {
397485,
},
["Enter Frostwolf Keep"] = {
397489,
},
["Dragonskull Island Darkness Cancel"] = {
397490,
},
["Molten Cogitation"] = {
397507,
},
["Molten Havoc"] = {
397509,
406868,
408588,
},
["[DNT] Kagni Energy Controller"] = {
397512,
412097,
},
["[DNT] Ride Ignara"] = {
397513,
412201,
412734,
412736,
},
["Desperate Immolation"] = {
397514,
405473,
409359,
},
["Devastating Sunder"] = {
397515,
397534,
408109,
408967,
},
["Hateful Chiller"] = {
397518,
397519,
397520,
397531,
},
["Spiteful Serenity"] = {
397525,
400314,
},
["Channel: Fire Missiles 2. [DNT]"] = {
397529,
},
["Channel: Fire Missiles [DNT]"] = {
397530,
},
["Base Equipment"] = {
397536,
},
["Cave Rubble"] = {
397537,
400450,
406452,
406522,
407927,
408107,
},
["Aegis of the Elements"] = {
397538,
397539,
397540,
397541,
},
["Channel: Frost Missiles 2. [DNT]"] = {
397543,
},
["Channel: Frost Missiles [DNT]"] = {
397544,
},
["Ancient Ooze"] = {
397547,
397548,
397552,
},
["Disabled [T1] [DNT]"] = {
397549,
},
["Disabled [T2] [DNT]"] = {
397550,
},
["Disabled [T3] [DNT]"] = {
397551,
},
["[DNT]Liang Test Spell 2"] = {
397555,
},
["[DNT]Cancel Aura Spell for Basilton"] = {
397561,
},
["[DNT]Kill Order"] = {
397572,
},
["Summon Soldier"] = {
397584,
397585,
},
["Summon Rogue"] = {
397586,
397587,
},
["Channel: Frost Orb [DNT]"] = {
397588,
},
["Channel: Flame Thrower [DNT]"] = {
397590,
},
["Channel: Multiple Elements - Fire + Frost Orbs [DNT]"] = {
397594,
},
["Combat Phase [DNT]"] = {
397595,
414527,
463854,
466851,
},
["[DNT] Vexamus Voiceline Aura"] = {
397597,
},
["[DNT] Vancleef's Elixir of Speed"] = {
397606,
},
["VanCleef's Elixir of Speed"] = {
397607,
},
["[DNT] Good Students' Reward Chest"] = {
397615,
},
["Disturbed Bones"] = {
397616,
397617,
},
["Legendary Intensity"] = {
397618,
},
["[DNT] Player Pet Battle Storm Aura"] = {
397699,
},
["[DNT] Scene 08B - Conversation"] = {
397703,
},
["[DNT] Storm Fodder Beaten"] = {
397706,
},
["[DNT] Treant Freeze"] = {
397707,
},
["Celestial Transocular"] = {
397719,
398838,
398854,
},
["[DNT]Summon Servant"] = {
397724,
},
["Emberthal Guardian Cancel"] = {
397731,
398706,
},
["Word of a Worthy Ally"] = {
397734,
},
["[PH] Leave Tirisfal"] = {
397737,
412542,
},
["[PH] Finish Tirisfal"] = {
397738,
},
["[DNT] Give Kill Credit - TEMP"] = {
397742,
},
["Epic Intensity"] = {
397748,
},
["Rare Intensity"] = {
397749,
},
["Incense [DNT]"] = {
397751,
},
["[DNT] Hide Pet Boss"] = {
397756,
},
["[DNT] Storm Recharging Aura"] = {
397757,
},
["[DNT] Wratheye RP Missiles"] = {
397758,
397759,
397763,
},
["[DNT] Kill Credit to Party"] = {
397760,
},
["Onboarding"] = {
397762,
},
["Storm-Charged Manipulator"] = {
397767,
},
["Reverberating Boulder"] = {
397772,
397773,
397774,
},
["Fixate On Laser (DNT)"] = {
397776,
},
["[DNT]Quick Shot"] = {
397778,
397847,
},
["Wave Pool"] = {
397784,
397787,
},
["Corrupted Geyser"] = {
397788,
397789,
397790,
397791,
397792,
397793,
397800,
},
["[DNT] Tainted Waters"] = {
397794,
},
["Tainted Mist"] = {
397795,
},
["Corrupted Vortex"] = {
397796,
397797,
397798,
397799,
},
["Cancel [DNT]"] = {
397805,
},
["Avalanche Slam"] = {
397806,
397809,
397811,
397813,
397814,
397869,
398256,
398257,
398258,
398260,
398261,
398265,
398682,
398683,
398684,
398685,
398686,
398687,
398688,
398689,
},
["Command: Aggression"] = {
397807,
401347,
401349,
401352,
},
["[DNT] Dragonwhelp Wear Glasses 2"] = {
397808,
},
["Event Pre Start [DNT]"] = {
397816,
},
["[DNT] Hit Flash"] = {
397817,
},
["Contribute: Thumper Part (1) [DNT]"] = {
397818,
},
["Contribute: Dragon Isles Supplies (20) [DNT]"] = {
397819,
},
["Open Window: Explorer- Seismic Survey Site [DNT]"] = {
397820,
},
["Enter The Cache"] = {
397822,
},
["Exit The Vault"] = {
397823,
400692,
},
["Oversized Bobbers"] = {
397827,
},
["[DNT] Cosmetic Building Effects"] = {
397831,
},
["Beseech Ursoc"] = {
397832,
},
["[DNT] Coalescing Storm"] = {
397833,
},
["Rustpine Cone Visibility Aura [DNT]"] = {
397834,
},
["[DNT] Raging Burst"] = {
397838,
},
["[DNT] Crosswinds"] = {
397842,
397852,
},
["[DNT] Jin'yu 2.0 Player Tester"] = {
397849,
397850,
},
["Azure Span Ch. 1 Complete"] = {
397851,
1291047,
},
["Impressive Steelforged Essence"] = {
397853,
},
["[DNT] Aerial Buffet"] = {
397854,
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
["[DNT] Zephyr Slam"] = {
397868,
},
["Event Start Conversation [DNT]"] = {
397873,
},
["Glacial Cascade"] = {
397874,
397893,
397896,
397900,
397901,
398211,
398212,
398216,
},
["Mote Conversation [DNT]"] = {
397877,
},
["Tainted Ripple"] = {
397878,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Earth"] = {
397879,
},
["Surging Deluge"] = {
397880,
397881,
},
["Key Visual"] = {
397884,
},
["Setting Sun Kick"] = {
397904,
},
["Clear Disabled (DNT)"] = {
397906,
},
["3 portals convo blocker [DNT]"] = {
397909,
},
["Touch of Ruin"] = {
397911,
397936,
},
["Defiling Mist"] = {
397914,
},
["Portal Reactivated convo blocker [DNT]"] = {
397915,
},
["Boss convo blocker [DNT]"] = {
397920,
},
["Technoscryers"] = {
398013,
414539,
417726,
},
["Curious Curio Goggles"] = {
398014,
417727,
},
["Analysis"] = {
398015,
438802,
},
["VFX - questgiver npc summons portal [DNT]"] = {
398028,
},
["Rustpine Cone Area Trigger Aura [DNT]"] = {
398029,
},
["Rustpine Cone Kill Credit Giver [DNT]"] = {
398030,
},
["Just In Time [DNT]"] = {
398035,
},
["Furbolg wearing Flowers [DNT]"] = {
398043,
},
["Furbolg wearing Glasses [DNT]"] = {
398046,
},
["[PH] Maintain Summons Vehicle Tyr"] = {
398047,
},
["[DNT] - Summon Vehicle Tyr"] = {
398050,
},
["Furbolg wearing Hat [DNT]"] = {
398051,
398053,
},
["Breaching Beam"] = {
398055,
},
["Talk to player [DNT]"] = {
398056,
},
["Talk to Player [DNT]"] = {
398057,
},
["[PH] Enter Vehicle Tyr - Empty"] = {
398058,
},
["[DNT] Frostwolf Fight Engaged"] = {
398059,
},
["[PH] Exit Vehicle Tyr - Empty"] = {
398060,
},
["[PH] Forced Exit Vehicle Tyr - Empty"] = {
398062,
},
["Storm and Flame Enhancement"] = {
398065,
},
["Earth and Ice Enhancement"] = {
398076,
},
["Might of the Elements"] = {
398078,
},
["[DNT] Remove Frostwolf Buffs"] = {
398080,
},
["Unlit Heatsource"] = {
398083,
},
["Rolling Out"] = {
398085,
405950,
},
["Rolling Out Speed Tier 1 (DNT)"] = {
398087,
},
["Rolling Out Speed Tier 2 (DNT)"] = {
398088,
},
["Rolling Out Speed Tier 3 (DNT)"] = {
398089,
398122,
},
["Heat Source - Activated"] = {
398090,
},
["Activate Prompt"] = {
398091,
},
["Information"] = {
398108,
},
["[DNT] Test Object"] = {
398114,
},
["End Spell"] = {
398119,
},
["Call Aethas [DNT]"] = {
398124,
},
["Trading Post Customer 2 [DNT]"] = {
398125,
},
["Trading Post Customer 3 [DNT]"] = {
398126,
},
["Trading Post Customer 4 [DNT]"] = {
398127,
},
["Trading Post Customer 5 [DNT]"] = {
398128,
},
["Trading Post Customer 1 [DNT]"] = {
398129,
},
["Call Gob Squad [DNT]"] = {
398136,
},
["Call Mankrik [DNT]"] = {
398137,
},
["Call Skeletal Trolls [DNT]"] = {
398138,
},
["Call Gamon [DNT]"] = {
398139,
},
["Sinister Focus"] = {
398151,
},
["Cry of Anguish"] = {
398152,
398153,
398154,
},
["Winterpelt Furbolg Form"] = {
398155,
398157,
398158,
398168,
},
["[DNT] Drakefire Torrent"] = {
398156,
},
["Place Gnoll Tent"] = {
398159,
398162,
398308,
},
["Arcane Trail"] = {
398161,
398171,
398172,
398174,
398177,
1303858,
},
["Instruct Dionaessa"] = {
398167,
},
["Driftling"] = {
398170,
},
["[DNT]The Raging Tempest Player Check"] = {
398175,
398176,
},
["Beseech Ursol"] = {
398178,
},
["Call Pascal [DNT]"] = {
398179,
},
["Call Max [DNT]"] = {
398180,
},
["Call Sully [DNT]"] = {
398181,
},
["Call Cleardawn [DNT]"] = {
398182,
},
["Call Flynn [DNT]"] = {
398183,
},
["Tacha"] = {
398184,
398185,
},
["Barrier Shatter"] = {
398186,
},
["Frozen Barrier"] = {
398187,
},
["Shattering Primal Mote"] = {
398188,
},
["[DNT]Cleansing Flames Mead Hall"] = {
398190,
398191,
398192,
},
["The Master's Voice"] = {
398193,
},
["Jeb"] = {
398194,
398195,
},
["[DNT] Move sand"] = {
398201,
},
["Teleport arrive visual [DNT]"] = {
398202,
},
["Invisibility aura - cosmetic [DNT]"] = {
398203,
407029,
410893,
448307,
450165,
1256760,
},
["[DNT] Void Hover"] = {
398207,
},
["[DNT] Whelp - Black"] = {
398210,
},
["[DNT] Whelp Energy Power Bar"] = {
398214,
},
["Summon Convo NPC [DNT]"] = {
398215,
398272,
398405,
448295,
470832,
470837,
1282603,
},
["Call Wind Riders"] = {
398217,
},
["[DNT] Whelp Energy Cache"] = {
398218,
},
["[DNT] Whelp Energy Charging"] = {
398219,
},
["[DNT] Fire One Ability One"] = {
398220,
},
["[DNT] Whelp Energy Ground Recharge"] = {
398221,
},
["[DNT] Whelp Daycare - Whelp Racing - Black - Launch (OJF)"] = {
398222,
},
["[DNT] Hellfire Barrage"] = {
398223,
},
["[DNT] Hide Crafting Equipment"] = {
398224,
398242,
},
["Teleport out visual [DNT]"] = {
398226,
},
["[DNT] Discovered"] = {
398227,
398229,
398550,
},
["Riding Wind Rider"] = {
398230,
},
["Place Toy 01 T2"] = {
398231,
},
["Place Toy 01 T3"] = {
398232,
},
["[DNT] Hide Gathering Equipment"] = {
398237,
398243,
},
["[DNT] Hide Fishing Equipment"] = {
398239,
398244,
},
["[DNT] Summon Kids' Wind Rider"] = {
398240,
},
["Place Toy 03 T1"] = {
398245,
},
["Place Toy 02 T1"] = {
398246,
},
["[DNT] Fae Sign R Discovered"] = {
398247,
},
["Place Toy 02 T2"] = {
398248,
},
["Place Toy 02 T3"] = {
398249,
},
["Defender of the Winterpelts"] = {
398250,
398252,
},
["Winterpelt Defender's Furious Smash"] = {
398254,
},
["Crafting"] = {
398268,
1304125,
},
["[DNT] Remove Inert"] = {
398269,
},
["Face Nearest Toy"] = {
398270,
},
["Winterpelt Defender's Blow"] = {
398271,
},
["Winter's Primacy"] = {
398276,
398317,
398319,
398321,
398546,
398547,
398691,
398692,
398693,
398694,
398695,
399225,
399793,
400744,
},
["[DNT] Travard Channel Silver Scale"] = {
398277,
},
["[DNT] Koranos Channel Silver Scale"] = {
398278,
},
["[DNT] Cancel Wind Rider Aura"] = {
398279,
},
["Windward Steps"] = {
398280,
398283,
},
["Furbolg Option 1 [DNT]"] = {
398286,
398904,
},
["Furbolg Option 2 [DNT]"] = {
398287,
398907,
},
["Furbolg Option 3 [DNT]"] = {
398288,
398908,
},
["Furbolg Option 4 [DNT]"] = {
398289,
398910,
},
["[DNT] Ping Yzinia"] = {
398291,
},
["Winterpelt Totem"] = {
398292,
398322,
},
["Winterpelt's Blessing"] = {
398293,
410507,
},
["[DNT] Summon Sha"] = {
398297,
},
["[DNT] Sha of Doubt Teleport"] = {
398304,
},
["Furbolg Max Rep RP Event [DNT]"] = {
398305,
},
["[DNT] Drakefire Influence"] = {
398307,
},
["Raging Windlord"] = {
398310,
398312,
398313,
},
["Furbolg Language 1st Pass Info Dump [DNT]"] = {
398314,
398315,
398316,
},
["[DNT] Kill Credit + Create Item"] = {
398318,
},
["Winterpelt's Fury"] = {
398320,
},
["Guardian's Duty"] = {
398324,
398666,
398668,
398672,
398673,
399785,
400741,
},
["Windstorm Missiles"] = {
398325,
},
["Place Market Tent"] = {
398327,
398328,
398329,
},
["[DNT] To Tomb of Tyr"] = {
398330,
},
["Place Dragonscale Expedition's Expedition Tent"] = {
398332,
398333,
398334,
},
["Windstorm Explosion"] = {
398336,
},
["[DNT] Clessington Kill Credit"] = {
398340,
},
["Toss Gold Coins"] = {
398341,
},
["Bribed!"] = {
398343,
},
["Focusing Aura [DNT]"] = {
398348,
},
["Flaming Tornado"] = {
398366,
},
["Petrifying Bite"] = {
398370,
398373,
},
["Giga Impact"] = {
398380,
},
["[DNT] Drakefire Control"] = {
398381,
},
["Mending Totem Bash"] = {
398393,
},
["Horned Charge"] = {
398394,
398553,
},
["Updating"] = {
398395,
398411,
398415,
398417,
398422,
398423,
398437,
},
["Flaming Claw"] = {
398397,
},
["Sulfurous Claw"] = {
398398,
398399,
},
["Furious Summoning"] = {
398400,
398401,
398412,
},
["Ride Wind of the Isles Kill Credit Giver [DNT]"] = {
398402,
},
["Furious Pursuit"] = {
398403,
},
["Overcorrected"] = {
398404,
},
["Furious Strength"] = {
398406,
398410,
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
["Throw Potion"] = {
398419,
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
["[DNT]Shatter Soul"] = {
398433,
398439,
398442,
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
["Arcane Stride"] = {
398446,
431517,
},
["[DNT] Amulet RP Kill Credit"] = {
398454,
},
["Alex and Kal Arrive (DNT)"] = {
398455,
},
["Pebble Belch"] = {
398464,
398465,
398467,
},
["[DNT] Clear Raszageth Auras on Players"] = {
398466,
},
["Fractured Bond"] = {
398468,
398469,
},
["Departing (DNT)"] = {
398472,
},
["Galvanic Onslaught"] = {
398473,
398474,
398477,
398483,
},
["Carry Lantern"] = {
398476,
408660,
},
["Sulfur Belch"] = {
398479,
398487,
},
["Conditional Emote - Ready [DNT]"] = {
398481,
1216615,
},
["Throw Toy 01 T1"] = {
398485,
},
["Overwhelming Presence"] = {
398486,
398511,
398518,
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
["Magma Needle"] = {
398494,
},
["Sulfur Needle"] = {
398496,
},
["Rock Needle"] = {
398497,
456851,
1246773,
},
["Lava Fang"] = {
398500,
},
["Piercing Fang"] = {
398501,
449941,
},
["Rusziona is Near"] = {
398502,
},
["Sulfuric Fang"] = {
398504,
398505,
},
["[DNT] Aura 1/2"] = {
398506,
},
["[DNT] Summon Rusziona"] = {
398510,
},
["[DNT] Summon Lasztak"] = {
398513,
398514,
},
["Teleport to Nexus"] = {
398516,
},
["Teleport to Azure Archives"] = {
398517,
399738,
399773,
407248,
407311,
410950,
},
["[DNT] Aura 2/3"] = {
398519,
},
["Animated Dust"] = {
398523,
},
["[DNT] Kill Credit: Bluebill Waddler"] = {
398524,
398525,
},
["[DNT] Aura 3/FIN"] = {
398529,
},
["Bubbling Magma"] = {
398541,
398542,
398543,
401202,
401203,
401204,
411395,
417924,
417925,
417929,
},
["[DNT] Ping Birds G02"] = {
398549,
400547,
},
["Sent Event [DNT]"] = {
398551,
398663,
398664,
},
["[DNT] Ghost Visual"] = {
398552,
},
["Boon of Thunder Ridge"] = {
398555,
},
["[DNT] Conversation 1"] = {
398556,
},
["Cosmetic - Alpha State 1% (SMART)"] = {
398557,
},
["Conductive Malice"] = {
398559,
},
["Dummy Aura [DNT]"] = {
398561,
406942,
422267,
433392,
1217889,
1232520,
1232663,
1236304,
1236305,
1307678,
},
["Remove Dummy Aura [DNT]"] = {
398562,
},
["Attacking Elemental"] = {
398563,
398566,
398571,
398587,
},
["Defective Doomsday Device"] = {
398572,
},
["Throw Doomsday Device"] = {
398573,
398577,
},
["[DNT] Convo Increment"] = {
398574,
},
["Carrying Doomsday Device"] = {
398576,
},
["Trigger Ambush (DNT)"] = {
398580,
},
["Bitter Barrage"] = {
398581,
398582,
398583,
398584,
398586,
},
["Doomed Day"] = {
398585,
},
["Portal to Crystalsong Forest"] = {
398588,
},
["Echolocator"] = {
398593,
},
["Carrying Tortoise"] = {
398597,
},
["Abort Conversation [DNT]"] = {
398600,
399051,
400582,
403725,
406146,
422483,
422497,
423894,
424494,
438289,
452573,
454464,
467500,
468222,
469024,
469158,
474459,
1213651,
1213956,
1216900,
1219107,
1269178,
1269345,
1270107,
1300465,
1300472,
},
["[DNT] Sprout Trees"] = {
398601,
},
["[DNT] Trees Planted"] = {
398602,
},
["Complete Zone 01 Choice (DNT)"] = {
398605,
},
["Kill Credit for Zone Chosen (DNT)"] = {
398606,
398610,
399077,
400338,
403046,
},
["Shadowflame Slag"] = {
398611,
398612,
398613,
398614,
398797,
},
["[DNT] Spirit of Thunder Ridge Eye Visual"] = {
398615,
},
["[DNT] Raszageth Berserk Timer"] = {
398616,
},
["Break Stasis"] = {
398617,
398619,
398621,
398622,
399716,
399717,
},
["FX Testing - Enchant Visual - Sarah King [DNT]"] = {
398623,
},
["[DNT] Generic Wildlife Trigger"] = {
398624,
},
["[DNT] Generic Wildlife Area Trigger"] = {
398626,
},
["Startled!"] = {
398627,
},
["Air Channeling"] = {
398628,
398748,
},
["Mod Phase Shift [DNT]"] = {
398633,
443801,
1302318,
},
["Explosive Trickshot"] = {
398634,
1217869,
1217873,
1217929,
},
["[DnT] destroy amulet"] = {
398638,
},
["[DNT] Spawn Onyxia Visual"] = {
398641,
},
["Get New Toy"] = {
398642,
},
["Create Book"] = {
398645,
},
["Collecting Signet"] = {
398661,
},
["[DND] Frozen Imbued Vision"] = {
398675,
},
["Bloody Shank"] = {
398677,
},
["Rescue Research [DNT]"] = {
398680,
},
["Winter's Grasp"] = {
398681,
},
["Frozen Backdraft"] = {
398690,
},
["[DNT] Ball Lightning"] = {
398701,
},
["[DNT] Encounter - Despawn unit if the summoner leaves combat (alive)"] = {
398702,
},
["\"Fishing\""] = {
398703,
},
["Battle-Hungry Weapons"] = {
398704,
},
["Battle-Hungry Weapon"] = {
398705,
},
["Arc Device"] = {
398714,
398774,
},
["Ancient Ballista"] = {
398717,
398718,
},
["Restorative Brew"] = {
398719,
398720,
},
["[DNT] Client Scene: Ambush SAM"] = {
398723,
},
["[DNT] Placeholder Broadcast: Finale"] = {
398724,
},
["[DNT] Give Kill Credit - Air"] = {
398725,
},
["[DNT] Give Kill Credit - Earth"] = {
398726,
},
["[DNT] Give Kill Credit - Fire"] = {
398727,
},
["[DNT] Give Kill Credit - Water"] = {
398728,
},
["[DNT] Summon Near Spike L"] = {
398731,
},
["[DNT] Summon Near Spike R"] = {
398732,
},
["[DNT] Summon Far Spike L"] = {
398743,
},
["[DNT] Summon Far Spike R"] = {
398744,
},
["onInteract Toy 01 T1"] = {
398745,
},
["Honor of the Lionguard"] = {
398746,
398747,
},
["[DNT] Spotlight"] = {
398752,
1297888,
1297889,
1297890,
1318364,
1318365,
1318366,
1318445,
1318446,
1318447,
1318566,
1318567,
1318568,
1318579,
1318580,
1318581,
1323051,
1326881,
1326882,
1326883,
},
["Spike Chain L"] = {
398758,
},
["onInteract Toy 01 T2"] = {
398761,
},
["onInteract Toy 01 T3"] = {
398762,
},
["+15 Dragon Isles Fishing"] = {
398763,
},
["onInteract Toy 02 T1"] = {
398764,
},
["onInteract Toy 02 T2"] = {
398765,
},
["Spike Chain R"] = {
398766,
},
["onInteract Toy 02 T3"] = {
398767,
},
["Build Campfire"] = {
398770,
},
["Ping Survey Target"] = {
398775,
},
["Push Actionset [DNT]"] = {
398778,
},
["Dragonspawn Glasses [DNT]"] = {
398781,
},
["Cancel All Drakefire Influence (DNT)"] = {
398783,
},
["Champion of the Orcs"] = {
398785,
},
["Chase"] = {
398800,
398946,
405705,
422655,
422667,
1277375,
1307057,
},
["[DNT] Inside Northshire Abbey"] = {
398802,
},
["Relentless Barrier"] = {
398815,
398816,
},
["Painterly Visage"] = {
398819,
},
["Boss Is Active [DNT]"] = {
398820,
},
["Boss Is Inactive [DNT]"] = {
398821,
},
["Ping Survey Target Test"] = {
398823,
},
["[DNT] Karranisha Kill Credit"] = {
398824,
},
["[DNT] Raszageth Safe Fall"] = {
398825,
},
["Toss Duck"] = {
398827,
},
["[DNT] Beast Tracks Visual"] = {
398828,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Water"] = {
398831,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Air"] = {
398832,
},
["[DNT] Duck Toss"] = {
398833,
},
["Toys All Over [DNT]"] = {
398835,
},
["[DNT] Storm Boss Cosmetic Channel - Pet - Fire"] = {
398836,
},
["[DNT] Terrified Peon Kill Credit"] = {
398837,
},
["[DNT] Forbidden Reach Level Up Finished - Wrapper"] = {
398839,
},
["Create Roast Duck Delight"] = {
398840,
398841,
},
["Glakis Spawn Viz [DNT]"] = {
398843,
},
["[DNT] Injured Youth Kill Credit"] = {
398844,
},
["[DNT] Ping Rusziona"] = {
398846,
398847,
},
["Sad Surprise"] = {
398848,
},
["[DNT] Bag of Cactus Apples Visual"] = {
398850,
},
["Food..."] = {
398851,
},
["Elemental Imbued"] = {
398852,
},
["[DNT] Beast Tracks Kill Credit"] = {
398853,
},
["[DNT] Send Event <Points> On Removed"] = {
398855,
},
["Axe Acquired [DNT]"] = {
398859,
},
["Seismodor Spawn Viz [DNT]"] = {
398861,
},
["[Raszageth Debug] Denergize Titan Prisons by 1%"] = {
398863,
},
["Summon: Proto-Drake"] = {
398864,
398865,
399002,
399003,
399011,
399012,
399026,
399027,
},
["Zalethgos is Near"] = {
398866,
},
["[DNT] Summon Zalethgos"] = {
398867,
},
["Nimbulatus Spawn Viz [DNT]"] = {
398869,
},
["Flow"] = {
398871,
},
["Tremblor"] = {
398873,
},
["[DNT] Push Loot - Water Storm Essence"] = {
398877,
},
["[DNT] Push Loot - Fire Storm Essence"] = {
398878,
},
["[DNT] Push Loot - Air Storm Essence"] = {
398879,
},
["[DNT] Push Loot - Earth Storm Essence"] = {
398880,
},
["Necklace Acquired [DNT]"] = {
398881,
438568,
},
["Finding"] = {
398884,
398914,
398922,
399036,
399037,
399039,
400111,
400112,
400113,
400200,
400201,
400203,
400207,
400208,
400209,
},
["Cancel Summon: Proto-Drake"] = {
398885,
},
["Dignified Masquerade [DNT]"] = {
398886,
398905,
398913,
},
["[DNT] Start Conditioned Event - Wave 1"] = {
398888,
},
["Headdress Acquired [DNT]"] = {
398889,
},
["[DNT] Start Conditioned Event - Wave 2"] = {
398890,
},
["[DNT] Start Conditioned Event - Wave 3"] = {
398893,
},
["Portal to Forbidden Reach"] = {
398894,
1258181,
},
["[DNT] Dragonwhelp Wear Sunglasses"] = {
398896,
},
["[DNT] Dragonwhelp Wear Glasses 3"] = {
398898,
},
["[DNT] Dragonwhelp Wear Glasses 4"] = {
398899,
},
["Extra Jab"] = {
398900,
398959,
},
["[DNT] Kill Credit: Try on Glasses"] = {
398903,
},
["Gain First Coin"] = {
398906,
},
["Wearing Rhinestone Sunglasses"] = {
398909,
},
["Magma Burster"] = {
398912,
398915,
410555,
},
["Blood Paint"] = {
398917,
},
["[DNT] Blood Pool Visual"] = {
398918,
},
["Wearing Dark Blue Shades"] = {
398927,
},
["Wearing Dazzling Spectacles"] = {
398928,
},
["[DNT] Timing Aura"] = {
398929,
398935,
},
["Ethereal Cage"] = {
398930,
},
["Arcane Creation"] = {
398931,
},
["Darkmoon Dice"] = {
398932,
},
["Hover Disk (DNT)"] = {
398937,
},
["Channel: Arcane to Target [DNT]"] = {
398942,
399016,
399718,
},
["Fyrakk's Fury"] = {
398943,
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
["[DNT] Condition Check"] = {
398960,
417299,
430223,
},
["[DNT] Wallclimb"] = {
398964,
406218,
406261,
},
["[DNT] Summon Zhusadormu"] = {
398966,
},
["Zhusadormu is Near"] = {
398967,
},
["[DNT] Vault"] = {
398968,
409234,
},
["Arcane Bindings"] = {
398970,
1255224,
},
["[DNT] Summon Lt. 1"] = {
398971,
},
["[DNT] Summon Lt. 2"] = {
398973,
},
["[DNT] Summon Lt. 3"] = {
398974,
},
["Arcane Erupt Delay (DNT)"] = {
398979,
},
["Barrier (DNT)"] = {
398982,
},
["Initiate Spec Traits On Spec Swap [DNT]"] = {
398986,
},
["[DNT] Summon Posidriss"] = {
398992,
},
["Posidriss is Near"] = {
398993,
},
["[DNT] Summon Belastrasza"] = {
398994,
},
["Belastrasza is Near"] = {
398995,
},
["[DNT] Cancel Chomp"] = {
398996,
},
["Cosmetic Aura: Book Creature [DNT]"] = {
398999,
},
["[DNT] Ducky"] = {
399005,
},
["[DNT] Cushion"] = {
399006,
407325,
},
["Teleport to Veiled Ossuary"] = {
399008,
},
["Naga Ritual"] = {
399018,
},
["Extra Net - River Mouth"] = {
399019,
},
["Extra Net - Grimtusk's"] = {
399020,
},
["Extra Net - Tyrhold"] = {
399021,
},
["Extra Net - Burning Ascent"] = {
399022,
},
["[DNT] Gathered Propoganda Kill Credit"] = {
399023,
},
["[DNT] Alex Maldra Conversation Kill Credit"] = {
399030,
},
["Shadowcinder"] = {
399031,
},
["Suffusion Camp: Cinderwind"] = {
399032,
},
["Curried Coconut Crab"] = {
399034,
},
["Spicy Seared Talbuk Steak"] = {
399035,
},
["Grilled Southfury Salmon"] = {
399038,
},
["Feast for the Ancestors"] = {
399040,
},
["Lost Compass"] = {
399041,
},
["Remove Aura-Learn Special Recipes - Cooking Orc Heritage"] = {
399043,
},
["Pet Toy - Rubber Fish - Throw Ball"] = {
399046,
},
["Pet Toy - Fetch Ball - Has Rubber Fish"] = {
399048,
},
["[DNT] Seeking Stormling"] = {
399055,
399056,
},
["Indomitable Focus"] = {
399057,
},
["In Fishing Hole: Dragonskull Island [DNT]"] = {
399058,
},
["Loc 6 Net 1 Controller Aura [DNT]"] = {
399060,
},
["Crab Grab"] = {
399066,
436972,
436982,
},
["[DNT] Totem Visual"] = {
399070,
},
["Darting Sting Protection (DNT)"] = {
399072,
},
["[DNT] Warm Dragonfruit Pie"] = {
399074,
399075,
},
["[DNT] Lava Orb Visual"] = {
399078,
408449,
},
["Shell Breach"] = {
399079,
399080,
},
["Detoxifying Charge"] = {
399084,
},
["Shadowlava Bolt"] = {
399086,
},
["[DNT] Catch Fish"] = {
399227,
},
["[DNT] Cosmetic Elemental Binding Water Chain Restraint - Rebel Dragonkin"] = {
399231,
},
["Throw Toy 03 T1"] = {
399232,
},
["Place Toy 03 T2"] = {
399233,
},
["Place Toy 03 T3"] = {
399234,
},
["Throw Toy 03 T2"] = {
399235,
},
["Throw Toy 03 T3"] = {
399236,
},
["onInteract Toy 03 T1"] = {
399237,
},
["onInteract Toy 03 T2"] = {
399238,
},
["onInteract Toy 03 T3"] = {
399239,
},
["Cosmetic Aura: Subdued Book Creature [DNT]"] = {
399243,
},
["[DNT] Get Token"] = {
399244,
399302,
399307,
399313,
},
["[DNT] Summon Lt. 4"] = {
399245,
},
["Place Toy 04 T1"] = {
399246,
},
["Throw Toy 04 T1"] = {
399247,
},
["Place Toy 04 T2"] = {
399248,
},
["Place Toy 04 T3"] = {
399249,
},
["Place Toy 05 T1"] = {
399250,
},
["Place Toy 05 T2"] = {
399251,
},
["Place Toy 05 T3"] = {
399252,
},
["Place Toy 06 T1"] = {
399253,
},
["Place Toy 06 T2"] = {
399254,
},
["Place Toy 06 T3"] = {
399255,
},
["[DNT] Potion Heal Impact"] = {
399256,
},
["Place Toy 07 T1"] = {
399257,
},
["Place Toy 07 T2"] = {
399258,
},
["Place Toy 07 T3"] = {
399259,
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
["[DNT] Summon Lt. 5"] = {
399271,
},
["[DNT] Transition to Feast"] = {
399272,
},
["[DNT] Transition to Feast 2"] = {
399274,
},
["onInteract Toy 04 T1"] = {
399275,
},
["onInteract Toy 04 T2"] = {
399276,
},
["onInteract Toy 04 T3"] = {
399277,
},
["onInteract Toy 05 T1"] = {
399278,
},
["onInteract Toy 05 T2"] = {
399279,
},
["onInteract Toy 05 T3"] = {
399281,
},
["onInteract Toy 06 T1"] = {
399282,
},
["onInteract Toy 06 T2"] = {
399283,
},
["onInteract Toy 06 T3"] = {
399284,
},
["onInteract Toy 07 T1"] = {
399285,
},
["onInteract Toy 07 T2"] = {
399286,
},
["onInteract Toy 07 T3"] = {
399287,
},
["Scent Trail 1"] = {
399288,
},
["[DNT] Cleansed Refti"] = {
399290,
},
["[DNT] - Unused Tyr Ability 4"] = {
399293,
},
["Light of Tyr"] = {
399294,
},
["[DNT] - Unused Tyr Ability 5"] = {
399296,
},
["Scent Trail 1 area trigger"] = {
399297,
},
["[DNT] Conversation - Saurfang Message - Durak"] = {
399298,
},
["Mender's Signal"] = {
399300,
399320,
399784,
404990,
},
["Hotspot Visual 1"] = {
399301,
},
["[DNT] Conversation - Saurfang Message - Thrall"] = {
399303,
},
["[DNT] Conversation - Saurfang Message - Eitrigg"] = {
399305,
},
["[DNT] Get Treasure"] = {
399309,
},
["[DNT] Pick Fight Ping"] = {
399315,
},
["[DNT] Remove Guest of Honor & Booterang"] = {
399317,
},
["[DNT] Bronze Dragon Magic Burst"] = {
399318,
},
["Summon Wild Imp"] = {
399319,
},
["Dracthyr Mender"] = {
399321,
399789,
},
["[DNT] Electrified Cosmetics"] = {
399322,
},
["Create Mushroom Sample [DNT]"] = {
399323,
},
["Capture Aura [DNT]"] = {
399326,
},
["Pollen Power!"] = {
399327,
},
["Pollen Aura [DNT]"] = {
399328,
},
["Cancel Phase [DNT]"] = {
399329,
},
["Complete Zone 02 Choice (DNT)"] = {
399330,
},
["Complete Zone 03 Choice (DNT)"] = {
399331,
},
["Complete Zone 04 Choice (DNT)"] = {
399332,
},
["Complete Zone 05 Choice (DNT)"] = {
399333,
},
["Pollen Ping [DNT]"] = {
399334,
},
["Shatter Combo"] = {
399335,
399336,
399343,
},
["Something Smelly"] = {
399337,
},
["Dig!"] = {
399339,
},
["Insidious Insight"] = {
399342,
},
["Lasso Snail"] = {
399344,
},
["Maintain Summon - Kalecgos [DNT]"] = {
399345,
399350,
399490,
},
["Snail Lasso"] = {
399347,
},
["[DNT]Summon Slime Object"] = {
399348,
},
["[DNT] To Tyrhold"] = {
399351,
},
["Explosive Bisque"] = {
399489,
399499,
},
["Saza Option 1 [DNT]"] = {
399492,
},
["[DNT] Get Keg"] = {
399493,
},
["[DNT] Delete Items"] = {
399495,
},
["[DNT] Complete Clan Tracking Quest"] = {
399498,
},
["Deep Sniff"] = {
399500,
},
["Atomically Recalibrated"] = {
399502,
},
["Frigid Volley"] = {
399504,
},
["[DNT] Mid-quest Clan Removal"] = {
399652,
},
["Paint Everywhere!"] = {
399654,
},
["Physical Shockwave"] = {
399655,
},
["Shadowlava Volley"] = {
399656,
},
["Hearty Clefthoof Ribs"] = {
399657,
},
["Destroying Binds"] = {
399658,
},
["Consume Pollen [DNT]"] = {
399659,
},
["[DNT] Cancel Deep Sniff"] = {
399660,
},
["Grilled Talbuk Steak"] = {
399661,
},
["Shadowlava Geyser"] = {
399662,
399663,
399664,
},
["Bee Pollen Accept Aura [DNT]"] = {
399665,
},
["Warding Enchant"] = {
399666,
},
["Oasis Crawfish Tails"] = {
399667,
},
["Chimearok Chops with Cheese"] = {
399669,
},
["Plainstrider Drumsticks"] = {
399670,
},
["Roast Boar"] = {
399671,
},
["Morqut Glider"] = {
399675,
},
["Shadowlava Nova"] = {
399678,
},
["Soul Swap Exhale"] = {
399685,
},
["Bottled Magma"] = {
399687,
399688,
399689,
},
["[DNT]Slime Trail"] = {
399694,
},
["Throw Fish Food"] = {
399695,
399700,
},
["Become Olie"] = {
399696,
399697,
},
["Dapper Painterly Visage"] = {
399705,
},
["[DNT] Conversation - Q0 Accept"] = {
399706,
},
["Spellsworn Attunement"] = {
399707,
},
["Stormfused Salamanther"] = {
399708,
},
["[DNT] Magnetic Charge"] = {
399714,
399715,
},
["Arcane Maelstorm"] = {
399719,
},
["Failed Elemental Binding"] = {
399720,
},
["Azure Bombardment"] = {
399721,
399722,
399739,
},
["[DNT] Summon Healing Wing"] = {
399727,
399728,
},
["Lion's Heritage"] = {
399729,
399730,
399731,
399752,
},
["Heritage of Draenor"] = {
399732,
399734,
399735,
399753,
},
["Timeline Scene  (DNT)"] = {
399733,
399751,
399775,
400046,
403847,
},
["Event if LQ07 Q01/02 Both Accepted [DNT]"] = {
399736,
},
["Teleport to Archives"] = {
399740,
},
["[DNT] Summon Tank Wing"] = {
399741,
399742,
},
["Summon Warp Crystal"] = {
399744,
},
["Warp Reinforcements"] = {
399746,
399750,
},
["(DNT) Rolie Molie Olie: Override Spells"] = {
399747,
},
["Enter Scenario (DNT)"] = {
399749,
404055,
1239275,
1241231,
1248013,
},
["[DNT] Summon Red Dracthyr"] = {
399754,
399755,
},
["[DNT] Summon Blue Dracthyr"] = {
399756,
},
["[DNT] Summon Blue  Dracthyr"] = {
399757,
},
["Joined by Alexstrasza"] = {
399760,
},
["Snail-jump!"] = {
399761,
},
["Held Back"] = {
399763,
1297785,
},
["Volcanic Bloom"] = {
399765,
},
["Get Brew Ingredients Herbs [DNT]"] = {
399766,
},
["Get Brew Ingredients Lichen [DNT]"] = {
399767,
},
["Get Brew Ingredients Meat [DNT]"] = {
399768,
},
["[DNT] Fire Enchant Visual"] = {
399769,
},
["Summon Snail Puddle"] = {
399771,
},
["Summon Slime Puddle"] = {
399772,
399776,
},
["Irritated"] = {
399777,
441848,
442034,
},
["Event if LQ07 Q01/02 Both Completed [DNT]"] = {
399778,
},
["[DNT] Boss Channel Knockback"] = {
399788,
},
["Portal Capture [DNT]"] = {
399934,
401332,
401333,
401334,
401682,
401686,
401694,
},
["Ride Vehicle - Break on Combat"] = {
399939,
},
["[DNT] Ping All Summons"] = {
399945,
},
["Interact Alpha [DNT]"] = {
399946,
},
["Totemic Flames"] = {
399947,
411632,
},
["Captured Event [DNT]"] = {
399952,
},
["Dummy Despawn Aura [DNT]"] = {
399957,
},
["Dummy Despawn Aura Remove - Seis [DNT]"] = {
399958,
},
["Dummy Despawn Aura Remove - Modor [DNT]"] = {
399959,
},
["flag credits [dnt]"] = {
399964,
},
["Fish Basket"] = {
399970,
400013,
410942,
},
["[DNT] First Rebel Conversation"] = {
399971,
},
["[DNT] Second Rebel Conversation"] = {
399972,
},
["[DNT] Third Rebel Conversation"] = {
399973,
},
["[DNT] Fourth Rebel Conversation"] = {
399974,
},
["[DNT] Fifth Rebel Conversation"] = {
399975,
},
["[DNT] Vehicle tells Climber to Abandon"] = {
399982,
},
["Flamecaller Ritual"] = {
399987,
},
["Summon Slime Game Object (DNT)"] = {
399988,
},
["[DNT] Complete Clean-up"] = {
399993,
},
["Energizing Flame"] = {
400006,
},
["Stunned by Fish"] = {
400007,
},
["Ursol's Wisdom [DNT]"] = {
400008,
},
["Dig Faster"] = {
400020,
},
["Dig Deeper"] = {
400025,
411041,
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
["Senegos Goodbye (DNT)"] = {
400047,
},
["Winterbrew Taster"] = {
400049,
},
["Bee Aggro Ping [DNT]"] = {
400051,
439529,
},
["Dissonant Blast"] = {
400052,
},
["Veil of Pride"] = {
400053,
},
["Cosmic Rapidity"] = {
400059,
},
["Collecting Quill"] = {
400061,
},
["Crystalline Powder"] = {
400063,
},
["Channel: Arcane to Target AoE [DNT]"] = {
400064,
},
["Drowsy Dust"] = {
400066,
},
["[DNT] Skull Cosmetic Aura"] = {
400072,
},
["Thrashing Blades"] = {
400073,
400206,
},
["[DNT] Ping Whelp"] = {
400074,
},
["[DNT] Kill Credit: Habitat pieces"] = {
400075,
400309,
},
["[DNT] Hozen Pirate Cosmetic Aura"] = {
400076,
},
["Diplomatic Outcome"] = {
400087,
},
["(DNT) Rolie Molie Olie: Cancel Everything"] = {
400088,
},
["Shaohao's Lessons"] = {
400089,
},
["Lesson of Doubt"] = {
400097,
},
["Scent Trail 1 Area Fill"] = {
400098,
},
["Lesson of Despair"] = {
400100,
400116,
400117,
},
["Lesson of Fear"] = {
400103,
},
["Lesson of Anger"] = {
400106,
400145,
400146,
},
["Diplomacy Succeeds - Possibility of Peace"] = {
400107,
},
["Diplomacy Fails - Fight Until the End"] = {
400108,
},
["[DNT] Emote - Meditate Mists"] = {
400109,
},
["For the Flightless"] = {
400110,
},
["Teleport to Theramore and kill credit [DNT]"] = {
400114,
},
["Diplomatic Discussion"] = {
400115,
},
["Elemental Enrage"] = {
400120,
},
["Fury of the Snails!"] = {
400121,
},
["10.0.5 - Generic - Storm - Weapon Enchant - High"] = {
400122,
},
["[DNT] Silverpine"] = {
400123,
},
["Forestwalk"] = {
400126,
400129,
},
["Put Down Myrrit"] = {
400130,
},
["Sniff"] = {
400131,
411068,
},
["Carrying Myrrit"] = {
400133,
},
["Wing Shredder"] = {
400135,
400138,
400144,
400159,
400161,
},
["[DNT] Storm Clickable Medium - Water"] = {
400136,
},
["Niffen Friend"] = {
400137,
},
["Incessant Tempest"] = {
400140,
},
["[DNT] Cleanup Action: Despawn Clones"] = {
400147,
},
["[DNT] Storm Clickable Medium - Fire"] = {
400148,
},
["[DNT] Storm Clickable Medium - Earth"] = {
400149,
},
["[DNT] Storm Clickable Medium - Air"] = {
400150,
},
["Teleport - return to quest start [DNT]"] = {
400152,
},
["[DNT] Dig - Activate Objects"] = {
400156,
},
["Wild Scavenging"] = {
400157,
400162,
400164,
400172,
400173,
400230,
400234,
400436,
400940,
400942,
400945,
},
["Epoch Bolt"] = {
400165,
1254720,
1254721,
},
["Give Rep [DNT]"] = {
400166,
},
["[DNT] Summon Treasure Chest (LQM)"] = {
400168,
},
["[DNT] Collect Debris Kill Credit"] = {
400175,
},
["[DNT] Place Niffen"] = {
400176,
},
["Volatile Magma Orb"] = {
400177,
400179,
400186,
400245,
400246,
400247,
},
["Corroding Volley"] = {
400180,
413606,
413607,
},
["[DNT] Follow - Summon"] = {
400182,
},
["Rambling with Rupert"] = {
400189,
400302,
},
["[DNT] Push Keys"] = {
400195,
},
["Figment of Fear"] = {
400196,
},
["[DNT] Drop Totem"] = {
400199,
},
["Overpowering Finish"] = {
400205,
},
["Ursoc's Strength [DNT]"] = {
400217,
},
["Thorns of Iron"] = {
400222,
400223,
},
["Any Artifact Collected [DNT]"] = {
400229,
},
["[DNT] Elemental Full of Snakes"] = {
400231,
},
["Create Orb Artifact [DNT]"] = {
400235,
},
["[DNT] Ebyssian Guardian"] = {
400236,
400238,
400503,
400504,
400780,
400782,
400907,
400910,
400988,
400989,
401036,
401037,
401062,
401063,
},
["Create Titan Artifact [DNT]"] = {
400237,
},
["Rambling with Rupert again"] = {
400242,
409023,
409080,
409081,
},
["Draconic Suppression Powder"] = {
400270,
400336,
},
["Moonless Night"] = {
400278,
400360,
},
["Slag Armor"] = {
400279,
414815,
414816,
},
["[DNT] Release Snake Missile"] = {
400281,
},
["[DNT] Summon Relocated Watersnakes"] = {
400282,
},
["Burn Away Pain"] = {
400283,
400284,
400286,
},
["Frost Channel with small blue fireballs [DNT]"] = {
400285,
},
["Instructaur's Infinite Wisdom"] = {
400287,
},
["Clobberin' Time"] = {
400289,
},
["Collect Watersnake"] = {
400293,
},
["[DNT] Collect Watersnake"] = {
400294,
},
["Mod Speed Flight Bonus - Increase [DNT]"] = {
400297,
},
["A Room without a View [DNT]"] = {
400298,
},
["[DNT] Alexstrasza and Belaphon Conversation Credit"] = {
400299,
},
["Bonemerang"] = {
400300,
400348,
400349,
400350,
400354,
403173,
403174,
403175,
403176,
403177,
403178,
},
["Rambling with Rupert Arrival"] = {
400304,
},
["Language Furbolg"] = {
400307,
},
["Dragonslayer's Sight"] = {
400308,
408167,
408173,
},
["RP Party Timeline Scene [DNT]"] = {
400311,
417311,
},
["Crystal Tuning Fork"] = {
400312,
400812,
},
["Sparkling Spice Pouch"] = {
400319,
400807,
},
["Amplified Quaking Stone"] = {
400323,
},
["Elusive Croaking Crab"] = {
400325,
},
["Glowing Crystal Bookmark"] = {
400327,
400809,
},
["Reinforced Pristine Leather"] = {
400328,
400814,
},
["Orcish Brew"] = {
400329,
},
["Awakened Avalanche"] = {
400330,
400333,
400342,
},
["Spike Traps"] = {
400334,
400335,
400344,
},
["[DNT] Djaradin Elder Energy Controller"] = {
400341,
},
["10.1 Ch.2 - Kill Credit Conversation - opening conversation"] = {
400343,
},
["Open Trait Tree"] = {
400345,
400346,
400365,
400366,
},
["Create Trait Config"] = {
400347,
413218,
467301,
1213236,
1224708,
1230209,
1230210,
1248638,
1248719,
1248722,
1298481,
},
["Dormant Lifebloom Seeds"] = {
400351,
},
["Teleport to Winterspring and kill credit [DNT]"] = {
400352,
},
["Arcane Dispelling Rune"] = {
400353,
400811,
},
["Call Smoldering Hound"] = {
400356,
432691,
},
["Ancient Ceremonial Trident"] = {
400357,
400808,
},
["Bone Slam"] = {
400358,
400362,
400371,
},
["Gnomish Voicebox"] = {
400359,
400810,
},
["Despawn Stormlings"] = {
400361,
},
["Amalgamated Forceband"] = {
400364,
},
["Snowball Test"] = {
400369,
},
["Stone's Protection"] = {
400372,
400373,
400374,
400375,
400376,
400378,
400443,
},
["Chronologically Reallocated Rations"] = {
400379,
},
["Storm Protection"] = {
400380,
},
["Positional Displacer"] = {
400383,
400384,
400419,
400425,
400434,
},
["Razor-Sharp Animal Bone"] = {
400388,
},
["[DNT] Raszageth - Corpse Transfer to Earth Platform"] = {
400389,
},
["[DNT] Elemental Release Snakes"] = {
400390,
},
["Traditional Morqut Kite"] = {
400391,
400815,
},
["Voraxian's Bulwark"] = {
400396,
},
["Break Scroll Seal"] = {
400399,
400401,
400402,
400403,
},
["[DNT] Shaw Vanessa Stay awhile"] = {
400404,
},
["[DNT] Chat Bubble"] = {
400406,
435993,
435995,
443188,
470449,
1225777,
},
["Havoc Blast"] = {
400407,
400411,
401198,
},
["[DNT] Ping Vanessa"] = {
400408,
},
["[DNT] Shaw Vanessa Stay awhile START PING"] = {
400410,
400412,
400415,
},
["[DNT] Surigosa - Visage Transform"] = {
400414,
},
["Voraxian's Watchful Eye"] = {
400416,
400423,
405024,
},
["[DNT] Wallclimb VFX"] = {
400418,
},
["[DNT] Growth Area"] = {
400421,
},
["Spirit Growth"] = {
400422,
},
["Positional Relocation"] = {
400424,
408285,
},
["Hellbeam"] = {
400430,
400431,
400432,
402547,
404813,
},
["Dragonrider Racing"] = {
400433,
},
["Wild Scavenging Aura [DNT]"] = {
400437,
},
["Water Wieldin'"] = {
400438,
},
["Damp Scavenging"] = {
400440,
400444,
400446,
406187,
406189,
406191,
406193,
406195,
406197,
406199,
},
["Flamin' Hot"] = {
400441,
},
["Heated Scavenging"] = {
400442,
400445,
400447,
406188,
406190,
406192,
406194,
406196,
406198,
406200,
},
["Experimental Portal"] = {
400448,
400451,
},
["[DNT] Call Climbers Center"] = {
400452,
409325,
},
["Snowball Vehicle Test"] = {
400457,
400458,
},
["Fury of the Winds"] = {
400460,
},
["Titanic Fury"] = {
400462,
},
["Spectate End"] = {
400464,
},
["Item Belt Enchant: Space Amplifier"] = {
400465,
},
["Spicy Soup Bomb"] = {
400466,
400467,
},
["Summon Durak"] = {
400469,
400470,
},
["[DNT] Out of Bounds"] = {
400471,
1279405,
1280120,
1282447,
1286574,
},
["Tactical Reload"] = {
400472,
473522,
1301406,
},
["Lava Visual"] = {
400476,
},
["Elemental Empowerment [DNT]"] = {
400479,
},
["Stone Shattering Cleave"] = {
400481,
400482,
},
["[NYI] Start With Gold"] = {
400485,
},
["Molten Furnace"] = {
400486,
400487,
400488,
400490,
462950,
462969,
462971,
463143,
469813,
},
["Plant Banners"] = {
400489,
400491,
407453,
},
["Dragonslayer's Shout"] = {
400492,
},
["Glider Riding"] = {
400494,
400496,
},
["[DNT] Ride Taxi Drake"] = {
400495,
},
["[DNT] Sabellian Guardian"] = {
400505,
400506,
400779,
400781,
400909,
400912,
401038,
401040,
},
["[DNT] Windburst Missiles"] = {
400507,
400508,
400509,
400510,
},
["Impossible Heat"] = {
400512,
400514,
404372,
},
["Maintain Summon - Sindragosa [DNT]"] = {
400520,
400521,
400522,
},
["Stride of the Gales"] = {
400523,
},
["Questlaunch"] = {
400524,
},
["Map Override"] = {
400526,
400527,
},
["Kill Leader"] = {
400530,
},
["Forest's Flow"] = {
400531,
470581,
},
["[DNT] Ping Birds G03"] = {
400532,
400548,
},
["Wild Synthesis"] = {
400533,
400534,
422381,
},
["[DNT] Cutscene"] = {
400535,
467533,
467535,
},
["[DNT] Play Movie"] = {
400536,
427377,
1243091,
},
["Purifying Potion"] = {
400537,
400538,
},
["[DNT] Ping Birds G01"] = {
400546,
427902,
},
["Drake Armor"] = {
400549,
},
["Sundered Flame Expedition Notes"] = {
400550,
},
["Summon Vile Spirits Visual Periodic [DNT]"] = {
400556,
},
["Permanent Feign Death ( Small Dark Blood Pool, no anim)"] = {
400557,
442423,
442425,
442426,
},
["Cave Dive!"] = {
400561,
401153,
401154,
401155,
401409,
401410,
401411,
401412,
401414,
},
["Scouts"] = {
400562,
},
["Eon Dummy [DNT]"] = {
400564,
},
["Cave Return Dive!"] = {
400565,
},
["Self Root - with delay"] = {
400566,
410982,
},
["Heat Source"] = {
400568,
},
["Event Trigger [DNT]"] = {
400570,
},
["Incense Burner Interacted [DNT]"] = {
400581,
},
["Rampant Summon"] = {
400583,
400584,
400607,
400611,
400612,
},
["Ritual VFX [DNT]"] = {
400590,
},
["[DNT] Elemental Summons in Area Trigger"] = {
400591,
},
["[DNT] Sawing"] = {
400595,
},
["[DNT] Map Marker"] = {
400596,
},
["Infinite Annihilation"] = {
400597,
401463,
401482,
},
["[DNT] Teleport Race 001"] = {
400599,
},
["[DNT] Teleport Race 002"] = {
400600,
},
["[DNT] Teleport Race 003"] = {
400601,
},
["[DNT] Teleport Race 004"] = {
400602,
},
["[DNT] Teleport Race 005"] = {
400604,
},
["Dragonwhelp Carry Cheese [DNT]"] = {
400617,
},
["[DNT]Room Center Area Trigger"] = {
400627,
},
["[DNT]Room Conduit 1 Area Trigger"] = {
400628,
},
["Spirit of the Ox"] = {
400629,
},
["Sea's Dominance"] = {
400631,
400633,
400664,
400793,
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
["Dividing Strike"] = {
400641,
408239,
408242,
},
["Siphon Oathstone"] = {
400642,
402070,
408768,
408782,
410245,
},
["[DNT] Get Ingredients"] = {
400648,
},
["Spark of Tyr"] = {
400649,
400679,
400680,
400681,
400683,
},
["Spawn In Visual [DNT]"] = {
400652,
},
["Grant 375 Artisan's Consortium Rep (DNT)"] = {
400654,
},
["Grant 125 Artisan's Consortium Rep (DNT)"] = {
400658,
},
["Grant 250 Artisan's Consortium Rep (DNT)"] = {
400660,
},
["Grant 500 Artisan's Consortium Rep (DNT)"] = {
400661,
},
["Tormentor's Toss"] = {
400662,
400663,
},
["Dragonriding"] = {
400666,
},
["Create Spaulders"] = {
400673,
421765,
1270705,
},
["Create Bracers"] = {
400674,
421760,
1270716,
},
["Enter The Vault"] = {
400675,
400689,
},
["[DNT] Tied"] = {
400677,
},
["Rain of Devastation"] = {
400685,
400687,
400688,
458780,
458781,
458782,
458784,
458785,
},
["Create Necklace"] = {
400690,
421772,
1270707,
},
["[DNT]Missing Incense Ghost Aura"] = {
400694,
},
["Peppered Pufferfish"] = {
400695,
400701,
400703,
},
["Shadowflamed"] = {
400697,
400753,
407867,
},
["Griftah's All-Purpose Embellishing Powder"] = {
400698,
463429,
},
["[DNT] VanCleef's Elixir of Speed"] = {
400699,
},
["Near Shaw in Westfall"] = {
400702,
},
["[DNT] Storm's Fury Event Completion"] = {
400704,
},
["[DNT] Grab Heat Source"] = {
400705,
},
["[DNT] Mark of Wind"] = {
400706,
},
["[DNT] Mark of Lightning"] = {
400707,
},
["Magma Wake"] = {
400712,
400713,
400714,
},
["Snow Cloud"] = {
400716,
},
["AI Need: Attack Friendly"] = {
400717,
},
["(DNT) Teleport to Zaralek Cavern"] = {
400718,
},
["(DNT) Falling"] = {
400720,
},
["Armaments of the Scale"] = {
400722,
},
["Rocket Shredder 9001"] = {
400733,
},
["[DNT] Fire Orb + Rocks Spinning"] = {
400738,
},
["Lassoing Snails"] = {
400739,
},
["[DNT]Cancel Snail Lasso Override Aura"] = {
400740,
},
["[DNT] WQ Suppression"] = {
400742,
},
["Tinker Safety"] = {
400743,
},
["[DNT] Begin Blubberwall's Charge!"] = {
400749,
400754,
},
["[DNT] In Imbu"] = {
400750,
},
["[DNT] Refresh Antidote"] = {
400755,
},
["Bootstorm"] = {
400757,
404851,
404890,
404891,
404892,
404894,
},
["Pickup Booterang"] = {
400759,
},
["[DNT] Send Blue Crystal"] = {
400760,
},
["KCtP: Skip Funeral [DNT]"] = {
400765,
},
["KCtP: Lighting Pyre 1 [DNT]"] = {
400766,
},
["KCtP: Speak to Baine [DNT]"] = {
400767,
},
["Animated Riches"] = {
400770,
400771,
400772,
},
["Everlasting Oath"] = {
400773,
},
["[DNT]Room Conduit 2 Area Trigger"] = {
400774,
},
["[DNT]Room Conduit 3 Area Trigger"] = {
400775,
},
["[DNT]Room Conduit 4 Area Trigger"] = {
400776,
},
["Arterial Precision"] = {
400783,
},
["Keep Funeral Active [DNT]"] = {
400784,
1281585,
},
["Aberrus Entrance RP Conversation Scene 1"] = {
400785,
},
["[DNT] Spawn Spirits Event"] = {
400786,
400787,
},
["Obsidian Corruption"] = {
400790,
},
["[DNT] Conversation - Ancestor Spirits"] = {
400791,
},
["Visiting Spirits"] = {
400792,
},
["AI Cast: Kalecgos Opens a Portal"] = {
400794,
},
["Unfinished Stone Golem"] = {
400797,
400798,
400799,
},
["Portal to Zaralek Cavern"] = {
400802,
411122,
},
["Unbreakable Stride"] = {
400804,
},
["Time Friction"] = {
400813,
},
["Funeral Pyre Fire VFX [DNT]"] = {
400817,
},
["Entropic Disruption"] = {
400818,
400819,
400824,
},
["[DNT] Summon Toxic Watersnakes"] = {
400821,
},
["Totem Toss"] = {
400823,
},
["Voraxian Dragon Form"] = {
400825,
},
["Toss Cores"] = {
400826,
400827,
},
["KCtP: Lighting Pyre 2 [DNT]"] = {
400830,
},
["[DNT] Totem Activated"] = {
400831,
},
["KCtP: Lighting Pyre 3 [DNT]"] = {
400833,
},
["KCtP: Lighting Pyre 4 [DNT]"] = {
400834,
},
["[DNT] Emberthal Scouts Kill Credit"] = {
400837,
},
["Plague Infused"] = {
400838,
404734,
},
["Wildfire Weapon"] = {
400842,
400843,
400844,
400845,
400846,
},
["Roiling Lava"] = {
400848,
400858,
400859,
400860,
428388,
},
["Flamecaller Beam"] = {
400850,
},
["Full [DNT]"] = {
400851,
},
["Expel Power"] = {
400852,
400853,
},
["Assist Ebyssian"] = {
400855,
400856,
400861,
},
["Bunny Cosmetic [DNT]"] = {
400862,
},
["Ebyssian Visual [DNT]"] = {
400863,
},
["Bubble Burster"] = {
400864,
400878,
400887,
400889,
},
["Side Quests"] = {
400865,
},
["Big Sneeze"] = {
400866,
400939,
400944,
400952,
},
["[NYI] Rerroller"] = {
400867,
},
["Gadget Master"] = {
400868,
},
["[NYI] Resurrection Health Increase"] = {
400870,
},
["[DNT] Near Pringly"] = {
400871,
},
["Release Watersnakes"] = {
400872,
400873,
},
["[NYI] Potion Cooldown Reduction"] = {
400874,
},
["Azure Ward"] = {
400875,
},
["Fracturing Bite"] = {
400877,
},
["[NYI] Offensive Spell Slot"] = {
400880,
},
["[NYI] Utility Spell Slot"] = {
400881,
},
["Bubbling Shadowlava"] = {
400882,
400884,
400886,
},
["Inflame Aggression"] = {
400883,
400936,
},
["[DNT] Living Bomb"] = {
400888,
},
["Farseer's Totems"] = {
400890,
},
["Vigorous"] = {
400893,
},
["Lift Bubble"] = {
400895,
},
["Tidal Uprising"] = {
400896,
400906,
},
["Floating Bubbles"] = {
400898,
},
["Lingering Bubble"] = {
400900,
447024,
},
["[DNT] Whelp Race Clean Up"] = {
400904,
},
["Suffocating Spume"] = {
400908,
400946,
400947,
},
["I'm Gonna Get You!"] = {
400911,
400914,
},
["Silver Timepiece"] = {
400913,
},
["Borrowed Potion of Invisibility"] = {
400915,
},
["[DNT] Return To Daycare"] = {
400917,
},
["Fortuitous Insight"] = {
400919,
},
["Treasure Hunter's Signet"] = {
400923,
},
["Bloodthirsty Gladiator"] = {
400924,
},
["Mechanical Mind"] = {
400925,
},
["Arsenal Upgrade"] = {
400927,
},
["Cool Shades"] = {
400930,
404137,
},
["Siphon Radiation"] = {
400937,
},
["Death Message [DNT]"] = {
400949,
},
["Lava Flurry"] = {
400953,
400954,
},
["Zaqali Chaos Grapnel"] = {
400955,
},
["Impaling Grapnel"] = {
400956,
406558,
},
["Furious Impact"] = {
400959,
},
["Unstable Burn"] = {
400960,
400964,
},
["Enduring Dreadplate"] = {
400962,
},
["[DNT] Titan Radiation"] = {
400967,
},
["Shield of Earth"] = {
400969,
},
["Sulfuric Strikes"] = {
400971,
},
["Attack [DNT]"] = {
400973,
400983,
406769,
409172,
409189,
},
["Molten Agony"] = {
400974,
},
["Gleaming Moonbeast"] = {
400976,
},
["Knockdown [DNT]"] = {
400981,
},
["Destroy Staff"] = {
400984,
},
["Siphoned Energy"] = {
400985,
},
["Hellsteel Plating"] = {
400986,
411919,
411920,
411922,
},
["Summon Elemental Projection"] = {
400987,
},
["Erupting Trail"] = {
400991,
400992,
400993,
},
["Quit Racing"] = {
400997,
},
["Spear [DNT]"] = {
400998,
},
["[DNT] Whelp Race Complete"] = {
401000,
},
["Collecting Horn Signet"] = {
401002,
401021,
401064,
401066,
},
["Twisted Secret"] = {
401003,
},
["[DNT] Whelp Race Fireworks"] = {
401008,
},
["[DNT] World - Generic Camera Pan - With UI"] = {
401009,
},
["[DNT] Elemental Projection Visual Effects"] = {
401011,
},
["Quickstep"] = {
401013,
},
["Wave 3"] = {
401016,
},
["Calamitous Strike"] = {
401022,
401998,
406222,
410848,
412277,
},
["Changing Anims [DNT]"] = {
401023,
},
["Mended Bonds"] = {
401026,
401027,
},
["Baine's Justice"] = {
401029,
413972,
},
["Help [DNT]"] = {
401031,
},
["Flurry Shots"] = {
401033,
1277571,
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
["Miraculous Recovery"] = {
401043,
440674,
459151,
},
["Ensemble: Firestorm Armor"] = {
401044,
},
["Celebration!"] = {
401050,
},
["Fire Stalker Visual - Small [DNT]"] = {
401052,
414769,
},
["Teleport to Questgiver [DNT]"] = {
401053,
},
["Fire Stalker Visual - Medium [DNT]"] = {
401054,
414772,
},
["Fire Stalker Visual - Large [DNT]"] = {
401055,
},
["[DNT] Minor Energy Visual"] = {
401056,
},
["[DNT] Major Energy Visual"] = {
401057,
},
["Minor Energy"] = {
401058,
},
["Major Energy"] = {
401059,
},
["Scout's Eye"] = {
401060,
},
["Fistfighter"] = {
401061,
},
["Ping Guardian [DNT]"] = {
401070,
},
["Ebyssian Mana [DNT]"] = {
401073,
},
["Proximity Alarm-o-Bot 3000"] = {
401075,
},
["Cancel Guardian [DNT]"] = {
401076,
1214071,
},
["Water Guardian"] = {
401081,
401082,
401083,
},
["Reflective Arcane Ward"] = {
401090,
401091,
},
["Stone Dissolver"] = {
401093,
401094,
401196,
},
["Shadowflame Vortex"] = {
401096,
401098,
},
["Sinister Whispers"] = {
401097,
402747,
402750,
402762,
402763,
402765,
403585,
403588,
410827,
},
["Storm Overload"] = {
401100,
443772,
443796,
443834,
1249380,
1289078,
1316422,
1316423,
},
["Spew Shadowlava"] = {
401105,
401106,
401107,
401109,
},
["Phoenix Rush"] = {
401108,
405876,
407681,
},
["[DNT] Kat Test Spell"] = {
401111,
444444,
},
["Agonizing Bite"] = {
401113,
},
["[DNT] Progress Selector"] = {
401114,
401221,
},
["[DNT] Summon Murlocs"] = {
401115,
},
["Kill Credit: Major Pylon"] = {
401117,
},
["Summon Slick"] = {
401118,
1275699,
},
["Blazing Spear"] = {
401119,
401400,
401401,
401407,
401452,
405686,
405835,
405849,
409749,
427290,
427294,
427318,
427321,
},
["[DNT] Snail Mount Speed 1"] = {
401120,
1279235,
},
["[DNT] Summon Enemies Objective 2"] = {
401121,
},
["Wild Bladestorm"] = {
401123,
401336,
401337,
},
["Zealous Execution"] = {
401124,
404271,
404277,
404301,
408659,
},
["Corrupted Beasts"] = {
401125,
409161,
},
["Wild Treachery"] = {
401126,
},
["Desperate Scream"] = {
401127,
404520,
404565,
},
["Wild Grip"] = {
401128,
},
["Shadow Elemental Totem"] = {
401129,
402814,
409149,
},
["Wild Summoning"] = {
401131,
},
["Spirit, Water, and Decay"] = {
401132,
404788,
404801,
404808,
404809,
404814,
404827,
409121,
},
["Wildshift"] = {
401133,
405171,
},
["Chaos Dance"] = {
401134,
405284,
405285,
},
["Wild Breath"] = {
401135,
404402,
404428,
404429,
404430,
},
["Ancient Ice"] = {
401136,
},
["[DNT] Snail Mount Speed 2"] = {
401137,
1279237,
},
["[DNT] Snail Mount Speed 3"] = {
401138,
1279238,
},
["[DNT] Snail Mount Speed 4"] = {
401139,
1279239,
},
["[DNT] Summon Snakes"] = {
401141,
},
["Active Portal"] = {
401144,
},
["Stay a While and Start Conversation"] = {
401146,
},
["Smothering Earth"] = {
401147,
401156,
401160,
401175,
403289,
406861,
},
["[DNT] - Summon Big Fish"] = {
401151,
},
["Bronze Drakonid LT Off Hand"] = {
401157,
},
["Summon Titan Matrix"] = {
401158,
},
["[DNT] Snail Yeah"] = {
401159,
},
["Venom Barrage"] = {
401161,
401162,
401163,
1273011,
1316807,
1316808,
},
["Scalecommander Sarkareth"] = {
401164,
},
["Race"] = {
401166,
},
["Familiar Faces"] = {
401172,
405279,
407504,
419340,
419364,
},
["[DNT] Elemental Snakes Check"] = {
401174,
},
["Blue Light"] = {
401177,
1282436,
},
["Voidmarked"] = {
401179,
401180,
},
["Rashok's Molten Heart"] = {
401183,
402314,
426908,
},
["Molten Radiance"] = {
401186,
409898,
},
["Molten Overflow"] = {
401187,
},
["Cancel Quaking on Self"] = {
401188,
},
["Fyrakk Event - Ohn'ahran Plains"] = {
401189,
401225,
},
["Void Guardian"] = {
401190,
},
["Ragewind Vortex"] = {
401191,
401194,
},
["[DNT] Whelp Daycare - Whelp Racing - Launch Boost - Black"] = {
401195,
},
["Dragonfire Bomb Dispenser"] = {
401201,
401208,
408667,
408671,
408675,
408682,
408694,
},
["Spiked Shell"] = {
401209,
},
["Despawn Summoned Vehicle and Cancel Auras [DNT]"] = {
401210,
},
["Crystal Reflection"] = {
401211,
401212,
},
["Emptiness Between Stars"] = {
401215,
405833,
410667,
},
["Invigorating Incense"] = {
401216,
},
["Aberrant Scrap"] = {
401220,
},
["Overly Complicated Blunderbuss"] = {
401222,
},
["Electrically Charged"] = {
401223,
},
["[DNT] Objective 1"] = {
401224,
},
["Aberrant Flames"] = {
401228,
},
["Ire of Fyrakk"] = {
401229,
401234,
403034,
405227,
405231,
},
["Aberrant Agility"] = {
401230,
},
["[DNT] Cameo Event Credit"] = {
401231,
},
["Vend-O-Matic"] = {
401235,
},
["Writhing Ward"] = {
401238,
},
["Ward of Faceless Ire"] = {
401239,
},
["Golden Ooze"] = {
401240,
},
["Molten Swing"] = {
401241,
},
["Pulsing Corruption"] = {
401245,
401250,
},
["Oozing Gold"] = {
401246,
},
["not sure"] = {
401247,
},
["Titanic Blow"] = {
401248,
410240,
417339,
},
["Rambling with Rupert Again"] = {
401251,
409079,
},
["Conversation: Ch05 Q02 Start [DNT]"] = {
401252,
},
["Thundering Banner of the Aspects"] = {
401253,
401262,
},
["Writhing Ire"] = {
401257,
},
["Heavy Cudgel"] = {
401258,
408873,
},
["Rock Halt"] = {
401260,
},
["Earthen Will"] = {
401261,
},
["Experimental Formula"] = {
401265,
},
["Lightning Emerge"] = {
401266,
},
["Corrupted Summoning"] = {
401268,
409160,
},
["Ebyssian Transform: Visage to Dragon [DNT]"] = {
401269,
401276,
411274,
},
["Worm and Tuber Stew"] = {
401270,
},
["Winterpelt Swiftness"] = {
401271,
},
["Strength of the Brood"] = {
401272,
},
["Quest Accepted [DNT]"] = {
401273,
404037,
444314,
},
["Strange Mixture"] = {
401277,
1294242,
},
["Foul Mixture"] = {
401281,
},
["Eroded Lifetime"] = {
401282,
},
["[DNT] Barrier Visual"] = {
401283,
},
["[DNT] Start Conditioned Event - Wave 4"] = {
401284,
},
["Wave 4"] = {
401285,
},
["Release!"] = {
401286,
401378,
},
["Empowered Flame"] = {
401287,
401288,
401290,
418216,
},
["Timeless Essence"] = {
401291,
401298,
401302,
},
["Ebyssian Transform: Dragon -> Visage [DNT]"] = {
401294,
401295,
},
["Elementium Pocket Anvil"] = {
401303,
408513,
408534,
408535,
408536,
408537,
408538,
408539,
408540,
408584,
},
["Combo Breaker!"] = {
401307,
},
["Countermend"] = {
401310,
401311,
},
["Hellsteel Carnage"] = {
401316,
401318,
401319,
401328,
401331,
401335,
},
["Hijack Ballista"] = {
401320,
},
["Blitzfire Revolver"] = {
401321,
},
["Cosmetic - Fish hits water Splash"] = {
401323,
},
["Echoed Flare"] = {
401324,
},
["Hatch Viperlings"] = {
401341,
},
["Inner Darkness"] = {
401344,
},
["Incinerating Maws"] = {
401348,
401501,
401507,
401509,
401522,
404755,
404776,
404846,
408955,
408966,
},
["Ballista Destroy Self [DNT]"] = {
401351,
},
["Accursed Spit"] = {
401355,
},
["Combustive Blast"] = {
401362,
},
["Epoch Retrieval"] = {
401365,
411821,
416141,
416241,
416252,
},
["Experimental Dragon Pack"] = {
401367,
401375,
},
["Join the Dragonscale team"] = {
401369,
401371,
401372,
},
["Deep Claws"] = {
401370,
},
["Roasted Nuts"] = {
401376,
},
["Fire Ballista"] = {
401379,
},
["Blazing Focus"] = {
401381,
410789,
410791,
},
["Oppressing Howl"] = {
401383,
401384,
401386,
},
["[DNT] Forbidden Memoire"] = {
401387,
},
["Fyrakk Approaching [DNT]"] = {
401388,
},
["Water [DNT]"] = {
401389,
401429,
401433,
401436,
},
["Vessel of Searing Shadow"] = {
401395,
},
["Earth [DNT]"] = {
401396,
401424,
401434,
401437,
},
["Robotic Glow"] = {
401402,
401406,
},
["Kill Credit: Djaradin Barricade [DNT]"] = {
401408,
},
["Start Dig: Puzzle 23 [DNT]"] = {
401413,
410209,
},
["Portal KC Ping [DNT]"] = {
401415,
},
["Air [DNT]"] = {
401416,
401430,
401435,
401438,
},
["Elder's Conduit"] = {
401419,
411709,
},
["Sand Stomp"] = {
401420,
401421,
405813,
405817,
412907,
},
["Withering Sandpool"] = {
401425,
401794,
412944,
418420,
},
["Hide Player"] = {
401426,
},
["Ravenous Shadowflame"] = {
401428,
},
["[DNT]Conduit Energy WS Check"] = {
401439,
},
["Kill Credit: Djaradin Supplies [DNT]"] = {
401442,
},
["Pylon Health - Minor"] = {
401446,
},
["Obsidian Sentry Timing Aura"] = {
401453,
},
["Obsidian Sentry Turret"] = {
401454,
},
["Obsidian Blast"] = {
401455,
425264,
425489,
},
["Twisted Earth"] = {
401456,
401480,
401796,
402830,
402902,
407731,
409241,
409488,
},
["Kill Credit: Extinguish Fire [DNT]"] = {
401457,
406797,
},
["Fire [DNT]"] = {
401458,
405593,
409330,
442441,
},
["Fire Fighting"] = {
401461,
406809,
},
["Counterfast"] = {
401464,
},
["Screaming Flight"] = {
401468,
401469,
},
["Vial of Flames"] = {
401470,
401471,
},
["Pylon Health - Major"] = {
401478,
},
["Fire Fighting Cancel [DNT]"] = {
401479,
},
["Snailcatcher Net"] = {
401485,
401486,
},
["Isolation"] = {
401493,
1259438,
1259440,
},
["[DNT] Cannot use Sacrifice"] = {
401494,
},
["Rat"] = {
401497,
},
["Persistent Defender"] = {
401498,
},
["Scorching Bomb"] = {
401500,
401527,
401528,
401531,
401598,
401603,
401621,
402165,
402171,
402172,
},
["Scoured"] = {
401505,
},
["Shadowflame Fissures"] = {
401510,
404431,
408743,
409223,
},
["Glimmering Chromatic Orb"] = {
401513,
405620,
},
["Kill Credit: Primalist Portal [DNT]"] = {
401514,
},
["Chromatic Resonance"] = {
401515,
},
["Ruby Resonance"] = {
401516,
},
["Bronze Resonance"] = {
401518,
},
["Azure Resonance"] = {
401519,
},
["Emerald Resonance"] = {
401521,
},
["Empty Vial"] = {
401523,
401526,
408267,
},
["Kill Credit if LQ07 Q05 Artifacts have been checked [DNT]"] = {
401529,
},
["Fire Shield [DNT]"] = {
401530,
},
["Replace Stand with Sleep"] = {
401535,
},
["Completely Safe Rocket"] = {
401537,
401538,
401564,
407854,
408778,
},
["Buried In Snow"] = {
401540,
},
["Snow Pile"] = {
401541,
},
["[DNT] Abandon Quest - Let the Healing Begin"] = {
401542,
},
["Snow Ball"] = {
401543,
401751,
},
["Restore Hakkari Bijou"] = {
401544,
},
["Relics of a Fallen Empire"] = {
401546,
},
["[DNT] Return to Book"] = {
401548,
},
["Survival Kit"] = {
401557,
},
["Creature Kill Counter"] = {
401569,
},
["Controller Kill Counter"] = {
401571,
},
["Mudskunk Aroma"] = {
401577,
},
["Watchful Spirit"] = {
401584,
},
["Draconic Vitality"] = {
401614,
403267,
404576,
404577,
404637,
404638,
},
["Replace Me"] = {
401626,
},
["Research Volume"] = {
401637,
401782,
401783,
401784,
401786,
},
["Mass Disintegrate"] = {
401642,
401653,
401676,
401680,
401704,
402600,
402606,
403067,
411049,
436335,
436336,
},
["Keys to the Gyrochoppa"] = {
401654,
},
["Time Traps"] = {
401665,
401666,
405920,
405923,
406180,
406479,
406481,
407666,
},
["Time Stasis"] = {
401667,
402618,
417544,
},
["Upward Flap"] = {
401671,
},
["Brazier of Madness"] = {
401672,
401692,
},
["Wind Sculpted Stone"] = {
401678,
403071,
},
["Disintegrated"] = {
401718,
401801,
},
["Succumbed to Madness"] = {
401721,
},
["Glyph of the Chosen Glaive"] = {
401756,
408277,
},
["Chosen Glaive"] = {
401758,
},
["Heaved Armament"] = {
401772,
},
["Glyph of the Heaved Armament"] = {
401773,
408273,
},
["Demon Creator Despawn"] = {
401781,
},
["Float Upward"] = {
401795,
1293119,
},
["Soft Landing"] = {
401799,
465117,
465118,
467053,
1266289,
},
["Corrupting Shadow"] = {
401809,
401854,
406441,
406729,
407112,
},
["Glittering Surge"] = {
401810,
401811,
401819,
401822,
403047,
},
["Volcanic Shield"] = {
401858,
401866,
401867,
402066,
},
["Shattered Rock"] = {
401873,
401883,
},
["Attachable Steel Plating"] = {
401887,
},
["Terror Claws"] = {
401898,
404743,
404744,
406597,
406601,
},
["Like Clockwerk"] = {
401909,
},
["Lost Companion"] = {
401938,
},
["Elastic Ooze"] = {
401979,
401983,
401985,
402295,
407165,
},
["Disgusting Lotion"] = {
401989,
},
["Seared"] = {
402052,
402053,
},
["Spell Upgrade"] = {
402060,
},
["Vengeful Research"] = {
402061,
},
["Command: Protection"] = {
402086,
402088,
402089,
402095,
},
["Area Discovered"] = {
402110,
},
["Echoing Fissure"] = {
402115,
402116,
402117,
402127,
403272,
403288,
411369,
},
["Gurubashi Headplate"] = {
402118,
},
["Collapsed Earth"] = {
402120,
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
["Oily Experiment"] = {
402153,
},
["Gurubashi Headdress"] = {
402155,
},
["Ritualistic Legwarmers"] = {
402156,
},
["Obsidian Torrent"] = {
402170,
402188,
402225,
},
["Ray of Anguish"] = {
402187,
402191,
402207,
402219,
402253,
402260,
402299,
406303,
406550,
407150,
407218,
409256,
411925,
},
["[DNT] Cancel Cooking UI Aura"] = {
402199,
},
["Gold Ore Nugget"] = {
402202,
402218,
},
["Surging Slime"] = {
402209,
402212,
402214,
},
["Obsidian Resonance"] = {
402221,
},
["Urn of Knowledge"] = {
402238,
402240,
402244,
},
["Molten Scar"] = {
402420,
402421,
407517,
},
["Hellsteel Fragment"] = {
402461,
404419,
404420,
404555,
404587,
404588,
404589,
404591,
407491,
407493,
},
["Defend!"] = {
402482,
},
["New Wave"] = {
402504,
402530,
},
["Claim Victory"] = {
402509,
},
["[DNT] The Remains of Tyr - Ping Aggro"] = {
402535,
},
["Carrying Snail Mail"] = {
402557,
},
["[DNT] - Exit Scenario on Delay"] = {
402559,
},
["An'shuul, the Cosmic Wanderer"] = {
402574,
402583,
},
["Energized Circlet"] = {
402584,
402595,
},
["Offer Blue Hakkari Bijous"] = {
402586,
},
["[DNT] Cancel Snail Mail"] = {
402587,
},
["Offer Yellow Hakkari Bijous"] = {
402588,
},
["Offer Green Hakkari Bijous"] = {
402590,
},
["Offer Red Hakkari Bijous"] = {
402591,
},
["(DNT) Play Scene"] = {
402593,
},
["Cord of Shriveled Heads"] = {
402615,
},
["Vial of Spore-bound Essence"] = {
402636,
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
["Magma Spittle"] = {
402674,
},
["Volcanic Heartburn"] = {
402685,
},
["Seething Flames of Hatred"] = {
402727,
402734,
},
["Incinerating Strikes"] = {
402748,
},
["Melt Away"] = {
402759,
},
["Brutal Retaliation"] = {
402766,
402767,
},
["Eon Shatter"] = {
402768,
402784,
402817,
403024,
403032,
403041,
403059,
403088,
413105,
413107,
413142,
413148,
418199,
438878,
},
["Paralysis Weave"] = {
402769,
},
["Horrifying Shriek"] = {
402772,
},
["Frenzied Blows"] = {
402775,
402776,
},
["Explosive Strikes"] = {
402787,
402797,
},
["[DND] Increment Quests Completed Tracker"] = {
402788,
},
["Shattering Spike"] = {
402800,
402805,
402807,
},
["Corrosive Energy"] = {
402812,
402815,
},
["Igneous Tidestone"] = {
402813,
},
["Volcanic Blast"] = {
402831,
465097,
465225,
465229,
465234,
},
["Dragonscale Expedition Envoy Tasks Unlock"] = {
402873,
},
["Iskaara Tuskarr Envoy Tasks Unlock"] = {
402874,
},
["Maruuk Centaur Envoy Tasks Unlock"] = {
402875,
},
["Valdrakken Accord Envoy Tasks Unlock"] = {
402876,
},
["Seek the Void"] = {
402883,
},
["Stoking the Flames"] = {
402887,
402909,
402966,
},
["Torrid Upheaval"] = {
402888,
402890,
402893,
402901,
402904,
402907,
402910,
402986,
406279,
},
["Stone Sentinel"] = {
402889,
},
["Igneous Flood Tide"] = {
402894,
},
["Teleport Out of Vault"] = {
402895,
},
["Igneous Low Tide"] = {
402896,
},
["Igneous Fury"] = {
402897,
},
["Igneous Ebb Tide"] = {
402898,
},
["Igneous High Tide"] = {
402903,
},
["Righteous Cause"] = {
402912,
402916,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 1 (JSS)"] = {
402923,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 2 (JSS)"] = {
402924,
},
["[DNT] 10.1 UG - Ch01 - D1 - Spot 3 (JSS)"] = {
402925,
},
["Storm Infused Stone"] = {
402928,
403087,
},
["Echoing Thunder Stone"] = {
402929,
403094,
},
["Flame Licked Stone"] = {
402930,
403225,
},
["Raging Magma Stone"] = {
402931,
403232,
403253,
404741,
},
["Searing Smokey Stone"] = {
402932,
403257,
},
["[DNT] 10.1 UG - Ch01 - D1 - Sabellian Found (JSS)"] = {
402933,
},
["Entropic Fel Stone"] = {
402934,
},
["Indomitable Earth Stone"] = {
402935,
403336,
},
["Shining Obsidian Stone"] = {
402936,
404941,
},
["Gleaming Iron Stone"] = {
402938,
403376,
405001,
},
["Deluging Water Stone"] = {
402939,
403381,
},
["Freezing Ice Stone"] = {
402940,
403391,
},
["Cold Frost Stone"] = {
402941,
403392,
403393,
405273,
},
["Exuding Steam Stone"] = {
402942,
403408,
405118,
},
["Sparkling Mana Stone"] = {
402943,
403503,
},
["Swirling Mojo Stone"] = {
402944,
403519,
403523,
},
["Humming Arcane Stone"] = {
402947,
405206,
405209,
},
["Harmonic Music Stone"] = {
402948,
405236,
},
["Wild Spirit Stone"] = {
402949,
405235,
},
["Necromantic Death Stone"] = {
402951,
405255,
405256,
},
["Pestilent Plague Stone"] = {
402952,
405220,
405221,
405271,
},
["Obscure Pastel Stone"] = {
402955,
405257,
},
["Desirous Blood Stone"] = {
402957,
404911,
405272,
},
["Prophetic Twilight Stone"] = {
402959,
},
["Q06b - Quest Push"] = {
402960,
},
["[DNT] Play Onyxia RTC"] = {
402962,
},
["Storm Catalyst"] = {
402963,
402965,
402967,
402970,
1291622,
1291677,
},
["Sanctified Plates"] = {
402964,
},
["[DNT] Emberthal Guardian Despawn"] = {
402978,
},
["[DNT] 10.1 UG - Ch01 - D1 - Reach Wrathion (JSS)"] = {
402980,
},
["Self-Delete [DNT]"] = {
402982,
},
["[DNT] End Quest"] = {
402990,
402991,
},
["[DNT] Dismount Windrider"] = {
403001,
},
["Zaqali Hotpot"] = {
403006,
403007,
},
["Blessed Champion"] = {
403010,
},
["Crystal Focus"] = {
403011,
406518,
},
["Forgotten Research"] = {
403013,
403014,
403015,
},
["Deviously Deviled Eggs"] = {
403018,
},
["Summon Honeypelt"] = {
403019,
403022,
403058,
407457,
},
["Test Rock Wall Phase"] = {
403023,
},
["Burning Crusade"] = {
403026,
405289,
},
["Erupting Shield"] = {
403027,
403028,
},
["Buccaneer's Rope"] = {
403031,
403035,
403037,
468799,
},
["Crusader's Reprieve"] = {
403042,
403044,
},
["Infused Spear"] = {
403048,
403051,
403056,
},
["Brynnsahce Helping Out!"] = {
403050,
403053,
403060,
403062,
407263,
},
["[DNT] Listening to Conversation"] = {
403052,
},
["Surrender to Corruption"] = {
403057,
407048,
409453,
},
["Final Detonation"] = {
403061,
},
["Boundless Judgement"] = {
403064,
},
["Package Dropped - Kill Credit"] = {
403065,
},
["Ebyssian Dragon Form"] = {
403068,
},
["Gilded Mechafrog"] = {
403072,
},
["Infusing Hammer"] = {
403079,
403080,
},
["[DNT] Summon Sprouting Trees"] = {
403083,
403085,
403086,
},
["[DNT] Clessington Encounter RP Kill Credit"] = {
403084,
},
["[DNT] 10.1 Ch 1 - Temp IGC"] = {
403089,
},
["[DNT] 10.1 - Ch 01 - IGC Ended"] = {
403091,
},
["Aerial Halt"] = {
403092,
403216,
403596,
},
["Airborne Recovery"] = {
403093,
},
["Magma Puddle"] = {
403103,
403105,
409878,
411701,
411707,
462984,
462985,
},
["Despawn Clones [DNT]"] = {
403104,
423101,
},
["Eon Residue"] = {
403106,
403255,
403486,
},
["Molten Destruction"] = {
403113,
},
["[DND] Summon Vehicle"] = {
403114,
},
["[DND] Teleport to Caldera Instantly"] = {
403116,
},
["[DNT] 10.1 UG - Ch01 - A2 - Speak with the Aspects"] = {
403119,
},
["Summon Elusive Auric Argali"] = {
403121,
},
["Summon Elusive Frenzied Amberfur"] = {
403122,
},
["Summon Elusive Argali"] = {
403123,
},
["[DNT] Test Sound Infinite Dragon Bolt"] = {
403124,
405018,
405019,
},
["Summon Elusive Elder Argali"] = {
403125,
},
["(DNT) Kill Credit - Djaradin Forces Defeated"] = {
403126,
},
["Clan Banner"] = {
403127,
},
["(DNT) Kill Credit - Dragon Nests Zone Inspected"] = {
403128,
},
["(DNT) Teleport to Dragon Nests"] = {
403129,
412077,
},
["[DND] Notify Player of Envoy Cooldown"] = {
403130,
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
["Judgment Wave"] = {
403169,
},
["Uncontainable Charge"] = {
403170,
403171,
},
["Deep Slam"] = {
403179,
},
["Water Phase Failure [DNT]"] = {
403180,
},
["Snail Pail"] = {
403181,
},
["(DNT) Cancel Aura, End Client Scene"] = {
403182,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01"] = {
403183,
},
["[DNT] Cosmetic Aura: Shadowflame Ground Swirl 01 (2.00)"] = {
403184,
},
["[DNT] Create Clan Banner"] = {
403185,
},
["[DNT] Clear Clan and Set Frostwolf"] = {
403186,
},
["[DNT] Clear Clan and Set Warsong"] = {
403187,
},
["[DNT] Clear Clan and Set Blackrock"] = {
403188,
},
["[DNT] Clear Clan and Set Dragonmaw"] = {
403189,
},
["[DNT] Clear Clan and Set Bleeding Hollow"] = {
403190,
},
["[DNT] Clear Clan and Set Shattered Hand"] = {
403191,
},
["[DNT] Tar Pit"] = {
403198,
},
["Expulsion Drones"] = {
403201,
},
["Flame Slash"] = {
403203,
},
["Transform - Invisible [DNT] TO DEPRECATE"] = {
403204,
},
["Encroaching Lava"] = {
403206,
403229,
},
["Draconic Attunements"] = {
403208,
},
["Erode Core"] = {
403210,
},
["[DNT] Currency - DISABLED"] = {
403211,
},
["Bonus Currency"] = {
403220,
},
["[DNT] Remove Guest of Honor & Booterang & Fade Back"] = {
403226,
},
["[DNT] Transition to Feast Self"] = {
403227,
},
["Channel Unknown Energy"] = {
403234,
403236,
403237,
403238,
},
["Lava Empowered"] = {
403235,
},
["Abandon [DNT]"] = {
403242,
1232271,
1257083,
1284467,
1301773,
},
["Volatile Self-Driving Toolbox"] = {
403243,
},
["Applying Antivenom"] = {
403254,
},
["Residue Blast"] = {
403259,
417480,
},
["Flat Crystal"] = {
403260,
403261,
403262,
403263,
},
["Black Attunement"] = {
403264,
403295,
},
["Bronze Attunement"] = {
403265,
403296,
},
["Summoning Elemental"] = {
403268,
},
["[DNT] Summoning Elementals"] = {
403269,
},
["[DNT] Cover Spell"] = {
403271,
404828,
452184,
465430,
468729,
1225856,
},
["Brynnsahce Hold [DNT]"] = {
403274,
},
["Unbound Surge"] = {
403275,
},
["[DNT] Remove Aura Stack"] = {
403276,
},
["[DNT] 10.1 - Ch 01 - C1 - A - Start Boss RP"] = {
403278,
},
["Scenario Transition - 1 - Teleport"] = {
403280,
},
["[DNT] Summon Stone"] = {
403281,
},
["Carrying Boulder"] = {
403282,
409394,
433678,
433702,
433703,
433704,
433705,
433706,
},
["[DNT] Check Pet"] = {
403286,
403935,
411669,
411670,
411671,
411672,
411673,
411674,
411675,
411676,
411677,
411678,
411680,
411681,
411682,
},
["[DNT] Summon Fissure"] = {
403290,
},
["[DNT] Cancel Aura Nest Time"] = {
403291,
421870,
},
["[DNT] 10.1 UG - Ch01 - S1 - Battle RP Start"] = {
403293,
407137,
},
["Summon Monster [DNT]"] = {
403294,
424697,
424703,
1240255,
},
["Restore Whelpling's Crest"] = {
403297,
},
["Ticket Redemption"] = {
403298,
},
["Entropic Magma"] = {
403311,
},
["Restore Drake's Shadowflame Crest"] = {
403313,
},
["Restore Wyrm's Shadowflame Crest"] = {
403315,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Earth Key"] = {
403317,
},
["Restore Aspect's Shadowflame Crest"] = {
403318,
},
["[DNT] 10.1 UG - Ch01 - C3 - A - Fire Key"] = {
403320,
},
["Chaotic Smoke"] = {
403321,
},
["Wings of Extinction"] = {
403326,
403655,
},
["[DNT] 10.1 UG - Ch01 - C3 - C - Grand Fire Portal Destroyed"] = {
403330,
},
["S1 - Step Completed - Kill Credit"] = {
403331,
},
["[DNT] 10.1 UG - Ch01 - C4 - A - Earth Pylon Destroyed"] = {
403334,
},
["[DNT] 10.1 UG - Ch01 - C4 - B - Fire Pylon Destroyed"] = {
403335,
},
["[DNT] 10.1 - Ch 01 - C5 - A - Start Boss Fight RP"] = {
403337,
},
["Aberrus Entrance RP Conversation Scene 2"] = {
403340,
},
["[DNT] Inside Northshire Abbey (for barrier vis)"] = {
403341,
},
["Play RTC: Sarkareth [DNT]"] = {
403342,
},
["[DNT] Snail Speed!"] = {
403346,
},
["Void Claws"] = {
403358,
403360,
403364,
403369,
408448,
411236,
411240,
411241,
411242,
456453,
},
["Neltharion's Call to Chaos"] = {
403366,
},
["Neltharion's Call to Dominance"] = {
403368,
},
["Dragon transform swirly, blue [DNT]"] = {
403370,
},
["[DNT] Update Phases and Despawn Clones"] = {
403375,
},
["Call to Dominance"] = {
403380,
408485,
},
["Neltharion's Call to Suffering"] = {
403385,
},
["Call to Suffering"] = {
403386,
408469,
},
["Bandages, Bandages, Bandages"] = {
403390,
},
["[DNT] Get Flower"] = {
403394,
},
["Ariok Clobber"] = {
403395,
},
["Scroll Collection"] = {
403400,
403407,
},
["Acidic!"] = {
403401,
403411,
411804,
},
["Basic!"] = {
403402,
403410,
411805,
},
["Scattered Teleport"] = {
403406,
},
["Aberrus Entrance RP Conversation Scene 3"] = {
403409,
},
["Super Awesome Power"] = {
403414,
},
["[DNT] All Terrain Snail Area Trigger"] = {
403420,
},
["Living Conduit"] = {
403432,
405447,
},
["Pirate Time [DNT]"] = {
403438,
},
["[DNT]Elimination Protocol"] = {
403440,
},
["Focus Barrier"] = {
403441,
},
["[DNT] Ping Snail"] = {
403444,
},
["[DNT] Quest Push - D1"] = {
403447,
},
["Experimental Sludge"] = {
403449,
403682,
},
["Gossip"] = {
403451,
},
["Catastrophic Eruption"] = {
403453,
408358,
408359,
411841,
},
["[DNT] Heritage Ceremony"] = {
403454,
403648,
},
["Escape Crystals"] = {
403455,
403457,
403458,
404194,
411793,
412522,
},
["Coalescing Void"] = {
403459,
403499,
403559,
409403,
},
["Lightforged Blessing"] = {
403460,
403479,
406468,
407467,
},
["[DNT] Snail Up"] = {
403461,
},
["[DNT] Ping Emberthal 1"] = {
403463,
},
["Primordial Pulverizing"] = {
403464,
},
["[DNT] Ping Emberthal 2"] = {
403465,
},
["[DNT] Ping Emberthal 3"] = {
403466,
},
["[DNT] Ping Emberthal 4"] = {
403468,
},
["Insight of Nasz'uro"] = {
403477,
403500,
403508,
405061,
405065,
411298,
},
["Honeypelt Master Sniffing"] = {
403482,
403485,
},
["Unstable Elementium"] = {
403483,
},
["Astral Formation"] = {
403484,
403490,
403493,
403496,
403497,
403510,
403527,
403623,
406974,
},
["Hraxian's Unbreakable Will"] = {
403491,
},
["Aura: Use Grinding Wheel [DNT]"] = {
403494,
},
["Judgment of Justice"] = {
403495,
408383,
},
["Cosmic Ascension"] = {
403505,
403507,
403741,
403766,
403769,
403771,
403800,
403807,
403820,
403822,
403825,
461904,
461910,
},
["Zealot's Fervor"] = {
403509,
403512,
},
["Scouring Eternity"] = {
403513,
403618,
403625,
403626,
404205,
405591,
406538,
},
["Zip Line Invisibility"] = {
403514,
},
["Astral Eruption"] = {
403515,
},
["Embrace of Nothingness"] = {
403517,
403520,
403522,
403524,
403525,
403526,
405340,
},
["Searing Slam"] = {
403536,
405819,
405821,
405822,
405854,
405902,
406162,
406164,
406186,
406273,
407642,
408684,
408691,
411377,
467223,
1213692,
1213696,
},
["Prismatic Punch Card"] = {
403541,
},
["Siphon [DNT]"] = {
403544,
406458,
},
["Elder Flame"] = {
403545,
408821,
},
["Dragonwrath, Tarecgosa's Rest"] = {
403552,
},
["Azure Repose"] = {
403553,
},
["Start Ritual"] = {
403555,
405072,
405146,
405198,
405199,
406429,
408144,
408157,
408379,
408962,
412311,
},
["Maintain Summon: Emberthal [DNT]"] = {
403557,
407448,
},
["Aura: Emberthal in Trigger [DNT]"] = {
403558,
},
["Flare Elementals"] = {
403565,
},
["Pyric Release"] = {
403566,
},
["Stasis Traps"] = {
403567,
403568,
403569,
},
["Hellfire Walls"] = {
403571,
403574,
403989,
},
["Full Lockdown"] = {
403576,
403577,
403580,
},
["[DNT] Return to Aberrus"] = {
403582,
},
["Spawn Tracking Test - Despawn Summons (ICR)"] = {
403590,
},
["Fiery Spit"] = {
403593,
},
["Costume"] = {
403597,
},
["Noble Suit"] = {
403599,
},
["Adventurer Costume"] = {
403609,
},
["Taking Glyphs"] = {
403610,
},
["Prepare Draconic Phial Cauldron"] = {
403613,
406000,
406001,
},
["Tinker Costume"] = {
403614,
},
["Summon Clockwork Azshara"] = {
403615,
403635,
},
["Construction Window: Draconic Phial Cauldron"] = {
403616,
},
["Soulsipper's Shadow Magic"] = {
403620,
403624,
},
["Vanguard Costume"] = {
403621,
},
["Survivalist Costume"] = {
403622,
},
["Reaper Costume"] = {
403627,
},
["Breath of Eons"] = {
403631,
403755,
403758,
409632,
409990,
442204,
},
["Plaguebearer Costume"] = {
403633,
},
["Soulsipper's Spirit Magic"] = {
403637,
},
["Soulsipper's Ferocity Magic"] = {
403638,
},
["[DNT] Kalecgos Casting"] = {
403639,
},
["Create Phial of Tepid Versatility Q1 (DNT)"] = {
403640,
},
["Create Phial of the Eye in the Storm Q1 (DNT)"] = {
403641,
},
["Create Phial of Still Air Q1 (DNT)"] = {
403642,
},
["Create Phial of Icy Preservation Q1 (DNT)"] = {
403643,
},
["Create Iced Phial of Corrupting Rage Q1 (DNT)"] = {
403645,
},
["Wounded Tauren [DNT]"] = {
403646,
},
["[DNT] Scenario Transition - Temp RTC"] = {
403647,
},
["Scenario Transition - 3 - Credit"] = {
403649,
},
["Create Phial of Charged Isolation Q1 (DNT)"] = {
403651,
},
["[DNT] Ceremony Flag Tracking Quest"] = {
403652,
},
["Language: Winterpelt"] = {
403660,
404600,
},
["Knowledge: Winterpelt"] = {
403661,
},
["[DNT] Cancel Heritage Ceremony"] = {
403663,
},
["Overpowering Stomp"] = {
403671,
405105,
410199,
},
["Create Phial of Static Empowerment Q1 (DNT)"] = {
403672,
},
["Create Phial of Glacial Fury Q1 (DNT)"] = {
403673,
},
["Matter Scrambler"] = {
403676,
403691,
404076,
},
["Cascading Shadow"] = {
403684,
403690,
403723,
403737,
},
["Light's Celerity"] = {
403698,
},
["Player Choice: Envoy Quests [DNT]"] = {
403700,
},
["Choose Dragonscale Expedition [DND]"] = {
403701,
},
["Choose Iskaara Tuskarr [DND]"] = {
403702,
},
["Choose Maruuk Centaur [DND]"] = {
403703,
},
["Choose Valdrakken Accord [DND]"] = {
403704,
},
["Sarkareth"] = {
403707,
408480,
410521,
410522,
410527,
412548,
412558,
},
["[DNT] Start Public or Private Conversation 1"] = {
403708,
},
["Hurtling Barrage"] = {
403709,
403710,
403722,
405022,
405422,
405425,
405482,
405483,
405485,
405486,
405497,
411997,
},
["The Scarlet Queen"] = {
403711,
403712,
},
["Introducing"] = {
403714,
},
["[DNT] My Conversation 1 was public!"] = {
403715,
},
["[DNT] CANCEL:  My Conversation 1 was public!"] = {
403716,
},
["Sabellian's Support"] = {
403717,
403719,
403720,
},
["[DNT] Start Public or Private Conversation 2"] = {
403721,
},
["Protection of the Ebon Flight"] = {
403726,
},
["Left Reap"] = {
403731,
405228,
},
["The Lady of Dreams"] = {
403732,
403733,
},
["Wrathion's Strength"] = {
403735,
403736,
403738,
},
["Igniting Roar"] = {
403740,
403747,
404975,
409853,
409854,
413546,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Destroyed"] = {
403742,
},
["KCtP: Brave 1 Saved [DNT]"] = {
403744,
},
["Improved Blade of Justice"] = {
403745,
},
["Fiery Meteor"] = {
403748,
404732,
407253,
},
["Destroy Earth Pylon"] = {
403750,
403764,
},
["Destroy Toy"] = {
403751,
},
["Carrying Earth Heart"] = {
403754,
},
["Destroy Toy Missile"] = {
403757,
},
["Destroy Fire Pylon"] = {
403759,
403763,
},
["KCtP: Brave 2 Saved [DNT]"] = {
403761,
},
["Carrying Fire Heart"] = {
403762,
},
["Void Blossom - Test FX Max A"] = {
403768,
},
["The Timeless One"] = {
403770,
403773,
},
["Umbral Smash"] = {
403772,
403774,
},
["Acidic Fumes"] = {
403776,
},
["Darkmoon Deck Dance - Passive Aura (DNT)"] = {
403777,
},
["Basic Fumes"] = {
403780,
},
["Ignited Plume"] = {
403786,
},
["Vicious Swipe"] = {
403790,
},
["Right Reap"] = {
403794,
405230,
},
["Step 1D - Ending Conversation"] = {
403797,
},
["Step 2C - Ending Conversation - Boss"] = {
403798,
},
["KCtP: Brave 3 Saved [DNT]"] = {
403799,
},
["Step 3A - Fire Key Conversation"] = {
403802,
},
["Step 3C - Fire Portalkeeper Slain Conversation"] = {
403803,
},
["[DNT] Mining Boss Spawn Spell"] = {
403804,
},
["[PH] Conflagration"] = {
403806,
405952,
405954,
},
["Step 3B - Earth Key Acquired Conversation"] = {
403809,
},
["Get Researching!"] = {
403811,
},
["Step 4 - First Pylon Destroyed Conversation"] = {
403812,
},
["Pack it Up!"] = {
403813,
},
["Step 4C - Barrier Down Conversation"] = {
403817,
},
["Blade of Vengeance"] = {
403826,
},
["Maddening Shadowstomp"] = {
403827,
},
["Step 5A - Boss Arena Entered Conversation"] = {
403829,
},
["Leeched Power"] = {
403838,
},
["[DNT] 10.1 UG - Ch01 - C4 - C1 - Pylons Destroyed"] = {
403849,
},
["[DNT] Fishing Boss Spawn Spell"] = {
403854,
},
["Blazing Pitch"] = {
403855,
403856,
403857,
},
["Kill Credit: Ch05 Q05 End [DNT]"] = {
403865,
},
["Reroll"] = {
403867,
1288210,
1300040,
},
["Easily Spooked"] = {
403878,
403880,
403881,
411983,
},
["[DNT] Call Climbers at all Locations"] = {
403882,
},
["Taivan to the Rescue"] = {
403886,
403887,
403888,
},
["[DNT] Lap Marker Kill Credit"] = {
403889,
},
["Toxic Diffusion"] = {
403890,
403893,
},
["More Problems!"] = {
403891,
403897,
403902,
404153,
},
["[DNT] Track Markers"] = {
403896,
},
["Sunder Reality"] = {
403903,
403908,
403964,
407936,
},
["Blacktalon Napalm"] = {
403906,
403907,
},
["(DNT) Play RTC"] = {
403909,
442339,
},
["Decaying Time"] = {
403910,
405672,
},
["[DNT] Enchanting Boss Spawn Spell"] = {
403911,
},
["Accelerating Time"] = {
403912,
405671,
},
["Absorbing Temporal Memories"] = {
403913,
},
["Mining Gold Vein"] = {
403914,
404003,
},
["[DNT] Arcane Missile Spawn"] = {
403915,
},
["Skip Scene (DNT)"] = {
403917,
},
["Impart Memory"] = {
403923,
},
["Titan Vault Personal Phase 1"] = {
403928,
},
["Blistering Cyclone"] = {
403940,
403947,
403948,
404317,
},
["Galvanic Focus"] = {
403941,
403943,
403950,
403959,
403974,
404004,
},
["Deep Focus"] = {
403949,
},
["[DNT] Leatherworking Boss Spawn Spell"] = {
403953,
},
["Hammer and Anvil"] = {
403955,
433717,
433718,
433722,
1271674,
},
["Powering Shield [DNT]"] = {
403957,
},
["Gold Digger"] = {
403958,
},
["Holding Earth Rune"] = {
403961,
403969,
403972,
403980,
},
["Alchemical Vial"] = {
403965,
403990,
404020,
},
["Irontide Wakeup"] = {
403966,
403967,
},
["Inquisitor's Ire"] = {
403975,
403976,
},
["Mind Fragment"] = {
403979,
403983,
403984,
403987,
403997,
},
["Galvanic Focus [DNT]"] = {
403981,
403985,
404024,
},
["[DNT] Summon Wrathion (Inside Aberrus)"] = {
403982,
},
["[DNT] Summon Sabellian (Inside Aberrus)"] = {
403986,
},
["[DNT] Wrathion"] = {
403991,
},
["[DNT] Sabellian"] = {
403994,
},
["Shield [DNT]"] = {
403995,
},
["Campfire Food"] = {
403996,
},
["Step 1C - Portal Destroy Clue Conversation"] = {
403998,
},
["Vat Break"] = {
403999,
404006,
404025,
404031,
404032,
409184,
413030,
413088,
413255,
413256,
},
["[DNT] Tailoring Boss Spawn Spell"] = {
404001,
},
["Step 1C - Portal Destroy Clue Conversation Cancel"] = {
404005,
},
["Lost In Space"] = {
404008,
},
["[DNT] Summon Scared Whelp"] = {
404009,
},
["(DNT) Start Conversation (Ignax)"] = {
404011,
1223257,
},
["Ruby Whelp Treat"] = {
404012,
},
["Check Artifacts [DNT]"] = {
404013,
},
["Summon Aberrations"] = {
404016,
},
["Black-Furred Bakar"] = {
404018,
},
["Tide Turner"] = {
404019,
404072,
},
["Holding Fire Rune"] = {
404026,
404028,
404029,
404030,
},
["Yellow Beam [DNT]"] = {
404034,
},
["Umbral Annihilation"] = {
404038,
404045,
404068,
405433,
405434,
405436,
},
["Green Beam [DNT]"] = {
404041,
},
["Start Niffen Cave Dive Tutorial [DNT]"] = {
404044,
},
["Blessed Hammers"] = {
404047,
404139,
404140,
410640,
},
["Kill Portalkeeper Cindra"] = {
404049,
},
["[DNT] Spear Throw Random Location"] = {
404050,
},
["Holding Fire Key"] = {
404052,
404053,
404054,
},
["(DNT) Bomb Countdown"] = {
404058,
},
["Holding Fire Portalkeeper's Shard"] = {
404061,
404339,
},
["Holding Earth Key"] = {
404064,
404065,
404066,
},
["Kill Portalkeeper Bouldani"] = {
404067,
},
["(DNT) Kill Credit - Djaradin Ballista Destroyed"] = {
404069,
},
["[DNT] Skinning Boss Spawn Spell"] = {
404071,
},
["[DNT] Drakonid Vat Spawn Slimes Ping"] = {
404073,
},
["Boon of Storm and Flame"] = {
404074,
},
["Ruptured Vat"] = {
404075,
404082,
},
["[DNT] Blacksmithing Boss Spawn Spell"] = {
404077,
},
["Boon of Frost and Earth"] = {
404078,
},
["Spawn Failed Experiment"] = {
404084,
404085,
},
["[DNT] End Scenario Transition - Kill Credit"] = {
404086,
},
["[DNT] Scenario Transition - Teleport"] = {
404087,
411845,
412587,
418541,
418542,
},
["Q05 - End Scenario RTC"] = {
404088,
407538,
411844,
412426,
412616,
},
["Thousandbite Piranha Collar"] = {
404089,
404113,
},
["Lunker Bits"] = {
404090,
404114,
},
["Skrog Liver Oil"] = {
404091,
404115,
},
["Norukk's \"All-Purpose\" Fish Powder"] = {
404092,
404116,
},
["Fermented Mackerel Paste"] = {
404093,
404117,
},
["Deepsquid Ink"] = {
404094,
404118,
},
["Island Crab Jerky"] = {
404095,
404119,
},
["Eye of Bass"] = {
404096,
404120,
},
["Seven Spices Bruffalon"] = {
404097,
404121,
},
["Dragonflame Argali"] = {
404098,
404122,
},
["Thrice-Charred Mammoth Ribs"] = {
404099,
404123,
},
["\"Volcano\" Duck"] = {
404100,
404124,
},
["Greenberry"] = {
404101,
404125,
},
["Fresh Dragon Fruit"] = {
404102,
404126,
},
["Juicy Bushfruit"] = {
404103,
404127,
},
["Dried Coldsnap Sagittate"] = {
404104,
404128,
},
["Exquisite Ohn'ahran Potato"] = {
404105,
404129,
},
["Flaky Pastry Dough"] = {
404106,
404130,
},
["Dark Thaldraszian Cocoa Powder"] = {
404107,
404131,
},
["Four-Cheese Blend"] = {
404108,
404132,
},
["Rations: Scorpid Surprise"] = {
404109,
404133,
},
["Rations: Undermine Clam Chowder"] = {
404110,
404134,
},
["Rations: Westfall Stew"] = {
404111,
404135,
},
["Rations: Dragonbreath Chili"] = {
404112,
404136,
},
["Chrono-faded"] = {
404141,
405478,
405696,
},
["Chronofade"] = {
404142,
404193,
405448,
},
["Spear Removed"] = {
404145,
},
["[DNT] Rescue Aura Stack - Remove Single"] = {
404146,
},
["[DNT] Rescue Aura Stack"] = {
404147,
404150,
404151,
404174,
404175,
},
["[DNT] Rescue Obstacle Removed - Triple"] = {
404148,
},
["[DNT] Rescue Aura Stack - Rescued"] = {
404149,
},
["[DNT] Rescue Aura Stack - Remove Double"] = {
404155,
},
["[DNT] Rescue Aura Stack - Remove Triple"] = {
404156,
},
["Empower Artifact"] = {
404158,
404254,
},
["Void Missile (DNT)"] = {
404160,
},
["Step 2 complete (DNT)"] = {
404162,
},
["[DNT] Remove Object"] = {
404165,
},
["Wagon Removed"] = {
404166,
405094,
},
["[DNT] Rescue Obstacle Removed - Double"] = {
404168,
},
["Void Vanish"] = {
404169,
},
["[DNT] Rescue Obstacle Removed - Single"] = {
404170,
},
["Wagon Removed - No Stack Removal"] = {
404177,
},
["Static Summoning"] = {
404178,
404186,
},
["10.1 - Ch01 - B1 - Abandon Spell"] = {
404179,
},
["10.1 - Ch01 - B1 - Abandon Spell, Resets"] = {
404180,
},
["Black Dragon Missile (DNT)"] = {
404181,
},
["[DNT] 10.1 UG - Ch01 - B1 - Rescued Centaur"] = {
404182,
},
["Ground Skimming"] = {
404183,
404184,
405280,
},
["Earth Beam [DNT]"] = {
404185,
409699,
},
["Lava Beam [DNT]"] = {
404187,
409701,
},
["Stoneskin Howl"] = {
404189,
},
["Defy Fate"] = {
404195,
404196,
404197,
404240,
404381,
},
["[DNT] Inscription Boss Spawn Spell"] = {
404198,
},
["B-b-bombs! In My Backpack?!"] = {
404201,
},
["[DNT] Herbalism Boss Spawn Spell"] = {
404202,
},
["Arcane Grapple"] = {
404204,
},
["Ionic Thrust"] = {
404209,
},
["[DNT] D2 - Neltharian Relic 03 Conversation"] = {
404212,
},
["Sorcerous Tempest"] = {
404216,
404266,
404619,
1241108,
1241113,
},
["Void Fracture"] = {
404218,
404246,
410642,
410648,
410650,
410698,
410700,
410701,
410703,
410704,
1296447,
1296455,
1296456,
},
["Arcane Gust"] = {
404220,
1241107,
},
["Commanding Judgment"] = {
404222,
},
["Neltharion Recording"] = {
404225,
404228,
404230,
},
["Pose (DNT)"] = {
404227,
},
["Cancel Pose (DNT)"] = {
404229,
},
["Shadowed Blades"] = {
404233,
},
["Elemental Start-up [DNT]"] = {
404234,
},
["[DNT] Crash Site"] = {
404236,
},
["Step 4 complete (DNT)"] = {
404242,
},
["Land's Blessing"] = {
404243,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Teleport"] = {
404244,
},
["[DNT] 10.1 Ch01 - D5 - ITN - Temp RTC"] = {
404245,
},
["Powering Shield 2 [DNT]"] = {
404247,
},
["[DNT] Engineering Boss Cosmetic Aura"] = {
404250,
},
["Pull Under"] = {
404256,
404257,
404258,
},
["Scorching Clutch"] = {
404259,
404267,
404279,
404282,
404284,
404298,
},
["Package Dropped"] = {
404261,
404262,
404263,
404264,
407259,
407260,
407261,
407262,
409024,
409409,
409481,
},
["[DNT] Engineering Boss Spawn Spell"] = {
404268,
},
["Cosmetic - Stun (no Head Swirl) Self"] = {
404281,
},
["Squishable [DNT]"] = {
404285,
404287,
},
["[DNT] Kill Credit - Tell Ebyssian What Happened"] = {
404286,
},
["Infinite Duress"] = {
404288,
407496,
},
["Wearing Goggles [DNT]"] = {
404289,
},
["E1 - Tell Ebyssian What Really Happened - Kill Credit"] = {
404290,
},
["[DNT] Alchemy Boss Spawn Spell"] = {
404291,
},
["Drowned Whispers"] = {
404293,
404294,
404297,
404305,
404393,
404394,
404395,
},
["Reach Inside"] = {
404295,
404466,
404649,
404662,
},
["Infinite Hand Technique"] = {
404296,
410239,
},
["Dissolving Slime"] = {
404299,
404664,
},
["Hackable"] = {
404302,
404304,
},
["Divine Arbiter"] = {
404306,
406975,
406983,
1306161,
1306162,
1306923,
1310461,
},
["[DNT] Cooking Boss Spawn Spell"] = {
404309,
},
["Removing Meat"] = {
404314,
},
["Temporal Essence"] = {
404315,
406523,
406528,
},
["[DNT] Jewelcrafting Boss Spawn Spell"] = {
404321,
},
["[DNT] Wall Crash"] = {
404323,
},
["Despawn Summons [DNT]"] = {
404324,
},
["S1 - Battle RP Starts, Companions Conversation"] = {
404325,
},
["Toss Earth Rune"] = {
404326,
},
["Toss Fire Rune"] = {
404327,
},
["Holding Earth Chunk"] = {
404328,
404329,
404330,
},
["Step 1D - Ending Conversation - Boss"] = {
404331,
},
["Step 2A - Pylon Clue Conversation"] = {
404332,
},
["Holding Fire Chunk"] = {
404333,
404334,
404335,
},
["(DNT) Explosion and Knockback"] = {
404336,
},
["(DNT) Explosion Trigger 01"] = {
404340,
},
["Holding Earth Portalkeeper's Shard"] = {
404341,
404342,
},
["Abandon RP Conversation [DNT]"] = {
404343,
405758,
},
["(DNT) Explosion 02, Kill Credit"] = {
404355,
},
["(DNT) Explosion Trigger 02"] = {
404356,
},
["Guided Prayer"] = {
404357,
},
["Grab the Gem"] = {
404359,
404699,
406939,
},
["Wiggle Closer"] = {
404360,
},
["Too Far"] = {
404361,
},
["Grab Gem"] = {
404362,
404397,
404700,
406938,
},
["Empty Hourglass"] = {
404369,
},
["Slime Spell U.I."] = {
404370,
404698,
},
["(DNT) Explosion 03, Kill Credit"] = {
404374,
},
["(DNT) Explosion 04, Kill Credit"] = {
404375,
},
["(DNT) Explosion 05, Kill Credit"] = {
404376,
},
["(DNT) Explosion Trigger 03"] = {
404378,
},
["(DNT) Explosion Trigger 04"] = {
404379,
},
["(DNT) Explosion Trigger 05"] = {
404380,
},
["Zaqali Aide"] = {
404382,
408567,
410207,
411767,
412818,
412820,
},
["Desolate Blossom"] = {
404384,
404403,
404405,
404417,
404422,
404425,
411030,
},
["(DNT) Cancel Aura - B-b-bombs! In My Backpack?!"] = {
404386,
},
["Costumer"] = {
404387,
},
["Bursting Hatch"] = {
404388,
},
["Hunters' Harpoon"] = {
404389,
},
["Free Kidnapped Niffen [DNT]"] = {
404391,
},
["Revenant's Blood"] = {
404407,
404424,
404783,
404784,
404789,
404793,
407488,
408132,
408133,
},
["S1 - Start/Player Load In Conversation"] = {
404410,
},
["Investigate Rubble [DNT]"] = {
404413,
},
["Random Spells"] = {
404421,
},
["[DNT] 10FX Earth Energy Sphere"] = {
404432,
},
["[DNT] 10.1 UG - Ch01 - C1 - C - Grand Earth Portal Down - Bouldani Ping"] = {
404434,
},
["Light of Justice"] = {
404436,
},
["[DNT] Teleport to Lower Platform"] = {
404438,
},
["Exit Slime"] = {
404441,
404447,
},
["[DNT] 10.1 UG - Ch01 - C2 - B - Grand Fire Portal Down - Cimbra Ping"] = {
404444,
},
["Scorching Heatwave"] = {
404445,
404448,
},
["Pillar Restoration"] = {
404446,
407747,
},
["Scent Disguise"] = {
404450,
404495,
},
["[DNT] Starter Pirate Gear"] = {
404455,
},
["Abyssal Breath"] = {
404456,
404458,
404474,
404499,
410243,
},
["Shrink into Vial [DNT]"] = {
404457,
404484,
},
["Base Weapon"] = {
404459,
},
["Cushion of Questions"] = {
404460,
404462,
},
["S1 - Discuss The Plan Conversation"] = {
404463,
},
["Flight Style: Skyriding"] = {
404464,
},
["Provoking Roar"] = {
404467,
423120,
},
["Flight Style: Steady"] = {
404468,
},
["Spiraling Squall"] = {
404470,
404473,
404477,
404479,
404481,
404483,
404487,
404488,
404490,
404491,
404492,
404493,
404494,
},
["Change Flight Style"] = {
404471,
},
["Hostile Field Research"] = {
404475,
},
["Spawn Ghosts [DNT]"] = {
404476,
404625,
},
["Step 1C - Grand Earth Portal Destroy Clue Conversation Cancel"] = {
404478,
},
["Earth Strike"] = {
404482,
},
["[DNT] Cancel Summon Water Elemental Aura"] = {
404485,
},
["[DNT] Move Wrathion to Endpoint"] = {
404489,
},
["Drop Crystal [DNT]"] = {
404497,
},
["Sapphire Runelock"] = {
404498,
},
["Drop Crystal Aura [DNT]"] = {
404500,
},
["Empty Recollection"] = {
404505,
404689,
},
["Null Glimmer"] = {
404507,
404691,
},
["Crystal Shower"] = {
404509,
},
["Removing Image"] = {
404510,
411047,
},
["Revoke Niffen Scent"] = {
404511,
},
["Highlord's Wrath"] = {
404512,
},
["Scorching Eclipse"] = {
404513,
404515,
404516,
404517,
},
["Primordial Stones"] = {
404518,
404861,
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
["Attack me"] = {
404519,
},
["Drop Rock  - Knockback  [DNT]"] = {
404524,
},
["Drop Rock [DNT]"] = {
404525,
},
["[DNT] Ground Shake"] = {
404527,
},
["Shadowflare"] = {
404528,
},
["[DNT] Carry basket"] = {
404531,
},
["[DNT] Tyr Silver Hand"] = {
404532,
},
["Eruptive Trap"] = {
404534,
404536,
404537,
404765,
404771,
},
["[DNT] Throw Crystal"] = {
404535,
},
["[DNT] Ping Rebel"] = {
404538,
},
["Resonant Waters"] = {
404539,
},
["Crusading Strikes"] = {
404542,
406833,
406834,
408385,
1226662,
1307499,
},
["Fragments of Time"] = {
404544,
404650,
405431,
},
["Elemental Overcharge"] = {
404546,
},
["[DNT] Overcharged Squirrel Explosion"] = {
404549,
},
["Hellsteel Fragments"] = {
404553,
404593,
404595,
},
["Snowballin'"] = {
404554,
},
["Tracking Quest to Send Mailer [DNT]"] = {
404556,
},
["Musical Runelock"] = {
404559,
407945,
},
["Shipwrecker"] = {
404562,
},
["Recipe Rat Escape Attempt (DNT)"] = {
404569,
404571,
404599,
407367,
407368,
407370,
},
["Questionable Jerky"] = {
404578,
},
["Create Jerky [DNT]"] = {
404580,
},
["Negotiate"] = {
404583,
},
["Barrier Backfire"] = {
404585,
404687,
410876,
},
["Storm Stomp"] = {
404586,
404601,
404624,
},
["[DNT] Snowball Animation Controller Aura"] = {
404590,
},
["Combine Recipe Scraps"] = {
404592,
407373,
},
["[DNT] Snowball Animation - Freeze"] = {
404596,
},
["[DNT] Snowball Animation - Rotate"] = {
404597,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT]"] = {
404598,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT]"] = {
404602,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT]"] = {
404608,
},
["[DNT] Specimen Tank Breakout Spawns"] = {
404609,
},
["Recipe Rat Gear"] = {
404614,
},
["Impenetrable Stone"] = {
404615,
404631,
},
["Weakened Vitality"] = {
404616,
},
["[DNT] Snowball - Critter Ride Vehicle"] = {
404618,
},
["Spawn Guard [DNT]"] = {
404623,
},
["Slicing Cyclone"] = {
404626,
404627,
404629,
404630,
},
["Wind Elemental"] = {
404628,
},
["Shadowflame Energize"] = {
404632,
406719,
},
["[DNT] Move Sabellian to Endpoint"] = {
404633,
},
["[DNT] Wrathion Jump"] = {
404635,
},
["Bursting Gale"] = {
404639,
},
["Loot Foil, Outdoor"] = {
404641,
},
["Siphon Elemental Power"] = {
404642,
404696,
},
["Gholna's Might"] = {
404645,
},
["Mach Punch"] = {
404648,
404659,
404665,
404678,
},
["Hard to Port"] = {
404653,
404654,
404675,
},
["[DNT] Cancel Pull Aura"] = {
404656,
},
["[DNT] Sabellian Jump"] = {
404668,
},
["Unroll Silver Foil"] = {
404670,
},
["Effervesta's Smoke Bomb"] = {
404671,
},
["Grab Swallow"] = {
404674,
},
["Vakan's Might"] = {
404676,
},
["Gangway"] = {
404677,
404679,
404685,
},
["Combine Slime"] = {
404680,
},
["[DNT] Ride Serpent Drake"] = {
404682,
},
["Quest Hand in [DNT]"] = {
404684,
},
["[DNT] Cheat to Phase 2"] = {
404686,
},
["[DNT] Kid hold sled"] = {
404693,
},
["(DNT) Start Conversation (To Dragon Nests)"] = {
404701,
},
["Rescind"] = {
404705,
404711,
},
["Call Voidtouched Pet"] = {
404706,
},
["[DNT] Void Cosmetics"] = {
404714,
},
["Ebyssian Cleanup - Wrathion [DNT]"] = {
404716,
},
["Call Ragetouched Pet"] = {
404717,
},
["[DNT] Rage Cosmetics"] = {
404718,
},
["[DNT] Squirrel Missile"] = {
404719,
},
["Ebyssian Cleanup - Sabellian [DNT]"] = {
404720,
},
["Summoned Flame"] = {
404723,
},
["Knockback + 1 sec stun Self  [DNT]"] = {
404725,
},
["Azure Strikes"] = {
404726,
},
["Dracthyr Bully Name Override [DNT]"] = {
404729,
},
["[DND] Forbidden Racing: Reach North Complete Credit"] = {
404730,
},
["[DND] Forbidden Racing: Reach 01 Complete Credit"] = {
404731,
},
["Sudden Updraft"] = {
404737,
405215,
406025,
407255,
407256,
},
["Briny Barrage"] = {
404738,
404739,
},
["Cataclysm Crushing"] = {
404740,
},
["OUCH!"] = {
404742,
},
["Aura of Fyrakk"] = {
404749,
},
["Instrument of Retribution"] = {
404752,
},
["Blasting Scream"] = {
404754,
},
["Living Flame Volley"] = {
404756,
},
["Shimmermaw Trigger [DNT]"] = {
404761,
},
["Destroy [DNT]"] = {
404763,
413132,
1213650,
1235837,
1235838,
1235839,
},
["Greedy Motivation"] = {
404764,
404802,
404804,
412656,
412657,
412658,
412660,
1242381,
1242382,
1242383,
1242384,
1242386,
},
["Fires of Wrathion"] = {
404766,
404767,
},
["10.1 - Ch01 - D3 - Abandon Spell"] = {
404768,
},
["Empty Strike"] = {
404769,
},
["Crash Course"] = {
404770,
404772,
404773,
404774,
404777,
404781,
404795,
},
["[DNT] Summon Flying Squirrel"] = {
404775,
},
["Executing Charge"] = {
404778,
404782,
404785,
405428,
},
["Reconstruction Protocol"] = {
404779,
404799,
},
["Crush Earth"] = {
404780,
404938,
404962,
},
["Fyrakk is Approaching"] = {
404790,
},
["[DNT] Cancel Release Snakes Button Aura"] = {
404791,
},
["Energy Volley"] = {
404807,
},
["[DNT] Invis Tyr"] = {
404810,
},
["[DNT] Ping Wrathion - Antechamber - First Hallway Conversation"] = {
404811,
},
["Terror Shanty"] = {
404815,
},
["[DNT]Grant Effervesta Found Kill Credit"] = {
404816,
},
["[DNT] Ping Wrathion - Antechamber - Second Hallway Conversation"] = {
404817,
},
["Flow Like Water"] = {
404818,
404824,
404826,
404914,
404915,
},
["[DNT] Ping Sabellian - Drained Djaradin Found Conversation"] = {
404822,
},
["[DNT]Trigger Queen to Walk"] = {
404823,
},
["Stagnant Freeze"] = {
404831,
},
["[DNT] Root Self Cancel (Sabellian)"] = {
404832,
},
["Fiery Annihilation"] = {
404833,
},
["Stinky Bright Potion"] = {
404840,
405832,
},
["Gather Evidence [DNT]"] = {
404842,
},
["[DNT] Ping Wrathion -  Upper Platform Entrance Staircase Conversation"] = {
404850,
},
["Wind Resistance"] = {
404853,
},
["Buffetting Winds"] = {
404855,
},
["Damage Increases Speed Aura"] = {
404856,
},
["[DNT] Ping Wrathion - Lower Platform Staircase Conversation"] = {
404857,
},
["[DNT] Wind Resistance"] = {
404858,
},
["Spore Tender"] = {
404859,
405727,
405728,
405729,
405734,
},
["Belligerent Dracthyr Ping [DNT]"] = {
404860,
},
["Bootstorm Booterang"] = {
404862,
404888,
404893,
404895,
},
["[DNT] Updraft Trigger"] = {
404887,
},
["Swirling Flame"] = {
404896,
404897,
404910,
},
["Fate Mirror"] = {
404908,
412774,
413786,
},
["[DNT] Paint Pool"] = {
404918,
},
["Geyser Salvo"] = {
404919,
404924,
404928,
404934,
},
["Captain's Duty"] = {
404922,
},
["Captain's Duty [DNT]"] = {
404926,
},
["Captain's Lament [DNT]"] = {
404927,
},
["Ebon Wings"] = {
404930,
},
["Captain's Rage"] = {
404932,
},
["Surge Upward"] = {
404933,
},
["Amethyst Runelock"] = {
404937,
},
["[DNT]Conduit Stalker Visual Aura"] = {
404944,
},
["Additional Talent Choice"] = {
404946,
},
["Devastating Rend"] = {
404947,
404951,
404978,
404979,
404980,
404981,
404982,
},
["Lava Plane"] = {
404950,
},
["Summon Lead Researcher Sytorian"] = {
404952,
},
["[DNT] Ping Wrathion - Talonstalker Kavia Conversation"] = {
404953,
},
["[DNT] Root Self Cancel (Wrathion)"] = {
404956,
},
["[DNT] Ping Kavia - Talonstalker Kavia Conversation"] = {
404963,
},
["Cancel Quaking On All Players"] = {
404964,
},
["[DNT] Salute Cancel (Talonstalker Kavia)"] = {
404965,
},
["[DNT] Throw Rock Vehicle"] = {
404968,
},
["Throw Infuser Shard"] = {
404970,
},
["[DNT] Infuser Shard Impact"] = {
404971,
},
["Burst [DNT]"] = {
404974,
},
["[DNT] Cancel Rock Vehicle Aura"] = {
404976,
},
["Zapthrottle Cooldown"] = {
404984,
},
["Activate Totem"] = {
404989,
404991,
404992,
404993,
},
["Captain's Demise [DNT]"] = {
404994,
404997,
404999,
},
["Step 2A1 - Destroy Fire Portal Clue Conversation"] = {
405000,
},
["Step 2B - Grand Fire Portal Destroy Clue Conversation"] = {
405002,
},
["Slime Sucker 2000"] = {
405006,
405032,
405038,
405054,
405104,
405190,
405200,
405217,
},
["Summon Voraxian"] = {
405007,
},
["Pull Kite"] = {
405015,
},
["Umbral Detonation"] = {
405016,
405036,
405082,
},
["[DNT] Pull Kite Beam"] = {
405017,
},
["Order's Wrath"] = {
405020,
},
["[DNT] Shaman Elemental Totem Vis"] = {
405021,
},
["Channel: Shadowlava [DNT]"] = {
405028,
},
["[DNT] Kite Explode"] = {
405035,
},
["[DNT] Kite Missile - 001"] = {
405039,
},
["Blazing Ascent"] = {
405040,
405041,
},
["Unstable Essence"] = {
405042,
405063,
405074,
405077,
407327,
407452,
407499,
408462,
408486,
408559,
412045,
413550,
1232577,
1232578,
1292506,
},
["Lob Shadowflame"] = {
405043,
405048,
},
["[DNT] Kite Missile - 002"] = {
405045,
},
["[DNT] Kite Missile - 003"] = {
405046,
},
["[DNT] Kite Missile - 004"] = {
405047,
},
["[DNT] Summon Wood Piece"] = {
405051,
},
["Aberrus Entrance RP Conversation Scene 5"] = {
405052,
},
["Test Spell - DJT"] = {
405053,
},
["Aberrus Entrance RP Conversation Scene 6"] = {
405060,
},
["Darkened Elemental Core"] = {
405064,
},
["Buzzing Orb Core"] = {
405066,
405211,
},
["Overflowing Power"] = {
405069,
405189,
405191,
1223650,
1223651,
1223663,
1225204,
1232112,
1232473,
1251892,
1252936,
},
["Area Trigger: Player Placement [DNT]"] = {
405071,
},
["Shadowflame Wreathe"] = {
405076,
405764,
405765,
405766,
406753,
406764,
406770,
},
["Rotting Hat"] = {
405081,
},
["Lingering Umbra"] = {
405083,
405084,
},
["Smoldering Rage"] = {
405091,
406144,
406165,
411738,
411739,
},
["Restorative Water"] = {
405097,
},
["[DNT] Play Scene - Raid Finale"] = {
405106,
412925,
},
["Summoner's Luck"] = {
405107,
405149,
405150,
405151,
405152,
405153,
405154,
405155,
405156,
405157,
405158,
405159,
405160,
405161,
405170,
405172,
405173,
405174,
405175,
405176,
405178,
405179,
405180,
405181,
405182,
405183,
},
["Cauterizing Shield"] = {
405109,
},
["Crustaceous Hex"] = {
405115,
405122,
405137,
405143,
405283,
406675,
},
["Frost Blink"] = {
405117,
},
["[DNT] Raid Finale Rewatch Complete"] = {
405119,
},
["Metamorphic Serevite Deposit"] = {
405120,
},
["Metamorphic Draconium Deposit"] = {
405121,
},
["Lambent Hochenblume"] = {
405123,
},
["Lambent Bubble Poppy"] = {
405124,
},
["Lambent Saxifrage"] = {
405126,
},
["Lambent Writhebark"] = {
405127,
},
["Overload Metamorphic Deposit"] = {
405131,
405140,
},
["Overload Lambent Herb"] = {
405134,
},
["Wardog Senses"] = {
405136,
},
["Generic Aura"] = {
405139,
423908,
423909,
424991,
426791,
426792,
426794,
1226686,
1226687,
1226688,
1227008,
1227015,
1279370,
},
["[DNT] Critter Ping"] = {
405144,
},
["[DNT] Summon Chilled Squirrel"] = {
405145,
},
["Test Spell 1 [DNT]"] = {
405162,
415420,
1223653,
1231365,
},
["[DNT] Ping Sabellian - Djaradin Killed"] = {
405164,
},
["Pocket Elemental Core"] = {
405165,
},
["Fatal Fixation"] = {
405166,
},
["Darkened Elemental Core Explosion"] = {
405167,
},
["[DNT] Ping Wrathion - Before Final Room Conversation"] = {
405177,
},
["[DNT] Cosmetic State Dead"] = {
405186,
449719,
},
["[DNT] Play Scene - The Choosing"] = {
405188,
},
["[DNT] Portal Effect: Seat of the Aspects"] = {
405192,
},
["Portal: Seat of the Aspects"] = {
405193,
},
["[DNT] Unstable Eruption"] = {
405195,
},
["[DNT] Credit: Portal taken to the Seat of the Aspects"] = {
405196,
},
["Buzzing Intensifies"] = {
405197,
},
["Orb Activated"] = {
405201,
405202,
},
["Stuffed Bear"] = {
405203,
405204,
},
["Square Holders"] = {
405205,
},
["Splinter Shock"] = {
405207,
405213,
405214,
},
["[DNT] Mouse on Head"] = {
405208,
},
["[DNT] Intruders Become Aggressive (BRS)"] = {
405224,
},
["Sporeadic Adaptability"] = {
405226,
405232,
406793,
406795,
},
["[DNT]Banish Nevroll"] = {
405234,
},
["Sytorian Death [DNT]"] = {
405239,
},
["Teleport to Reorient Player [DNT]"] = {
405254,
},
["Orb Visibility [DNT]"] = {
405258,
},
["Voraxian and Veritistrasz [DNT]"] = {
405259,
},
["Ancient Waygate: The Forbidden Reach"] = {
405260,
},
["Dragonscale's Favor"] = {
405261,
},
["Cancel Envoy Rep Buffs [DND]"] = {
405262,
},
["Iskaara's Favor"] = {
405263,
},
["Maruukai's Favor"] = {
405264,
},
["Valdrakken's Favor"] = {
405265,
},
["Kill Credit: Shadowflame Spark [DNT]"] = {
405270,
},
["Disgusting Vat Fishing"] = {
405274,
},
["Vat Fishing"] = {
405275,
},
["Arcane Splicer"] = {
405281,
405306,
405315,
405341,
},
["Release Whispers"] = {
405282,
},
["Snip, Snip!"] = {
405288,
},
["Dummy Channel Aura [DNT]"] = {
405294,
},
["Crabby Totem Spawn [DNT]"] = {
405297,
405298,
405299,
},
["Summon Disgusting Vat"] = {
405301,
},
["Patroclosa Dutiful Ping [DNT]"] = {
405302,
},
["s"] = {
405304,
},
["Erima Joins Conversation"] = {
405308,
},
["Phase: Not in Combat [DNT]"] = {
405309,
1218437,
},
["Totem Empowerment"] = {
405313,
},
["Squishable Aura [DNT]"] = {
405318,
},
["Ping Passengers 1 and 2"] = {
405323,
},
["Dark Virtuosity"] = {
405327,
},
["Casting Coins"] = {
405328,
},
["Kindled Malice"] = {
405330,
},
["Sea's Protection"] = {
405331,
},
["Quaking Roar"] = {
405332,
405336,
405349,
},
["Strengthen Primordial Stone"] = {
405335,
},
["Hold Shield [DNT]"] = {
405338,
},
["Tauren Name Change [DNT]"] = {
405339,
},
["Aggressive Rockviper"] = {
405342,
405344,
},
["Centaur Name Change [DNT]"] = {
405343,
},
["Azuregos's Staff"] = {
405346,
},
["Emerald Infusion"] = {
405351,
405352,
},
["Drop Shield [DNT]"] = {
405354,
},
["Black Dragonflight's Vestments"] = {
405356,
},
["Scout Ping [DNT]"] = {
405357,
},
["Fly High!"] = {
405358,
},
["Lanceable [DNT]"] = {
405369,
405370,
1218595,
1218596,
1264504,
1264507,
},
["Arcane Appearance (DNT)"] = {
405373,
},
["Flag Quests and Skip Campaign"] = {
405374,
},
["[DNT] Ground Shadow Aura"] = {
405376,
},
["Lowering Chain"] = {
405377,
405379,
405380,
405384,
405386,
405387,
405399,
405400,
405401,
405402,
405403,
405404,
},
["Teleport to Forbidden Reach"] = {
405381,
},
["Patroclosa Guilty Ping [DNT]"] = {
405382,
},
["Shadowflame Contamination"] = {
405394,
406779,
406780,
},
["Insatiable Rage"] = {
405407,
438041,
},
["Green Glow"] = {
405408,
},
["[DNT] Mushroom Visual"] = {
405411,
414597,
},
["Water Spout Totem"] = {
405417,
405647,
406756,
406759,
},
["Jet Spray"] = {
405419,
},
["Crimson Infusion"] = {
405420,
405421,
},
["Siphon Elements"] = {
405424,
},
["Chapter Skip Prompt (DNT)"] = {
405429,
405585,
},
["Gloom Conflagration"] = {
405437,
405458,
405630,
407293,
},
["Tactical Destruction"] = {
405438,
405439,
406202,
406205,
406206,
406207,
406354,
406356,
406361,
406457,
406512,
406678,
413378,
},
["Portal Teleport"] = {
405442,
405443,
405445,
406803,
406808,
406810,
407306,
407307,
407308,
},
["Temporal Infusion"] = {
405444,
405446,
},
["Prismatic Infusion"] = {
405449,
405451,
},
["Primordial Infusion"] = {
405452,
405453,
},
["Stone Infusion"] = {
405454,
405455,
},
["Dragonfire Traps"] = {
405459,
405462,
405466,
405731,
405736,
406539,
406704,
406709,
409480,
411188,
417223,
417225,
417229,
},
["Spit Up"] = {
405460,
},
["Jump 4"] = {
405465,
},
["Catching Air"] = {
405467,
},
["Locked into Battle"] = {
405468,
},
["Rockworm Hatchling"] = {
405469,
},
["Rockworm Hatchling: Target Selector [DNT]"] = {
405472,
},
["Gauntlet Checker [DNT]"] = {
405475,
},
["Acid Spit: Target Selector [DNT]"] = {
405476,
},
["Ruby Light"] = {
405477,
},
["[DNT] Ambergrease Visual"] = {
405479,
},
["Aid of the Green Dragonflight"] = {
405480,
405481,
405489,
405495,
},
["Surrendering to Corruption"] = {
405484,
406562,
},
["Ruby Dragonflight"] = {
405487,
},
["[DNT]Deactivate All Dragonfire Traps"] = {
405488,
},
["Volatile Spew"] = {
405492,
405586,
405599,
405600,
405601,
410019,
413068,
},
["[DNT] Disintegrate"] = {
405494,
},
["Obsidian Light"] = {
405496,
},
["Black Dragonflight"] = {
405498,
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
["Choosing Rosy"] = {
405506,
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
["Choosing Slimes"] = {
405523,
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
["Choosing Gregg"] = {
405529,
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
405544,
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
411097,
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
410191,
410694,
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
["Summon Rosy"] = {
405583,
405584,
},
["Summon Gregg"] = {
405587,
405588,
},
["Salvage Parts"] = {
405592,
408136,
},
["Verdant Light"] = {
405594,
},
["Magma Overflow"] = {
405595,
405596,
405675,
405676,
405678,
405679,
405689,
405690,
405691,
},
["Green Dragonflight"] = {
405598,
},
["Azure Light"] = {
405604,
},
["[DNT] Start Taxi Path"] = {
405605,
},
["Azure Dragonflight"] = {
405606,
},
["Judge, Jury and Executioner"] = {
405607,
406157,
453433,
1253174,
1253175,
},
["Minor Emerald Resonance"] = {
405608,
},
["Bronze Light"] = {
405609,
},
["Bronze Dragonflight"] = {
405610,
},
["Minor Azure Resonance"] = {
405611,
},
["Minor Bronze Resonance"] = {
405612,
},
["Minor Ruby Resonance"] = {
405613,
},
["Coin Target"] = {
405614,
},
["Minor Obsidian Resonance"] = {
405615,
},
["Ignara's Fury"] = {
405618,
406585,
},
["Black Dragonflight Cover [DNT]"] = {
405624,
},
["Sky Screamer"] = {
405625,
},
["Egg Basket"] = {
405628,
},
["Deploy Sky Screamer"] = {
405629,
},
["Storming Rage"] = {
405632,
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
["Gloom Combustion"] = {
405640,
},
["Blistering Twilight"] = {
405641,
405642,
405643,
},
["Engulfing Heat"] = {
405644,
405645,
},
["Illusory Adornment: Spores"] = {
405650,
405658,
},
["Ash"] = {
405654,
405655,
},
["Unleashed Darkness"] = {
405661,
},
["Flag Quests and Skip Campaign - A Creche Divided"] = {
405662,
},
["Teleport to Forbidden Reach (Morqut Village)"] = {
405664,
},
["ICR - Fire Channeling"] = {
405666,
},
["Create Test Ring Test"] = {
405667,
},
["Immutable Hatred"] = {
405670,
405681,
405685,
},
["Command: Eruption"] = {
405693,
405694,
},
["Tendril"] = {
405697,
405701,
405767,
405831,
407737,
407742,
407743,
1290883,
1290885,
1290888,
1290889,
},
["Check for Players - 100 Yards - Checks Channel"] = {
405700,
},
["Swirling Shadowflame"] = {
405702,
405704,
405709,
},
["Object Nearby"] = {
405703,
405725,
},
["[DNT] Kill Credit: Nest Pieces"] = {
405706,
405710,
405711,
405712,
405713,
},
["Gift from To'no"] = {
405714,
},
["Holding Douserpowder"] = {
405715,
},
["Throw Douserpowder"] = {
405716,
},
["Jar of Gravel"] = {
405718,
},
["Niffen Stink Bomb"] = {
405719,
405724,
405749,
405762,
},
["Caught on Fire!"] = {
405720,
},
["Break Primordial Stone"] = {
405721,
405774,
405777,
405906,
408818,
},
["Armadillo Riding Basics"] = {
405722,
},
["Boost Forward"] = {
405723,
408096,
408661,
},
["Rev Engines"] = {
405726,
},
["Offer Silver Hakkari Bijous"] = {
405730,
},
["Offer Gold Hakkari Bijous"] = {
405732,
},
["Offer Bronze Hakkari Bijous"] = {
405733,
},
["Cannon Spawns [DNT]"] = {
405735,
405740,
405741,
405742,
405743,
405744,
405745,
},
["Reversing Petrification"] = {
405737,
},
["Offer Purple Hakkari Bijous"] = {
405738,
},
["Offer Orange Hakkari Bijous"] = {
405739,
},
["Enchanting Egg"] = {
405747,
},
["Hatching Egg"] = {
405750,
},
["[DNT] Alexstrasza Advice Script"] = {
405753,
},
["Rolling Boost"] = {
405754,
},
["Impulsive Leap"] = {
405755,
407755,
},
["Inmost Light"] = {
405757,
},
["Banana Broadside"] = {
405760,
405769,
405770,
406480,
406564,
406565,
406569,
406571,
406572,
406576,
406577,
406578,
406579,
406580,
406582,
406611,
406612,
406613,
406614,
406615,
406616,
406617,
406618,
406620,
406621,
406622,
406623,
406624,
406625,
406626,
406627,
406628,
406629,
406630,
406631,
406632,
406633,
},
["Titan Keeper's Righteousness"] = {
405761,
},
["[DNT] Enable Dark Whispers"] = {
405771,
},
["[DNT] Enable Twisted Earth"] = {
405772,
},
["[DNT] Enable Calamitous Strike"] = {
405773,
},
["[DNT] Enable Sweeping Shadows"] = {
405775,
},
["[DNT] Enable Touch of Corruption"] = {
405776,
},
["[DNT] Enable Sunder Reality"] = {
405779,
},
["[DNT] Enable Quaking Fissure"] = {
405781,
},
["Carrying Body [DNT]"] = {
405782,
},
["Rapidly Aging"] = {
405783,
},
["Throw Off!"] = {
405784,
},
["[DNT] Enable Umbral Annihilation"] = {
405785,
},
["4 Fires"] = {
405786,
},
["3 Fires"] = {
405787,
},
["2 Fires"] = {
405788,
},
["Stinky!"] = {
405789,
},
["Blue Dragonflight Cover [DNT]"] = {
405792,
},
["1 Fire"] = {
405793,
},
["Bronze Dragonflight Cover [DNT]"] = {
405794,
},
["Waking Mammoth"] = {
405795,
},
["Green Dragonflight Cover [DNT]"] = {
405796,
},
["Summon Boarders [DNT]"] = {
405797,
},
["Chest Cover [DNT]"] = {
405800,
},
["Spore Keeper's Baton"] = {
405803,
},
["Pluck Out Primordial Stone"] = {
405805,
406002,
},
["Kaboom! (DNT)"] = {
405806,
},
["Shaohao's Lesson - Anger"] = {
405807,
},
["Shaohao's Lesson - Doubt"] = {
405808,
},
["Shaohao's Lesson - Fear"] = {
405809,
},
["Shaohao's Lesson - Despair"] = {
405810,
},
["[DNT] Disperse Shadowflame"] = {
405811,
405895,
},
["Animate Golems"] = {
405812,
405816,
405877,
405878,
408194,
},
["Sayge's Dark Fortune"] = {
405815,
},
["[DNT] Ring Visual"] = {
405818,
},
["Charged Slash"] = {
405824,
1236348,
},
["Conduit Flare"] = {
405828,
},
["[DNT] Whelp - Bronze"] = {
405836,
},
["[DNT] Whelp - Blue"] = {
405837,
},
["[DNT] Whelp - Green"] = {
405838,
},
["[DNT] Whelp - Red"] = {
405839,
},
["[DNT] Totem Despawn"] = {
405841,
413722,
},
["Summon Jar of Gravel"] = {
405842,
411946,
411968,
411970,
411971,
},
["Summon Jar"] = {
405843,
},
["[DNT] Whelp Daycare - Whelp Racing - Bronze - Launch (OJF)"] = {
405844,
},
["[DNT] Whelp Daycare - Whelp Racing - Blue - Launch (OJF)"] = {
405845,
},
["[DNT] Whelp Daycare - Whelp Racing - Green - Launch (OJF)"] = {
405846,
},
["Transmute: Dracothyst"] = {
405847,
},
["[DNT] Whelp Daycare - Whelp Racing - Red - Launch (OJF)"] = {
405848,
},
["Gain First Foil"] = {
405852,
},
["Gift Token"] = {
405853,
},
["[DNT] Has Thrown Jar of Gravel Recently"] = {
405855,
},
["Give Compliments"] = {
405857,
},
["Taming the Elderwing [DNT]"] = {
405858,
},
["Give Need to Self + Emote [DNT]"] = {
405859,
406107,
},
["Egg Basket WD"] = {
405864,
},
["Egg Basket VD"] = {
405865,
},
["Egg Basket PD"] = {
405866,
},
["Dump Water"] = {
405872,
},
["[DNT] Periodic Summon"] = {
405875,
},
["Cauldron of Extracted Putrescence"] = {
405879,
405892,
},
["Jump Aura [DNT]"] = {
405880,
405881,
},
["Leave Match"] = {
405882,
},
["Activate Dragonfire Trap"] = {
405883,
405884,
405886,
405891,
405912,
405919,
406130,
411125,
},
["[DNT] Fire Spot"] = {
405885,
},
["Tide Whirl"] = {
405893,
456320,
},
["Writhing Flames"] = {
405894,
},
["Rolling Out End Callout (DNT)"] = {
405897,
},
["Summon Agrul"] = {
405898,
405899,
407152,
407153,
408819,
408820,
},
["Launch!"] = {
405900,
405942,
405945,
436017,
436018,
436020,
436080,
440715,
440745,
440746,
},
["Persii"] = {
405901,
},
["[DNT] Summon Area Denial"] = {
405903,
},
["[DNT] Periodic Summon Area Denial"] = {
405904,
},
["Sticky Gunk"] = {
405905,
},
["Windsight"] = {
405907,
},
["Rooted (DNT)"] = {
405910,
},
["Withering Vulnerability"] = {
405914,
413597,
},
["Create Phial of Elemental Chaos Q1 (DNT)"] = {
405916,
},
["Ghastly Barrage"] = {
405917,
405921,
405922,
},
["Fiery Implosion"] = {
405918,
},
["Chrono Pocket"] = {
405924,
405927,
},
["[DNT]Golem Dissolve In"] = {
405928,
},
["Calcifying"] = {
405930,
},
["[DNT] Smelly Location Visual"] = {
405932,
},
["Create Sheridon Hastle Effects  [DNT]"] = {
405935,
},
["Socrethar's Guile"] = {
405936,
},
["Titan Training Matrix V"] = {
405937,
},
["Collapsed Shadows"] = {
405939,
},
["Seething Descent"] = {
405940,
405961,
406059,
},
["Temporal Shear"] = {
405944,
406408,
},
["Chrono Backlash"] = {
405946,
},
["Screaming Descent"] = {
405948,
},
["Disrupt Wards"] = {
405949,
},
["Sargerei Technique"] = {
405955,
},
["Deactivate Dragonfire Trap"] = {
405956,
},
["Flame Trail [DNT]"] = {
405958,
},
["[DNT] Bronk ride cart"] = {
405959,
},
["Ancestral Foresight"] = {
405960,
},
["Dirtbreath"] = {
405962,
},
["[DNT] Rare Announce"] = {
405964,
405973,
405975,
405978,
405979,
405980,
405981,
405982,
405983,
405984,
405985,
405986,
405987,
405988,
405989,
405990,
},
["Eon Fragments"] = {
405965,
405968,
405970,
406179,
},
["Abandon (DNT)"] = {
405966,
406117,
406181,
408456,
409336,
409407,
457960,
1290778,
},
["Winged Jump"] = {
405967,
},
["Scale Block"] = {
405969,
},
["Spar with Amythora"] = {
405972,
},
["Paw-Made Winterpelt Reagent Bag"] = {
405974,
},
["Debris Toss"] = {
405976,
},
["[DNT] Unearthed Smelly Visual"] = {
405977,
406037,
406039,
406040,
406048,
407626,
},
["[DNT] Carrying Sack"] = {
405991,
465013,
},
["Create Charged Phial of Alacrity Q1 (DNT)"] = {
406003,
},
["Create Phial of Tepid Versatility Q2 (DNT)"] = {
406004,
},
["Create Phial of the Eye in the Storm Q2 (DNT)"] = {
406005,
},
["Create Phial of Still Air Q2 (DNT)"] = {
406006,
},
["Create Phial of Icy Preservation Q2 (DNT)"] = {
406007,
},
["Create Iced Phial of Corrupting Rage Q2 (DNT)"] = {
406008,
},
["Create Phial of Charged Isolation Q2 (DNT)"] = {
406009,
},
["Create Phial of Static Empowerment Q2 (DNT)"] = {
406010,
},
["Create Phial of Glacial Fury Q2 (DNT)"] = {
406011,
},
["Create Phial of Elemental Chaos Q2 (DNT)"] = {
406012,
},
["Create Charged Phial of Alacrity Q2 (DNT)"] = {
406013,
},
["Create Phial of Tepid Versatility Q3 (DNT)"] = {
406014,
},
["Create Phial of the Eye in the Storm Q3 (DNT)"] = {
406015,
},
["Create Phial of Still Air Q3 (DNT)"] = {
406016,
},
["Create Phial of Icy Preservation Q3 (DNT)"] = {
406017,
},
["Create Iced Phial of Corrupting Rage Q3 (DNT)"] = {
406018,
},
["Create Phial of Charged Isolation Q3 (DNT)"] = {
406019,
},
["Create Phial of Static Empowerment Q3 (DNT)"] = {
406020,
},
["Create Phial of Glacial Fury Q3 (DNT)"] = {
406021,
},
["Create Phial of Elemental Chaos Q3 (DNT)"] = {
406022,
},
["Create Charged Phial of Alacrity Q3 (DNT)"] = {
406023,
},
["Air Rune [DNT]"] = {
406028,
},
["Rune Lock Aura Ping [DNT]"] = {
406029,
},
["Rune Lock Aura Clear All [DNT]"] = {
406030,
406063,
},
["Boulder Fall"] = {
406031,
406035,
406667,
406683,
},
["Primordial Jeweler's Kit"] = {
406032,
},
["[DNT] Shell"] = {
406033,
},
["Primordial Anvil"] = {
406034,
},
["Boulder Shatter"] = {
406036,
406038,
},
["Nourishing Sands"] = {
406041,
406043,
406054,
},
["[DNT] Activate"] = {
406042,
},
["[DNT] Trigger VFX"] = {
406044,
406060,
},
["Earth Rune [DNT]"] = {
406045,
},
["Fire Rune [DNT]"] = {
406046,
},
["Water Rune [DNT]"] = {
406047,
},
["Attacking Rock Worm"] = {
406049,
},
["[DNT] Fire Storm Boss Cosmetic Idle"] = {
406050,
},
["[DNT] Wind Gust"] = {
406051,
},
["[DNT] Smelly Location Agrul Ping"] = {
406052,
},
["Summon Smelly Object"] = {
406053,
},
["Wounded [DNT]"] = {
406056,
410173,
},
["[DNT] Totem Summon"] = {
406070,
},
["[DNT] Summon Weekly (ZCS)"] = {
406071,
},
["[DNT] Summon Bogg (ZCS)"] = {
406072,
},
["Knock Up"] = {
406073,
406074,
},
["Dig Complete - ALL [DNT]"] = {
406075,
},
["Found In Space"] = {
406076,
1288240,
},
["Obsidian Battle Horn"] = {
406077,
},
["Sky Screamer Basics"] = {
406079,
},
["Rapid Ascension"] = {
406080,
},
["Hold Position"] = {
406081,
},
["Deploy Glider Wings"] = {
406082,
},
["[DNT] Launch Quest: Heritage Armors"] = {
406085,
},
["Calm the Wolf"] = {
406087,
406088,
406090,
406096,
413257,
},
["Air Marker [DNT]"] = {
406089,
},
["Earth Marker [DNT]"] = {
406091,
},
["Fire Marker [DNT]"] = {
406092,
},
["Water Marker [DNT]"] = {
406093,
},
["Empower Quill"] = {
406094,
},
["Rune Lock Aura Set Up [DNT]"] = {
406097,
},
["[DNT] Consume Buff"] = {
406099,
},
["Temporal Backlash"] = {
406100,
429363,
},
["Agrul Move to Location Ping"] = {
406103,
},
["Dig Here!"] = {
406104,
},
["Helpful Drogbar"] = {
406105,
},
["Draconic Phial Cauldron"] = {
406106,
},
["Enchanted Whelpling's Shadowflame Crest"] = {
406108,
},
["Azuregos Arrives (DNT)"] = {
406115,
},
["[DNT] Tracking Quest: Human Heritage"] = {
406118,
},
["[DNT] Tracking Quest: Orc Heritage"] = {
406119,
},
["Might of the Titans"] = {
406120,
},
["[DNT] Tracking Quest: Goblin Heritage"] = {
406121,
},
["[DNT] Tracking Quest: Worgen Heritage"] = {
406122,
},
["[DNT] Tracking Quest: Tauren Heritage"] = {
406123,
},
["[DNT] Tracking Quest: Gnome Heritage"] = {
406126,
},
["[DNT] Tracking Quest: Blood Elf Heritage"] = {
406127,
},
["[DNT] Tracking Quest: Dwarf Heritage"] = {
406128,
},
["Horrific Illiusion"] = {
406133,
},
["[DNT] Loot Specialist Spawn Visual"] = {
406134,
},
["Channel Fire"] = {
406138,
},
["Chi Cocoon"] = {
406139,
406220,
432772,
451299,
1260681,
},
["Stolen Loot!"] = {
406142,
473536,
},
["Inspecting Loot"] = {
406143,
473535,
},
["Shadowlava Blast"] = {
406145,
406332,
406333,
456711,
},
["KC: Papers 1 [DNT]"] = {
406148,
},
["KC: Papers 2 [DNT]"] = {
406149,
},
["KC: Papers 3 [DNT]"] = {
406150,
},
["Doom Flames"] = {
406151,
406152,
406153,
406322,
406851,
408857,
},
["Heart of the Crusader"] = {
406154,
},
["Teachings of the Light"] = {
406156,
},
["Divine Auxiliary"] = {
406158,
408386,
},
["Lava Vortex"] = {
406160,
406321,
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
["Dragonscale Cataloging Camera"] = {
406174,
406175,
406176,
},
["Primal Empowerment"] = {
406177,
406208,
406240,
406336,
},
["Time Slash"] = {
406183,
},
["[DNT] Talking Head Conversation Step 1"] = {
406184,
},
["Shadowflame Ward"] = {
406201,
},
["[DNT] Air Storm Boss Cosmetic Idle"] = {
406203,
},
["[DNT] Talking Head Conversation Step 2"] = {
406204,
406216,
},
["Wind Spear"] = {
406209,
},
["Healing Bloom"] = {
406210,
},
["[DNT] Talking Head Conversation Step 20"] = {
406211,
},
["Lambent Armor Kit"] = {
406214,
},
["Healing Burst"] = {
406217,
},
["Adaptive Stonescales"] = {
406219,
406921,
406927,
406928,
},
["Scene Over [DNT]"] = {
406223,
406239,
406245,
},
["Arfus"] = {
406225,
},
["[DNT] Water Storm Boss Cosmetic Idle"] = {
406230,
},
["Bone Attachment Aura [DNT]"] = {
406232,
},
["[DNT] Scenario Abandon"] = {
406235,
},
["[DNT] Abandon HAO Q01 Clean-up"] = {
406236,
},
["Ever-Decaying Spores"] = {
406244,
407087,
407090,
},
["S1 - Battle RP Starts, Boss Conversation"] = {
406249,
},
["Roiling Shadowflame"] = {
406251,
406254,
406889,
412547,
},
["Evidence Marker [DNT]"] = {
406256,
},
["Spore Colony Shoulderguards"] = {
406266,
},
["Adaptive Dracothyst Armguards"] = {
406267,
},
["[DNT] Whelp Tag Aura"] = {
406270,
},
["[DNT] Tag Perimeter"] = {
406271,
},
["Whelp Run Away"] = {
406274,
406602,
},
["Shadowflame-Tempered Armor Patch"] = {
406275,
},
["[DNT] Summon Obsidian Hatchling"] = {
406277,
},
["On World Loot Object Click"] = {
406278,
},
["[DNT] Feeding"] = {
406281,
407333,
407334,
407335,
407336,
},
["Dream Burst"] = {
406282,
406288,
418095,
418113,
418114,
433832,
433850,
1246652,
},
["Ruinous Pyre"] = {
406283,
406360,
},
["Charged Whirl [DNT]"] = {
406285,
406339,
},
["[DNT] Endless Recompense"] = {
406290,
},
["[DNT] Lose/Gain Clothes Sound"] = {
406292,
},
["Tournament Placement Received"] = {
406293,
},
["Apply Lambent Armor Kit"] = {
406295,
406298,
406299,
},
["Create Circle [DNT]"] = {
406296,
},
["Dragonfire Power"] = {
406309,
},
["Fruity Dracthyr Delicacy"] = {
406312,
410188,
},
["[DNT] Djaradin Elder Energy Color Override"] = {
406316,
},
["Burning to a Crisp"] = {
406319,
406821,
},
["[DNT]Djaradin Elder Energy Power Up Visual"] = {
406320,
},
["Portal Detonation [DNT]"] = {
406323,
406340,
},
["[DNT] Cancel Terrified!"] = {
406325,
},
["Portal 01 Scene [DNT]"] = {
406327,
406462,
},
["Portal 02 Scene [DNT]"] = {
406328,
406463,
},
["Portal 03 Scene [DNT]"] = {
406329,
406464,
},
["Ancestor Ghost Visual"] = {
406331,
},
["Q04 - Ashes on Fire"] = {
406335,
412518,
},
["[DNT] Earth Storm Boss Cosmetic Idle"] = {
406337,
},
["[DNT] Summon Azure Hatchling"] = {
406341,
},
["Dire End"] = {
406346,
406347,
406352,
},
["Chains of the Forgotten"] = {
406348,
406376,
},
["Wyrm's Heart"] = {
406349,
406359,
},
["[DNT] DEBUG - Break Chain"] = {
406353,
},
["Totem Missiles [DNT]"] = {
406355,
406379,
},
["Shadowflame Volley"] = {
406366,
},
["[DNT] DEBUG - Ignara Flight Paths"] = {
406371,
},
["Bound to Her Will"] = {
406378,
},
["Mastery: Timewalker"] = {
406380,
},
["Create Spark of Shadowflame"] = {
406381,
},
["Core Beams [DNT]"] = {
406386,
},
["[DNT] Summon Emerald Hatchling"] = {
406387,
},
["[DNT] Summon Bronze Hatchling"] = {
406388,
},
["[DNT] Summon Ruby Hatchling"] = {
406389,
},
["Drifting Agility"] = {
406392,
},
["[DNT] Elemental Projection Despawn Visual"] = {
406394,
},
["Public Objective Reward Tracker"] = {
406397,
406443,
406444,
406445,
406446,
406447,
},
["Zone of Azure Might"] = {
406399,
},
["[DNT] Ping Sabellian - First Djaradin Freed"] = {
406402,
},
["[DNT] Helped Moth"] = {
406403,
},
["Olfactory Defenses"] = {
406404,
406405,
406406,
406407,
},
["[DNT] Choose Fire"] = {
406409,
},
["[DNT] Choose Air"] = {
406410,
},
["[DNT] Choose Earth"] = {
406411,
},
["[DNT] Choose Water"] = {
406412,
},
["Enchanted Wyrm's Shadowflame Crest"] = {
406413,
},
["Azure Might"] = {
406414,
},
["Motes of Oblivion"] = {
406416,
406427,
406428,
},
["Remove Fruit Aura [DNT]"] = {
406417,
},
["Enchanted Aspect's Shadowflame Crest"] = {
406418,
},
["Tomb of Tears"] = {
406423,
406426,
},
["Crushing Impact"] = {
406431,
406806,
},
["[DNT] Balloon Ride End"] = {
406437,
},
["Satchel of Healing Spores"] = {
406442,
406448,
406823,
},
["Smoked Steak Rations"] = {
406450,
},
["Remove Meat Aura [DNT]"] = {
406451,
},
["Rommen's Remarkable Feast"] = {
406453,
},
["Volatile Essence"] = {
406454,
406455,
406460,
1248980,
},
["Remove Feast Aura [DNT]"] = {
406456,
},
["Censing Friendship"] = {
406459,
},
["Intruder Removal"] = {
406467,
406848,
},
["10.1 Campaign - Ch2 - Q1 - Kill Credit - Talk to Sabellian and Wrathion (YGR)"] = {
406469,
},
["Black Hole Sun"] = {
406472,
406473,
406474,
406475,
406482,
406486,
406503,
406654,
406658,
406665,
406668,
406672,
406673,
411679,
},
["Scarlet Armor"] = {
406476,
},
["Friendship Censer"] = {
406477,
},
["Ravening Leaps"] = {
406478,
406493,
406499,
406500,
},
["Set Health 50%, No Regen - Self [DNT]"] = {
406483,
},
["Encouraging Friend"] = {
406485,
406542,
},
["Loving Friend"] = {
406487,
406496,
406553,
},
["Angry Friend"] = {
406488,
406584,
},
["Foodie Friend"] = {
406489,
406548,
},
["Banana Bomber"] = {
406495,
},
["[DNT] Summoned Hozen Pirate Cosmetic Aura"] = {
406501,
},
["Handy Stalactite [DND]"] = {
406502,
407481,
},
["10.1 Campaign -  Ch2 - Q1 - Kill Credit - Kickoff conversation"] = {
406505,
},
["[DNT] Enable P3 Tank Combo"] = {
406509,
},
["Arcane Coalescence"] = {
406510,
},
["Bullet Time"] = {
406513,
},
["[DNT] Have Stolen"] = {
406515,
},
["Dread Rifts"] = {
406516,
407196,
407198,
407199,
407200,
},
["Dread Rift"] = {
406517,
406525,
406526,
407046,
411926,
},
["[DNT] Wave Event Area Trigger Aura"] = {
406520,
447069,
464151,
1288039,
1288148,
1288352,
1288426,
1295801,
1295802,
},
["[DND] Riding Sled"] = {
406521,
},
["Khadgar's Arcane Bulwark"] = {
406524,
},
["Azure Assault"] = {
406529,
},
["Riftburn"] = {
406530,
},
["Essence of Time"] = {
406533,
},
["Azure Empowered"] = {
406534,
},
["Cave Rubble Toss"] = {
406535,
},
["S4 - Complete"] = {
406536,
},
["[DNT] I'm on a Boat"] = {
406540,
425827,
426006,
},
["[DNT] Ping Boat"] = {
406546,
425828,
1216440,
},
["[DNT]Pipe Beams"] = {
406551,
},
["[DNT] Disembark"] = {
406552,
425831,
426002,
},
["Crystal Stalagmite"] = {
406555,
406556,
406560,
406606,
},
["Timeline Scene [DNT]"] = {
406563,
419135,
},
["[DNT] Enable P3 Corruption"] = {
406570,
},
["[DNT] Enable Shatter Reality"] = {
406573,
},
["Dragon Breath [DNT]"] = {
406574,
406575,
},
["Burning Miasma"] = {
406587,
},
["Gloom Annihilation"] = {
406589,
},
["Call Ignara (North)"] = {
406590,
},
["Call Ignara"] = {
406591,
},
["Ruinous Melt"] = {
406592,
407608,
408070,
},
["Door Damage"] = {
406595,
},
["FX Testing - Aura State - Max A"] = {
406596,
},
["Azure Regeneration"] = {
406598,
},
["Earth Warder's Protection"] = {
406600,
410728,
410729,
410730,
},
["[DNT] Bronze Tag Perimeter"] = {
406603,
},
["Ancient Memories of Blacksmithing"] = {
406604,
407191,
},
["Hostile Airways"] = {
406608,
},
["Carrying a Boulder"] = {
406609,
407983,
408279,
},
["Djaradin Boasting Tablets"] = {
406610,
406635,
406711,
406726,
},
["[DNT] Power Drain Visual"] = {
406619,
},
["[DNT] P2 Exit"] = {
406636,
},
["Inferno Armoredon"] = {
406637,
},
["[DNT] Have Disguise"] = {
406638,
},
["Suffering Well"] = {
406640,
},
["Purifying Orb"] = {
406641,
406642,
406643,
406644,
},
["[DNT] Remove Disguise"] = {
406645,
442321,
},
["Templar Strikes"] = {
406646,
406648,
406656,
406693,
408275,
1266331,
},
["Templar Slash"] = {
406647,
447142,
},
["[DNT] Give Disguise"] = {
406649,
},
["Ook 'Em All"] = {
406652,
406666,
},
["[DNT] Ping Footsoldier"] = {
406655,
},
["Ricocheting Pyroclast"] = {
406659,
},
["Templar Sweep"] = {
406661,
},
["Eradicate Foe"] = {
406671,
457046,
457048,
},
["Forged in Fire"] = {
406682,
406686,
406694,
},
["10.1 - Professions - Blacksmithing - Legendary - Unlearn Crafter Legendary Recipe"] = {
406684,
},
["Primed For Eradication"] = {
406690,
},
["Reset Phase [DNT]"] = {
406700,
408527,
408701,
408874,
408877,
408879,
408880,
408882,
408884,
408890,
408892,
408895,
408896,
408898,
424837,
425854,
441499,
1217098,
},
["Check for Players - 100 Yards"] = {
406702,
406703,
1309566,
1309571,
},
["Construct (DNT)"] = {
406707,
},
["Summon Attendant"] = {
406708,
},
["Spawn Boss [DNT]"] = {
406710,
},
["The Victor"] = {
406713,
},
["Scroll of Teleport: Zskera Vaults"] = {
406714,
},
["Steam Crack"] = {
406724,
406727,
412979,
},
["Crucible Instability"] = {
406730,
},
["Spatial Paradox"] = {
406732,
406789,
407497,
415305,
},
["Summon Adventurer"] = {
406733,
},
["Out of Space"] = {
406734,
407521,
411215,
1234552,
1234553,
1241540,
1248181,
1255271,
1304198,
1304199,
},
["Reveal the Dragon Soul"] = {
406737,
},
["[DNT] Sequenced Conversation"] = {
406738,
1292423,
1294950,
},
["[DNT] Arcane Teleport"] = {
406739,
},
["[DNT] First Taunt"] = {
406740,
},
["[DNT] Second Taunt"] = {
406741,
},
["[DNT] Third Taunt"] = {
406742,
},
["Suspended Sulfuric Droplet"] = {
406743,
406747,
},
["Sulfuric Burning"] = {
406744,
},
["[DNT] Despawn Djaradin Elder World Bosses"] = {
406751,
},
["Cone of Destruction"] = {
406752,
},
["Magmaball"] = {
406757,
406761,
406762,
406815,
407157,
408516,
408517,
412160,
412161,
},
["Summon Fiend"] = {
406758,
406760,
},
["[DNT] Arcane Barrier"] = {
406763,
408695,
},
["Subdue Will"] = {
406771,
},
["Open Window: Cave Dive Root [DNT]"] = {
406773,
},
["Flying Spirit Kick"] = {
406774,
406775,
406776,
},
["Mounting Aggression"] = {
406778,
},
["[DNT] Arcane Spheres"] = {
406781,
1217230,
},
["Invigorating Spore Cloud"] = {
406785,
},
["Earth Primalist Channelling"] = {
406786,
412167,
412590,
412605,
},
["Egg Basket SD"] = {
406787,
},
["Epilogue Scene (DNT)"] = {
406790,
},
["Ancient Memories"] = {
406791,
},
["Volcanic Burst"] = {
406792,
},
["Slightly Pumped"] = {
406796,
},
["Predatory Focus"] = {
406798,
406802,
448691,
448698,
},
["Larry test"] = {
406805,
},
["Magmaball TEST"] = {
406807,
},
["Fairly Pumped"] = {
406812,
},
["Extremely Pumped"] = {
406816,
411222,
},
["Molten Tides"] = {
406817,
406818,
406819,
406820,
406822,
406929,
},
["EOB Blocker"] = {
406825,
},
["S2 - Wrathion/Sabellian Banter A"] = {
406829,
},
["S3 - Wrathion/Sabellian Banter B"] = {
406830,
},
["S3 - Wrathion/Sabellian Banter C"] = {
406831,
},
["S4 - Wrathion/Sabellian Banter D"] = {
406832,
},
["Vengeful Wrath"] = {
406835,
1241958,
},
["Handy Hook [DND]"] = {
406836,
407114,
408010,
},
["Mark of a Champion"] = {
406837,
},
["Fire Primalist Channelling"] = {
406838,
412175,
412185,
412191,
412193,
412194,
412198,
412211,
412584,
},
["Wrathion Swoop - Kill Credit"] = {
406839,
},
["Handhold Mark [DND]"] = {
406841,
},
["[DND] Check Nearby Handhold Marks"] = {
406842,
},
["[DND] Remember Handhold Mark"] = {
406843,
406845,
406846,
},
["[DND] Forget Handhold Marks"] = {
406844,
},
["Negative Feedback"] = {
406847,
410917,
410918,
410920,
410934,
},
["Battlefield"] = {
406850,
406959,
406960,
415217,
415218,
415219,
415220,
417859,
420733,
},
["Suffusion Camp WQ Conversation 02"] = {
406853,
},
["Suffusion Camp WQ Conversation 03"] = {
406855,
},
["[DNT] Smell Choices Active"] = {
406856,
},
["[DNT] Cancel Phase Aura"] = {
406857,
},
["[DND] Grab Nearest Handhold"] = {
406866,
},
["Ping Passenger 4"] = {
406867,
},
["Emergency Response"] = {
406869,
},
["Mallard Mortar"] = {
406870,
408230,
},
["Heaving Rush"] = {
406873,
406874,
406875,
406876,
406903,
},
["[DNT] Sniff - No Targets"] = {
406877,
},
["Corrosive Infusion"] = {
406878,
406886,
407680,
408840,
},
["Inflaming Presence"] = {
406879,
406885,
},
["[DNT] Summon Kelp Elemental"] = {
406880,
},
["[DNT] Summon Lasher"] = {
406881,
417629,
},
["[DNT] Summon Mechanical"] = {
406882,
},
["[DNT] Summon Badger"] = {
406883,
},
["[DNT] Summon Sulfur Worm"] = {
406884,
},
["Roused Shadowflame"] = {
406887,
},
["Jadefire Accord"] = {
406888,
},
["Wild Surges"] = {
406890,
},
["[DNT] Close to Smell"] = {
406892,
},
["[DNT] Close to Smell 2"] = {
406893,
},
["Self-Kill [DNT]"] = {
406894,
472284,
},
["Fae Accord"] = {
406896,
},
["Volcanism"] = {
406904,
},
["Polarity Bomb"] = {
406905,
406906,
407005,
},
["Regenerative Chitin"] = {
406907,
},
["Molten End"] = {
406908,
406909,
406910,
406926,
},
["Brutal Cauterization"] = {
406911,
},
["[DNT] Rune Effect"] = {
406912,
},
["Event if LQ07 Q03b/04 Both Accepted [DNT]"] = {
406913,
},
["Ignite!"] = {
406914,
},
["[DNT] Kill Credit: Clue"] = {
406932,
},
["[DNT] Paint Pool Green"] = {
406948,
},
["Painted Red"] = {
406950,
},
["[DNT] Paint Pool Red"] = {
406952,
},
["[DND] Envoy Task Timer"] = {
406955,
},
["[DND] Envoy Task Timer Visible"] = {
406956,
},
["Timeways"] = {
406958,
406961,
409965,
410085,
412730,
413071,
413163,
413164,
413186,
413197,
413201,
413325,
413392,
413415,
413417,
413642,
413983,
413986,
414383,
415128,
415268,
415269,
415787,
415803,
415804,
415806,
415808,
416281,
416283,
417407,
417470,
417471,
417483,
417485,
417502,
417865,
418164,
419647,
419900,
419902,
419943,
420020,
420738,
420773,
421079,
424299,
454826,
},
["Create Fleeting Elemental Potion of Ultimate Power"] = {
406966,
406967,
406968,
},
["Arbalest Fire"] = {
406969,
406976,
411711,
411712,
411871,
},
["[DNT] Coalescing Soul"] = {
406987,
},
["Corrosive Expulsion"] = {
406994,
406995,
406998,
407026,
407027,
},
["10.1 - Professions - Jewelcrafting - Legendary - Unlearn Crafter Legendary Recipe"] = {
406996,
},
["Shooting Star"] = {
407003,
1246948,
},
["Summon Automated Defense Orb"] = {
407004,
},
["EZ-Thro Polarity Bomb"] = {
407006,
407019,
407020,
},
["Vigorous Gale"] = {
407009,
407017,
},
["Not Edible"] = {
407013,
468482,
},
["Forbidden Flounder"] = {
407018,
},
["Kill Credit to Tap List [DNT]"] = {
407021,
},
["[DNT] Play Scene - UEP"] = {
407022,
413090,
},
["Flaring Firestorm"] = {
407024,
407219,
407223,
407226,
},
["Sticky Tar Bomb"] = {
407028,
407031,
407032,
407033,
},
["Fury of the Zaqali"] = {
407030,
},
["Summon Ambergrease"] = {
407034,
},
["Hidden in Void"] = {
407036,
410200,
},
["Touched by Reality"] = {
407037,
411518,
},
["(DNT) Scouting Scope"] = {
407038,
},
["Empower Shadows"] = {
407039,
},
["Cauterizing Prayer"] = {
407040,
407041,
407043,
},
["Shoot Ooker"] = {
407045,
},
["[DNT] Summon Smelly Bag"] = {
407052,
414398,
},
["Smelliness"] = {
407056,
1276078,
},
["Blight Seep"] = {
407057,
407073,
407099,
407147,
445988,
},
["Despawn All Clones, Cancel Aura, Cancel Conversation [DNT]"] = {
407059,
},
["Reverent Flames"] = {
407060,
407061,
407062,
},
["Rocks on the Rocks"] = {
407063,
407066,
},
["Holding Ingredient"] = {
407064,
1276069,
},
["Rush of Light"] = {
407065,
407067,
},
["Rays of Anguish"] = {
407068,
407069,
},
["Q04 - Inspect Broken Spear - Kill Credit"] = {
407070,
},
["Q04 - Inspect Pile of Ashes - Kill Credit"] = {
407071,
},
["Q04 - Help Bury Centaur - Kill Credit"] = {
407072,
},
["Tracking Quest [DNT]"] = {
407075,
407076,
407078,
407079,
407083,
407084,
441842,
441843,
465734,
},
["Burying a Brave Shikaar"] = {
407081,
},
["Memory of a Blacksmith"] = {
407082,
},
["Charitable Cheddar"] = {
407089,
407100,
407515,
},
["Ambush Start 001"] = {
407091,
},
["Immediately Decaying Spores"] = {
407092,
},
["Ambush End 001"] = {
407094,
},
["(DNT) Carrying Crate"] = {
407103,
},
["[DNT] Summon Rock Worm"] = {
407104,
},
["Violent Quake"] = {
407107,
407108,
407110,
},
["[DNT] Runestone"] = {
407113,
},
["Shadowflame RP bolt [DNT]"] = {
407115,
},
["[DND] Sheathe Grappling Hook"] = {
407117,
},
["[DND] Grappling Hook Visual"] = {
407118,
},
["[DND] Launch Grappling Hook"] = {
407119,
},
["Drakeforged Armor"] = {
407127,
},
["Drop Sword [DNT]"] = {
407128,
},
["Drop Helmet [DNT]"] = {
407133,
},
["[DNT] Bolster"] = {
407134,
},
["S1 - Battle RP Set Up - Credit"] = {
407135,
},
["Drop Breastplate [DNT]"] = {
407136,
},
["[DNT] RTC - TSC"] = {
407138,
},
["Drop Shoulder [DNT]"] = {
407139,
},
["Drop Gloves [DNT]"] = {
407141,
},
["Drakeforged Arms"] = {
407143,
},
["Perky Amberfur Pup"] = {
407145,
},
["[DNT] Tracking Quest Check"] = {
407151,
},
["[DNT] Test Sound VO with Stereo Sweetener"] = {
407155,
},
["[DND] Special Handhold"] = {
407158,
},
["Blight Reclamation"] = {
407159,
},
["Rushing Darkness"] = {
407160,
407182,
407207,
407210,
407220,
407221,
410984,
413230,
},
["Immaculate Coalescing Dracothyst"] = {
407161,
},
["Ambush Start 002"] = {
407162,
},
["Throw Smellbubble"] = {
407163,
407349,
407423,
407435,
},
["Ambush End 002"] = {
407164,
},
["Inspired Order Recalibrator"] = {
407170,
},
["10.1 - Professions - Engineering - Legendary - Unlearn Crafter Legendary Recipe"] = {
407171,
},
["[DNT] Ping Wave Controller (Start)"] = {
407172,
},
["Teleport to Crystalsong Forest"] = {
407175,
},
["Memory of a Jewelcrafter"] = {
407178,
},
["Memory of a Engineer"] = {
407179,
},
["Catch Smellbubble"] = {
407183,
407424,
407436,
},
["Throw Dewcup"] = {
407184,
},
["Kill Credit Backup [DNT]"] = {
407185,
},
["Teleport to Safety [DNT]"] = {
407186,
},
["Kill Credit: Wave Start [DNT]"] = {
407188,
},
["Throw Smellibubble"] = {
407190,
407352,
407425,
407438,
},
["Ancient Memories of Jewelcrafting"] = {
407194,
},
["Ancient Memories of Engineering"] = {
407195,
},
["Candle Throw"] = {
407201,
407202,
},
["Volatile Mortar"] = {
407204,
407205,
407312,
419637,
},
["Candle Holder"] = {
407206,
},
["[DNT] Mushrooms in Box Visual"] = {
407209,
},
["Talon's Grip"] = {
407211,
407212,
407230,
},
["Essence Loss"] = {
407217,
},
["[DNT] Total Progress"] = {
407224,
},
["[DNT] 1 Current Bounces"] = {
407225,
},
["[DNT] Carrying Black Egg"] = {
407227,
},
["[DNT] Cancel Carrying Black Egg"] = {
407228,
},
["[DNT] Award Credit"] = {
407229,
},
["[DNT] Carrying Obsidian Hatchling"] = {
407231,
},
["[DNT] Cancel Carrying Black Egg + Summon"] = {
407232,
},
["Teleport to Theramore"] = {
407233,
},
["Suspicious Spores"] = {
407237,
407240,
407241,
},
["[DNT] Bunny Periodic Backup Check"] = {
407238,
},
["[DNT] Client Scene: EEE"] = {
407239,
},
["Aspects' Favor"] = {
407243,
},
["Bronze Aspect's Favor"] = {
407244,
},
["Wrath of the Elders"] = {
407245,
407249,
407251,
407258,
},
["Banana Whirl"] = {
407250,
1240350,
},
["Kill Credit: Wave Complete [DNT]"] = {
407252,
},
["Black Aspect's Favor"] = {
407254,
},
["[DNT] Enable Rushing Darkness"] = {
407265,
},
["[DNT] Carrying Red Egg"] = {
407266,
},
["[DNT] Cancel Carrying Red Egg"] = {
407267,
},
["[DNT] Carrying Ruby Hatchling"] = {
407268,
},
["Event if LQ07 Q06 Ready to Turn in [DNT]"] = {
407269,
},
["[DNT] Cancel Carrying Red Egg + Summon"] = {
407270,
},
["[DNT] Carrying Bronze Egg"] = {
407271,
},
["[DNT] Carrying Green Egg"] = {
407272,
},
["[DNT] Carrying Blue Egg"] = {
407273,
},
["[DNT] Cancel Carrying Bronze Egg"] = {
407274,
},
["Friendly with Booty Bay"] = {
407275,
},
["[DNT] Cancel Carrying Green Egg"] = {
407276,
},
["[DNT] Cancel Carrying Blue Egg"] = {
407277,
},
["[DNT] Carrying Bronze Hatchling"] = {
407278,
},
["[DNT] Carrying Emerald Hatchling"] = {
407279,
},
["[DNT] Carrying Azure Hatchling"] = {
407280,
},
["[DNT] Cancel Carrying Bronze Egg + Summon"] = {
407281,
},
["[DNT] Cancel Carrying Green Egg + Summon"] = {
407282,
},
["[DNT] Cancel Carrying Blue Egg + Summon"] = {
407283,
},
["[DNT] Garrison: Fix-Up Script"] = {
407286,
},
["Fan of Wild Knives"] = {
407289,
},
["Wrathion Walkaway - Kill Credit"] = {
407291,
},
["Tenebrous Outburst"] = {
407292,
},
["Leave Vehicle Ping Summons [DNT]"] = {
407301,
},
["Infused Explosion"] = {
407302,
},
["Cosmetic - Void Elemental Spawn [DNT]"] = {
407305,
},
["Shrapnel Shell"] = {
407316,
407317,
},
["Zaralek Glowbur"] = {
407319,
},
["[DNT] Pressure Plate Activated"] = {
407322,
},
["Zaralek Glowdust"] = {
407326,
},
["Stupifying Powder"] = {
407331,
407332,
},
["[DNT] Push Loot Key"] = {
407342,
409017,
},
["[DNT] Fenris Isle"] = {
407344,
},
["Catch Smellibubble"] = {
407350,
},
["[DNT] 2 Current Bounces"] = {
407353,
},
["Stomp Baby Magmaclaw"] = {
407355,
},
["Baby Magmaclaw Aura"] = {
407356,
},
["Stasis [DNT]"] = {
407358,
},
["Magma Explosion"] = {
407359,
407369,
407372,
},
["[DNT] Update"] = {
407360,
407727,
418111,
421584,
},
["S2 - Earth Portal 1 - Open"] = {
407361,
},
["S3 - Fire Portal 1 - Open"] = {
407362,
},
["S3 - Fire Portal 2 - Open"] = {
407363,
},
["Erratic Remnant"] = {
407364,
},
["S3 - Fire Portal 3 - Open"] = {
407365,
},
["[DNT] Debug Nelth Phase"] = {
407374,
},
["Kill Credit: Shield 1 [DNT]"] = {
407375,
},
["Voraxian Conversation"] = {
407376,
407384,
407386,
407387,
},
["Kill Credit: Shield 2 [DNT]"] = {
407377,
},
["Storm-Jaunt"] = {
407378,
},
["Summon Ranger"] = {
407380,
407383,
},
["Flame-Jaunt"] = {
407381,
},
["Kosh'harg Ending"] = {
407382,
},
["Earth-Jaunt"] = {
407385,
},
["Destroy Quest Item: Renown 11 (Forbidden Reach)"] = {
407388,
},
["Spew Fire"] = {
407389,
407390,
407391,
},
["Cataloger's Camera [DNT]"] = {
407392,
},
["[DNT] Kite Piece Invis"] = {
407394,
},
["[DNT]Trigger Cinnam to Walk"] = {
407397,
},
["Ensemble: Waveborne Diplomat's Regalia"] = {
407401,
},
["Cleansing Ritual"] = {
407402,
408146,
408171,
410895,
},
["[DNT] Slow 60%"] = {
407403,
},
["In the Rhythm"] = {
407404,
407405,
461797,
},
["[DNT] Ping Kite Piece 001"] = {
407407,
},
["[DNT] Ping Kite Piece 002"] = {
407408,
},
["[DNT] Ping Kite Piece 003"] = {
407409,
},
["Titan Mining Tool"] = {
407410,
},
["[DNT] Ping Kite Piece 004"] = {
407411,
},
["Titan Control Card"] = {
407418,
},
["Rolling Quake"] = {
407420,
},
["Boulder Breakdown"] = {
407422,
},
["[DNT] 3 Current Bounces"] = {
407427,
},
["Unstable Embershard"] = {
407431,
},
["Fire Dampening"] = {
407434,
},
["[DNT] 4 Current Bounces"] = {
407439,
},
["Binding Rings"] = {
407440,
},
["Left [DNT]"] = {
407443,
},
["Center [DNT]"] = {
407444,
},
["Right [DNT]"] = {
407445,
},
["Tempered Embershard"] = {
407446,
},
["Honeypelt Hold Out Bait - Cosmetic"] = {
407447,
},
["Remove Visual [DNT]"] = {
407449,
},
["Taking Pungent Bait"] = {
407451,
},
["[DNT] Award Credit 2"] = {
407454,
},
["[DNT] Ping Emberthal 5"] = {
407456,
},
["Q07a - Relic Name Override"] = {
407458,
},
["Q07a - Relic 1 - Kill Credit"] = {
407459,
},
["Q07a - Relic 2 - Kill Credit"] = {
407460,
},
["Q07a - Relic 3 - Kill Credit"] = {
407461,
},
["Water Wieldin' Inhibit [DNT]"] = {
407462,
},
["(DNT) Breadcrumb Blocker"] = {
407463,
},
["Spectral Horrors"] = {
407469,
},
["Mind's Eye"] = {
407470,
},
["Titan Vault Personal Phase 2"] = {
407473,
},
["Despawn Personal Phase 2"] = {
407474,
},
["Templar Strike"] = {
407480,
444722,
1260091,
},
["[DND] Fade To Black and Teleport to Caldera"] = {
407482,
},
["Blasting Backpack"] = {
407483,
407695,
},
["Perky Amberfur Pup: Target Selector [DNT]"] = {
407484,
},
["Obnoxious Assault [DNT]"] = {
407485,
},
["[DNT] Unlock"] = {
407489,
410846,
463756,
},
["Pup Assault"] = {
407490,
},
["Roland"] = {
407492,
},
["[DNT] Lock Chest"] = {
407494,
},
["[DNT] Complete Tutorial"] = {
407495,
},
["[DNT] Periodic Say Random"] = {
407498,
},
["Burying a Fallen Shikaar"] = {
407500,
},
["Sample Drop"] = {
407505,
407511,
411196,
411199,
},
["Disruption [DNT]"] = {
407506,
},
["Carrying a Curious Ore Sample"] = {
407510,
411213,
411214,
},
["Heatbound Release"] = {
407512,
},
["Complete and Reset [DNT]"] = {
407513,
},
["Part Drop Off"] = {
407518,
407520,
407525,
407526,
},
["Carrying a Titan Part"] = {
407519,
411176,
},
["Firecaller's Focus"] = {
407523,
407524,
407536,
},
["Deploy Glider"] = {
407527,
},
["Q05 - Finish Scenario - Kill Credit"] = {
407532,
},
["Party's Over [ DNT]"] = {
407533,
},
["Scenario Transition - 2 - RTC"] = {
407534,
},
["Deploy Goblin Sappers"] = {
407535,
407592,
},
["Firecaller's Explosion"] = {
407537,
},
["[DNT] Mushrooms in Box Visual 1"] = {
407541,
},
["[DNT] Mushrooms in Box Visual 2"] = {
407557,
},
["[DNT] Mushrooms in Box Visual 3"] = {
407558,
},
["[DNT] Mushrooms in Box Visual 4"] = {
407559,
},
["[DNT] Mushrooms in Box Visual 5"] = {
407560,
},
["[DNT] Mushrooms in Box Visual 6"] = {
407561,
},
["Astral Flare"] = {
407562,
407564,
407576,
},
["Empowered Rivalry"] = {
407563,
407567,
},
["[DNT] Mushrooms in Box Visual 7"] = {
407565,
},
["Flaming Upsurge"] = {
407573,
407577,
407579,
407586,
},
["[DNT] Fenris Keep"] = {
407574,
},
["Local to 0 [DNT]"] = {
407578,
},
["Huddled Flames"] = {
407589,
},
["[DNT]Scent Trail 1 Area Fill"] = {
407598,
},
["Magma-Forged Frame"] = {
407600,
},
["Finish Niffen Cave Dive Tutorial [DNT]"] = {
407603,
},
["Pressure Plate Niffen Cave Dive Tutorial Kill Credit [DNT]"] = {
407604,
},
["Shadows Convergence"] = {
407605,
407611,
407640,
},
["Frothing Lava"] = {
407606,
407607,
407609,
407622,
407629,
407633,
411825,
},
["Malignant Transferal"] = {
407612,
407616,
407623,
407630,
407637,
407825,
407826,
407830,
407860,
407923,
408355,
413416,
413422,
413454,
413457,
413463,
413466,
413468,
413469,
413471,
413472,
413535,
413537,
413543,
413614,
413615,
415085,
415097,
415099,
415106,
415108,
415109,
415114,
415116,
415118,
415120,
415121,
415122,
415123,
415124,
415125,
415126,
415127,
415139,
415576,
420247,
420249,
420258,
},
["Cave C Avoidance [DNT]"] = {
407625,
},
["Flying Free"] = {
407638,
},
["[DNT] Drummer Cosmetic Aura"] = {
407639,
},
["Wrath of Djaruun"] = {
407641,
},
["[DNT] Despawn Boss Time"] = {
407645,
1279736,
1280887,
},
["[DNT] Boss Time"] = {
407646,
1279732,
},
["Sapper's Perogative"] = {
407651,
419639,
},
["Putting Out"] = {
407658,
414140,
},
["Propagate Spore"] = {
407659,
},
["[DNT] Myrrit Vehicle Test"] = {
407660,
},
["Phase 1 Detector"] = {
407661,
},
["Dead In The Water"] = {
407663,
407710,
407712,
407721,
},
["Phase 2 Detector"] = {
407664,
},
["Overload - Metamorphic (DNT)"] = {
407670,
},
["Earth Circle [DNT]"] = {
407671,
},
["Fire Circle [DNT]"] = {
407672,
},
["[DNT] Maintain Placed Myrrit"] = {
407674,
},
["Lava Infusion"] = {
407678,
407692,
428472,
428473,
428589,
},
["Earth Infusion"] = {
407679,
407693,
},
["[DNT] Sniff Highlight"] = {
407683,
},
["[DNT] Cancel Sniff Highlight"] = {
407685,
},
["Wave 1 Complete [DNT]"] = {
407686,
},
["(DNT) Player's a Friendly"] = {
407687,
},
["(DNT) Cosmetic Ready2H"] = {
407688,
},
["Wave 2 Complete [DNT]"] = {
407689,
},
["Wave 3 Complete [DNT]"] = {
407690,
},
["Wave 4 Complete [DNT]"] = {
407691,
},
["Channeling Fire [DNT]"] = {
407694,
419625,
421071,
421472,
422247,
428426,
},
["Channeling Earth [DNT]"] = {
407696,
},
["Partially Summoned"] = {
407702,
},
["Igneous Hide"] = {
407704,
407768,
407770,
},
["Shielded by Aberrus"] = {
407707,
},
["[DNT]Aurantia Guardian Summon"] = {
407709,
},
["[DNT]Aurantia Guardian Maintain Aura"] = {
407711,
},
["Carrying a Pillar Shard"] = {
407723,
408200,
408289,
},
["Earth Incomplete [DNT]"] = {
407724,
},
["Fire Incomplete [DNT]"] = {
407725,
},
["[DNT]Aurantia Pre Guardian Conversation"] = {
407726,
},
["Sundered Shadow"] = {
407728,
407842,
1244302,
1244303,
},
["Pillar Shard Fall"] = {
407729,
408292,
},
["Altar Stone Fall"] = {
407730,
408189,
},
["Select a Djaradin Boss"] = {
407732,
},
["Smell-o-Vision"] = {
407740,
415024,
},
["[DNT] Flag Niffen Cave Account Tracking"] = {
407744,
},
["talk to olaf credit [ DNT]"] = {
407746,
},
["Wave End Generate Event [DNT]"] = {
407748,
},
["Lick Crystals"] = {
407749,
},
["Select Vakan to Energize"] = {
407752,
},
["[DNT] Start rando convo"] = {
407753,
},
["Select Gholna to Energize"] = {
407759,
},
["Baleog Found credit [ DNT]"] = {
407761,
},
["Baleog Poked credit [DNT]"] = {
407762,
},
["Fury of the Caldera"] = {
407763,
},
["Feeding [DNT]"] = {
407764,
},
["Shadowflame RP bolt dummy aura [DNT]"] = {
407766,
413600,
},
["Finish [DNT]"] = {
407769,
},
["[DNT] Aggro Sporemoths"] = {
407773,
},
["(DNT) Fire Ballista A"] = {
407781,
},
["Fyrakk Laughing Head"] = {
407785,
},
["Spell Wall"] = {
407789,
},
["Sunder Shadow"] = {
407790,
407793,
},
["Blazing Tantrum"] = {
407795,
407879,
407911,
411843,
},
["(DNT) Fire Ballista B"] = {
407807,
},
["(DNT) Fire Ballista C"] = {
407809,
},
["(DNT) Fire Ballista D"] = {
407810,
},
["Pupil of Alexstrasza"] = {
407814,
},
["Smelted Bulwark"] = {
407815,
407818,
},
["[DNT]Center Conduit Activate Visual"] = {
407824,
},
["Give The All Clear"] = {
407827,
},
["Q06a - Spot 1 All Clear"] = {
407828,
},
["Q06a - Spot 2 All Clear"] = {
407829,
},
["Q06a - Spot 1 - Mob Ping"] = {
407833,
},
["Q06a - Spot 2 - Mob Ping"] = {
407834,
},
["(DNT) Start Conversation (Ebyssian Start)"] = {
407843,
},
["Wake up! [ DNT]"] = {
407844,
},
["Rededicating"] = {
407846,
},
["[DNT] Instant Cooldowns"] = {
407849,
},
["Inspired!"] = {
407850,
427578,
1264976,
},
["Channel: Carry Beastling [DNT]"] = {
407859,
},
["Earth Boulder"] = {
407865,
407868,
},
["Plot the Future"] = {
407866,
420358,
},
["Anachronism"] = {
407869,
},
["Pull of the Kobolds"] = {
407871,
407873,
},
["Picture Taken [ DNT]"] = {
407872,
},
["talk to Eric credit [ DNT]"] = {
407875,
},
["Eric Found credit [ DNT]"] = {
407877,
},
["Tracker Aura [DNT]"] = {
407882,
},
["Success Ping + KC [DNT]"] = {
407883,
},
["Sound [DNT]"] = {
407885,
407889,
407934,
},
["Eric's Camera"] = {
407886,
407887,
407901,
},
["Drogbar Rocks"] = {
407895,
407896,
},
["[DNT]Effie Clues Kill Credit"] = {
407898,
},
["Drogbar Stones"] = {
407903,
407904,
407907,
},
["[DEP]"] = {
407905,
},
["Delivery!"] = {
407908,
407910,
474768,
},
["[DNT]Cancel Aurantia Guardian"] = {
407909,
},
["Might of the Drogbar"] = {
407913,
407914,
407939,
},
["Kobold Chaos"] = {
407916,
},
["Ebon Destruction"] = {
407917,
408270,
408420,
},
["Blaise"] = {
407918,
},
["Sundered Reality"] = {
407919,
411575,
},
["Ambre"] = {
407921,
},
["Whelpling Shadowflame Crest Fragment Acquisition Kill Credit [DNT]"] = {
407922,
},
["Ebb"] = {
407924,
},
["Azure Swoglet"] = {
407926,
},
["[DNT] Kiln Tempering"] = {
407928,
},
["Emerald Swoglet"] = {
407930,
},
["Annuna"] = {
407932,
414181,
},
["Crimson Swoglet"] = {
407933,
},
["Bronze Swoglet"] = {
407935,
},
["(DNT) Kill Credit - Dragon Nests Cage Opened"] = {
407941,
},
["Enter Prototype (DNT)"] = {
407943,
},
["Lettuce"] = {
407946,
},
["Shadowflame Rockets"] = {
407949,
408011,
454750,
},
["Byrn"] = {
407955,
},
["Potion Bar"] = {
407970,
407971,
},
["Suffused Materials"] = {
407974,
},
["[DNT] Key in Mouth Visual"] = {
407976,
},
["Necrotic Winds"] = {
407978,
407996,
408003,
408006,
408007,
408008,
415254,
415259,
},
["Sundered Earth"] = {
407979,
407980,
407990,
},
["[DNT] Enable Ebon Destruction"] = {
407981,
},
["Hot Lava"] = {
407982,
},
["[DNT] Enable Sunder Shadow"] = {
407985,
},
["Disturbed Krolusk"] = {
407987,
},
["Disturbed Dustmoth"] = {
407997,
},
["Disturbed Shalewing"] = {
407998,
},
["Statue Check [DNT]"] = {
407999,
},
["Contaminated Shards"] = {
408000,
},
["Contaminated Pebbles"] = {
408001,
},
["Tectonic Locus"] = {
408002,
},
["Momentum Shift"] = {
408004,
408005,
},
["Burning Eyes [DNT]"] = {
408012,
},
["Shadowflame Rocket Blast"] = {
408015,
},
["Burning Breath [DNT]"] = {
408016,
},
["Jade Skitterbug"] = {
408023,
},
["Necrofrost"] = {
408026,
408029,
408038,
408044,
408051,
408084,
413605,
415448,
},
["Lord Stantley"] = {
408027,
},
["Savage Lobstrok"] = {
408032,
},
["[DNT]Final Aurantia Move Spell"] = {
408033,
},
["Cheddar"] = {
408036,
},
["[DNT] Talking Head Conversation Step 2b"] = {
408037,
},
["Devourer Lobstrok"] = {
408039,
},
["[DNT] Talking Head Conversation Step 11"] = {
408040,
},
["[DNT] Talking Head Conversation Step 13"] = {
408041,
},
["Debilitating Shadows"] = {
408042,
},
["Recently Milked"] = {
408045,
},
["Collecting Venom"] = {
408046,
408066,
},
["Abyssal Lurker"] = {
408048,
},
["Tinker: Shadowflame Rockets"] = {
408052,
},
["Q07b - Bait Placed"] = {
408053,
},
["Placing Pungent Bait"] = {
408056,
},
["Q07b - Boss' Credit Catch Up"] = {
408057,
},
["Fixate [DNT]"] = {
408058,
},
["[DNT] Complete Treasure Mouse 1"] = {
408059,
},
["Working Djaradin"] = {
408060,
408159,
408178,
408179,
},
["[DNT] Update Interactions"] = {
408061,
420198,
420208,
420209,
421238,
421270,
421500,
421730,
421742,
421743,
421786,
421802,
421822,
421824,
421874,
421895,
422317,
423589,
424244,
424245,
424246,
429044,
458742,
1320809,
},
["Snapjaw Lurker"] = {
408062,
},
["[DNT] Complete Treasure Mouse 2"] = {
408065,
},
["B.B.F. Fist"] = {
408067,
408231,
},
["[DNT] Complete Treasure Mouse 3"] = {
408068,
},
["[DNT] Complete Treasure Mouse 4"] = {
408069,
},
["Shapeshifter's Fervor"] = {
408071,
},
["[DNT] Burrow Highlight"] = {
408074,
},
["[DNT] Cancel Burrow Highlight"] = {
408075,
},
["[DNT] Place Highlight"] = {
408077,
},
["[DNT] Cancel Place Highlight"] = {
408078,
},
["Paulie"] = {
408081,
},
["Burner Interact Blocked [DNT]"] = {
408082,
},
["Coalescence of Shadowflame"] = {
408085,
},
["Take Trunk Key"] = {
408086,
},
["Debilitating Words"] = {
408087,
},
["Rango"] = {
408088,
},
["Debilitating Disease"] = {
408089,
},
["Debilitating Swarm"] = {
408090,
},
["Unshackled Fire"] = {
408094,
},
["[DNT] Apply Area Trigger"] = {
408098,
408174,
408369,
408841,
409068,
409102,
409117,
409120,
409123,
409133,
409135,
409138,
409140,
409142,
409143,
409144,
409145,
409150,
409151,
409153,
409154,
418434,
418546,
420590,
424977,
432668,
436804,
437225,
},
["Start Ritual Test"] = {
408099,
},
["Miloh"] = {
408100,
},
["Rolling Aura"] = {
408101,
},
["Amador"] = {
408108,
},
["Brul"] = {
408110,
},
["Aberrus Entrance RP Conversation Scene 7"] = {
408111,
},
["Aberrus Entrance RP Conversation Scene 8"] = {
408112,
},
["Aberrus Entrance RP Conversation Scene 9"] = {
408113,
},
["[DNT] Inside Bubble Limiter"] = {
408114,
},
["Play Incense Music [DNT]"] = {
408115,
},
["Aberrus Entrance RP Conversation Scene 10"] = {
408116,
},
["Chaotic Justice"] = {
408123,
},
["Cancel Fixate [DNT]"] = {
408125,
},
["Chaotic Arcane"] = {
408126,
},
["Chaotic Dragonrage"] = {
408127,
},
["Chaotic Fury"] = {
408128,
},
["Jerrie"] = {
408130,
},
["Ruptured Veil"] = {
408131,
410822,
},
["[DNT]Aura for POI Blob Condition A Bitter Pill to Swallow"] = {
408137,
},
["[DNT]Cancel Dead Swallow Aura"] = {
408138,
},
["Incinerating Blightbreath"] = {
408139,
408140,
408141,
408177,
413596,
413616,
},
["Show Gains"] = {
408143,
},
["[DNT] Crystal Visual"] = {
408145,
466156,
},
["Infernal Fusion"] = {
408147,
},
["[DNT] Revert Tutorial status"] = {
408148,
},
["Diamondshell"] = {
408150,
},
["Aberrus Entrance RP Conversation Scene 11"] = {
408152,
},
["Bashful"] = {
408153,
},
["Aberrus Entrance RP Conversation Scene 13"] = {
408154,
},
["07b - final credit"] = {
408155,
408156,
},
["Thimblerig"] = {
408158,
},
["Tricky"] = {
408161,
},
["Aberrus Entrance RP Conversation Scene 14"] = {
408162,
},
["Roseshell"] = {
408163,
},
["Aberrus Entrance RP Conversation Scene 15"] = {
408164,
},
["Brulee"] = {
408165,
},
["Aberrus Entrance RP Conversation Scene 16"] = {
408166,
},
["[DNT] Snail Mount Speed 100"] = {
408168,
},
["Aberrus Entrance RP Conversation Scene 17"] = {
408170,
},
["Existential Crisis"] = {
408172,
},
["[DNT] Fight Credit"] = {
408175,
},
["[DNT] Cataloging Run Starting Point"] = {
408176,
},
["Sulfur Bubble"] = {
408180,
},
["Q06a - Stop Spot 3 Conversation"] = {
408181,
},
["Convergent Eruption"] = {
408182,
408190,
408193,
408215,
408219,
408225,
},
["Helpful Elemental - Summon [DNT]"] = {
408185,
417372,
417996,
422453,
},
["Helpful Elemental - Maintain[DNT]"] = {
408186,
417373,
417997,
422454,
},
["Disturbed Pebbles"] = {
408187,
},
["Carrying an Resilient Stone"] = {
408188,
408192,
408300,
408301,
},
["Angered Elemental"] = {
408195,
408196,
408197,
},
["Altar Restoration"] = {
408198,
},
["Ping Clones [DNT]"] = {
408199,
},
["Scorched Flesh"] = {
408204,
},
["Aberrus Entrance RP Conversation Scene 18"] = {
408205,
},
["Aberrus Entrance RP Conversation Scene 19"] = {
408206,
},
["Aberrus Entrance RP Conversation Scene 20"] = {
408207,
},
["Aberrus Entrance RP Conversation Scene 21"] = {
408208,
},
["Aberrus Entrance RP Conversation Scene 22"] = {
408209,
},
["Aberrus Entrance RP Conversation Scene 23"] = {
408210,
},
["Aberrus Entrance RP Conversation Scene 25"] = {
408211,
},
["Aberrus Entrance RP Conversation Scene 26"] = {
408212,
},
["Aberrus Entrance RP Conversation Scene 27"] = {
408213,
},
["Aberrus Entrance RP Conversation Scene 28"] = {
408214,
},
["Convergent Destruction"] = {
408216,
},
["Remove DoTs"] = {
408217,
416134,
416136,
416675,
416706,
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
["Convergent Orb"] = {
408224,
},
["10GFX_VoidCosmic_Shader"] = {
408232,
},
["Bestow Weyrnstone"] = {
408233,
410318,
410334,
410502,
410504,
410508,
410513,
},
["Activate Weyrnstone"] = {
408234,
},
["[DNT] Test Sound Infinite Dragon Channel Beam"] = {
408235,
},
["[DNT] Test Sound Infinite Dragon Nova Heavy"] = {
408237,
},
["[DNT] Totem Visual 2"] = {
408238,
},
["[DNT] Test Sound Infinite Dragon Channel Omni"] = {
408243,
},
["Portal Cosmetic (5 sec duration)"] = {
408244,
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
["Domineering Demons"] = {
408256,
},
["Salverun"] = {
408257,
411721,
411722,
},
["Domineering Elements"] = {
408259,
},
["Domineering Technique"] = {
408260,
},
["Domineering Beasts"] = {
408262,
},
["Skaarn"] = {
408264,
},
["Jade Cragviper"] = {
408265,
},
["Essence Destruction"] = {
408268,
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
["[DNT] Blue Crystal Visual"] = {
408274,
},
["Contract: Loamm Niffen"] = {
408278,
409664,
409665,
409666,
},
["Guardian Transition [DNT]"] = {
408280,
408286,
408295,
408348,
408349,
408350,
408351,
408362,
408363,
408364,
408365,
413213,
413215,
413217,
413234,
413235,
419313,
419314,
419316,
424239,
424240,
424242,
},
["Shadowed Alloy"] = {
408282,
},
["Shadowed Razing Annihilator"] = {
408283,
408711,
408753,
411024,
411594,
},
["[DNT] Water Bubble Channel Omni"] = {
408287,
},
["Shadowed Belt Clasp"] = {
408288,
409669,
409671,
409672,
},
["[DNT] Spawn Cosmetic Aura"] = {
408293,
439188,
},
["Stirring..."] = {
408294,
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
["Burning Ice Water Visual"] = {
408315,
},
["Spore-Infused Combat Bandage"] = {
408316,
},
["Teardrop Moth"] = {
408317,
},
["Undulating Sporecloak"] = {
408318,
408391,
410230,
410231,
410232,
410233,
415571,
426944,
428427,
},
["[DNT] Yellow Crystal Visual"] = {
408320,
},
["Sacred Timeline"] = {
408321,
},
["[DNT] Send Yellow Crystal"] = {
408322,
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
410227,
410228,
},
["Bedtime Rewind"] = {
408327,
},
["Senega"] = {
408328,
},
["Axel"] = {
408330,
},
["Ping Passenger 2 [DNT]"] = {
408331,
},
["Kromos"] = {
408332,
},
["[DNT] Yellow Beam"] = {
408333,
},
["[DNT] Blue Beam"] = {
408334,
},
["[DNT] Encasing Crystal Shatter"] = {
408338,
},
["Shadows of the Predator"] = {
408340,
},
["Able To Roll Aura"] = {
408346,
},
["Vampiric Strength"] = {
408356,
},
["[DNT] Marron sent home"] = {
408357,
},
["[DNT] Web Attachment"] = {
408366,
},
["Infernal Heart"] = {
408367,
408370,
408372,
408373,
},
["Wrath of the Frostwyrm"] = {
408368,
},
["Teleport: The Vortex Pinnacle"] = {
408371,
},
["Scent Disguise Delayed"] = {
408374,
},
["Doom Dealer"] = {
408377,
},
["Fire Cone Previs"] = {
408378,
},
["In Place for Ritual"] = {
408380,
},
["Crystal Covered"] = {
408381,
},
["Ritual Missile"] = {
408382,
},
["[DNT] Hellsteel Bunker Buster"] = {
408389,
408764,
408772,
408774,
},
["Statuette of Foreseen Power"] = {
408397,
},
["Figurine of the Gathering Storm"] = {
408398,
},
["Chronoport"] = {
408401,
408402,
408405,
408406,
413860,
},
["[DNT] Summon Grummle Packer"] = {
408404,
},
["[DNT] Delay"] = {
408407,
421642,
1296187,
},
["Blink Boost"] = {
408408,
},
["Place Emberstone"] = {
408410,
},
["Practice"] = {
408413,
},
["Arcane Acceleration"] = {
408415,
},
["Accelerated Restoration"] = {
408416,
},
["Shrine Restoration"] = {
408417,
},
["Alert Security [DNT]"] = {
408418,
},
["Nature's Wind"] = {
408421,
},
["Glitter Cloud"] = {
408445,
408463,
},
["Iskaaran Healing Totem"] = {
408450,
408451,
},
["Target Marker"] = {
408452,
},
["Glitter!"] = {
408460,
},
["[DNT] Glimmerfish Trigger Area"] = {
408465,
412007,
412008,
},
["Niffen Nabber"] = {
408467,
},
["Predator Revealed"] = {
408468,
411344,
},
["Dreamstate"] = {
408471,
424248,
450346,
},
["Erratic Burst"] = {
408476,
},
["[DNT] Summon Yak Hide Stitcher"] = {
408489,
},
["Jump Forward [DNT]"] = {
408497,
},
["Mrrrgly Clrrrve"] = {
408499,
408502,
},
["[DNT] Summon Grummle Tanner"] = {
408500,
},
["Leverage"] = {
408503,
},
["Furious Regeneration"] = {
408504,
},
["Superheat"] = {
408509,
},
["Goldmine's Totem"] = {
408512,
465080,
465101,
465182,
},
["[DNT] Water Float"] = {
408520,
},
["Indomitable Guardian"] = {
408522,
},
["Call to Water"] = {
408526,
},
["Patroclosa Ending Ping [DNT]"] = {
408529,
},
["[DNT]General Trigger Periodic"] = {
408545,
},
["Tenacious Flourishing"] = {
408546,
},
["Shine Shardling"] = {
408547,
408564,
408565,
},
["Take Item (DNT)"] = {
408548,
408549,
420900,
420902,
420903,
},
["Entangling"] = {
408553,
408555,
408779,
},
["[DNT] Unstable Essence"] = {
408560,
},
["[DNT] Teleport for Vault failsafe"] = {
408561,
},
["Carry Meat"] = {
408563,
},
["[DNT]Stun"] = {
408566,
},
["[DNT] Add Vehicle"] = {
408569,
},
["Blossoming Infusion"] = {
408571,
},
["Midsummer Bonfire"] = {
408573,
},
["Rescue Ring"] = {
408580,
408814,
409286,
413395,
},
["Challenge Points"] = {
408590,
},
["Step 4 Combat Critical  (DNT)"] = {
408594,
},
["Combine Dracothyst Shards"] = {
408595,
},
["Teleport to Living Shadowflame"] = {
408596,
},
["Time of Day (DNT)"] = {
408597,
},
["Teleport to Evolution of Dracthyr"] = {
408598,
},
["Teleport to Zaqali Invasion"] = {
408599,
},
["Teleport to Rashok"] = {
408600,
},
["Teleport to Zskarn"] = {
408601,
},
["Teleport to Magmorax"] = {
408602,
},
["Teleport to Neltharion"] = {
408603,
},
["Teleport to Scalecommander Sarkareth"] = {
408604,
},
["Living Flame Blast"] = {
408605,
},
["10.1 Underground - Campaign - Ch 6 - Wrathion Seated COSMETIC (SMART)"] = {
408606,
},
["Underlight Globe"] = {
408607,
408984,
},
["Volatile Crystal Shard"] = {
408609,
409002,
409003,
},
["[DNT] Spawn Booterang"] = {
408610,
},
["Sturdy Deepflayer Scute"] = {
408612,
},
["Challenge Participant"] = {
408615,
},
["10.1 Underground - Campaign - Ch 6 - Sabellian Seated COSMETIC (SMART)"] = {
408617,
},
["[DNT] Spawn Credit Trigger"] = {
408618,
411999,
},
["Scorching Roar"] = {
408620,
408624,
},
["Fractured Crystalspine Quill"] = {
408625,
408903,
},
["Winds of Life"] = {
408626,
},
["Igneous Shalewing"] = {
408627,
},
["Water Nova [DNT]"] = {
408628,
},
["[DNT] Whelp Dash"] = {
408629,
408759,
},
["[DNT] Test Sound Shadowflame Bolt"] = {
408630,
408720,
408721,
},
["Drakeforged Magma Charm"] = {
408631,
409096,
},
["Emerald Restraint"] = {
408632,
},
["Time Rifts"] = {
408633,
},
["Return to the Reservoir"] = {
408634,
},
["-"] = {
408638,
},
["Stirring Twilight Ember"] = {
408641,
408644,
409067,
},
["Able To Boost Aura"] = {
408642,
},
["The Reconciler"] = {
408645,
},
["(DNT) Stun, No Casting, No Fall Dmg"] = {
408646,
1312169,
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
["Lifting Rock Weight"] = {
408656,
},
["Q06a - Spot 3 - Despawn Clones"] = {
408657,
},
["Able To Drift Aura"] = {
408658,
},
["Ride Aura Seat 1 - For Wrathion"] = {
408662,
},
["[DNT] Ping Wrathion - Mount Up"] = {
408663,
},
["[DNT] Ping Sabellian - Mount Up"] = {
408664,
},
["Charring Embers"] = {
408665,
453122,
453338,
},
["Ride Aura Seat 1 - For Sabellian"] = {
408666,
},
["[DNT] Flag Remaining NPE Tutorial Complete"] = {
408669,
},
["Q07b - Start, Spawn Bait"] = {
408672,
},
["Calefaction"] = {
408673,
408674,
},
["Iron Guard"] = {
408676,
408677,
},
["Drop Chest [DNT]"] = {
408679,
},
["Minor Find - Bunny Visual [DNT]"] = {
408704,
},
["[DNT] Barrier"] = {
408705,
1314278,
1314279,
},
["[DNT] Channel to Artifact Bunny"] = {
408706,
},
["Fire Missiles to Shadowflame Vial [DNT]"] = {
408707,
408708,
},
["[DNT] Points Full Ping"] = {
408709,
411989,
},
["Brul Stomp"] = {
408710,
},
["Splintered Flames"] = {
408712,
408713,
408714,
},
["Splintered Shadow"] = {
408715,
408716,
408717,
},
["[DNT] Open Treasure Chest"] = {
408722,
408733,
411563,
},
["Q07b - Placed Bait Invis Aura"] = {
408723,
},
["[DNT] Test Sound Shadowflame Channel Omni"] = {
408724,
},
["[DNT] Test Sound Shadowflame Nova Heavy"] = {
408725,
},
["[DNT] Test Sound Shadowflame Channel Beam"] = {
408726,
},
["[DNT] Test Sound Shadowlava Channel Beam"] = {
408727,
},
["[DNT] Test Sound Shadowlava Nova Heavy"] = {
408728,
},
["[DNT] Test Sound Shadowlava Channel Omni"] = {
408729,
},
["[DNT] Test Sound Shadowlava Bolt"] = {
408731,
408732,
408734,
},
["Collecting Paper"] = {
408735,
},
["Seething Fury"] = {
408737,
408757,
},
["Why Would You Jump Off Here?"] = {
408739,
408741,
},
["Paradox"] = {
408742,
413564,
414916,
417543,
417792,
},
["Assistant Archeologist"] = {
408745,
415914,
417676,
422161,
422694,
},
["Update Phases / Zone Auras - Nearby Units"] = {
408748,
},
["Mrrrgle Shrrlt"] = {
408749,
},
["Seething Potential"] = {
408754,
},
["[DNT] Ignara Teleport to Kagni"] = {
408756,
},
["Crimson Flight"] = {
408760,
},
["Ruby Exhaustion"] = {
408761,
},
["Volcanic Totem"] = {
408767,
408786,
1228141,
1228162,
1230340,
1242036,
1262041,
},
["Flash of Inspiration"] = {
408770,
408773,
},
["Cave Scorpions"] = {
408771,
408803,
408810,
},
["Ignition Rush"] = {
408775,
},
["Stop Observing"] = {
408780,
},
["Q09/Q10 - Exit Clones - Event"] = {
408781,
},
["Ashkandur, Fall of the Brotherhood"] = {
408790,
408791,
},
["Scareloc Viz Aura [DNT]"] = {
408792,
},
["Snail Snacks"] = {
408794,
},
["[DNT] Sarkareth's Oathbinder"] = {
408796,
},
["Snail Stuffing!"] = {
408797,
415048,
},
["Lava Pulse"] = {
408798,
408799,
},
["Afflicted"] = {
408800,
409406,
410498,
},
["[DNT] Channel to Totem"] = {
408812,
},
["Djaruun, Pillar of the Elder Flame"] = {
408815,
408832,
408836,
},
["Scareloc Trigger [DNT]"] = {
408816,
},
["Tunneling Rockborer [DNT]"] = {
408823,
408826,
},
["Ride Rickshaw"] = {
408827,
},
["[DNT] Near Spores"] = {
408829,
},
["Tunneling Crash"] = {
408830,
},
["[DNT] Summon Glowspore"] = {
408837,
},
["Mistie's Mana Mist"] = {
408842,
},
["Cosmetic RP"] = {
408843,
412141,
412142,
412143,
412144,
412145,
412203,
412204,
412243,
412481,
412696,
412728,
412883,
},
["[DNT] Summon Drums"] = {
408844,
},
["[DNT] Spore Loc Kill Credit"] = {
408845,
},
["Q11 - Cancel Spells"] = {
408846,
},
["Fungal Pollen"] = {
408847,
408848,
},
["Ping Controller DONT USE ME"] = {
408849,
},
["Create Artifact Loot [DNT]"] = {
408852,
433090,
433091,
},
["Absolute Faith"] = {
408853,
410183,
},
["Create Red Herring loot [DNT]"] = {
408854,
},
["Shadow Missiles to Shadowflame Vial [DNT]"] = {
408859,
408860,
},
["Fire to Shadowflame Vial Missiles [DNT]"] = {
408861,
408862,
408863,
},
["Shadow to Shadowflame Vial Missiles [DNT]"] = {
408864,
408865,
408866,
},
["Collation Station"] = {
408867,
408868,
408943,
},
["Scanning..."] = {
408869,
},
["Voraxian Ping (DNT)"] = {
408870,
},
["[DNT] Aberrus - Sound Reducer - Sconce/Tank Volume Reduction"] = {
408871,
},
["Stimulant Boost"] = {
408872,
},
["Zaralek Cavern World Quests"] = {
408876,
},
["Tissue Sample"] = {
408886,
},
["Rock Toss"] = {
408888,
424328,
465337,
465338,
},
["Sterilization"] = {
408900,
},
["Concussive Flame"] = {
408901,
408904,
},
["[DNT] Drums Visual"] = {
408902,
},
["[DNT] Cast Summon Drums"] = {
408905,
},
["Ride Mr. Shadow's Stagecoach"] = {
408907,
409565,
},
["[DNT] Hold Potion"] = {
408908,
},
["[DNT] Excavation All Cooldown"] = {
408909,
},
["[DNT] Ping Wrathion's Mount - Start Flight Path"] = {
408910,
},
["Elder Magma Lure"] = {
408912,
408913,
408919,
},
["[DNT] Spore Loc Found"] = {
408914,
},
["Magma Lure"] = {
408915,
},
["Play Feral Hide Drums"] = {
408918,
},
["[DNT] Power Stack Test + Credit Tracker"] = {
408922,
},
["Twin Flames"] = {
408923,
408927,
409647,
409648,
},
["[DNT] Reverse Cast Ride Seat 1 - Wrathion"] = {
408925,
},
["Corrupted Flames"] = {
408929,
408931,
408933,
470226,
1257542,
},
["Incinerating Flames"] = {
408930,
408932,
408934,
},
["[DNT] Random Event Cooldown"] = {
408935,
},
["Earth Warder's Recovery"] = {
408937,
},
["Garram's Measured Quickness"] = {
408938,
},
["[DNT] Reverse Cast Ride Seat 1 - Sabellian"] = {
408941,
},
["Scan Complete"] = {
408942,
},
["Enter Prototype 02 (DNT)"] = {
408945,
},
["Cleansing Breath"] = {
408946,
408947,
408957,
},
["Roggy"] = {
408949,
},
["Scan Me [DNT]"] = {
408951,
},
["[DNT] Push Loot: Hearthstone"] = {
408952,
},
["[DNT] Hold Raw Gems"] = {
408954,
},
["Calm Gumm"] = {
408958,
},
["Taking Candle"] = {
408963,
408965,
425110,
428568,
},
["Fanilly's Beautiful Inspiration"] = {
408964,
},
["Sabellian Ch2 bridge to Ch3 Event"] = {
408968,
},
["Dragon Bolt"] = {
408970,
},
["Q09 - Market Event"] = {
408974,
},
["Obsidian Gladiator's Slitherdrake"] = {
408977,
},
["Q09 - Market Crystal Drop"] = {
408978,
408979,
408982,
},
["Q09 - Market - Kill Credit"] = {
408981,
},
["Underlight Harmony"] = {
408983,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 1 [DNT]"] = {
408986,
},
["10.1 - Aura Stacks - FOR TESTING ONLY - pt 2 [DNT]"] = {
408990,
},
["Q09 - Myrrit - Kill Credit"] = {
408997,
409424,
409430,
409431,
},
["[DNT] Summon Rock Viper"] = {
408998,
},
["Kill Credit - Blue Racer Won"] = {
408999,
},
["Dummy Spell Event"] = {
409006,
},
["Q09 - Boxers - Fight Offer Ping"] = {
409008,
},
["[DNT] Holding Shovel"] = {
409015,
},
["Infected Slop"] = {
409018,
409042,
},
["Earthquake Unearthed"] = {
409019,
},
["Rambling with Rupert - WQ [DNT]"] = {
409020,
409021,
},
["Kill Credit - Teal Racer Won"] = {
409025,
},
["Kill Credit - Roggy Racer Won"] = {
409027,
},
["Kill Credit - Orange Racer Won"] = {
409028,
},
["Niffen Emergence"] = {
409029,
},
["Niffen Submerging"] = {
409031,
},
["Vicious War Snail"] = {
409032,
409034,
},
["[DNT]Worldstate checker"] = {
409033,
},
["Smelling Danger"] = {
409035,
},
["Displacement Bolt"] = {
409036,
409037,
410737,
410776,
},
["Congealed Mass"] = {
409041,
410357,
410360,
410361,
},
["Threat Ping [DNT]"] = {
409043,
1283315,
},
["Distorted Reality"] = {
409044,
},
["Q06a - Abandon Cancels"] = {
409046,
},
["[DNT] Reset Myrrit to Entrance"] = {
409047,
},
["[DNT] RP"] = {
409048,
},
["Rescuing Wrathion"] = {
409049,
},
["Q06a - Rescue Wrathion"] = {
409050,
},
["[DNT] Pick Up Object"] = {
409053,
409055,
409061,
409118,
409695,
411998,
},
["Seeping Lava"] = {
409058,
},
["Potion of Healing"] = {
409065,
},
["[DNT] Invisibility Channel"] = {
409072,
},
["Loamm Niffen Valuable"] = {
409074,
},
["Twilight Celerity"] = {
409077,
},
["[DNT] Whelp - Race - Black - Start - 001"] = {
409083,
},
["[DNT] Hold Up Shovel"] = {
409085,
},
["Kilnmaster's Warm Gratitude"] = {
409087,
},
["Q06a - Skip Ending RP"] = {
409088,
},
["Mastery: Hand of Light"] = {
409089,
},
["Momento of Rekindled Bonds"] = {
409092,
},
["Magma Volley"] = {
409095,
},
["Crystalline Summons"] = {
409110,
},
["Q07a - Conditional POI Aura - Relic 3"] = {
409111,
},
["Q07a - Conditional POI Aura - Relic 1"] = {
409112,
},
["Kill Credit: Objective Complete - AoE [DNT]"] = {
409116,
},
["Burning Candle"] = {
409119,
},
["[DNT] Summon Muster"] = {
409122,
},
["[DNT] Cast Summon Muster"] = {
409124,
},
["Honorary Explorer's Compass"] = {
409125,
},
["Play Scene PH [DNT]"] = {
409130,
409131,
409162,
409178,
409180,
409182,
409208,
},
["[DNT] Holding Cloth"] = {
409132,
},
["Play RTC: 10.1 - Campaign - C2 - RTC C (YGR) [DNT] - PH"] = {
409134,
},
["Rossmar's Dignified Generosity"] = {
409136,
},
["Q06a - Player Opening Invis"] = {
409137,
},
["Wild Pestilence"] = {
409139,
409183,
},
["[DNT] Cancel Stun"] = {
409141,
},
["Play RTC: 10.1 - Campaign - C2 - RTC A (YGR) [DNT] - PH"] = {
409146,
},
["Niffen Diggin' Mitts"] = {
409147,
},
["Play RTC: 10.1 - Campaign - C2 - RTC B (YGR) [DNT] - PH"] = {
409148,
},
["Alex Test"] = {
409155,
},
["[DNT]Golem Clickable"] = {
409156,
},
["Q05 - Abandon Spell"] = {
409159,
413700,
},
["Bashful Treats"] = {
409167,
409176,
409181,
},
["Tricky Treats"] = {
409168,
409203,
409204,
},
["Niffen Diggin' Mits [DNT]"] = {
409169,
},
["Brulee Treats"] = {
409171,
409200,
409201,
},
["Roggy Treats"] = {
409173,
409206,
409207,
},
["Consuming Dark"] = {
409177,
418134,
},
["[DNT] Kill Credit Ping"] = {
409179,
464738,
465359,
},
["Anim [DNT]"] = {
409186,
409202,
445170,
1216065,
1216103,
1216106,
1247561,
1279945,
1279947,
},
["Q02 - Abandon/Complete"] = {
409187,
},
["Elemental Overdrive"] = {
409190,
},
["Totem - Periodic Energize Demon Creator [DNT]"] = {
409192,
},
["Q06a - Cancel Invis Phase"] = {
409194,
},
["Riverbed - Major Find - Clear All + Despawn [DNT]"] = {
409195,
},
["Frost Infused"] = {
409196,
409198,
410674,
},
["Q06a - Player Opening Invis Aura"] = {
409197,
},
["Cosmetic - Stealth [DNT]"] = {
409199,
},
["Cosmetic - Conversation [DNT]"] = {
409205,
},
["Ping Snail"] = {
409209,
409344,
409376,
409380,
},
["Q06 - Accept Spell"] = {
409210,
409211,
409212,
411247,
411248,
},
["Azure Bolt"] = {
409216,
},
["Azure Prowess"] = {
409217,
},
["Bestow Ancient Memories"] = {
409218,
412255,
},
["[DNT] Room Screen Effect"] = {
409219,
409220,
409221,
},
["[DNT]Conduit Stalker Top Visual Aura"] = {
409222,
},
["Reclaimed Gauntlet Chassis"] = {
409224,
},
["Ch04 - Everyone Go [DNT]"] = {
409225,
},
["Leeching Power"] = {
409226,
},
["Cosmetic - Defender Spawn [DNT]"] = {
409227,
},
["Shalasar's Guidance - Orbs"] = {
409229,
},
["Set Quest"] = {
409236,
1234872,
},
["[DNT] Near Deephollow Lake"] = {
409237,
},
["Retrieve Head"] = {
409244,
414972,
414980,
414981,
},
["Drop Head"] = {
409245,
},
["[DNT] Lifting"] = {
409246,
},
["Generic Blocker Aura [DNT]"] = {
409247,
460442,
464327,
},
["[DNT] Cave C Safety"] = {
409248,
409252,
},
["Head Respawn Trigger[DNT]"] = {
409253,
},
["Scareloc Quest Aura [DNT]"] = {
409254,
},
["[DNT] First Trip to Races"] = {
409255,
},
["Magmaclaw Lure"] = {
409257,
409265,
409269,
409296,
},
["Extinction Blast"] = {
409260,
409261,
409266,
409268,
410901,
414300,
416259,
419278,
419279,
419282,
},
["Personal Detection Area Trigger [DNT]"] = {
409262,
},
["Retrieve Sphere"] = {
409264,
},
["Motes of Possibility"] = {
409267,
409274,
419934,
419954,
},
["Rending Earthspikes"] = {
409283,
409287,
409288,
409297,
409590,
410903,
},
["Researchers Under Fire"] = {
409284,
},
["Spray Tutorial [DNT]"] = {
409289,
},
["[DNT] Cursed"] = {
409290,
},
["[DNT] Magma Puddle"] = {
409294,
},
["Recharge Vigor"] = {
409295,
409302,
},
["Lingering Shadows"] = {
409299,
},
["Aberrus Entrance RP Conversation Scene 12"] = {
409300,
},
["Drop Sphere"] = {
409301,
},
["Sphere Respawn Trigger[DNT]"] = {
409303,
},
["[DNT] Zaralek Cavern - Ambience Controller for Loamm"] = {
409305,
},
["Blazing Beak"] = {
409307,
},
["Deepflayer Lure"] = {
409308,
409309,
},
["Q09 - Start Drogboxer Sparring"] = {
409310,
},
["Start Excavation Ping (DNT)"] = {
409312,
435221,
435226,
},
["Raze the Earth"] = {
409313,
},
["[DNT] Channel to Major Find"] = {
409314,
},
["Stop Excavation Ping (DNT)"] = {
409316,
},
["Test Kill Credit Spell [DNT]"] = {
409318,
},
["Observation Mode"] = {
409319,
},
["Drop Arm"] = {
409321,
},
["Retrieve Arm"] = {
409322,
},
["Arm Respawn Trigger[DNT]"] = {
409323,
},
["[DNT] Smelly Location Agrul Dig"] = {
409327,
},
["Volatile Shadowflame"] = {
409328,
},
["Reactive Hide"] = {
409329,
410256,
},
["Nature Infused"] = {
409332,
409334,
409384,
},
["Shadow Infused"] = {
409340,
409341,
410653,
},
["Holy Infused"] = {
409342,
409343,
410680,
},
["Scareloc Spawn Viz [DNT]"] = {
409345,
},
["Deepflayer's Tenacity"] = {
409347,
},
["Reset Position"] = {
409350,
},
["Obsidian Combatant's Cloth Goggles"] = {
409351,
},
["Flaming Wings"] = {
409352,
409358,
409363,
},
["Obsidian Combatant's Leather Goggles"] = {
409353,
},
["Tidewaters"] = {
409354,
462424,
462425,
},
["Obsidian Combatant's Mail Goggles"] = {
409355,
},
["Obsidian Combatant's Plate Goggles"] = {
409356,
},
["[DNT] Buzzing Orbs charge"] = {
409357,
},
["In the Attunement Location [DNT]"] = {
409360,
},
["10.1.5 Warlock Expansion - Darkmoon Faire Teleport [DNT]"] = {
409366,
},
["Restored"] = {
409369,
423447,
},
["Ready to Sweat"] = {
409370,
},
["Border Check"] = {
409371,
409586,
409588,
},
["Disrupt Earth"] = {
409373,
409415,
},
["Collapsing Earth"] = {
409377,
},
["Shadow and Flame"] = {
409385,
410808,
1221620,
1221634,
1221647,
1221695,
1221698,
1221746,
1221747,
1221831,
1222390,
},
["Lifting Weights"] = {
409389,
431718,
},
["Swelling Rain"] = {
409391,
},
["Push Conversation [DNT]"] = {
409392,
},
["Seismic Clap"] = {
409398,
},
["Shadow Power [DNT]"] = {
409399,
},
["Flame Power [DNT]"] = {
409400,
},
["Fiery Meteor Timer [DNT]"] = {
409401,
},
["Coalescing Void Timer [DNT]"] = {
409402,
},
["Rock Candy-Fueled Frenzy!"] = {
409410,
},
["Searching Through Myrrit Treasure (DNT)"] = {
409419,
409421,
409426,
},
["Searching Treasure"] = {
409420,
409422,
409427,
},
["Searching Through Bag - Crystal Drop (DNT)"] = {
409425,
},
["The Silent Star"] = {
409434,
409600,
410762,
},
["Searing Ichor"] = {
409437,
},
["The Voice Beckons"] = {
409442,
},
["Voice of the Silent Star"] = {
409443,
411780,
},
["Pyroclastic Smash"] = {
409445,
},
["Inside Tank [DNT]"] = {
409446,
},
["Power Beyond Imagination"] = {
409447,
},
["Usurped from Beyond"] = {
409449,
},
["[DNT] Spellvis for Staff"] = {
409452,
},
["Leave Area Reset [DNT]"] = {
409454,
},
["Q09 - Boxers - Cancel Conversation"] = {
409458,
},
["Q09 - Classroom - Cancel Conversation"] = {
409460,
},
["Q09 - Market - Cancel Conversation"] = {
409461,
},
["Reinforced Defenses"] = {
409462,
},
["Cursed Spirit"] = {
409465,
},
["DNT - Loamm Niffen - Rank 19 Unlock Quest"] = {
409466,
},
["Poisoned Spirit"] = {
409470,
},
["Drake Helms"] = {
409471,
},
["Diseased Spirit"] = {
409472,
},
["Lava Purge"] = {
409473,
409474,
409476,
},
["Afflicted Soul"] = {
409475,
409489,
1306913,
},
["Fury of Fyrakk"] = {
409477,
409486,
409498,
409501,
410090,
410091,
410092,
},
["Inspired Word"] = {
409479,
},
["Poisoned Edges"] = {
409483,
409587,
},
["Convo [DNT]"] = {
409484,
409485,
447147,
447163,
},
["Retrieving..."] = {
409487,
409516,
409517,
414438,
414510,
414519,
415332,
415333,
415334,
417278,
419129,
427545,
428174,
428228,
428235,
428237,
},
["Loamm Niffen Insignia"] = {
409490,
409643,
411580,
425591,
},
["Cosmetic - Sleep Zzz - Very Small Zs - Snail"] = {
409491,
},
["Afflicted Cry"] = {
409492,
},
["Void Dissipation"] = {
409496,
409505,
},
["[DNT] Spellvis for Ruby Observer"] = {
409497,
},
["[DNT] Spellvis for Hood"] = {
409500,
},
["Darkflame Embers"] = {
409502,
},
["[DNT] Spellvis for Shoulders"] = {
409506,
},
["[DNT] Aura: Combat Phase"] = {
409508,
409556,
},
["Placing Candle"] = {
409509,
409548,
},
["Ride Chopper"] = {
409511,
409795,
},
["Reliquary Access"] = {
409513,
},
["[DNT]Incense Herbs Aura"] = {
409514,
},
["Carrying Scareloc Parts"] = {
409518,
},
["[DNT]Incense Herbs"] = {
409523,
},
["[DNT]Incense Slime Kill Credit and Aura Cancel"] = {
409529,
},
["FX Test Shader [DNT]"] = {
409531,
422531,
1249816,
},
["[DNT] Enable Repair"] = {
409533,
},
["Assemble Scareloc [DNT]"] = {
409536,
},
["Place Me (DNT)"] = {
409546,
},
["Lustrous Scaled Drums"] = {
409555,
},
["Hide-Bound Drums"] = {
409557,
},
["Crushing Onslaught"] = {
409558,
414075,
},
["Temporal Wound"] = {
409560,
409722,
409992,
409993,
409994,
},
["Boulder Visual"] = {
409577,
},
["Lock Cancel Preload"] = {
409591,
},
["Fire Element Beam"] = {
409594,
410331,
410339,
410343,
},
["Crumbling Facade"] = {
409595,
409596,
409597,
409598,
},
["Ensemble: Ornate Black Dragon Labwear"] = {
409603,
},
["Soulrip"] = {
409604,
},
["Soulreave"] = {
409605,
409836,
},
["Soulripper"] = {
409606,
},
["Teleport: Azmerloth"] = {
409609,
},
["Teleport: Tyrhold Reservoir"] = {
409610,
},
["Vantus Rune: Echo of Neltharion"] = {
409617,
409618,
411490,
411491,
411536,
411537,
},
["Vantus Rune: Kazzara, the Hellforged"] = {
409619,
409620,
411469,
411470,
411471,
411507,
411513,
},
["Vantus Rune: Shadowflame Elemental"] = {
409621,
409622,
411476,
411477,
411514,
411515,
},
["Vantus Rune: The Forgotten Experiments"] = {
409623,
409624,
411478,
411479,
411516,
411517,
},
["Vantus Rune: Zaqali Invasion"] = {
409625,
409626,
411480,
411481,
411523,
411526,
},
["Vantus Rune: Rashok"] = {
409627,
409628,
411483,
411485,
411527,
411528,
},
["[DNT] World Generic Dismount Pulse"] = {
409631,
},
["Pulverizing Exhalation"] = {
409633,
409634,
409635,
409642,
409667,
409875,
417484,
},
["Vantus Rune: The Vigilant Steward, Zskarn"] = {
409637,
409638,
411486,
411487,
411530,
411532,
},
["Vantus Rune: Magmorax"] = {
409639,
409640,
411488,
411489,
411534,
411535,
},
["Vantus Rune: Scalecommander Sarkareth"] = {
409641,
409644,
411492,
411493,
411538,
411539,
},
["Fires of Fel"] = {
409645,
},
["Expedition Compensation"] = {
409646,
},
["Brewing..."] = {
409650,
438979,
},
["Umbrafire Embers"] = {
409652,
},
["Attune Item Tracker"] = {
409653,
},
["Attune Item Poker"] = {
409655,
409656,
},
["Smelly Disturbed Dirt [DNT]"] = {
409657,
},
["Attune Item Ping (DNT)"] = {
409661,
409662,
409663,
},
["Scrying Mode"] = {
409668,
431142,
},
["Black Dragon's Roar"] = {
409670,
409673,
409674,
},
["Chrono Ward"] = {
409676,
409678,
},
["Holy Infusion"] = {
409681,
414214,
},
["Enchant Fire"] = {
409683,
},
["Essence of Frost"] = {
409684,
},
["Shadow Freeze"] = {
409685,
411579,
},
["Enchant Frost"] = {
409686,
},
["Essence of Shadow"] = {
409688,
},
["Enchant Shadow"] = {
409690,
},
["Patient Tactician"] = {
409692,
409729,
},
["Molten Empowerment"] = {
409696,
},
["[DNT]Incense Crystals"] = {
409700,
},
["[DNT]Incense Crystals Aura"] = {
409702,
},
["Dreadfire Breath"] = {
409703,
409704,
},
["Toss!"] = {
409707,
},
["Fury of Ruvaraad"] = {
409708,
},
["Fire Cast [DNT]"] = {
409709,
},
["Researchers Under Fire Tier 4 Weekly Reward Tracker"] = {
409710,
},
["Earth Cast [DNT]"] = {
409712,
},
["Researchers Under Fire Tier 3 Weekly Reward Tracker"] = {
409714,
},
["Researchers Under Fire Tier 2 Weekly Reward Tracker"] = {
409715,
},
["Researchers Under Fire Tier 1 Weekly Reward Tracker"] = {
409716,
},
["Q09 - End Drogboxer Sparring"] = {
409717,
},
["[DNT] Spell Fizzle"] = {
409718,
},
["Aggro Aura"] = {
409719,
},
["[DNT] Enchant Hat"] = {
409720,
},
["Incantation of Freedom"] = {
409721,
},
["Dustmonger's Spell Safety"] = {
409723,
},
["Rite of Ruvaraad"] = {
409725,
},
["Summon Elusive Deepflayer"] = {
409726,
},
["Summon Elusive Stoneclaw"] = {
409727,
},
["Summon Elusive Crystalscale Stonecleaver"] = {
409728,
},
["Summon Elusive Viper"] = {
409730,
409740,
},
["[DNT] Defender Aura"] = {
409732,
},
["Summon Elusive Lavafang"] = {
409733,
},
["Summon Elusive Magma Cobra"] = {
409734,
},
["Emberthal Defender"] = {
409735,
412541,
},
["Summon Elusive Deepstrider"] = {
409736,
},
["Summon Elusive Colossal Deepstrider"] = {
409739,
},
["Summon Elusive Shalefang"] = {
409741,
},
["Summon Elusive Sulfurstrider"] = {
409742,
},
["Summon Elusive Colossal Sulfurstrider"] = {
409743,
},
["Razing Tempest"] = {
409745,
409747,
},
["Shadow Word: Perfidy"] = {
409746,
},
["Frenzied Attack"] = {
409756,
},
["Shattering Attack"] = {
409757,
},
["Riding Homing Copter"] = {
409764,
409770,
},
["Infirmity"] = {
409765,
458036,
458219,
},
["[DNT] Agrul Dig"] = {
409767,
},
["[DNT] Wearing Glasses"] = {
409771,
},
["Glacial Temper"] = {
409772,
411551,
},
["[DNT] Throw Seeds"] = {
409773,
},
["Obsidian Shards"] = {
409776,
},
["[DNT] Book Visual"] = {
409777,
},
["[DNT] Hold Magnifying Glass"] = {
409790,
},
["Volcanic Strength"] = {
409833,
},
["Impish Instincts"] = {
409835,
},
["Medical Wrap Kit"] = {
409839,
409923,
},
["Draconic Phial Cauldron Tracker (DNT)"] = {
409840,
409871,
},
["Drop Potion (DNT)"] = {
409841,
},
["Drop Fire Candle (DNT)"] = {
409844,
},
["Drop Rock (DNT)"] = {
409845,
},
["Blazing Shards"] = {
409848,
},
["Frostfield"] = {
409850,
413440,
440747,
440759,
455090,
},
["Too Hot to Handle"] = {
409873,
},
["Recrimination"] = {
409877,
},
["Pulverizing Creations"] = {
409879,
409882,
409883,
409884,
},
["Stone Dispersion"] = {
409881,
409969,
},
["Rending Stomp"] = {
409885,
},
["[DNT] Smell-o-vision"] = {
409886,
},
["[DNT] Teleport for Vault failsafe 2"] = {
409887,
},
["Scridorsa's Smelly Ingenuity"] = {
409888,
},
["Blazing Shadowflame Cinder"] = {
409891,
},
["Essence Gathering"] = {
409896,
},
["Player"] = {
409897,
417800,
},
["Buff 1 [DNT]"] = {
409901,
},
["Buff 2 [DNT]"] = {
409902,
},
["Buff 3 [DNT]"] = {
409903,
},
["Thing Catcher"] = {
409912,
409926,
434664,
},
["Medical Wrap Kit - First Aid"] = {
409915,
},
["Stunning Attack"] = {
409921,
},
["Dimensional Puncture"] = {
409927,
409937,
409939,
411224,
},
["[DNT] Burrow and Teleport"] = {
409948,
},
["Push Loot [DNT]"] = {
409950,
421100,
421108,
421113,
421114,
421116,
421117,
425764,
1217832,
1231802,
1249048,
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
1265413,
1269188,
},
["Flame's Fury"] = {
409964,
},
["[DNT] Neltharion Stats"] = {
409970,
},
["Inferno's Rage"] = {
409973,
409975,
409980,
},
["Ride to Tal'Gurub"] = {
409982,
409985,
409986,
413838,
},
["Symbolic Victory"] = {
409987,
457062,
457167,
},
["Player Abandon"] = {
409989,
440972,
1269063,
},
["Flag Hat Negotiation Step 1 Complete [DNT]"] = {
409991,
},
["[DNT] Holding Fishing Rod"] = {
409995,
},
["[DNT] Practice Cast"] = {
409997,
},
["[DNT] Successful Cast"] = {
409998,
},
["[DNT] Burrow and Teleport 2"] = {
410000,
},
["Soulfang Infusion"] = {
410007,
},
["Scrybbil's Wonderful Wanderlust"] = {
410017,
},
["Primal Fracture"] = {
410018,
},
["Natural Celerity"] = {
410022,
},
["Umbral Incantation"] = {
410024,
411708,
},
["Annulment"] = {
410031,
},
["Energy [DNT]"] = {
410066,
},
["Aiding the Accord - Cave - Quest Complete [DNT]"] = {
410067,
},
["Aiding the Accord - Suffusion - Quest Complete [DNT]"] = {
410068,
},
["Aiding the Accord - Researchers - Quest Complete [DNT]"] = {
410069,
},
["Unleash Shadowflame"] = {
410070,
},
["Path of the Freebooter"] = {
410071,
},
["Shadowflame Energy"] = {
410073,
410075,
410077,
410084,
},
["Path of Festering Rot"] = {
410074,
},
["Path of the Earth-Warder"] = {
410078,
},
["Path of Wind's Domain"] = {
410080,
},
["Soulfang Vitality"] = {
410082,
},
["Vacuum Dissonance"] = {
410087,
410088,
},
["Dinn's Drum"] = {
410127,
},
["Drink Drogbar"] = {
410128,
},
["Midnight At The Faire"] = {
410129,
},
["Tom"] = {
410130,
},
["Researchers Wheel Barrow"] = {
410132,
},
["Thrown Mug"] = {
410133,
},
["Timeline Protection"] = {
410134,
410136,
410314,
410316,
414330,
414332,
414333,
414363,
414365,
414654,
414655,
},
["Phiary's Fiery Stew"] = {
410135,
},
["Lost Dragonscale"] = {
410137,
410148,
},
["Crushing Advance"] = {
410138,
411639,
411703,
},
["[DNT] Eat Stew"] = {
410141,
},
["[DNT] Horseman Cackle"] = {
410143,
410146,
},
["Rescue credit [DNT]"] = {
410149,
},
["[DNT] Control Aura"] = {
410150,
},
["[DNT] Cancel Control Aura"] = {
410151,
},
["Flag Player can see Hat in Vendor [DNT]"] = {
410152,
},
["Shadowflame Spirit"] = {
410153,
410159,
},
["10.1 Zaralek - Glimmerogg - Drogbar - Carry Torch (MDE)"] = {
410154,
},
["[DNT] Capture Mode"] = {
410155,
},
["Flag Hat Negotiation Step 2 Complete [DNT]"] = {
410157,
},
["Flag Hat Negotiation Step 3 Complete [DNT]"] = {
410158,
},
["[DNT] Hold Grub"] = {
410160,
},
["[DNT] Throw Cage - Default"] = {
410161,
},
["[DNT] Myrrit Ride Vehicle"] = {
410162,
410171,
},
["[DNT] Hold Snail"] = {
410164,
},
["[DNT] Myrrit Guardian"] = {
410165,
},
["[DNT] Quit Throw Mode"] = {
410166,
},
["[DNT] Hold Root"] = {
410168,
},
["[DNT] Hot Head"] = {
410170,
},
["Molten Ritual"] = {
410172,
410177,
410178,
411205,
412264,
412287,
},
["Impending Collapse"] = {
410179,
410375,
410376,
410377,
410379,
410380,
410382,
410383,
410385,
410386,
410388,
410389,
410390,
410391,
410392,
410393,
410395,
410396,
410397,
410398,
410399,
410400,
410401,
410402,
410403,
410404,
410405,
},
["[DNT] Myrrit Interact"] = {
410180,
},
["Allowed in Caves [DNT]"] = {
410181,
},
["Cave Escape"] = {
410184,
},
["Eject Player [DNT]"] = {
410185,
},
["Curious Top Hat"] = {
410186,
410192,
},
["[DNT] Oathbinder"] = {
410197,
},
["Ice Element Beam"] = {
410198,
410337,
410340,
410341,
},
["Earth Element Beam"] = {
410203,
410329,
410330,
410336,
},
["Air Element Beam"] = {
410204,
410335,
410338,
410342,
},
["Glimmerogg Timeshare Voucher"] = {
410206,
},
["[DNT] Cudgel Screenshake"] = {
410208,
},
["Death Plane [DNT]"] = {
410210,
410212,
411009,
411010,
424149,
424151,
},
["Start Dig [DNT]"] = {
410211,
},
["[DNT] Wallclimb Indicator Visual"] = {
410213,
410237,
},
["Myrrit's Dig Buddy"] = {
410214,
},
["Burrow with Player [DNT]"] = {
410215,
},
["Earthen Tenacity"] = {
410218,
},
["Shadowflame Power [DNT]"] = {
410221,
},
["Gloom Conflagration Timer [DNT]"] = {
410222,
},
["[DNT] Test Spell for Area Fill"] = {
410224,
},
["Shadowed Immolation"] = {
410226,
},
["Hellsteel Impact Buckler"] = {
410229,
455213,
},
["Ponzo's Cream"] = {
410242,
410281,
},
["Shattered Mind"] = {
410246,
410833,
},
["Master Shepherd"] = {
410248,
410259,
},
["Radiant Barrier"] = {
410249,
414493,
415828,
1248847,
1248865,
1249595,
1261023,
},
["Perilous Fate"] = {
410253,
439606,
},
["Overlord"] = {
410260,
1281364,
1281365,
},
["Agonizing Refreshment"] = {
410267,
468484,
},
["[DNT] Spellvis for Spectral State"] = {
410268,
},
["Horse-sized Duck Dummy"] = {
410269,
},
["Clinging Void"] = {
410270,
410271,
1257597,
1257599,
1257602,
1257604,
1257610,
},
["Summon Drogbar Helper"] = {
410273,
410274,
410282,
410283,
},
["Lump of Flesh"] = {
410277,
410279,
410286,
1257612,
1257616,
1257720,
},
["Sniffing Mouse"] = {
410280,
},
["By the Horns"] = {
410284,
},
["Tear Off"] = {
410285,
410287,
1257617,
1257724,
1257913,
},
["Clacking Claw"] = {
410288,
465735,
},
["Hauling Chains"] = {
410299,
},
["Alpha Channel"] = {
410300,
410826,
},
["Bloodforged Armor"] = {
410301,
410305,
},
["Crystal Cargo"] = {
410306,
},
["[DNT] Personal Aura Test"] = {
410312,
},
["[DNT] Submerge"] = {
410313,
},
["[DNT] Personal Aura A"] = {
410317,
},
["Spellwarden"] = {
410320,
},
["Glutinous Glitterscale Glob"] = {
410322,
410323,
},
["Glutinous Glitterscale"] = {
410324,
},
["Carrying Baby Murloc"] = {
410325,
410378,
410384,
410744,
410796,
},
["[DNT] Personal Aura B"] = {
410326,
},
["Timeline Acceleration"] = {
410327,
410332,
410394,
414496,
414600,
},
["Throw Baby Murloc"] = {
410328,
410381,
410387,
410746,
410794,
410797,
410799,
},
["Deep Drool"] = {
410333,
},
["Gains"] = {
410345,
},
["Timeline Rejection"] = {
410349,
410356,
410359,
413976,
},
["Flaming Cudgel"] = {
410351,
410353,
410365,
410369,
410371,
},
["Stretch Time"] = {
410352,
410355,
413924,
414356,
},
["Wild Attunement"] = {
410354,
410406,
},
["[DNT] Personal Trainer Visual"] = {
410363,
},
["[DNT] Unearth Tablet"] = {
410366,
410367,
410368,
},
["Summon Shards [DNT]"] = {
410372,
},
["Weep"] = {
410374,
},
["Timeline Boon"] = {
410407,
410411,
410413,
410415,
410416,
},
["Start Dig: Puzzle 24 [DNT]"] = {
410408,
410410,
},
["Scale Block Self Ping [DNT]"] = {
410419,
},
["Remove 1 Stack: Progress + Reaction (Ping Clones+Summon) [DNT]"] = {
410420,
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
["Rest Area"] = {
410499,
},
["Despawn All Personal Phases [DNT]"] = {
410505,
},
["Catastrophic Slam"] = {
410506,
410516,
410535,
410540,
},
["Explosive Heat"] = {
410509,
451812,
},
["Relentless Torment"] = {
410511,
410515,
410517,
},
["In Personal Phase (Waiting for Clean Up) [DNT]"] = {
410512,
},
["[DNT] Time Traps Stalker - Manage Despawn Aura"] = {
410514,
},
["Fire Wand"] = {
410519,
},
["Start Dig: Puzzle 07 [DNT]"] = {
410523,
410525,
410974,
410976,
},
["Mettle"] = {
410530,
410531,
410532,
410964,
},
["Foul Fungi Fumes"] = {
410533,
},
["Falling Embers"] = {
410537,
410538,
410539,
421328,
421329,
421332,
421333,
421334,
427252,
},
["Kazzara Intro"] = {
410541,
},
["[DNT] P2 Energize"] = {
410545,
410619,
410628,
410656,
},
["[DNT] Follow - Summon - Puzzle 1"] = {
410548,
},
["[DNT] Myrrit Guardian - Puzzle 1"] = {
410549,
},
["[DNT] Follow - Summon - Puzzle 2"] = {
410550,
},
["[DNT] Follow - Summon - Puzzle 3"] = {
410551,
},
["[DNT] Myrrit Guardian - Puzzle 4"] = {
410552,
},
["[DNT] Follow - Summon - Puzzle 4"] = {
410553,
},
["[DNT] Myrrit Guardian - Puzzle 27"] = {
410554,
},
["[DNT] Myrrit Guardian - Puzzle 3"] = {
410556,
},
["[DNT] Follow - Summon - Puzzle 5"] = {
410557,
},
["[DNT] Myrrit Guardian - Puzzle 5"] = {
410558,
},
["[DNT] Follow - Summon - Puzzle 6"] = {
410560,
},
["[DNT] Myrrit Guardian - Puzzle 6"] = {
410561,
},
["[DNT] Follow - Summon - Puzzle 7"] = {
410562,
},
["[DNT] Myrrit Guardian - Puzzle 7"] = {
410563,
},
["[DNT] Follow - Summon - Puzzle 8"] = {
410564,
},
["[DNT] Follow - Summon - Puzzle 9"] = {
410565,
},
["[DNT] Follow - Summon - Puzzle 10"] = {
410566,
},
["[DNT] Follow - Summon - Puzzle 11"] = {
410567,
},
["[DNT] Follow - Summon - Puzzle 12"] = {
410568,
},
["[DNT] Follow - Summon - Puzzle 13"] = {
410569,
},
["[DNT] Follow - Summon - Puzzle 14"] = {
410570,
},
["[DNT] Follow - Summon - Puzzle 15"] = {
410571,
},
["[DNT] Follow - Summon - Puzzle 16"] = {
410572,
},
["[DNT] Follow - Summon - Puzzle 17"] = {
410573,
},
["[DNT] Follow - Summon - Puzzle 18"] = {
410574,
},
["[DNT] Follow - Summon - Puzzle 19"] = {
410575,
},
["[DNT] Follow - Summon - Puzzle 20"] = {
410576,
},
["[DNT] Follow - Summon - Puzzle 21"] = {
410577,
},
["[DNT] Follow - Summon - Puzzle 22"] = {
410578,
},
["[DNT] Follow - Summon - Puzzle 23"] = {
410579,
},
["[DNT] Follow - Summon - Puzzle 24"] = {
410580,
},
["[DNT] Follow - Summon - Puzzle 25"] = {
410581,
},
["[DNT] Follow - Summon - Puzzle 26"] = {
410582,
},
["[DNT] Follow - Summon - Puzzle 27"] = {
410583,
},
["[DNT] Follow - Summon - Puzzle 28"] = {
410584,
},
["[DNT] Myrrit Guardian - Puzzle 8"] = {
410585,
},
["[DNT] Myrrit Guardian - Puzzle 9"] = {
410586,
},
["[DNT] Myrrit Guardian - Puzzle 10"] = {
410587,
},
["[DNT] Myrrit Guardian - Puzzle 11"] = {
410588,
},
["[DNT] Myrrit Guardian - Puzzle 12"] = {
410589,
},
["[DNT] Myrrit Guardian - Puzzle 13"] = {
410590,
},
["[DNT] Myrrit Guardian - Puzzle 14"] = {
410591,
},
["[DNT] Myrrit Guardian - Puzzle 15"] = {
410592,
},
["[DNT] Myrrit Guardian - Puzzle 16"] = {
410593,
},
["[DNT] Myrrit Guardian - Puzzle 17"] = {
410594,
},
["[DNT] Myrrit Guardian - Puzzle 18"] = {
410595,
},
["[DNT] Myrrit Guardian - Puzzle 19"] = {
410596,
},
["[DNT] Myrrit Guardian - Puzzle 20"] = {
410597,
},
["[DNT] Myrrit Guardian - Puzzle 21"] = {
410599,
},
["[DNT] Myrrit Guardian - Puzzle 23"] = {
410600,
},
["[DNT] Myrrit Guardian - Puzzle 22"] = {
410601,
},
["[DNT] Myrrit Guardian - Puzzle 24"] = {
410602,
},
["[DNT] Myrrit Guardian - Puzzle 25"] = {
410603,
},
["[DNT] Myrrit Guardian - Puzzle 26"] = {
410604,
},
["[DNT] Myrrit Guardian - Puzzle 2"] = {
410605,
},
["[DNT] Myrrit Guardian - Puzzle 28"] = {
410606,
},
["Essence Vessel"] = {
410607,
410649,
410660,
410661,
413973,
414513,
414514,
414515,
414895,
414896,
415421,
415422,
},
["Molten Lava Pack"] = {
410610,
},
["End Existence"] = {
410611,
410625,
},
["Basic Fumes Marker"] = {
410612,
},
["Acidic Fumes Marker"] = {
410613,
},
["[DNT]Soul Rip"] = {
410614,
410617,
410618,
410621,
},
["Send Myrrit prompt [DNT]"] = {
410620,
},
["Essence of Galakrond"] = {
410622,
410624,
},
["[DNT] P2 Energy Color"] = {
410623,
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
["Temporal Fracture"] = {
410635,
},
["Push Dragonriding Spells to Action Bar"] = {
410637,
},
["Radiant Providence"] = {
410638,
},
["Send prompt success [DNT]"] = {
410645,
},
["Send wrong prompt [DNT]"] = {
410646,
},
["So Much Glitter!"] = {
410652,
},
["Azure Claws"] = {
410655,
},
["[DNT] P1 Energy Controller"] = {
410663,
},
["[DNT] P3 Energy Controller"] = {
410666,
},
["You've got Mail!"] = {
410669,
},
["Maintain Aura: Newsy [DNT]"] = {
410670,
},
["[DNT] P1 Energy Color"] = {
410672,
},
["Stormweaver"] = {
410673,
},
["Vessel Disruption"] = {
410682,
},
["Symbiotic Bloom"] = {
410685,
410686,
},
["Prolong Life"] = {
410687,
},
["Shattered Conduit"] = {
410690,
410883,
410889,
},
["Burning Anticipation"] = {
410692,
410693,
},
["Umbral Detonation Lockout [DNT]"] = {
410695,
},
["Blistering Twilight Lockout [DNT]"] = {
410696,
},
["Summon Timestream Anomaly"] = {
410702,
},
["Generic - Cancel Private Conversations"] = {
410707,
},
["Molten Fusion"] = {
410713,
410734,
},
["Light Powered Right [DNT]"] = {
410716,
},
["Black Dragon Ready Spell Cosmetic"] = {
410723,
},
["Escortee Marker"] = {
410727,
},
["Beta Channel"] = {
410733,
410824,
},
["Attack Murloc"] = {
410735,
},
["Light Powered Left [DNT]"] = {
410736,
},
["Reset Markers"] = {
410739,
},
["Renewed Hatchling"] = {
410742,
},
["Summon Dark 01 [DNT]"] = {
410745,
},
["[DNT] Parachute"] = {
410763,
},
["Summon Dark 02 [DNT]"] = {
410765,
},
["Summon Dark elementals [DNT]"] = {
410766,
},
["Summon Light [DNT]"] = {
410768,
411595,
},
["Reset All"] = {
410772,
},
["Zen Spheres"] = {
410777,
1243554,
},
["Powered [DNT]"] = {
410778,
410779,
},
["[DNT] Wagon Area Trigger"] = {
410780,
},
["Time Freeze"] = {
410783,
},
["Echoing Strike"] = {
410784,
},
["Force Carry Baby Murloc"] = {
410785,
410798,
},
["[DNT] Ignore Terrain Phase"] = {
410786,
},
["Geomancy"] = {
410787,
},
["Sweetly Scented"] = {
410788,
},
["Tremors of the Earth"] = {
410792,
411152,
},
["Murloc Target Marker"] = {
410795,
},
["Chaotic Stench"] = {
410800,
},
["Gates of the Garrison"] = {
410801,
},
["[DNT] Garrison Defender Aura"] = {
410802,
},
["Egg Visual"] = {
410810,
},
["Towing Giant Egg"] = {
410811,
410818,
},
["Timebolt"] = {
410819,
},
["Omega Channel"] = {
410825,
},
["Progress Tracker [DNT]"] = {
410828,
},
["Beta Progress [DNT]"] = {
410830,
},
["Cancel Beta Progress [DNT]"] = {
410831,
},
["[DNT] Root and convo"] = {
410832,
},
["Omega Progress [DNT]"] = {
410834,
},
["Cancel Omega Progress [DNT]"] = {
410835,
},
["Pylon Progress [DNT]"] = {
410839,
},
["[DNT] Barrier Disabled"] = {
410844,
},
["[DNT] Credit: Onyx Laboratory Upper Platform Reached"] = {
410845,
},
["[DNT] Lock"] = {
410847,
410850,
},
["[DNT] Spell Visual"] = {
410849,
427322,
427338,
427491,
427577,
427647,
447426,
1216458,
},
["Guardian Protection [DNT]"] = {
410851,
},
["Egg Movement"] = {
410852,
},
["[DNT] Ollie cast visual"] = {
410866,
},
["Darkflame Shroud"] = {
410871,
},
["Cosmetic - Sleep Zzz - Canceled Upon Combat [DNT]"] = {
410874,
420385,
},
["Displacement Strike"] = {
410875,
410890,
},
["Ebyssian Transform: Dragon -> Visage - NO ROAR VERSION [DNT]"] = {
410877,
},
["Fractured Mind"] = {
410878,
},
["Lingering Chill"] = {
410879,
},
["[DNT] ping ollie"] = {
410880,
},
["[DNT] Left Aura"] = {
410882,
},
["[DNT] Cancel Left"] = {
410884,
},
["[DNT] Right Aura"] = {
410885,
},
["[DNT] Cancel Right"] = {
410886,
},
["Event End [DNT]"] = {
410887,
},
["[DNT] Push Slime loot"] = {
410888,
446277,
},
["[DNT] Garrison Entrance"] = {
410892,
},
["Frost Breath [DNT]"] = {
410896,
},
["[DNT] Snail Slime Visual"] = {
410897,
},
["[DNT] Speed Increase"] = {
410898,
410899,
},
["Send Correct prompt D [DNT]"] = {
410902,
},
["Infinity Orb"] = {
410904,
410905,
410906,
410907,
417403,
},
["Infinity Nova"] = {
410908,
},
["Time-Displaced Trooper"] = {
410911,
},
["[DNT] Geyser"] = {
410916,
410938,
},
["Fish Pile"] = {
410919,
430335,
},
["P.U., Stinky"] = {
410930,
410932,
},
["Vibrant Clacking Claw"] = {
410931,
},
["Slimeskin"] = {
410933,
410936,
},
["Ethereal Blink"] = {
410939,
410941,
},
["Madam Shadow's Soulstone"] = {
410940,
411286,
412234,
413964,
413965,
},
["Invoke Wisdom of Senegos"] = {
410944,
},
["[DNT]Golem Dragonfire Power"] = {
410945,
},
["[DNT]Golem Power Bar Color"] = {
410946,
},
["Fish Barrel"] = {
410949,
},
["Madam Shadow's Grimoire"] = {
410952,
},
["Volcanic Heart"] = {
410953,
410968,
413294,
},
["[DNT] Dirt Mound"] = {
410954,
},
["Newsy Balloon [DNT]"] = {
410956,
},
["Madam Shadow's Grimoire Cancel [DNT]"] = {
410957,
},
["[DNT] Grimoire Kill Credit"] = {
410959,
},
["Testing Owlkin Totem"] = {
410961,
},
["10.1.5 Warlock Expansion - Madam Shadow Teleport [DNT]"] = {
410963,
},
["Volcanic Heartbeat"] = {
410966,
},
["Irritated Visual"] = {
410967,
},
["[DNT] Enable Living Bomb"] = {
410969,
},
["[DNT] Return Smelly"] = {
410983,
},
["[DNT] Wrathion Bones Flying - Cosmetic"] = {
410985,
},
["[DNT] Q08 - Despawn Clone"] = {
410987,
},
["Aberrus Entrance RP Conversation Scene 4"] = {
410990,
},
["Cloud Prince VFX"] = {
410991,
},
["Wind Dissolve VFX"] = {
410992,
},
["Turbulent Squall VFX"] = {
410993,
},
["Wind Flurry"] = {
410998,
},
["Pressurized Blast"] = {
410999,
},
["Cloud Guard"] = {
411000,
},
["Turbulence"] = {
411002,
411003,
1216044,
},
["Bomb Cyclone"] = {
411004,
411005,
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
["Skyfall Star"] = {
411016,
},
["Kazzara Intro Magma"] = {
411020,
},
["Time-Displacement"] = {
411023,
418085,
418086,
418091,
},
["[DNT] Door"] = {
411026,
411027,
411033,
411042,
411086,
411147,
},
["[DNT] - VFX"] = {
411029,
},
["[DNT] Verify Solution"] = {
411031,
},
["[DNT] Check GUIDS"] = {
411035,
},
["Sphere of Hope"] = {
411036,
},
["[DNT] Eject Self"] = {
411037,
},
["Sphere of Despair"] = {
411038,
},
["Suffusion Camp: Frostburn"] = {
411039,
},
["[DNT] Language Immunity"] = {
411040,
},
["Weighty Gold"] = {
411045,
},
["Portal to Uldum"] = {
411046,
},
["Portal to Badlands"] = {
411048,
},
["Portal to Tiragarde Sound"] = {
411052,
462565,
},
["Airlock Test - Cancel/Unload"] = {
411053,
},
["Airlock Test - Preload"] = {
411054,
},
["Airlock Test - Transfer"] = {
411056,
},
["[DNT] Sweetly Scented"] = {
411058,
},
["Portal to Nazmir"] = {
411059,
},
["New Niffen No-Sniffin' Tonic"] = {
411060,
},
["Viz Aura [DNT]"] = {
411061,
411175,
411202,
411206,
411208,
},
["[DNT] Chaotic Stench"] = {
411062,
},
["[DNT] Summon Buried Wealth"] = {
411064,
},
["[DNT] Overwhelming Odor"] = {
411066,
},
["[DNT] Bell Toll - Ping"] = {
411072,
},
["Cancel Auras [DNT]"] = {
411074,
411358,
411699,
430579,
437001,
441024,
443350,
461973,
464935,
472798,
1225017,
1234704,
1235099,
1240477,
1240478,
1243001,
},
["Teleport: Azmourne"] = {
411080,
},
["Malygos' Presence"] = {
411081,
411089,
},
["[DNT] Bell Toll - Aura"] = {
411084,
412565,
},
["[DNT] Bell Toll - Audio"] = {
411085,
412567,
},
["Really Heavy Artifact"] = {
411087,
411088,
},
["DNT - Valdrakken Accord - Rank 26 - Winding Slitherdrake Armor Fixup"] = {
411090,
},
["Baby Murloc Heal Watcher"] = {
411095,
},
["Drop Artifact"] = {
411096,
},
["Stormspirit Strikes"] = {
411098,
1250725,
},
["[DNT] Warnings"] = {
411099,
416228,
417363,
418428,
},
["Storm Spirit"] = {
411100,
},
["Artifact Shards"] = {
411101,
},
["Complete Ch 5 and Delay for Ch 6 (DNT)"] = {
411104,
},
["[DNT]Aurantia Ping 1"] = {
411105,
},
["[DNT]Aurantia Ping 2"] = {
411106,
},
["[DNT]Aurantia Ping 3"] = {
411107,
},
["Native Language"] = {
411108,
},
["[DNT] Levitating Prototype"] = {
411109,
},
["Newsy"] = {
411110,
},
["Malodorous Release"] = {
411111,
},
["Scent Bomb"] = {
411112,
411114,
},
["Working Out"] = {
411113,
},
["Rended"] = {
411116,
413064,
413065,
413066,
},
["Phase: Guards During Fire [DNT]"] = {
411121,
},
["Phase: Guards NOT During Fire [DNT]"] = {
411123,
422571,
422575,
},
["Suffusion Camp Complete"] = {
411135,
},
["Examine Device"] = {
411137,
},
["Ensemble: Azure Renewal Finery"] = {
411139,
},
["[DNT] Summon Sovenir Bag (MDE)"] = {
411142,
},
["Explosive Magma"] = {
411149,
411182,
411848,
},
["Neltharion's Presence"] = {
411155,
411156,
},
["Sand Spit"] = {
411158,
},
["Nature Spit"] = {
411160,
},
["Gold Eruption"] = {
411161,
},
["Earth Spit"] = {
411162,
},
["Light Etched Key"] = {
411170,
411171,
411181,
411200,
411204,
411228,
411229,
411232,
411233,
411234,
411235,
411259,
411261,
411262,
411264,
411265,
411277,
411278,
411382,
411384,
411390,
411391,
411392,
},
["[DNT] Elemental Binding"] = {
411172,
411494,
},
["[DNT] Summon Skelethyr"] = {
411180,
},
["Summon Ooze"] = {
411183,
},
["Part Drop"] = {
411185,
411190,
411192,
411193,
},
["Cancel Viz Aura [DNT]"] = {
411197,
411207,
411209,
},
["Petting Raidon"] = {
411198,
},
["[DNT] Ethereal"] = {
411201,
462758,
},
["Sniffin' Salts"] = {
411211,
},
["Molten Cinders"] = {
411219,
411221,
411223,
411303,
411305,
},
["Ignara's Flame"] = {
411230,
},
["Chilled!"] = {
411243,
},
["[DNT]Snail Go Home Aura"] = {
411244,
},
["Summon Elementals[DNT]"] = {
411245,
},
["Maintain  Elementals[DNT]"] = {
411246,
},
["Home Team"] = {
411250,
},
["Away Team"] = {
411252,
},
["Enshrouded"] = {
411254,
411542,
},
["[DNT] Q06a - Despawn Clone"] = {
411255,
},
["Winds of Sanctuary"] = {
411256,
},
["[DNT]Cancel Smell-o-vision Aura"] = {
411257,
},
["[DNT] Attack Me"] = {
411258,
},
["Summon Djaradin Spirit"] = {
411260,
},
["[DNT] Remove Flag Aura"] = {
411268,
},
["[DNT] Neltharion Holo Recording"] = {
411271,
},
["[DNT] Warning"] = {
411273,
1247808,
},
["Ebyssian Transform"] = {
411275,
},
["[DNT]Cancel Aurantia Guardian Delay"] = {
411276,
},
["Critter Lasso"] = {
411283,
411285,
411296,
411301,
411960,
},
["[DNT] Attackable Target"] = {
411287,
},
["Whimsical Whiff"] = {
411292,
},
["Summon Titan Knowledge Matrix"] = {
411293,
},
["[DNT] Whimsical Whiff"] = {
411294,
},
["Fish Bolt Volley"] = {
411300,
},
["Cosmic Volley"] = {
411302,
},
["Loud and Angry Bat"] = {
411304,
},
["Lithic Disgorge"] = {
411306,
411310,
411313,
411321,
411324,
411328,
},
["[DNT] Random Events"] = {
411350,
416234,
417367,
418500,
421183,
},
["Exposed Bolt"] = {
411351,
},
["Tyr's Force"] = {
411353,
411371,
},
["Niffen Burrow Tunnel"] = {
411356,
412369,
},
["Hugshroom"] = {
411357,
411403,
},
["Throw Orb"] = {
411359,
412257,
},
["Rebooting"] = {
411360,
},
["[DNT] Hugshroom"] = {
411361,
411362,
411363,
},
["[DNT] Summon Bolt 001"] = {
411365,
},
["Cancel All Private Conversations [DNT]"] = {
411366,
},
["Spicy Lava Snail"] = {
411367,
413311,
},
["Feed Magmorax"] = {
411368,
},
["Blessed Ground"] = {
411372,
411374,
},
["Summon Djaradin Spirit Duo - A"] = {
411373,
},
["Shadowflame Vulnerability"] = {
411376,
},
["Image of Neltharion"] = {
411388,
411389,
},
["Water Splurt"] = {
411393,
},
["Entangling Kelp"] = {
411394,
411396,
},
["Fel Crystal Empowered"] = {
411398,
411456,
},
["Briny Burst"] = {
411399,
},
["Spectral Smack"] = {
411404,
},
["Spirit Rage"] = {
411405,
},
["Bubbly Barrage"] = {
411407,
411596,
411597,
411604,
411610,
},
["Focused Nightmare"] = {
411408,
},
["Licking"] = {
411409,
},
["Drop Fel Crystal"] = {
411410,
411420,
},
["[DNT] Shady Individual Kill Credit"] = {
411411,
},
["Mr. Sunflower's Tea"] = {
411412,
456854,
},
["Inconspicuous Crystal"] = {
411413,
411414,
412593,
412597,
},
["[DNT] Shadow Cosmetic"] = {
411415,
},
["Mr. Sunflower Reaction conversation [DNT]"] = {
411418,
},
["[DNT] Bolt Ride Peeved Vehicle"] = {
411419,
},
["Receptacle"] = {
411422,
},
["Enter Delves (DNT)"] = {
411423,
},
["Summon Djaradin Spirit Duo - B"] = {
411425,
},
["Djaradin Urn of Spirits"] = {
411427,
},
["Order Scan"] = {
411428,
},
["Chronoweave"] = {
411429,
411433,
411434,
},
["Snail Gunk"] = {
411431,
},
["Scan Target [DNT]"] = {
411435,
},
["Brutal Lacerations"] = {
411437,
},
["[DNT] Slam Screenshake"] = {
411440,
},
["[DNT] Summon Bolt 002"] = {
411441,
},
["[DNT] Summon Bolt 003"] = {
411442,
},
["[DNT] Summon Bolt 004"] = {
411443,
},
["[DNT] Summon Bolt 005"] = {
411444,
},
["[DNT] Summon Bolt 006"] = {
411446,
},
["Ritual of Summoning - Summon Portal [DNT]"] = {
411447,
415241,
},
["Ysergle"] = {
411448,
},
["Blast of Heat"] = {
411449,
},
["[DNT] Peeved Despawn Bolts Ping"] = {
411450,
},
["Cosmetic - Taking Notes, Drogbar"] = {
411451,
},
["Snail Speed"] = {
411454,
411564,
},
["[DNT] Exposed Bolt Despawn"] = {
411455,
},
["Slimy Steps"] = {
411459,
},
["Azmerloth Slime"] = {
411460,
},
["[DNT] Test Spell: Missile"] = {
411462,
},
["Fyrakk Assaults: Smoke Preload"] = {
411463,
},
["Snaily Sickness"] = {
411466,
},
["[DNT] Peeved Reboot Heal"] = {
411468,
},
["Defusing Elements"] = {
411472,
},
["Foul Smell"] = {
411473,
},
["Discard  Pebble"] = {
411474,
},
["Scan Target Cancel [DNT]"] = {
411475,
},
["Pebble Dust"] = {
411484,
},
["Pull Exposed Bolt"] = {
411495,
},
["Preparing Copter"] = {
411497,
467448,
1298055,
1320593,
},
["[DNT] Pull Exposed Bolt Beam"] = {
411498,
},
["Fireflight"] = {
411502,
},
["[DNT]Gold Spell Effect"] = {
411506,
},
["Titan Orb"] = {
411512,
474730,
},
["[DNT] Summon Smelly Object Trigger"] = {
411522,
},
["[DNT] Q07a - RP Finished Aura"] = {
411524,
},
["[DNT] Exit"] = {
411525,
448798,
},
["Sound Aura"] = {
411529,
1246509,
},
["Rejuvenating Circle"] = {
411541,
411544,
414599,
},
["[DNT] Q07xa - On Accept"] = {
411543,
},
["Timeport to Lordaeron"] = {
411545,
},
["[DNT] Pressure Plate On"] = {
411546,
},
["[DNT] Pressure Plate Off"] = {
411548,
},
["Channel Interrupt Proxy [DNT]"] = {
411549,
},
["Bolt"] = {
411550,
},
["Successful Expedition"] = {
411552,
},
["Give Myrrit the Map"] = {
411553,
414403,
},
["[DNT] Drogbar Weights"] = {
411554,
},
["Timeport to Eon's Fringe"] = {
411555,
},
["[DNT] Exposed Bolt 001 Removed Ping"] = {
411557,
},
["[DNT] Exposed Bolt 002 Removed Ping"] = {
411558,
},
["[DNT] Exposed Bolt 003 Removed Ping"] = {
411559,
},
["[DNT] Exposed Bolt 004 Removed Ping"] = {
411560,
},
["[DNT] Exposed Bolt 005 Removed Ping"] = {
411561,
},
["[DNT] Exposed Bolt 006 Removed Ping"] = {
411562,
},
["Felcrystal Scorpion"] = {
411565,
},
["Eye of Kilrogg Cancel [DNT]"] = {
411567,
},
["Fell Crystal Toss"] = {
411570,
411571,
},
["Flag Cave Coupon Purchased"] = {
411572,
},
["Magmosnax"] = {
411573,
},
["Altar of Storms Teleport [DNT]"] = {
411574,
},
["Escargorged"] = {
411581,
},
["Dynamite Storm"] = {
411585,
411586,
411587,
},
["Moledeka 3000"] = {
411588,
411589,
},
["Recently Scanned"] = {
411592,
},
["[DNT] Stink Cloud"] = {
411598,
411963,
424554,
},
["[DNT] Kagni Visuals"] = {
411599,
},
["Awful Smell"] = {
411600,
},
["Symbol of Friendship"] = {
411602,
},
["Boiling"] = {
411607,
},
["Beta Despawn [DNT]"] = {
411611,
},
["[DNT] Anvil Visual"] = {
411612,
},
["Set Keystone Map: The Vortex Pinnacle"] = {
411613,
},
["Elemental Impact"] = {
411618,
},
["[DNT] Credit: Final Boss Room Entry Reached"] = {
411620,
},
["[DNT] Q08 - Wagon Entrance Scene"] = {
411621,
},
["Ley Burst"] = {
411625,
},
["[DNT] Q08 - Wagon Entrance Scene - Abandon"] = {
411627,
},
["Burning Chains"] = {
411633,
},
["Volcanic Sculptor"] = {
411634,
},
["Egg Scramble"] = {
411638,
},
["Soggy Bonk"] = {
411644,
},
["Frost Orb [DNT]"] = {
411645,
},
["Fire Orb [DNT]"] = {
411646,
},
["[DNT] Candle Visual"] = {
411651,
},
["Nightmare Banner"] = {
411653,
},
["Seated (Ground) Talk>Talk [DNT]"] = {
411654,
},
["Conversation Aura: Seated Talk - Niffen [DNT]"] = {
411655,
},
["Recover Designs"] = {
411656,
411665,
411662,
411663,
},
["Weighty Arguments"] = {
411658,
411667,
},
["Baa'lial"] = {
411660,
411791,
},
["Domineering Arrogance"] = {
411661,
},
["Flame intro bolt [DNT]"] = {
411664,
},
["[DNT] Scrolls Visual"] = {
411668,
},
["[DNT] Experiment Visual"] = {
411683,
},
["Conjure Quill"] = {
411685,
},
["Cancel Frost [DNT]"] = {
411686,
},
["Cancel Fire [DNT]"] = {
411687,
},
["[DNT] Shortcut Switch FX"] = {
411689,
},
["[DNT] Djrumming"] = {
411690,
},
["Objective Progress"] = {
411691,
},
["[DNT] Summon Crystal Worm"] = {
411694,
},
["Extinguishing Frost"] = {
411696,
411702,
411768,
},
["Thawing Flame"] = {
411698,
411705,
},
["Slobbering Bite"] = {
411700,
},
["Form Salverun"] = {
411706,
412013,
},
["Primal Senses"] = {
411710,
},
["[DNT] RP Conduit Visual Aura"] = {
411723,
},
["Obsidian Coating"] = {
411725,
},
["[DNT] Summon Hearthstone Card"] = {
411726,
},
["Ensemble: Enmity Hood and Cloak"] = {
411727,
},
["Combine Fragments"] = {
411729,
411838,
},
["Summon Djaruun"] = {
411740,
},
["[DNT] Disarm"] = {
411741,
413609,
420662,
420675,
},
["True Sight"] = {
411745,
420845,
421141,
},
["Specimen Vial Stalker RP Transform [DNT]"] = {
411746,
},
["Elementium Shards"] = {
411747,
411748,
411749,
411750,
},
["[DNT] Trash Worldstate Check"] = {
411751,
},
["Flame Intro Explosion [DNT]"] = {
411752,
},
["Minister of Air VFX"] = {
411753,
},
["[DNT]Kill Trash"] = {
411757,
411758,
},
["Flame Intro Bolt Aura [DNT]"] = {
411759,
414810,
},
["Shadow intro bolt [DNT]"] = {
411760,
},
["Shadow Intro Bolt Aura [DNT]"] = {
411761,
414811,
},
["Shadow Intro Explosion [DNT]"] = {
411762,
},
["Infinite Blast"] = {
411763,
},
["Muuurrrrrrrrrrrrrrrrgle"] = {
411765,
},
["Visual: Wrathion Reading [DNT]"] = {
411766,
},
["[DNT] Wrathion Tome - Gives To Player"] = {
411771,
},
["[DNT] Wrathion Tome - Player Has"] = {
411772,
},
["Leave Lava Ball"] = {
411776,
},
["[DNT] Q02 - Despawn Clone"] = {
411779,
},
["Cancel Fire Charge [DNT]"] = {
411781,
},
["Cancel Frost Charge [DNT]"] = {
411782,
},
["Soulstone in Head"] = {
411783,
},
["Boarded!"] = {
411786,
411790,
},
["Test Summon"] = {
411788,
},
["[DNT] Cancel Invis"] = {
411789,
},
["Pylon Punishment"] = {
411792,
},
["Flamin' Ring of Flashiness"] = {
411794,
411826,
411827,
411831,
411833,
411846,
},
["[DNT] Pylon Knockback"] = {
411796,
},
["[DNT] Honeypelt Throws Bait"] = {
411797,
},
["Creeping Ooze"] = {
411798,
411799,
},
["Mote of Nasz'uro"] = {
411800,
412624,
412637,
},
["Voraxian's Enveloping Scales"] = {
411801,
},
["Player Check`"] = {
411806,
},
["Fyrakk's Frenzy"] = {
411807,
411810,
411812,
},
["Slime Ejection"] = {
411808,
411811,
411813,
},
["[DNT] Neltharion Hologram Replay"] = {
411815,
},
["[DNT] Q07a - Sabellian Ping"] = {
411816,
},
["10.1 Fyrakk Assaults - Fyrakk is Approaching - Player Visual (ZTO)"] = {
411818,
},
["Transition to Mutated Drakonid Zskarn VO"] = {
411819,
},
["Transition to Dracthyr Zskarn VO"] = {
411820,
},
["[DNT] Q07xa - Clear Aura"] = {
411822,
},
["[DNT] Interact: Instigator Aura"] = {
411823,
},
["Neutralize Charges"] = {
411828,
411829,
},
["Cave Pebble"] = {
411834,
411835,
411836,
411840,
},
["Fiery Ruin"] = {
411837,
411839,
411842,
},
["Call Magma Worm"] = {
411847,
},
["[DNT] Swimming in Lava"] = {
411857,
},
["Teleport to Sarkareth"] = {
411861,
},
["Acidic Bile"] = {
411862,
},
["HI"] = {
411863,
},
["See 1 [DNT]"] = {
411864,
},
["See 2 [DNT]"] = {
411865,
412319,
},
["See 3 [DNT]"] = {
411866,
},
["See 0 [DNT]"] = {
411867,
},
["Map Hint [DNT]"] = {
411868,
},
["[DNT] Aberrus - Rashok - Sound Boost - Test"] = {
411869,
},
["Cave Pebbles"] = {
411870,
},
["Dread Landing"] = {
411872,
411873,
411874,
411877,
},
["Viscous Bile"] = {
411892,
411893,
},
["Residual flames"] = {
411894,
},
["Apply Shadowed Belt Clasp"] = {
411897,
411898,
411899,
},
["Gloom Fluid"] = {
411900,
},
["Shadow Canister"] = {
411901,
411902,
411903,
411904,
},
["Blaze Boil"] = {
411905,
},
["Flame Canister"] = {
411906,
411907,
411908,
411909,
},
["Consume Shadowflame"] = {
411912,
},
["Shadowflame Exhaust"] = {
411913,
},
["Grand Vizier Ertan VFX"] = {
411915,
},
["Dreadfire Swing"] = {
411916,
},
["Dreadfire Emission"] = {
411917,
411918,
},
["Shattered Hellsteel"] = {
411921,
413141,
},
["Drilljaws"] = {
411923,
411924,
},
["Cosmic Elevation"] = {
411927,
411928,
412599,
412600,
},
["Rootberry Rockshake"] = {
411931,
},
["Field Despair Magnet"] = {
411933,
},
["Magnetic Motility"] = {
411934,
},
["Invigorating Sands"] = {
411935,
411937,
},
["[DNT] Pylon Ping"] = {
411936,
},
["[DNT] Pylon Explosion"] = {
411939,
413792,
},
["[DNT] Robot Explosion"] = {
411941,
},
["<DNT> Main Console"] = {
411943,
},
["<DNT> Ore Processors"] = {
411945,
},
["Millennium Aid"] = {
411949,
411952,
412029,
},
["Portalweave"] = {
411954,
},
["[DNT]Shadowflame Aura Visual"] = {
411962,
},
["[DNT]Stun Self 5s"] = {
411967,
},
["Millennium Defense"] = {
411969,
},
["Scales Collected"] = {
411984,
},
["[DNT] Field Despair Bot Knockback"] = {
411986,
},
["Chronomelt"] = {
411994,
412393,
},
["[DNT]Self Damage"] = {
412006,
},
["Cosmetic Visual [DNT]"] = {
412010,
412648,
421433,
},
["Tempoboosted Melee"] = {
412011,
412017,
},
["Temposlice"] = {
412012,
412044,
},
["[DNT] Mass Disintegration"] = {
412014,
412069,
},
["Obsidian Pennant"] = {
412015,
},
["Stalking Prey"] = {
412021,
412022,
415954,
1282382,
},
["[DNT] Test Sound VO Mono with Stereo Sweetener"] = {
412026,
},
["Chronal Burn"] = {
412027,
},
["Light Trigger - Player"] = {
412037,
},
["Treasure Goblin Appears!"] = {
412038,
},
["Lava Rush"] = {
412046,
412047,
423406,
423410,
423411,
},
["Light Maintain Aura - Player"] = {
412048,
},
["Timerip"] = {
412052,
412055,
412060,
412063,
412065,
412099,
412110,
412111,
412125,
412126,
},
["Infinite Link"] = {
412061,
},
["Thermal Analysis"] = {
412062,
},
["Blood Missile"] = {
412068,
412071,
},
["[DNT]Deactivate Dragonfire Traps Aura"] = {
412070,
},
["Contaminated"] = {
412074,
412075,
},
["DNT Treasure Goblin Portal"] = {
412076,
},
["[DNT] Deep Breath"] = {
412082,
412085,
},
["[DNT] Evil Chromie Trash Gun Robot Spawn - Add Gun"] = {
412086,
},
["Grotto Netherwing Drake"] = {
412088,
},
["Purification Sphere"] = {
412089,
412090,
412093,
412095,
},
["Stomp Creature"] = {
412094,
},
["Soulstone Cancel [DNT]"] = {
412098,
413956,
},
["[DNT] Player Cast Robot Magnet Aura - Enter"] = {
412102,
},
["Seismic Survey"] = {
412104,
412105,
412119,
412124,
},
["Magnetic Resistance"] = {
412106,
},
["[DNT] Player Cast Robot Magnet Aura - Exit"] = {
412108,
},
["Sightseeing"] = {
412112,
412654,
},
["Orb of Contemplation"] = {
412128,
412129,
412130,
412131,
418418,
418435,
},
["Temporal Strike"] = {
412135,
412136,
412137,
412138,
},
["Add Keystone Affix: Shielding"] = {
412150,
},
["Deep Grasping Roots"] = {
412151,
412155,
412157,
412162,
412163,
412173,
},
["Shadowed Darkness"] = {
412152,
412154,
},
["Unmarred Lasher Visual"] = {
412153,
},
["Cancel Darkness"] = {
412158,
},
["Luminous Resilience"] = {
412168,
},
["Ceaseless Nibbling"] = {
412172,
},
["Molten Deflection"] = {
412176,
},
["Pebble Retch"] = {
412177,
412186,
412187,
412213,
},
["Electro-Juiced Gigablast"] = {
412200,
412225,
},
["Shrouding Sandstorm"] = {
412212,
412215,
412238,
412242,
412244,
412246,
412708,
412709,
414922,
},
["Placing Rocks"] = {
412216,
},
["Emberthal Ch2 Singed  on accept Event"] = {
412217,
},
["Dark Advantage"] = {
412222,
},
["Slimy Slime"] = {
412226,
412227,
},
["Wounded Watcher Heal Watcher"] = {
412229,
},
["Rocket Bolt Volley"] = {
412233,
412239,
},
["Poison Blade"] = {
412235,
412240,
451758,
1239775,
},
["Crate Run"] = {
412241,
},
["Arcane Displacement"] = {
412252,
412275,
412276,
},
["Staticky Punch"] = {
412262,
},
["Lingering Light"] = {
412265,
},
["[DNT] No Laughing Matter Guardian - Thomas"] = {
412266,
412267,
},
["Arcane Upheaval"] = {
412284,
412289,
},
["Darkflame Storm"] = {
412288,
412310,
412620,
},
["[DNT] Alt Faction You"] = {
412291,
412292,
412295,
},
["[DNT] Alt Faction Tabard"] = {
412297,
},
["Creature Bait Recently Placed Here"] = {
412299,
},
["Impurity Cleanser Beam"] = {
412301,
},
["Darkflame Quills"] = {
412312,
412313,
412332,
},
["Impurity Cleanser"] = {
412315,
},
["Fly Away!"] = {
412320,
},
["Form"] = {
412321,
},
["Clumsy"] = {
412323,
},
["[DNT]Zskarn Achievement Tracker"] = {
412327,
},
["Skycap'n Kragg"] = {
412329,
},
["Green poison"] = {
412334,
},
["Light Personal Item (5 Charge)"] = {
412347,
},
["Empowered Temporal Gossamer"] = {
412350,
412359,
421447,
},
["[DNT] Death Transformation"] = {
412357,
},
["[DNT] Madam Shadow's Soulstone NPC Cast"] = {
412358,
},
["Calcifying Burst"] = {
412360,
412361,
},
["Attica's Light"] = {
412363,
426361,
},
["Rupturing Earth"] = {
412366,
412370,
412372,
412394,
420476,
420477,
420481,
},
["Blinding Underlight"] = {
412368,
},
["Dust Cover"] = {
412371,
},
["Earth Fragment"] = {
412373,
412377,
412379,
},
["Dizzying Sands"] = {
412378,
},
["[DNT]Curse Kill Credit"] = {
412380,
},
["Light Throw"] = {
412381,
412382,
},
["[DNT] Cancel Convo"] = {
412384,
412392,
412439,
},
["Blub"] = {
412389,
},
["Terrifying Howls"] = {
412402,
},
["Volatile Amalgamation"] = {
412403,
413342,
},
["[DNT] Molten Vortex"] = {
412407,
},
["Clock 'Em Knock 'Em"] = {
412408,
},
["Gastronomic Alchemy"] = {
412414,
412415,
},
["Crystalline Radula"] = {
412420,
412459,
},
["Disgusting Filth"] = {
412431,
},
["Gastronomic Evacuation"] = {
412436,
},
["Broad Jump"] = {
412441,
412444,
412446,
412460,
412463,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
