local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Push Right"] = {
299113,
},
["Push Forward"] = {
299114,
473844,
},
["Abandon Q:56044"] = {
299116,
299117,
299118,
},
["Flight to Bastion"] = {
299119,
344595,
},
["Flight to Maldraxxus"] = {
299120,
334503,
344589,
},
["Flight to Ardenweald"] = {
299121,
344600,
},
["Speak with Lor'themar Credit [DNT]"] = {
299122,
},
["20% Wrapper - Rustbolt Rebellion"] = {
299123,
300652,
300654,
301803,
},
["5% Wrapper - Rustbolt Rebellion"] = {
299124,
300936,
},
["Black Market Bot Disquise"] = {
299126,
},
["Encrypted Black Market Radio"] = {
299127,
299128,
300275,
},
["Alternate Future"] = {
299129,
},
["NRG-100 Interact Creature Visuals"] = {
299130,
},
["Summon Iziar's Mono-Wheel"] = {
299132,
},
["Riding Model W"] = {
299134,
},
["Anim Replacement - Gnome Bar"] = {
299136,
},
["Scan Databanks"] = {
299140,
299143,
},
["GLOBAL - Hide Players (DNT)"] = {
299141,
322722,
},
["Immune"] = {
299144,
347865,
348970,
1310611,
},
["Mechagon Peacekeeper"] = {
299158,
},
["Scrapforged Mechaspider"] = {
299159,
},
["Exclude Smoke Cloud Point"] = {
299160,
299162,
},
["[DNT] Conversation: Ebonhorn"] = {
299161,
},
["Condition Aura - The Dragon's Spine"] = {
299163,
},
["Unstable Arcana"] = {
299165,
299166,
1232900,
},
["Plasma Pulse"] = {
299167,
},
["Sand Smash"] = {
299169,
},
["Rustbolt Resistor"] = {
299170,
},
["Combine Jellies"] = {
299176,
299177,
},
["Squish!"] = {
299182,
432474,
432480,
444349,
1251018,
},
["Vision of N'Zoth"] = {
299184,
306114,
307237,
307254,
308880,
318448,
1243106,
1243114,
},
["Exclude Mechacycle Charge Point"] = {
299185,
299187,
},
["Experimental Adventurer Augment"] = {
299186,
299536,
299537,
},
["Impervious"] = {
299189,
331036,
},
["Champion's Charge"] = {
299190,
299191,
299195,
299197,
},
["Thrashing Blade"] = {
299192,
},
["Power of the Mist"] = {
299196,
},
["Capacitor Blast"] = {
299198,
},
["Calibrate Flight Mode"] = {
299199,
},
["Plasma Welder"] = {
299201,
299210,
},
["_JKL - ChangeVehicleTest - Ride"] = {
299202,
},
["Kyrian Covenant"] = {
299204,
299294,
},
["Venthyr Covenant"] = {
299205,
299295,
},
["Night Fae Covenant"] = {
299206,
299351,
},
["Necrolord Covenant"] = {
299207,
},
["Tussle Tonks"] = {
299208,
299209,
299211,
},
["Vision of the Void"] = {
299218,
299225,
299227,
299234,
299278,
},
["[DNT] Objective 02 Participation"] = {
299228,
299229,
},
["[DNT] Rune Tracker"] = {
299230,
299233,
},
["[DNT] Check Runes"] = {
299231,
},
["[DNT] Credit - Objective 02"] = {
299232,
},
["Cosmetic - Void Conduit Influence"] = {
299244,
},
["[DNT] Carry Weapons"] = {
299247,
},
["Suffer!"] = {
299249,
},
["Obey!"] = {
299251,
},
["March!"] = {
299252,
303480,
305387,
305399,
},
["Stay!"] = {
299253,
305488,
305499,
},
["Stand Together!"] = {
299254,
},
["Stand Alone!"] = {
299255,
305365,
},
["Cosmetic - SitGround and Drink Breakable (Kaja Cola)"] = {
299262,
},
["Sanction"] = {
299276,
},
["Roasted"] = {
299284,
401533,
},
["Time Displacement Fade to Black"] = {
299285,
},
["Monel-Lightened Hoofplates"] = {
299291,
},
["Ripple in Space"] = {
299306,
299307,
299309,
299310,
302731,
302732,
302770,
302778,
302780,
302864,
302910,
302982,
302983,
},
["Fragment of the Void"] = {
299327,
299394,
299395,
299401,
},
["[DNT] Keg Tapping"] = {
299339,
},
["Deathlord Covenant"] = {
299352,
},
["Octo-Grab"] = {
299379,
},
["Victory Scene (DNT)"] = {
299380,
},
["...And A Shark, Too!"] = {
299381,
},
["Galvanizing Nimbus"] = {
299388,
299389,
},
["Fog Cloud [DNT]"] = {
299390,
},
["Call of Fire"] = {
299391,
378255,
},
["Call of Lightning"] = {
299392,
},
["Burning Embrace"] = {
299396,
},
["[DNT] Hivemother Rep Turn-In"] = {
299397,
299398,
299399,
303685,
},
["[DNT] Drone Rep Turn-In"] = {
299402,
299403,
299404,
303704,
},
["[DNT] Honey Bee Rep Turn-In"] = {
299405,
299406,
299407,
303709,
},
["[DNT] Queen Rep Turn-In"] = {
299408,
299409,
299410,
303707,
},
["Pulsing Shadows"] = {
299412,
299435,
},
["Charged Coil"] = {
299415,
299416,
299417,
301689,
301691,
301692,
456617,
456619,
},
["Ocean's Call"] = {
299418,
299421,
299427,
299555,
},
["Flaming Lance"] = {
299419,
},
["Jump out of Smoke"] = {
299420,
},
["Electric Slide from smoke"] = {
299422,
},
["Frozen Barrage"] = {
299423,
299424,
299425,
299426,
299532,
392493,
392496,
392498,
1223020,
1223021,
1223024,
},
["Malfunction: Servo Failure!"] = {
299431,
},
["Malfunction: Inhibitor Failure!"] = {
299432,
},
["Angry Stomp"] = {
299434,
299806,
299807,
440448,
},
["Malfunction: Critical Failure!"] = {
299437,
},
["Protected Decree"] = {
299440,
},
["Cosmetic - Chef's Hat visual for Ogres"] = {
299441,
},
["Totem Of Concealment Area Trigger Cancel [DNT]"] = {
299442,
},
["Repulsor Shield"] = {
299443,
396964,
},
["Beeholder's Goggles"] = {
299445,
},
["[DNT] Despawn Stalker"] = {
299446,
},
["Scrapper"] = {
299449,
299450,
},
["Subroutine: Emergency Repairs"] = {
299453,
},
["Earthquake Upgrades"] = {
299454,
},
["Replication Protocol"] = {
299455,
},
["Pylon 1"] = {
299456,
},
["Disassembling Protocol"] = {
299457,
301990,
},
["Mogu Statue"] = {
299461,
},
["Regenerative Capacitors"] = {
299467,
},
["Arcane Blades"] = {
299468,
299470,
},
["Shadow Swirl"] = {
299472,
},
["Ripping Slash"] = {
299474,
},
["B.O.R.K"] = {
299475,
299477,
299479,
},
["Pylon 2"] = {
299476,
},
["Placing Clam Meat"] = {
299478,
},
["Ping Green Drakes"] = {
299480,
},
["Titanic Charge"] = {
299481,
299493,
299614,
},
["Not Allowed In"] = {
299482,
},
["Around Front Door (DNT)"] = {
299483,
},
["Around Cooking Area (DNT)"] = {
299486,
},
["Herbalism Technique: Zin'anthid (Rank 3)"] = {
299487,
306371,
306372,
},
["Pylon 3"] = {
299488,
},
["Run 'n' Gun"] = {
299496,
299497,
299500,
},
["Techno-Jaunt"] = {
299498,
},
["Bladesman Inowari"] = {
299501,
299896,
},
["Nanoslicer"] = {
299502,
},
["[DNT] Ping Stalker"] = {
299505,
325615,
335824,
},
["Scrap Blast"] = {
299535,
302178,
},
["Mining Technique: Osmenite Deposit (Rank 3)"] = {
299543,
306361,
306362,
},
["Ping Kalec"] = {
299547,
300213,
},
["Teleport: Floor I"] = {
299548,
},
["Move Statue"] = {
299549,
299553,
},
["First Position"] = {
299556,
},
["Second Position"] = {
299558,
},
["Third Position"] = {
299561,
},
["Scrap Grenades"] = {
299562,
},
["Commander's Fury"] = {
299563,
299575,
},
["Stormwind Teleport"] = {
299565,
},
["Arcane Beam A to B [DNT]"] = {
299567,
},
["Scroll of Bursting Power"] = {
299569,
299576,
299577,
299589,
299693,
300366,
300384,
},
["Arcane Teleport"] = {
299570,
1254582,
1254588,
1254589,
1254590,
1261168,
1261169,
1261175,
1276119,
},
["Arcane Beam B to C [DNT]"] = {
299571,
},
["Arcane Beam C to D [DNT]"] = {
299573,
},
["Arcane Beam D to A [DNT]"] = {
299574,
},
["Ancient Residue"] = {
299585,
301759,
301764,
},
["Jelly Bounce"] = {
299586,
299592,
},
["Necrotic Mist"] = {
299590,
},
["Shroud of Fear"] = {
299591,
299616,
},
["Fear's Gate"] = {
299617,
299708,
299709,
299720,
299721,
299722,
300364,
301426,
301427,
301433,
},
["Croc"] = {
299618,
},
["Summon Horrific Add in Fear Realm"] = {
299621,
},
["Kill Corruption"] = {
299622,
},
["Gear Checker Cogstar"] = {
299623,
},
["Tickles"] = {
299626,
},
["Prismatic Barrier, Cosmetic [DNT]"] = {
299627,
},
["Battle for Nazjatar Victory"] = {
299631,
299632,
},
["Nazjatar PvP Event Intro Music Alliance"] = {
299645,
},
["Nazjatar PvP Event Intro Music Horde"] = {
299646,
},
["Battle for Nazjatar Defeat"] = {
299647,
299648,
},
["Oil Spurt"] = {
299650,
},
["Shoot Grenades Wildly"] = {
299654,
299655,
},
["[DNT] Lantern Tracker"] = {
299656,
},
["[DNT] Check Lanterns"] = {
299657,
},
["[DNT] Credit - Objective 03 Complete"] = {
299658,
},
["Mining Technique: Osmenite Seam (Rank 3)"] = {
299659,
306363,
306364,
},
["Nefarian"] = {
299660,
},
["Contract: Ankoan"] = {
299661,
299665,
299666,
299667,
},
["Contract: Unshackled"] = {
299662,
299668,
299669,
299670,
},
["Watery Nutriment"] = {
299663,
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
["xxxDummy Visual Spell"] = {
299690,
},
["Jetpack (With Flames + Anims)"] = {
299692,
},
["Permanent Feign Death (Drowned 0%)"] = {
299700,
},
["Dark Passage"] = {
299702,
299703,
299705,
299706,
},
["Pick a Portal"] = {
299711,
},
["Order Jack"] = {
299715,
},
["Yu'lon's Favor"] = {
299725,
299810,
},
["Xuen's Favor"] = {
299727,
299853,
},
["Niuzao's Favor"] = {
299728,
299812,
},
["Animate Custom"] = {
299729,
},
["Cosmetic - Hold Salute (Gnome)"] = {
299730,
},
["Celestial Choice"] = {
299732,
},
["Summon Prey"] = {
299733,
},
["Summon Symmetry"] = {
299735,
299736,
299737,
},
["Double Slice"] = {
299742,
},
["Waveblade"] = {
299743,
},
["Ankoan Chant"] = {
299744,
},
["Battle Call"] = {
299745,
304224,
},
["Deep Stab"] = {
299750,
},
["Hooked Spear"] = {
299751,
299799,
},
["Eel Trap"] = {
299752,
299802,
304211,
},
["Greater Eel Trap"] = {
299753,
299803,
},
["Fathomstalker Aura"] = {
299754,
304212,
},
["Typhoon Vortex"] = {
299755,
299804,
304222,
},
["Wavedancing"] = {
299756,
299826,
304225,
},
["Healing Poultice"] = {
299757,
},
["Rejuvenating Wrap"] = {
299758,
},
["Bloatcoral Camouflage"] = {
299759,
},
["Zanj'ir Parrying Shield"] = {
299762,
},
["Tide Crystal"] = {
299764,
},
["Lucky Snapdragon Claw"] = {
299766,
},
["Strategic Sense"] = {
299767,
299872,
},
["Shiv and Shank"] = {
299768,
449768,
},
["Undercut"] = {
299769,
299871,
},
["Fins of the Deep"] = {
299770,
},
["Deep Fangs"] = {
299771,
},
["Tsunami Slam"] = {
299772,
299904,
},
["Conch Smash"] = {
299773,
},
["Shell Smash"] = {
299774,
},
["Barnacled Charm"] = {
299776,
},
["Tidal Storm"] = {
299778,
299881,
},
["Tidal Rain"] = {
299779,
299880,
299899,
},
["Big Splash"] = {
299780,
387719,
458166,
},
["Briny Bolt"] = {
299781,
},
["Stonelaced Shell"] = {
299783,
},
["Alchemist's Strength"] = {
299788,
},
["Alchemist's Agility"] = {
299789,
},
["Alchemist's Intellect"] = {
299790,
},
["Secret Delay"] = {
299793,
},
["Has Data"] = {
299794,
299795,
299797,
305067,
368221,
},
["Databanks Empty"] = {
299796,
},
["Azshara's Favor"] = {
299808,
},
["Sedimentary Breath"] = {
299809,
299811,
},
["Murloc Carry"] = {
299814,
1287350,
},
["[DNT] Teleport - Halls of Origination"] = {
299816,
306696,
},
["Pylon Final"] = {
299817,
299916,
},
["[DNT] Ping Wolf"] = {
299820,
},
["Corroded Fangs"] = {
299821,
},
["Transform Wolf"] = {
299823,
},
["Drop Net"] = {
299827,
},
["Glacial Burst"] = {
299828,
299844,
299854,
},
["[DNT] Flag Tracking Quest: Talked to Barry"] = {
299829,
},
["Test (DNT)"] = {
299840,
310966,
374325,
1285448,
},
["Motospider Replicator"] = {
299841,
299842,
299847,
301499,
},
["Rustbolt Banner"] = {
299846,
},
["Celestial Clarity"] = {
299849,
},
["Frozen Barb"] = {
299850,
},
["[DNT] Credit - Objective Complete"] = {
299851,
313446,
315449,
},
["Invoke Xuen"] = {
299852,
},
["Jelly Magnet"] = {
299858,
},
["Line of Sight"] = {
299860,
299862,
},
["Advanced Adventurer Augment"] = {
299864,
},
["Mind Trap"] = {
299865,
299866,
299867,
299870,
304342,
304343,
304346,
304350,
},
["Play Exit RTC Alliance [DNT]"] = {
299868,
},
["Portal: Nazjatar"] = {
299873,
300292,
},
["Portal Effect: Nazjatar"] = {
299874,
300293,
},
["Land in Harbor"] = {
299877,
},
["Rush Ward of Power"] = {
299886,
},
["N'Zoth's Protection"] = {
299898,
301799,
},
["Apply Resting"] = {
299902,
344344,
384058,
1283251,
},
["Fusion Burn"] = {
299905,
299906,
},
["Fake Rock - Player (Reverse Cast)"] = {
299907,
},
["Ear Hustlin'"] = {
299908,
},
["Logic Loop of Maintenance"] = {
299909,
},
["Rebooting Bit Band"] = {
299910,
301861,
},
["Kill Credit - Mechanized Chest"] = {
299912,
},
["Frenetic Charge"] = {
299914,
299915,
299917,
300550,
},
["Summon Energized Clearcutter"] = {
299920,
},
["Player Is Near Heart Forge"] = {
299921,
},
["Summon Energized Rustbot"] = {
299924,
},
["Nullifying Blast"] = {
299925,
},
["Summon Energized Motospider"] = {
299926,
299927,
},
["Abyssal Alchemy"] = {
299928,
},
["Ox Barrier"] = {
299929,
},
["Switch"] = {
299945,
311809,
1293357,
},
["King's Debris"] = {
299950,
},
["Extraordinary Adventurer Augment"] = {
299952,
},
["Interact (Ride Jetpack to Submarine Deck)"] = {
299953,
},
["Bow to the Queen"] = {
299963,
299964,
},
["Brackish Blast"] = {
299965,
},
["Rally the Bloodfin"] = {
299967,
299972,
299976,
299978,
},
["Tussel Tonks Boss Spawn Conversation"] = {
299969,
305551,
},
["Pick a Dread"] = {
299974,
},
["Buzzing Blade"] = {
299979,
299983,
},
["Tussel Tonks Boss Defeated Conversation"] = {
299980,
},
["Siege"] = {
299987,
299993,
300032,
300037,
300080,
300101,
301596,
301598,
302450,
307904,
307907,
333172,
333174,
333176,
},
["Air Filled Bladder"] = {
299997,
303326,
},
["Abyssal Jewelcrafting"] = {
300006,
},
["Abyssal Enchanting"] = {
300007,
},
["Abyssal Inscription"] = {
300008,
300014,
},
["Summon Power Surge Orb"] = {
300017,
300059,
},
["Overcharge Orb"] = {
300019,
300069,
},
["Mount Construction Tracking Quest 1 (no Phase Shift) (Right Bot Job)"] = {
300021,
},
["Acid Resistance"] = {
300025,
304105,
},
["Summon Harpy"] = {
300026,
300035,
300821,
},
["Prince Area Trigger"] = {
300029,
},
["Harpy Snags Brok"] = {
300030,
},
["Krelun Passive"] = {
300033,
},
["Abyssal Cooking"] = {
300034,
300036,
},
["KUJO Intro Conversation"] = {
300042,
305684,
},
["Abyssal Blacksmithing"] = {
300044,
},
["Conveyor Gauntlet Conversation"] = {
300045,
},
["Mountebank's Colorful Cloak"] = {
300047,
},
["Abyssal Leatherworking"] = {
300048,
},
["Abyssal Tailoring"] = {
300051,
},
["Abyssal Engineering"] = {
300056,
},
["Quest Boss Hunter Killer - Player Tester"] = {
300060,
300084,
},
["Abyssal Fishing"] = {
300068,
},
["Abyssal Herbalism"] = {
300070,
},
["Worldvein Boon"] = {
300071,
300843,
300851,
324052,
},
["Abyssal Skinning"] = {
300072,
},
["Abyssal Mining"] = {
300073,
},
["Pressure Surge"] = {
300074,
302208,
},
["Catastrophic Failure"] = {
300076,
385572,
},
["Talking"] = {
300085,
419587,
},
["On Abandon, Spawn Tentacles"] = {
300090,
},
["Mechanical Explosion"] = {
300092,
403636,
},
["Candelabra"] = {
300093,
},
["Temporary Sanity"] = {
300100,
},
["Exhaust"] = {
300102,
300177,
1235313,
},
["Ability Callout: All Realms Open"] = {
300103,
300808,
},
["Alliance War Banner"] = {
300104,
300922,
},
["Kee-La's Support"] = {
300107,
},
["Alliance War Standard"] = {
300108,
300314,
},
["Anima Stream"] = {
300112,
300113,
},
["Farseer Ori"] = {
300116,
},
["Upload: Scrapmaster's Blowtorch"] = {
300121,
},
["Scrapmaster's Blowtorch"] = {
300122,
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
301886,
},
["Shorting Bit Band"] = {
300127,
301887,
},
["Protecting Bit Band"] = {
300128,
301884,
},
["Self-Destruct Protocol"] = {
300129,
},
["Trogg Helmet 4 (Goggles)"] = {
300130,
},
["Snapped"] = {
300133,
},
["Trashmaster"] = {
300134,
},
["Scrying Stone"] = {
300135,
300328,
300539,
},
["Burst Egg"] = {
300137,
},
["Mechanocrawler Turret"] = {
300138,
},
["Springwaters"] = {
300139,
300157,
},
["Anodized Deflectors"] = {
300140,
},
["Horde War Standard"] = {
300141,
300925,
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
300923,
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
["Tidestallion"] = {
300152,
},
["Crimson Tidestallion"] = {
300153,
},
["Silver Tidestallion"] = {
300154,
},
["[DNT] Chowdown Organizer"] = {
300158,
},
["[DNT] Cosmetic - Flower Base (Medium)"] = {
300164,
},
["Person-Computer Interface"] = {
300168,
},
["Check for Treasure"] = {
300169,
},
["Clockwork Heart"] = {
300170,
300173,
300174,
300210,
},
["Upload: Experimental Adventurer Augment"] = {
300176,
},
["Upload: Beastbot Powerpack"] = {
300178,
},
["Upload: Mechanocat Laser Pointer"] = {
300179,
},
["Riding Macaw - Exit at Start"] = {
300180,
},
["Upload: G99.99 Landshark"] = {
300181,
},
["Upload: Emergency Rocket Chicken"] = {
300182,
},
["Upload: Scrap Trap"] = {
300183,
},
["Upload: Rustbolt Resistance Insignia"] = {
300184,
},
["Upload: Rustbolt Requisitions"] = {
300185,
},
["Upload: Rustbolt Kegerator"] = {
300186,
},
["Upload: Rustbolt Gramophone"] = {
300187,
},
["Scrap Cannon"] = {
300188,
},
["Upload: Protocol Transference Device"] = {
300189,
},
["Upload: Mechano-Treat"] = {
300190,
},
["Upload: Holographic Digitalization Relay"] = {
300191,
},
["Upload: Emergency Repair Kit"] = {
300192,
},
["Upload: Emergency Powerpack"] = {
300193,
},
["Upload: Canned Minnows"] = {
300194,
},
["Scrap Cannon Cosmetic"] = {
300195,
},
["Upload: BAWLD-371"] = {
300196,
},
["Upload: Battle Box"] = {
300197,
},
["Upload: Extrordinary Adventurer Augment"] = {
300198,
},
["Upload: Advanced Adventurer Augment"] = {
300199,
},
["Shock Coil"] = {
300207,
},
["Upload: Personal Time Displacer"] = {
300208,
},
["Upload: Orange Spraybot"] = {
300209,
},
["Locked Out"] = {
300212,
},
["Flying Unlocked: Kua'fon"] = {
300214,
},
["Upload: Green Spraybot"] = {
300215,
},
["Upload: Blue Spraybot"] = {
300216,
},
["Upload: Utility Mechanoclaw"] = {
300217,
},
["Upload: Microbot XD"] = {
300218,
},
["Upload: Perfectly Timed Differential"] = {
300219,
},
["Upload: Anti-Gravity Pack"] = {
300220,
},
["Upload: Rustbolt Pocket Turret"] = {
300221,
},
["Upload: Annoy-o-Tron Gang"] = {
300222,
},
["Sanity Wall"] = {
300223,
300264,
305934,
},
["Upload: Encrypted Black Market Radio"] = {
300224,
},
["Upload: Re-Procedurally Generated Punchcard"] = {
300225,
},
["Upload: TK32[DNT]"] = {
300226,
},
["Upload: TK33[DNT]"] = {
300227,
},
["Upload: TK34[DNT]"] = {
300228,
},
["Upload: TK35 [DNT]"] = {
300229,
},
["Upload: TK36[DNT]"] = {
300230,
},
["Upload: TK37[DNT]"] = {
300231,
},
["Upload: TK38[DNT]"] = {
300232,
},
["Upload: TK39[DNT]"] = {
300233,
},
["Upload: TK40[DNT]"] = {
300234,
},
["Upload: TK41[DNT]"] = {
300235,
},
["Upload: TK42[DNT]"] = {
300236,
},
["Upload: TK43[DNT]"] = {
300237,
},
["[DNT] Client Scene"] = {
300238,
},
["Upload: TK44[DNT]"] = {
300239,
},
["Listen"] = {
300243,
300247,
300248,
300249,
300250,
300252,
300253,
300254,
300255,
300256,
300262,
300263,
363968,
1290502,
},
["Raging Rapids"] = {
300244,
},
["Follow Taxi Path"] = {
300246,
301203,
},
["Disable Ancient Ward"] = {
300258,
300298,
300299,
300301,
300303,
300304,
300305,
300306,
300311,
300327,
300329,
300330,
300339,
300340,
300341,
300343,
300350,
300891,
},
["Whispering"] = {
300259,
},
["Personal Time Displacer"] = {
300265,
},
["Orange Spraybot"] = {
300266,
},
["Green Spraybot"] = {
300267,
},
["Blue Spraybot"] = {
300268,
},
["Utility Mechanoclaw"] = {
300269,
301054,
},
["Microbot XD"] = {
300270,
301055,
},
["Perfectly Timed Differential"] = {
300271,
},
["Anti-Gravity Pack"] = {
300272,
302677,
303841,
},
["Rustbolt Pocket Turret"] = {
300273,
302841,
302843,
},
["Annoy-o-Tron Gang"] = {
300274,
302882,
302883,
378032,
},
["Hatchery Egg"] = {
300276,
},
["Re-Procedurally Generated Punchcard"] = {
300277,
},
["Galvanic Oscillator"] = {
300278,
},
["Chain Ignitercoils"] = {
300279,
},
["TK34[DNT]"] = {
300280,
},
["TK35[DNT]"] = {
300281,
},
["TK36[DNT]"] = {
300282,
},
["TK37[DNT]"] = {
300283,
},
["TK38[DNT]"] = {
300284,
},
["TK39[DNT]"] = {
300285,
},
["TK40[DNT]"] = {
300286,
},
["TK41[DNT]"] = {
300287,
},
["TK42[DNT]"] = {
300288,
},
["TK43[DNT]"] = {
300289,
},
["TK44[DNT]"] = {
300290,
},
["S.P.A.R.E. Crate"] = {
300291,
},
["[DNT] Chowdown Winner"] = {
300295,
},
["Divebomb"] = {
300302,
322724,
322725,
324480,
324482,
},
["Eggsplosion"] = {
300308,
1268802,
1268961,
1270611,
1286972,
1290432,
},
["Tidal Spray"] = {
300309,
300373,
},
["Floating Water"] = {
300313,
},
["Ping Alexstrasza"] = {
300315,
300316,
300317,
306353,
306354,
306355,
},
["Shadowy Ghost Pet Visual"] = {
300319,
},
["Ideas - Gazlowe - Horde"] = {
300320,
},
["Ideas - Gazlowe - Alliance"] = {
300321,
},
["Ideas - Prince Erazmin"] = {
300322,
},
["Ideas - Overspark - Alliance"] = {
300323,
},
["Ideas - Overspark - Horde"] = {
300324,
},
["Golden Cricket"] = {
300325,
},
["Ideas - Waren Gearhart"] = {
300326,
},
["Ideas - Christy Punchcog"] = {
300331,
},
["Ideas - Grizzek"] = {
300333,
},
["Ideas - Saffy"] = {
300336,
},
["Ideas - Recycler Kerchunk"] = {
300338,
},
["Ursine Adept"] = {
300346,
},
["Chromie Teleport"] = {
300347,
343942,
},
["Merithra Teleport"] = {
300348,
},
["Feline Adept"] = {
300349,
},
["Surging Fist"] = {
300351,
300353,
300354,
300355,
320759,
},
["Ideas - Flip Quickcharge"] = {
300356,
},
["Ideas - Pristy Quickcharge"] = {
300357,
},
["Ideas - Ricket"] = {
300358,
},
["Ideas - Cork Stuttguard"] = {
300360,
},
["Ideas - Bolten Springspark"] = {
300361,
},
["Final Word Visual"] = {
300362,
},
["Ghostly Whelpling"] = {
300367,
},
["Travel to Tiragarde"] = {
300372,
},
["Clean Up Fight Debuffs"] = {
300376,
},
["Ride Azure Skywing"] = {
300377,
},
["[DNT] Remove Item"] = {
300380,
381600,
381895,
381941,
382462,
414389,
414435,
415966,
440796,
449346,
454946,
1247692,
1278995,
1284595,
1289570,
1289577,
},
["Affix Controller"] = {
300383,
},
["Decimator"] = {
300385,
300388,
300411,
300412,
300426,
360561,
360562,
360565,
360858,
364488,
364493,
364942,
364943,
1270704,
},
["Minimancer"] = {
300387,
},
["[DNT] Cosmetic - Hozen Squid Hat"] = {
300389,
},
["Post Christy Punchcog"] = {
300390,
},
["10% Wrapper - Rustbolt Rebellion"] = {
300391,
},
["Summon Izira Gearsworn"] = {
300392,
300393,
},
["Fervent Bolt"] = {
300395,
},
["Ping Dragons"] = {
300397,
},
["Alexstrasza Teleport"] = {
300398,
},
["[DNT] Ping Huxzar 1"] = {
300399,
},
["[DNT] Ping Elryna 1"] = {
300400,
},
["[DNT] Ping Snapdragon 1"] = {
300401,
},
["Ritual Scene"] = {
300402,
},
["Thunderous Fists"] = {
300403,
300404,
},
["[DNT] Cosmetic - Hozen Squid Head"] = {
300405,
},
["[DNT] Brew Channel"] = {
300406,
},
["Overzealous Hulk"] = {
300408,
},
["Cosmetic - Hozen Idol"] = {
300413,
},
["Gushing"] = {
300417,
},
["[DNT] Create Complimentary Brewfest Sampler"] = {
300418,
},
["Lulling"] = {
300419,
},
["Commanding"] = {
300421,
301064,
},
["[DNT] Brew Omni"] = {
300422,
},
["Reinforcing"] = {
300423,
300984,
300985,
300986,
300987,
336010,
369906,
1233782,
},
["[DNT] Brew Explosion"] = {
300425,
},
["Palace Entrance"] = {
300430,
305611,
305613,
},
["Teleport: Operation: Mechagon"] = {
300433,
},
["Grasping Hex"] = {
300436,
},
["Cleanse Corrupted Heart"] = {
300437,
},
["Minor Movement Speed+"] = {
300438,
},
["Reactive Bubble"] = {
300440,
300493,
},
["[DNT] Brewfest Reveler"] = {
300441,
300442,
300443,
300444,
300445,
300446,
300447,
300448,
300449,
300450,
300451,
300452,
300453,
300454,
300455,
300456,
300457,
300458,
300459,
300460,
300461,
300462,
},
["[DNT] Laser Eyes"] = {
300463,
},
["Pocket-Sized Computation Device"] = {
300465,
},
["Show All Recipes"] = {
300467,
},
["[DNT] Kua Kill Credit"] = {
300468,
},
["[DNT] Event Creatures Alive"] = {
300469,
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
318389,
391823,
},
["Damaged Visual FX"] = {
300471,
},
["Summon Baker"] = {
300475,
},
["Jump Trigger Visual"] = {
300477,
332479,
338297,
},
["Divide and Conquer"] = {
300478,
300480,
305415,
307331,
307332,
384689,
384691,
403516,
403549,
403727,
},
["Teleport: Mechagon Dungeon Exit"] = {
300481,
},
["Boss 01 Defeated"] = {
300482,
305618,
305619,
},
["Queen Azshara Taunts"] = {
300483,
},
["Fake Questgiver"] = {
300484,
},
["Energize Ward of Power"] = {
300490,
303175,
303697,
},
["Jump Cooldown"] = {
300495,
},
["Zealous Eruption"] = {
300500,
301807,
301808,
},
["Warn Players of Maniacal Dogma"] = {
300501,
},
["Arcane Mastery"] = {
300502,
385441,
1236712,
1236721,
1241729,
},
["[DNT] Unpowered"] = {
300505,
},
["[DNT] Maintain Summon: Kelya"] = {
300506,
300509,
},
["Brainstorm New Inventions"] = {
300507,
},
["Weakening Hex"] = {
300508,
},
["Quiet Suicide (Fire)"] = {
300510,
},
["Hide Locked Recipes"] = {
300511,
},
["[DNT] Ping Kelya 1"] = {
300513,
},
["[DNT] Power Beam"] = {
300516,
300767,
300776,
300778,
300779,
300780,
300781,
300782,
300783,
1230797,
},
["Event Creatures Defeated"] = {
300517,
},
["Song of Azshara"] = {
300524,
303706,
303712,
303717,
},
["Mind Carver"] = {
300526,
300529,
300530,
},
["Cognitive Dissonance"] = {
300527,
},
["Cognitive Destruction"] = {
300528,
},
["Shopping!"] = {
300533,
300534,
300535,
300536,
300537,
300538,
},
["[DNT] Place Blessing"] = {
300540,
},
["Place Blessing"] = {
300541,
},
["Summon Inn Keeper"] = {
300542,
},
["Song of Hope"] = {
300543,
300544,
},
["Mighty Rupture"] = {
300545,
300546,
},
["Icy Barrage"] = {
300552,
300553,
300554,
300555,
300556,
},
["PvP Supply Drop Open - Horde Wins (Nazjatar)"] = {
300558,
},
["PvP Supply Drop Open - Alliance Wins (Nazjatar)"] = {
300559,
},
["[DNT] Summon Magni"] = {
300564,
300565,
311104,
311105,
},
["Center Room Revealed"] = {
300567,
},
["Eel Boss Approach"] = {
300568,
},
["Archive Overload"] = {
300569,
300572,
},
["First Font of Power Destroyed"] = {
300570,
},
["Player Statue"] = {
300571,
300583,
300589,
},
["Perseverance"] = {
300573,
300575,
300576,
300577,
308443,
312927,
312928,
},
["Summon Player Statue"] = {
300574,
300588,
},
["Rage Boss Approach"] = {
300578,
300992,
},
["Will of the Naga Queen"] = {
300579,
},
["Last Font of Power Destroyed"] = {
300580,
},
["A Dark Presence in the Palace"] = {
300581,
},
["Ashvane Betrayed"] = {
300582,
},
["Reality Portal"] = {
300584,
302198,
302200,
302202,
302219,
303297,
},
["Ashvane Defeated"] = {
300585,
},
["Hatchery Approach"] = {
300586,
},
["Gushing Geyser"] = {
300590,
300593,
300595,
},
["Naga Council Approach"] = {
300591,
},
["Naga Council Defeated"] = {
300594,
},
["Herald of N'zoth Approach"] = {
300597,
},
["Archival Corruption"] = {
300598,
},
["Piercing Spear"] = {
300600,
300601,
300602,
300604,
300607,
302709,
454352,
454357,
},
["[DNT] Summon Alemental Keg"] = {
300603,
302811,
},
["Herald of N'zoth Defeated"] = {
300608,
},
["Fanged Bite"] = {
300610,
357953,
},
["Binding Kelp"] = {
300611,
300614,
300653,
300684,
},
["Enhance Synapses"] = {
300612,
},
["Mount Equipment Login Check"] = {
300617,
},
["Mass Prospect Osmenite"] = {
300619,
},
["Access: Charging Station"] = {
300623,
300627,
300765,
300794,
},
["Shattered Shield"] = {
300626,
},
["Void Twister"] = {
300629,
300630,
},
["Summon Shandris Feathermoon"] = {
300632,
301420,
},
["Shandris Feathermoon is Near"] = {
300633,
301415,
},
["Gathering Nightmare"] = {
300635,
300636,
300732,
},
["Raven - Kill Me"] = {
300637,
},
["Cancel + Start Conversation"] = {
300639,
},
["First Arcanist Thalyssra is Near"] = {
300641,
302227,
},
["Force Allow Ground Mounts"] = {
300644,
},
["[DNT] Conversation - First Pack Death"] = {
300649,
},
["Suffocating Smog"] = {
300650,
446328,
446332,
458430,
},
["Summon Scale"] = {
300655,
300823,
},
["[DNT] Ping - Trap Room RP"] = {
300658,
},
["Consuming Slime"] = {
300659,
},
["Recruits"] = {
300662,
300666,
300680,
},
["Summon Lindie Guardian"] = {
300664,
},
["Toxic Fog"] = {
300665,
300670,
300675,
},
["[DNT] Ping Direhorn - Near Grass"] = {
300673,
},
["Summon Alarian Guardian"] = {
300677,
},
["[DNT] Update Phases"] = {
300679,
301744,
359620,
368213,
418843,
440618,
440623,
453079,
1288753,
},
["Create Rising Glory"] = {
300692,
},
["Resilient Soul"] = {
300695,
316911,
340843,
457427,
},
["Whirling-Zap-O-Matic"] = {
300696,
},
["Summon Bjorn Guardian"] = {
300697,
300700,
},
["Frostvenom Tipped"] = {
300698,
300699,
},
["Rimefrost"] = {
300701,
},
["[DNT] Conversation - First Trap Deactivated"] = {
300703,
},
["[DNT] Conversation - Last Trap Deactivated"] = {
300704,
},
["Septic Taint"] = {
300705,
},
["Toxic Tendrils"] = {
300706,
},
["Whirling Zap-O-Matic"] = {
300708,
},
["Teleport: Radiance of Azshara"] = {
300710,
},
["Teleport: Blackwater Behemoth"] = {
300711,
},
["Teleport: Lady Ashvane"] = {
300712,
},
["Teleport: The Hatchery"] = {
300713,
},
["Potion of Unbridled Fury"] = {
300714,
300717,
300749,
300750,
300751,
},
["Summon Laser Bunny"] = {
300716,
315359,
},
["Septic Ground"] = {
300719,
300962,
},
["Teleport: Naga Council"] = {
300720,
},
["Whirling Zap-O-Matic Beam"] = {
300721,
},
["Teleport: Za'qul"] = {
300723,
},
["Teleport: Azshara"] = {
300724,
},
["Cancel NRG-100 Auras + Flag Tracking Quest"] = {
300726,
},
["Summon Kee-La Guardian"] = {
300727,
},
["Door of Shadows"] = {
300728,
319284,
320706,
320853,
323951,
323952,
328248,
329104,
329106,
330957,
337252,
337254,
340570,
341749,
341796,
341820,
345375,
345376,
346422,
346466,
346479,
346482,
346512,
347023,
362198,
374133,
441569,
441570,
441571,
},
["Vitality Guillotine"] = {
300730,
300731,
},
["Sated Guillotine"] = {
300733,
},
["[DNT] Ping - Watcher Boss Defeated"] = {
300737,
},
["Electric Climb"] = {
300739,
300740,
},
["Potion of Wild Mending"] = {
300741,
300744,
300752,
300753,
300754,
},
["Insatiable Torment [DNT]"] = {
300742,
},
["Shield of the Corruptor"] = {
300746,
},
["Celestial Claw"] = {
300747,
},
["Create Nightshade"] = {
300748,
},
["Zapper Blast"] = {
300755,
},
["Straddling Sage Agate"] = {
300756,
},
["[DNT] Console Visual"] = {
300758,
359941,
},
["[DNT] Powered"] = {
300763,
},
["Slimebolt"] = {
300764,
},
["Hold Chicken"] = {
300766,
},
["Blade of the Lifetaker"] = {
300771,
300772,
347976,
347977,
},
["Slimewave"] = {
300774,
300777,
300787,
300816,
},
["Teleport: Nazjatar Raid"] = {
300775,
},
["Access Purchased"] = {
300790,
},
["[DNT] Cooldown"] = {
300792,
397482,
},
["Touch of the Unseen"] = {
300796,
300803,
},
["Create Marrowroot"] = {
300798,
},
["[DNT] Wayshrine Vehicle"] = {
300799,
},
["Swirling Tides"] = {
300805,
300806,
},
["Mystical Bulwark"] = {
300813,
300814,
},
["Flux - Complain (JDA)"] = {
300815,
},
["Harpy Snags Horde"] = {
300819,
},
["Highborne Compendium of Sundering"] = {
300830,
302188,
},
["Kill Credit: Heart Forge"] = {
300831,
},
["Volcanic Pressure"] = {
300832,
},
["Kill Credit: Major Interact"] = {
300833,
},
["[DNT] Summon Dark Iron Cog"] = {
300834,
302812,
},
["Oozing Power"] = {
300835,
},
["Ping Alliance to Summon Harpy (DNT)"] = {
300836,
},
["Trapped Squirt Bot"] = {
300838,
},
["Burning Ooze"] = {
300840,
300841,
},
["Liquid Prison"] = {
300842,
},
["Void Residue"] = {
300847,
329575,
329577,
},
["Controlled Release"] = {
300848,
},
["Ping Rupert to Summon Harpy (DNT)"] = {
300849,
},
["Titan Console"] = {
300850,
301632,
446324,
},
["Flaming Eruption"] = {
300852,
300853,
300865,
300868,
300910,
},
["Cover Spell - Trigger Explosives"] = {
300854,
},
["Harrowing Volley"] = {
300855,
304870,
304875,
},
["Painful Bite"] = {
300856,
},
["Viscous Goop"] = {
300859,
},
["[DNT] Cosmetic - Shield Visual"] = {
300862,
},
["Ping Rupert to Cancel Summon (STM)"] = {
300863,
},
["Essence of Azeroth"] = {
300866,
301483,
},
["Set Player as Loyalist [DNT]"] = {
300871,
},
["Kill Credit: Minor Interact"] = {
300881,
309491,
},
["Inversion Sickness"] = {
300882,
300883,
300888,
300889,
300957,
},
["Destroy Font of Power"] = {
300884,
},
["Putrid Nova"] = {
300885,
},
["Squirt Bot Path Timer"] = {
300886,
300950,
},
["Aqir Pod"] = {
300887,
},
["[DNT] Knockback"] = {
300890,
315182,
316366,
397451,
449122,
452330,
1222792,
1231114,
1237239,
1289972,
1308204,
},
["Cleansing Spray"] = {
300894,
},
["Netherforged Armor"] = {
300896,
},
["[DNT] Direhorn Transfer"] = {
300897,
},
["Deepening Soulcore"] = {
300898,
300908,
300909,
300945,
},
["Vigilant Sentry"] = {
300905,
300911,
300912,
},
["Highborne Compendium of Storms"] = {
300913,
300919,
302189,
},
["Orb of the Drowned"] = {
300914,
300916,
300926,
300931,
},
["Cancel Whimsy Realm"] = {
300915,
},
["Storms Reckoning"] = {
300917,
},
["Brinestone"] = {
300918,
},
["Aquaphile"] = {
300921,
},
["Shadowlands Herbalism"] = {
300932,
},
["Adventurous Hopling"] = {
300934,
},
["Summon Scrapbot"] = {
300937,
},
["Glowing Green Manapearl"] = {
300939,
},
["Glowing Red Manapearl"] = {
300940,
},
["Cosmetic - Ranishu Eat Trash Cube - Breakable"] = {
300941,
},
["What's in the Box?"] = {
300942,
},
["Ravished"] = {
300947,
},
["Heart of Azeroth Slot Unlock"] = {
300949,
},
["[DNT] Credit - Step 5 Complete"] = {
300951,
},
["Caustic"] = {
300954,
},
["Rusty"] = {
300955,
408106,
},
["Chase Off"] = {
300956,
},
["[DNT] Faceless Whisper"] = {
300958,
},
["[DNT] Conversation - Faceless Boss Defeated"] = {
300959,
},
["[DNT] Void Base"] = {
300964,
},
["Ingenious Mana Battery"] = {
300969,
300970,
300971,
300989,
307216,
},
["Naga Spawn Visual"] = {
300973,
},
["Glowing Yellow Manapearl"] = {
300974,
},
["Earthen Spike"] = {
300975,
},
["Seething Blood"] = {
300976,
},
["Not Ready For Quest Credit"] = {
300977,
300981,
},
["[DNT] Emerald Dragonscale"] = {
300979,
},
["Seething Residue"] = {
300982,
300983,
},
["[DNT] Hold Barrel"] = {
300988,
322471,
370110,
370798,
},
["[DNT] Ping - Lift Taken"] = {
300995,
},
["Rage of Azshara"] = {
300997,
303944,
},
["Spark Shock"] = {
300999,
301002,
301004,
301005,
301006,
314682,
},
["Seething Nova"] = {
301000,
301003,
},
["Dark Ichor"] = {
301008,
301147,
301154,
323461,
323462,
323464,
},
["Zanj'ir Poker"] = {
301015,
},
["Judgment of Mecahgon"] = {
301017,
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
302102,
302148,
},
["Lost Robogrip"] = {
301053,
},
["Microbot 8D"] = {
301056,
},
["Judgment Ping"] = {
301059,
301071,
},
["Ping Watcher"] = {
301060,
},
["[DNT] Hold Barrel Run"] = {
301066,
},
["[DNT] Credit - Scenario Complete"] = {
301070,
304268,
316230,
},
["Teleport: Chamber of the Heart"] = {
301072,
},
["Judgement of Mechagon"] = {
301074,
},
["[DNT] Summon Interrogator's Whisper"] = {
301077,
},
["Collect Loot"] = {
301080,
301085,
301086,
301090,
},
["Update Phases - Black Winged Shadow"] = {
301082,
},
["Hot-Spring Gulper Fishing"] = {
301092,
},
["Entering Catacombs"] = {
301097,
314429,
},
["Ping Companion"] = {
301103,
301235,
},
["[DNT] Summon Hozen Totem"] = {
301105,
302813,
},
["Charged Roll"] = {
301119,
301123,
},
["Black Bite"] = {
301121,
301124,
},
["Void Bubble"] = {
301126,
301247,
1234321,
1256022,
1256043,
1256044,
},
["Bonebiter"] = {
301136,
},
["Arachnoid Skitterbot"] = {
301137,
},
["Preparing Gryphon"] = {
301139,
},
["Follower: Captain"] = {
301140,
},
["Cheat Death - test spell DNT"] = {
301144,
},
["Summit Zephyr"] = {
301157,
},
["Scold"] = {
301160,
},
["Echoing Oozeling"] = {
301162,
},
["Imbalanced"] = {
301163,
301164,
},
["Gryphon Ride Complete (DNT)"] = {
301165,
},
["Repeat Performance"] = {
301169,
301244,
303126,
304409,
304410,
},
["Power Lines"] = {
301171,
301172,
301173,
},
["Pick a Ultimate"] = {
301179,
},
["Robot Death"] = {
301181,
},
["Cosmetic - Sleep Zzz - Back Sleeper"] = {
301182,
},
["Cosmetic Crash"] = {
301183,
},
["Examine Wounds"] = {
301186,
},
["Console"] = {
301188,
1232540,
},
["Deathly Bargain"] = {
301192,
},
["Play Scene - Waterfall Ship"] = {
301198,
303129,
},
["Scott Test Vehicle Record"] = {
301201,
},
["Scott Test Interactible Conditions"] = {
301202,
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
["Nibble"] = {
301234,
332656,
335863,
340631,
346861,
466308,
},
["Fill"] = {
301275,
301276,
301277,
301997,
301998,
302000,
339799,
},
["Abyssal Healing Potion"] = {
301308,
301310,
301311,
301312,
},
["Summon the Breathless"] = {
301309,
304377,
},
["Long Circuit"] = {
301330,
301349,
301381,
301388,
},
["[DNT] Timer Aura"] = {
301334,
395459,
395627,
395628,
395629,
436082,
},
["[DNT] Event Complete"] = {
301339,
},
["Jagged Metal Rusty-O"] = {
301358,
},
["Seabreeze Saddle Blanket"] = {
301367,
301403,
},
["Slime Nova"] = {
301372,
},
["Seabreaze Saddle Blanket"] = {
301378,
},
["[DNT] All Waves Complete"] = {
301390,
},
["[DNT] Wave Counter"] = {
301391,
301464,
},
["Mecha-Bytes"] = {
301392,
},
["Dredged Leather Bladder"] = {
301405,
},
["Decree: Repeat Performance"] = {
301408,
},
["Top Gears"] = {
301418,
301423,
301473,
},
["Controlled Burst"] = {
301424,
301425,
305787,
},
["Tussel Tonks Boss Aggro Conversation"] = {
301429,
},
["Summon Water Wall"] = {
301432,
},
["Temporary Force Field"] = {
301434,
301561,
},
["Track Nathanos"] = {
301463,
301720,
301746,
301747,
},
["Jelly Aggression"] = {
301465,
},
["Cosmetic - Hold Toolbox"] = {
301466,
},
["To Nazjatar! [DNT]"] = {
301467,
301468,
301469,
301470,
},
["Kill Credit - Ritual Incremented"] = {
301471,
},
["Exiting Catacombs"] = {
301472,
},
["Empowered Water"] = {
301474,
301481,
},
["Disable Water"] = {
301475,
301482,
301763,
},
["Channel Energy"] = {
301476,
301478,
301749,
301752,
1293867,
1303967,
},
["Piercing Barb"] = {
301477,
301492,
301494,
301725,
301929,
301930,
305187,
322735,
322736,
379983,
379986,
},
["Free Energy Cell"] = {
301479,
},
["Revival Vehicle Record"] = {
301480,
},
["Ritual Complete - Trigger Attack (DNT)"] = {
301485,
},
["Poultry Eyez"] = {
301487,
},
["Ferocity Circuit"] = {
301490,
},
["Storm Channeling"] = {
301493,
},
["Crushing Axe"] = {
301496,
301498,
301533,
456655,
456656,
456658,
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
["Inside of the Arena"] = {
301501,
},
["Attaching Pressure Relief Valve"] = {
301505,
301555,
301566,
},
["[DNT] Tier 1 Chest"] = {
301507,
},
["[DNT] Tier 2 Chest"] = {
301508,
},
["[DNT] Tier 7 Chest"] = {
301509,
},
["[DNT] Tier 6 Chest"] = {
301510,
},
["[DNT] Tier 5 Chest"] = {
301511,
},
["[DNT] Tier 4 Chest"] = {
301512,
},
["[DNT] Tier 3 Chest"] = {
301513,
},
["Out of Bounds Tester"] = {
301514,
301515,
},
["Unsettling Mist"] = {
301516,
},
["Massive Energy Spike"] = {
301518,
},
["Empowered Fire"] = {
301519,
301563,
},
["Disable Fire"] = {
301520,
301568,
},
["Claim Charged Scale"] = {
301522,
301654,
},
["Bioelectrify"] = {
301524,
304183,
},
["Empower Dormant Scale"] = {
301527,
},
["Cancel Empower Dormant Scale"] = {
301529,
},
["Superconductive"] = {
301531,
},
["Free Captives"] = {
301534,
301538,
301539,
301540,
301541,
},
["Empowered Earth"] = {
301546,
301571,
},
["Disable Earth"] = {
301547,
301573,
},
["[DNT] Participation Credit"] = {
301551,
308295,
312842,
313000,
313004,
313027,
313150,
313510,
313544,
313596,
314011,
314098,
314189,
315620,
317379,
},
["Relieving Pressure"] = {
301552,
301556,
301569,
},
["Flight Master: Kelya Moonfall"] = {
301553,
},
["Anodized Deflection"] = {
301554,
},
["Cosmetic - Smoking"] = {
301560,
301565,
301567,
},
["Push the Big Red Button"] = {
301572,
},
["Shiver Venom"] = {
301576,
301624,
},
["Dismiss Shandris"] = {
301577,
},
["Spiritual Healing Potion"] = {
301578,
307192,
},
["Clear Nearby Pools"] = {
301582,
},
["Targeted Laceration"] = {
301583,
},
["The Doppel Gate"] = {
301584,
301593,
301595,
},
["Azshara Taunt 01"] = {
301585,
},
["Toxic Wave Precast Yell"] = {
301586,
},
["Carry Naga Books"] = {
301588,
},
["Machine Trap - Player (Reverse Cast)"] = {
301594,
},
["Image of Azshara"] = {
301597,
},
["Statue (DNT)"] = {
301614,
},
["Bar Patron"] = {
301615,
},
["Propagating"] = {
301616,
},
["Cancel: Propagating"] = {
301617,
},
["Azshara Taunt 02"] = {
301618,
},
["[DNT] Mug Offhand"] = {
301619,
},
["Summon The Doppel Gang"] = {
301620,
},
["Discard Robo-Waste"] = {
301623,
301872,
},
["Elemental Eruption"] = {
301625,
},
["Relic of the Black Empire"] = {
301628,
301699,
},
["[DNT] Flower Patch + Sunshaft"] = {
301630,
},
["Jake Test Interactible Conditions"] = {
301631,
},
["[DNT] Flower Patch"] = {
301635,
},
["Increment World State"] = {
301636,
348834,
348835,
},
["Doppel Ganger Death"] = {
301637,
},
["Quest Invis 6"] = {
301639,
},
["Chitterspine Corpse Pile"] = {
301640,
},
["Gladiatorial Echoes"] = {
301641,
},
["Void Power"] = {
301643,
301644,
432225,
432226,
},
["Walton Conversation"] = {
301645,
},
["Contribute: Resource Value (40%)"] = {
301646,
},
["Contribute: Resource Value (16%)"] = {
301649,
},
["Contribute: Resource Value (80%)"] = {
301650,
},
["Mod Scale 120%"] = {
301651,
},
["Contribute: Resource Value (6%)"] = {
301652,
},
["Forlorn Fate"] = {
301653,
301665,
},
["[DNT] Scale of the Blue Aspect"] = {
301655,
},
["Mental Collapse"] = {
301656,
301771,
301773,
301774,
301795,
},
["Soul Tether"] = {
301657,
301937,
301944,
444665,
444666,
444667,
444670,
444677,
1242867,
1242882,
1242883,
1242900,
1243162,
1245948,
1245978,
},
["Charge to Dest"] = {
301664,
},
["Nature Burst"] = {
301666,
301668,
},
["Kalecgos' Teleport"] = {
301669,
},
["PTR ONLY Set 8.1.5 Loyalist Choice [DNT]"] = {
301672,
},
["PTR ONLY Set 8.1.5 Non-Loyalist Choice [DNT]"] = {
301673,
},
["[DNT] Ellen Shadow State"] = {
301675,
},
["Kill Credit: Doppel Gate Event"] = {
301678,
},
["Rapid Fire Dummy"] = {
301682,
},
["Spiritual Mana Potion"] = {
301683,
307193,
},
["Soul Chains"] = {
301684,
301710,
342153,
353531,
353532,
354081,
354082,
},
["Health Monitor"] = {
301685,
474287,
},
["Drill Rig Tutorial: Send Event"] = {
301688,
},
["Farstrider Volley"] = {
301690,
301694,
301721,
},
["Eye of the Farstriders"] = {
301693,
},
["PH Nazjatar Upgrade"] = {
301695,
301696,
301697,
301698,
301700,
301702,
301703,
301704,
301705,
301706,
},
["Enhance Item"] = {
301701,
301772,
},
["Seen Horde (DNT)"] = {
301707,
},
["Empower Item"] = {
301708,
},
["Endless Doom"] = {
301709,
301716,
301717,
301729,
301748,
},
["Arcane Memory"] = {
301713,
},
["Kill Credit: Threat List"] = {
301718,
302154,
344116,
344119,
344201,
344319,
},
["Farstrider Barrage"] = {
301723,
},
["Memory of the Pact"] = {
301727,
314461,
},
["[DNT] Tankard Main Hand"] = {
301728,
},
["Endless Destruction"] = {
301730,
},
["Baine Gossip Update"] = {
301731,
},
["Pneumatic Crush"] = {
301734,
},
["Benthic Arcanocrystal - Activate"] = {
301736,
301761,
305204,
},
["Icestorm"] = {
301737,
301742,
376657,
376658,
376659,
393914,
393915,
393917,
397023,
},
["Benthic Arcanocrystal - Deactivate"] = {
301738,
301762,
},
["Benthic Arcanocrystal"] = {
301739,
301758,
},
["Full of Waste"] = {
301740,
},
["Fixate on Tess"] = {
301750,
},
["Drop Waste"] = {
301751,
},
["Tessellated Lightning"] = {
301753,
301754,
},
["Pyroclasmic Arcanocrystal"] = {
301765,
301900,
},
["Pyroclasmic Arcanocrystal - Activate"] = {
301766,
301898,
305205,
},
["Pyroclasmic Arcanocrystal - Deactivate"] = {
301767,
301899,
},
["Verdant Heart"] = {
301768,
},
["Dark Torment"] = {
301769,
},
["Track Tess"] = {
301775,
},
["Play Scene - Seeing the Army"] = {
301776,
302567,
},
["Empty - Base"] = {
301777,
},
["Construction - Gears Visual - Reclamation Rig"] = {
301782,
},
["Summon Human Warrior"] = {
301783,
},
["Has Contributed to Reclamation Rig"] = {
301784,
},
["AOE Kill Credit: Reclamation Rig"] = {
301785,
},
["Ping Alliance to Capture Horde (DNT)"] = {
301787,
},
["Holographic Visual"] = {
301789,
301806,
},
["Lithic Arcanocrystal"] = {
301791,
301859,
},
["[DNT] Check for Toy"] = {
301792,
},
["Lithic Arcanocrystal - Activate"] = {
301793,
301896,
305207,
},
["Lithic Arcanocrystal - Deactivate"] = {
301794,
301897,
},
["Summon Fighter"] = {
301796,
},
["Summon Night Elf Warrior"] = {
301797,
},
["Quest Boss Hunter Killer - Add Players to Threat List"] = {
301811,
301812,
301813,
},
["Summon Cosmetic"] = {
301814,
},
["Sludge Belch"] = {
301816,
302196,
332723,
332725,
332735,
332747,
},
["Void Dance"] = {
301819,
301821,
301835,
301837,
301838,
301839,
301840,
301842,
301847,
301933,
},
["Contribute: Resource Value (60%)"] = {
301824,
},
["Silivaz's Touch"] = {
301825,
301828,
},
["Spam Get 'Em!"] = {
301827,
},
["Pashmar's Touch"] = {
301829,
301830,
},
["Fed Up"] = {
301831,
},
["Fanatical Zeal"] = {
301832,
314383,
},
["Venomous Shivers"] = {
301834,
305290,
},
["Empowered Eruption"] = {
301836,
301849,
301851,
301862,
},
["Piston Punch"] = {
301844,
451128,
456611,
},
["Summon Norbit"] = {
301845,
301848,
302310,
},
["Mind Lost Remove Interactibility"] = {
301846,
},
["Summoned Nuke Bot - Abandon Vehicle"] = {
301852,
},
["Pirate Bot Hop"] = {
301860,
},
["Army Gather"] = {
301863,
},
["Aqua Jog"] = {
301865,
},
["Mega Sap"] = {
301866,
},
["Find Player"] = {
301868,
},
["Gramophone: Gnomeregan"] = {
301873,
},
["Music Choice: No Music"] = {
301874,
},
["Deepwaters"] = {
301875,
301877,
301879,
301882,
},
["Music Choice: Gnomeregan"] = {
301878,
},
["Empowered Deepwaters"] = {
301883,
301885,
},
["Empowered Earthbolt"] = {
301889,
301890,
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
["Run away!"] = {
301902,
},
["Projection State"] = {
301904,
302327,
},
["Teleport to Capper Boss"] = {
301905,
},
["[DNT] Loot Cooldown"] = {
301906,
},
["Cosmetic Fire (Structure)"] = {
301908,
},
["Azshara Taunt 03"] = {
301909,
},
["Azshara Taunt 04"] = {
301910,
},
["Already Completed"] = {
301926,
},
["Accept \"The Laboratory of Mardivas\""] = {
301927,
},
["Summon Okani"] = {
301934,
302607,
},
["Ready to Toast"] = {
301939,
},
["Manapoof Link: Stratholme"] = {
301941,
},
["Already Locked In"] = {
301942,
},
["[DNT] Honey Smash"] = {
301943,
},
["Toast the Resistance"] = {
301945,
},
["Twilight Firestorm"] = {
301950,
301954,
301961,
302055,
302090,
302099,
302105,
},
["Cosmetic - BarPatronStand and Drink Breakable (Gnome Mug)"] = {
301953,
},
["[DNT] Credit - Eastern Marker Examined"] = {
301955,
},
["[DNT] Credit - Western Marker Examined"] = {
301956,
},
["[DNT] Credit - Southern Marker Examined"] = {
301957,
},
["[DNT] Credit - Accord Formed"] = {
301958,
},
["Play Azshara Cutscene"] = {
301959,
},
["Cosmetic - SitChairLow and Drink Breakable (Gnome Mug)"] = {
301960,
},
["[DNT] Conversation - Amathet RP"] = {
301962,
},
["[DNT] Conversation - Aqir RP"] = {
301964,
},
["[DNT] Conversation - N'Zoth RP"] = {
301965,
},
["[DNT] Conversation - Accord RP"] = {
301966,
},
["[DNT] Credit - Threat Complete"] = {
301970,
},
["[DNT] Launch Amathet Threat"] = {
301971,
},
["Summon Keeper"] = {
301974,
301976,
302619,
302640,
},
["Summon Oculeth"] = {
301978,
301983,
},
["Teleport to Chamber of Heart"] = {
301979,
315926,
},
["Abandon Quest - \"They Made Their Choice\""] = {
301980,
},
["Potion of Mental Clarity"] = {
301981,
},
["Water Filled Bladder"] = {
301984,
301987,
301988,
302635,
},
["Gruesome Belcher"] = {
301985,
},
["Gunker Pool Knockback"] = {
301989,
},
["Ziggy"] = {
301992,
},
["Crypt Fiend"] = {
301996,
},
["Tidestone Cleanup"] = {
302002,
},
["Shrieker"] = {
302003,
},
["Dredged Leather"] = {
302007,
302010,
302011,
},
["Skinning Technique: Dredged Leather (Rank 1)"] = {
302008,
},
["Skinning Technique: Dredged Leather (Rank 2)"] = {
302012,
},
["Skinning Technique: Dredged Leather (Rank 3)"] = {
302013,
},
["Cragscale"] = {
302014,
302015,
302016,
},
["Attempting to Rebuild"] = {
302017,
302018,
},
["Dismantled"] = {
302019,
313781,
},
["Talk to Janius"] = {
302020,
},
["BOOM-TASTIC 3000"] = {
302021,
},
["Norbit Rocket"] = {
302022,
302147,
},
["Neri by wreckage"] = {
302024,
},
["Overwhelmed by Whispers"] = {
302026,
},
["Queen's Favor"] = {
302029,
},
["Queen's Disgust"] = {
302030,
304757,
304758,
304759,
304760,
304761,
304762,
304763,
304764,
304766,
304768,
304770,
304771,
},
["Coin Spit"] = {
302038,
302039,
},
["Stand Alone Correct"] = {
302041,
},
["Form Ranks Correct"] = {
302042,
},
["Deferred Sentence Correct"] = {
302043,
},
["Obey or Suffer Correct"] = {
302044,
},
["Repeat Performance Correct"] = {
302045,
},
["Echodivision"] = {
302046,
302051,
302085,
},
["Queen's Displeasure"] = {
302047,
},
["Shadowblood Spittle"] = {
302048,
},
["[DNT] Ping - \"To Ramkahen\" Started"] = {
302050,
},
["Queen's Court Achievement Check"] = {
302054,
},
["Play RTC: Magni, Wrathion"] = {
302057,
302058,
},
["Sparkbolt Volley"] = {
302060,
302088,
302103,
302125,
302128,
},
["Notorious Combatant's Bounty"] = {
302061,
302062,
302063,
302064,
302065,
},
["Notorious Challenger's Bounty"] = {
302066,
302067,
302068,
302069,
302070,
},
["Notorious Duelist's Bounty"] = {
302071,
302072,
302073,
302074,
302075,
},
["Notorious Rival's Bounty"] = {
302076,
302077,
302078,
302079,
302080,
},
["Notorious Elite Bounty"] = {
302081,
},
["Channel Ley Line"] = {
302084,
302091,
302095,
},
["Ping: Run to Oglethorpe"] = {
302086,
},
["Ping: Explode"] = {
302092,
},
["Ping: Guardian"] = {
302093,
},
["Ping: Battle Pet"] = {
302094,
},
["Wandering Phantasm Cosmetic"] = {
302097,
},
["Paladin Spawn Cosmetic"] = {
302101,
},
["Neri Kelpberry"] = {
302108,
},
["[DNT] Teleport"] = {
302109,
302113,
302114,
302899,
304807,
311095,
311598,
314190,
314216,
314632,
314645,
314670,
318317,
319583,
319614,
320150,
321238,
321474,
326225,
329983,
335331,
339548,
339762,
342209,
347261,
347271,
351476,
352497,
353526,
353607,
353608,
353610,
353662,
358839,
359404,
359405,
359406,
360057,
360276,
360306,
360307,
365582,
366210,
372609,
376189,
376277,
385463,
404622,
406972,
406997,
422412,
425834,
430100,
430107,
430136,
430515,
431746,
433558,
433976,
438352,
441512,
457309,
466098,
466122,
466129,
466134,
466140,
466161,
467226,
468218,
469739,
469741,
469885,
469887,
470798,
470860,
471189,
472066,
473787,
1225740,
1225811,
1226497,
1227094,
1227433,
1227795,
1227911,
1238221,
1239272,
1239408,
1239464,
1239466,
1239467,
1239468,
1239469,
1239470,
1239471,
1239472,
1239529,
1239858,
1239943,
1239945,
1239946,
1239951,
1239959,
1240057,
1240372,
1240861,
1240866,
1243957,
1246474,
1247373,
1250422,
1257710,
1258119,
1259271,
1260727,
1262039,
1265365,
1265368,
1265791,
1266224,
1269327,
1270578,
1270725,
1271531,
1271532,
1271533,
1272461,
1272466,
1273130,
1273149,
1278024,
1278031,
1278032,
1279625,
1281347,
1285817,
1286096,
1286153,
1286179,
1286261,
1286410,
1286419,
1286547,
1286588,
1286999,
1287054,
1287303,
1287345,
1289907,
1293600,
1294893,
1294907,
1294918,
1295255,
1318852,
1319068,
1319275,
},
["Beneath the HK-8 Aerial Oppression Unit"] = {
302111,
},
["Voidfangs"] = {
302112,
},
["Music Choice: TBD"] = {
302115,
302116,
302118,
302120,
302122,
},
["Ol' Big Tusk Charge"] = {
302117,
302121,
302124,
302126,
},
["Music Choice: Full Playlist"] = {
302123,
},
["Vinyl: Gnomeregan Forever"] = {
302127,
},
["Blackmane Cosmetic State"] = {
302129,
},
["Cosmetic - Tideskorn Squid Head"] = {
302130,
},
["Trap Close State"] = {
302132,
},
["Vinyl: Mimiron's Brainstorm"] = {
302133,
},
["Vinyl: Battle of Gnomeregan"] = {
302134,
},
["Vinyl: Depths of Ulduar"] = {
302136,
},
["Vinyl: Triumph of Gnomeregan"] = {
302137,
},
["Trap Open State"] = {
302138,
302142,
302151,
302152,
},
["Uncorrupted Voidwing"] = {
302143,
},
["Blackmane Supercharged Cosmetic State"] = {
302149,
},
["Zem'lan's Lost Treasure Map"] = {
302150,
302933,
},
["Washed Out"] = {
302155,
302156,
},
["Snail Madness!"] = {
302163,
302168,
302174,
},
["Neri Slave Pod"] = {
302164,
},
["Unleashed Arcanospawn"] = {
302171,
302176,
302177,
},
["[DNT] Halls of Origination Image"] = {
302172,
},
["Strange Slime"] = {
302179,
302180,
302215,
},
["Scrap Bomb"] = {
302183,
302195,
302199,
1286942,
},
["[DNT] Mogu'shan Vaults Image"] = {
302184,
},
["To Fly"] = {
302186,
},
["Highborne Compendium of Swirling Tides"] = {
302187,
},
["Highborne Compendium of Mystical Bulwark"] = {
302190,
},
["Proximal Chaos"] = {
302191,
302193,
302203,
302207,
},
["Inserting Giblets"] = {
302194,
},
["Cosmetic - Dance Aura"] = {
302212,
},
["Energized Shell"] = {
302213,
},
["Daphne Funkybeats: Play Music"] = {
302214,
},
["OOX-Bomber/MG Ride"] = {
302217,
},
["OOX-Bomber/MG - Player (Reverse Cast)"] = {
302218,
},
["Summon Norbit Spell U.I."] = {
302220,
},
["Wonder Grow"] = {
302222,
328015,
328016,
},
["Sapping Roots"] = {
302224,
302226,
302251,
339936,
339937,
339938,
},
["Summon First Arcanist Thalyssra"] = {
302228,
},
["Dismiss Thalyssra"] = {
302229,
},
["PTR ONLY Template Character War Campaign fixup [DNT]"] = {
302231,
},
["Cancel: Rope Beam"] = {
302233,
},
["Mucous Explosion"] = {
302237,
302240,
302244,
302248,
302249,
},
["Investigating the Rumors"] = {
302238,
302239,
},
["Finding a Key"] = {
302245,
302246,
},
["Tracking the Worldvein"] = {
302247,
},
["Rift of Madness"] = {
302255,
},
["Solesa Naksu [DNT] Name"] = {
302257,
},
["Salvaged Mekacycle Shielding"] = {
302258,
},
["Fallen Servants: Oblivion Elemental"] = {
302259,
},
["Knowledge of the Vision Delver"] = {
302260,
},
["Knowledge of the Vision Delver: +10% Cleansed Mementos"] = {
302261,
},
["Neri Pocket"] = {
302264,
},
["Poen Pocket"] = {
302265,
},
["Queen's Gift"] = {
302268,
302269,
302271,
374546,
},
["Heart of a Champion"] = {
302273,
},
["Fulminating Zap"] = {
302274,
},
["Unstable Image"] = {
302280,
},
["Split Bolt"] = {
302282,
},
["Queen's Fury"] = {
302284,
440188,
},
["Spinesnap"] = {
302288,
},
["Mind Drain"] = {
302289,
302294,
302304,
},
["Usha Eyegouge Conversation"] = {
302290,
},
["Nanobot Repair Unit"] = {
302291,
},
["Norbit: Leaving Area Warning"] = {
302292,
},
["Slicing Claw"] = {
302295,
388745,
464825,
},
["Grumbol Grimhammer Conversation"] = {
302296,
},
["Cosmetic - SitGround and Drink Breakable (Gnome Mug)"] = {
302298,
},
["20% Wrapper - Exit Norbit"] = {
302306,
},
["Remote Guidance Device"] = {
302307,
302308,
302311,
302312,
},
["Kill Credit: Kalecgos Met"] = {
302313,
},
["Receive Warrior Gear"] = {
302316,
},
["[UNUSED]Controlling"] = {
302320,
},
["[UNUSED]Enter Mine-Bot Vehicle [DNT]"] = {
302321,
},
["Essence Absorb"] = {
302326,
},
["[UNUSED]Remove Mine"] = {
302328,
},
["The Restless Cabal [DNT]"] = {
302334,
},
["Twilight Shard"] = {
302336,
},
["Moving Mine-Bot 5000 Knockback Effect [DNT]"] = {
302345,
},
["Perfection-Enhancing Gearbox"] = {
302348,
},
["Deep Sea Shell"] = {
302350,
302568,
},
["[UNUSED]Tampering Deterrent Field"] = {
302351,
302355,
},
["Pedal to the Metal VO Dummy"] = {
302353,
},
["Burnout VO Dummy"] = {
302354,
302600,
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
["Twilight Coil"] = {
302364,
302368,
},
["Maw of the Void"] = {
302365,
302366,
1235531,
1237929,
1238128,
},
["Rare Checker"] = {
302370,
},
["Focusing Life Anima"] = {
302372,
308598,
343803,
343804,
343805,
343806,
343807,
343808,
343809,
343810,
343811,
343812,
343813,
343814,
343815,
},
["Purged by Madness"] = {
302373,
},
["Looted Letter"] = {
302376,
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
305670,
},
["Azeroth Mini: Izira Gearsworn"] = {
302389,
302506,
303052,
},
["Azeroith Mini Base"] = {
302391,
},
["Azeroth Mini - Scan for Fight"] = {
302392,
},
["Azeroth Mini - Let's Fight"] = {
302393,
},
["Void Effuse"] = {
302394,
302395,
},
["Cosmetic - ChannelCastOmni Breakable (Priest - Void)"] = {
302397,
},
["Cosmetic - ChannelCastOmni Breakable (Druid - Nature)"] = {
302400,
},
["Azeroth Mini Explosion"] = {
302401,
303143,
},
["Cosmetic - Using Wrench Breakable"] = {
302403,
1282575,
},
["Azeroth Mini: Bondo Bigblock"] = {
302404,
302511,
303058,
},
["Azeroth Mini: Wrenchbot"] = {
302405,
303144,
303145,
},
["Eyeless Sight"] = {
302406,
},
["Azeroth Mini: Roadtrogg"] = {
302407,
302551,
303035,
},
["Azeroth Mini Display Base: Mechagon"] = {
302408,
302445,
},
["Roadtrogg's Outfit (Mini)"] = {
302409,
},
["Arcane Image"] = {
302410,
401648,
1228033,
1228034,
1297745,
},
["Void Image"] = {
302411,
},
["Watery Image"] = {
302412,
},
["Energy Controller"] = {
302413,
312019,
312498,
381759,
382827,
385423,
390784,
391094,
401897,
439749,
443357,
464555,
},
["Azeroth Mini Use Display Base"] = {
302414,
},
["Teleport: The Eternal Palace"] = {
302415,
},
["Azeroth Mini: Overspark"] = {
302416,
302557,
303054,
},
["Queen's Decree: Unstoppable"] = {
302417,
302418,
},
["Void Sight"] = {
302419,
1220978,
1221016,
1231432,
1233380,
},
["Queen's Decree: Hide"] = {
302420,
302421,
},
["Azeroth Mini: Gazlowe"] = {
302422,
302518,
303053,
},
["Azeroth Mini: HK-8"] = {
302423,
302559,
303057,
},
["Azeroth Mini: King Mechagon"] = {
302424,
302572,
303055,
},
["Azeroth Mini: Erazmin"] = {
302425,
302519,
303056,
},
["Azeroth Mini: Cork Stuttguard"] = {
302426,
302574,
303060,
},
["Hunter Killer Cannon (mini)"] = {
302427,
},
["Psychic Bomb"] = {
302429,
302431,
},
["Can Heal Ebonhorn"] = {
302430,
},
["Power Level"] = {
302432,
302433,
302434,
302435,
302436,
302437,
302438,
302439,
302440,
302441,
302442,
302443,
302573,
},
["Azeroth Mini: Cogstar"] = {
302444,
302582,
303062,
},
["Ice Path"] = {
302452,
302453,
302522,
},
["Corrupted Frost Fragment"] = {
302454,
},
["Corrupted Flame Fragment"] = {
302456,
},
["[DNT] Summon Eye Spy Whisper"] = {
302458,
},
["Swimmer's Legs"] = {
302459,
},
["[DNT] Pheromone Trail"] = {
302462,
},
["Azeroth Mini - Instant Kill"] = {
302464,
},
["Intra-Ocean Navigation"] = {
302467,
},
["Rummaging"] = {
302471,
304621,
307070,
327844,
331337,
384145,
391032,
391034,
396582,
397613,
428111,
430471,
432272,
444380,
460176,
464741,
468263,
469257,
1220866,
1234109,
1235128,
1243143,
1243147,
1243150,
1243817,
1286603,
},
["Phantom Laceration"] = {
302474,
},
["Ghastly Bite"] = {
302475,
},
["Quasi-Faceted Scanner"] = {
302476,
302485,
305256,
},
["Castigate"] = {
302477,
316612,
322554,
322567,
418297,
},
["Summon Civilian"] = {
302479,
},
["Kill Credit: Scrying Stone used"] = {
302481,
},
["Activate Ward - CustomSpell01"] = {
302482,
},
["Activate Ward - CustomSpell02"] = {
302484,
},
["Summon Hand"] = {
302486,
},
["Arcane Respite"] = {
302490,
},
["Thalyssra Spawns"] = {
302492,
},
["Void Discharge"] = {
302494,
423324,
423327,
442162,
442163,
442164,
1268670,
},
["Daphne Funkybeats: DJ Ear Piece"] = {
302495,
},
["Aqueous Reliquary"] = {
302496,
304540,
304541,
304542,
304543,
304544,
304545,
304609,
304615,
304616,
304651,
304652,
304653,
304654,
304655,
304656,
304657,
304658,
304659,
},
["Coalescing Blood of the Vanquished"] = {
302498,
},
["Burgeoning Battlefield Furor"] = {
302499,
},
["Azeroth Mini 2nd Chance"] = {
302501,
},
["Benthic Environmentalist"] = {
302502,
},
["Azeroth Mini: Naeno Megacrash"] = {
302505,
302576,
303059,
},
["Final Sting"] = {
302507,
305996,
441485,
441489,
443487,
443491,
450697,
450700,
},
["Trogg Defeated Conversation"] = {
302510,
},
["Dark Orb"] = {
302512,
302517,
302521,
302524,
302592,
302594,
426825,
426826,
426860,
426865,
426873,
450854,
450855,
450856,
450858,
450859,
450860,
},
["Gunker Defeated Conversation"] = {
302514,
},
["Exposed Body"] = {
302515,
},
["Junker Gang Defeated Conversation"] = {
302516,
},
["HK enroute to the Heaps Conversation"] = {
302520,
},
["HK enroute to Bondo's Yard"] = {
302526,
},
["HK enroute to Scrapbone Den"] = {
302527,
},
["Drop Dredged Canister"] = {
302528,
},
["Weighed Down"] = {
302529,
304547,
304586,
},
["HK enroute to Junkwatt Depot"] = {
302532,
},
["Dredged Canister"] = {
302533,
},
["Animate Sludge"] = {
302535,
302649,
312787,
},
["Raging Tides"] = {
302538,
302539,
302542,
},
["Glimmering Barrier"] = {
302543,
},
["Players Enter Bondo's Yard"] = {
302544,
},
["Javelin of Suramar (DNT)"] = {
302545,
302548,
},
["Cracked Sea Floor"] = {
302546,
},
["Zone Intro RP"] = {
302549,
},
["Surging Flood"] = {
302550,
302579,
302580,
306146,
},
["Sedative Dust"] = {
302552,
},
["Players Enter Scrapbone Den"] = {
302553,
},
["Trogg King Yells at Players"] = {
302554,
},
["HK Warning"] = {
302556,
},
["Fae Boss 01 - Visibility and Conversation"] = {
302566,
},
["Naga Channel"] = {
302569,
472459,
},
["Animating"] = {
302570,
302650,
312785,
},
["Flag Azeroth Mini: Junkbrat"] = {
302575,
},
["Spine Molt"] = {
302578,
},
["Players Enter The Heaps"] = {
302581,
},
["Azeroth Mini: Blastatron"] = {
302584,
302586,
303061,
},
["[DNT] Teleport - Mogu'shan Palace"] = {
302590,
},
["Void Slam"] = {
302593,
303963,
304635,
313897,
316088,
316383,
1234020,
1269079,
1269081,
},
["rocket"] = {
302595,
},
["Vehicle Exit"] = {
302598,
},
["Front Line Fortitude"] = {
302599,
},
["Hand of Neptulon"] = {
302602,
},
["Play Scene - Meeting Azshara"] = {
302609,
304957,
},
["test knockback"] = {
302613,
},
["Neri Kelpberry Short"] = {
302615,
},
["Azeroith Mini Arrow"] = {
302616,
},
["Shared Aura"] = {
302625,
302627,
302628,
302629,
302630,
302631,
302632,
},
["Neri Flavor 01"] = {
302626,
},
["Neri Flavor 08"] = {
302634,
},
["Naga Centaur Lieutenant Present"] = {
302638,
},
["Poen Pocket Trigger"] = {
302641,
},
["Gift of the Tides"] = {
302642,
},
["Azeroth Mini Display Base: Nazjatar"] = {
302643,
302644,
},
["Kypari Corruption"] = {
302647,
302741,
},
["Azeroth Mini: X- Lady Silazsi"] = {
302652,
},
["Azeroth Mini: X- Turg"] = {
302653,
},
["Finished Ralia's Ritual Aura (DNT)"] = {
302654,
},
["Azeroth Mini: X- Ulmath"] = {
302655,
},
["Cosmetic Unlock"] = {
302658,
},
["Neri POI Gate"] = {
302660,
},
["Neri Chitterspine"] = {
302661,
},
["Vim POI Gate"] = {
302663,
},
["Vim POI Tidestone"] = {
302665,
},
["Neri Kelp grass, full"] = {
302666,
},
["Neri Kelp grass, short"] = {
302667,
},
["Neri Snapdragon"] = {
302672,
},
["[DNT] Statue Visual"] = {
302673,
306901,
},
["Hydraxis"] = {
302675,
},
["Vim POI Zin-Azshari"] = {
302678,
},
["Neri POI Zin-Azshari"] = {
302679,
},
["Summon Wind (DNT)"] = {
302683,
},
["Neri - Break Eggs"] = {
302684,
},
["Anti-Gravity Pack[DNT]"] = {
302685,
},
["Wait"] = {
302686,
333028,
1290160,
},
["Poen POI Nar'anan"] = {
302688,
},
["Void Negotiation"] = {
302696,
302702,
302960,
303104,
},
["[DNT] Puzzle Solved"] = {
302705,
},
["Neri Flavor 02"] = {
302715,
},
["Neri Flavor 03"] = {
302716,
},
["Neri Flavor 04"] = {
302717,
},
["Neri Flavor 05"] = {
302719,
},
["Neri Flavor 06"] = {
302720,
},
["Aura of the Sun"] = {
302721,
317445,
},
["Brewfest Chowdown Trophy"] = {
302723,
302750,
362988,
},
["[DNT] Summon Collision"] = {
302725,
},
["Return to Hydraxis"] = {
302726,
},
["Neri Flavor 07"] = {
302727,
},
["Neri Flavor 09"] = {
302728,
},
["Neri Flavor 10"] = {
302729,
},
["Brewfest Chowdown Champion"] = {
302730,
},
["Poen Flavor 01"] = {
302737,
},
["Poen Flavor 02"] = {
302738,
},
["Poen Flavor 03"] = {
302739,
},
["Poen Flavor 04"] = {
302740,
},
["Poen Flavor 05"] = {
302742,
},
["Poen Flavor 06"] = {
302743,
},
["Poen Flavor 07"] = {
302744,
},
["Poen Flavor 08"] = {
302745,
},
["Poen Flavor 09"] = {
302746,
},
["Poen Flavor 10"] = {
302747,
},
["Motobrain Spider Explosion"] = {
302748,
},
["Poen Eel Meat"] = {
302749,
},
["Poen Shells"] = {
302751,
},
["Poen Water"] = {
302752,
},
["Poen Collar"] = {
302753,
},
["Poen Ray Eggs"] = {
302754,
},
["Poen Ray Meat"] = {
302755,
},
["Aura - Ground/Swim Interrupt"] = {
302756,
313057,
},
["Poen Scrolls"] = {
302757,
},
["Brewfest Chowdown Glory"] = {
302758,
302759,
304930,
},
["In Ward"] = {
302761,
302762,
},
["Leviathan Chomp"] = {
302763,
302773,
},
["Anti-Gravity Backpack Ride [DNT]"] = {
302764,
},
["Anti-Gravity Backpack - Reverse Cast Ride [DNT]"] = {
302765,
},
["Carrying Helpless Critter"] = {
302766,
302787,
},
["Stand Alone Change Duration"] = {
302767,
},
["Charged Bite"] = {
302768,
302772,
447921,
},
["Defying Gravity"] = {
302771,
1239219,
},
["Luminous Algae"] = {
302775,
302776,
},
["[UNUSED]Remove Mine Success Visual [DNT]"] = {
302777,
},
["Empowered Rippling Wave"] = {
302779,
},
["Form Ranks Change Duration"] = {
302781,
},
["Deferred Sentence Change Duration"] = {
302782,
},
["Obey or Suffer Change Duration"] = {
302783,
},
["Repeat Performance Change Duration"] = {
302784,
},
["[DNT] Long Walk"] = {
302786,
302788,
302789,
},
["Conductive Spittle"] = {
302792,
302798,
},
["Swift Spectral Fathom Ray"] = {
302794,
},
["Swift Spectral Magnetocraft"] = {
302795,
},
["Swift Spectral Armored Gryphon"] = {
302796,
},
["Swift Spectral Pterrordax"] = {
302797,
},
["Gossip Cooldown [DNT]"] = {
302801,
},
["[DNT] Bee On Wall"] = {
302802,
},
["Drop Helpless Critter"] = {
302803,
},
["[DNT] Bee On Wall 02"] = {
302804,
},
["[DNT] Bee On Wall 03"] = {
302805,
},
["Event Hozen Defeated"] = {
302806,
},
["Azerite Shards"] = {
302816,
302819,
},
["8.2 Junkyard Dungeon - Sludge Boss - Achievement Critter - 01 Cosmetics"] = {
302817,
},
["Vim  Flavor 01"] = {
302821,
},
["Vim  Flavor 02"] = {
302822,
},
["Vim  Flavor 03"] = {
302823,
},
["Vim  Flavor 04"] = {
302824,
},
["Vim  Flavor 05"] = {
302825,
},
["Vim  Flavor 06"] = {
302826,
},
["Vim  Flavor 07"] = {
302827,
},
["Vim  Flavor 08"] = {
302828,
},
["Vim  Flavor 09"] = {
302829,
},
["Vim  Flavor 10"] = {
302830,
},
["Vim  Quest Blow"] = {
302831,
},
["Vim  Quest Romp"] = {
302832,
},
["Vim  Quest Hydra"] = {
302833,
},
["Vim  Quest Reveal"] = {
302834,
},
["Intruder!"] = {
302835,
336498,
},
["[DNT] Fade Out + Trigger Teleport"] = {
302838,
},
["[DNT] Fade Out"] = {
302839,
312216,
312220,
314007,
388775,
431768,
},
["Many Painful Stings"] = {
302842,
},
["Visual Holo Sphere"] = {
302845,
},
["Generate Threat"] = {
302846,
},
["Biolectric Digestion"] = {
302852,
302857,
302862,
304835,
},
["Taoshi is Near"] = {
302854,
},
["Queen Azshara"] = {
302860,
304752,
304753,
304754,
304755,
304756,
},
["First Pedestal Ping (DNT)"] = {
302871,
},
["Second Pedestal Ping (DNT)"] = {
302872,
},
["Third Pedestal Ping (DNT)"] = {
302873,
},
["Fourth Pedestal Ping (DNT)"] = {
302874,
},
["Ralia Ping (DNT)"] = {
302875,
},
["Encounter Completion Check"] = {
302876,
},
["Initial Aura"] = {
302877,
},
["Inexhaustible Shield"] = {
302878,
302879,
302898,
},
["Sharkbit"] = {
302880,
},
["Teleport: Floor J"] = {
302881,
},
["Skinning Technique: Cragscale (Rank 1)"] = {
302886,
},
["Skinning Technique: Cragscale (Rank 2)"] = {
302887,
},
["Skinning Technique: Cragscale (Rank 3)"] = {
302888,
},
["[DNT] Trigger Wall Spears"] = {
302889,
},
["Essence Funnel"] = {
302890,
1255417,
},
["Azeroth Mini: Sapphronetta"] = {
302891,
302894,
303063,
},
["Annoying"] = {
302893,
326756,
457425,
},
["Energize Log"] = {
302897,
},
["[DNT] Summon Bee"] = {
302901,
1271106,
1271336,
1275660,
},
["[DNT] Trigger Fade + Execute Teleport Delay"] = {
302902,
},
["[DNT] Arrival Ping"] = {
302903,
},
["Alluring Bloom"] = {
302906,
},
["Vantus Rune: Queen Azshara"] = {
302913,
302914,
},
["Reality Shift"] = {
302916,
302952,
302953,
302957,
302961,
302962,
302984,
302985,
},
["Summon Zoatroid"] = {
302918,
},
["Spear Trap"] = {
302919,
303743,
303744,
1249670,
1253933,
1278795,
1293592,
1295880,
1295881,
},
["Lady Prescilla Ashvane"] = {
302920,
},
["Siphon"] = {
302921,
324003,
326159,
},
["Azerite-Overcharged"] = {
302922,
},
["[DNT] Zoratroid Death"] = {
302925,
},
["Stand Alone Mythic Area Trigger"] = {
302934,
},
["Egg on Your Face"] = {
302935,
},
["Form Ranks Mythic Area Trigger"] = {
302938,
},
["Soaking Stomp"] = {
302939,
},
["Repeat Performance Mythic Area Trigger"] = {
302941,
},
["Deferred Sentence Mythic Area Trigger"] = {
302942,
},
["Trap Prey"] = {
302943,
398782,
},
["Obey or Suffer Mythic Area Trigger"] = {
302944,
},
["BEES?!"] = {
302945,
},
["Vengeance of the Dead"] = {
302946,
},
["Upload: Resource Blueprints"] = {
302947,
},
["Conductive Slam"] = {
302948,
},
["Decree Placement Spell"] = {
302959,
},
["Azshara's Arrival"] = {
302974,
},
["Charged Cog Visual"] = {
302975,
},
["Ashvane's Ascension"] = {
302976,
},
["Create Loot"] = {
302978,
},
["Mind Slice"] = {
302979,
},
["Prodigy's Potency"] = {
302986,
302988,
302995,
303017,
303018,
},
["Unstable Regeneration"] = {
302987,
},
["Endless Tincture of Renewed Combat (DNT)"] = {
302996,
},
["Siren's Alchemist Stone (DNT)"] = {
302997,
},
["Sapphronetta Flivvers Action Figure"] = {
303000,
},
["Proc Effect"] = {
303001,
},
["Irradiated Undercoat"] = {
303003,
},
["Brewfest - Alliance - Tapping Of The Keg - Event Starting - SOUND"] = {
303004,
},
["Arcane Heart"] = {
303006,
303209,
303210,
303211,
},
["Loyal to the End"] = {
303007,
303250,
303365,
},
["Undulating Tides"] = {
303008,
303388,
303389,
303390,
303438,
},
["Brewfest - Alliance -InvasionEvent - EventStart - SOUND"] = {
303010,
},
["Brewfest - Alliance - InvasionEvent - EventEnd - SOUND"] = {
303013,
},
["Brewfest - Alliance - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303014,
},
["Brewfest - Alliance - Tapping Of The Keg - Final Cheer - SOUND"] = {
303015,
},
["Nazjatar Underwater Mount"] = {
303016,
},
["[DNT] Teleport: Thundetotem"] = {
303019,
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
["Placeholder [DNT]"] = {
303029,
303030,
303031,
303032,
},
["Edicts of the Faithless"] = {
303036,
},
["Edict of the Myrmidon - Controller (DNT)"] = {
303040,
},
["Edict of the Myrmidon"] = {
303041,
},
["Edict of the Sea Witch - Controller (DNT)"] = {
303042,
},
["Lower the Protective Barrier"] = {
303043,
305186,
},
["Edict of the Sea Witch"] = {
303044,
},
["Return to Protection"] = {
303047,
},
["Summon Cole (DNT)"] = {
303064,
},
["Summon Cole - Combat Training (DNT)"] = {
303065,
306397,
},
["Roped (DNT)"] = {
303067,
},
["Summon Rupert - Combat Training (DNT)"] = {
303068,
},
["Brewfest - Horde - Tapping Of The Keg - Event Starting - SOUND"] = {
303069,
},
["Brewfest - Horde - Tapping Of The Keg - Final Cheer - SOUND"] = {
303070,
},
["Brewfest - Horde - Tapping Of The Keg - CountDown Cheers - SOUND"] = {
303071,
},
["Brewfest - Horde - InvasionEvent - EventEnd - SOUND"] = {
303072,
},
["Brewfest - Horde -InvasionEvent - EventStart - SOUND"] = {
303073,
},
["Multiplier Dummy Aura (DNT)"] = {
303074,
},
["Crackling Orb"] = {
303077,
303082,
303085,
},
["Crackling Orb Cosmetics"] = {
303079,
},
["Jump Behind (DNT)"] = {
303081,
303110,
312755,
312757,
},
["Cole Aura - Phase 1 (DNT)"] = {
303083,
},
["Contribute Energy Cells (1) - Launch Pad 1"] = {
303086,
},
["Contribute Energy Cells (1) - Launch Pad 2"] = {
303087,
},
["Contribute Energy Cells (1) - Launch Pad 3"] = {
303088,
},
["Contribute Energy Cells (1) - Launch Pad 4"] = {
303090,
},
["Contribute Energy Cells (1) - Launch Pad 5"] = {
303091,
},
["Contribute Energy Cells (1) - Launch Pad 6"] = {
303092,
},
["Contribute Energy Cells (1) - Launch Pad 7"] = {
303093,
},
["Static Leap"] = {
303095,
303096,
},
["Scalar Beam"] = {
303097,
},
["Azeroth Mini - Response Combat Ping"] = {
303098,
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
["ERROR"] = {
303103,
303105,
303178,
303181,
},
["jkwon test 5a"] = {
303106,
},
["Azeroth Mini Cancel Arrow"] = {
303107,
},
["Cole Aura - Phase 2 (DNT)"] = {
303108,
},
["Expand Spare Parts"] = {
303112,
},
["Cole Aura - Phase 3 (DNT)"] = {
303116,
},
["Combat Training Complete (DNT)"] = {
303120,
317091,
},
["Rope Training Complete (DNT)"] = {
303122,
},
["Cleansing Current"] = {
303125,
},
["Power Packs"] = {
303128,
},
["Azeroth Mini - Battle You - Lose"] = {
303130,
},
["Azeroth Mini - Battle You - Your Turn"] = {
303131,
},
["Exploding Pufferfish"] = {
303133,
305313,
305314,
305315,
305331,
355423,
},
["Hunter of Nightmares"] = {
303134,
305180,
},
["Azeroth Mini - Battle You - Fight Over"] = {
303136,
},
["Resource Proc Spell (DNT)"] = {
303137,
},
["Play Scene Meet Other Faction (Alliance)"] = {
303138,
},
["Azeroth Mini - Battle You - AOE SPECIAL Attack"] = {
303139,
},
["Azeroth Mini - Battle You - BEGIN - SPECIAL Attack"] = {
303140,
},
["Aerial Suppression"] = {
303151,
},
["Gazlowe Special"] = {
303153,
},
["Azeroth Mini - Squirrel Transform"] = {
303154,
},
["Mechorignator"] = {
303155,
},
["Deep Slice"] = {
303158,
398780,
},
["Azeroth Mini - Overpsark Special"] = {
303159,
},
["Coral Shield"] = {
303160,
},
["Azeroth Mini: Pascal-K1N6"] = {
303163,
303169,
303170,
},
["Azeroth Mini - Squirrel"] = {
303164,
},
["Tideslam"] = {
303167,
398796,
},
["Azeroth Mini: Beastbot"] = {
303171,
303172,
303173,
},
["Azeroth Mini - Cleanup"] = {
303174,
},
["Shock Link"] = {
303184,
303186,
304856,
305692,
305693,
},
["Blessing of the Depths"] = {
303187,
303189,
},
["In Formation"] = {
303188,
},
["Spark Plug"] = {
303194,
},
["Abyssal Rage"] = {
303197,
303198,
455307,
},
["Widget Aura"] = {
303208,
},
["Omnipotence"] = {
303212,
},
["DO THE THING!"] = {
303213,
},
["Ping Rupert (DNT)"] = {
303216,
},
["Spirit Slaving"] = {
303217,
303219,
},
["Queen's Command"] = {
303225,
303244,
399071,
399073,
},
["Fixate on Taoshi"] = {
303229,
},
["Hopeful Incantation"] = {
303230,
},
["Random Talk Trigger"] = {
303231,
},
["Remove Errant Actions"] = {
303235,
},
["Anti-Trespassing Field"] = {
303252,
303259,
303264,
},
["Tidelord's Fury"] = {
303260,
399069,
},
["Flag Flight Point - Alliance"] = {
303261,
},
["Whimsical Gateway"] = {
303262,
303270,
303273,
},
["Summon: Death Warg"] = {
303263,
},
["Whimsy Realm"] = {
303266,
},
["Flag Flight Point - Horde"] = {
303271,
},
["Vision of Demise"] = {
303277,
303431,
303455,
},
["Fireball Purge"] = {
303281,
},
["Teleport To Area Center"] = {
303291,
},
["Poison-Dipped Arrow"] = {
303296,
},
["Hunter's Quarry"] = {
303298,
},
["Ocean's Fury"] = {
303302,
303303,
303304,
303305,
},
["Sphere of Influence"] = {
303306,
},
["Cancel Anti-Trespassing Field"] = {
303307,
},
["Haircut"] = {
303309,
303323,
303435,
},
["Exiting Mission Area"] = {
303313,
},
["Exiting Mission Area Insta Kill"] = {
303314,
},
["Painting the Mechanocat"] = {
303315,
},
["Hindering Resonance"] = {
303316,
303318,
},
["Award Mementos"] = {
303317,
304950,
304994,
304995,
307687,
},
["Bioelectric Blast"] = {
303319,
},
["Carrying Scrolls"] = {
303321,
},
["Ceremonial Ankoan Scabbard"] = {
303325,
},
["Pop!"] = {
303327,
449859,
449860,
449862,
471711,
1258150,
1258154,
1266340,
1298878,
},
["Set Currency Amount"] = {
303329,
303331,
303336,
303337,
303340,
303341,
303354,
303394,
303395,
},
["Beehive"] = {
303330,
},
["Crossed Wires"] = {
303333,
},
["Vibrant Sea Blossom"] = {
303334,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Spawn SOUND [DNT]"] = {
303335,
},
["[DNT] N'Zoth Whispers"] = {
303338,
303434,
304833,
},
["Dapper"] = {
303346,
338348,
373765,
},
["Paralytic Spines"] = {
303350,
305191,
},
["Azerite Volley"] = {
303351,
},
["Fez"] = {
303352,
},
["Bioelectric Charge"] = {
303353,
303580,
303583,
303621,
},
["Treasure of the Seas"] = {
303355,
},
["Delirious Frenzy"] = {
303356,
303584,
},
["Flight Master's Whistle Upgrade: Nazjatar"] = {
303357,
},
["Venomous Bolt"] = {
303358,
303558,
},
["[DNT] Aviana Wind  Missile"] = {
303359,
},
["[DNT] Aviana Wind Missile"] = {
303360,
},
["Shivering Lance"] = {
303361,
303560,
371853,
371855,
371856,
371857,
371862,
376306,
},
["Unshackled Guardians Experience"] = {
303362,
},
["Spine Shot"] = {
303364,
1266090,
},
["Electrified Splash"] = {
303368,
303374,
303379,
303443,
303444,
303446,
},
["Toxic Bolt Volley"] = {
303373,
},
["Unleashed Charge"] = {
303376,
303385,
303387,
},
["Call Fanged Guardian"] = {
303377,
},
["Tidal Conflux Camp Teleport"] = {
303383,
},
["8.2 Nazjatar - Week 1 - Horde - Eel Raid Boss - Despawn SOUND [DNT]"] = {
303393,
304863,
},
["Threat: Uldum"] = {
303402,
},
["Summon Frost Elemental"] = {
303405,
},
["Activate Power Meter - Stand"] = {
303407,
},
["Carrying Unprocessed Azerite"] = {
303408,
303423,
},
["Activate Power Meter - Hold"] = {
303410,
},
["Activate Power Meter - Decay"] = {
303411,
},
["Activate Power Meter - CustomSpell01"] = {
303413,
},
["Activate Power Meter - CustomSpell02"] = {
303414,
},
["Activate Power Meter - CustomSpell03"] = {
303415,
},
["Activate Power Meter - Open"] = {
303416,
},
["Activate Power Meter - Opened"] = {
303417,
},
["Activate Power Meter - Close"] = {
303418,
},
["Activate Power Meter - Closed"] = {
303419,
},
["Activate Power Meter - Birth"] = {
303420,
},
["Bret Test Item Create"] = {
303425,
},
["Ankoan Guardians Experience"] = {
303426,
},
["Throw Unprocessed Azerite"] = {
303427,
},
["Ritual Complete - Burst (DNT)"] = {
303429,
},
["EM Field"] = {
303430,
303433,
303436,
},
["Mine-Bot 5000"] = {
303442,
},
["Guest of the Queen"] = {
303445,
},
["Make NPCs Neutral to Alliance ForceReact [DNT]"] = {
303452,
},
["Titanic Machinations"] = {
303457,
},
["Faceless Mask of the Daredevil"] = {
303459,
313414,
313436,
314714,
},
["[DNT] Shared Health"] = {
303461,
303462,
1232682,
1232683,
1232687,
1282451,
1282452,
},
["Equip Azerite Weapons"] = {
303464,
},
["Wisdom of Flight"] = {
303466,
},
["Wekemara World Boss - Player Tester"] = {
303477,
303479,
},
["Subdue Brute"] = {
303478,
303481,
},
["Guided Lightning"] = {
303482,
303484,
303485,
303495,
},
["Blood of N'Zoth"] = {
303483,
307559,
},
["Water Lightning Visual"] = {
303486,
},
["Swimming"] = {
303487,
333688,
363815,
403075,
},
["Shock Burst"] = {
303488,
303491,
303498,
},
["Junkbrat's Broiler"] = {
303489,
303490,
303769,
303770,
303785,
},
["Water Channel Visual"] = {
303493,
303494,
},
["Boulder Annihilation"] = {
303497,
},
["Bloodthirsty Coral"] = {
303499,
303505,
303520,
444433,
444434,
444435,
444455,
},
["Exit Mine-Bot Vehicle [DNT]"] = {
303507,
},
["[DNT] Caverns of Time Portal Channel"] = {
303508,
},
["Portal to Caverns of Time"] = {
303510,
466599,
466601,
},
["Larry Testing 11508"] = {
303512,
},
["Kate's Dummy Spell [DNT]"] = {
303514,
},
["Recognizing"] = {
303522,
},
["Dark Vesicle"] = {
303523,
303533,
},
["Stalked"] = {
303524,
303526,
1293477,
1305858,
1305863,
1306257,
1306258,
1306274,
1306275,
},
["Super Boost"] = {
303525,
},
["[DNT]Summon: Tier 1 Stalker"] = {
303527,
},
["[DNT] Stealth Gauntlet Clean Up"] = {
303528,
},
["Goop Residue"] = {
303529,
},
["Azshara's Prowess"] = {
303531,
303534,
},
["Roaring Tides"] = {
303532,
303536,
},
["Azshara's Perfection"] = {
303535,
},
["Azshara's Cunning"] = {
303537,
},
["[DNT] Mount Acquisition Cover"] = {
303538,
},
["Azshara's Cruelty"] = {
303539,
},
["Unusually Wise Hermit Crab"] = {
303541,
},
["Tracking Quest Complete - Weapon - Last Weapon"] = {
303544,
},
["Soothing Currents"] = {
303545,
303546,
378056,
},
["[DNT] Drone Hatch Scene"] = {
303547,
},
["[DNT] Honey Bee Hatch Scene"] = {
303548,
},
["[DNT] Queen Hatch Scene"] = {
303549,
},
["Frost Bolt Volley"] = {
303550,
455093,
},
["[DNT] Teleport + Fade In"] = {
303551,
},
["Serpent Ride"] = {
303555,
},
["Eat Cheese"] = {
303557,
},
["Shivering Bolt"] = {
303559,
},
["[UNUSED]Remove Impediment Visual [DNT]"] = {
303561,
},
["Venomous Lance"] = {
303562,
},
["Razor Coral"] = {
303564,
303565,
303568,
303570,
303572,
303573,
304877,
},
["Summon: Dread Spider"] = {
303578,
303751,
},
["Sanguine Residue"] = {
303589,
303594,
303597,
303682,
},
["Critical Logic Board"] = {
303590,
305340,
306402,
306403,
},
["Rapid Logic Board"] = {
303592,
305341,
306404,
306405,
},
["Shadow-Wreathed Blade"] = {
303593,
303598,
304866,
304867,
},
["Masterful Logic Board"] = {
303595,
305342,
306406,
306407,
},
["Versatile Logic Board"] = {
303596,
305343,
306409,
306410,
},
["Cosmetic - Sit + Work on Arm [DNT]"] = {
303599,
},
["Faceless Mask of the Pained"] = {
303600,
313417,
313438,
314717,
},
["Blessing of the Moon"] = {
303601,
303860,
},
["Ritual of the Moon"] = {
303602,
303721,
},
["Hasten the End"] = {
303604,
},
["Powered Polearm"] = {
303605,
303606,
},
["Irradiated Elementaling"] = {
303608,
},
["Soulcleave"] = {
303611,
},
["Lingering Soul"] = {
303614,
303913,
1287105,
},
["Rocket Box"] = {
303615,
},
["Game - Active"] = {
303617,
308616,
},
["Game - Active - Cancel"] = {
303620,
308615,
},
["Better Friends"] = {
303624,
303746,
},
["The Best of Us"] = {
303626,
},
["Bioluminescent Ocean Punch"] = {
303628,
},
["Explosive Darkness"] = {
303630,
303633,
},
["Flag Tracking Quest [DNT]"] = {
303635,
303637,
303638,
303639,
303640,
303641,
303642,
303643,
303645,
303646,
303647,
303648,
303649,
303650,
303652,
303653,
303654,
303655,
303656,
303658,
303659,
303660,
303661,
303662,
303663,
303664,
303665,
303666,
303667,
303668,
303669,
303670,
303671,
303884,
396944,
397059,
453564,
453565,
455046,
455047,
455048,
455049,
455051,
455053,
455457,
455458,
455459,
455460,
455462,
455463,
469629,
470113,
470121,
470134,
473103,
473104,
473105,
473106,
473107,
473108,
473109,
1215176,
1218654,
1218655,
1218656,
1218657,
1218658,
1218659,
1218660,
1218661,
1218662,
1218663,
1218664,
1218665,
1218666,
1218667,
1234082,
1255976,
1305952,
},
["Storm-Infused Blades"] = {
303677,
303686,
},
["Empowered Summon"] = {
303681,
},
["[DNT] Statue Effect"] = {
303683,
},
["Filling..."] = {
303688,
452896,
452898,
},
["Crackling Tornado"] = {
303690,
303694,
303729,
},
["[DNT] Awaken"] = {
303691,
},
["Inhuman Scream"] = {
303695,
},
["Luminous Jellyweed"] = {
303696,
303698,
303699,
304617,
},
["Learn Azerite Essence"] = {
303703,
},
["[DNT] Rep Delay"] = {
303705,
303708,
303710,
},
["Cosmetic Arcane Cast DNT"] = {
303711,
303804,
},
["Trapped Dredger Reward 001"] = {
303715,
},
["Storm of the Eternal"] = {
303718,
303722,
303723,
303724,
303725,
303726,
303731,
303732,
303733,
303734,
303735,
},
["Firework Shot"] = {
303720,
303859,
},
["Purifying Annihilation"] = {
303727,
303736,
303742,
303755,
303757,
303760,
},
["Serpent Vehicle"] = {
303730,
},
["Summon Glacier Elemental"] = {
303738,
303739,
314602,
},
["[DNT] Trigger Ceiling Spears"] = {
303740,
},
["Crushing Takedown"] = {
303741,
},
["Cosmetic Siege Sound DNT"] = {
303745,
},
["Frozen Sentry"] = {
303752,
},
["Clawing Leap"] = {
303761,
303762,
303794,
1275900,
1275901,
1275902,
},
["Remove Duel Flag"] = {
303763,
},
["Participated"] = {
303764,
},
["Honeyback Drone"] = {
303766,
},
["Honeyback Hivemother"] = {
303767,
},
["Counting Down Boss Emote: 5 [DNT]"] = {
303768,
},
["Counting Down Boss Emote: 4 [DNT]"] = {
303771,
},
["Counting Down Boss Emote: 3 [DNT]"] = {
303773,
},
["Counting Down Boss Emote: 2 [DNT]"] = {
303774,
},
["Counting Down Boss Emote: 1 [DNT]"] = {
303775,
},
["Counting Down Boss Emote: Duel! [DNT]"] = {
303776,
},
["Armored Vaultbot"] = {
303784,
},
["HK-8 In Range [DNT]"] = {
303787,
},
["Catapult"] = {
303789,
},
["[DNT] Ping Tiles"] = {
303790,
303792,
303806,
},
["[DNT] Air Tile Trigger"] = {
303791,
},
["[DNT] Storm Tile Trigger"] = {
303793,
},
["[DNT] Storm Tile Active"] = {
303796,
},
["Reverse Cast: Missile Shot [DNT]"] = {
303798,
308501,
},
["Oppressive Blast"] = {
303800,
},
["Army of Azshara"] = {
303802,
306176,
306177,
},
["Flame Plague"] = {
303803,
303805,
303808,
303811,
},
["[DNT] Fire Tile Trigger"] = {
303807,
},
["Minnow Vac - Cancel"] = {
303809,
},
["Oppression Field"] = {
303810,
},
["[DNT] Fire Tile Active"] = {
303812,
},
["Void Periodic Visual"] = {
303813,
303814,
304331,
304332,
},
["[DNT] Air Tile Active"] = {
303815,
},
["Stage 2 Area Trigger Loc 2 Attack [DNT]"] = {
303817,
},
["Water Periodic Visual"] = {
303821,
303822,
304329,
304330,
},
["Conflict"] = {
303823,
303892,
303894,
304086,
304088,
304121,
304375,
304720,
304724,
304775,
308986,
},
["Conflict and Strife"] = {
303824,
303834,
303835,
303836,
303837,
303868,
303891,
303897,
304014,
304015,
304016,
304017,
304018,
304019,
304020,
304021,
304022,
304023,
305350,
305352,
},
["Majestic Shield"] = {
303829,
},
["Arcane Rain"] = {
303833,
303879,
303880,
303881,
388884,
388885,
388886,
388887,
388888,
388889,
388895,
388898,
388899,
},
["Purifier Clear"] = {
303839,
},
["Alchemical Healing Draught"] = {
303849,
303851,
},
["Into The Void"] = {
303852,
},
["Cursed Lover's Ring"] = {
303854,
303855,
304922,
304923,
304924,
304925,
304943,
},
["Abyssal Conch"] = {
303856,
303857,
},
["Teleport to HK-8 [DNT]"] = {
303858,
},
["[DNT] Tiles Reset"] = {
303861,
},
["Whirlwind Trap"] = {
303862,
303863,
},
["[DNT] Ping Shandris"] = {
303865,
342915,
342916,
},
["Clear Currency"] = {
303866,
},
["Lower Self"] = {
303871,
},
["Hatred of Her Court"] = {
303872,
303873,
},
["Overwhelming Frost"] = {
303875,
},
["Overwhelming Toxin"] = {
303876,
},
["Bought Rare Reward"] = {
303882,
},
["No XP/Loot"] = {
303887,
},
["Cracking Thunder"] = {
303888,
},
["Conduit of Void"] = {
303890,
},
["Carnivore of the Deep"] = {
303893,
},
["Arcane Wall [DNT]"] = {
303896,
},
["Summon: Pride Elemental"] = {
303900,
},
["[DNT] Ping - Secret Stairs Open"] = {
303901,
},
["[DNT] Self Screen Shake"] = {
304296,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Ulmath"] = {
303908,
},
["8.2 Nazjatar - World Boss - Bonus Roll - Wekemara"] = {
303910,
},
["8.2 Nazjatar - World Boss - Bonus Roll Prompt"] = {
303912,
303914,
306687,
},
["Algan Kill"] = {
303918,
},
["Eel-ectrified Defenses"] = {
303919,
303929,
},
["Greased"] = {
303924,
},
["Storm Blades"] = {
303935,
303961,
},
["Enthraller's Influence"] = {
303937,
303943,
},
["Coalesced Nightmares"] = {
303939,
303942,
303945,
},
["Mech-Perfection Turbo"] = {
303947,
},
["Mechaspider"] = {
303948,
},
["Shockbitten"] = {
303953,
},
["[DNT] Conversation - Statue Moved"] = {
303959,
},
["[DNT] Conversation - Tile Pressed"] = {
303960,
},
["Egg Drop"] = {
303962,
305329,
},
["Sanity Loss"] = {
303964,
314365,
314366,
},
["Incubating Zoatroid"] = {
303965,
305322,
305338,
},
["A Smack of Jellyfish"] = {
303966,
305346,
},
["Return to Entrance"] = {
303967,
},
["M.C., Hammered"] = {
303968,
},
["Cosmetic [Do Not Translate]"] = {
303983,
303984,
304362,
304364,
304366,
304718,
305031,
305035,
},
["Map to the Last Worldvein"] = {
303988,
303989,
},
["A Tiny Clockwork Key"] = {
303990,
},
["Painting the Hovercraft"] = {
303991,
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
["Azeroth Mini - Cogstar Visual"] = {
303996,
},
["Sieving"] = {
303998,
},
["Azeroth Mini - Cogstar Effect"] = {
303999,
},
["Azeroth Mini - Science"] = {
304001,
304003,
304004,
},
["Azeroth Mini - Science Transform"] = {
304002,
},
["Exit Macaw Check"] = {
304024,
},
["Glyph of the Dark Depths"] = {
304028,
304029,
304030,
},
["Glyph of Steaming Fury"] = {
304031,
304032,
304033,
},
["Glyph of the Cold Waves"] = {
304034,
304035,
304036,
},
["Fermented Deviate Fish"] = {
304037,
},
["Glyph of Dire Bees"] = {
304039,
304042,
},
["Dire Bees"] = {
304041,
},
["Dark Depth Water Elemental Transform"] = {
304044,
},
["Steam Water Elemental Transform"] = {
304045,
},
["Cresting Wave Water Elemental Transform"] = {
304046,
},
["Strife"] = {
304055,
304056,
304081,
304089,
304123,
304125,
304533,
305148,
305723,
449319,
},
["Conductive"] = {
304063,
},
["Bind the Fallen"] = {
304075,
},
["Drain Pride"] = {
304087,
},
["Mass Debilitate"] = {
304093,
},
["[DNT] Conversation - Underground Door Opened"] = {
304094,
},
["Refresh Revival Vehicle Record"] = {
304099,
},
["[DNT] Conversation - First Door Opened"] = {
304100,
},
["Paint Filled Bladder"] = {
304102,
304103,
304104,
},
["Annihilation Beacon"] = {
304106,
},
["Kerchunck's Auto Lander"] = {
304107,
},
["Seasbane"] = {
304108,
304725,
},
["Battle-Born Vigor"] = {
304109,
},
["Rusty Scrap"] = {
304110,
304113,
},
["Battle-Born Vitality"] = {
304111,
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
["Naga Centaur/Council Reuseable Spell 01"] = {
304127,
},
["Naga Centaur/Council Reuseable Spell 03"] = {
304130,
},
["Naga Centaur/Council Reuseable Spell 04"] = {
304131,
},
["Naga Centaur/Council Reuseable Spell 05"] = {
304132,
},
["Naga Centaur/Council Reuseable Spell 06"] = {
304133,
},
["Pandaria Defender"] = {
304134,
},
["Naga Centaur/Council Reuseable Spell 07"] = {
304135,
},
["Naga Centaur/Council Reuseable Spell 08"] = {
304136,
},
["Drustvar Dungeon On Path Failing Check"] = {
304138,
},
["Nature's Rest"] = {
304139,
},
["Naga Centaur/Council Reuseable Spell 11"] = {
304140,
},
["Naga Centaur/Council Reuseable Spell 12"] = {
304141,
},
["Naga Centaur/Council Reuseable Spell 13"] = {
304142,
},
["Naga Centaur/Council Reuseable Spell 14"] = {
304143,
},
["Revendreth Reuseable Spell 01"] = {
304144,
},
["Revendreth Reuseable Spell 02"] = {
304145,
},
["Mage-Hunter's Badge"] = {
304146,
},
["Revendreth Reuseable Spell 03"] = {
304147,
},
["Revendreth Reuseable Spell 04"] = {
304148,
},
["Revendreth Reuseable Spell 05"] = {
304149,
},
["Revendreth Reuseable Spell 06"] = {
304150,
},
["Spell Turning"] = {
304151,
},
["Revendreth Reuseable Spell 07"] = {
304152,
},
["Revendreth Reuseable Spell 08"] = {
304153,
},
["Revendreth Reuseable Spell 09"] = {
304154,
},
["Revendreth Reuseable Spell 10"] = {
304155,
},
["Revendreth Reuseable Spell 11"] = {
304156,
},
["Revendreth Reuseable Spell 13"] = {
304158,
},
["Revendreth Reuseable Spell 14"] = {
304159,
},
["Desperate Retching"] = {
304165,
},
["[DNT] Conversation - Step 05 Complete"] = {
304174,
},
["Ping MOTHER"] = {
304181,
},
["Dire Bonk"] = {
304182,
},
["Arcane Spike"] = {
304186,
},
["Favor"] = {
304198,
},
["Tentacle Flail"] = {
304205,
304207,
304208,
304232,
304248,
},
["Stormling Spawn Visual"] = {
304210,
},
["See Recap Cutscene [ DNT]"] = {
304220,
305210,
305364,
314460,
},
["Taking a swig..."] = {
304223,
},
["[DNT] Boss Defeat Backup"] = {
304233,
},
["Favor: Tier 1"] = {
304234,
},
["Spear of Ice"] = {
304235,
},
["Memento of the Deeps"] = {
304237,
304238,
304239,
304272,
304336,
304448,
304449,
304450,
304550,
},
["Distorting Reality"] = {
304241,
},
["Toxic Spear"] = {
304245,
},
["Altered Mind"] = {
304246,
},
["Undying Grasp"] = {
304247,
304325,
},
["Unholy Hunger"] = {
304249,
},
["[DNT] Clear Quest Highlight"] = {
304250,
},
["Void Quills"] = {
304251,
},
["Saurfang's Watchful Eye"] = {
304252,
},
["Cosmetic Flare"] = {
304257,
432189,
},
["Rejuvenating Algae"] = {
304259,
304261,
},
["End the Living"] = {
304262,
304270,
304277,
},
["Cosmetic Spirit Chains"] = {
304263,
},
["[DNT] Ping - Engine Activated"] = {
304265,
},
["Calming Whispers"] = {
304274,
},
["Stampeding Corruption"] = {
304282,
304285,
304334,
},
["Activate Titan Console - Stand"] = {
304283,
},
["Activate Titan Console - Open, Opened"] = {
304284,
},
["Activate Titan Console - Custom1"] = {
304286,
},
["Activate Titan Console - Close, Closed"] = {
304287,
},
["Activate Titan Console - Custom2"] = {
304288,
},
["Activate Titan Console - Custom3"] = {
304289,
},
["[DNT] Ping - HoA Linked"] = {
304290,
},
["Thrall Fixate"] = {
304291,
304293,
},
["Saurfang Fixate"] = {
304292,
304294,
},
["Create Crown"] = {
304295,
},
["Disgusting Mucus"] = {
304297,
},
["Show Staff"] = {
304299,
},
["Teleport into Temple of the Jade Serpent"] = {
304304,
},
["Uncanny Combatant's Plate Boots"] = {
304307,
306086,
306087,
},
["Uncanny Combatant's Plate Gauntlets"] = {
304308,
306084,
306085,
},
["Teleport out of Temple of the Jade Serpent"] = {
304309,
},
["[DNT] Entrance Teleport"] = {
304310,
},
["Timeless"] = {
304311,
},
["Uncanny Combatant's Plate Greaves"] = {
304312,
306082,
306083,
},
["[DNT] Exit Teleport"] = {
304313,
469299,
},
["Uncanny Combatant's Shield"] = {
304314,
306310,
306312,
},
["Uncanny Combatant's Plate Waistguard"] = {
304315,
306080,
306081,
},
["Uncanny Combatant's Plate Armguards"] = {
304317,
306078,
306079,
},
["Uncanny Combatant's Cutlass"] = {
304318,
305852,
305853,
},
["Uncanny Combatant's Deckpounder"] = {
304320,
305850,
305851,
},
["Uncanny Combatant's Spellblade"] = {
304322,
305848,
305849,
},
["Uncanny Combatant's Shanker"] = {
304323,
305846,
305847,
},
["Uncanny Combatant's Polearm"] = {
304324,
305844,
305845,
},
["Void Channel Directed"] = {
304326,
},
["Pacifying Screech"] = {
304349,
},
["Polarity Change"] = {
304356,
304357,
},
["Caustic Fumes"] = {
304358,
304359,
304360,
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
["Shadow Split"] = {
304379,
304382,
304384,
304391,
342133,
342134,
},
["[DNT] Credit - Ambush Defeated"] = {
304381,
},
["Whisper Points 0 @ Target"] = {
304383,
},
["Automaton Companion"] = {
304385,
304390,
304407,
304408,
304467,
304468,
},
["Fluid Bath"] = {
304388,
},
["Flame Bath"] = {
304392,
},
["Placeholder Cutscene Announce [DNT]"] = {
304393,
},
["Lost Property"] = {
304394,
},
["Summon Automaton Companion"] = {
304395,
},
["Off Limits"] = {
304396,
},
["Sharas'dal"] = {
304397,
},
["Magma Spew"] = {
304398,
304401,
304402,
404392,
404396,
},
["Teleport: Razor Hill"] = {
304399,
305209,
},
["HK Cosmetics"] = {
304400,
},
["Glacial Barrage"] = {
304403,
304406,
304476,
1239736,
1239743,
1239746,
1241412,
1297730,
},
["Automaton Lion"] = {
304405,
},
["Praetor"] = {
304411,
},
["Uncanny Combatant's Leather Treads"] = {
304412,
304413,
304414,
},
["Uncanny Combatant's Leather Gauntlets"] = {
304415,
304416,
304417,
},
["Uncanny Combatant's Leather Leggings"] = {
304418,
304419,
304420,
},
["Uncanny Combatant's Leather Waistguard"] = {
304421,
304422,
304423,
},
["Uncanny Combatant's Leather Armguards"] = {
304424,
304425,
304426,
},
["Uncanny Combatant's Mail Treads"] = {
304427,
304428,
304429,
},
["Uncanny Combatant's Mail Gauntlets"] = {
304430,
304431,
304432,
},
["Uncanny Combatant's Mail Leggings"] = {
304433,
304434,
304435,
},
["Uncanny Combatant's Mail Waistguard"] = {
304436,
304437,
304438,
},
["Uncanny Combatant's Mail Armguards"] = {
304439,
304440,
304441,
},
["Uncanny Combatant's Bow"] = {
304442,
304443,
304444,
},
["ForceCast - CustomSpell02"] = {
304445,
},
["Forcecast - Activate Ward - CustomSpell01"] = {
304446,
},
["Hydra Maw"] = {
304451,
304453,
},
["Shadow Spew"] = {
304454,
304456,
304457,
},
["[DNT] Enable The Haunting"] = {
304455,
},
["Viscous Spew"] = {
304459,
304461,
304462,
},
["Incinerated"] = {
304464,
305034,
305037,
412078,
415465,
425483,
1221036,
1226128,
1227622,
},
["Life Meter"] = {
304466,
},
["Goliath"] = {
304469,
},
["Jailer's Tower"] = {
304470,
},
["Boiling Cauldron"] = {
304474,
},
["Soulmass"] = {
304477,
304478,
},
["Bubbling Splash"] = {
304479,
},
["Ping [DNT]"] = {
304480,
333076,
333166,
334020,
337358,
339441,
339537,
387537,
388495,
389022,
393613,
393614,
393755,
393920,
393921,
393922,
393923,
393924,
393925,
393926,
393927,
393928,
397743,
398598,
401206,
403277,
405184,
405185,
408825,
409851,
414529,
416875,
419971,
420357,
420583,
420978,
421078,
422802,
437089,
437106,
441241,
443137,
447108,
456301,
458848,
463683,
1223089,
1225148,
1229047,
1237812,
1238019,
1238022,
1243815,
1288035,
},
["Algal Bloom"] = {
304481,
446430,
},
["Arcane Exhaustion"] = {
304482,
},
["Kelp Holdfast"] = {
304494,
304525,
304531,
304535,
},
["Obsidian Empowerment"] = {
304495,
},
["Janius Transform"] = {
304497,
},
["Riding Gryphon"] = {
304498,
},
["Quiet Aura [DNT]"] = {
304499,
304742,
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
["Waterwall Reaction [DNT]"] = {
304506,
},
["Frost Torrent"] = {
304507,
304508,
304509,
304512,
304514,
},
["Endmire"] = {
304510,
},
["[DNT] Fake Melee"] = {
304513,
304515,
304516,
304517,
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
["Cleansing Light Visual 1"] = {
304521,
},
["Cudgelface is Near"] = {
304522,
},
["Summon Cudgelface"] = {
304524,
305960,
312504,
},
["Summon Lord Chamberlain"] = {
304527,
},
["Lord Chamberlain is Near"] = {
304528,
},
["[DNT] Building"] = {
304536,
},
["Seaweed Splash"] = {
304546,
446409,
},
["Sanity Fragment"] = {
304549,
304551,
304552,
},
["Gunker Player Tester"] = {
304554,
304555,
},
["Sanity Restoration"] = {
304557,
},
["Cleansing Light Nearby"] = {
304558,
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
304565,
304566,
304567,
},
["Uncanny Combatant's Satin Boots"] = {
304568,
304569,
304570,
},
["Uncanny Combatant's Satin Mittens"] = {
304571,
304572,
304573,
},
["Uncanny Combatant's Satin Pants"] = {
304574,
304575,
304576,
},
["Uncanny Combatant's Satin Belt"] = {
304577,
304578,
304579,
},
["Uncanny Combatant's Satin Bracers"] = {
304580,
304581,
304582,
},
["[DNT] Lightning Strike"] = {
304585,
1266683,
1266685,
1266691,
1266693,
},
["[DNT] Hangin' Out"] = {
304587,
304588,
},
["Ride Darkhaven Carriage"] = {
304590,
304592,
304977,
304978,
347864,
},
["[DNT] Event - Intro Scene 01"] = {
304593,
},
["[DNT] Event - Intro Scene 02"] = {
304594,
},
["[DNT] Event - Zan-Tien Scene"] = {
304595,
},
["Swap Loot"] = {
304596,
304597,
304598,
},
["[DNT] Event - Dokani Scene"] = {
304599,
},
["[DNT] Event - Baruk Scene"] = {
304600,
},
["[DNT] Event - Rajani Scene"] = {
304601,
},
["Curse of the Tides"] = {
304603,
304604,
304605,
304606,
},
["Titan Beacon"] = {
304610,
304622,
304670,
},
["Curse of the Tides: Decay"] = {
304611,
},
["Curse of the Tides: Pressure"] = {
304612,
},
["[scrapped] Dark Nexus"] = {
304613,
304625,
},
["Curse of the Tides: Dark Water"] = {
304614,
304619,
},
["Underlight Sealamp"] = {
304620,
},
["Knockback to Safety"] = {
304626,
},
["Waveblade Discipline"] = {
304627,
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
304661,
304662,
},
["Muck Slime"] = {
304663,
},
["Slime Slip"] = {
304664,
},
["Voltscale Shield"] = {
304665,
304666,
},
["Voltscale Breath"] = {
304667,
},
["Tidal Guard"] = {
304668,
},
["First Journal Page"] = {
304669,
304674,
},
["[DNT] Ping - Rajani Guards Reset"] = {
304671,
},
["Sea Totem"] = {
304672,
},
["Seastorm Totem"] = {
304675,
},
["Clean Up Journal Pages"] = {
304677,
304695,
},
["[DNT] Phase Exception - Stormspeaker"] = {
304678,
},
["Swim Down [DNT]"] = {
304679,
},
["[DNT] Event - Spawn Ra-den"] = {
304680,
},
["Swim UP [DNT]"] = {
304681,
},
["Cosmetic - Blood Channel"] = {
304682,
304683,
},
["Summon Snapdragon"] = {
304685,
304687,
304688,
304689,
304690,
361078,
},
["Blood Magic Visual"] = {
304686,
},
["Second Journal Page"] = {
304691,
},
["Snapdragon Scent Gland"] = {
304692,
},
["First and Second Journal Pages"] = {
304694,
},
["Alpha Fin"] = {
304696,
},
["Conch Strike"] = {
304697,
304698,
},
["Abyss Pearl"] = {
304699,
},
["Abyssal Knowledge"] = {
304700,
316286,
376183,
},
["Razorshell"] = {
304701,
304703,
304705,
304706,
},
["Third Journal Page"] = {
304702,
},
["Kill Credit: Catacombs Reached"] = {
304704,
},
["First, Second and Third Journal Pages"] = {
304707,
},
["[DNT] Clean Up Journal Pages"] = {
304708,
},
["Sharp Fins"] = {
304711,
304712,
},
["Clear Stings"] = {
304713,
},
["Tidal Droplet"] = {
304715,
304716,
305271,
305286,
},
["Shining Iridescence"] = {
304717,
},
["Dimension Slither"] = {
304723,
},
["Fleet Foot"] = {
304730,
},
["Bleeding Speed"] = {
304732,
},
["Spiritual Fortitude"] = {
304734,
},
["Culling Blade"] = {
304736,
},
["Regurgitate Prey"] = {
304737,
},
["Magical Overload"] = {
304738,
},
["Mage-Hunter's Boon"] = {
304739,
305458,
305460,
310549,
},
["Pandaria Vengeance"] = {
304740,
},
["Illegal Hunting Poison"] = {
304741,
},
["Random 100yd Dummy, 1 Target limit [DNT]"] = {
304743,
},
["Talk [DNT]"] = {
304744,
306804,
352242,
352249,
352251,
397872,
397876,
397910,
397916,
397921,
},
["Ping Anduin to Start RP W/ Genn  [DNT]"] = {
304748,
},
["Orders Credit: Mages [DNT]"] = {
304749,
},
["Orders Credit: Thunder Bluff [DNT]"] = {
304750,
},
["Orders Credit: Rear Gate [DNT]"] = {
304751,
},
["Filth"] = {
304765,
351589,
351591,
351603,
},
["Junkyard Dungeon Hardmode Tester"] = {
304772,
},
["HK enroute to the Hunter-Killer Trash Section"] = {
304773,
},
["See Gates of Orgrimmar Cutscene [ DNT]"] = {
304776,
305254,
305790,
314401,
},
["Crystalline Cat Figurine"] = {
304777,
304778,
304779,
304780,
304781,
304782,
304783,
304784,
304785,
304786,
},
["Voltaic Bite"] = {
304793,
},
["Seastone Crash"] = {
304796,
},
["Emergency Cranial Defibrillation"] = {
304815,
304816,
317864,
317865,
472161,
},
["Bubble Network"] = {
304817,
304823,
304825,
},
["Bloody Ichor"] = {
304819,
314726,
},
["Tinker"] = {
304824,
395769,
462835,
464961,
464963,
1250967,
1251644,
1323439,
},
["Radioactive Goo"] = {
304826,
},
["Frost Trident"] = {
304827,
},
["Fissile Fling"] = {
304830,
304832,
304834,
},
["Kill Credit: Blackwing Descent Reached"] = {
304836,
},
["Force Reaction 2"] = {
304837,
},
["Neutron Emission"] = {
304838,
304839,
},
["Trident Crush"] = {
304842,
},
["Vivification Procedures"] = {
304844,
},
["Mawrat Stirrups"] = {
304845,
},
["Cleansing Procedures"] = {
304846,
},
["Battle for Nazjatar Participant"] = {
304851,
307930,
},
["Singular Sanitation Expertise"] = {
304852,
304853,
312544,
312545,
471497,
},
["MOTHER's Research"] = {
304854,
},
["RTC EXAMPLE (DNT)"] = {
304857,
},
["Talk to me, goose [DNT]"] = {
304862,
},
["Trixie Yells at Players"] = {
304868,
},
["Azshara Outro"] = {
304869,
},
["Inversion: Blooddrinker"] = {
304873,
},
["Inversion: Drowning"] = {
304876,
},
["Inversion: Terrified"] = {
304878,
},
["Inversion: Afraid of Death"] = {
304881,
},
["Inversion: Leaden Foot"] = {
304883,
},
["Inversion: Desynchronized"] = {
304884,
311314,
},
["Inversion: Distrustful"] = {
304885,
},
["Inversion: Befuddled"] = {
304891,
},
["Inversion: Trick of the Eye"] = {
304893,
},
["Inversion: Flight of the Weak Mind"] = {
304894,
},
["Radiance of Azshara"] = {
304895,
},
["Inversion: Exposed"] = {
304896,
},
["Inversion: Uncontrolled Muttering"] = {
304897,
},
["Ravenous Anima Cell"] = {
304898,
304899,
},
["Expedition Successful"] = {
304901,
},
["Benthic Handout"] = {
304904,
},
["Deadsoul Hound Harness"] = {
304912,
304914,
304917,
343635,
},
["Maw Seeker Harness"] = {
304915,
304916,
304918,
},
["Azshara Cosmetic Phase"] = {
304926,
305462,
},
["Echoes of Mardivas"] = {
304927,
},
["Final Breaths"] = {
304931,
},
["JasonTest BadAuraIteration"] = {
304932,
},
["Wail of the Highborne"] = {
304933,
},
["Break Debris"] = {
304935,
},
["Torment Spawn"] = {
304937,
},
["Whispers of Azshara"] = {
304939,
},
["Dark Fortress"] = {
304942,
335944,
337878,
337879,
356825,
356826,
},
["Drinking..."] = {
304944,
},
["Shadow Rip"] = {
304946,
},
["Falling Strike"] = {
304948,
304949,
356814,
358871,
},
["Honor Him Ping [ DNT]"] = {
304955,
},
["Do Your Part!"] = {
304959,
305601,
},
["Eligible for Rewards"] = {
304966,
},
["Fallen Armaments"] = {
304970,
335945,
337880,
337881,
355695,
355696,
},
["Divine Toll"] = {
304971,
312952,
314594,
326011,
375576,
375609,
440337,
1248644,
1248646,
1248652,
1248655,
1248659,
},
["Replacing"] = {
304972,
471222,
},
["Cries of the Void"] = {
304975,
304976,
319643,
},
["Caverns of Time"] = {
304981,
304982,
304983,
304984,
304985,
304986,
304987,
304988,
304989,
453147,
},
["Launch Welcome to Revendreth"] = {
304991,
},
["Band of Deep Burns"] = {
304992,
},
["Deep Burns"] = {
304993,
},
["Frostchipper"] = {
304996,
304997,
305119,
},
["Stormcycle Peridot"] = {
304998,
305000,
},
["Carrying a Vase"] = {
305001,
},
["Shadowed Iris"] = {
305002,
305003,
},
["Words of Incomprehensible Glory"] = {
305004,
},
["Incomprehensible Glory"] = {
305005,
},
["Scroll of Elchaver"] = {
305006,
305007,
},
["Hematoma Bat"] = {
305008,
321928,
},
["Hematoma"] = {
305009,
},
["Queen's Blessing"] = {
305010,
},
["Teleport: Nazjatar"] = {
305017,
305019,
1262375,
1285607,
},
["Play Exit IGC Alliance [DNT]"] = {
305018,
},
["N'Zoth's Influence"] = {
305023,
},
["Play Exit IGC Horde [DNT]"] = {
305028,
},
["Silver Hand Direhorn"] = {
305032,
},
["Water Channel (Cosmetic)"] = {
305033,
},
["Finger of Frozen Fury"] = {
305042,
305043,
308194,
},
["Lightning Dust"] = {
305044,
305045,
308195,
352069,
352070,
447396,
},
["Dazzling Winds"] = {
305046,
},
["Corruption Antenna"] = {
305047,
305049,
308196,
},
["Watchful Lightfly"] = {
305050,
305051,
},
["Lens of Elchaver"] = {
305052,
305053,
308193,
352072,
352099,
355698,
355699,
},
["Yel'Shir's Powerglove"] = {
305054,
305055,
305060,
},
["Kyrian Vision"] = {
305056,
},
["Call of the Tender"] = {
305057,
},
["Ring"] = {
305058,
305059,
305062,
305063,
305064,
305065,
320514,
356500,
356502,
356504,
426965,
},
["Escort Area Trigger"] = {
305061,
},
["Riding Giant Boar"] = {
305068,
321670,
},
["Upload: Ultrasafe Transporter: Mechagon"] = {
305072,
},
["[DNT] Void Beam"] = {
305076,
},
["Land Mine"] = {
305083,
},
["Heritage of Kezan"] = {
305084,
313605,
},
["New Finish"] = {
305086,
305088,
},
["[DNT] \"An End to the End\" - Combat Start Area Trigger"] = {
305087,
},
["Bioelectric Discharge"] = {
305094,
},
["The Sinstone"] = {
305096,
},
["[DNT] Generic - Kyrian Channel Directed"] = {
305097,
},
["[DNT] Generic - Kyrian Channel Omni"] = {
305098,
},
["[DNT] Generic - Kyrian Beam Channel"] = {
305099,
},
["[DNT] Generic - Dark Kyrian Channel Omni"] = {
305100,
},
["Curios of Nazjatar"] = {
305101,
},
["[DNT] Generic - Dark Kyrian Channel Directed"] = {
305102,
},
["[DNT] Generic - Dark Kyrian Beam Channel"] = {
305103,
},
["Statue of Denathrius"] = {
305104,
},
["Fly Up"] = {
305110,
},
["Synchronized Mind Stabilizer"] = {
305111,
305118,
318307,
472166,
},
["Take Blob"] = {
305114,
305701,
},
["Join Me"] = {
305115,
305703,
},
["Become Me"] = {
305116,
305452,
317085,
},
["Benthic Upgrade"] = {
305120,
305121,
},
["Trans-mogu-rifier"] = {
305123,
},
["Azerite-Hardened Carapace"] = {
305141,
},
["[DNT] Ping Shadow-Pan Bomb"] = {
305144,
},
["Portable Clarity"] = {
305146,
},
["Shado-Pan Munitions"] = {
305149,
305150,
},
["Sanity Restoration Orb"] = {
305152,
307870,
308040,
308064,
308088,
314952,
314955,
},
["Drop Munitions"] = {
305154,
1241257,
},
["Copy"] = {
305156,
305158,
352399,
},
["Fun Run"] = {
305157,
305173,
305175,
},
["Upload: Scrap Grenade"] = {
305160,
},
["Burrower"] = {
305162,
428572,
429842,
459681,
459682,
},
["Cannon Blast (DNT)"] = {
305163,
305164,
},
["Global - Failure Message - Not In Combat [DNT]"] = {
305165,
},
["Global - Failure Message - Not Right Now [DNT]"] = {
305166,
},
["Uncanny Combatant's Intuitive Staff"] = {
305168,
305170,
305171,
},
["Experimental Endeavor Expertise"] = {
305169,
},
["Speak with Baine Credit [DNT]"] = {
305176,
},
["Honoring Saurfang"] = {
305181,
306700,
},
["Black Serpent of N'Zoth"] = {
305182,
},
["Madness: Seeing Things"] = {
305189,
},
["[DNT] Orange Paint Filled Bladder"] = {
305193,
305304,
},
["[DNT] Green Paint Filled Bladder"] = {
305194,
305305,
},
["[DNT] Blue Paint Filled Bladder"] = {
305195,
305303,
},
["Skip Friend Lesson"] = {
305199,
},
["[DNT] Credit - Vil'Thik War Wagon"] = {
305201,
},
["[DNT] Destroyed"] = {
305202,
305257,
309347,
347769,
403951,
},
["[DNT] Light Damage"] = {
305203,
},
["Mount Chen's Kite"] = {
305206,
},
["[DNT] Medium Damage"] = {
305208,
},
["[DNT] Heavy Damage"] = {
305211,
},
["Azure Charge"] = {
305213,
},
["Scarlet Charge"] = {
305214,
},
["Viridian Charge"] = {
305217,
},
["Amethyst Charge"] = {
305218,
},
["Chamberlain is Near"] = {
305223,
305224,
},
["Bell of Humility"] = {
305228,
305357,
},
["Wyvern to Orgrimmar"] = {
305234,
},
["[DNT] Credit: Egg Chamber"] = {
305235,
},
["Placeholder Clientscene Announce [DNT]"] = {
305255,
},
["Protection Dome"] = {
305259,
},
["Warden's Authority"] = {
305266,
305309,
},
["[DNT] Egg Chamber Tracker"] = {
305267,
},
["[DNT] Check Egg Chambers"] = {
305268,
},
["Pocketed Soulcage"] = {
305269,
},
["[DNT] Credit: Objective 02"] = {
305272,
},
["Vial of Lost Potential"] = {
305273,
},
["Dark Armaments"] = {
305274,
305276,
},
["Benthic Kill"] = {
305275,
},
["Flamestarved Cinders"] = {
305277,
},
["Soundtest Bag Open Sound Only"] = {
305279,
},
["Glasswing Charm"] = {
305282,
305284,
356920,
356921,
},
["Marrow Scooper"] = {
305287,
},
["Skeletal Ward"] = {
305288,
305289,
308198,
},
["Prisoner's Concord"] = {
305293,
305295,
},
["Shed Pride"] = {
305294,
},
["Return to Humility"] = {
305300,
306368,
},
["Shado-Pan Flamethrower"] = {
305301,
},
["Collect Soul"] = {
305306,
305311,
305312,
},
["Broker's Purse"] = {
305308,
331668,
331669,
331670,
331671,
},
["Boat Safety Teleport"] = {
305310,
},
["Speed Limit [DNT]"] = {
305317,
},
["NPE - Alliance - General Aura"] = {
305324,
},
["Travel To Crapopolis"] = {
305325,
306977,
},
["Mardivas"] = {
305333,
305370,
},
["Spawn Void"] = {
305344,
},
["Waveslash"] = {
305348,
456302,
},
["Poison Trident"] = {
305349,
},
["Open Sea (DNT)"] = {
305351,
327210,
},
["[DNT] Sleeping Bat"] = {
305358,
},
["Shape Stone"] = {
305363,
},
["[DNT][UNUSED]PH Ping"] = {
305374,
},
["Horrifying Shout"] = {
305378,
},
["Experimental Destabilization"] = {
305380,
305381,
305385,
312620,
312621,
472261,
472263,
472264,
1215082,
},
["Removed Plating"] = {
305393,
},
["Speak with Eitrigg Credit [DNT]"] = {
305396,
305423,
},
["Speak with Gallywix Credit [DNT]"] = {
305397,
},
["Speak with Overlord G Credit [DNT]"] = {
305398,
},
["Ride Seahorse"] = {
305400,
305402,
},
["Can't Fly Yet"] = {
305407,
},
["Light Fog + Rain (DNT)"] = {
305416,
},
["Medium Fog + Rain (DNT)"] = {
305418,
305420,
},
["Heavy Fog + Rain (DNT)"] = {
305421,
305422,
},
["Ship Crash (DNT)"] = {
305425,
325131,
344881,
344882,
346797,
346799,
347654,
},
["Eitrigg Defeated Credit [DNT]"] = {
305426,
},
["Boss Emerge [DNT]"] = {
305430,
465367,
},
["Mogu Cannon Fire"] = {
305437,
305440,
305444,
},
["Knocked Down (DNT)"] = {
305445,
344889,
},
["Crashed On Island (DNT)"] = {
305446,
325133,
},
["Creature - Set Mana to 10%"] = {
305448,
},
["Track Soul"] = {
305453,
305465,
305514,
305517,
305521,
305526,
305664,
306693,
},
["Generic - Cancel Water Walk Aura"] = {
305454,
},
["Creeping Eyes"] = {
305457,
305459,
305461,
305495,
},
["Creeping Eye"] = {
305463,
},
["Crash Landed"] = {
305464,
325136,
},
["Ping Chamberlain"] = {
305466,
},
["Garden Blue Glow"] = {
305467,
},
["Riding Chen's Kite"] = {
305468,
},
["Titanic Beacon"] = {
305470,
},
["Stormwraith Spawn Visual [DNT]"] = {
305474,
},
["Scouring"] = {
305476,
},
["Escort - Visibility and Conversation"] = {
305477,
},
["Floating Coin"] = {
305482,
},
["Ping Fire Bunnies"] = {
305486,
},
["Recruit Varlassen"] = {
305487,
},
["Hatchery Occupant"] = {
305491,
},
["Maintain Guardian: The Fearstalker"] = {
305492,
305493,
},
["Summon Eitrigg/Captured Orc"] = {
305502,
},
["Speak with Eitrigg Credit and Defect! [DNT]"] = {
305505,
},
["Totem Destroyed (DNT)"] = {
305507,
},
["Cosmetic - Fire + Smoke Trail"] = {
305508,
403916,
468393,
},
["Investigating..."] = {
305512,
305516,
305667,
310140,
463465,
},
["Necrotic Ritual (DNT)"] = {
305513,
319128,
319136,
},
["Free Yak"] = {
305519,
},
["Riding Scout O Matic 500 (DNT)"] = {
305522,
305523,
},
["Stop Tracking Soul"] = {
305527,
},
["Speak with Genn Credit [DNT]"] = {
305530,
},
["Switch to Seat 2, Trigger Event (DNT)"] = {
305532,
},
["Switch to Seat 1"] = {
305533,
},
["Collect Stormstout Casks"] = {
305535,
306544,
},
["Place Explosive"] = {
305538,
305558,
},
["Kill Credit - End Personal Phase"] = {
305540,
},
["Collect Barrel"] = {
305542,
},
["Despawn Phase"] = {
305545,
},
["Control Location"] = {
305546,
305552,
305553,
305814,
305816,
305864,
306261,
306263,
306266,
306269,
307473,
345291,
354170,
421005,
421007,
421050,
421051,
421053,
},
["Summon Yak - Stormstout"] = {
305547,
},
["Scout o Matic Desummon"] = {
305548,
},
["Azshara Effects"] = {
305550,
},
["Losing Control"] = {
305554,
305780,
350191,
350193,
350197,
421039,
421040,
},
["Defending Ballista"] = {
305555,
},
["Ping Vehicle (DNT)"] = {
305559,
352183,
376665,
},
["Control Location - Attacker Ping"] = {
305560,
},
["Dummy 1"] = {
305563,
},
["Dummy 2"] = {
305564,
},
["Barrels On Yak"] = {
305565,
305581,
305582,
305583,
305593,
305594,
305595,
305767,
},
["Placeholder RTC"] = {
305566,
306388,
},
["Start Void Portal"] = {
305569,
},
["Necrotic Missile"] = {
305573,
},
["Summon Myskia"] = {
305574,
},
["Ritual Field"] = {
305575,
314297,
1307919,
},
["Choose Orb Portal"] = {
305577,
},
["Summon Void Orb"] = {
305579,
312603,
},
["Create Widowbloom"] = {
305580,
},
["[DNT] Training Lightblade Tracker"] = {
305585,
},
["Collect Wanderbrew Casks"] = {
305586,
306551,
},
["[DNT] Check Training Lightblades"] = {
305587,
},
["Collect Goldendraft Casks"] = {
305588,
306639,
},
["Summon Yak - Wanderbrew"] = {
305590,
},
["Summon Yak - Goldendraft"] = {
305591,
},
["Mechagon Mechanostrider"] = {
305592,
},
["Travel To Savage Coast"] = {
305598,
},
["Closing hit"] = {
305600,
},
["Choose Goal Portal"] = {
305605,
},
["Hiding"] = {
305606,
399745,
453373,
461865,
466199,
},
["Gooooooooooooooooool!!!"] = {
305607,
},
["Necrotic Dispersal"] = {
305622,
},
["Levitate Seed"] = {
305623,
},
["Dark Manifestation"] = {
305625,
308903,
308904,
308908,
312111,
312117,
312125,
},
["Black Wings"] = {
305663,
},
["Admiral Garrick Desummon"] = {
305666,
},
["Explosive Ordnance"] = {
305672,
305674,
305708,
305717,
305718,
312119,
312121,
312260,
},
["Tarragrue Warning A"] = {
305673,
},
["Dark Aegis"] = {
305675,
},
["Tarragrue Warning B"] = {
305677,
},
["Tarragrue Warning C"] = {
305678,
},
["Frost Vent"] = {
305680,
},
["Trigger Chatty Citizens [ DNT]"] = {
305685,
310030,
310040,
},
["Kill Credit: Bolt of Cloth Found"] = {
305688,
},
["Kill Credit: Old Gods Book Found"] = {
305689,
},
["Arrow Up"] = {
305691,
},
["The Sinstones Tour 001"] = {
305695,
},
["The Sinstones Tour Clean Up"] = {
305696,
305704,
},
["The Sinstones Tour 002"] = {
305700,
},
["Trigger Eitrigg go stand captive [ DNT]"] = {
305702,
},
["The Sinstones Tour 003"] = {
305705,
},
["The Sinstones Tour 004"] = {
305707,
},
["Cancel Tied up Aura [ DNT]"] = {
305709,
},
["Ping Nathanos for Rp exit  [DNT]"] = {
305711,
},
["General Draven"] = {
305713,
305714,
305715,
},
["Re-Sizing"] = {
305716,
313269,
325345,
325346,
},
["Resizer Hit"] = {
305721,
305724,
305742,
},
["Obsidian Shatter"] = {
305722,
314909,
314911,
315098,
},
["[INTERNAL, DNT] Mana Plus"] = {
305725,
},
["[INTERNAL, DNT] Mana Minus"] = {
305726,
},
["Activate Frost Vent"] = {
305728,
},
["Activate Flame Vent"] = {
305733,
},
["Orientation"] = {
305745,
305746,
305748,
},
["Summon Lindie Springstock Guardian (DNT)"] = {
305750,
},
["Javelin of Justice"] = {
305752,
},
["Carrying Javelin"] = {
305753,
324308,
},
["Ping Lindie (DNT)"] = {
305754,
},
["Lindie Desummon (DNT)"] = {
305756,
},
["No Mercy"] = {
305759,
350223,
442612,
442613,
472660,
},
["Eye of the Jailer"] = {
305760,
336355,
347216,
348254,
348782,
348783,
351068,
},
["Create Vigil's Torch"] = {
305761,
},
["Loyalist Override Aura [DNT]"] = {
305763,
},
["Create Death Blossom"] = {
305764,
},
["Is Near Bridge Edge"] = {
305770,
},
["Ambition"] = {
305772,
},
["Summon Darkmaul Plains Questgivers (DNT)"] = {
305776,
305777,
305778,
305779,
},
["Test Sound Frostbolt [DNT]"] = {
305783,
},
["Mount Yak"] = {
305789,
305928,
306306,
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
["Down South"] = {
305808,
305811,
},
["Down North"] = {
305809,
},
["South Ride"] = {
305812,
},
["South Reverse Cast"] = {
305813,
},
["Boar Charge Convo (DNT)"] = {
305815,
},
["Riding Yak"] = {
305819,
305927,
},
["Cancel Riding Yak"] = {
305821,
305906,
305929,
306173,
},
["Necrotic Deathward"] = {
305824,
305825,
305828,
305829,
305854,
306200,
},
["Cancel All Skeletal Army Spells (DNT)"] = {
305830,
},
["Echelon's Watchful Gaze [DNT]"] = {
305831,
},
["[DNT] Solar Beam"] = {
305834,
305878,
315386,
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
305860,
},
["Uncanny Combatant's Discombobulator"] = {
305861,
305862,
305863,
},
["[DNT] Floating Journal"] = {
305865,
},
["Honeycomb Swipe"] = {
305867,
},
["[DNT] Solar Rays"] = {
305868,
},
["[DNT] Empowered"] = {
305869,
1240049,
1240050,
},
["Statue Visual"] = {
305871,
316415,
},
["Visceral Fluid"] = {
305872,
305875,
305892,
},
["[DNT] Ping Mirror Controller"] = {
305874,
},
["Control Location - Slow Remove"] = {
305876,
},
["Honeyed Fur"] = {
305877,
},
["[DNT] In Trigger"] = {
305879,
},
["[DNT] Lens Tracker"] = {
305883,
},
["[DNT] Objective Credit"] = {
305884,
306180,
306201,
307356,
307544,
307958,
308039,
308301,
312844,
312999,
313022,
313029,
313156,
313225,
313243,
313466,
313520,
313540,
314015,
314034,
314072,
314094,
314192,
315456,
315461,
315464,
315625,
315665,
315728,
316946,
317318,
317371,
317470,
317520,
317560,
317689,
321158,
},
["Arcane Lock"] = {
305885,
370678,
1293530,
},
["Reunion (DNT)"] = {
305893,
326678,
},
["Reverse Cast Ride Seat 7"] = {
305895,
319663,
},
["[DNT] Credit - Statue Pushed"] = {
305896,
306903,
},
["Burning Venom"] = {
305898,
305902,
},
["Summon Drog"] = {
305899,
},
["Dredgers are Near"] = {
305903,
},
["Pulling Stitches"] = {
305904,
},
["Echelon Stomp"] = {
305914,
},
["[DNT] Buried"] = {
305923,
305965,
305967,
305986,
315349,
},
["Sinstone"] = {
305924,
},
["Reverse Cast: Ride Aura"] = {
305925,
},
["[DNT] Summon Amathet Healer"] = {
305931,
},
["[DNT] Summon Amathet Melee"] = {
305932,
},
["[DNT] Summon Amathet Paladin"] = {
305933,
},
["Expedient High-Temperature Disposal"] = {
305935,
},
["Uncanny Combatant's Sorcerous Scepter"] = {
305936,
305937,
305938,
},
["[DNT] Death Effect"] = {
305939,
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
305952,
305953,
305954,
},
["Ping Chen to Ride Yak"] = {
305955,
},
["Ping Li Li to Ride Yak"] = {
305956,
},
["Tell Summons to Mount"] = {
305957,
},
["Summon Rendle"] = {
305962,
318642,
},
["Toss Brew"] = {
305963,
},
["Smash Brew"] = {
305964,
306599,
},
["No Fly Zone!"] = {
305969,
},
["Flight Authorization"] = {
305970,
},
["Eavesdrop Target Mirror Image"] = {
305972,
305998,
305999,
},
["Shame! Shame! Shame!"] = {
305973,
},
["Paralyzing Toxin"] = {
305974,
},
["Vignette Triggered Conversation"] = {
305976,
305984,
305985,
306003,
306073,
},
["Dredgers are Near Clean Up"] = {
305979,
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
["Ping Dredgers"] = {
305983,
},
["Accuser's Rebuke"] = {
305987,
305988,
},
["Ping Dredgers 02"] = {
305989,
},
["Eavesdrop Target Visual"] = {
305990,
},
["Throw Fruit"] = {
305991,
367111,
367175,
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
["Eavesdropping"] = {
306000,
1227171,
1227199,
},
["Trap Visuals"] = {
306002,
},
["Ping: Honored Fearstalkers"] = {
306006,
},
["[DNT] Ping Gems"] = {
306024,
},
["[DNT] Activated"] = {
306025,
},
["[DNT] Gem Visual"] = {
306027,
},
["Spit Honey"] = {
306028,
},
["Reading Sinstone"] = {
306069,
306246,
306248,
306250,
306251,
310270,
310276,
310282,
310287,
310294,
310301,
310307,
319046,
319050,
},
["Fallen Servants: Inquisitor Gnshal"] = {
306075,
},
["Fallen Servants: Rexxar"] = {
306076,
},
["Unpaid Debt"] = {
306077,
},
["NPC Hide (DNT)"] = {
306088,
306122,
},
["NPC Cancel Hide (DNT)"] = {
306089,
306123,
306155,
},
["Materials of Destruction"] = {
306091,
},
["Call Vita"] = {
306092,
},
["Torment Visuals"] = {
306093,
},
["[DNT] Launch Quest"] = {
306094,
442338,
442351,
442354,
443365,
443367,
443368,
469570,
469571,
470001,
470002,
470003,
1228253,
1228255,
1228256,
1228257,
1228258,
1228259,
1228385,
1228387,
1228388,
1228389,
1228390,
1228391,
1228392,
1228393,
1228394,
1228395,
1228396,
1228397,
1228398,
1228399,
1228400,
1228401,
1228402,
1228403,
1228404,
1228405,
1228406,
1228407,
1228408,
1228409,
1228410,
1228411,
1228412,
1228413,
1228414,
1228415,
1228416,
1228417,
1228418,
1228419,
1228420,
1228421,
1228422,
1228423,
1228424,
1228425,
1228426,
1228427,
1228428,
1229085,
1229086,
1229087,
1229088,
1229089,
1229090,
1229091,
1229092,
1229093,
1229094,
1229095,
1229096,
1229097,
1229098,
1229099,
1229100,
1229101,
1229102,
1229103,
1229104,
1229105,
1229106,
1229107,
1229108,
1229109,
1229110,
1229111,
1229112,
1229113,
1229250,
1229251,
1229252,
1229253,
1229254,
1229257,
1229273,
1229277,
1229349,
1229351,
1229356,
1229357,
1229358,
1229359,
1229360,
1229361,
1235856,
1242651,
1242652,
1242653,
1242655,
1242656,
1242657,
1242658,
1242659,
1242660,
1242661,
1242663,
1252969,
1252970,
1252971,
1252972,
1301556,
1301557,
1301558,
1310048,
1310049,
1310050,
1310057,
1310063,
1310066,
1310067,
1310068,
1310069,
1318528,
1318530,
1318531,
1318533,
1318534,
1326877,
},
["Receive Necrotic Gems (DNT)"] = {
306096,
},
["Cleansing Light Visual 2"] = {
306098,
},
["Cleansing Light Visual 3"] = {
306099,
},
["Zephyr State (DNT)"] = {
306102,
},
["Inevitable Pull"] = {
306106,
},
["Ride Austin Huxworth (DNT)"] = {
306112,
},
["Riding Austin Huxworth (DNT)"] = {
306113,
},
["Cancel Austin Huxworth Vehicle (DNT)"] = {
306116,
},
["Infectious Mutation"] = {
306121,
306775,
},
["Corpse Run Effect"] = {
306124,
},
["Escort Aspirant"] = {
306130,
},
["X-52 Personnel Armor"] = {
306131,
307174,
313293,
313300,
313421,
313633,
313728,
},
["Kill Credit: Mogu Armies Surveyed"] = {
306134,
},
["Summon Meredy Huntswell (DNT)"] = {
306143,
},
["[DNT] Hauling"] = {
306144,
},
["Summon Austin Huxworth (DNT)"] = {
306145,
},
["[DNT] Check Gems"] = {
306147,
},
["[DNT] Scout Assignment"] = {
306148,
},
["Wyvern to Razor Hill"] = {
306151,
},
["Activate Test D"] = {
306157,
},
["Meet Denathrius"] = {
306159,
315617,
},
["Reviving Light"] = {
306161,
},
["Revival Ray"] = {
306162,
},
["Ghoul Attack (DNT)"] = {
306166,
},
["Remove Weapons (DNT)"] = {
306167,
},
["Draw Void"] = {
306168,
},
["Call Void"] = {
306169,
429553,
},
["Return to Gate"] = {
306170,
306182,
306185,
},
["Summon Magni"] = {
306171,
306172,
},
["See Conversation"] = {
306174,
306607,
},
["I Have a Rider"] = {
306178,
},
["[DNT] Crystal Tracker"] = {
306179,
},
["Pressure Aura"] = {
306181,
},
["Unleashed Void"] = {
306184,
426458,
426461,
426463,
426466,
447019,
1231933,
1231934,
},
["Lost Mind Carrier"] = {
306186,
},
["[DNT] Credit - Power Crystal"] = {
306189,
},
["Howling in Pain"] = {
306199,
},
["Bane of the Prideful"] = {
306210,
306213,
307352,
},
["Bonus Chest Teleportation"] = {
306212,
306215,
306221,
306239,
},
["Traveling"] = {
306217,
1250026,
},
["Return to Life"] = {
306218,
306232,
306237,
306244,
341279,
},
["Madness: Critical Failure"] = {
306220,
},
["Critical Failure"] = {
306222,
},
["Pass to Shadowlands"] = {
306223,
306233,
306238,
306245,
341278,
},
["Wrathion Intro Conversation"] = {
306227,
},
["[DNT] Ping Prisoner"] = {
306235,
316382,
316933,
},
["Madness: Scorched Feet"] = {
306241,
},
["Near Inquisitor Sorin"] = {
306252,
},
["Near Inquisitor Petre"] = {
306253,
},
["Near Inquisitor Otilia"] = {
306254,
},
["Scorched Feet"] = {
306255,
306275,
313963,
315385,
},
["Chamberlain Charges into Cathedral"] = {
306262,
},
["[DNT] Barking"] = {
306264,
306265,
},
["Lord Chamberlain Flying Fast"] = {
306267,
},
["[DNT] Prisoner Tracker"] = {
306270,
},
["[DNT] Spawn Boss"] = {
306271,
306558,
336120,
336130,
336131,
345707,
345708,
346457,
},
["Control Location - Boss Spawn"] = {
306274,
},
["[DNT] Kill Credit: Anima Collector 2"] = {
306276,
},
["Pollen Shake"] = {
306277,
306278,
},
["Instability Exposure"] = {
306279,
},
["Clinging Web"] = {
306280,
},
["Push Collar [DNT]"] = {
306281,
},
["Lightning Bolt (DNT)"] = {
306285,
},
["Teleport to Accuser Flying in Cathedral"] = {
306286,
},
["Forbidden Ritual"] = {
306290,
440306,
440324,
440326,
440606,
440679,
440680,
440754,
440913,
440914,
442238,
442239,
442253,
454778,
1282570,
1291717,
1291719,
1291720,
1291776,
1291866,
1291902,
1291903,
1292868,
1292871,
},
["[DNT] Kill Credit: Anima Collector 3"] = {
306291,
},
["[DNT] Kill Credit: Anima Collector 1"] = {
306292,
347626,
},
["Forbidden Mana"] = {
306293,
306295,
306296,
306301,
310611,
312367,
315305,
315306,
},
["Clear Evacuate"] = {
306297,
},
["Cancel Shift Phase"] = {
306302,
},
["Accuser Ritual"] = {
306303,
},
["Ravenous Soul Creature Cosmetics"] = {
306307,
},
["Soul Flay Invisiblity Cosmetic"] = {
306309,
312233,
},
["Ani-Matter Orb"] = {
306316,
306318,
320582,
},
["Bolt of Power"] = {
306317,
308959,
308961,
309415,
319682,
327940,
331526,
345389,
345626,
345896,
},
["Ping: Huntmaster Banefist"] = {
306320,
},
["Trapdoor Venom"] = {
306321,
},
["Escorting the Accuser"] = {
306329,
306330,
},
["Accuser Trap Visuals [DNT]"] = {
306335,
},
["See Sylvanas RTC Cutscene [ DNT]"] = {
306343,
},
["Summon Area Trigger"] = {
306345,
307889,
308696,
308697,
308698,
308699,
308700,
308701,
340777,
375272,
},
["Anima Extraction"] = {
306346,
321250,
321254,
},
["Knockback Hint (DNT)"] = {
306357,
377541,
},
["Voidcall"] = {
306365,
1221391,
1221395,
1221396,
1239412,
1239413,
1239415,
1244497,
1244498,
1244500,
},
["Cancel: Escorting the Accuser"] = {
306367,
},
["Summon Mindless Animate"] = {
306369,
},
["Madness: Shortsighted"] = {
306370,
},
["Ani-Matter Infusion"] = {
306373,
306416,
306490,
306492,
},
["Shortsighted"] = {
306375,
309895,
309896,
309897,
309898,
},
["Accuser Delivered"] = {
306376,
},
["Extract Anima"] = {
306378,
323973,
323978,
323980,
328806,
328813,
328825,
328979,
},
["Cancel: Accuser Trap Visuals"] = {
306379,
},
["Ani-Matter End"] = {
306382,
},
["Ambient Pedestal Ping"] = {
306385,
},
["Consumed Magic"] = {
306386,
306387,
},
["Generic - Eject All Player Passengers"] = {
306390,
},
["Light's Speed"] = {
306396,
},
["Summon Enraged Animate"] = {
306401,
},
["OLD AURA [DNT]"] = {
306411,
},
["Madness: Desynchronized"] = {
306413,
},
["Razor Hill Army Client Scene Aura"] = {
306414,
},
["Named and Shamed"] = {
306415,
306428,
306429,
306430,
310367,
310368,
310369,
310370,
310371,
310372,
310373,
319045,
319048,
319051,
319816,
},
["Bound (DNT)"] = {
306417,
319104,
319171,
},
["Opened"] = {
306420,
},
["Frostwolf Snarler"] = {
306421,
},
["Summon Disoriented Animate"] = {
306422,
306518,
306561,
},
["Caravan Hyena"] = {
306423,
},
["[DNT] Start Conversation"] = {
306425,
331128,
331135,
331137,
331139,
332190,
347358,
362031,
363071,
369321,
372698,
374901,
382642,
391879,
398263,
401995,
407109,
408409,
420595,
422647,
422825,
431071,
431072,
431073,
431074,
431355,
432435,
433120,
433866,
433924,
434468,
434775,
439176,
446076,
448538,
448540,
450350,
450368,
470496,
473082,
1214527,
1223025,
1223102,
1226580,
1226699,
1226713,
1226716,
1226726,
1226826,
1227647,
1234268,
1235296,
1235759,
1237367,
1237657,
1238934,
1239246,
1239253,
1240139,
1242451,
1244545,
1245753,
1245754,
1248846,
1258487,
1285710,
1285761,
1285771,
1285782,
1285789,
1285796,
1285814,
1285831,
1285832,
1285841,
1285843,
1285848,
1291489,
1294013,
1295005,
1316380,
1317522,
1317523,
1317524,
1317525,
1317526,
1317527,
1317529,
1317530,
1317531,
1317532,
1317533,
1317534,
1317535,
1317536,
1317537,
1317538,
1317539,
1317571,
1317573,
1317575,
1317576,
1317577,
},
["Ethereal Candy"] = {
306426,
},
["Ani-Matter Newname"] = {
306437,
},
["Guiding the Lost"] = {
306439,
306460,
306461,
306462,
},
["Meet with Sylvanas Credit [DNT]"] = {
306444,
},
["Hive Toss"] = {
306445,
},
["Umbral Mantle"] = {
306447,
306448,
},
["Sugar Rush [OLD]"] = {
306449,
},
["Bastion Covenant Member"] = {
306451,
},
["BEEEEEES!"] = {
306459,
306463,
306467,
309571,
},
["Ookerdooker Elixir"] = {
306464,
306468,
306472,
},
["Bearer of the Blessed Mallet"] = {
306469,
},
["Vantus Rune: Wrathion, the Black Emperor"] = {
306475,
306498,
},
["Vantus Rune: The Prophet Skitra"] = {
306476,
306504,
},
["Vantus Rune: Dark Inquisitor Xanesh"] = {
306477,
306503,
},
["Vantus Rune: The Hivemind"] = {
306478,
306502,
},
["Vantus Rune: Vexiona"] = {
306479,
306499,
},
["Vantus Rune: Maut"] = {
306480,
306505,
},
["Vantus Rune: Ny'alotha, the Waking City"] = {
306481,
306482,
306483,
306506,
},
["Vantus Rune: Shad'har the Insatiable"] = {
306484,
306501,
},
["Vantus Rune: Drest'agath"] = {
306485,
306500,
},
["Ritual Obelisk Area Denial"] = {
306493,
},
["Summon Ritual Obelisk"] = {
306495,
},
["Open Void Portal Cosmetics"] = {
306510,
},
["Sticky Smack"] = {
306511,
306512,
306514,
},
["Forlorn Howl"] = {
306523,
},
["Burning Soles"] = {
306524,
},
["Delicious Beverage"] = {
306525,
},
["Call of the Alpha"] = {
306527,
},
["Free Mobi"] = {
306528,
},
["Madness: Haunting Shadows"] = {
306531,
},
["Haunting Shadows"] = {
306532,
306545,
310173,
1279355,
},
["Spectral Dash"] = {
306533,
306536,
306538,
},
["Shadowy Bolt"] = {
306534,
306537,
},
["Sticky Feet"] = {
306539,
},
["Ping Mobi"] = {
306540,
306549,
306554,
},
["Doug Test - Enter Jailers Tower At Level X"] = {
306543,
},
["[DNT] Web Spinning"] = {
306547,
},
["Frothing Frenzy"] = {
306548,
},
["[DNT] Spider Tracker"] = {
306557,
},
["Speak with Lenara Credit [DNT]"] = {
306560,
},
["Kyrian Blessing"] = {
306563,
306565,
},
["Purging"] = {
306566,
},
["Maldraxxian Repayment"] = {
306571,
306572,
},
["Gift of Ardenweald"] = {
306573,
306574,
},
["Venthyr's Gratitude"] = {
306575,
306577,
},
["Cancel Summon Yak"] = {
306580,
},
["Void Portal Beam"] = {
306582,
},
["Leaden Foot"] = {
306583,
},
["Sword Off My Back"] = {
306590,
},
["Blooded Satchel"] = {
306591,
},
["Satchel of Nature's Bounty"] = {
306592,
},
["Venthyr's Coin Purse"] = {
306593,
},
["Offer of Souls"] = {
306594,
342027,
},
["Soul Wipe"] = {
306595,
309696,
},
["Attuned"] = {
306596,
362426,
372195,
459158,
459924,
},
["Unstable Void"] = {
306597,
306603,
306605,
306626,
306628,
306634,
306641,
316012,
316084,
316085,
316248,
1215163,
},
["[DNT] Remove Attunement"] = {
306598,
},
["Boots of Bellaton"] = {
306604,
},
["Carrying Miscible Ooze"] = {
306606,
},
["Disemboweler's Hook"] = {
306609,
306610,
306611,
},
["Roots of the Dreamtree"] = {
306615,
306623,
},
["Ring of Chaos"] = {
306617,
306618,
306646,
},
["[DNT] Dark Sermon Cover"] = {
306619,
},
["[DNT] Dark Sermon 01"] = {
306620,
},
["[DNT] Dark Sermon 02"] = {
306621,
},
["[DNT] Dark Sermon 03"] = {
306622,
},
["[DNT] Talk to Aspirants: Neutral Response"] = {
306624,
},
["Cilice of Denathrius"] = {
306625,
},
["Carrying Mephitic Goo"] = {
306630,
},
["Shield of Serenity"] = {
306633,
},
["Pile Rage"] = {
306635,
},
["Carrying Viscous Oil"] = {
306636,
},
["Unstable Void Burst"] = {
306637,
},
["Mixing Pool"] = {
306640,
306664,
306665,
306666,
306728,
306737,
306741,
306742,
306744,
306781,
306782,
306783,
},
["Furious Dive"] = {
306642,
306644,
},
["Void Pool"] = {
306643,
1235206,
},
["Throw Mephitic Goo"] = {
306648,
},
["Crouching Panther"] = {
306652,
306672,
},
["Throw Miscible Goo"] = {
306657,
},
["Throw Viscous Oil"] = {
306659,
},
["Soul Emanation"] = {
306660,
306662,
306670,
319811,
319812,
319813,
324109,
348131,
358189,
358190,
358191,
358192,
},
["Void Orb Interact"] = {
306663,
},
["Mirror You - Future"] = {
306675,
},
["Mirror You - Past"] = {
306676,
},
["Mirror You"] = {
306677,
306699,
},
["Shadow Boxing"] = {
306680,
},
["[DNT] Positive Ping"] = {
306681,
387749,
},
["[DNT] Neutral Ping"] = {
306683,
},
["Fallen Servants: Vez'okk the Lightless"] = {
306685,
},
["Mirror You - Image"] = {
306686,
306698,
307565,
},
["[UNUSED]Crush!"] = {
306689,
},
["Charged Up!"] = {
306690,
401444,
},
["Living Miasma"] = {
306692,
},
["Purity's Vale"] = {
306701,
307065,
307066,
307081,
307609,
307740,
},
["Miscible Ooze"] = {
306713,
},
["Mephitic Goo"] = {
306719,
},
["[DNT] Digging Assignment"] = {
306720,
},
["[DNT] Guard Assignment"] = {
306721,
},
["Viscous Oil"] = {
306722,
},
["[DNT] Armory Assignment"] = {
306723,
},
["[DNT] Medic Assignment"] = {
306724,
},
["Healed Ebonhorn"] = {
306725,
},
["Cancel Healed Ebonhorn"] = {
306727,
},
["Vita Empowered"] = {
306732,
},
["Terminal Strike"] = {
306734,
315206,
},
["Burning Cataclysm"] = {
306735,
306751,
306948,
306949,
306956,
320817,
},
["Slurry Breath"] = {
306736,
},
["[DNT] Smash Door"] = {
306743,
},
["Ride the Spider"] = {
306745,
},
["Decimated"] = {
306746,
309860,
365423,
},
["Exit the Spider"] = {
306747,
313121,
},
["Edge glow"] = {
306753,
306754,
306755,
306757,
306759,
306760,
306761,
343487,
1264173,
},
["Create Mallet"] = {
306762,
},
["Forge Breath"] = {
306770,
},
["Soul Scythe"] = {
306771,
327967,
333722,
343593,
343597,
343599,
343601,
343603,
},
["Massive Scythe"] = {
306772,
},
["Rotting Corruption"] = {
306776,
323171,
339262,
383599,
383602,
383603,
383766,
383768,
},
["From Flame"] = {
306778,
},
["Temporary Teleport: Cathedral Interior [DNT]"] = {
306784,
},
["Combat Aura"] = {
306787,
306839,
},
["Temporary Teleport: Accuser's Chamber [DNT]"] = {
306790,
},
["Unexpected Results"] = {
306791,
},
["Temporary Teleport: Cathedral Exterior [DNT]"] = {
306792,
},
["Combat Begin"] = {
306793,
},
["Incite Corruption"] = {
306796,
306855,
308090,
},
["Vile Consumption"] = {
306802,
},
["Z.A.P.S."] = {
306808,
},
["[DNT] Anima Collector Defender Aura"] = {
306809,
},
["Skeleton Cauldron"] = {
306810,
},
["Carry Vial"] = {
306812,
},
["Jared's Script Test Spell"] = {
306815,
},
["[UNUSED]Zapper Disintegration"] = {
306816,
},
["Nullifying Strike"] = {
306819,
},
["Accuser Conversation"] = {
306826,
},
["Elysian Decree"] = {
306830,
307046,
312941,
327839,
339893,
339894,
394985,
440341,
},
["Swarm Toss"] = {
306831,
306838,
},
["Cancel: Accuser Conversation"] = {
306832,
},
["Combat Event Begin"] = {
306835,
},
["Reckless Aggression"] = {
306844,
},
["[DNT] Pacify - Silence"] = {
306846,
},
["Concentrated Flame Cooldown (DNT)"] = {
306848,
},
["Call Crackling Stalker"] = {
306865,
},
["Call Void Hunter"] = {
306866,
},
["Credit [DNT]"] = {
306868,
306869,
306871,
374759,
404502,
404969,
429905,
452774,
452782,
452784,
452938,
456892,
468293,
470326,
472388,
473271,
473273,
473275,
1215766,
1216054,
1220841,
1231817,
1252034,
1252035,
1252036,
1252037,
1252038,
1252039,
1252040,
1252041,
1252042,
1252043,
1252044,
1259068,
1296042,
1296071,
1296083,
1296084,
},
["Capacitant Strike"] = {
306870,
},
["Electrostatic Burst"] = {
306875,
308864,
},
["Gift of the Void"] = {
306878,
306981,
306983,
306996,
307715,
307723,
310833,
1272847,
},
["Slug Jump"] = {
306879,
},
["Maintain Summoning Ritual"] = {
306880,
},
["Anima Collector"] = {
306882,
324034,
327012,
332864,
336816,
},
["[DNT] Anima Collector"] = {
306885,
},
["Orgrimmar Army Client Scene Aura"] = {
306887,
},
["Madness: Don't Look"] = {
306888,
306889,
},
["Don't Look"] = {
306890,
},
["Blinded"] = {
306891,
},
["Drain Anima"] = {
306892,
310984,
319572,
319573,
319574,
319728,
327658,
335856,
335859,
340701,
353988,
354230,
},
["[DNT][UNUSED] Area Trigger"] = {
306897,
},
["An Abyssal Opportunity - Quest Aura (DNT)"] = {
306906,
},
["[DNT] Condition Aura"] = {
306918,
324696,
324697,
},
["Deadsoul Shadows"] = {
306919,
},
["[DNT] 8.2 Hotfix Fixing pacing mission tracking quest not being flagged in 8.1.5 Bug WOW8-107336"] = {
306925,
},
["Umbral Breath"] = {
306928,
312528,
455838,
},
["Bubbling Breath"] = {
306929,
312529,
},
["Entropic Breath"] = {
306930,
312530,
},
["Noxious Mantle"] = {
306931,
306932,
},
["Entropic Mantle"] = {
306933,
306934,
},
["Override Energy Bar Color (Umbral)"] = {
306943,
},
["Override Energy Bar Color (Bubbling)"] = {
306944,
},
["Override Energy Bar Color (Entropic)"] = {
306945,
},
["Debilitating Spit"] = {
306946,
306952,
306953,
307350,
307351,
307358,
307408,
},
["Phase B End"] = {
306947,
},
["Madness: Dark Delusions"] = {
306954,
306955,
306960,
319653,
},
["Recently Corrupted"] = {
306968,
},
["Gift of the Void (Player Vehicle Record)"] = {
306970,
},
["Madness Bomb"] = {
306971,
306973,
306978,
316197,
417691,
417706,
},
["Gift of the Void (Maintain Player Vehicle Records)"] = {
306980,
},
["Insanity Bomb"] = {
306984,
306985,
306986,
307564,
316224,
},
["Adaptive Membrane"] = {
306988,
306990,
307052,
316847,
316848,
},
["Smoke and Mirrors"] = {
306995,
307051,
},
["Energy Recharge Phase B"] = {
306998,
},
["Discerning Gaze"] = {
307001,
352172,
},
["Infiltrate"] = {
307002,
457883,
461166,
},
["Maintain Worship"] = {
307004,
},
["Arena Inbounds Marker"] = {
307005,
},
["Breed Madness"] = {
307008,
307010,
307011,
307012,
},
["Death Warg Statue"] = {
307009,
},
["Burning Madness"] = {
307013,
307056,
307085,
307086,
309733,
},
["Pyroclastic Flow"] = {
307017,
},
["[DNT] Player Count Aura"] = {
307021,
307022,
307025,
370147,
370149,
370154,
410803,
410804,
410805,
414228,
414230,
414234,
415517,
415518,
415519,
415543,
415544,
415545,
},
["Empower Ashjra'kamas"] = {
307026,
},
["[DNT] Controller Periodic"] = {
307027,
410891,
415531,
415535,
432302,
},
["Dark Gateway"] = {
307029,
307043,
307057,
},
["Lava Pools"] = {
307031,
307053,
},
["Canyon Army Client Scene Aura"] = {
307032,
},
["Summon Fanatical Cultist"] = {
307034,
},
["Canyon Army Client Scene Aura Cancel"] = {
307036,
},
["Summon Sinister Cultist"] = {
307038,
},
["Summon Spellbound Cultist"] = {
307039,
},
["Summon Iron-Willed Cultist"] = {
307040,
},
["Adaptive Antigen"] = {
307042,
},
["Nightmare Antibody"] = {
307044,
},
["GGO - Test Beam Channel"] = {
307054,
},
["Regenerative Mass"] = {
307058,
},
["Mycelial Growth"] = {
307059,
307060,
307061,
307062,
417725,
417731,
},
["Cyst Genesis"] = {
307063,
307064,
307826,
313118,
313119,
},
["GGO - Test - Spatial Rift"] = {
307067,
},
["GGO - Test - Spatial Rift - Cast"] = {
307068,
},
["Summon Stonestalker"] = {
307069,
},
["Synthesis"] = {
307071,
307079,
307080,
311018,
317423,
},
["GGO - Test - Void Blink"] = {
307072,
},
["Power of the Chosen"] = {
307075,
307116,
307141,
316009,
316745,
},
["Bobber"] = {
307078,
},
["Dread Slasher"] = {
307082,
307084,
},
["Eternal Cauldron"] = {
307087,
307150,
307151,
307153,
307154,
307157,
},
["9.0 Professions - REUSE"] = {
307088,
307090,
307091,
},
["Occipital Blast"] = {
307089,
307092,
315878,
315891,
},
["Potion of Spectral Agility"] = {
307093,
307159,
},
["Potion of Hardened Shadows"] = {
307094,
307160,
},
["Potion of Spiritual Clarity"] = {
307095,
307161,
},
["Potion of Spectral Intellect"] = {
307096,
307162,
},
["Potion of Spectral Stamina"] = {
307097,
307163,
},
["Potion of Spectral Strength"] = {
307098,
307164,
},
["Waking Stonestalker"] = {
307099,
307226,
},
["Spiritual Anti-Venom"] = {
307100,
307165,
},
["Spectral Flask of Power"] = {
307101,
307185,
},
["Spectral Flask of Stamina"] = {
307103,
},
["Alchemist's Pouch"] = {
307105,
},
["9.0 Alchemy - Modified Crafting Reagent 02"] = {
307106,
},
["9.0 Alchemy - Modified Crafting Reagent 03"] = {
307107,
},
["9.0 Alchemy - Modified Crafting Reagent 04"] = {
307108,
},
["Controlled Stonestalker"] = {
307113,
},
["Shadowcore Oil"] = {
307118,
320798,
321382,
},
["Embalmer's Oil"] = {
307119,
321389,
321393,
321442,
321444,
},
["Ground Death Blossom"] = {
307120,
},
["Ground Vigil's Torch"] = {
307121,
},
["Ground Widowbloom"] = {
307122,
},
["Ground Marrowroot"] = {
307123,
},
["Ground Rising Glory"] = {
307124,
},
["Ground Nightshade"] = {
307125,
},
["Growth-Covered Tentacle"] = {
307130,
307131,
307178,
307228,
307259,
313130,
313131,
313418,
313419,
313564,
313618,
313619,
317344,
317348,
317356,
317484,
},
["Learning N'Zoth's Secrets"] = {
307132,
315104,
},
["N'Zoth's Blacksmithing Secrets"] = {
307133,
},
["N'Zoth's Engineering Secrets"] = {
307134,
},
["N'Zoth's Alchemy Secrets"] = {
307135,
},
["N'Zoth's Jewelcrafting Secrets"] = {
307136,
},
["N'Zoth's Leatherworking Secrets"] = {
307137,
},
["N'Zoth's Tailoring Secrets"] = {
307138,
},
["General Draven Trigger 001"] = {
307139,
},
["Shadowghast Ingot"] = {
307142,
307611,
},
["Shadestone"] = {
307143,
},
["Stones to Ore"] = {
307144,
},
["9.0 Transmute: 04"] = {
307145,
},
["9.0 Transmute: 05"] = {
307146,
},
["9.0 Transmute: 06"] = {
307147,
},
["9.0 Transmute: 07"] = {
307148,
},
["9.0 Transmute: 08"] = {
307149,
},
["Eternal Flask"] = {
307166,
},
["Mental Cage"] = {
307169,
},
["Void Focus"] = {
307172,
307175,
307176,
307219,
307220,
307221,
},
["Dapper Hat"] = {
307179,
},
["Terrifying Tendril"] = {
307180,
},
["Lovely Flower"] = {
307181,
},
["[DNT] Automaton Caravan"] = {
307182,
},
["Jailer's Tower: Port to Level 5"] = {
307184,
},
["Spectral Stamina Flask"] = {
307187,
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
["Potion of Shadow Sight"] = {
307196,
},
["Spiritual Alchemy Stone"] = {
307200,
},
["Ka'zir's Hivemind Control"] = {
307201,
315889,
},
["Hivemind Failure Trigger"] = {
307204,
},
["Twilight Decimator"] = {
307206,
307212,
307218,
307250,
310225,
310237,
310238,
315762,
},
["Cancel Spread Bosses Failed"] = {
307210,
},
["Tek'ris's Hivemind Control"] = {
307213,
315884,
},
["Stack Bosses Failure Prevention Dummy"] = {
307215,
},
["Psionic Resonance"] = {
307217,
},
["General Draven Trigger 002"] = {
307229,
},
["General Draven Trigger 003"] = {
307230,
},
["Echoing Void"] = {
307232,
307236,
317014,
317020,
317022,
317029,
318280,
318485,
318486,
1225878,
1225879,
1225880,
1225883,
1225886,
1225887,
1225889,
},
["Void Echo"] = {
307233,
1239409,
1242996,
1243024,
1243026,
1245975,
},
["Deathly Shadow's Visage"] = {
307238,
316559,
},
["Farewell Complete"] = {
307239,
},
["Slurry Outburst"] = {
307240,
311849,
},
["Nazjatar Deserter"] = {
307241,
307243,
},
["Nazjatar Deserter - Shard Tracker"] = {
307242,
},
["World State Tracker"] = {
307244,
309017,
},
["Aether Keg"] = {
307252,
},
["Sanity Drain"] = {
307255,
},
["Explorer's Jungle Hopper"] = {
307256,
449833,
},
["Madness: Bloodthirsty"] = {
307257,
311344,
},
["Afraid of the Dark"] = {
307261,
430823,
1266682,
},
["Explorer's Dunetrekker"] = {
307263,
},
["Rikki"] = {
307264,
},
["Horrific Hemorrhage"] = {
307270,
307290,
307293,
307299,
307306,
316866,
},
["Chained Tortured Soul"] = {
307272,
},
["Twitching Eye"] = {
307273,
},
["Eye Stalk"] = {
307276,
307301,
},
["[DNT] Encroaching Shadows (Recently Targeted)"] = {
307280,
},
["Controlling Mine-Bot 5000"] = {
307286,
},
["Reverse Cast Dummy Spell (Current Target)"] = {
307288,
},
["Establishing Connection"] = {
307294,
},
["Stonehead Pickup + Throw Outside (Reverse Cast)"] = {
307295,
},
["Stonehead Pickup + Throw Outside"] = {
307296,
},
["Calia Visible"] = {
307298,
},
["Pulling Eyeball Complete"] = {
307300,
},
["Ranger Event"] = {
307302,
},
["Capacitant Bolt"] = {
307303,
310121,
},
["Permanent Feign Death [DNT]"] = {
307309,
},
["Traversing the Network"] = {
307310,
308356,
343935,
343936,
343938,
343939,
343940,
343941,
343945,
343946,
},
["Stonehead Pickup (Reverse Cast)"] = {
307321,
},
["Stonehead Pickup + Throw Inside (Reverse Cast)"] = {
307322,
307341,
},
["Stonehead Pickup + Throw Inside"] = {
307323,
307346,
},
["Stonehead Pickup + Hold (Reverse Cast)"] = {
307324,
},
["Stonehead Pickup + Hold"] = {
307325,
},
["Powered by Anima"] = {
307326,
},
["Expel Anima"] = {
307327,
307329,
308003,
324248,
324249,
},
["[DNT] Shadowy Dome State"] = {
307336,
},
["Soulbind: Nadjia the Mistblade"] = {
307337,
345653,
},
["Interconnectedness"] = {
307340,
312810,
},
["[DNT] Mending Amber"] = {
307342,
},
["Shadowy Residue"] = {
307343,
},
["Release Me (Outside)"] = {
307347,
307348,
343293,
},
["Conversation: Foreman's Rebuttal"] = {
307353,
307360,
},
["Maddening Tone"] = {
307354,
},
["[DNT] Credit - Mending Amber"] = {
307355,
},
["Cancel Conversation: Welcome"] = {
307362,
},
["Nadjia the Mistblade is Near"] = {
307363,
},
["Summon Nadjia the Mistblade"] = {
307364,
360338,
},
["Ping Messengers"] = {
307366,
},
["Lesser Aqir Dummy"] = {
307369,
},
["Enlarging Totem"] = {
307378,
},
["Cosmetic - ChannelCastOmni Breakable (Anima Orb)"] = {
307379,
},
["Bug Duo Absorb"] = {
307380,
},
["Potion of Empowered Exorcisms"] = {
307381,
307494,
},
["Potion of Phantom Fire"] = {
307382,
307495,
},
["Potion of Divine Awakening"] = {
307383,
307496,
},
["Potion of Deathly Fixation"] = {
307384,
307497,
},
["[DNT] Hive Tracker"] = {
307385,
},
["Forging Letter of Condemnation"] = {
307386,
},
["[DNT] Spawn Queen"] = {
307387,
},
["Enlarged"] = {
307391,
314785,
},
["Enlarging"] = {
307392,
},
["Release Me (Inside)"] = {
307394,
},
["Spiteful Assault"] = {
307396,
310298,
310311,
310315,
311267,
311268,
311269,
},
["9.0 Hearthstone Test"] = {
307397,
},
["Losing Signal!"] = {
307398,
},
["Shadow Wounds"] = {
307399,
310455,
314905,
314906,
315882,
},
["[DNT] TEMP: Elevator Skip - UP"] = {
307404,
},
["[DNT] TEMP: Elevator Skip - DOWN"] = {
307406,
},
["Emotion Expulsion"] = {
307407,
307409,
},
["[DNT] Small Emotion Spawn"] = {
307412,
},
["[DNT] Big Emotion Spawn"] = {
307413,
},
["LUIS TEST - Enchant"] = {
307414,
},
["Enchant Visual - Test - LIA"] = {
307418,
},
["Flight With Draka"] = {
307422,
332742,
},
["Potion of Temporary Lucidity"] = {
307423,
},
["Assemble Tonal Mallet"] = {
307426,
},
["[DNT] Kill Credit: Bell 01"] = {
307428,
},
["[DNT] Kill Credit: Bell 02"] = {
307429,
},
["[DNT] Kill Credit: Bell 03"] = {
307430,
},
["Fleshbeast Spawn In"] = {
307431,
},
["Summon Meerah"] = {
307437,
},
["Meerah is Near"] = {
307439,
},
["Radiant Spark"] = {
307443,
307747,
312950,
314450,
376103,
376105,
440336,
},
["Illusionary Projection"] = {
307445,
307725,
307861,
313349,
},
["Response"] = {
307446,
307447,
307448,
307498,
307499,
307500,
307503,
307504,
307505,
},
["Attach to Player [DNT]"] = {
307449,
364880,
365564,
365566,
},
["Ability Callout Incineration 01"] = {
307450,
},
["Ability Callout Incineration 02"] = {
307451,
},
["The Void Unleashed"] = {
307453,
307491,
307492,
},
["Radiant Spark Vulnerability"] = {
307454,
376104,
},
["Ability Callout Burning Cataclysm 01"] = {
307455,
},
["Ability Callout  Burning Cataclysm 02"] = {
307456,
},
["Ability Callout Phase B End"] = {
307457,
},
["Ability Callout Phase B Start"] = {
307458,
},
["Carriage Ride Conversation"] = {
307459,
},
["Kills Player 01"] = {
307460,
},
["Consume Mark"] = {
307461,
},
["Kills Player 02"] = {
307462,
},
["Kills Player"] = {
307463,
329868,
329869,
329870,
331419,
331420,
331421,
333414,
333415,
333416,
},
["Kill Credit: Mark of the Amalgamated"] = {
307466,
},
["[DNT] Dark Beer Bubbles"] = {
307468,
},
["Crush & Dissolve Cover"] = {
307469,
},
["Dredging"] = {
307474,
307934,
324206,
324216,
329902,
337703,
337872,
337906,
337908,
},
["Achievements Gossip"] = {
307475,
},
["Hold Dredger Vehicle"] = {
307477,
},
["Holding Dredger"] = {
307479,
307926,
},
["Throw Dredger"] = {
307480,
},
["Throw Button"] = {
307481,
},
["[DNT] Decal + Spawn"] = {
307484,
},
["Clear Chime"] = {
307486,
},
["Living Chow Aura"] = {
307487,
},
["Living Chow Periodic Speed Gain"] = {
307489,
},
["Theotar's Entourage"] = {
307508,
309026,
},
["Sanity Lost [DNT]"] = {
307509,
},
["Vulnerable to the Light"] = {
307511,
324682,
},
["Shrouded in Darkness"] = {
307512,
382507,
},
["Overwhelmed by the Light"] = {
307513,
},
["Leveraged Materials"] = {
307515,
},
["Sanitation Mastery"] = {
307517,
},
["Vision Hunter"] = {
307518,
312562,
312583,
312585,
472265,
472266,
472267,
},
["Clear Sight"] = {
307519,
312628,
312629,
472238,
472246,
472248,
},
["Vision Cartography"] = {
307520,
},
["Vision Reorganization"] = {
307525,
},
["Orb Operation Manual"] = {
307527,
470990,
},
["[DNT] Self Periodic Stun"] = {
307534,
319744,
},
["Anima Channel"] = {
307535,
},
["[DNT] Noodle Cart"] = {
307536,
},
["[DNT] Broken Cart"] = {
307538,
},
["Conversation Blocker: Dark Start [DNT]"] = {
307539,
344777,
376628,
},
["Conversation Blocker: Dark End [DNT]"] = {
307541,
},
["Conversation Blocker: Light Start [DNT]"] = {
307542,
},
["Conversation Blocker: Light End [DNT]"] = {
307543,
},
["Summon: Devourer Gorger"] = {
307548,
},
["Summon: Dredger Threats [Venthyr]"] = {
307549,
},
["Remove All Sanity Aura Stacks [DNT]"] = {
307550,
},
["Select Vision"] = {
307551,
},
["Status: 75% Sanity [DNT]"] = {
307554,
},
["Status: 50% Sanity [DNT]"] = {
307555,
},
["Status: 25% Sanity [DNT]"] = {
307556,
},
["Status: 0% Sanity [DNT]"] = {
307557,
},
["Flesh of N'Zoth"] = {
307558,
},
["Acidic Blood"] = {
307560,
307561,
313671,
313676,
},
["Presence of N'Zoth"] = {
307562,
307563,
},
["Attack Closest Enemies"] = {
307568,
},
["Open Locked Door"] = {
307570,
},
["Permanent Feign Death (SitGround Anim Kit)"] = {
307573,
},
["Summon: Muckpool Vandal"] = {
307578,
337460,
},
["Boss Absorb Gift"] = {
307579,
},
["Dismiss Pronk [DNT]"] = {
307580,
},
["[DNT] Generic - Kyrian Beam"] = {
307584,
},
["[DNT] Reverse Missile"] = {
307585,
342685,
356396,
1266046,
1266047,
},
["Devoured Abyss"] = {
307586,
307839,
309853,
310028,
310117,
315291,
},
["[DNT] Energize Taplist: Minus Mob"] = {
307590,
},
["Bounty of the Grove"] = {
307595,
},
["Overgrown Garden"] = {
307597,
},
["Sun-Drenched Grove"] = {
307598,
307602,
},
["Call Scarab Swarm"] = {
307599,
},
["[DNT] Ping Dredger"] = {
307600,
},
["Call Flyer Swarm Group 1"] = {
307601,
},
["Catch - Hold"] = {
307604,
378806,
},
["Darkening Canopy"] = {
307605,
307612,
},
["Catch - Wait"] = {
307606,
378802,
},
["Inside Carapace (P2-P3)"] = {
307607,
},
["Catch - Search"] = {
307614,
378817,
},
["Inside Carapace (P4)"] = {
307617,
},
["[DNT] Ping Dredgers Objective Complete"] = {
307624,
307924,
},
["Fanatical Ascension"] = {
307625,
307729,
310826,
},
["Summon Venthyr Escort"] = {
307626,
307627,
},
["Catch - Throwing"] = {
307628,
378822,
},
["Summon Fae Escort"] = {
307629,
307630,
},
["Summon Necrolord Escort"] = {
307633,
307634,
},
["Accelerated Evolution"] = {
307635,
307636,
307637,
308227,
},
["Heart of Darkness"] = {
307639,
307645,
316101,
317137,
},
["Quest - Self Stun (2 sec, Hidden)"] = {
307640,
},
["Catch - Impact"] = {
307643,
378823,
},
["Wisdom and Fury"] = {
307647,
307652,
},
["Elethium Setting"] = {
307648,
},
["9.0 Blacksmithing - Crafted Reagent 03"] = {
307649,
},
["9.0 Blacksmithing - Crafted Reagent 04"] = {
307650,
},
["Gillvanas"] = {
307654,
},
["Finduin"] = {
307655,
},
["Wisdom's Embrace"] = {
307660,
},
["Giving Tree"] = {
307661,
307662,
},
["Ceremonious Breastplate"] = {
307663,
},
["Ceremonious Sabatons"] = {
307664,
},
["Ceremonious Gauntlets"] = {
307665,
},
["Ceremonious Helm"] = {
307666,
},
["Ceremonious Greaves"] = {
307667,
},
["Ceremonious Pauldrons"] = {
307668,
},
["Ceremonious Waistguard"] = {
307669,
},
["Ceremonious Armguards"] = {
307670,
},
["Ceremonious Shield"] = {
307671,
},
["Ceremonious Axe"] = {
307672,
},
["Overwhelming Rage"] = {
307673,
374037,
382767,
},
["Ceremonious Mace"] = {
307674,
},
["Ceremonious Rapier"] = {
307675,
},
["Ceremonious Reaper"] = {
307676,
},
["Ceremonious Smasher"] = {
307677,
},
["Ceremonious Claymore"] = {
307678,
},
["Ceremonious Blade"] = {
307679,
},
["Ceremonious Shanker"] = {
307680,
},
["Ceremonious Spear"] = {
307681,
},
["Ceremonious Warglaive"] = {
307682,
},
["[DNT] Inactive"] = {
307693,
},
["Shadowghast Armguards"] = {
307705,
332006,
332041,
338976,
},
["Shadowghast Waistguard"] = {
307706,
332007,
332042,
338975,
},
["Shadowghast Pauldrons"] = {
307707,
332008,
332043,
338974,
},
["Shadowghast Greaves"] = {
307708,
332009,
332044,
338972,
},
["Shadowghast Helm"] = {
307709,
332010,
332045,
338971,
},
["Shadowghast Gauntlets"] = {
307710,
332011,
332046,
338970,
},
["Shadowghast Sabatons"] = {
307711,
332012,
332047,
338969,
},
["Shadowghast Breastplate"] = {
307712,
332013,
332048,
338968,
},
["Prophet's Illusion"] = {
307713,
307714,
307788,
},
["Porous Sharpening Stone"] = {
307717,
},
["Shaded Sharpening Stone"] = {
307718,
},
["Porous Weightstone"] = {
307719,
},
["Shaded Weightstone"] = {
307720,
},
["Laestrite Skeleton Key"] = {
307721,
346245,
},
["Raid Assistance"] = {
307726,
},
["Mushroomancer"] = {
307727,
343009,
},
["[DNT] Summon Amber-Mender"] = {
307728,
},
["Tide Barrier"] = {
307731,
307748,
},
["Start Conversation [DNT]"] = {
307734,
374187,
374240,
374279,
375003,
375290,
375780,
376407,
376689,
382943,
398579,
399991,
403004,
418797,
419394,
419439,
419550,
422406,
433479,
433480,
436083,
439080,
439140,
439145,
453353,
453851,
454217,
},
["Force Cast: Max Sanity Lost Auras [DNT]"] = {
307735,
},
["Max Sanity Lost Auras [DNT]"] = {
307736,
},
["Winds of Bastion"] = {
307738,
},
["[DNT] Summon Warrior"] = {
307739,
},
["Command the Grove"] = {
307741,
},
["Amber Mending"] = {
307742,
},
["Teleport Behind Target [DNT]"] = {
307745,
390557,
396357,
},
["Nadjia the Mistblade"] = {
307749,
307755,
},
["[DNT] Transition to Top Temple"] = {
307750,
307751,
307752,
307754,
},
["Network Maintenance"] = {
307753,
},
["Fixate on Tank"] = {
307756,
},
["Mushroom Root Beam"] = {
307757,
},
["Kill Credit: Black Obelisk"] = {
307758,
},
["[DNT] Force Cast: Ping Location"] = {
307762,
},
["Searing Purification"] = {
307763,
},
["Presenting Memories"] = {
307764,
},
["[DNT] Ping Cosmetic Spawns"] = {
307766,
},
["Crowd Spotlight"] = {
307767,
307782,
},
["Saffy Ping"] = {
307768,
},
["Bewildered"] = {
307769,
},
["Stage Spotlight"] = {
307770,
},
["Stygian Annihilation"] = {
307773,
308044,
347224,
},
["[DNT] Purity Area Trigger"] = {
307774,
},
["Play RTC: Fairy Theft"] = {
307777,
307778,
320758,
},
["[DNT] Ping All Cosmetic Spawns"] = {
307779,
},
["Sleep Now"] = {
307780,
307781,
},
["Salvageable Carcass"] = {
307787,
307789,
327021,
},
["Spirit Sap"] = {
307790,
},
["Name Override: Mad Duke's Parlor"] = {
307791,
},
["Achievements Intro"] = {
307792,
},
["Ping Defenders"] = {
307794,
},
["Check for Living Players"] = {
307796,
320187,
337075,
},
["Archon Fragment"] = {
307797,
307804,
307824,
307830,
308015,
},
["Display"] = {
307798,
334095,
334098,
334115,
334116,
334118,
334121,
334122,
334124,
334125,
334126,
334127,
334164,
334165,
},
["Spirit Drained"] = {
307800,
},
["Archon Fragment Drag Dust"] = {
307801,
},
["Immune Silence/Pacify/No Actions [DNT]"] = {
307813,
},
["Darkening Sphere"] = {
307814,
},
["Cancel Chamber Conversations"] = {
307815,
},
["Archon Fragment - Contribute"] = {
307816,
307825,
},
["Befuddled"] = {
307817,
},
["Maw Cosmetic Aura"] = {
307823,
},
["Archon Fragment - Leap"] = {
307827,
},
["Empowered Void Corruption"] = {
307828,
},
["Archon Fragment - Explosion"] = {
307829,
345647,
},
["Servant of N'Zoth"] = {
307832,
308996,
313172,
316577,
316587,
},
["No Dancing"] = {
307833,
},
["EotJ: Add Points (100)"] = {
307834,
},
["EotJ: Add Points (200)"] = {
307836,
},
["EotJ: Add Points (300)"] = {
307838,
},
["Outside Carapace (P1)"] = {
307857,
321631,
321632,
},
["Devour Spirit"] = {
307859,
387821,
387823,
388449,
},
["Ping Greeters"] = {
307862,
320736,
320738,
345185,
},
["Mindquake"] = {
307864,
},
["Spear of Bastion"] = {
307865,
307871,
307954,
307961,
307963,
312957,
324497,
324499,
324500,
440331,
},
["Temporary Aid"] = {
307886,
},
["Kill Credit: Spirit Drinker"] = {
307888,
},
["[DNT] Ping Pandaren"] = {
307891,
312436,
},
["Hearthstone - Ethereal - TEST"] = {
307896,
},
["Used Mallet"] = {
307898,
},
["Cosmetic Phase"] = {
307899,
326167,
},
["Summon Tubbins [DNT]"] = {
307901,
309011,
309034,
324584,
},
["Gubbins and Tubbins"] = {
307902,
309009,
309033,
},
["Kill Credit: Threat Objective"] = {
307903,
},
["Oppressive Chains"] = {
307909,
},
["Mine-Bot 5000 Self Destruct 02 - Explosion Visual [DNT]"] = {
307910,
},
["Alarm Horn"] = {
307912,
},
["Throw Frond [DNT]"] = {
307913,
344771,
404508,
},
["Dark Bonds"] = {
307914,
},
["Kill Credit: Arrived at Dying Tree"] = {
307915,
},
["Play RTC: Dying Tree Arrival"] = {
307916,
307917,
},
["Carrying Forcefully Fragrant Fronds"] = {
307920,
},
["Cancel Hivemind Area Triggers"] = {
307925,
},
["Visectus - Scan for Enemies"] = {
307928,
},
["Archon Fragment - Spawn Enemies"] = {
307929,
},
["Ensorcelled Everwyrm"] = {
307932,
},
["Static Dredger"] = {
307933,
},
["Kill Credit: Fronds"] = {
307935,
},
["Shred Psyche"] = {
307937,
307950,
307952,
307955,
308063,
308065,
308066,
309680,
313276,
418238,
418240,
418241,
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
["Umbral Eruption"] = {
307943,
307944,
307945,
308157,
446404,
1215842,
1269668,
1269677,
1269679,
1272130,
},
["Periodic Send Event"] = {
307946,
},
["Carrying Grave Gravel"] = {
307947,
},
["Throw Gravel [DNT]"] = {
307948,
344772,
},
["Carrying Wolf"] = {
307949,
},
["Tarn of Delusion"] = {
307957,
},
["Summon Fleshsewn Shackler"] = {
307960,
},
["Reconnected"] = {
307965,
324869,
},
["Nullification Blast"] = {
307966,
307968,
},
["[DNT] Credit - Object Broken"] = {
307973,
},
["Throw Shroom [DNT]"] = {
307975,
344774,
},
["Carrying Spicy Scorchshroom"] = {
307976,
},
["Summon Steel Sutured Horror"] = {
307979,
},
["Throw Root [DNT]"] = {
307980,
344773,
},
["Carrying Luminous Lightroot"] = {
307981,
},
["Throw Thorn [DNT]"] = {
307982,
344775,
},
["Carrying Tricky Thicket"] = {
307983,
},
["Departure"] = {
308001,
333678,
346532,
364788,
386403,
},
["Restore Anima"] = {
308004,
308019,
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
["Anima Anomaly"] = {
308016,
308041,
},
["[DNT] Encased"] = {
308017,
},
["Ruptured Carapace"] = {
308018,
308028,
},
["Captured Documents"] = {
308022,
},
["Resonance Locator"] = {
308023,
},
["Clear Aura"] = {
308024,
},
["Bubbling Overflow"] = {
308025,
308149,
314735,
314736,
315885,
315886,
315888,
},
["Fanning the Flames"] = {
308026,
308030,
},
["[DNT] Klaxxi Mind Meld"] = {
308031,
},
["[DNT] Klaxxi Mind Meld Sonic Missile"] = {
308032,
},
["[DNT] Klaxxi Mind Meld Periodic"] = {
308033,
},
["Archon Fragment - Glow Missile"] = {
308034,
},
["Essence of Vita"] = {
308035,
},
["Reform Bones"] = {
308037,
308057,
},
["Cosmetic - Beer Beam Channel (Dredger Formation)"] = {
308045,
},
["Summon Corl"] = {
308047,
308048,
},
["Carrying Teapot"] = {
308049,
},
["Soothe Corl"] = {
308050,
},
["Maldraxxus - Build an Abom - Tracking Progress Aura"] = {
308051,
},
["Bootus"] = {
308052,
308053,
308054,
},
["Aqir Infestation"] = {
308056,
308058,
},
["Call Master"] = {
308060,
},
["Spear of Bastion Visual"] = {
308062,
358785,
358789,
},
["Anima Wyrmling"] = {
308067,
},
["Master's Strike"] = {
308068,
308084,
},
["Summon Hanrax Hug'oth"] = {
308069,
308070,
},
["Scattering Spores"] = {
308071,
},
["Grave Swipe"] = {
308073,
},
["Squeakers, the Trickster"] = {
308078,
},
["Infusing Shadows"] = {
308080,
309785,
},
["Apply Disguise"] = {
308081,
},
["Beach Ball"] = {
308082,
308102,
},
["Cancel: Gubbins and Tubbins"] = {
308085,
},
["Cancel All Tea Auras"] = {
308086,
},
["Lucky Yun"] = {
308087,
},
["Black Obelisk"] = {
308091,
},
["Wave Event"] = {
308092,
},
["Crashing Inferno"] = {
308095,
308096,
308097,
308098,
},
["Wisdom Ball"] = {
308109,
},
["Bootus Drink!"] = {
308113,
},
["Drink Muck"] = {
308114,
308117,
},
["In Dredger Pool"] = {
308115,
},
["Kyrian Soul"] = {
308116,
},
["Skull On Head"] = {
308119,
},
["Punt Wisdom Ball"] = {
308120,
},
["Summon Savior - Ghost Wolf"] = {
308121,
308122,
},
["Dragging Pod"] = {
308125,
},
["Destroy Mushrooms"] = {
308126,
},
["Summon Savior - Faun"] = {
308127,
308128,
},
["Carrying Pod"] = {
308129,
309758,
309764,
309765,
316426,
327928,
352988,
353381,
},
["Add Reinforced Gristle"] = {
308133,
308344,
},
["Add Numbing steel Sutures"] = {
308134,
},
["Add Runescribed Bone"] = {
308135,
308347,
},
["Retrospectre Summon"] = {
308144,
308145,
},
["Light Binding"] = {
308165,
},
["Hivemind"] = {
308166,
313707,
},
["Entropic Buildup"] = {
308167,
308169,
308173,
308177,
},
["Mask Vendor Quest Complete"] = {
308180,
},
["Corrupted Blight"] = {
308181,
308265,
},
["Meditate Cosmetic"] = {
308191,
},
["Lost Pyrestone"] = {
308197,
},
["Shadiform Rags"] = {
308202,
},
["Celebration Firework"] = {
308211,
},
["WoW's 15th Anniversary"] = {
308212,
},
["Ender Visual"] = {
308213,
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
["Rescue Begins"] = {
308220,
},
["Reinforced Gristle - Visual"] = {
308223,
},
["Trigger Remove Reinforced Gristle"] = {
308224,
},
["Trigger Remove Numbingsteel Sutures"] = {
308225,
},
["Trigger Remove Runescribed Bone"] = {
308226,
},
["Numbingsteel Sutures - Visual"] = {
308230,
},
["Runescribed Bone - Visual"] = {
308231,
},
["Throw Reinforced Gristle"] = {
308232,
},
["Throw Numbingsteel Sutures"] = {
308233,
},
["Throw Runescribed Bone"] = {
308234,
},
["Viewing Memories..."] = {
308235,
},
["Cloak of the Covenant"] = {
308237,
308238,
},
["Witness the Past"] = {
308239,
308243,
320547,
345527,
},
["Empty Pod Wagon"] = {
308240,
},
["GOOOOOOOOOOOOAAAAAAAAAAAALLLLLLLLLLLLLLLLL"] = {
308241,
},
["Teleport: Elysian Hold"] = {
308242,
},
["Rebels on the Road - Quest Accept"] = {
308246,
313219,
},
["Stormpike Battle Ram"] = {
308250,
},
["Summon Tarragrue"] = {
308251,
308252,
},
["Self Correcting"] = {
308253,
},
["Maldraxxus - Event - Hanarx - Comment Aura"] = {
308257,
},
["Filled Pod Wagon"] = {
308261,
},
["Summon Messana"] = {
308263,
308264,
},
["Blight Eruption"] = {
308266,
308271,
308275,
308305,
},
["Destroy Pin"] = {
308267,
},
["Gather Shadows"] = {
308268,
308351,
1262901,
1263593,
},
["Cloak of Ve'nari"] = {
308270,
345014,
345015,
350923,
},
["Ancient Runeblade"] = {
308272,
308273,
},
["Ancient Runeknife"] = {
308274,
308276,
336552,
},
["Entangling Spores"] = {
308277,
325094,
},
["Darkened Sky"] = {
308278,
308286,
308287,
308288,
458416,
458417,
458418,
458419,
1234044,
1234047,
1234049,
1234050,
1234051,
1234052,
1236294,
1244354,
},
["Add Abomination Skin"] = {
308281,
308331,
},
["Life Pod"] = {
308282,
},
["Ancient Runestaff"] = {
308283,
308285,
},
["Cage"] = {
308290,
},
["Beach Ball Toss (Other, Slow)"] = {
308291,
},
["Conversation - Xem'altan's Discovery"] = {
308292,
},
["Trigger Collect Skin"] = {
308293,
},
["Abomination Skin - Visual"] = {
308294,
},
["[DNT] Wait 2 Seconds then Phase Shift"] = {
308297,
308298,
},
["[DNT] Knockback Trigger"] = {
308300,
334185,
334186,
},
["[DNT] Running a Muck Clean Up"] = {
308302,
},
["[DNT] Destroy Visual"] = {
308304,
},
["Summon Imps (Summon)"] = {
308309,
},
["Summon Demons"] = {
308310,
},
["Time Trial Practice"] = {
308312,
308393,
},
["Steel Reinforced Hide Chosen"] = {
308314,
},
["Fire Dissolve Out"] = {
308318,
},
["Add Abomination Head"] = {
308326,
308330,
},
["Dauntless Soul Chosen"] = {
308327,
},
["Trigger Collect Head"] = {
308328,
},
["Choose Reinforced Gristle"] = {
308332,
},
["Choose Numbing Steel Sutures"] = {
308333,
},
["Choose Runescribed Bone"] = {
308334,
},
["Ionized Breath"] = {
308335,
308336,
},
["Restoring - Cover Spell"] = {
308338,
},
["Beach Ball Catch"] = {
308343,
},
["Add Numbing Steel Sutures"] = {
308345,
},
["Essence Forge"] = {
308348,
308362,
308364,
308379,
308382,
308383,
308384,
},
["Aether Rod"] = {
308350,
308999,
},
["Charged Burst"] = {
308352,
313930,
},
["Event - Abom"] = {
308353,
},
["Growth Spurt"] = {
308358,
319366,
347526,
347527,
350692,
408303,
},
["Serve"] = {
308365,
308370,
},
["Agonizing Torment"] = {
308366,
},
["Aqir Drone Spawn Visuals"] = {
308367,
},
["Summon Rats"] = {
308368,
308371,
308376,
},
["Daisy"] = {
308369,
311796,
},
["Leave the Network"] = {
308372,
343937,
},
["Aberrant Regeneration"] = {
308373,
308456,
},
["Flight Conversation"] = {
308374,
},
["Void Infused Ichor"] = {
308377,
310670,
310964,
310968,
317989,
317990,
},
["Netherweb"] = {
308385,
308592,
},
["Break Shackles"] = {
308386,
308387,
},
["Burst of Anima"] = {
308388,
},
["Remove a Stack of Maldraxxus - Build an Abom - Tracking Progress"] = {
308389,
},
["Add Pull the stitches tight"] = {
308391,
308572,
},
["Stitching Pull Complete"] = {
308392,
},
["Pulling Stitches Beam"] = {
308394,
},
["Compiling Memory..."] = {
308396,
},
["Butterscotch Marinated Ribs"] = {
308397,
},
["LUIS TEST - Enchant - Base Visual"] = {
308398,
},
["Spinefin Souffle and Fries"] = {
308400,
},
["Entropic Leap"] = {
308401,
308406,
308408,
},
["Surprisingly Palatable Feast"] = {
308402,
308458,
},
["Feast of Gluttonous Hedonism"] = {
308403,
308462,
},
["Cinnamon Bonefish Stew"] = {
308404,
},
["Tenebrous Crown Roast Aspic"] = {
308405,
},
["Biscuits and Caviar"] = {
308410,
},
["Candied Amberjack Cakes"] = {
308411,
},
["Meaty Apple Dumplings"] = {
308412,
},
["Iridescent Ravioli with Apple Sauce"] = {
308413,
},
["Pickled Meat Smoothie"] = {
308414,
},
["Banana Beef Pudding"] = {
308415,
},
["Quiethounds"] = {
308416,
},
["Seraph Tenders"] = {
308417,
},
["Smothered Shank"] = {
308419,
},
["Fried Bonefish"] = {
308420,
},
["Sweet Silvergill Sausages"] = {
308425,
},
["Steak a la Mode"] = {
308426,
},
["Void-Tainted Blades"] = {
308432,
308438,
},
["Traverse To the Stalks"] = {
308436,
},
["Traverse to The Ring"] = {
308437,
},
["[DNT] Credit: Objective 15"] = {
308441,
},
["Teleport To Target Unit[DNT]"] = {
308447,
},
["Rift Strike"] = {
308448,
308449,
308481,
308484,
308497,
308508,
},
["Restoration Protocol"] = {
308451,
308453,
308485,
393430,
393561,
},
["Choose the arms"] = {
308461,
},
["Trigger Collect Arm"] = {
308464,
},
["Tempering"] = {
308468,
},
["Entropic Explosion"] = {
308470,
},
["Kiln Embers"] = {
308471,
308483,
},
["Scattering..."] = {
308472,
},
["Add Abomination Arms"] = {
308473,
308477,
},
["Invigorating Flames"] = {
308478,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead01)"] = {
308479,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead02)"] = {
308480,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead03)"] = {
308482,
},
["Resonating Arrow"] = {
308491,
308495,
308498,
312947,
314559,
},
["Sentry In Range [DNT]"] = {
308492,
},
["Unstable Shadows"] = {
308499,
308502,
308527,
422732,
},
["Empowered Blast"] = {
308500,
},
["Hidden Damage Absorb"] = {
308503,
},
["Chickened Out"] = {
308528,
},
["Kill Credit: Fragment Collected"] = {
308551,
319846,
319847,
},
["Scene (DNT)"] = {
308560,
374268,
374337,
374354,
374359,
375019,
377274,
377528,
385836,
392476,
392925,
457958,
467578,
468054,
473156,
},
["Shadowlands Skinning"] = {
308570,
},
["Trigger Remove Pull the Stitches Tight"] = {
308573,
},
["Cultist Sigil"] = {
308576,
308577,
308578,
},
["Kneeling (DNT)"] = {
308580,
308586,
308587,
308588,
308589,
},
["Visibility (DNT)"] = {
308581,
308583,
308584,
308585,
},
["Illusion: Stinging Sands"] = {
308594,
},
["Illusion: Stinging Sand"] = {
308595,
},
["[DNT] Generic - Void Beam Channel"] = {
308597,
415115,
},
["Slab (DNT)"] = {
308600,
},
["Jelly Beam"] = {
308601,
308602,
},
["The Anathema's Fate Kill Credit"] = {
308603,
},
["Bumbling"] = {
308604,
},
["Bee-utiful Trails"] = {
308609,
},
["Teleport to Necropolis"] = {
308619,
311805,
315789,
345893,
},
["Timewalking Vendor Controller"] = {
308620,
},
["Queue for Timewalking: Firelands"] = {
308623,
},
["Faded Away"] = {
308624,
},
["Magnetic Pulsor Field"] = {
308625,
},
["Staff Cosmetic"] = {
308626,
},
["Kill Credit: Executor of N'Zoth"] = {
308628,
},
["Abomination - DPS V1"] = {
308631,
310728,
},
["Abomination - Sniff V1"] = {
308634,
310723,
},
["Abomination - Ride V1"] = {
308635,
},
["Abomination - Tank V1"] = {
308636,
310733,
},
["Chained (DNT)"] = {
308642,
308644,
308647,
324228,
324229,
358155,
},
["Clockwork Rockets"] = {
308643,
402744,
},
["Pungent Belch"] = {
308646,
},
["Magnetic Pulsor Ray"] = {
308649,
},
["Drop Staff"] = {
308650,
},
["Volatile Slurry Visual"] = {
308652,
309724,
},
["Shield Craggle"] = {
308654,
},
["Pulling Sword"] = {
308655,
308663,
308666,
333095,
333236,
333237,
333246,
333247,
333248,
333249,
334462,
},
["Dismemberment"] = {
308661,
},
["Repair Toy"] = {
308664,
},
["Anima Infusion"] = {
308671,
309768,
310771,
311637,
313830,
315744,
317160,
317754,
318009,
318340,
318341,
319849,
319882,
320761,
320860,
328197,
330763,
330781,
331918,
332406,
332538,
333074,
334709,
341271,
343386,
343531,
344750,
346706,
},
["Shred of Insanity"] = {
308674,
308675,
308686,
308711,
308784,
308809,
},
["Magnetic Pulsor Strand"] = {
308678,
},
["Scales of Wrathion"] = {
308679,
308680,
308682,
308797,
},
["Summon Eye of Chaos"] = {
308681,
308704,
},
["Pulling Arm"] = {
308683,
308684,
334455,
334457,
},
["Ride Carriage"] = {
308685,
},
["Magnetocapacitor Head Unit"] = {
308691,
308693,
},
["[DNT] Kill Credit: Food or Drink"] = {
308692,
},
["Teleport Outside"] = {
308695,
311199,
},
["Chromatic Shift"] = {
308702,
},
["Illusion: Wraithchill"] = {
308706,
308725,
},
["Classic Intro"] = {
308710,
},
["BC Intro"] = {
308712,
},
["Wrath Intro"] = {
308713,
},
["Activate Soul Anchor"] = {
308714,
308740,
},
["Cata Intro"] = {
308715,
},
["Mists Intro"] = {
308718,
},
["Warlords Intro"] = {
308719,
},
["Legion Intro"] = {
308720,
},
["BfA Intro"] = {
308721,
},
["Ping Anathema - Death"] = {
308722,
},
["Ping Anathema - Relinquish"] = {
308723,
},
["Memory of the Wrathgate"] = {
308724,
},
["Memory of the Worgen"] = {
308727,
},
["Memory of the Goblins"] = {
308732,
},
["Memory of the Fall of the Lich King"] = {
308736,
},
["The Dragon Soul - Act 1"] = {
308737,
},
["The Dragon Soul - Act 2"] = {
308738,
},
["The Dragon Soul - Act 3"] = {
308739,
},
["The Dragon Soul - Act 4"] = {
308741,
},
["Eternal Traveler's Hearthstone"] = {
308742,
},
["Memory of the Siege of Orgrimmar"] = {
308743,
308744,
308745,
},
["Warlord Baron Visual"] = {
308746,
},
["Kala's Slobber Ball"] = {
308747,
},
["Memory of the Defeat of Archimonde"] = {
308749,
},
["Slobber Ball Visual"] = {
308750,
},
["[DNT] Extra Action Button"] = {
308753,
311241,
314752,
327026,
334696,
343905,
454627,
},
["Ritual Cleansing"] = {
308754,
},
["[DNT] Kill Credit: Bathe in Pool"] = {
308755,
},
["[DNT] Kill Credit: Record Your Arrival"] = {
308758,
},
["Consume Shred of Insanity"] = {
308761,
308781,
},
["Searching For Wind-Up Train Wrecker"] = {
308763,
},
["World Shaker"] = {
308768,
308812,
339353,
},
["Uber Lift"] = {
308769,
308789,
308791,
336397,
},
["Tank 'Em"] = {
308770,
308772,
308777,
},
["Arena Indicator"] = {
308775,
},
["Kill Credit: Ritual Focus"] = {
308778,
},
["Free Dredger"] = {
308782,
},
["Throw Slobber Ball"] = {
308783,
337218,
},
["Cancel Conversation [DNT]"] = {
308785,
312153,
384176,
417142,
440309,
442735,
442750,
1227971,
1276280,
},
["Transfer Acquired"] = {
308788,
308795,
},
["[DNT] Summon Kyrian Guardian"] = {
308792,
308793,
},
["Faction Controller"] = {
308794,
325164,
},
["Monstrous Effort"] = {
308798,
327000,
},
["Hide Crafting Focus"] = {
308800,
},
["[PH] Maldraxxus Covenant Power"] = {
308802,
},
["Mindless Strikes"] = {
308803,
315082,
326999,
330618,
},
["Obsidian Statue"] = {
308805,
},
["[DNT] Player Has Looted A Chest"] = {
308806,
},
["Abomination U.I."] = {
308808,
},
["Ny'alotha Allseer"] = {
308814,
},
["Summon Prince Renathal"] = {
308815,
309378,
},
["Maintain Summon: Prince Renathal"] = {
308816,
309379,
},
["Bee in a Bottle"] = {
308817,
308818,
},
["Thanthaldis - Shadowy Ghost Visual 01 (DNT)"] = {
308822,
},
["Thanthaldis - Shadowy Ghost Visual 02 (DNT)"] = {
308823,
},
["Thanthaldis - Shadowy Ghost Visual 03 (DNT)"] = {
308824,
},
["Thanthaldis  - Shadowy Ghost Visual 04 (DNT)"] = {
308825,
},
["Lift your Weapon"] = {
308826,
308829,
},
["Glimmer From the Past"] = {
308827,
308835,
},
["Temporary Truce"] = {
308828,
},
["Abomination - Visual - Prop - Safe Fall Pack"] = {
308830,
},
["Jorek Ironside - Shadowy Ghost Visual 01 (DNT)"] = {
308831,
},
["Jorek Ironside - Shadowy Ghost Visual 02 (DNT)"] = {
308832,
},
["Jorek Ironside - Shadowy Ghost Visual 03 (DNT)"] = {
308833,
},
["Jorek Ironside - Shadowy Ghost Visual 04 (DNT)"] = {
308834,
},
["Prototype Visual"] = {
308836,
},
["[DNT] Void Rain"] = {
308837,
},
["Abomination - Visual - Prop - Happiness Bird"] = {
308839,
},
["Hearth to Tranquillien"] = {
308841,
},
["In Mind Phase"] = {
308842,
},
["In Physical Phase"] = {
308843,
},
["Add Keystone Affix: Beguiling"] = {
308844,
},
["Vile Emission"] = {
308850,
308851,
},
["Abomination - Visual - Prop - Holiday Hat"] = {
308852,
},
["Battle Pet Periodic"] = {
308853,
312625,
346589,
1224593,
},
["Summon Quilen Guardian"] = {
308857,
},
["Anima"] = {
308858,
318062,
318070,
318085,
345126,
347718,
347719,
347748,
},
["[DNT] Player Has Participated"] = {
308860,
},
["Unstable Eruption"] = {
308862,
314386,
359689,
360730,
360734,
360737,
365631,
367108,
367109,
367151,
},
["Rising Winds Kick"] = {
308863,
},
["Twisted Summons"] = {
308865,
308866,
308867,
308868,
308869,
308878,
},
["Electrostatic Grenade"] = {
308870,
308871,
},
["Fleeting Essence"] = {
308876,
},
["Stone Bolt Volley"] = {
308877,
},
["Forming Construct"] = {
308879,
309651,
},
["Ready to Temper Weapon"] = {
308881,
},
["Generic - Spawn Alpha (90%)"] = {
308882,
},
["Void Touched State with Alpha"] = {
308883,
},
["Grasp of the Stonelord"] = {
308886,
},
["Anima-Covered"] = {
308889,
},
["Jagged Chop"] = {
308891,
},
["Create Lava Spikes"] = {
308894,
308905,
},
["Desolate Leather"] = {
308895,
},
["Callous Hide"] = {
308896,
},
["Heavy Callous Hide"] = {
308897,
},
["Heavy Desolate Leather"] = {
308899,
},
["Caught [DNT]"] = {
308901,
353243,
1251412,
1252153,
},
["[DNT]"] = {
308902,
311808,
462788,
463520,
463522,
464267,
464268,
464269,
464270,
464282,
464306,
464307,
465748,
467614,
468084,
472290,
472904,
472928,
472930,
1224591,
1227720,
1227722,
1234567,
1249747,
1249749,
1253794,
1259649,
1259650,
1259792,
1260494,
1261764,
1261821,
1261923,
1261943,
1261983,
1262016,
1262024,
1262723,
1262724,
1263068,
1263089,
1263090,
1263096,
1263612,
1264574,
1264888,
1266169,
1266179,
1266204,
1266303,
1267114,
1269196,
1269975,
1269987,
1270014,
1270069,
1270152,
1270202,
1270332,
1270334,
1270339,
1270493,
1270657,
1270961,
1271334,
1271445,
1271534,
1271535,
1276605,
1277652,
1280053,
1281069,
1281976,
1282229,
1282579,
1282878,
1284479,
1284481,
1285203,
1285436,
1285438,
1285439,
1285440,
1288370,
1289308,
1298308,
1298383,
1298435,
1298436,
1302244,
1302288,
1302557,
1303156,
1303976,
1304013,
1306451,
1306487,
1310159,
1314979,
1314984,
1315026,
1321372,
1321685,
1321693,
1321982,
1328397,
1328398,
1328421,
1328528,
},
["Create Lava Pillars"] = {
308906,
},
["Crackling Shard"] = {
308907,
},
["Summon Heirmir"] = {
308909,
308910,
352584,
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
["Devour Manifestation"] = {
308916,
309315,
309316,
},
["Lei of the Lifegiver"] = {
308917,
},
["Ball!"] = {
308919,
},
["Crashin' Thrashin' Juggernaught"] = {
308921,
},
["Crashin' Thrashin' Battleship"] = {
308922,
},
["Wild Holly"] = {
308923,
308929,
},
["Kill Credit: Escaped Dying Tree"] = {
308924,
309646,
},
["Play RTC: Dying Tree Exit"] = {
308925,
308926,
},
["Wild Reindeer"] = {
308930,
},
["Tentacle Spawn Cosmetic"] = {
308933,
},
["Ping Fairy"] = {
308934,
309464,
},
["Grasping Madness"] = {
308940,
308943,
308950,
},
["Throes of Agony"] = {
308941,
308947,
},
["[DNT] Well 1"] = {
308942,
},
["Bag of Snakes"] = {
308944,
308946,
},
["Poisonous Fang"] = {
308949,
},
["Errant Blast"] = {
308953,
308957,
315388,
315400,
315401,
318901,
},
["Falling Gore"] = {
308956,
},
["Handmade Parasol"] = {
308963,
340430,
},
["Kick Up Dust"] = {
308966,
330405,
},
["Continuous Beatings"] = {
308967,
308970,
1231046,
},
["Dusted"] = {
308969,
330406,
},
["Mental Projection Field"] = {
308973,
},
["Carrying Parasol"] = {
308974,
},
["Corrupting Growth"] = {
308976,
308980,
},
["[DNT] Absorb Well 1"] = {
308977,
},
["Mount Carrier"] = {
308981,
},
["Riding Carrier"] = {
308982,
},
["Bloody Eruption"] = {
308983,
},
["Cancel Riding Carrier"] = {
308988,
310156,
},
["Carrying Teapot [DNT]"] = {
308989,
},
["Access"] = {
308990,
},
["[DNT] Blood Shield"] = {
308991,
},
["Improve Morale"] = {
308998,
309000,
1231047,
1231048,
},
["[DNT] Well 2"] = {
309002,
},
["Anima Bomb"] = {
309005,
309066,
309294,
322514,
322515,
329027,
329037,
},
["Hidden Agent"] = {
309007,
},
["Fairy Magic (Cosmetic)"] = {
309012,
},
["Summon Hatchlings"] = {
309014,
309409,
},
["Catch Tastibug"] = {
309016,
},
["Full Steam"] = {
309018,
},
["Stoking"] = {
309019,
},
["Deck Cannon"] = {
309020,
},
["RP Ping"] = {
309022,
},
["Oblivion Wave"] = {
309023,
445457,
445537,
},
["Summon: Theotar [DNT]"] = {
309025,
},
["Kill Credit: Get to the Waning Grove"] = {
309027,
},
["Kill Credit: Followed Faun to Cave"] = {
309028,
},
["Blood Channel"] = {
309029,
309058,
},
["Entropic Missiles"] = {
309035,
309373,
448940,
1228136,
1228142,
1272158,
},
["Carrying a Hammer"] = {
309036,
},
["Shadowlands Leatherworking"] = {
309038,
309039,
},
["Summon Gubbins [DNT]"] = {
309040,
324768,
324772,
},
["Flying Bee"] = {
309041,
},
["Rippling Void"] = {
309043,
309044,
},
["Mindgate"] = {
309046,
312127,
316463,
316467,
},
["Lifegiver's Boon"] = {
309047,
},
["Cancel Guardian Aura"] = {
309048,
309542,
},
["Kill Credit: Small Treasure"] = {
309052,
312364,
312899,
319608,
},
["Kill Credit: Large Treasure"] = {
309053,
312363,
316381,
},
["Dire Slash"] = {
309061,
309062,
309063,
},
["Stellar Pylon"] = {
309065,
},
["Stellar Empowerment"] = {
309118,
},
["Drums of Deathly Ferocity"] = {
309173,
309658,
},
["Desolate Leather Treads"] = {
309174,
},
["Desolate Leather Vest"] = {
309175,
},
["Desolate Leather Gauntlets"] = {
309176,
},
["Desolate Leather Helm"] = {
309177,
},
["Desolate Leather Leggings"] = {
309178,
},
["Desolate Leather Pauldrons"] = {
309179,
},
["Desolate Leather Waistguard"] = {
309180,
},
["Desolate Leather Armguards"] = {
309181,
},
["Desolate Scale Treads"] = {
309182,
},
["Desolate Scale Vest"] = {
309183,
},
["Desolate Scale Gauntlets"] = {
309184,
},
["Desolate Scale Helm"] = {
309185,
},
["Desolate Scale Greaves"] = {
309186,
},
["Desolate Scale Pauldrons"] = {
309187,
},
["Desolate Scale Waistguard"] = {
309188,
},
["Desolate Scale Armguards"] = {
309189,
},
["Bone Bound Knuckles"] = {
309190,
},
["Desolate Leather Cestus"] = {
309191,
},
["Composite Bow"] = {
309192,
},
["Composite Crossbow"] = {
309193,
},
["Umbrahide Treads"] = {
309198,
332014,
332049,
338980,
},
["Umbrahide Vest"] = {
309199,
332015,
332050,
338979,
},
["Umbrahide Gauntlets"] = {
309200,
332016,
332051,
338981,
},
["Umbrahide Helm"] = {
309201,
332017,
332052,
338982,
},
["Umbrahide Leggings"] = {
309202,
332018,
332053,
338983,
},
["Umbrahide Pauldrons"] = {
309203,
332019,
332054,
338984,
},
["Umbrahide Waistguard"] = {
309204,
332020,
332055,
338985,
},
["Umbrahide Armguards"] = {
309205,
332021,
332056,
338986,
},
["Boneshatter Treads"] = {
309206,
332022,
332057,
338988,
},
["Boneshatter Vest"] = {
309207,
332023,
332058,
338987,
},
["Boneshatter Gauntlets"] = {
309208,
332024,
332059,
338989,
},
["Boneshatter Helm"] = {
309209,
332025,
332060,
338990,
},
["Boneshatter Greaves"] = {
309210,
332026,
332061,
338991,
},
["Boneshatter Pauldrons"] = {
309211,
332027,
332062,
338992,
},
["Boneshatter Waistguard"] = {
309212,
332028,
332063,
338993,
},
["Boneshatter Armguards"] = {
309213,
332029,
332064,
338994,
},
["Unseelie Leather"] = {
309214,
},
["Sinful Leather"] = {
309215,
},
["Necrotic Leather"] = {
309216,
},
["Purified Leather"] = {
309217,
},
["Loosened Belt"] = {
309222,
},
["Shadebound Treads"] = {
309230,
},
["Shadebound Vest"] = {
309231,
},
["Shadebound Gauntlets"] = {
309232,
},
["Shadebound Helm"] = {
309233,
},
["Shadebound Leggings"] = {
309234,
},
["Shadebound Pauldrons"] = {
309235,
},
["Shadebound Waistguard"] = {
309236,
},
["Shadebound Armguards"] = {
309237,
},
["Shadowscale Treads"] = {
309238,
},
["Shadowscale Vest"] = {
309239,
},
["Shadowscale Gauntlets"] = {
309240,
},
["Shadowscale Helm"] = {
309241,
},
["Shadowscale Leggings"] = {
309242,
},
["Shadowscale Pauldrons"] = {
309243,
},
["Shadowscale Waistguard"] = {
309244,
},
["Shadowscale Armguards"] = {
309245,
},
["Severed Consciousness"] = {
309296,
309297,
309299,
315149,
315163,
315222,
315224,
315263,
},
["Tidebloom Honey"] = {
309298,
},
["Solar Eruption"] = {
309305,
309308,
309310,
309311,
},
["Summon: Sybille [DNT]"] = {
309306,
},
["Restore Consciousness"] = {
309307,
},
["Cancel Mind Phase"] = {
309309,
},
["Carry Open Bottle Crate"] = {
309313,
328844,
341255,
341303,
356178,
},
["[DNT] Ping Chaise Left"] = {
309314,
},
["[DNT] Ping Chaise Right"] = {
309319,
},
["[DNT] Aura 1"] = {
309320,
},
["[DNT] Aura 2"] = {
309321,
},
["Relocation"] = {
309322,
317259,
351057,
463022,
463053,
},
["To the Tree"] = {
309323,
},
["Cancel To the Tree"] = {
309324,
309334,
},
["[DNT] Well Barrier"] = {
309325,
},
["Inhibit Well"] = {
309327,
},
["See Prince at Well 1 (JRC)"] = {
309330,
},
["Prince at Well 1 (JRC)"] = {
309331,
},
["[DNT] Test Aura"] = {
309332,
345719,
1298580,
},
["Previously (DNT)"] = {
309333,
310962,
},
["Shift Phase, Reset and Despawn [DNT]"] = {
309337,
},
["Trigger Event: Well 1 End"] = {
309339,
309340,
},
["Applying Clay"] = {
309343,
},
["Draka Visual"] = {
309351,
309518,
},
["[DNT] Holding Bucket"] = {
309358,
313233,
313465,
},
["Carrying Boar"] = {
309361,
},
["Ambush 1 [DNT]"] = {
309374,
},
["[DNT] Scroll of Remembrance"] = {
309375,
309380,
},
["See Prince at Well 2 (JRC)"] = {
309381,
},
["Vorpalia"] = {
309383,
},
["Into the Maw"] = {
309386,
},
["Guiding Orb Summon"] = {
309393,
},
["Forcecast Port to Location"] = {
309394,
309791,
312131,
312133,
324212,
324213,
334209,
360776,
},
["Port to Necropolis Scouting Loc"] = {
309395,
309792,
},
["Sun Bolt"] = {
309396,
},
["Comforting"] = {
309397,
315060,
1232538,
},
["Stellar Emission"] = {
309399,
1234569,
1234570,
},
["Frozen Storm"] = {
309400,
309451,
309572,
309573,
},
["Tirna Rowen Fighting Waves"] = {
309401,
},
["Ping: Animate Warg [DNT]"] = {
309405,
},
["Trigger Event: Well 2 End"] = {
309406,
309407,
},
["Cancel Tirna Rowen Fighting Waves"] = {
309408,
},
["Maintain Summon: Blisterback [DNT]"] = {
309412,
},
["Summon Blisterback [DNT]"] = {
309413,
},
["See Prince at Finale (JRC)"] = {
309414,
},
["Harvester's Inspiration"] = {
309417,
},
["Force Cast: Summon [DNT]"] = {
309419,
309486,
313725,
},
["Mod Phase: Personal - Tithelord"] = {
309421,
},
["Ping: Talk + Ambush [DNT]"] = {
309422,
},
["Unstable Lazuli"] = {
309423,
309425,
309427,
},
["Temple of Purity Chosen"] = {
309424,
},
["Daily Bang Visual"] = {
309426,
},
["Ping Krelnor"] = {
309428,
},
["Sticky Fingers"] = {
309429,
},
["Ambush 2 [DNT]"] = {
309430,
309521,
},
["Hatred Nova"] = {
309435,
309446,
},
["Glyph of Lavish Servings"] = {
309440,
309443,
},
["Lavish Servings"] = {
309441,
},
["[DNT] Brazier"] = {
309448,
},
["[DNT] Quest Complete: Tap List"] = {
309450,
},
["Ensemble: Vestments of the Eternal Traveler"] = {
309452,
},
["Blind Seeker"] = {
309453,
},
["Embiggened"] = {
309455,
},
["Noble Soul: Weary"] = {
309457,
},
["Noble Soul"] = {
309458,
309459,
},
["The Prophet Skitra"] = {
309461,
},
["Costel's Hideout"] = {
309462,
},
["Summon Felstalker and Imp (Summon)"] = {
309468,
},
["Summon Felstalkers (Summon)"] = {
309469,
},
["Summon: Ashgul Loc 1 [DNT]"] = {
309474,
},
["Summon: Ashgul Loc 2 [DNT]"] = {
309475,
},
["Summon Fel Lord and Imps (Summon)"] = {
309478,
},
["Summon Fel Lords (Summon)"] = {
309481,
},
["Summon Pit Lord (Summon)"] = {
309482,
},
["Summon Vorpalia Guardian"] = {
309483,
},
["Vorpalia is Near"] = {
309484,
},
["Summon: Boss Loc 1 [DNT]"] = {
309485,
},
["Ping: Enter Camp [DNT]"] = {
309488,
383029,
},
["[DNT] Messana Ping"] = {
309490,
312385,
},
["Summon Renathal Guardian"] = {
309494,
},
["Renathal is Near"] = {
309496,
},
["Holding Chisel + Gem Work"] = {
309502,
345925,
},
["Force Cast: Maintain Summon [DNT]"] = {
309505,
},
["Maintain Summons: Vulca + Wicklick [DNT]"] = {
309506,
},
["Ken's Test Spell"] = {
309507,
362050,
},
["Summon Vulca [DNT]"] = {
309508,
324579,
},
["Teleport: Sinfall"] = {
309509,
309970,
325467,
325758,
325897,
325898,
325900,
325901,
},
["Summon Wicklick [DNT]"] = {
309510,
},
["Papi"] = {
309516,
},
["Clean Up Personal Phase"] = {
309517,
},
["Sunsoaked Flitter"] = {
309519,
},
["Ambush 3 [DNT]"] = {
309520,
},
["Crimson Skipper"] = {
309522,
},
["Technique: Glyph of Lavish Servings"] = {
309523,
},
["Shadowlands Gathering"] = {
309524,
323316,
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
["Fury of the Firstborn"] = {
309533,
309536,
},
["Eternal Agility"] = {
309534,
},
["Eternal Bulwark"] = {
309535,
},
["Enter Camp"] = {
309538,
},
["[DNT] Ride Theonara"] = {
309540,
},
["Group Conversation: Ambush Exit [DNT]"] = {
309541,
348417,
348419,
348421,
},
["Sinfall Lightbeam"] = {
309543,
},
["Controller"] = {
309549,
350893,
366523,
368997,
368998,
370238,
372551,
372763,
372764,
373019,
373021,
374555,
374558,
374587,
374637,
374643,
374644,
374647,
383776,
388411,
388412,
388413,
388467,
388468,
388469,
388471,
388492,
1215880,
1242020,
1255297,
},
["Agthian Spear"] = {
309554,
309555,
},
["Anima Drain"] = {
309556,
309560,
315698,
315699,
316086,
325421,
335334,
335681,
341331,
341335,
341342,
},
["Sinfall Unlocked"] = {
309558,
},
["Black Bruise"] = {
309563,
},
["[DNT] Placeholder Broadcast"] = {
309564,
},
["Voidwoken"] = {
309569,
312406,
},
["Kill Credit: Follow the Fairy"] = {
309570,
},
["Kill Credit: Fairy Caught Up To"] = {
309574,
},
["Evolving Might"] = {
309592,
314893,
},
["Kill Credit: Backup Got to Waning Grove"] = {
309601,
},
["Display Color Override"] = {
309605,
310178,
323466,
331569,
382054,
404575,
408412,
408444,
440590,
1217175,
1224574,
1225230,
1235414,
1236166,
1247531,
1251590,
1289861,
1289862,
},
["Illuminated Soul"] = {
309608,
},
["Eternal Intellect"] = {
309609,
},
["Shaded Hearthing"] = {
309610,
323929,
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
323932,
324183,
324184,
},
["Eternal Grace"] = {
309621,
324200,
324202,
},
["Ascended Vigor"] = {
309622,
324224,
324226,
383892,
},
["Sinful Revelation"] = {
309623,
324260,
},
["Winter Veil Regalia"] = {
309626,
309692,
309693,
309694,
},
["Celestial Guidance"] = {
309627,
324748,
},
["Enchanted Elethium Bar"] = {
309636,
},
["Enchanted Heavy Callous Hide"] = {
309637,
},
["Enchanted Lightless Silk"] = {
309638,
},
["Sacred Shard"] = {
309644,
},
["Eternal Crystal"] = {
309645,
},
["Steph Test"] = {
309647,
},
["Tainted Polymorph"] = {
309648,
312346,
},
["Illusionary Bolt"] = {
309652,
373932,
433029,
},
["Anima Golem"] = {
309653,
319865,
},
["Revile"] = {
309654,
},
["Encapsulated"] = {
309660,
311222,
},
["Empowered Forge Breath"] = {
309661,
309665,
309671,
},
["Enable Additional Choice"] = {
309670,
},
["Gift of Storms"] = {
309673,
309676,
309820,
},
["Playing Pipes"] = {
309678,
},
["Shredded Psyche"] = {
309681,
316019,
},
["Enlightened Mind"] = {
309683,
309684,
309685,
309686,
},
["Psychic Outburst"] = {
309687,
},
["Temple of Wisdom Chosen"] = {
309689,
},
["Enlightened Mind: Burdened"] = {
309690,
},
["Any Choice Made Ping"] = {
309695,
321967,
},
["Searing Ray"] = {
309701,
},
["Caustic Coating"] = {
309704,
309707,
},
["Gift of Culexwood"] = {
309710,
},
["Summon Militiaman"] = {
309715,
},
["Leading the Charge"] = {
309716,
},
["Darkwing Male Statue"] = {
309722,
},
["Bubbling Slurry Visual"] = {
309725,
},
["Entropic Slurry Visual"] = {
309730,
},
["_JKL - Mod Healing Test"] = {
309734,
},
["[DNT] Cosmetic - Heart State (Lower Visual)"] = {
309737,
},
["Ping Faun"] = {
309738,
313380,
313383,
313940,
},
["Ping Ghost Wolf"] = {
309739,
},
["[DNT] Etherwyrm Anima Suck Channel"] = {
309740,
},
["[DNT] Anima Missile Reverse"] = {
309741,
310987,
},
["Furious Smash"] = {
309744,
385005,
387670,
},
["To the Grotto"] = {
309750,
},
["Cancel To the Grotto"] = {
309751,
309753,
},
["Dangerous Territory"] = {
309754,
},
["Grounded!"] = {
309759,
},
["Cancel Carrying Pod"] = {
309761,
},
["Start Battle RTC [DNT]"] = {
309769,
309770,
},
["Scouting Scope"] = {
309772,
1283791,
},
["Bind with Bug"] = {
309773,
},
["Fel Dribble"] = {
309775,
},
["Void Defilement"] = {
309777,
},
["Lure Composter"] = {
309778,
348365,
},
["Gormling Lure Totem"] = {
309779,
329210,
},
["_JKL - Instant Cast"] = {
309787,
},
["Carry Barrel [Duplicate of 306708]"] = {
309789,
},
["Kill Credit: Void Tear"] = {
309793,
},
["[DNT] Rejuvenate Pod"] = {
309795,
309796,
},
["[DNT] Cancel All \"Balance of Nature\" Auras"] = {
309798,
},
["Permanent Feign Death (Floating)"] = {
309800,
},
["Shadowlands Inscription"] = {
309804,
309805,
},
["Gormlings Lured"] = {
309806,
},
["Jade Spit"] = {
309807,
},
["Queen's Orders"] = {
309808,
},
["Burst of Jade"] = {
309809,
309811,
309813,
},
["Lose Composter"] = {
309814,
},
["Kill Credit: Primal Alkorn Saved"] = {
309815,
},
["Start Conversation / Flag Tracking Quest"] = {
309816,
},
["Shadowlands Alchemy"] = {
309822,
309823,
},
["Shadowlands Blacksmithing"] = {
309827,
309828,
},
["Shadowlands Cooking"] = {
309830,
309831,
},
["Shadowlands Enchanting"] = {
309832,
309833,
},
["Wolf Pounce"] = {
309844,
309845,
},
["[DNT] Ping: Level 01"] = {
309846,
},
["[DNT] Ping: Level 02"] = {
309847,
},
["[DNT] Ping: Level 03"] = {
309848,
},
["[DNT] Decay"] = {
309851,
},
["[DNT] Energize"] = {
309855,
457542,
},
["[DNT] Praetor Self Heal Periodic"] = {
309856,
},
["[DNT] Communicator"] = {
309862,
},
["Composter Wrangler Goal"] = {
309864,
309884,
309885,
},
["Kill Credit: Elder Dunmira Saved"] = {
309867,
},
["Drinking Milk"] = {
309868,
},
["Hatch Early"] = {
309870,
},
["Combat Medicine"] = {
309871,
},
["[DNT] Test Convo"] = {
309872,
},
["Deliver Composter"] = {
309873,
309878,
309879,
},
["[DNT] Dunmira Saved"] = {
309874,
},
["[DNT] Alkorn Saved"] = {
309875,
},
["Periodic Health Check"] = {
309876,
},
["Tumultuous Eruption"] = {
309877,
},
["Dunmira Hatched"] = {
309880,
309881,
},
["Grasp of N'Zoth"] = {
309886,
309889,
},
["Mega Hertz"] = {
309887,
},
["[DNT] \"Balance of Nature\" Completed"] = {
309888,
},
["Arf my Circuits - BULL-E"] = {
309891,
},
["Goliath Challenger"] = {
309892,
},
["[DNT] Aura Ping Periodic"] = {
309900,
},
["[DNT] Apply Instakill Aura to Taplist"] = {
309902,
},
["[DNT] Kill Me Sequence"] = {
309903,
},
["[DNT] Ping Goliath"] = {
309904,
335157,
},
["Portal Effect: Torghast"] = {
309907,
},
["Anima Overwhelming"] = {
309908,
328010,
348195,
},
["Lightning Sentry"] = {
309938,
309962,
309964,
309966,
},
["[DNT] Kill Credit + Sanctuary"] = {
309950,
},
["Eye of N'Zoth"] = {
309961,
311454,
},
["Door of Escape"] = {
309963,
321335,
},
["Forcecast Command Lattice"] = {
309967,
},
["Mend Anima"] = {
309968,
},
["Smoke and Fire"] = {
309969,
},
["Cancel Stealth"] = {
309972,
},
["Summon the Curator"] = {
309973,
},
["Summon Devahia"] = {
309974,
},
["Summon Tenaval"] = {
309975,
},
["Venthyr Rescue"] = {
309976,
},
["Alkorn Hatched"] = {
309979,
309981,
},
["Shadowdance Blade"] = {
309982,
309986,
309987,
309992,
},
["Gorge Energy"] = {
309985,
309995,
309996,
316336,
},
["Veil of Anguish"] = {
309988,
309990,
312602,
},
["Piston's Crew"] = {
309989,
},
["Light Cannon Test"] = {
309998,
310002,
},
["Void Corona"] = {
309999,
310000,
310001,
312077,
312482,
314561,
314636,
314927,
314931,
314933,
314936,
314938,
},
["Faceless Mask of the Burned Bridge"] = {
310007,
313413,
313435,
314713,
},
["Faceless Mask of the Long Night"] = {
310008,
313416,
313437,
314716,
},
["Faceless Mask of the Dark Imagination"] = {
310010,
313415,
313433,
314715,
},
["Light Cannon Channel"] = {
310013,
},
["Walkup Conversation"] = {
310014,
311770,
},
["Charged Bonds"] = {
310018,
310019,
310021,
310022,
},
["Charged Bonds Scaling"] = {
310020,
},
["Shimmering Transformation"] = {
310026,
310037,
310039,
310041,
329418,
342082,
342830,
},
["Pod Swoop"] = {
310029,
},
["Sunrise"] = {
310031,
},
["Furious Slam"] = {
310032,
310033,
310103,
310104,
361204,
361208,
361209,
361288,
361327,
},
["Living Chow Controller"] = {
310035,
},
["Spider Rider"] = {
310038,
},
["Tumultuous Burst"] = {
310042,
},
["Summon a Hand"] = {
310048,
},
["Summon Piston"] = {
310050,
},
["Woodweaving"] = {
310052,
},
["[DNT] Destroy Construct"] = {
310054,
},
["Summon Void Keeper"] = {
310055,
},
["Command Construct"] = {
310056,
},
["Carrying Depleted Pod"] = {
310058,
},
["Cancel Carrying Depleted Pod"] = {
310059,
},
["[DNT] Trigger Wave Event"] = {
310061,
310350,
},
["Carrying Windchaser"] = {
310067,
},
["Untanked Punishment Delay"] = {
310070,
},
["Exotic Goods"] = {
310071,
},
["Mindgrasp"] = {
310073,
311392,
312209,
314372,
315772,
315788,
315834,
315876,
316025,
316027,
316180,
317295,
},
["Cancel AOE Voidwoken"] = {
310074,
},
["Voidwoken Lockout Aura"] = {
310075,
},
["Kill Credit: Composter Herded"] = {
310076,
},
["Ping Docile Composter"] = {
310077,
},
["Spine Eruption"] = {
310078,
310079,
310080,
310081,
310082,
310083,
310090,
313113,
456973,
},
["Turning a Profit: Plus 10"] = {
310084,
},
["Turning a Profit: Plus 5"] = {
310086,
},
["Turning a Profit: Plus 20"] = {
310087,
},
["Turning a Profit: Plus 30"] = {
310088,
},
["Turning a Profit: Plus 200"] = {
310089,
},
["Shadowy Ghost Visual (Green)"] = {
310091,
},
["[DNT] Kill Credit to Everyone In Phase"] = {
310094,
},
["Windchaser Cleanup"] = {
310096,
},
["Dog Gone"] = {
310097,
},
["Summon Changeling"] = {
310098,
310100,
310101,
310102,
310111,
},
["N'Zoth Phased Cosmetic"] = {
310099,
},
["Gormherd Branch"] = {
310105,
311721,
333840,
},
["Portal Pump"] = {
310106,
},
["Maintain Throttlebin Gang"] = {
310108,
},
["Void Phase Alpha Out"] = {
310122,
},
["Summon Pod"] = {
310123,
},
["Leaving Pod area"] = {
310125,
},
["Psychic Shell"] = {
310126,
314585,
314621,
},
["Eternal Hatred"] = {
310128,
310130,
310131,
},
["Pod Drop Off"] = {
310132,
},
["Warmode Shift - Saurfang and Alliance [DNT]"] = {
310133,
},
["Manifest Madness"] = {
310134,
310135,
},
["Void Ritual Energy Bar"] = {
310136,
310137,
},
["Dog Gone Aura"] = {
310139,
},
["Soulshape"] = {
310143,
321080,
321081,
321119,
321123,
321203,
321204,
326151,
326152,
326153,
326154,
326157,
326158,
326161,
326162,
326165,
326166,
326168,
326169,
326173,
326174,
326178,
326179,
326181,
326182,
326184,
326185,
326186,
326187,
326191,
326192,
326195,
326196,
326197,
326198,
326200,
326201,
326202,
326203,
326204,
326205,
326207,
326208,
326209,
326210,
326212,
326213,
326215,
326216,
333206,
333207,
336693,
344402,
349209,
349210,
349212,
349213,
349214,
349215,
349216,
349217,
349218,
349219,
349220,
349221,
349222,
349223,
349225,
349226,
349366,
349573,
349575,
349577,
349580,
349581,
349585,
349586,
349589,
349601,
349602,
349603,
349604,
349605,
349606,
349607,
359903,
359969,
359970,
359971,
359972,
360020,
360021,
360470,
360471,
360475,
360476,
360478,
360479,
360480,
360481,
360483,
360484,
360485,
360486,
360489,
360490,
360491,
360492,
360493,
360494,
360495,
360497,
360499,
360500,
360501,
360502,
360503,
360504,
360505,
360506,
360628,
360629,
360632,
366133,
366134,
366499,
366500,
366501,
366503,
366504,
366505,
366506,
366507,
366508,
366509,
366510,
366511,
366512,
366513,
366516,
366517,
366519,
366520,
366525,
366526,
366528,
366529,
366530,
366531,
366532,
366533,
366534,
366535,
366536,
366537,
367285,
367286,
441759,
441764,
441765,
},
["\"To Tirna Vaal\" - On Arrival Conversation"] = {
310144,
},
["Rune Matching - Easy"] = {
310145,
},
["Rune Matching - Normal"] = {
310147,
},
["Rune Matching - Hard"] = {
310148,
},
["Rune Matching - Hardest"] = {
310149,
},
["Rune Matching - Harderest"] = {
310150,
},
["Rune Matching - Win"] = {
310151,
310152,
310153,
310154,
310155,
310166,
},
["Ping Riders"] = {
310158,
},
["Abyssal Focus"] = {
310160,
},
["Slime Detection"] = {
310161,
313054,
},
["Summon: Crypt Reward 1 [DNT]"] = {
310162,
},
["Summon: Crypt Reward 2 [DNT]"] = {
310164,
},
["Summon: Crypt Reward 3 [DNT]"] = {
310165,
},
["Summon: Crypt Reward 4 [DNT]"] = {
310167,
},
["Summon: Crypt Reward 5 [DNT]"] = {
310168,
},
["Summon: Crypt Reward 6 [DNT]"] = {
310169,
},
["Summon: Crypt Reward 7 [DNT]"] = {
310170,
},
["Summon: Crypt Reward 8 [DNT]"] = {
310171,
},
["Summon: Crypt Reward 9 [DNT]"] = {
310172,
},
["Summon: Crypt Reward 10 [DNT]"] = {
310176,
},
["Manifestation of Fear"] = {
310180,
},
["Creeping Anguish"] = {
310184,
313224,
},
["Flag Tracking Quest: Dunmira Saved"] = {
310187,
},
["Flag Tracking Quest: Alkorn Saved"] = {
310188,
},
["Humble Strength"] = {
310193,
},
["Searching Debris"] = {
310194,
},
["Darksight"] = {
310195,
},
["Pod Carry"] = {
310199,
},
["Mirror Teleport: Cathedral Crypts (to House)"] = {
310200,
},
["Barrel Time"] = {
310201,
},
["Digging Escape Tunnel"] = {
310202,
1214187,
},
["Barrels o' Fun"] = {
310209,
},
["Remembery"] = {
310210,
},
["Totemic Matrix"] = {
310212,
310218,
310219,
310220,
310221,
310222,
},
["Kill Credit - Codex Looted"] = {
310223,
},
["Deepwater Blossom"] = {
310226,
310227,
310228,
310230,
310232,
},
["Summon Xennir"] = {
310229,
337183,
337184,
},
["Combat Multipliers"] = {
310233,
},
["Conclusion"] = {
310234,
},
["Decaying Bite"] = {
310236,
},
["Terror Gasp"] = {
310239,
},
["Hunting Inquisitor Sorin"] = {
310240,
},
["Summon Temel: Inquisitor 1 [DNT]"] = {
310241,
},
["Turning a Profit: Plus 100"] = {
310242,
},
["Turning a Profit: Plus 50"] = {
310243,
},
["Maintain Summon Temel: Inquisitor 1 [DNT]"] = {
310244,
},
["Void Grip"] = {
310246,
310247,
313280,
313291,
1233794,
1233797,
},
["Read Inquisitor Sorin's Sinstone"] = {
310248,
},
["Harvest Anima"] = {
310249,
},
["Exterior"] = {
310250,
},
["Whisper Xennir"] = {
310252,
},
["Turning a Profit: Fel Merchandise Collected"] = {
310253,
},
["Hunting Inquisitor Petre"] = {
310256,
},
["Maintain Summon Temel: Inquisitor 2 [DNT]"] = {
310257,
},
["Summon Temel: Inquisitor 2 [DNT]"] = {
310258,
},
["Read Inquisitor Petre's Sinstone"] = {
310259,
},
["Hunting Inquisitor Otilia"] = {
310261,
},
["Maintain Summon Temel: Inquisitor 3 [DNT]"] = {
310262,
},
["Summon Temel: Inquisitor 3 [DNT]"] = {
310263,
},
["Read Inquisitor Otilia's Sinstone"] = {
310264,
},
["Hunting Inquisitor Traian"] = {
310266,
},
["Maintain Summon Temel: Inquisitor 4 [DNT]"] = {
310267,
},
["Summon Temel: Inquisitor 4 [DNT]"] = {
310268,
},
["Read Inquisitor Traian's Sinstone"] = {
310269,
},
["Bewildering Gaze"] = {
310271,
},
["Hunting High Inquisitor Gabi"] = {
310272,
},
["Maintain Summon Temel: Inquisitor 5 [DNT]"] = {
310273,
},
["Summon Temel: Inquisitor 5 [DNT]"] = {
310274,
},
["Read High Inquisitor Gabi's Sinstone"] = {
310275,
},
["Volatile Seed"] = {
310277,
},
["Hunting High Inquisitor Radu"] = {
310278,
},
["Maintain Summon Temel: Inquisitor 6 [DNT]"] = {
310279,
},
["Summon Temel: Inquisitor 6 [DNT]"] = {
310280,
},
["Read High Inquisitor Radu's Sinstone"] = {
310281,
},
["Hunting High Inquisitor Magda"] = {
310283,
},
["Maintain Summon Temel: Inquisitor 7 [DNT]"] = {
310284,
},
["Summon Temel: Inquisitor 7 [DNT]"] = {
310285,
},
["Read High Inquisitor Magda's Sinstone"] = {
310286,
},
["Concentric Corruption"] = {
310289,
310308,
310310,
310418,
310779,
310781,
310786,
310806,
310809,
},
["Hunting High Inquisitor Dacian"] = {
310290,
},
["Maintain Summon Temel: Inquisitor 8 [DNT]"] = {
310291,
},
["Summon Temel: Inquisitor 8 [DNT]"] = {
310292,
},
["Read High Inquisitor Dacian's Sinstone"] = {
310293,
},
["Hunting Grand Inquisitor Nicu"] = {
310295,
},
["[DNT] Soul Ping"] = {
310296,
},
["Maintain Summon Temel: Inquisitor 9 [DNT]"] = {
310297,
},
["Summon Temel: Inquisitor 9 [DNT]"] = {
310299,
},
["Read Grand Inquisitor Nicu's Sinstone"] = {
310300,
},
["Hunting Grand Inquisitor Aurica"] = {
310303,
},
["Maintain Summon Temel: Inquisitor 10 [DNT]"] = {
310304,
},
["Summon Temel: Inquisitor 10 [DNT]"] = {
310305,
},
["Read Grand Inquisitor Aurica's Sinstone"] = {
310306,
},
["Volatile Vulnerability"] = {
310309,
},
["Drag Soul"] = {
310312,
},
["Conversation - Decipher Lens"] = {
310313,
},
["Conversation - Make Connections"] = {
310316,
},
["Wekemara Pass Threat"] = {
310317,
},
["Conversation - Get Notcied"] = {
310318,
},
["Corruptor's Gaze"] = {
310319,
310320,
310321,
310334,
310433,
},
["Morass of Corruption"] = {
310322,
320515,
320516,
},
["Security Bypassed Visual"] = {
310328,
},
["Entropic Crash"] = {
310329,
310348,
},
["Void Gaze"] = {
310331,
310332,
310333,
310540,
},
["D'yet Disquise"] = {
310336,
310338,
310339,
},
["Packed full of Heads"] = {
310337,
},
["Spawn Acidic Aqir"] = {
310340,
313441,
},
["Acidic Aqir"] = {
310343,
310346,
310349,
312662,
313420,
316756,
},
["[DNT] Conversation - First Pack RP"] = {
310344,
},
["Mutterings of Insanity"] = {
310351,
310352,
310358,
310359,
310380,
310381,
},
["Unleashed Insanity"] = {
310361,
},
["Inquisitor's Immunity"] = {
310364,
},
["Sacrifice to N'Zoth"] = {
310397,
},
["Ready to Sacrifice"] = {
310400,
},
["[DNT] Ping - Beam Puzzle Backup"] = {
310401,
},
["Devouring Frenzy"] = {
310402,
310403,
313720,
315194,
1264670,
1264678,
1264755,
},
["Solidify"] = {
310405,
},
["Tithe Anima"] = {
310408,
319038,
319059,
348597,
},
["Abomination - Choose"] = {
310429,
},
["Inversion: Shortsighted"] = {
310450,
},
["Inversion: Don't Look"] = {
310451,
},
["Weapons of Order"] = {
310454,
311054,
311075,
311123,
312106,
312951,
314473,
387179,
387181,
387184,
387185,
440345,
},
["[DNT] Create Bearer Scroll"] = {
310456,
},
["[DNT] Create Watcher Scroll"] = {
310457,
},
["[DNT] Create Collector Scroll"] = {
310458,
},
["[DNT] Clean Up Soul Drag"] = {
310459,
},
["Inversion: Scorched Feet"] = {
310462,
},
["[DNT] Soul Ping End"] = {
310465,
},
["Faerie Sized"] = {
310466,
},
["Faerie Sized - Cancel"] = {
310467,
},
["Cancel Aura: Hunting Inquisitor 01 [DNT]"] = {
310473,
},
["Void Miasma"] = {
310478,
310499,
},
["Saving Vigil"] = {
310479,
},
["Nutcracker Grenade"] = {
310484,
321269,
321271,
},
["Shadow Land Mine"] = {
310485,
321278,
321283,
321346,
},
["Bomb Bola Launcher"] = {
310486,
},
["Momentum Redistributor Boots"] = {
310490,
322227,
322231,
330914,
},
["Gravimetric Scrambler Cannon"] = {
310492,
321635,
341717,
},
["50UL-TR4P"] = {
310493,
330338,
330609,
343987,
},
["Dimensional Shifter"] = {
310495,
321405,
321422,
},
["Electro-Jump"] = {
310496,
321419,
321425,
},
["Damage Retaliator"] = {
310497,
321473,
321476,
321503,
},
["Cancel Aura: Hunting Inquisitor 02 [DNT]"] = {
310498,
},
["Flexible Ectoplasmic Specs"] = {
310501,
},
["Cancel Aura: Hunting Inquisitor 03 [DNT]"] = {
310503,
},
["Grounded Ectoplasmic Specs"] = {
310504,
},
["Cancel Aura: Hunting Inquisitor 04 [DNT]"] = {
310505,
},
["Cancel Aura: Hunting Inquisitor 05 [DNT]"] = {
310506,
},
["Articulated Ectoplasmic Specs"] = {
310507,
},
["Cancel Aura: Hunting Inquisitor 06 [DNT]"] = {
310508,
},
["Reinforced Ectoplasmic Specs"] = {
310509,
},
["Cancel Aura: Hunting Inquisitor 07 [DNT]"] = {
310510,
},
["Cancel Aura: Hunting Inquisitor 08 [DNT]"] = {
310511,
},
["Cancel Aura: Hunting Inquisitor 09 [DNT]"] = {
310512,
},
["Necrostatic Micro Capacitor"] = {
310513,
332979,
332992,
339564,
},
["Cancel Aura: Hunting Inquisitor 10 [DNT]"] = {
310514,
},
["Hydrodynamic Accelerators"] = {
310515,
},
["9.0 Engineering - Modified Crafting Reagent 03"] = {
310516,
},
["9.0 Engineering - Modified Crafting Reagent 04"] = {
310517,
},
["Handful of Laestrite Bolts"] = {
310522,
},
["9.0 Professions - REUSE ME"] = {
310523,
},
["Porous Polishing Abrasive"] = {
310524,
},
["Mortal Coiled Spring"] = {
310525,
},
["Wormfed Gear Assembly"] = {
310526,
},
["9.0 Engineering - Reagent 06"] = {
310528,
},
["9.0 Engineering - Reagent 07"] = {
310529,
},
["9.0 Engineering - Reagent 08"] = {
310532,
},
["Optical Target Embiggener"] = {
310533,
321533,
321536,
330038,
},
["Infra-green Reflex Sight"] = {
310534,
321532,
321535,
329666,
},
["Wormhole Generator: Shadowlands"] = {
310535,
},
["Precision Lifeforce Inverter"] = {
310536,
},
["Shadowlands Engineering"] = {
310539,
310542,
},
["Primal Alkorn Stacks"] = {
310551,
},
["Start Balance of Nature Stacks"] = {
310553,
310558,
310569,
},
["Damage Dunmira"] = {
310559,
},
["Alkorn Deteriorates"] = {
310560,
312863,
},
["Mutterings of Betrayal"] = {
310561,
310563,
},
["Azeroth's Radiance"] = {
310564,
310565,
314819,
316271,
318741,
318744,
318761,
318762,
318763,
318764,
319258,
},
["Elder Dunmira Stacks"] = {
310566,
},
["Betrayed"] = {
310567,
},
["Carry Aspirant Tray"] = {
310568,
328840,
338429,
358517,
358539,
},
["[DNT] Heal Dunmira"] = {
310570,
},
["[DNT] Damage Alkorn"] = {
310571,
},
["Cancel All \"Balance of Nature\" Auras"] = {
310572,
312822,
},
["Cancel All Deterioration Auras"] = {
310575,
},
["[DNT] Cancel In Pod Choice Vehicle"] = {
310577,
},
["[DNT] Kill Credit: Prepare the Forge"] = {
310585,
324946,
},
["Subjugating"] = {
310586,
311775,
311848,
330931,
330938,
330948,
},
["Cosmetic Cloak"] = {
310587,
},
["Summon Soul [DNT]"] = {
310589,
310628,
311777,
311788,
311878,
},
["Cosmetic - Ardenweald Druid State [DNT]"] = {
310590,
},
["Vigilant Protector"] = {
310592,
310595,
310597,
310599,
310600,
310601,
310602,
},
["[DNT] Raw Material Visual"] = {
310598,
},
["[DNT] Commune with Tirna Vaal"] = {
310612,
},
["Forsworn Disguise"] = {
310616,
},
["Ping Soul Guardians [DNT]"] = {
310618,
},
["Toxic Floor"] = {
310619,
},
["Reverse Cast: Ritual Beam [DNT]"] = {
310621,
311995,
},
["Communing with Tirna Vaal"] = {
310622,
},
["Absolving"] = {
310623,
312036,
313783,
321719,
325040,
325560,
329336,
346080,
},
["Commune with Tirna Vaal"] = {
310624,
},
["Cancel: Soul Ward [DNT]"] = {
310625,
},
["Reverse Cast: Summon Soul [DNT]"] = {
310626,
},
["Carry Construct Piece"] = {
310630,
312488,
312589,
319398,
319399,
},
["Carry Aspirant Tray With Spool"] = {
310632,
},
["Carry Cloth"] = {
310634,
},
["[DNT] Stack Test"] = {
310636,
},
["[DNT] Kill Credit: Aura Stacks"] = {
310637,
},
["Forge Heat"] = {
310638,
},
["Anima Surge"] = {
310639,
323373,
331997,
},
["[DNT] Low Heat Warning"] = {
310641,
},
["[DNT] High Heat Warning"] = {
310642,
},
["[DNT] Anima Surge"] = {
310645,
},
["Add Fuel"] = {
310646,
},
["Open Vent"] = {
310647,
},
["[DNT] All Dialogue Cooldown"] = {
310650,
},
["[DNT] Forge Heat Area Restriction"] = {
310651,
},
["Bound Soul [DNT]"] = {
310652,
316770,
317279,
317280,
318404,
319576,
329361,
344901,
346745,
350912,
351354,
},
["Summon Scarabs"] = {
310654,
},
["Animate Primal Alkorn"] = {
310655,
},
["Backup Credit"] = {
310657,
342424,
1242169,
},
["Animate Elder Dunmira"] = {
310658,
},
["Soul Ritual: Soul to Well [DNT]"] = {
310661,
316885,
325557,
},
["Lost Sole Bait"] = {
310663,
331688,
},
["Iridescent Amberjack Bait"] = {
310664,
331692,
},
["Silvergill Pike Bait"] = {
310665,
331690,
},
["Pocked Bonefish Bait"] = {
310666,
331695,
},
["Spinefin Piranha Bait"] = {
310667,
331699,
},
["Elysian Thade Bait"] = {
310668,
331698,
},
["Wreathed Fishing Pole"] = {
310669,
},
["[DNT] Just Right Warning"] = {
310673,
},
["The Brokers Angle'r - Bait Aura"] = {
310674,
},
["Shadowlands Fishing"] = {
310675,
310676,
},
["Sprinkle Faerie Dust"] = {
310677,
},
["[DNT] Cosmetic - Periodic Explosion"] = {
310678,
},
["Girdle of Skulls"] = {
310679,
},
["[DNT] Armor Piece Cosmetic"] = {
310683,
},
["[DNT] Event Interrupt"] = {
310684,
},
["[DNT] Kill Credit: Assist Forgelite"] = {
310685,
},
["Transform [DNT]"] = {
310686,
400593,
431566,
465540,
467096,
},
["Holding Steady"] = {
310687,
},
["Depraved Reversion"] = {
310688,
310691,
310692,
310693,
310694,
310695,
310696,
310697,
310698,
310699,
310703,
},
["Reaping Flames"] = {
310690,
310705,
310710,
310711,
311194,
311195,
311202,
311947,
311959,
311964,
},
["Carry Aspirant Tray With Anima Orb"] = {
310702,
},
["Summon Abomination - Visual"] = {
310707,
},
["Carry Me Away [DNT]"] = {
310716,
},
["Abomination - Ride V2"] = {
310717,
},
["Abomination - Ride V3"] = {
310718,
},
["Abomination - Ride V4"] = {
310719,
},
["Elite Extermination"] = {
310720,
312456,
472241,
1215782,
1215783,
},
["Humble Blessing"] = {
310722,
},
["Strip Anima"] = {
310724,
},
["Abomination - Sniff V2"] = {
310725,
},
["Abomination - Sniff V3"] = {
310726,
},
["Abomination - Sniff V4"] = {
310727,
},
["Trapped Soul [DNT]"] = {
310729,
},
["Abomination - DPS V2"] = {
310730,
},
["Abomination - DPS V3"] = {
310731,
},
["Abomination - DPS V4"] = {
310732,
},
["Abomination - Tank V2"] = {
310734,
},
["Abomination - Tank V3"] = {
310735,
},
["Abomination - Tank V4"] = {
310736,
},
["Summon Abomination - Reset"] = {
310742,
},
["Viewing Memory"] = {
310743,
315330,
},
["The Master of Lies"] = {
310747,
},
["Fel Merchandise"] = {
310751,
310759,
},
["Teleport: Durotar"] = {
310752,
},
["Carry Scrolls On Tray"] = {
310757,
},
["[DNT] Challenge Aspirant 01"] = {
310760,
},
["[DNT] Challenge Aspirant 02"] = {
310761,
},
["Vial of Caustic Goo"] = {
310763,
},
["Depraved Harvest"] = {
310765,
327016,
},
["Call to the Deep"] = {
310766,
},
["Summon Ancient Artifact"] = {
310767,
},
["Disguise Available"] = {
310774,
},
["Stoneborn Can Wake [DNT]"] = {
310778,
},
["Stoneborn Male Statue"] = {
310782,
310978,
319098,
329351,
},
["Pumping Blood"] = {
310788,
310793,
319005,
319006,
},
["Abomination - Visual - Extra - Crown"] = {
310789,
},
["Generic Ride Aura Seat 1 with Flight"] = {
310791,
},
["Abomination - Visual - Extra - Gas"] = {
310802,
},
["Andira's Patience"] = {
310805,
328074,
},
["Abomination - Visual - Extra - Arrows"] = {
310810,
},
["Abomination - Visual - Prop - Green Doll"] = {
310811,
},
["The Game Is Afoot"] = {
310812,
},
["You're No Fun!"] = {
310813,
},
["Abomination - Visual - Extra - Bugs"] = {
310815,
},
["Keeping Conversation"] = {
310816,
},
["Proper Response"] = {
310820,
},
["Abomination - Visual - Prop - Skull Protector"] = {
310824,
},
["Spark Reactor"] = {
310827,
},
["Abomination - Visual - Extra - Impaled Skull"] = {
310828,
},
["Disorienting Strike"] = {
310830,
},
["Abomination - Visual - Extra - Papers"] = {
310831,
},
["Darkened Dagger"] = {
310834,
},
["Charged Weapons"] = {
310835,
},
["Fan of Shadow Knives"] = {
310836,
},
["Void Trap Ping"] = {
310837,
},
["Dark Swing"] = {
310838,
},
["Dirge from Below"] = {
310839,
310840,
},
["Dark Smite"] = {
310845,
},
["Solar Sphere"] = {
310849,
},
["Vertical Cloud Ring"] = {
310850,
},
["[DNT] Feign Death - Azerite Shards"] = {
310853,
},
["Summon Faun"] = {
310854,
310867,
313367,
313368,
},
["Coil Carry"] = {
310857,
},
["[DNT] Kill Credit: First Cleansing Completed"] = {
310858,
},
["[DNT] Magni Teleport Out"] = {
310859,
},
["[DNT] Kill Credit: Vesper of Clarity"] = {
310860,
},
["[DNT] Kill Credit: Reflect on Life"] = {
310861,
},
["[DNT] Kill Credit: Don the Vestments"] = {
310862,
},
["Kyrian Ritual Vestments"] = {
310863,
314669,
},
["Bell Rung"] = {
310864,
},
["Abomination - Visual - Extra - Collector Dash"] = {
310865,
},
["Shrouded Cloth Sandals"] = {
310869,
},
["Shrouded Cloth Robe"] = {
310870,
},
["Shrouded Cloth Cape"] = {
310871,
},
["Shrouded Cloth Mittens"] = {
310872,
},
["Shrouded Cloth Hood"] = {
310873,
},
["Shrouded Cloth Pants"] = {
310874,
},
["Shrouded Cloth Spaulders"] = {
310875,
},
["Shrouded Cloth Belt"] = {
310876,
},
["Shrouded Cloth Bracers"] = {
310877,
},
["Grim-Veiled Sandals"] = {
310878,
332030,
332065,
338997,
350378,
},
["Grim-Veiled Robe"] = {
310879,
332031,
332066,
338996,
},
["Grim-Veiled Cape"] = {
310880,
332032,
332067,
338995,
},
["Grim-Veiled Mittens"] = {
310881,
332033,
332068,
338998,
},
["Grim-Veiled Hood"] = {
310882,
332034,
332069,
339000,
},
["Grim-Veiled Pants"] = {
310883,
332035,
332070,
339001,
},
["Grim-Veiled Spaulders"] = {
310884,
332036,
332071,
339002,
},
["Grim-Veiled Belt"] = {
310885,
332037,
332072,
339003,
},
["Grim-Veiled Bracers"] = {
310886,
332038,
332073,
339004,
},
["Shadowlace Footwraps"] = {
310896,
},
["Shadowlace Tunic"] = {
310897,
},
["Shadowlace Cloak"] = {
310898,
},
["Shadowlace Handwraps"] = {
310899,
},
["Shadowlace Cowl"] = {
310900,
},
["Shadowlace Trousers"] = {
310901,
},
["Shadowlace Mantle"] = {
310902,
},
["Shadowlace Cord"] = {
310903,
},
["Shadowlace Cuffs"] = {
310904,
},
["Heavy Shrouded Cloth Bandage"] = {
310923,
},
["Shrouded Cloth Bandage"] = {
310924,
},
["Craftsman's Pouch"] = {
310933,
332684,
},
["Spellthread Enchant 01"] = {
310941,
310946,
},
["Spellthread Enchant 02"] = {
310942,
310947,
},
["Spellthread Enchant 03"] = {
310943,
310948,
},
["Shadowlands Tailoring"] = {
310949,
310950,
},
["Charged Slam"] = {
310951,
310952,
310954,
311071,
311072,
368465,
368466,
368712,
368714,
382768,
382780,
382783,
},
["Butterfly Friend"] = {
310953,
},
["Permanent Feign Death (Bound, Sitting)"] = {
310955,
},
["Periodic: Cast Missile [DNT]"] = {
310970,
312025,
354470,
},
["Missile: Summon Manifestation [DNT]"] = {
310972,
312026,
354471,
},
["Aether Wake"] = {
310974,
310975,
},
["Summon Manifestation [DNT]"] = {
310977,
312027,
354472,
},
["Vomitous"] = {
310979,
},
["Random Maw Stuff"] = {
310981,
310982,
},
["Twigin's Wings"] = {
310988,
310989,
310993,
337699,
337700,
341685,
347904,
},
["Stand Here"] = {
310990,
1269335,
},
["Cosmetic - ChannelCastOmni Breakable (Revendreth Anima)"] = {
310991,
},
["Twigin's Glide"] = {
310994,
310997,
343514,
},
["Carry Chair"] = {
310995,
},
["Twigin's Landing"] = {
310996,
},
["Basket Trap Sprung"] = {
310998,
311771,
},
["Summon Wig'nit"] = {
310999,
311006,
323307,
323308,
},
["Carry Relics With Kneeling"] = {
311001,
},
["Carry Teapot"] = {
311008,
},
["Cosmetic - Hold Candelabra (Dredger)"] = {
311009,
},
["Discussion Credit"] = {
311011,
311012,
},
["Monstrous Eruption"] = {
311014,
311015,
311016,
},
["Summon Spirit Squirrel"] = {
311022,
311024,
328233,
},
["Dread Smash"] = {
311023,
314883,
},
["[DNT] Unused"] = {
311026,
321983,
375702,
},
["Plague Doctor"] = {
311033,
},
["Unspoken Gratitude"] = {
311035,
},
["[DNT] Summon Malfunctioning Gatamatos"] = {
311038,
},
["Drive to Madness"] = {
311041,
},
["[DNT] Force Cast Meditation"] = {
311044,
},
["Summon Spirit Otter"] = {
311047,
311048,
},
["Bathing"] = {
311049,
},
["Steadfast Defense"] = {
311052,
311073,
},
["Arrive"] = {
311053,
},
["Summon Spirit Cat"] = {
311055,
311056,
},
["Maw Cosmetic"] = {
311057,
313045,
326326,
347433,
},
["Shimmerdusted"] = {
311058,
},
["Summon Spirit Owl"] = {
311059,
311060,
},
["Inspect Basket"] = {
311062,
},
["[DNT] Soul Mirror Cover"] = {
311063,
},
["[DNT] Trigger 01"] = {
311064,
},
["[DNT] Credit Ping"] = {
311067,
},
["Deep Introspection"] = {
311068,
311077,
311079,
},
["Bury"] = {
311069,
},
["[DNT] Summon Wave 01 Creature"] = {
311070,
},
["Crazed Rush"] = {
311074,
311081,
311084,
},
["[DNT] Summon Wave 02 Creature"] = {
311076,
},
["[DNT] Trigger 02"] = {
311078,
},
["Buried"] = {
311080,
},
["[DNT] Trigger 03"] = {
311082,
},
["Kyrian"] = {
311083,
321076,
341774,
},
["Overwhelming Clarity"] = {
311085,
},
["Cancel and Cleanup conversations [DNT]"] = {
311087,
},
["Bury Gorm"] = {
311088,
},
["Dome Controller"] = {
311089,
318797,
318800,
},
["Condensing Void"] = {
311091,
311097,
311098,
},
["Ping Squirrel"] = {
311092,
326677,
},
["Wall Cling"] = {
311096,
312354,
},
["Cancel Bury Gorm"] = {
311100,
},
["Cancel All Spirit Summons"] = {
311101,
},
["[DNT] Magni Teleport In"] = {
311102,
},
["Minty Fresh Breath"] = {
311103,
},
["Gossamer Laces"] = {
311107,
},
["Ammi Conversation"] = {
311108,
},
["Gotta Dance"] = {
311113,
311773,
},
["Hold Apple"] = {
311114,
},
["Twigin Wing Buffet"] = {
311115,
},
["Just Rescued Spirit Otter"] = {
311118,
},
["Just Rescued Spirit Cat"] = {
311119,
},
["Just Rescued Spirit Owl"] = {
311120,
},
["Serrated Carapace"] = {
311121,
},
["Runesworn"] = {
311125,
},
["Court of Winter"] = {
311126,
},
["Sinfall"] = {
311127,
},
["[DNT] Ping - Sanctuary RP"] = {
311128,
},
["Calming Energy"] = {
311129,
},
["Anima Bolt"] = {
311133,
318221,
318223,
319296,
319297,
323538,
324526,
327014,
328601,
336768,
343622,
362383,
364236,
364241,
},
["Cosmetic - Pouring Liquid"] = {
311134,
316196,
},
["Gatamatos is Near"] = {
311135,
311157,
347859,
},
["Inspect Dreamcatcher"] = {
311136,
},
["Anima Buff"] = {
311137,
},
["Anima Regeneration"] = {
311138,
326540,
330775,
330937,
345563,
},
["Kill Credit: Dreamcatcher Filled"] = {
311140,
},
["Periodic - Credit for filling Dreamcatcher"] = {
311141,
},
["[DNT] Dismiss Gatamatos"] = {
311142,
},
["Cadence Conversation"] = {
311146,
},
["Group 1  Conversation"] = {
311147,
},
["Storm Howl"] = {
311148,
311149,
311155,
436420,
436421,
},
["Group 2  Conversation"] = {
311150,
},
["Group 3  Conversation"] = {
311151,
},
["Group 4  Conversation"] = {
311152,
},
["Group 5 Conversation"] = {
311153,
},
["Clear All Choices"] = {
311154,
},
["[DNT] Summon Gatamatos"] = {
311156,
347860,
},
["Nightmarish Regeneration"] = {
311161,
},
["Mother of Serpents"] = {
311164,
311165,
311169,
311170,
311171,
},
["Ornate Chair"] = {
311174,
311175,
},
["Glimpse of Infinity"] = {
311176,
314118,
314125,
},
["Anima Infused"] = {
311179,
324623,
346390,
},
["Defender of Torghast"] = {
311180,
},
["Mirror Teleport: Redelav Tower"] = {
311183,
},
["Breath of the Dying"] = {
311185,
311186,
311187,
311188,
},
["Cosmetic - ChannelCastOmni Breakable (Venthyr - Sinstone + Anima)"] = {
311191,
},
["Elysian Might"] = {
311193,
357996,
364930,
},
["Carry Sinstone 1"] = {
311196,
},
["Take me down to Mechagon City"] = {
311204,
},
["Hail to the King!"] = {
311208,
},
["Unified Strength"] = {
311210,
311211,
311212,
311213,
311304,
311306,
313643,
},
["Spark of Inspiration"] = {
311214,
311215,
311216,
311217,
},
["Teleport: N'Zoth Raid"] = {
311219,
},
["Ring of Cleansing"] = {
311224,
311226,
},
["Teleport: Wrathion"] = {
311227,
},
["Teleport: Maut"] = {
311228,
},
["Confiscating..."] = {
311229,
},
["Teleport: Prophet Skitra"] = {
311230,
},
["Guiding Orb"] = {
311231,
},
["Teleport: Ka'zir & Zek'tix"] = {
311232,
},
["Teleport: Dark Inquisitor Xanesh"] = {
311233,
},
["Teleport: Vexiona"] = {
311234,
},
["Teleport: Shad'har the Insatiable"] = {
311235,
},
["Teleport: Il'gynoth, Corruption Reborn"] = {
311236,
},
["Teleport: Ra-Den the Despoiled"] = {
311237,
},
["Teleport: Drest'agath"] = {
311238,
},
["Teleport: Carapace of N'Zoth"] = {
311239,
},
["Teleport: Mind of N'Zoth"] = {
311240,
},
["Lively Eggs"] = {
311242,
},
["[DNT] Cosmetic Area Trigger"] = {
311243,
},
["Guiding Orb Despawn Summons"] = {
311244,
},
["Kalisthene's Grace"] = {
311245,
},
["[DNT] Placeholder RP Ping"] = {
311246,
},
["Vial of Self Preservation"] = {
311248,
},
["Placeholder: Covenent Ability"] = {
311251,
},
["Anima Drained"] = {
311253,
311298,
319895,
},
["Coilhead Kill"] = {
311254,
},
["Kill Credit: Dreamcatcher Reached"] = {
311263,
},
["Summon from the Depths"] = {
311266,
},
["Explorer's Certification"] = {
311270,
},
["Throw Power"] = {
311271,
},
["Collect Power"] = {
311274,
},
["Infested Corpse"] = {
311275,
},
["Treasonous Missive"] = {
311276,
},
["Aether Regeneration"] = {
311277,
},
["Carrying Anima Barrel"] = {
311278,
311286,
},
["Dusting Anima"] = {
311281,
311282,
311283,
311284,
313090,
},
["Jenafur"] = {
311289,
},
["Bastion Abomination"] = {
311290,
343929,
},
["Vesper Totem"] = {
311293,
312955,
324386,
324519,
324520,
324522,
324549,
356790,
356791,
375956,
375961,
375962,
375963,
375964,
375973,
},
["[DNT] Broken Effect"] = {
311294,
},
["Queue for Darkshore (Heroic)"] = {
311301,
},
["[DNT] Broken Floor"] = {
311307,
},
["Strength of the Warden"] = {
311308,
311309,
311310,
311311,
},
["Inversion: Chased by Shadows"] = {
311312,
},
["[DNT] Summon Tentacle"] = {
311313,
},
["Conversation: Sitting"] = {
311319,
},
["Finishing Blows"] = {
311320,
311321,
},
["Cursed Cleaver"] = {
311323,
},
["Torment Patterns"] = {
311330,
311334,
311335,
311336,
311395,
},
["Queue for Heroic Battle of Darkshore"] = {
311337,
311341,
},
["Hell Hound Transform"] = {
311346,
311347,
311350,
311352,
311356,
311357,
},
["[DNT] Tentacle Death"] = {
311351,
311353,
},
["Gunn's Flower Crown"] = {
311354,
},
["Void Realm Phase In"] = {
311358,
},
["Getting the Bee Mount"] = {
311359,
},
["Ordering"] = {
311360,
},
["Kill Credit: Eat the Grand Feast"] = {
311365,
},
["Touch of the Corruptor"] = {
311367,
311401,
},
["Parallel Alignment"] = {
311371,
311372,
},
["[DNT] Generic - Flying Kyrian Beam Channel"] = {
311374,
336607,
},
["[DNT] Generic - Flying Kyrian Channel Omni"] = {
311375,
},
["[DNT] Generic - Flying Kyrian Channel Directed"] = {
311376,
},
["[DNT] Collapsing"] = {
311377,
311379,
},
["Twilight Emanations"] = {
311378,
311380,
},
["Kill Credit: Calibrated Mawstone Used"] = {
311381,
},
["Void Shear"] = {
311382,
1266715,
1266718,
},
["Synchronizing..."] = {
311384,
},
["Throw Puffpetal Powder"] = {
311385,
},
["Collapsing"] = {
311387,
311565,
311620,
420207,
465547,
},
["Madness: Entomophobia"] = {
311389,
311390,
311521,
311524,
311525,
311526,
311527,
},
["[DNT] Channel Anima"] = {
311391,
311393,
},
["Outflow"] = {
311394,
},
["Static Wire Beam"] = {
311396,
},
["[DNT] Shock"] = {
311397,
},
["Blade Flourish"] = {
311399,
311400,
},
["Quickened Blood"] = {
311402,
},
["Umbral Ink"] = {
311405,
},
["Luminous Ink"] = {
311406,
},
["Newly Departed Codex"] = {
311408,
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
["Mass Mill Deathblossom"] = {
311413,
},
["Mass Mill Vigil's Torch"] = {
311414,
},
["Mass Mill Widowbloom"] = {
311415,
},
["Mass Mill Marrowroot"] = {
311416,
},
["Mass Mill Rising Glory"] = {
311417,
},
["Mass Mill Nightshade"] = {
311418,
},
["Writ of Grave Robbing"] = {
311423,
311649,
311650,
},
["Codex of the Still Mind"] = {
311424,
324028,
324029,
},
["Tome of the Still Mind"] = {
311425,
321923,
},
["Darkmoon Card of Death"] = {
311441,
},
["[DNT] [REUSE ME] [MTMM]"] = {
311443,
},
["Indomitable Deck"] = {
311444,
},
["Vantus Rune: Shriekwing"] = {
311445,
311500,
},
["Vantus Rune: Hungering Destroyer"] = {
311446,
311501,
},
["Vantus Rune: Artificer Xy'mox"] = {
311447,
311502,
367123,
367124,
},
["Vantus Rune: Sun King's Salvation"] = {
311448,
311503,
},
["Vantus Rune: Lady Inerva Darkvein"] = {
311449,
311504,
},
["Vantus Rune: The Council of Blood"] = {
311450,
311505,
},
["Vantus Rune: Sludgefist"] = {
311451,
311506,
},
["Vantus Rune: Stone Legion Generals"] = {
311452,
311507,
},
["Vantus Rune: Castle Nathria"] = {
311453,
311685,
},
["CC Soul Flay Creature Cosmetics"] = {
311455,
},
["Roaring Blast"] = {
311456,
},
["Writ of Otherworldly Fortitude"] = {
311461,
},
["Writ of Otherworldly Battle Shouts"] = {
311462,
},
["Writ of Otherworldly Intellect"] = {
311463,
},
["Ace of Putrescence"] = {
311464,
},
["Two of Putrescence"] = {
311465,
},
["Three of Putrescence"] = {
311466,
},
["Four of Putrescence"] = {
311467,
},
["Five of Putrescence"] = {
311468,
},
["Six of Putrescence"] = {
311469,
},
["Seven of Putrescence"] = {
311470,
},
["Eight of Putrescence"] = {
311471,
},
["Ace of Repose"] = {
311474,
},
["Two of Repose"] = {
311475,
},
["Three of Repose"] = {
311476,
},
["Four of Repose"] = {
311477,
},
["Five of Repose"] = {
311478,
},
["Six of Repose"] = {
311479,
},
["Seven of Repose"] = {
311480,
},
["Eight of Repose"] = {
311481,
},
["Ace of Voracity"] = {
311483,
},
["Two of Voracity"] = {
311484,
},
["Three of Voracity"] = {
311485,
},
["Four of Voracity"] = {
311486,
},
["Five of Voracity"] = {
311487,
},
["Six of Voracity"] = {
311488,
},
["Seven of Voracity"] = {
311489,
},
["Eight of Voracity"] = {
311490,
},
["Voracious Haste"] = {
311491,
},
["Ace of the Indomitable"] = {
311492,
},
["Two of the Indomitable"] = {
311493,
},
["Three of the Indomitable"] = {
311494,
},
["Four of the Indomitable"] = {
311495,
},
["Five of the Indomitable"] = {
311496,
},
["Six of the Indomitable"] = {
311497,
},
["Seven of the Indomitable"] = {
311498,
},
["Eight of the Indomitable"] = {
311499,
},
["Clot Blood"] = {
311508,
},
["Coagulated Blood Burst"] = {
311509,
},
["Summon Ghosts"] = {
311511,
311515,
},
["[DNT] Germinating Spore"] = {
311514,
},
["Resuscitation"] = {
311518,
},
["Hit the Switch!"] = {
311519,
},
["Nightmarish Stare"] = {
311520,
311522,
311523,
},
["Seek And Destroy"] = {
311530,
311531,
311533,
311534,
311535,
311570,
},
["Summon MekkaT"] = {
311542,
},
["Flayed Soul Creature Cosmetics"] = {
311543,
},
["Rain of Blood"] = {
311544,
311545,
311546,
311547,
},
["Swinging Axe"] = {
311549,
343592,
343596,
343598,
343600,
343602,
},
["Fear the Void"] = {
311550,
311552,
},
["Combat Ping"] = {
311553,
311554,
431854,
436276,
459361,
},
["[DNT] Origination Protocol Image"] = {
311555,
},
["Madness: Volatile Intent"] = {
311557,
311560,
},
["Volatile Intent"] = {
311558,
311631,
311638,
},
["[DNT] Summon Minos Mobs"] = {
311559,
},
["[DNT] Summon Nikolon"] = {
311566,
351247,
},
["[DNT] Dummy Ping - Leave Area Trigger"] = {
311567,
},
["[DNT] Dummy Ping - Enter Area Trigger"] = {
311569,
},
["Waking Mekkatorque"] = {
311573,
},
["Monstrous Cleave"] = {
311574,
},
["Damaged Organ"] = {
311577,
},
["Invited"] = {
311578,
},
["[DNT] Personal Phase"] = {
311580,
315286,
321154,
350822,
},
["[DNT] Instantly Despawn Personal Phase"] = {
311582,
},
["[DNT] Force Nearby Players to Send Event"] = {
311585,
311588,
311590,
},
["[DNT] Send Event 02"] = {
311586,
},
["[DNT] Send Event 03"] = {
311587,
},
["[DNT] Send Event 04"] = {
311589,
},
["Void Orb Stalker Visual"] = {
311591,
},
["Void Orb Beam"] = {
311592,
},
["[DNT] Attack of the Dark Kyrian RTC - FTB"] = {
311593,
},
["Vessel of Horrific Visions"] = {
311594,
311597,
311599,
313708,
313710,
},
["[DNT] Attack of the Dark Kyrian RTC"] = {
311595,
},
["Coalescing Visions"] = {
311600,
},
["[DNT] Formation Selection"] = {
311601,
311604,
311605,
},
["Kill Credit -Latchpick Looted"] = {
311607,
},
["Kill Credit - Lens Looted"] = {
311608,
},
["Spawn Psychus"] = {
311609,
},
["Mind's Eye Stalker Transform"] = {
311610,
},
["Showing the Necropolis"] = {
311611,
323907,
},
["Abomination - Visual - Extra - Flies"] = {
311612,
},
["Abomination - Visual - Prop - Pirate Flag"] = {
311613,
},
["Abomination - Visual - Prop - Top Hat"] = {
311614,
},
["Abomination - Visual - Prop - Dash's Pack"] = {
311615,
},
["Expansion Choice - Alliance"] = {
311616,
},
["Deciphering Lens"] = {
311617,
311618,
311640,
},
["Mind's Eye Teleport"] = {
311621,
},
["Burning Torrent"] = {
311623,
311624,
311627,
},
["Repose Deck"] = {
311625,
333812,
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
["Throw Hefty Coin Sack"] = {
311630,
311635,
},
["Hefty Coin Sack"] = {
311633,
311644,
},
["Mysterious Eye"] = {
311636,
321044,
},
["Dread Wind"] = {
311639,
1258174,
1260720,
},
["Kill Credit: All Gorm Burrows Collapsed"] = {
311642,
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
["Swarming Mist"] = {
311648,
311730,
312546,
337043,
},
["Purify Stone"] = {
311651,
},
["Repair Focus"] = {
311653,
},
["Summon Gorm Matriarch"] = {
311658,
312446,
},
["Swallowed Whole"] = {
311659,
},
["Gorm Matriarch Arrival"] = {
311662,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr)"] = {
311665,
},
["Cancel Shortcut Summon (DNT)"] = {
311669,
344030,
397930,
},
["Summon Dragon Flight"] = {
311670,
397925,
},
["Shortcut Summon (DNT)"] = {
311671,
311779,
311874,
344033,
397926,
},
["Cancel Vehicle Shortcut (DNT)"] = {
311673,
344031,
397929,
},
["Plagueborn Slime"] = {
311675,
311676,
312833,
},
["Dragon Aid"] = {
311677,
397924,
},
["Nexus Teleport Scroll"] = {
311678,
},
["Cultist Boss - Arena Visuals"] = {
311679,
},
["Tirisfal Camp Scroll"] = {
311681,
},
["Order Search"] = {
311682,
311735,
311739,
323388,
323419,
340772,
340809,
340810,
340820,
340821,
},
["Rune Guardian"] = {
311683,
311693,
},
["Rune Visual Zap"] = {
311684,
},
["Soul Keeper's Column"] = {
311688,
},
["Soul Keeper's Spire"] = {
311689,
},
["Skyjump to Tirisfal Glades"] = {
311694,
311695,
},
["Installing Lattice"] = {
311702,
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
["Instructing..."] = {
311710,
},
["Blasted Lands Scroll"] = {
311711,
311800,
},
["Elwynn Forest Scroll"] = {
311712,
},
["Repurposed Plague"] = {
311713,
},
["Kill Credit - 1st Portal"] = {
311717,
321816,
},
["Take the City"] = {
311718,
},
["Escort Failed"] = {
311719,
},
["Abomination - Visual - Prop - Tea Table"] = {
311720,
},
["Plague Refuse"] = {
311723,
},
["Battlefield Commendation"] = {
311724,
},
["Grant Elixir"] = {
311725,
},
["Fly to Shield Hill (DNT)"] = {
311728,
311729,
},
["Shield Hill Teleport (DNT)"] = {
311737,
},
["Ride Hippogryph (DNT)"] = {
311740,
311741,
311742,
311751,
},
["Hearth to Uther's Tomb"] = {
311749,
},
["Empowered Flying [DNT]"] = {
311752,
},
["Empowered Flying - Moving Fast [DNT]"] = {
311753,
},
["Tracking Off"] = {
311754,
311968,
},
["Tracking On"] = {
311755,
311971,
},
["Approaching"] = {
311756,
},
["Warning: Rumbling"] = {
311757,
},
["Trap Self [DNT]"] = {
311762,
317352,
319710,
319929,
},
["House Briarbane"] = {
311768,
},
["Sanity Gain"] = {
311776,
},
["House Primrose"] = {
311781,
},
["House Darkvein"] = {
311782,
},
["House Sourwine"] = {
311783,
},
["House Duskmire"] = {
311784,
},
["House Sinfang"] = {
311785,
},
["Dumping Maggots"] = {
311786,
},
["Twigin's Vehicle One Enter"] = {
311787,
},
["Shrink and regrow (1 sec)"] = {
311790,
},
["Daisy Movement Aura"] = {
311793,
},
["Twigin's Ride Aura"] = {
311795,
},
["Accuser Leaves the Crypt"] = {
311797,
},
["Karazhan Scroll"] = {
311798,
},
["Summon Maggot"] = {
311799,
},
["Helpful Advice"] = {
311801,
311802,
311803,
},
["[DNT] Summon Andira"] = {
311804,
312096,
},
["Hear the Announcement"] = {
311817,
},
["Gorm Matriarch Driven Back"] = {
311821,
312654,
312673,
},
["Corrupted Challenger's Bounty"] = {
311822,
311823,
311824,
311825,
311826,
},
["Track Gorm Matriarch"] = {
311827,
311965,
},
["Periodic Agony World State Puller"] = {
311828,
},
["80% Health"] = {
311833,
},
["70% Health"] = {
311834,
},
["60% Health"] = {
311835,
},
["Corrupted Combatant's Bounty"] = {
311838,
311839,
311840,
311841,
311842,
},
["FX Test Spell"] = {
311843,
},
["Corrupted Rival's Bounty"] = {
311844,
313403,
313405,
313407,
313411,
},
["Andira is Near"] = {
311846,
312097,
},
["Keeping the Candles Lit"] = {
311847,
},
["Purity Jug"] = {
311850,
311851,
},
["Summon Erazmin"] = {
311854,
},
["City Raid Crew"] = {
311855,
},
["Granary Jug"] = {
311857,
311858,
},
["Versatile Jewel Cluster"] = {
311859,
},
["Corrupted Elite Bounty"] = {
311860,
},
["Jade Jug"] = {
311861,
311862,
},
["Deadly Jewel Cluster"] = {
311863,
},
["Masterful Jewel Cluster"] = {
311864,
},
["Quick Jewel Cluster"] = {
311865,
},
["Versatile Jewel Doublet"] = {
311866,
},
["Straddling Jewel Doublet"] = {
311867,
},
["Deadly Jewel Doublet"] = {
311868,
},
["Masterful Jewel Doublet"] = {
311869,
},
["Revitalizing Jewel Doublet"] = {
311870,
325492,
},
["Quick Jewel Doublet"] = {
311871,
},
["Summon Li Li's Kite"] = {
311873,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - STR"] = {
311875,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - AGI"] = {
311876,
},
["9.x Jewelcrafting - Cut Prim Stat Gem - INT"] = {
311879,
},
["Deadly Laestrite Band"] = {
311880,
},
["Quick Laestrite Band"] = {
311881,
},
["Masterful Laestrite Band"] = {
311882,
},
["Versatile Laestrite Band"] = {
311883,
},
["Deadly Sinvyr Ring"] = {
311884,
},
["Quick Oxxein Ring"] = {
311885,
},
["Masterful Phaedrum Ring"] = {
311886,
},
["Versatile Solenium Ring"] = {
311887,
},
["Frisbee Throw"] = {
311889,
311922,
},
["Flexing"] = {
311890,
},
["Ready Up"] = {
311891,
},
["[DNT] Demi Lich Minigame Tracking Aura"] = {
311892,
},
["Void Scarred"] = {
311893,
311912,
311986,
1244642,
},
["Remove a Stack of Demi Lich Minigame Tracking Aura"] = {
311894,
},
["Set Dressing 1"] = {
311895,
},
["Trigger Remove Candle"] = {
311896,
},
["Hearth to Moonglade"] = {
311897,
},
["Light Candle"] = {
311899,
1266697,
},
["Kill Credit: Gorm Matriarch Final Found"] = {
311900,
},
["Gunn's Favor"] = {
311901,
},
["Deadly Laestrite Choker"] = {
311902,
},
["Quick Laestrite Choker"] = {
311903,
},
["Masterful Laestrite Choker"] = {
311904,
},
["Versatile Laestrite Choker"] = {
311905,
},
["Deadly Sinvyr Necklace"] = {
311906,
},
["Quick Oxxein Necklace"] = {
311907,
},
["Masterful Phaedrum Necklace"] = {
311908,
},
["Versatile Solenium Necklace"] = {
311909,
},
["Set Dressing 2"] = {
311910,
},
["Set Dressing 3"] = {
311911,
},
["Despawn All Souls"] = {
311913,
},
["Listening"] = {
311915,
374669,
374953,
375008,
},
["Fly to Mistmantle (DNT)"] = {
311917,
311918,
},
["Applaud!"] = {
311927,
},
["Mass Prospect Laestrite"] = {
311948,
},
["Mass Prospect Solenium"] = {
311949,
},
["Mass Prospect Oxxein"] = {
311950,
},
["Mass Prospect Phaedrum"] = {
311951,
},
["Mass Prospect Sinvyr"] = {
311952,
},
["Mass Prospect Elethium"] = {
311953,
},
["[DNT] Track Gorm Matriarch"] = {
311955,
},
["Fly to Lea Stonepaw (DNT)"] = {
311956,
311958,
},
["[DNT] Tracking Off"] = {
311961,
},
["[DNT] Tracking On"] = {
311962,
},
["Shadowlands Jewelcrafting"] = {
311967,
311969,
},
["Cancel All Tracking"] = {
311974,
},
["Bound Soul: Kael'thas [DNT]"] = {
311978,
},
["Anchor of Sanity"] = {
311980,
311983,
311987,
},
["Teleport To Current Target [DNT]"] = {
311982,
400070,
1314439,
1314443,
},
["Learn Zen Pilgrimage (DNT)"] = {
311988,
},
["Open Vision"] = {
311992,
311996,
},
["Kill Credit: Foreman Magrok confronted"] = {
311994,
},
["Expansion Choice - Horde"] = {
311997,
343923,
},
["Thorn in Paw"] = {
311999,
312006,
312011,
},
["Ritual Crew [DNT]"] = {
312000,
},
["Summon: The Accuser [DNT]"] = {
312002,
312074,
},
["Summon: Ritualist 1 [DNT]"] = {
312004,
},
["Summon: Ritualist 2 [DNT]"] = {
312005,
},
["Run Away"] = {
312007,
1271950,
1276984,
},
["Maintain Summon: Soul 3 [DNT]"] = {
312009,
},
["Summon Soul 2 [DNT]"] = {
312012,
},
["Summon Soul 3 [DNT]"] = {
312013,
},
["[DNT] Trigger Larion"] = {
312016,
},
["Removing Thorn"] = {
312018,
},
["Maintain Summon: Soul 2 [DNT]"] = {
312020,
},
["Summon Soul 1 [DNT]"] = {
312021,
},
["Summon Soul 4 [DNT]"] = {
312022,
},
["Maintain Summon: Soul 4 [DNT]"] = {
312023,
},
["Void-Scarred Toad"] = {
312029,
},
["Void-Scarred Pup"] = {
312030,
},
["Portal to Wandering Isles"] = {
312037,
},
["Carrying a Rock"] = {
312038,
344408,
},
["Loyal to Sylvanas"] = {
312041,
},
["Standing with Saurfang"] = {
312042,
},
["One Horde"] = {
312043,
},
["Participating in Rituals [DNT]"] = {
312045,
},
["Q04 Complete [DNT]"] = {
312046,
},
["Hand Over Rock"] = {
312047,
},
["Summon: Ritualist 3 [DNT]"] = {
312048,
},
["Nomi's Vintage"] = {
312049,
312055,
},
["Deliver Power"] = {
312052,
},
["Clear Mekka Wake"] = {
312059,
},
["Activate Genny"] = {
312060,
},
["Venthyr Ritualist Disguise"] = {
312061,
312062,
312064,
},
["Faerie Punishment"] = {
312063,
},
["Venthyr Ritualist Disguise [DNT]"] = {
312065,
},
["Masking Identity"] = {
312066,
},
["Judgment Ritual Crew [DNT]"] = {
312067,
},
["Summon: Soul [DNT]"] = {
312068,
},
["Summon: Inquisitor Traian [DNT]"] = {
312069,
},
["Summon: Judge 1 [DNT]"] = {
312070,
},
["Summon: Judge 2 [DNT]"] = {
312071,
},
["Summon: Judge 3 [DNT]"] = {
312072,
},
["Summon: Judge 4 [DNT]"] = {
312073,
},
["Q05 Complete [DNT]"] = {
312076,
},
["Abomination - Visual - Extra - Back Hooks"] = {
312081,
},
["Bone Cargo"] = {
312082,
},
["[DNT] Dismiss Andira"] = {
312092,
},
["Azshara Shackle Visuals"] = {
312094,
},
["Tasty Morsel"] = {
312099,
312311,
312316,
458068,
},
["Azshara Collision"] = {
312100,
312103,
},
["Taxi Nodes (DNT)"] = {
312112,
395968,
},
["Cancel Take City"] = {
312115,
},
["Condemning"] = {
312122,
},
["Intercession"] = {
312123,
391054,
428227,
461622,
1270818,
1270841,
},
["The Eternal Barrier"] = {
312129,
312137,
312138,
312139,
312140,
312141,
312143,
312144,
312145,
312146,
312147,
312148,
},
["Port to Necropolis Roof"] = {
312132,
},
["Port to Necropolis Command"] = {
312134,
},
["Defunct"] = {
312142,
},
["Holding Bone Spike"] = {
312150,
},
["Speech Heard"] = {
312151,
},
["Combat Phase Aura Two"] = {
312152,
},
["Forbidden Transformation"] = {
312154,
},
["Shattered Ego"] = {
312155,
315664,
315672,
315675,
319015,
},
["Cosmetic - Possessed Fae State"] = {
312156,
320814,
},
["Ashjra'kamas, Shroud of Resolve"] = {
312157,
312158,
312227,
312231,
312232,
312234,
317428,
},
["Affirming"] = {
312159,
},
["Summon Ismini"] = {
312161,
313482,
},
["Ride Bomber"] = {
312163,
},
["Cancel Bomber"] = {
312164,
},
["Cancel Aura [DNT]"] = {
312167,
317759,
334038,
335739,
336817,
337941,
343992,
347100,
354515,
368153,
381892,
384635,
392829,
400567,
400828,
406568,
408020,
409543,
412763,
413362,
418470,
421185,
430701,
433994,
446653,
448081,
450159,
453360,
454716,
454858,
463692,
465542,
467126,
467871,
468404,
472577,
1214497,
1215179,
1224272,
1224292,
1224358,
1228191,
1228269,
1228270,
1228271,
1232339,
1235673,
1237161,
1240307,
1240496,
1240548,
1240752,
1241645,
1246741,
1250070,
1288971,
},
["Kernel of E-Steam"] = {
312169,
},
["Say Goodbye [DNT]"] = {
312170,
},
["Halls of Origination Image"] = {
312171,
316265,
},
["Opened Crypt For Quest [DNT]"] = {
312172,
},
["Atonement Crypts"] = {
312173,
},
["Dark Heartbeat"] = {
312174,
312183,
},
["[INTERNAL, DNT] Mana Full"] = {
312177,
},
["[INTERNAL, DNT] Mana None"] = {
312179,
},
["Check For Key [DNT]"] = {
312180,
312181,
},
["Twigin - Ping"] = {
312184,
},
["Destroy All Atonement Crypt Keys [DNT]"] = {
312185,
},
["Darkened Heart"] = {
312186,
},
["Twigin's Vehicle Two Enter"] = {
312187,
},
["Summon: Crypt Reward Quest [DNT]"] = {
312188,
},
["Void Orb Impact Cosmetic"] = {
312191,
},
["Twigin Ride"] = {
312192,
312195,
312238,
323349,
334617,
353176,
},
["Ritual of the Fearless"] = {
312193,
},
["[DNT] Flyover/Crowd Client Scene"] = {
312197,
},
["Shackle the Unworthy"] = {
312202,
312940,
},
["Il'gynoth's Morass"] = {
312203,
312204,
},
["Wrathion Defeated Teleport"] = {
312206,
312245,
312259,
},
["Random Fear"] = {
312207,
},
["Anima Zipline"] = {
312208,
312219,
312247,
312254,
312255,
312256,
325926,
325931,
327505,
327506,
334231,
334241,
334244,
334250,
334313,
334317,
334351,
334354,
334357,
334358,
334362,
334363,
334405,
334420,
334421,
334422,
334423,
335018,
335022,
344448,
344461,
344463,
344493,
346169,
},
["Call of N'Zoth"] = {
312210,
},
["Nose For Trouble"] = {
312215,
},
["[DNT] Fade In"] = {
312217,
319584,
1281759,
},
["Witness"] = {
312218,
313036,
313037,
},
["Guard Defeated Credit"] = {
312221,
},
["[DNT] Leave Area Trigger"] = {
312223,
},
["Fallen Servants: Therum Deepforge"] = {
312226,
},
["Fallen Servants: Slavemaster Ul'rok"] = {
312228,
},
["Fallen Servants: Overlord Shaw"] = {
312229,
},
["Fallen Servants: Magister Umbric"] = {
312230,
},
["Send Event: Build Temel [DNT]"] = {
312235,
},
["Summon Maggots"] = {
312236,
312240,
313134,
},
["Complete: Cast Other Spells [DNT]"] = {
312239,
},
["Twigin"] = {
312241,
323350,
334619,
353178,
},
["The Mist"] = {
312242,
},
["Amber Casing"] = {
312243,
},
["Amber Hibernation"] = {
312248,
312249,
},
["Inside Carapace (P2-P3 Right Side)"] = {
312250,
},
["Inside Carapace (P2-P3 Left Side)"] = {
312251,
},
["Smoke Shroud"] = {
312266,
},
["Choked by Smoke"] = {
312267,
},
["Search Corpse"] = {
312269,
},
["Activating Mirror"] = {
312270,
},
["Kill Credit - Necropolis Activated"] = {
312309,
},
["Inside Carapace (P2-P3 Center)"] = {
312312,
},
["Control Location - Reset 1"] = {
312314,
},
["Summon Pet: Grenich"] = {
312317,
},
["Shadow Creature"] = {
312318,
},
["Summon Pet: Grond"] = {
312319,
},
["Hatchling Slash"] = {
312320,
},
["Scouring Tithe"] = {
312321,
312379,
312397,
312420,
312956,
314462,
},
["Coalesce Anima"] = {
312324,
312608,
312609,
312612,
},
["Goal Void Portal"] = {
312326,
},
["Uncontrollably Ravenous"] = {
312329,
},
["Mirror Teleport: House"] = {
312330,
},
["Slimy Residue"] = {
312332,
359779,
},
["Deepening Madness"] = {
312333,
},
["Chain of Command"] = {
312334,
312335,
},
["South Voidwoken Soak"] = {
312337,
},
["Shade Essence-Lure"] = {
312340,
312341,
},
["Wailing Pendant"] = {
312342,
312343,
},
["Shared: Mirror Visuals [DNT]"] = {
312344,
},
["Mirror Teleport: Tower"] = {
312345,
},
["Explosive Shell"] = {
312347,
312349,
312350,
470925,
470930,
470953,
470954,
},
["King Talk"] = {
312348,
},
["Voidwoken Soak Visual Area Trigger"] = {
312351,
},
["Voidwoken Soak Visuals"] = {
312352,
},
["Soultrapped"] = {
312353,
312357,
},
["Bear Spirit"] = {
312355,
},
["Near Death"] = {
312356,
1250012,
1253905,
},
["Voidwoken Soaks"] = {
312358,
},
["West Voidwoken Soak"] = {
312359,
},
["East Voidwoken Soak"] = {
312361,
},
["Trap Visuals [DNT]"] = {
312362,
315506,
},
["Mirror Teleport: Moat"] = {
312366,
},
["Mirror Teleport: House (From Moat)"] = {
312369,
},
["Make Camp"] = {
312370,
},
["Evil Aura"] = {
312371,
},
["Summon Pet: Gorger"] = {
312373,
},
["Cancel Stun"] = {
312375,
},
["Chained (Devourer) [DNT]"] = {
312377,
},
["Ping Escort"] = {
312387,
},
["Create Assassins"] = {
312389,
312391,
316929,
},
["Ceiling Cling"] = {
312395,
},
["[DNT] Ping Summon"] = {
312396,
363312,
415786,
444809,
444814,
1249103,
1249150,
1249275,
1249289,
},
["Voidwoken Soak Missile Effect"] = {
312399,
},
["Battle Pet - Generic - Jump Charge Forward [DNT]"] = {
312405,
},
["Leaping Maul"] = {
312407,
312410,
1258460,
1258461,
1258462,
1258463,
1258464,
},
["Anima Core"] = {
312412,
},
["Cancel Soaked Voidwoken"] = {
312416,
},
["Hauling"] = {
312417,
},
["Soul-Devouring Howl"] = {
312419,
},
["Group Conversation: Ritual 1"] = {
312421,
325566,
},
["Group Conversation: Ritual 2"] = {
312422,
325567,
},
["Rummage Your Bag"] = {
312425,
},
["Venthyr Rituals"] = {
312427,
},
["Test Blindness"] = {
312429,
},
["[DNT] Fog FX"] = {
312432,
},
["Cancel: Venthyr Ritualist Disguise [DNT]"] = {
312433,
},
["Mirror Teleport: Cathedral Crypts (to Crypts)"] = {
312435,
},
["Summon Kota"] = {
312437,
312439,
},
["Inquisitor's Gaze"] = {
312438,
386344,
386401,
386402,
386448,
386454,
388067,
388068,
},
["Summon Sha'lor"] = {
312440,
312441,
},
["[DNT] Override Anims"] = {
312442,
},
["[DNT] Yellow Aura"] = {
312445,
},
["[DNT] Friendly Shader + Threat Increase"] = {
312449,
359209,
},
["[DNT] Hostile Shader"] = {
312450,
},
["Cancel Swallowed Whole"] = {
312452,
312453,
},
["Maleficent Transformation"] = {
312455,
},
["Vicious Weapon"] = {
312457,
},
["Improving"] = {
312458,
},
["Reclaim"] = {
312459,
360115,
360965,
361580,
362052,
364966,
365970,
365973,
365974,
368684,
368691,
368692,
},
["Bush Cling"] = {
312460,
},
["[DNT] Praetor Transform"] = {
312462,
},
["Escape (DNT)"] = {
312463,
325531,
},
["Stone Tier 2"] = {
312465,
},
["Cosmetic Zap Test"] = {
312471,
},
["Eye Tentacle"] = {
312474,
},
["Blood of Ny'alotha"] = {
312485,
},
["Recurring Nightmare"] = {
312486,
},
["[DNT] Goliath Transform"] = {
312487,
},
["As Themselves"] = {
312489,
},
["Scorching Blister"] = {
312490,
312541,
312698,
313959,
},
["[DNT] Mirror Image Spawn + Shader"] = {
312495,
},
["[DNT] Piing Tol'Vir"] = {
312501,
},
["Captured Cudgelface"] = {
312503,
},
["Summon Ravenous Mite"] = {
312505,
},
["Conversation Music [DNT]"] = {
312506,
},
["Cudgelface Run"] = {
312507,
},
["[DNT] Pheromone Trail Engaged"] = {
312509,
},
["[DNT] Covered in Pheromones"] = {
312510,
},
["Sonic Attack"] = {
312511,
312512,
312513,
},
["Covered in Pheromones"] = {
312514,
312579,
312581,
312663,
312664,
312665,
312667,
312668,
312669,
384066,
},
["Amber-Laced Venom"] = {
312516,
312517,
},
["N'Zoth"] = {
312521,
316763,
},
["Ping - Nit"] = {
312525,
},
["Void Line Attack"] = {
312527,
},
["Infused Flesh"] = {
312532,
312598,
},
["Runic Etchings"] = {
312533,
312536,
},
["Hungering Anima"] = {
312535,
312538,
312539,
},
["[DNT] Void Channel Omni"] = {
312540,
},
["[DNT] Void Channel Directed"] = {
312543,
},
["Symbiotic Essence"] = {
312547,
312610,
},
["Satchel of the Hunt"] = {
312549,
312604,
312606,
313068,
313069,
348041,
348042,
357815,
357816,
359122,
},
["Unnatural Claws"] = {
312552,
312601,
313012,
},
["Blasphemous Ceremony"] = {
312560,
312619,
},
["Concentrated Venom"] = {
312568,
312584,
312587,
},
["Anima Scales"] = {
312586,
},
["Bitten Hand"] = {
312590,
},
["Breath of the Void"] = {
312591,
},
["Good Dog"] = {
312592,
},
["Dust in the Stormwind"] = {
312593,
},
["Visions Mastery"] = {
312594,
},
["Change Scenario Step"] = {
312599,
},
["Ambience (DNT)"] = {
312605,
},
["Summon Orb"] = {
312611,
312613,
313025,
1217016,
},
["Void Energies"] = {
312614,
1245067,
},
["Summoned Void Orb"] = {
312615,
},
["Cancel All Pheromone Stacks"] = {
312618,
},
["In Hall of Beasts"] = {
312623,
},
["Pool of Muck"] = {
312627,
312634,
312635,
312636,
},
["Muck"] = {
312630,
312657,
312660,
},
["Carrying a Automaton"] = {
312639,
},
["Begin Act 1, Xavius"] = {
312641,
},
["Revel in Violence"] = {
312643,
312647,
},
["Ravenous Swarm"] = {
312645,
427028,
443507,
443509,
444301,
1234826,
1234827,
1234833,
1250079,
},
["Begin Act 2, Gul'dan"] = {
312651,
},
["[DNT] Ping Slime"] = {
312652,
},
["[DNT] Hungering"] = {
312653,
},
["Hop Down"] = {
312655,
},
["[DNT] Standing Army"] = {
312656,
},
["[DNT] Emberward Lightbeam"] = {
312659,
},
["Soulbreak"] = {
312666,
},
["Stygian Victuals"] = {
312670,
312671,
312672,
},
["Begin Act 3, Kil'jaeden"] = {
312675,
},
["Howling Blizzard"] = {
312676,
354198,
354206,
354208,
354212,
354529,
359397,
362494,
362495,
362499,
362893,
362898,
},
["Horrifying Bolt"] = {
312680,
},
["In Between Travel (old, do not use)"] = {
312689,
},
["N'Zoth's Blessing"] = {
312693,
},
["Stalwart Anima"] = {
312695,
312709,
},
["Cancel Ghost Wolf Summon"] = {
312704,
},
["Cancel Faun Summon"] = {
312705,
},
["Dispel Illusion Visual"] = {
312708,
},
["Call Flyer Swarm"] = {
312710,
},
["Call Flyer Swarm Group 2"] = {
312711,
},
["[DNT] Ping Captive"] = {
312713,
1223335,
},
["Cosmetic - Wear Blindfold"] = {
312719,
},
["Void Tentacle"] = {
312720,
473288,
},
["Psychic Reverberations"] = {
312721,
312741,
},
["Replica of Knowledge"] = {
312725,
312764,
312768,
312770,
313046,
313921,
313922,
},
["[DNT] Generic Life Burden Shader"] = {
312726,
},
["[DNT] Create Conversation: Speak to Fotima"] = {
312728,
},
["Summon Void Tentacle"] = {
312729,
312730,
},
["Discharge (DNT)"] = {
312731,
},
["The Formless Void"] = {
312734,
312793,
312794,
312795,
312796,
},
["Begin Act 4, Argus"] = {
312736,
},
["Invitation of the Master"] = {
312740,
},
["Forge Letter [DNT]"] = {
312746,
},
["Call Nightmare"] = {
312747,
},
["Residual Anima"] = {
312748,
},
["Unburden"] = {
312749,
314342,
321046,
321052,
321054,
333724,
333751,
333756,
333757,
348559,
},
["Draw Nightmare"] = {
312750,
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
["PH Phalynx"] = {
312756,
},
["PH Epic Phalynx"] = {
312758,
},
["Dreamlight Runestag"] = {
312759,
},
["[DNT] Kill Credit: Assist Helene"] = {
312760,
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
["Symbiotic Presence"] = {
312771,
312773,
312774,
312775,
312915,
313917,
313918,
313919,
313920,
319943,
},
["Gilded Prowler"] = {
312772,
342334,
},
["Chittering Animite"] = {
312776,
},
["Silvertip Dredwing"] = {
312777,
},
["Mass Hysteria"] = {
312778,
},
["[DNT] Ring Bell Large"] = {
312780,
},
["Cancel Feign Death"] = {
312781,
},
["Convergence"] = {
312782,
312784,
},
["Cosmetic - Levitate Books - Breakable (Venthyr)"] = {
312786,
},
["Holding Platter"] = {
312791,
},
["Sludge lob"] = {
312792,
312819,
312850,
},
["[DNT] Ring Bell Medium"] = {
312797,
},
["[DNT] Ring Bell Small"] = {
312798,
},
["[DNT] Despawn Clones"] = {
312800,
403354,
418822,
},
["[DNT] Maw Teleport"] = {
312801,
312802,
},
["Fire ze Missile!"] = {
312803,
},
["Fragmentation"] = {
312808,
312809,
312818,
336398,
377628,
377634,
401152,
},
["Disconnect from Tirna Vaal"] = {
312812,
},
["Selfless Sacrifice"] = {
312813,
},
["Aerial Mail"] = {
312817,
},
["Sludge Lob"] = {
312821,
},
["[DNT] Eject"] = {
312823,
312825,
343542,
},
["[DNT] Mograine Ping"] = {
312829,
},
["[DNT] Chuain Ping"] = {
312834,
},
["Sifted Loot"] = {
312835,
312837,
312838,
},
["Anamnestic Memories"] = {
312840,
312841,
312847,
312851,
312852,
312853,
},
["[DNT] Life Burden Channel"] = {
312846,
},
["Cosmetic - UseStanding Breakable (Anima)"] = {
312848,
},
["Concentric Reverberations"] = {
312854,
312856,
312857,
312858,
312860,
},
["Searching Mailbox"] = {
312859,
312881,
},
["[DNT] Generic Life Burden Shader (Large Creatures)"] = {
312861,
},
["Dunmira Deteriorates"] = {
312864,
312865,
},
["Cataclysmic Flames"] = {
312866,
312873,
313789,
},
["Flames of Insanity"] = {
312867,
313793,
319353,
},
["Summon Drones Periodic"] = {
312868,
},
["Summon Drones"] = {
312869,
1285810,
},
["[DNT] Out of Combat"] = {
312870,
},
["[DNT] In Combat"] = {
312871,
312938,
},
["Bubbling Sludge"] = {
312874,
},
["Kill Credit: Portal Summons"] = {
312876,
},
["Dispel Effects"] = {
312877,
},
["Bubbling Sludge - Ping"] = {
312878,
},
["Maintain Summons: Taxi"] = {
312880,
},
["Summon: Taxi"] = {
312882,
},
["Skeleton Pinkie"] = {
312890,
},
["Trigger Self and Plagueborn Slime"] = {
312892,
},
["[DNT] Observer Base"] = {
312894,
},
["Mastercraft"] = {
312896,
},
["Volatile Augury"] = {
312897,
312901,
312902,
},
["[DNT] Abandon Spell"] = {
312898,
319586,
},
["[DNT] Void Channel Epic"] = {
312903,
},
["[DNT] Send Event: Stop 01"] = {
312904,
},
["[DNT] Send Event: Stop 02"] = {
312905,
},
["[DNT] Send Event: Stop 03"] = {
312906,
},
["Work in Progress"] = {
312907,
},
["Emergency Failsafe"] = {
312916,
313010,
396112,
396114,
},
["Escort Steward"] = {
312918,
},
["Conversation - Alleria & Arator - Player Enters Cathedral"] = {
312921,
},
["Combat Analysis"] = {
312923,
313424,
},
["Hyper Organic Light Originator"] = {
312924,
313514,
313531,
313535,
317121,
317730,
351978,
351985,
},
["Fake Xavius Credit [DNT]"] = {
312925,
},
["In the Spotlight"] = {
312926,
},
["Act 1, Begin!"] = {
312929,
},
["Act 1 ongoing [DNT]"] = {
312935,
},
["Cancel Xavius Exclusion Aura [DNT]"] = {
312937,
},
["Tentacle Spawn"] = {
312939,
},
["Act 2 ongoing [DNT]"] = {
312943,
},
["Vehicle Aura [DNT]"] = {
312944,
},
["Act 2, Begin!"] = {
312945,
},
["Fake Gul'dan Credit [DNT]"] = {
312948,
},
["Cancel Gul'dan Exclusion Aura [DNT]"] = {
312949,
},
["Boon of the Ascended"] = {
312953,
325013,
},
["Echoing Reprimand"] = {
312954,
323547,
323558,
323559,
323560,
354835,
354838,
375912,
375913,
375914,
375915,
375916,
385616,
394136,
394138,
394140,
440333,
470669,
470671,
470672,
},
["Revelation of the Lost"] = {
312958,
},
["Act 3 ongoing [DNT]"] = {
312959,
},
["Act 3, Begin!"] = {
312960,
},
["Cancel Kil'jaeden Exclusion Aura [DNT]"] = {
312961,
},
["Fake Kil'jaeden Credit [DNT]"] = {
312962,
},
["A Gift"] = {
312963,
},
["Absorbant Slime"] = {
312967,
312968,
312971,
},
["Act 4, Begin!"] = {
312969,
},
["Act 4 ongoing [DNT]"] = {
312970,
},
["Cancel Argus Exclusion Aura [DNT]"] = {
312972,
},
["Might of the Sun"] = {
312973,
},
["Fake Argus Credit [DNT]"] = {
312974,
},
["Extinguished Soul"] = {
312975,
},
["My Island"] = {
312976,
},
["Taking a Bow"] = {
312977,
},
["Freed Soul"] = {
312980,
323862,
326285,
326289,
326290,
326291,
},
["Take a Bow!"] = {
312981,
},
["Summon: Mite [DNT]"] = {
312982,
},
["Prisoner Cart"] = {
312984,
},
["Collar of Teeth"] = {
312985,
312986,
},
["Mind's Eye Backing"] = {
312989,
},
["Carrying Forbidden Tomes"] = {
312993,
},
["[DNT] Add Covenant Ability"] = {
312994,
},
["Interact Forbidden Books [DNT]"] = {
312995,
},
["Nightmare Empowered"] = {
312996,
},
["Drop Forbidden Tomes"] = {
312997,
},
["Unstable Nightmare"] = {
313002,
313003,
313077,
313109,
313133,
316035,
},
["Ping Self - At Library [DNT]"] = {
313005,
},
["[DNT] Grant Covenant Ability"] = {
313006,
},
["Hatched Chrysalis Placed"] = {
313013,
},
["Fiery Beak"] = {
313014,
},
["Recently Failed"] = {
313015,
},
["Summoned Solar Orb"] = {
313018,
},
["Solar Explosion"] = {
313021,
},
["Summon Solar Orb"] = {
313023,
313028,
},
["Flash Fangs"] = {
313026,
},
["Spit Anima"] = {
313031,
},
["Deteriorating"] = {
313032,
313038,
},
["Void Portal Despawn"] = {
313034,
412726,
},
["Witnessed"] = {
313043,
},
["[DNT] Ritual"] = {
313044,
313969,
382269,
},
["Summon Primrose"] = {
313047,
313313,
347735,
},
["Maintain Summon: Primrose"] = {
313048,
},
["Brazier Anima Visual [DNT]"] = {
313049,
},
["World Smash"] = {
313050,
313051,
},
["Faerie's Blessing"] = {
313053,
},
["Camp Location"] = {
313055,
},
["Faerie Wings"] = {
313056,
331311,
331325,
},
["Anima Lure"] = {
313058,
},
["Anima Lure: Set World State [DNT]"] = {
313059,
},
["Carrying Remnant of Light"] = {
313064,
},
["Light Impalement"] = {
313065,
},
["Elya Talks"] = {
313070,
},
["Idee Talks"] = {
313071,
},
["Pegi Talks"] = {
313072,
},
["Quimby Talks"] = {
313073,
},
["Flouresce Talks"] = {
313074,
},
["Stuard Talks"] = {
313075,
},
["Summon Marrowbore King"] = {
313076,
},
["Maintain Pod"] = {
313078,
},
["Pod Home"] = {
313080,
},
["Sun's Retribution"] = {
313081,
},
["Solar Burst"] = {
313082,
},
["Zone Yell [DNT]"] = {
313083,
},
["Swarm Attack"] = {
313084,
313086,
},
["Torment in a Jar"] = {
313087,
},
["Unleashed Agony"] = {
313088,
},
["Explosion of Agony"] = {
313089,
},
["Carrying Spike"] = {
313098,
},
["[DNT] Periodic Ping Self"] = {
313099,
313100,
},
["Poisonous Sting"] = {
313105,
313616,
1296003,
},
["Healing Vial"] = {
313110,
317821,
},
["Carry Aspirant Tray With Tiny Fruit Pile"] = {
313115,
328847,
},
["[DNT] Carry Crate Dynamic"] = {
313120,
},
["Fighting the Mask"] = {
313122,
},
["Carry Anima Canister"] = {
313123,
323986,
},
["Control Point Flags"] = {
313126,
},
["Abomination - Visual - Extra - Maps"] = {
313127,
},
["Mindless"] = {
313129,
313935,
},
["Spawn Hammer"] = {
313138,
},
["Forgeflame"] = {
313140,
313141,
313146,
},
["Cacaphonous Strike"] = {
313143,
313144,
313145,
},
["\"Always Room for Improvement\" - On Arrival Conversation"] = {
313147,
},
["Obsidian Claw"] = {
313148,
313162,
313194,
318476,
},
["Healing Rays"] = {
313151,
313152,
313153,
313154,
},
["Glittering Abyssal Conch"] = {
313157,
313158,
},
["Tank Strike Energy Cost"] = {
313159,
},
["Carry Aspirant Tray With Clamps"] = {
313163,
},
["Disable Hard Mode"] = {
313164,
},
["Run (Anim Replacement)"] = {
313165,
},
["Spontaneous Fury"] = {
313168,
313171,
313188,
},
["Hardened Core"] = {
313175,
},
["Invoke Doubt"] = {
313177,
329435,
},
["Conversation: Escort Start [DNT]"] = {
313178,
376645,
},
["[DNT] Skybox"] = {
313179,
328755,
},
["Conversation: Animate Warg [DNT]"] = {
313180,
},
["\"Eyes Are On You\" Accept Conversation"] = {
313181,
},
["Synaptic Shock"] = {
313182,
313184,
319309,
},
["Conversation: View Asylum [DNT]"] = {
313183,
},
["Conversation: Enter Camp [DNT]"] = {
313185,
},
["In Ambush Phase"] = {
313192,
313214,
},
["Resilient Synapses"] = {
313195,
318193,
},
["Cancel All Maw Ambush Auras"] = {
313196,
},
["Exanimus Orb"] = {
313197,
313202,
313205,
},
["Hysterical Outburst"] = {
313199,
},
["Intangible Illusion"] = {
313208,
},
["Surging Images"] = {
313210,
313215,
},
["Masochistic"] = {
313211,
313212,
},
["Overconfident"] = {
313216,
313217,
},
["Rebels on the Road"] = {
313218,
},
["[DNT] Clear Buff Bot Buffs"] = {
313221,
},
["Group Warning: Theotar Disappears [DNT]"] = {
313223,
},
["Decaying Wound"] = {
313227,
},
["Terror of the Deep"] = {
313231,
313241,
313242,
313244,
},
["Force Target's Party to Cast Spell Points 0 [DNT]"] = {
313234,
344778,
},
["Cloak Rank [DNT]"] = {
313236,
313237,
313238,
1216620,
1216622,
},
["Images of Absolution"] = {
313239,
},
["Last Grasp"] = {
313246,
313272,
},
["Dark Imagination"] = {
313247,
315971,
315975,
315976,
315979,
},
["Creeping Madness"] = {
313250,
313253,
314413,
314414,
},
["Ride to Covenant Hall [DNT]"] = {
313256,
348393,
348394,
},
["Chest Installation"] = {
313257,
},
["Grave Touch"] = {
313259,
},
["Terror Energize"] = {
313262,
},
["Lost in a Nightmare"] = {
313263,
313266,
313268,
},
["Quilboar Sleep (DNT)"] = {
313265,
},
["Pain of the Past"] = {
313277,
313278,
},
["Hurled Void"] = {
313281,
313282,
},
["Fragment of Sanity"] = {
313284,
313285,
313305,
313306,
313307,
313315,
313316,
313322,
317892,
317893,
317895,
317913,
},
["Charge Placed"] = {
313289,
329601,
329602,
},
["Burned Bridge"] = {
313292,
313294,
313303,
},
["Summon Christy"] = {
313295,
313357,
},
["Maw Flames"] = {
313296,
},
["Summon Sapper"] = {
313297,
313302,
},
["Summon Mevix"] = {
313298,
313304,
},
["Kyrian Bombing Run"] = {
313299,
323021,
},
["Thing From Beyond"] = {
313301,
313321,
313333,
},
["Underhanded Punch"] = {
313311,
},
["Sapper Zap A"] = {
313314,
},
["Barrier Repulsion"] = {
313318,
},
["\"Eyes Are On You\" - On Arrival Conversation"] = {
313323,
},
["Freed Expedition Member (DNT)"] = {
313324,
325524,
},
["Inherit Mind"] = {
313326,
},
["Thing from Beyond - Invisibility"] = {
313327,
},
["Anima Javelin"] = {
313329,
313338,
352116,
352117,
},
["Grace of the Black Prince"] = {
313330,
},
["Sweeping Blow"] = {
313332,
317943,
345232,
352674,
},
["Teachings of Bastion"] = {
313335,
326532,
340757,
340835,
341085,
341168,
},
["Strike from Beyond"] = {
313336,
},
["Goblin Missile"] = {
313337,
313339,
313342,
313355,
},
["Carry Sinstone"] = {
313341,
313351,
340629,
},
["Carry Sinstone 02"] = {
313346,
},
["Covenant Ability"] = {
313347,
},
["Scroll Stalker"] = {
313350,
},
["Sapper Zap C"] = {
313354,
},
["Trigger Remove Synch"] = {
313356,
},
["Sapper Zap B"] = {
313358,
},
["Synchronize"] = {
313360,
},
["Mental Decay"] = {
313362,
313364,
313391,
313610,
313611,
375994,
},
["FX Test Beam"] = {
313366,
},
["Sapper Zap END"] = {
313371,
},
["X-Treme Heat Test"] = {
313372,
313393,
313394,
},
["Old Wounds (DNT)"] = {
313373,
},
["Flower Path [DNT]"] = {
313374,
},
["Break Rubble"] = {
313375,
},
["Swear Your Oath"] = {
313376,
},
["Face the Truth"] = {
313377,
313379,
},
["Swearing Oath"] = {
313378,
},
["Cancel Summon Faun"] = {
313384,
313385,
},
["Eldritch Scroll - Spawn Aura"] = {
313390,
},
["Unclaimed Vita"] = {
313395,
315972,
},
["X-Plosives Test"] = {
313396,
313401,
},
["Purifying Draught"] = {
313397,
},
["Unclaimed Void"] = {
313398,
315974,
},
["Unclaimed Nightmare"] = {
313399,
},
["Corrupted Duelist's Bounty"] = {
313412,
},
["Reactor HERE"] = {
313422,
},
["Exanimus Bolt"] = {
313423,
},
["Ping Primrose"] = {
313426,
313546,
313547,
313548,
313772,
},
["Face the Truth - Unfaced Truth Cover Aura"] = {
313427,
},
["Faceless Mask"] = {
313428,
},
["Unfaced Truth"] = {
313429,
313431,
},
["Kill Credit: Talk to Theotar If Have Guardian [DNT]"] = {
313432,
},
["Force Demon Creator's Party to Cast Conversation [DNT]"] = {
313434,
328616,
348418,
348420,
348422,
},
["Anima Exhaust"] = {
313439,
335158,
335159,
335160,
335161,
344421,
344422,
},
["Indomitable Shield"] = {
313440,
315090,
335574,
},
["Summon Cleavable Corruptor"] = {
313442,
},
["Reality"] = {
313443,
},
["Summon Acidic Aqir Cosmetics"] = {
313444,
},
["Ny'alotha Incursion"] = {
313445,
},
["Setting Stage [DNT]"] = {
313447,
},
["Realized Truth"] = {
313448,
},
["Weight of the World"] = {
313449,
},
["Fuseless Special"] = {
313450,
313451,
},
["Synchronizing"] = {
313452,
},
["Set Covenant: Kyrian"] = {
313455,
},
["Set Stage"] = {
313457,
},
["Portraying Sargeras"] = {
313458,
},
["Carrying Huge Sword [DNT]"] = {
313459,
},
["Fuseless Explosion"] = {
313462,
},
["Goblin Landmine Drone"] = {
313467,
},
["Faceless Masks"] = {
313471,
1233529,
1234356,
},
["BUG - MaintainAura on Debuff - B"] = {
313472,
},
["BUG - MaintainAura on Debuff - A"] = {
313473,
},
["Hoarfrost Immunity"] = {
313475,
317426,
},
["Goblin Blackjack"] = {
313476,
},
["Cancel: Sargeras Costume [ DNT]"] = {
313479,
},
["Bell Chime"] = {
313480,
},
["[DNT] Parachute Delay"] = {
313481,
400498,
},
["Glimmerdust"] = {
313483,
},
["[DNT] Generic - Dark Kyrian Beam Channel on Stalkers"] = {
313485,
},
["Calibrated Mawstone Used"] = {
313486,
},
["Void Hivemind Cosmetics"] = {
313488,
},
["[DNT] Unlock Assaults"] = {
313489,
313490,
},
["Poison Hivemind Cosmetics"] = {
313491,
},
["Mythic Tank Hit"] = {
313493,
},
["Ride Gryphon (DNT)"] = {
313495,
313496,
327263,
},
["SmaAash!"] = {
313497,
},
["Growing Uncertainty"] = {
313498,
313499,
},
["Tazing Field"] = {
313500,
},
["[DNT] Stoneshaper Ritual"] = {
313501,
},
["Whisper Test (DNT)"] = {
313502,
},
["Chime of Celerity"] = {
313506,
},
["Charged Orb"] = {
313507,
313508,
313509,
384651,
},
["Pre-Finale Conversation"] = {
313511,
},
["Chains of Regret"] = {
313512,
},
["[DNT] Break"] = {
313513,
315689,
},
["Chains of Solitude"] = {
313518,
},
["Anima Jump"] = {
313524,
313539,
},
["Tracking Shot"] = {
313526,
313527,
313528,
317173,
317176,
317387,
},
["Mesmerizing"] = {
313532,
313534,
313542,
},
["Stab the World"] = {
313536,
},
["Stab The World"] = {
313538,
},
["Arcane Burst (DNT)"] = {
313541,
},
["Cancel: Huge Sword [ DNT]"] = {
313543,
345711,
},
["Complete Spell"] = {
313545,
316667,
},
["Vantus Rune: Ra-Den the Despoiled"] = {
313549,
313550,
},
["Vantus Rune: Il'gynoth, Corruption Reborn"] = {
313551,
313552,
},
["Vantus Rune: Carapace of N'Zoth"] = {
313553,
313554,
},
["Vantus Rune: N'Zoth the Corruptor"] = {
313555,
313556,
},
["Portraying Nathanos"] = {
313557,
},
["Burning Teldrassil"] = {
313558,
313559,
},
["Ara'lon on the Move"] = {
313560,
},
["Cancel Ara'lon on the Move"] = {
313561,
313563,
},
["Dreadsaddle"] = {
313565,
},
["Hatred Core"] = {
313566,
313582,
},
["Piercing Vision of Corraph"] = {
313567,
313570,
},
["Dragon's Flight - Cover"] = {
313568,
},
["Dragon's Flight"] = {
313571,
},
["Soft-Souled Shoes"] = {
313572,
313573,
},
["Mawstone Purpose Found (Raid Warning)"] = {
313574,
},
["Start \"No Mawstone Unturned\""] = {
313575,
},
["Death-Triggered Anima Bomb"] = {
313576,
313578,
},
["Exit Marrowbore King"] = {
313577,
313617,
},
["Elysian Endurance"] = {
313579,
314226,
},
["Zeal of the Aspirant"] = {
313580,
314222,
},
["Ephemeral Tailwind"] = {
313581,
},
["Ogre Transformation"] = {
313583,
},
["Event Trigger"] = {
313584,
313585,
313586,
},
["Deplete Shields"] = {
313587,
},
["Spawn Manifestation"] = {
313588,
313589,
},
["Cancel: Nathanos Costume [ DNT]"] = {
313590,
},
["Pedestrian Equestrian"] = {
313591,
},
["Spawn Boss"] = {
313592,
313593,
},
["Powered by Azeroth(R)"] = {
313595,
},
["Trapped by Necromancy"] = {
313597,
},
["Ogre Transformation (DNT)"] = {
313598,
},
["Quest Offered"] = {
313602,
},
["Lost in a Book"] = {
313603,
},
["Toxic Stinger"] = {
313607,
},
["Leave Ny'alotha"] = {
313613,
},
["Regenerative Burst"] = {
313615,
},
["[DNT] Spire State VFX"] = {
313624,
},
["Necro Ritual"] = {
313626,
},
["Shredded Psyche - Aura"] = {
313627,
},
["Amber Bolt Volley"] = {
313632,
313936,
314321,
},
["Amber Fountain"] = {
313634,
313637,
313638,
},
["[DNT] Revendreth Anima Beam"] = {
313635,
328512,
},
["Psyche Shredder"] = {
313640,
313663,
},
["Aggressively Quick Frame Chosen"] = {
313644,
},
["Travel Durable Skeleton Chosen"] = {
313645,
},
["Specialized Hide Chosen"] = {
313646,
},
["Fixate on Ismini"] = {
313647,
},
["Mind-Numbing Nova"] = {
313652,
},
["[DNT] Summon Brutal LT"] = {
313653,
},
["Indomitable Hide Chosen"] = {
313654,
},
["Magnificent Skin Chosen"] = {
313655,
},
["Regenerative Frame Chosen"] = {
313656,
},
["Absorb Azerite"] = {
313657,
},
["Transcended Flesh Chosen"] = {
313658,
},
["Soul Devourer"] = {
313659,
313661,
},
["Garrick Ping (DNT)"] = {
313664,
},
["Shrapnel Shot"] = {
313665,
313666,
474310,
},
["[DNT] Dark Gateway"] = {
313668,
},
["Spirit of Wind"] = {
313670,
},
["[DNT] Dissolve In"] = {
313677,
1227552,
},
["Cancel: Horse Head Costume [ DNT]"] = {
313678,
},
["Sublime Equine"] = {
313679,
},
["Alaria Injured (DNT)"] = {
313682,
},
["[DNT] Stop Ping"] = {
313683,
},
["Summon Amber Shard"] = {
313685,
},
["[DNT] Resume Ping"] = {
313686,
},
["[DNT] Summon: Watcher Emil"] = {
313687,
313758,
},
["Entropic Echo"] = {
313688,
313689,
313692,
},
["[DNT] Despawn Units"] = {
313690,
319786,
348693,
358893,
},
["Null Tendril Palm"] = {
313691,
},
["Enduring Soul Chosen"] = {
313693,
},
["Ambitious Soul Chosen"] = {
313694,
},
["Choose Abom Constructed"] = {
313695,
},
["Entropic Energy"] = {
313696,
},
["Sandstone Pillar"] = {
313699,
},
["Sandstone Smash"] = {
313702,
},
["Unusual Soul Chosen"] = {
313705,
},
["Kill Monitor"] = {
313706,
},
["Stage Hand Magic [DNT]"] = {
313709,
},
["Exit Torghast"] = {
313711,
324063,
329266,
330346,
340120,
340121,
342838,
344451,
344452,
344453,
344454,
344455,
344456,
344457,
344497,
344644,
348349,
359600,
},
["Scattering Alinth Powder"] = {
313712,
},
["Fighting with \"Anduin\""] = {
313713,
},
["Summon: Anduin [ DNT]"] = {
313714,
},
["A Noble Steed"] = {
313715,
},
["No Mines"] = {
313717,
},
["X-52 Personnel Armor: Overload"] = {
313719,
},
["Call Nightmare Terror"] = {
313721,
},
["Swirling Shadows"] = {
313723,
},
["Summon Sinstone [DNT]"] = {
313724,
},
["Hivemind Energy Bar"] = {
313726,
},
["One Time Alliance Faction Swap Cleanup"] = {
313727,
},
["Hivemind Energy Management"] = {
313732,
},
["Abomination - Visual"] = {
313735,
},
["Abyssal Devastation"] = {
313737,
313738,
313739,
313740,
313741,
313742,
313743,
},
["[DNT] Dummy"] = {
313745,
398407,
413932,
463475,
464205,
464522,
464574,
464576,
464577,
464910,
474677,
1222217,
1223547,
1223548,
1223580,
1233919,
1241049,
1242839,
1245847,
1256678,
1256799,
1264031,
},
["Abyssal Destruction"] = {
313748,
},
["Heroes' Bulwark"] = {
313749,
},
["Amber Burst"] = {
313751,
},
["Hurl Sandstone"] = {
313752,
313754,
},
["Toss Stewards"] = {
313757,
313769,
},
["Event - Player Starts Over"] = {
313761,
313780,
},
["Farseer's Legacy"] = {
313766,
},
["Mekkacloner"] = {
313767,
},
["Stone Shower"] = {
313768,
},
["Smith's Strength"] = {
313770,
},
["Saurfang from pre-7.0 Should not be visible phase update"] = {
313771,
},
["Swapping"] = {
313774,
371765,
371809,
},
["Clear Skies (DNT)"] = {
313775,
},
["[DNT] Credit - Rare Kill"] = {
313776,
313785,
},
["[DNT] Credit - Elite Kill"] = {
313777,
},
["Fists of Delirium"] = {
313784,
313786,
313794,
},
["Crackdown"] = {
313790,
339927,
},
["Flip 1"] = {
313791,
},
["Flip 2"] = {
313792,
},
["[DNT] Cloned LT"] = {
313796,
},
["Reaping Cleave"] = {
313798,
},
["Anima Draw"] = {
313816,
},
["Slayer's Cypher"] = {
313817,
},
["Slayer's Gift"] = {
313818,
},
["Slayer's Lesson"] = {
313819,
},
["Slayer's Invocation"] = {
313820,
},
["Slayer's Mythos"] = {
313822,
},
["Slayer's Ultimatum"] = {
313823,
},
["Archdruid's Cypher"] = {
313824,
},
["Archdruid's Gift"] = {
313825,
},
["Archdruid's Lesson"] = {
313826,
},
["Archdruid's Invocation"] = {
313827,
},
["Archdruid's Legacy"] = {
313828,
},
["Archdruid's Mythos"] = {
313829,
},
["Archdruid's Ultimatum"] = {
313831,
},
["Shadowblade's Cypher"] = {
313832,
},
["Shadowblade's Gift"] = {
313833,
},
["Shadowblade's Lesson"] = {
313834,
},
["Shadowblade's Invocation"] = {
313835,
},
["Shadowblade's Mythos"] = {
313837,
},
["Shadowblade's Ultimatum"] = {
313838,
},
["Highlord's Cypher"] = {
313839,
},
["Highlord's Gift"] = {
313840,
},
["Highlord's Lesson"] = {
313841,
},
["Highlord's Invocation"] = {
313842,
},
["Highlord's Mythos"] = {
313844,
},
["Highlord's Ultimatum"] = {
313845,
},
["Deathlord's Cypher"] = {
313846,
},
["Deathlord's Gift"] = {
313847,
},
["Deathlord's Lesson"] = {
313848,
},
["Deathlord's Invocation"] = {
313849,
},
["Deathlord's Mythos"] = {
313851,
},
["Deathlord's Ultimatum"] = {
313852,
},
["Battlelord's Cypher"] = {
313853,
},
["Battlelord's Gift"] = {
313854,
},
["Battlelord's Lesson"] = {
313855,
},
["Battlelord's Invocation"] = {
313856,
},
["Battlelord's Mythos"] = {
313858,
},
["Battlelord's Ultimatum"] = {
313859,
},
["Grandmaster's Cypher"] = {
313860,
},
["Grandmaster's Gift"] = {
313861,
},
["Grandmaster's Lesson"] = {
313862,
},
["Grandmaster's Invocation"] = {
313863,
},
["Grandmaster's Legacy"] = {
313864,
},
["Grandmaster's Mythos"] = {
313865,
},
["Grandmaster's Ultimatum"] = {
313866,
},
["Archmage's Cypher"] = {
313867,
},
["Archmage's Gift"] = {
313868,
},
["Archmage's Lesson"] = {
313869,
},
["Archmage's Invocation"] = {
313870,
},
["Archmage's Legacy"] = {
313871,
},
["Archmage's Mythos"] = {
313872,
},
["Archmage's Ultimatum"] = {
313873,
},
["Netherlord's Cypher"] = {
313874,
},
["Netherlord's Gift"] = {
313875,
},
["Netherlord's Lesson"] = {
313876,
},
["Netherlord's Invocation"] = {
313877,
},
["Netherlord's Legacy"] = {
313878,
},
["Netherlord's Mythos"] = {
313879,
},
["Netherlord's Ultimatum"] = {
313880,
},
["Huntmaster's Cypher"] = {
313881,
},
["Huntmaster's Gift"] = {
313882,
},
["Huntmaster's Lesson"] = {
313883,
},
["Huntmaster's Invocation"] = {
313884,
},
["Huntmaster's Legacy"] = {
313885,
},
["Huntmaster's Mythos"] = {
313886,
},
["Huntmaster's Ultimatum"] = {
313887,
},
["High Priest's Cypher"] = {
313888,
},
["High Priest's Gift"] = {
313889,
},
["High Priest's Lesson"] = {
313890,
},
["High Priest's Invocation"] = {
313891,
},
["High Priest's Mythos"] = {
313893,
},
["High Priest's Ultimatum"] = {
313894,
},
["Thrice-Charred Eye"] = {
313900,
},
["Executor's Call Sheet"] = {
313902,
},
["Transmogged"] = {
313904,
313906,
313907,
313908,
313909,
313911,
313913,
313914,
313915,
},
["[DNT] Spire Destroyed"] = {
313910,
},
["[DNT] Goliath Vehicle"] = {
313912,
320084,
338720,
338721,
},
["Inquisiting"] = {
313916,
},
["Enter The Rift"] = {
313923,
},
["[DNT] Ny'alothan Rift VFX"] = {
313924,
},
["Set the Spark"] = {
313925,
},
["Attack Directed"] = {
313926,
},
["Attack Omni"] = {
313927,
},
["Anima Beam"] = {
313931,
315801,
324587,
473467,
},
["Amber Release"] = {
313932,
},
["Sticky Shield"] = {
313934,
},
["Void Priest Visuals"] = {
313937,
},
["Incendiary Barrage"] = {
313939,
},
["Black Volley"] = {
313941,
313942,
313955,
313960,
318437,
318438,
},
["Necrotic Staff"] = {
313943,
313944,
},
["Psionic Frenzy"] = {
313945,
},
["Manifesto of Madness: Chapter One"] = {
313948,
},
["Ny'alotha Gateway"] = {
313949,
315071,
315080,
315214,
323391,
326057,
},
["Reaping Wound"] = {
313951,
},
["Ancestral Chieftain's Totem"] = {
313952,
},
["Unstable Drone"] = {
313953,
313956,
},
["Mixing Pool Potions"] = {
313954,
},
["Ethereal Essence"] = {
313961,
},
["Tumultuous Tide"] = {
313962,
},
["Soul Detector"] = {
313965,
},
["Ring Bite"] = {
313966,
},
["Ny'alotha"] = {
313975,
314778,
314860,
314886,
314910,
314925,
314954,
315126,
315796,
315895,
315901,
315902,
315964,
317819,
317827,
317855,
317856,
317858,
317998,
318003,
318005,
318568,
319268,
319271,
320347,
320612,
},
["Curse of the Void"] = {
313977,
},
["Smash Door"] = {
313978,
314003,
},
["[DNT] Summon Cursed LT"] = {
313979,
},
["Devastating Slash"] = {
313980,
},
["[DNT] Summon Entropic LT"] = {
313981,
},
["[DNT] Summon Defiled LT"] = {
313982,
},
["Niya on the Move"] = {
313983,
},
["Cancel Niya on the Move"] = {
313984,
313987,
},
["Ride Grimshadow"] = {
313986,
346268,
},
["Crypt Trap [DNT]"] = {
313990,
313992,
313995,
},
["Reverence Credit"] = {
313993,
},
["Clear - Mixing Pool Potions"] = {
313997,
},
["Maintain Summon: Kael'thas [DNT]"] = {
313998,
314417,
314420,
314423,
314425,
315473,
333189,
},
["Guiding Kael'thas Sunstrider"] = {
313999,
314419,
314421,
314422,
314424,
315475,
333190,
},
["Start \"Try Not to Explode\""] = {
314001,
},
["Placing Mawstone"] = {
314004,
},
["Siege Engine Area trigger Aura [ DNT]"] = {
314005,
},
["Siege Engine Area trigger Aura Cancel [ DNT]"] = {
314006,
},
["Order Kael'thas [DNT]"] = {
314010,
314029,
314038,
},
["Summon Jrokgar (DNT)"] = {
314012,
},
["Mawstone Stacks"] = {
314014,
},
["Empty Mawstone Stacks"] = {
314016,
},
["Ride Jrokgar (DNT)"] = {
314017,
},
["Full Mawstone Stacks"] = {
314019,
},
["Sacrificing Anima"] = {
314023,
314030,
314039,
},
["Launched!"] = {
314024,
383954,
441275,
463860,
},
["Masked"] = {
314025,
},
["[DNT] Completion Effect"] = {
314027,
},
["Abomination - Starter"] = {
314031,
},
["Lucky Nose"] = {
314037,
},
["Manifesto of Madness: Chapter Two"] = {
314040,
},
["Manifesto of Madness"] = {
314042,
},
["Ping Threat List [DNT]"] = {
314049,
314821,
315575,
},
["Ping Simona [DNT]"] = {
314052,
},
["Cancel Everything On Abandon [DNT]"] = {
314056,
},
["PvP Rune Berserking Visual"] = {
314057,
},
["Anima Interrupt - With Knockdown [DNT]"] = {
314060,
},
["[DNT] Challenge Aspirant 03"] = {
314061,
},
["Send Event [DNT]"] = {
314062,
319187,
333528,
333615,
356132,
357486,
365978,
371881,
374526,
375220,
376604,
383043,
387430,
390874,
398093,
398094,
398095,
398097,
398112,
400083,
400084,
400316,
400318,
401226,
403036,
408532,
410278,
410308,
410309,
419201,
425842,
429941,
439337,
439463,
449359,
453063,
453092,
453095,
453097,
453102,
458608,
459083,
459561,
1224471,
1224586,
1236508,
1236827,
1238061,
1238062,
1249124,
1253832,
1255659,
1277937,
1277958,
1277959,
1277960,
1277961,
1277962,
1277963,
1284776,
},
["Ping Simona: Despawn [DNT]"] = {
314063,
},
["Reverse Cast: Trapped Soul [DNT]"] = {
314064,
},
["Heritage of the Mechagnome"] = {
314068,
},
["Heritage of the Vulpera"] = {
314069,
},
["Oozing Coagulum"] = {
314070,
314071,
314073,
},
["Coagulated Orb"] = {
314074,
},
["Anima Transfer"] = {
314076,
324418,
},
["Blight the Land"] = {
314078,
314082,
314088,
},
["Shatter Phylactery"] = {
314080,
},
["Disassembly Flag"] = {
314081,
314155,
},
["Moonless Night Kick"] = {
314083,
},
["Knowledge of Names"] = {
314084,
314086,
},
["Dark Ritualist Death Cosmetic"] = {
314085,
},
["Enriched"] = {
314087,
},
["Bell of Rememberance"] = {
314089,
},
["Useful Parts"] = {
314090,
314093,
314096,
},
["Useful parts"] = {
314091,
},
["Blighted Land"] = {
314092,
},
["Do Not Offer Q03c [DNT]"] = {
314095,
},
["Rapier of the Fearless"] = {
314099,
314101,
},
["Worthless Parts"] = {
314100,
},
["Soulbinding"] = {
314102,
319770,
1287685,
1287687,
1304032,
1304034,
1307130,
},
["Venom-Drenched Blades"] = {
314106,
314111,
},
["Mind Phase Transition"] = {
314108,
},
["Empowered Void Focus"] = {
314109,
},
["Dreadful Void Focus"] = {
314110,
},
["Spare Change"] = {
314112,
},
["Accuser Flies to Statue"] = {
314114,
},
["Sap Power"] = {
314115,
},
["Slow-Acting Enzymes"] = {
314117,
},
["Orbs of Insanity"] = {
314119,
314122,
314133,
314138,
},
["Fast-Acting Enzymes"] = {
314121,
},
["[DNT] Create Turtles"] = {
314124,
402785,
},
["Achievement Trigger Horde"] = {
314126,
},
["Achievement Trigger Alliance"] = {
314127,
},
["Mind Phase Skybox"] = {
314128,
},
["Ping Self - Prison Break [DNT]"] = {
314131,
},
["Consume Thoughts"] = {
314135,
},
["Ogre Credit (DNT)"] = {
314136,
},
["AOE Kill Credit: Prisoner Released [DNT]"] = {
314137,
},
["Cancel: Be Reverence Auras [ DNT]"] = {
314140,
},
["Cancel: Anduin Auras [ DNT]"] = {
314141,
},
["Necrotic Ritual"] = {
314144,
316979,
319131,
325406,
325408,
326249,
360295,
360333,
360591,
360625,
364949,
366847,
},
["\"Try Not to Explode\" - Full Conversation"] = {
314145,
},
["Mawstone Purpose Discovered"] = {
314146,
314362,
321824,
},
["Grooming Horse"] = {
314148,
},
["Penetrating Lance"] = {
314153,
314158,
314160,
},
["Void-Imbued Weapon"] = {
314156,
},
["Tamper-Proof Mine Area Trigger"] = {
314157,
},
["[DNT] Teleport to Under Archivam"] = {
314159,
},
["Death Lotus Powder"] = {
314163,
314360,
315150,
},
["Summon Disassembler"] = {
314164,
314200,
320021,
},
["Buff Mine Area Trigger"] = {
314166,
},
["Cauldron"] = {
314167,
},
["Cursed Mirror!"] = {
314168,
314169,
315219,
315220,
},
["Flag Disassembly"] = {
314170,
},
["[DNT] Cover"] = {
314171,
422025,
431397,
434748,
462295,
1241897,
1260048,
1282093,
1282122,
1282126,
1282154,
1282834,
1288591,
1289648,
1306717,
1306718,
},
["Mawstone Ara'lon"] = {
314172,
},
["Mawstone Niya"] = {
314173,
},
["Cancel Mawstone Ara'lon"] = {
314174,
314175,
},
["Cancel Mawstone Niya"] = {
314176,
314177,
},
["\"Try Not to Explode\" Abandoned"] = {
314178,
},
["Sin Lash"] = {
314182,
332860,
},
["Wall of Sin"] = {
314183,
343842,
344825,
},
["Carrying Sinstone"] = {
314185,
},
["Heal Wounds Credit"] = {
314201,
},
["Requited Bulwark"] = {
314203,
},
["Cosmetic - Work With Hammer (Dredger)"] = {
314207,
},
["Construct Disassemble"] = {
314208,
},
["Cosmetic - Open Jar (Dredger)"] = {
314209,
},
["[DNT] Hold Mawstone"] = {
314210,
},
["Cosmetic - Carrying Crate (Dredger)"] = {
314211,
},
["Despawn Ritual Object"] = {
314212,
},
["Cosmetic - Holding Platter (Dredger)"] = {
314213,
},
["Diamond Glitter"] = {
314214,
},
["Manapoof Link: Blackrock Depths"] = {
314215,
},
["Missile: Send Event 1 [DNT]"] = {
314220,
},
["Send Event - Small Manifestation 1 [DNT]"] = {
314221,
},
["Prop Tentacle [DNT]"] = {
314223,
},
["Lightfire Soles"] = {
314225,
},
["Ascendant's Accelerando"] = {
314227,
},
["Ancient Meditator's Bell"] = {
314228,
},
["Ode to Humility"] = {
314229,
},
["Eyes of the Unceasing"] = {
314230,
},
["Reinforced Manacle"] = {
314231,
},
["Darkhelm of Nuren"] = {
314232,
314691,
},
["Hateforged Cilice"] = {
314233,
},
["Twisted Hellchoker"] = {
314234,
314702,
},
["Oppressor's Chain"] = {
314235,
},
["Flail of Merkur"] = {
314236,
},
["Mask of the Winged Dominator"] = {
314237,
314725,
},
["Searing Deathbrand"] = {
314238,
},
["Souleater's Claw"] = {
314239,
},
["Sacrificial Soul-Ash"] = {
314240,
314732,
},
["Scouring Rags of Torghast"] = {
314241,
},
["Deathwire"] = {
314242,
},
["Deadsoul Aspect"] = {
314243,
},
["Hell-Hardened Quartzite"] = {
314244,
},
["Super Soul Scope"] = {
314245,
},
["Sling of the Unseen"] = {
314246,
335537,
335541,
335546,
},
["Pact of the Soulstalkers"] = {
314247,
356262,
356263,
364739,
},
["Anima-Flecked Topaz"] = {
314248,
},
["Scroll of the Arcane Meditator"] = {
314249,
},
["Winged Curio"] = {
314250,
},
["Long-Forbidden Words"] = {
314251,
},
["Urael's Finality"] = {
314252,
},
["Wizard's Prayer"] = {
314253,
335752,
},
["Haven's Breath"] = {
314254,
},
["Anima-Tinged Weapon Oil"] = {
314255,
},
["Maw-Darkened Slippers"] = {
314256,
},
["Forgotten Armor of Order"] = {
314257,
},
["Balancing Stave"] = {
314258,
},
["Ember of the Carillon"] = {
314260,
},
["Belt of the Mawsworn Avenger"] = {
314262,
},
["Big Clapper"] = {
314264,
314590,
},
["Faithstone"] = {
314266,
327370,
},
["Deeply-Held Vow"] = {
314267,
327469,
},
["Second Chorus"] = {
314268,
327468,
},
["Mark of Blinding Faith"] = {
314269,
},
["Answered Prayer"] = {
314270,
},
["Blackened Shroud"] = {
314271,
},
["Elysian Trickster-Ring"] = {
314272,
},
["Lightblade Haft"] = {
314273,
},
["Screaming Signet"] = {
314274,
},
["Razorfeather"] = {
314275,
},
["Shadesinger's Bargain"] = {
314276,
},
["Sharpened Harpstring"] = {
314277,
},
["Wildzeal Wraps"] = {
314278,
},
["Generosity of the Winged Seer"] = {
314279,
333264,
},
["Weightless Spirit"] = {
314280,
},
["Vesperwind Bit"] = {
314281,
333262,
},
["Brooch of the Vale-Spirit"] = {
314282,
},
["Diamondine Vesper"] = {
314283,
333261,
},
["Tome of Taking"] = {
314284,
},
["Tithing Dish"] = {
314285,
},
["Shard of Slath'gerrar"] = {
314286,
},
["Indebting Word"] = {
314287,
},
["Languishing Soul Detritus"] = {
314288,
332873,
332876,
356254,
356255,
356641,
360953,
364937,
},
["Ash and Anima"] = {
314289,
},
["Kyrian Warhelm"] = {
314290,
},
["Elysian Shoulderwrap"] = {
314291,
},
["Stonepiercer Signet"] = {
314292,
},
["Ancient Prolegomenon"] = {
314293,
},
["Soulcarved Vow"] = {
314294,
},
["Spearheads of Eternity"] = {
314295,
314654,
},
["Imminent Doom"] = {
314298,
314299,
},
["Pick Up Specimen"] = {
314302,
},
["Carrying a Specimen"] = {
314303,
315035,
315036,
},
["Summon Swarmguard"] = {
314307,
},
["Spirit Breaker"] = {
314308,
417569,
417577,
417582,
417590,
1250010,
},
["Cancel Hivemind Area Triggers on Tek'ris"] = {
314313,
},
["Cancel Hivemind Area Triggers on Ka'zir"] = {
314314,
},
["Horde Achievement Trigger Spell"] = {
314318,
},
["Alliance Achievement Trigger Spell"] = {
314319,
},
["Investigating Mawstone"] = {
314320,
321825,
321835,
},
["Shed Carapace"] = {
314322,
},
["Send Event - Small Manifestation 2 [DNT]"] = {
314327,
},
["Missile: Send Event 2 [DNT]"] = {
314328,
},
["Poisonous Discharge"] = {
314329,
340279,
340280,
340281,
340283,
340285,
340286,
},
["Chittering Swarm"] = {
314331,
314335,
443982,
445052,
445053,
445054,
449598,
449610,
457281,
},
["Missile: Send Event 3 [DNT]"] = {
314334,
},
["Send Event - Big Manifestation  [DNT]"] = {
314336,
},
["Drest'agath Achievement Aura"] = {
314338,
},
["Wild Manifestation"] = {
314339,
},
["Vile Eruption"] = {
314340,
330592,
330608,
330614,
},
["Gravitas"] = {
314341,
},
["Anima Destruction - With Explosion [DNT]"] = {
314343,
},
["Bull-Headed"] = {
314344,
},
["Vile Globule"] = {
314346,
314348,
},
["Noxious Choke"] = {
314347,
},
["Constructing Spirit"] = {
314350,
314351,
},
["Start Mawstone Events"] = {
314352,
},
["Start Mawstone Stacks"] = {
314353,
},
["Cancel all \"Try Not to Explode\" Mechanics"] = {
314354,
},
["Break Connection"] = {
314355,
},
["Play RTC: [PPV] Paragon of Purity Vignette"] = {
314358,
},
["Avarice's Protection"] = {
314359,
},
["Blasphemous Liturgy"] = {
314367,
314369,
},
["Reduce Energy"] = {
314368,
314391,
},
["Locate Lich"] = {
314370,
},
["Dark Ambush"] = {
314373,
},
["Entropic Slime"] = {
314374,
314375,
},
["Increase Energy"] = {
314376,
314388,
},
["Silence the Masses"] = {
314377,
314380,
314381,
314382,
},
["Kael'thas Sinstone"] = {
314379,
},
["Vile Corruption"] = {
314387,
314392,
},
["[DNT] Cleanup"] = {
314389,
350678,
430651,
430886,
431323,
433545,
433692,
469181,
},
["Unstable Mass"] = {
314395,
314398,
314403,
351626,
351629,
351630,
},
["Armies of N'Zoth"] = {
314397,
},
["Bursting Blood"] = {
314400,
},
["[DNT] Summon Malicious Growth"] = {
314402,
},
["Smoke Shroud Removed"] = {
314404,
},
["Crippling Pestilence"] = {
314406,
},
["Cancel Scene Auras"] = {
314407,
},
["Finale, Begin!"] = {
314408,
321125,
},
["Azshara ongoing [DNT]"] = {
314409,
},
["OLD DO NOT USE Act 5, Begin!"] = {
314410,
},
["Lingering Doubt"] = {
314411,
322816,
322817,
},
["Begin Act 6, N'Zoth"] = {
314412,
},
["N'Zoth Ongoing [DNT]"] = {
314415,
},
["Volatile Rupture"] = {
314426,
314463,
314467,
},
["Increment Terrapin"] = {
314427,
},
["Decrement Terrapin"] = {
314428,
},
["Lingering Blood"] = {
314430,
},
["Sanguine Fountain"] = {
314433,
314443,
314449,
},
["Shek'zara Spell Picker"] = {
314434,
},
["Increment Cloudstrider"] = {
314435,
},
["Decrement Cloudstrider"] = {
314436,
},
["Increment Vulpin"] = {
314438,
},
["Summon Ara'lon"] = {
314439,
314441,
},
["Decrement Vulpin rtle"] = {
314440,
},
["Increment Larion"] = {
314444,
},
["Start Fallen Tree Summons"] = {
314445,
},
["Decrement Larion"] = {
314446,
},
["Summon Niya"] = {
314447,
314448,
},
["Crimson Spray"] = {
314452,
314457,
1318731,
},
["Terrapin Visual"] = {
314453,
},
["Thrashing Lunge"] = {
314454,
},
["In Convergence Phase"] = {
314456,
},
["Draka's Guidance"] = {
314465,
314641,
},
["[INTERNAL, DNT] Encounter Cleanup"] = {
314468,
},
["Cascading Terror"] = {
314477,
314478,
314483,
},
["Anima Strike"] = {
314479,
319617,
323161,
323341,
},
["Cancel Azshara Exclusion Aura [DNT]"] = {
314480,
},
["Fake Azshara Credit [DNT]"] = {
314482,
},
["Call Night Terror"] = {
314484,
},
["Tank Joins (DNT)"] = {
314485,
},
["Fake N'Zoth Credit [DNT]"] = {
314490,
},
["[DNT] Fearbreaker"] = {
314495,
},
["Tasty Bone"] = {
314497,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Mogu"] = {
314500,
314501,
},
["Cursebreak"] = {
314502,
},
["Malicious Inspiration"] = {
314503,
314504,
},
["Cancel Summon Ara'lon"] = {
314505,
314506,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Grand Empress"] = {
314507,
314512,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Sun King"] = {
314508,
314513,
},
["8.3 N'Zoth Threats - World Boss - Bonus Roll Prompt - Aqir"] = {
314509,
314514,
},
["Cancel Summon Niya"] = {
314510,
314511,
},
["[DNT] Scene"] = {
314515,
314548,
314712,
314788,
314830,
314832,
315114,
315115,
315159,
319354,
319355,
339134,
416814,
434471,
470916,
1223646,
1223953,
1233374,
1248174,
},
["Savage Charge"] = {
314516,
317665,
381416,
381419,
381444,
381461,
},
["Void Jaunt"] = {
314517,
315344,
320685,
},
["Negation Smash"] = {
314518,
},
["Enter Dungeon (DNT)"] = {
314521,
},
["N'Zoth Defeated [DNT]"] = {
314523,
},
["Tasty Bone Location Ping location"] = {
314525,
},
["Invasive Thoughts"] = {
314526,
},
["Tremor Wave"] = {
314527,
},
["Carrying Suspicious Crate [DNT]"] = {
314528,
},
["Drop Crate [DNT]"] = {
314529,
},
["Leave (DNT)"] = {
314532,
1236773,
},
["MOP Jade Forest Crash"] = {
314534,
},
["Summon Crate [DNT]"] = {
314535,
},
["MOP Horde Intro"] = {
314537,
},
["MOP Alliance Intro"] = {
314538,
},
["MOP Turtle Boat Explosion"] = {
314539,
},
["[DNT] Summon Ravenous Fleshfiend"] = {
314541,
},
["MOP Jade Statue Destruction"] = {
314542,
},
["MOP Balloon Ride - Replay"] = {
314543,
},
["MOP Alliance Ship Land - Replay"] = {
314544,
},
["MOP Horde Ship Landing - Replay"] = {
314545,
},
["Lordaeron Throne Room Confrontation - Alliance"] = {
314547,
},
["Lordaeron Throne Room Confrontation – Horde"] = {
314549,
},
["The Siege of Lordaeron: Turn the Tide"] = {
314550,
},
["Arrival at Zandalar – Horde"] = {
314551,
},
["Rastakhan's Deal with Bwonsamdi"] = {
314552,
},
["Dog Eats Worms"] = {
314553,
},
["Arrival at Kul Tiras"] = {
314554,
},
["Summon Accuser"] = {
314555,
314638,
358160,
},
["Realm of Torment"] = {
314556,
},
["Terror of Darkshore"] = {
314557,
},
["An Unexpected Reunion"] = {
314560,
},
["Rise of Azshara Intro – Alliance"] = {
314562,
},
["Rise of Azshara Intro - Horde"] = {
314563,
},
["Azshara's Eternal Palace Finale"] = {
314564,
},
["Priest Join (DNT)"] = {
314567,
},
["DPS 1 Joins (DNT)"] = {
314570,
},
["DPS 2 Joins (DNT)"] = {
314571,
},
["Gladiator's Breach"] = {
314572,
314576,
},
["Void Vulnerability"] = {
314573,
},
["Dog Ping Sinew Chewers"] = {
314580,
},
["Shadowy Nexus"] = {
314581,
},
["[DNT] Summon Mindrend Tentacle"] = {
314588,
},
["Mind-Numbing Toxin"] = {
314593,
},
["Send Event: Fly Away [DNT]"] = {
314595,
},
["Kael'thas Despawn"] = {
314596,
},
["Blocker: No Kael'thas Aura"] = {
314603,
},
["Corrupting Volley"] = {
314604,
},
["Anger Grimmerfly"] = {
314605,
},
["Building Corruption"] = {
314608,
},
["End of all Things"] = {
314610,
},
["Kael'thas's Conviction"] = {
314613,
314637,
},
["Fear of the Void"] = {
314614,
},
["[DNT] All Phases"] = {
314615,
},
["Death by Darkness"] = {
314616,
},
["Crushing Claws"] = {
314618,
316598,
455543,
},
["Ny'alothan Void Ritual"] = {
314624,
314626,
314627,
314631,
},
["Set Health (Random 1%-5%)"] = {
314629,
},
["CJBall"] = {
314633,
},
["Sun's Wrath"] = {
314635,
},
["[DNT] Whispers of N'Zoth"] = {
314639,
},
["Leave Accuser"] = {
314640,
},
["Crossroads"] = {
314642,
},
["Ride the Carriage [DNT]"] = {
314651,
},
["Visible Ride Aura TBD Seat 7"] = {
314652,
347762,
},
["Visible Ride Aura TBD Seat 8"] = {
314653,
347763,
},
["Writhing Sands"] = {
314659,
314680,
},
["Carriage Interact [DNT]"] = {
314661,
},
["Summon Manifestations 1 [DNT]"] = {
314666,
314672,
314673,
},
["Spark of Unwavering Strength"] = {
314671,
314678,
314679,
},
["[DNT] Credit - 10% Defended"] = {
314674,
},
["Necrotic Weather Effect (DNT)"] = {
314675,
},
["Ping Guardians: Kael'thas Hop On Carriage [DNT]"] = {
314677,
},
["Summon Beast of Bastion"] = {
314683,
},
["Breath of Everlasting Spirit"] = {
314685,
314686,
314689,
},
["Unlock Arcade Console"] = {
314688,
314692,
},
["[DNT] Eternal Forge Located"] = {
314690,
},
["Fermenting Purian Fruit"] = {
314693,
},
["Healbot AI Mk I"] = {
314694,
314695,
},
["Abyssal Lance"] = {
314696,
1267207,
1268598,
1268646,
1268647,
},
["RP Scene Convo"] = {
314697,
315190,
315196,
315199,
315201,
315247,
315250,
315405,
315406,
315407,
315426,
315428,
315429,
315431,
315452,
315485,
315490,
315492,
315522,
315650,
315651,
317951,
317979,
317983,
332453,
332483,
332486,
332490,
332502,
},
["Razor Spines"] = {
314698,
314727,
316679,
316680,
},
["Teleport Cosmetic"] = {
314699,
315460,
},
["[DNT] Kyrian FX 01"] = {
314700,
},
["Dark Channel"] = {
314701,
317744,
317778,
317806,
317807,
317868,
317869,
317870,
317871,
},
["Void Spawn"] = {
314703,
},
["[DNT] Kyrian FX 02"] = {
314704,
},
["Xanesh Teleport"] = {
314707,
},
["Concentrated Sunlight"] = {
314709,
314711,
314718,
314719,
},
["Increment Fruit Score"] = {
314710,
},
["Harmonious Windchime"] = {
314737,
},
["[DNT] Kyrian FX 03"] = {
314738,
},
["[DNT] Kyrian Missile - Base to Chest"] = {
314739,
},
["\"Go for the Heart\" Abandoned"] = {
314740,
},
["Reveal Siphon"] = {
314741,
314747,
314753,
},
["Play RTC: Fallen Tree Swarmed"] = {
314743,
314744,
},
["[DNT] FlyFly"] = {
314746,
},
["Anima Canister"] = {
314749,
},
["[DNT] Anima Beam"] = {
314750,
},
["[DNT] Empowered Area Aura (0.5 Scale)"] = {
314751,
},
["Bathe"] = {
314756,
},
["In Quest Area"] = {
314757,
343949,
369377,
},
["Cosmetic Dust Base"] = {
314760,
},
["Cosmetic - Drust Spectral Form"] = {
314761,
},
["Spit Chest"] = {
314762,
},
["Uncontrolled Hunger"] = {
314764,
},
["Faerie Bomb"] = {
314765,
314766,
335706,
335707,
},
["Theotar's Guidance"] = {
314767,
314768,
332321,
},
["Lady Moonberry's Gift"] = {
314772,
332435,
335686,
335914,
335916,
344131,
},
["Cancel Faerie Wings"] = {
314773,
335494,
335716,
335717,
},
["Kill Credit: Normal Interact"] = {
314775,
},
["Kill Credit: Small Interact"] = {
314776,
},
["Ping Tracker Samara"] = {
314779,
314780,
},
["Anima Cannister"] = {
314783,
323931,
},
["Hold Spooky Torch"] = {
314786,
333397,
},
["Shifting Power"] = {
314791,
325130,
337435,
382440,
382445,
440344,
},
["Mirrors of Torment"] = {
314793,
337048,
345417,
345977,
347436,
},
["Victory Aura"] = {
314795,
},
["Activate Soulguard Brazier"] = {
314799,
},
["Infested Wastewander"] = {
314800,
},
["Thin Air"] = {
314805,
314919,
},
["Holding Soulguard Torch"] = {
314809,
},
["[DNT] Enable Threat Zones"] = {
314811,
344134,
},
["Viscous Splash"] = {
314812,
314813,
},
["Soulshatter Bow"] = {
314814,
314815,
},
["Soulshatter Arrow"] = {
314817,
},
["[DNT] Red Anima State"] = {
314818,
},
["Gluttonous Tendril"] = {
314820,
314824,
},
["Ping Lady Dana'triss [DNT]"] = {
314822,
},
["Blast of Power"] = {
314823,
},
["Vengeful Pyroblast"] = {
314825,
317643,
},
["Extra Attack"] = {
314827,
},
["Two-handed Weapon Specialist"] = {
314829,
},
["[DNT] Zone Ambience"] = {
314831,
},
["Bombing Run Complete"] = {
314833,
335712,
350255,
366460,
399676,
400501,
},
["Cosmetic Orb Channel"] = {
314837,
},
["Krator Gol Taunt"] = {
314839,
},
["Carry Necro Crystal"] = {
314841,
},
["Permanent Feign Death (Stun, Untrackable, Immune, WADead04)"] = {
314842,
},
["Corruptor's Gift"] = {
314843,
},
["Shattersoul Bow"] = {
314845,
314848,
},
["Infusing Anima"] = {
314846,
319782,
319783,
},
["Anima Absolution"] = {
314849,
},
["Expanding Darkness"] = {
314850,
314851,
},
["Shadow Crash Blitz"] = {
314853,
314854,
314855,
},
["Void-Tinged Fangs"] = {
314861,
314862,
},
["Darkened Protoplasm"] = {
314863,
},
["Shadow Covenant"] = {
314867,
322105,
},
["Scream from the Abyss"] = {
314868,
},
["Poison Torrent"] = {
314872,
314876,
},
["Portal to Madness"] = {
314875,
314877,
314879,
},
["Wave of Hysteria"] = {
314880,
},
["Anima-bound Wraps - Turn-in"] = {
314888,
},
["Probe Mind"] = {
314889,
314891,
314892,
},
["Bursting Tentacle"] = {
314894,
314895,
314896,
314897,
315578,
315579,
315580,
315582,
315600,
315601,
},
["Visectus"] = {
314898,
331833,
},
["Cosmetic - Goo Puddle"] = {
314899,
},
["Gorm Matriarch Den Located"] = {
314900,
},
["Matriarch Cave 1 Emote"] = {
314901,
314902,
},
["Soul Surge"] = {
314912,
314926,
348134,
},
["Summon Manifestations 2 [DNT]"] = {
314913,
314914,
314915,
},
["Summon Manifestations 3 [DNT]"] = {
314918,
},
["Fragmented Halo"] = {
314920,
314922,
314930,
314956,
314958,
},
["Eagle Form"] = {
314921,
},
["Drain Anima Core"] = {
314923,
314924,
},
["Buzzer Beater Achievement Tester"] = {
314928,
},
["Eye of the Jailer: Soul Surge"] = {
314932,
},
["Necrotic Sentry"] = {
314934,
},
["Brightburst"] = {
314935,
},
["Forgestrike"] = {
314937,
},
["Attuning Heart"] = {
314940,
315005,
315007,
},
["Rune 1 Zone Button"] = {
314941,
},
["\"Restless Dreamer\" First Conversation"] = {
314945,
},
["All Talked Out"] = {
314946,
},
["Test Summon Void Orb"] = {
314947,
},
["Dome Cosmetic"] = {
314948,
315089,
},
["Eye of the Jailer: Hunted"] = {
314949,
},
["Fog FX"] = {
314950,
},
["[DNT] LT Ghost VFX"] = {
314951,
},
["Baked Voidfin"] = {
314959,
},
["K'Bab"] = {
314960,
},
["Dubious Delight"] = {
314961,
},
["Ghastly Goulash"] = {
314962,
},
["Grilled Gnasher"] = {
314963,
},
["Cancel and Cleanup Quest 01 [DNT]"] = {
314964,
},
["Cancel and Cleanup Quest 04 [DNT]"] = {
314965,
},
["Scene 1A - Jealousy [DNT]"] = {
314968,
},
["Scene 1B - Arrogance [DNT]"] = {
314971,
},
["Scene 1C - Greed [DNT]"] = {
314972,
},
["Scene 2A - Lich King [DNT]"] = {
314976,
},
["Scene 2B - Void Lords [DNT]"] = {
314977,
},
["Scene 2C - Burning Legion [DNT]"] = {
314978,
},
["Scene 3 - All of Them [DNT]"] = {
314979,
},
["Start Inquisition [DNT]"] = {
314981,
},
["Force Cast: Determine Which Step I'm On [DNT]"] = {
314982,
},
["Send Event: Sins 1 [DNT]"] = {
314983,
},
["Send Event: Sins 2 [DNT]"] = {
314984,
},
["Send Event: Sins 3 [DNT]"] = {
314985,
},
["Echo of Aeons"] = {
314988,
},
["Portraying Xavius"] = {
314989,
344486,
},
["Cleanup NPCs"] = {
314990,
},
["Portraying Illidan"] = {
314991,
},
["Gather Mana"] = {
314997,
315204,
315236,
},
["Shadow Chisel"] = {
315000,
1260707,
},
["Rune Marker"] = {
315001,
},
["Rune 2 Zone Button"] = {
315004,
},
["Rune 3 Zone Button"] = {
315006,
},
["\"The Restless Dreamer\" Abandoned"] = {
315008,
},
["\"The Restless Dreamer\" Completed"] = {
315009,
},
["Bursting Shadows"] = {
315011,
315012,
315013,
},
["Ivory Cloud Serpent"] = {
315014,
},
["Missile: Expelled Anima (Kael'thas Visions) [DNT]"] = {
315015,
},
["Dreamer's Chrysalis Bound"] = {
315016,
},
["Portal Closing Visuals"] = {
315017,
},
["Sentry Tracker"] = {
315020,
},
["Missile: Absorb Anima [DNT]"] = {
315021,
},
["Sentry Poker"] = {
315022,
315023,
427826,
},
["Sentry Ping (DNT)"] = {
315024,
315028,
315030,
315031,
315032,
315033,
},
["[DNT] Teleport - Chamber of Heart"] = {
315034,
},
["Deep Void"] = {
315039,
315041,
},
["Despawn All Clones [DNT]"] = {
315044,
376453,
397522,
397546,
407050,
1280216,
},
["Summon Evolved Specimen"] = {
315045,
315047,
315048,
315049,
315050,
315051,
},
["Vision Form"] = {
315052,
315053,
315110,
456478,
},
["Pet Battle Dungeon: Blackrock Depths"] = {
315054,
},
["Cosmetic Kneel"] = {
315055,
},
["Sentry Visible"] = {
315057,
},
["Bug Duo Achievement Spell A"] = {
315058,
},
["Anima Container"] = {
315061,
},
["Sins Credit"] = {
315068,
315069,
},
["Ping Self and Summons On Lich Death [DNT]"] = {
315078,
},
["Flames of Fury"] = {
315084,
389694,
395001,
},
["Sinister Shadows"] = {
315085,
},
["Necromancer Auto Attack Override"] = {
315086,
},
["Dragon's Teeth"] = {
315087,
},
["Venthyr Illusion"] = {
315091,
},
["Iron Dash"] = {
315095,
},
["Mind Phase Transition In"] = {
315096,
315103,
315106,
315185,
316986,
317774,
},
["Living Chamber"] = {
315097,
},
["[DNT]Clear Dialogue And Flag Quests"] = {
315105,
},
["Fetch It"] = {
315107,
342952,
342955,
},
["Summon Anima Wisp"] = {
315109,
},
["Memory"] = {
315116,
335957,
335967,
336285,
340425,
340429,
434318,
442980,
443034,
443060,
457305,
457321,
457876,
1304189,
},
["Bug Duo Achievement Spell B"] = {
315117,
},
["Activating Portal"] = {
315118,
315119,
},
["Bug Duo Achievement Spell C"] = {
315120,
},
["Bug Duo Achievement Cover"] = {
315128,
},
["Trust Fall"] = {
315130,
},
["Gargantuan Grrloc"] = {
315132,
},
["Enter the Visions"] = {
315136,
},
["The Tarragrue is Near"] = {
315137,
},
["Wrathion Initial Transform"] = {
315140,
320348,
},
["Disabling Plague Vat"] = {
315141,
},
["Wrathion Remove Transform"] = {
315142,
},
["Follow the Trail"] = {
315143,
},
["Empowering Mortegore Sigil"] = {
315144,
315170,
315172,
315173,
},
["Leave the Visions"] = {
315147,
},
["Cosmetic - Runes"] = {
315148,
315167,
315171,
315174,
},
["Infuse the Eternal Flame"] = {
315151,
315152,
},
["Ping Huln"] = {
315153,
315239,
315824,
315835,
315836,
315837,
321788,
},
["Eye of Corruption"] = {
315154,
315161,
315169,
315270,
},
["Enter End of the Dream"] = {
315155,
315223,
337455,
},
["Library Defenses"] = {
315156,
315157,
315158,
315164,
315166,
},
["Leave End of the Dream"] = {
315160,
337450,
},
["[DNT] Convo - Pre-Attack"] = {
315162,
},
["Mirror Construction"] = {
315165,
},
["Commander's Pressence"] = {
315168,
315309,
},
["Abomination - Visual - Prop - Weapon Pack"] = {
315177,
},
["Chat Whisper Points 0 @ Target"] = {
315181,
},
["Draining Anima [DNT]"] = {
315183,
},
["Grand Delusions"] = {
315184,
315186,
315197,
318392,
318393,
319694,
319695,
319701,
},
["Archivist Visual"] = {
315188,
},
["[DNT] Black Empire Image"] = {
315191,
},
["Wild Book"] = {
315192,
315193,
},
["[COSMETIC, DNT] Intro 2"] = {
315200,
},
["Gathering Mana"] = {
315205,
},
["The Eternal Flame"] = {
315209,
},
["[DNT] Countess Mirror Teleport"] = {
315210,
315213,
348831,
},
["Flame Patches"] = {
315212,
315238,
},
["Offer Mana"] = {
315216,
315227,
315228,
},
["Summon Huln"] = {
315217,
323389,
},
["Maintain Summon: Huln"] = {
315218,
},
["Muar"] = {
315221,
},
["Void-Scarred Anubisath"] = {
315225,
},
["Bone Growth"] = {
315226,
315234,
315245,
315435,
315436,
320428,
320429,
320430,
320431,
323022,
323052,
323055,
},
["Aqir Hivespawn"] = {
315229,
},
["Glimmerflies"] = {
315230,
321436,
322245,
322264,
322265,
322266,
},
["Ra'kim"] = {
315231,
},
["Cosmetic - Obelisk"] = {
315232,
},
["Hymn of Purity"] = {
315233,
338911,
},
["Assassin"] = {
315237,
},
["Peeling Back"] = {
315240,
},
["Deep One's Call"] = {
315243,
315244,
315246,
},
["Smoking Head"] = {
315248,
},
["Ping Accuser, Kael'thas and Draka"] = {
315249,
},
["Phase 3: Prophet"] = {
315253,
},
["Illusionary Disciples"] = {
315255,
315256,
},
["Security Haywire"] = {
315260,
315262,
},
["[DNT] Countess Mirror Teleport Back"] = {
315264,
},
["Vita Portal"] = {
315265,
},
["Fleetwing Torch"] = {
315266,
},
["Eldritch Knowledge"] = {
315267,
315272,
},
["Crown of the Harvesters"] = {
315268,
315570,
315684,
332853,
354219,
},
["Forsaken Resolve"] = {
315273,
315310,
},
["[DNT] Summon Dellorah"] = {
315274,
315275,
319459,
},
["Touch of Insanity"] = {
315276,
315278,
315279,
},
["Mirror Teleport: To Maldraxxus"] = {
315280,
},
["Mirror Teleport: From Maldraxxus"] = {
315283,
},
["[DNT] Wave Event 01"] = {
315284,
},
["Gloop"] = {
315285,
419957,
420000,
420005,
420006,
420007,
1256181,
1256182,
1256183,
1256184,
1256185,
},
["Add Keystone Affix: Awakened"] = {
315287,
},
["Frostbite Wand"] = {
315288,
315289,
315293,
337194,
},
["C'Thuffer"] = {
315290,
},
["Energy Bar Color"] = {
315294,
348742,
},
["Void-Scarred Hare"] = {
315297,
},
["Void-Scarred Cat"] = {
315298,
},
["Icy Heartcrust"] = {
315300,
315312,
315313,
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
["Light up Stalkers"] = {
315307,
},
["Light down Stalkers"] = {
315308,
},
["Spectral Bridle"] = {
315314,
315315,
},
["Subterranean Spines"] = {
315316,
},
["The Tithelord Intro"] = {
315318,
},
["Spectral Oats"] = {
315319,
347978,
},
["Tampering with Command Crystal"] = {
315320,
},
["Anima Bubble"] = {
315321,
},
["Camping"] = {
315322,
315327,
},
["Ysera"] = {
315323,
315332,
},
["[DNT] Send Event - Stage 1 Done"] = {
315324,
},
["The Tithelord Intro - Mihaela"] = {
315325,
},
["The Tithelord Intro 03 - Clean Up"] = {
315328,
},
["The Tithelord Intro 04 - Clean Up Mihaela Only"] = {
315329,
},
["Tent"] = {
315331,
},
["[DNT] Mirror to Countess"] = {
315333,
},
["Campfire"] = {
315334,
315335,
398818,
},
["[DNT] Wave Event 02"] = {
315337,
},
["[DNT] Wave Event 03"] = {
315338,
},
["K'uddly"] = {
315339,
},
["Between the Eyes"] = {
315341,
},
["Dreamcatcher A Start"] = {
315343,
},
["Attack the Temple"] = {
315345,
},
["[DNT] Sand Pile"] = {
315346,
},
["The Stoneborn - Clean Up"] = {
315347,
},
["Ping Ysera"] = {
315348,
335999,
},
["Ysera Slain"] = {
315351,
315500,
},
["Corrupted Tentacle"] = {
315353,
},
["Rotbreath"] = {
315355,
},
["Mount Changer"] = {
315356,
315357,
},
["Aqir Tunneler"] = {
315360,
},
["Larion Observation"] = {
315361,
},
["Gladiator's Spite"] = {
315362,
315364,
315391,
315392,
316008,
},
["Pygmy Camel"] = {
315363,
},
["The Countess's Grasp"] = {
315365,
},
["Cursed Dune Watcher"] = {
315367,
},
["Caravan"] = {
315368,
},
["Holy Explosion"] = {
315369,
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
["Glaive of Suffering"] = {
315373,
},
["Check Distance"] = {
315374,
315375,
315376,
},
["Dreamcatcher B Start"] = {
315377,
},
["Dreamcatcher C Start"] = {
315378,
},
["Maintain Summons: Shandris"] = {
315380,
},
["Summon: Shandris"] = {
315381,
},
["Maintain Summons: Qadarin"] = {
315382,
},
["Summon: Qadarin"] = {
315384,
},
["Portal Eye Cosmetic"] = {
315389,
},
["Chat Whisper Points 0 @ Self"] = {
315390,
},
["Dreamcatcher End"] = {
315397,
},
["Dreamcatcher A Credit"] = {
315398,
},
["Tome of Transportation"] = {
315399,
},
["Teleport: Necropolis"] = {
315402,
320594,
334637,
353033,
},
["Il'gynoth Whisper"] = {
315403,
315404,
315478,
315479,
315483,
315486,
315487,
},
["Cancel Flying"] = {
315408,
315409,
},
["[DNT] Stomp"] = {
315412,
},
["Stomping"] = {
315413,
466865,
1237659,
},
["[DNT] Emerging"] = {
315420,
},
["Finish End of the Dream"] = {
315421,
315422,
},
["Dreamcatcher B Credit"] = {
315423,
},
["Dreamcatcher C Credit"] = {
315424,
},
["[DNT] Mikanikos Holding Bubble of Crown Materials"] = {
315425,
},
["Rajani Warserpent"] = {
315427,
},
["Spell of Transportation"] = {
315430,
317839,
318015,
320466,
320754,
326613,
327061,
328607,
328614,
328636,
328637,
334622,
334624,
341485,
359056,
},
["Destroyed Barricade"] = {
315432,
},
["Tome of Unspeakable Delicacies"] = {
315434,
316389,
},
["[DNT] Metals"] = {
315438,
},
["[DNT] Splat"] = {
315439,
},
["Winged Advance"] = {
315441,
316845,
},
["Death's Due"] = {
315442,
324128,
324164,
324165,
337430,
341340,
},
["Abomination Limb"] = {
315443,
323710,
323798,
323950,
335486,
335933,
340735,
383312,
383315,
431048,
440346,
1263566,
1263568,
1263569,
},
["Ysera's Health Declines"] = {
315444,
315447,
},
["Store Canopy"] = {
315445,
},
["Unpack Canopy"] = {
315446,
},
["Death Credit"] = {
315448,
},
["Cast Guardians [DNT]"] = {
315450,
},
["Clear Guardians [DNT]"] = {
315451,
345747,
345748,
348751,
},
["Valiant Bolt"] = {
315454,
342168,
348019,
},
["Push Mount to Bars"] = {
315462,
315488,
315489,
},
["Cosmetic Hang Upside Down"] = {
315463,
},
["Spawn Knife"] = {
315467,
315602,
},
["[DNT] Bell Cosmetic 1"] = {
315469,
},
["Knife Cosmetic"] = {
315470,
},
["Cancel Condition Aura"] = {
315472,
},
["[DNT] Bell Cosmetic 2"] = {
315474,
},
["Embedding"] = {
315476,
},
["[DNT] Bell Cosmetic 3"] = {
315477,
},
["Force of the Flame"] = {
315480,
315481,
315537,
},
["Draven Flies into Mirror"] = {
315482,
},
["[DNT] Obsidian"] = {
315484,
},
["Cosmetic - Offhand Book"] = {
315493,
},
["Large Ritual Obelisk Area Denial"] = {
315494,
},
["Searing Heat"] = {
315497,
318359,
390416,
390417,
391251,
391257,
408639,
408640,
408839,
408851,
410676,
411400,
},
["[INTERNAL, DNT] Kill Trash"] = {
315498,
330494,
},
["[DNT] Eternal Flame"] = {
315499,
},
["Visuals"] = {
315501,
315503,
315693,
318354,
327438,
338943,
1250483,
},
["[DNT] Trigger Summons"] = {
315504,
},
["Valid"] = {
315509,
},
["Ping Skeletons [DNT]"] = {
315510,
339439,
},
["Bonebind Trap"] = {
315511,
339440,
},
["[DNT] Mikanikos Work on Forge"] = {
315518,
315519,
},
["Inanimate Skeleton [DNT]"] = {
315523,
},
["The Eye of the Jailer"] = {
315525,
334745,
},
["[DNT] Summon Alwin"] = {
315528,
},
["Masterful"] = {
315529,
315530,
315531,
320253,
},
["Ironwilled"] = {
315532,
},
["Cosmetic Stoneform"] = {
315536,
330971,
335592,
339421,
345968,
},
["[DNT] Emissary Tracker: Amathet"] = {
315538,
315539,
},
["Book Tornado Visuals [DNT]"] = {
315540,
},
["[DNT] Emissary Tracker: Aqir"] = {
315541,
315542,
},
["Expedient"] = {
315544,
315545,
315546,
320257,
},
["[DNT] Emissary Tracker: Mantid"] = {
315547,
315548,
},
["Versatile"] = {
315549,
315552,
315553,
320259,
},
["[DNT] Emissary Tracker: Mogu"] = {
315550,
315551,
},
["Severe"] = {
315554,
315557,
315558,
320261,
},
["[DNT] Emissary Tracker: N'Zoth (Uldum)"] = {
315555,
315556,
},
["[DNT] Emissary Tracker: N'Zoth (Vale)"] = {
315559,
315560,
},
["Activate Anchor"] = {
315562,
315893,
},
["Tyrande Arrives"] = {
315566,
315568,
},
["Voras Phasing"] = {
315567,
},
["Glimpse of Clarity"] = {
315573,
315574,
318239,
},
["Ping Necromancer [DNT]"] = {
315577,
},
["At Temple"] = {
315581,
},
["Curse of the Harvesters"] = {
315583,
315612,
},
["Vita Charged"] = {
315586,
315787,
316522,
},
["Siphoner"] = {
315590,
315591,
315592,
},
["Authority of Revendreth"] = {
315593,
329350,
329887,
329896,
340716,
341092,
341093,
341174,
},
["Venthyr Ability"] = {
315594,
},
["Miasma Immunity"] = {
315596,
},
["Summon Emeni"] = {
315598,
315599,
315934,
315935,
322731,
322732,
359896,
359897,
},
["Avoidant"] = {
315607,
315608,
315609,
},
["Incorporating"] = {
315610,
},
["Tear of Azeroth"] = {
315613,
315629,
},
["Alwin is Near"] = {
315614,
},
["Bunny Shouter [DNT]"] = {
315615,
},
["Ornate Voldunai Jewelry"] = {
315616,
},
["[DNT] Cancel Alwin Aura"] = {
315619,
},
["Exotically Spiced Carrot"] = {
315623,
},
["Fettered Mind"] = {
315624,
},
["Proudmoore War Copper"] = {
315627,
},
["Tide-Speaker's Tome"] = {
315628,
},
["Summon Daelos"] = {
315630,
315631,
},
["Pulling Enzyme Conduit"] = {
315634,
},
["Anima Conduit Beam"] = {
315635,
315670,
},
["Conversation to Threat List [DNT]"] = {
315636,
315646,
315652,
315653,
315654,
315655,
},
["Fallen Soldier's Insignia"] = {
315638,
315649,
},
["Ping Self - If Demon Creator Fails Condition"] = {
315639,
},
["[DNT] Maintain Aura: Crown of the Harvesters 01"] = {
315641,
},
["[DNT] Credit - Void Conduit"] = {
315644,
315726,
},
["Kill Credit to Threat List [DNT]"] = {
315657,
},
["Attach Anima Conduit"] = {
315661,
315662,
},
["Jani Figurine"] = {
315663,
},
["Pulling Bile Conduit"] = {
315666,
},
["Kill Credit: Interrogation Complete [DNT]"] = {
315669,
},
["Thrashing Tentacle"] = {
315673,
315820,
315862,
},
["Anima Conduit Cancel"] = {
315676,
},
["N'Zoth's Favor"] = {
315678,
315679,
},
["Emeni"] = {
315680,
325188,
},
["Verdant Hills of Chokingvine"] = {
315682,
},
["[DNT] Maintain Aura: Crown of the Harvesters 02"] = {
315686,
},
["Instill Life"] = {
315687,
},
["Combining..."] = {
315688,
},
["Summoning Sinfall Fiends"] = {
315692,
},
["Summon Crystal [DNT]"] = {
315694,
},
["Resequencing"] = {
315695,
},
["Tread Lightly"] = {
315700,
315702,
315709,
},
["Summon Gargoyle [DNT]"] = {
315701,
},
["Contempt"] = {
315710,
315715,
315718,
},
["Throes of Dismemberment"] = {
315712,
315713,
315714,
},
["Permanent Feign Death (Crit Wound Anim Kit + Stun) (No Movement)"] = {
315719,
},
["Onslaught"] = {
315720,
324425,
324429,
396718,
397474,
441245,
},
["[DNT] Ping Fans"] = {
315721,
},
["Soul Jumper"] = {
315729,
},
["Purity of the Worldsoul"] = {
315730,
316922,
},
["Ping Speaker"] = {
315731,
348052,
},
["[DNT] Ping Questgivers"] = {
315735,
315861,
327047,
327081,
},
["Void Charged"] = {
315736,
1227475,
},
["Construct"] = {
315738,
323564,
},
["Carrying Body"] = {
315739,
339358,
339429,
},
["Energized Anima Conduit"] = {
315741,
315743,
},
["Anima-Infused Strike"] = {
315745,
},
["Periodic Agony World State Updater"] = {
315754,
},
["Authority Given"] = {
315755,
},
["Transmute Crystal"] = {
315756,
},
["Shadehound Bite"] = {
315757,
},
["Void Shroud"] = {
315763,
315774,
1227516,
},
["Transmute Stone"] = {
315764,
},
["Interact (Summon General Draven) [DNT]"] = {
315768,
},
["Reverse Cast: Ride [DNT]"] = {
315770,
319947,
356476,
362604,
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
["Anim Test - Cast to Channel"] = {
315775,
},
["Anim Test - Submerge to Submerged to Emerge"] = {
315776,
},
["[DNT] Ping Plague Deviser"] = {
315777,
},
["[DNT] Ping Plague Deviser - Cauldron Last"] = {
315778,
},
["[DNT] Ping Plague Deviser - Venom Last"] = {
315779,
},
["[DNT] Ping Plague Deviser - Spores Last"] = {
315781,
},
["Covered in Mud"] = {
315786,
},
["Initial Rp Credit [DNT]"] = {
315792,
},
["Daelos"] = {
315794,
},
["[DNT] Force Cast - Ping"] = {
315795,
},
["[DNT] Cancel - Instill Life"] = {
315797,
},
["Crippler"] = {
315802,
315803,
315804,
315805,
315806,
},
["Luminous Azerite Geode"] = {
315809,
},
["Ward of Unimaginable Brilliance"] = {
315810,
},
["Resplendent Warden's Badge"] = {
315811,
},
["Fermented Mixture"] = {
315814,
},
["[DNT] Spell Haste Scaling w/ Group Size"] = {
315815,
},
["Spicy Potion"] = {
315817,
},
["Spicy Breath"] = {
315819,
},
["Final Judgment"] = {
315822,
315825,
315828,
},
["Hooded"] = {
315831,
},
["[DNT] Bell of Transport"] = {
315833,
},
["Breaking Seal"] = {
315838,
315844,
315846,
},
["Slime Birth"] = {
315839,
},
["Sluggish Potion"] = {
315845,
316100,
},
["Drake of the Four Winds"] = {
315847,
},
["Sickening Potion"] = {
315849,
},
["[DNT] Piing Prisoner"] = {
315852,
},
["Shift Phase [DNT]"] = {
315855,
329411,
331351,
342289,
352240,
354181,
422421,
},
["Cancel Shift Phase and Despawn [DNT]"] = {
315856,
343914,
343915,
348399,
},
["Cascading Disaster"] = {
315857,
},
["Archival Research Database"] = {
315863,
},
["Tenebrous Gateway"] = {
315864,
},
["Throw Anima Container"] = {
315869,
346242,
},
["Summon: Maximus"] = {
315870,
},
["Summon: Floki"] = {
315871,
},
["Anim Test - ReadySpellOmni -> SpellCastOmni -> ChannelCast"] = {
315873,
},
["Anim Test - ReadyOmni to CustomSpell01"] = {
315874,
},
["Fury of N'Zoth"] = {
315875,
316198,
},
["Holy Relic"] = {
315879,
317829,
1245872,
},
["Emeni Soul Chosen"] = {
315883,
},
["Void of Silence"] = {
315887,
315890,
315892,
},
["Cancel Shift Phase [DNT]"] = {
315896,
331352,
354187,
},
["[DNT] IN Redelav Hall"] = {
315898,
},
["Synapse Death"] = {
315899,
},
["Despawn Acidic Aqir"] = {
315905,
},
["Tentacle Skirt"] = {
315908,
315909,
315917,
315922,
315923,
},
["[DNT] Start 8.3 Main Line"] = {
315911,
315912,
315914,
315915,
},
["Relentless Pursuit"] = {
315918,
315945,
389819,
394828,
394829,
444776,
446040,
446044,
1262514,
1262516,
1262517,
},
["Carve Devourer Cleanup"] = {
315920,
},
["Credit: Dragon Remains"] = {
315925,
},
["Post Emeni Quests"] = {
315929,
},
["Mandible Slam"] = {
315947,
},
["Ra-den Energize"] = {
315950,
},
["Veil of Anguish Spawn"] = {
315953,
},
["Black Scar"] = {
315954,
},
["Rod of Reclamation"] = {
315956,
},
["Pacify Gorm"] = {
315957,
},
["Teleport to Mechagon City"] = {
315958,
319451,
},
["Panic Stricken"] = {
315963,
},
["[DNT] Condemn Soul"] = {
315977,
},
["[DNT] Relinquish Soul"] = {
315981,
},
["Corrupted Neuron"] = {
315982,
318896,
},
["[DNT] Create Loot"] = {
315986,
},
["Mail Muncher"] = {
315987,
},
["Bell of Remembrance"] = {
315988,
315989,
315990,
},
["Malevolent Glare"] = {
315991,
316020,
},
["Resolute Courage"] = {
315993,
},
["Haunting Loneliness"] = {
315999,
},
["[DNT] Spawn Adds"] = {
316000,
316001,
},
["Eat Volatile Slurry"] = {
316002,
},
["Aspect Resilience"] = {
316006,
},
["Take Collectible"] = {
316010,
},
["Royal Jelly"] = {
316026,
},
["Eat Noxious Carcass"] = {
316030,
},
["Eat Entropic Carcass"] = {
316031,
},
["Enter Garden ping [DNT]"] = {
316032,
},
["Emeni Move"] = {
316033,
},
["Summon Food"] = {
316038,
},
["Tell Food to Ride"] = {
316039,
},
["Congealed Splash"] = {
316040,
},
["Summon Fragmented Spirit"] = {
316041,
},
["Enter Garden credit [DNT]"] = {
316048,
},
["Set Keystone Map: Operation: Mechagon - Junkyard"] = {
316052,
},
["Set Keystone Map: Operation: Mechagon - Workshop"] = {
316053,
},
["Gargoyle - Mount Anim Replacements"] = {
316055,
},
["Portcullis Chain Pull"] = {
316058,
},
["Bursting Ground"] = {
316061,
316069,
316070,
316071,
429839,
},
["Anima Engine"] = {
316064,
316083,
},
["Corrupted Existence"] = {
316065,
317276,
},
["Extrication"] = {
316066,
318222,
368994,
461278,
},
["[DNT] Shadow of Vexiona VFX"] = {
316067,
},
["Throw Muck"] = {
316072,
319208,
348018,
},
["Mud Slough"] = {
316075,
316078,
316497,
316498,
},
["Scene, Small"] = {
316076,
},
["Broken Crystal"] = {
316079,
},
["Spirit Shackles"] = {
316082,
323962,
324021,
},
["[DNT] Candle Ping"] = {
316091,
},
["Terrifying Shriek"] = {
316093,
350653,
},
["Hold Bone"] = {
316095,
},
["Devour Anima"] = {
316096,
316419,
316423,
320307,
350503,
350597,
365268,
},
["Mending of Aqir"] = {
316097,
},
["[DNT] Enter Phase First Time Cooldown Aura"] = {
316098,
},
["Vile Sting"] = {
316102,
316103,
316105,
316106,
},
["Malefic Rapture"] = {
316107,
324536,
324540,
324557,
417875,
418015,
1253939,
1254057,
},
["[DNT] Failsafe Teleport"] = {
316114,
},
["Mortal Striker"] = {
316141,
},
["Thunder Clapper"] = {
316152,
},
["Thorns of Aqir"] = {
316181,
},
["Start Event [DNT]"] = {
316190,
356074,
356376,
375060,
391908,
407587,
},
["[DNT] Candle Ping 2"] = {
316195,
},
["Awakened Terror"] = {
316200,
316223,
1313762,
1313763,
1314096,
1314097,
1314100,
1314101,
},
["Mythic Add Creature Cosmetics"] = {
316210,
},
["Terror Wave"] = {
316211,
1264693,
},
["Spit Filth"] = {
316212,
316213,
316214,
},
["Visectus Stare"] = {
316221,
331824,
337568,
},
["Noxious Spray"] = {
316222,
421904,
421908,
421915,
421916,
1294934,
1294958,
},
["[DNT] Hide Players - Exit Vehicle Cancels"] = {
316228,
},
["Lost"] = {
316233,
1298796,
},
["Cleaving Strikes"] = {
316235,
316916,
384510,
384512,
440231,
1229313,
},
["Cursed!"] = {
316238,
318329,
1308503,
},
["Placeholder Event Announce: Self [DNT]"] = {
316240,
},
["Dread Obelisk"] = {
316241,
},
["Animate Pebble"] = {
316244,
},
["Skeleton Dance"] = {
316245,
},
["Lesser Stoneskin"] = {
316250,
},
["Cancel Grimshadow"] = {
316251,
},
["Scroll of Teleportation"] = {
316255,
},
["Summon Ta'eran"] = {
316268,
316277,
},
["Lightning Pool Trigger Targetting"] = {
316269,
},
["Lightning Pool Trigger Targetting Aura"] = {
316270,
},
["Dundae's Attire"] = {
316272,
},
["Cultist Boss Melee Override"] = {
316273,
},
["Touch of Pain"] = {
316274,
},
["Waste Marauder"] = {
316275,
},
["Wastewander Skyterror"] = {
316276,
},
["Placeholder Event Announce: Dest [DNT]"] = {
316280,
},
["Rotten Flesh"] = {
316281,
316283,
},
["Infestation"] = {
316285,
336782,
336783,
336788,
433740,
1290652,
1294443,
},
["Reaper Knowledge"] = {
316287,
},
["Test [DNT]"] = {
316288,
332441,
341806,
383890,
401185,
407126,
434971,
452083,
1233427,
1279440,
1279578,
},
["Defend Qadarin credit [DNT]"] = {
316291,
},
["Void Knowledge"] = {
316292,
},
["Cosmetic Boss Submerge"] = {
316299,
316300,
317288,
},
["Pincers"] = {
316311,
317528,
},
["Bubbling Overflow Cosmetic Missile"] = {
316312,
316313,
},
["Dirt Clod"] = {
316314,
316315,
317531,
317532,
317533,
},
["[DNT] Sinstone Golem Chest"] = {
316316,
},
["Dangle Juicy Nibbler"] = {
316317,
},
["Heart Chamber Tentacles"] = {
316324,
},
["Shielded Essence"] = {
316325,
},
["[DNT] Unstable Memory"] = {
316328,
316365,
},
["Read Sins"] = {
316329,
},
["[DNT] Well Fed"] = {
316330,
316335,
316342,
},
["Malevolent Drone"] = {
316337,
},
["Netherforge Muzzle"] = {
316338,
},
["Shadowbarb Drone"] = {
316339,
},
["Wicked Swarmer"] = {
316340,
},
["Speed of Hoof"] = {
316341,
325938,
},
["Wriggling Parasite"] = {
316343,
},
["Horned Blow"] = {
316344,
},
["[DNT] Treasure Chest Spawn"] = {
316345,
316346,
},
["Ravenous Enrage"] = {
316354,
},
["Winged Feather Fall Starting Knockback"] = {
316356,
},
["Vestigial Wings"] = {
316357,
342417,
},
["Lingering Essence of the Bewinged"] = {
316359,
},
["Moonberry's Warning"] = {
316363,
},
["Astral Reflection"] = {
316367,
},
["Wielder of Shadow"] = {
316368,
},
["Kill Credit: Korayn Found"] = {
316369,
},
["Ping Korayn"] = {
316370,
330559,
330599,
330601,
330603,
334868,
},
["Ardenweald Vortex"] = {
316379,
316380,
},
["Wielder of the Void"] = {
316384,
},
["Shadowflame Reflection"] = {
316386,
},
["Ping - Bloody Lump"] = {
316388,
},
["Carry Cushion"] = {
316394,
},
["Shandris Depart ping [DNT]"] = {
316395,
345117,
345118,
},
["Carry Plant"] = {
316396,
},
["The Master's Gaze"] = {
316397,
317941,
},
["[INTERNAL, DNT] Phase Control - A"] = {
316398,
},
["[INTERNAL, DNT] Phase Control - B"] = {
316399,
},
["Maintain Summons: Thiernax Ride [DNT]"] = {
316400,
},
["Summon: Thiernax Ride [DNT]"] = {
316401,
},
["Improved Execute"] = {
316402,
316405,
397569,
397708,
1292024,
},
["[DNT] Ping Vashj to Read"] = {
316407,
},
["Sweep With Plant"] = {
316408,
},
["Homing Copter"] = {
316410,
},
["[DNT] Generic - Devourer Gorger Beam"] = {
316416,
354217,
},
["Load Escape Pod"] = {
316417,
},
["Cancel Maintain Summons: Thiernax Ride [DNT]"] = {
316418,
},
["Wild Hunt on the Move"] = {
316420,
343887,
343888,
},
["[DNT] Anima Missile Transform"] = {
316429,
},
["Ping - Dundae"] = {
316436,
},
["Martial Prowess"] = {
316440,
1273062,
},
["[DNT] Ping Followers to Despawn"] = {
316446,
},
["Fix-It-Stick Acquired"] = {
316447,
},
["Grab Em'"] = {
316448,
},
["[DNT] Ny'alotha Trinket Aura"] = {
316455,
},
["Stunned Bonetooth"] = {
316456,
316495,
343754,
343757,
},
["[DNT] Ny'alotha Trinket Aura CANCEL"] = {
316457,
},
["Illusionary Laughter"] = {
316458,
},
["Bagged Bonetooth"] = {
316462,
},
["Cosmetic - Confused State (Head)"] = {
316465,
1246086,
},
["Neonate Bonetooth"] = {
316466,
316554,
316555,
344814,
},
["[DNT] Ride Vehicle"] = {
316471,
316472,
322787,
344320,
348004,
359445,
381667,
414281,
430586,
446893,
453074,
462799,
465410,
465413,
1225031,
1228484,
1233795,
1281731,
1290647,
1293882,
1296129,
},
["Teleport to Court"] = {
316475,
},
["Defense Repaired Credit"] = {
316476,
},
["Void Stream"] = {
316477,
},
["[DNT] Eject Passenger"] = {
316478,
},
["Corpse Tickler"] = {
316480,
326757,
326758,
326759,
326760,
336794,
},
["Heartpiercer Venom"] = {
316483,
316496,
316506,
316513,
316521,
316524,
},
["[DNT] Aspirant Ritual"] = {
316487,
316488,
316489,
317909,
317921,
317933,
},
["Mantid Fire Bomb"] = {
316492,
316500,
316501,
316512,
316516,
},
["Elusive Quickhoof"] = {
316493,
},
["Thunderous Charge"] = {
316499,
316503,
316508,
},
["Consumed by N'Zoth"] = {
316526,
},
["Speed of the Four Winds"] = {
316530,
},
["Hideous Transformation"] = {
316532,
316581,
316603,
},
["Caustic Drool"] = {
316533,
},
["Carrying Cushion"] = {
316535,
},
["Dark Outburst"] = {
316538,
},
["Summon: Thiernax"] = {
316539,
319103,
319172,
},
["Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316540,
319105,
319173,
},
["Madness: Split Personality"] = {
316557,
},
["Meaty Explosion"] = {
316558,
},
["Cosmetic Noxious Meat Pile"] = {
316570,
},
["Cosmetic Entropic Meat Pile"] = {
316576,
},
["Amberclaw Phermones"] = {
316579,
316586,
316592,
},
["Throw Rubble"] = {
316580,
322734,
323058,
369831,
},
["Veilwalking"] = {
316596,
316654,
347285,
365766,
365879,
},
["[DNT] Kill Credit - Rescue Stewards"] = {
316597,
},
["Shazam!"] = {
316601,
316602,
316613,
},
["Cancel Maintain Summons: Thiernax (Guardian) [DNT]"] = {
316604,
319106,
319174,
},
["Noxious Blast"] = {
316607,
316608,
1270859,
1284452,
},
["Skull Breaker"] = {
316609,
},
["Language Vulpera"] = {
316614,
},
["Devour Vitality"] = {
316615,
316617,
318294,
365400,
365401,
365420,
},
["Improved Rune Tap"] = {
316616,
},
["Enraging Toxin"] = {
316618,
316633,
316636,
},
["Psychic Detonation"] = {
316623,
316626,
},
["Clear Dissolve"] = {
316624,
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
["Void Bond"] = {
316635,
},
["Awakened Mindborer"] = {
316637,
},
["[DNT] Ping Stewards"] = {
316638,
},
["[DNT] Benchflip"] = {
316639,
},
["[DNT] Tableflip"] = {
316640,
},
["[DNT] Throw Fencepost"] = {
316641,
},
["Directing Thiernax"] = {
316649,
},
["Direct Thiernax"] = {
316650,
},
["Revive!"] = {
316653,
},
["Summon Willow"] = {
316655,
317240,
321781,
},
["Willow is Near"] = {
316656,
317239,
},
["Cancel Revive Override Button Aura [DNT]"] = {
316659,
},
["Obsidian Destruction"] = {
316661,
317420,
},
["Dark Swarm"] = {
316663,
316674,
455357,
1298798,
},
["[DNT] Redridge Farmer Vehicle"] = {
316665,
},
["Entropy of the Void"] = {
316666,
316675,
318017,
318025,
318026,
318088,
},
["Changed"] = {
316668,
316729,
},
["Unstable Void Essence"] = {
316672,
1215067,
1215076,
1215087,
1215093,
1215099,
1215101,
1215121,
1215157,
1243586,
1243588,
1243602,
1243605,
1243613,
1243615,
1243616,
1250675,
},
["ReviveCredit [DNT]"] = {
316673,
},
["Germinating Parasite"] = {
316677,
316678,
},
["Cancel Maintain Summons & Override: Eventide Orchard [DNT]"] = {
316685,
},
["Tolbliteration"] = {
316687,
316692,
},
["Trusty Shotgun"] = {
316689,
},
["Irresistible Cheese"] = {
316693,
343087,
},
["Millie's Lemonade"] = {
316696,
},
["Rain of Books"] = {
316697,
316700,
},
["Mycelial Infusion"] = {
316701,
},
["Collapsed Fusion Core"] = {
316706,
},
["Madness: Promised Power"] = {
316707,
},
["[DNT] Generic - Devourer Mite Beam"] = {
316708,
},
["Charged Fusion Core"] = {
316709,
},
["Play Scene: Crisis at Splintertree"] = {
316715,
},
["Flash of Insight"] = {
316717,
316744,
318299,
},
["Script Effect Play Scene"] = {
316719,
319080,
},
["[DNT] Start Mogu Assault"] = {
316720,
316721,
},
["Ren's Stalwart Hound"] = {
316722,
},
["Xinlao"] = {
316723,
},
["[DNT] Credit - Tolbliteration"] = {
316726,
},
["Destroy Dark Fetish"] = {
316731,
},
["[INTERNAL, DNT ]Override Display Power (Bastion Anima)"] = {
316735,
},
["R'frshmnt"] = {
316736,
316738,
316739,
316740,
316741,
},
["Ping - Slime Combine"] = {
316742,
1246962,
},
["Wrathion"] = {
316743,
316747,
316748,
370505,
412562,
},
["Throw Mystery Potion"] = {
316749,
316750,
316757,
316758,
316894,
317480,
},
["Burned Cyst"] = {
316751,
},
["Merging Blood"] = {
316752,
},
["Promised Power"] = {
316759,
316762,
316767,
316772,
},
["Bloody Arrival"] = {
316765,
},
["Denied Power"] = {
316768,
},
["Suppress Resurrection"] = {
316769,
},
["Mind Collapse"] = {
316771,
},
["Well of Life"] = {
316773,
316774,
356794,
},
["Phase B End Early"] = {
316775,
316812,
},
["Hidden Cloak Visual, Suppresses Shoulder Sheathing"] = {
316776,
},
["Whispered Truths"] = {
316780,
316782,
},
["Anima Siphon"] = {
316787,
334848,
334870,
334924,
334925,
334930,
339325,
348285,
348290,
},
["Chains of Agony"] = {
316788,
316789,
},
["Anima Siphon: +40 [DNT]"] = {
316793,
},
["Phase B End Early (Mythic)"] = {
316796,
},
["Return to Cathedral"] = {
316797,
},
["Anima Siphon Charged"] = {
316798,
},
["Ineffable Truth"] = {
316799,
316801,
318303,
318484,
},
["Springfur Alpaca"] = {
316802,
},
["Runic Overflow"] = {
316803,
440097,
},
["Anima Siphon: Check % [DNT]"] = {
316804,
},
["Dummy Vehicle Ping"] = {
316805,
},
["Bestow Power"] = {
316807,
316808,
316888,
},
["Remove a Stack of Bestow Power [DNT]"] = {
316810,
},
["Anima Siphon: +10 [DNT]"] = {
316811,
},
["Cursed Pulse"] = {
316813,
},
["Twisted Appendage"] = {
316815,
316818,
318481,
318482,
318483,
1227295,
1227296,
1227297,
1227300,
1227301,
1303681,
1303682,
1303683,
1303684,
1303685,
},
["Smoldering Egg"] = {
316816,
1253424,
},
["Cosmetic Empowerment Channel"] = {
316817,
},
["The End Is Coming"] = {
316823,
1227316,
},
["[DNT] Cancel - Anima Siphon"] = {
316824,
},
["Fractured Earth"] = {
316837,
},
["Improved Rime"] = {
316838,
},
["Tutorial - Health (DNT)"] = {
316840,
316841,
},
["Mass Draw Anima"] = {
316846,
},
["Unstable Phantasma Lure"] = {
316850,
},
["Maintain Summon: Soul 1 [DNT]"] = {
316851,
},
["Obsidian Ward"] = {
316852,
401279,
},
["Chained to Reliquary [DNT]"] = {
316854,
325556,
},
["Rage of the Stoneborn"] = {
316856,
},
["Ping Creature"] = {
316860,
368260,
},
["Stonedust Miasma"] = {
316861,
316862,
},
["Improved Festering Strike"] = {
316867,
},
["Pulling Thread"] = {
316868,
},
["Wanderlust"] = {
316872,
449383,
},
["Necromantic Summoning"] = {
316874,
},
["Swear Fealty"] = {
316884,
316907,
},
["Anima Barrage"] = {
316886,
316887,
321914,
321915,
321916,
321917,
321922,
322819,
323317,
323318,
323320,
325939,
325940,
325941,
325943,
325948,
337717,
337970,
339025,
339027,
339030,
346632,
346748,
},
["[DNT] Channel Amber Omni"] = {
316889,
},
["[DNT] Cancel - Bestow Power"] = {
316891,
},
["Horrific Visions Hard Objective 2"] = {
316895,
},
["Horrific Visions Hard Objective 1"] = {
316897,
},
["Horrific Visions Medium Objective 1"] = {
316899,
},
["Horrific Visions Medium Objective 2"] = {
316900,
},
["Eyes of the Forest"] = {
316904,
316909,
},
["Spy Nearby"] = {
316905,
},
["Available Sanity Orbs"] = {
316910,
},
["Cosmetic - Ritual Component"] = {
316912,
},
["Sound the Call"] = {
316914,
},
["Stomp Food"] = {
316919,
316921,
316924,
},
["Gastric Fluids"] = {
316923,
316925,
317149,
},
["Poisoned Bite"] = {
316927,
},
["Thiernax Depart ping [DNT]"] = {
316928,
},
["Cast guardian ping spell [DNT]"] = {
316931,
},
["Mayhem Mind Melder"] = {
316932,
316937,
},
["A Tiny Winter Hat"] = {
316934,
},
["Tutorial - LFD (DNT)"] = {
316938,
},
["Witness Soul"] = {
316939,
325109,
},
["Assassin Spawn"] = {
316940,
},
["[DNT] Scene Transition"] = {
316943,
},
["Draconic Descent"] = {
316944,
},
["Blade Area Denial Visual"] = {
316948,
},
["Voracious Charge"] = {
316951,
316952,
},
["[DNT] Cancel Redridge Farmer Vehicle"] = {
316953,
},
["Speak to Herne Credit"] = {
316957,
},
["Ashen Hallow"] = {
316958,
317221,
317223,
330382,
337050,
367918,
},
["Devouring Acid"] = {
316959,
},
["Gouged Eye of N'Zoth"] = {
316964,
316985,
316988,
316989,
},
["Call of the Blades"] = {
316968,
},
["8.3 Raid - Ny'alotha - Push Loot - Boss 12"] = {
316969,
},
["Portal: Icecrown"] = {
316980,
336360,
336365,
},
["Ping Garrick (DNT)"] = {
316982,
},
["\"Defender of Azeroth\": Speak with Highlord Darion Mograine [DNT]"] = {
316983,
},
["Ping Garrick to ride Boar (DNT)"] = {
316984,
},
["Obelisk of the Sun"] = {
316991,
},
["Quick Strike"] = {
316995,
429373,
429374,
436463,
469928,
469929,
},
["Holding Animus Core"] = {
316998,
},
["Umbral Aversion"] = {
317001,
},
["AFM Aura"] = {
317002,
317732,
},
["Ping Dead"] = {
317005,
},
["Sinful Brand"] = {
317009,
317075,
317076,
337044,
},
["Ping Vashj"] = {
317011,
},
["Carry Fruit Barrel"] = {
317012,
},
["[DNT] Ping Vashj to Eat Animus core"] = {
317015,
},
["Necrotic Absorption"] = {
317017,
},
["Empowered Arrow"] = {
317018,
317971,
352666,
},
["Anima Missile"] = {
317024,
317026,
321267,
325547,
326043,
326048,
326056,
326066,
326067,
328093,
328095,
328100,
328101,
328104,
328105,
328106,
328107,
328108,
328109,
328110,
328111,
328236,
328243,
328911,
332826,
},
["Xavian Teachings"] = {
317031,
},
["Event Reset"] = {
317056,
},
["Recruit Veteran Ramkahen Lancers"] = {
317057,
},
["Recruit Veteran Rajani Sparkcallers"] = {
317059,
},
["Demonic Tutor"] = {
317062,
317284,
},
["8.3 Missions - Uldum Accord - Troops Unlocked"] = {
317063,
},
["8.3 Missions - Rajani  - Troops Unlocked"] = {
317064,
},
["Harvest Thoughts"] = {
317066,
317166,
320689,
320690,
322684,
456044,
},
["Wastewander Provisions"] = {
317067,
},
["Boss Spawn"] = {
317068,
},
["Cosmetic Anguish"] = {
317069,
},
["Containment Cell Visuals"] = {
317070,
317095,
317096,
317105,
317145,
324119,
332458,
340472,
343473,
},
["Enter Battle for Tirna Glayn"] = {
317071,
},
["Learn Execute"] = {
317072,
},
["Hjalmar the Undying (DNT)"] = {
317074,
317283,
},
["Tutorial - Begin Class Quest (DNT)"] = {
317078,
},
["Mirror Teleport: Thornhill Manor"] = {
317079,
},
["[DNT] Ping Vashj to Torture Prisoner"] = {
317080,
},
["Chaining"] = {
317081,
317094,
},
["Prideful Soul"] = {
317082,
},
["Undying"] = {
317083,
358679,
},
["[DNT] Maintain Aura: Summon Prideful Soul"] = {
317084,
},
["Empowered Interrogation"] = {
317086,
},
["Play RTC: End of the Road"] = {
317087,
317089,
317098,
},
["Hitching"] = {
317093,
317243,
317244,
317543,
},
["Kill Credit: Corruption Tumor"] = {
317097,
317162,
},
["Learn Instant Poison"] = {
317100,
},
["Summon: Dredbat"] = {
317101,
},
["Evoke Anguish"] = {
317102,
317107,
317112,
317113,
317114,
319347,
319348,
},
["Feasting Soul Eater Area Trigger"] = {
317108,
319421,
319422,
},
["Packmate"] = {
317109,
},
["Play RTC: [???] Centurions Move Out"] = {
317111,
},
["Alert Soulstalker"] = {
317115,
},
["Invitation"] = {
317116,
},
["Phase 2 Transition"] = {
317123,
317132,
317134,
317144,
317146,
},
["[DNT] Credit - Tutorial Rare Kill"] = {
317124,
},
["Draining Channel [DNT]"] = {
317126,
},
["Chyrus's Humility"] = {
317128,
},
["Spawn Harvester"] = {
317129,
},
["Learn Divine Shield"] = {
317130,
},
["Improved Vampiric Blood"] = {
317133,
},
["Portal Room"] = {
317135,
},
["Command Soul"] = {
317139,
317182,
317183,
},
["Anim Replacement - Mistress Dyrax"] = {
317140,
},
["Paladin Dissolve Out (STM)"] = {
317142,
},
["Twilight Devastation"] = {
317147,
317155,
317159,
318276,
318477,
318478,
1225038,
1225039,
1225040,
1225042,
1225043,
1225045,
},
["Grounds -> Temple Base"] = {
317150,
},
["Massive Cleave"] = {
317151,
317188,
320729,
},
["Transfer Vita"] = {
317152,
},
["Temple Base -> Grounds"] = {
317153,
},
["Override: Dread Prelude"] = {
317154,
},
["Transfer Void"] = {
317156,
},
["Destructive Rage"] = {
317157,
},
["Thenios's Wisdom"] = {
317161,
},
["Reactive Mass"] = {
317163,
317164,
},
["Regenerative Expulsion"] = {
317165,
},
["Chained Necromancer"] = {
317167,
},
["[DNT] Ping Mephiles"] = {
317168,
},
["Necrotic Empowerment"] = {
317170,
355948,
355959,
},
["Droman Aliothe's Testimony"] = {
317171,
},
["Transfer Nightmare"] = {
317174,
},
["Sunwarmed Furline"] = {
317177,
},
["[DNT] Ping Vashj to Start Ritual"] = {
317178,
},
["Vesiphone's Purity"] = {
317180,
},
["Xandria's Courage"] = {
317181,
},
["Ping - Ladder Boss Opponents"] = {
317184,
317187,
},
["Droman Tashmur's Testimony"] = {
317185,
},
["Blocker: Stay in Combat Phase"] = {
317186,
},
["Strong Shoulders"] = {
317192,
},
["Summon Themelios"] = {
317195,
},
["Quest Invisibility 1 (DNT)"] = {
317196,
},
["Runic Strikes"] = {
317198,
},
["Summon Stilios"] = {
317199,
},
["Summon Koryfis"] = {
317201,
},
["Vision of Deception"] = {
317203,
},
["Coifcurl's Close Shave Kit"] = {
317204,
},
["Close Cropped"] = {
317205,
},
["Gutgruk (DNT)"] = {
317207,
},
["Gutgruk the Tough (DNT)"] = {
317208,
},
["Instant Healing"] = {
317209,
},
["Void-Touched Skull"] = {
317210,
317211,
318407,
},
["Void-Touched Hands"] = {
317212,
},
["Frostreaper"] = {
317214,
1230301,
1230306,
1233351,
1233609,
1233619,
1233621,
},
["[DNT] Eating"] = {
317215,
362744,
1277477,
},
["Duskmire Elixir"] = {
317216,
},
["Void-Touched Souvenir Totem"] = {
317217,
317218,
317925,
317938,
},
["Void Tendril Pet Leash"] = {
317219,
},
["Necrotic Field (DNT)"] = {
317220,
},
["Overly Sensitive Void Spectacles"] = {
317222,
},
["[DNT] Ping Vashj and Mephiles to End Ritual"] = {
317235,
},
["Summon: Dreadbane"] = {
317236,
317248,
},
["Cosmetic - Venthyr Bell"] = {
317246,
},
["Necrotic Barrier"] = {
317254,
331032,
334794,
},
["Infinite Stars"] = {
317257,
317260,
317262,
317265,
318274,
318487,
318488,
318489,
318490,
1227210,
1227211,
1227212,
1227215,
1227216,
1227217,
1227218,
},
["[DNT] Infesting"] = {
317261,
},
["AFM Stacks"] = {
317263,
},
["Korayn's Testimony"] = {
317264,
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
["AFM Widget Best Cat"] = {
317268,
},
["Ping Stilios"] = {
317269,
317572,
},
["Ping Koryfis"] = {
317270,
317271,
},
["Illusion: Void Edge"] = {
317273,
},
["Failure Credit (DNT)"] = {
317281,
},
["Ping Themelios"] = {
317282,
317573,
},
["Collapsing Mindscape"] = {
317292,
},
["Mind Phase"] = {
317296,
},
["[DNT] Ping Body"] = {
317298,
},
["[DNT] Burning"] = {
317299,
317305,
353675,
1306219,
1306237,
},
["Refresh"] = {
317300,
317316,
343549,
},
["Might of Maldraxxus"] = {
317304,
317685,
320050,
325863,
334387,
334388,
339446,
341090,
341091,
341170,
356699,
362180,
362181,
},
["[DNT] Kill Credit - Crystal 1"] = {
317306,
},
["[DNT] Despawn Bodies"] = {
317308,
},
["\"Defender of Azeroth\": 01 Death Gate Master [DNT]"] = {
317309,
},
["Kyrian Beam Channel"] = {
317310,
317746,
321534,
331309,
},
["[DNT] Kill Credit - Crystal 2"] = {
317312,
},
["[DNT] Kill Credit - Crystal 3"] = {
317313,
},
["[DNT] Kill Credit - Crystal 4"] = {
317314,
},
["[DNT] Place Here"] = {
317317,
},
["Condemn"] = {
317320,
317349,
317483,
317485,
317488,
317497,
326679,
326680,
330325,
330334,
331550,
334017,
337056,
339521,
1290151,
1290155,
1290156,
1290157,
},
["[DNT] Toss Scroll"] = {
317322,
},
["[DNT] Toss Thing"] = {
317323,
},
["Scroll Tray"] = {
317325,
},
["[DNT] Checkpoint 1"] = {
317332,
},
["[DNT] Checkpoint 2"] = {
317333,
},
["[DNT] Checkpoint 3"] = {
317334,
},
["Lady Moonberry's Testimony"] = {
317335,
},
["[DNT] Checkpoint 4"] = {
317336,
},
["Cancel All Conversations"] = {
317338,
332208,
347754,
},
["Play IGC: Reborn"] = {
317340,
317342,
},
["Reluctant Soul"] = {
317341,
338646,
},
["Repentant"] = {
317343,
},
["Fear Stricken"] = {
317345,
317347,
},
["Considering Past Mistakes"] = {
317346,
},
["Summon Lindie"] = {
317351,
322525,
},
["Lindie Springstock"] = {
317353,
343532,
},
["Void Disruption"] = {
317357,
317363,
451751,
},
["Foul Claw"] = {
317362,
},
["Lich Missiles"] = {
317365,
317366,
317368,
317369,
317393,
317399,
},
["Push the Attack"] = {
317373,
317376,
317592,
},
["Stubborn Soul"] = {
317381,
},
["[DNT] Cosmetic Death Spawn State"] = {
317384,
},
["Boarding Up"] = {
317390,
325380,
325407,
325417,
},
["Second Sight"] = {
317394,
},
["Lich Missiles Player Targeting Dummy"] = {
317396,
},
["Ward (Bubble)"] = {
317400,
317402,
},
["Ward Accuser's Sinstone"] = {
317403,
},
["Hammer & Chisel"] = {
317406,
1219534,
},
["[DNT] Cosmetic Cannibalize Spawn State"] = {
317421,
},
["Chamber of Heart RP Scene Script"] = {
317425,
},
["Learn Resurrection"] = {
317429,
},
["Dragging Mephiles"] = {
317431,
320169,
320178,
},
["[DNT] Cancel - Dragging Mephiles"] = {
317437,
},
["Doug Test - Cackle"] = {
317438,
},
["Essence of Chi-Ji"] = {
317439,
317444,
},
["[DNT] Bat Event Over"] = {
317450,
},
["Dribbling Goo"] = {
317453,
317466,
},
["Flag Quest - Convo Seen (DNT)"] = {
317481,
},
["[DNT] Trap Placed"] = {
317486,
317600,
317604,
317606,
317607,
317608,
317609,
317611,
317613,
},
["[DNT] Spear of Courage"] = {
317487,
},
["Condemn Off-Hand"] = {
317489,
},
["Condemned"] = {
317491,
439136,
},
["[DNT] Cosmetic ChannelOmni Spawn State"] = {
317492,
},
["Delay Stun"] = {
317498,
},
["Corrupting Bind"] = {
317503,
},
["Carry Rubble"] = {
317508,
},
["Pulling Leg Beam"] = {
317510,
},
["Gorm Missile"] = {
317514,
317525,
},
["End Summon"] = {
317524,
},
["Equip Saw"] = {
317526,
},
["Assisting Marileth"] = {
317534,
},
["Summoning Voidwalker"] = {
317536,
},
["Ping Marileth"] = {
317540,
},
["Toss Potion"] = {
317541,
1227502,
},
["[DNT] Ping NPC"] = {
317542,
1217722,
},
["Burrowing Mite Leg"] = {
317544,
},
["Wastewander Flamethrower"] = {
317550,
},
["Voidwalker Missile Left (DNT)"] = {
317556,
},
["Swooping Lunge"] = {
317559,
317561,
},
["[DNT] Arcane Bolt"] = {
317562,
},
["Void Stomp"] = {
317563,
317587,
448910,
},
["Voidwalker Missile Right (DNT)"] = {
317564,
},
["Void Dispersal"] = {
317565,
317612,
},
["Carry Exercise Orb"] = {
317568,
},
["Terrified Soul"] = {
317569,
317577,
},
["Carry Many Crates"] = {
317570,
},
["Cosmetic - Slime Lab"] = {
317574,
},
["Strong Shoulders Cleanup"] = {
317575,
},
["Terrified Soul Area Trigger"] = {
317576,
319423,
319424,
},
["Heart Chamber Eye Cover"] = {
317578,
},
["[DNT] Mage Armor"] = {
317580,
},
["Tormenting Backlash"] = {
317589,
342375,
},
["Killing Blow 1H"] = {
317590,
},
["Dueling Warlord Cosmetic Fighting"] = {
317593,
},
["[DNT] Spinning"] = {
317594,
317603,
},
["Amber Vessel Destruction"] = {
317596,
},
["[DNT] Trap Triggered"] = {
317599,
1327938,
},
["Relish in Blood"] = {
317610,
317614,
},
["Burning Bodies"] = {
317615,
},
["Gravitic Entrapment"] = {
317618,
317640,
},
["[DNT] Scourge Attack"] = {
317619,
317629,
},
["General Kaal Defeated"] = {
317620,
},
["Maw-Touched Venom"] = {
317622,
317623,
317624,
317626,
317655,
317657,
},
["Infinite Void"] = {
317627,
317630,
317631,
317634,
317699,
},
["Cosmetic - Ardenweald Kate tests Stuff Spell [DNT]"] = {
317632,
},
["[DNT] Ping Egg"] = {
317633,
},
["[DNT] Cancel Scourge Attack"] = {
317636,
},
["Transcendent Power"] = {
317639,
},
["Titanic Purification"] = {
317647,
},
["Toss Trap"] = {
317650,
317652,
319445,
319979,
320010,
320020,
354272,
354277,
354284,
},
["[DNT] Cocoon"] = {
317651,
317690,
},
["Ping Summoning Controller"] = {
317654,
},
["Insidious Venom"] = {
317661,
323636,
357532,
1302568,
1302621,
1302624,
1302625,
1302662,
1303478,
},
["Rage of the Corruptor"] = {
317669,
},
["Shackled Soul Area Trigger"] = {
317674,
319425,
319426,
},
["[DNT] Throw Bottle Vehicle"] = {
317677,
},
["Anima Cloud"] = {
317678,
},
["Arden Catapult"] = {
317679,
},
["Bell Missiles"] = {
317680,
317681,
},
["Trap Primed"] = {
317683,
},
["[DNT] Hold Bottle"] = {
317684,
},
["[DNT] Explode"] = {
317686,
433552,
436715,
1295169,
},
["Begin Assault"] = {
317687,
},
["[DNT] Cancel - Carriage Ride"] = {
317688,
},
["Necrotic Chains"] = {
317691,
317709,
317712,
317737,
317738,
321270,
335687,
},
["Learn Ability/Skill"] = {
317692,
},
["Summon Vengeful Soul"] = {
317694,
},
["Injured FX"] = {
317696,
},
["Learn Summon Voidwalker"] = {
317697,
},
["Bonespike Visual"] = {
317698,
},
["Summon Tormir"] = {
317701,
},
["[DNT] Throw Javelin"] = {
317702,
317739,
},
["Learn Ghost Wolf"] = {
317704,
},
["Binding Vines"] = {
317705,
},
["Kyrian Healing Missiles"] = {
317714,
317715,
},
["Injured Flying FX"] = {
317717,
},
["Veiled Sight"] = {
317719,
},
["Phase Enforcement"] = {
317722,
317725,
},
["Unchecked Power"] = {
317727,
},
["Free Fae"] = {
317734,
332884,
},
["Dreamweaver's Healing"] = {
317735,
},
["Easeflower"] = {
317741,
},
["Ripe Juicycrunch"] = {
317742,
},
["Crate Toss"] = {
317747,
321404,
},
["Pulling Vines"] = {
317758,
},
["Corruption Death (DNT)"] = {
317762,
},
["Gained Reputation"] = {
317766,
},
["Javelin Leap"] = {
317770,
317771,
317815,
317820,
},
["Paragon Spawn"] = {
317772,
},
["[DNT] Anima State Chest"] = {
317777,
317914,
},
["Stygia Eruption"] = {
317779,
317781,
},
["Ping Warbeast"] = {
317784,
},
["Alpaca Saddlebags"] = {
317795,
},
["Soul Hole Periodic"] = {
317803,
},
["Cosmetic - Bastion Hostile Memory State"] = {
317804,
},
["Magic Quill (No Talking)"] = {
317809,
},
["Soul Hole Area Trigger"] = {
317810,
319427,
319428,
},
["Sicklethorn Vines"] = {
317811,
},
["Remove Sicklethorn Vines"] = {
317812,
317813,
},
["Moat Trigger"] = {
317814,
},
["Extracting Histories"] = {
317817,
},
["Abom Explosion Credit"] = {
317822,
},
["Abom Explosion Scene"] = {
317823,
},
["[DNT] Visions Food Buff"] = {
317828,
},
["[DNT] Credit - Elite Objective Complete"] = {
317831,
317832,
317833,
},
["Kill Credit: Elite Objective"] = {
317834,
},
["Niya's Instructions"] = {
317837,
},
["Rapier in Wolf"] = {
317842,
},
["Radiating Blade"] = {
317853,
317857,
317862,
317863,
},
["Draconic Empowerment"] = {
317859,
317860,
},
["Stolen Blood"] = {
317861,
},
["Warm Up Maldraxxus Finale Scenario"] = {
317867,
},
["Stupefying Glare"] = {
317873,
317874,
318975,
318976,
318977,
},
["Javelin Throw"] = {
317875,
317876,
319411,
319924,
324309,
351082,
351185,
},
["Energized Spirit"] = {
317878,
319444,
351078,
},
["Tutorial - Mounts (DNT)"] = {
317879,
},
["Hindering Soot"] = {
317880,
317882,
317883,
317884,
},
["Tutorial - Specs (DNT)"] = {
317881,
},
["Void Blessing"] = {
317885,
},
["Jump To Dest, Set Anchor"] = {
317886,
},
["[DNT] Credit - War Wagon"] = {
317887,
},
["[DNT] Credit - War Wagon Objective Complete"] = {
317888,
},
["[DNT] Ping Vashj to Run Off to Ritual Site"] = {
317889,
},
["Play Flute"] = {
317891,
},
["Shard of Sanity"] = {
317896,
},
["Stoneshard Dagger"] = {
317899,
},
["Drinking Mysterious Vial"] = {
317910,
},
["Hemorrhagic Burst"] = {
317915,
},
["Razor Clip"] = {
317916,
},
["Memory Extraction Phasing"] = {
317917,
},
["Placing Spider"] = {
317919,
317922,
317924,
},
["Stygian Rush"] = {
317923,
},
["[DNT] Enrage Ready"] = {
317930,
},
["Forsworn Doctrine"] = {
317936,
331213,
},
["[DNT] Activate Stalkers"] = {
317937,
},
["[DNT] Generic - Kyrian Cast Omni"] = {
317945,
},
["[DNT] Deactivate Stalkers"] = {
317946,
},
["Gorm Glue"] = {
317948,
317950,
317952,
317954,
317955,
317960,
},
["[DNT] Ping Vashj to Fight Mor'Bitan"] = {
317949,
},
["Interact (Send Event) [DNT]"] = {
317953,
319580,
319928,
351855,
359771,
362591,
362989,
397361,
},
["Spell Thrower"] = {
317957,
},
["Blink Step"] = {
317958,
322292,
327811,
329013,
329749,
329750,
337780,
338837,
339913,
342005,
357199,
},
["Dark Lash"] = {
317959,
338917,
358836,
365708,
},
["Dustborn Storm"] = {
317962,
317972,
1283123,
},
["Burden of Knowledge"] = {
317963,
},
["[DNT] Ping Vashj to Shoot Mor'Bitan"] = {
317964,
},
["[DNT] Spear Visual"] = {
317977,
387029,
},
["Cypher of Extrication"] = {
317978,
},
["Infuse Anima"] = {
317982,
346735,
},
["Crashing Strike"] = {
317985,
335531,
336447,
},
["Cosmetic - Bastion Friendly Memory State"] = {
317987,
},
["Not USed"] = {
317988,
},
["In Normal Phase"] = {
317992,
},
["Tutorial - Holy Power (DNT)"] = {
317993,
317994,
},
["Inert Guardian"] = {
317995,
},
["Summon Starchy"] = {
317996,
},
["Summon Kevin"] = {
317997,
350680,
350681,
},
["Gaze from Beyond"] = {
317999,
},
["Quest Launch [DNT]"] = {
318004,
416710,
},
["Warlord's Challenge"] = {
318006,
},
["Duel Strike"] = {
318007,
318012,
318023,
},
["Enter The Path of Totality"] = {
318008,
},
["Obliterated Soul"] = {
318010,
318011,
},
["Duel Soak Visual Area Trigger"] = {
318018,
},
["Duel Soak Visuals"] = {
318019,
318020,
},
["Necrotic Spear"] = {
318022,
},
["Collect Eggling"] = {
318027,
318033,
318042,
318047,
318048,
318050,
318054,
},
["Collect Egg"] = {
318029,
},
["Duel Fixate"] = {
318030,
},
["[DNT] Summon Stingers"] = {
318034,
318035,
},
["Summon Caster"] = {
318036,
},
["Duel Cover"] = {
318037,
},
["[DNT] Warning Bell"] = {
318041,
318043,
},
["Anima Stores"] = {
318046,
321927,
},
["Silky Shimmermoth"] = {
318051,
},
["Deathbringer's Flayedwing"] = {
318052,
},
["Summon: Quest Crypt 1 [DNT]"] = {
318053,
},
["Might of Blades"] = {
318055,
318057,
},
["Summon: Quest Crypt 2 [DNT]"] = {
318056,
},
["Humble Resolve"] = {
318058,
},
["[DNT] Aqir Egg"] = {
318061,
},
["Anima-Filled [DNT]"] = {
318064,
},
["Carry Heart"] = {
318066,
},
["Summon: Quest Crypt 3 [DNT]"] = {
318067,
},
["Unbalanced"] = {
318071,
},
["Summon: Quest Crypt 4 [DNT]"] = {
318072,
},
["Nodding Off"] = {
318073,
318074,
318075,
},
["Unholy Axe"] = {
318080,
318081,
},
["Emeni's Heart"] = {
318082,
},
["Stone Fiend on Arm [DNT]"] = {
318083,
},
["Toss Heart"] = {
318084,
},
["Maintain Summon Temel [DNT]"] = {
318089,
},
["Summon Gateway"] = {
318091,
},
["Traverse Dimensions"] = {
318092,
318093,
319314,
319341,
},
["Activate Gateway"] = {
318094,
318095,
318096,
318097,
318098,
472482,
},
["[DNT] Gyrocopter Rope"] = {
318099,
},
["[DNT] Carry Incubator"] = {
318100,
},
["[DNT] Marked"] = {
318101,
},
["Finishing Blow"] = {
318102,
},
["Summon Temel: QUEST [DNT]"] = {
318103,
},
["Ping - Marileth"] = {
318104,
},
["Vesper of Veilflight"] = {
318105,
318107,
},
["[DNT] Summon Parts"] = {
318106,
},
["Boon of the Black Prince"] = {
318108,
},
["Necromancy Ring"] = {
318119,
},
["Shadow Slip"] = {
318121,
318126,
},
["Consumed by Void"] = {
318123,
318129,
},
["[DNT] Dark Sermon 04"] = {
318130,
},
["[DNT] Dark Sermon 05"] = {
318131,
},
["[DNT] Dark Sermon 06"] = {
318132,
},
["Blessing of the Damned"] = {
318133,
},
["Ping Mograine"] = {
318136,
368016,
},
["[DNT] Advance Stage"] = {
318138,
},
["[DNT] Credit - Egg Hatched"] = {
318139,
},
["Shadow Ground Visual"] = {
318140,
},
["Cosmetic Unstable Afterimage"] = {
318142,
},
["Unstable Afterimage"] = {
318143,
},
["Cosmetic - Moonbeam State"] = {
318144,
},
["Hollowed Dredbat Fang"] = {
318145,
},
["Slay"] = {
318147,
318204,
327772,
327774,
355269,
429377,
429378,
429379,
436464,
442424,
},
["Cosmetic - Frozen Memory State"] = {
318150,
},
["Horn Aura"] = {
318153,
},
["[DNT] Credit - Yu'gaz Picked"] = {
318155,
},
["Release Memory"] = {
318156,
318167,
318175,
318176,
318177,
318353,
},
["[DNT] Credit - Bitey Picked"] = {
318157,
},
["[DNT] Credit - Reginald Picked"] = {
318160,
},
["[DNT] Credit - Spike Picked"] = {
318161,
},
["Bug Dissolver"] = {
318164,
318172,
319189,
331009,
331015,
},
["Bone Wing Visual"] = {
318166,
},
["[DNT] Place Meat"] = {
318168,
},
["[DNT] Ping - Beast Meat"] = {
318169,
},
["[DNT] Credit - Chunk of Meat"] = {
318170,
},
["[DNT] Ping - Bug Meat"] = {
318171,
},
["[DNT] Credit - Bug Meat"] = {
318173,
},
["[DNT] Credit - Void Meat"] = {
318180,
},
["Anima Spit"] = {
318181,
},
["[DNT] Ping - Void Meat"] = {
318182,
},
["Cosmetic - Night Warrior State"] = {
318183,
},
["The Horned Hunter"] = {
318186,
321057,
},
["The Night Warrior"] = {
318188,
},
["[DNT] Hop"] = {
318191,
},
["Event Horizon"] = {
318196,
319261,
362206,
363735,
411164,
425422,
425423,
425433,
425436,
1233968,
1234898,
1234899,
1234900,
1234901,
1235291,
1252819,
1257711,
1257713,
1257916,
1257921,
1257922,
1257923,
1260359,
},
["Weight of Infinity"] = {
318197,
},
["[DNT] Necro Orb"] = {
318199,
},
["[DNT] Ping - Void Meat (Daily)"] = {
318200,
},
["Holy Burst"] = {
318201,
318205,
318206,
318208,
1246213,
},
["[DNT] Ping - Amathet Toys"] = {
318203,
},
["[DNT] Ping - Sandstone Hatchling"] = {
318209,
},
["Surging Vitality"] = {
318211,
318212,
318270,
318495,
318499,
},
["Honed Mind"] = {
318214,
318216,
318269,
318494,
318498,
},
["Soul Shard Missile"] = {
318215,
},
["Willow's Protection"] = {
318217,
},
["Deadly Momentum"] = {
318218,
318219,
318268,
318493,
318497,
1250271,
1250272,
},
["Racing Pulse"] = {
318220,
318227,
318266,
318492,
318496,
},
["[DNT] Ping - Mogu Anima"] = {
318228,
},
["Ardenweald Zipline"] = {
318235,
318261,
},
["Summon Ash Elemental"] = {
318236,
319419,
},
["Warlord's Might"] = {
318238,
},
["Death (DNT)"] = {
318240,
},
["Summon Veilwing"] = {
318241,
},
["[DNT] Ping - Royal Jelly"] = {
318244,
},
["Summon Specter"] = {
318246,
318247,
330789,
330790,
},
["[DNT] Credit - Royal Jelly"] = {
318249,
},
["Unstable Damage Watcher"] = {
318253,
},
["Ashen Bolt"] = {
318255,
347153,
},
["Anima Overload"] = {
318259,
325599,
325600,
338291,
338293,
},
["Begin Conversation"] = {
318288,
318290,
318291,
318292,
323934,
325198,
325199,
325200,
},
["Blessing of the Archon"] = {
318295,
345499,
},
["Unmaking"] = {
318296,
},
["Heat Scanner"] = {
318298,
},
["Shadowbarb Hatchling"] = {
318300,
318320,
318321,
318328,
318330,
318333,
},
["Slime Poison"] = {
318306,
},
["Slime Volley"] = {
318309,
318311,
318315,
},
["[DNT] Change Name - Bitey"] = {
318310,
},
["[DNT] Play RTC: Kleia's Ascension"] = {
318313,
},
["Alert Zelek"] = {
318314,
},
["Awaken (DNT)"] = {
318318,
},
["[DNT] Minus Kill"] = {
318322,
},
["[DNT] Normal  Kill"] = {
318323,
},
["[DNT] Elite Kill"] = {
318324,
},
["[DNT] Rare Kill"] = {
318325,
},
["[DNT] Rare Elite Kill"] = {
318326,
},
["Listen to Moonberry Credit [DNT]"] = {
318331,
},
["[DNT] Credit - Training Complete"] = {
318332,
},
["[DNT] Level Up"] = {
318338,
},
["Avatar of the Shadowlands"] = {
318339,
318342,
318344,
},
["[DNT] Generic - Kyrian Ready Omni"] = {
318343,
},
["Sunset (DNT)"] = {
318347,
},
["[DNT] Kill"] = {
318348,
},
["Soul Stream"] = {
318350,
318366,
},
["Stormstout Brew"] = {
318352,
},
["Night Warrior Cleanup"] = {
318355,
},
["[DNT] Change Name - Yu'gaz"] = {
318356,
},
["[DNT] Change Name - Reginald"] = {
318357,
},
["[DNT] Change Name - Spike"] = {
318358,
},
["Unleashing Anima"] = {
318362,
319923,
},
["[DNT] Hatchling Dance"] = {
318372,
},
["Well Gorged Achievement Tracker"] = {
318373,
},
["Missile: Summon Manifestation (Flavor) [DNT]"] = {
318374,
},
["Periodic: Cast Missile (Flavor) [DNT]"] = {
318375,
},
["Summon Manifestation (Flavor) [DNT]"] = {
318376,
},
["Amber Bolt Targeting"] = {
318377,
},
["Steadfast Resolve"] = {
318378,
},
["Expert Advice Emeni"] = {
318379,
},
["Heart Chamber Rim Effect"] = {
318380,
},
["Absorbing Charge"] = {
318382,
318383,
318395,
},
["Expert Advice Marileth"] = {
318390,
},
["Great Worm's Foul Stench"] = {
318391,
318619,
},
["Breath From Beyond"] = {
318394,
},
["Reconstituted Blood"] = {
318396,
},
["[DNT] Flag Daily Tracker"] = {
318398,
},
["Play Scene - Cosmetic Flavor"] = {
318399,
},
["Expert Advice Are'lon"] = {
318400,
},
["Cosmetic - Stoneskin - Gargoyle"] = {
318401,
},
["Ashen Gale"] = {
318402,
},
["Push Wheelbarrow"] = {
318403,
352558,
1255304,
},
["Tenderizing Smash"] = {
318406,
},
["Discordant Whispers"] = {
318409,
318491,
},
["Ashen Storm"] = {
318418,
318420,
318605,
},
["Green Potion"] = {
318425,
409636,
},
["Stew Ward"] = {
318426,
318987,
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
["Swarmed"] = {
318452,
457742,
},
["Aqir Egg Cluster"] = {
318453,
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
["[DNT] Gateway to Beyond"] = {
318533,
318536,
},
["Gateway to Beyond"] = {
318534,
},
["[DNT] Portal Cast Enabled"] = {
318535,
},
["Voidstarved"] = {
318537,
},
["[DNT] Jump Out"] = {
318545,
},
["Private Showing"] = {
318546,
318593,
},
["Leave Incubator"] = {
318549,
},
["Vil'thik Mutation"] = {
318550,
},
["Anima Spear"] = {
318563,
318577,
318578,
318599,
318703,
318885,
318903,
318914,
319345,
},
["All-Seeing Eyes"] = {
318571,
},
["Fox Hunting"] = {
318582,
},
["The Plan"] = {
318591,
},
["Vile Proclamation"] = {
318623,
318656,
318673,
318705,
326417,
326418,
},
["Floor 6"] = {
318624,
},
["Floor 11"] = {
318627,
},
["Floor 16"] = {
318628,
},
["Summon Paranomos"] = {
318633,
},
["Minions!"] = {
318634,
318936,
348772,
},
["Summon Racklesnatz"] = {
318637,
},
["Summon The Goob"] = {
318639,
},
["Floor 1"] = {
318648,
352894,
},
["Corrupted Viscera"] = {
318657,
318678,
318688,
318708,
318714,
},
["Slippery Lil' Guy"] = {
318679,
},
["Scamper!"] = {
318680,
442414,
442415,
1281715,
},
["Tripped"] = {
318685,
},
["Catch Renny"] = {
318692,
318693,
},
["[DNT] Curling"] = {
318695,
},
["[DNT] Immune To Bolster"] = {
318696,
},
["Ravenous Hatred"] = {
318706,
318795,
318811,
318816,
318837,
318845,
319057,
319115,
319476,
},
["Cue Paranomos"] = {
318709,
318719,
},
["Anima Empowerment"] = {
318718,
},
["Catch that Fox!"] = {
318722,
318726,
318733,
318802,
318803,
318882,
318883,
},
["Cue Racklesnatz"] = {
318731,
318732,
318749,
318750,
},
["Escape Timer"] = {
318735,
},
["Cancel Fox Hunting"] = {
318752,
},
["Chase Mouse"] = {
318753,
},
["Cue the Goob"] = {
318756,
318757,
},
["Psychophage Spawn"] = {
318766,
318767,
},
["Psychic Burst"] = {
318768,
319013,
},
["Empowered Synapses"] = {
318769,
},
["Psychophagic Anomaly"] = {
318770,
318969,
},
["Collect Anima"] = {
318776,
318778,
322476,
},
["Ghostly Cosmetic (Hover, Allow While Dead)"] = {
318781,
},
["Summon Mage"] = {
318782,
318783,
},
["Anima Wisp"] = {
318792,
},
["Cancel All Maintain Summons/Despawn Personal Phase [DNT]"] = {
318794,
},
["Bladed Slash"] = {
318796,
},
["Raise Spectres"] = {
318798,
330788,
},
["Catch Renny: Ardenweald Credit"] = {
318805,
},
["Catch Renny: Bastion Credit"] = {
318806,
},
["Slashing Edge"] = {
318807,
},
["Portal to Paradise"] = {
318820,
},
["Grasping Death"] = {
318825,
318830,
},
["Netherhollow"] = {
318826,
},
["Erupting Strikes"] = {
318835,
318841,
318857,
},
["Sin Bolt"] = {
318844,
319447,
341133,
344946,
},
["Cosmetic Summon In Gargoyle Male"] = {
318858,
324237,
344872,
},
["Ravenous Shield"] = {
318860,
},
["Lingering Flies"] = {
318862,
},
["Foul Stench From Beyond"] = {
318872,
},
["Catch Renny: Maldraxxus Credit"] = {
318874,
},
["Renny"] = {
318876,
},
["Renny Hidden Passive"] = {
318886,
},
["Renny Blink"] = {
318887,
},
["You're Interesting"] = {
318902,
318904,
},
["Bladerang"] = {
318911,
318979,
318992,
},
["Cancel maintain summons"] = {
318912,
347828,
347832,
347834,
347835,
},
["Grasping Spirit"] = {
318920,
318924,
318925,
},
["Grasping Spirit Teleport Self"] = {
318928,
},
["Vulpin Shenanigans"] = {
318939,
},
["Sinblade"] = {
318946,
319009,
},
["Festering Belch"] = {
318949,
334927,
},
["Next Realm!"] = {
318953,
},
["Ability Chooser"] = {
318954,
},
["Manor of Minions"] = {
318959,
},
["Fist of Krengaath"] = {
318988,
318996,
318997,
319077,
319087,
319088,
319092,
319093,
319094,
319095,
319096,
},
["Fist of Krengaath Dummy Aura"] = {
318989,
},
["Deathgrasp Armor"] = {
318998,
},
["Voice of the Jailer"] = {
319000,
},
["Shuddering Blast"] = {
319001,
},
["Ravenous Dive"] = {
319002,
319014,
1245404,
1245406,
1245839,
1248151,
1248153,
1257693,
1259403,
1259824,
},
["Release the Hounds!"] = {
319003,
319007,
},
["Desperate Frenzy"] = {
319011,
},
["Misty Step"] = {
319012,
337887,
},
["[DNT] Burrow"] = {
319018,
319024,
319025,
},
["Regenerative Molt"] = {
319021,
319022,
347539,
},
["Darkened Gust"] = {
319026,
},
["Call Psychophages"] = {
319028,
},
["Improved Shiv"] = {
319032,
},
["Punch Tree"] = {
319034,
},
["Create Sealed Scroll of Soul Rot"] = {
319035,
},
["[DNT] Mustered Wagon"] = {
319036,
},
["[DNT] Mustering"] = {
319037,
},
["Flummoxed"] = {
319039,
},
["Elethium Weights"] = {
319041,
347968,
},
["Read Inquisitor Stelia's Sinstone"] = {
319043,
},
["Gorgoa"] = {
319044,
326951,
},
["Read Inquisitor Vilhelm's Sinstone"] = {
319049,
},
["Summon Vanquished Soul"] = {
319052,
},
["Elethium Veil"] = {
319056,
356954,
},
["Floor 21"] = {
319060,
},
["Floor 26"] = {
319061,
},
["[DNT] Credit Check"] = {
319062,
319072,
},
["Improved Wound Poison"] = {
319066,
},
["[DNT] Willowblossom Gossip Convo 1"] = {
319067,
},
["[DNT] Willowblossom Gossip Convo 2"] = {
319068,
},
["[DNT] Willowblossom Gossip Convo 3"] = {
319069,
},
["Corrosive Gunk"] = {
319070,
328531,
338889,
340210,
340211,
340219,
1215412,
1215413,
},
["[DNT] Willowblossom Combat Convo 1"] = {
319073,
},
["[DNT] Willowblossom Combat Convo 2"] = {
319074,
},
["[DNT] Create Tonal Mallet"] = {
319075,
},
["Play Scene: Easy Money"] = {
319081,
347682,
},
["Darkwing Rebel"] = {
319083,
321933,
321941,
328220,
},
["Mist Decoy"] = {
319085,
319086,
319089,
},
["Pedestal Used (DNT)"] = {
319102,
},
["Lightspawn Freed (DNT)"] = {
319108,
},
["Combining"] = {
319109,
420286,
463482,
1242050,
1254539,
1255825,
1255826,
1255827,
1255828,
},
["Speak with Alexstrasza Credit"] = {
319114,
},
["[DNT] Ping - Watcher Doors Closing"] = {
319116,
},
["Cosmetic Stalker Siphon"] = {
319117,
},
["Dormant Stoneborn Executor"] = {
319118,
},
["Construction Window: Stoneborn Executor [DNT]"] = {
319119,
},
["Contribute Anima [DNT]"] = {
319122,
},
["Ping Alexstrasza for RP"] = {
319123,
},
["[DNT] Wielding Fearbreaker"] = {
319130,
},
["Cancel Stew Ward"] = {
319133,
},
["Light Ritual (DNT)"] = {
319137,
},
["Sylvan Crash"] = {
319138,
319140,
},
["Cleansing Sphere"] = {
319139,
319141,
319142,
},
["Override: Inquisitor Stelia [DNT]"] = {
319143,
},
["Mite Holding Soul"] = {
319144,
},
["Teleport to Mite"] = {
319146,
},
["Fist of Krengaath Unlurk FX"] = {
319148,
},
["Ping Varlassen 1"] = {
319154,
},
["Anima Blast"] = {
319155,
319156,
340061,
353592,
364194,
368731,
},
["Ask for Secret Credit"] = {
319159,
},
["Light's Boon"] = {
319160,
},
["[DNT] Cancel Convo - Uldir Diagnostic"] = {
319161,
},
["[DNT] Cancel Convo - Network Diagnostics"] = {
319162,
},
["[DNT] Cancel Convo - Uldaman Diagnostics"] = {
319163,
},
["[DNT] Cancel Convo - Ulduar Diagnostics"] = {
319164,
},
["[DNT] Cancel Convo - Chamber Intro"] = {
319165,
},
["Return with Book Credit"] = {
319166,
},
["Cancel Knockback Trigger"] = {
319169,
},
["[DNT] Titan Channel"] = {
319170,
},
["Countercurse Channel Done credit"] = {
319176,
},
["Cast Counter Curse"] = {
319177,
345021,
345227,
},
["Cosmetic Glow"] = {
319179,
},
["Channel Portal"] = {
319180,
319183,
1241576,
1268963,
},
["Perform Counter-curse!"] = {
319181,
},
["[DNT] Generic - Dark Kyrian Drain Beam Channel on Stalkers"] = {
319182,
},
["Petrifying Roar"] = {
319186,
},
["Field of Blossoms"] = {
319191,
320101,
342761,
342774,
342781,
},
["Devourer Beam"] = {
319193,
319436,
},
["Kill Credit: Destroy Statue [DNT]"] = {
319195,
388737,
},
["Kill Credit: Dig Dirt [DNT]"] = {
319196,
},
["Kill Credit: Destroy Planks 2 [DNT]"] = {
319198,
},
["Kill Credit: Destroy Planks 3 [DNT]"] = {
319200,
},
["Kill Credit: Open Shutters [DNT]"] = {
319201,
319396,
},
["Finish Them My Way Conversation"] = {
319202,
},
["Kill Credit: Light Candle 1 [DNT]"] = {
319203,
},
["Kill Credit: Light Candle 2 [DNT]"] = {
319204,
},
["Kill Credit: Light Candle 3 [DNT]"] = {
319205,
},
["Elethium Diffuser"] = {
319206,
319209,
347969,
347970,
356851,
356852,
},
["Petrifying Ash"] = {
319207,
},
["Social Butterfly"] = {
319210,
320127,
320130,
320209,
320212,
},
["Soothing Voice"] = {
319211,
320267,
},
["Empowered Chrysalis"] = {
319213,
320009,
},
["Somnambulist"] = {
319216,
320235,
},
["Podtender"] = {
319217,
320221,
320224,
320225,
320226,
348121,
350041,
},
["Tutorial -  Remind Use Item"] = {
319220,
},
["Glitter Burst"] = {
319224,
319400,
},
["Petrifying Shout Followup Missile"] = {
319225,
},
["Corrupted Fangs"] = {
319226,
319228,
},
["Animaeic Crush"] = {
319227,
},
["Wrathful Invocation"] = {
319229,
},
["Unholy Pact"] = {
319230,
319232,
319233,
319236,
319238,
319240,
319243,
319245,
319248,
319249,
319255,
},
["[DNT] Scene - Restart Forge"] = {
319242,
319888,
320205,
320206,
},
["Siphon the Wicked"] = {
319250,
319253,
},
["Siphon Rage"] = {
319251,
319490,
},
["Kill Credit: Light Candle 4 [DNT]"] = {
319252,
},
["Lure Beam"] = {
319254,
},
["Ping Bunny + Update Phase [DNT]"] = {
319256,
},
["Disarm Countermeasure"] = {
319257,
},
["[DNT] Cancel - Webbed"] = {
319263,
},
["[DNT] Magni Exclusion"] = {
319264,
319265,
},
["Lure Knockback Event"] = {
319267,
},
["Summon Ash Elemental Add Unlurk FX"] = {
319272,
},
["Elethium Muzzle"] = {
319276,
},
["Shadow Gust"] = {
319277,
319282,
},
["Veteran of the Fourth War"] = {
319278,
},
["Elethium Alembic"] = {
319279,
},
["Elethium Beacon"] = {
319280,
},
["Elethium Lifegourd"] = {
319281,
},
["Generic Dust Poof Visual - Charge or Leap arrival Visual"] = {
319283,
},
["Elethium Teardrop"] = {
319285,
},
["Final Say"] = {
319286,
},
["Elethium Lantern"] = {
319287,
},
["Elethium Censer"] = {
319288,
},
["Animaeic Absorption"] = {
319291,
},
["[DNT] Scene - Uldum Intro"] = {
319299,
319302,
319303,
},
["Ping Varlassen 2"] = {
319300,
},
["Mushroom Ring Checker"] = {
319301,
},
["Summon Macabre"] = {
319306,
},
["Summon Ash Elemental Broadcast Local Push Data"] = {
319307,
},
["Glimmer Pollinate"] = {
319308,
},
["Kill Credit: End of the Road"] = {
319312,
319313,
},
["Midnight Rose"] = {
319315,
},
["Animaeic Energy"] = {
319316,
},
["[DNT] Credit - Zan-Tien Lore"] = {
319317,
},
["[DNT] Credit - Dokani Lore"] = {
319318,
},
["[DNT] Credit - Baruk Lore"] = {
319319,
},
["[DNT] Credit - Rajani Lore"] = {
319320,
},
["[DNT] Event - Serpent Masters Read"] = {
319321,
319329,
},
["[DNT] Event - Will of Stone Read"] = {
319322,
319331,
},
["[DNT] Event - Power Through Blood Read"] = {
319323,
319330,
},
["[DNT] Event - Origins Read"] = {
319324,
319332,
},
["Matriarch Appears"] = {
319333,
319378,
319379,
},
["Cancel Matriarch"] = {
319337,
},
["[DNT] Blood Casting"] = {
319338,
},
["[DNT] Blood Channel"] = {
319339,
},
["[DNT] Channel Lightning"] = {
319340,
},
["[DNT] Subjugation"] = {
319342,
},
["Seismic Thunder"] = {
319343,
},
["Infinity's Toll"] = {
319346,
321428,
},
["Improved Reincarnation"] = {
319352,
},
["[DNT] Phalynx Transform"] = {
319358,
},
["Kill Credit: Find Fragment [DNT]"] = {
319359,
359612,
},
["Test  AOE Sinstone Golem Spell"] = {
319360,
319362,
},
["Summon Humon'gozz"] = {
319361,
},
["Planting Mushroom"] = {
319368,
},
["Dreadful Exhaust"] = {
319375,
},
["[DNT] Mirror Bunny Ping"] = {
319377,
},
["[DNT] Teleport - Back to Palace"] = {
319381,
},
["[DNT] Generic - Dark Kyrian Beam Channel Omni on Stalkers"] = {
319382,
},
["Dread Chaos"] = {
319383,
319384,
319385,
319404,
},
["Exiting..."] = {
319387,
},
["Desiccating Formula"] = {
319388,
319418,
},
["Ping Tizo"] = {
319389,
},
["Necrotic Empowered"] = {
319392,
},
["Kill Credit: Destroy Planks 1 [DNT]"] = {
319393,
},
["Void Destruction"] = {
319401,
319402,
319944,
1215161,
},
["[DNT] Scene - Restart Engine"] = {
319405,
319410,
319413,
},
["Coalesced Sin"] = {
319406,
319409,
},
["Rakheo Area Trigger"] = {
319407,
},
["Phaestus, Genesis of Aeons"] = {
319408,
319590,
319901,
320241,
334043,
348164,
},
["Floor 31"] = {
319412,
},
["[DNT] Javelin Throw"] = {
319415,
},
["Creepy Crawlers"] = {
319417,
319440,
319443,
329238,
329239,
345414,
346862,
346863,
},
["Flitting Bites"] = {
319429,
319536,
},
["[DNT] POI Prereq"] = {
319430,
},
["Cosmetic Transform: Revendreth Statues"] = {
319433,
},
["Cosmetic Cancel All Stoneborn Transforms"] = {
319434,
},
["Soulless Shell"] = {
319435,
},
["Invis and Stalker"] = {
319437,
319461,
},
["Summon Wrigglemortis"] = {
319438,
},
["[DNT] Ping - Reset Gossip"] = {
319448,
},
["Spike Controller Timer"] = {
319450,
319464,
319468,
319577,
319833,
331555,
331559,
331563,
},
["Spike"] = {
319452,
319455,
319469,
319837,
},
["[DNT] Suppress Gossip"] = {
319453,
},
["Call of the Elder Druid"] = {
319454,
426784,
426790,
},
["Pulling Tendril"] = {
319456,
},
["Anima Burst"] = {
319457,
337210,
339450,
346377,
},
["[DNT] Ping - Questline Complete"] = {
319458,
},
["Comment Ping Emeni"] = {
319462,
},
["Dionae Combat Pulse"] = {
319463,
319467,
319471,
},
["Start Maldraxxus Finale Scenario"] = {
319466,
},
["[DNT] Reset Names"] = {
319472,
},
["[DNT] Ping - Mount Up"] = {
319474,
},
["Forsworn Clemency"] = {
319475,
},
["Ping Dredgers [DNT]"] = {
319491,
},
["Uprooting Creature - Uprooting [DNT]"] = {
319492,
},
["Eye of the Jailer: Current Tier 00"] = {
319493,
},
["Eye of the Jailer: Current Tier 01"] = {
319494,
},
["Eye of the Jailer: Current Tier 02"] = {
319495,
},
["Eye of the Jailer: Current Tier 03"] = {
319496,
},
["Uprooting Creature - Cleanup [DNT]"] = {
319498,
},
["Dummy Bat Hanging Anim"] = {
319499,
},
["[DNT] Grant Supplies"] = {
319501,
319587,
319596,
},
["Cosmetic - Slime Cauldron"] = {
319502,
},
["Eye of the Jailer: Current Tier 04"] = {
319503,
},
["Burdening Shackles"] = {
319505,
319509,
},
["Hateful Outburst"] = {
319506,
},
["Carefully Skinning"] = {
319508,
},
["Careful Skinning"] = {
319511,
322727,
322776,
322792,
},
["Matriarch Death"] = {
319512,
},
["Unknown Anomaly"] = {
319513,
319520,
},
["Siphon Hate"] = {
319514,
319529,
319532,
319533,
},
["[DNT] Reuse Me [MTMM]"] = {
319515,
},
["[DNT] See Mikanikos Hammer"] = {
319516,
},
["Uprooting Creature - Complete [DNT]"] = {
319518,
},
["Leave the Battle"] = {
319523,
},
["Hurl Kyrian Hammer"] = {
319525,
},
["Periodic Summon Attackers"] = {
319527,
319530,
336765,
336766,
},
["[DNT] Summon Kyrian"] = {
319528,
321429,
321430,
321431,
325592,
325598,
330787,
331002,
335065,
335066,
339462,
},
["[DNT] Reset Faction"] = {
319534,
},
["Shadowy (Necromantic)"] = {
319540,
},
["Wing Gust"] = {
319541,
319559,
319569,
374797,
},
["Overflowing Chalice"] = {
319544,
336839,
357747,
},
["[DNT] Kill Credit: Vesper"] = {
319550,
},
["Dust Storm Weather"] = {
319554,
},
["Construct Hasty Barricade"] = {
319556,
},
["Barricaded"] = {
319557,
},
["Dredger's Hammer"] = {
319565,
},
["Harry"] = {
319566,
},
["Override: Inquisitor Vilhelm [DNT]"] = {
319570,
},
["Communing channel done credit"] = {
319578,
},
["Anima Prey Search"] = {
319579,
319582,
},
["[DNT] Countdown"] = {
319581,
344064,
416721,
},
["Eject All Players [DNT]"] = {
319588,
},
["Stone Shattering Leap"] = {
319592,
319941,
319962,
},
["[DNT] Talking Heads 01"] = {
319593,
},
["[DNT] Talking Heads 02"] = {
319594,
327153,
},
["[DNT] Talking Heads 03"] = {
319595,
327157,
},
["Sacrificed to N'Zoth"] = {
319601,
},
["Unlock Shortcut"] = {
319605,
319649,
},
["Shortcut - Floor 11"] = {
319607,
},
["[DNT] Fade to White"] = {
319612,
342205,
351497,
},
["[DNT] Fade From White"] = {
319613,
325536,
},
["[DNT] Completion Dummy Ping"] = {
319615,
},
["Echelon Energize"] = {
319616,
},
["Prepare Anima Strike"] = {
319618,
},
["Displacement Trap"] = {
319619,
319627,
319634,
319636,
320155,
320183,
320834,
334199,
},
["[DNT] Paralytic Toxin"] = {
319621,
},
["Maldracite Targeting Realignment"] = {
319622,
},
["Anima Whirl"] = {
319623,
},
["Highest Floor"] = {
319624,
},
["Phantasmal Parasite"] = {
319626,
319765,
473577,
},
["Hide Death Knights (DNT)"] = {
319630,
},
["Summon Shandris (DNT)"] = {
319631,
319635,
320110,
320111,
320119,
323677,
323678,
},
["Reclaimed Soul"] = {
319637,
},
["Instakill AOE"] = {
319638,
332910,
},
["[DNT] Anima Ward Ping"] = {
319640,
},
["Teleport to Ledge [DNT]"] = {
319641,
356135,
},
["Door of Shadows Teleport Visuals [DNT]"] = {
319642,
},
["Empyreal Reflexes"] = {
319644,
},
["[DNT] Gauntlet Right"] = {
319647,
},
["Broker's Bargain"] = {
319648,
},
["Vicious Headbutt"] = {
319650,
},
["Hungering Drain"] = {
319654,
319655,
},
["Carry Sinstone Medium 3 [DNT]"] = {
319656,
},
["Essence Surge"] = {
319657,
320862,
},
["[DNT] Gauntlet Left"] = {
319658,
},
["[DNT] Breastplate"] = {
319659,
},
["[DNT] Neckplate"] = {
319660,
},
["Override Energy Bar Color (Blue)"] = {
319662,
346322,
},
["[DNT] Credit - Minus Kill"] = {
319665,
},
["[DNT] Transition to Boss Phase"] = {
319667,
319670,
327424,
},
["[DNT] Transition To Boss Phase"] = {
319668,
},
["Spectral Reach"] = {
319669,
},
["Bolt of Overwhelming Power"] = {
319673,
332357,
},
["AICast: Despawn Personal Phase [DNT]"] = {
319675,
340697,
353003,
},
["Stunned & Knocked down"] = {
319680,
},
["Blocker: No Phase Aura"] = {
319681,
},
["8.3 N'Zoth Raid - Obsidian Destroyer - Boss - [INTERNAL] Damage Add - 01 Damage - TJS"] = {
319683,
},
["Living Essence"] = {
319684,
330470,
},
["Severing Smash"] = {
319685,
},
["Essence Absorption"] = {
319687,
319688,
330468,
},
["Enter Torghast (DNT)"] = {
319692,
},
["[DNT] Fearstalker Slain By Accuser"] = {
319700,
},
["Blood Torrent"] = {
319702,
319703,
326389,
1303230,
1303235,
},
["[DNT] Place Crystal"] = {
319704,
},
["[DNT] Red Shadowy Effect"] = {
319705,
},
["[DNT] Sabotage Obelisk"] = {
319708,
},
["Skirmishing Pounce"] = {
319711,
319714,
},
["Juggernaut Rush"] = {
319713,
319715,
319718,
},
["Night Warrior Burst"] = {
319716,
320052,
320053,
320059,
320065,
349950,
349952,
349953,
349955,
355272,
355274,
355275,
355281,
},
["Brutish Crash"] = {
319719,
},
["Maw Jump to Cocyrus"] = {
319721,
319722,
328867,
328941,
348311,
350000,
350001,
350004,
},
["Tainted Projection"] = {
319723,
},
["[DNT] Generic - Kyrian Impact"] = {
319725,
},
["[DNT] Eridia Conversation"] = {
319726,
},
["Empyreal Roar"] = {
319727,
},
["Reverse Cast: Drain Anima [DNT]"] = {
319730,
},
["[DNT] HoO Interior"] = {
319731,
},
["Living Slime Flesh"] = {
319732,
324366,
324377,
},
["Stone Call"] = {
319733,
319734,
},
["[DNT] Activate Obelisk"] = {
319736,
},
["Summon Gormtamer Tizo"] = {
319740,
},
["Reflected Light"] = {
319742,
319771,
319772,
321411,
321493,
},
["[DNT] Rendle Work on Gargon"] = {
319747,
319748,
},
["CH03 Personal Phase"] = {
319750,
},
["Maw Jump to Planes of Torment"] = {
319751,
319752,
},
["Maw Jump to Crucible of the Damned"] = {
319754,
319756,
},
["Throughput Conduit Entry"] = {
319755,
},
["Survival Conduit Entry"] = {
319757,
},
["Utility Conduit Entry"] = {
319758,
},
["[DNT] Cancel Conversation"] = {
319759,
319768,
338602,
345190,
361131,
361862,
363803,
364056,
364260,
365079,
366481,
366482,
366483,
366485,
366487,
366502,
366568,
366569,
366570,
366572,
366761,
366772,
366783,
368752,
368834,
369228,
369441,
369449,
370116,
371474,
371481,
373697,
373719,
373847,
374078,
374435,
374464,
374843,
383324,
383360,
383966,
392857,
392975,
394360,
394374,
394510,
394511,
396837,
397345,
397944,
399955,
400560,
403055,
403343,
403572,
403581,
404081,
408240,
426100,
435099,
435346,
435530,
435562,
436301,
440690,
440692,
440693,
463400,
464254,
1221546,
1221547,
1221548,
1221669,
1224336,
1224361,
1224687,
1235103,
1236672,
1236673,
1308969,
},
["Pet Wander Controller"] = {
319762,
},
["ForceCast: Conversation 1 [DNT]"] = {
319763,
},
["Conversation 1 [DNT]"] = {
319764,
},
["Eye of the Jailer: Add Points"] = {
319766,
319769,
335346,
335348,
335350,
335352,
335353,
340449,
343018,
345040,
345049,
345603,
347464,
347465,
347466,
347467,
347468,
347469,
347470,
347471,
347472,
347473,
347474,
347475,
347476,
347477,
347478,
347479,
348090,
348182,
348183,
348594,
354832,
},
["Start Private Conversation [DNT]"] = {
319767,
},
["Beckon Slime"] = {
319776,
319777,
324459,
324490,
326247,
326248,
326273,
327062,
327063,
327064,
327067,
327068,
327224,
327228,
327229,
327230,
327232,
327581,
327584,
327585,
327586,
327587,
327597,
327598,
327599,
327600,
327603,
327604,
327605,
327608,
327609,
327612,
327613,
327614,
328663,
333417,
333418,
333419,
335514,
335517,
335524,
335525,
339209,
339210,
339211,
339217,
339218,
339219,
},
["Converge"] = {
319779,
},
["Consume Slime"] = {
319780,
},
["[DNT] Sin'dane Ping"] = {
319784,
},
["Night Warrior Charge (DNT)"] = {
319785,
},
["Empowered Visuals Only [DNT]"] = {
319810,
},
["In Breach"] = {
319818,
},
["Regal Bite"] = {
319821,
},
["Lord Chamberlain's Protection"] = {
319823,
},
["[DNT] Play RTC: Workshop Move Out"] = {
319824,
},
["Metal Spike"] = {
319834,
319838,
331554,
331558,
331562,
},
["[DNT] Credit - Banner Interact"] = {
319839,
},
["[DNT] Credit - Zara'thik War Banner"] = {
319841,
},
["Ping Breach Controller"] = {
319842,
},
["Land of the Dead"] = {
319874,
319887,
319897,
319900,
319902,
319909,
321226,
333626,
333627,
},
["Soul Barrier State"] = {
319884,
},
["Ping Breach Members"] = {
319885,
},
["Soul Repel"] = {
319886,
},
["Putrefied Flesh"] = {
319889,
319890,
},
["Fractured Anima Crystal"] = {
319892,
},
["Tainted Anima Crystal Ping"] = {
319893,
},
["Tainted Anima Siphon Missile"] = {
319896,
},
["Auto-Attack Replacement"] = {
319905,
320578,
320590,
},
["Anima Breath"] = {
319910,
319917,
},
["Sin Vision"] = {
319911,
},
["Unraveling Horror"] = {
319916,
},
["Unraveling Abomination"] = {
319920,
319921,
320075,
320391,
320392,
320393,
320406,
321959,
},
["Mirror Teleport: Sanctuary of the Mad"] = {
319932,
},
["Tainted Anima Crystal Transform"] = {
319933,
},
["[DNT] Teleport: Dredhaven"] = {
319934,
},
["Anima Projection"] = {
319937,
323728,
},
["Portraying Gul'dan"] = {
319945,
},
["Test Jump Up"] = {
319946,
},
["Grashaal Ride [DNT]"] = {
319948,
},
["Teleport to Balcony [DNT]"] = {
319950,
},
["Improved Shuriken Storm"] = {
319951,
},
["Void Control <NYI>"] = {
319953,
},
["Reverse Cast Ride Seat 2"] = {
319955,
320318,
364983,
},
["Flesh Collapse"] = {
319956,
},
["[DNT] Diffuse Flower"] = {
319961,
},
["Mirror Teleport: The Shrouded Asylum - 1b"] = {
319963,
},
["Enter Scenario"] = {
319964,
341823,
434492,
},
["Stone Destruction"] = {
319965,
},
["Unraveling Frenzy"] = {
319966,
363027,
363028,
},
["[DNT] Collect Rune of Adroit Ingenuity"] = {
319967,
},
["Treasure Controller"] = {
319968,
},
["[DNT] Ping Plague Deviser to Say Goodbye (First Location)"] = {
319971,
},
["Diffusing Flower"] = {
319972,
},
["Built for War"] = {
319973,
332841,
332842,
},
["Enduring Gloom"] = {
319978,
321012,
},
["Move As One"] = {
319982,
333104,
},
["Wasteland Propriety"] = {
319983,
333218,
333221,
333251,
},
["Soul Viscera"] = {
319984,
},
["Ranged Override"] = {
319985,
},
["Fetid Bite"] = {
319994,
323885,
},
["Crackling Anima"] = {
319995,
320006,
},
["Drum Cosmetic"] = {
319999,
},
["Sinister Cleave"] = {
320002,
},
["Putrid Slam"] = {
320018,
},
["Skeletal Archer Cosmetics"] = {
320024,
},
["[DNT] Cosmetic Boss Channel"] = {
320025,
},
["Reanimated"] = {
320026,
},
["Death's Door (DNT)"] = {
320027,
338598,
},
["Exit Torghast (DNT)"] = {
320030,
},
["Treasure Key Placeholder"] = {
320031,
320032,
},
["Flame of Knowledge"] = {
320033,
},
["Agonizing Backlash"] = {
320035,
},
["Necromantic Barrier"] = {
320036,
},
["Plagued Carrion"] = {
320040,
},
["Glimmering Illusion"] = {
320041,
320071,
320077,
320078,
320098,
320134,
320773,
320776,
},
["[DNT] Anima Barrier"] = {
320042,
},
["[DNT] Barrier Periodic"] = {
320044,
},
["Anima Incorporation"] = {
320046,
},
["[DNT] Anima Missile"] = {
320047,
357133,
357134,
},
["Power of the Night Warrior"] = {
320049,
349949,
355270,
355442,
},
["Locked"] = {
320051,
320172,
320173,
320457,
320458,
320459,
320460,
320482,
352837,
352884,
355276,
355277,
355278,
368242,
376718,
376719,
376720,
376721,
1237384,
1283778,
1303092,
1303301,
1303306,
1303307,
1303311,
1303312,
1303313,
1303314,
1303972,
1308919,
1309193,
1310203,
},
["Monitor"] = {
320054,
398048,
1218374,
1220409,
1237368,
1245208,
1249168,
1261696,
1267035,
1289420,
1293346,
1293450,
1296364,
1296365,
},
["Toxic Seepage"] = {
320062,
320066,
320068,
329603,
},
["Night Warrior Heal"] = {
320064,
349951,
355273,
},
["Return [DNT]"] = {
320073,
338859,
339077,
339078,
339082,
339083,
339084,
339085,
339086,
339087,
339088,
339089,
1241968,
},
["Oribos - Portal Between Floors - Up - North"] = {
320074,
},
["Portal: Oribos Floors"] = {
320076,
},
["Whimsy Barb"] = {
320081,
},
["Portal: Oribos Floors - Down"] = {
320082,
},
["Oribos - Portal between Floors - Down - North"] = {
320083,
},
["Shandris Joins (DNT)"] = {
320086,
},
["Tyrande Joins (DNT)"] = {
320087,
},
["[DNT] Paragon Shield Channel"] = {
320088,
},
["Teleport: Area A"] = {
320089,
},
["Steel Vortex"] = {
320091,
320094,
320095,
324082,
},
["Great Horn of the Runestag"] = {
320092,
320096,
},
["Blood and Glory"] = {
320102,
320112,
320114,
320287,
},
["Guider of Souls"] = {
320108,
320118,
},
["Pick Up Key"] = {
320109,
355288,
355290,
355293,
},
["Mist Form"] = {
320116,
324599,
329413,
},
["Move Players to Arena"] = {
320117,
320315,
320316,
320330,
},
["Slime Injected"] = {
320121,
320128,
320129,
332581,
},
["Magic is Everywhere"] = {
320122,
},
["Call Misty Allies"] = {
320123,
320131,
},
["[DNT] Spell Visual - Necro Casting"] = {
320124,
},
["[DNT] Has Spear"] = {
320126,
},
["Belch Slime"] = {
320135,
333921,
458610,
},
["Belch Sludge"] = {
320138,
320159,
320161,
320163,
320367,
320368,
320369,
320373,
320375,
343667,
343668,
343669,
343670,
343671,
},
["Diabolical Dooooooom!"] = {
320141,
320142,
},
["Buzz-Saw"] = {
320144,
320145,
330434,
1214653,
},
["Catch Spear"] = {
320146,
},
["Faerie Charm"] = {
320148,
},
["PvP Mechanic Dueling Ring Area Trigger"] = {
320149,
},
["[DNT] Flavor Area Trigger"] = {
320151,
},
["In the Dueling Pit"] = {
320153,
},
["Portal: Oribos"] = {
320160,
344597,
344598,
359102,
359473,
},
["Glorified"] = {
320165,
},
["Portal: Ardenweald Sanctum"] = {
320166,
},
["Throw Buzz-Saw"] = {
320168,
326523,
326536,
},
["Summon Garrick - Combat Training (DNT)"] = {
320175,
},
["Eye of the Jailer: Summon Malefic Shadehound"] = {
320176,
},
["Eye of the Jailer: Summon Mawsworn Sentry"] = {
320181,
},
["Shimmer Down"] = {
320185,
320188,
320234,
},
["Eye of the Jailer: Summon Mawsworn Stalker"] = {
320189,
},
["Eye of the Jailer: Summon Mawsworn Soulweaver"] = {
320190,
},
["Eye of the Jailer: Summon Mawsworn Guard"] = {
320191,
},
["Eye of the Jailer: Summon Mawsworn Inquisitor"] = {
320192,
},
["Eye of the Jailer: Summon Mawsworn Shackler"] = {
320193,
},
["[DNT] Cosmetic Kyrian Melee Periodic"] = {
320194,
},
["Eye of the Jailer: Summon Mawsworn Blackguard"] = {
320195,
},
["[DNT] Cosmetic Kyrian Melee Faked Attack"] = {
320198,
},
["[DNT] Cosmetic Kyrian Melee Faked Combo"] = {
320199,
},
["Stitchneedle"] = {
320200,
334487,
},
["Eye of the Jailer: Summon Deathdealer Ankoros"] = {
320201,
},
["Eye of the Jailer: Summon Grallox"] = {
320202,
},
["Eye of the Jailer: Summon Interceptor Blieforn"] = {
320203,
},
["Summon Garrick - (STM)"] = {
320211,
},
["Necro Bolt"] = {
320214,
339223,
342358,
1254433,
},
["Exploding Gormling"] = {
320215,
},
["Checking Main Ability Used (DNT)"] = {
320220,
},
["Tutorial - Check Resource"] = {
320222,
},
["Tutorial - Player Has Enough Points (DNT)"] = {
320223,
},
["Depleted Shell"] = {
320227,
},
["Pod Dissolve In"] = {
320228,
320231,
},
["Explosive Contrivance"] = {
320230,
320232,
},
["Aggro Ping [DNT]"] = {
320233,
},
["Devourer Spawn"] = {
320236,
320237,
331258,
368559,
},
["Stacking Test 1"] = {
320238,
},
["[DNT] Kill Mor'Bitan -- AOE"] = {
320239,
},
["Stacking Test 2"] = {
320240,
},
["[DNT] Remove Phaestus"] = {
320242,
},
["Oozing Slime"] = {
320243,
320255,
320256,
320263,
320282,
320283,
320290,
320312,
320778,
343918,
},
["The Final Strike"] = {
320245,
347594,
},
["Combat Pt 2 Base Tutorial - Point System Start"] = {
320246,
},
["Combat Tutorial Pt 2 - Ability Reminder"] = {
320247,
},
["Combat Tutorial Pt 2 - Clear Tutorials"] = {
320250,
},
["Combat Tutorial Pt 2 - Point Usage Reminder"] = {
320251,
},
["Combat Tutorial Pt 2 - Tutorial Finished"] = {
320260,
},
["PvP Mechanic Purge Debuffs"] = {
320265,
},
["Comment Ping Vashj"] = {
320270,
},
["Displacement Trap DEBUG"] = {
320271,
320275,
},
["Spectral Transference"] = {
320272,
320277,
320278,
333222,
345701,
},
["Paul's Test Spell"] = {
320273,
},
["Check Player Class, Change Trigger (DNT)"] = {
320274,
},
["Blood and Glory Energy Bar"] = {
320276,
},
["Blood and Glory Energize (Cooldown)"] = {
320279,
},
["Mass Transference"] = {
320281,
},
["Tutorial - Check Combo Points"] = {
320284,
},
["Slime Squish"] = {
320285,
343673,
},
["Squish Slime"] = {
320286,
320777,
343674,
344002,
},
["Hold Anima Lantern"] = {
320288,
329000,
333398,
},
["Rogue - Eviscerate Proc (DNT)"] = {
320289,
},
["One With Death"] = {
320293,
342360,
},
["One with Death"] = {
320294,
},
["Spawn Runes"] = {
320295,
376722,
},
["Lingering Spite"] = {
320297,
356975,
},
["Dripping Bones"] = {
320298,
320304,
320308,
320309,
},
["Necromantic Bolt"] = {
320300,
},
["Field of Dreams"] = {
320302,
370062,
},
["Spear of Kalliope"] = {
320311,
},
["Swallowed Anger"] = {
320313,
},
["Revitalizing Ooze"] = {
320319,
},
["Lucky Dust"] = {
320322,
320401,
},
["Comment Ping Helpers"] = {
320323,
},
["Garrick Charge to Dest (DNT)"] = {
320324,
},
["Charge Check (DNT)"] = {
320325,
320595,
320597,
},
["Displaced Blastwave"] = {
320326,
320327,
320329,
320723,
320727,
320730,
324090,
},
["Push Back"] = {
320333,
},
["Ping - Ardenweald Approach"] = {
320339,
},
["Warrior - Charge Proc (DNT)"] = {
320340,
320344,
},
["Bulk Extraction"] = {
320341,
},
["Awaken Creation"] = {
320358,
334612,
348371,
},
["Improved Disrupt"] = {
320361,
},
["Embalming Ichor"] = {
320363,
320365,
320366,
327664,
334476,
},
["[DNT] Upstairs"] = {
320371,
355555,
},
["[DNT] Downstairs"] = {
320372,
355556,
},
["Improved Warding (NYI)"] = {
320383,
},
["Combat Tutorial Pt 2 - Rage (DNT)"] = {
320385,
},
["Bouncing Glaives"] = {
320386,
},
["Perfectly Balanced Glaive"] = {
320387,
},
["Combat Tutorial Pt 2 - Rage Reminder"] = {
320388,
},
["[DNT] Stewards Riding Bron"] = {
320389,
320395,
320396,
320399,
},
["Slam Check (DNT)"] = {
320394,
},
["Coated with Slime"] = {
320400,
},
["[DNT] Right Chains"] = {
320403,
},
["Ping Passenger 2"] = {
320404,
},
["[DNT] Left Chains"] = {
320410,
},
["[DNT] Chain Ping"] = {
320411,
320414,
},
["Chaos Fragments"] = {
320412,
},
["Looks Can Kill"] = {
320415,
},
["Blazing Path"] = {
320416,
},
["Improved Sigil of Misery"] = {
320418,
},
["Rush of Chaos"] = {
320421,
},
["Ping - Whisper Vyn"] = {
320423,
},
["Clear Debris"] = {
320425,
320426,
},
["Glowing Trail"] = {
320427,
},
["Ping - Bone Growth"] = {
320432,
},
["Using Catalyst"] = {
320433,
},
["Ping - Angier"] = {
320434,
},
["Ping - Xennir"] = {
320435,
},
["Ping - Wig'nit"] = {
320436,
},
["Ping - Guard Talk"] = {
320454,
320855,
},
["Hack Tendon"] = {
320463,
323793,
},
["Shadow Well"] = {
320464,
320571,
320573,
320574,
345931,
},
["_JKL - Spell Visual Scene Script Test"] = {
320469,
},
["Spawn Levers"] = {
320471,
376655,
1283771,
},
["Lever"] = {
320475,
320477,
324356,
324373,
418471,
418472,
418473,
1283775,
1283776,
},
["Staggered"] = {
320480,
409599,
410699,
},
["Corroded Claws"] = {
320512,
},
["Jagged Spines"] = {
320517,
320518,
320519,
338959,
338960,
338963,
345754,
345755,
},
["Wasting Blight"] = {
320529,
320542,
},
["[DNT] Hold Broom"] = {
320533,
},
["It's Time to Rock"] = {
320559,
},
["AICast: Hollow Rock Disguise [DNT]"] = {
320565,
},
["Skip Engine of Nalak'sha Scenario [DNT]"] = {
320570,
},
["Skip Halls of Origination Scenario [DNT]"] = {
320572,
},
["[DNT] Summon Trigger"] = {
320575,
},
["Obliterating Ooze"] = {
320576,
328762,
},
["Stonehead's Best Bud Benefits"] = {
320577,
},
["Release Me (Drop Down)"] = {
320579,
339199,
},
["Create Light Snack [DNT]"] = {
320581,
},
["Charge Knockback (DNT)"] = {
320583,
320585,
320605,
320767,
},
["[DNT] Spell Visual - Necromancer Channeling"] = {
320584,
336780,
},
["Larion Feathers"] = {
320588,
},
["Throw Flesh"] = {
320589,
325469,
326745,
334747,
336158,
338653,
338939,
},
["Swarm of Enemies"] = {
320592,
427024,
},
["Heaving Retch"] = {
320596,
320697,
320699,
320700,
441097,
441116,
441126,
441130,
},
["Portraying Kil'jaeden"] = {
320599,
},
["Infuriating Growl"] = {
320602,
},
["Portraying Argus, The Unmaker"] = {
320603,
},
["Combat Pt 2 DOT Tutorial (DNT)"] = {
320604,
},
["Aggro Radius Check (DNT)"] = {
320606,
320649,
320705,
320741,
320766,
328550,
},
["Proper Attack Check (DNT)"] = {
320607,
},
["Ranged - Root (DNT)"] = {
320608,
},
["Check Corruption DoT (DNT)"] = {
320609,
},
["Thrashing Whirl"] = {
320611,
320617,
},
["Decrepitude"] = {
320613,
320615,
},
["Blood Gorge"] = {
320614,
320630,
},
["Slime Siphon"] = {
320616,
320618,
320619,
320620,
320627,
341080,
},
["Combat Pt 2 DoT Tutorial"] = {
320622,
320625,
320626,
320629,
},
["[DNT] Messana Ping 2"] = {
320623,
},
["[DNT] Messana Ping 3"] = {
320624,
},
["Carrion Eruption"] = {
320631,
},
["Necro Laser"] = {
320632,
},
["Slime Siphon - Spawn Nodules"] = {
320633,
},
["Summon Fragmented Pox"] = {
320634,
},
["Vengeful Bonds"] = {
320635,
},
["Fetid Gas"] = {
320637,
320646,
328146,
},
["Ashen Cascade"] = {
320638,
320648,
320650,
},
["Bewilder!"] = {
320640,
},
["Reveal!"] = {
320641,
441796,
441932,
448309,
},
["Brutal Combo"] = {
320644,
},
["Check Shadow Word: Pain DoT (DNT)"] = {
320652,
},
["Summon Reldorn"] = {
320653,
},
["Stay on the Move"] = {
320658,
321467,
},
["Niya's Tools: Burrs"] = {
320659,
},
["Niya's Tools: Poison"] = {
320660,
},
["Niya's Tools: Herbs"] = {
320662,
},
["Shake Vigorously"] = {
320669,
},
["Chain Harvest"] = {
320674,
320748,
320749,
320751,
320752,
320762,
321310,
321311,
337054,
368583,
376034,
376036,
376037,
376038,
376039,
376045,
376047,
376048,
376055,
},
["Decal Test - LIA - DO NOT USE"] = {
320675,
},
["Xandria's Resolve"] = {
320677,
320680,
},
["Ping Reldorn"] = {
320681,
320682,
320683,
321055,
321288,
},
["Portal Down Visual"] = {
320684,
},
["Breach Burnout"] = {
320686,
},
["Swift Patrol"] = {
320687,
321527,
},
["Bird Cave Personal Phase SHift"] = {
320691,
},
["Start Conversation and Fight"] = {
320694,
},
["Xav"] = {
320695,
},
["Bone Claw"] = {
320696,
},
["Library Teleporter"] = {
320698,
325099,
},
["Anima Resource"] = {
320704,
320712,
},
["Vicious Warbanner"] = {
320707,
320709,
320716,
332736,
347629,
347630,
},
["Set Clear Skies DEBUG (DNT)"] = {
320713,
},
["Set Medium Fog DEBUG (DNT)"] = {
320714,
},
["Blood Hunger"] = {
320717,
},
["Shaman - Melee Checker (DNT)"] = {
320719,
},
["Death by Sparkles"] = {
320721,
},
["Auto-Attack Override"] = {
320724,
320732,
},
["[DNT] Void Chest Effect"] = {
320725,
},
["Colossal Exhumation"] = {
320726,
},
["Greeters on the Move"] = {
320731,
320808,
321180,
},
["Cancel Greeters on the Move"] = {
320733,
320809,
321181,
321182,
},
["Knockback (DNT)"] = {
320735,
},
["Play RTC: Big Bad Drust Arrives"] = {
320742,
320743,
},
["Surge of Earth"] = {
320746,
320747,
320756,
344478,
},
["Ping Garrick Check Finish (DNT)"] = {
320757,
},
["Mana Tide"] = {
320763,
1217525,
},
["Quest Interact Visual"] = {
320764,
},
["Check Moonfire DoT (DNT)"] = {
320769,
},
["Unrestrained Fury"] = {
320770,
343006,
},
["Icy Shard"] = {
320771,
},
["[DNT] Ritual Tower Personal Phase"] = {
320781,
},
["Summon Power Crystal"] = {
320787,
326899,
},
["Frozen Binds"] = {
320788,
320790,
323730,
357298,
397385,
},
["9.0 Carry Maldraxxus Barrel"] = {
320796,
},
["Escort Spawn Safety"] = {
320797,
},
["Carry Debris"] = {
320799,
},
["Edgelurker"] = {
320800,
320820,
},
["Hungry Claw"] = {
320803,
},
["Experimental Squirrel Bomb"] = {
320804,
320811,
320823,
},
["Crescent Strike"] = {
320805,
},
["Quest Tracker Gallath"] = {
320810,
},
["[DNT] Broker Channel on Cage"] = {
320812,
},
["Final Bargain"] = {
320822,
},
["Hand of the Void"] = {
320824,
320826,
},
["Quest Tracker Renavyth"] = {
320828,
},
["Check Pet (DNT)"] = {
320833,
},
["Hypertune Anima"] = {
320838,
},
["Equip Saw + Mace"] = {
320841,
},
["Aerial Rocket Chicken Barrage"] = {
320844,
321011,
321061,
},
["Quest Tracker Phantoriax"] = {
320845,
},
["Learn Door of Shadows"] = {
320846,
},
["Quest Tracker Indri"] = {
320850,
},
["Learning Tame Beast"] = {
320852,
},
["Directed Strike"] = {
320854,
},
["Corpse Pile"] = {
320857,
321108,
334119,
334182,
335007,
335008,
1287896,
},
["Learn Hunter Abilities"] = {
320858,
},
["Unholy Slam"] = {
320859,
},
["Don't See Kee-La (DNT)"] = {
320867,
},
["Horrific Dictionary"] = {
320868,
320964,
},
["Light-Tinged Scraps"] = {
320869,
},
["Flash-Echo Focus"] = {
320870,
321008,
},
["Vandal's Zeal"] = {
320871,
321152,
},
["Flashbox"] = {
320872,
321153,
},
["Searing Lantern"] = {
320873,
},
["Fallen Priest's Blessing"] = {
320874,
350068,
},
["Consuming Refrain"] = {
320875,
},
["Holyfire Draught"] = {
320876,
},
["Mark of Righteous Protection"] = {
320877,
321168,
},
["Holy Hellstone"] = {
320878,
321171,
},
["Idea Eater"] = {
320879,
},
["Painwheel"] = {
320880,
},
["Schaden Fluorite"] = {
320881,
321179,
},
["Red-Hot Mindpokers"] = {
320882,
},
["Rat-Corpse Bag"] = {
320883,
},
["Impulsor"] = {
320884,
},
["Modified Impulsor"] = {
320885,
},
["Catharstick"] = {
320886,
321197,
},
["Painbreaker Psalm"] = {
320887,
336165,
336167,
351631,
},
["Mind Exploder"] = {
320888,
},
["Diary of Necrotic Thoughts"] = {
320889,
},
["Psychic Wallet"] = {
320890,
},
["Commandment of Contagion"] = {
320891,
},
["Puppetmaster's Strings"] = {
320892,
444294,
452778,
},
["Cruelty Censer"] = {
320893,
},
["Animagrips"] = {
320894,
},
["Thick Burlap Sash"] = {
320895,
},
["Enchanted Shroud"] = {
320896,
},
["Warm Blanket"] = {
320897,
321286,
},
["Seeker's Scroll"] = {
320898,
321629,
},
["Wand Grease"] = {
320899,
},
["Pandemonium Lens"] = {
320900,
},
["Whizzard Hat"] = {
320901,
321634,
},
["Bombardier's Etching"] = {
320902,
},
["Chaos Invitation"] = {
320903,
321661,
321665,
321667,
},
["Manascale"] = {
320904,
},
["Sapphire Prism"] = {
320905,
},
["Scroll of Explosure"] = {
320906,
321594,
},
["Highly-Polished Handmirror"] = {
320907,
},
["Sorcerer's Frozen Soul"] = {
320908,
},
["Eldritch Teachings"] = {
320909,
},
["Constellation Shield"] = {
320910,
321417,
},
["Resolute Medallion"] = {
320911,
},
["Tundrid Phial"] = {
320912,
},
["Everwarm Socks"] = {
320913,
},
["Chronomancer's Hourglass"] = {
320914,
},
["Grisly Icicle"] = {
320915,
333393,
348007,
},
["Triune Ward"] = {
320916,
333373,
},
["Bottled Tesseract"] = {
320917,
},
["Echoes of Elisande"] = {
320919,
},
["Timebreaker's Paradox"] = {
320920,
356346,
},
["Runecloth Wrappings"] = {
320921,
},
["Mad Wizard's Scrawlings"] = {
320922,
},
["Arcanic Pulse Detector"] = {
320923,
},
["Spaceweaver's Thread"] = {
320924,
},
["Dimensional Blade"] = {
320925,
321706,
330766,
},
["Art of the Blinkmage"] = {
320926,
},
["Clouded Diamond"] = {
320927,
},
["Chaotic Effigy"] = {
320928,
322214,
},
["Doomstone"] = {
320929,
},
["Darkwhisper Signet"] = {
320930,
},
["Glutton's Guise"] = {
320931,
},
["Mark of Borrowed Power"] = {
320932,
342824,
},
["Spattershield"] = {
320933,
},
["Realmlord's Insignia"] = {
320934,
},
["Heart of Endereth"] = {
320935,
322326,
322335,
},
["Soul Platter"] = {
320936,
322247,
322249,
},
["Detonation Torch"] = {
320937,
},
["Inferno Skewers"] = {
320938,
},
["Dissolving Vial"] = {
320939,
322136,
},
["Eye of Endereth"] = {
320940,
},
["Soulvoid Bag"] = {
320941,
322157,
},
["Choking Chains"] = {
320942,
},
["Pact of Thickness"] = {
320943,
322360,
},
["Hellfire Pact"] = {
320944,
},
["Pact of Infernal Intimacy"] = {
320945,
322421,
},
["Kiss of Recklessness"] = {
320946,
},
["Accursed Ashes"] = {
320947,
},
["Thirsting Chain"] = {
320948,
},
["Whispers of the Jailer"] = {
320949,
},
["Sacrificial Vermin"] = {
320950,
},
["Claw of Endereth"] = {
320951,
337038,
},
["Visage of Lethality"] = {
320952,
350958,
},
["Shadowed Shortblade"] = {
320953,
},
["Zovaal's Resolution"] = {
320954,
},
["Art of the Blood Passage"] = {
320955,
322168,
},
["Disembodied Tongue"] = {
320956,
322454,
322455,
},
["Warlock's Bargain"] = {
320957,
},
["Chain Leash"] = {
320968,
320969,
320970,
355583,
},
["[DNT] Ping Krexus to do RP"] = {
320971,
},
["Hopeful Presence"] = {
320972,
320979,
},
["[DNT] Relocation"] = {
320977,
},
["[DNT] Ping Vashj and Draka to Leave Necropolis"] = {
320978,
},
["Forged through Conquest"] = {
320982,
321243,
321245,
321248,
341266,
341268,
347578,
354495,
354501,
354503,
354506,
354508,
354512,
354513,
354611,
354618,
354621,
354622,
354623,
354624,
354627,
372882,
372883,
372884,
372885,
372886,
372887,
372888,
},
["Vertex Color Orange"] = {
320983,
},
["Summon Kee-La (DNT)"] = {
320984,
321015,
321016,
},
["[DNT] Hand of Courage"] = {
320987,
},
["[DNT] Summon Hand of Courage"] = {
320988,
},
["Swift Slice"] = {
320989,
321001,
323786,
},
["Fade to Black (DNT)"] = {
320990,
321004,
406497,
},
["Echoing Thrust"] = {
320991,
320999,
},
["[DNT] Found All"] = {
320992,
},
["Meditating (DNT)"] = {
320996,
},
["Summon Master Hight (DNT)"] = {
320997,
},
["Mirror Image Regal Mistdancer"] = {
320998,
331591,
},
["Unholy Bulwark"] = {
321000,
},
["Knowledge! (DNT)"] = {
321007,
},
["Sanctified Mists"] = {
321019,
321020,
334673,
334676,
},
["Mend Centurion"] = {
321024,
321025,
322142,
348192,
356522,
},
["Tranquil Ink"] = {
321029,
},
["[DNT] Reclaim Anima Ping"] = {
321031,
},
["Annihilate [DNT]"] = {
321032,
},
["Disgusting Burst"] = {
321039,
321041,
},
["Collecting Heart"] = {
321042,
},
["Vital Slice"] = {
321043,
},
["Bloodthirsty Warbanner"] = {
321045,
321050,
321053,
},
["Abandon \"Our Land Stand\""] = {
321058,
},
["Cancel Fighting waves"] = {
321059,
},
["Hanging Hook Visual"] = {
321060,
},
["Unburdened Sin"] = {
321063,
321070,
},
["Portraying Azshara"] = {
321064,
},
["Stalwart Warbanner"] = {
321065,
321066,
321071,
},
["AI Cast - Empowering"] = {
321074,
},
["Night Fae"] = {
321077,
341779,
},
["Necrolord"] = {
321078,
341782,
},
["Venthyr"] = {
321079,
341778,
},
["[DNT] Play Scene Placeholder"] = {
321082,
321083,
321084,
321093,
321097,
321098,
},
["Druid Ritual (DNT)"] = {
321089,
321091,
},
["Mirror Teleport: Sinfall - Upper Level"] = {
321092,
},
["Mirror Teleport: Sinfall - Lower Level"] = {
321094,
},
["Piercing Talons"] = {
321099,
},
["Sap Lifeblood"] = {
321105,
},
["Sapped"] = {
321107,
330290,
},
["Receive First Ability"] = {
321109,
321110,
},
["Essence Crossfire"] = {
321111,
321112,
321115,
},
["Conversation Area"] = {
321118,
},
["OLD DO NOT USE [DNT]"] = {
321121,
},
["Act 7, Begin!"] = {
321122,
322676,
},
["Senthii clear out Ping [DNT]"] = {
321128,
},
["Slaying G'huun"] = {
321129,
},
["Hurl Organs"] = {
321130,
321131,
},
["Ember Court - Scenario - Group Queue [DNT]"] = {
321137,
},
["Ember Court - Scenario - Teleport Out [DNT]"] = {
321138,
},
["Hampering Blow"] = {
321141,
},
["Kill Credit - Wig'nit Location"] = {
321142,
},
["Act 6, Begin!"] = {
321143,
321145,
},
["G'huun Fight ongoing [DNT]"] = {
321144,
},
["DNT - TEST PvP UPGRADE SPELL"] = {
321146,
},
["Summon Meredy + Cole (DNT)"] = {
321147,
321148,
321149,
},
["Searing Luminosity"] = {
321155,
321156,
},
["Kill Credit - Command Lattice"] = {
321157,
},
["Receive Ice Mote - (DNT)"] = {
321160,
},
["Laser Grid"] = {
321161,
323201,
},
["Art of Phantasmal Healing"] = {
321162,
},
["Freezing Trap Override (DNT)"] = {
321163,
},
["Surging Slam"] = {
321166,
},
["Enable Taxi 01"] = {
321169,
},
["Freezing Trap Ping (DNT)"] = {
321170,
},
["Summon Ralia + Stalker (DNT)"] = {
321174,
321175,
321176,
},
["Cancel Summon Aura (DNT)"] = {
321187,
},
["Dead Mawrat"] = {
321189,
362524,
362554,
362555,
},
["[DNT] Dummy Reverse Missile"] = {
321190,
},
["[DNT] Event Placeholder"] = {
321191,
},
["Maintain Summon: Reldorn"] = {
321193,
},
["Abomination Carry"] = {
321194,
},
["Slime Expulsion"] = {
321195,
321209,
321210,
},
["Courage By Proxy"] = {
321198,
},
["Looted"] = {
321199,
},
["Cancel G'huun Exclusion Aura [DNT]"] = {
321202,
},
["Update Happiness [DNT]"] = {
321205,
},
["Digestive Juices"] = {
321208,
322156,
1302319,
},
["[DNT] Curator Vehicle"] = {
321211,
322005,
},
["Marking Illusion"] = {
321212,
},
["[DNT] Name Override"] = {
321214,
},
["Awaken Darkness"] = {
321215,
321216,
321229,
321231,
},
["Rapid Contagion"] = {
321217,
321224,
321228,
344566,
},
["Dissolve Aura"] = {
321219,
},
["[DNT] Summon Pelagos"] = {
321221,
321222,
326276,
326531,
326905,
355095,
355096,
362013,
362015,
363664,
},
["Carrying Tirna Vaal Anima"] = {
321223,
},
["Coagulating Ooze"] = {
321230,
321246,
321447,
323130,
333743,
333747,
},
["Hanging Hooks"] = {
321232,
321903,
},
["Spread Out"] = {
321233,
},
["Carry Barrel, Orange Goo, With Kneeling"] = {
321236,
},
["Carry Barrel, Orange Goo, Pour"] = {
321237,
},
["[DNT] Summon Dredger"] = {
321239,
321252,
},
["Carry Barrel, Empty, With Kneeling End"] = {
321241,
},
["Fade to White"] = {
321242,
470538,
1215146,
1227753,
1246614,
1279402,
1287304,
},
["Final Harvest"] = {
321247,
321253,
321258,
327241,
327242,
327243,
333635,
333768,
333770,
},
["Anima Field"] = {
321256,
321336,
323791,
323792,
324388,
324392,
328135,
333153,
345535,
345536,
345589,
348473,
},
["Portraying M.O.T.H.E.R"] = {
321261,
},
["Barbed Blossom"] = {
321263,
321300,
321301,
321302,
321303,
321304,
321305,
321306,
321307,
321308,
321515,
},
["Summon Viscous oil"] = {
321265,
},
["Necro Dissolve Out"] = {
321266,
344898,
1285693,
},
["Congealed Contagion"] = {
321268,
328175,
333737,
340271,
340273,
},
["Plaguefallen Victims"] = {
321272,
},
["[DNT] Ping Flying Captive"] = {
321273,
},
["Rapid Infection"] = {
321275,
321976,
331966,
331967,
340225,
340227,
340355,
340356,
340357,
340358,
},
["Congealed Bile"] = {
321279,
321521,
},
["Congealed Expulsion"] = {
321280,
321282,
322369,
},
["Improved Rapid Fire"] = {
321281,
},
["Congealed Slam"] = {
321285,
},
["Target Practice"] = {
321287,
376456,
376457,
},
["Power Word: Snuggle"] = {
321289,
},
["Improved Wildfire Bomb"] = {
321290,
},
["Death and Madness"] = {
321291,
321973,
322098,
390628,
},
["Bomb Bola"] = {
321294,
321295,
321375,
330555,
},
["Ball of Light"] = {
321296,
},
["Eyes of the Beast"] = {
321297,
},
["Strange Growth"] = {
321313,
},
["Black"] = {
321314,
},
["RSVP: Baroness Vashj"] = {
321317,
321546,
},
["Slime Injection"] = {
321318,
321319,
321320,
329110,
333531,
333532,
333534,
335641,
341108,
341109,
341110,
358234,
358235,
358236,
},
["Pestilence Slam"] = {
321321,
},
["Discover: Honor 1 [DNT]"] = {
321322,
},
["[DNT] Play RTC"] = {
321323,
353985,
420674,
420688,
431832,
},
["Strange Growth Beam"] = {
321325,
},
["Select: Honor 1 [DNT]"] = {
321327,
},
["Unselect: Honor 1 [DNT]"] = {
321328,
},
["Corpse Toss"] = {
321331,
321863,
324443,
},
["Teleport to Sinfall"] = {
321332,
338221,
},
["Update Spawns (Choices) [DNT]"] = {
321333,
},
["Construct Canker"] = {
321339,
423851,
},
["Scout-o-Matic Ping (DNT)"] = {
321340,
},
["Gor'groth Scene (DNT)"] = {
321342,
326626,
},
["Shearing Wind"] = {
321344,
},
["Harvester's Might"] = {
321345,
321347,
321348,
},
["Absorbing Haze"] = {
321349,
321723,
321724,
},
["Mimicking Disguise"] = {
321350,
321359,
361096,
361102,
361103,
361104,
361105,
361106,
361107,
361108,
361111,
361112,
361113,
361114,
361115,
361116,
361117,
365624,
365634,
365662,
},
["I am the Prince of Parties [DNT]"] = {
321351,
},
["Clear: Party Leader Aura [DNT]"] = {
321353,
},
["Make Me: Party Leader [DNT]"] = {
321354,
},
["Anima Cell"] = {
321357,
348100,
354267,
355590,
355678,
355680,
355681,
356051,
356052,
356053,
357921,
359510,
359511,
359512,
},
["Focus Magic"] = {
321358,
321363,
334180,
},
["Death Orbs"] = {
321360,
},
["Necrotic Orb"] = {
321362,
321372,
321373,
321399,
},
["Crimson Barrage"] = {
321364,
321365,
321366,
},
["Recharge Anima"] = {
321367,
324046,
327280,
327416,
},
["Icebound Aegis"] = {
321368,
321370,
321754,
321755,
},
["Escape!"] = {
321371,
323420,
332128,
336171,
350180,
},
["Quest Started"] = {
321376,
},
["Prayer Circle"] = {
321377,
321379,
},
["Summon Hanging Hook"] = {
321400,
},
["Gluttonous Burst"] = {
321401,
},
["Engorge"] = {
321402,
334653,
457359,
457388,
1217381,
1217383,
1220890,
1220891,
},
["Unholy Rebirth"] = {
321403,
},
["Virulent Explosion"] = {
321406,
329200,
329855,
329952,
},
["[DNT] Conversation 01"] = {
321407,
321408,
},
["[DNT] Force Conversation"] = {
321409,
},
["Harvesting Hook"] = {
321410,
330485,
330490,
330492,
330493,
330497,
330518,
},
["[DNT]Abom Visual"] = {
321412,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima)"] = {
321414,
},
["Improved Clearcasting"] = {
321420,
},
["Player Choice Window: Guests of Honor [DNT]"] = {
321421,
},
["Send Invitation: Honor 1 [DNT]"] = {
321424,
},
["Perfect Engineering"] = {
321427,
},
["Mad Wizard's Intuition"] = {
321433,
},
["Grubby Launch"] = {
321434,
},
["More Wings: Area Trigger Dummy"] = {
321437,
},
["Anima Nova"] = {
321438,
346251,
},
["[DNT] Collect Lucent Heart"] = {
321440,
},
["Crimson Ward"] = {
321441,
},
["Temel's Party Planning Book"] = {
321443,
},
["Mad Wizard's Intellect"] = {
321445,
},
["9.0 Bastion - Steward Workshop - More Wings Dummy Aura"] = {
321449,
},
["Player Choice Window: Guests [DNT]"] = {
321451,
343884,
},
["Player Choice Window: Amenities [DNT]"] = {
321452,
},
["Player Choice Window: Decorations [DNT]"] = {
321454,
},
["Player Choice Window: Entertainment [DNT]"] = {
321455,
},
["Player Choice Window: Refreshments [DNT]"] = {
321456,
},
["Player Choice Window: Security [DNT]"] = {
321457,
},
["Backfire!"] = {
321458,
330695,
1222639,
},
["Defective Engineering"] = {
321459,
},
["Send Invitation: Honor 2 [DNT]"] = {
321462,
},
["Send Invitation: Honor 3 [DNT]"] = {
321463,
},
["Send Invitation: Honor 4 [DNT]"] = {
321464,
},
["Send Invitation: Honor 5 [DNT]"] = {
321465,
},
["Send Invitation: Honor 6 [DNT]"] = {
321466,
},
["Binding Shackles"] = {
321468,
321469,
},
["Dimensional Shifter Mishap"] = {
321470,
},
["Guessing Game"] = {
321471,
336499,
},
["[DNT] Dummy Ping Kleia"] = {
321472,
},
["[TEMP] Teleport to Maldraxxus"] = {
321475,
334190,
},
["Pelagos is Near"] = {
321477,
},
["Summon Pelagos"] = {
321478,
321782,
363242,
363243,
363678,
363679,
363680,
},
["Discover: Honor 2 [DNT]"] = {
321479,
},
["Discover: Honor 3 [DNT]"] = {
321480,
},
["Discover: Honor 4 [DNT]"] = {
321481,
},
["Discover: Honor 5 [DNT]"] = {
321482,
},
["Discover: Honor 6 [DNT]"] = {
321483,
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
["Select: Honor 2 [DNT]"] = {
321490,
},
["Select: Honor 3 [DNT]"] = {
321491,
},
["Select: Honor 4 [DNT]"] = {
321492,
},
["Select: Honor 5 [DNT]"] = {
321494,
},
["Select: Honor 6 [DNT]"] = {
321495,
},
["Unselect: Honor 2 [DNT]"] = {
321496,
},
["Unselect: Honor 3 [DNT]"] = {
321497,
},
["Unselect: Honor 4 [DNT]"] = {
321498,
},
["Unselect: Honor 5 [DNT]"] = {
321499,
},
["Unselect: Honor 6 [DNT]"] = {
321500,
},
["Pelagos Backpack"] = {
321501,
},
["Phantasma"] = {
321504,
321506,
321517,
332153,
332155,
},
["Hanging Hook Delay"] = {
321509,
},
["Invigorating Herbs"] = {
321510,
},
["Inter-Realm Goods"] = {
321512,
},
["Grub Bomb"] = {
321514,
},
["Flamelash Seeds"] = {
321516,
322177,
322202,
},
["Ossein Summon"] = {
321520,
333618,
337986,
},
["Burning Contagion"] = {
321522,
322099,
322100,
},
["Spectral Shackle"] = {
321525,
},
["Mana Adept"] = {
321526,
},
["Bloodshed"] = {
321530,
321538,
1272099,
},
["Burning Escape (DNT)"] = {
321537,
322355,
},
["Discover: VIP 1 [DNT]"] = {
321545,
},
["Select: VIP 1 [DNT]"] = {
321548,
},
["Unselect: VIP 1 [DNT]"] = {
321549,
},
["Discover: VIP 2 [DNT]"] = {
321550,
},
["Select: VIP 2 [DNT]"] = {
321552,
},
["Unselect: VIP 2 [DNT]"] = {
321553,
},
["Discover: VIP 3 [DNT]"] = {
321554,
},
["Select: VIP 3 [DNT]"] = {
321556,
},
["Unselect: VIP 3 [DNT]"] = {
321557,
},
["Kou and Koa"] = {
321559,
},
["Slime Pool Cosmetic"] = {
321560,
333915,
},
["Energy Recharge Red"] = {
321561,
},
["Energy Recharge Blue"] = {
321562,
},
["Oozing Outbreak"] = {
321563,
333808,
334528,
},
["Summon Ragewing"] = {
321566,
321567,
},
["Ragewing"] = {
321568,
},
["Summon Ragewing, Reset"] = {
321569,
},
["Heirmir Spear Strike"] = {
321571,
},
["Ping - Draka"] = {
321573,
},
["Gateway Visual"] = {
321574,
},
["Undying Minions"] = {
321575,
},
["Undying Aura"] = {
321576,
328575,
328686,
},
["Hanging Hook"] = {
321577,
},
["Trickster Vision"] = {
321578,
},
["Faerie Bolt"] = {
321579,
337406,
},
["Timeweaver's Needle"] = {
321580,
330743,
330745,
},
["Await the Queen's Judgement"] = {
321581,
},
["Awaiting the Queen's Judgement"] = {
321582,
321587,
},
["Discover: VIP 4 [DNT]"] = {
321583,
},
["Discover: VIP 5 [DNT]"] = {
321585,
},
["RSVP: Alexandros Mograine"] = {
321586,
},
["Discover: VIP 6 [DNT]"] = {
321588,
},
["RSVP: Hunt-Captain Korayn"] = {
321589,
},
["Discover: VIP 7 [DNT]"] = {
321590,
},
["RSVP: Polemarch Adrestes"] = {
321591,
},
["Discover: VIP 8 [DNT]"] = {
321592,
},
["RSVP: Rendle and Cudgelface"] = {
321593,
},
["Discover: VIP 9 [DNT]"] = {
321596,
},
["RSVP: Choofa"] = {
321597,
},
["Discover: VIP 10 [DNT]"] = {
321598,
},
["RSVP: Cryptkeeper Kassir"] = {
321599,
},
["Discover: VIP 11 [DNT]"] = {
321600,
},
["RSVP: Droman Aliothe"] = {
321601,
},
["Discover: VIP 12 [DNT]"] = {
321602,
},
["RSVP: Grandmaster Vole"] = {
321603,
},
["Discover: VIP 13 [DNT]"] = {
321604,
},
["RSVP: Kleia and Pelagos"] = {
321605,
},
["Discover: VIP 14 [DNT]"] = {
321606,
},
["RSVP: Plague Deviser Marileth"] = {
321607,
},
["Discover: VIP 15 [DNT]"] = {
321608,
},
["RSVP: Sika"] = {
321609,
},
["Discover: Decoration 1 [DNT]"] = {
321610,
},
["Contract: Traditional Decorations"] = {
321611,
},
["Discover: Decoration 2 [DNT]"] = {
321612,
},
["Contract: Mystery Mirrors"] = {
321613,
},
["Discover: Decoration 3 [DNT]"] = {
321614,
},
["Contract: Mortal Reminders"] = {
321615,
},
["Discover: Decoration 4 [DNT]"] = {
321616,
},
["Contract: Decoration 4"] = {
321617,
},
["Discover: Entertainment 1 [DNT]"] = {
321618,
},
["Contract: Atoning Rituals"] = {
321619,
},
["Discover: Entertainment 2 [DNT]"] = {
321620,
},
["Contract: Glimpse of the Wilds"] = {
321621,
},
["Discover: Entertainment 3 [DNT]"] = {
321622,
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
["Black Hole Snare"] = {
321636,
},
["Contract: Lost Chalice Band"] = {
321637,
},
["Discover: Entertainment 4 [DNT]"] = {
321638,
},
["Contract: Entertainment 4"] = {
321639,
},
["Discover: Refreshment 1 [DNT]"] = {
321640,
},
["Contract: Tubbins's Tea Party"] = {
321641,
},
["Discover: Refreshment 2 [DNT]"] = {
321642,
},
["Contract: Divine Desserts"] = {
321643,
},
["Discover: Refreshment 3 [DNT]"] = {
321644,
},
["Contract: Mushroom Surprise!"] = {
321645,
},
["Discover: Refreshment 4 [DNT]"] = {
321646,
},
["Contract: Refreshment 4"] = {
321647,
},
["Discover: Security 1 [DNT]"] = {
321648,
},
["Contract: Venthyr Volunteers"] = {
321649,
},
["Discover: Security 2 [DNT]"] = {
321650,
},
["Contract: Stoneborn Reserves"] = {
321651,
},
["Bone Spikes"] = {
321652,
321757,
331237,
331240,
331242,
331243,
341815,
341816,
1292614,
1305702,
1305706,
1305766,
1305770,
},
["White Arrow"] = {
321653,
},
["Discover: Security 3 [DNT]"] = {
321655,
},
["Contract: Maldraxxian Army"] = {
321656,
},
["Discover: Security 4 [DNT]"] = {
321657,
},
["Contract: Security 4"] = {
321658,
},
["Spiked Burrs"] = {
321659,
321660,
321931,
333526,
},
["Scenario Start [DNT]"] = {
321663,
348696,
},
["Penalizing Burst"] = {
321669,
},
["Set Covenant: Maldraxxus"] = {
321679,
335949,
},
["Pool Chooser"] = {
321680,
},
["Maldraxxus Covenant"] = {
321681,
},
["Fleshcraft"] = {
321687,
324631,
324867,
331180,
346969,
350228,
350229,
},
["Ritual Scene - Main Beam (DNT)"] = {
321690,
},
["Ritual Scene - Harpy Beam (DNT)"] = {
321691,
},
["Ritual Scene - Hrun Beam (DNT)"] = {
321692,
},
["Ritual Scene - Ogre Citadel (DNT)"] = {
321693,
},
["[DNT] Anima Channel"] = {
321694,
},
["Slime Launch"] = {
321698,
321784,
329178,
},
["Strength of Many"] = {
321700,
345749,
},
["Improved Icy Veins"] = {
321702,
},
["Purifying Spew"] = {
321703,
321705,
339389,
339390,
},
["Improved Blazing Barrier"] = {
321708,
},
["Left Hand Is Full [DNT]"] = {
321716,
},
["[DNT] Spawn Manifestation"] = {
321718,
},
["[DNT] Summon Manifestaton Small"] = {
321721,
},
["[DNT] Summon Steward"] = {
321722,
328688,
328689,
328690,
328691,
328692,
328693,
335943,
},
["Growing Menace"] = {
321725,
},
["[DNT] Ping Steward: Enter Combat"] = {
321726,
321731,
},
["[DNT] Leave Combat"] = {
321727,
321728,
321732,
1242120,
1242121,
},
["Deadly Pounce"] = {
321729,
321734,
321744,
1233459,
1270557,
1270560,
},
["[DNT] Summon Pride Boss"] = {
321735,
321736,
},
["Right Hand Is Full [DNT]"] = {
321737,
},
["[DNT] Summon Manifestation"] = {
321741,
},
["Improved Prismatic Barrier"] = {
321745,
},
["Reverberate Anima"] = {
321746,
321801,
},
["Play RTC: Maw Ambush"] = {
321750,
321751,
},
["Leeched"] = {
321753,
327624,
327960,
},
["Bearer's Pursuit"] = {
321759,
329779,
},
["[DNT] Warm Up Lich Assault Scenario"] = {
321760,
},
["Cancel Hunted"] = {
321761,
},
["Summon Kleia"] = {
321762,
353770,
353772,
363229,
363230,
},
["Bark Armor"] = {
321764,
},
["Raise the Runeblade"] = {
321765,
321767,
321800,
335925,
},
["Reverse Cast Ride Hanging Hook - Vehicle Seat 1"] = {
321766,
},
["Holding Chalice[DNT]"] = {
321773,
},
["Whirling Anima"] = {
321776,
321777,
},
["Misty Disappearance"] = {
321779,
},
["Animate Dead"] = {
321780,
323954,
323957,
324022,
324024,
324026,
324027,
},
["Living Shadows"] = {
321785,
321789,
},
["Impending Catastrophe"] = {
321792,
322167,
322170,
337055,
},
["Kill Credit - Stand"] = {
321794,
},
["Reverse Cast: Shadow Infusion [DNT]"] = {
321795,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Bastion Anima, WASit01/Stun)"] = {
321796,
},
["[DNT] Spawn: Endlurker"] = {
321797,
},
["Necromancer's Mark"] = {
321802,
},
["Ping - Sword Raisers"] = {
321803,
},
["Raise Sword"] = {
321804,
},
["Carry Barrel (Necromancer)"] = {
321805,
},
["Necrotic Storm (Cosmetic 01)"] = {
321806,
},
["Boneflay"] = {
321807,
},
["Adjust World State: Cleanliness (JDA)"] = {
321808,
},
["Adjust World State: Danger (JDA)"] = {
321809,
},
["Adjust World State: Decadence (JDA)"] = {
321810,
},
["Adjust World State: Excitement (JDA)"] = {
321811,
},
["Adjust World State: Formality (JDA)"] = {
321812,
},
["[DNT] Ping - Walk In"] = {
321817,
},
["Disgusting Guts"] = {
321821,
335164,
},
["Volatile Guts"] = {
321822,
},
["Anima Stake"] = {
321827,
326980,
},
["Patty Cake"] = {
321828,
321830,
},
["Cleaning Up"] = {
321829,
328014,
336662,
337923,
357147,
},
["Dodge Ball"] = {
321832,
321833,
321834,
321836,
336752,
336755,
336759,
336762,
336813,
386662,
},
["Oopsie"] = {
321837,
},
["Update Spawns (Upgrade) [DNT]"] = {
321838,
},
["Teach Flight"] = {
321839,
},
["Ping Self: Start Work (+Attribute) [DNT]"] = {
321840,
},
["Ping Self: Stop Work [DNT]"] = {
321841,
},
["Training Spear"] = {
321842,
},
["[DNT] Training Sequence"] = {
321848,
},
["[DNT] Expecting Strike"] = {
321849,
},
["[DNT] Block Cover"] = {
321850,
},
["[DNT] Attack Cover"] = {
321851,
},
["[DNT] Expecting Sweep"] = {
321852,
},
["[DNT] Parry Cover"] = {
321853,
355860,
},
["[DNT] Kill Credit: Hit"] = {
321854,
355848,
},
["[DNT] Cancel Auras"] = {
321855,
355345,
361970,
365429,
390385,
414175,
427227,
428437,
428925,
429155,
430650,
443420,
457933,
1217799,
1220420,
1265753,
1288892,
1318397,
1318448,
1318453,
1318565,
1318578,
1326880,
},
["[DNT] Kill Credit: Streak"] = {
321858,
355844,
},
["Stricken"] = {
321859,
},
["[DNT] Small Empowered Area"] = {
321860,
355674,
},
["Client Scene Fae Audience [DNT]"] = {
321867,
},
["Summon Mikanikos"] = {
321870,
},
["Freeze Tag"] = {
321873,
321886,
326180,
326183,
326194,
341709,
},
["[DNT] Abandon \"Through Glass\" Cleanup"] = {
321876,
},
["[DNT] Ornate Chair"] = {
321880,
321882,
},
["Bonking"] = {
321881,
},
["Dragon's Flight - Feather Fall (DNT)"] = {
321883,
},
["Dark Exile"] = {
321887,
321889,
321892,
321894,
321895,
321898,
323198,
323199,
327531,
432525,
},
["Summon Blightwing"] = {
321888,
},
["Freeze Tag Fixation"] = {
321891,
326223,
},
["QA Debug - SpellGetStartCooldownCategory success debugger"] = {
321896,
},
["Update All Spawns [DNT]"] = {
321897,
},
["Obscuring Essence Potion"] = {
321899,
},
["Upper Platform"] = {
321900,
},
["Lower Platform"] = {
321901,
},
["AbomSmall Hanging Hook Delay"] = {
321902,
},
["Necrotic Storm (Cosmetic 02)"] = {
321904,
},
["Burning Shell"] = {
321905,
321909,
},
["Seat of the Prime"] = {
321906,
},
["Anima Evaporation"] = {
321907,
},
["Necrotic Field"] = {
321912,
330104,
},
["Ride Abomination"] = {
321913,
},
["[DNT] Conditional Quest Glow"] = {
321918,
1218329,
1219524,
},
["Play Socialize Anims [DNT]"] = {
321919,
},
["Play Flatter Anims [DNT]"] = {
321921,
},
["Class Power"] = {
321924,
},
["Give Credit for My Work [DNT]"] = {
321932,
},
["Dismiss Charmed Enemy"] = {
321934,
},
["Withering Filth"] = {
321935,
322410,
337002,
},
["Empyreal Ordnance"] = {
321936,
323313,
323319,
323372,
323375,
324427,
324444,
345539,
345540,
345542,
345543,
},
["Phantom Fire"] = {
321937,
},
["Yeet Passenger"] = {
321939,
},
["Stoneborn Female Statue"] = {
321940,
340483,
},
["Localized Explosive Contrivance"] = {
321948,
342961,
342962,
},
["Light's Caress"] = {
321950,
322103,
},
["Bat Wings"] = {
321957,
},
["Divine Awakening"] = {
321958,
},
["Duel Me [DNT]"] = {
321960,
},
["Load Ballista"] = {
321962,
},
["Duel Me (Target) [DNT]"] = {
321963,
},
["Broken Spirit"] = {
321966,
1272143,
},
["Bewildering Pollen"] = {
321968,
323137,
343128,
357499,
358219,
},
["Duel Attacks [DNT]"] = {
321969,
},
["Ballistic Ammo"] = {
321970,
},
["Holding Fae Chalice [DNT]"] = {
321972,
},
["Viral Globs"] = {
321975,
321999,
},
["Channel Anima"] = {
321980,
342262,
},
["[DNT] Back Up - Start Assault Scenario"] = {
321982,
},
["[DNT] Mograine: Barrier"] = {
321984,
},
["Blinding Smoke"] = {
321985,
321986,
321987,
},
["Carry Vase, Filled with Crystals, With Kneeling"] = {
321988,
},
["Clean Up (DNT)"] = {
321989,
343753,
},
["Carry Candle"] = {
321990,
333472,
344880,
},
["[DNT] Channel Anima (Shield)"] = {
321991,
},
["Hypothermic Presence"] = {
321995,
},
["Magic Show [DNT]"] = {
321996,
},
["Magic Show: Visuals [DNT]"] = {
321998,
},
["Risen Shadows"] = {
322000,
322002,
322004,
322014,
322063,
329080,
},
["Disguise: Mawrat"] = {
322006,
},
["[DNT] Crystal Amplify Tracking Aura"] = {
322007,
},
["[DNT] Remove a Stack of Crystal Amplifier Tracking Aura"] = {
322008,
},
["[DNT] Crystal Amplifier Ping"] = {
322009,
},
["[DNT] Generic - Flying Kyrian Channel Omni With Area"] = {
322011,
},
["[DNT] Kill Summoners"] = {
322012,
},
["Fleeting Frenzy"] = {
322013,
},
["Empowered Exorcisms"] = {
322015,
},
["[DNT] Kel'Thuzad Summon Bone Guard"] = {
322016,
},
["[DNT] Bat Vehicle"] = {
322017,
},
["Cancel Storm (DNT)"] = {
322018,
},
["Blue Slime Pool Cosmetic Visual"] = {
322019,
},
["Red Slime Pool Cosmetic Visual"] = {
322020,
},
["Tubbins's Tea"] = {
322021,
},
["Champion's Decree"] = {
322023,
322054,
},
["Shadehound Tooth"] = {
322024,
},
["Edge of Hatred"] = {
322025,
},
["Bladed Bulwark"] = {
322026,
},
["Zovaal's Warbanner"] = {
322027,
},
["Propeller Blade"] = {
322028,
},
["Fan of Longswords"] = {
322029,
},
["Hurricane Heart"] = {
322030,
329122,
},
["Spattered Soles"] = {
322031,
322081,
},
["Smoldering Inertia"] = {
322032,
329316,
},
["Desiccated Grasshopper"] = {
322033,
},
["Stone of the Unmoving Citadel"] = {
322034,
},
["Pleonexian Command"] = {
322035,
329165,
},
["Bloodstained Whetstone"] = {
322036,
},
["Victor's Braggadocio"] = {
322037,
},
["Succulent Carpaccio"] = {
322038,
},
["Scratched Knife"] = {
322039,
322084,
},
["Longstrider Chalice"] = {
322040,
},
["Sprinter's Braid"] = {
322041,
},
["Windswept Visor"] = {
322042,
},
["Resonant Throatbands"] = {
322043,
322091,
},
["Juggernaut's Warhorn"] = {
322044,
},
["Cowing Glare"] = {
322045,
},
["Ragemote"] = {
322046,
},
["Brawler's Brass Knuckles"] = {
322047,
},
["Signet of Unending Fury"] = {
322048,
},
["Periapt of Furor"] = {
322049,
},
["Mark of Masochism"] = {
322050,
},
["Warlord's Resolve"] = {
322051,
},
["Bladelord's Intimidator"] = {
322052,
},
["Tendon Slicer"] = {
322053,
},
["Tubbins's Teapot"] = {
322057,
},
["Offer Tea"] = {
322061,
322733,
336677,
336680,
336688,
},
["Aiding"] = {
322064,
343954,
350208,
352978,
361223,
377375,
430254,
1224314,
},
["Living Shadows (Permanent) [DNT]"] = {
322066,
},
["No Free Hands [DNT]"] = {
322067,
},
["Placeholder Scene"] = {
322068,
333164,
377239,
},
["Restore"] = {
322074,
322076,
322078,
325143,
1217907,
},
["[DNT] Countess to Crypt Teleport"] = {
322083,
},
["Reset Auras"] = {
322085,
},
["Power Bar Color"] = {
322086,
383684,
406308,
442460,
442461,
442462,
442463,
},
["Chill of the Beyond"] = {
322087,
322088,
},
["[DNT] Pelagos Vehicle"] = {
322089,
329048,
345562,
},
["[DNT] Grubby Vehicle"] = {
322090,
},
["Summon Thales"] = {
322094,
},
["Assisting Thales"] = {
322095,
},
["Portraying N'Zoth"] = {
322096,
},
["Improved Touch of Death"] = {
322113,
},
["Light's Promise"] = {
322115,
},
["Invoke Yu'lon, the Jade Serpent"] = {
322118,
331644,
358521,
},
["Path"] = {
322121,
322122,
},
["Holding Soulweb"] = {
322123,
},
["Deliver Missive"] = {
322124,
},
["Stolen Missive"] = {
322125,
},
["[DNT] Flight Test"] = {
322126,
},
["Weave Anima"] = {
322130,
322132,
},
["Anima-Crazed"] = {
322135,
},
["Crushing Pinchers"] = {
322139,
},
["Troubling Clash"] = {
322141,
},
["Hurl Javelin"] = {
322143,
342500,
},
["Anima Blade"] = {
322146,
},
["Gormling Digestors"] = {
322148,
322322,
},
["Kill Credit: Stolen Missives delivered"] = {
322152,
},
["Delete Items"] = {
322153,
323770,
},
["Catharstick Shock"] = {
322154,
},
["Anima Paths"] = {
322155,
322182,
322183,
322187,
322242,
322243,
322244,
322246,
322248,
322258,
322260,
322261,
322263,
322267,
322268,
322269,
322270,
322275,
322276,
322286,
322287,
322288,
322289,
322293,
322294,
322297,
322298,
322303,
322305,
322307,
322308,
322309,
322316,
322317,
322318,
322319,
322327,
322328,
322329,
322330,
322333,
322336,
322338,
322339,
322341,
},
["Growing Mistrust"] = {
322169,
322207,
322212,
342480,
342481,
},
["Select: VIP 4 [DNT]"] = {
322180,
},
["Unselect: VIP 4 [DNT]"] = {
322181,
},
["Unselect: VIP 5 [DNT]"] = {
322184,
},
["Select: VIP 5 [DNT]"] = {
322185,
},
["Unselect: VIP 6 [DNT]"] = {
322186,
},
["Select: VIP 6 [DNT]"] = {
322188,
},
["Unselect: VIP 7 [DNT]"] = {
322189,
},
["Select: VIP 7 [DNT]"] = {
322190,
},
["Unselect: VIP 8 [DNT]"] = {
322191,
},
["Select: VIP 8 [DNT]"] = {
322192,
},
["Charged Javelin"] = {
322193,
325359,
327135,
337484,
338352,
342969,
342970,
},
["Unselect: VIP 9 [DNT]"] = {
322194,
},
["Select: VIP 9 [DNT]"] = {
322195,
},
["Unselect: VIP 10 [DNT]"] = {
322196,
},
["Select: VIP 10 [DNT]"] = {
322197,
},
["Select: VIP 11 [DNT]"] = {
322198,
},
["Unselect: VIP 11 [DNT]"] = {
322199,
},
["Select: VIP 12 [DNT]"] = {
322200,
},
["Unselect: VIP 12 [DNT]"] = {
322201,
},
["Select: VIP 13 [DNT]"] = {
322203,
},
["Unselect: VIP 13 [DNT]"] = {
322204,
},
["Select: VIP 14 [DNT]"] = {
322205,
},
["Unselect: VIP 14 [DNT]"] = {
322206,
},
["Select: VIP 15 [DNT]"] = {
322208,
},
["Unselect: VIP 15 [DNT]"] = {
322209,
},
["Spear of Courage"] = {
322215,
327501,
327504,
327527,
},
["9.0 Carry Maldraxxus Armor"] = {
322217,
333395,
},
["Armor Toss"] = {
322221,
322235,
},
["Sit Ground/Use Standing Channel"] = {
322222,
},
["Anima Compass"] = {
322225,
},
["Push Empty Wheelbarrow"] = {
322226,
},
["[REUSE ME] [MTMM]"] = {
322228,
},
["In the Lead!"] = {
322229,
},
["Dictate to Floating Scroll [DNT]"] = {
322230,
},
["Infectious Rain"] = {
322232,
331399,
},
["Carry Bundle of Letters [DNT]"] = {
322234,
326993,
},
["Touch of Slime"] = {
322236,
322239,
322240,
322311,
322313,
331460,
},
["Followed by the Steward Duo"] = {
322238,
330563,
},
["Orb of Mistrust Targeting"] = {
322250,
},
["Race Start"] = {
322251,
},
["Deathly Fixation"] = {
322253,
},
["Stringy Growth"] = {
322254,
322272,
322290,
331531,
},
["Deathly Eruption"] = {
322256,
},
["Stringy Growth Beam"] = {
322257,
},
["Control Construct"] = {
322259,
322273,
322440,
},
["Desparate Scratch"] = {
322271,
},
["Valiant Strike"] = {
322281,
},
["Summon Nightmare"] = {
322283,
322284,
322285,
344437,
344441,
},
["Racing!"] = {
322291,
},
["Holding Tree Heart"] = {
322295,
332408,
344488,
},
["Very Well Rested"] = {
322296,
},
["Cosmetic - Kyrian Gurney"] = {
322300,
},
["Potion of Sacrificial Anima"] = {
322301,
322302,
},
["Renathal and the Curator"] = {
322310,
},
["Painted Black"] = {
322314,
},
["Ping Summons 01"] = {
322315,
},
["Corpse Tracker"] = {
322320,
333871,
},
["Randomize Guests [DNT]"] = {
322321,
},
["Ping Summons 02"] = {
322323,
},
["Sacrificial Anima"] = {
322324,
},
["Placing Anima Bloom"] = {
322325,
},
["Cosmetic - Anima Bloom"] = {
322342,
},
["Release Anima"] = {
322343,
},
["[DNT] Ping Herculon"] = {
322344,
},
["[DNT] Area Kill Credit"] = {
322345,
325645,
1330704,
},
["Wheelbarrow Racing"] = {
322347,
337338,
},
["[DNT] Ping Kleia"] = {
322348,
331776,
},
["[DNT] Periodic Dummy Ping + Threat Mod"] = {
322349,
353080,
},
["[DNT] AOE Taunt"] = {
322351,
353085,
1226154,
},
["FX Test Enchant - High"] = {
322354,
},
["Rancid Bile"] = {
322356,
342026,
342088,
342093,
342103,
},
["Burning Strain"] = {
322358,
},
["Aerial Support"] = {
322363,
322426,
322428,
322430,
322435,
322452,
335843,
},
["Catapult Fire"] = {
322367,
},
["Devoted Strike"] = {
322370,
},
["Select: Decoration 1 [DNT]"] = {
322377,
},
["Unselect: Decoration 1 [DNT]"] = {
322378,
},
["Select: Decoration 2 [DNT]"] = {
322379,
},
["Unselect: Decoration 2 [DNT]"] = {
322380,
},
["Unselect: Decoration 3 [DNT]"] = {
322381,
},
["Select: Decoration 3 [DNT]"] = {
322382,
},
["Unselect: Decoration 4 [DNT]"] = {
322383,
},
["Select: Decoration 4 [DNT]"] = {
322384,
},
["Select: Entertainment 1 [DNT]"] = {
322385,
},
["Unselect: Entertainment 1 [DNT]"] = {
322386,
},
["Select: Entertainment 2 [DNT]"] = {
322387,
},
["Unselect: Entertainment 2 [DNT]"] = {
322388,
},
["Select: Entertainment 3 [DNT]"] = {
322389,
},
["Unselect: Entertainment 3 [DNT]"] = {
322390,
},
["Unselect: Entertainment 4 [DNT]"] = {
322391,
},
["Select: Entertainment 4 [DNT]"] = {
322392,
},
["Select: Refreshment 1 [DNT]"] = {
322393,
},
["Unselect: Refreshment 1 [DNT]"] = {
322394,
},
["Select: Refreshment 2 [DNT]"] = {
322395,
},
["Unselect: Refreshment 2 [DNT]"] = {
322396,
},
["Select: Refreshment 3 [DNT]"] = {
322397,
},
["Unselect: Refreshment 3 [DNT]"] = {
322398,
},
["Select: Refreshment 4 [DNT]"] = {
322399,
},
["Unselect: Refreshment 4 [DNT]"] = {
322400,
},
["Select: Security 1 [DNT]"] = {
322401,
},
["Unselect: Security 1 [DNT]"] = {
322402,
},
["Select: Security 2 [DNT]"] = {
322403,
},
["Unselect: Security 2 [DNT]"] = {
322404,
},
["Select: Security 3 [DNT]"] = {
322405,
},
["Unselect: Security 3 [DNT]"] = {
322407,
},
["Select: Security 4 [DNT]"] = {
322408,
},
["Unselect: Security 4 [DNT]"] = {
322409,
},
["Race Complete"] = {
322412,
},
["Check Position"] = {
322413,
},
["Craggy Fracture"] = {
322416,
322417,
322418,
328170,
},
["Captured Glimmerfly - Maintain Cosmetic Visuals"] = {
322419,
},
["Summon Devout"] = {
322424,
322466,
322467,
},
["Anima Level"] = {
322425,
327058,
327065,
},
["Severing Slice"] = {
322429,
375919,
},
["Anima Rejection"] = {
322465,
},
["Surging Boils"] = {
322468,
322469,
},
["[DNT] Display Color Override"] = {
322472,
},
["Plague Crash"] = {
322473,
322474,
322475,
322479,
322480,
322481,
322482,
322483,
322484,
322485,
331289,
331290,
333941,
339195,
},
["Start Plague Crash Phase"] = {
322477,
},
["Slime Pool Emerge"] = {
322489,
},
["Floor Scene"] = {
322498,
322528,
322529,
322531,
322532,
322533,
322534,
322536,
324414,
328783,
},
["Anima Rift"] = {
322504,
322511,
322520,
322543,
322549,
322575,
322707,
322742,
322935,
341988,
341991,
341995,
347723,
349972,
350232,
350738,
350754,
351287,
352362,
352363,
352406,
352409,
352410,
352480,
352481,
352482,
354185,
354285,
},
["Concentrated Sin"] = {
322506,
},
["Celestial Brew"] = {
322507,
425965,
},
["On the Left"] = {
322508,
},
["On the Right"] = {
322509,
},
["Improved Celestial Brew"] = {
322510,
},
["Bombing Run Aura"] = {
322513,
},
["Anima Shedding"] = {
322526,
326263,
326278,
326281,
},
["Gorging Shield"] = {
322527,
},
["Reflected Light Beam"] = {
322530,
},
["Consumption Interrupt Aura"] = {
322535,
},
["Queen's Audience Chamber Taxi Up"] = {
322539,
322586,
},
["Extracting Power"] = {
322541,
},
["Queen's Audience Chamber Taxi Down"] = {
322542,
322666,
},
["Accelerated Incubation"] = {
322550,
322551,
},
["Aligning Mirror"] = {
322553,
},
["Gormling Lure Cleanup"] = {
322556,
343975,
345614,
},
["[DNT] General Trigger 77"] = {
322559,
},
["Mark the Prey"] = {
322561,
322565,
322570,
},
["Hand of Thros"] = {
322569,
322576,
},
["Mark the Prey Fixation"] = {
322572,
},
["Coalesce Manifestation"] = {
322573,
322574,
},
["Light Effects"] = {
322582,
},
["Elysian Recall"] = {
322584,
},
["Shadowsteel Breastplate"] = {
322587,
},
["Shadowsteel Sabatons"] = {
322588,
},
["Shadowsteel Gauntlets"] = {
322589,
},
["Shadowsteel Helm"] = {
322590,
},
["Shadowsteel Greaves"] = {
322591,
},
["Shadowsteel Pauldrons"] = {
322593,
},
["Shadowsteel Waistguard"] = {
322594,
},
["Shadowsteel Armguards"] = {
322595,
},
["Mind Link"] = {
322614,
322648,
322649,
331172,
331432,
},
["Echoes of Hatred"] = {
322650,
322661,
322760,
},
["Acid Expulsion"] = {
322651,
322654,
322655,
322658,
322706,
322709,
},
["Dot Variable Reset"] = {
322656,
},
["Courageous Throw"] = {
322659,
},
["[DNT] Placeholder RTC: Sin'dane Confrontation"] = {
322660,
},
["Bound Power"] = {
322664,
326122,
},
["Conjured Effect"] = {
322667,
},
["[DNT] Kel'Thuzad Ping"] = {
322668,
},
["Portraying Jaina"] = {
322669,
},
["[DNT] Player Too Close"] = {
322671,
},
["[DNT] Extreme Anima Removal"] = {
322672,
},
["[DNT] Placeholder RTC: Sin'dane Moment"] = {
322673,
333614,
},
["Portraying The Zandalari Captain"] = {
322674,
},
["Jaina ongoing [DNT]"] = {
322677,
},
["Fake Jaina Credit [DNT]"] = {
322678,
},
["Cancel Jaina Exclusion Aura [DNT]"] = {
322679,
},
["Stun [DNT]"] = {
322680,
},
["Cancel Blizzard [DNT]"] = {
322687,
},
["Summon Laser Point"] = {
322688,
},
["Anima Shock"] = {
322689,
322690,
},
["Quest Aura Removal"] = {
322691,
378401,
},
["Finale Cutscene"] = {
322692,
322693,
},
["Cancel Chained (DNT)"] = {
322699,
},
["[DNT] Maw Trip: Raid Warning"] = {
322701,
},
["Spectral Bogeyman"] = {
322702,
},
["Mograine's Justice"] = {
322704,
322705,
},
["Spectral Bogeyman CANCEL"] = {
322710,
},
["Refracted Sinlight"] = {
322711,
322913,
322918,
323006,
324044,
337929,
},
["Haunt on the Back"] = {
322713,
},
["Flight With Xandria"] = {
322714,
325221,
334761,
351962,
352198,
},
["Smashing Things"] = {
322715,
},
["Shrine Attuned"] = {
322717,
},
["Holding Rock"] = {
322718,
},
["Grove Invigoration"] = {
322721,
342937,
},
["Adjust World State: Bonus Happiness (JDA)"] = {
322728,
},
["Confused"] = {
322737,
405869,
1271277,
1302282,
1306667,
1317497,
},
["Zolramus Gateway"] = {
322738,
322741,
334907,
},
["Dreaming Charge"] = {
322745,
322752,
322765,
322769,
322770,
338800,
345462,
},
["Follow Me"] = {
322755,
431848,
},
["Wrath of Zolramus"] = {
322756,
322757,
323344,
},
["Lesser Sinstone"] = {
322764,
322970,
},
["Fervent Barrage"] = {
322768,
322772,
322780,
},
["Throw Rock Up"] = {
322782,
},
["Unlock Ember Court [DNT]"] = {
322794,
},
["Meat Hooks"] = {
322795,
},
["Wicked Gash"] = {
322796,
327814,
331415,
339163,
},
["Call for Bombing Run"] = {
322798,
},
["+10 Skinning"] = {
322799,
},
["Override Energy Bar Color (Red)"] = {
322800,
335561,
},
["Psychic Blast"] = {
322802,
341367,
358468,
},
["Leash Hanging Hook"] = {
322804,
},
["Putrid Eruption"] = {
322805,
},
["Dreaming Charge - Knockback Self"] = {
322807,
},
["Lighting Candles"] = {
322809,
},
["Shadowlands Scaling Aura"] = {
322810,
},
["Seed of the Abyss"] = {
322814,
322815,
335817,
347648,
},
["Summon Fire Elemental [DNT]"] = {
322820,
333628,
},
["Aerial Constriction"] = {
322821,
},
["Seeker's Rage"] = {
322822,
322987,
},
["Felborn Pendant"] = {
322824,
326467,
},
["Felborn Torch"] = {
322825,
},
["Felborn Shield"] = {
322826,
},
["Finely-Honed Bone Blades"] = {
322827,
},
["Demonglass Curio"] = {
322828,
},
["Fury Wrappings"] = {
322829,
323076,
},
["Dark Stalker's Draught"] = {
322830,
323115,
},
["Phantasmal Iris"] = {
322831,
323153,
},
["Darkglare Medallion"] = {
322832,
},
["Shield of Unending Fury"] = {
322833,
323220,
352138,
352139,
},
["Ragehoof"] = {
322834,
},
["Mark of the Ogre"] = {
322835,
326486,
},
["Shifting Signet"] = {
322836,
},
["Cadaverous Eye"] = {
322837,
326502,
},
["Frenzywing"] = {
322838,
348338,
},
["Fleetwing"] = {
322839,
324917,
},
["Forcewing"] = {
322840,
},
["Furywing"] = {
322841,
324919,
},
["Ghastly Chains"] = {
322842,
},
["Tormentor's Spiked Noose"] = {
322843,
},
["Blindfold of Focus"] = {
322844,
326510,
},
["Heart-Piercing Spine"] = {
322845,
326553,
},
["Resonant Mawfang"] = {
322846,
326558,
},
["Grim Tinder"] = {
322847,
},
["Immolation Flux"] = {
322848,
},
["Manafeeder's Bib"] = {
322849,
326559,
},
["Soarstone"] = {
322850,
},
["Soulrender of Zovaal"] = {
322851,
326581,
},
["Ashen Hide"] = {
322852,
322997,
},
["Huntsman's Pouch"] = {
322853,
},
["Huntsman's Sash"] = {
322854,
},
["Phantasmal Fetish"] = {
322855,
},
["Art of the Endless Cavalcade"] = {
322856,
},
["Beaststalker's Signet"] = {
322857,
331186,
},
["Beaststalker's Wrappings"] = {
322858,
},
["Moccasins of Ascent"] = {
322859,
},
["Hateful Shard-Ring"] = {
322860,
331357,
331362,
331363,
},
["Flute of Skoldus"] = {
322861,
},
["Soul Eater Jerky"] = {
322862,
},
["Bone Collar"] = {
322863,
},
["Pristine Flute of Skoldus"] = {
322864,
},
["Deadeye Satchel"] = {
322865,
331365,
331366,
350350,
},
["Acrobat's Rations"] = {
322866,
331179,
},
["Acrobat's Vision"] = {
322867,
},
["Cadaverous Cleats"] = {
322868,
331187,
331188,
348662,
},
["Acrobat's Razor"] = {
322869,
331369,
},
["Feline Femur"] = {
322870,
331193,
},
["Graven Winds"] = {
322872,
},
["Sigil of Scutes"] = {
322873,
},
["Chelonian Crest"] = {
322874,
331300,
},
["Euphoria Emblem"] = {
322875,
331190,
},
["Wildhide Bandages"] = {
322876,
},
["Permafrost Barbs"] = {
322877,
},
["Peltsman's Grit"] = {
322878,
331283,
331284,
},
["Appetizing Gravy"] = {
322880,
},
["Craven Strategem"] = {
322881,
331355,
331356,
336747,
336748,
364469,
},
["Unraveling Flesh"] = {
322883,
322884,
322886,
322887,
323309,
323311,
323312,
},
["[DNT] Teleport Player"] = {
322885,
325269,
328057,
},
["Unravel Flesh"] = {
322888,
},
["Carrying Anima-Infused Water"] = {
322889,
},
["[DNT] Summon Captive"] = {
322894,
},
["Gloom Squall"] = {
322895,
322898,
322903,
322969,
322976,
323891,
324103,
324104,
},
["Mirror Teleport: Sinfall Exterior"] = {
322896,
},
["Mirror Teleport: Sinfall Interior"] = {
322897,
},
["Autolevel (DNT)"] = {
322899,
},
["Call Gormling Larva"] = {
322905,
322909,
},
["The \"Help\""] = {
322906,
},
["[DNT] Lich Name Randomization"] = {
322911,
},
["[DNT] Kill Barriers"] = {
322912,
},
["Fixate on Kaal"] = {
322914,
},
["Hiding Behind Rupture"] = {
322916,
322919,
322957,
},
["Dust Submerge"] = {
322920,
},
["Archon's Spear"] = {
322921,
322923,
322924,
322958,
322959,
322962,
322966,
328417,
330480,
330483,
333773,
333774,
333775,
},
["Ember Court - Scenario - Tutorial: Queue Solo [DNT]"] = {
322925,
},
["Crumbling Slam"] = {
322936,
1235214,
1245784,
1245788,
1245789,
},
["Return to Carriage"] = {
322937,
},
["Harvest Essence"] = {
322938,
322939,
},
["Anima Rune"] = {
322940,
323002,
323050,
338803,
340731,
340732,
340740,
345463,
},
["Heave Debris"] = {
322943,
322945,
322974,
323432,
346036,
},
["Guest of Honor"] = {
322955,
399316,
},
["Let There Be Light"] = {
322956,
},
["Fortifying Brew: Determination"] = {
322960,
},
["Tea Party Topper"] = {
322964,
322971,
322973,
},
["Countdown to Gust of Wind [DNT]"] = {
322975,
},
["Sinlight Visions"] = {
322977,
322982,
339237,
},
["[DNT] Summon Bell"] = {
322979,
},
["Acidic Spit"] = {
322980,
362480,
445830,
},
["[DNT] Area Trigger Aura on Summon"] = {
322981,
},
["Purity Chime"] = {
322983,
323054,
},
["[DNT] Ping Chime: Minus Mob"] = {
322986,
},
["Mawsworn Kyrian Beam"] = {
322988,
},
["Pursuing Serenity"] = {
322989,
},
["[DNT] Ping Chime: Normal Mob"] = {
322990,
},
["[DNT] Ping Chime: Lt. Mob"] = {
322992,
},
["[DNT] Ping Chime: Elite Mob"] = {
322994,
},
["Emerging Sinstone"] = {
322998,
},
["Glass Shards"] = {
323001,
},
["Get Lost in Thought"] = {
323004,
325010,
},
["Discuss Tea Flavors"] = {
323005,
325015,
},
["Enjoy the Aroma"] = {
323007,
325016,
},
["Voidbound"] = {
323008,
1225745,
1225786,
},
["Unleash Anima"] = {
323010,
337490,
},
["Anima Shield"] = {
323013,
333874,
},
["Holy Scorch"] = {
323017,
323018,
},
["[DNT] On Mob Death"] = {
323027,
},
["Jailer's Power"] = {
323028,
323032,
323045,
323324,
323331,
},
["Hold Candles [DNT]"] = {
323030,
},
["Vehement Debilitating Poison"] = {
323033,
},
["Summon Formal Fiend"] = {
323034,
345856,
},
["Formal Fiend Butler"] = {
323035,
345857,
},
["Bladed Wingtips"] = {
323037,
},
["Add Advert to Boot the Beaut [DNT]"] = {
323039,
323040,
323041,
323042,
},
["[DNT] Painted Light Red"] = {
323047,
},
["Update Spawns (Random) [DNT]"] = {
323049,
},
["Impact: EmoteTalk [DNT]"] = {
323053,
},
["Shattering Spear"] = {
323056,
},
["Droman's Wrath"] = {
323059,
},
["The Archon"] = {
323061,
},
["Coalesced Light"] = {
323062,
},
["Hanging Hook Leash Prevention Aura"] = {
323063,
},
["Cancel Hanging Hook Leash Prevention Aura"] = {
323065,
},
["Command Lattice Activated"] = {
323066,
},
["Blessing Light"] = {
323070,
},
["Guest List"] = {
323073,
},
["Volatile Solvent"] = {
323074,
336093,
},
["Malefic Resonance"] = {
323075,
323092,
323096,
323112,
323113,
},
["[DNT] Painted Light Green"] = {
323077,
},
["[DNT] Painted Light Purple"] = {
323078,
},
["Kevin's Keyring"] = {
323079,
323427,
},
["Raw Anima"] = {
323080,
330683,
336562,
},
["Plagueborn Cleansing Slime"] = {
323081,
323476,
323478,
},
["Summon Maldracite Laser - Aura"] = {
323087,
},
["Fragment of Life"] = {
323088,
323100,
323958,
345496,
345505,
},
["Travel with Bloop"] = {
323089,
},
["Plaguey's Preemptive Strike"] = {
323090,
323416,
},
["Ooz's Frictionless Coating"] = {
323091,
323385,
323536,
},
["Summon Maldracite Crystal"] = {
323093,
},
["[DNT] Missile"] = {
323094,
323099,
342221,
420489,
421585,
421586,
421588,
},
["Ultimate Form"] = {
323095,
323524,
},
["Relay Rocks"] = {
323101,
},
["Summon Maldracite Laser - Aura - Cancel"] = {
323102,
},
["Flight With Xandria to Necropolis"] = {
323103,
},
["Archon's Boon"] = {
323104,
},
["Telekinetic Collision"] = {
323116,
323124,
323126,
323222,
323223,
1252635,
},
["Dark Flight"] = {
323117,
323227,
323260,
323337,
324755,
324757,
338627,
338930,
338944,
338951,
339011,
339020,
339798,
339805,
339994,
340114,
340122,
340434,
343494,
343495,
353151,
},
["[DNT] Zone Aura: Unempowered Bell"] = {
323119,
},
["[DNT] Zone Aura: Empowered Bell"] = {
323120,
},
["Empowered Purity Chime"] = {
323121,
},
["Hateful Strike Energy Bar"] = {
323122,
},
["Anima Starstorm"] = {
323123,
323133,
323136,
323576,
345493,
345498,
345503,
345504,
},
["Abomination Boss Energy Bar"] = {
323125,
},
["Pure Tone"] = {
323127,
323128,
323132,
},
["Telekinetic Repulsion"] = {
323129,
323134,
323135,
},
["Force Compliance"] = {
323138,
},
["Telekinetic Toss"] = {
323142,
323143,
323148,
323150,
323209,
323221,
329262,
1237634,
},
["Bewildering Pollen (Lockout Aura)"] = {
323145,
},
["[DNT] Ping Alexandros and Xandria to Fight Antolyte"] = {
323147,
},
["Embrace Darkness"] = {
323149,
325697,
},
["Anima Gore"] = {
323155,
323157,
},
["Bitter Sabotage"] = {
323159,
323207,
},
["Accused"] = {
323162,
},
["Accusing"] = {
323164,
331299,
},
["Lighting Kit 1"] = {
323165,
},
["Infuse Catalyst"] = {
323169,
324624,
},
["Judgment: Pride"] = {
323170,
},
["Right Answer [DNT]"] = {
323172,
},
["Maldracite Laser Power"] = {
323175,
},
["[DNT] General Trigger 6 - Distract"] = {
323176,
},
["Tears of the Forest"] = {
323177,
323187,
323197,
323202,
323203,
323263,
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
["[DNT] Crystal Ping"] = {
323200,
},
["Do Not Give Attribute Credit [DNT]"] = {
323204,
},
["Wrong Answer [DNT]"] = {
323205,
},
["Parasol - Venthyr Female [DNT]"] = {
323206,
},
["Perk: Anima-Infused Water"] = {
323208,
},
["Aura Cast Unit Test"] = {
323214,
323219,
},
["Anima Renewal"] = {
323229,
323394,
323395,
323400,
338802,
},
["Unleashed Suffering"] = {
323230,
323232,
323236,
354114,
1236954,
1236955,
1236956,
1237687,
},
["Periodic: Cast Missile (Ember Court) [DNT]"] = {
323233,
},
["Missile: Summon Manifestation (Ember Court) [DNT]"] = {
323234,
},
["Summon Manifestation (Ember Court) [DNT]"] = {
323235,
},
["Anima Puddle"] = {
323250,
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
["Flight With Xandria to Temple of Courage"] = {
323306,
},
["Upgrade Catalyst To Rare (temp name)"] = {
323310,
},
["[DNT] Necro Ping"] = {
323314,
329816,
},
["[DNT] General Trigger 7 - Get Brush"] = {
323321,
},
["FX Test Enchant - Low"] = {
323326,
},
["Tenderizing Smash Meat Hook"] = {
323327,
332629,
},
["Hold Boulder"] = {
323335,
},
["[DNT] Spider Ping"] = {
323338,
328119,
},
["Temel!"] = {
323339,
323340,
},
["Clinging Darkness"] = {
323347,
323365,
323378,
419670,
419671,
},
["Xandria's Sentence"] = {
323366,
323403,
},
["Xandria's Wrath"] = {
323367,
},
["Extracting Anima"] = {
323368,
},
["Torghast Testing"] = {
323369,
323817,
323818,
324132,
},
["Ghost Shadowy Visual"] = {
323370,
325175,
},
["[DNT] Ping Questgiver"] = {
323371,
325135,
},
["Theotar's \"Totally Safe\" Parasol"] = {
323374,
323408,
323472,
},
["[DNT] Near Training Gem"] = {
323377,
},
["[DNT] Summon Area Trigger"] = {
323379,
324962,
325576,
335369,
},
["Release Sin"] = {
323380,
323381,
328341,
},
["[DNT] Anima Pick Up Visual"] = {
323383,
},
["Anima Pickup Impact"] = {
323384,
},
["[DNT] Clean Up"] = {
323386,
338645,
422309,
422311,
1285468,
},
["Ritual of Woe"] = {
323392,
323393,
323398,
323401,
323412,
323414,
328791,
328861,
328872,
328893,
335338,
335345,
343986,
},
["Bloop's Wanderlust"] = {
323396,
323399,
327186,
},
["Heal Monitor"] = {
323397,
},
["Reflection of Guilt"] = {
323402,
},
["Important Message"] = {
323404,
},
["Shattering Sinstone"] = {
323405,
},
["Jagged Gash"] = {
323406,
},
["Bolt of Woe"] = {
323409,
},
["Step: Start Refreshments (JDA)"] = {
323417,
},
["Lesser Mark of the Crusade"] = {
323421,
},
["Mark of the Crusade"] = {
323422,
334208,
},
["Greater Mark of the Crusade"] = {
323423,
},
["Let's Go Fly a Parasol"] = {
323424,
},
["Slime Landing"] = {
323426,
},
["Bastion Dissolve In"] = {
323429,
325635,
},
["End Location"] = {
323430,
},
["Eat World"] = {
323433,
323873,
},
["Stigma of Pride"] = {
323437,
338903,
},
["Exit Vignette"] = {
323439,
},
["Vignette Area Trigger"] = {
323440,
},
["Hidden Pride Debuff"] = {
323441,
},
["Caustic Assault"] = {
323444,
},
["Anima Toxin"] = {
323446,
},
["Reldorn's Glamour"] = {
323447,
323448,
},
["Handmade Parasol (Permanent) [DNT]"] = {
323449,
},
["Channel Counter"] = {
323451,
323452,
323512,
323513,
345159,
345160,
},
["[DNT] Moonberry Dye"] = {
323453,
},
["Visual [DNT]"] = {
323454,
324282,
396939,
404787,
405163,
405889,
406715,
409193,
409393,
409731,
409737,
409753,
409781,
409823,
409827,
410302,
410304,
410348,
410350,
411619,
411951,
411953,
412404,
412511,
413952,
416239,
422249,
422640,
433864,
433868,
454499,
463995,
464229,
470568,
471868,
472381,
472623,
474706,
474708,
1219669,
1223043,
1224016,
1224529,
1224530,
1224549,
1224648,
1226644,
1227354,
1227364,
1227374,
1231321,
1231647,
1232744,
1235124,
1243647,
1256886,
1257050,
1263162,
1265049,
1270642,
1270854,
1270878,
1270891,
1270892,
1285021,
1285023,
1287952,
},
["Jake Test Spell [DNT]"] = {
323460,
},
["Infused"] = {
323463,
332535,
373805,
376128,
384264,
463944,
},
["Holding Chalice [DNT]"] = {
323465,
},
["Dredger Fall"] = {
323467,
},
["[DNT] Anima Impact"] = {
323469,
},
["Throw Cleaver"] = {
323471,
323489,
323496,
327389,
},
["Summon General Draven"] = {
323475,
},
["Ritual of Defiance"] = {
323479,
},
["Toss"] = {
323483,
},
["Rescue!"] = {
323484,
323487,
},
["I'm Busy [DNT]"] = {
323490,
},
["Volatile Solvent: Humanoid"] = {
323491,
},
["Kyrian Bombardment"] = {
323493,
323494,
323518,
323519,
334908,
334910,
353231,
},
["Anima Bomb Mythic Effect"] = {
323495,
},
["Volatile Solvent: Aberration"] = {
323497,
},
["Volatile Solvent: Beast"] = {
323498,
},
["Volatile Solvent: Demon"] = {
323500,
},
["Volatile Solvent: Dragonkin"] = {
323502,
},
["Volatile Solvent: Elemental"] = {
323504,
},
["Volatile Solvent: Giant"] = {
323506,
},
["Volatile Solvent: Mechanical"] = {
323507,
},
["Volatile Solvent: Undead"] = {
323509,
323510,
},
["[DNT] Fake Combat"] = {
323522,
323532,
1263298,
1318896,
},
["[DNT] Fake Attack"] = {
323525,
323530,
323533,
323534,
1263299,
1263300,
},
["Step: Start Closing Ceremony (JDA)"] = {
323527,
},
["Enter Torghast"] = {
323528,
328145,
328160,
334551,
338288,
339269,
339304,
342935,
344389,
344642,
},
["Step: Start Tribute (JDA)"] = {
323529,
323776,
},
["Devitalize"] = {
323531,
},
["Party Herald"] = {
323535,
},
["[DNT] Channel Anima (Ritual Crystals)"] = {
323539,
},
["Faerie's Whisper"] = {
323541,
},
["Oozing"] = {
323542,
323543,
},
["Ravenous Frenzy"] = {
323546,
323557,
337045,
355315,
},
["Stoneborn Brute Statue"] = {
323550,
},
["Volley of Power"] = {
323552,
},
["Credit - Sinstone A Examined [DNT]"] = {
323555,
},
["Food Fight!"] = {
323562,
323574,
},
["Throw Gelatin"] = {
323563,
327880,
},
["Messy"] = {
323565,
323571,
327339,
327446,
385511,
386116,
},
["Purple Spray"] = {
323566,
1216110,
},
["Spilled Essence"] = {
323567,
323569,
332332,
332334,
},
["Green Spray"] = {
323568,
1216108,
},
["Rolling Plague"] = {
323572,
328031,
330098,
331922,
},
["Bloodied Charge"] = {
323575,
328032,
},
["The Court Scene"] = {
323577,
323578,
323579,
342829,
},
["Free Hands [DNT]"] = {
323580,
},
["Nathrian Mirror"] = {
323581,
323582,
345767,
},
["Dessert Destruction [DNT]"] = {
323584,
},
["Necropolis Portal"] = {
323585,
338899,
338900,
},
["Checking"] = {
323586,
384104,
388416,
416077,
437024,
},
["Blessing of Eyes"] = {
323591,
},
["Widow Venom"] = {
323592,
},
["Holding Cake [DNT]"] = {
323595,
344322,
},
["Floor 6 Key"] = {
323596,
},
["Spectral Procession"] = {
323597,
323743,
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
["Honey Hop Ambrosia"] = {
323603,
},
["Honey Hop"] = {
323604,
},
["Haunting Fixation"] = {
323605,
323650,
323656,
},
["Dark Devastation"] = {
323608,
323681,
324170,
1304925,
1304929,
1304930,
1304945,
1304946,
1304947,
1316062,
},
["Soul Treads"] = {
323609,
323612,
},
["Unwavering Sacrifice"] = {
323610,
},
["Sin Load"] = {
323611,
},
["Overflowing Sin"] = {
323613,
323635,
},
["Garden Pod Growing Pulse"] = {
323616,
},
["Infuse Spirit"] = {
323617,
347873,
347875,
347876,
347877,
347878,
347879,
347880,
347881,
347882,
347883,
347884,
347885,
},
["Picking Pocket"] = {
323622,
323691,
323698,
},
["Ardenweald Garden Uncommon"] = {
323628,
},
["Ardenweald Garden Rare"] = {
323630,
},
["[DNT] Consume Souls"] = {
323631,
},
["Ardenweald Garden Epic"] = {
323632,
},
["[DNT] Eating Souls"] = {
323633,
333869,
},
["The Hunt"] = {
323639,
323802,
323996,
333762,
333883,
337431,
345335,
345396,
345422,
345423,
348302,
362220,
362221,
362222,
362224,
370965,
370966,
370967,
370968,
370969,
370970,
370971,
370973,
440340,
1227669,
1227809,
1227811,
1227823,
1227838,
1227846,
1227847,
1237067,
1245835,
1246167,
1246168,
1246169,
1252509,
1252535,
1301674,
1305801,
1305802,
1305805,
1305808,
},
["Maw-Touched Spittle"] = {
323642,
323643,
323644,
323645,
},
["Holding Mushroom 1 [DNT]"] = {
323653,
},
["Flagellation"] = {
323654,
337052,
345316,
345569,
349939,
384631,
394757,
394758,
440334,
},
["Gaseous Outburst"] = {
323655,
323661,
323664,
341694,
341695,
341696,
},
["Slaughter Poison"] = {
323658,
323659,
323660,
323662,
},
["Kyrian Spells"] = {
323663,
},
["Putrid Corruption"] = {
323670,
},
["Credit - Sinstone B Examined [DNT]"] = {
323671,
},
["Credit - Sinstone C Examined [DNT]"] = {
323672,
},
["Mindgames"] = {
323673,
323701,
323705,
323706,
323707,
337051,
375901,
375902,
375903,
375904,
375905,
440339,
},
["Ravaging Strikes"] = {
323675,
323676,
},
["Putrid Flesh"] = {
323680,
},
["Grasping Rift"] = {
323683,
323685,
323825,
},
["Grasping Rift Creature Cosmetics"] = {
323686,
},
["Rotten Wounds"] = {
323689,
323726,
},
["Tainted Meat"] = {
323694,
},
["Communication Orb"] = {
323697,
},
["Giving Time Off"] = {
323699,
},
["Ping Self: Start Work (-Attribute) [DNT]"] = {
323700,
},
["Exanimation"] = {
323702,
323709,
},
["Tubbins's Tea (Permanent) [DNT]"] = {
323704,
},
["Necrotic Bulwark"] = {
323713,
349868,
},
["Kyrian Dive"] = {
323715,
323717,
332689,
332690,
332870,
332872,
},
["Trick Powder"] = {
323723,
},
["Temporal Leaves"] = {
323725,
},
["Moon Disguise"] = {
323729,
},
["Anim Replacement - Hover"] = {
323731,
},
["Mirror Teleport: Sinfall"] = {
323738,
},
["Residual Impact"] = {
323739,
},
["Ephemeral Visage"] = {
323741,
},
["Mirror Teleport: Forgotten Chamber"] = {
323742,
},
["Call to Bastion"] = {
323746,
323751,
},
["Stomp Flesh"] = {
323748,
},
["Vessle of Atonement"] = {
323749,
},
["Player Choice 1"] = {
323754,
},
["Soul Vitality"] = {
323755,
},
["Initial Spawns [DNT]"] = {
323756,
337266,
},
["Strategic Retreat"] = {
323757,
323758,
},
["Residual Flesh"] = {
323759,
},
["Eternal Skirmish"] = {
323760,
323879,
323889,
},
["Eternal Bounds"] = {
323761,
323923,
},
["Sacred Stats"] = {
323762,
},
["Mirror Teleport: Ember Ward"] = {
323763,
},
["Convoke the Spirits"] = {
323764,
337433,
391528,
440335,
},
["Slaughter Ping"] = {
323765,
},
["Emeni's Challenge"] = {
323766,
},
["Kill Credit: Open Battered Chest"] = {
323774,
},
["Dominating Wrath"] = {
323778,
},
["Choking Gas Visuals"] = {
323784,
},
["Wild Nightbloom"] = {
323787,
},
["Manifestation of Envy"] = {
323788,
323789,
},
["Scene Script"] = {
323795,
},
["Combine Soul Dust"] = {
323796,
},
["Combine Sacred Shard"] = {
323797,
},
["Tap Ping"] = {
323803,
},
["Dark Seeker"] = {
323804,
},
["Stand Var 0"] = {
323805,
},
["Edge Glow"] = {
323806,
328196,
},
["Piercing Blur"] = {
323810,
323821,
335915,
},
["Pulsing Bile"] = {
323811,
},
["Explosive Contrivance Charge Bar"] = {
323812,
},
["Piercing Blur Cosmetic Shadowy Visual"] = {
323814,
},
["Explosive Contrivance Energy Bar"] = {
323815,
},
["Forsworn Avenger"] = {
323816,
},
["Eternal Bulwark - Top"] = {
323820,
},
["Ravenous Slime"] = {
323826,
323843,
348448,
},
["Infused - TESTING VISUALS"] = {
323830,
},
["Death Grasp"] = {
323831,
},
["Damned"] = {
323833,
323834,
},
["Damned Revival"] = {
323835,
323837,
},
["Spreading Powder"] = {
323836,
},
["Open Misty Door"] = {
323839,
323844,
},
["Wicked Rush"] = {
323845,
323846,
323880,
},
["Neutralize Catalyst"] = {
323847,
},
["Vessel of Atonement"] = {
323848,
335365,
335368,
},
["Soul Cosmetics"] = {
323850,
},
["Pulse from Beyond"] = {
323852,
323853,
},
["Word of Nathria"] = {
323858,
323859,
},
["Virulent Burrow"] = {
323860,
323861,
},
["Marileth Plague Satchel"] = {
323866,
323870,
},
["Forge Aura"] = {
323868,
},
["Spotlight Cosmetic"] = {
323869,
},
["Play Scene (DNT)"] = {
323872,
324492,
344999,
346561,
346600,
406718,
456357,
},
["Credit - Ingredient A Mixed [DNT]"] = {
323874,
},
["Credit - Compelled Venthyr Resolved [DNT]"] = {
323875,
},
["Poisoning Bottle"] = {
323876,
},
["Echo Finger Laser X-treme"] = {
323877,
323895,
323900,
323903,
323992,
324011,
324047,
},
["Envelopment of Mist"] = {
323881,
323888,
},
["Obliterate Soul"] = {
323882,
323890,
323994,
325114,
325115,
325116,
},
["Trim the Hedges"] = {
323883,
323886,
325465,
},
["Bwonsamdi's Major Mojo"] = {
323884,
},
["Credit - Poison Ready [DNT]"] = {
323887,
},
["Maw Soul"] = {
323906,
346798,
},
["Runescribed Bone"] = {
323911,
324358,
},
["Teleport: Seat of the Primus"] = {
323912,
324272,
338624,
345729,
},
["Rippling Flesh"] = {
323913,
},
["Razorthread"] = {
323914,
},
["Steadiness of the Tested"] = {
323915,
},
["Sulfuric Emission"] = {
323916,
324263,
347684,
},
["The List"] = {
323917,
},
["Gristled Toes"] = {
323918,
324463,
},
["Gnashing Chompers"] = {
323919,
324242,
},
["Advanced Notice"] = {
323920,
},
["Emeni's Magnificent Skin"] = {
323921,
328210,
},
["Stoneborn Holding Anima Canister"] = {
323922,
},
["Wingpierce Javelin"] = {
323925,
},
["Shadowhirl"] = {
323927,
323928,
324072,
324108,
348749,
},
["Teleport to Ardenweald Garden"] = {
323933,
324002,
},
["Scavenge Weapon"] = {
323937,
323955,
323956,
},
["Quest Tracker Indigo"] = {
323939,
},
["Quest Tracker Calix"] = {
323942,
},
["Quest Tracker Sawn"] = {
323948,
},
["Quest Tracker Moriaz"] = {
323949,
},
["Unbinding"] = {
323953,
323993,
324053,
324056,
324060,
336250,
374541,
470895,
},
["Remove Head"] = {
323959,
323963,
344247,
344249,
345574,
345575,
345576,
},
["Paragon Despawn"] = {
323960,
},
["Resist Control"] = {
323966,
},
["Break Control"] = {
323968,
},
["Home of Death"] = {
323970,
},
["Revive Here"] = {
323974,
},
["[DNT] Kill Credit: Colossus"] = {
323975,
},
["[DNT] Kill Credit: Goliath 02"] = {
323976,
},
["In Between Tunnel/Weather"] = {
323977,
343644,
},
["[DNT] Kill Credit: Goliath 01"] = {
323979,
},
["Vital Connection"] = {
323981,
323983,
323984,
},
["[DNT] Cancel Barrel Aura"] = {
323985,
},
["Invigorating Stream"] = {
323987,
325025,
},
["Fraught Presence"] = {
323989,
323990,
},
["Death of a Progenitor"] = {
323995,
},
["Empowered Tiger Lightning"] = {
323999,
335913,
360829,
},
["Clue Giver"] = {
324005,
},
["Dealer G'exa - Player Tester"] = {
324006,
324007,
},
["Rend Souls"] = {
324012,
336749,
1259677,
1259682,
1259683,
1259684,
},
["Ping: Combat Stage Started (JDA)"] = {
324013,
},
["Ping: Entertainment Stage Started (JDA)"] = {
324014,
},
["Ardenweald Portal"] = {
324015,
},
["Necrosphere"] = {
324018,
324032,
},
["Crushing Landing"] = {
324019,
},
["No Combat Credit [DNT]"] = {
324020,
362698,
},
["Darkmoon Card of Voracity"] = {
324035,
},
["Darkmoon Card of Repose"] = {
324036,
},
["Darkmoon Card of Putrescence"] = {
324037,
},
["Flask of Team Spirit"] = {
324038,
},
["Darkmoon Card of the Indomitable"] = {
324039,
},
["Splash of Team Spirit"] = {
324040,
},
["Cosmetic - Cursed Ardenweald Druid State"] = {
324042,
},
["AI Cast - Ingredient Mixed [DNT]"] = {
324055,
},
["Hurl Bonebreaker"] = {
324061,
},
["Disarm Weapon"] = {
324067,
},
["Duel of Fate"] = {
324069,
324121,
338833,
},
["Serrated Bone Spike"] = {
324073,
324074,
325333,
328547,
328548,
328549,
335940,
341277,
343217,
385424,
394036,
394038,
455366,
},
["For Honor World Quest Driver"] = {
324075,
},
["Duel of Fate Trigger"] = {
324076,
},
["Kill Credit: For Honor"] = {
324077,
324078,
},
["Summon Vol'jin (DNT)"] = {
324080,
324081,
},
["Tint"] = {
324084,
353614,
},
["Shining Radiance"] = {
324086,
324092,
325742,
325747,
325752,
327107,
337778,
372986,
},
["Desolate Armor Kit"] = {
324087,
},
["Heavy Desolate Armor Kit"] = {
324088,
},
["Z'rali's Essence"] = {
324089,
},
["Transcend the Flesh"] = {
324091,
},
["Clue 01  (DNT)"] = {
324093,
},
["Clue 02  (DNT)"] = {
324095,
},
["Free For All"] = {
324099,
},
["Teleport: Toxxulanar"] = {
324100,
},
["[DNT] Greeter Image Spawn"] = {
324101,
},
["[DNT] Armor Rack Credit"] = {
324107,
},
["Inquisitor's Mark"] = {
324110,
},
["Broker Crate Activate"] = {
324111,
},
["Wicked Bolt"] = {
324112,
326829,
338003,
},
["Throw Rubbish"] = {
324115,
},
["[DNT] Spawn Slime"] = {
324116,
324120,
},
["Interact Cover Spell"] = {
324117,
324124,
324302,
330056,
330058,
},
["Drank Poison"] = {
324125,
},
["To Your Health!"] = {
324126,
},
["Conjure Keepsake Chest"] = {
324130,
},
["[DNT] Spawn Caster"] = {
324133,
324134,
},
["[DNT] Spawn Melee"] = {
324135,
324136,
324137,
},
["[DNT] Summon Kleia"] = {
324138,
325731,
326904,
331177,
331792,
331793,
},
["[DNT] Spawn Void Lord"] = {
324139,
324140,
},
["Conqueror's Banner"] = {
324143,
325788,
325862,
335931,
343714,
},
["[DNT] Ping Kleia 02"] = {
324144,
},
["Dark Stride"] = {
324146,
324148,
324154,
},
["Flayed Shot"] = {
324149,
337046,
},
["[DNT] Spawn Voidcaller"] = {
324151,
324152,
},
["Chiseling"] = {
324155,
324157,
338716,
},
["Flayer's Mark"] = {
324156,
},
["Vortex State"] = {
324158,
},
["Carrying Animacone"] = {
324159,
},
["Resolved Trauma"] = {
324161,
},
["[DNT]UseStanding: Fungus"] = {
324162,
},
["AI Cast - Propose Toast [DNT]"] = {
324166,
},
["Draining Anima"] = {
324167,
},
["Toss Animacone"] = {
324168,
},
["Kill Credit: Seed Hunting"] = {
324169,
},
["[DNT] Bench Kicker"] = {
324173,
324174,
},
["Wicked Rush Missile"] = {
324175,
324176,
324177,
},
["Push Fungus Wheelbarrow"] = {
324178,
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
["Bog Beast"] = {
324187,
},
["Summon Paragon of Purity"] = {
324188,
},
["Purifying Grace"] = {
324189,
324191,
},
["Summon Ashamane (DNT)"] = {
324192,
},
["Summon Ashamane  (DNT)"] = {
324193,
},
["Missive of Versatility"] = {
324195,
},
["Missive of Mastery"] = {
324196,
},
["Missive of Critical Strike"] = {
324197,
},
["Missive of Haste"] = {
324198,
},
["Ashamane's Stealth"] = {
324203,
324207,
},
["Shadowhunter Charge"] = {
324204,
},
["Vol'jin's Charge"] = {
324208,
},
["Gaseous Collapse"] = {
324209,
324211,
324217,
324218,
},
["Port to Broker Scouting Loc"] = {
324214,
324219,
334210,
},
["Ashamane's Stealth (DNT)"] = {
324215,
},
["Deathborne"] = {
324220,
335936,
},
["Lurking Respite"] = {
324222,
324238,
324241,
324245,
324257,
324264,
},
["Kyrian Ritual"] = {
324223,
},
["Death Form"] = {
324227,
324233,
},
["Sawing Blade"] = {
324230,
324232,
},
["Catacombs Dungeon Venthyr Dissolve Out"] = {
324234,
},
["Door of Shadows Cosmetic Dissolve In"] = {
324235,
},
["General Kaal Cover Retreat"] = {
324244,
},
["Reconstructive Werk"] = {
324246,
},
["Sinful Revelation - Passive (DNT)"] = {
324250,
},
["Summon Hir'eek (DNT)"] = {
324255,
324261,
},
["Verdant Rejuvenation"] = {
324262,
428715,
428716,
428721,
428730,
},
["Door of Shadows (Arrival)"] = {
324265,
336934,
},
["Summon Shadra (DNT)"] = {
324267,
324268,
},
["Door of Shadows (Departure)"] = {
324269,
},
["Ripened Anima Seed"] = {
324273,
324274,
},
["[DNT] Crown and Seed Cosmetic"] = {
324275,
},
["[DNT] Vyraz Spawns Ping"] = {
324276,
},
["[DNT] Mining Maldraxxian Living Ore - Effects"] = {
324277,
},
["[DNT] Purify Armor Pieces"] = {
324278,
},
["[DNT] Marileth Ping"] = {
324279,
},
["Collect Eternal Flame"] = {
324280,
},
["Containment Cell"] = {
324281,
345763,
345764,
345765,
345990,
348006,
348031,
348032,
},
["Slime Infused Bones"] = {
324284,
},
["Carry Banner"] = {
324286,
},
["Deity Constellation"] = {
324287,
324337,
324339,
324340,
342065,
345609,
},
["Vine Lance"] = {
324289,
324336,
324341,
},
["Shadowy Visage"] = {
324291,
},
["Soulforging"] = {
324292,
357623,
},
["Rasping Scream"] = {
324293,
},
["Show Attributes Sidebar [DNT]"] = {
324294,
},
["Ambush Test"] = {
324296,
324299,
},
["Slime Shield Energy Bar"] = {
324300,
},
["Ritual Tome"] = {
324303,
},
["Slime Energy Bar"] = {
324304,
},
["Overcharge Anima"] = {
324307,
324317,
},
["[DNT] Heirmir Ping"] = {
324313,
},
["Renegade Staff"] = {
324316,
324319,
},
["Ember Court: Owner Aura (Periodic) [DNT]"] = {
324318,
},
["Kill Credit [DNT]"] = {
324320,
334029,
334395,
338355,
338725,
338830,
339138,
345283,
345284,
347099,
350409,
350779,
350820,
351647,
351751,
351802,
351803,
351804,
351817,
352004,
370755,
371173,
371658,
372928,
372984,
373066,
374404,
377916,
378265,
379042,
382198,
382202,
382208,
382209,
382653,
382655,
382881,
382910,
383053,
383054,
383056,
383711,
383720,
383721,
384199,
385430,
385437,
385439,
385445,
385447,
385526,
386261,
387530,
388494,
390390,
398169,
398425,
398554,
398972,
399068,
399083,
400118,
400167,
400170,
400178,
400194,
400257,
400551,
400552,
400553,
400558,
401143,
401499,
404253,
404863,
404886,
406567,
406930,
407455,
407588,
407634,
408312,
410767,
413055,
414037,
414292,
416079,
416838,
417024,
418169,
418195,
418494,
418495,
418496,
418761,
419122,
419142,
420506,
420957,
421995,
423446,
423528,
424480,
424485,
424486,
427131,
430943,
431069,
432413,
433278,
434280,
435418,
435419,
435430,
435431,
435432,
435462,
435495,
436183,
438858,
439423,
440304,
441401,
441847,
441862,
441873,
442724,
442738,
446263,
446366,
446375,
447095,
448214,
450161,
450398,
450655,
450656,
450657,
451534,
451544,
451545,
451566,
453108,
458398,
458435,
459046,
459758,
460632,
461271,
461620,
461899,
462380,
462484,
462485,
462652,
463141,
463341,
464049,
464050,
464051,
464052,
464153,
464154,
464155,
464156,
464715,
464831,
466704,
466887,
470957,
471879,
472258,
472974,
472975,
474371,
1214868,
1215151,
1215723,
1215772,
1215939,
1215954,
1215976,
1216117,
1216184,
1216452,
1216707,
1217118,
1218449,
1218455,
1218460,
1219200,
1219300,
1220630,
1222962,
1222971,
1224017,
1224440,
1224910,
1225153,
1225376,
1225538,
1226519,
1226762,
1226764,
1226765,
1227003,
1227326,
1227504,
1227506,
1227522,
1228517,
1231451,
1231474,
1235607,
1236529,
1236885,
1237190,
1237582,
1237912,
1237994,
1238081,
1238313,
1238688,
1244236,
1244338,
1248961,
1248968,
1251768,
1252422,
1254243,
1254327,
1256258,
1260491,
1270789,
1276486,
1277010,
1278048,
1279527,
1279781,
1282460,
1282476,
1284743,
1284744,
1284745,
1284746,
1284747,
1284748,
1286181,
1286182,
1286866,
1288138,
1288353,
1288445,
1288448,
1288468,
1296493,
1296494,
1319904,
},
["Mask of Bwonsamdi"] = {
324322,
324324,
},
["Tongue Tied"] = {
324325,
324338,
324379,
},
["Improved Curse of Doom"] = {
324326,
},
["Skirmish"] = {
324327,
328198,
334325,
},
["Maw Bestiary Test"] = {
324328,
},
["Force Cast: Play Socialize Anims [DNT]"] = {
324342,
},
["[DNT] Combat Blocker"] = {
324344,
},
["[DNT] Swirl Cosmetic"] = {
324347,
},
["Twilight Respite"] = {
324355,
},
["Coax"] = {
324359,
324364,
},
["Reaping Winds"] = {
324362,
324372,
},
["Twilight Pursuit"] = {
324367,
},
["Attenuated Barrage"] = {
324368,
324369,
324370,
342654,
},
["Coil of Rope"] = {
324371,
406461,
},
["Alchemical Longevity"] = {
324375,
},
["Culinary Longevity"] = {
324376,
},
["Chill Scythe"] = {
324381,
},
["Frigid Spikes"] = {
324387,
324391,
},
["[DNT] Test Sound Anima Bastion Bolt"] = {
324389,
},
["Grave Spikes"] = {
324390,
},
["Rapier Equipped"] = {
324404,
},
["Sabre Slash"] = {
324405,
324406,
},
["Forbidden Energy"] = {
324409,
},
["[DNT] Eat Me"] = {
324410,
},
["Draining Essence (DNT)"] = {
324411,
324412,
335387,
335388,
335391,
335392,
},
["Eat Pod"] = {
324413,
},
["[DNT] Ping Alexandros and Xandria to Chat about Bastion"] = {
324415,
},
["Summon Mephitic Goo"] = {
324416,
},
["Vol'jin's Anima"] = {
324419,
},
["[DNT] Test Sound Anima Bastion Nova"] = {
324420,
},
["Dire Blitz Missile"] = {
324421,
324423,
},
["TO: Group 1"] = {
324422,
},
["TO: Starting Location"] = {
324426,
340135,
340136,
340137,
340138,
},
["Gauntlet Controller Aura"] = {
324430,
},
["End Touched"] = {
324433,
337930,
},
["Flag Quest: WQ13a (Theotar) [DNT]"] = {
324434,
},
["Flag Quest: WQ13b (Vulca) [DNT]"] = {
324435,
},
["Flag Quest: WQ13c (Gubbins and Tubbins) [DNT]"] = {
324436,
},
["Flag Quest: WQ13d (Lost Sybille) [DNT]"] = {
324437,
},
["Cartilaginous Legs"] = {
324440,
324523,
},
["Hearth Kidneystone"] = {
324441,
324547,
},
["[DNT] Test Sound Anima Bastion Channel Beam"] = {
324446,
},
["Slashing Rend"] = {
324447,
},
["Manifest Death"] = {
324449,
324514,
},
["Desolate Leather Barding"] = {
324454,
324456,
},
["Call to Zolramus"] = {
324455,
325850,
},
["Living Slime Summon"] = {
324460,
},
["[DNT] Sha'lor Gormling Reactions"] = {
324461,
324462,
},
["[DNT] Cancel Sha'lor Gormling Reactions"] = {
324468,
},
["TO: Dead End 1"] = {
324472,
},
["Precast"] = {
324474,
326029,
},
["Anima Fountain"] = {
324475,
327465,
327472,
327473,
327475,
327482,
327485,
327493,
328467,
328470,
328471,
328472,
329340,
338007,
338009,
338012,
338013,
346585,
},
["TO: Group 2"] = {
324476,
},
["Anima-Charged Spear"] = {
324483,
},
["[DNT] Test Sound Anima Bastion Channel Omni"] = {
324486,
},
["TO: Dead End 2"] = {
324487,
},
["TO: Group 3"] = {
324489,
},
["Ping Summons [DNT]"] = {
324495,
},
["Start General Kaal In Combat"] = {
324496,
},
["TO: Dead End 3"] = {
324502,
},
["Slime Wave"] = {
324506,
324511,
324513,
324667,
324740,
326242,
326243,
332865,
333420,
333421,
333422,
342771,
342772,
448506,
448570,
448613,
450132,
453036,
453037,
453068,
453069,
},
["[DNT] Summon: Famu the Infinite"] = {
324507,
324508,
},
["Prehensile March"] = {
324509,
324510,
324512,
324517,
},
["Runescribed Bone Empowerment"] = {
324516,
},
["Living Shadows Tea"] = {
324521,
},
["Plaguestomp"] = {
324527,
331236,
333424,
333425,
333426,
446477,
459022,
459024,
},
["TO: Group 4"] = {
324530,
},
["[DNT] Brazier Visual 01"] = {
324531,
},
["TO: Group 5"] = {
324532,
},
["[DNT] Brazier Visual 02"] = {
324533,
},
["Death Elemental Cosmetics"] = {
324534,
},
["Party Foul"] = {
324535,
340612,
346526,
346527,
346584,
346802,
},
["Glimmerfles on Strings"] = {
324537,
324551,
330812,
343958,
359105,
},
["TO: Dead End 4"] = {
324538,
},
["In Gauntlet"] = {
324539,
},
["Anima Arrows"] = {
324541,
},
["[DNT] Beam"] = {
324543,
},
["Interact (Fade to Black and Summon) [DNT]"] = {
324544,
324570,
324580,
324585,
333407,
},
["Attune Hearth Kidneystone"] = {
324545,
324559,
},
["Cancel Glimmerflies"] = {
324546,
},
["Searching Area"] = {
324548,
324633,
},
["Summon Lost Sybille [DNT]"] = {
324550,
},
["TO: Dead End 5"] = {
324552,
},
["TO: End"] = {
324553,
},
["Lost Sybille's Story"] = {
324554,
},
["Reverse Cast: Lost Sybille Ride [DNT]"] = {
324555,
},
["Credit - Dredger 1 (Cob)  Questioned Credit  [DNT]"] = {
324556,
},
["Teleport to Mad Duke's Parlor [DNT]"] = {
324558,
},
["Credit - Dredger 2 (Dob)  Questioned Credit  [DNT]"] = {
324560,
},
["Credit - Dredger 3 (Slob)  Questioned Credit  [DNT]"] = {
324561,
},
["Cascading Anima"] = {
324563,
324564,
324565,
324566,
324643,
324646,
324647,
324648,
},
["Summon Theotar [DNT]"] = {
324571,
},
["Reverse Cast: Theotar Ride [DNT]"] = {
324572,
},
["Theotar's Story"] = {
324573,
},
["Vulca's Story"] = {
324576,
},
["Reverse Cast: Vulca Ride [DNT]"] = {
324577,
},
["Beginner's Spell"] = {
324578,
},
["Gubbins and Tubbins's Story"] = {
324582,
347809,
},
["Reverse Cast: Tubbins Ride [DNT]"] = {
324583,
},
["Gauntlet Targeting Check"] = {
324588,
},
["Conversation - Dungeon Intro Start"] = {
324590,
},
["Dusting Off Lucky Teapot"] = {
324591,
},
["AICast: Find Teapot [DNT]"] = {
324592,
},
["To Oribos"] = {
324594,
351237,
},
["Holding Chisel + Gem Work (Sitting)"] = {
324597,
},
["Ash State"] = {
324598,
},
["Drinking Tea With Parasol (Sitting) [DNT]"] = {
324602,
},
["Ashen Winds"] = {
324603,
},
["Drinking Two Teas (Sitting) [DNT]"] = {
324606,
},
["Smoldering Ward"] = {
324607,
},
["Charged Stomp"] = {
324608,
425149,
},
["Animate Weapon"] = {
324609,
},
["Plant Soul Seed"] = {
324625,
},
["Releasing Restored Spirit"] = {
324626,
},
["Check: Skip to Start 2 Location [DNT]"] = {
324628,
347702,
},
["[DNT] Kill Credit: Activate Extractor"] = {
324630,
},
["Invigorating Call"] = {
324634,
324636,
324638,
},
["Compelled to Serve"] = {
324639,
},
["Dislodging Parasol"] = {
324640,
},
["AICast: Find Parasol [DNT]"] = {
324641,
},
["Has Tools [DNT]"] = {
324642,
},
["[DNT] Expel Anima"] = {
324644,
},
["[DNT] Broker Chain on Cage"] = {
324645,
},
["Raise Parasol"] = {
324651,
},
["Debilitating Plague"] = {
324652,
331238,
446475,
},
["Summon Paragon of Humility"] = {
324653,
},
["[DNT] Test Sound Anima Bastion Bolt Heavy"] = {
324654,
},
["[DNT] Kneel Stun"] = {
324655,
},
["Bolt of Madness"] = {
324657,
},
["[DNT] Ruiner Smash"] = {
324658,
},
["Anima Arrow"] = {
324661,
324664,
},
["Ionized Plasma"] = {
324662,
},
["Duke's Descent"] = {
324666,
},
["[DNT] Combat Tracker"] = {
324668,
376809,
},
["Spot of Tea"] = {
324669,
},
["Archonic Blast"] = {
324670,
324671,
324705,
},
["Exit Scenario"] = {
324672,
},
["Ping Ghost"] = {
324673,
},
["Parasol - Venthyr Male [DNT]"] = {
324676,
},
["Summon: Venthyr Loc 1 [DNT]"] = {
324677,
},
["Summon: Venthyr Loc 2 [DNT]"] = {
324678,
},
["Force Cast: Ambushers [DNT]"] = {
324679,
324828,
},
["Corruption - Deadly Momentum 1"] = {
324680,
},
["Carry Animacone"] = {
324681,
},
["Lust for Seeds"] = {
324684,
},
["Summon Animacone"] = {
324685,
},
["Ping Stoneborn"] = {
324686,
},
["Deathgate"] = {
324690,
324698,
324702,
324729,
326960,
334644,
334944,
},
["Torrent of Ash"] = {
324691,
324692,
358625,
},
["Anima Band Test"] = {
324700,
},
["Essence of Zrali Dissolve In"] = {
324703,
},
["Cell Door"] = {
324704,
324769,
324820,
325354,
328353,
328369,
329469,
},
["Zrali Cosmetic Dissolve"] = {
324707,
},
["Hold Tea - Venthyr [DNT]"] = {
324710,
325899,
},
["AICast: Find Toolkit [DNT]"] = {
324715,
},
["Inspecting Glazier Tools"] = {
324716,
},
["Soul Remnant's Blessing"] = {
324717,
},
["Soul Saver Proc"] = {
324720,
},
["Open Gate"] = {
324721,
},
["Shard Shred"] = {
324722,
},
["Clue Revealer"] = {
324723,
331482,
331517,
},
["Unholy Nova"] = {
324724,
337069,
344467,
344481,
344482,
344483,
344484,
344485,
347788,
},
["Unyielding"] = {
324725,
324728,
324734,
335303,
457529,
},
["Ardenweald - Garden - Tutorial - Abandon"] = {
324726,
},
["Clue Base"] = {
324727,
},
["Defender's Aura"] = {
324736,
},
["Summon Steward"] = {
324739,
328519,
329312,
332574,
341232,
341233,
341297,
341299,
},
["Archon Teleport"] = {
324741,
},
["Enrage Trigger"] = {
324742,
},
["Deliver Phial"] = {
324743,
324792,
325806,
325809,
325838,
325841,
},
["Dark Shadows"] = {
324745,
},
["Celestial Guidance - Proc (DNT)"] = {
324747,
},
["Carry Tray [DNT]"] = {
324749,
},
["Summon Bonedog"] = {
324751,
324752,
},
["Simple-Minded"] = {
324754,
},
["Treasure Chest"] = {
324756,
},
["Cleaving Strike"] = {
324758,
325163,
},
["Transfer Anima"] = {
324759,
324760,
350762,
},
["Manifestation of Greed"] = {
324761,
324763,
},
["Duskwood Field Report"] = {
324764,
},
["Redridge Field Report"] = {
324765,
},
["Elwynn Field Report"] = {
324766,
},
["Transform to Acorn"] = {
324767,
344527,
358856,
},
["Fungal Beacon"] = {
324770,
},
["Drop Treasure Chest"] = {
324771,
324774,
},
["Eternal Stats"] = {
324773,
},
["Burdened by the Light"] = {
324775,
},
["Bramblethorn Coat"] = {
324776,
},
["Bolstered by Shadows"] = {
324777,
},
["Boar Eating"] = {
324778,
},
["Ardenweald - Garden - Tutorial - Phase 3 abandon"] = {
324780,
},
["Carry Pod"] = {
324782,
},
["Ardenweald - Garden - Tutorial - Phase 4 abandon"] = {
324783,
},
["Ardenweald - Garden - Tutorial - Phase 5 abandon"] = {
324784,
},
["Inspirational Speech"] = {
324785,
351979,
},
["Bash Brothers"] = {
324790,
324794,
351989,
351991,
},
["Carry Bottle [DNT]"] = {
324791,
},
["Match Target's Facing [DNT]"] = {
324793,
337591,
337596,
},
["Slime Blast"] = {
324795,
408719,
412483,
412485,
412549,
},
["Goo Gun"] = {
324796,
},
["Necrotic Syphon"] = {
324797,
},
["Time Lost [DNT]"] = {
324801,
},
["Tracking Spell [DNT]"] = {
324802,
324805,
325008,
325102,
342493,
342530,
342653,
},
["Vendor Access [DNT]"] = {
324803,
},
["Unburdening Ritual"] = {
324804,
},
["Mission Access [DNT]"] = {
324806,
},
["Dismiss [DNT]"] = {
324807,
325422,
358931,
358933,
},
["Status: 0% Time [DNT]"] = {
324808,
},
["Status: 25% Time [DNT]"] = {
324809,
},
["Status: 50% Time [DNT]"] = {
324810,
},
["Status: 75% Time [DNT]"] = {
324811,
},
["[DNT] Ping Kyrian to follow Alexandros"] = {
324815,
},
["Punch Repeatedly [DNT]"] = {
324817,
351990,
},
["Cancel: Punch Repeatedly [DNT]"] = {
324818,
},
["Jiggling the Lock"] = {
324819,
},
["Aspirant's Arrow"] = {
324821,
326099,
},
["Aspirant's Bow"] = {
324822,
},
["[DNT] Flag: Bridge Crossed"] = {
324823,
},
["[DNT] Summon Darion"] = {
324826,
324827,
325479,
327516,
333606,
333657,
},
["Summon: Ghoul Loc 1 [DNT]"] = {
324829,
},
["Summon: Ghoul Loc 2 [DNT]"] = {
324830,
},
["Deformed by the Light"] = {
324832,
},
["Bone Walk"] = {
324833,
},
["Burned by the Light"] = {
324834,
},
["Corruption - Deadly Momentum 2"] = {
324837,
},
["[DNT] Ping Xandria and Draka to Chat"] = {
324838,
},
["Corruption - Deadly Momentum 3"] = {
324839,
},
["Necrotic Decay"] = {
324840,
324841,
395937,
395938,
},
["[DNT] Body Backpack"] = {
324843,
},
["Monsterous Splat"] = {
324844,
},
["Corruption - Echoing Void 3"] = {
324845,
},
["Corruption - Echoing Void 2"] = {
324848,
},
["Corruption - Echoing Void 1"] = {
324850,
},
["Corruption - Expedient 3"] = {
324851,
},
["Corruption - Expedient 2"] = {
324852,
},
["Corruption - Expedient 1"] = {
324853,
},
["Corruption - Strikethrough 3"] = {
324854,
},
["Vulnerable Soul"] = {
324855,
324971,
},
["Corruption - Strikethrough 2"] = {
324856,
},
["Corruption - Strikethrough 1"] = {
324857,
},
["Corruption - Masterful 3"] = {
324858,
},
["Bramblethorn Entanglement"] = {
324859,
},
["Corruption - Masterful 2"] = {
324860,
},
["Corruption - Masterful 1"] = {
324861,
},
["Corruption - Versatile 1"] = {
324862,
},
["Future Sight"] = {
324863,
324876,
347818,
347820,
},
["Corruption - Versatile 2"] = {
324864,
},
["Corruption - Versatile 3"] = {
324865,
},
["Corruption - Severe 1"] = {
324866,
},
["Corruption - Severe 2"] = {
324868,
},
["Corruption - Severe 3"] = {
324870,
},
["Anima Containment"] = {
324871,
},
["Corruption - Avoidant 3"] = {
324874,
},
["Corruption - Avoidant 2"] = {
324875,
},
["Corruption - Siphoner 1"] = {
324877,
},
["Remove Stack"] = {
324878,
398387,
},
["Corruption - Siphoner 2"] = {
324879,
},
["Corruption - Siphoner 3"] = {
324880,
},
["Corruption - Glimpse of Clarity"] = {
324881,
},
["Corruption - Void Ritual 1"] = {
324882,
},
["Corruption - Void Ritual 2"] = {
324884,
},
["Corruption - Void Ritual 3"] = {
324885,
},
["Corruption - Twisted Appendage 1"] = {
324886,
},
["Corruption - Twisted Appendage 2"] = {
324887,
},
["Corruption - Twisted Appendage 3"] = {
324888,
},
["Corruption - Infinite Stars 1"] = {
324889,
},
["Corruption - Infinite Stars 2"] = {
324890,
},
["Corruption - Infinite Stars 3"] = {
324891,
},
["Corruption - Surging Vitality 1"] = {
324892,
},
["Corruption - Surging Vitality 2"] = {
324893,
},
["Corruption - Surging Vitality 3"] = {
324894,
},
["Corruption - Avoidant 1"] = {
324895,
},
["Corruption - Racing Pulse 1"] = {
324896,
},
["Corruption - Racing Pulse 2"] = {
324897,
},
["Corruption - Racing Pulse 3"] = {
324898,
},
["Corruption - Honed Mind 1"] = {
324899,
},
["Corruption - Honed Mind 2"] = {
324900,
},
["Corruption - Honed Mind 3"] = {
324901,
},
["Corruption - Gushing Wound"] = {
324902,
},
["Corruption - Ineffable Truth 1"] = {
324903,
},
["Corruption - Ineffable Truth 2"] = {
324904,
},
["Corruption - Twilight Devastation 1"] = {
324905,
},
["Corruption - Twilight Devastation 2"] = {
324906,
},
["Corruption - Twilight Devastation 3"] = {
324907,
},
["Stampeding Charge"] = {
324908,
324910,
324911,
324912,
324913,
331909,
332798,
386656,
386657,
386658,
400428,
419409,
419410,
419411,
419412,
420935,
420938,
448942,
448944,
448946,
448949,
1321951,
1321956,
1321962,
},
["Furious Thrashing"] = {
324909,
324922,
337683,
340818,
340819,
},
["Nourish the Forest"] = {
324914,
},
["Send Event - Ta'eran"] = {
324916,
},
["Glob Toss"] = {
324920,
},
["Bramble Burst"] = {
324923,
325006,
325027,
341895,
341896,
341898,
426587,
1234743,
},
["[DNT] Summon Spell Focus"] = {
324925,
324942,
},
["Play RTC: Soulbind with Mikanikos"] = {
324927,
},
["Lysonia's Will"] = {
324929,
},
["Carry Raw Materials"] = {
324930,
},
["Start Private Conversation"] = {
324931,
324934,
324935,
324936,
324938,
324939,
324940,
324941,
324943,
324944,
324945,
324949,
324950,
324951,
324952,
324953,
327165,
348184,
348185,
348188,
},
["[DNT] Kill Credit: Raw Materials"] = {
324932,
},
["[DNT] Cancel Carry Aura"] = {
324933,
},
["Dusting"] = {
324937,
},
["[DNT] Summon Alluvium"] = {
324947,
},
["Mining Maldraxxi Bone Marrow"] = {
324948,
},
["Breakable BarSweepStand"] = {
324954,
},
["Reflect"] = {
324955,
324956,
324959,
324960,
324963,
324964,
},
["[DNT] Sika Read Scroll"] = {
324957,
},
["[DNT] Mod Phase Shift : Cave Forge with Heirmir"] = {
324958,
},
["[DNT] Sophone Holds the Flame"] = {
324961,
},
["[DNT] Kill Credit: Creatures"] = {
324965,
324967,
324969,
},
["The Banner of the Primus"] = {
324966,
324968,
324970,
},
["Shadowclone"] = {
324979,
325169,
325444,
325928,
326199,
326698,
331820,
332281,
347280,
},
["Search for Catalyst"] = {
324981,
324985,
},
["Mistveil Bite"] = {
324986,
324987,
},
["Called Shot: Head"] = {
324992,
325033,
},
["Called Shot: Arm"] = {
324993,
325034,
},
["Called Shot: Leg"] = {
324994,
325036,
},
["Torghast"] = {
324995,
324996,
324999,
325007,
325044,
325045,
325047,
325049,
325050,
325051,
325053,
325054,
325055,
325623,
325625,
},
["Blades of Many Eyes"] = {
325001,
325002,
},
["Drinking Tea (Sitting) [DNT]"] = {
325003,
450327,
},
["Depleted Essence"] = {
325011,
},
["Time to Reflect"] = {
325012,
},
["Talent Access [DNT]"] = {
325014,
},
["Ardenweald - Garden - Tutorial - Phase 6 abandon"] = {
325017,
},
["Sitting [DNT]"] = {
325018,
},
["Shadowlands Mining"] = {
325019,
},
["Ascended Nova"] = {
325020,
325041,
},
["Mistveil Tear"] = {
325021,
},
["Jagged Swipe"] = {
325022,
329321,
342250,
344993,
358224,
},
["Jaws of Stone"] = {
325024,
329324,
},
["State FX"] = {
325026,
},
["Death Chakram"] = {
325028,
325037,
325507,
325553,
335932,
361756,
440343,
},
["From Flesh"] = {
325029,
},
["Feeble Illusion"] = {
325035,
},
["Identifying Catalyst"] = {
325039,
},
["Selected Northrend"] = {
325042,
},
["Blade Volley"] = {
325056,
325057,
325058,
325074,
325082,
329103,
},
["Extract Sins"] = {
325063,
326542,
},
["Sins and Suffering"] = {
325064,
339615,
342288,
},
["Wild Hunt's Charge"] = {
325065,
325296,
325303,
325304,
325305,
325321,
},
["Wild Hunt Tactics"] = {
325066,
343594,
},
["Horn of the Wild Hunt"] = {
325067,
325268,
325270,
},
["Face Your Foes"] = {
325068,
325437,
372126,
372127,
},
["Vorkai Sharpening Techniques"] = {
325072,
325485,
325486,
},
["Get In Formation"] = {
325073,
325443,
348392,
},
["Summon Warlord Grimaxe (DNT)"] = {
325075,
325076,
},
["Rising Champion"] = {
325077,
334704,
},
["Fighting in the Ring"] = {
325078,
},
["[DNT] Test Sound Anima Bastion Nova Heavy"] = {
325079,
},
["Flag Flight Points"] = {
325083,
325086,
328167,
328194,
328200,
328202,
328207,
328223,
328226,
328227,
328238,
328246,
328247,
328249,
328255,
328267,
328356,
328358,
328359,
328361,
328364,
328366,
328371,
328373,
328375,
328376,
328379,
328381,
328384,
328385,
328386,
328387,
328388,
328419,
328420,
328426,
328428,
328449,
328455,
328459,
328460,
328469,
328478,
344387,
344390,
},
["Ping Guardians: Go Away [DNT]"] = {
325088,
},
["Maintain Summon: Chitchat [DNT]"] = {
325089,
},
["Summon Chitchat [DNT]"] = {
325090,
},
["Purified Chi"] = {
325092,
},
["Exit Bombing Run with Xandria"] = {
325096,
},
["Illusory Door Visual"] = {
325097,
},
["[DNT] Empower Pauldrons"] = {
325098,
},
["[DNT] Empower Pauldrons Visual"] = {
325100,
},
["Flattered"] = {
325101,
},
["Flattery Access [DNT]"] = {
325103,
},
["Give Compliment"] = {
325104,
},
["Venomblade Energy Bar"] = {
325105,
},
["[DNT] Gorger Stomp"] = {
325106,
},
["Summon Throg (DNT)"] = {
325107,
},
["Summon Throg - Combat Training (DNT)"] = {
325108,
},
["[DNT] Despawn Kleia"] = {
325110,
},
["Interact (Send Event) - Witherfall Ruins [DNT]"] = {
325111,
},
["Stolen Parasol"] = {
325112,
},
["[DNT] Abandon Quest"] = {
325113,
361681,
468976,
470481,
1223584,
1224559,
1224571,
1260509,
1260510,
},
["Anima Release"] = {
325117,
339073,
339100,
},
["Unholy Transfusion"] = {
325118,
325203,
},
["Valiant Flame"] = {
325119,
327131,
342543,
},
["Kill Credit: Find Parasol [DNT]"] = {
325120,
},
["[DNT] Ping: Crucible Complete"] = {
325123,
},
["AICast: Place Parasol [DNT]"] = {
325124,
},
["Horde Introduction (DNT)"] = {
325125,
},
["Staging Parasol Scene"] = {
325126,
},
["Summon Soul Eater"] = {
325127,
325176,
347222,
},
["Flattery"] = {
325129,
},
["Searching for Toolkit"] = {
325132,
},
["AICast: Loot Crate [DNT]"] = {
325134,
},
["Mission Disabled [DNT]"] = {
325138,
},
["Kyrian Remnants"] = {
325141,
325152,
},
["Anointing Chime"] = {
325142,
},
["Talent Visual [DNT]"] = {
325144,
325146,
},
["Open Anima Container"] = {
325145,
},
["AICast: Place Toolkit [DNT]"] = {
325148,
},
["Planting Vulca's Toolkit"] = {
325149,
},
["Unraveled Parts"] = {
325151,
},
["Silk Shooter"] = {
325154,
325155,
325637,
},
["AICast: Loot Teapot [DNT]"] = {
325156,
},
["Collecting Dropped Teapot"] = {
325157,
},
["Contain Goliath"] = {
325158,
},
["Conscript Dredger"] = {
325160,
},
["AICast: Place Teapot [DNT]"] = {
325161,
},
["Planting Tubbins's Teapot"] = {
325162,
},
["[DNT] Anima Barrier - Parallel to Ground"] = {
325167,
},
["Teleport to Finale Scenario [DNT]"] = {
325168,
},
["Brood Assassin"] = {
325170,
332314,
},
["Valiant Shield"] = {
325171,
},
["Check: Skip to Start 3 Location [DNT]"] = {
325172,
},
["Check: Skip to Start 4 Location [DNT]"] = {
325173,
},
["Celestial Flames"] = {
325177,
325190,
1263353,
1263641,
1263661,
1263667,
},
["[DNT] Dummy - Nothing Happens"] = {
325178,
351618,
},
["Animate Dreadbat"] = {
325179,
325185,
325187,
},
["Summon Grimaxe - Combat Training (DNT)"] = {
325180,
325181,
},
["Bruise"] = {
325182,
},
["Bruising Strike"] = {
325183,
},
["Loose Anima"] = {
325184,
325186,
341130,
341136,
341183,
341230,
341249,
341285,
344136,
344137,
344138,
},
["Discarded Shield"] = {
325189,
325191,
328050,
328051,
328397,
},
["Summon Broker"] = {
325192,
325193,
},
["Kill Credit - Freed Soul"] = {
325195,
},
["Invoke Chi-Ji, the Red Crane"] = {
325197,
325211,
331645,
343818,
343820,
343821,
344035,
358522,
},
["Bark"] = {
325204,
},
["Screen Effect: Bright Light [DNT]"] = {
325206,
},
["Screen Effect: Dark Spot [DNT]"] = {
325207,
},
["Enveloping Breath"] = {
325209,
358560,
},
["Bonedust Brew"] = {
325216,
325217,
325218,
328296,
335937,
386274,
386275,
386276,
},
["Glyph of Destruction"] = {
325219,
325236,
325324,
325331,
325361,
},
["Chaotic Cypher"] = {
325220,
},
["Anima Injection"] = {
325223,
325224,
},
["Container Breach"] = {
325225,
327101,
327102,
},
["Anima Detonation"] = {
325226,
349999,
},
["Fan of Venomblades"] = {
325230,
},
["[DNT] Vision"] = {
325231,
358840,
},
["Doubleshot"] = {
325232,
},
["Anima Shot"] = {
325233,
},
["Tral'ruthen"] = {
325235,
},
["Breakable WAScrubbing 01 (Upper Only)"] = {
325237,
},
["Holding Gravestone"] = {
325239,
},
["Carry Crate Stack (2)"] = {
325242,
},
["Carry Crate Stack (3)"] = {
325244,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
