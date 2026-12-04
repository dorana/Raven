local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Bellamy March"] = {
1255193,
},
["Stolen Text"] = {
1255197,
},
["Stack of Stolen Text"] = {
1255219,
1255220,
},
["Housing Decor Placeholder"] = {
1255221,
},
["[DNT] Winter Veil Power Up"] = {
1255232,
1256135,
1262135,
},
["[DNT] Immune to Charging Thornmaw"] = {
1255233,
},
["Berry Impact"] = {
1255234,
},
["[DNT] On Jump Passenger Aura"] = {
1255236,
1277951,
},
["[DNT] Bee Hive"] = {
1255238,
},
["[DNT] Remove On Jump Auras"] = {
1255263,
},
["Picking Berries"] = {
1255266,
},
["Bewitched"] = {
1255268,
},
["Catch Up - Return (DNT)"] = {
1255272,
1255273,
},
["[DNT] 1 Hen"] = {
1255274,
},
["[DNT] 2 Hen"] = {
1255275,
},
["[DNT] 3 Hen"] = {
1255276,
},
["Aln-Bound Essence"] = {
1255460,
},
["Radiant Scar"] = {
1255389,
},
["River Rowberry"] = {
1255331,
},
["haunted"] = {
1255334,
},
["[DNT] - Destroy Items"] = {
1255342,
},
["[DNT]Arakkoa Chakram Weapon Aura"] = {
1255355,
},
["AI Brain - Generic - Spell Visual: Submerge w/ Delay (Hufton)"] = {
1255356,
1286856,
},
["[DNT] Trap Disarmed"] = {
1255364,
},
["Luckydos Carried"] = {
1255369,
1255670,
},
["{DNT} Teleport to Anduin"] = {
1255381,
},
["Void Tether"] = {
1255390,
1269545,
},
["12.0.5 Event - Prop Hunt - Furniture - In Scenario"] = {
1255395,
},
["Drop Luckydo"] = {
1255398,
1255400,
1255401,
1255405,
1255406,
1255407,
1255409,
},
["[DNT]On Enter Charge"] = {
1255404,
1255408,
},
["[DNT] Mecha Chicken Boost"] = {
1255412,
},
["12.0.5 Event - Prop Hunt - Furniture - NOT Walking"] = {
1255422,
},
["Summon Ballista Vehicle"] = {
1255435,
},
["[DNT]Spawn anim"] = {
1255464,
},
["Flocking Together"] = {
1255483,
1255668,
1255832,
1255833,
1255835,
1255836,
1255837,
},
["Summon Voidwalkers [DNT]"] = {
1255486,
1255487,
1255488,
},
["Snow Roller"] = {
1255498,
},
["Kill Credit and Cancel Scene [DNT]"] = {
1255502,
},
["Overwhelming Threat"] = {
1255527,
1255528,
},
["[DNT] Jewelry Equipped"] = {
1255532,
},
["[DNT] Horde - Kun Lai - Climbing Gear"] = {
1255534,
},
["Student's Unfinished Enchantment"] = {
1255542,
1255545,
},
["[DNT] Horde - Kun Lai - Collectable Items"] = {
1255536,
},
["[DNT] Horde - Kun Lai - Starter Handhold"] = {
1255537,
},
["12.0 Delves - Lightbloom - NPCs Interact - Ad on Aura: Roar & Cower (Hufton)"] = {
1255538,
},
["[DNT] Alliance - Kun Lai - Climbing Gear"] = {
1255539,
},
["[DNT] Alliance - Kun Lai - Collectable Items"] = {
1255540,
},
["[DNT] Alliance - Kun Lai - Starter Handhold"] = {
1255541,
},
["[DNT] PDE Reset"] = {
1255548,
},
["Spellcasting Scribble Journal"] = {
1255549,
1255551,
},
["Cribbed Ancient Text"] = {
1255553,
1255554,
1255589,
1255590,
},
["[DNT] Thornmaw Path Marker"] = {
1255555,
},
["Is Enforcer"] = {
1255559,
},
["Intermission 1"] = {
1255568,
1255571,
},
["Intermission 2"] = {
1255572,
1255573,
},
["Intermission 3"] = {
1255574,
1255575,
},
["Nulleaus"] = {
1255592,
1255593,
},
["Student Alchemy Experiment"] = {
1255596,
1255597,
1255598,
},
["Radiant Dawn"] = {
1255622,
1255623,
},
["Moratari's Infinite Wisdom"] = {
1255630,
},
["[DNT] Cosmetic - Diver Suit"] = {
1255631,
},
["Cosmetic - Void Teleport Away [DNT]"] = {
1255667,
},
["Thorn Step"] = {
1318772,
},
["12.0 Delves - DevouringHost - Voidwhisperer: Submerge (Hufton)"] = {
1255682,
},
["Protocol of Violence"] = {
1255685,
},
["[DNT] Voidlust - Guarantee next kill"] = {
1255686,
},
["Protocol of Sustenance"] = {
1255687,
},
["Protocol of Predation"] = {
1255688,
},
["[DNT] Massive Smash"] = {
1255689,
},
["Crystalline Upheaval"] = {
1255690,
1255693,
1255695,
},
["[DNT] Health Aura - Set to X"] = {
1255694,
},
["Catch Up - TWW - Abandon Wrapper 3 (DNT)"] = {
1255696,
},
["Empower Void Orb"] = {
1255697,
1255908,
1255909,
1257210,
1257211,
1257213,
},
["Call Slime"] = {
1255703,
1255705,
},
["Searing Radiance"] = {
1273071,
1273072,
1278092,
},
["Hold Speared Fish"] = {
1255769,
},
["Rejected"] = {
1255775,
1255776,
},
["[DNT] Arcantina Location Aura"] = {
1255778,
},
["[DNT] On Jump Rocket Chicken"] = {
1255780,
},
["[DNT] Remove On Jump Rocket Chicken"] = {
1255781,
},
["Key to the Arcantina"] = {
1255786,
1255802,
1258080,
1265364,
},
["Push Rogue Ring [DNT]"] = {
1255792,
1255913,
},
["Push Smuggler Ring [DNT]"] = {
1255794,
1255912,
},
["Push Soothsayer Ring [DNT]"] = {
1255796,
1255914,
},
["[DNT] 11.2.5 - Sound - Rostrum Mount - Panthera - Aura Test"] = {
1255799,
},
["Energized Cores"] = {
1255807,
1255812,
1255818,
},
["[DNT] Orb Pondering"] = {
1255808,
},
["[DNT] Maintain Door Barrier"] = {
1255810,
1255811,
1255815,
1324184,
},
["[DNT] Rocket Chicken Holder"] = {
1255813,
},
["[DNT] On Jump Rocket Aura"] = {
1255814,
},
["Channel Fel [DNT]"] = {
1255820,
},
["[DNT]Sun Talon Visual Channel"] = {
1255829,
},
["Carry Fel Basket [DNT]"] = {
1255834,
},
["Festering"] = {
1255844,
},
["Catch Up - TWW - Abandon Wrapper 2 (DNT)"] = {
1255847,
},
["Catch Up - TWW - Abandon Wrapper 1 (DNT)"] = {
1255848,
},
["Catch Up - TWW - Abandon Wrapper 4 (DNT)"] = {
1255849,
},
["Singularity Portal"] = {
1255852,
},
["Emberwing Burn"] = {
1255853,
1255856,
1255857,
},
["Runestone Delivery"] = {
1255859,
1303821,
},
["Cosmic Missile"] = {
1255879,
},
["Beckoned Slime"] = {
1255880,
},
["Lost (DNT)"] = {
1255882,
},
["Oblivion Shell"] = {
1255886,
},
["Void Spawn Portal Spawn in"] = {
1255890,
},
["Dissolve in Beam"] = {
1255892,
1255910,
1255915,
1258162,
},
["[DNT]Wind Beam"] = {
1255927,
},
["[DNT] Wind Orb"] = {
1255928,
},
["[DNT]Sun Beam"] = {
1255929,
},
["Focus Target"] = {
1255930,
},
["Sun Beam"] = {
1255931,
1255932,
},
["Kill Procs"] = {
1255940,
},
["[DNT] Mecha Chicken Returned"] = {
1255948,
},
["[DNT] Chicken Passenger Ping (turn-in)"] = {
1255958,
},
["[DNT] Hen Holder Cleanup"] = {
1255959,
},
["[DNT] Chains Visual"] = {
1255963,
},
["[DNT] Chicken Jump Charge"] = {
1255965,
},
["Memory of Frost"] = {
1255967,
},
["TWW Lost Teleport - Dalaran (DNT)"] = {
1255970,
},
["Prop Hunt - Furniture - Found"] = {
1255974,
},
["[DNT] Death Explosion"] = {
1255980,
},
["TWW Lost Teleport - Khaz Algar Beach (DNT)"] = {
1255981,
},
["Remove Lost (DNT)"] = {
1255982,
},
["TWW Lost Teleport - Dornogal (DNT)"] = {
1255983,
},
["Untangle the Roots"] = {
1255985,
},
["TWW Lost Teleport - Ringing Deeps (DNT)"] = {
1255999,
},
["Darkstride"] = {
1256132,
1286327,
},
["Unyielding Spirit"] = {
1256016,
},
["[DNT] Kafanated Flier - Aura Removals"] = {
1256018,
},
["[DNT] Kafanated Gryphon - Summon 01"] = {
1256019,
},
["[DNT] Kafanated Gryphon - Maintain Summons 01"] = {
1256020,
},
["TWW Lost Teleport - Hallowfall (DNT)"] = {
1256023,
},
["[DNT] Kafanated Gryphon - Summon 02"] = {
1256024,
},
["[DNT] Kafanated Gryphon - Maintain Summons 02"] = {
1256025,
},
["[DNT] Tank Visual"] = {
1256028,
},
["Lurking Visions"] = {
1256031,
},
["Breath Meter - Decrease by X"] = {
1256033,
},
["Breath Meter - Decrease by 5"] = {
1256036,
},
["Null Void"] = {
1256040,
},
["[DNT] Barrel Roll Aura"] = {
1256046,
},
["Time Distortion"] = {
1256048,
},
["Risen Slayer"] = {
1256049,
},
["Trap: Sands of Time"] = {
1256050,
},
["Void Hole"] = {
1256051,
1256131,
1256160,
1256162,
1256164,
1256165,
1256167,
},
["Take Photo"] = {
1256054,
},
["Scoped Max Falcon Stealth 90"] = {
1256056,
},
["Rending Gore"] = {
1256059,
1260754,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Interact (Hufton)"] = {
1256060,
},
["[DNT] Player Count Threshold 01"] = {
1256062,
},
["[DNT] Player Count Threshold 02"] = {
1256067,
},
["[DNT] Player Count Threshold 03"] = {
1256068,
},
["[DNT] Player Count Threshold 04"] = {
1256069,
},
["[DNT] Player Count Threshold 05"] = {
1256070,
},
["Harpoon Rope Finale"] = {
1256071,
1256098,
},
["General Trigger 1 [DNT]"] = {
1256077,
},
["Wagon Explode - Instakill [DNT]"] = {
1256080,
},
["Sign of the Shadowlands"] = {
1256081,
},
["Ping Camera Spot (DNT)"] = {
1256085,
},
["Dummy - Vehicle Alive [DNT]"] = {
1256087,
},
["Spawn Clutter Props"] = {
1256089,
},
["TWW Lost Teleport - Azj'kahet: The Reckoning (DNT)"] = {
1256090,
},
["[DNT] Score - Catch Rating"] = {
1256091,
},
["TWW Lost Teleport - Azj'kahet: Weaver's Lair (DNT)"] = {
1256092,
},
["Shadowveil Annihilation"] = {
1256107,
1256108,
1256747,
1256764,
1256766,
1256777,
1289670,
},
["[DNT] Panther Mount - Goblin - Helm - Flames"] = {
1256096,
},
["Draining Power"] = {
1256097,
},
["[DNT] Panther Mount - Goblin - Audio"] = {
1256101,
},
["[DNT] Panther Mount - Goblin - Saddle - Flames"] = {
1256102,
},
["[DNT] Panther Mount - Goblin - Saddle - Coils"] = {
1256103,
},
["[DNT] Panther Mount - Goblin - Saddle - Amp"] = {
1256104,
},
["TWW Lost Teleport - Hallowfall Scenario Start (DNT)"] = {
1256109,
},
["Delectable Treat"] = {
1256111,
},
["Diver - CANCEL/RESET Points"] = {
1256113,
1280630,
},
["[DNT] Panther Mount - Iron Horde - Audio"] = {
1256117,
},
["[DNT] Panther Mount - Iron Horde - Nape - Flames"] = {
1256120,
},
["[DNT] Panther Mount - Iron Horde - Saddle - Engine"] = {
1256122,
},
["{DNT} Teleport to Rookery Quest"] = {
1256123,
},
["Thinking about Eating"] = {
1256127,
},
["Reset Custom Data [DNT]"] = {
1256129,
},
["Icy Presence"] = {
1256134,
},
["Sit + Hold Coffee [DNT]"] = {
1256137,
},
["12.0 Delves - TwilightsBlade02 - V03 - Totem: Destroy (Hufton)"] = {
1256163,
},
["Eccentro-Magic Pulse"] = {
1256171,
1266042,
},
["Umbral Rage"] = {
1256174,
1256180,
},
["12.0.5 Event - Prop Hunt - Hider - Exit"] = {
1256175,
},
["Motionless"] = {
1256188,
1284069,
},
["End Dive"] = {
1256190,
1256191,
1256211,
1259738,
1276961,
},
["Leyline Focuser Outline"] = {
1256195,
},
["Motion"] = {
1256196,
},
["[DNT] Mark 11.2 Chapter 2 pre rep buff completion"] = {
1256199,
},
["[DNT] Mark 11.2 Chapter 4 pre rep buff completion"] = {
1256200,
},
["[DNT] Fixup - Grant K'aresh Rep"] = {
1256202,
},
["Diver - CANCEL AURAS"] = {
1256203,
},
["Prop Hunt - Get Furniture - Dining Chair"] = {
1256206,
},
["Install Leyline Focuser"] = {
1256207,
},
["[DNT] Wound Cosmetic 01"] = {
1256209,
},
["Carrying Ley Line Focuser"] = {
1256212,
},
["[dnt] 12.0 Z4 - Local 05 - Q02 - Quest complete"] = {
1256213,
},
["[DNT] WV- Cannot Damage Tree"] = {
1256215,
},
["Exit - Confirmation Prompt"] = {
1256221,
},
["Breath Meter - Increase by X"] = {
1256226,
},
["Sun's Ember"] = {
1256237,
1256244,
},
["Ick and Krick"] = {
1256246,
},
["[DNT] Port to K'aresh"] = {
1256249,
1271987,
1282167,
1282168,
},
["[DNT] Harbinger Delay"] = {
1256252,
},
["[DNT] Mark 11.2 Chapter 1 pre rep buff completion"] = {
1256253,
},
["[DNT] Mark 11.2 Chapter 3 pre rep buff completion"] = {
1256254,
},
["Saronite Carrier"] = {
1256255,
},
["Ritual Barrier"] = {
1256261,
1289227,
1289626,
},
["{DNT} Teleport to Kill A Queen"] = {
1256262,
},
["[DNT] Spawn Present Stealer"] = {
1256263,
},
["[DNT] Spawn Present Stealer Jump Loc"] = {
1256265,
},
["TWW Lost Teleport - Undermine Start (DNT)"] = {
1256266,
},
["Unholy Rupture"] = {
1256327,
},
["[DNT] Accept Quest Credit - Legion Remix - Death Knight Optional Recruit Accept Cover"] = {
1256269,
},
["[DNT] Present - Shader"] = {
1256274,
},
["TWW Lost Teleport - K'aresh Start (DNT)"] = {
1256275,
},
["Recovered Stolen Present"] = {
1256277,
1272280,
},
["[DNT] Present - Player Returning - Interact"] = {
1256284,
},
["Over-infused"] = {
1256299,
},
["[DNT] Completed Home Purchase"] = {
1256314,
},
["Nulltide"] = {
1256317,
1256318,
},
["[DNT] Dropping Berries"] = {
1256321,
},
["[DNT] Spawn Stolen Red Present"] = {
1256326,
},
["[DNT] Present - Cannot Spawn More Enemies"] = {
1256328,
},
["Drop Berry"] = {
1256329,
},
["Exit Exile's Reach (DNT)"] = {
1256330,
},
["Necromancy"] = {
1256333,
1256385,
},
["Spawn Berry"] = {
1256335,
},
["[DNT] Talking Head: Scenario C4 S1"] = {
1256337,
},
["[DNT] Init Objective"] = {
1256339,
},
["[DNT] Talking Head: Scenario C5 S1"] = {
1256346,
},
["[DNT] Test Knockback"] = {
1256348,
1256349,
},
["[DNT] Talking Head: Scenario C3 S1"] = {
1256350,
},
["Undead Eruption"] = {
1256356,
1256378,
1256382,
},
["Imploding Strike"] = {
1256355,
1280087,
},
["Devouring Essence"] = {
1256359,
},
["Jagged Rip"] = {
1256366,
},
["[DNT] Kill Credit for Flier Riding"] = {
1256373,
},
["[DNT] Kill Credit for Yak Riding"] = {
1256374,
},
["[DNT] Kill Credit for Lost Luckydos"] = {
1256375,
},
["[DNT] Overkafanated Flier - Override"] = {
1256376,
},
["Bathed In Light"] = {
1256384,
},
["Mortal Tear"] = {
1256388,
1312082,
},
["Chains Beam"] = {
1256390,
},
["Rift Sealing"] = {
1256395,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_L.wmo to storage"] = {
1256402,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_IBE01_Partition_W_S.wmo to storage"] = {
1256403,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01.m2 to storage"] = {
1256404,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Short01_NoCloth.m2 to storage"] = {
1256405,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Tall01.m2 to storage"] = {
1256406,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_CrystalBall01.m2 to storage"] = {
1256407,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_HangingBanner03.m2 to storage"] = {
1256408,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Crafting_Forge01.m2 to storage"] = {
1256409,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_DraperySet03_Small.m2 to storage"] = {
1256410,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01.m2 to storage"] = {
1256413,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_FenceCapper01.m2 to storage"] = {
1256415,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus03.m2 to storage"] = {
1256417,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf02.m2 to storage"] = {
1256419,
},
["Flesh Part"] = {
1256553,
1256560,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_Jug01.m2 to storage"] = {
1256421,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Decor_Fountain01_LightBloom.m2 to storage"] = {
1256422,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01_LightBloom.m2 to storage"] = {
1256423,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone01.m2 to storage"] = {
1256424,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporePod01.m2 to storage"] = {
1256425,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus01.m2 to storage"] = {
1256426,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_WallShelf01.m2 to storage"] = {
1256427,
},
["Add [DNT] [AUTOGEN] 12TR_Amani_Ritual_Sarcophagus02.m2 to storage"] = {
1256428,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01_Lightbloom.m2 to storage"] = {
1256429,
},
["Add [DNT] [AUTOGEN] 12RU_Rutaani_Storage_SporeContainer01.m2 to storage"] = {
1256431,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Chair_Dining_Medium01.m2 to storage"] = {
1256433,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone04.m2 to storage"] = {
1256435,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone05.m2 to storage"] = {
1256437,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone02.m2 to storage"] = {
1256439,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone03.m2 to storage"] = {
1256441,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Desk01.m2 to storage"] = {
1256443,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Shelf_Short01.m2 to storage"] = {
1256445,
},
["Add [DNT] [AUTOGEN] 12PM_Primitive_Furniture_Table01.m2 to storage"] = {
1256446,
},
["Add [DNT] [AUTOGEN] 12PH_Opulent_Bench_Exterior01.m2 to storage"] = {
1256449,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Decor_IncenseBurner01.m2 to storage"] = {
1256451,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Chair01.m2 to storage"] = {
1256453,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_FancyChair01.m2 to storage"] = {
1256455,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01.m2 to storage"] = {
1256457,
},
["Spiny Leap"] = {
1256458,
1259110,
1289606,
1289607,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Storage_Barrel01_Open.m2 to storage"] = {
1256460,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Navigation_Fence01.m2 to storage"] = {
1256462,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_Chandelier01.m2 to storage"] = {
1256464,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Furniture_Bed01.m2 to storage"] = {
1256466,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Lighting_LanternHanging04.m2 to storage"] = {
1256468,
},
["Add [DNT] [AUTOGEN] 12BE_BloodElf_Graveyard_Gravestone06.m2 to storage"] = {
1256470,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Decor_MagicalItem01.m2 to storage"] = {
1256472,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost01.m2 to storage"] = {
1256474,
},
["Add [DNT] [AUTOGEN] 11WE_WildElves_Navigation_Signpost02.m2 to storage"] = {
1256476,
},
["SL Timewalking Marker"] = {
1256509,
1256517,
},
["Shadow Communication"] = {
1256512,
1256592,
},
["Curse of Hesitation"] = {
1256526,
},
["Disrupting Whine"] = {
1256528,
},
["[dnt] artist loop - painting actively"] = {
1256542,
},
["Flesh Giant Part"] = {
1256545,
1256585,
},
["Lightblessed Bolt"] = {
1256546,
},
["Towering"] = {
1256567,
1256568,
1256569,
1256570,
1256571,
1256578,
1256582,
1256583,
},
["Slurp Brew"] = {
1256575,
},
["Forbidden Sacrifice"] = {
1256576,
},
["[DNT] Boss Weapon"] = {
1256627,
},
["Menacing Rush"] = {
1256630,
},
["Kill Credit: Defenses Placed (DNT)"] = {
1256632,
},
["Contender Tuktuk"] = {
1256637,
},
["Contender Ziny"] = {
1256639,
},
["Vampiric Puncture"] = {
1256640,
1297863,
},
["Contender Brakko"] = {
1256642,
},
["[DNT] Beckon Chicken-holding player"] = {
1256679,
},
["[DNT] Chicken Turn-In Ping"] = {
1256680,
},
["Alnstorm"] = {
1256684,
},
["Consumer of Champions"] = {
1256685,
},
["Find Lumber"] = {
1256697,
},
["[DNT] Timerunner's Might"] = {
1256699,
},
["12.0.5 Event - Prop Hunt - Location Bunny - Put a controller here!"] = {
1256700,
},
["[DNT] Legion Remix Dungeon Start"] = {
1256701,
},
["[DNT] Cancel Delivery Aura"] = {
1256715,
},
["[DNT] Void Assaults - System - Major Attack Eligible"] = {
1256718,
1292148,
1298074,
},
["[DNT]Paladins Full Energy (165 sec)"] = {
1256722,
},
["Launch Thrall"] = {
1256723,
1256725,
1256726,
1256735,
},
["Ready to Work!"] = {
1256736,
},
["Resonant Agony"] = {
1256737,
},
["Event Time - Calculate in Script"] = {
1256738,
1256767,
},
["Reset Custom Hunt [DNT]"] = {
1256742,
},
["Murderous Lunge"] = {
1256749,
1256757,
},
["12.0.5 Event - Prop Hunt - Controller Bunny - Area - Waiting Room"] = {
1256752,
},
["[DNT] Epilogue Conversation"] = {
1256768,
},
["Empower Anguish"] = {
1256771,
1256776,
1270993,
1270995,
},
["[DNT] Tree A - Present Marker"] = {
1256789,
},
["[DNT] Present - Returned - Reward"] = {
1256794,
},
["Aln'sharan's Blessing"] = {
1256798,
},
["[DNT] Present - Present Stealer - Visual"] = {
1256803,
},
["[DNT] Carry Lightwood"] = {
1256812,
},
["[DNT] Summon Dragonhawk Vehicle"] = {
1256815,
},
["Teleport - String ID [DNT]"] = {
1256840,
},
["[DNT] Berserker Control Metal"] = {
1256847,
1279132,
},
["[DNT] Domanaar Shackles"] = {
1256848,
},
["Taxi Node: Sunkiller Sanctum"] = {
1256854,
},
["Douse Self"] = {
1256857,
},
["Swift"] = {
1256859,
1269651,
},
["Dispelling Focus"] = {
1256860,
1269649,
},
["Dispelling Leap"] = {
1256861,
1256885,
1269650,
},
["Anti-Magic Arrow"] = {
1256862,
1257283,
1269652,
},
["Clockwork Sentinel"] = {
1256863,
1269654,
},
["Near Found Furniture"] = {
1256866,
},
["[DNT] Event End"] = {
1256877,
},
["[DNT] Spec Changed"] = {
1256879,
},
["Agonizing Exhaustion"] = {
1257015,
1257016,
1261028,
1261030,
},
["Dispelling Blaze"] = {
1256882,
},
["Template - Trinket - Passive Cover"] = {
1256889,
},
["Discordant Mist"] = {
1256890,
},
["Seal Crate"] = {
1256898,
},
["[DNT] Void Portal Visuals"] = {
1256902,
},
["[DNT] Void Fissure - Periodic Summon Aura"] = {
1256920,
},
["Corespark Overload"] = {
1256921,
1257053,
1276209,
},
["[DNT] Void Fissure - Summon Creature"] = {
1256923,
},
["Shipment"] = {
1256924,
1256925,
},
["Bristle Burst"] = {
1256933,
},
["Flanked"] = {
1256938,
},
["Player Leap [DNT]"] = {
1256954,
},
["Arcane Leap [DNT]"] = {
1256960,
},
["Make Delivery!"] = {
1256975,
1257007,
1257051,
1257060,
1257062,
},
["[DNT] Void Fissure - Cancel Summoning Aura"] = {
1256994,
},
["Deliver Crate!"] = {
1256997,
},
["[DNT] Disable AI Brain"] = {
1256998,
},
["[DNT] Enable AI Brain"] = {
1256999,
},
["Shadow Leap [DNT]"] = {
1257000,
},
["[DNT] Yak Destination Spell Visuals"] = {
1257003,
},
["Wounded Artist"] = {
1257004,
1257096,
},
["[DNT] Riding Yak - Destination Reached"] = {
1257005,
},
["Active Spores"] = {
1257006,
},
["[DNT] Bubble Attack Target Finder (DELETE ME)"] = {
1257008,
},
["Prop Hunt - Get Furniture - Blood Elf Chair"] = {
1257009,
},
["Prop Hunt - Get Furniture - Armillary Chair"] = {
1257012,
},
["Corrupting Lightwood"] = {
1257054,
},
["Corespark Conduit"] = {
1257063,
1265319,
},
["Shine of the Righteous"] = {
1257066,
},
["Venom Weapons [DNT]"] = {
1257076,
},
["Corespark Surge"] = {
1257078,
1262499,
1265332,
},
["Consuming Miasma"] = {
1257085,
1258202,
1272102,
},
["[DNT]Throw Meat"] = {
1257089,
},
["Lingering Miasma"] = {
1257093,
1276611,
},
["Confirmed Kill"] = {
1257095,
},
["Empty Tray [DNT]"] = {
1257098,
},
["Circuit Sense"] = {
1257100,
},
["Skirmishing"] = {
1257107,
},
["Anguish [DNT]"] = {
1257111,
},
["[DNT] Mechagon Jump Pad [normal]"] = {
1257131,
},
["[DNT] Mechagon Jump Pad"] = {
1257132,
},
["[DNT] Jump Pad Fire Visual"] = {
1257133,
},
["[DNT] Jump Pad Object Summon"] = {
1257134,
},
["[DNT] Jump Pad Trigger Aura [normal]"] = {
1257135,
},
["[DNT] Spawn Aura"] = {
1257136,
1316732,
1322501,
},
["Vile Potatoad"] = {
1257161,
1257163,
},
["[DNT] Update Luck Stacks"] = {
1257165,
},
["Add A Farewell to Arms Decor Rewards to storage"] = {
1257166,
},
["Sunken Relic"] = {
1257171,
1257184,
1257185,
},
["[DNT] Summon Drust Native Female"] = {
1257173,
},
["[DNT] Summon Drust Realm Monster"] = {
1321036,
},
["[DNT] Wave Listener Aura"] = {
1257176,
},
["Cancel Stay a While and Listen"] = {
1257182,
},
["[DNT] Summon Maw Shade"] = {
1257194,
1318257,
1318259,
1318282,
1321032,
},
["[DNT] Summon Wicker Man"] = {
1257198,
1318236,
1318240,
1318284,
1321034,
},
["[DNT] Step 04 Wave Aura"] = {
1257199,
},
["Collect Creature"] = {
1257214,
1257269,
1257270,
1282606,
1282607,
},
["Big Magnet"] = {
1257217,
},
["Door Bust"] = {
1257218,
1257219,
},
["[DNT] Ride Magnet"] = {
1257281,
},
["[DNT] Health - UIWidget - 0"] = {
1257297,
},
["Eye's Oblivion"] = {
1257341,
1262571,
},
["[DNT] Lost a Luckydo"] = {
1257300,
},
["[DNT] Summon Tome"] = {
1257340,
1257353,
1257649,
1258015,
1267133,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Advance Next Step"] = {
1257342,
},
["Darkfuse Grenades"] = {
1257344,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Restart Scenario"] = {
1257347,
},
["[DNT]Tazavesh Entrance Teleport"] = {
1257351,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - End Scenario"] = {
1257352,
},
["Umbral Atrium"] = {
1257357,
},
["Channel: Cosmic Void Beam to Target Chest [DNT]"] = {
1257358,
},
["[dnt] Ensnared Elves Reverse Cast - Channeled"] = {
1257360,
},
["12.0.7 Event - Prop Hunt - Label Bunny - Seeking"] = {
1257362,
},
["[DNT] Create Void Fissures - Cosmetic (JTL)"] = {
1257498,
},
["[DNT] Victory Emote"] = {
1257499,
},
["Essence Leech"] = {
1257500,
},
["[DNT] Storm Emote"] = {
1257501,
},
["12.0.5 Event - Prop Hunt - Console Bunny - CHEAT - Toggle Furniture Stacking"] = {
1257503,
},
["Kill Credit - Pull Boss (DNT)"] = {
1257507,
},
["Combat Name Override [DNT]"] = {
1257508,
1270689,
},
["Corespark Detonation"] = {
1257512,
1257521,
1257523,
1257524,
1257525,
1265873,
1265894,
1265895,
},
["[DNT] Debug - Deactivate Dest Conduit (x1)"] = {
1257515,
},
["[dnt] Boss Pull Ping (2) - 50m (DAS)"] = {
1257519,
},
["[dnt] Boss Die or Reset Ping - 50m (DAS)"] = {
1257522,
},
["Forest's Bloom"] = {
1257531,
},
["[dnt] Boss Pull Ping Player Trigger (1) (DAS)"] = {
1257532,
},
["[DNT] Petalwing Taxi Interact Cosmetics"] = {
1257534,
},
["Access Denied"] = {
1257536,
},
["Illidari Gateway"] = {
1257547,
},
["Trap: Smoke & Mirrors"] = {
1257549,
},
["Kill Credit: Portal Summoned (DNT)"] = {
1257550,
},
["Talk to Li Li"] = {
1257558,
1259855,
1285459,
1285944,
1286039,
},
["Void Suppressed"] = {
1257562,
1284950,
},
["Divine Guile"] = {
1257567,
1257595,
1257601,
1257687,
1268596,
1278137,
1278138,
},
["[DNT] Clone With  Name"] = {
1257571,
},
["In Flight"] = {
1257584,
},
["Artisan Abundance Mining"] = {
1257589,
},
["Flag Midnight Promotional"] = {
1257590,
},
["[DNT] Summon Summoner"] = {
1257591,
},
["12.0.5 Event - Prop Hunt - Player Vehicle - Finder (Seeker) - Choice"] = {
1257656,
},
["[DNT] Door VFX, Small"] = {
1257662,
},
["Cosmetic - Beam [DNT]"] = {
1257672,
},
["[DNT] Snowroller Buff"] = {
1257683,
},
["Cheerbringer"] = {
1257685,
},
["Lost in the Rift"] = {
1257694,
1257695,
1257696,
1258078,
},
["Echoes Rekindled - Complete"] = {
1257702,
},
["Alluring Bubble"] = {
1257717,
1258038,
1258060,
1259626,
1260012,
1276710,
1284015,
1294159,
},
["Brutal Swing"] = {
1257723,
},
["TEST - ABUNDANCE"] = {
1257726,
},
["Tentickle Monster"] = {
1257730,
},
["12.0.7 Event - Prop Hunt - Player Vehicle - Finder - OnEnter"] = {
1257732,
},
["[DNT] Talking Head: Major 01 - Intro"] = {
1257741,
},
["Exodar Replica"] = {
1288866,
},
["Observing 1st Cure"] = {
1257744,
},
["Corespark Nova"] = {
1257748,
1257751,
1257754,
},
["[DNT] Non-Player Furniture - Walking"] = {
1257749,
},
["[DNT] Non-Player Furniture - NOT Walking"] = {
1257750,
},
["Artisan Herbalism"] = {
1257756,
},
["Artisan Tailoring"] = {
1257760,
},
["Artisan Alchemy"] = {
1257761,
},
["Artisan Blacksmithing"] = {
1257762,
},
["Artisan Engineering"] = {
1257763,
},
["[DNT] First Time Home Entry"] = {
1257764,
},
["Ingredient Game - Cover"] = {
1257765,
},
["[DNT] First Time Home Entry Credit"] = {
1257766,
},
["Artisan Leatherworking"] = {
1257767,
},
["Artisan Inscription"] = {
1257768,
},
["Artisan Jewelcrafting"] = {
1257769,
},
["[DNT]Bubble trigger"] = {
1257773,
},
["Dragonflight Catch Up Teleport (DNT)"] = {
1257778,
},
["Shredding Talons"] = {
1257780,
1257781,
1257782,
1265819,
1270822,
},
["Fleshy Monstrosity"] = {
1257783,
1257784,
},
["[DNT] First Time Neighborhood Entry Credit"] = {
1257785,
},
["[DNT]Suck the Murloc"] = {
1257793,
},
["[DNT]Fly to bubble"] = {
1257795,
1261307,
},
["Silvermoon Parade"] = {
1257796,
},
["Trap: Void Sphere"] = {
1257798,
},
["Isolation Hex"] = {
1257813,
},
["Heavy Bolt"] = {
1257815,
},
["Brazier Dance, Big [DNT]"] = {
1257837,
},
["Ancestral Trample"] = {
1257839,
1257847,
1257853,
1257879,
},
["Torch of Remembrance"] = {
1257846,
},
["Necrotic Slam"] = {
1257856,
},
["Whistle"] = {
1257858,
},
["Cursed Effigy"] = {
1257861,
},
["Hostile Shader [DNT]"] = {
1257865,
},
["[DNT] Choose Trap"] = {
1257866,
},
["Observing 2nd Cure"] = {
1257867,
},
["Observing 3rd Cure"] = {
1257868,
},
["Placing Urn"] = {
1257872,
},
["12.0 Devourer - LLS - Q03 - Credit: Urn Placement [DNT]"] = {
1257876,
},
["Ancient Seeds"] = {
1257906,
1276152,
},
["Shattered Mask"] = {
1257882,
},
["[DNT]Self Vehicle Check"] = {
1257883,
},
["Ancestral Crush"] = {
1257895,
},
["Spawn Grief"] = {
1257902,
},
["Drink Cover (DNT)"] = {
1257907,
},
["Flesh Burst"] = {
1257908,
1257912,
},
["[DNT]How many Murloc inside"] = {
1257909,
},
["[DNT] Profession Check"] = {
1257910,
},
["[DNT]1 Murloc in bubble"] = {
1257911,
},
["[DNT]2 Murloc in bubble"] = {
1257918,
},
["Bloodborne Pathogen"] = {
1257927,
},
["[DNT] Gold Enemy Stun"] = {
1257934,
},
["[DNT] 12.0 Z2 - Local 08 - Q05 - Bindings Released KC"] = {
1257935,
},
["Feast!"] = {
1257937,
1264415,
},
["[DNT] Gold Enemy Flying"] = {
1257938,
},
["[DNT]10 Murloc in bubble"] = {
1257939,
},
["Void Torment"] = {
1257940,
},
["Clear Bloodborn Infection"] = {
1257941,
},
["Touch of the Archmage"] = {
1257942,
1257947,
1257950,
},
["Chuck Coal"] = {
1257945,
1257946,
1282650,
1282651,
},
["Fel Golem"] = {
1257949,
},
["Smudge"] = {
1257982,
1257983,
},
["Nascent Energy"] = {
1257984,
},
["Dreadflail"] = {
1257986,
},
["Control"] = {
1257999,
},
["Summon Vilebranch Eagle"] = {
1258005,
},
["Rein In"] = {
1258006,
1258007,
1258008,
},
["Pull Up"] = {
1258010,
},
["[DNT] Runic Binding Visual"] = {
1258012,
},
["{DNT} Teleport to Foundation Hall"] = {
1258013,
},
["Reciting Words"] = {
1258014,
1258051,
},
["Loa's Blessing"] = {
1258017,
},
["[DNT] Accept"] = {
1258022,
},
["Kafa Krazed"] = {
1258023,
},
["Incense Smoke Cloud [DNT]"] = {
1258024,
},
["[DNT]3 Murloc in bubble"] = {
1258025,
},
["[DNT]4 Murloc in bubble"] = {
1258026,
},
["[DNT]5 Murloc in bubble"] = {
1258027,
},
["[DNT]6 Murloc in bubble"] = {
1258028,
},
["[DNT]7 Murloc in bubble"] = {
1258031,
},
["[DNT]8 Murloc in bubble"] = {
1258034,
},
["[DNT]9 Murloc in bubble"] = {
1258035,
},
["[DNT] Boss 4 RP - Breath Channel"] = {
1258040,
},
["Swarm Assault"] = {
1258042,
1258052,
},
["[DNT] Boss 4 RP - Missile Area Units"] = {
1258048,
1258056,
},
["Carrying a Fish [DNT]"] = {
1258049,
},
["[DNT] Boss 4 RP - Stomp w/FX"] = {
1258061,
},
["War Within Catch Up Teleport Cover (DNT)"] = {
1258062,
},
["In The Rift"] = {
1258064,
},
["[DNT] Kafanated Wyvern - Summon 01"] = {
1258066,
},
["[DNT] Kafanated Wyvern - Maintain Summons 01"] = {
1258067,
},
["[DNT] Kafanated Wyvern - Summon 02"] = {
1258069,
},
["[DNT] Kafanated Wyvern - Maintain Summons 02"] = {
1258070,
},
["Anointing"] = {
1258071,
1283268,
1283272,
},
["Arator Teleport (DNT)"] = {
1258073,
},
["Void Zeal"] = {
1258074,
},
["[DNT] Wyvern Anim Replacements"] = {
1258075,
},
["Set Need Value"] = {
1258076,
},
["[DNT] Too Kafa Krazed"] = {
1258083,
},
["[dnt] Runic Locks Bind Idago Right Hand"] = {
1258100,
},
["[DNT] Delay While Moving - 2 sec"] = {
1258101,
},
["[DNT] Delay While Moving - 3 sec"] = {
1258102,
},
["[DNT] Delay While Moving - 1.5 sec"] = {
1258103,
},
["[DNT] Delay While Moving - 2.5 sec"] = {
1258104,
},
["[DNT] Create  Square- Area Area-Trigger"] = {
1258105,
},
["[dnt] Runic Locks Bind Idago Left Hand"] = {
1258107,
},
["Dundun's Chosen"] = {
1258112,
},
["[dnt] Generic - ArtDualLoop - Neck Down - Looping (DAS)"] = {
1258115,
},
["[DNT]Knockback"] = {
1258116,
},
["[DNT]Tornado cosmic visual"] = {
1258117,
},
["Every Them for Themselves"] = {
1258120,
},
["Housing Teleport (DNT)"] = {
1258123,
1258196,
},
["Chosen Trap: Void"] = {
1258124,
},
["[DNT] WTF JUST END ALREADY"] = {
1258125,
},
["Chosen Trap: Smoke"] = {
1258126,
},
["Chosen Trap: Sand"] = {
1258127,
},
["[DNT][No Visual]All Tornado despawn time"] = {
1258130,
},
["[DNT] Run Script to Pick Trap Delivery"] = {
1258132,
},
["[DNT] Send Event - Q0405 Complete"] = {
1258141,
},
["[DNT] Scale for Arator"] = {
1258143,
},
["Saw Content Tutorial (DNT)"] = {
1258144,
},
["Three Star Review"] = {
1258145,
},
["One Star Review"] = {
1258146,
},
["Dread Portal"] = {
1258147,
1258157,
1258167,
},
["Wind Chakram"] = {
1258152,
},
["Smack!"] = {
1258149,
},
["Inscribe Ritual Circle"] = {
1258151,
1258156,
},
["[DNT] Boss 1 RP Stalker Cosmetics"] = {
1258155,
},
["[DNT] Boss 1 RP Caster Cosmetics"] = {
1258165,
},
["Leap Slam"] = {
1258168,
1258173,
},
["Spawn Regret"] = {
1258175,
},
["Decline Offer (DNT)"] = {
1258182,
},
["[DNT] Boss 1 Heavy Cosmetics"] = {
1258183,
},
["Cosmetic - Generic - AttackSpecial"] = {
1258184,
},
["[DNT]Summon LT"] = {
1258185,
1258186,
},
["Spawn Loss"] = {
1258194,
},
["Dummy Spell (DNT)"] = {
1258195,
},
["[DNT]Pop!"] = {
1258198,
},
["[DNT] - Add soup item after delay"] = {
1258203,
1258204,
},
["12.0.5 Event - Prop Hunt - Funiture - Anchor"] = {
1258208,
},
["[DNT]Boss RP Aura"] = {
1258221,
},
["Vilebranch Hex Stick"] = {
1258230,
1258246,
},
["Not Again"] = {
1258240,
},
["Kill Credit - Remember the Sunwell (NJS)"] = {
1258261,
},
["[DNT] Clean Up Summons"] = {
1258266,
},
["[DNT] Riding Yak - Task Complete"] = {
1258269,
},
["Litany of Lightblind Wrath"] = {
1263721,
},
["[DNT] Overkafanated Commands"] = {
1258276,
},
["Time to glide!"] = {
1258280,
},
["Pull up! Pull up!"] = {
1258281,
},
["Do a Barrel Roll!"] = {
1258282,
},
["Gathering Herbs"] = {
1258284,
1258286,
},
["On Endeavor [DNT]"] = {
1258287,
1291589,
1310347,
},
["[DNT] Clear Trap"] = {
1258321,
},
["[DNT] Boss Emote Clear"] = {
1258322,
},
["[DNT] Send Event - Q0203 Accepted"] = {
1258335,
},
["Cluttermonger"] = {
1258337,
},
["[DNT] Send Event - Q0203 Complete"] = {
1258341,
},
["Escaping Durnholde"] = {
1258342,
1260571,
},
["[DNT] Self Ping"] = {
1258348,
},
["Remove Props"] = {
1258349,
},
["Sharpen Blade [DNT]"] = {
1258350,
},
["[DNT] Bonus Event Aura - Giant Node"] = {
1258351,
1258352,
},
["Remove Finders"] = {
1258353,
},
["[DNT] Puppet Beams"] = {
1258354,
},
["[DNT] Overkafanated Spline 01 - Alliance"] = {
1258355,
},
["[DNT] Overkafanated Spline 02 - Alliance"] = {
1258356,
},
["Sharpening Blade"] = {
1258357,
1258405,
},
["Summon Song Bird Decoy"] = {
1258358,
},
["Launch Loa"] = {
1258361,
1258363,
1258364,
1258368,
1261186,
1261188,
1261192,
},
["Trap: Song Bird"] = {
1258362,
},
["[DNT] Tamed - Spline 01"] = {
1258370,
},
["[DNT] Tamed - Spline 02"] = {
1258371,
},
["[DNT] Lil' Exodar Aura Expired"] = {
1258382,
},
["Return to Keep"] = {
1258383,
},
["Overwhelming Infection"] = {
1258385,
},
["Frenzied Frog"] = {
1258386,
1258389,
},
["Mastery: Master of Arms"] = {
1258398,
},
["Return Books"] = {
1258408,
1258415,
},
["Radiant Flare Ping"] = {
1258422,
},
["Sunderstrike"] = {
1258435,
},
["Reaping Blow"] = {
1258438,
},
["Frostbane Slash"] = {
1258439,
1282170,
},
["Deathless Bond"] = {
1258454,
1258455,
1258456,
1258457,
1277258,
},
["Rotting Strikes"] = {
1258459,
1262930,
},
["Shambling Sprint"] = {
1258473,
},
["Teleport to Founder's Point"] = {
1258476,
},
["Teleport to Razorwind Shores"] = {
1258484,
},
["[dnt] Channel: Shadowlava Beam to Target"] = {
1258491,
},
["Hold Barrel [DNT]"] = {
1258492,
1258497,
},
["Next Whistle"] = {
1258493,
1258566,
},
["[DNT]Blind Ping"] = {
1258515,
},
["[DNT]Blind Trigger"] = {
1258516,
},
["[dnt] Lost Revantusk Reverse Cast - Channeled"] = {
1258517,
},
["[DNT] Bloody Explosion"] = {
1258524,
1318456,
},
["Cancel First Aid"] = {
1258532,
},
["Enter Voidspire Raid Story Mode"] = {
1258536,
},
["Summon Wyrms"] = {
1258537,
},
["Summon Wyrm"] = {
1258538,
},
["[DNT] Channel: Infuse Area With Shadow"] = {
1258542,
},
["Precious Jewelry"] = {
1258544,
},
["[dnt] Channel: Shadow Beam to Target"] = {
1258553,
},
["Do Not use Test"] = {
1258557,
},
["[DNT] Zoom Camera"] = {
1258568,
},
["[DNT] Vehicle Ping Test"] = {
1258584,
},
["Brewing Storm"] = {
1258587,
1258589,
1258591,
1258592,
1258767,
1258892,
},
["Restraint Field"] = {
1258595,
},
["[dnt] Cosmetic - Generic - Attack1H - Inanimate Object - Current Target"] = {
1258600,
},
["Slaughter!"] = {
1258601,
},
["[dnt] Channel Aura on Self: Hold Elaborate Shadow"] = {
1258607,
},
["Forceful Knockback"] = {
1258613,
1292135,
1320887,
},
["[PH] Attacker Aura - Heating Up - Tree A"] = {
1258615,
},
["Extra Grumpy!"] = {
1258618,
1282633,
},
["Shredding Tendrils"] = {
1258639,
1258649,
1258663,
1258789,
},
["Swirling Whirlpools"] = {
1258668,
1258669,
1258671,
1258673,
1258676,
},
["[DNT] Dundun Explodes Enemy"] = {
1258680,
},
["[DNT] Summon Callum"] = {
1258741,
},
["[DNT] Summon Imperia"] = {
1258742,
},
["[DNT] Ping Callum"] = {
1258743,
},
["[DNT] Cancel Summons Aura"] = {
1258745,
},
["Burst Leeches"] = {
1258750,
},
["[DNT] Channel: Draw Shadow Missiles from Target"] = {
1258765,
},
["Pumpkin Launcher"] = {
1258778,
1258782,
},
["[DNT] Maintain Anais Summon"] = {
1258790,
},
["[DNT] Summon Anais"] = {
1258792,
},
["Smell Wall"] = {
1258794,
},
["Three-Headed Slam"] = {
1258797,
1258799,
1264248,
1264249,
1300706,
1300707,
},
["Learn Combat Ability"] = {
1258800,
1258801,
},
["Ritual Firebrand"] = {
1258813,
1262421,
},
["[DNT] Reevaluate Treasure Hunt Criteria"] = {
1258807,
},
["Hulking Crush"] = {
1258808,
1258809,
},
["Twin Emperor Penguins"] = {
1258810,
1258811,
},
["Void Inscription"] = {
1258818,
},
["[DNT] Kill Blingtron Summons"] = {
1258825,
},
["[DNT] Remove Control Metal"] = {
1258828,
1258835,
1258842,
},
["Ruthless Blades"] = {
1258831,
1258833,
},
["[dnt] Death Ping - 30m (DAS)"] = {
1258841,
},
["[DNT] Flag Intro"] = {
1258848,
},
["[DNT][No visual]Tidepiercer's Rush"] = {
1258857,
},
["Acceptance"] = {
1258861,
},
["Protecting Light"] = {
1258877,
1258878,
},
["[DNT] Hold Head"] = {
1258879,
},
["Necrotic Snare"] = {
1258884,
},
["Teldrassil's Tenacity"] = {
1258885,
},
["Nordrassil's Sagacity"] = {
1258886,
},
["Amirdrassil's Swiftness"] = {
1258887,
},
["Shaladrassil's Strength"] = {
1258890,
},
["[DNT] Conversation event"] = {
1258898,
1283914,
1283915,
1283916,
1283917,
},
["Tectonic Collapse"] = {
1258899,
},
["Repaired"] = {
1258900,
},
["Death Fury"] = {
1258903,
},
["Drawing on Death"] = {
1258904,
},
["[DNT] Make Taplist Cast Summon"] = {
1258910,
},
["[DNT] Summon Zapgut Gland @ Eel Dest"] = {
1258933,
},
["[DNT] Ping Taplist"] = {
1258934,
1284055,
1289159,
1316939,
},
["Focused Aggression"] = {
1258967,
1258972,
1272261,
1290575,
1290576,
},
["Cosmetic - ChannelCastOmni Breakable (10.x)"] = {
1258991,
},
["[dnt] Send Missiles at Target - Void Cosmic - WIP - Channeled"] = {
1258993,
},
["Plungegrip"] = {
1258995,
1258996,
1258997,
1258998,
1259071,
},
["[DNT] Give Totem"] = {
1259000,
1259237,
},
["Raptor Swipe"] = {
1259003,
1259017,
1259019,
1262293,
1262343,
},
["[DNT] Test Spires of Ascension"] = {
1259022,
},
["Rift Summon"] = {
1259023,
},
["[DNT] Step"] = {
1259024,
1259084,
1259097,
1265499,
1315750,
1315751,
1315752,
1315753,
1315754,
},
["Trap: Song Bird Death"] = {
1259031,
},
["[DNT] Auto Attack Anim"] = {
1259032,
},
["Inferno Arc"] = {
1259047,
},
["Favored by Kulzi"] = {
1259061,
},
["[DNT] Cast Necromancy Omni"] = {
1259063,
},
["Release Captive"] = {
1259069,
1264901,
},
["[DNT] Change PDEC"] = {
1259070,
1259423,
1259462,
1286081,
1286083,
},
["[DNT] Test Plaguefall"] = {
1259072,
},
["[DNT] Test Necrotic Wake"] = {
1259074,
},
["[DNT] Test Halls of Atonement"] = {
1259075,
},
["[DNT] Test De Other Side"] = {
1259076,
},
["[DNT] Test Sanguine Depths"] = {
1259077,
},
["[DNT] Make Vulnerable"] = {
1259078,
},
["[DNT] Face Player"] = {
1259079,
},
["[DNT] Activate Object"] = {
1259082,
},
["Zed Zap!"] = {
1259087,
1259088,
},
["Rite of Agony"] = {
1259102,
},
["Wraps of Cosmic Madness"] = {
1263475,
},
["[DNT] Replace Auto Attack"] = {
1259108,
},
["[DNT]Player Update Interaction"] = {
1259114,
},
["Void Warding"] = {
1259118,
},
["[DNT] Alnsight Cosmetic Alpha"] = {
1259121,
},
["Bonesplinter Swing"] = {
1259122,
},
["Start Tailoring Missile [DNT]"] = {
1259123,
},
["Present Delivery!"] = {
1259131,
},
["Pulling Out Of Door"] = {
1259140,
},
["The Last Core"] = {
1259144,
},
["[DNT] Bunny Stacking Aura"] = {
1259150,
1260625,
1282582,
},
["Unstick Ogre (DNT)"] = {
1259151,
},
["Plans (DNT)"] = {
1259152,
},
["Challenge Broker's Gambit"] = {
1259156,
},
["Wrapping A Cheerful Gift"] = {
1259157,
},
["[DNT] Challenge Cancel"] = {
1259159,
},
["[DNT] Control Metal Foozle"] = {
1259177,
1264203,
},
["[DNT] Puppeteered"] = {
1259178,
1260020,
1260054,
1264015,
1264284,
1265083,
},
["[DNT] Q02 A+B Complete"] = {
1259179,
},
["Ogre \"Headbutt\""] = {
1259180,
},
["Haranir - Allied Race - No Mount"] = {
1259181,
},
["Destroy Envelope (DNT)"] = {
1259191,
},
["Draconic Nesting Bed"] = {
1259195,
},
["Portal Effect: Silvermoon City"] = {
1259201,
},
["[DNT] Fatal Strike - Knockback"] = {
1259203,
},
["Phase Transition P4 Fail State"] = {
1259204,
},
["Zedling Surge"] = {
1259206,
},
["Phase Wading"] = {
1259207,
},
["Highlight Whirling Surge (DNT)"] = {
1259208,
},
["Fel Revival"] = {
1259209,
},
["Summon Holy Orbs"] = {
1259211,
},
["Highlight Surge Forward (DNT)"] = {
1259214,
},
["Highlight Skyward Ascent (DNT)"] = {
1259215,
},
["[DNT] Fatal Strike - Jump Charge"] = {
1259217,
},
["[DNT] Fatal Strike - Jump Charge 02"] = {
1259219,
},
["Retrieving Gnarldin Heads"] = {
1259222,
},
["Glacial Guard"] = {
1259223,
},
["Generic - No Healing Passive"] = {
1259224,
},
["Focused Guard"] = {
1259226,
1259254,
1259256,
1259279,
1259288,
},
["Seized Power"] = {
1259230,
},
["Valdrakken Market Tent"] = {
1259233,
},
["Draconic Circular Rug"] = {
1259247,
},
["Access Phase B"] = {
1259248,
},
["In Phase B"] = {
1259249,
},
["[dnt] Boss Pull Ping AoE Ping (DAS)"] = {
1259250,
},
["In Phase C"] = {
1259258,
},
["Access Phase C"] = {
1259259,
},
["Void-Festered Wounds"] = {
1259260,
1259402,
},
["In Phase D"] = {
1259261,
},
["Access Phase D"] = {
1259262,
},
["Unguarded Opening"] = {
1259278,
},
["Portal to the Isle of Thunder [DNT]"] = {
1259281,
},
["[DNT] Grant Item"] = {
1259282,
1299787,
},
["Worldsoul Terror"] = {
1259283,
},
["Wind Cast [DNT]"] = {
1259285,
},
["Slow Recovery"] = {
1259287,
},
["[DNT]Vehicle Tracking Aura"] = {
1259295,
1259296,
},
["Midnight Orbs"] = {
1259298,
},
["Riftwalker's Temptation"] = {
1259317,
},
["Celestial Zone"] = {
1259329,
},
["[DNT] Ready State Anim"] = {
1259346,
},
["[DNT] Ping Zul'jarra Encounter Complete RP"] = {
1259350,
},
["[DNT] Summon Podlings"] = {
1259358,
},
["Large Mossrock"] = {
1259363,
1259366,
1266200,
},
["Valdrakken Gilded Throne"] = {
1259369,
},
["[DNT] Transform: Knight Anais"] = {
1259383,
},
["Valdrakken Fence"] = {
1259384,
},
["Valdrakken Fencepost"] = {
1259386,
},
["Thaldraszus Telescope"] = {
1259404,
},
["Crystal Fragments"] = {
1259409,
},
["Adding Slice"] = {
1259415,
},
["Coiling Suffocation"] = {
1259418,
1259419,
1259425,
1259426,
},
["[DNT] TESTER SPELL"] = {
1259420,
},
["Literature of the Blue Dragonflight"] = {
1259422,
},
["Frosty Visage"] = {
1259424,
},
["Pile of Stolen Goods"] = {
1259427,
},
["Literature of the Red Dragonflight"] = {
1259429,
},
["Literature of the Green Dragonflight"] = {
1259433,
},
["[DNT] Create Icy Patch"] = {
1259437,
},
["Valdrakken Banded Barrel"] = {
1259441,
},
["Slicing"] = {
1259446,
},
["Skip Tea"] = {
1259447,
},
["[DNT] Sense Callum"] = {
1259450,
},
["Valdrakken Storage Crate"] = {
1259451,
},
["Victim Low Health"] = {
1259453,
},
["Ice Rink"] = {
1259456,
},
["Find an Opening"] = {
1259457,
},
["Furniture"] = {
1259458,
},
["Long Valdrakken Storage Crate"] = {
1259461,
},
["[DNT] Imperia Teleport Away"] = {
1259463,
},
["[DNT] Transform: Void Teleport"] = {
1259464,
},
["Heightened Rush"] = {
1259465,
},
["Disarmed Trap"] = {
1259467,
},
["[DNT] Mail Countdown"] = {
1259470,
},
["Skyshard Entreaty"] = {
1259475,
1259476,
},
["Fast Action"] = {
1259480,
},
["Dragon-Bone Dice"] = {
1259481,
},
["Zero In"] = {
1259485,
1259486,
},
["Icy Patch"] = {
1259488,
},
["[PH] Summon Attacker Red (Ice)"] = {
1259490,
},
["Flickering Steel"] = {
1259492,
1259493,
},
["Expert Duelist"] = {
1259498,
},
["Crescendo of Violence"] = {
1259499,
},
["Play RTC: CH 1 Q02 Lady Liadrin and Lothemar (RRN) OLD DONT USE"] = {
1259501,
},
["Play RTC: CH 1 Q03 The Snakes Retreat (RRN)"] = {
1259505,
},
["Prop Hunt - Get Furniture - [Planter]"] = {
1259507,
1259509,
},
["Prop Hunt - Get Furniture - [BE Table 06]"] = {
1259510,
},
["Prop Hunt - Get Furniture - [BE Table 01]"] = {
1259511,
},
["Prop Hunt - Get Furniture - [Chest]"] = {
1259512,
},
["Prop Hunt - Get Furniture - [Easel]"] = {
1259513,
},
["Prop Hunt - Get Furniture - [Chair]"] = {
1259514,
},
["Prop Hunt - Get Furniture - [Bench]"] = {
1259515,
1259524,
},
["Prop Hunt - Get Furniture - [Chaise]"] = {
1259516,
},
["Prop Hunt - Get Furniture - [Brazier]"] = {
1259517,
},
["Prop Hunt - Get Furniture - [Beanbag]"] = {
1259519,
},
["Prop Hunt - Get Furniture - [Book Stack]"] = {
1259520,
},
["Prop Hunt - Get Furniture - [Magic Bauble]"] = {
1259521,
},
["Prop Hunt - Get Furniture - [Storage Bag]"] = {
1259522,
},
["Prop Hunt - Get Furniture - [Stool]"] = {
1259523,
},
["Prop Hunt - Get Furniture - [Harp]"] = {
1259525,
},
["Prop Hunt - Get Furniture - [BLANK]"] = {
1259526,
1259527,
1259528,
1259571,
1259572,
1259573,
1259574,
1259575,
1259576,
1259577,
1259578,
1259579,
1259580,
1259581,
1259582,
1259583,
1259584,
1259585,
1259586,
1259587,
1259588,
1259589,
1259590,
1259592,
1259593,
1259594,
1259595,
1259596,
1259597,
1259598,
1259599,
1259600,
1259601,
1259602,
1259603,
1259604,
1259605,
1259606,
1259607,
1259608,
1259609,
1259610,
},
["Prop Hunt - Get Furniture - BE Grapes"] = {
1259529,
},
["Prop Hunt - Get Furniture - BE Wine Flute]"] = {
1259530,
},
["Prop Hunt - Get Furniture - BE Food Platter"] = {
1259531,
},
["Prop Hunt - Get Furniture - BE Dessert Platter"] = {
1259532,
},
["Prop Hunt - Get Furniture - BE Pitcher"] = {
1259533,
},
["Prop Hunt - Get Furniture - BE Bottle"] = {
1259534,
},
["Prop Hunt - Get Furniture - BE Candelabra"] = {
1259535,
},
["Prop Hunt - Get Furniture - BE Candle"] = {
1259536,
},
["Prop Hunt - Get Furniture - [BE Pillow]"] = {
1259537,
},
["Prop Hunt - Get Furniture - [BE Incense Burner]"] = {
1259538,
},
["Prop Hunt - Get Furniture - [BE Lantern]"] = {
1259539,
},
["Prop Hunt - Get Furniture - [BE Hourglass]"] = {
1259540,
},
["Prop Hunt - Get Furniture - [BE Scroll]"] = {
1259541,
},
["Prop Hunt - Get Furniture - [BE Scroll Stack]"] = {
1259542,
},
["Prop Hunt - Get Furniture - [BE Paint Pot]"] = {
1259543,
},
["Prop Hunt - Get Furniture - [BE Barrel]"] = {
1259544,
},
["Prop Hunt - Get Furniture - [BE Storage Jar]"] = {
1259545,
},
["Prop Hunt - Get Furniture - [BE Storage Jar 2]"] = {
1259546,
},
["Prop Hunt - Get Furniture - [BE Sack]"] = {
1259547,
},
["Prop Hunt - Get Furniture - [BE Sundial]"] = {
1259548,
},
["Prop Hunt - Get Furniture - [BE Book Row]"] = {
1259549,
},
["Spellbook"] = {
1259550,
},
["Prop Hunt - Get Furniture - [NB Bottle]"] = {
1259551,
},
["Prop Hunt - Get Furniture - [NB Basket]"] = {
1259552,
},
["Prop Hunt - Get Furniture - [NB Basket 2]"] = {
1259553,
},
["Prop Hunt - Get Furniture - [NB Spellbook 2]"] = {
1259554,
},
["Prop Hunt - Get Furniture - [NB Book Pile]"] = {
1259555,
},
["Prop Hunt - Get Furniture - [NB Candy Jar]"] = {
1259556,
},
["Prop Hunt - Get Furniture - [NB Centerpiece]"] = {
1259557,
},
["Prop Hunt - Get Furniture - [NB Fence Post]"] = {
1259558,
},
["Prop Hunt - Get Furniture - [NB Floor Pillow]"] = {
1259559,
},
["Prop Hunt - Get Furniture - [NB Pastry]"] = {
1259560,
},
["Prop Hunt - Get Furniture - [NB Fruit Basket]"] = {
1259561,
},
["Prop Hunt - Get Furniture - [NB Harp]"] = {
1259562,
},
["Prop Hunt - Get Furniture - [NB Jewelry Box]"] = {
1259563,
},
["Prop Hunt - Get Furniture - [NB Lantern]"] = {
1259564,
},
["Prop Hunt - Get Furniture - [NB Platter]"] = {
1259565,
},
["Prop Hunt - Get Furniture - [NB Scrollbag]"] = {
1259566,
},
["Prop Hunt - Get Furniture - [NB Wine Cask]"] = {
1259567,
},
["Prop Hunt - Get Furniture - [BE Glass Lamp]"] = {
1259568,
},
["Prop Hunt - Get Furniture - [BE Cooking Pot]"] = {
1259569,
},
["Prop Hunt - Get Furniture - [Empty Tookbox]"] = {
1259570,
},
["Deadly Pursuit"] = {
1259612,
1259613,
1259614,
},
["Cosmic Expansion"] = {
1259616,
1260022,
1260023,
1260075,
},
["Engorged Protection"] = {
1259620,
},
["Training Rod of Polymorph"] = {
1259625,
},
["[DNT]Bubble of Reclamation"] = {
1259627,
1259628,
1259629,
1261308,
},
["Scourgelord Tyrannus"] = {
1259634,
},
["Escaped Captive"] = {
1259637,
},
["[DNT] Magnetic Object Turn-in Self-Ping"] = {
1259639,
},
["[DNT] Magnetic Object Grant Credit"] = {
1259640,
},
["[DNT] Magnetic Object Deposit Visual"] = {
1259643,
},
["Soulstorms"] = {
1259651,
1259661,
1259663,
},
["Impossibly Royal Roast"] = {
1259654,
},
["Thalassian Fillet"] = {
1259655,
},
["Boulder Springs Hot Tub"] = {
1259673,
},
["Rusting Bolted Bench"] = {
1259675,
},
["Shredderwheel Storage Chest"] = {
1259681,
},
["Swirling Void"] = {
1259685,
},
["Replica Awakening Machine Stasis Pod"] = {
1259690,
},
["Entering Reality"] = {
1259711,
},
["Dornogal Hanging Sconce"] = {
1259715,
},
["Play RTC: Ch 1 Q08 Zul'jarra Brings Down the Wind (DNT)"] = {
1259717,
},
["Sun-Blessed Ballista"] = {
1259720,
},
["Schmancy Goblin String Lights"] = {
1259724,
},
["Hanging out with Ani"] = {
1259760,
1259763,
},
["Reach Waterfall with Ani"] = {
1259770,
},
["Replica Rumbling Wastes Drill Pod"] = {
1259778,
},
["Forgeground Market Bins"] = {
1259784,
},
["Ride Sandbox Horse"] = {
1259787,
},
["Shield Buckling"] = {
1259788,
},
["Burned Tree"] = {
1259793,
},
["Dornogal Bookcase"] = {
1259796,
},
["[DNT] Rally the Shadowguard"] = {
1259798,
1259800,
},
["Meadery Storage Chest"] = {
1259805,
},
["Periodic Attack (DNT)"] = {
1259806,
},
["Act 1 Testing Prep"] = {
1259808,
},
["[DNT] Tree - Alive"] = {
1259809,
},
["Aln-Touched Frenzy"] = {
1259814,
1259819,
},
["Freywold Table"] = {
1259818,
},
["Disturbed Ground"] = {
1259820,
},
["[DNT]Despawn Timer"] = {
1259828,
},
["[DNT] Summon Pinata"] = {
1259835,
},
["[DNT] Pinata Timer"] = {
1259836,
},
["[DNT] Sling-a-ma-jig Aura Maintain"] = {
1259837,
},
["Seeds of Destruction"] = {
1259838,
},
["Silver Simulacrum"] = {
1259851,
},
["[DNT] Challenge 01 Tracking"] = {
1259868,
},
["[DNT] Challenge 02 Tracking"] = {
1259871,
},
["[DNT] Challenge 03 Tracking"] = {
1259873,
},
["[DNT] Challenge 04 Tracking"] = {
1259874,
},
["[DNT] Challenge 05 Tracking"] = {
1259875,
},
["[DNT] Challenge 06 Tracking"] = {
1259877,
},
["[DNT] Challenge 07 Tracking"] = {
1259878,
},
["[DNT] Challenge 08 Tracking"] = {
1259879,
},
["[DNT] Challenge 09 Tracking"] = {
1259880,
},
["[DNT] Challenge 10 Tracking"] = {
1259881,
},
["Ritual Drums"] = {
1259882,
1262900,
},
["Prickly Plum Juice"] = {
1259899,
1259926,
},
["[DNT] Teleport to Zuldazar"] = {
1259916,
},
["[DNT] Teleport to Zim'Torga"] = {
1259920,
},
["[DNT] Teleport to Har'koa"] = {
1259924,
},
["Channel: Cosmic Void Breath [DNT]"] = {
1259927,
1259929,
1259931,
},
["Channel: Cosmic Void [DNT]"] = {
1259930,
},
["Kaldorei Flute"] = {
1259933,
1259934,
},
["Stable Arcanocrystal"] = {
1259935,
},
["Challenge Mode Start"] = {
1259952,
},
["Arcane Acrobatics"] = {
1259978,
},
["[DNT] Air Control"] = {
1259982,
},
["Trigger Wrathion (DNT)"] = {
1259996,
},
["Algari Fence"] = {
1260005,
},
["Cook Conversation with Ani"] = {
1260006,
},
["[DNT]Fortune's Waving Cat Expired"] = {
1260009,
},
["Prop Hunt - Player Aura - Player - Detect Hider (Practice)"] = {
1260011,
},
["Umbral Beams"] = {
1260204,
},
["Cheer Ani On EAB - [DNT]"] = {
1260016,
},
["Cheer for Ani"] = {
1260017,
},
["Swifter Pursuit"] = {
1260021,
},
["[DNT][No Visual]Cancel Aura"] = {
1260025,
},
["[DNT] Personal Phase Aura - Mor'duun Fight"] = {
1260032,
},
["Algari Fencepost"] = {
1260044,
},
["[DNT] Level 80 Skip"] = {
1260045,
},
["Primordial Roar"] = {
1260046,
1260052,
},
["[DNT] Coiling Suffication - Blocker"] = {
1260047,
},
["[DNT] Stay Awhile Aura"] = {
1260049,
1277522,
1277524,
},
["[DNT] Phase 1 Skip"] = {
1260051,
},
["Ani Jump [DNT]"] = {
1260056,
},
["[DNT] Netherstorm Horde Dresser"] = {
1260074,
},
["[DNT] Netherstorm Horde Chest"] = {
1260077,
},
["[DNT] Netherstorm Horde Crate"] = {
1260078,
},
["Lightshielded Blossom"] = {
1260084,
},
["[DNT]Tidepiercer's Rush"] = {
1260085,
},
["[DNT] Netherstorm Horde Barrel"] = {
1260087,
},
["Rift Cataclysm"] = {
1260088,
1260247,
1263843,
},
["[DNT] Caught Creature - Cosmetic Aura"] = {
1260090,
1294678,
},
["Octagonal Ochre Window"] = {
1260096,
},
["[DNT] Event Delay Push"] = {
1260098,
1260099,
},
["Gundargaz Candelabra"] = {
1260172,
},
["Unstable Empowerment"] = {
1260173,
},
["Light-Shielded Blossom"] = {
1260195,
},
["[DNT] Drink Potion"] = {
1260211,
1260232,
1265375,
},
["Dornogal Framed Rug"] = {
1260215,
},
["[DNT] Air Control - Brake"] = {
1260231,
},
["Warmonger's Versatility"] = {
1260237,
},
["Recovering Trinket"] = {
1260239,
},
["Recovering Strength"] = {
1260245,
1260302,
},
["Warmonger's Distinction"] = {
1260249,
},
["Breath Meter - Decrease"] = {
1260252,
1293688,
},
["Breath Meter - Increase"] = {
1260253,
},
["Uncrowned's Bloody Ledger"] = {
1260257,
1260258,
},
["Ashes of Inspiration"] = {
1260272,
},
["Experiencing History as a Troll"] = {
1260305,
1261150,
1281859,
1281860,
},
["Slingshot"] = {
1260309,
1260487,
1260575,
},
["Send Manacite"] = {
1260310,
},
["Send Vantacite"] = {
1260311,
},
["Dummy - Consume Reagents [DNT]"] = {
1260314,
1260496,
},
["Too Heavy To Punt"] = {
1260315,
},
["Stretch Elastic!"] = {
1260317,
1260318,
1260486,
1260570,
},
["Teleport to Arathi Highlands"] = {
1260320,
},
["Undermine Bean Bag Chair"] = {
1260326,
},
["Zhevra-Stripe Rug"] = {
1260328,
},
["[DNT] Boss Corpse Phase Shift"] = {
1260329,
},
["Valdrakken Blossomfruit Platter"] = {
1260331,
},
["[DNT] Netherstorm Horde Wagon"] = {
1260332,
},
["Bruffalon Rib Platter"] = {
1260333,
},
["Caramel Mint Noodle Dish"] = {
1260334,
},
["[DNT] Air Control - Forward Nudge"] = {
1260336,
},
["Boralus-Style Lobster Platter"] = {
1260337,
},
["Deactivated Atomic Recalibrator"] = {
1260349,
},
["Gnomish Tesla Mega-Coil"] = {
1260352,
},
["[DNT] Cancel sit in bench vehicle"] = {
1260357,
},
["Breath of Air"] = {
1260398,
},
["Full Lungs"] = {
1260411,
},
["Mechagon Miniature Artificial Sun"] = {
1260425,
},
["Surface!"] = {
1260426,
},
["Dimensional Slash"] = {
1260427,
1260482,
1260506,
1260513,
},
["[DNT] Ritual Teleport - Interact"] = {
1260428,
},
["Divine Exaction"] = {
1260429,
},
["[DNT] Ritual Teleport - Apply Root + Stun"] = {
1260430,
},
["[DNT] Ritual Teleport - Teleport"] = {
1260431,
1260471,
},
["[DNT] Ritual Teleport - Maintain Summon"] = {
1260434,
},
["[DNT] Ritual Teleport - Ride Vehicle, Reverse Cast"] = {
1260435,
},
["[DNT] Ritual Teleport - Ride Vehicle, Aura"] = {
1260436,
},
["[DNT] Ritual Teleport - Summon"] = {
1260442,
},
["[DNT] Ritual Teleport - Cancel All + Teleport"] = {
1260447,
},
["[DNT]Water Higher"] = {
1260457,
},
["Red Dazar'alor Rug"] = {
1260458,
},
["[DNT] Ritual Teleport - Maintain Vis on Passenger"] = {
1260466,
},
["[DNT] Ritual Teleport - Shortsighted Darkness"] = {
1260467,
},
["[DNT] Ritual Teleport - Cancel All"] = {
1260472,
},
["[DNT] Chisel Bunny Cosmetic"] = {
1260473,
},
["[DNT] Ritual Teleport - Take Chisel, AICast"] = {
1260474,
},
["Zanchuli Tapestry"] = {
1260475,
},
["Accept the Gift"] = {
1260476,
},
["Umbric's Return-o-matic"] = {
1260477,
},
["[DNT] Sling-a-ma-jig Aura Cancel"] = {
1260479,
},
["[DNT] Fling Enemy Visual"] = {
1260481,
1260488,
1260573,
},
["Zandalari Ritual Drum"] = {
1260485,
},
["Squishable Stompable Aura [DNT]"] = {
1260489,
},
["Zandalari Skullfire Lamp"] = {
1260492,
},
["[DNT] Callum Conditional Name"] = {
1260493,
},
["Purple Smoke Bubbly [DNT]"] = {
1260499,
},
["Flag Tracking Quest and Push Loot [DNT]"] = {
1260500,
},
["Small Mask of Bwonsamdi, Loa of Graves"] = {
1260501,
},
["Zuldazar Fencepost"] = {
1260508,
},
["Spiritfont"] = {
1260511,
1260565,
1260670,
1260677,
1260680,
},
["[DNT] Teleport to Durnholde"] = {
1260521,
},
["[DNT]Wind Orb Controller"] = {
1260563,
},
["Zuldazar Fence"] = {
1260564,
},
["Siphoning Wind"] = {
1260569,
1260572,
1260594,
},
["Gilded Zandalari Table"] = {
1260577,
},
["[DNT] Talking Head: Scenario C1 S4"] = {
1260580,
},
["[DNT]Show Energy"] = {
1260582,
},
["Boralus Barrel"] = {
1260583,
},
["Cat Scratch"] = {
1260589,
},
["Radiant Plume"] = {
1260615,
},
["Proudmoore Shipping Crate"] = {
1260593,
},
["Boralus Bookshelf"] = {
1260596,
},
["Snowy Delivery!"] = {
1260598,
},
["[DNT] Leona Returns"] = {
1260613,
},
["Spellfire Salvo"] = {
1260616,
},
["Elevated Stagger"] = {
1260619,
},
["Unlocking Console..."] = {
1260622,
},
["[DNT] Set Worldstate value"] = {
1260623,
},
["Gloom-Spattered Dreadscale"] = {
1263141,
1263332,
},
["[DNT]Wind Gauntlet Off Visual Spell"] = {
1260629,
},
["Vilebranch Alacrity"] = {
1260631,
},
["Totemic Momentum"] = {
1260644,
},
["Gnome Punter Knockback Aura"] = {
1260646,
},
["Gnome Punter Knockback Aura 01"] = {
1260649,
},
["[DNT] Teleport to MyPoint"] = {
1260658,
},
["[DNT] Gnome Punter Knockback Aura 02 - Knockback"] = {
1260662,
},
["[DNT] Holiday Pole Visual"] = {
1260665,
},
["Crafting the Perfect Snowball"] = {
1260672,
},
["Pyrocosm"] = {
1260673,
},
["Xal'atath"] = {
1260687,
},
["Brennadam Grinder"] = {
1260691,
},
["Stormsong Stove"] = {
1260692,
},
["Suramar Fence"] = {
1260693,
},
["[DNT] Ritual Circle Drawing - 01"] = {
1260694,
},
["Suramar Fencepost"] = {
1260695,
},
["[DNT] Ritual Circle Drawing 01"] = {
1260696,
},
["[DNT] Portal Bunny Cosmetic"] = {
1260697,
},
["Tauren Soup Pot"] = {
1260698,
},
["Stepping Through"] = {
1260699,
},
["Suramar Containment Cell"] = {
1260700,
},
["Ren'dorei Spirit"] = {
1260702,
},
["(DNT) Summon Valeera For 10 Seconds"] = {
1260703,
},
["Tauren Storage Chest"] = {
1260704,
},
["[DNT] Shadow Chisel"] = {
1260706,
},
["[DNT] Q02ab Accepted"] = {
1260708,
},
["Covered Square Suramar Table"] = {
1260711,
},
["[DNT] DEV - 12.0 Z2 Campaign NOT Complete"] = {
1260717,
},
["Nightborne Jeweler's Table"] = {
1260719,
},
["Suramar Storage Crate"] = {
1260730,
},
["Suramar Dresser"] = {
1260737,
},
["[DNT] Jump Charge, Shadow"] = {
1260739,
},
["[DNT] Jump Charge, Orin"] = {
1260740,
},
["[DNT] Teleport to Deepholme"] = {
1260749,
},
["Bad Dreams"] = {
1260751,
},
["Haranir Child"] = {
1260756,
},
["Shaded Suramar Window"] = {
1260757,
},
["Haranir Child - Cancel Aura"] = {
1260759,
},
["Tauren Leather Fence"] = {
1260762,
},
["[DNT] Scene Blocker"] = {
1260764,
},
["Tauren Fencepost"] = {
1260765,
},
["Drawing Runes"] = {
1260767,
},
["[DNT] Void Rift Opens"] = {
1260768,
},
["Shal'dorei Open-Air Tent"] = {
1260769,
},
["Random Choice - Hard [DNT]"] = {
1260772,
},
["Random Choice - Nightmare [DNT]"] = {
1260773,
},
["Circular Shal'dorei Rug"] = {
1260774,
},
["Slingshot - Generic"] = {
1260775,
},
["Stalker's Serration"] = {
1260776,
},
["[DNT] Cosmetic - Fake Combat"] = {
1260782,
1260791,
1260804,
1260807,
1260817,
},
["RPE - Return (DNT)"] = {
1260794,
},
["Eyes of the Sentinel"] = {
1260810,
},
["[DNT] Void Swirls and Precast Hand"] = {
1260812,
},
["[DNT] Remove Item - A Tattered Ball"] = {
1260822,
},
["Trap: Void Sphere [original]"] = {
1260825,
},
["[DNT] 12.0 Dungeon - Windrunner Spire - Sound Squisher"] = {
1260834,
1283555,
1284737,
1286560,
1297944,
1311114,
},
["Dissolve [DNT]"] = {
1260836,
1284983,
1285064,
},
["Abyssal Rain"] = {
1260837,
},
["[DNT] Quest Turn In"] = {
1260840,
1285907,
},
["[DNT] Cosmetic - Loa Dissolve In"] = {
1260844,
1292363,
},
["[DNT] Cosmetic - Loa Dissolve Out"] = {
1260854,
},
["Teleport Hakkar (DNT)"] = {
1260858,
1262419,
},
["[DNT] Cosmetic - Loa Channeling"] = {
1260863,
},
["[DNT] Cosmetic - Mor'duun Dies"] = {
1260872,
1260885,
1285192,
},
["Prop Hunt Power Up Visual: Speed"] = {
1260873,
},
["Primal Catalyst"] = {
1260874,
1260880,
},
["[DNT] Teleport to Echo Isles"] = {
1260921,
},
["Summon Add 04"] = {
1260982,
1260983,
},
["[DNT] Name and Ranged Weapon Override: Ferocious Pitfighter"] = {
1260986,
},
["[DNT] Infused"] = {
1260989,
},
["Kaiju Buff"] = {
1261009,
},
["Salhadaar Buff"] = {
1261010,
},
["Fan Of Thorns"] = {
1261011,
1261015,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Untripped (Hufton)"] = {
1261020,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 15: Interact, Tripped (Hufton)"] = {
1261021,
},
["Bash Tree (DNT)"] = {
1261024,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Untripped (Hufton)"] = {
1261033,
},
["12.0 Delves - TwilightsBlade02 - V01 - Lever 14: Interact, Tripped (Hufton)"] = {
1261034,
},
["[DNT] Mod Scale + Base"] = {
1261035,
},
["[DNT] Remove Item - A Lost Hunting Knife"] = {
1261037,
},
["Mislaid Curiosity"] = {
1261039,
},
["Haranir Hunter"] = {
1261041,
},
["Haranir Hunter - Cancel Aura"] = {
1261042,
},
["Unconditional Worship"] = {
1261043,
1261163,
1261164,
1261172,
1261178,
1261206,
1261207,
1261208,
1261209,
1261210,
1261211,
1261212,
1261213,
1261397,
1261398,
1261399,
1261400,
1261401,
1261402,
1261403,
1261404,
1261405,
1266791,
1266792,
1266793,
1266794,
},
["Just Warming Up"] = {
1261048,
},
["Broad Strokes"] = {
1261049,
},
["Powerful Momentum"] = {
1261050,
},
["Tactical Edge"] = {
1261051,
1261185,
},
["[DNT] Ramparts are Vulnerable Scene"] = {
1261055,
1284939,
},
["Crushing Combo"] = {
1261056,
1261189,
},
["Soften Them Up"] = {
1261061,
1261220,
},
["Lil Loa"] = {
1261072,
1276972,
},
["Uncrowned's Alchemical Codex"] = {
1261073,
1261074,
},
["Uncrowned's Playbook of Subterfuge"] = {
1261076,
1261077,
},
["Etheric Victory [DNT]"] = {
1261078,
},
["Infused Splinters"] = {
1261080,
},
["Polished Focus"] = {
1261082,
},
["Haranir Elder"] = {
1261095,
},
["Attuned Familiar"] = {
1261106,
},
["Light Within"] = {
1261111,
1261113,
1261159,
},
["Haranir Elder - Cancel Aura"] = {
1261121,
},
["[DNT] Remove Item - A Rolled-Up Pillow"] = {
1261152,
},
["[DNT] Gift of the Cycle - Treasure Tracking"] = {
1261157,
},
["Grand Teleport"] = {
1261162,
},
["[DNT] Challenge 02 Visual"] = {
1261170,
},
["Sticky Legs"] = {
1261184,
},
["[DNT] Cancel Scenes"] = {
1261187,
},
["Boomstick"] = {
1261193,
1261215,
},
["Midnight Orbs - On Race"] = {
1261214,
},
["RP Chat Bubble on Dezco [DNT]"] = {
1261225,
},
["RP Chat Bubble on Faol [DNT]"] = {
1261226,
},
["[DNT] Void Dragon Stomp"] = {
1261228,
},
["Wildfire Shells"] = {
1261229,
},
["Pandaren Alchemist's Retort"] = {
1261233,
},
["Pandaren Fireplace"] = {
1261234,
},
["Pandaren Signal Brazier"] = {
1261235,
},
["Halfhill Cookpot"] = {
1261236,
},
["Hanging Paper Lanterns"] = {
1261237,
},
["Pandaren Wooden Table"] = {
1261238,
},
["Square Pandaren Table"] = {
1261239,
},
["Lucky Traveler's Bench"] = {
1261240,
},
["Lorewalker's Bookcase"] = {
1261241,
},
["Jade Temple Dragon Fountain"] = {
1261242,
},
["Pandaren Stone Wall"] = {
1261243,
},
["Pandaren Stone Post"] = {
1261244,
},
["Serenity Peak Tent"] = {
1261245,
},
["Wise Pandaren's Bed"] = {
1261248,
},
["Pandaren Meander Rug"] = {
1261250,
},
["Gilnean Cauldron"] = {
1261255,
},
["Gilnean Pitchfork"] = {
1261256,
},
["Gilnean Problem Solver"] = {
1261258,
},
["Gilnean Wooden Table"] = {
1261259,
},
["Dark Liturgy"] = {
1261260,
},
["Pumping Bellows"] = {
1261261,
},
["[DNT] Sideras Name Replace"] = {
1261263,
},
["Gilnean Rocking Chair"] = {
1261278,
},
["Shovelling"] = {
1261280,
},
["[dnt] Kifaan Uses Tracking Device"] = {
1261285,
},
["Gilnean Wall Shelf"] = {
1261288,
},
["[DNT]Add 1 murloc to bubble"] = {
1261290,
},
["[DNT] Shadow Chisel Impact"] = {
1261297,
},
["Smoke Sconce"] = {
1261305,
},
["Binding Spores"] = {
1261309,
},
["[DNT] Name Override: Mischievous Shadow"] = {
1261311,
},
["Garfrost"] = {
1261312,
},
["Surwich Expedition Tent"] = {
1261317,
},
["[DNT] Orin Phase Shift"] = {
1261318,
},
["Bestow Mandate of Sacred Death"] = {
1261321,
},
["Dalaran Runic Anvil"] = {
1261327,
},
["[DNT]  Teleport - Red Visual"] = {
1261328,
},
["Draenei Holo-Dais"] = {
1261331,
},
["Cosmic Portal"] = {
1261339,
},
["Draenei Holo-Path"] = {
1261340,
},
["Bronze Banner of the Exiled"] = {
1261347,
},
["Forbidden Reach Endeavor [DNT]"] = {
1261354,
},
["Draenei Crystal Forge"] = {
1261359,
},
["[DNT] Challenge 03 Slow"] = {
1261365,
},
["Eversong Woods Endeavor [DNT]"] = {
1261380,
},
["Draenei Smith's Anvil"] = {
1261383,
},
["[DNT] xxSummon Square Area"] = {
1261394,
},
["Kun Lai Endeavor [DNT]"] = {
1261410,
},
["Teleport Sickness"] = {
1261411,
},
["[DNT] Challenge 04 Throw Fruit"] = {
1261415,
1261455,
1261456,
1261457,
1261458,
1261654,
1261670,
},
["Mechagon Endeavor [DNT]"] = {
1261417,
},
["[DNT] Cosmetic Aura - Fish Basket"] = {
1261418,
},
["Trophy (DNT)"] = {
1261421,
},
["Faction Override - Alliance to Horde (DNT)"] = {
1261424,
1286351,
},
["Isle of Quel'Danas - Environment Set Default"] = {
1261426,
},
["Isle of Quel'Danas - Environment Set 00"] = {
1261427,
},
["Wand Sheath [DNT]"] = {
1261430,
},
["Isle of Quel'Danas - Environment Set 01"] = {
1261431,
},
["Isle of Quel'Danas - Environment Set 02"] = {
1261432,
},
["[DNT]  Teleport - Green Visual"] = {
1261433,
},
["Isle of Quel'Danas - Environment Set 03"] = {
1261434,
},
["Isle of Quel'Danas - Environment Set 04"] = {
1261435,
},
["[DNT]  Teleport - Orange Visual"] = {
1261441,
},
["Good Stew"] = {
1261445,
},
["[DNT]  Teleport - Purple Visual"] = {
1261447,
},
["Gathering Grapes"] = {
1261453,
},
["[DNT] RP Approach - Clone Attack"] = {
1261454,
1261472,
},
["Area"] = {
1261461,
1261462,
},
["[DNT] Summon Leona Q02"] = {
1261463,
1261464,
},
["Stoppered Black Potion"] = {
1261495,
},
["[DNT] Channeling Ritual"] = {
1261496,
},
["Shadowforge Sconce"] = {
1261497,
},
["Steel Ironforge Emblem"] = {
1261499,
},
["Tirisfal Hollow Campfire"] = {
1261501,
},
["Gnomish Steam-Powered Bed"] = {
1261504,
},
["Dark Iron Table Saw"] = {
1261509,
},
["Phased (DNT)"] = {
1261512,
},
["[DNT] Clean Up Corpses"] = {
1261519,
},
["Amani Justice"] = {
1261520,
1261522,
},
["Race Completed [DNT]"] = {
1261521,
},
["Light's Judicator"] = {
1261525,
},
["[DNT] Race Completed"] = {
1261526,
},
["Phase- Never (DNT)"] = {
1261534,
},
["Orebreaker"] = {
1261540,
1261546,
1261966,
1275695,
1277170,
1278276,
},
["Brill Coffin Lid"] = {
1261549,
},
["Moira's Light"] = {
1261563,
},
["Ascendant Eclipses"] = {
1261564,
1261565,
1261566,
},
["Brill Coffin"] = {
1261572,
},
["[DNT] Teleport - Creature VFX"] = {
1261574,
},
["Convo Start (DNT)"] = {
1261578,
},
["Kharanos Bookcase"] = {
1261587,
},
["Fast-Ending Breath"] = {
1261589,
},
["Wooden Ironforge Table"] = {
1261644,
},
["[DNT] Bubble Cosmetic"] = {
1261649,
},
["Shade-Shorn"] = {
1261655,
},
["Ironforge Chandelier"] = {
1261659,
},
["Queue for Ritual Site: Speaker's Rest"] = {
1261662,
},
["Summon Wind Serpent"] = {
1261666,
},
["Blackrock Lamppost"] = {
1261667,
},
["Exit Ritual Site"] = {
1261669,
1265465,
1272259,
1290794,
},
["Loch Modan Bearskin Rug"] = {
1261672,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Talk and Talk (Hufton)"] = {
1261675,
},
["[DNT] Lasher Spawn Buff Lockout"] = {
1261678,
},
["Tithe"] = {
1261682,
1333161,
1333164,
1333172,
},
["[DNT] Infinite Knowledge"] = {
1261683,
},
["[DNT] Interact - Witherbark Boat"] = {
1261685,
},
["[DNT] Teleport Sickness Error Message"] = {
1261686,
},
["Elder Rise Rug"] = {
1261688,
},
["Unspooling"] = {
1261693,
},
["[DNT] Maintain Summon Rope Drop"] = {
1261694,
},
["Dwarven District Banner"] = {
1261695,
},
["[DNT] Boat Vheicle - Spawn Visual"] = {
1261709,
},
["[DNT] Arcane Rope"] = {
1261711,
},
["[DNT] Tossing"] = {
1261712,
},
["[DNT] Summon Rope Drop"] = {
1261716,
},
["[DNT] Boat Vehicle - Movement"] = {
1261717,
1261786,
},
["Silvermoon Court Renown"] = {
1261718,
},
["Add to Anvil"] = {
1261721,
1266380,
1266399,
1266412,
},
["[DNT] Take Shortcut pt 1"] = {
1261725,
},
["[DNT] Take Shortcut pt 2"] = {
1261728,
},
["[DNT] Ring Area Trigger"] = {
1261730,
},
["[DNT] Take Shortcut pt 3"] = {
1261761,
},
["Necro Teleport"] = {
1261779,
1261783,
1261788,
1261790,
1280089,
1280124,
1280128,
1299579,
1299590,
1299591,
},
["<DNT> - Obelisk Destroyed Visual"] = {
1261789,
},
["Porcelain Blade Tip"] = {
1261796,
1261803,
1261807,
1261822,
1261823,
1261824,
1261826,
1261827,
1261828,
},
["Start Zul'Aman"] = {
1261798,
},
["[DNT] Event Boundary - Cancel All"] = {
1261801,
1284942,
},
["Height Advantage"] = {
1261802,
},
["Near Delve [DNT]"] = {
1261805,
},
["[DNT] Void Orb - Ground Effect - Spawning  (JTL)"] = {
1261814,
},
["Ghost Gun"] = {
1261815,
1263765,
1263846,
},
["Serration"] = {
1261833,
},
["OnLunkerr Handler (Harpooned!) [DNT]"] = {
1261835,
},
["Start Harandar"] = {
1261841,
},
["Start Voidstorm"] = {
1261842,
},
["Cryostomp"] = {
1261847,
},
["Conjure Refreshment - COSMETIC ONLY [DNT]"] = {
1261862,
},
["Farstrider's Hawkeye"] = {
1261866,
1262336,
1262337,
1262338,
1262339,
},
["Nerubian Alchemist's Retort"] = {
1261878,
},
["Activate Defense"] = {
1261879,
1261880,
1261881,
},
["Dragon's Elixir Bottle"] = {
1261882,
},
["Stabilizing Singularity"] = {
1261883,
1262599,
},
["[DNT] Stabilize Singularity"] = {
1261884,
1261886,
1261887,
1262608,
},
["Verdant Valdrakken Vase"] = {
1261885,
},
["12.0 Delves - TwilightsBlade02 - V03 - Entangler Summon: Spawn Spell (Hufton)"] = {
1261889,
},
["[DNT] Stabilize Singularity - Cancel All"] = {
1261890,
},
["[DNT] Stabilize Singularity - Cancel All + Teleport"] = {
1261891,
},
["Valdrakken Hanging Cauldron"] = {
1261892,
},
["Smuggler's Lynxeye"] = {
1261893,
1262294,
1262295,
1262298,
1262299,
},
["Laced Zoomshots"] = {
1261895,
},
["Wingrest Signal Brazier"] = {
1261896,
},
["[DNT] Maella Attack"] = {
1261897,
},
["Haunted Weapons"] = {
1261898,
1261917,
1261928,
1261956,
1261957,
1261959,
1261963,
1278258,
},
["Artifact Assistance"] = {
1261900,
},
["Voidstorm Pockets"] = {
1261902,
},
["[DNT] Flight Ring Visual Only"] = {
1261904,
1264112,
},
["Devouring Voidblade"] = {
1261906,
1261908,
1261932,
1261934,
1262004,
1262007,
1262168,
1262169,
1262198,
1262395,
},
["Start Mixing Ingredients"] = {
1261910,
},
["[DNT] Ethereal Gate Attachment (inactive)"] = {
1261912,
},
["Weighted Boomshots"] = {
1261913,
},
["Five Flights' Grimoire"] = {
1261919,
},
["Entering Untethered Space"] = {
1261920,
},
["[DNT] Stabilizing Singularity"] = {
1261922,
1261925,
1262601,
},
["[DNT] Ethereal Gate Attachment (active)"] = {
1261926,
},
["[DNT] Player Clone Mod Phase"] = {
1261927,
},
["Draconic Scribe's Basin"] = {
1261933,
},
["Tapestry of the Five Flights"] = {
1261940,
},
["[DNT] Kill Credit - Item Proxy"] = {
1261942,
},
["Diverting Power"] = {
1261944,
},
["B0P, Curator of Booms"] = {
1261945,
1262512,
},
["Calling Bolt"] = {
1262702,
},
["Veil-Secured Animacone"] = {
1261958,
},
["[DNT] Teleport Reset Treasure"] = {
1261960,
},
["Gust of Speed"] = {
1261961,
},
["[DNT] Speed Buff Cosmetic"] = {
1261962,
},
["[DNT] Cosmetic Anguish Beam"] = {
1261965,
},
["[DNT] Ping Vehicle - Stun"] = {
1261967,
},
["12.0 Delves - Hex Trolls - NPCs Interact - Ad on Aura - Attack and Knockdown (Hufton)"] = {
1261969,
},
["Crushing Rift"] = {
1261986,
1261987,
},
["Sintallow Candles"] = {
1261972,
},
["Fishfelled"] = {
1261974,
},
["[DNT] Phase Dive Bunny Area Trigger"] = {
1261975,
},
["[DNT] Snowroller Table Visual"] = {
1261978,
},
["Bejeweled Venthyr Chalice"] = {
1261980,
},
["Aspirant's Meditation Pool"] = {
1261982,
},
["[DNT][No visual]Bubble pull bubble"] = {
1261989,
},
["Throw Blood Petal"] = {
1261991,
},
["Venthyr Anima Bottle"] = {
1261998,
},
["[DNT] Teleport to Nagrand"] = {
1261999,
},
["[DNT] Phase Wading on Remove"] = {
1262000,
},
["[dnt] Arcane Channeling / Precast"] = {
1262003,
},
["Boralus Bottle Lamp"] = {
1262005,
},
["[DNT]Bubble pull bubble"] = {
1262006,
},
["[DNT] Fear - Periodic"] = {
1262009,
},
["[DNT] Cheerbringer Table Visual"] = {
1262012,
},
["Fuel on the Fire"] = {
1262017,
1262035,
},
["Colossal Strikes"] = {
1262020,
1262053,
1262195,
1262197,
},
["[DNT] Anguish Nova"] = {
1262021,
},
["Glacial Overload"] = {
1262098,
1275801,
1275809,
1275816,
1283835,
},
["[DNT] Knock Backwards (movement force)"] = {
1262030,
},
["Toast [DNT]"] = {
1262032,
},
["(DNT) Send Event"] = {
1262037,
1263666,
},
["Blaster Delivery!"] = {
1262038,
},
["[DNT] Blaster Power Up"] = {
1262047,
},
["X-Treme Winter Blaster"] = {
1262048,
},
["[DNT][No visual]Murloc cancel all aura"] = {
1262052,
},
["Generic Run around and despawn Spell[DNT]"] = {
1262058,
},
["[DNT] Blaster Table Visual"] = {
1262061,
},
["Ketan"] = {
1262066,
1262068,
},
["[DNT] Trap Pickup: Smoke"] = {
1262067,
},
["Flux Collapse"] = {
1262074,
1264026,
1264048,
1264134,
},
["Holy Bounding Hand Grenade"] = {
1262076,
1262077,
1262078,
1262079,
1262080,
1262081,
1262082,
1262396,
1262397,
1262398,
1262400,
1262401,
1262402,
1292874,
},
["[DNT] Trap Pickup: Void"] = {
1262099,
},
["[DNT] Trap Pickup: Sand"] = {
1262100,
},
["[DNT] Trap Pickup: Song Bird"] = {
1262101,
},
["Prop Hunt Trap Pickup: Smoke & Mirrors"] = {
1262102,
},
["Prop Hunt Trap Pickup: Void Sphere"] = {
1262103,
},
["Prop Hunt Trap Pickup: Sand Distortion"] = {
1262106,
},
["Prop Hunt Trap Pickup: Song Bird"] = {
1262107,
},
["Time Lost Edict"] = {
1262112,
1262220,
1262380,
1262381,
1262382,
1262383,
1262385,
1262386,
},
["Void Bombs"] = {
1262115,
},
["Mixing Ingredients"] = {
1262117,
1262219,
1262225,
},
["Collect Dalaran Kafa Press"] = {
1262122,
},
["Throw Liver"] = {
1262127,
},
["[DNT] Drop Icy Patch"] = {
1262134,
},
["Evaluate Conditions [DNT]"] = {
1262138,
},
["Zandalari Bottle Shipment"] = {
1262151,
},
["Starry Scrying Pool"] = {
1262152,
},
["Arcan'dor Cutting Fountain"] = {
1262154,
},
["[DNT] Ping Vehicle - Speed"] = {
1262155,
},
["[DNT] Stun - Spawn Visual"] = {
1262158,
},
["Awaken the Fallen"] = {
1262162,
1262165,
1262171,
1262177,
},
["[DNT] Ping Shark - Stun"] = {
1262174,
},
["[DNT] SendEvent: Q02ab Accepted"] = {
1262175,
},
["[DNT] Ping Vehicle - Kill Credit"] = {
1262183,
},
["[DNT] SendEvent: Q03ab Accepted"] = {
1262190,
},
["[dnt] WMO Area Trigger"] = {
1262211,
},
["AttackUnarmed>Dodge [DNT]"] = {
1262213,
},
["[DNT] Mix 2nd Ingredient"] = {
1262221,
},
["[DNT] Mix 3rd  Ingredient"] = {
1262226,
},
["Channeling Void Energies"] = {
1262235,
},
["Invoke Shadow"] = {
1262236,
},
["Nightspire Fountain"] = {
1262238,
},
["Lightweight"] = {
1262242,
1262260,
1262634,
},
["Surrender to the Hunt"] = {
1262251,
1262342,
1266158,
},
["Demoralizing Scream"] = {
1262253,
},
["Chosen Trap"] = {
1262254,
},
["[DNT] Hold Crystal in Hand"] = {
1262269,
},
["Highmountain Tanner's Frame"] = {
1262273,
},
["[DNT] Force Demon Creator to Send Event"] = {
1262274,
},
["[DNT] Send Event: Enter Shooting Seat"] = {
1262277,
},
["Overflowing Voidspire"] = {
1262278,
1262279,
1262282,
1262284,
1262387,
1262388,
1262389,
1262392,
1262393,
1262394,
1315484,
1315485,
1315486,
1315487,
},
["[DNT] Override Name: Hungering Voidwalker"] = {
1262280,
},
["[DNT] Air Control - Double Jump Hover"] = {
1262290,
},
["[DNT] Channeler Cosmetic Spell"] = {
1262292,
},
["Maximal Magnitude"] = {
1262301,
},
["Intense Mogu Brazier"] = {
1262302,
},
["Pandaren Table Lamp"] = {
1262306,
},
["Standing Smoke Lamp"] = {
1262308,
},
["[DNT]Despawn Portal"] = {
1262313,
},
["Twilight Fire Canister"] = {
1262318,
},
["Empty the Cellar"] = {
1262329,
1262765,
1262768,
1263438,
},
["[DNT] Artificer Cosmetic Spell"] = {
1262330,
1276602,
},
["Pyrewood Glass Bottle"] = {
1262331,
},
["11.2.5 Remix - Legion - Debug/Internal - Stamina Test - Cheat Add Stamina"] = {
1262333,
},
["Jade Flash"] = {
1262334,
},
["Small Gilnean Windmill"] = {
1262340,
},
["[DNT] Air Control Fall Safety"] = {
1262349,
},
["Smoke Lamp"] = {
1262357,
},
["[DNT] Create Cabbage"] = {
1262366,
},
["\"Unity of Thorns\" Tapestry"] = {
1262370,
},
["Highlight Silence (DNT)"] = {
1262371,
},
["[DNT] Teleport to TB"] = {
1262374,
},
["[DNT] Teleport to the Maw"] = {
1262379,
1322719,
},
["Uproot Cabbage"] = {
1262403,
},
["Bizarre Infection"] = {
1262404,
},
["[DNT] Create Carrot"] = {
1262405,
},
["Unraveling Dream"] = {
1262406,
},
["Lethal Calibration"] = {
1262408,
1262409,
},
["Cancel Bot (DNT)"] = {
1262414,
},
["[DNT] Drustvar Quest Start"] = {
1262417,
},
["Spark of Radiance"] = {
1262418,
1283429,
},
["[DNT]  Quest Complete"] = {
1262420,
},
["Gathering Coconut"] = {
1262423,
},
["Gathering Bananas"] = {
1262430,
},
["Rooting Through Bananas"] = {
1262432,
1262433,
1262434,
},
["Wildfire Tar"] = {
1262435,
},
["Gathering Pine Apple"] = {
1262440,
},
["Bonding"] = {
1262442,
},
["[DNT] Ping Truffles"] = {
1262443,
},
["Uproot Tower Lettuce"] = {
1262444,
},
["[DNT] Create Lettuce"] = {
1262456,
},
["[DNT] Truffle Mound"] = {
1262461,
},
["Ping Dirt [DNT]"] = {
1262466,
},
["[DNT] Ping Arfus"] = {
1262473,
},
["Chains of Subjugation"] = {
1262537,
1262541,
1262704,
},
["[DNT]Transform"] = {
1262531,
},
["[DNT]Aura"] = {
1262538,
},
["[DNT]Jump Charge"] = {
1262539,
1262540,
},
["[DNT] Ping Spar Targets - AICast"] = {
1262543,
},
["[DNT] Stable Area Visual"] = {
1262544,
},
["[DNT] Highlight Enemy"] = {
1262545,
},
["[DNT] Highlight Enemy - Player Aura"] = {
1262546,
},
["Carrying Bomb Spore"] = {
1262560,
},
["Connection Strength"] = {
1262562,
},
["Blade's Gift"] = {
1262565,
},
["Storm Arc"] = {
1262569,
},
["12.0 Delves - Twilights Blade - NPCs Interact - Ad on Aura: CustomSpell04 + Cower (Hufton)"] = {
1262570,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1262578,
},
["Scourgelord's Brand"] = {
1262582,
},
["Cancel Highlights (DNT)"] = {
1262587,
},
["Attack1H>Dodge [DNT]"] = {
1262589,
},
["Sparring Aura: 1H>Wound/1H>Dodge (Faster)"] = {
1262590,
},
["Grave Dig"] = {
1263400,
1276646,
1276647,
},
["Library [DNT]"] = {
1262606,
},
["[DNT] Untethered Visual"] = {
1262609,
},
["Weapons of the Wall"] = {
1262610,
},
["Shado Over the Battlefield"] = {
1262612,
},
["Highlight Disrupt  (DNT)"] = {
1262620,
},
["Highlight Wind Shear (DNT)"] = {
1262621,
},
["Highlight Mind Freeze (DNT)"] = {
1262622,
},
["Nullbeam"] = {
1283856,
},
["Egg Sack Splat"] = {
1262627,
},
["Awakening Spirit"] = {
1262628,
1263631,
},
["[DNT] Untethered Tether Spawn Visual"] = {
1262631,
},
["Frangible Field"] = {
1262632,
1270246,
},
["Shallow Graves"] = {
1262646,
1263115,
1276640,
},
["Extinguish Souls"] = {
1262648,
1262652,
1262663,
1262665,
},
["[DNT] Phase Visuals"] = {
1262657,
},
["Big Ol' Bite"] = {
1262658,
},
["Quelling Slam"] = {
1262660,
},
["Void Rift RP Text"] = {
1262666,
},
["Yu'lon's Avatar"] = {
1262667,
},
["[DNT] Check Auras for Kill Credit"] = {
1262671,
1320865,
},
["Flowing Wisdom"] = {
1262672,
1262682,
},
["[DNT] Set Housing Return Location"] = {
1262673,
},
["Ethereal Prisoners Target Arrow [DNT]"] = {
1262686,
},
["12.0 Delves - Fungarians03 - V01 - Spell Visual: Dizzy (Hufton)"] = {
1262687,
},
["Highlight Counterspell (DNT)"] = {
1262690,
},
["Highlight Kick (DNT)"] = {
1262691,
},
["Highlight Counter Shot (DNT)"] = {
1262692,
},
["Highlight Muzzle (DNT)"] = {
1262696,
},
["Highlight Solar Beam (DNT)"] = {
1262698,
},
["Highlight Skull Bash (DNT)"] = {
1262700,
},
["Lightbloom Salvo"] = {
1262705,
1262715,
1262716,
1262718,
},
["Highlight Spear Hand Strike (DNT)"] = {
1262706,
},
["Highlight Quell (DNT)"] = {
1262708,
},
["Highlight Pummel  (DNT)"] = {
1262712,
},
["Cursed Totem"] = {
1262721,
},
["[DNT] Domanaar Void Orb Channel"] = {
1262727,
},
["Feed - Override"] = {
1262731,
},
["Arathi Highlands Warlock Check (DNT)"] = {
1262741,
},
["Rime Blast"] = {
1262742,
1276191,
1276511,
},
["Rampagin'"] = {
1262743,
1262744,
},
["Complete Warlock Step (DNT)"] = {
1262748,
},
["Template - Trinket - Stat Effect"] = {
1262752,
},
["Stampede of the Ancients"] = {
1262756,
},
["Hider Burden"] = {
1262759,
1262771,
1263134,
},
["Keg Volley"] = {
1262764,
},
["Hider Burden - Attracting Attention"] = {
1262767,
1263135,
},
["Highlight Rebuke (DNT)"] = {
1262770,
},
["Mark of the Mages' Eye"] = {
1262824,
},
["Stampwhistle's Postal Portal"] = {
1262825,
},
["[DNT] Defense Position Base"] = {
1262826,
},
["Aldor Stellar Console"] = {
1262828,
},
["Apothecary's Worktable"] = {
1262829,
},
["[DNT] Steward Tees Up Teleport"] = {
1262831,
},
["[DNT] Teleport Removal Aura - Cover"] = {
1262833,
},
["Chloro Form"] = {
1262834,
1262835,
1262838,
},
["[DNT] Inquisitive Bee - Self Spawn"] = {
1262839,
},
["[DNT] Teleport Removal Aura - For Realz"] = {
1262841,
},
["Duality"] = {
1262843,
},
["Molten Chill"] = {
1262844,
},
["Spirit Thrash"] = {
1262846,
1262848,
1262854,
1262858,
1262903,
1263142,
1263143,
1263145,
1263146,
},
["Shoo!!"] = {
1262849,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Sparring (Hufton)"] = {
1262851,
},
["FX - Helpers - VoidSpire - 01 - Pool - Aura - EZ"] = {
1262852,
},
["[DNT] Talking Head: Scenario C1 S2"] = {
1262864,
},
["Stand Here Area Trigger Properties Visual [DNT]"] = {
1262893,
},
["Rehabilitate Grumpy"] = {
1262898,
},
["Rehabilitate F'liks"] = {
1262904,
},
["Rehabilitate T'omm"] = {
1262906,
},
["Rehabilitate N'ala"] = {
1262907,
},
["Permanent Feign Death (Lightbloom, Dragonhawk) - COSMETIC AURA ONLY"] = {
1262909,
},
["Permanent Feign Death (Lightbloom, Lynx) - COSMETIC AURA ONLY"] = {
1262917,
},
["[Do not use][DNT][UX ONLY]Bubble of Reclamation"] = {
1262918,
},
["[Do not use][DNT][UX ONLY]Tidepiercer's Rush"] = {
1262921,
},
["[DNT] Domanaar Tower - Shield Effects + Collision"] = {
1262922,
},
["<DNT> 12.0.5 Sites - Generic - Corrupted Creature Spawn"] = {
1262931,
},
["Disable Initial Beckon [DNT]"] = {
1262932,
1275546,
},
["Enable Initial Beckon [DNT]"] = {
1262933,
1275545,
},
["[dnt] shadow power no stance"] = {
1262936,
},
["Charging  Power"] = {
1262940,
},
["Encounter Respawn"] = {
1262959,
},
["War Loa"] = {
1262986,
},
["Move Quickly"] = {
1263027,
},
["Dummy - Active [DNT]"] = {
1263028,
1263967,
},
["[DNT] Prop: IsFood"] = {
1263069,
},
["[DNT] Event Boundary - Safe"] = {
1263075,
},
["Uprooted Lasher"] = {
1263077,
1263087,
},
["Irritated Grimlynx"] = {
1263081,
},
["Toggle Find Lumber"] = {
1263084,
},
["Cancel Vanish and Reapper (With Sound)"] = {
1263091,
},
["Fungal Calling"] = {
1263092,
1263094,
1263108,
},
["[DNT] Void Orb - Ground Effect - FX (JTL)"] = {
1263097,
},
["Lightbloom Lashing"] = {
1263101,
},
["[DNT] Clear Quest Test"] = {
1263116,
},
["Random Conversation (DNT)"] = {
1263117,
},
["Tagged!"] = {
1263120,
1287727,
},
["[DNT] Inquisitive Fly Swarm - Self Spawn"] = {
1263139,
},
["[DNT] Void Bait Blocker Aura"] = {
1263233,
},
["Titanic Tyrhold Fountain"] = {
1263237,
},
["Ardenweald Lamppost"] = {
1263238,
},
["Kyrian Anima Barrel"] = {
1263239,
},
["Cartel Xy Capture Crate"] = {
1263240,
},
["Broker's Hex Table"] = {
1263241,
},
["Pulse of Drums"] = {
1263242,
1263279,
1263283,
1263314,
1263340,
},
["Cartel Ta Bookcase"] = {
1263243,
},
["Heart of the Ox"] = {
1263245,
},
["Ardenweald Hanging Baskets"] = {
1263247,
},
["[DNT] Void Bait Extra Button"] = {
1263248,
},
["[DNT] Pinata Candy Despawn"] = {
1263254,
},
["[DNT] Pinata Candy Loot"] = {
1263258,
},
["[DNT] summon candy"] = {
1263259,
1319832,
},
["Vanguard - Devouring Host Name Override"] = {
1263267,
},
["[DNT] summon candy - Periodic"] = {
1263268,
},
["[DNT] Vanguard Cosmetic Phase"] = {
1263270,
},
["Flipping Out"] = {
1263271,
1263275,
1263281,
},
["Aspiring Soul's Chair"] = {
1263272,
},
["Housing"] = {
1263273,
},
["[DNT] Spore Stalker Cosmetics"] = {
1263274,
},
["Call for Stormhammer"] = {
1263276,
},
["Large Revendreth Storage Crate"] = {
1263278,
},
["Tome of Maldraxxian Rituals"] = {
1263285,
},
["Hopeful Inspiration"] = {
1263287,
},
["Hollow Night Fae Shrine"] = {
1263293,
},
["AI Brain - Generic - NPCs Interact - Ad on Aura: Force Choke and Strangle (Hufton)"] = {
1263294,
},
["[DNT] Spawn Check: Population"] = {
1263295,
},
["Crashing Void"] = {
1263304,
},
["[DNT] Decorating - Disable All the Things - Decor Editor"] = {
1263303,
},
["Bolstered Defense"] = {
1263306,
},
["Margrave's Stitched Leather Rug"] = {
1263308,
},
["[DNT]Energy Aura"] = {
1263311,
},
["Maldraxxian Crate"] = {
1263313,
},
["Holding Weapon"] = {
1263315,
},
["[DNT] Decorating - Disable All the Things - Room Editor"] = {
1263316,
},
["The Wind Awoken"] = {
1263318,
},
["Dalaran Auto-Hammer"] = {
1263319,
},
["Failed Failure Detection Pylon"] = {
1263338,
},
["[DNT] Oubliette Cosmetic"] = {
1263341,
},
["Dalaran Display Shelves"] = {
1263344,
},
["Suramar Jeweler's Assortment"] = {
1263351,
},
["AI Brain - Twilights Blade - NPCs Interact - Ad on Aura: ChannelCastOmni and Birth (Hufton)"] = {
1263354,
},
["Impending Execution"] = {
1263357,
},
["Act 1 - Q05 - Portal to K'aresh [DNT]"] = {
1263359,
},
["[DNT]Add Speed Bump"] = {
1263362,
},
["Act 1 - Q05 - Portal to K'aresh - Cast After Teleport [DNT]"] = {
1263366,
},
["3 Void"] = {
1263367,
},
["2 Void"] = {
1263368,
},
["1 Void"] = {
1263370,
},
["0 Void"] = {
1263371,
},
["Hiding Things (DNT)"] = {
1263379,
1282318,
},
["Ascendant Stars"] = {
1263382,
1263401,
},
["[DNT] Hold Hammer Aura - Default"] = {
1263404,
},
["[DNT] Hammers On Back Aura - Cosmetic"] = {
1263405,
},
["[DNT] Hold Hammer Aura - Berserker"] = {
1263409,
},
["Zero Gravity"] = {
1263410,
},
["Cosmetic Stabbing [DNT]"] = {
1263411,
},
["[DNT] Hold Hammer Aura - Weak"] = {
1263414,
},
["[DNT] Hold Hammer Aura - Cleave"] = {
1263423,
},
["Micro Singularity"] = {
1263427,
},
["[DNT] Equip Random Hammers"] = {
1263429,
},
["[DNT] Teleport to Teleport Return"] = {
1263439,
},
["Smash and Bash"] = {
1263444,
},
["Duskwraith's Infusion"] = {
1263447,
},
["Toss Weapon"] = {
1263448,
},
["Gravitational Hook"] = {
1263451,
},
["Hot Footed"] = {
1263476,
1263491,
},
["[DNT] Toss Weapon - Impact on Guards"] = {
1263479,
},
["Hot Foot Burning"] = {
1263490,
},
["[DNT]Energy Controller"] = {
1263504,
},
["Phase Dash"] = {
1263506,
1263517,
1263519,
1263521,
1277353,
1277354,
1280889,
1284790,
1284793,
},
["Beam Aura"] = {
1263513,
1263515,
},
["Bleeding Slash"] = {
1263527,
},
["Repulsing Force"] = {
1263533,
},
["Pandaren Alchemist's Kit"] = {
1263548,
},
["Reconstructed Mogu Lightning Drill"] = {
1263551,
},
["[DNT] Forgotten Oubliette - Interact, Increment PDE"] = {
1263552,
1263554,
1263555,
1263556,
1263607,
},
["Pandaren Fishing Net"] = {
1263553,
},
["[DNT] Forgotten Oubliette - Missile"] = {
1263557,
},
["San'layn Blood Orb"] = {
1263558,
},
["Icecrown Plague Canister"] = {
1263559,
},
["[DNT] Forgotten Oubliette - Feeding Time - Eating Aura"] = {
1263560,
},
["[DNT] Forgotten Oubliette - Feeding Time - Periodic Missile"] = {
1263561,
},
["Silver Dalaran Bench"] = {
1263562,
},
["Dalaran Street Sign"] = {
1263564,
},
["[DNT] Forgotten Oubliette - Feeding Time - Final Meat Missiles"] = {
1263565,
},
["[DNT] Forgotten Oubliette - Feeding Time - Treasure Missile"] = {
1263567,
},
["Dalaran Scholar's Bookcase"] = {
1263570,
},
["[DNT] Forgotten Oubliette - SendEvent + Blocker"] = {
1263571,
},
["Echoes of the Past"] = {
1263572,
},
["Curse of Transformation"] = {
1263573,
},
["Kirin Tor Crate"] = {
1263574,
},
["Dalaran Post"] = {
1263575,
},
["Kirin Tor Glass Table"] = {
1263577,
},
["Player Action React (DNT)"] = {
1263578,
1265011,
},
["Rimeshatter"] = {
1263580,
1263585,
1263588,
},
["Light Growth"] = {
1263581,
1263638,
1263645,
1263662,
1277293,
},
["OnGhost Handler (Harpooned Cosmetic!) [DNT]"] = {
1263584,
},
["Etheral Shade"] = {
1263589,
},
["Booster Bonk"] = {
1263591,
},
["Holding a Feather"] = {
1263599,
},
["Kirin Tor Sun Chandelier"] = {
1263605,
},
["Cosmetic Luminbulb [DNT]"] = {
1263608,
},
["Wolvar Postbag"] = {
1263613,
},
["Necromantic Inversion"] = {
1263616,
},
["[DNT]Cynosure Bubble"] = {
1263618,
},
["Entropic Siege Ritual"] = {
1263619,
},
["Gilded Dalaran Banner"] = {
1263620,
},
["Compel Souls"] = {
1263621,
},
["Oblivion Rift"] = {
1263625,
1282134,
1282135,
},
["Kirin Tor Skyline Banner"] = {
1263627,
},
["Camp Narache Rug"] = {
1263633,
},
["Belch Spores"] = {
1263636,
1263637,
1263639,
},
["Tempest Keep Cryo-Pod"] = {
1263643,
},
["Seed of Radiant Hope"] = {
1263652,
},
["In Reality"] = {
1263649,
},
["Draenei Holo-Projector Pedestal"] = {
1263654,
},
["Housing Reaction Debug - Show Table - (STM)"] = {
1263655,
},
["Unseen Predator"] = {
1263657,
1263658,
1263660,
},
["Housing Reaction Debug - Erase Table"] = {
1263659,
},
["Draenei Transmitter"] = {
1263663,
},
["Ensemble: Heritage of the Wandering Isle"] = {
1272412,
},
["Summon Students [DNT]"] = {
1263668,
1263672,
},
["Grand Drape of the Exiles"] = {
1263669,
},
["Scourgelord's Reckoning"] = {
1263671,
1263691,
1263695,
1263700,
},
["[DNT] Sniper Rifle Vehicle - Summon Lysikas"] = {
1263673,
},
["[DNT] Summon Decimus"] = {
1263674,
1263689,
1266804,
1267076,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle, Aura"] = {
1263678,
},
["[DNT] SNiper Rifle Vehicle - Ride Vehicle Reverse Cast"] = {
1263679,
},
["[DNT] Mirror Player"] = {
1263681,
},
["[DNT] Sniper Rifle Vehicle - Maintain Summon"] = {
1263684,
},
["Chisel"] = {
1263685,
},
["Void Energy [DNT]"] = {
1263686,
1263687,
1263694,
},
["[dnt] Summon spell casting bunny"] = {
1263688,
},
["[DNT] Cancel Decimus Aura"] = {
1263690,
},
["Draenei Weaver's Loom"] = {
1263692,
},
["Choosing Gravestone"] = {
1263693,
1263749,
1263822,
1263830,
1263833,
1263836,
1263860,
1263862,
1306417,
1306422,
},
["KCtP: Speak to Delegate [DNT]"] = {
1263696,
},
["[DNT] Cosmetic - Loa Avatar Mask"] = {
1263703,
1263705,
1263706,
1263707,
},
["AI Mount Cover [DNT]"] = {
1263708,
},
["[DNT]Cosmic Water Visual"] = {
1263709,
},
["Sundering Crunch"] = {
1263710,
},
["Cutscene ZQI - Cleanup [DNT]"] = {
1263712,
},
["Cutscene ZQI - Play [DNT]"] = {
1263713,
},
["Bloom of Radiant Hope"] = {
1263715,
},
["Discordant Hymn"] = {
1263718,
1263722,
1263724,
},
["[DNT] Pickup"] = {
1263734,
},
["[DNT] Create Silvermoon Broom"] = {
1263740,
},
["Start Conversation if Condition is True[DNT]"] = {
1263742,
1263758,
},
["Bare Knuckle Brawling"] = {
1263745,
},
["Radiant Swarm"] = {
1263747,
},
["Start Conversation - Send to Q03b [DNT]"] = {
1263748,
},
["Start Conversation - Send to Q05 [DNT]"] = {
1263751,
1263757,
},
["Kill Credit [DNT] SELF"] = {
1263754,
},
["Start Conversation - Send to Q03a [DNT]"] = {
1263755,
},
["Void Lock"] = {
1263760,
},
["[DNT] Seeker Statue Cosmetic - Talk 01"] = {
1263761,
},
["Kill Credit [DNT] THREAT LIST"] = {
1263769,
},
["Kill Credit [DNT] PERIODIC AURA"] = {
1263771,
},
["[DNT] Seeker Statue Cosmetic - Talk 02"] = {
1263773,
},
["[DNT] Seeker Statue Cosmetic - Talk 03"] = {
1263776,
},
["Sanguinary Burst"] = {
1263781,
},
["Walk Into Light"] = {
1263963,
},
["Holy Echo"] = {
1263783,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5]"] = {
1263790,
},
["Community"] = {
1263791,
},
["Light Rush"] = {
1263800,
1263801,
1263802,
1263804,
},
["Aldor Bookcase"] = {
1263810,
},
["Gilded Draenei Round Table"] = {
1263811,
},
["Halaa Bench"] = {
1263812,
},
["Crystal Signpost"] = {
1263813,
},
["Talon King's Totem"] = {
1263814,
},
["Shattrath Lamppost"] = {
1263815,
},
["Shattrath Sconce"] = {
1263817,
},
["Arakkoa Decoy Scarecrow"] = {
1263818,
},
["Outland Mag'har Banner"] = {
1263819,
},
["Unseen Slash"] = {
1263827,
1263840,
1263884,
1263885,
1263890,
1271863,
},
["Crystal Damage"] = {
1263828,
1285687,
},
["[DNT] Instakill Other"] = {
1263845,
},
["<DNT> Void Obelisk Spawn"] = {
1263847,
},
["[DNT] Light Trail Scene"] = {
1263848,
},
["Kyrian Aspirant's Rolled Cushion"] = {
1263853,
},
["Beloved Raptor Plushie"] = {
1263858,
},
["Sandfury Diplomat's Banner"] = {
1263859,
},
["Tidesage's Totem"] = {
1263870,
},
["Dirt Burst"] = {
1263871,
},
["Drust Enchanter's Rod"] = {
1263877,
},
["Alkahest"] = {
1263882,
},
["Forlorn Longing"] = {
1263897,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Missiles to boss"] = {
1263899,
},
["Unseen Swipe"] = {
1263902,
1263903,
1263904,
1263906,
1263908,
},
["[DNT] Rare Pet Cosmetic Sparkles"] = {
1263905,
},
["[DNT] Reputation"] = {
1263907,
},
["[DNT] Light Trail Blocker"] = {
1263910,
},
["[dnt] Channel: Capture Arcane"] = {
1263914,
},
["[DNT] Chloroceros Bud"] = {
1263915,
},
["[DNT] Bird Direction"] = {
1263919,
1263921,
1263922,
1263923,
1263924,
1286559,
1286562,
1286565,
1286568,
1286569,
1286583,
1286584,
1318367,
1318368,
1318438,
1318439,
1318440,
1318441,
1318442,
1318443,
1318444,
1318557,
1318558,
1318559,
1318560,
1318561,
1318562,
1318563,
1318570,
1318571,
1318572,
1318573,
1318574,
1318575,
1318576,
1326871,
1326872,
1326874,
1326878,
1326884,
1326885,
1326886,
1331557,
1332968,
},
["Fel Armaments"] = {
1263935,
1263938,
},
["Unseen Predator's Craving"] = {
1263939,
},
["Chaos Orbs"] = {
1263940,
1263943,
1263950,
1263953,
1264232,
},
["Shoo..."] = {
1263942,
},
["[DNT]Goods Tracker - Alchemy"] = {
1263944,
},
["[DNT]Goods Tracker - Books"] = {
1263945,
},
["[DNT]Goods Tracker - Cloth"] = {
1263946,
},
["Summon Students - Twilight Cult [DNT]"] = {
1263948,
1263960,
1264058,
},
["[DNT]Goods Tracker - Food"] = {
1263949,
},
["[DNT]Goods Tracker - Fossils"] = {
1263951,
},
["[DNT] Nanea Shoulders"] = {
1263952,
},
["[DNT]Goods Tracker - Gemstones"] = {
1263954,
},
["[DNT]Goods Tracker - Instruments"] = {
1263955,
},
["[DNT]Goods Tracker - Spices"] = {
1263956,
},
["[DNT]Goods Tracker - Weapons"] = {
1263957,
},
["Stalking Predator"] = {
1263962,
},
["Carrying Torch"] = {
1263972,
},
["Near Key [DNT]"] = {
1263976,
},
["[DNT] Cheese Platter NOT USED"] = {
1263981,
},
["Condensed Mass"] = {
1285807,
},
["[DNT] Passenger Shrink"] = {
1263990,
},
["[DNT] Remove Passenger Shrink"] = {
1263991,
},
["[DNT] Phase-Lost Player Vehicle"] = {
1263992,
},
["[DNT] Ride Player"] = {
1263993,
},
["[DNT] Avenging Wrath Cosmetic"] = {
1264002,
},
["Player Faction React (DNT)"] = {
1264007,
},
["Flourishing Hope"] = {
1264012,
},
["Enter March on Quel'Danas Raid Story Mode"] = {
1264010,
},
["Hold Blood Elf Crate [DNT]"] = {
1264020,
},
["Last Light"] = {
1264024,
1308834,
1317724,
},
["DF Timewalking Marker"] = {
1264032,
1264065,
},
["[DNT] Heal Zuljarra"] = {
1264033,
},
["[DNT Final Flame]"] = {
1264035,
},
["[DNT] Summon Fire Visual"] = {
1264039,
},
["Door Control VFX"] = {
1264053,
},
["Void VFX"] = {
1264054,
},
["Gift of Legends"] = {
1264055,
},
["[DNT] Lore Object"] = {
1264059,
1264060,
1264061,
1264062,
1264063,
1264064,
1264066,
1264067,
1264068,
1264069,
1264070,
1264071,
1264072,
1264073,
1264074,
1264075,
1264076,
1264077,
1264078,
1264079,
1264080,
},
["12.x Holiday - Hallow's End - PH Ghost-of-War - Test Ghost Spell"] = {
1264089,
},
["Gilded Fountain"] = {
1264097,
1264133,
1264141,
1264143,
1265025,
1265026,
1265027,
1265028,
},
["[DNT] Hide Weapons"] = {
1264101,
},
["Harrying Jaws"] = {
1264105,
1264109,
},
["The Fungi's Fist"] = {
1264111,
1264124,
1264169,
},
["Empowered Felshield"] = {
1264114,
},
["Gilded Fountain (Med)"] = {
1264117,
1264145,
},
["Burrowing Recovery"] = {
1264131,
},
["Shale Bombardment"] = {
1264139,
1264142,
1264160,
},
["I Can Do This All Day [NYI]"] = {
1264149,
},
["Reborn Haste"] = {
1264150,
},
["Gilded Fountain (Large)"] = {
1264152,
1264154,
},
["[DNT] Vale of Secrets Visionstone"] = {
1264153,
1264213,
},
["[DNT] Light Effects Aura"] = {
1264170,
},
["Nalorakk's Aid"] = {
1266516,
1266571,
1266572,
1290025,
},
["I.M.P. Mug"] = {
1264174,
},
["Chewing on a Bone"] = {
1264180,
},
["Overloading..."] = {
1264537,
1264629,
},
["[DNT] Extra Control Metal"] = {
1264201,
},
["[DNT] Confessor Revik Cosmetic"] = {
1264204,
},
["[DNT] Spear Transmog"] = {
1264207,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Say Something (Hufton)"] = {
1264210,
},
["11.0 Delves - Fungarians01 - V04 - Lil Leacher: Spawn Spell (Hufton)"] = {
1264211,
},
["[DNT] Glade of Walking Memories Visionstone"] = {
1264214,
},
["[DNT] Veilroot Clearing Visionstone"] = {
1264216,
},
["[DNT] Verdant Sepulcher Visionstone"] = {
1264219,
},
["Siphoning Bite"] = {
1264222,
},
["Begin Despawn"] = {
1264224,
},
["Deadly Reach"] = {
1264235,
},
["[DNT] I'm a Cradenza"] = {
1264239,
},
["Eldritch Protection"] = {
1264240,
1284604,
1324100,
},
["Alpha Out"] = {
1264242,
},
["[DNT]Shadow Orb Stalker Visual"] = {
1264247,
},
["[DNT] Spawn Fish Waves"] = {
1264254,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger A (Hufton)"] = {
1264260,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger B (Hufton)"] = {
1264262,
},
["Fling Chair"] = {
1264310,
1264315,
1264320,
},
["11.2 Delves - Fungarians01 - V04 - Teleporter: Area Trigger E (Hufton)"] = {
1264268,
},
["Legacy of the Lifebinder"] = {
1264269,
},
["[DNT] Purchase"] = {
1264271,
},
["[DNT] Defense Choice - Ping Defense"] = {
1264275,
1264276,
1264277,
1264278,
},
["[DNT] Torentia Ravine Cosmetic"] = {
1264283,
},
["Gate of the Abyss"] = {
1264288,
1277359,
},
["Blight Smash"] = {
1264287,
},
["Modest Blessing of the Sly"] = {
1264302,
},
["Capybara's Vow of Vengeance"] = {
1264314,
1292164,
},
["Devastating Focus"] = {
1264330,
1277983,
},
["[DNT] Cosmetic Aura - Eagle Gylph (Green)"] = {
1264331,
},
["Dark Minion"] = {
1264345,
},
["Dance of Midnight"] = {
1264351,
1264405,
1264407,
1264506,
1264568,
},
["[DNT] Cosmetic Aura - Bear Gylph (Green)"] = {
1264358,
},
["[DNT] Cosmetic Aura - Lynx Gylph (Green)"] = {
1264360,
},
["[DNT] Cosmetic Aura - Dragonhawk Gylph (Green)"] = {
1264362,
},
["Get 'Em, Ick!"] = {
1264454,
1264508,
},
["Child-Like Spirit"] = {
1264373,
1264375,
1264410,
},
["Common Blessing of the Sly"] = {
1264399,
},
["Elder Spirit"] = {
1264406,
1264408,
},
["Hunter Spirit"] = {
1264411,
},
["Generous Blessing of the Sly"] = {
1264444,
},
["Lumbering Fixation"] = {
1264453,
1271797,
1280616,
1280618,
1280641,
},
["Warm Teak Dye"] = {
1264469,
1277207,
},
["[DNT] Severum Corpse Visual"] = {
1264470,
},
["Nearly Depleted"] = {
1264471,
},
["test (Hufton)"] = {
1264473,
},
["Photo Finisher"] = {
1264477,
1264726,
},
["Swap Seeker"] = {
1264493,
},
["Bypassing..."] = {
1264500,
1264624,
},
["Swap Seeker (Root)"] = {
1264509,
},
["Godly Venom"] = {
1264541,
},
["Maintain Summon - Wankani [DNT]"] = {
1264546,
1264547,
},
["[DNT] Level Up Houses - Cover"] = {
1264549,
},
["Rancid Rain"] = {
1264598,
1264723,
},
["[DNT] Disappearing Platform Object Summon"] = {
1264558,
},
["[DNT] Disappearing Platform"] = {
1264560,
},
["Molting Cinders"] = {
1264562,
1264563,
},
["Energy Barrier"] = {
1264564,
1264590,
1264594,
},
["Phoenix Cinders"] = {
1264565,
},
["Sunstrider Vessel"] = {
1264567,
},
["Conditional Emote - Meditate [DNT]"] = {
1264577,
},
["Use - Upper Body Only"] = {
1264580,
},
["Legends - Relic 07 - Ancient Visionstone - Dark Nights [DNT]"] = {
1264591,
},
["[DNT] Invisible Platform Nudge"] = {
1264596,
},
["[DNT] Platform Despawn Nudge Trigger"] = {
1264597,
},
["Displaced Reflection"] = {
1264603,
},
["Sylvan Beckoning"] = {
1264614,
1264680,
},
["Rock'em Sock'em Sentinel Gauntlets"] = {
1264616,
1264620,
1264981,
},
["Flag [DNT]"] = {
1264622,
},
["Goddess' Chosen"] = {
1264633,
},
["Displaced Self"] = {
1264638,
1266108,
1278250,
},
["Pan-GO-lin Time"] = {
1264648,
1264656,
1264982,
},
["[DNT] Twister Charge"] = {
1264654,
},
["Reactivating Orb"] = {
1270251,
},
["Reverse Cast Copy Weapons"] = {
1264669,
},
["Increase Blessing by 1 [DNT]"] = {
1264679,
},
["Vision VFX for Creatures in Vision [DNT]"] = {
1264682,
},
["Descending Skies"] = {
1264688,
},
["Natural Gift"] = {
1264691,
},
["Shadow Phalanx Cosmetic"] = {
1264701,
1264702,
1264703,
1264768,
},
["[DNT] Anim Replacement"] = {
1264706,
1265096,
1282568,
},
["[DNT] [TEST] Initial Decor Unlocked"] = {
1264707,
},
["[DNT] Remove Arcane Acrobatics"] = {
1264710,
},
["Dark Iron Dye"] = {
1264712,
1265112,
},
["Bone-White Dye"] = {
1264713,
},
["[DNT] Rescued Wankani Teleport in"] = {
1264714,
},
["Kirin Tor Violet Dye"] = {
1264715,
},
["Vortex Teal Dye"] = {
1264717,
},
["Cleverer Girl"] = {
1264718,
1264724,
1264978,
},
["Alliance Blue Dye"] = {
1264719,
},
["Lush Green Dye"] = {
1264720,
},
["Gold Dye"] = {
1264721,
1264760,
},
["Elwynn Pumpkin Dye"] = {
1264722,
},
["Firebloom Red Dye"] = {
1264725,
},
["Stormwell"] = {
1264762,
},
["AI Brain - Devouring Host - Spell Visual: ChannelCastDirected (Hufton)"] = {
1264763,
},
["[DNT] Aggro LT"] = {
1264766,
},
["Tarnished Mural"] = {
1264767,
},
["Dryad's Dance"] = {
1264776,
},
["Ancient Runestone"] = {
1264779,
},
["Lethal Barbs"] = {
1264781,
},
["Derelict Mural"] = {
1264784,
},
["Flag Tracking Quest - 93560"] = {
1264785,
},
["Forgotten Mural"] = {
1264786,
},
["A Frayed Scroll"] = {
1264789,
},
["Wyvern's Gaze"] = {
1264792,
},
["Hoof and Blade"] = {
1264797,
},
["Channel: Hold Amani Skewer [DNT]"] = {
1264798,
},
["Death Knight Frost 12.0 Class Set 4pc"] = {
1269322,
},
["Death Knight Unholy 12.0 Class Set 4pc"] = {
1271195,
},
["Demon Hunter Havoc 12.0 Class Set 2pc"] = {
1264805,
},
["Demon Hunter Devourer 12.0 Class Set 4pc"] = {
1264882,
},
["Rescuing Ani"] = {
1264883,
1264884,
1264893,
},
["Obsidium Black Dye"] = {
1264885,
},
["Stormheim Grey Dye"] = {
1264886,
},
["Dusk Lily Grey Dye"] = {
1264889,
},
["Zephras Blue Dye"] = {
1264891,
},
["Midnight Blue Dye"] = {
1264894,
},
["Nazjatar Navy Dye"] = {
1264895,
},
["Hold Toy"] = {
1264896,
},
["Spirit of the Thicket"] = {
1264899,
},
["Moonlight Chakram"] = {
1264902,
1264946,
1266081,
},
["Radiant Edge"] = {
1264903,
},
["Twilight Requiem"] = {
1264904,
},
["Return to Village with Ani"] = {
1264908,
},
["Clone (Summon)"] = {
1264910,
},
["Basic Birch Dye"] = {
1264912,
1277205,
},
["Highland Birch Dye"] = {
1264913,
1277204,
},
["Highborne Marble Dye"] = {
1264914,
},
["[DNT] Dead Scar Notes"] = {
1264915,
},
["Mesquite Brown Dye"] = {
1264916,
1277209,
},
["[DNT] Dath'Remar Plaque"] = {
1264917,
},
["[DNT] Profane Research"] = {
1264918,
},
["[DNT] Hawkstrider Husbandry"] = {
1264919,
},
["Darkwood Dye"] = {
1264921,
1277215,
},
["[DNT]Void Gate"] = {
1264922,
},
["Pale Umber Dye"] = {
1264924,
1277208,
},
["Prop Hunt - Tutorial Chair Demo 01"] = {
1264925,
},
["Mahogany Dye"] = {
1264926,
1277206,
},
["Heartwood Dye"] = {
1264928,
1277210,
},
["[DNT] House Purchased with Tocho"] = {
1264932,
},
["[DNT] House Purchased with Lyssabel"] = {
1264935,
},
["Dark Gold Dye"] = {
1264936,
1265111,
},
["Earthen Brown Dye"] = {
1264938,
},
["Kodohide Brown Dye"] = {
1264940,
},
["Vol'dun Taupe Dye"] = {
1264942,
},
["Ratchet Rust Dye"] = {
1264944,
},
["Timbermaw Brown Dye"] = {
1264945,
},
["Earthroot Dye"] = {
1264950,
},
["Copper Dye"] = {
1264952,
1265114,
},
["Prop Hunt - Tutorial Chair Demo 02"] = {
1264953,
},
["Bronze Dye"] = {
1264954,
1265115,
},
["Kalimdor Sand Dye"] = {
1264955,
},
["Add Player Housing Reaction Dialog (DNT)"] = {
1264959,
1265023,
1270566,
1270575,
1270584,
1270596,
1270605,
1270607,
1270612,
1270613,
1270614,
1270615,
1274137,
1274143,
1274146,
1274149,
1274151,
1274154,
1274155,
1274157,
1274159,
1274162,
1275050,
1275538,
},
["Prop Hunt - Tutorial - Become a Chair 01"] = {
1264961,
},
["[DNT] Override Name"] = {
1264964,
1307591,
1320817,
1320818,
1320819,
1320820,
1320821,
1320822,
1320823,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard"] = {
1264977,
},
["Hex Gate"] = {
1265316,
},
["Withering Miasma"] = {
1264987,
},
["Ingenuity"] = {
1264992,
1265701,
1265702,
1265703,
1265704,
1265705,
1265706,
1265707,
1265708,
},
["Resourcefulness"] = {
1264993,
1265692,
1265693,
1265694,
1265695,
1265696,
1265697,
1265698,
1265699,
1265700,
},
["Deftness"] = {
1264996,
1265728,
1265729,
1265730,
},
["Artisan's Moxie"] = {
1264998,
1265812,
},
["Finesse"] = {
1265000,
1265720,
1265722,
1265723,
},
["Perception"] = {
1265001,
1265724,
1265725,
1265726,
1265727,
},
["Multicraft"] = {
1265004,
1265594,
1265599,
1265601,
1265602,
1265603,
1265604,
1265606,
1265607,
1265608,
},
["Skill"] = {
1265005,
1265006,
1265683,
1265684,
1265685,
1265686,
1265687,
1265688,
1265690,
1265691,
1265716,
1265717,
1265718,
1265719,
1265732,
},
["[DNT] Sheet Music"] = {
1265007,
},
["Prop Hunt - Tutorial - Become a Chair 02"] = {
1265010,
},
["Intersitial 02 Setup"] = {
1265017,
},
["Cosmic Hymn"] = {
1265019,
},
["12.0.5 Event - Prop Hunt - Prop - Clipboard (Despawn)"] = {
1265022,
},
["Test Spell 5 [DNT]"] = {
1265024,
1328505,
},
["[DNT] Bridge Active"] = {
1265029,
},
["Razor Sharp"] = {
1265052,
},
["Ironclaw Dye"] = {
1265077,
1265113,
},
["Silversage Green Dye"] = {
1265078,
},
["Un'Goro Green Dye"] = {
1265079,
},
["Dustwallow Green Dye"] = {
1265080,
},
["Gravemoss Green Dye"] = {
1265081,
},
["Grizzly Hills Green Dye"] = {
1265082,
},
["Netherstorm Fuchsia Dye"] = {
1265084,
},
["Void Violet Dye"] = {
1265085,
},
["Nightsong Lilac Dye"] = {
1265086,
},
["Arcwine Dye"] = {
1265087,
},
["Moonberry Amethyst Dye"] = {
1265088,
},
["Forsaken Plum Dye"] = {
1265089,
},
["Horde Red Dye"] = {
1265091,
},
["Gilnean Rose Dye"] = {
1265092,
1265121,
},
["Deep Mageroyal Red Dye"] = {
1265093,
1265122,
},
["Hinterlands Hickory Dye"] = {
1265094,
},
["Rain Poppy Red Dye"] = {
1265097,
},
["Emerald Dreaming Dye"] = {
1265098,
},
["Stormsteel Dye"] = {
1265099,
1265116,
},
["Kul Tiran Steel Dye"] = {
1265100,
1265117,
},
["Tidesage Teal Dye"] = {
1265101,
},
["Pinewood Dye"] = {
1265102,
1277200,
},
["Holy Oak Tan Dye"] = {
1265103,
1277201,
},
["Zandalari Gold Dye"] = {
1265104,
1265119,
},
["Brass Dye"] = {
1265105,
1265120,
},
["Sandfury Yellow Dye"] = {
1265106,
},
["Sungrass Yellow Dye"] = {
1265107,
},
["[DNT] Decimus Flight Transform"] = {
1265108,
1265110,
},
["Savannah Gold Dye"] = {
1265109,
},
["[DNT] Shadow Smoke Eyes"] = {
1265118,
},
["Deciphering Dark Wisdom"] = {
1265125,
1267053,
1267061,
},
["Bring Me Another"] = {
1265129,
1265138,
1265141,
},
["Battle Lynx"] = {
1265130,
1265134,
},
["Vaelwing"] = {
1265131,
1265139,
1265146,
},
["Empty Barrel"] = {
1265133,
1265307,
1265351,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Door Interact (Hufton)"] = {
1265136,
},
["Visit House"] = {
1265142,
1271410,
1271411,
1271640,
},
["Ani Mounts Lynx [DNT]"] = {
1265149,
},
["Solar Charge"] = {
1265151,
1265155,
1265163,
1265172,
1265192,
1265262,
1265292,
},
["Decipher Dark Wisdom"] = {
1265158,
1267051,
1267052,
1267062,
},
["Ride Lynx"] = {
1265226,
},
["Ashen Horn of the Fallen Keeper"] = {
1265311,
1265312,
1265313,
},
["[DNT] Cosmetic Stun"] = {
1265318,
},
["Corespark State"] = {
1265321,
1265322,
1265324,
},
["Mire of Despair"] = {
1265325,
1265369,
},
["Desecrated Aura"] = {
1265327,
},
["[DNT] Cosmetic - Holding Drumstick"] = {
1265328,
},
["Breath of Halazzi"] = {
1265330,
},
["[DNT] Open Door"] = {
1265340,
1285435,
1285437,
1285441,
1285505,
1289975,
1289991,
},
["[DNT] Orweyna Unsealing"] = {
1265341,
},
["[dnt] Player In Exal Area Maintain Aura"] = {
1265344,
},
["FX - Helpers - VoidSpire - 01 - Topper - Aura - EZ"] = {
1265345,
},
["[DNT] Cosmetic - Eaglette on Head"] = {
1265346,
},
["Russula's Spear"] = {
1265347,
},
["[DNT] Mages Arrive Vignette"] = {
1265348,
1265350,
},
["Unquestionably Strong"] = {
1265353,
},
["Ragedrinker"] = {
1265356,
1265403,
},
["Rampaging Ruin"] = {
1265357,
1299944,
},
["Kill or Be Killed"] = {
1265361,
1265598,
1265600,
1265641,
1265645,
1265646,
},
["[DNT] Cosmetic - Rummaging Through Objects"] = {
1265366,
1265367,
},
["Consecrated Aura"] = {
1265371,
},
["Holding a Rock [DNT]"] = {
1265372,
},
["Boss Timeline Preview Spell"] = {
1265377,
1265388,
1265390,
1265392,
1265394,
1265396,
},
["Energy Intake"] = {
1265383,
1265405,
1265407,
1279966,
1287483,
1300737,
1300738,
},
["Implacable"] = {
1265385,
1265386,
1265387,
1298870,
},
["Enabled"] = {
1265393,
},
["Emerge [DNT]"] = {
1265411,
},
["Grace Period [DNT]"] = {
1265414,
},
["Start Conversations [DNT]"] = {
1265415,
},
["Boss Timeline Preview Spell Loop"] = {
1265417,
},
["Note of Despair"] = {
1265418,
1265469,
1265584,
},
["Dirge of Despair"] = {
1265422,
1266638,
},
["Discordant Beam"] = {
1265464,
1266481,
1266490,
1267142,
},
["Cataloging Vehicle"] = {
1265428,
},
["Teleport to Start (2.5s Delay) [DNT]"] = {
1265430,
1266094,
1284705,
},
["Teleport to Start (Instant) [DNT]"] = {
1265460,
1266309,
},
["KC: At or Above 50% Bar Fill - Conditional [DNT]"] = {
1265466,
},
["At or Above 50% Bar Fill - Tracker [DNT]"] = {
1265467,
},
["Halazzi's Fury"] = {
1265479,
1301600,
},
["[DNT] Talking Head: ZA Scenario C3 S1"] = {
1265480,
},
["Nature's Bloodthirst"] = {
1265481,
},
["[DNT] Cancel Vehicle Aura"] = {
1265483,
},
["[DNT] Add \"Go Home\" Need"] = {
1265486,
},
["Spirit Flay"] = {
1265488,
1265501,
},
["[DNT] Add \"Close Up Shop\" need / advert"] = {
1265489,
},
["Skipping Oathstone"] = {
1265494,
},
["[DNT] Cosmetic - Ball & Chain (Inherit Alpha/Visuals)"] = {
1265498,
},
["[DNT] Force Reaction - Murlocs are Ambient"] = {
1265502,
},
["Grim Chorus"] = {
1265504,
1265505,
1265512,
1265519,
},
["[DNT] Attack Aura"] = {
1265507,
},
["Permafrost Bauble"] = {
1265517,
},
["Assist Summoning"] = {
1265524,
},
["PH: Prop Hunt - 2 players"] = {
1265526,
},
["Claim Essence"] = {
1265533,
1265535,
1267126,
1267135,
},
["Trapping"] = {
1265538,
1265552,
1265553,
1265554,
1265555,
},
["Unending Misery"] = {
1265543,
},
["Predator Rush"] = {
1265544,
},
["Port Back to Silvermoon"] = {
1265546,
},
["Thrill of Blood"] = {
1265547,
},
["KC: Summoning Complete [DNT]"] = {
1265548,
},
["Brought to Light"] = {
1265549,
},
["[DNT] Add Sit Advert"] = {
1265550,
},
["Stealing the Stash"] = {
1265562,
},
["Soulchained"] = {
1265563,
},
["[DNT]Arcane Hands"] = {
1265564,
},
["Relic-Taker's Courage"] = {
1265565,
},
["A Restless Soul"] = {
1265566,
},
["[DNT]Fire Orbs"] = {
1265567,
},
["[DNT] Dummy Aura, Bear"] = {
1265571,
},
["[DNT] Dummy Aura, Lynx"] = {
1265572,
},
["[DNT] Dummy Aura, Eagle"] = {
1265573,
},
["[DNT]Pyromancer Staff"] = {
1265576,
},
["[DNT] Brain Channel - Sleep Upper (5 mins/movement breaks)"] = {
1265592,
},
["[DNT] Brain Channel - Drink Coffee (5 mins/movement breaks)"] = {
1265596,
},
["Wisps"] = {
1265624,
1265885,
},
["[DNT] Void Portal Beam"] = {
1265638,
1265642,
1265643,
},
["Stunning Monologue"] = {
1265644,
},
["Empowering Altar"] = {
1265648,
1266357,
1277676,
},
["Artisan Alchemist's Moxie"] = {
1265667,
},
["Artisan Blacksmith's Moxie"] = {
1265668,
},
["Artisan Enchanter's Moxie"] = {
1265669,
},
["Artisan Engineer's Moxie"] = {
1265670,
},
["Artisan Jewelcrafter's Moxie"] = {
1265671,
},
["Artisan Leatherworker's Moxie"] = {
1265672,
},
["Artisan Scribe's Moxie"] = {
1265673,
},
["Artisan Tailor's Moxie"] = {
1265674,
},
["[DNT] Ooze Missile"] = {
1265747,
},
["[DNT] Advert: On The Roof"] = {
1265748,
},
["Summon: Nether Ray [DNT]"] = {
1265749,
1265752,
1266280,
1266281,
1266282,
1266283,
},
["[DNT] Sniping"] = {
1265750,
},
["[DNT] Brain Channel - Sweep Floor (short)"] = {
1265754,
},
["[DNT] Add \"To Sweep\" Need"] = {
1265755,
},
["[DNT] Move to Turret"] = {
1265758,
},
["Leaving Ritual"] = {
1265761,
},
["Credit Area Trigger Visual [DNT]"] = {
1265762,
},
["Rootstride"] = {
1265764,
},
["A Little Light(bloom) Gardening"] = {
1265773,
},
["Eyes of Antenorian"] = {
1265777,
},
["Frozen In Place"] = {
1265778,
},
["Leaving Ritual Site"] = {
1265782,
},
["Sanctum's Edict: Kill"] = {
1265783,
},
["Implacable Strikes"] = {
1265787,
1265795,
},
["Curse of Exhaustion [NYI]"] = {
1265797,
},
["Blight of Weakness"] = {
1265799,
},
["Tempered Steel"] = {
1265800,
},
["Frequent Traveler"] = {
1265801,
1271712,
},
["Gorefiend's Avarice [NYI]"] = {
1265803,
},
["Umbral Plume"] = {
1265808,
},
["Infernal Beneficiary"] = {
1265810,
},
["Foul Mouth"] = {
1265813,
},
["Artisan Herbalist's Moxie"] = {
1265814,
},
["Artisan Miner's Moxie"] = {
1265815,
},
["Improved Mortal Coil"] = {
1265816,
},
["Artisan Skinner's Moxie"] = {
1265817,
},
["Vengeful Beast"] = {
1265818,
},
["Decrease Blessing by 1 [DNT]"] = {
1265821,
},
["[DNT] Void Power Credit - T1"] = {
1265824,
1265837,
},
["[DNT] Void Essence Tracker"] = {
1265827,
},
["Arcane Arteries"] = {
1265829,
},
["[DNT] Void Power Credit - T2"] = {
1265838,
1265846,
},
["[DNT] Flower Bloom Trigger"] = {
1265845,
},
["Blossoming"] = {
1265852,
},
["Empower Altar"] = {
1265853,
},
["[DNT] Summon Beach Chair"] = {
1265858,
},
["Frigid Resolve"] = {
1265859,
},
["Frigid Hunger"] = {
1265860,
},
["Gravedigger"] = {
1265861,
1265862,
1265863,
1265935,
1279356,
},
["[DNT] Kill Credit: Fallow Altar"] = {
1265865,
},
["Plague Infusion"] = {
1265869,
},
["[DNT] Altar Name Override"] = {
1265870,
},
["[DNT] Hover Anim Replacement"] = {
1265874,
},
["[DNT] Inside Area Emberdawn"] = {
1265898,
},
["Suspend Demon"] = {
1265900,
},
["Spellfists"] = {
1265910,
1265912,
1265914,
},
["[dnt] Channel: Fire Beam to Target"] = {
1265917,
},
["Scoundrel Strike"] = {
1265918,
},
["Cosmetic - Attack1H (Target Hit)"] = {
1265923,
},
["Reclaimed Spirit"] = {
1265928,
},
["Flayed Spirit"] = {
1265929,
},
["Palmed Bullets"] = {
1265931,
},
["Deathly Blows"] = {
1265932,
},
["[DNT] Combine"] = {
1265934,
},
["Enchant Decoy"] = {
1265936,
},
["[dnt] Shadow Stuns Nearby Trolls"] = {
1265937,
},
["Flourishing Stride"] = {
1265942,
1265943,
},
["Telogrus Rift - Wrap Up [DNT]"] = {
1265944,
},
["Let Terror Reign"] = {
1265949,
},
["Banner of Lore"] = {
1265951,
},
["Potent Powder"] = {
1265952,
},
["Raging Spirits"] = {
1265962,
1266022,
1266023,
},
["Ride or Die!"] = {
1265959,
},
["Snap Out Of It!"] = {
1265965,
},
["Awaken the Ancient of Lore"] = {
1265966,
},
["Enchanted Decoy"] = {
1265967,
},
["Throw Ingredients"] = {
1265970,
1265972,
},
["Unholy Armaments"] = {
1265971,
},
["Nalorakk Smash"] = {
1265974,
1266053,
1266054,
},
["Enchanted Retaliation"] = {
1265976,
},
["[DNT] Remove Need after 5 sec- Setup Shop"] = {
1265986,
},
["[DNT] Remove Need- Setup Shop"] = {
1265987,
},
["Open L'ura's Door Conversation V2"] = {
1265988,
},
["Essence Well"] = {
1265993,
},
["[DNT]L'ura's Shield"] = {
1265995,
},
["[DNT]Alleria Jump Charge"] = {
1265998,
},
["Siphon Void"] = {
1266000,
},
["Symphony of the Eternal Night"] = {
1266004,
1266005,
1266006,
},
["[DNT] Altars Empowered"] = {
1266010,
},
["Thorn Tangle"] = {
1266013,
},
["[DNT] Baby Grovecrawler Interact"] = {
1266018,
},
["Alnmoth Swarm"] = {
1266020,
1266342,
},
["[dnt] Missiles to targets"] = {
1266039,
1266264,
},
["[DNT] Void Jelly Ping"] = {
1266041,
},
["Infuse Fel Magic"] = {
1266043,
1266052,
},
["12.0 Devourer - LLS - Q04a/Q04b - Start Event Send [DNT]"] = {
1266051,
},
["[DNT] Radooni - Spears"] = {
1266055,
},
["Stalk and Strike"] = {
1266069,
},
["Root of War destroyed"] = {
1266071,
},
["Heal Modifiers"] = {
1266076,
},
["Baby Grovecrawler"] = {
1266080,
},
["Spawning Warbud"] = {
1266087,
},
["[DNT] First Area Complete"] = {
1266093,
1284584,
},
["[DNT] Second Area Complete"] = {
1266095,
},
["[DNT] Trigger Convo for Unowned Plot"] = {
1266097,
},
["Reassuring..."] = {
1266098,
},
["Uprooting"] = {
1266106,
},
["Displacement Portal"] = {
1266117,
},
["[dnt] On approach start convo"] = {
1266118,
},
["[DNT] Spectral Slash Immunity"] = {
1266120,
},
["[DNT] Phase Extension"] = {
1266136,
},
["Regenerative Speed"] = {
1266139,
},
["Cosmetic - Pandaren Drink PA Gourd - Sit Ground"] = {
1266140,
},
["Eating Soup NO SOUND"] = {
1266144,
},
["Surrendering to the Hunt"] = {
1266149,
},
["Curse of Inevitability"] = {
1266153,
1266154,
},
["[DNT] 20s to full Energy"] = {
1266157,
},
["Awakening the Ancient of War"] = {
1266161,
},
["Surrendering to War"] = {
1266172,
},
["Surrendering to the Flame"] = {
1266173,
},
["Surrendering to Victory"] = {
1266174,
},
["[DNT] Loa Barrier Impact"] = {
1266177,
},
["Pangolin"] = {
1266184,
},
["[DNT] Lorewalking Teleport to Base - Elves End"] = {
1266187,
},
["Tearing"] = {
1266190,
},
["Lynx"] = {
1266197,
},
["Battle Tenders"] = {
1266206,
1266215,
1266239,
},
["Twilight's Call"] = {
1266213,
},
["Forced Evolution"] = {
1266217,
1266218,
},
["[DNT] Teleport + Dissolve Cosmetic"] = {
1266225,
1272899,
},
["[DNT] HVT"] = {
1266228,
},
["Lightbloom Sprouts"] = {
1266230,
},
["[DNT] Flak Missile 01"] = {
1266233,
},
["[DNT] Flak Missile 02"] = {
1266236,
},
["Freight Explosion"] = {
1266250,
},
["[DNT] Flak Missile 03"] = {
1266242,
},
["Displaced Sunwhisker"] = {
1266243,
},
["[DNT] Third Area Complete"] = {
1266244,
},
["Blossomed"] = {
1266247,
},
["Weakened Gravity"] = {
1266252,
},
["[DNT] Phantom Despawn Ping"] = {
1266256,
},
["Heaven's Glaive"] = {
1266591,
},
["[DNT] Stormarion Supplies Cosmetic"] = {
1266258,
},
["[DNT] Bubbles Jr Jump"] = {
1266260,
},
["Awakening the Ancient Protector"] = {
1266261,
},
["[DNT] Bubbles Trigger Stalker Aura"] = {
1266262,
},
["[DNT][No need sound]Shark edge glow"] = {
1266263,
},
["[DNT] Enemy Glow"] = {
1266265,
},
["[DNT] Summon Entity"] = {
1266266,
},
["[dnt] Shadow Channeling / Precast"] = {
1266269,
},
["Skybridge Air Defense (DNT)"] = {
1266279,
},
["[DNT] Summon Picker"] = {
1266278,
},
["[DNT] Entity"] = {
1266284,
},
["Focused Ire"] = {
1266296,
},
["Rogue Power Bar (Cosmetic)"] = {
1266297,
},
["[DNT][have water visual]Water"] = {
1266298,
},
["Fanatical Inspiration"] = {
1266299,
},
["Fanatically Inspired"] = {
1266300,
},
["[dnt] Spell Barrier"] = {
1266310,
},
["[DNT] Bubbles Jr Teleport"] = {
1266311,
},
["[DNT][No visual] Inside land no Bite"] = {
1266312,
},
["Burn It Out"] = {
1266316,
1266618,
},
["[DNT]Alleria Blasts Door"] = {
1266317,
},
["Unfettered"] = {
1266318,
},
["Feral Assault"] = {
1266319,
1266321,
},
["Repelling Thorns"] = {
1266320,
1266322,
},
["Rung [DNT]"] = {
1266323,
},
["Remorseless"] = {
1266328,
},
["Soul Splitter"] = {
1266330,
},
["Echoing Voidburst"] = {
1266338,
},
["[DNT] Prop Hunt: Spellbreaker Outfit"] = {
1266335,
},
["Claim Spirits"] = {
1266848,
},
["Ankle Rip"] = {
1266343,
},
["Fungal Mallet"] = {
1266347,
},
["Singularity Coils"] = {
1266351,
1266354,
1266355,
},
["[DNT] Prop Hunt: Remove  Outfit"] = {
1266356,
},
["[DNT] Prop Hunt: Spellbreaker Aura"] = {
1266360,
},
["The Cradle - Boundary Catcher - Caught 01 - Start of the Set [DNT]"] = {
1266361,
},
["The Cradle - Boundary Catcher - Caught 02 - Fade to White"] = {
1266362,
},
["The Cradle - Boundary Catcher - Caught 03 - Teleport [DNT]"] = {
1266363,
},
["[DNT] Prop Hunt: Mage-Hunter Aura"] = {
1266365,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit"] = {
1266367,
},
["[DNT] Bubbles Splash"] = {
1266368,
},
["Eagle"] = {
1266371,
},
["[DNT] Prop Hunt: Arcane Ranger Aura"] = {
1266376,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit"] = {
1266377,
},
["Loa Winds"] = {
1266379,
},
["[DNT] Bubbles Jr RP Event"] = {
1266384,
},
["Increase Ingredient Count by 1 + Roll Another Task [DNT]"] = {
1266385,
},
["Skullhunt"] = {
1266390,
1266391,
1266396,
},
["AI Cast AoE 8 yd in front of caster"] = {
1266392,
},
["Permanent Feign Death (Desaturate, Necro Dissolve)"] = {
1266393,
},
["Anasterian's Book of Law"] = {
1266400,
1266410,
},
["Grabbed!"] = {
1266402,
1266409,
1266466,
1266506,
1266519,
1266525,
1277195,
1284127,
},
["Nullify Oath"] = {
1266405,
},
["Time Flies"] = {
1266406,
1266411,
1266414,
1266415,
1266528,
1277281,
1277283,
1277286,
1277291,
},
["[DNT]Cosmic LT Murloc powerful"] = {
1266408,
},
["[DNT] Conduit FX"] = {
1266418,
1266421,
1266432,
1266433,
},
["Reset Ingredient Count [DNT]"] = {
1266419,
},
["Complete Ingredients Task - Cast All [DNT]"] = {
1266420,
},
["See Anasterian's Book of Law"] = {
1266423,
},
["Increase Blessing by 5 [DNT]"] = {
1266434,
},
["[DNT]Dissolve In"] = {
1266445,
},
["[DNT]Portal Visual"] = {
1266446,
},
["[DNT]Boss 2 Visual Channel"] = {
1266447,
1266448,
},
["[DNT]Void Hunter Death Missiles"] = {
1266452,
1266454,
1266455,
},
["[DNT] Ritual Circle Drawing - 02"] = {
1266458,
},
["[DNT] Ritual Circle Drawing - 03"] = {
1266460,
},
["[DNT] Ritual Circle Drawing 02"] = {
1266461,
},
["[DNT] Ritual Circle Drawing 03"] = {
1266462,
},
["[DNT] Ritual Circle Complete Visual"] = {
1266465,
},
["[DNT] Void Bombardment"] = {
1266469,
},
["Presenting the Crown"] = {
1266470,
},
["Finish"] = {
1266472,
},
["Flanking Spear"] = {
1266480,
1266485,
1267183,
1267186,
1267200,
},
["[DNT] Cosmetic Summoning"] = {
1266482,
},
["Summoning Complete [DNT]"] = {
1266487,
},
["The Summoning"] = {
1266489,
},
["Wind Trap"] = {
1266491,
},
["Wings of Wrath"] = {
1266493,
},
["Soul Cleanse"] = {
1266496,
1266617,
},
["First In, Last Out"] = {
1266497,
1266619,
},
["Blessing Increase to Taplist [DNT]"] = {
1266504,
},
["Egg"] = {
1266507,
1290738,
},
["[dnt] Idago dressing"] = {
1266518,
},
["[DNT] Flag Decor Tracking"] = {
1266522,
},
["Loa Burns"] = {
1266523,
},
["Predator's Speed"] = {
1266524,
},
["[DNT] Sniper Scope Visual"] = {
1266539,
1266540,
},
["Kaheti Predator's Assortment"] = {
1266541,
},
["12.0.5 Prop Hunt - Silvermoon SW - LFG NPC - Battlefield - (Group Finder LFG)"] = {
1266547,
},
["Cheer for Ani... Again!"] = {
1266551,
},
["Drake Kebab Platter"] = {
1266555,
},
["Cheer Ani On - O2 - EAB - [DNT]"] = {
1266556,
},
["PH: Prop Hunt - ANY players"] = {
1266557,
},
["Mushan Dumpling Stack"] = {
1266563,
},
["[DNT] Summon Sparring Partner"] = {
1266564,
},
["Anim Replace - Force Walk Var 1"] = {
1266577,
},
["[DNT] Cancel Sparring Partner Aura"] = {
1266589,
},
["Prop Hunt - Tutorial - Become a Chair 00"] = {
1266594,
},
["Worldsoul Fade"] = {
1266596,
},
["[DNT] Zul'jan Speaks"] = {
1266601,
},
["Jan'alai Burns"] = {
1266602,
},
["Dawnslayer's Dance"] = {
1266603,
1266607,
1266609,
},
["Housing - Camera (DNT)"] = {
1266605,
1266606,
},
["Wind Serpent"] = {
1266610,
},
["Adding Fragments"] = {
1266611,
},
["Unblessed"] = {
1266612,
},
["Has Dagger"] = {
1266630,
1266635,
},
["[DNT] Zul'jan Clue"] = {
1266631,
},
["[DNT] Egg Clue"] = {
1266632,
},
["[DNT] Village Clue"] = {
1266633,
},
["[DNT] Create Dagger"] = {
1266634,
},
["[DNT] Push Loot and Raise Dagger"] = {
1266637,
},
["Shattering Shot"] = {
1266643,
1266649,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking"] = {
1266645,
},
["[DNT] Brain Channel - Standing, Inspecting, Thinking (Short)"] = {
1266646,
},
["Maella's Stormarion Core"] = {
1266654,
},
["[DNT] Create Cores"] = {
1266655,
},
["[DNT] Void Mortar"] = {
1266657,
1266658,
1278083,
1278084,
},
["Take Soul"] = {
1266673,
},
["Fuel Ritual"] = {
1266674,
},
["Fish Missle"] = {
1266678,
},
["Forgotten Spirit"] = {
1266679,
1266688,
},
["Prop Hunt - Quest Choice - Spellbreaker"] = {
1266689,
},
["Sunwell Egg"] = {
1266695,
1266798,
1266807,
},
["[DNT] 11.2.7 Housing - Sound Squisher - Game Object - RTPC Aura"] = {
1266699,
1277476,
1282270,
},
["Alnscorned Manifestation"] = {
1266701,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lever: Despawn Invis Wall (Hufton)"] = {
1266705,
},
["Enchanted Tutorial Decoy Found"] = {
1266707,
},
["Enchanted Tutorial Decoy"] = {
1266708,
},
["Fearful Ritual Mask"] = {
1266710,
},
["Mirrored Rend"] = {
1266713,
1271955,
1282791,
},
["Silent Sanctuary"] = {
1266719,
1266720,
},
["Clear Skies"] = {
1266721,
},
["Stillstep Coil"] = {
1266733,
},
["Back to Waiting Room (Root)"] = {
1266737,
},
["Vital Clarity"] = {
1266748,
},
["[DNT] Carry Box"] = {
1266750,
},
["Congratulations"] = {
1266755,
},
["Roars"] = {
1266759,
},
["Song"] = {
1266760,
},
["Melancholy"] = {
1266761,
},
["Spiritually Exhausted"] = {
1266775,
},
["Void Imagery"] = {
1266776,
},
["Equip Glaive - Leona as Trainer [DNT]"] = {
1266788,
},
["Through the Felvine"] = {
1266799,
},
["Alzzin's Iniquity"] = {
1266803,
},
["Devil Fruit"] = {
1266805,
},
["Mist Caller"] = {
1266811,
},
["RP Chat Bubble on Liadrin [DNT]"] = {
1266813,
},
["Death Defiance"] = {
1266818,
},
["Death Notes"] = {
1266819,
},
["Gathering Light"] = {
1266820,
1296952,
},
["Blistereel Boar"] = {
1266826,
},
["Chisel Work [DNT]"] = {
1266829,
},
["Voidlight Infusion"] = {
1266839,
},
["Hasten Doom"] = {
1266843,
1266844,
},
["Decrease Blessing by 5 [DNT]"] = {
1266863,
},
["Uneasily Opening..."] = {
1266864,
1266867,
},
["Overwhelming Shadows"] = {
1266883,
},
["Taking treasures away"] = {
1266895,
},
["[DNT] Harmony"] = {
1266949,
},
["[DNT] Discord"] = {
1266950,
},
["[DNT] Cheat"] = {
1266951,
},
["[DNT] Begin"] = {
1266952,
},
["[DNT] Next"] = {
1266953,
1266954,
},
["Critical Boon"] = {
1266965,
},
["Boon of Haste"] = {
1266966,
},
["Boon of Mastery"] = {
1266967,
},
["[DNT] Secret"] = {
1266968,
},
["Boon of Versatility"] = {
1266969,
},
["Boon of Power"] = {
1279753,
},
["Arcane Launch"] = {
1266981,
},
["Ghostly Scream"] = {
1266989,
},
["Salvaged Salvo"] = {
1266994,
1266996,
1266999,
},
["Bursting Tentacles"] = {
1267001,
1267013,
},
["[DNT] Razorgrin Hop"] = {
1267006,
},
["Potion Tray [DNT]"] = {
1267015,
},
["Stormstream Totem"] = {
1267016,
1267089,
1267093,
1267120,
},
["Decimus' Blessing"] = {
1267017,
},
["[DNT] Bonus Larg Material"] = {
1267022,
},
["[DNT] Necro Buff Visible"] = {
1267023,
},
["[DNT] Abandon Vehicle - Self"] = {
1267025,
},
["Call The Grove"] = {
1267029,
},
["Boon of Vitality"] = {
1279750,
},
["[DNT] Large traveler trigger controller"] = {
1267037,
},
["Boon of Fortitude"] = {
1279751,
},
["Crimson Blessing"] = {
1267041,
},
["Conditional Emote - Wind Channel [DNT]"] = {
1267054,
},
["Sentinel's Blessing"] = {
1267055,
1267063,
1268669,
},
["[DNT] Health Bar Aura A"] = {
1267083,
},
["[DNT] Health Bar Aura A, Stack Decrease"] = {
1267092,
},
["Shine Torch"] = {
1267094,
1267095,
},
["[DNT] Health Bar Aura B"] = {
1267101,
},
["[DNT] Health Bar Aura B, Stack Decrease"] = {
1267102,
},
["Brown Dye Pigment"] = {
1267108,
1269235,
},
["Conditional Emote - Loot [DNT]"] = {
1267116,
},
["Breath of Jan'alai"] = {
1267123,
1273040,
1275804,
1288314,
},
["Unusually-Sized Parasite"] = {
1267125,
},
["Uplift Spirit - Ping Whirlwind [DNT]"] = {
1267128,
},
["Uplift Spirit"] = {
1267129,
},
["Uplifting Spirit"] = {
1267131,
},
["Suppression [DNT]"] = {
1267132,
},
["Doom Slam"] = {
1267136,
1267137,
1267138,
},
["Uplifted Spirit Name Override [DNT]"] = {
1267144,
},
["Uplifting Spirit Jump to Dest [DNT]"] = {
1267147,
},
["[DNT] Teleporting"] = {
1267148,
1267153,
},
["Parked"] = {
1267149,
},
["[DNT] Summon Bunny"] = {
1267150,
},
["PLACEHOLDER"] = {
1267157,
},
["Necrotic Strikes"] = {
1267161,
},
["Sporebloom"] = {
1267162,
1267173,
1267185,
1267188,
1267197,
1267223,
1269271,
1270086,
1270089,
1277383,
1286094,
1286097,
1286318,
1286320,
},
["[DNT] Dissolve In/Out"] = {
1267175,
1285199,
},
["Event Push + Visual [DNT]"] = {
1267177,
},
["[dnt] A Voice Inside: Voidcaster Ping Cosmo Corpses"] = {
1267179,
},
["Toxic Stiletto"] = {
1267182,
},
["[DNT] Randomizer: Set 3 DataElements"] = {
1267187,
},
["[DNT]Shock cosmic Anim"] = {
1267190,
},
["Voidclaw Rampage"] = {
1267191,
1267196,
},
["Glory of the Vanguard"] = {
1267203,
1267211,
1267215,
1307639,
},
["Strike from Above"] = {
1267206,
},
["Quick Fingers"] = {
1267210,
},
["Uplifted Spirit Apply Area Trigger [DNT]"] = {
1267214,
},
["Danger Sense"] = {
1267220,
},
["Shade Cleave"] = {
1267225,
1267227,
},
["[DNT]Shark eat the murloc"] = {
1267310,
},
["Mirrored Strikes"] = {
1267744,
},
["Deepening Temptation"] = {
1268058,
},
["Clear all Tasks [DNT]"] = {
1268366,
},
["Increase Blessing by 10 [DNT]"] = {
1268404,
},
["Burst Shot"] = {
1268660,
1269076,
1269078,
},
["Black Dye Pigment"] = {
1268662,
1269228,
},
["Enraged Renewal"] = {
1268663,
},
["Pigment Projector"] = {
1268664,
1268675,
1268683,
},
["[DNT] Locked"] = {
1268665,
},
["Holding"] = {
1268667,
},
["Pigment Powerslide"] = {
1268668,
},
["Sentinel's Halo"] = {
1268672,
},
["[DNT] Collision Sphere"] = {
1268676,
},
["Veiled Blessing"] = {
1268677,
1268680,
1268681,
1268682,
},
["[DNT] Wagon Seats"] = {
1268685,
},
["[DNT] Decay Ent Cosmetic Belch"] = {
1268692,
1268694,
},
["[DNT] Double Charge Template"] = {
1268697,
1268714,
1268744,
1269080,
},
["Alnmoth Storm"] = {
1268699,
1268898,
1268933,
1268986,
1269338,
1279971,
1279972,
1283713,
1283717,
1283993,
},
["Zul'jarra's Aid"] = {
1268700,
},
["[DNT][No Visual]Check all adds die or not"] = {
1268701,
},
["Masterful Call"] = {
1268705,
},
["[DNT] Enter Public Transit vehicle"] = {
1268706,
},
["Diabolic Oculi"] = {
1268709,
},
["Looks That Kill"] = {
1268713,
},
["Mind's Eyes"] = {
1268716,
},
["[DNT] Cosmetic Rutaani BREATH Beam Channel"] = {
1268727,
},
["Task Complete - TT01 [DNT]"] = {
1268747,
},
["Unsafe"] = {
1268749,
},
["Soul Power Begins to Accumulate [DNT]"] = {
1268752,
},
["Spirit Explosion and Projectile Send [DNT]"] = {
1268760,
},
["White Dye Pigment"] = {
1268770,
1269227,
},
["[DNT] The Pale Eye VFX"] = {
1268771,
},
["Shade Bound"] = {
1268772,
},
["Pocket Mushroom Jump Pad"] = {
1268782,
},
["[DNT] Void Supplies Cosmetic"] = {
1268783,
},
["Channeling Strength"] = {
1268784,
},
["Emperor's Elixir"] = {
1268807,
},
["[DNT] Prop Hunt - Barker Transform - Chair"] = {
1268811,
},
["[dnt] Void Precast and Missiles"] = {
1268814,
},
["Misty Coalescence"] = {
1268817,
},
["[dnt] 12.0 Z4 - Local 07 - Q03 - Periodic Missiles"] = {
1268820,
},
["(DNT) World Quests and Capstones"] = {
1268823,
},
["Skywall [DNT]"] = {
1268824,
},
["Eredar Customization"] = {
1268825,
},
["Allied Races"] = {
1268829,
},
["(DNT) Arcantina"] = {
1268830,
},
["Ballista Visual (DNT)"] = {
1268833,
},
["(DNT) Housing"] = {
1268834,
},
["[DNT] Destroy Weapon Cosmetic"] = {
1268836,
},
["Collect Hearthlight Armillary"] = {
1268846,
},
["[DNT] Destroy PortalCosmetic"] = {
1268869,
},
["[DNT] Trigger Blocker"] = {
1268872,
},
["[DNT] Precast Initiated Post-Cast Idle"] = {
1268874,
},
["[DNT] Memory 01 Active"] = {
1268878,
},
["[DNT] Kill Credit - Recharging Totem"] = {
1268882,
},
["Manifested Avarice"] = {
1268884,
},
["KCP: Collect Tools [DNT]"] = {
1268888,
},
["Shared Vessel"] = {
1268889,
},
["Scent of the Void"] = {
1268891,
},
["KCP: Collect Spare Wood [DNT]"] = {
1268893,
},
["Pulling Supplies"] = {
1268895,
1268923,
},
["[DNT] Kill Credit - Conversation"] = {
1268899,
},
["[DNT] Cosmetic Flamethrower Ready"] = {
1268910,
},
["[DNT] Memory 02 Active"] = {
1268912,
},
["[DNT] Memory 03 Active"] = {
1268914,
},
["[DNT] Memory 04 Active"] = {
1268915,
},
["Void Pylon"] = {
1268928,
},
["Cosmic Screech"] = {
1270341,
},
["Supply Pull Complete"] = {
1268962,
},
["[DNT] Summon Dancer"] = {
1268966,
1268967,
},
["[DNT] Hide Helm"] = {
1268980,
1268981,
},
["Blue Dye Pigment"] = {
1268984,
1269226,
},
["Green Dye Pigment"] = {
1268985,
1269230,
},
["Yellow Dye Pigment"] = {
1268989,
1269234,
},
["Orange Dye Pigment"] = {
1268993,
1269233,
},
["Red Dye Pigment"] = {
1268998,
1269229,
},
["Teal Dye Pigment"] = {
1268999,
1269232,
},
["[DNT] Egg Aura"] = {
1269000,
},
["[DNT] Kill Credit to Pilot"] = {
1269004,
},
["Ride to the Isle of Fangs"] = {
1269005,
1269051,
1269053,
1269065,
},
["[DNT] Put up the tent"] = {
1269006,
},
["Entering the Flames"] = {
1269007,
},
["Regurgitate Young"] = {
1269038,
1269040,
},
["Hearty Vilebranch Stew"] = {
1269056,
1269118,
},
["Purple Dye Pigment"] = {
1269057,
1269231,
},
["[DNT] Glow FX"] = {
1269068,
},
["Blessing of a Second Chance"] = {
1269069,
1269073,
1269074,
1269291,
},
["[DNT] Village Aura"] = {
1269070,
},
["Decrease Blessing by 10 [DNT]"] = {
1269077,
},
["[DNT] Bombing Jelly Ping"] = {
1269082,
},
["[DNT] Bombing Jellyfish Death"] = {
1269084,
},
["[DNT] Double Charge Generic"] = {
1269113,
},
["[DNT] Notes Aura"] = {
1269116,
},
["[dnt] Boss holds elves in stun during combat"] = {
1269122,
},
["[DNT] Metal Orbit"] = {
1269130,
},
["[DNT] Teleport to Fall-Return"] = {
1269134,
},
["[DNT] Highlight Aura | Quest 93668 - Obj 467126"] = {
1269153,
},
["[dnt] Void Strangles Boss Elves"] = {
1269154,
},
["[dnt] Missiles from targets"] = {
1269156,
},
["[dnt] Elves self-cast combat stun"] = {
1269165,
},
["[DNT] Prop Hunt - Barker Transform - Chest"] = {
1269176,
},
["[DNT] Prop Hunt - Barker Transform - Brazier"] = {
1269180,
},
["[DNT] Prop Hunt - Barker Transform - Easel"] = {
1269182,
},
["[DNT] Prop Hunt - Barker Transform - Harp"] = {
1269184,
},
["Unshapeshifted"] = {
1269186,
},
["[DNT] Prop Hunt - Barker Transform - Stool"] = {
1269189,
},
["[DNT] Loa Blessing - Player Choice - ALPHA"] = {
1269191,
},
["[DNT] Prop Hunt - Barker Transform - Planter [Floating Green]"] = {
1269194,
},
["[DNT] Cancel Egg Aura"] = {
1269195,
},
["Necro Burst [DNT]"] = {
1269197,
},
["[DNT] Prop Hunt - Barker Transform - Bench"] = {
1269198,
},
["[DNT] Shadow Portal"] = {
1269206,
},
["Quest Campaign Turn in Bang"] = {
1269208,
},
["[DNT] Shadow Portal - State"] = {
1269213,
},
["Root Balm"] = {
1269219,
},
["AI Brain - Twilights Blade - Spell Visual: ChannelCastDirected [both hands] (Hufton)"] = {
1269269,
},
["Fel Steps"] = {
1269276,
},
["A Gnawing Void of Curiosity"] = {
1269281,
1269994,
},
["[DNT] In Proximity Trigger"] = {
1269288,
},
["PH: Prop Hunt - Battlefield - 2 players (1v1)"] = {
1269292,
},
["[DNT] Light Orb"] = {
1269303,
},
["Master of Warfare"] = {
1269306,
1269307,
1269314,
1269391,
1269394,
},
["Rampaging Berserker"] = {
1269308,
1269309,
1269310,
},
["Reanimate Victims"] = {
1269317,
1269318,
1269319,
},
["[DNT] Glow"] = {
1269329,
},
["Anim Replacement - New Drunk (No Run)"] = {
1269348,
},
["Sleepy Mandrake"] = {
1300722,
},
["Zul'jan's Protection"] = {
1269357,
},
["[DNT] Cancel Flamethrower Aura"] = {
1269363,
},
["Archmage Lan'dalock Random Emote - Laugh [DNT]"] = {
1269370,
},
["Archmage Lan'dalock Random Emote - No [DNT]"] = {
1269371,
},
["Archmage Lan'dalock Random Emote - Point [DNT]"] = {
1269372,
},
["Archmage Lan'dalock Random Emote - Question [DNT]"] = {
1269373,
},
["Archmage Lan'dalock Random Emote - Talk [DNT]"] = {
1269374,
},
["Archmage Lan'dalock Random Emote - Yes [DNT]"] = {
1269375,
},
["Hunter's Spirit"] = {
1269377,
},
["Temple End"] = {
1269390,
},
["[DNT] Tutorial Seeker Statue with Quest Highlight"] = {
1269392,
},
["[DNT]Blood Pool Visual Aura"] = {
1269393,
},
["Set Flag [DNT]"] = {
1269400,
1327854,
},
["[DNT] Zul'jan at Temple"] = {
1269402,
},
["Unset Flag [DNT]"] = {
1269403,
1285758,
},
["Necromantic Interrogation"] = {
1279241,
1300856,
},
["Tenacity of the Shul'ka"] = {
1269409,
},
["Might of the Sunwell Offensive"] = {
1269410,
},
["Sanctified Banner"] = {
1269411,
1269412,
1269416,
},
["[DNT] Paladin healing effort"] = {
1269414,
},
["Summon Void Elite"] = {
1269415,
},
["[DNT]Boss 3 Caster LT RP Spell"] = {
1269418,
},
["[DNT] Passenger Count"] = {
1269421,
},
["[DNT] Lower Passenger Count"] = {
1269422,
},
["[DNT] Accepting Passengers at Stop"] = {
1269423,
},
["[DNT] Head Empty"] = {
1269424,
1319195,
},
["[DNT] Reached Stop Ping"] = {
1269425,
},
["Fang's Puncture"] = {
1269430,
1279582,
1279799,
1280045,
1287459,
1287637,
},
["[DNT] I'm Busy (Manual Cancel)"] = {
1269431,
},
["[DNT] Liadrin Departs"] = {
1269432,
},
["Recent Necromancy"] = {
1269435,
},
["[DNT] Recently Traveled"] = {
1269437,
},
["Ping Dead Hexxer [DNT]"] = {
1269438,
},
["Interrogate Hexxer A [DNT]"] = {
1269439,
},
["[DNT] Akil'zon complete"] = {
1269440,
},
["KC: Hexxer Interrogated [DNT]"] = {
1269441,
},
["Sudden Betrayal"] = {
1269442,
},
["Enstrangling Roots"] = {
1269443,
},
["Interrogate Hexxer B [DNT]"] = {
1269444,
},
["Interrogate Hexxer C [DNT]"] = {
1269445,
},
["[DNT] Jan'alai complete"] = {
1269446,
},
["[DNT] Tent is Up"] = {
1269448,
},
["[DNT] Take down the tent"] = {
1269449,
},
["[DNT] Stop It"] = {
1269461,
},
["[DNT] Cancel Tokka  Aura"] = {
1269463,
},
["Midnight Angler's Grand Line"] = {
1269475,
},
["[DNT] Wagon Bot Aura (Razorwind Shores)"] = {
1269481,
},
["Channel: Necro Beam to Target"] = {
1269482,
},
["Cleanup After Cutscene EKK ZAK [DNT]"] = {
1269483,
},
["Play Scene EKK ZAK [DNT]"] = {
1269484,
},
["Beaten Up"] = {
1269486,
},
["Blue Water, Blue Sky"] = {
1275730,
},
["Post Teleport Actions [DNT]"] = {
1269490,
},
["KCP: Rootway Taken [DNT]"] = {
1269493,
1284457,
},
["Thunder Bluff Totem"] = {
1269495,
},
["Draenei Crystal Chandelier"] = {
1269496,
},
["Snowfall Tribe Scare-Totem"] = {
1269499,
},
["Kyrian Floating Lamp"] = {
1269502,
},
["Maldraxxian Runic Tablet"] = {
1269504,
},
["Gilnean Green Potion"] = {
1269506,
},
["[DNT] Malignant Portal"] = {
1269511,
1269513,
1269514,
1269515,
},
["Call of Lost Souls"] = {
1269512,
},
["Massive Freezing Trap"] = {
1269520,
},
["Gilnean Map"] = {
1269534,
},
["Gilnean Postbox"] = {
1269540,
},
["Esuritus"] = {
1269547,
},
["Scaled Twilight Mosaic"] = {
1269550,
},
["Midnight Milling"] = {
1269575,
},
["Volatile Phlegm"] = {
1269775,
},
["Dragonflight Timewalking Marker"] = {
1269594,
},
["Portal to Nagrand [DNT]"] = {
1269601,
},
["[DNT] Return Fixup"] = {
1269606,
},
["Send Q03 RP Event (DNT)"] = {
1269610,
},
["Sculpting"] = {
1279711,
1309606,
},
["Wild Guardian"] = {
1269614,
1269616,
1269617,
1269619,
1269658,
1270277,
},
["[DNT] Talking Head: ZA Scenario C2 S4"] = {
1269626,
},
["[DNT] 12FX Void Beam, Cosmic -> STATE_OMNI - Beam (MDE)"] = {
1269635,
1284416,
},
["Push Event [DNT]"] = {
1269644,
1269665,
1269666,
1269667,
},
["Ritual Potion"] = {
1269646,
},
["Ping Boars [DNT]"] = {
1269672,
},
["Personal Phase - Cleanup [DNT]"] = {
1269688,
},
["[DNT] Charter Signature Credit"] = {
1269717,
},
["Leyline Source"] = {
1269766,
},
["Rotate Interconnect"] = {
1269769,
},
["AI Brain - Time To Go Home (DNT)"] = {
1269771,
1297428,
},
["Fraying"] = {
1269773,
},
["Apply Key Trigger [DNT]"] = {
1269822,
},
["Lunging Terror"] = {
1269867,
1269870,
},
["[DNT] Material Creation - Health"] = {
1269880,
1269882,
1269883,
1269884,
1292124,
1292131,
},
["Diabolic Gaze"] = {
1269885,
1269886,
1269892,
},
["[DNT] Z1 Quest Complete"] = {
1269887,
},
["[DNT] Z2 Quest Complete"] = {
1269888,
},
["[DNT] Z3 Quest Complete"] = {
1269890,
},
["[DNT] Z4 Quest Complete"] = {
1269891,
},
["[DNT] Push"] = {
1269893,
},
["[DNT] Abyss Angler - Quest Complete"] = {
1269894,
},
["[DNT] Experience"] = {
1269928,
1318067,
},
["Anomalies Marker"] = {
1269939,
},
["Wind Channel [DNT]"] = {
1269946,
},
["[DNT] Creature - Self Ping"] = {
1269950,
},
["Tehd Summon Spell"] = {
1269954,
},
["Myth Maker's Slash of Color"] = {
1269961,
},
["Akil'zon Blows"] = {
1269969,
},
["[DNT] Dance Region 01"] = {
1269970,
},
["[DNT] Achievement: Blood Elf Transmog"] = {
1269971,
},
["Bone Bridge"] = {
1269980,
1270093,
},
["[DNT] Dance Region 03"] = {
1270010,
},
["Grasp of the Cosmos"] = {
1270013,
},
["Dispelled Anomaly [DNT]"] = {
1270043,
},
["The Barrier Descends"] = {
1270063,
},
["12.0 Petalwing - Perch"] = {
1270074,
},
["Revealing Shockwave"] = {
1270088,
},
["Umbric's Slow Fall"] = {
1270095,
},
["Liadrin's Assistance"] = {
1270096,
1270097,
},
["Wishing Coins"] = {
1270101,
1270103,
},
["Portal to Danger"] = {
1270126,
},
["Unstable Arcane Spark"] = {
1270166,
1285713,
},
["Fancy Dress"] = {
1270171,
},
["Clear and Finish Quest (DNT)"] = {
1270172,
},
["Azerothian Preference"] = {
1270181,
},
["Tehd & Marius Wrap Up"] = {
1270192,
},
["Kaldorei Protector's Adornment"] = {
1270193,
},
["Slayer's Rise Quest"] = {
1270194,
},
["Collect Medium Square Room"] = {
1270196,
},
["Collect Large Octagon Room"] = {
1270198,
},
["[DNT] Decorating - Disable All the Things - Fixture Editor"] = {
1270200,
},
["(DNT) Saltheril's Soiree"] = {
1270204,
},
["(DNT) Abundance"] = {
1270207,
},
["(DNT) Legends of the Haranir"] = {
1270208,
},
["(DNT) Stormarion Assault"] = {
1270209,
},
["AI Brain - Kobolds - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270234,
},
["[DNT] Charging Pylon"] = {
1270240,
},
["Savage Puncture"] = {
1270248,
},
["[DNT] Pylon Missle"] = {
1270256,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable + EmoteTalk (Hufton)"] = {
1270259,
},
["Crippling Paralysis"] = {
1270264,
},
["AI Brain - Generic - NPCs Interact: Initiator Behavior (Hufton)"] = {
1270266,
},
["Cosmetic - Haranir - WABarrelWalk Carry - 11WE_WILDELVES_STORAGE_SACK05 [DNT]"] = {
1270271,
},
["Reenactment"] = {
1270273,
1286127,
1286323,
1287420,
1287471,
},
["Eye Slash"] = {
1270276,
},
["[DNT] Harandir Ghost Effect - Friendly"] = {
1270280,
},
["Reanimate Dead"] = {
1270281,
1270282,
1270283,
},
["Cosmic Void Shell [DNT]"] = {
1270288,
},
["Abundance test - aura"] = {
1270289,
},
["Void Split"] = {
1270290,
},
["Reclaimation Device"] = {
1270298,
},
["Void Clone Despawn [DNT]"] = {
1270303,
},
["(DNT) Delves"] = {
1270307,
},
["(DNT) Prey"] = {
1270308,
},
["Heritage of the Wandering Isle"] = {
1270310,
},
["Return from Home"] = {
1270311,
},
["Minor Glamour of Coins"] = {
1270333,
},
["Dark Ranger Customization"] = {
1270347,
},
["Forsaken Champion's Attire"] = {
1270348,
},
["Instinctive Imbuements"] = {
1270350,
},
["Heritage of the Darkspear"] = {
1270355,
},
["Sealing Orb"] = {
1270357,
1270391,
1270392,
1270393,
},
["[DNT] Send Event Hannan Flies"] = {
1270379,
},
["Disruptive Ozone"] = {
1270398,
},
["Summon Riverscale [DNT]"] = {
1270399,
1270402,
},
["[DNT] Summon Holy Creep Area Trigger"] = {
1270404,
},
["[DNT] Summon Holy Creep Area Triggers"] = {
1270405,
},
["Peerless Blade"] = {
1270413,
1270414,
1270416,
},
["Leona's Void \"Ink\" Collection"] = {
1270423,
},
["Void Vitae Collection"] = {
1270424,
},
["12.0 Z3 - REUSE [DNT]"] = {
1270425,
},
["[DNT] Transition with Conv"] = {
1270437,
1270527,
1270558,
1271893,
},
["Untethered Rage"] = {
1270444,
1270448,
1270449,
1270476,
},
["Ancestral Influence"] = {
1270446,
},
["Windspeaker"] = {
1270447,
},
["Mystic Knowledge"] = {
1270450,
1270453,
},
["Stone Spikes"] = {
1270471,
1270813,
1305950,
1321488,
1321844,
1321847,
},
["[DNT]Ball Duration Visual Aura"] = {
1270458,
},
["Darkmaster's Mystical Brazier"] = {
1270459,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected (Hufton)"] = {
1270472,
},
["[DNT] Akil'zon Name Change - If Player Hasn't complete Quest"] = {
1270477,
},
["Da Strongest Potion"] = {
1270480,
},
["[DNT]Schedule Counter"] = {
1270485,
},
["Harvested Already! [DNT]"] = {
1270486,
},
["AI Brain - Nerubians - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1270488,
},
["Cosmetic - Haranir - CrateHold Upper Body Carry - 11WE_WildElves_Cooking_Bucket01 [DNT]"] = {
1270489,
},
["[DNT] Ping Steward - Guardian Version"] = {
1270495,
},
["[DNT] Override Spell 1"] = {
1270499,
1270508,
},
["[DNT] Override Spell 2"] = {
1270500,
},
["[DNT] Override Spell 3"] = {
1270501,
},
["[DNT] Override Spell 4"] = {
1270502,
},
["[DNT] Override Spell 5"] = {
1270503,
},
["[DNT] Override Spell 6"] = {
1270504,
},
["Alchemical Reaction"] = {
1270506,
},
["[DNT] Spell Override Test"] = {
1270507,
},
["Beseech Spirit"] = {
1270510,
},
["Vengeful Shade"] = {
1270541,
1270542,
},
["Placing Tribute"] = {
1270545,
},
["Ping Cauldron Bunny [DNT]"] = {
1270549,
},
["Stew Burst"] = {
1270555,
},
["Take Cover!"] = {
1270561,
},
["Vengeful Brand"] = {
1270588,
},
["[DNT] Prop Hunt - Match Quest - Warboard"] = {
1270570,
},
["Post Quest [DNT]"] = {
1270581,
},
["Rampancy"] = {
1270586,
},
["Increase Blessing by 3 [DNT]"] = {
1270587,
},
["Conversation: Finished [DNT]"] = {
1270589,
},
["[DNT] Transition Conv Only"] = {
1270591,
},
["Patient Custodian"] = {
1270592,
},
["KCtP: Tribute Placed [DNT]"] = {
1270594,
},
["[DNT] Give Quest"] = {
1270595,
1270597,
1270598,
1270661,
1270666,
1270667,
},
["Ping Cauldron Ghosts [DNT]"] = {
1270599,
},
["Tranquil Tea"] = {
1270621,
},
["[DNT] House Denied Repeat Suppression"] = {
1270622,
},
["Carry Mirror"] = {
1270637,
1270639,
1270640,
},
["Fel Contraband"] = {
1270638,
},
["Ask Turn In Fish"] = {
1270649,
},
["AI Brain - Nerubians - Spell Visual: ChannelCastDirected, Right Hand (Hufton)"] = {
1270654,
},
["Turn In Fish"] = {
1270655,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Prev"] = {
1270662,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Next"] = {
1270663,
},
["Mirror Shine"] = {
1270665,
},
["Cage Suppression"] = {
1270668,
},
["[DNT] PvP Match Participation"] = {
1270679,
},
["12.0.5 Event - Prop Hunt - Tagged Hider - Exit"] = {
1270682,
},
["Kill Passenger 1"] = {
1270687,
},
["GENERIC - Adding a Curio to your collection"] = {
1270688,
},
["Conversation: Riverscale [DNT]"] = {
1270694,
},
["[DNT] Talent Tree - Create Trait Config"] = {
1270696,
},
["Malformed Barrier"] = {
1270697,
},
["Curse Surge - Immunity Aura Cancelled [DNT]"] = {
1270700,
1270775,
},
["Gorefiend's Avarice"] = {
1270701,
},
["Celeritous Conclusion"] = {
1270710,
1270843,
1270846,
},
["Violent Euphoria"] = {
1270717,
1270731,
},
["Deadly Focus"] = {
1270718,
},
["[DNT] Prop Hunt - Match Quest - Warboard 2"] = {
1270726,
},
["Drop Mirror"] = {
1270732,
},
["Cosmic Grasp"] = {
1270735,
1271457,
1271470,
1271471,
},
["Stolen Key"] = {
1270736,
},
["Forward Positions"] = {
1270737,
},
["{DNT} cancel stolen key"] = {
1270738,
},
["Defense Network"] = {
1270741,
},
["Wings of the Void"] = {
1270742,
},
["Venomous Shaping"] = {
1270743,
1290345,
},
["Prey: Hard Difficulty"] = {
1270744,
},
["Prey: Nightmare Difficulty"] = {
1270745,
},
["Stunning Howl"] = {
1270764,
},
["Astalor's Guile"] = {
1270768,
},
["Shield of Command"] = {
1270776,
},
["[dnt] Void UseStanding"] = {
1270787,
},
["[DNT] Misplaced Unit Despawn Timer (1 min)"] = {
1270792,
},
["[DNT] In Turn-in Area"] = {
1270793,
},
["Shadow Nexus"] = {
1270801,
1270806,
1270807,
1276086,
1276092,
},
["[DNT] Research Console Quest Currency"] = {
1270815,
1270816,
1283085,
},
["Void Ink Collection [DNT]"] = {
1270817,
1271062,
},
["[DNT] Cosmetic - Void Explosion Self"] = {
1270821,
},
["Improved Spellsteal"] = {
1270827,
},
["Intercession Player Check [DNT]"] = {
1270831,
},
["Schedule Off"] = {
1270833,
},
["Well-Lit Incontinental Couch"] = {
1270836,
},
["Schedule Phase 01"] = {
1270837,
},
["[DNT] Incapacitate Jaz'di"] = {
1270838,
},
["Collect Daylight Circle Room"] = {
1270839,
},
["[DNT] Magnetic Re-pull Cooldown"] = {
1270844,
},
["Mana Confluence"] = {
1270845,
},
["Improved Remove Curse"] = {
1270847,
},
["Vibes"] = {
1270849,
},
["[DNT] Consecutive Bounce Count"] = {
1270864,
},
["Captured Thoughts"] = {
1270872,
},
["Silver Covenant Arrives at Silvermoon"] = {
1270874,
1270880,
},
["Begrudged Soldier"] = {
1270876,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Spellbreaker"] = {
1270877,
},
["Midnight: Journey's End (Season 1)"] = {
1270883,
},
["Expel Poison"] = {
1270885,
},
["Collapsing Convergence"] = {
1270908,
},
["Venom-Crazed"] = {
1311121,
1311122,
},
["Relic 04 - The Echoless Flame located - Cave Entrance POI Marker Controller [DNT]"] = {
1270897,
},
["Eternal Hunt"] = {
1270898,
1270900,
1270901,
1271092,
},
["Pull Check"] = {
1270902,
},
["Decrease Blessing by 10 - Self-Resurrect [DNT]"] = {
1270909,
},
["Silver Covenant Launch"] = {
1270911,
},
["Dak'zor's Aid"] = {
1270917,
1270920,
},
["[DNT]Ignition"] = {
1270919,
},
["Voidscar Arena Portal"] = {
1270939,
},
["Boundary Exlcusion [DNT]"] = {
1270945,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteWork (Hufton)"] = {
1270955,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ Cannibalize (Hufton)"] = {
1270956,
},
["Void Post Defense"] = {
1270959,
},
["Relic 04 - Containment Ward Beam from Bunny [DNT]"] = {
1270960,
},
["Deliver Weapon"] = {
1270962,
1270963,
1270964,
1270965,
},
["[DNT] Dragon Pillar Spawn"] = {
1270972,
},
["Q04A Collect Complete - Q04B Not Complete"] = {
1270973,
},
["Teleport and Kill Credit [DNT]"] = {
1270974,
1270988,
},
["Sunfire Trappings"] = {
1270977,
},
["Twilight Divergence"] = {
1270980,
1270981,
1270982,
},
["Sunfire Temerity"] = {
1270985,
1285051,
},
["Ping Self for Q04A Actions Options"] = {
1270989,
},
["Q04A Collect Complete - Q04B Complete or Ready to Turn In"] = {
1270991,
},
["Hold the Line!"] = {
1270994,
},
["Ping Self for Q04B Actions Options"] = {
1270996,
},
["Q04B Collect Complete - Q04A Complete or Ready to Turn In"] = {
1270997,
},
["Q04B Collect Complete - Q04A Not Complete"] = {
1270999,
},
["Arcane Beacon"] = {
1271003,
},
["Spawn Leyline Focuser"] = {
1271005,
1271021,
},
["Relic 04 - Containment Ward Beam from Morta'ka Clone [DNT]"] = {
1271006,
},
["[DNT] Voidwalker Transform VFX"] = {
1271015,
},
["Seek Deliverance"] = {
1271016,
},
["[DNT] Player Immune"] = {
1271018,
},
["[DNT] Player Immune Ends"] = {
1271022,
},
["Exit Harrower Form"] = {
1271027,
},
["Launch Hakkar Delay"] = {
1271056,
},
["Launch Hakkar"] = {
1271057,
1271058,
},
["AI Brain - Lightbloom - AIBehavior - Category: Rest (Hufton)"] = {
1271064,
},
["Netherstorm Endeavor [DNT]"] = {
1271068,
},
["Niffen Endeavor [DNT]"] = {
1271069,
},
["Divine Overload"] = {
1271077,
},
["Explosive Crash"] = {
1271083,
},
["Void Infusion 1"] = {
1271082,
},
["Void Infusion 2"] = {
1271085,
},
["Captured?"] = {
1271086,
},
["Void Infusion 3"] = {
1271087,
},
["Void Infusion 4"] = {
1271088,
},
["[DNT] Catchable Fish - Invis Aura"] = {
1271089,
},
["Grinding Claws"] = {
1271099,
},
["Debilitating Roar"] = {
1271101,
},
["Earthen Accord"] = {
1271104,
},
["Meditative Focus"] = {
1271105,
},
["[DNT] Quest Boss Kill Credit to Taplist"] = {
1271109,
},
["Fabled Let Me Solo Him: Nullaeus"] = {
1271114,
1284796,
},
["Tiny Roar"] = {
1271121,
},
["[DNT] Cancel Auras - Fish Caught"] = {
1271139,
},
["Empowered Eye Beam"] = {
1271144,
},
["Root Stride"] = {
1321053,
},
["Void Stun"] = {
1271169,
},
["Shadowed Emergence"] = {
1271172,
1271202,
1271208,
},
["Voidfused Rager Spawn"] = {
1271184,
},
["Voidfused Rager"] = {
1271189,
},
["Void Gorge"] = {
1271194,
},
["[DNT] Chasing Kill Thief"] = {
1271203,
1271204,
},
["Tuckered Out"] = {
1271205,
},
["Star Cascade"] = {
1271206,
},
["[DNT] Create Hawkstrider"] = {
1271212,
},
["Malfunctioning Energy Generator"] = {
1271231,
},
["Malfunctioning Shield Module"] = {
1271237,
},
["Malfunctioning Repair Unit"] = {
1271240,
},
["Start Achievement"] = {
1271242,
},
["Mighty Knockback"] = {
1271260,
},
["Penumbral Swell"] = {
1271261,
},
["[DNT] Teleport to Facing"] = {
1271263,
},
["Quick Polymorph: Sheep"] = {
1271265,
},
["Delayed Ask a Question"] = {
1271267,
},
["Hungry Search"] = {
1271283,
1291444,
1291458,
},
["Priest Response"] = {
1271284,
},
["Generic  Response"] = {
1271285,
},
["Warlock + Demon Hunter Response"] = {
1271287,
},
["[DNT] Unlearn"] = {
1271292,
},
["AI Brain - Generic - Spell Visual: Scavenge w/ EmoteEat (Hufton)"] = {
1271293,
},
["Paladin Response"] = {
1271295,
},
["Evoker Response"] = {
1271296,
},
["Ritual Concoction"] = {
1271298,
},
["Enlist"] = {
1271304,
},
["Bask in Moonlight"] = {
1271305,
},
["Resign"] = {
1271306,
1271990,
},
["Beam to Portal 2"] = {
1271310,
},
["Beam to Portal 3 [DNT]"] = {
1271311,
},
["Beam to Portal 4 [DNT]"] = {
1271313,
},
["Gift of Eternus: Protector"] = {
1271318,
},
["Primal Bloodbath"] = {
1271323,
1271326,
1271329,
1271331,
1271332,
1271340,
1271353,
1271359,
1271361,
1271362,
1271391,
1271397,
},
["Gift of Eternus: Slayer"] = {
1271324,
},
["Gift of Eternus: Savior"] = {
1271325,
},
["[Do Not Translate ] Play Scene"] = {
1271333,
},
["Force Hover and Loc Facing [DNT]"] = {
1271369,
},
["Intercession Available"] = {
1271374,
},
["Masterwork: Bulwark"] = {
1271383,
},
["Battle Resurrection Highlight"] = {
1271390,
1271398,
1271400,
},
["[DNT] Dissolve Out Slow"] = {
1271392,
},
["[DNT] Channel: Arcane Beam to Target"] = {
1271401,
1286900,
},
["[DNT] Arcantina Key"] = {
1271405,
},
["Start Arator's Journey"] = {
1271406,
},
["Void Hammer"] = {
1271409,
},
["[DNT] Tutorial Quest Complete"] = {
1271415,
},
["Amplified Rush"] = {
1271431,
},
["Unlock Normal [DNT]"] = {
1271434,
},
["Masterwork: Weapon"] = {
1271436,
},
["[DNT] Kneel"] = {
1271437,
},
["Unlock Hard [DNT]"] = {
1271440,
},
["Unlock Nightmare [DNT]"] = {
1271442,
},
["Tutorial Personal Phase [DNT]"] = {
1271444,
},
["Conditioned Fighting Visual"] = {
1271448,
1271452,
1271462,
},
["Choke Guard"] = {
1271449,
1303809,
},
["Unlock [DNT]"] = {
1271453,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Nullifier"] = {
1271455,
},
["12.0.5 Event - Prop Hunt - Achievements - Tag as Class - Arcane Ranger"] = {
1271456,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min"] = {
1271459,
},
["[DNT] Alpha Only - Skip Abundance Tutorial"] = {
1271460,
},
["Hunt Table Controller [DNT]"] = {
1271464,
},
["Reflection of Radiance"] = {
1271466,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min"] = {
1271467,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Last Hider [AWARD]"] = {
1271472,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Drop Found Without Tagged"] = {
1271473,
},
["[DNT] 12.0.5 Event - Prop Hunt - Achievements - Hider - One 1 minute without being tagged [AWARD]"] = {
1271475,
},
["12.0.5 Event - Prop Hunt - Achievements - Vendor - Buy Everything"] = {
1271476,
},
["Void Fog [DNT]"] = {
1271480,
},
["Tyrannical"] = {
1271524,
},
["Xal'atath's Guile"] = {
1271525,
},
["TEST - Underwater Walking"] = {
1271536,
},
["Burn Incense"] = {
1271538,
1271548,
},
["AI Brain - TwilightsBlade - Spell Visual: ChannelCastOmniUp (Hufton)"] = {
1271539,
},
["Limb from Limb"] = {
1271540,
},
["Breath Meter - 5%"] = {
1271541,
1271542,
1271544,
},
["Warding Incense"] = {
1271545,
},
["[DNT] 12.0 Dungeon - Voidscar Arena - Sound Squisher"] = {
1271546,
},
["20 Energy on Melee Hit [DNT]"] = {
1271550,
1271551,
},
["Resounding Strike"] = {
1271553,
},
["[DNT]Void Armor"] = {
1271568,
},
["[DNT] Vendors Visited - 04a"] = {
1271570,
},
["[DNT] Vendors Visited - 04b"] = {
1271571,
},
["[DNT] Vendors Visited - 04c"] = {
1271576,
},
["[DNT] Vendors Visited - Cover"] = {
1271578,
},
["Void-Addled Corpse"] = {
1271583,
},
["[DNT] Ancient Tablet"] = {
1271584,
},
["[DNT] Vendor - Horde - Cover"] = {
1271588,
},
["[DNT] Vendor - Alliance - Cover"] = {
1271592,
},
["[DNT] Abandoned Telecope"] = {
1271596,
},
["[DNT]Just for Make Timeline good"] = {
1271598,
},
["[DNT] Ansurek Defeat Scene"] = {
1271599,
},
["[DNT]Void"] = {
1271616,
1271627,
1271628,
1271629,
1271630,
1271631,
1271634,
},
["AI Brain - Generic - NPCs Interact: Set Partner Variable (Hufton)"] = {
1271621,
},
["[DNT] Tainted Page"] = {
1271622,
},
["[DNT] Shadowgraft Harness"] = {
1271625,
},
["AI Brain - Generic - NPCs Interact: Sparring (Hufton)"] = {
1271626,
},
["Phase-Lost Credenza"] = {
1271633,
},
["Twin Claw"] = {
1271635,
1271636,
1271657,
},
["[DNT] Ribbon, Medium"] = {
1271651,
},
["Parting Snare"] = {
1271661,
1271662,
1271671,
1271692,
},
["Ping Campaign Decimus"] = {
1271669,
1271752,
},
["War Mode Checked"] = {
1271673,
1271675,
},
["Madcap Redcap"] = {
1287298,
},
["Let Fly!"] = {
1271682,
},
["Snowworn"] = {
1271683,
},
["Calm Hawkstrider"] = {
1271685,
},
["Cosmetic - Talk Set, Upper [DNT]"] = {
1271700,
1271701,
},
["12.0.5 Event - Prop Hunt - ADMIN"] = {
1271706,
},
["Decipher Runes"] = {
1271713,
1271714,
},
["Rune of Anchoring"] = {
1271737,
},
["Reflux"] = {
1271740,
},
["Whirlwind Cleave"] = {
1271744,
},
["Devour Agony"] = {
1271745,
1271746,
},
["Entropic Rain"] = {
1271747,
1271751,
1281952,
},
["Earsplitting Roar"] = {
1271755,
},
["Cosmic Swing"] = {
1271769,
},
["diver test"] = {
1271772,
},
["Carry Crab Bowl"] = {
1271776,
1271780,
},
["Skies of Pa'ku"] = {
1271778,
},
["[DNT] Port to Dornogal"] = {
1271779,
},
["Play RTC: CH 5 Q04 Zul'jarra Is Healed (LQM)"] = {
1271801,
},
["Void-Crazed Crawler"] = {
1271804,
},
["[DNT] Break Stun"] = {
1271805,
},
["[DNT] Phase-Lost Furniture Pickup Ping"] = {
1271811,
},
["[DNT] Housing - Tutorial - 05 - Accept"] = {
1271812,
},
["[DNT] Housing - Tutorial - 05 - Complete"] = {
1271813,
},
["AI Brain - Generic - NPCs Interact: Sparring TEST (Hufton)"] = {
1271815,
},
["Light in the Dark"] = {
1271817,
1271896,
1271934,
},
["Slayer's Rise"] = {
1271821,
1271822,
},
["Set Partner Var TEST (Hufton)"] = {
1271837,
},
["Exacerbating Wounds"] = {
1271839,
},
["Mycomancer's Hearthspore"] = {
1286908,
1286909,
1286989,
1286990,
1286991,
1286993,
},
["AI Brain - Generic - NPCs Interact - Sparring: One-handed (Hufton)"] = {
1271869,
},
["[DNT] Generic Smoke Screen Aura"] = {
1271872,
},
["[DNT] Port to Silvermoon"] = {
1271884,
},
["Necromancy - Transform Invisible, Uninteractable on Periodic Trigger (JBO)"] = {
1271885,
1287867,
},
["[DNT] Skip Last Housing Tutorial"] = {
1271886,
1282156,
},
["[DNT] [UNUSED]"] = {
1271888,
},
["[DNT] Teleport to Sunken Temple"] = {
1271889,
},
["[DNT] Bench Delay 3 seconds"] = {
1271890,
},
["[DNT] Phase-Lost Furniture Drop-off Ping"] = {
1271899,
},
["[DNT] Wrong Object Warning"] = {
1271902,
},
["Skyfury Highlight"] = {
1271904,
},
["[DNT] Housing - Tutorials - Push Back to Adventure"] = {
1271905,
},
["[DNT] Remove Object Aura"] = {
1271906,
},
["Arcane Intellect Highlight"] = {
1271907,
},
["Battle Shout Highlight"] = {
1271909,
},
["Mark of the Wild Highlight"] = {
1271910,
},
["Power Word: Fortitude Highlight"] = {
1271911,
},
["Blessing of the Bronze Highlight"] = {
1271912,
},
["Cleanup After Cutscene SFO [DNT]"] = {
1271916,
},
["[DNT] Turn-in Trigger: Cradenza"] = {
1271922,
},
["New Warrior Talent [NYI]"] = {
1271924,
},
["Javelineer"] = {
1271948,
1277104,
1277108,
},
["Start Foothold"] = {
1271965,
},
["Dominating Victory"] = {
1271970,
},
["Dominating Victory [DNT]"] = {
1271971,
},
["[DNT] Visibility"] = {
1271977,
1271979,
},
["Summon Delve Vendor"] = {
1271983,
1271984,
},
["Champion's Leap"] = {
1271985,
},
["Ren'dorei Projection"] = {
1271986,
},
["Slayer's Rise Exit - Remove War Mode Prompt"] = {
1271989,
1278112,
},
["Phase-Lost Pillow"] = {
1271991,
},
["Phase-Lost Cheese Platter"] = {
1271992,
},
["Phase-Lost Yard Flamingo"] = {
1271993,
},
["Phase-Lost Handmade Chair"] = {
1271994,
},
["Phase-Lost Cookpot"] = {
1271995,
},
["Phase-Lost Candelabra"] = {
1271996,
},
["Phase-Lost Journals"] = {
1271997,
},
["Phase-Lost Husband"] = {
1271998,
},
["[DNT] Turn-in Trigger: Pillow"] = {
1271999,
},
["Re-Weaving Untethered Objects"] = {
1272000,
},
["[DNT] Found Object Advert: Credenza"] = {
1272002,
},
["[DNT] Found Object Advert: Pillow"] = {
1272019,
},
["[DNT] Turn-in Trigger: Cheese Platter"] = {
1272022,
},
["[DNT] Turn-in Trigger: Lawn Flamingo"] = {
1272023,
},
["[DNT] Turn-in Trigger: Chair"] = {
1272024,
},
["[DNT] Turn-in Trigger: Cookpot"] = {
1272025,
},
["[DNT] Turn-in Trigger: Candelabra"] = {
1272026,
},
["[DNT] Turn-in Trigger: Books"] = {
1272027,
},
["[DNT] Turn-in Trigger: Husband"] = {
1272028,
},
["[DNT] Found Object Advert: Cheese Platter"] = {
1272029,
},
["[DNT] Found Object Advert: Lawn Flamingo"] = {
1272030,
},
["[DNT] Found Object Advert: Chair"] = {
1272031,
},
["[DNT] Found Object Advert: Cookpot"] = {
1272032,
},
["[DNT] Found Object Advert: Candelabra"] = {
1272033,
},
["[DNT] Found Object Advert: Books"] = {
1272034,
},
["[DNT] Found Object Advert: Husband"] = {
1272035,
},
["Ethereal Plumbing"] = {
1272036,
},
["Ethereal Technology"] = {
1272037,
},
["Betrayer's Blade"] = {
1272065,
1272080,
},
["12.0 Z3 - Legends - Relic 07 - Course Client Scene - Delayed Boss Whisper to Mount Up [DNT]"] = {
1272070,
},
["Thunderous Velocity"] = {
1272101,
},
["[DNT] Twilight Cultist Garb"] = {
1272103,
},
["Cunning Disguise"] = {
1272108,
},
["Fooled"] = {
1272110,
},
["[DNT] Scale for Void Assaults"] = {
1272111,
},
["Curse Surge 05 - Scenario Aura"] = {
1272121,
},
["Numbing Dagger"] = {
1272125,
},
["Paralyzing Concoction"] = {
1272142,
1272146,
},
["Play RTC: CH 5 Q07 Epilogue (LQM)"] = {
1272134,
},
["Quick Reload"] = {
1272136,
},
["[DNT] Remove Item - Complete"] = {
1272144,
},
["[DNT] Cancel Aura - Complete"] = {
1272145,
},
["12.0.5 Event - Prop Hunt - Label Bunny - CHEAT - Copy Prop"] = {
1272147,
},
["Boon of Speed"] = {
1279752,
},
["Bladecraft"] = {
1272153,
},
["Primal Surge"] = {
1272154,
},
["Snuff Candle"] = {
1272157,
},
["Universal Energy"] = {
1272175,
},
["Eccentro-Magic Pulse - Unpurchased"] = {
1272179,
},
["Make Decoy - Unpurchased"] = {
1272180,
},
["Enchant Decoy - Unpurchased"] = {
1272181,
},
["Partial Twilight Cultist Disguise"] = {
1272225,
1272226,
},
["Finalizing Disguise"] = {
1272227,
},
["Taking Cowl"] = {
1272228,
},
["[DNT] Remove From Untethered Space (Targeted)"] = {
1272249,
},
["[DNT] Remove House Hunting Time Out Auras"] = {
1272251,
},
["[DNT] One Time Gift of Gold"] = {
1272256,
},
["[DNT] Clear Auras - Complete"] = {
1272264,
},
["Mangling Claws"] = {
1272265,
},
["Holding Scoots"] = {
1272267,
},
["Exangusihate"] = {
1272269,
1272272,
1272297,
},
["Umbral Cloak"] = {
1272271,
1272582,
},
["PH: Prop Hunt - Battlefield - 20 players (4v4)"] = {
1272276,
},
["[DNT] Spawn Stolen Red Present - Tutorial Version"] = {
1272278,
},
["Giving Scoots Back"] = {
1272279,
},
["[DNT] Bonfire Used"] = {
1272281,
},
["[DNT] Present - Player Returning - Tutorial Interact"] = {
1272282,
},
["[DNT] Present - Present Stealer - Visual - Tutorial"] = {
1272286,
},
["[DNT] Present - Shader - Tutorial"] = {
1272288,
},
["Crunched"] = {
1272290,
},
["(DNT) Dungeons"] = {
1272292,
},
["(DNT) Raid"] = {
1272293,
},
["(DNT) World Boss"] = {
1272294,
},
["Light-Blessed Shield"] = {
1272298,
},
["Blessing of Potency"] = {
1272300,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 01 Jump Charge Dest Extended [DNT]"] = {
1272302,
},
["[DNT] Titanic Failsafe Scene"] = {
1272304,
},
["[DNT] Local Vehicle - Carrying on Back (Cradenza)"] = {
1272309,
},
["Necrotic Hover"] = {
1272314,
},
["Har'kuai Flavor - Haranir Youngling Puddle Jump - 02 Splash Visual [DNT]"] = {
1272316,
},
["Twilight Necromancy"] = {
1272319,
},
["AI Brain - Generic - Spell Visual: Sleep, 2 min"] = {
1272323,
},
["Primordial Froth"] = {
1272325,
1272344,
},
["test (hufton)"] = {
1272330,
},
["12.0.5 Event - Prop Hunt - Achievements - Seeker - Team Gets All Hiders < 2min | Timer - 02:02"] = {
1272341,
},
["[DNT] Cancel Convo and SAW In Progress Aura"] = {
1272348,
1272360,
},
["Blessing of Zeal"] = {
1272388,
},
["Blessing of Ori'kassi"] = {
1272351,
},
["Collect Large Square Room"] = {
1272357,
},
["[DNT] Run \"Time to Go Home\" after delay"] = {
1272361,
},
["[DNT] Time to Go Home"] = {
1272362,
},
["Blind Focus"] = {
1272364,
},
["Celestial Might"] = {
1272376,
},
["Stellar Warp"] = {
1272384,
1272458,
1279704,
1279705,
},
["Curse Surge 04 - Scenario Aura"] = {
1272385,
},
["Shocking Trident"] = {
1280256,
},
["Voided"] = {
1272410,
},
["[DNT] Local Vehicle - Carrying on Back (Husband)"] = {
1272414,
},
["Sunfire Spiral"] = {
1272415,
},
["Avatar of Retribution"] = {
1272426,
},
["Avatar of Wrath"] = {
1272427,
},
["Avatar of Protection"] = {
1272428,
},
["Ore Chunks"] = {
1272429,
1272433,
1275965,
1275967,
},
["Preparing Salts"] = {
1272438,
1273026,
},
["[DNT] Kill Credit: Helped Retrieve Objects"] = {
1272442,
},
["Root Self & Invis (Permanent)"] = {
1272445,
},
["Chi Transfer"] = {
1272452,
1272454,
},
["Volatile Instinct"] = {
1272453,
1272462,
},
["Spirit of the Mender"] = {
1272471,
},
["Holy Avatar"] = {
1272478,
1272489,
},
["Spawn Orb [DNT]"] = {
1272537,
},
["Valdrakken Wall Shelf"] = {
1272572,
},
["[DNT] Destroy Summoning Pylon Cosmetic"] = {
1272573,
},
["[DNT] Ping Reinforcements"] = {
1272574,
},
["Heart of the Forest Banner"] = {
1272575,
},
["Aspirant's Ringed Banner"] = {
1272578,
},
["Umbral Veil"] = {
1272579,
},
["Gilnean Spare Saddle"] = {
1272580,
},
["Dark and Stormy"] = {
1272583,
},
["Rolled Scarab Rug"] = {
1272588,
},
["[dnt] Q03 - salt ai cast trigger"] = {
1272589,
},
["Scrying Storms"] = {
1272592,
1280911,
1280912,
},
["Holy Fervor"] = {
1272609,
},
["[DNT] Gossip Cooldown Aura"] = {
1272610,
},
["[dnt] 12.0 Z1 - Q03 - Extra Action Button Aura (DAS)"] = {
1272612,
},
["Dalaran Sun Sconce"] = {
1272614,
},
["Clear Transmog Outfit"] = {
1272615,
1283375,
},
["Channel Anguish"] = {
1272616,
},
["Push Flier"] = {
1272650,
1291123,
},
["[DNT] Detect Invis - Quest Zone-Specific 1"] = {
1272661,
},
["Dalaran Sewer Gate"] = {
1272662,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Untagged - Full Round [MARKER]"] = {
1272663,
},
["Joybuzz's Joyful Wall of Trains"] = {
1272676,
},
["Weapon of Wind"] = {
1272678,
},
["Water Pull"] = {
1272679,
},
["Dungeon: Windrunner Spire"] = {
1272680,
},
["Martial Agility"] = {
1272685,
},
["Home Defense Gadget"] = {
1272688,
},
["Rending Tear"] = {
1272689,
1272726,
},
["Umbral Sight"] = {
1272691,
},
["[DNT] Umbral Sight - Distract"] = {
1272692,
},
["Zenith Stomp"] = {
1272694,
1291484,
},
["FX Testing - Enchant Visual [DNT]"] = {
1272695,
},
["Spirit of the Vindictive"] = {
1272699,
},
["Spirit of the Defender"] = {
1272700,
},
["[DNT] Misplaced Unit Despawn Timer (30 sec)"] = {
1272706,
},
["Resizable All-Purpose Gear"] = {
1272707,
},
["Channel: Shadow Necromancy Ball (With Pool) [DNT]"] = {
1272709,
},
["Glazed Sin'dorei Vial"] = {
1272712,
},
["Channel: Void Necro Hands [DNT]"] = {
1272714,
},
["Stranglekelp Sack"] = {
1272715,
},
["Reveal Cloaked Foes"] = {
1272717,
},
["Dungeon: Murder Row"] = {
1272718,
},
["Teach Taxi Nodes - Founders Point - (POC)"] = {
1272721,
1272943,
1272944,
},
["Shadow Council Torch"] = {
1272723,
},
["Teach Taxi Nodes - Razorwind Shores - (POC)"] = {
1272724,
},
["Dungeon: Magisters' Terrace"] = {
1272725,
},
["Dungeon: Maisara Caverns"] = {
1272727,
},
["Teach Taxi Nodes - Both Neighborhoods - (POC)"] = {
1272728,
},
["Dungeon: Den of Nalorakk"] = {
1272730,
},
["Dungeon: The Blinding Vale"] = {
1272731,
},
["[DNT] Launch Threshold Breadcrumb"] = {
1272732,
},
["[DNT] To Launch or Not to Launch Breadcrumb"] = {
1272733,
},
["Dungeon: Voidscar Arena"] = {
1272734,
},
["Dungeon: Nexus-Point Xenas"] = {
1272735,
},
["Housing Fixup Aura"] = {
1272741,
},
["Spawning"] = {
1272745,
},
["<DNT> Quest Credit"] = {
1272751,
1272752,
1272835,
1272839,
},
["Ward of Light"] = {
1272756,
1272769,
},
["(DNT) Battlegrounds"] = {
1272757,
},
["[DNT] On Your Plot"] = {
1272762,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Unfound - 1.5 min | Timer - 01:30"] = {
1272764,
},
["Wall 4 Trigger"] = {
1272768,
},
["Wall 1 Trigger"] = {
1272774,
},
["Tiger Fang"] = {
1272781,
},
["Venomous Ascension"] = {
1272782,
1272784,
},
["[DNT] AoE Un-Phase"] = {
1272783,
},
["[dnt] Anguish Channeling / Precast"] = {
1272786,
},
["[DNT] Talking Head: ZA Scenario C1 S3"] = {
1272788,
},
["Aura Farming"] = {
1272792,
},
["[dnt] 12.0 Z1 - Prey Linear - Q03 - Periodic Anguish at Paladin"] = {
1272797,
},
["[DNT] Talking Head: ZA Scenario C2 S2"] = {
1272798,
},
["[DNT] Talking Head: ZA Scenario C3 S4"] = {
1272799,
},
["[dnt] Q03 Periodic Anguish Missiles Aura"] = {
1272802,
},
["[DNT] Talking Head: ZA Scenario C4 S2"] = {
1272807,
},
["Light's Judgement"] = {
1272809,
1272810,
1272813,
1272814,
},
["+1000 Aura"] = {
1272811,
},
["Abyssal Burst"] = {
1272815,
},
["Captivated"] = {
1272816,
},
["+10000 Aura"] = {
1272833,
},
["Maximum Aura"] = {
1272834,
},
["-10000 Aura"] = {
1272841,
},
["Heritage of the Haranir"] = {
1272845,
},
["Alncrazed Rage"] = {
1272846,
},
["Initiator's Edge"] = {
1272849,
1272850,
},
["Normal Prey Kill Cleanup [DNT]"] = {
1272851,
},
["Medusa"] = {
1302962,
},
["[dnt] Channel: Anguish Beam to Target"] = {
1272860,
},
["[DNT] Holding Arm Bone"] = {
1272865,
},
["Aura of Light"] = {
1272867,
},
["[DNT] Destroy Summoning Pylon - Ping Bunny"] = {
1272898,
},
["[DNT] Niffen Loamm Wheelpot"] = {
1272901,
},
["Void Wound"] = {
1272936,
},
["[DNT] Niffen Loamm Wheelpot - Giant"] = {
1272940,
},
["[dnt] Summon Coalesced Anguish"] = {
1272945,
},
["Eye of Antenorian"] = {
1272946,
1272948,
1273005,
},
["Fishstalker's Determination"] = {
1272951,
},
["[DNT] Approach Ping"] = {
1272952,
},
["[DNT] Offering Ping"] = {
1272953,
},
["[DNT] Coalesced Anguish summon missile"] = {
1272956,
1305722,
1305726,
1306751,
},
["Void Elf Demon Hunter"] = {
1272958,
},
["Curse Surge 02 - Scenario Aura"] = {
1272961,
},
["Stage Two"] = {
1272966,
1280127,
},
["[DNT] Void Power - Update Stacks"] = {
1272969,
},
["[DNT] Title"] = {
1272974,
1273016,
1273018,
1277737,
1277740,
},
["[DNT] Combat Phase Aura"] = {
1272983,
},
["The Darkway - Thalyssra Talking Head - Step 2"] = {
1272985,
},
["The Darkway - Thalyssra Talking Head - Step 3"] = {
1272986,
},
["The Darkway - Thalyssra Talking Head - Step 4"] = {
1272987,
},
["Precise Killer"] = {
1272989,
},
["Collect Evening Circle Room"] = {
1273003,
1276735,
},
["Venom Barrage Impact"] = {
1273014,
},
["Quietus Celeris"] = {
1273017,
},
["12.0.5 Event - Prop Hunt - Achievements - Hider - Full Win None Tagged [MARKER]"] = {
1273022,
},
["[dnt] Q06 - salt ai cast trigger"] = {
1273025,
},
["[DNT] Bones Cosmetic Aura"] = {
1273029,
},
["Mass Casualty"] = {
1273035,
},
["Throw Other Arm"] = {
1273037,
1291601,
},
["Holy Reinforcements"] = {
1273058,
1273066,
},
["Arakkoan Alchemist's Bottle"] = {
1273064,
},
["Arakkoan Alchemist's Concoction"] = {
1273070,
},
["Mass Execution"] = {
1273075,
},
["Portal to Netherstorm"] = {
1273076,
},
["Portal to Loamm"] = {
1273078,
},
["[DNT] Blood Pool"] = {
1273080,
1277897,
},
["Toss Meat"] = {
1273082,
1273083,
1291387,
},
["Submit to Astalor"] = {
1273088,
},
["[dnt] 12.0 Z1 - Q06 - Extra Action Button Aura (DAS)"] = {
1273090,
},
["Waterfog Shield"] = {
1273091,
1273150,
},
["Summon T1 - Writhing Young"] = {
1273092,
1290825,
},
["Summon T2 - Writhing Young"] = {
1273095,
},
["Warrior of Light Swing"] = {
1273099,
},
["<DNT> Egg Warning"] = {
1273100,
1273111,
},
["Complete Ingredients Task - Blessing Increase Cover Spell (ERW)"] = {
1273101,
},
["[DNT] Event Complete - Push Loot"] = {
1273127,
},
["Blessing Visual - Soul Missile [DNT]"] = {
1273142,
},
["Deadly Insight"] = {
1273147,
1277131,
1277134,
1277136,
},
["Unwavering Determination"] = {
1273148,
},
["(DNT) Arcantina 08 - Nisha and Cyrus"] = {
1273151,
},
["Path of the Falling Star"] = {
1273154,
},
["Raptor Swipe!"] = {
1273155,
1275630,
},
["Necrotic Presence"] = {
1273161,
},
["[DNT] Shoot - Recoil"] = {
1273162,
},
["Abundant!"] = {
1273164,
},
["Scourgeshard Empowerment"] = {
1273298,
},
["[dnt] Q06 Periodic Anguish Missiles Aura"] = {
1273299,
},
["[dnt] 12.0 Z1 - Prey Linear - Q06 - Periodic Anguish at Player"] = {
1273300,
},
["Speed of Victory"] = {
1273301,
},
["[dnt] Player Channels Onto Crystal with Astalor"] = {
1273307,
1273310,
},
["Warmed By A Cold Fire"] = {
1273308,
},
["[DNT] Name Override - Karybdos"] = {
1273309,
},
["[DNT] Name Override - Gorgarus"] = {
1273311,
},
["[DNT] Name Override - Carnidon"] = {
1273315,
},
["Neverending Hunt"] = {
1273319,
},
["Make Your Offering"] = {
1273321,
},
["Flame of Ether"] = {
1273322,
},
["[DNT] Make Offering Boss Emote"] = {
1273325,
},
["Persist!"] = {
1273331,
1283780,
},
["Hibernation"] = {
1273333,
},
["Relaxing Flow"] = {
1273337,
1286521,
},
["Moment of Simplicity"] = {
1273340,
},
["Raid Buff Highlight Soft Lock"] = {
1273352,
},
["AI Brain - Generic - Spell Visual: Flight Touchdown [SitGroundDown] (Hufton)"] = {
1273355,
},
["Victorious Tactic"] = {
1273371,
},
["Stage Three"] = {
1273378,
},
["Honed Edge"] = {
1273390,
},
["Creeping Flame"] = {
1273394,
},
["Preparations Proved"] = {
1273396,
},
["[DNT] Talking Head: Scenario C1 S1"] = {
1273397,
},
["Corewarden's Hearthstone"] = {
1273403,
},
["Claiming Anguish"] = {
1273407,
1283553,
},
["Stage One"] = {
1273408,
},
["Glorious Pace!"] = {
1273418,
},
["Stage Four"] = {
1273446,
},
["Stage Five"] = {
1273452,
},
["Permanence Plentitude"] = {
1273481,
},
["Periodic Spawning"] = {
1273728,
1276347,
},
["Slithering Spawn"] = {
1273804,
1276351,
},
["Slithering Spawn Impact"] = {
1273816,
1276642,
},
["[dnt] 12.0 - Prey Linear - Q05 - Reclaim Anguish Singleton"] = {
1274158,
},
["Random Frontal Missiles [DNT]"] = {
1274242,
1274276,
},
["Patient Hunter"] = {
1274316,
},
["[DNT] Arcane Dome - On Enter"] = {
1275121,
},
["Sanctum Translocator"] = {
1275541,
},
["Kill Credit - Reclaim Anguish (DNT)"] = {
1275547,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 1 - Deathplane"] = {
1275563,
1275564,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 3 - Deathplane"] = {
1275573,
},
["[DNT]6.0 Dungeon - Skyrech - Boss 4 - Deathplane"] = {
1275574,
},
["[DNT]Sleep Visual Only"] = {
1275582,
},
["[DNT] Void Essence Power Bar"] = {
1275594,
},
["[DNT] Overkafanated Spline 01 - Horde"] = {
1275595,
1286446,
},
["[DNT] Overkafanated Spline 02 - Horde"] = {
1275596,
1286447,
},
["Plant Incense"] = {
1275598,
},
["[DNT] Lorewalking Elves: Catch Up Teleport"] = {
1275600,
1275601,
1275602,
1275603,
1275604,
1275605,
},
["[DNT] Jumping Puzzle Trigger Visual"] = {
1275633,
},
["[dnt] 12.0 Z1 - Prey Linear - Q02 - Periodic Anguish at Target"] = {
1275656,
},
["Screen Shake Area"] = {
1275686,
},
["Luxmaster 5000"] = {
1275698,
},
["[DNT] Generic Invis"] = {
1275702,
},
["Famished"] = {
1275705,
},
["Remove Nexus Shields"] = {
1275708,
},
["Racing Snail"] = {
1275717,
1275722,
1275726,
1275727,
},
["Hungry Dolphin Summon"] = {
1275731,
},
["Dolphin Vehicle Despawn"] = {
1275756,
},
["[DNT] Hovering, Wreath, Medium"] = {
1275770,
},
["[DNT] Lost Object Hint Visual - Distant Beacon"] = {
1275772,
},
["Summon Add 05"] = {
1275783,
1275784,
},
["Deliver Mail"] = {
1275790,
1275829,
1276296,
1276316,
1276349,
1276350,
1276362,
1276497,
},
["Surrender to War"] = {
1275807,
1275808,
1277229,
},
["Weight of War"] = {
1275813,
1275814,
},
["Reckless Stampede"] = {
1275817,
1275818,
},
["[DNT] Kill Credit Area Trigger"] = {
1275819,
},
["Surrender to the Flame"] = {
1275820,
1275821,
1277224,
1284720,
},
["[DNT] Quest Available"] = {
1275840,
1275987,
1275988,
1275989,
1275990,
1275991,
1275992,
1275993,
1275994,
1275995,
1275996,
1275997,
1275998,
1275999,
1276000,
1276001,
1276002,
1276003,
1276004,
1276005,
1276006,
1276007,
1276008,
1276009,
1276010,
1276011,
},
["Remove Nexus Shield Cosmetic"] = {
1275849,
},
["Surrender to the Victor"] = {
1275860,
1275861,
1277226,
},
["[DNT] Snail Mail Cleanup Cancel Auras"] = {
1275862,
},
["[DNT] Abandon All Snail Mail Quests"] = {
1275869,
1276382,
},
["[DNT] Snail Mail Cleanup"] = {
1275891,
},
["[DNT] Snail Mail Pick New Quest - Quest Complete"] = {
1275898,
1276398,
1276400,
1276401,
1276402,
1276403,
1276404,
1276405,
1276406,
1276407,
1276408,
1276409,
1276410,
1276411,
1276412,
1276413,
1276415,
1276416,
1276417,
1276418,
1276419,
1276420,
1276421,
1276422,
1276423,
1276424,
1276425,
},
["[DNT] Snail Mail Pick New Quest"] = {
1275899,
1276659,
1276701,
},
["Awaken the Ancients Conversation"] = {
1275959,
},
["Cursed Whirlwind"] = {
1275961,
},
["[DNT] Endeavor Cover Aura"] = {
1276064,
},
["[DNT] Update Incense"] = {
1276065,
},
["Leap Into the Unknown"] = {
1276075,
1311901,
},
["Drop Incense"] = {
1276077,
},
["Victor's Presence"] = {
1276084,
},
["Fall Out of the Unknown"] = {
1276090,
1311902,
},
["[DNT] Channel Visual"] = {
1276098,
},
["War-Spoiled"] = {
1276106,
},
["[DNT] Create Incense Aura"] = {
1276122,
},
["Hatchling Fed"] = {
1276125,
},
["[DNT] Fake Quest Shader and Sparkles"] = {
1276154,
1281905,
1304228,
},
["Burst of the Efficient"] = {
1276178,
},
["Nose Blind"] = {
1276179,
},
["Armed [DNT]"] = {
1276187,
},
["Guard Shift Change"] = {
1276227,
},
["Start Gathering of the Elves"] = {
1276235,
},
["[DNT] Object of Interest Outline"] = {
1276236,
},
["Arcantina Orc Disguise"] = {
1276240,
1276253,
},
["Start Battle of the Bridge"] = {
1276244,
},
["Start Dawn of a New Well"] = {
1276246,
},
["12.0 Local 13 Q03a Accept Hannan Leaves (JKP)"] = {
1276256,
1282413,
},
["Lucky Lynx Lash"] = {
1276284,
},
["Curse Surge 03 - Scenario Aura"] = {
1276295,
},
["Sonar"] = {
1276337,
},
["Venomous Slime"] = {
1281911,
},
["Vilebranch Totem [DNT]"] = {
1276352,
},
["Bone Piles"] = {
1276357,
},
["[DNT] Create Key Part"] = {
1276360,
1276431,
},
["Infused Bone Piles"] = {
1276391,
},
["[DNT]Spawn visual"] = {
1276439,
},
["Delivery Time"] = {
1276473,
1276478,
},
["[DNT] See Dolphin Chest 1"] = {
1276474,
},
["[DNT] See Dolphin Chest 2"] = {
1276475,
},
["[DNT] Detect Dolphin Chest 2"] = {
1276479,
},
["[DNT] Detect Dolphin Chest 1"] = {
1276480,
},
["[DNT] Leyline Visual"] = {
1276513,
},
["[DNT] Has Helped Sniffenseeker 01"] = {
1276546,
},
["[DNT] Has Helped Sniffenseeker 02"] = {
1276548,
},
["[DNT] Has Helped Sniffenseeker 03"] = {
1276549,
},
["[DNT] Has Helped Sniffenseeker 04"] = {
1276550,
},
["[DNT] Has Helped Sniffenseeker 05"] = {
1276551,
},
["[DNT] Has Helped Sniffenseeker 06"] = {
1276552,
},
["[DNT] Sniffenseeker Guardian"] = {
1276553,
},
["[DNT] Sniffenseeker Guardian Aura"] = {
1276554,
},
["[DNT] Unlock - Pangolin"] = {
1276561,
},
["[DNT] Unlock - Capybara"] = {
1276562,
},
["[DNT] Unlock - Threshadon"] = {
1276563,
},
["[DNT] Unlock - Snapdragon"] = {
1276564,
},
["[DNT] Unlock - Mammoth"] = {
1276565,
},
["[DNT] Unlock - Spider"] = {
1276566,
},
["[DNT] Unlock - Rat"] = {
1276567,
},
["[DNT] Unlock - Shark"] = {
1276568,
},
["[DNT] Unlock - Forest"] = {
1276569,
},
["Blessings of Medicine"] = {
1276570,
},
["Blessings of Children"] = {
1276571,
},
["Blessings of the Depths"] = {
1276572,
},
["Blessings of Pestilence"] = {
1276573,
},
["Blessings of Travelers"] = {
1276574,
},
["Blessings of Subterfuge"] = {
1276575,
},
["Blessings of Abundance"] = {
1276576,
},
["Exit Untethered Space"] = {
1276577,
},
["Blessings of Peril"] = {
1276578,
},
["Blessings of Growth"] = {
1276579,
},
["[DNT] Exit Phase Wading EAB"] = {
1276580,
},
["[DNT] Unit of Interest Gears (<20 yds)"] = {
1276582,
1313469,
},
["[DNT] Despawn Dolphin"] = {
1276589,
},
["[DNT] Scent Trail 1 Area Fill"] = {
1276590,
},
["Dolphin's Boredom"] = {
1276591,
},
["Venomous Summoning"] = {
1276603,
},
["Hoodwink"] = {
1276626,
},
["Midnight Skip to Level 90"] = {
1276629,
},
["[DNT] Loa Blessings - Reset"] = {
1276633,
},
["[DNT] Loa Blessings - Unlock"] = {
1276637,
},
["Summon T1 - Soulcaller Spawn"] = {
1276643,
},
["Look Innocent"] = {
1276649,
},
["[DNT]Spirit Encounter Start"] = {
1276656,
},
["Vantus Rune: Belo'ren, Child of Al'ar"] = {
1276666,
1276669,
},
["[DNT] Test Aura Stacks"] = {
1276668,
},
["Fiber of Living Agony"] = {
1276677,
1276680,
},
["Clever Combatant"] = {
1276679,
},
["Vantus Rune: Midnight Falls"] = {
1276682,
},
["Vantus Rune: L'ura"] = {
1276683,
},
["Vantus Rune: Chimaerus the Undreamt God"] = {
1276685,
1276686,
},
["Vantus Rune: Imperator Averzian"] = {
1276687,
1276688,
},
["Sniffenseeking Timeout 01"] = {
1276690,
},
["Vantus Rune: Vorasius"] = {
1276691,
1276698,
},
["Slick Delivery"] = {
1276694,
1276696,
1276697,
1276703,
},
["Sniffenseeking Timeout 02"] = {
1276695,
},
["Sniffenseeking Timeout 03"] = {
1276699,
},
["Vantus Rune: Fallen-King Salhadaar"] = {
1276704,
1276705,
},
["Vantus Rune: Vaelgor & Ezzorak"] = {
1276708,
1276709,
},
["Vantus Rune: Lightblinded Vanguard"] = {
1276711,
1276712,
},
["Vantus Rune: Crown of the Cosmos"] = {
1276714,
1276715,
},
["[DNT] Sniffenseeker Timeout 01 - Convo"] = {
1276728,
},
["[DNT] Sniffenseeker Timeout 02 - Convo"] = {
1276729,
},
["[DNT] Sniffenseeker Timeout 03 - Convo"] = {
1276732,
},
["Cosmetic - On Fire (Ghostly) [DNT]"] = {
1276733,
},
["Herald's Resurgence"] = {
1276771,
},
["Lore Object [DNT]"] = {
1276784,
1276949,
1276991,
1276992,
1276996,
1276997,
1276998,
},
["Scaling World"] = {
1276787,
},
["Ravenholdt Mint"] = {
1276809,
},
["[DNT]Paladins Mythic Full Energy (153s)"] = {
1276825,
},
["[DNT]Paladins Power Bar Color"] = {
1276827,
},
["[DNT] Bee Speed Boost"] = {
1276877,
},
["[DNT] Despawn Bees"] = {
1276879,
},
["[DNT] Arcane Acrobatics BACKUP"] = {
1276882,
},
["Awash with Anguish"] = {
1276883,
},
["Dangerous Waters"] = {
1276885,
},
["[DNT] Cat Vehicle Summon NOT USED"] = {
1276888,
},
["[DNT] Endeavor Callout - Horde - Halfway 01"] = {
1276891,
},
["[DNT] Endeavor Callout - Horde - Halfway 02"] = {
1276892,
},
["[DNT] Endeavor Callout - Horde - Halfway 03"] = {
1276893,
},
["Transmute Elemental Voidcore"] = {
1276894,
},
["[DNT] Endeavor Callout - Alliance - Halfway 01"] = {
1276895,
},
["[DNT] Endeavor Callout - Alliance - Halfway 02"] = {
1276896,
},
["[DNT] Endeavor Callout - Alliance - Halfway 03"] = {
1276897,
},
["[DNT] Endeavor Callout - Horde - Complete 01"] = {
1276898,
},
["[DNT] Endeavor Callout - Horde - Complete 02"] = {
1276899,
},
["[DNT] Endeavor Callout - Horde - Complete 03"] = {
1276900,
},
["[DNT] Endeavor Callout - Alliance - Complete 01"] = {
1276901,
},
["[DNT] Endeavor Callout - Alliance - Complete 02"] = {
1276902,
},
["[DNT] Endeavor Callout - Alliance - Complete 03"] = {
1276903,
},
["[DNT] Endeavor Callout - Horde - Start 05"] = {
1276904,
},
["[DNT] Endeavor Callout - Horde - Start 01"] = {
1276905,
},
["[DNT] Endeavor Callout - Horde - Start 03"] = {
1276906,
},
["[DNT] Endeavor Callout - Horde - Start 02"] = {
1276907,
},
["[DNT] Endeavor Callout - Horde - Start 04"] = {
1276909,
},
["[DNT] Endeavor Callout - Alliance - Start 05"] = {
1276910,
},
["[DNT] Endeavor Callout - Alliance - Start 01"] = {
1276911,
},
["[DNT] Endeavor Callout - Alliance - Start 03"] = {
1276912,
},
["[DNT] Endeavor Callout - Alliance - Start 02"] = {
1276913,
},
["[DNT] Endeavor Callout - Alliance - Start 04"] = {
1276914,
},
["Say Text (DNT)"] = {
1276917,
},
["[DNT] Shadow Chisel Camera Effect"] = {
1276918,
},
["[DNT] Steward Callouts"] = {
1276932,
},
["[DNT] Event Exit - Surface"] = {
1276944,
1278274,
1287369,
},
["Imbued Shield"] = {
1276945,
},
["Curse Surge 01 - Scenario Aura"] = {
1276953,
},
["[DNT] Arcane Acrobatics - Vehicle Auras NOT USED"] = {
1276957,
},
["Gathering Bee"] = {
1276965,
1276971,
},
["12.0 Delves - TwilightsBlade02 - V02 - Lil Loa: Summon Text (Hufton)"] = {
1276966,
},
["Mutagenic Ichor"] = {
1276977,
},
["Void Remnant"] = {
1276978,
1277015,
1277029,
},
["[DNT] Flower Area Trigger"] = {
1276979,
},
["Mutagenic Ichor Impact"] = {
1277001,
},
["Summon Malfunction Leyline Bunny"] = {
1277004,
},
["Adjudication"] = {
1277005,
1277038,
1277046,
},
["Mutagenic Fervor"] = {
1277014,
1277028,
},
["Summon T1 - Spawn Young"] = {
1277017,
},
["Sometimes Lucky"] = {
1277030,
},
["[DNT] Abyss Angler - Reward A"] = {
1277035,
},
["[DNT] Abyss Angler - Reward B"] = {
1277036,
},
["[DNT] Abyss Angler - Reward C"] = {
1277037,
},
["[DNT] Terminas Scry Blast Camera Effect"] = {
1277053,
},
["[dnt] Teleport and Kneel"] = {
1277056,
},
["[dnt] Self Kneel 3 seconds"] = {
1277110,
},
["[dnt] Name Override Blood Knight"] = {
1277149,
},
["Instrument of the Divine"] = {
1277162,
},
["[DNT] Portal Closed"] = {
1277163,
},
["[DNT] Portal Open"] = {
1277164,
},
["Sunderstrikes"] = {
1277183,
},
["[DNT] Terminas Cosmetic for UseStanding"] = {
1277193,
},
["Hotfix/General Purpose - Zone Aura: Data Cleanup [DNT]"] = {
1277197,
1319683,
},
["[DNT] Target Missed"] = {
1277202,
},
["[DNT] Lysikas Would Be Proud - Credit"] = {
1277211,
},
["Sapstick Lurkers"] = {
1277243,
},
["Cynosure of Twilight"] = {
1277264,
},
["Prey: Normal Difficulty"] = {
1277272,
},
["[DNT] Set Facing"] = {
1277276,
},
["Morning Breeze"] = {
1277302,
},
["Technician's Spectacles"] = {
1277314,
1277316,
1277319,
},
["Void Resurgence"] = {
1277320,
},
["KCtP: Visionstone Activated [DNT]"] = {
1277322,
},
["[DNT]Boss 3 Initial Knockback"] = {
1277357,
},
["Gates of the Abyss"] = {
1277358,
},
["Generic Bunny"] = {
1277366,
1277368,
},
["Flag Campaign (DNT)"] = {
1277369,
1285137,
1285180,
1285181,
},
["PH: Prop Hunt - Battlefield - 4 players (2v2)"] = {
1277373,
},
["The Voidforge"] = {
1277384,
},
["Lightbloom Shield"] = {
1277404,
},
["Orweyna's Petalwing"] = {
1277407,
1277409,
1294144,
1294164,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - ON"] = {
1277408,
},
["[DNT] Campaign Phasing - Ch 1 - Atal'Aman - Off"] = {
1277410,
},
["Portal to Icecrown Citadel"] = {
1277411,
},
["Portal to Algeth'ar Academy"] = {
1277414,
},
["Portal to Eredath"] = {
1277416,
},
["[DNT]12.0 Dungeon - Generic - Drop PC Combat"] = {
1277432,
},
["Worldsoul Satchel"] = {
1277436,
},
["<DNT> Direct"] = {
1277438,
},
["Armory of Light"] = {
1277443,
},
["Chi Warding"] = {
1277444,
},
["Increase Blessing by 9 [DNT]"] = {
1277450,
},
["Conduit Active"] = {
1277474,
},
["Generic - Scale NPC by 100%"] = {
1277480,
},
["[DNT] Stay Awhile Aura - Cancel"] = {
1277523,
1277525,
},
["[DNT] Q15a - Play Conversation"] = {
1277528,
},
["[DNT] Q15a - Skip Conversation"] = {
1277529,
},
["PH: Prop Hunt - Battlefield - 10 players (7v7)"] = {
1277531,
},
["Horde Prompt (DNT)"] = {
1277536,
},
["Teleport to Silvermoon (DNT)"] = {
1277537,
},
["[DNT] Q15a - Conversation Finished"] = {
1277538,
},
["Generic - Scale NPC by -20%"] = {
1277545,
},
["Unload"] = {
1277548,
},
["[DNT] Hold Mug"] = {
1277552,
1285377,
},
["12.0.5 Prop Hunt - Reward Chest - Reward Chest - Already Opened"] = {
1277560,
},
["Midnight Expulsion"] = {
1277561,
1277562,
},
["Learned From You Scene (DNT)"] = {
1277563,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance"] = {
1277568,
},
["12.0.5 Event - Prop Hunt - Scenario - Boot from Instance - Confirm"] = {
1277570,
},
["Critical Precision"] = {
1277572,
},
["[dnt] 12.0 Z4 - Local 14 - Q08 - Cleanup Buffs"] = {
1277594,
},
["Lightwood Launch"] = {
1277649,
},
["Generic - Spawn Alpha (25%)"] = {
1277653,
},
["Orweyna Hates Amarakk Scene (DNT)"] = {
1277656,
},
["Writhing Infection"] = {
1277661,
},
["Orweyna Can Apologize Scene (DNT)"] = {
1277667,
},
["[DNT] Quest Tracking"] = {
1277680,
},
["Arcanergized!"] = {
1277682,
},
["Herald"] = {
1277683,
},
["12.0.5 Prop Hunt - End of Game, after looting reward chest"] = {
1277695,
},
["[DNT] Cosmetic Phase Aura - Eshaye 2"] = {
1277698,
},
["A Little Hurt"] = {
1277700,
},
["[DNT] Talking Head: ZA Scenario C1 S1"] = {
1277703,
},
["Another's Treasure"] = {
1277704,
},
["Flowing Flame"] = {
1277706,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Rewards Cutoff (Hufton)"] = {
1277712,
},
["Arcane - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1277713,
},
["[DNT] Mechagon Jump Pad - Maintain Aura"] = {
1277716,
},
["[DNT] Arator Aura"] = {
1277732,
},
["High-Value Beasts"] = {
1277733,
},
["[DNT] Dark Orb"] = {
1277735,
},
["Mind-Seeker"] = {
1277744,
1278116,
1278123,
1278126,
1278127,
},
["Sporecharged"] = {
1277747,
},
["Cover Fire"] = {
1277749,
},
["Grazed"] = {
1277767,
},
["[DNT] Energy Portal"] = {
1277768,
},
["[DNT] Ethereal Energy Beam"] = {
1277771,
},
["Throw Ribcage"] = {
1277772,
1291596,
},
["Searing Motivation"] = {
1277797,
1279157,
},
["Wind Beam - [DNT]"] = {
1277786,
},
["Skiff Convo"] = {
1277789,
},
["Never Say Sorry Scene (DNT)"] = {
1277793,
},
["Brutal Chop"] = {
1277799,
},
["Thisalee And Zen'Tabra Scene (DNT)"] = {
1277800,
},
["Carrying Ethereal Battery"] = {
1277801,
},
["Toss Battery"] = {
1277802,
1278135,
1295003,
},
["Precise Cutter"] = {
1277804,
},
["Demonic Portal <DNT>"] = {
1277805,
1277806,
},
["Return and Ceremony Scene (DNT)"] = {
1277807,
},
["Fierce Slashes"] = {
1277809,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Necklace in hand (DAS)"] = {
1277831,
},
["Complete Scene (DNT)"] = {
1277833,
},
["[dnt] 12.0 Z4 - Local 14 - Q08b - Gaze at necklace while standing (DAS)"] = {
1277853,
},
["Active Prey Hunt [DNT]"] = {
1277861,
},
["Deplete Energy Deflectors"] = {
1277869,
},
["[DNT] Summon Ethereal Battery"] = {
1277871,
},
["[DNT] Place Battery on Mech's Back"] = {
1277873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Spawn Spell (Hufton)"] = {
1277878,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Instakill (Hufton)"] = {
1277884,
},
["Redirecting Power"] = {
1277898,
},
["[DNT] Phase Change"] = {
1277907,
1277917,
1277929,
1277944,
1277947,
1277992,
1278000,
},
["Dialog (DNT)"] = {
1277910,
},
["Painting [DNT]"] = {
1277925,
},
["Entering..."] = {
1277927,
1277930,
1279032,
1279033,
1279036,
1279037,
1279038,
1279039,
1279939,
1279940,
1279941,
1280138,
1280139,
1297301,
1297303,
1297734,
},
["[DNT] Holding Ingredients"] = {
1277938,
},
["[DNT] Incense Materials Cover Spell"] = {
1277939,
},
["Zul'jan Dialog (DNT)"] = {
1277948,
},
["Gillfish"] = {
1277952,
},
["12.0.5 Event - Prop Hunt - Prop - Basic Furniture - Exit"] = {
1277973,
},
["Glow [DNT]"] = {
1277974,
},
["Spear Vault"] = {
1277993,
1278006,
1278008,
},
["Fractillus Energize"] = {
1278007,
},
["[DNT] Has Helped Sniffenseeker - Always On"] = {
1278021,
},
["[DNT] Sniffenseeker Always On Cover"] = {
1278025,
},
["Flesh Shredder"] = {
1278027,
},
["Are We the Baddies Scene (DNT)"] = {
1278036,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [5] NO WORLD TEXT"] = {
1278046,
},
["Empowered Deflectors"] = {
1278057,
},
["[DNT] Channel: Read Floating Book, Troll Lich"] = {
1278058,
},
["Channel: Ethereal Arcane Beam to Target [DNT]"] = {
1278059,
},
["Eternal Volley"] = {
1278065,
1278066,
},
["[DNT] Aln Visibility"] = {
1278069,
},
["[DNT] Dead, Random Pose"] = {
1278070,
},
["[DNT] Random Arcane Charge"] = {
1278072,
},
["Unstable Ley Rift"] = {
1278074,
},
["Blighted Snakes"] = {
1278078,
},
["[DNT] Adjustment"] = {
1278081,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Necklace in hand (DAS)"] = {
1278087,
},
["[DNT] Restrain Ultradon"] = {
1278089,
},
["[DNT] Summon Bomber Skiff"] = {
1278117,
},
["[dnt] 12.0 Z4 - Local 14 - Q10 - Veraan gaze at necklace (DAS)"] = {
1278119,
},
["[DNT] Periodic Channel Trigger"] = {
1278124,
},
["Root Self [DNT]"] = {
1278128,
},
["Area Sleep (TEST)"] = {
1278129,
},
["[dnt] Veraan Title Override"] = {
1278130,
},
["Season 17 Warning [DNT]"] = {
1278131,
},
["[dnt] Void-Torn Survivor Override"] = {
1278132,
},
["[DNT] Place Battery in Skiff (Cosmetic)"] = {
1278140,
},
["Plungedrop"] = {
1278147,
},
["Chaotic Void Maw"] = {
1278151,
1278152,
},
["Match the Cards"] = {
1278155,
},
["Exposing Ley Lines"] = {
1278211,
},
["Siphoning Visual"] = {
1278212,
},
["Student Projects"] = {
1278216,
},
["[SUN] Play Movie"] = {
1278217,
},
["Mushroom Mania"] = {
1278218,
},
["Shadowguard Survivors"] = {
1278219,
},
["Cosmetic Healing Touch (Caster)"] = {
1278222,
},
["Cosmetic Healing Touch (Target)"] = {
1278224,
},
["Play StayAwhile ZKM 1 [DNT]"] = {
1278240,
},
["Play StayAwhile ZKM 2 [DNT]"] = {
1278241,
},
["StayAwhile Chat Bubble [DNT]"] = {
1278242,
1285651,
1285661,
1285683,
1285684,
},
["Singular Transit"] = {
1278244,
},
["[DNT] Credit: Three Jump"] = {
1278255,
},
["[dnt] 12.0 Z4 - Local 01 - Q04 - Player pings eggs on contact (DAS)"] = {
1278259,
},
["Ritual Accessories"] = {
1278260,
},
["[DNT] Fire Clean Ping"] = {
1278261,
},
["[DNT] Oil Burn"] = {
1278266,
},
["Tall Beam Toggle Position"] = {
1278268,
1278746,
1278750,
1278770,
1278867,
1278891,
1278897,
1278907,
1278975,
1278979,
1278982,
},
["Channel: Shadow Beam to Target [DNT]"] = {
1278271,
},
["Cleansing Altar"] = {
1278275,
1278928,
},
["Cancel Stay a While (DNT)"] = {
1278747,
1291394,
},
["[DNT] Bounce"] = {
1278751,
},
["[DNT] Water Orb"] = {
1278752,
1316792,
},
["[DNT]Affix Cast"] = {
1278763,
1284788,
},
["Benthar's Scarlet Spire"] = {
1278764,
1287463,
},
["[DNT] Skip Midnight Intro - Flag Campaign"] = {
1278767,
},
["Tendrils"] = {
1278771,
},
["Malevolent Boons"] = {
1278772,
1291098,
},
["Outlying Dangers"] = {
1278774,
},
["Magical Alarm Bells"] = {
1278775,
1291112,
},
["Treasures in the Depths"] = {
1278776,
},
["[dnt] 12.0 Z4 - Local 05 - Q03 - Boss Cave (DAS)"] = {
1278778,
},
["[DNT] Skip Midnight Intro - Teleport"] = {
1278779,
},
["Manifestations"] = {
1278786,
1291110,
},
["Natural Resilience"] = {
1278789,
1278800,
},
["[DNT] Door VFX, Z1 Unique"] = {
1278791,
},
["Friendly"] = {
1278793,
},
["12.1 Delves - TwilightsBlade02 - V04 - Wall Spears: Ping (Hufton)"] = {
1278794,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Untripped (Hufton)"] = {
1278797,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 01: Interact, Tripped (Hufton)"] = {
1278798,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Untripped (Hufton)"] = {
1278868,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 02: Interact, Tripped (Hufton)"] = {
1278869,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Tripped (Hufton)"] = {
1278870,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Tripped (Hufton)"] = {
1278871,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Tripped (Hufton)"] = {
1278872,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 03: Interact, Untripped (Hufton)"] = {
1278873,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 04: Interact, Untripped (Hufton)"] = {
1278874,
},
["12.1 Delves - TwilightsBlade02 - V04 - Lever 05: Interact, Untripped (Hufton)"] = {
1278875,
},
["[DNT] Create Area Trigger"] = {
1278876,
1284178,
},
["[DNT] Chloe Test"] = {
1278885,
},
["Dream Guide"] = {
1278886,
1278914,
1292031,
},
["Energy Pipe: Explosion"] = {
1278890,
},
["[DNT] Skip Eversong Intro - Flag Campaign"] = {
1278916,
},
["Look like Player"] = {
1278961,
},
["[DNT] Reuse"] = {
1278962,
},
["Vehicle Look like Player"] = {
1278966,
},
["Trembling Screech"] = {
1278970,
},
["[DNT] Random Arcane Charge - Large"] = {
1278971,
},
["[DNT] Prop Hunt: Spellbreaker Outfit On Vehicle"] = {
1278973,
},
["[DNT] Prop Hunt: Mage-Hunter Outfit On Vehicle"] = {
1278976,
},
["[DNT] Prop Hunt: Arcane Ranger Outfit On Vehicle"] = {
1278977,
},
["[DNT] Loa Blessings - Hook"] = {
1278980,
},
["[DNT] Talking Head: ZA Scenario C2 S3"] = {
1278981,
},
["Set Proxy Target"] = {
1278993,
1297518,
},
["[DNT] Housing - Treasure Spawned - Alliance"] = {
1279027,
},
["[DNT] Housing - Treasure Spawned - Horde"] = {
1279048,
},
["Energized Barrel"] = {
1279049,
},
["[DNT] Cancel Treasure Aura - Horde"] = {
1279060,
},
["Shards of Dundun!"] = {
1279071,
},
["Devouring Host Banner"] = {
1279076,
},
["[DNT] Force Resurrection"] = {
1279077,
},
["[DNT] Attack Ethereal"] = {
1279101,
1279105,
},
["Ulan Summon"] = {
1279107,
},
["Active Tunnel"] = {
1279108,
},
["Null Zone Ramp - Sound Only"] = {
1279111,
},
["[DNT] Hookshot Landing"] = {
1279113,
},
["Ulan Jump"] = {
1279114,
},
["[DNT] Altar Empowered"] = {
1279115,
1279116,
1279117,
1279119,
},
["Cleansed Agony"] = {
1279118,
1285770,
1285772,
1285774,
1285775,
1289759,
1289788,
1290103,
1322419,
},
["Ley Feast"] = {
1279121,
},
["[DNT] Convert Accolade Fragments to Field Accolades"] = {
1279122,
},
["Smothering Darkness"] = {
1279130,
1279131,
1279133,
1279137,
1279138,
},
["Channel: Confused Sleep (With Aggro Change) - Breath"] = {
1279139,
},
["Mask Companion"] = {
1279144,
},
["Start Event + Cast Summon [DNT]"] = {
1279160,
},
["[DNT] Cancel Treasure Aura - Alliance"] = {
1279182,
},
["Sandstone Carapace"] = {
1279185,
1279224,
1280163,
},
["Delightful Sadism"] = {
1279216,
},
["Level-Up Campaign Skip"] = {
1279190,
1291689,
},
["Convo if Condition Met [DNT]"] = {
1279192,
},
["[DNT] Hookshot Landing Knockback and Parachute"] = {
1279199,
},
["Ramp Area Trigger"] = {
1279201,
},
["[DNT] Force Abandon Breadcrumb"] = {
1279210,
},
["[DNT] 1. Maintain Skiff Summon"] = {
1279220,
1290761,
},
["[DNT] 2. Skiff Summon"] = {
1279222,
1290762,
},
["Corpse Drop"] = {
1279223,
1279236,
1279240,
1279242,
},
["Allied Race Unlock Widget (DNT)"] = {
1279228,
},
["[DNT] Pick Up Basket"] = {
1279243,
},
["[DNT] Na'jini Back Explosives"] = {
1279245,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags"] = {
1279277,
},
["[DNT] Zandelvari"] = {
1279278,
1282671,
},
["[DNT] Tekkan's Mine"] = {
1279279,
},
["Beacon of Fath"] = {
1279303,
},
["Followed by Evil"] = {
1279344,
},
["[DNT] Arcane Dome - Miniboss"] = {
1279349,
},
["Ritual Site"] = {
1279351,
},
["Toxic Binding"] = {
1279357,
1279991,
1286190,
1309344,
},
["Teleport - Parhelion Plaza (DNT)"] = {
1279358,
},
["Teleport - Torment's Rise (DNT)"] = {
1279359,
},
["Teleport - The Darkway (DNT)"] = {
1279360,
1310169,
1310170,
1310171,
},
["Teleport - Shadowguard Point (DNT)"] = {
1279361,
},
["Teleport - Sunkiller Sanctum (DNT)"] = {
1279362,
},
["Teleport - The Gulf of Memory (DNT)"] = {
1279363,
},
["Teleport - The Grudge Pit (DNT)"] = {
1279364,
},
["Teleport - Atal'Aman (DNT)"] = {
1279365,
},
["Teleport - Twilight Crypts (DNT)"] = {
1279366,
},
["Teleport - Collegiate Calamity (DNT)"] = {
1279367,
},
["Teleport - The Shadow Enclave (DNT)"] = {
1279368,
},
["Teleport - Silvermoon City Delves Hub (DNT)"] = {
1279369,
},
["[DNT] Dead Add Visual Area Trigger"] = {
1279372,
1279373,
},
["12.1 Delves - Fungarians03 - V04 - Intro NPC: Spawn Spell"] = {
1279381,
},
["[DNT] Voidling Progress"] = {
1279385,
},
["Beast Master Warning [DNT]"] = {
1279398,
},
["[DNT] Lootable Offering Visual"] = {
1279403,
},
["[DNT] Start Convo"] = {
1279406,
},
["Cursed Presence"] = {
1279409,
1282280,
1303790,
},
["Enrage Timer"] = {
1279411,
},
["[DNT]Start"] = {
1279415,
1279416,
},
["[DNT] FlyChannelCastOmni"] = {
1279421,
},
["Carrying Fungal Pharmacon"] = {
1279438,
},
["Cosmetic - TRIBUTE - Jeff Liu - Jheff's Fel Soul Shards [DNT]"] = {
1279442,
},
["Improved Secret Technique"] = {
1279444,
},
["[DNT] Teleport Conditional"] = {
1279445,
},
["[DNT] Landlord Shield Attach"] = {
1279457,
},
["Darkspear Dashing"] = {
1279458,
},
["[DNT] Cancel Scrying Auras + Leave Vehicle"] = {
1279465,
},
["[DNT] Marker"] = {
1279466,
},
["[DNT] Flag Optional Objectives"] = {
1279501,
},
["Feed the Void"] = {
1299724,
},
["[DNT] Flag Level Up Campaign"] = {
1279520,
1279948,
},
["Post Arator"] = {
1279525,
},
["[DNT] Arcane Dome - Summoned Collision"] = {
1279583,
},
["8438"] = {
1279585,
},
["[DNT] Arcane Dome - Miniboss - Summoned Collision"] = {
1279595,
},
["Rune of Void-Touched Orbs"] = {
1286690,
1287255,
1287256,
1287257,
1287258,
1287285,
1287286,
1287287,
1287288,
1287289,
},
["Rune of Self-Mending"] = {
1279603,
},
["Rune of Void-Tainted Shell"] = {
1279604,
},
["Rune of Lynxlike Reflexes"] = {
1279605,
1287978,
},
["Rune of Critical Power"] = {
1279609,
1287772,
},
["Rune of Burning Haste"] = {
1279610,
1287774,
},
["Rune of Masterful Cunning"] = {
1279612,
1287771,
},
["Rune of the Versatile Warrior"] = {
1279613,
1287770,
},
["Rune of Overload"] = {
1279614,
},
["Rune of Residual Energy"] = {
1279615,
},
["Rune of Echoes"] = {
1279616,
1289063,
},
["[DNT] Bounds"] = {
1279617,
},
["[DNT] Toss Battery - Impact Step Credit Check"] = {
1279618,
},
["Something to Say"] = {
1279619,
},
["Cosmetic - Arcane Teleport In"] = {
1279621,
1295591,
},
["Bloody Reflection"] = {
1279633,
},
["Jin'dan Says"] = {
1279658,
},
["Defensive Protocol"] = {
1279669,
},
["Carrying Overcharged Manacell"] = {
1279687,
1279689,
1282371,
1283545,
},
["Hydrating"] = {
1279690,
1283404,
},
["Portal Generation"] = {
1279693,
},
["Portal to Western Plaguelands"] = {
1279696,
},
["[DNT] Skip Midnight Intro - Flag Campaign - No Teleport"] = {
1279707,
},
["[DNT] Soridormi Skip Fx"] = {
1279709,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Spawn Spell"] = {
1279712,
},
["12.1 Delves - All - Fungal Pharmacon: Spawn Spell"] = {
1279713,
},
["Targeted by Voidstorm Turrets"] = {
1279714,
1279716,
},
["Grof on Zul'jan"] = {
1279718,
},
["[DNT] Create Rune Object"] = {
1279720,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Summon"] = {
1279722,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Team Hide Time"] = {
1279723,
},
["[DNT] Flavor - Holding Rubble"] = {
1279724,
1283078,
},
["[DNT] Boss Room"] = {
1279731,
1280876,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spell Visual"] = {
1279734,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell"] = {
1279749,
},
["Tokka on the Missing"] = {
1279759,
},
["[DNT] Grant Kill Credit To Self - Good Neighbor [1] NO WORLD TEXT"] = {
1279762,
},
["[DNT] Conditional Event"] = {
1279771,
1279773,
1279956,
},
["[DNT] Tum Ook Rejected"] = {
1279772,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU WIN"] = {
1279774,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - YOU LOST"] = {
1279775,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - IT'S A TIE"] = {
1279778,
},
["Maintain Aura: Farstrider Scout [DNT]"] = {
1279780,
},
["Farstrider Scout's Urgent Message"] = {
1279788,
},
["Cosmetic - TRIBUTE - Jeff Liu - Fel Channel [DNT]"] = {
1279794,
},
["Hookshot Parachute"] = {
1279801,
},
["Channel: Strangulate"] = {
1279803,
},
["Necro Explosion - Destroyed [DNT]"] = {
1279804,
},
["Mara'kor Says"] = {
1279814,
},
["[DNT]Player Check"] = {
1279817,
},
["[DNT]Player Check Ping"] = {
1279818,
},
["Cancel Blocker Aura"] = {
1279821,
},
["[DNT] emote proc aura"] = {
1279913,
1282574,
},
["[DNT] emote ping"] = {
1279914,
},
["[DNT] Damaged Fence Visuals"] = {
1279915,
},
["[DNT] Interact Sparkles (<20 yds)"] = {
1279916,
},
["[DNT] Skip Midnight Intro - Push Adventuring Quest"] = {
1279932,
},
["Drum"] = {
1279933,
},
["Ancestral Inspiration"] = {
1279935,
},
["Portal to the Darkspear Dash"] = {
1279936,
},
["[DNT] Soridormi Lounging"] = {
1279937,
},
["Haranir - WA Carry Vine (Upper Body Anim Kit) [DNT]"] = {
1279943,
},
["[DNT] Intro Skip - Soridormi - Cover"] = {
1279944,
},
["[DNT] Level Up Skip - Soridormi - Cover"] = {
1279946,
},
["Retrieve Leyline Focusers to activate"] = {
1279951,
},
["Gristly Extraction"] = {
1279953,
1287683,
},
["[DNT] Create Cure"] = {
1279962,
},
["[DNT] Z4 Scouting Map Breadcrumb Complete"] = {
1279963,
},
["Treasures of the Deep"] = {
1279964,
},
["Enter Follower Dungeon [DNT]"] = {
1279984,
},
["Seed of Corruption Is Out [DNT]"] = {
1279998,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Your Hide Time"] = {
1279999,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - TagsTest"] = {
1280000,
},
["[DNT] Orweyna Healing"] = {
1280005,
},
["Sit (Chair) + Floating Wine [DNT]"] = {
1280014,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Tags - Your Personal"] = {
1280019,
},
["Player Checker [DNT]"] = {
1280025,
1280026,
},
["[DNT] Venom  Creation - Fire"] = {
1280037,
},
["Betray Mentor"] = {
1280042,
},
["Play StayAwhile LOA - 2 [DNT]"] = {
1280058,
},
["Play StayAwhile LOA - 1 [DNT]"] = {
1280059,
},
["Enter Follower Dungeon - Maisara Caverns [DNT]"] = {
1280060,
},
["Darkspear Dasher"] = {
1280078,
1280079,
},
["Magnostatic Charge"] = {
1280095,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell"] = {
1280097,
},
["Boons"] = {
1280098,
},
["Rallying Troops"] = {
1280103,
},
["Hulking Fragment"] = {
1280125,
},
["[DNT] Fixate on Pit"] = {
1280108,
1280111,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Stuns - Your Personal"] = {
1280110,
},
["Only the Head"] = {
1280114,
},
["[DNT] Talking Head: Scenario C2 S3"] = {
1280123,
},
["Rainbow Trail"] = {
1280126,
},
["12.1 Delves - DevouringHost01 - V04 - Impenetrable Poison: Spawn Spell, Large"] = {
1280129,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 5 stacks)"] = {
1280141,
},
["[DNT] Venom  Creation - Shadow"] = {
1280142,
},
["Ofi's Flame Familiar"] = {
1280143,
},
["Summon Ofi's Flame Familiar"] = {
1280144,
},
["Hover Bob [DNT]"] = {
1280145,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 10  stacks)"] = {
1280148,
},
["[DNT] Magnostatic Charge Increase (vehicle target - 20  stacks)"] = {
1280152,
},
["Gristly Extraction (Mask Version)"] = {
1280153,
},
["Ping Ofi Mask"] = {
1280154,
},
["Ofi Mask Goes HAM [DNT]"] = {
1280156,
},
["[DNT] Cancel SAW In Progress Aura"] = {
1280157,
},
["Caustic Crush"] = {
1280161,
1280534,
},
["12.0.5 Prop Hunt - Reward Chest - Base"] = {
1280164,
},
["Augury Abounds"] = {
1280165,
},
["Rainbow Roll"] = {
1280170,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large"] = {
1280171,
},
["Sandblasted"] = {
1280187,
},
["Malignant Burst"] = {
1280199,
},
["Get Her..."] = {
1280190,
},
["Zul'jan - Post Cinematic"] = {
1280200,
},
["[Test ] Death Visual"] = {
1280204,
},
["Leapwise Grace"] = {
1280206,
1280208,
1280209,
1280210,
1284989,
},
["[DNT] Have Bees"] = {
1280272,
},
["[DNT] Need Bees"] = {
1280277,
},
["[DNT] Bee Hint"] = {
1280279,
},
["Start Taxi"] = {
1280280,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Periodic > Missile > Summon"] = {
1280283,
},
["[DNT] Magnostatic Charge Share (current target - 5 stacks)"] = {
1280284,
},
["Amani Tribe Renown"] = {
1280327,
},
["The Hara'ti Renown"] = {
1280328,
},
["The Singularity Renown"] = {
1280329,
},
["[DNT] Take Incense"] = {
1280334,
},
["Portal to the Great Gnomeregan Run"] = {
1280335,
},
["[DNT] Bloodied Corpse"] = {
1280391,
},
["Spell Visual"] = {
1280396,
},
["Test Item [DNT] - While X is poisoned - Buff"] = {
1280397,
},
["Dawn Shatter"] = {
1280401,
},
["Test Item [DNT] - When X is poisoned - Label"] = {
1280404,
},
["Test Item [DNT] - When X has poison dispelled - Dummy Tracker"] = {
1280420,
},
["[DNT] Construction Placement Visual State with Requirement Calls"] = {
1280426,
},
["Neural Silencing"] = {
1280436,
},
["Boss Warning - Critical"] = {
1280439,
},
["Boss Warning - Medium"] = {
1280440,
},
["Boss Warning - Minor"] = {
1280441,
},
["[DNT] Charter Complete"] = {
1280446,
},
["Gnomatic Projector"] = {
1280615,
},
["[DNT] Grant Kill Credit To Self - Turn in Hen"] = {
1280450,
},
["jktest1a"] = {
1280454,
},
["Ready to Roll"] = {
1280462,
},
["Troll Roll"] = {
1280465,
},
["[DNT] slip ping - current target"] = {
1280466,
},
["Mood - Inky Blackness [DNT]"] = {
1280480,
},
["[DNT] Construction Area Trigger [Special Action Button]"] = {
1280489,
},
["Build!"] = {
1280491,
1280869,
1280884,
},
["[DNT] Construction Special Action Aura"] = {
1280492,
},
["[DNT] Mood Decor - NONE"] = {
1280495,
},
["[DNT] Mood Decor - 1 - Inky Black"] = {
1280496,
},
["[DNT] Mood Decor - 2 - Stinky Bright"] = {
1280497,
},
["[DNT] Mood Decor Player Choice"] = {
1280498,
},
["Mood - Stinky Brightness [DNT]"] = {
1280499,
},
["Void-Festered Wounds [DNT]"] = {
1280528,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Waves - Caustic Crush: Area Trigger + Sound"] = {
1280535,
},
["Smuggler's Cloak"] = {
1280541,
},
["Silvermoon Agent's Drape"] = {
1280542,
},
["Scout's Cape"] = {
1280543,
},
["Farstrider's Embroidered Cover"] = {
1280544,
},
["Blood-Tempered Cape"] = {
1280545,
},
["Spellbreaker's Shroud"] = {
1280546,
},
["Polish Weapon"] = {
1280547,
},
["Vanguard of the Light"] = {
1280554,
},
["Supply Trunk"] = {
1280556,
},
["Despicable Putristalk"] = {
1280560,
},
["Makeshift Construction"] = {
1280562,
},
["[DNT] BCT Lines"] = {
1280567,
},
["[DNT] Cosmetic - Anim Kit"] = {
1280589,
},
["Area Trigger + Spell Visual"] = {
1280593,
},
["[DNT] Endeavor Available - Alliance"] = {
1280596,
},
["[DNT] Endeavor Available - Horde"] = {
1280597,
},
["Reduced Health"] = {
1280600,
},
["Gnomish Projection"] = {
1280607,
},
["[DNT] 12.0 - Housing - Endeavors - Available - Steward FX (RPS)"] = {
1280608,
},
["Silversun Compact Regalia"] = {
1280609,
},
["Mojo Teleport"] = {
1280612,
},
["[DNT] Gnome More Please"] = {
1280620,
},
["Alex Test Aura [DNT]"] = {
1280621,
},
["[DNT] Fall"] = {
1280628,
},
["Ready to Explode!"] = {
1280640,
},
["Gnome Power!"] = {
1280642,
1283443,
},
["[DNT] Mood Decor - 3 - Sunset"] = {
1280671,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Hold Mug [DNT]"] = {
1280730,
},
["Cosmetic - TRIBUTE - Doug Jacobs - Drink [DNT]"] = {
1280731,
},
["Mood - Sunset [DNT]"] = {
1280732,
},
["[DNT] Mood Decor - 4 - Midnight"] = {
1280782,
},
["Mood - Midnight [DNT]"] = {
1280783,
},
["[DNT] Random Chat - Targeted - Positive"] = {
1280798,
},
["[DNT] Ook Off"] = {
1280822,
},
["[DNT] Tum Ook Transform"] = {
1280823,
},
["[DNT] Frustrated"] = {
1280824,
},
["[DNT] Recently Rejected Tum"] = {
1280825,
},
["[dnt] Surge Visuals"] = {
1280847,
},
["Fury of the Serpent Mother"] = {
1280852,
1282454,
},
["[DNT] Drowned"] = {
1280867,
},
["Kidnap Caster"] = {
1280870,
},
["Toxic Outpouring"] = {
1280871,
1289523,
1289543,
1289553,
1291440,
},
["Void Regeneration"] = {
1280880,
},
["[DNT] Boss Defeated"] = {
1280890,
},
["[DNT] End the Phase"] = {
1280898,
},
["[DNT] Hanging"] = {
1280899,
1280932,
},
["[DNT] One Health"] = {
1280900,
},
["[DNT] Noot Mounts"] = {
1280901,
},
["Predator's Gamble"] = {
1280905,
},
["Drowning Saltfoam"] = {
1281536,
1281537,
1281542,
1281544,
1281663,
1293473,
},
["[DNT]Despicable Putristalk"] = {
1280909,
},
["Update Zone Aura [DNT]"] = {
1280921,
},
["Light Rainfall"] = {
1280926,
},
["[DNT] Build! Special Action Highlight"] = {
1280927,
},
["[DNT] Construction Area Trigger [Empty]"] = {
1280937,
},
["[DNT] Bound"] = {
1280941,
},
["Eagle Glyph Green [DNT]"] = {
1280943,
},
["[DNT] Create Conversation Trigger"] = {
1280947,
},
["Wave Event Convo A [DNT]"] = {
1280948,
},
["[DNT] Strangulate"] = {
1280954,
},
["[DNT]Despawn Visual"] = {
1280955,
},
["[DNT] Talking Head: ZA Scenario C4 S3"] = {
1280956,
},
["[DNT] Kill Self"] = {
1280959,
},
["Stance Mastery"] = {
1280961,
},
["Collect Sturdy Spire"] = {
1280962,
},
["Collect Elegant Spire"] = {
1280964,
},
["Collect Extravagant Chimney"] = {
1280965,
},
["Collect Bell Chimney"] = {
1280966,
},
["Collect Sturdy Winged Chimney"] = {
1280967,
},
["Collect Regal Chimney"] = {
1280968,
},
["Collect Winged Chimney"] = {
1280969,
},
["Collect Domed Dormer"] = {
1280970,
},
["Collect Regal Dormer"] = {
1280971,
},
["Collect Regal Phoenix Window"] = {
1280972,
},
["Collect Domed Phoenix Window"] = {
1280973,
},
["Collect Understated Entryway"] = {
1280974,
},
["Collect Grand Entryway"] = {
1280975,
},
["Collect Elegant Entryway"] = {
1280976,
},
["Collect Domed Roof"] = {
1280977,
1280984,
1280991,
1281073,
1281074,
1281075,
1281078,
1281081,
1281087,
1281088,
1281089,
1281090,
1281091,
1281107,
1281108,
1281109,
1281110,
1281111,
},
["Collect Engraved"] = {
1280978,
1280989,
1280990,
},
["Collect Faceted Roof"] = {
1280979,
1280985,
1280994,
1281066,
1281067,
1281068,
1281071,
1281072,
1281082,
1281083,
1281084,
1281085,
1281086,
1281102,
1281103,
1281104,
1281105,
1281106,
},
["Collect Craftsman"] = {
1280980,
1280986,
1280995,
},
["Collect Arches"] = {
1280981,
1280987,
1280993,
},
["Collect Tiered Roof"] = {
1280982,
1280983,
1281003,
1281061,
1281062,
1281063,
1281064,
1281065,
1281092,
1281093,
1281094,
1281095,
1281096,
1281097,
1281098,
1281099,
1281100,
1281101,
},
["Collect Filigree Window"] = {
1280996,
},
["Collect Planter Window"] = {
1280997,
},
["Collect Winged Window"] = {
1280998,
},
["Collect Elegant Dormer"] = {
1280999,
},
["Collect Simple Spire"] = {
1281000,
},
["Collect Faceted Spire"] = {
1281001,
},
["Collect Arched Spire"] = {
1281002,
},
["Collect Domed Phoenix Window - Plum"] = {
1281004,
},
["Collect Regal Phoenix Window - Plum"] = {
1281005,
},
["Collect Domed Phoenix Window - Charcoal"] = {
1281006,
},
["Collect Regal Phoenix Window - Charcoal"] = {
1281007,
},
["Collect Domed Phoenix Window - Emerald"] = {
1281008,
},
["Collect Regal Phoenix Window - Emerald"] = {
1281009,
},
["Collect Domed Phoenix Window - Ocean"] = {
1281011,
},
["Collect Regal Phoenix Window - Ocean"] = {
1281012,
},
["Collect Domed Phoenix Window - Sapphire"] = {
1281014,
},
["Collect Regal Phoenix Window - Sapphire"] = {
1281015,
},
["Collect Regal Dormer - Plum"] = {
1281016,
},
["Collect Regal Dormer - Charcoal"] = {
1281017,
},
["Collect Regal Dormer - Emerald"] = {
1281018,
},
["Collect Regal Dormer - Ocean"] = {
1281019,
},
["Collect Regal Dormer - Sapphire"] = {
1281020,
},
["Collect Arched Spire - Plum"] = {
1281021,
},
["Collect Arched Spire - Charcoal"] = {
1281022,
},
["Collect Arched Spire - Emerald"] = {
1281023,
},
["Collect Arched Spire - Ocean"] = {
1281024,
},
["Collect Arched Spire - Sapphire"] = {
1281025,
},
["Collect Elegant Dormer - Plum"] = {
1281027,
},
["Collect Domed Dormer - Plum"] = {
1281028,
},
["Collect Elegant Dormer - Charcoal"] = {
1281029,
},
["Collect Domed Dormer - Charcoal"] = {
1281030,
},
["Collect Elegant Dormer - Emerald"] = {
1281031,
},
["Collect Domed Dormer - Emerald"] = {
1281032,
},
["Collect Elegant Dormer - Ocean"] = {
1281033,
},
["Collect Domed Dormer - Ocean"] = {
1281034,
},
["Collect Elegant Dormer - Sapphire"] = {
1281035,
},
["Collect Domed Dormer - Sapphire"] = {
1281036,
},
["Collect Simple Spire - Plum"] = {
1281038,
},
["Collect Faceted Spire - Plum"] = {
1281039,
},
["Collect Sturdy Spire - Plum"] = {
1281040,
},
["Collect Elegant Spire - Plum"] = {
1281041,
},
["Collect Simple Spire - Charcoal"] = {
1281042,
},
["Collect Faceted Spire - Charcoal"] = {
1281043,
},
["Collect Sturdy Spire - Charcoal"] = {
1281044,
},
["Collect Elegant Spire - Charcoal"] = {
1281045,
},
["Collect Simple Spire - Emerald"] = {
1281046,
},
["Collect Faceted Spire - Emerald"] = {
1281047,
},
["Collect Sturdy Spire - Emerald"] = {
1281049,
},
["Collect Elegant Spire - Emerald"] = {
1281050,
},
["Collect Simple Spire - Ocean"] = {
1281051,
},
["Collect Faceted Spire - Ocean"] = {
1281052,
},
["Collect Sturdy Spire - Ocean"] = {
1281053,
},
["Collect Elegant Spire - Ocean"] = {
1281054,
},
["Collect Simple Spire - Sapphire"] = {
1281056,
},
["Collect Faceted Spire - Sapphire"] = {
1281057,
},
["Collect Sturdy Spire - Sapphire"] = {
1281058,
},
["Collect Elegant Spire - Sapphire"] = {
1281060,
},
["Collect Elegant Entryway - Plum"] = {
1281112,
},
["Collect Elegant Entryway - Charcoal"] = {
1281113,
},
["Collect Elegant Entryway - Emerald"] = {
1281114,
},
["Collect Elegant Entryway - Ocean"] = {
1281115,
},
["Collect Elegant Entryway - Sapphire"] = {
1281116,
},
["Collect Grand Entryway - Plum"] = {
1281117,
},
["Collect Grand Entryway - Charcoal"] = {
1281118,
},
["Collect Grand Entryway - Emerald"] = {
1281119,
},
["Collect Grand Entryway - Ocean"] = {
1281120,
},
["Collect Grand Entryway - Sapphire"] = {
1281121,
},
["Collect Stone Chimney - Nutmeg"] = {
1281125,
},
["Collect Stone Chimney - Rust"] = {
1281126,
},
["Collect Stone Chimney - Ocean"] = {
1281127,
},
["Collect Stone Chimney - Mustard"] = {
1281128,
},
["Collect Stone Chimney - Forest"] = {
1281129,
},
["Collect Scrap Metal Entry - Nutmeg"] = {
1281130,
},
["Collect Scrap Metal Entry - Rust"] = {
1281132,
},
["Collect Scrap Metal Entry - Ocean"] = {
1281133,
},
["Collect Scrap Metal Entry - Mustard"] = {
1281134,
},
["Collect Scrap Metal Entry - Forest"] = {
1281135,
},
["Collect Drawbridge Entry - Rust"] = {
1281136,
},
["Collect Drawbridge Entry - Nutmeg"] = {
1281137,
},
["Collect Drawbridge Entry - Ocean"] = {
1281138,
},
["Collect Drawbridge Entry - Mustard"] = {
1281139,
},
["Collect Drawbridge Entry - Forest"] = {
1281140,
},
["Collect Covered Entry - Nutmeg"] = {
1281141,
},
["Collect Covered Entry - Rust"] = {
1281142,
},
["Collect Covered Entry - Ocean"] = {
1281143,
},
["Collect Covered Entry - Mustard"] = {
1281144,
},
["Collect Covered Entry - Forest"] = {
1281145,
},
["Collect Woodland"] = {
1281146,
1281149,
1281152,
},
["Collect Embellished"] = {
1281147,
1281150,
1281153,
},
["Collect Stone"] = {
1281148,
1281151,
1281154,
},
["Collect Woodland Chimney - Violet"] = {
1281155,
},
["Collect Woodland Chimney - Nutmeg"] = {
1281156,
},
["Collect Woodland Chimney - Forest"] = {
1281157,
},
["Collect Woodland Chimney - Plum"] = {
1281158,
},
["Collect Woodland Chimney - Ocean"] = {
1281159,
},
["Collect Woodland Chimney - Ochre"] = {
1281160,
},
["Collect Tall Relic Chimney - Violet"] = {
1281161,
},
["Collect Tall Relic Chimney - Nutmeg"] = {
1281162,
},
["Collect Tall Relic Chimney - Forest"] = {
1281163,
},
["Collect Tall Relic Chimney - Plum"] = {
1281164,
},
["Collect Tall Relic Chimney - Ocean"] = {
1281165,
},
["Collect Tall Relic Chimney - Ochre"] = {
1281166,
},
["Collect Rustic Chimney - Violet"] = {
1281167,
},
["Collect Rustic Chimney - Nutmeg"] = {
1281168,
},
["Collect Rustic Chimney - Forest"] = {
1281169,
},
["Collect Rustic Chimney - Plum"] = {
1281170,
},
["Collect Rustic Chimney - Ocean"] = {
1281171,
},
["Collect Rustic Chimney - Ochre"] = {
1281172,
},
["Collect Embellished Chimney - Violet"] = {
1281173,
},
["Collect Embellished Chimney - Nutmeg"] = {
1281174,
},
["Collect Embellished Chimney - Forest"] = {
1281175,
},
["Collect Embellished Chimney - Plum"] = {
1281176,
},
["Collect Embellished Chimney - Ocean"] = {
1281177,
},
["Collect Embellished Chimney - Ochre"] = {
1281179,
},
["Collect Short Relic Chimney - Violet"] = {
1281180,
},
["Collect Short Relic Chimney - Nutmeg"] = {
1281181,
},
["Collect Short Relic Chimney - Forest"] = {
1281182,
},
["Collect Short Relic Chimney - Plum"] = {
1281183,
},
["Collect Short Relic Chimney - Ocean"] = {
1281185,
},
["Collect Short Relic Chimney - Ochre"] = {
1281186,
},
["Collect Woodland Entryway - Violet"] = {
1281187,
},
["Collect Woodland Entryway - Nutmeg"] = {
1281188,
},
["Collect Woodland Entryway - Forest"] = {
1281189,
},
["Collect Woodland Entryway - Ochre"] = {
1281190,
},
["Collect Woodland Entryway - Plum"] = {
1281191,
},
["Collect Woodland Entryway - Ocean"] = {
1281192,
},
["Collect Embellished Entryway - Violet"] = {
1281193,
},
["Collect Embellished Entryway - Nutmeg"] = {
1281195,
},
["Collect Embellished Entryway - Forest"] = {
1281196,
},
["Collect Embellished Entryway - Ochre"] = {
1281197,
},
["Collect Embellished Entryway - Plum"] = {
1281198,
},
["Collect Embellished Entryway - Ocean"] = {
1281199,
},
["Collect Rustic Entryway - Violet"] = {
1281200,
},
["Collect Rustic Entryway - Nutmeg"] = {
1281201,
},
["Collect Rustic Entryway - Forest"] = {
1281202,
},
["Collect Rustic Entryway - Ochre"] = {
1281203,
},
["Collect Rustic Entryway - Plum"] = {
1281204,
},
["Collect Rustic Entryway - Ocean"] = {
1281205,
},
["Collect Woodland Roof"] = {
1281206,
1281207,
1281208,
1281209,
1281210,
1281211,
1281224,
1281225,
1281226,
1281227,
1281228,
1281229,
1281242,
1281244,
1281245,
1281246,
1281247,
1281248,
},
["Collect Embellished Roof"] = {
1281212,
1281213,
1281214,
1281215,
1281216,
1281217,
1281230,
1281231,
1281232,
1281233,
1281234,
1281235,
1281249,
1281250,
1281251,
1281252,
1281253,
1281254,
},
["Collect Rustic Roof"] = {
1281218,
1281219,
1281220,
1281221,
1281222,
1281223,
1281236,
1281237,
1281238,
1281239,
1281240,
1281241,
1281255,
1281256,
1281257,
1281258,
1281259,
1281260,
},
["Collect Woodland Dormer - Violet"] = {
1281261,
},
["Collect Woodland Dormer - Nutmeg"] = {
1281262,
},
["Collect Woodland Dormer - Forest"] = {
1281263,
},
["Collect Woodland Dormer - Ochre"] = {
1281264,
},
["Collect Woodland Dormer - Plum"] = {
1281265,
},
["Collect Woodland Dormer - Ocean"] = {
1281266,
},
["Collect Relic Dormer"] = {
1281267,
},
["Collect Embellished Dormer - Violet"] = {
1281268,
},
["Collect Embellished Dormer - Nutmeg"] = {
1281269,
},
["Collect Embellished Dormer - Forest"] = {
1281270,
},
["Collect Embellished Dormer - Ochre"] = {
1281271,
},
["Collect Embellished Dormer - Plum"] = {
1281272,
},
["Collect Embellished Dormer - Ocean"] = {
1281273,
},
["Collect Woodland Tower - Violet"] = {
1281274,
},
["Collect Woodland Tower - Nutmeg"] = {
1281275,
},
["Collect Woodland Tower - Forest"] = {
1281276,
},
["Collect Woodland Tower - Ochre"] = {
1281277,
},
["Collect Woodland Tower - Plum"] = {
1281278,
},
["Collect Woodland Tower - Ocean"] = {
1281279,
},
["Collect Embellished Wood Tower - Violet"] = {
1281280,
},
["Collect Embellished Wood Tower - Nutmeg"] = {
1281281,
},
["Collect Embellished Wood Tower - Forest"] = {
1281282,
},
["Collect Embellished Wood Tower - Ochre"] = {
1281283,
},
["Collect Embellished Wood Tower - Plum"] = {
1281284,
},
["Collect Embellished Wood Tower - Ocean"] = {
1281285,
},
["Collect Rustic Stone Tower - Violet"] = {
1281286,
},
["Collect Rustic Stone Tower - Nutmeg"] = {
1281287,
},
["Collect Rustic Stone Tower - Forest"] = {
1281288,
},
["Collect Rustic Stone Tower - Ochre"] = {
1281289,
},
["Collect Rustic Stone Tower - Plum"] = {
1281290,
},
["Collect Rustic Stone Tower - Ocean"] = {
1281291,
},
["Collect Rustic Wood Tower - Violet"] = {
1281292,
},
["Collect Rustic Wood Tower - Nutmeg"] = {
1281293,
},
["Collect Rustic Wood Tower - Forest"] = {
1281294,
},
["Collect Rustic Wood Tower - Ochre"] = {
1281295,
},
["Collect Rustic Wood Tower - Plum"] = {
1281296,
},
["Collect Rustic Wood Tower - Ocean"] = {
1281297,
},
["Collect Embellished Stone Tower - Violet"] = {
1281298,
},
["Collect Embellished Stone Tower - Nutmeg"] = {
1281299,
},
["Nalorakk's Growl"] = {
1281300,
},
["Collect Embellished Stone Tower - Forest"] = {
1281301,
},
["Collect Embellished Stone Tower - Ochre"] = {
1281302,
},
["Collect Embellished Stone Tower - Plum"] = {
1281303,
},
["Collect Embellished Stone Tower - Ocean"] = {
1281304,
},
["Collect Woodland Window"] = {
1281305,
},
["Collect Relic Window"] = {
1281306,
},
["Collect Arched Window"] = {
1281307,
},
["Collect Lattice Window"] = {
1281308,
},
["Collect Embellished Window"] = {
1281309,
},
["[no visual][DNT] Target by iceGround within 30s"] = {
1281310,
},
["[no visual][DNT] Target by Calling within 30s"] = {
1281311,
},
["[no visual][DNT] Target by mythic bubble within 30s"] = {
1281312,
},
["[DNT] After Teleport - Maintain Summon"] = {
1281327,
1281497,
},
["Conjure Vellum"] = {
1281335,
1281336,
1281337,
},
["[DNT]Water Higher out of combat"] = {
1281338,
},
["[DNT] Decimus LBR Transition VFX"] = {
1281339,
},
["[DNT] Play Scene + Send Event"] = {
1281344,
},
["[DNT] Despawn Decimus Clone"] = {
1281345,
},
["[DNT] Cancel Convos + Cancel Cutscene Aura"] = {
1281350,
},
["Wave Event Convo B [DNT]"] = {
1281362,
},
["[DNT] Tree B - Present Marker"] = {
1281370,
},
["Submersed in Void"] = {
1281371,
1281375,
1287837,
},
["Draw in Void"] = {
1281379,
},
["Wave Event Convo C [DNT]"] = {
1281384,
},
["Wave Event Convo F [DNT]"] = {
1281385,
},
["Boss Kill RP Event"] = {
1281387,
},
["[DNT] Blue Armor"] = {
1281395,
},
["Ancient Relic"] = {
1281397,
1281398,
},
["TESTING VFX [DNT]"] = {
1281400,
},
["Midnight Preseason Delves"] = {
1281407,
1304440,
},
["[DNT] Diver Suit - Speed"] = {
1281414,
},
["[DNT] Red Armor"] = {
1281415,
},
["[DNT] Black Armor"] = {
1281416,
},
["[DNT] White Armor"] = {
1281417,
},
["[DNT] Green Armor"] = {
1281418,
},
["[DNT] Purple Armor"] = {
1281419,
},
["Necro Explosion - Destroyed - Way Smaller [DNT]"] = {
1281422,
},
["Ritual Underway [DNT]"] = {
1281432,
},
["[DNT] Play Soundkit - Invite Guest Kill Credit Sound"] = {
1281433,
},
["Carrying items [DNT]"] = {
1281451,
},
["Void Ruptures"] = {
1281453,
},
["Umbral Edge"] = {
1281468,
},
["Fel Channeling [DNT]"] = {
1281476,
},
["[DNT] Conversations"] = {
1281487,
1281492,
1281493,
1281494,
1281495,
1287239,
1288860,
},
["[DNT] Sitting"] = {
1281489,
},
["[DNT] Flower Invis Bunny FX"] = {
1281491,
},
["[DNT] Achievement - A Most Violent Loa"] = {
1281499,
},
["[DNT] Bee Pings Flowers"] = {
1281500,
},
["[DNT] Ping Star"] = {
1281501,
},
["[DNT] Flowers Pollinated Aura"] = {
1281502,
},
["[DNT] Flowers Pollinated Cover"] = {
1281504,
},
["Emergency Shield"] = {
1281506,
},
["Rage of the Protector"] = {
1281509,
1281510,
1292350,
1292379,
1292380,
1292382,
1292386,
1292392,
1292413,
1292414,
1292415,
1292416,
1292418,
1292421,
1292422,
1292425,
1292472,
1292473,
},
["[DNT] Give Ability - Command Lynx - Aura"] = {
1281514,
},
["Command Lynx"] = {
1281515,
},
["Void-Infused Weapon"] = {
1281517,
1281760,
},
["Oblivion Rush"] = {
1281533,
1281534,
},
["Necro Light Chest [DNT]"] = {
1281571,
},
["Guide of the Harvest"] = {
1281572,
1281573,
},
["Voidlight Bindings"] = {
1281574,
1281580,
},
["Gravity Swipe"] = {
1281582,
},
["Snake Killer"] = {
1281600,
},
["Flash Dive"] = {
1281602,
},
["[DNT]On Enter Combat Jump Charge"] = {
1281654,
},
["Almost Had Her"] = {
1281658,
},
["Help Noot"] = {
1281659,
},
["[DNT] Zul'jarra Fight Complete"] = {
1281660,
},
["[DNT] Noot Talk"] = {
1281661,
},
["[DNT] Despawn Noot Summon"] = {
1281662,
},
["[DNT] No Monologuing"] = {
1281664,
},
["[DNT] Zul'jarra Guardian"] = {
1281665,
},
["[DNT] Zul'jarra maintain"] = {
1281666,
},
["[DNT] Cancel Flamethrower"] = {
1281668,
},
["Enchanted Silvermoon Crystal"] = {
1281676,
},
["Silvermoon Supply Crate"] = {
1281677,
},
["Enchanted Thalassian Lantern"] = {
1281678,
},
["Enchanted Thalassian Tome"] = {
1281679,
},
["Enchanted Stationary Kit"] = {
1281680,
},
["[DNT] 6"] = {
1281681,
},
["[DNT] Spell 1"] = {
1281683,
},
["[DNT] Spell 2"] = {
1281684,
},
["[DNT] 3"] = {
1281685,
},
["[DNT] 4"] = {
1281686,
1281687,
1281688,
},
["Nurturing"] = {
1281689,
},
["Enriching"] = {
1281690,
},
["Jan'alai's Breath"] = {
1286857,
},
["[DNT] Palim died"] = {
1281697,
},
["Ping 10yd [DNT]"] = {
1281698,
},
["Ping Vision [DNT]"] = {
1281699,
},
["Ping Anywhere [DNT]"] = {
1281700,
},
["Portal to Faerie"] = {
1281721,
1281722,
1281723,
1281732,
1281733,
1281741,
1281753,
1281754,
1281755,
1281757,
},
["Icy Beam"] = {
1281724,
1292229,
1293931,
1293932,
1294119,
},
["<DNT> Fog Turned On"] = {
1281726,
},
["[DNT] Periodic Test Spell"] = {
1281746,
},
["Observation Grounds"] = {
1281747,
},
["12.1 Delves - TwilightsBlade02 - V04 - Snake: Feign Death"] = {
1281752,
},
["[DNT] Mass Flower Sparkles"] = {
1281768,
},
["Avid Learner's Supply Pack"] = {
1281792,
},
["Storming Tempest"] = {
1281841,
},
["Smashing Frenzy Target Small"] = {
1281850,
},
["Constellarium"] = {
1281855,
},
["[DNT] Cancel All Convos + Cancel ALO TLS"] = {
1281877,
},
["[DNT] Spell 2A"] = {
1281892,
},
["[DNT] Spell 2B"] = {
1281893,
},
["[DNT] Spell 2C"] = {
1281894,
},
["[DNT] Spell 2D"] = {
1281895,
},
["[DNT]Wind Wall Visual"] = {
1281904,
1319198,
},
["Plague Froth"] = {
1281907,
1281910,
1282078,
1295672,
},
["Tenacious Wind"] = {
1281919,
},
["Ula'tek Antidote A"] = {
1281936,
},
["Ula'tek Antidote B"] = {
1281938,
},
["Ula'tek Antidote C"] = {
1281939,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Interact"] = {
1281944,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Spawn Spell"] = {
1281968,
},
["[DNT] Disable VO"] = {
1281970,
1311011,
},
["[DNT] Credit Timer and Convo cleanup"] = {
1281977,
},
["Range Buff [DNT]"] = {
1281980,
},
["Fade to Black [DNT]"] = {
1281983,
},
["Ride Me [DNT]"] = {
1281984,
1281985,
},
["Teleport to Ground [DNT]"] = {
1281989,
},
["Threat Reduction [DNT]"] = {
1281990,
},
["Update All - Self [DNT]"] = {
1281992,
},
["Dummy - Zul'jan Boss - Visibility Aura [DNT]"] = {
1281993,
},
["[DNT] Teleport to Korthia"] = {
1281996,
},
["Reminded"] = {
1281998,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - onSpawn"] = {
1282003,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Exit"] = {
1282015,
},
["Animated Bench"] = {
1282100,
},
["Summon Add 06"] = {
1282025,
1282026,
},
["[DNT] Mask VFX"] = {
1282030,
},
["Flag Tracker [DNT]"] = {
1282033,
},
["Vorasius"] = {
1282041,
},
["Fallen-King Salhadaar"] = {
1282042,
},
["Siege Weapon"] = {
1282045,
},
["[DNT] Switch Seat Dummy"] = {
1282063,
},
["[DNT]Stabilizing Singularity"] = {
1282064,
},
["[DNT] Tomb Time"] = {
1282066,
1282072,
},
["Gaze of Ula'tek"] = {
1282084,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - NOT WALKING"] = {
1282079,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - WALKING"] = {
1282088,
},
["[DNT] Soulcoil FX - Base"] = {
1282098,
},
["[DNT] Despawn Tomb Time"] = {
1282101,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Bench - Temp Root"] = {
1282104,
},
["[DNT] Revert Objective Test"] = {
1282107,
},
["Heirloom Blossom Nectar"] = {
1282111,
},
["Adaptive Infection"] = {
1282159,
1282184,
},
["Flames of Atal'Utek"] = {
1282118,
1308806,
},
["[dnt] Quest Item Usable"] = {
1282121,
},
["Desperate Leap"] = {
1282139,
1282140,
1285968,
},
["[DNT] Alndust Split"] = {
1282142,
},
["[DNT] Housing - Tutorials - Feathering the Nest Failsafe - Launch"] = {
1282145,
},
["[DNT] Feathering the Nest Failsafe"] = {
1282146,
},
["[DNT] Cancel Spear Aura"] = {
1282150,
},
["[DNT] This Old Hearth Fixup"] = {
1282153,
},
["[DNT] Summon Nightmare Cache"] = {
1282157,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass"] = {
1282158,
},
["Blooming Burst"] = {
1282160,
1282161,
1282163,
1282164,
1282165,
1282166,
1282198,
1282199,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Start"] = {
1282169,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Countdown"] = {
1282172,
},
["Void Apocalypse"] = {
1282190,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Reset"] = {
1282192,
},
["Nalorakk Tears Snake [DNT]"] = {
1282194,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Pause"] = {
1282196,
},
["[DNT] Cancel Clientscene + Abandon Vehicle (No Teleport)"] = {
1282197,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Add Minute"] = {
1282200,
},
["Strength in Shadows"] = {
1282201,
},
["12.0.5 Event - Prop Hunt - Reward - Toy - Hourglass - Subtract Minute"] = {
1282205,
},
["Language Hara'ni"] = {
1282215,
},
["Collect DO NOT USE - new asset coming - Well-Lit Incontinental Couch"] = {
1282216,
},
["Cosmetic - On Fire [DNT]"] = {
1282219,
1303784,
},
["Cleanup After Cutscene SFO - Cancel Version [DNT]"] = {
1282220,
},
["[DNT] Give Vista Point Rep"] = {
1282224,
1282225,
1282226,
1282227,
},
["Speared!"] = {
1282228,
},
["[DNT]Light Source"] = {
1282230,
},
["[DNT] Talking Head: Scenario C3 S2"] = {
1282255,
},
["[DNT] Talking Head: Scenario C4 S2"] = {
1282257,
},
["[DNT] Talking Head: ZA Scenario C1 S4"] = {
1282261,
},
["Second Cut"] = {
1282271,
1282417,
},
["12.1 Delves - Mixed01 - V04 - Envenomed Denizen: Turn Evil"] = {
1282273,
},
["[DNT] Backup Tomb Time"] = {
1282277,
},
["Prey Clutched"] = {
1282285,
},
["Volatile Venom"] = {
1282419,
1292156,
1292157,
1292287,
1292289,
1292576,
1310005,
},
["Lightbloom Inundation"] = {
1282296,
},
["[DNT] No Tokka"] = {
1282297,
},
["Ofi's Lightning Familiar"] = {
1282299,
},
["Summon Ofi's Lightning Familiar"] = {
1282310,
},
["Atal'Utek's Fulmination"] = {
1282313,
1308975,
},
["[DNT] Cosmetic - Light Explosion Self"] = {
1282341,
},
["Cosmetic - TRIBUTE - Chris Burnett - Hold Magnifying Glass [DNT]"] = {
1282342,
},
["Sentinel Assistance"] = {
1282344,
},
["[DNT] Charter Quest Relaunch"] = {
1282349,
},
["Unrelenting Maelstrom"] = {
1282364,
},
["Enc 0 Immune (DNT)"] = {
1282370,
},
["[DNT] Toss Honeycomb - Aura"] = {
1282376,
},
["[DNT] Toss Honeycomb - Impact Damage"] = {
1282378,
},
["Toss Honeycomb"] = {
1282388,
},
["Scenario Transition - Apply [DNT]"] = {
1282391,
},
["Scenario Transition - Cancel [DNT]"] = {
1282392,
},
["Coalesced Venom"] = {
1282403,
1299781,
},
["Seeping Gore"] = {
1282427,
1282480,
1282499,
},
["Create Overcharged Manacell"] = {
1282438,
1283540,
1289848,
},
["[DNT] Event Bonus - Random Event Triggered"] = {
1282443,
1282445,
1282446,
},
["Light Dizzy"] = {
1282462,
},
["AI Brains - Talk, Question, Yes, No [STANDING] - Pt 01 - Breakable [DNT]"] = {
1282472,
},
["[dnt] Idago Freed Sound"] = {
1282479,
},
["Fangs of the Coiled Altar"] = {
1282487,
1282500,
1282526,
1283242,
1289895,
1306584,
1306586,
},
["Boon of Persistence"] = {
1282488,
1282490,
},
["Boon of Alacrity"] = {
1282491,
1282492,
},
["Boon of Prosperity"] = {
1282493,
1282494,
1286184,
1286218,
},
["Boon of Glory"] = {
1282496,
1282497,
},
["[DND] Throne - Enter - Summon Clone"] = {
1282514,
},
["Twinfang Toxin"] = {
1282520,
},
["[DNT] Restored Coffer Key"] = {
1282521,
1282530,
},
["cancel invis"] = {
1282524,
},
["Ghost Suicide"] = {
1282578,
},
["Engineering a Chilly Blaster"] = {
1282583,
},
["[DNT] Cosmetic - Holy Meditation"] = {
1282584,
},
["Drop the Blaster"] = {
1282586,
},
["Fonts of Madness"] = {
1282613,
1282673,
},
["Summon Satchel"] = {
1282592,
},
["[DNT] Loot Summon to Threat List"] = {
1282594,
},
["Catalytic Bile"] = {
1282874,
1282931,
},
["Mana Disrupted"] = {
1282604,
},
["[DNT] Cosmetic - Scroll check"] = {
1282614,
},
["[PH] Attacker Aura - Tree B"] = {
1282630,
},
["[PH] Attacker Aura - Heating Up - Tree B"] = {
1282632,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Low"] = {
1282637,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Low"] = {
1282640,
},
["[DNT] Alayshen Read Idle"] = {
1282641,
},
["[DNT] Backup"] = {
1282644,
},
["[DNT] Cosmetic - Holy Scroll v2"] = {
1282645,
},
["[DNT] Cosmetic - Holyfire Hand"] = {
1282652,
1312031,
},
["Point Blank"] = {
1282658,
},
["12.0.1_[TAZ] Play Bartender Cameo Timeline Scene (DNT)"] = {
1282669,
},
["On the Clock"] = {
1282696,
},
["Patrols"] = {
1282714,
1291109,
},
["Tainted Corpses"] = {
1282739,
},
["[DNT] Encounter - Despawn unit if no active encounter"] = {
1282772,
},
["Ascendant Voidcore"] = {
1282778,
},
["Ascendant Voidforged"] = {
1282784,
1282787,
1282876,
},
["[DNT] Jump to Surface"] = {
1282833,
},
["[DNT] Jump to Surface - Knockback"] = {
1282835,
},
["[DNT] Jump to Surface - LOS Check"] = {
1282838,
1282840,
},
["Gral's Waders"] = {
1282846,
},
["Fade Region [DNT]"] = {
1282847,
1282850,
1282858,
},
["[DNT] 12.1 - Housing - Endeavor - Ohn'ahran Plains - Teleport (RPS)"] = {
1282855,
},
["Leyline Burst"] = {
1282880,
},
["Trial of Style Situations"] = {
1282881,
},
["Equip Trial of Style Transmog Outfit"] = {
1282882,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Spawn Spell"] = {
1282884,
},
["Sickening Bite"] = {
1282892,
1300263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Arrival"] = {
1282896,
},
["DNT [Send Event]"] = {
1282898,
},
["[DNT] Cosmetic - Diver Helm"] = {
1282900,
},
["[DNT] Port to Orgrimmar"] = {
1282908,
},
["[DNT] Port to Stormwind"] = {
1282910,
},
["[DNT] Flag Tracking Quest - 95247"] = {
1282912,
},
["[DNT] - BETA - Flag Unlock Content Scaling"] = {
1282922,
},
["[DNT] Talking Head: ZA Scenario C3 S3"] = {
1282923,
},
["Gate Marker"] = {
1282928,
1291124,
1291125,
1291126,
},
["Storming Soulfont"] = {
1282932,
1282934,
1282942,
1282963,
},
["[DNT] Ambush Alert"] = {
1282933,
},
["Iceblade Flurry"] = {
1282937,
},
["[DNT] Boss Emote - Ambush"] = {
1282939,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Excellence"] = {
1282940,
1294416,
1294418,
1294425,
},
["Cluster Weakness"] = {
1282944,
},
["Hero's Trove"] = {
1282946,
},
["Gate Opener"] = {
1282952,
1282958,
1291127,
1291128,
1291129,
},
["Gatekeeper"] = {
1282959,
},
["Gate Check"] = {
1282960,
1282961,
1282962,
},
["Stormscatter Orbs"] = {
1282967,
1282970,
},
["[DNT] Throw Treat"] = {
1282988,
},
["[DNT] Bakar Snags Treat"] = {
1282989,
},
["[DNT] Feed Credit Ping"] = {
1282992,
},
["[DNT] Shark Explode"] = {
1282998,
},
["[DNT] Shark Explode - Scale"] = {
1282999,
},
["[DNT] Talking Head: Scenario C3 S4"] = {
1283000,
},
["Max Offerings Acquired"] = {
1283004,
},
["[DNT] Shark Explode - Missiles"] = {
1283015,
},
["[DNT] Kill Credit - Agility Course - Checkpoint"] = {
1283025,
},
["[DNT] Kill Credit - Agility Course - End"] = {
1283026,
},
["Trigger IGC - TSA [DNT]"] = {
1283035,
},
["Ley-Torn Skies"] = {
1283036,
},
["[DNT] Feed - Override Aura"] = {
1283056,
},
["[DNT] Kill Credit: Shark"] = {
1283059,
},
["[DNT Spawn Storm LT"] = {
1283063,
},
["Sszorak"] = {
1283077,
},
["Mutagenic Monstrosity"] = {
1283090,
},
["[DNT] Consumptor Summon On Matrean - Periodic Aura"] = {
1283091,
},
["Mutant Regeneration"] = {
1283094,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Cast"] = {
1283099,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro NPC: Taxi Arrival"] = {
1283102,
},
["[DNT]Energize Whole"] = {
1283125,
},
["[DNT]Energize start"] = {
1283126,
},
["Poisonous Grasp"] = {
1283131,
},
["Drenching Surge"] = {
1283149,
},
["Combine Ascendant Voidshards"] = {
1283168,
},
["[DNT] Toxic Water"] = {
1283230,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A: Spawn Spell"] = {
1283232,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A1: Interact"] = {
1283235,
},
["GENERIC Spell Visual: Poof"] = {
1283240,
},
["[DNT] Wolf Pup Color Shift"] = {
1283245,
1283445,
1283446,
1283449,
1283451,
},
["Summon Webmage"] = {
1283246,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A2: Interact"] = {
1283256,
},
["[dnt] Arcane Conduit Knockback"] = {
1283259,
},
["[DNT] Convo end"] = {
1283261,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A3: Interact"] = {
1283262,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A4: Interact"] = {
1283263,
},
["12.1 Delves - TwilightsBlade01 - V04 - Quest Target A5: Interact"] = {
1283264,
},
["Stop Timeline Scene (DNT)"] = {
1283274,
},
["Noxious Ground"] = {
1283281,
1283283,
1287125,
1287133,
1287165,
1312792,
1312796,
1312797,
1314193,
},
["Attack This One"] = {
1283282,
},
["Spirit Cohesion"] = {
1283291,
1283292,
1283294,
1283302,
1283309,
},
["The Enraged Tides"] = {
1283296,
1299530,
},
["Diminished Alndust Ward"] = {
1283314,
},
["Control the Shrine"] = {
1283317,
},
["Light Lethargy"] = {
1283367,
},
["Subduer Cleanup [DNT]"] = {
1283369,
},
["Blessing Light Shard"] = {
1283378,
},
["Relic Overload"] = {
1283381,
},
["[DNT] Gate Visual"] = {
1283383,
1283384,
},
["[DNT] Gather Zapgut Glands"] = {
1283388,
},
["Disgorge Mana"] = {
1283396,
1283397,
},
["Displacer Beam"] = {
1283411,
},
["12.1 Delves - TwilightsBlade01 - V04 - Placed T1s: Spawn [Periodic Missile]"] = {
1283408,
},
["AI Brain - Generic - Spell Visual: Sleep"] = {
1283415,
},
["Move Here"] = {
1283417,
},
["Midnight Endgame"] = {
1283431,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Convo"] = {
1283438,
},
["Endgame Pop Up"] = {
1283440,
},
["12.1 Delves - TwilightsBlade01 - V04 - Intro Taxi: Go T3 Patrol"] = {
1283450,
},
["[DNT] Ping Stray for Flee"] = {
1283452,
},
["Runner of the Gnomes"] = {
1283453,
1283454,
},
["[DNT] Flying Ethereal Ping"] = {
1283456,
},
["Great Job!"] = {
1283458,
},
["Alndust Shower"] = {
1283468,
},
["Alndust Ward"] = {
1283469,
},
["[dnt] Channel: Anguish Beam to Target (reversed)"] = {
1283472,
},
["Extinguished Faith"] = {
1283473,
},
["[DNT] Clone Stray"] = {
1283516,
},
["[DNT] Stray Befriended"] = {
1283518,
},
["Nexus Skiff"] = {
1283519,
},
["Pet Stray"] = {
1283524,
},
["Minefield"] = {
1289671,
},
["[dnt] Imbuing"] = {
1283526,
},
["[DNT] Player Cred for Stray Dropoff"] = {
1283528,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - View Chest"] = {
1283532,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Summon"] = {
1283534,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Spawn [Periodic]"] = {
1283537,
},
["Nexus Feedback"] = {
1283538,
},
["Nexus Barrier"] = {
1283539,
1283543,
},
["12.0.5 Event - Prop Hunt - Label Bunny - GAME OVER - Stat - Victory"] = {
1283548,
},
["Guiding Pup"] = {
1283549,
1283550,
1310790,
1310791,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Summon"] = {
1283551,
},
["Energy Depleted"] = {
1283554,
},
["Infiltrating!"] = {
1283556,
},
["Carrying Oddball \"Ingredient\""] = {
1283560,
1284223,
1284224,
1284225,
1307689,
1307693,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Boot: Summon"] = {
1283562,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Boot"] = {
1283569,
},
["Venompool Trap"] = {
1283609,
1283610,
1283617,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283621,
},
["Death Knight - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283622,
},
["[DNT] Talking Head: ZA Scenario C1 S2"] = {
1283624,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283625,
},
["Demon Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283628,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283629,
},
["Hunter- Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283630,
},
["Mage - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283634,
},
["Mage - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283635,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283637,
},
["Rogue - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283639,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283640,
},
["Warlock - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283641,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283642,
},
["Warrior - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283643,
},
["Set Health 75%, No Regen - Self [DNT]"] = {
1283645,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283647,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283648,
},
["Druid - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283649,
},
["Druid - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283650,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283651,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283652,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283653,
},
["Evoker - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283654,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283655,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283656,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283657,
},
["Shaman - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283658,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283659,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283660,
},
["Favoritest Toy"] = {
1283661,
1284438,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283662,
},
["Paladin - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283663,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283664,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283665,
},
["Monk - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283666,
},
["Monk - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283667,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc"] = {
1283668,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc"] = {
1283669,
},
["Priest - Midnight PrePatch - 11.2 Class Set 2pc - Healing"] = {
1283670,
},
["Priest - Midnight PrePatch - 11.2 Class Set 4pc - Healing"] = {
1283671,
},
["[DNT] Cage"] = {
1283674,
},
["[DNT] Vehicle 01 - Maintain"] = {
1283676,
1285887,
},
["[DNT] Vehicle 01 - Summon"] = {
1283677,
1285886,
},
["Generic: Turn-in Circle, Cyan"] = {
1283682,
},
["[PH] Fire Bomb"] = {
1283686,
1283688,
1283694,
},
["Ascendant Nilhammer"] = {
1283706,
1283779,
},
["[DNT] Poison Missile Cosmetic"] = {
1283714,
},
["Kapara Smash"] = {
1283722,
},
["Check on Stray"] = {
1283724,
},
["Portal [DNT]"] = {
1283728,
},
["Teleport to Astalor's Sanctum"] = {
1283730,
},
["Prop Hunt Trap Choice: Void Sphere"] = {
1283748,
},
["[DNT] Ping Stray for Follow"] = {
1283752,
},
["Victory's Gain"] = {
1283753,
},
["Victory's Price"] = {
1283754,
},
["Prop Hunt Trap Choice: Sand Trap"] = {
1283759,
},
["Prop Hunt Trap Choice: Smoke and Mirrors"] = {
1283760,
},
["Prop Hunt Trap Choice: Songbird"] = {
1283762,
},
["[dnt] Health reduction no regen"] = {
1283764,
},
["[DNT] Script-Spawned Creature Monitor"] = {
1283766,
},
["Transmute Hungering Oblivium"] = {
1283781,
},
["12.0.5 Prop Hunt - Reward Chest - No Reward"] = {
1283789,
},
["Pufflung Bubble"] = {
1283803,
1283804,
},
["[DNT] Walkable Pup Poops"] = {
1283812,
},
["[DNT] Ping Walkable Pup"] = {
1283813,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Complete Spawn Spell"] = {
1283815,
},
["Leash Pup"] = {
1283819,
1287395,
},
["[DNT] Ping Leasher"] = {
1283820,
},
["Reset Check"] = {
1283824,
1283827,
},
["[DNT] Player Cred for Poop Pickup"] = {
1283826,
},
["Axegrinder"] = {
1283832,
1283834,
1283836,
1283839,
1283840,
1283841,
1285017,
1301081,
1301111,
1301112,
1301113,
1301114,
1302130,
1311619,
1312846,
},
["Treat Station Readiness"] = {
1283833,
},
["[DNT] Companion Roc Mount - Master - Audio"] = {
1283845,
},
["Guard Salute (DNT)"] = {
1283848,
},
["[DNT] Companion Roc Mount - Head - Avian"] = {
1283851,
},
["[DNT] Companion Roc Mount - Head - Feline"] = {
1283852,
},
["[DNT] Companion Roc Mount - Head - Draconic"] = {
1283853,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Last Hider Traveled"] = {
1283859,
},
["Summon Attendant (DNT)"] = {
1283863,
1283864,
},
["12.0.5 Event - Prop Hunt - Winner's Podium - Stats - Highest Hider Traveled"] = {
1283865,
},
["Excited Earth Elemental Periodic"] = {
1283879,
},
["[DNT] Travel Pack"] = {
1283880,
},
["[DNT] Cooldown Always Secret Test Spell"] = {
1283884,
},
["[DNT] Cooldown Never Secret Test Spell"] = {
1283885,
},
["Make Grid"] = {
1283886,
},
["Rock Eruption"] = {
1283887,
1283889,
},
["[DNT] Aura Never Secret Test Spell"] = {
1283888,
},
["Mage Grid - Wall Piece"] = {
1283890,
},
["Very Large Rock"] = {
1283893,
},
["[DNT] Aura Always Secret Test Spell"] = {
1283894,
},
["[DNT] Spell Cast Always Secret Test Spell"] = {
1283895,
},
["[DNT] Spell Cast Never Secret Test Spell"] = {
1283896,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Last Hider Traveled"] = {
1283898,
},
["12.0.5 Prop Hunt - Winner's Podium - LABEL - Highest Hider Traveled"] = {
1283900,
},
["[DNT] Hawkstrider Packs"] = {
1283902,
},
["Nemesis Invasion"] = {
1283918,
},
["Use Hotel Back Entrance (DNT)"] = {
1283927,
},
["[DNT] Accept Treats"] = {
1283931,
},
["Coalescing Magic"] = {
1283942,
},
["Cleansing Boost"] = {
1283944,
},
["Health Abundance"] = {
1283946,
},
["Quick Magics"] = {
1283947,
},
["Speeding Away"] = {
1283948,
},
["Ritual Resiliency"] = {
1283951,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Cancel Spawn Spell"] = {
1283953,
},
["12.1 Delves - TwilightsBlade01 - V04 - T1 Melee Dupe: Spawn Spell"] = {
1283957,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 2: Throw Ingredient"] = {
1283967,
},
["Ritual Power"] = {
1283983,
},
["Devouring Host Boss"] = {
1283997,
},
["<DNT> Future Power"] = {
1284003,
1284004,
1284135,
1284136,
1284142,
1284143,
1284149,
1284150,
1284157,
1284158,
1284161,
1284162,
},
["Fragility"] = {
1284474,
1288765,
1288767,
},
["Carry Basket"] = {
1284028,
},
["Soulcoil Well"] = {
1284032,
1285620,
1285623,
1300735,
},
["Soulcoil Rite"] = {
1284033,
1288780,
1290407,
},
["Uncoiled Rage"] = {
1284034,
},
["Teleport to Uldaman"] = {
1284037,
},
["[DNT] Dead Fish Poison Cosmetic"] = {
1284047,
},
["[DNT] Push Loot: Zapgut Gland"] = {
1284051,
},
["[DNT] Ping Zapgut Gland"] = {
1284052,
},
["[DNT] Summon Zapgut Gland"] = {
1284053,
},
["[DNT] Zapgut Gland Cosmetic"] = {
1284057,
},
["[DNT] Create Area Trigger @ Eel Dest"] = {
1284058,
},
["Radiation Wave"] = {
1284059,
},
["[DNT] Push Loot: Zapgut Gland - Dummy Missile"] = {
1284065,
},
["Dissonant Reflections"] = {
1284081,
},
["Dissonant Reflection"] = {
1284082,
1289906,
},
["[DNT] Alliance Pup Guardian"] = {
1284088,
},
["Walking Pup"] = {
1284089,
1284100,
1291661,
1306222,
1306223,
},
["Mount Fix Up (DNT)"] = {
1284090,
},
["Binding Nebula"] = {
1284101,
1284104,
1284105,
1284106,
},
["[DNT] Horde Pup Guardian"] = {
1284099,
},
["Possession Barrage"] = {
1284103,
1292055,
1306988,
},
["Hollowing Strikes"] = {
1284110,
},
["Somewhat Hollowed"] = {
1284120,
},
["Very Hollowed"] = {
1284121,
},
["VERY, Very Hollowed"] = {
1284122,
},
["Tendril Grip"] = {
1284130,
},
["Slow Growth"] = {
1284131,
},
["Dry Corpses"] = {
1284132,
},
["Detoxins"] = {
1284133,
},
["Scroll Given"] = {
1284134,
},
["Boon Interference"] = {
1284137,
},
["Buff Swap"] = {
1284138,
},
["Overwhelming Protection"] = {
1284139,
},
["Cutting Through"] = {
1284140,
},
["Ritual Versatility"] = {
1284141,
},
["Under the Watchmen"] = {
1284144,
},
["General Battle"] = {
1284145,
},
["Minding Your Business"] = {
1284146,
},
["Dangerous Removal"] = {
1284147,
},
["Reversed Magics"] = {
1284152,
},
["Banner Balance"] = {
1284153,
},
["Messing With the Army"] = {
1284154,
},
["Ritual Prowess"] = {
1284155,
},
["Sanity Awareness"] = {
1284160,
},
["Less-Oppressive Magics"] = {
1284163,
},
["[DNT] Interstitial 02 - Complete"] = {
1284170,
},
["Magical Gaps"] = {
1284171,
},
["Additional Dangers"] = {
1284172,
},
["Reduced Dangers"] = {
1284173,
},
["Treasure Delving"] = {
1284174,
},
["Treasure Overwhelming"] = {
1284175,
},
["[DNT] Arm Clue"] = {
1284184,
},
["[DNT] Collar Clue"] = {
1284185,
},
["Ghost Appears"] = {
1284186,
},
["Aura: Can Click Scales"] = {
1284187,
},
["Aura: Can Click Guts"] = {
1284188,
},
["Aura: Can Click Pearl"] = {
1284189,
},
["Pungent Concoction"] = {
1284190,
},
["Living Venom"] = {
1284207,
1284430,
1284431,
1284432,
1284445,
1284446,
1284455,
1291368,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 3: Throw Ingredient"] = {
1284218,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron 5: Throw Ingredient"] = {
1284219,
},
["Blessing of Abyssal Power"] = {
1284220,
},
["Abyssal Power"] = {
1284226,
1284227,
},
["[DNT] Flag Havoc Tracking Event"] = {
1284233,
},
["Venom Coagulation"] = {
1284252,
1284429,
1284454,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Boot"] = {
1284283,
},
["Push Loot Hastily Written Note J (DNT)"] = {
1284284,
},
["Push Loot Hastily Written Note N (DNT)"] = {
1284285,
},
["Push Appropriate Letter (DNT)"] = {
1284286,
},
["[DNT] Talking Head: Scenario C4 S4"] = {
1284301,
},
["Toss on Fire"] = {
1284304,
},
["Add Ingredients"] = {
1284342,
},
["[DNT] Cancel Function Auras"] = {
1284351,
},
["[DNT] Ingredient Ping"] = {
1284354,
},
["[DNT] Ofi Summon"] = {
1284360,
},
["[DNT] No more Ofi"] = {
1284364,
},
["Setting the Egg"] = {
1284378,
},
["Hatchlings"] = {
1284380,
},
["[DNT] Cosmetic Poof"] = {
1284387,
},
["[DNT] Ping Friends"] = {
1284388,
},
["Summoning VFX [DNT]"] = {
1284390,
},
["Shrine Missiles VFX [DNT]"] = {
1284391,
},
["Activate Summoning 1 [DNT]"] = {
1284392,
},
["Activate Summoning 2 [DNT]"] = {
1284393,
},
["Summoned Skeleton VFX [DNT]"] = {
1284395,
},
["Summoning Unit VFX [DNT]"] = {
1284396,
},
["Wave Event Convo 0 [DNT]"] = {
1284397,
},
["Might of the Amani"] = {
1284399,
},
["Play StayAwhile ERP 1 [DNT]"] = {
1284412,
},
["Play StayAwhile ERP 2 [DNT]"] = {
1284413,
},
["Play StayAwhile TRO 2 [DNT]"] = {
1284414,
},
["Play StayAwhile TRO 1 [DNT]"] = {
1284415,
},
["Abandon Quest / Complete Quest [DNT]"] = {
1284417,
},
["Cancel Tracker [DNT]"] = {
1284418,
},
["KC: 50% Bar Fill [DNT]"] = {
1284420,
},
["Toxic Droplets"] = {
1284441,
1284443,
1284444,
1284447,
1284449,
1285799,
},
["Empowering Slam"] = {
1284458,
1284459,
},
["[DNT]Bronze Affix Marker Spell"] = {
1284462,
},
["[DNT]Bronze Affix Odd Week Marker Aura"] = {
1284464,
},
["[DNT]Bronze Affix Even Week Marker Aura"] = {
1284465,
},
["Blighted Blood"] = {
1284484,
},
["Accepted Nebulous Voidcore Tutorial"] = {
1284478,
},
["Bloodvenom Injection"] = {
1284487,
},
["Mark of Acid"] = {
1284494,
1284499,
},
["[DNT] BOSS 02 Aura"] = {
1284496,
},
["[DNT] BOSS 03 Aura"] = {
1284498,
},
["[DNT] BOSS 01 Teleport"] = {
1284507,
},
["[DNT] BOSS 02 Teleport"] = {
1284508,
},
["[DNT] BOSS 03 Teleport"] = {
1284509,
},
["[DNT] Destroy Priestess"] = {
1284518,
},
["[DNT] Encounter Event"] = {
1284520,
1285655,
1288553,
1289688,
1289997,
},
["[DNT] BOSS Stun"] = {
1284537,
},
["Evaluate [DNT]"] = {
1284538,
1291406,
},
["[DNT] Ping Trolls"] = {
1284544,
},
["Carrying Venomous Ooze"] = {
1284546,
},
["Throw Venomous Ooze"] = {
1284553,
},
["[DNT] Cancel Sniffenseeker Guardian"] = {
1284555,
},
["Toxic Vapor"] = {
1284563,
},
["[DNT] Cosmetic Venom Missile"] = {
1284562,
1284565,
1284585,
},
["[DNT] Circle Visual"] = {
1284568,
1284603,
},
["[DNT] Venomancer Cosmetic"] = {
1284570,
},
["[DNT] Reward Controller"] = {
1284571,
},
["Larva Death"] = {
1284572,
},
["[DNT] Cancel Vehicle Auras"] = {
1284581,
},
["Hemorrhaging"] = {
1284586,
},
["Carrying Spirit Urn"] = {
1284587,
},
["Vitriolic Stasis"] = {
1284610,
1284626,
1284719,
1284721,
1284735,
1284736,
},
["Helical Toxins"] = {
1284799,
1284801,
1284802,
1284810,
1284940,
1288336,
1288341,
1301781,
1301782,
1301853,
1301854,
},
["[DNT] Unlocking"] = {
1284593,
},
["Throw Spirit Urn"] = {
1284596,
},
["Nullaeus Spawn [DNT]"] = {
1284598,
},
["[DNT] Wild Witch Controller"] = {
1284600,
},
["Doomsayer Advert (DNT)"] = {
1284605,
},
["Bloodsoaked"] = {
1284613,
},
["Carrying Petrified Egg"] = {
1284624,
},
["Throw Petrified Egg"] = {
1284629,
},
["[DNT] Lumber Mailer"] = {
1284630,
},
["[DNT] Send Mailer"] = {
1284637,
1284681,
1284682,
1284683,
1284684,
1284685,
1284686,
1284687,
1284688,
1284690,
1284691,
1284692,
},
["Venoumous Ooze"] = {
1284651,
},
["Bloodsoaked FX"] = {
1284653,
},
["Petrified Egg"] = {
1284654,
},
["[PH] Golden Ashened Cataclysm"] = {
1284656,
},
["Toss Spirit Urn"] = {
1284657,
},
["Toss Ooze"] = {
1284660,
},
["Familiar Death"] = {
1284662,
},
["Push event01 [DNT]"] = {
1284673,
},
["Push event02 [DNT]"] = {
1284674,
},
["Push event03 [DNT]"] = {
1284675,
},
["Push event04 [DNT]"] = {
1284676,
},
["[DNT] Teleport inside Temple"] = {
1284693,
1284694,
1284695,
},
["[DNT] All Objectives Complete"] = {
1284704,
},
["[DNT] Cancel Vehicle Auras + Teleport to Start"] = {
1284706,
},
["[DNT] First Area NOT Complete"] = {
1284707,
},
["Bouncing Mana Bomb"] = {
1284714,
1284718,
},
["Mana Pool"] = {
1284715,
},
["Masterful Feint"] = {
1284726,
1284730,
},
["Venom Energy"] = {
1284728,
},
["Vitriolic Energy"] = {
1284729,
1285190,
},
["Unstable Conduit"] = {
1285384,
1285402,
},
["[DNT] Look At Testing - Ping Creature"] = {
1284742,
},
["Push Appropriate Convo (DNT)"] = {
1284755,
},
["Shrine Hex VFX [DNT]"] = {
1284757,
},
["Reciting a Spell"] = {
1284779,
},
["Gloom Expulsion"] = {
1284785,
1284795,
},
["Conflagrating Expulsion"] = {
1284815,
},
["[DNT]Route Messaging"] = {
1284820,
1284821,
1284990,
},
["Termination Matrix"] = {
1284933,
},
["[DNT]Lindormi Path Visual"] = {
1284944,
1284949,
},
["[DNT]Lindormi Path Visual (Missiles Version)"] = {
1284959,
1284960,
},
["[DNT] Conversation Start: Stage 02"] = {
1284974,
},
["[DNT] Conversation Start: Stage 02 -> Stage 03"] = {
1284975,
},
["Sending Lost Cat Home"] = {
1284979,
},
["[DNT] Cancel Conversations"] = {
1284982,
},
["Burst Stun Proc"] = {
1284991,
},
["+20 Midnight Fishing"] = {
1284998,
},
["Endeavor Vendor [DNT]"] = {
1285005,
},
["[DNT] Collect lost animals"] = {
1285006,
},
["Soul Sphere Released"] = {
1285012,
1285597,
1285902,
1285946,
1291526,
1291527,
},
["Soul Sphere"] = {
1285016,
1285029,
1285914,
1291523,
1291524,
1291572,
},
["Launch Jaina"] = {
1285045,
1285046,
1285048,
1285049,
},
["Summon Paranormal Flight"] = {
1285050,
},
["Gravitic Orb"] = {
1285066,
},
["[DNT] Cosmetic Arrow Missile"] = {
1285125,
1285126,
1285127,
},
["[DNT] First Area Complete - Conversation"] = {
1285128,
},
["[DNT] Cancel Missiles"] = {
1285131,
},
["[DNT] Checkpoint Cosmetic Aura"] = {
1285136,
},
["Rotmire's Sporeheart"] = {
1309012,
},
["[DNT] Ghost Effect"] = {
1285140,
},
["[DNT] Squish Eggs"] = {
1285142,
1285144,
},
["[DNT] Ramp Boost"] = {
1285143,
},
["Water Hazard"] = {
1285145,
},
["Throwing Knives"] = {
1285148,
1285149,
1285150,
1285153,
1285167,
1285168,
1285169,
1285171,
1285396,
1295429,
},
["[DNT] Summon Spider - Knockback"] = {
1285152,
},
["[DNT] Smash Cosmetic Aura"] = {
1285154,
},
["[DNT] Smash Cover"] = {
1285156,
1293728,
},
["[DNT] Smash Jump Charge"] = {
1285157,
1293724,
},
["Nullify Guardian Attacks on Creature [DNT]"] = {
1285170,
},
["[DNT] Knife Visual"] = {
1285172,
},
["[DNT] Investigate Dagger"] = {
1285185,
},
["Generator - Aqir Egg - Summon Larva"] = {
1285194,
1285195,
1285200,
},
["[DNT] Talking Head: Scenario C1 S3"] = {
1285208,
},
["Sending Lost Raptor Home"] = {
1285373,
},
["[DNT] Gathering Credit"] = {
1285382,
},
["Initial Demon Hunter"] = {
1285383,
},
["[DNT] Movement Test"] = {
1285391,
},
["Domanaar's Veil"] = {
1285392,
},
["[DNT] Smash Target Warning"] = {
1285399,
},
["Break Veil"] = {
1285401,
1297522,
},
["Domanaar's Insight"] = {
1285403,
},
["Breaking Veil"] = {
1285404,
},
["Smooshed"] = {
1285405,
1285909,
1293730,
},
["[DNT] Smash - Near Hit"] = {
1285406,
1293729,
},
["Void-taken"] = {
1285418,
},
["Liquefied"] = {
1285423,
},
["[DNT] Homeowner is Present"] = {
1285424,
},
["[DNT] Weekly - Attend Gathering Area Aura"] = {
1285428,
},
["[DNT] Postal Race Complete - Cover"] = {
1285429,
1287479,
},
["[DNT] Go Go Go"] = {
1285431,
},
["[DNT] Blood+ Shadow Active Aura"] = {
1285456,
},
["[DNT] Snow Pile Interact"] = {
1285462,
},
["[DNT] Talking Head: Zul'Aman - Major 01 - Intro"] = {
1285466,
},
["[DNT] Elemental Progress Tracker - Player"] = {
1285467,
},
["Freezing Over"] = {
1285475,
},
["[DNT] Shadow + Fire Fountain Active Aura"] = {
1285483,
},
["[DNT] Cosmetic Spawnin Missile"] = {
1285484,
1285501,
},
["[DNT] Magic Snow Pile"] = {
1285485,
},
["Cosmic Cascade"] = {
1285580,
},
["Void Collar"] = {
1285496,
},
["Frenzied Bites"] = {
1285499,
1286034,
},
["On Public Scenario 01 (DNT)"] = {
1285502,
},
["[DNT] Ramp Boost - Air Control"] = {
1285568,
},
["Breakneck Pace"] = {
1285571,
},
["Full Tilt"] = {
1285572,
},
["[DNT] Ley Lightning Visual"] = {
1285575,
},
["[DNT] Throwing Mail - Aura"] = {
1285577,
},
["[DNT] Active Fountain Aura"] = {
1285578,
1289049,
},
["Chilling Out"] = {
1285583,
},
["[DNT] Speed Boost Charge"] = {
1285601,
},
["Faction Override - Horde to Alliance (DNT)"] = {
1285603,
},
["[DNT] Teleport to Base at End of Lorewalk"] = {
1285608,
},
["Return to Form"] = {
1285609,
1285611,
1315104,
1315106,
},
["Nexus Spire"] = {
1285621,
},
["Leap to Ground"] = {
1285628,
},
["Empowered Effort"] = {
1285629,
},
["[DNT] Tick - Spawn Idle"] = {
1285632,
},
["Unstable Expulsion"] = {
1285633,
1285634,
1285635,
},
["[DNT]Show Icons On Map"] = {
1285638,
},
["Dreadmarch"] = {
1285640,
1285643,
1285697,
1285711,
1285743,
1289900,
1297435,
1297437,
1312865,
1312866,
},
["Escorting Kapara Pup"] = {
1285642,
},
["Play StayAwhile AKW - 2 [DNT]"] = {
1285648,
},
["Play StayAwhile AKW - 1 [DNT]"] = {
1285649,
},
["Suspiciously Shifting Bag"] = {
1285650,
},
["Play TLS [DNT]"] = {
1285658,
1285675,
1296970,
1297097,
1297315,
1297347,
},
["Launch Tyr"] = {
1285666,
1285667,
1285668,
1285670,
1302913,
1302915,
1302916,
1302923,
1302924,
1302925,
},
["Empowered Running"] = {
1285669,
},
["Hiding in a Bag!"] = {
1285671,
},
["Cancel Hiding in a Bag!"] = {
1285673,
},
["Soulcoil Ignition"] = {
1285681,
1290569,
1293660,
1293664,
},
["[DNT] Klaxid Idle"] = {
1285682,
},
["Empowered Run"] = {
1285686,
},
["[DNT] Arcane Aura"] = {
1285689,
},
["[DNT] Nexus Charged"] = {
1285690,
},
["Expedience"] = {
1285691,
},
["[DNT] Siphoid Idle"] = {
1285694,
},
["Dazzling Thorium"] = {
1285705,
},
["[DNT] Ethereal Trail Aura"] = {
1285706,
},
["[DNT] Whirlwind Hazard"] = {
1285730,
1285731,
},
["Howling Maelstrom"] = {
1301549,
1309058,
},
["Ravenous Pounce"] = {
1285744,
1285746,
1285791,
},
["Slithering Escape"] = {
1285752,
1285759,
},
["Slithering Escape Impact"] = {
1285753,
1285760,
},
["Snakes Escaping!"] = {
1285755,
1285762,
},
["[DNT] Cosmetic Cast - Shadow"] = {
1285764,
1285765,
1285769,
1285802,
1286363,
1291456,
},
["[DNT] Highlight Sprint"] = {
1285767,
},
["Cancel Pin-o-Matic Camera"] = {
1285768,
},
["Release the Beasts"] = {
1285794,
},
["12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel (RRN)"] = {
1285803,
},
["Toy Cleanup"] = {
1285809,
},
["[DNT][Not show]"] = {
1285822,
},
["[DNT] Toss Battery - Pylon Self Damage"] = {
1285837,
},
["Manifestation of Dread"] = {
1285840,
1285842,
1285844,
1285846,
1290316,
1308729,
},
["Unassailable"] = {
1285847,
},
["[DNT] Race Start"] = {
1285880,
1285881,
1293777,
1293779,
1293795,
},
["End Race"] = {
1285882,
},
["[DNT] Speed Zone"] = {
1285884,
},
["[DNT] Race Cancel"] = {
1285888,
},
["[DNT] Player On Race Course"] = {
1285889,
},
["Return To The Track!"] = {
1285890,
},
["Event Send Test (DNT)"] = {
1285891,
},
["[DNT] Ping Sprint Charge Bunny"] = {
1285893,
},
["[DNT] Speed Pickup Cosmetic"] = {
1285899,
},
["Drop Poison"] = {
1285901,
},
["Portrait Framing Mode"] = {
1285910,
},
["Unnerving Fixation"] = {
1285911,
1286178,
1298229,
1309403,
1310745,
1311682,
1311976,
1312635,
1312854,
},
["Square Framing Mode"] = {
1285913,
},
["[DNT] Course Boundary 01"] = {
1285916,
},
["12.0.1 Devourer - Q07 - Override Name (SMART) [DNT]"] = {
1285917,
},
["Launch Titans"] = {
1285927,
1285928,
1285929,
1285930,
},
["Void - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1285932,
},
["Skiff Explosion"] = {
1285966,
1297371,
},
["Spectral Summons"] = {
1285971,
1286136,
},
["Summon Specters"] = {
1285972,
},
["Deadly Slam"] = {
1285974,
},
["Caustic Surge"] = {
1285985,
},
["Poison Missiles"] = {
1285980,
1289232,
1289241,
1289242,
1289243,
1295016,
1295021,
1295026,
1295027,
1295030,
},
["[DNT] Cosmetic - Shoot Bow and Set on Fire"] = {
1285993,
},
["Perfected Vantus Runes"] = {
1286013,
},
["Perfected Missives"] = {
1286014,
},
["Perfected Milling"] = {
1286015,
},
["Perfected Inks"] = {
1286016,
},
["Perfected Contracts"] = {
1286017,
},
["Perfected Ciphers"] = {
1286018,
},
["[DNT] Aura - Collision"] = {
1286019,
},
["[DNT] Summon - Collision"] = {
1286020,
},
["[DNT] Cancel All"] = {
1286035,
},
["[DNT] Dirty Dogs"] = {
1286053,
},
["Kill Credit (DNT) + Hog Aggro"] = {
1286054,
},
["Initial Set Up Complete (DNT)"] = {
1286057,
},
["Teleport: Tol Dagor OR Lorewalk Base"] = {
1286061,
},
["[DNT]Visual Improvement Aura"] = {
1286068,
},
["[DNT] Teleport to Uldaman"] = {
1286069,
},
["Show Widget"] = {
1286088,
1286091,
},
["Show"] = {
1286089,
1286092,
},
["Aqir Spawn Action Cleanup (DNT)"] = {
1286093,
},
["[DNT] 12.1 Ulatek -  Campaign - Ch 1 - Cosmetic - Poison Beam Channel - Ulatek (RRN)"] = {
1286098,
},
["Kill Credit & Teleport (DNT)"] = {
1286103,
},
["Play movie [DNT]"] = {
1286108,
},
["Change Aspect Ratio"] = {
1286105,
},
["[DNT] Old dont use"] = {
1286107,
},
["[DNT] Volitile Titan - Unstable Aura"] = {
1286129,
},
["[DNT] Fountain Type Visual Aura"] = {
1286130,
1286131,
1286132,
},
["[DNT] Runner Speed Boost + Cosmetic"] = {
1286147,
},
["[DNT] Runner Speed Boost Periodic"] = {
1286148,
},
["[DNT] Immune to Smash"] = {
1286149,
},
["[DNT] Frostbolt Target"] = {
1286159,
},
["Frenzied Decay"] = {
1286161,
1286168,
},
["To Stone!"] = {
1286180,
},
["Generator - Aqir Larva - Mature into Drone"] = {
1286191,
},
["Generator - Aqir Egg - Summon Larva - Larva Aura"] = {
1286193,
1286235,
},
["To Stone 2!"] = {
1286198,
},
["Generator - Aqir Larva - Mature into Scarab"] = {
1286202,
},
["Enter Control"] = {
1286228,
},
["Void Shackles"] = {
1286305,
},
["[DNT] Add to Scenario Big One"] = {
1286249,
},
["[DNT] Shadow Barrier"] = {
1286250,
1312875,
1317725,
1320510,
},
["[DNT] Abandon Q1"] = {
1286265,
},
["[DNT] Root Ghost"] = {
1286267,
},
["[DNT]Died and summon a ghost"] = {
1286268,
},
["Ghost Detection Trigger"] = {
1286269,
},
["[DNT] Cosmetic battle roar"] = {
1286270,
},
["Vengeful Pursuit"] = {
1286272,
1286274,
},
["[DNT] Cam Shake"] = {
1286302,
},
["Cosmetic - On Fire - 3 seconds current target [DNT]"] = {
1286307,
},
["Shadowfang"] = {
1286308,
1286310,
1286324,
1286326,
},
["[DNT] Medium Event Selector"] = {
1286313,
},
["Dissolve Delay and Transport"] = {
1286314,
},
["Staff of Shackles"] = {
1286315,
},
["Carrying Staff of Shackles"] = {
1286317,
},
["Restraining Shackles"] = {
1286319,
},
["[DNT Poison Breath"] = {
1286321,
},
["Scenario 01 Aura (DNT)"] = {
1286322,
},
["DNT - Shadowguard"] = {
1286328,
},
["DNT - Ethereal"] = {
1286329,
},
["Countdown to Exit"] = {
1286331,
},
["Carry Staff of Shackles [DNT]"] = {
1286332,
},
["Bonus Event (DNT)"] = {
1286336,
},
["Play conversation  [DNT]"] = {
1286341,
},
["The Stormwind Extraction Scenario Launch [DNT]"] = {
1286348,
},
["Sanguine Reaction"] = {
1286355,
1291547,
},
["Carry Staff of Venom"] = {
1286359,
},
["Staff of Venom"] = {
1286360,
},
["Carrying Staff of Venom"] = {
1286364,
},
["[DNT]  Fire + Blood Active Aura"] = {
1286365,
},
["Burning Reaction"] = {
1286368,
},
["Vile Drip"] = {
1286369,
1286775,
1294652,
},
["[DNT] Shadow Fountain Pool"] = {
1286384,
},
["Access Archives"] = {
1286385,
1286387,
1292074,
},
["Recently Medicalized"] = {
1286395,
1286401,
},
["Wail of Terror"] = {
1308011,
},
["Cosmic Void Poof [DNT]"] = {
1286405,
},
["Evade Lightning"] = {
1286423,
1286428,
},
["[DNT] Profaned Sarcophagus Aura"] = {
1286429,
1286432,
},
["[DNT] Lightning"] = {
1286430,
1286431,
1286433,
},
["Lightning Dancer"] = {
1286434,
},
["Spiritcackle"] = {
1286449,
1286498,
1310751,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Horde (RPS)"] = {
1286445,
},
["[DNT] Storyteller Conversation"] = {
1286450,
},
["[DNT] 12.0 - Housing - Endeavors - Kun Lai - Spline Switch - Alliance (RPS)"] = {
1286459,
},
["Blessing of Tenacious Victory"] = {
1286499,
},
["Spiteful Soulcoiler"] = {
1286503,
},
["[DNT] Cosmetic Area Necrotic"] = {
1286505,
},
["[DNT] Add to Ritual Event"] = {
1286524,
1286528,
},
["[DNT] Venom Empowered Cosmetic"] = {
1286538,
1286544,
},
["[DNT] Cosmetic Channel - WAChant"] = {
1286539,
},
["[DNT] 12.0.5 Prop Hunt - End of Game, after looting reward chest (object)"] = {
1286550,
},
["[DNT] Remove Guardian Pup Aura"] = {
1286551,
},
["[DNT] RP Ongoing"] = {
1286555,
1286556,
},
["[DNT] Kill Credit: Barricade"] = {
1286561,
},
["[DNT] Fake You Guardian"] = {
1286564,
},
["[DNT] Fake You Guardian Aura - Alliance"] = {
1286567,
},
["Yawning Rift"] = {
1286572,
},
["[DNT] Serpent-Caller Cosmetic"] = {
1286579,
},
["Toast Complete (DNT)"] = {
1286581,
1288515,
},
["Pouch of Veteran Mistcrests"] = {
1296002,
},
["Aqir Rage"] = {
1286619,
},
["Splitting Clot"] = {
1286621,
1286622,
1286626,
1286627,
1286630,
1286631,
},
["[DNT]Highlight + Quest DoT"] = {
1286624,
},
["[DNT] Teleport to Dalaran"] = {
1286625,
},
["Chubs"] = {
1289605,
1289806,
},
["[DNT] Spawn VFX"] = {
1286649,
},
["[DNT] Is Spawngroup Alive - Periodic"] = {
1286650,
},
["[DNT] Is Spawngroup Alive - Ping"] = {
1286651,
},
["[DNT] Citizens of Dalaran!"] = {
1286652,
},
["[DNT] Ping Brann"] = {
1286656,
1286657,
1290326,
1290328,
},
["Storyteller's Borrowed Power"] = {
1286663,
},
["Possessed End"] = {
1286662,
1307883,
},
["Illusionary Coins"] = {
1286664,
},
["Teleport to Outside Western Gate"] = {
1286676,
},
["Teleport Inside Western Gate"] = {
1286678,
},
["[DNT] Spirit Flame Dunk"] = {
1286679,
1289315,
},
["Spirit Vivication"] = {
1286681,
1289369,
},
["[DNT] Add to Major01"] = {
1286684,
},
["Collect School of Fish"] = {
1286691,
1286697,
1286698,
},
["Broken Amani Urn - Treasure Tracking"] = {
1286695,
},
["Abyss Angler Fishing"] = {
1286703,
1286820,
1293613,
1293615,
1293618,
},
["Abyss Bubble"] = {
1289603,
},
["Summon Abyss Bubble"] = {
1286705,
},
["On Boss Finale Scenario 01 (DNT)"] = {
1286707,
},
["Toxic Snare"] = {
1286728,
1286731,
},
["A Tarnished Amani Glaive - Quest Tracking"] = {
1286732,
},
["Marked for Sacrifice"] = {
1286734,
1291027,
1291030,
1291031,
},
["[DNT] Spirit Pyre Cosmetic"] = {
1286738,
},
["[DNT] Spirit Flame - Ping 01"] = {
1286739,
},
["[DNT] Spirit Flame - Ping 02"] = {
1286740,
},
["[DNT] Spirit Flame - Ping 03"] = {
1286741,
},
["[DNT] Spirit Flame - Bonfire Aura"] = {
1286742,
},
["[DNT] Summon Spirit Flame - Multi"] = {
1286750,
},
["[DNT] Summon Spirit Flame - Missile"] = {
1286751,
},
["Algalon"] = {
1286758,
1291177,
},
["[DNT] Summon Spirit Flame - Summon"] = {
1286759,
},
["[DNT] Spirit Flame - Summoned"] = {
1286761,
},
["Arcana-Infused Ritual"] = {
1286766,
},
["[DNT] Spirit Flame Summon - Ping"] = {
1286768,
},
["Supply Wagon Player Area Trigger [DNT]"] = {
1286771,
},
["[DNT] Summon Undead Buff - Multi"] = {
1286777,
},
["[DNT] Summon Undead Buff - Missile"] = {
1286779,
},
["[DNT] Summon Undead Buff - Summon"] = {
1286780,
},
["[DNT] Summon Vis"] = {
1286781,
},
["Supply Wagon Escort"] = {
1286783,
},
["Extraction"] = {
1286789,
},
["Shivering Weave"] = {
1286794,
1286843,
},
["[DNT] Spirit Flame - Bonfire Complete Aura"] = {
1286798,
},
["[DNT] Necromantic Blight Aura"] = {
1286821,
},
["Collect Abyss Bubble"] = {
1286822,
},
["Pack Ambush"] = {
1286825,
},
["Cancel Bobber"] = {
1286826,
1293619,
},
["Ping Fishing Bubble - Despawn"] = {
1286830,
},
["Jaktu's Cursed Blade - Quest Tracking"] = {
1286836,
},
["Gravebound"] = {
1286837,
1286840,
},
["[DNT] Fire Dunk"] = {
1286844,
1286845,
},
["Frigid Infestation"] = {
1286853,
1286861,
1286888,
1286891,
},
["[DNT] Fire Dissolve + transform invis stalker"] = {
1286848,
},
["Exploding Corpse Snakes"] = {
1286849,
},
["[DNT] Score - Fish Points V2"] = {
1286862,
},
["Team Outline"] = {
1286865,
},
["Supply Wagon Under Threat"] = {
1286870,
},
["Jaktu Laughs - Event"] = {
1286879,
},
["Cast Feign Death (Poison FX)"] = {
1286882,
},
["Gloombomb"] = {
1286901,
1310881,
},
["Veil of Twilight"] = {
1286912,
},
["Eternal Nightfall"] = {
1310752,
1313534,
},
["Boss Finale Toast Complete (DNT)"] = {
1286920,
},
["Icebound Flames"] = {
1286921,
1294562,
},
["Transfer into Scenario (DNT)"] = {
1286939,
1298359,
},
["Transfer back to Overworld (DNT)"] = {
1286941,
},
["Angler Grapple"] = {
1286943,
},
["Thundersnow"] = {
1286948,
},
["Spore Buoy"] = {
1286950,
},
["[DNT] Test Screen Effect"] = {
1286952,
},
["[DNT] Test NPC Aura"] = {
1286956,
},
["d 12.0.7 Showdowns - Naigtal - Nagle Pool - WQ Floating Shroom Jump"] = {
1286962,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual"] = {
1286965,
},
["[DNT] Angler Grapple"] = {
1286968,
1287277,
1287279,
1289749,
1289752,
1289753,
1294265,
1294266,
},
["Hexlord's Mark"] = {
1286971,
},
["Loa Trinket - Quest Tracking"] = {
1286976,
},
["School of Fish - Visual"] = {
1286981,
},
["Repair Supplies"] = {
1286983,
1287019,
1288212,
},
["Harpoon Rope - Jump Charge"] = {
1286995,
1293633,
},
["[DNT] Remove Item - Loa Trinket"] = {
1287016,
},
["Poison Tide"] = {
1287023,
1287024,
1288076,
1288078,
1288082,
1297613,
1297614,
1297616,
1313101,
1313109,
},
["12.1 Ulatek - Faction Feature - Temple - Major Event 02 - Repair Supplies 03 - Heal % [DNT]"] = {
1287030,
},
["[DNT] Fish - Glow Aura"] = {
1287031,
},
["Place Staff of Venom"] = {
1287040,
},
["Placing Staff of Venom"] = {
1287048,
},
["Latent Cultist"] = {
1287060,
1287198,
1287264,
1289180,
1289182,
1289183,
1289184,
1289985,
1307936,
},
["Place Staff of Shackles"] = {
1287061,
},
["Placing Staff of Shackles"] = {
1287062,
},
["Signal Zul'jarra"] = {
1287064,
},
["Staff of Serpents"] = {
1287066,
},
["Carry Staff of Shackles"] = {
1287067,
},
["Place Staff of Serpents [DNT]"] = {
1287068,
},
["Placing Staff of Serpents"] = {
1287069,
},
["Loa's Grace"] = {
1287070,
},
["Extra Protection"] = {
1287079,
},
["Forgotten Mask - Quest Tracking"] = {
1287084,
},
["Treefense"] = {
1287085,
1287101,
},
["Cracked Skull - Quest Tracking"] = {
1287092,
},
["[DNT] Damaged Loa Trinket - Quest Tracking"] = {
1287097,
},
["Carry Staff of Serpents"] = {
1287098,
1287163,
},
["Elemental Barrier"] = {
1287117,
},
["Fill Life"] = {
1287119,
},
["[DNT] Shadow Fountain Pool area trigger"] = {
1287144,
},
["Umbrous Reaction"] = {
1287145,
1287146,
},
["Swirling Flames"] = {
1287147,
1294018,
1294020,
},
["Whirling Ice"] = {
1287148,
1294073,
1294074,
},
["Ritual of Might"] = {
1287153,
},
["[DNT] Banners of Might - Reduce Stack"] = {
1287154,
1288084,
},
["Tearing Out Wires"] = {
1287159,
1288140,
},
["[DNT] Snake Shoulders"] = {
1287164,
},
["Torn Wires"] = {
1287166,
1288139,
},
["[DNT] Speak to Dying Warrior"] = {
1287167,
},
["Heart of the Med'jai"] = {
1287170,
},
["[DNT] Speak to Vengeful Spirit"] = {
1287179,
1289526,
},
["[DNT] Frost Grub Spawn Aura"] = {
1287188,
},
["Serpent's Renewal"] = {
1287189,
1312144,
1312145,
},
["Inspiration Banner - Area Trigger Visual [DNT]"] = {
1287192,
},
["[DNT] Signal Self"] = {
1287194,
},
["Noxious Spitfall"] = {
1287195,
1287223,
},
["[DNT] Enrage"] = {
1287197,
1287212,
},
["Blighted Toxin"] = {
1287200,
1287222,
},
["[DNT] Speak to Scout"] = {
1287202,
},
["Ember Marked"] = {
1287209,
1289240,
1289252,
},
["[DNT] Riding Yak - Summon 2"] = {
1287214,
},
["Rigging"] = {
1287235,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Visual (Purple)"] = {
1287237,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Purple)"] = {
1287238,
},
["Spectral Coils"] = {
1300012,
1300530,
1315702,
1315705,
1315706,
},
["[DNT]Boss 1 Jump Charge"] = {
1287251,
1287253,
},
["[DNT] Gorger Mining"] = {
1287259,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump (Horizontal)"] = {
1287261,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump Visual (Horizontal)"] = {
1287262,
},
["Shrine of Shackles"] = {
1287269,
},
["Gnashing Extraction"] = {
1287551,
1287553,
1287578,
1287878,
1287899,
1288784,
},
["[DNT] Mauler Digging"] = {
1287281,
},
["[DNT] Void Cosmic Precast Base State"] = {
1287283,
},
["Possess Zul'jan"] = {
1287284,
1287290,
1287673,
},
["Strength of Sargeras"] = {
1287291,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso"] = {
1287292,
},
["Venom Dash"] = {
1287312,
1287314,
1287316,
1287320,
},
["Essence Rend"] = {
1287426,
1287983,
1287987,
},
["Chill Blast"] = {
1287815,
},
["Siphoning Venom"] = {
1287331,
1287355,
},
["Frost Fissure"] = {
1287337,
1287343,
1306285,
},
["[DNT] Player In Area"] = {
1287363,
},
["[DNT] React - Trigger"] = {
1287364,
},
["[DNT] React"] = {
1287365,
},
["[DNT] Flag Cooldown Quest"] = {
1287382,
},
["[DNT] Clear Cooldown Quest"] = {
1287383,
},
["[DNT] Adoption!"] = {
1287386,
},
["[DNT] Delayed Adoption"] = {
1287387,
},
["[DNT] Denied Adoption"] = {
1287388,
},
["[DNT] Diver - Boss Despawn"] = {
1287392,
1287393,
},
["[DNT] Cancel Guardian Pup"] = {
1287399,
},
["Breath Refill"] = {
1287404,
1287408,
},
["Breath Meter - Increase by 30"] = {
1287405,
},
["[DNT] Breath Refill B"] = {
1287406,
},
["[DNT] Breath Refill C"] = {
1287407,
},
["Preload Training"] = {
1287409,
1287410,
1287411,
1287412,
},
["Barrier B3 Monster"] = {
1287415,
},
["Barrier B Monster"] = {
1287416,
1287441,
},
["Barrier C Monster"] = {
1287423,
1287424,
},
["Void-Touched Orbs"] = {
1287425,
},
["Barrier B2  Monster"] = {
1287429,
1287442,
},
["Barrier B3  Monster"] = {
1287432,
},
["Ruptured Void"] = {
1287451,
},
["Supply Wagon Destination - Circle + Arrow [DNT]"] = {
1287473,
},
["[DNT] Summon Soulcoiler Soul - Missile"] = {
1287481,
},
["[DNT] Summon Soulcoiler Soul - Summon"] = {
1287482,
},
["Soul Annihilation"] = {
1287486,
},
["Ping Soulcoiler Soul [DNT]"] = {
1287487,
},
["[DNT] Cancel Client Scene Aura"] = {
1287494,
},
["Aerial Rush"] = {
1287500,
},
["[DNT] Destroying"] = {
1287501,
},
["Egg Stomp"] = {
1287505,
},
["Make Decoy"] = {
1287507,
},
["send event (DNT)"] = {
1287510,
1287712,
},
["Spawn Feather [DNT]"] = {
1287532,
},
["Gravebound Advance"] = {
1287558,
1288792,
},
["[DNT] Create Orange Swamp Leech"] = {
1287538,
},
["Rune of Lingering"] = {
1287555,
},
["Destroy Repair Supplies Items [DNT]"] = {
1287556,
},
["Dark Summons"] = {
1287562,
},
["Call to Hatch"] = {
1287563,
1287567,
1287577,
},
["Arcane After-Image"] = {
1287566,
1287658,
1287694,
},
["Fulminating Strikes"] = {
1287568,
1287575,
},
["Ooze"] = {
1287569,
1287581,
},
["Break Possession"] = {
1287572,
1287580,
},
["[DNT] Abandon Q3"] = {
1287589,
},
["[DNT] Abandon Q2"] = {
1287590,
},
["Elastic Rebound"] = {
1287591,
},
["[DNT] Create Red Snap Lizard"] = {
1287604,
},
["[DNT] Create Green Python"] = {
1287605,
},
["[DNT] Create Blue Swamp Toad"] = {
1287606,
},
["[DNT] Create Dark Ferret"] = {
1287607,
},
["[DNT] Create Dark Capybara"] = {
1287608,
},
["[DNT] Create Yellow Python"] = {
1287609,
},
["[DNT] Create Caustic Writhling"] = {
1287610,
},
["Lost Ritual Spear"] = {
1287611,
1287703,
},
["Stone Telekinesis"] = {
1287615,
1287616,
1287636,
1288330,
1288331,
},
["Poisonous Spear"] = {
1287628,
},
["[DNT] Time of Day - Midnight"] = {
1287630,
},
["Corrosive Spread"] = {
1287641,
1287642,
1287644,
1287660,
1287661,
},
["[DNT] Collar"] = {
1287646,
},
["Unchaining"] = {
1287647,
1292525,
1292543,
},
["Colossus Unleashed"] = {
1287655,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Missle/Beam"] = {
1287657,
},
["Too Angry to Die"] = {
1287666,
},
["[DNT] Jan'alai"] = {
1287668,
},
["Exhale Death"] = {
1287670,
},
["[DNT] Talking Head: Scenario C4 S3"] = {
1287674,
},
["Loa's Thirst"] = {
1287676,
},
["Cosmetic - Necro Teleport In"] = {
1287691,
},
["Depthstalker Snapdragon"] = {
1287693,
},
["Randomise Name"] = {
1287697,
1287707,
1287757,
1287948,
},
["[DNT] Spellvis for Gal'fon's Bow"] = {
1287701,
},
["[DNT]Paladins Door"] = {
1287710,
},
["Purging Breath"] = {
1287715,
1287716,
1287724,
},
["[DNT]Paladins Door Visual"] = {
1287714,
},
["Reclaim Essence"] = {
1287718,
1309979,
},
["Mandate of the Void"] = {
1287725,
},
["Neighborhood Vendor"] = {
1287726,
1288307,
},
["Ability 1"] = {
1287736,
},
["Earth Tomb"] = {
1287737,
1287743,
1287745,
1287746,
1287769,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Right Hand"] = {
1287749,
},
["[DNT] Summon Skeleton"] = {
1287751,
1287762,
1287776,
1287785,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Fire Visual - Left Hand"] = {
1287753,
},
["Fun Lover"] = {
1287755,
},
["Coursing Rift"] = {
1287761,
1287763,
1287764,
},
["Rustic Toy"] = {
1287767,
},
["12.1 Ula'tek - LS5 - Q03b - Let'aka Honor Credit"] = {
1287775,
},
["[DNT] Talking Head: Scenario C1 S5"] = {
1287782,
},
["Tindral Germinating Aura Immune"] = {
1287784,
},
["Saltfang Shoals Surfboard"] = {
1287788,
},
["Lost Skeleton"] = {
1287789,
},
["Venomblade Slash"] = {
1287794,
},
["<DNT> Slow Fall"] = {
1287795,
},
["<DNT> Remove Clone"] = {
1287800,
},
["<DNT> Cancel Invis"] = {
1287804,
},
["Uncoil"] = {
1287805,
},
["[DND] Invis Clone"] = {
1287816,
},
["Chilled Flesh"] = {
1287819,
},
["Ritual Marked"] = {
1287820,
},
["The Brightstar"] = {
1287843,
},
["Random Circumference Point Spine"] = {
1287844,
},
["Random Circumference Point Dark Bone"] = {
1287846,
},
["Random Circumference Point HD Bone"] = {
1287848,
},
["Random Circumference Point Necro Skull"] = {
1287850,
},
["Random Circumference Point Skeletal Arm"] = {
1287851,
},
["Random Circumference Point HD Skull"] = {
1287852,
},
["Ability 2"] = {
1287853,
},
["Intergalactic Draw"] = {
1287857,
1287862,
1287871,
},
["Hearty Meat Pie Slice with Crunchy Bread"] = {
1287864,
},
["Call Snakes"] = {
1287866,
1287868,
1287869,
},
["Turbo Honey"] = {
1287870,
},
["Addictive Venom"] = {
1287874,
},
["12.0.7 Showdowns - Naigtal - Skiff Ride"] = {
1287875,
1302200,
},
["Flowering Succulent Arrangement"] = {
1287877,
},
["Ability 3"] = {
1287880,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault"] = {
1287881,
},
["[DNT] Option - Angry"] = {
1287888,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider OLD"] = {
1287889,
},
["Translocational Nova"] = {
1287892,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Ability 01"] = {
1287895,
},
["Ability 4"] = {
1287898,
},
["Mojo'ito"] = {
1287902,
},
["12.0.7 Showdowns - Naigtal - Skiff - Start Route"] = {
1287903,
},
["Ability 5"] = {
1287904,
},
["[DNT] Option - Overworked"] = {
1287906,
},
["[DNT] Option - Sad"] = {
1287907,
},
["Wolf Pelt Rug"] = {
1287909,
},
["Cosmic Fusillade"] = {
1287913,
},
["Summon Amani Visitor"] = {
1287914,
},
["Cosmetic - Titan Waygate Teleport [DNT]"] = {
1287916,
},
["Overcoming Void"] = {
1287917,
1287919,
},
["Cosmetic - Ofi Staff"] = {
1287928,
},
["Cascading Quake"] = {
1287929,
1287930,
1287931,
1287932,
1288031,
1288032,
1288033,
1288034,
},
["Shell Storm"] = {
1287936,
1290357,
},
["Lightning Leap"] = {
1287954,
1287970,
},
["Wood Enthusiast"] = {
1287958,
},
["Curious"] = {
1287959,
},
["Nature Lover"] = {
1287960,
},
["Botanical Enthusiast"] = {
1287965,
},
["Furniture Aficionado"] = {
1287971,
},
["Mark of Gral"] = {
1287977,
1288012,
1290337,
},
["Vault Portal"] = {
1287979,
1287981,
1287982,
1287984,
},
["[DNT] Survival Progress"] = {
1288009,
},
["Surviving Null Space"] = {
1288010,
},
["Wax Sculpture"] = {
1288011,
1289472,
},
["Necrotic Drain"] = {
1288013,
},
["[DNT] Ping Wax Sculptor: Lyssabel Dawnpetal [cost: 1]"] = {
1288018,
},
["[DNT] Sculptor Working Channel"] = {
1288028,
},
["[DNT] Summon Banner"] = {
1288036,
1288051,
},
["Transition 1 Trigger"] = {
1288038,
},
["Transition 2 Trigger"] = {
1288040,
},
["Transition 3 Trigger"] = {
1288041,
},
["Transition 1"] = {
1288042,
},
["[DNT] Ice Block - Mount"] = {
1288043,
1288109,
1288113,
1288114,
1288137,
},
["Transition 2"] = {
1288044,
},
["Transition 3"] = {
1288045,
},
["Twins"] = {
1288401,
1288425,
1292593,
1294225,
1308193,
1308513,
},
["Center Charge"] = {
1288048,
},
["Generic Targeting (DNT)"] = {
1288053,
1288067,
},
["Generic - Scale NPC by 20% (0.3 second)"] = {
1288059,
},
["[DNT] Dak'zor gets kidnapped Play Scene"] = {
1288066,
},
["[DNT] Change Name - Wax Sculpture"] = {
1288070,
},
["[DNT] Wax Blank"] = {
1288073,
},
["Power Source"] = {
1288077,
},
["[DNT] Banners of Might - Dissipate"] = {
1288085,
},
["Lava-Enchanted Boots"] = {
1288095,
},
["The Boots are Lava (DNT)"] = {
1288096,
},
["Whack a Mole Pop Up"] = {
1288098,
},
["Scarab Missile Launch (DNT)"] = {
1288100,
1288107,
},
["Void Portal On"] = {
1288101,
},
["Sermon of Ula'tek"] = {
1288103,
1288124,
1298868,
1298873,
1298877,
1306239,
1309222,
1309229,
1309261,
1309267,
1309366,
1309374,
1309375,
},
["Void Portal Off"] = {
1288106,
},
["Void Portal Toggle"] = {
1288108,
},
["What a Mole Summon (DNT)"] = {
1288110,
1288111,
1288112,
1288116,
},
["Reading the Bones"] = {
1288122,
1288187,
},
["Echo of Ula'tek"] = {
1288125,
1298876,
},
["Wrath of Ula'tek"] = {
1313418,
},
["Barricade Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288129,
},
["Barricade Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288130,
},
["Barricade Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288134,
},
["Barricade Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288135,
},
["Da-Nel's Arrival [DNT]"] = {
1288150,
},
["Shield of Horns"] = {
1288178,
1288180,
},
["Cancel Aqir Special Abilities (DNT)"] = {
1288186,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun"] = {
1288188,
},
["Wildness Charge"] = {
1288190,
},
["Philippa's Friendshape"] = {
1290351,
},
["Air Brake"] = {
1288217,
},
["Woldo's Wartcraft"] = {
1288218,
},
["Aerial Pause"] = {
1288224,
},
["[DNT] Despawn Periodic"] = {
1288238,
},
["[DNT] Cursed Curios - Simulate NHS Choices"] = {
1288239,
},
["Hunger of Hogger"] = {
1288241,
1290342,
},
["[DNT] NHS Controller Start"] = {
1288256,
},
["Asteroid Belt"] = {
1288257,
},
["Set Health 25-45"] = {
1288258,
},
["Mogor's Manglin' Orb"] = {
1288262,
1290344,
},
["[DNT] Test Pit of Saron"] = {
1288267,
},
["[DNT] Transform 7TR_Tauren_Pot01"] = {
1288270,
},
["[DNT] Transform 11EA_Earthen_Cooking_Country_HoneyPot03"] = {
1288271,
},
["[DNT] Transform 11GO_Goblin_Decor_TikiCup01"] = {
1288273,
},
["[DNT] Transform 10DG_Dragon_Cup01"] = {
1288275,
},
["[DNT] Transform 12PH_Folk_Mirror_Wall01"] = {
1288277,
},
["[DNT] Transform 12PH_Opulent_Mirror_Wall01"] = {
1288279,
},
["[DNT] Transform 12BE_BloodElf_Lighting_LanternFloating02"] = {
1288280,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack03"] = {
1288281,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack04"] = {
1288283,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack07"] = {
1288284,
},
["[DNT] Transform 12PM_Primitive_Decor_KnickKnack08"] = {
1288285,
},
["[DNT] Transform 12PH_Opulent_TableLight02"] = {
1288286,
},
["[DNT] Transform 12TR_Amani_Ritual_FuneraryUrn04"] = {
1288287,
},
["[DNT] Transform 12PM_Primitive_Storage_Urn02"] = {
1288288,
},
["[DNT] Transform 12PM_Primitive_Defense_Axe01"] = {
1288289,
},
["[DNT] Snow Pile"] = {
1288299,
},
["[DNT] Snow Slow"] = {
1288303,
},
["Void Old God Shader - Visual - KM"] = {
1288308,
},
["[DNT] Goal"] = {
1288309,
1288311,
},
["Wooden Toy"] = {
1288310,
},
["Crispy Lamb Salad Bowl"] = {
1288312,
},
["conversation {DNT}"] = {
1288313,
1289742,
1289959,
1290190,
1290495,
},
["Flowering Arrangement"] = {
1288315,
},
["Latch (DNT)"] = {
1288316,
},
["Kaffinated Cider"] = {
1288317,
},
["Charming Seat Cushion"] = {
1288318,
},
["Falling (DNT)"] = {
1288319,
1290559,
},
["Charge Area Trigger (DNT)"] = {
1288321,
1290441,
},
["Manastorm's Murlocalypse"] = {
1288323,
1288324,
1288337,
1290349,
},
["Biting Larvae Stomp [DNT]"] = {
1288329,
},
["Snakeskin Lining"] = {
1296561,
},
["Cancel Latch (DNT)"] = {
1288338,
},
["Scenario Controller Skyriding (DNT)"] = {
1288351,
},
["Ghostly Object [DNT]"] = {
1288360,
1311569,
},
["[DNT] Ping boss"] = {
1288362,
},
["Conflicted"] = {
1288369,
},
["Ghostly Interference"] = {
1288376,
1288377,
},
["Vine Pull Complete [DNT]"] = {
1288382,
},
["Vine Pulling Sound [DNT]"] = {
1288384,
},
["Twisted Vine [DNT]"] = {
1288385,
},
["[DNT] Contribute Water"] = {
1288398,
},
["[DNT] Achievement Credit"] = {
1288399,
},
["Carry 12TR_AMANI_STORAGE_CRATE01 [DNT]"] = {
1288402,
},
["Final Leg Scaling Spawning 01 - Periodic Trigger [DNT]"] = {
1288436,
},
["Final Leg Scaling Spawning 02 - Check For Players and Enemies [DNT]"] = {
1288437,
},
["Final Leg Scaling Spawning 03a - Send Event to Spawn T1 [DNT]"] = {
1288439,
},
["Final Leg Scaling Spawning 03b - Send Event to Spawn T3 [DNT]"] = {
1288440,
},
["[DNT] Medium Event - PushLoot"] = {
1288442,
},
["Wind Charged"] = {
1288452,
},
["[DNT] Thrall Vehicle"] = {
1288453,
1288642,
1290659,
1290668,
1322093,
},
["Equipping Gear"] = {
1288454,
},
["Throw Equipment"] = {
1288458,
1288459,
},
["[DNT] Small Repeatables Selector"] = {
1288460,
},
["Scared Recruit (DNT)"] = {
1288461,
},
["[DNT] Wax Sculpture Player Choice"] = {
1288463,
},
["Genuflect"] = {
1288473,
},
["Niby's Contractually Obligated Assistance"] = {
1288477,
},
["[DNT] Medium Event Scheduler - Upper"] = {
1288481,
},
["[DNT] Cosmetic Void Drain"] = {
1288482,
},
["Throw Equipment (DNT)"] = {
1288483,
1290612,
},
["[DNT] Kaldorei Spirit Heal %"] = {
1288489,
},
["[DNT] Ping Wax Sculptor: Tocho Cloudhide [cost: 1]"] = {
1288501,
},
["[DNT] Ping Wax Sculptor: TLA [cost: 1]"] = {
1288502,
},
["[DNT] Ping Wax Sculptor: Dire Kobold [cost: 1]"] = {
1288503,
},
["[DNT] Ping Wax Sculptor: Ancient Kobold [cost: 1]"] = {
1288504,
},
["[DNT] Ping Wax Sculptor: Waxtail Mole [cost: 1]"] = {
1288505,
},
["[DNT] Ping Wax Sculptor: Pet Candle [cost: 1]"] = {
1288506,
},
["[DNT] Ping Wax Sculptor: Fog Beast [cost: 1]"] = {
1288507,
},
["[DNT] Ping Wax Sculptor: Deepflayer [cost: 1]"] = {
1288509,
},
["[DNT] Ping Wax Sculptor: Thrall [cost: 5]"] = {
1288511,
},
["[DNT] Ping Wax Sculptor: Jaina [cost: 5]"] = {
1288512,
},
["[DNT] Ping Wax Sculptor: Sylvanas [cost: 5]"] = {
1288513,
},
["[DNT] Ping Wax Sculptor: Anduin [cost: 5]"] = {
1288514,
},
["Conjure Firestone"] = {
1288517,
1288520,
},
["Demoralized Aura (DNT)"] = {
1288519,
},
["(DNT) Ritual Sites"] = {
1288523,
},
["[DNT] stun"] = {
1288526,
},
["Guile of the Tortollan Monk"] = {
1288528,
1288580,
},
["[DNT] Delay Cast Stun"] = {
1288531,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire"] = {
1288532,
},
["Gal'fon's Interact [DNT]"] = {
1288534,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Impact"] = {
1288535,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Scatter"] = {
1288540,
},
["Emergency Cupcakes"] = {
1288541,
1288544,
1288570,
},
["Lost and Found"] = {
1288543,
1288576,
1288579,
},
["[DNT] Void Assaults - Send Step 00 Credit"] = {
1288552,
},
["12.1.5  TLS/RTC Start [DNT]"] = {
1288557,
},
["[DNT] Medium Event - Upper Area"] = {
1288562,
},
["[DNT] Medium Event - Lower Area"] = {
1288563,
},
["[DNT] Cursed Curios - Scenario Entry - Legion"] = {
1288566,
},
["[DNT] Fishing Icon Bubble"] = {
1288594,
},
["Ping Leaves [DNT]"] = {
1288598,
1288601,
},
["Easy Riding"] = {
1288599,
1299969,
1299971,
},
["[DND] Pet Interact Check"] = {
1288600,
},
["[DNT] Rotleaf Pile"] = {
1288602,
},
["[DNT] Score - Update Current Points"] = {
1288621,
},
["Barricade Explosion 01 - Cover [DNT]"] = {
1288622,
},
["Barricade Explosion 02 - Missile [DNT]"] = {
1288623,
},
["Summon Venomous Ooze"] = {
1288638,
},
["[DNT] Came from Razorwind"] = {
1288640,
},
["[DNT] Came from FP"] = {
1288641,
},
["[DNT] Hidden in Well"] = {
1288656,
},
["[DNT] Ping Flametender"] = {
1288678,
},
["Client Scene Linger (DNT)"] = {
1288681,
1292517,
},
["[DNT] Enemy Type Checker"] = {
1288685,
},
["Queue for The Primal Bulwark"] = {
1288699,
},
["Queue for Caverns of Infusion"] = {
1288706,
},
["Queue for Fury of the Storm"] = {
1288707,
},
["[DNT] Aura Removals"] = {
1288708,
},
["Queue for Discarded Works"] = {
1288710,
},
["Queue for Fury of Giants"] = {
1288714,
},
["Queue for Nelthation's Shadow"] = {
1288715,
},
["Queue for Edge of the Void"] = {
1288716,
},
["Queue for Incarnate's Wake"] = {
1288717,
},
["Queue for The Viridian Weave"] = {
1288718,
},
["Queue for Fate of Amirdrassil"] = {
1288720,
},
["Contained Corruption"] = {
1288722,
1294253,
1294440,
1295156,
1299281,
1299282,
1299283,
1301813,
1301814,
},
["[DNT] Ping Tank for Despawn"] = {
1288724,
},
["Convo (DNT)"] = {
1288749,
1288756,
},
["Queue for The Molten Incursion"] = {
1288750,
},
["[DNT] Reservation"] = {
1288754,
},
["Inspiration Banner 01 - Trigger Spell on Missile Impact [DNT]"] = {
1288770,
},
["Aura of the Lich"] = {
1288779,
},
["Venom Infusion"] = {
1288781,
1288782,
1288783,
1288785,
1288786,
1296184,
1305687,
1305688,
1305689,
1307817,
1315065,
1315187,
},
["Essence Trap"] = {
1288787,
1288788,
1288789,
1288790,
1288791,
1295913,
1295914,
1305614,
1305664,
1305665,
1305666,
1315062,
1315170,
},
["Viperwind Idol"] = {
1288794,
1288796,
1288797,
1288798,
1313649,
1314550,
1314570,
1314573,
},
["Dusty Loa Totem"] = {
1288801,
1288802,
1288803,
1288804,
1288805,
1314952,
1314955,
1314971,
1314972,
1314973,
1314974,
1314978,
},
["Investigating Fragment of Power"] = {
1288808,
},
["Cast"] = {
1288824,
},
["Vaults"] = {
1288825,
},
["Corrode Spirit"] = {
1288829,
1288830,
1292723,
1292724,
1292725,
1292726,
1292727,
1292728,
1292729,
1292730,
1292731,
1292732,
1292733,
1292734,
1292735,
1292736,
1303258,
1303500,
1305036,
1314214,
},
["Shell Depleted"] = {
1288859,
1288861,
},
["[DNT] Use Shield"] = {
1288863,
},
["Mycelial Bloom"] = {
1288875,
},
["[DNT] Scenario: Cursed Keepsake"] = {
1288876,
},
["(DNT) Void Assaults - Hostile Activity"] = {
1288886,
},
["Galactic Void Matrix"] = {
1288902,
1296214,
},
["Unlock Challenge: Tendrils"] = {
1288893,
},
["Unlock Challenge: Tainted Corpses"] = {
1288895,
},
["Unlock Challenge: Manifestations"] = {
1288900,
},
["[DNT] Summon Soulcoiler Elite - Summon"] = {
1288909,
},
["[DNT] Summon Soulcoiler Elite - Missile"] = {
1288911,
},
["Unlock Challenge: Reinforced"] = {
1288912,
},
["Hanging Webbing"] = {
1288913,
1288946,
},
["Ping Sarcophagus Bunny [DNT]"] = {
1288915,
},
["Unlock Challenge: Magical Alarm Bells"] = {
1288916,
},
["Unlock Challenge: Patrols"] = {
1288917,
},
["Unlock Challenges: Malevolent Boons"] = {
1288918,
},
["Unlock Challenge: Embers"] = {
1288920,
},
["Corner Webbing"] = {
1288922,
1288938,
},
["[DNT] Medium Event Scheduler - Lower"] = {
1288925,
},
["Cooking Fish"] = {
1288927,
},
["Teleport to the Archives"] = {
1288928,
},
["Lava Spurt"] = {
1288929,
1288930,
},
["Pillar Emerge Effect [DNT]"] = {
1288958,
1289048,
1289054,
},
["Clear Barrier"] = {
1288959,
},
["Shadow Grate Area Trigger"] = {
1288960,
},
["Recently Demon Has Been Summoned [DNT]"] = {
1288970,
},
["[DNT] Venom  Creation - Shadow - Multi Summon- ENHANCED"] = {
1288997,
},
["Tired Spider"] = {
1289038,
},
["Soul Ritual"] = {
1289045,
1289051,
1289056,
1289068,
},
["[DNT] Venom  Creation - Blood - ENHANCED"] = {
1289047,
},
["[DNT] 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - Treasure - Got Loot"] = {
1289050,
},
["Packaging"] = {
1289052,
},
["[DNT] Summon Thaze'ala - Annihilation Time"] = {
1289066,
},
["Pillar Despawn Visual"] = {
1289070,
1289071,
},
["GENERAL Enhanced Fountain Active"] = {
1289072,
},
["12.1 Ula'tek - LS5 - Q03a - Thaze'ala Attack 1"] = {
1289073,
},
["Fire Grate Area Trigger"] = {
1289074,
},
["12.1 Ula'tek - LS5 - Q03a - Kill Credit to Demon Creator: Soul Annihilated"] = {
1289075,
},
["[DNT] Venom Creation - Fire - ENHANCED"] = {
1289076,
},
["Ritual of the Hydra"] = {
1289093,
1289251,
},
["Defense (DNT)"] = {
1289094,
1289095,
1289096,
1289097,
},
["Venom Shroud"] = {
1289098,
},
["Thunder Spit"] = {
1289587,
},
["[DO NOT USE]Thunder Breathing"] = {
1289110,
},
["[UNUSE]Heavenfall Thunder"] = {
1289111,
},
["Void Old God Dissolve - Visual - KM"] = {
1289120,
},
["Studying Dark Particles"] = {
1289146,
1289150,
},
["Ula'tek's Gift"] = {
1299890,
1303477,
},
["Anim Replace - Stand -> Ready2HL"] = {
1289151,
},
["[DNT] Add to Vaults"] = {
1289156,
},
["[DNT] Health Aura - Deduct -1"] = {
1289158,
},
["[DNT]Charge"] = {
1289163,
1289167,
1289209,
1290244,
1290245,
},
["Root Growth"] = {
1289166,
1289170,
},
["Trinket 4 Activated"] = {
1289172,
1295028,
},
["Trinket 3 Activated"] = {
1289173,
1295023,
},
["Trinket 2 Activated"] = {
1289174,
1295020,
},
["Trinket 1 Activated"] = {
1289175,
1295014,
},
["[DNT] Deactivate Trinkets"] = {
1289176,
1295017,
},
["[DNT]RP Attack Area Trigger"] = {
1289189,
},
["[DNT] Ping Taplist -> Missile -> Summon"] = {
1289193,
},
["[DNT]Summon Poison egg"] = {
1289207,
1289286,
},
["[DNT]Summon Sand egg"] = {
1289208,
1289293,
},
["[DNT]RP Void AoE"] = {
1289211,
},
["Fang of Ula'tek"] = {
1308808,
},
["Return to Silvermoon City"] = {
1289222,
},
["[DNT]Blood Stain"] = {
1289233,
},
["[DNT]Bug Juice"] = {
1289235,
},
["Spiritual Supplication"] = {
1289239,
1289245,
},
["Adds Despawn Visual"] = {
1289247,
},
["[DNT] I Don't Feel So Well..."] = {
1289257,
},
["Rotten Cascade"] = {
1289268,
1289270,
},
["Solidified Venom"] = {
1289282,
},
["[DNT]Summon Poison"] = {
1289289,
},
["[DNT]Summon Sand"] = {
1289291,
},
["Entwined Step"] = {
1289306,
1289828,
1293497,
},
["[DNT] Cosmetic Summon"] = {
1289309,
},
["[DNT]Blister Creep Visual Aura"] = {
1289314,
1290274,
},
["Met Grave Person (DNT)"] = {
1289324,
},
["Met Person A (DNT)"] = {
1289325,
},
["Met Person B (DNT)"] = {
1289326,
},
["Met Person C (DNT)"] = {
1289327,
},
["[DNT] Cosmetic Cast - Void"] = {
1289331,
1289669,
},
["Flitray Fling"] = {
1289335,
1289337,
1289338,
},
["[DNT] Spirit Realm"] = {
1289340,
},
["[DNT] Small 09 Target"] = {
1289347,
1289348,
1289349,
},
["Hunting for Vengeance"] = {
1289350,
},
["Manifest Anguish"] = {
1289354,
},
["Collect Housing Fixture: Lush Garden Treehouse Door"] = {
1289359,
},
["Collect Housing Fixture: Lush Garden Treehouse Roof"] = {
1289361,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override"] = {
1289368,
},
["[DNT] Rune 01"] = {
1289383,
1289491,
},
["[DNT] Rune 02"] = {
1289389,
1289492,
},
["[DNT] Rune 03"] = {
1289391,
1289493,
},
["Interrupt Cast"] = {
1289398,
},
["[DNT] Conditional Visibility"] = {
1289399,
},
["Stir the Depths"] = {
1289400,
},
["Corrosive Enhancement"] = {
1289423,
1292295,
1293602,
},
["Tyr's Security Disc"] = {
1289424,
1298434,
1299904,
},
["<DNT> - Quest Credit"] = {
1289438,
1289439,
1289440,
1289441,
1289442,
1289443,
1289444,
1289445,
1289446,
},
["[DNT] Wax Statue EAB"] = {
1289454,
},
["[DNT] Ping Wax Sculptor: Alexstrasza [cost: 10]"] = {
1289456,
},
["[DNT] Ping Wax Sculptor: Candle Art [cost: 1]"] = {
1289457,
},
["[DNT] Ping Wax Sculptor: Dragon [cost: 10]"] = {
1289458,
},
["[DNT] Ping Wax Sculptor: Awakened Phalanx [cost: 5]"] = {
1289459,
},
["Commissioned by:"] = {
1289460,
},
["[DNT] Ping Wax Sculptor: Mushroom Lasher [cost: 1]"] = {
1289461,
},
["[DNT] Ping Wax Sculptor: Skipper [cost: 1]"] = {
1289462,
},
["[DNT] Ping Wax Sculptor: Strider [cost: 3]"] = {
1289463,
},
["[DNT] Ping Wax Sculptor: Wax Hulk [cost: 3]"] = {
1289464,
},
["[DNT] Ping Wax Sculptor: Torchsnarl [cost: 5]"] = {
1289465,
},
["[DNT] Ping Wax Sculptor: Wax Golem [cost: 10]"] = {
1289466,
},
["[DNT] Ping Wax Sculptor: Rock Snail [cost: 1]"] = {
1289467,
},
["[DNT] Ping Wax Sculptor: Lava Snail [cost: 3]"] = {
1289468,
},
["[DNT] Ping Wax Sculptor: Kobyss [cost: 3]"] = {
1289469,
},
["[DNT] Ping Wax Sculptor: Kobold Friend [cost: 1]"] = {
1289470,
},
["[DNT] Ping Wax Sculptor Special: You [cost: 10]"] = {
1289471,
},
["Posing"] = {
1289473,
},
["[DNT] Community Wax Player Choice"] = {
1289474,
},
["Donate Community Wax"] = {
1289475,
},
["Receive Community Wax"] = {
1289476,
},
["Recently Received Wax Donation"] = {
1289477,
},
["Recently Donated Wax"] = {
1289478,
},
["[DNT] Wax Cauldron Bunny Donation Trigger"] = {
1289479,
},
["Into the Wax-Cooker!"] = {
1289480,
1291573,
},
["[DNT] Wax Cauldron Override"] = {
1289481,
},
["Shinier!"] = {
1289482,
1289511,
},
["[DNT] Rune01 Active"] = {
1289485,
},
["[DNT] Rune02 Active"] = {
1289486,
},
["[DNT] Rune03 Active"] = {
1289487,
},
["[DNT] Periodic Rune Selector"] = {
1289488,
},
["[DNT] Rune01 Credit"] = {
1289494,
},
["[DNT] Rune02 Credit"] = {
1289495,
},
["[DNT] Rune03 Credit"] = {
1289496,
},
["[DNT] Ritual Completed"] = {
1289497,
},
["[DNT] Er'inye Spawn Spell"] = {
1289498,
},
["[DNT] Community Wax visuals"] = {
1289499,
},
["[DNT] Ritual Complete - NPC"] = {
1289502,
},
["[DNT] Ritual Complete - Player"] = {
1289507,
},
["Spirit Guide"] = {
1289508,
},
["[DNT] Hot/Cold - Summon"] = {
1289509,
},
["Swift Security"] = {
1289513,
},
["Venom Sigil [DNT]"] = {
1289517,
1289542,
},
["[DNT] Speak to Er'inye"] = {
1289524,
1289551,
1289857,
},
["[DNT] Speak to Tortured Spirit"] = {
1289528,
},
["[DNT] Crossbow Visual"] = {
1289529,
},
["[DNT] Teleport to Ashenvale"] = {
1289533,
},
["Met Final Person (DNT)"] = {
1289538,
},
["Met Chef Person (DNT)"] = {
1289539,
},
["Got Potion (DNT)"] = {
1289540,
},
["[DNT] Teleport to Durotar"] = {
1289541,
1322813,
},
["[DNT]Poison Spawn"] = {
1289544,
},
["[DNT]Sand Spawn"] = {
1289547,
},
["Looted the Treasure [DNT]"] = {
1289548,
},
["Wraithwalk"] = {
1289558,
1320553,
},
["[DNT] Jump Attack"] = {
1289559,
},
["Wraith Teleport"] = {
1289560,
1320566,
},
["[DNT] Push Key"] = {
1289564,
},
["[DNT] Push Stew"] = {
1289565,
},
["[DNT] Push Potion"] = {
1289566,
},
["Kill Credit [DNT] Broadcast"] = {
1289569,
1296980,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Firing Burst"] = {
1289581,
},
["[DNT] Artifact Channel"] = {
1289582,
},
["Burrow Emerge"] = {
1289585,
},
["Breath and Blood"] = {
1289592,
1289593,
},
["12.0.7 Showdowns - Naigtal - Skiff - Transport Rider"] = {
1289599,
},
["[DNT] Add to Big Micro"] = {
1289601,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot"] = {
1289604,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact"] = {
1289609,
},
["[DNT] Bear's Burden - Grasping Vines"] = {
1289614,
1290175,
1290176,
},
["[DNT] 12.0.7 Showdowns - Ethereal Transport Skiff - Transport Loot Interact Prompt"] = {
1289619,
},
["Cosmetic - Shadow Spawn"] = {
1289649,
},
["Visage Chosen Identity Tracker [DNT]"] = {
1289650,
},
["[DNT] Serpent Burrow Bunny"] = {
1289652,
},
["[DNT] Energy Missile"] = {
1289656,
1293582,
},
["[DNT] Void Decal 01"] = {
1289657,
},
["[DNT] Void Decal 02"] = {
1289658,
},
["[DNT] Void Decal 03"] = {
1289659,
},
["[DNT] Void Decal 04"] = {
1289660,
},
["[DNT] Void Decal 05"] = {
1289661,
},
["[DNT] Void Decal 06"] = {
1289662,
},
["Holding Wax Pot"] = {
1289663,
},
["Pearl Adornment"] = {
1289685,
},
["Tether of Awakening"] = {
1289696,
1295196,
1306178,
1312137,
},
["[DNT] Empty Soul Spawn"] = {
1289701,
},
["[DNT] Death Spell"] = {
1289706,
1289708,
1289709,
},
["[DND] Firework - Red - Normal or Triburst"] = {
1289710,
},
["Spawn of Ula'tek"] = {
1289715,
1289770,
},
["[DND] Firework - Blue - Straight or Triburst"] = {
1289719,
},
["[DNT] Summon Large Rock Object"] = {
1289721,
},
["Holy Armaments"] = {
1289728,
1289890,
1289892,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Submerged Skiff"] = {
1289730,
},
["[DNT] Ritual Site OOB"] = {
1289732,
1289733,
},
["[DNT] Quest Start Ping"] = {
1289736,
},
["Witherbark Warbear Harness"] = {
1289737,
1289799,
},
["Ironsap Grip"] = {
1289743,
},
["[DNT] Large Rock Interact [4] Player is Carrying"] = {
1289748,
},
["Bountiful Coffer Bonus Roll"] = {
1289751,
},
["[DNT] Carry-Check Aura"] = {
1289763,
},
["12.0.7 Showdowns - Naigtal - Skiff - End Looping Route"] = {
1289765,
},
["Portal to Tokka's Landing"] = {
1289768,
},
["Battle Visage"] = {
1289789,
1293563,
},
["Amani Endeavor [DNT]"] = {
1289790,
},
["[DND] Firework - Green - Normal or Triburst"] = {
1289803,
},
["[DND] Firework - Pink - Triburst"] = {
1289816,
},
["[DND] Firework - Explosion"] = {
1289818,
},
["[DND] Firework - Anniversary"] = {
1289819,
},
["Kill Swarm - Damage Spell [DNT]"] = {
1289821,
},
["[DND] Firework - Alliance"] = {
1289823,
},
["[DND] Firework - Horde"] = {
1289824,
},
["[DNT] Ghost Shift"] = {
1289825,
},
["Collect Tome of Kings"] = {
1302059,
},
["[DNT] Challenge Multiplier Tracker"] = {
1289827,
},
["[DNT] Small Repeatable Reset"] = {
1289834,
},
["[DNT] Add to medium06"] = {
1289850,
},
["Encourage"] = {
1289853,
},
["Hungering Pyre"] = {
1294742,
1305399,
1305421,
},
["Fury of the Loa"] = {
1289870,
1289874,
},
["[DNT] Balloon"] = {
1289876,
1289877,
},
["[DNT] Rope Beam"] = {
1289878,
},
["[DNT] Balloon Scale"] = {
1289880,
1289881,
1299359,
},
["Secret Escort"] = {
1289883,
1289884,
1289885,
},
["[DNT] Balloon Scale - Periodic"] = {
1289887,
},
["Secret Escort Distance Tracker"] = {
1289893,
},
["[DNT] Toss Hot Wax"] = {
1289905,
1292677,
},
["Cracking"] = {
1289913,
},
["Eternal Nightmare"] = {
1289915,
},
["Restless Amani"] = {
1289919,
1290163,
1290173,
1290180,
1290322,
1295397,
},
["[DNT] Toss Wax Impact"] = {
1289920,
},
["Call of Devotion"] = {
1289971,
1291558,
},
["Stench of the Vine Caller"] = {
1289925,
1290166,
},
["[DNT] Demonic Language Comprehension"] = {
1289930,
},
["Icy Resolve"] = {
1289932,
},
["[DNT] Spilled Wax trigger visual"] = {
1289933,
},
["Place Candle"] = {
1289934,
},
["Wax is Sticky"] = {
1289935,
},
["[DNT] Toss Wax Miss Summon"] = {
1289936,
},
["Devoted Pursuit"] = {
1289949,
1289951,
},
["[DNT] Wax Cauldron Active"] = {
1289952,
},
["[DNT] Speak to Quartermaster"] = {
1289956,
},
["Crumpled Scroll"] = {
1289960,
},
["Generic: Turn-in Circle, Dark Blue, 3x"] = {
1289961,
},
["Area Trigger Visual, Dark Red"] = {
1289963,
},
["Area Trigger Visual, Green"] = {
1289965,
},
["12.0.7 Showdowns - Naigtal - Skiff - Exit Skiff (with random delay)"] = {
1289969,
},
["[DNT] Knockback Aura"] = {
1289976,
},
["Fly Through Snakes - Normal [DNT]"] = {
1289977,
},
["Lost Souls"] = {
1289978,
1290272,
1290310,
},
["Soulcatcher"] = {
1290469,
},
["Uncoiling"] = {
1290001,
1290003,
1306133,
1307890,
},
["Wax in the Pot!"] = {
1290027,
},
["Necrotic Grasp"] = {
1290032,
},
["Venom Globule"] = {
1290033,
},
["Venomous Torrent"] = {
1290179,
},
["[DNT] Recording Start"] = {
1290048,
},
["Discarded Potion"] = {
1290049,
},
["Abused Relic"] = {
1290053,
},
["Scouting Camera"] = {
1290055,
},
["Out of Range warning"] = {
1290062,
},
["Too Close warning"] = {
1290087,
},
["Spirit Freedom"] = {
1290093,
},
["[DNT] Pot Pile Visuals"] = {
1290097,
},
["Back in Optimal Range"] = {
1290098,
},
["Projectile Snake Vomit"] = {
1290108,
},
["Take a Bite"] = {
1290111,
},
["12.1 Ula'tek - LS5 - Name Override for Med'jai [DNT]"] = {
1290112,
},
["Now Perform \"Ring Both\""] = {
1290141,
1331085,
},
["Ring Both"] = {
1290142,
},
["Keep Moving"] = {
1290143,
},
["Music-Filled Heart"] = {
1290148,
1290204,
},
["Wait for Thromnil"] = {
1290158,
},
["Start Conversation - Laborer 1"] = {
1290182,
},
["Ula'tek's Dominance"] = {
1290189,
1290193,
},
["Cosmetic - EmoteWave"] = {
1290200,
},
["Light Beacon Event"] = {
1290206,
},
["Grit of the Vine Bloom"] = {
1290208,
1290216,
1290217,
},
["Climax Event"] = {
1290210,
},
["[DNT] Increment Soulcoil Rite"] = {
1290219,
},
["[DNT] Jump-Charge-Pull"] = {
1290220,
},
["[DNT] Candle Pot - Summon"] = {
1290233,
},
["[DNT] Wax Pot Cleanup"] = {
1290234,
},
["Full Pot!"] = {
1290236,
1290247,
},
["[DNT] Major Event - PushLoot"] = {
1290237,
},
["Wick in the Pot!"] = {
1290238,
},
["Wax too Hot!"] = {
1290239,
},
["[DNT] Wick Pickup Visual"] = {
1290243,
},
["Un-full Pot!"] = {
1290246,
},
["Hot-Wicked Pot!"] = {
1290248,
},
["Cooled Pot!"] = {
1290249,
},
["[DNT] Apply Wick in the Pot"] = {
1290251,
},
["[DNT] Add to Major02"] = {
1290252,
},
["[DNT] Major Event Scheduler"] = {
1290255,
},
["12.1 Ulatek -  WQ Complex 28 - Cataloging - Cosmetic - Poison Beam Channel (RRN)"] = {
1290257,
},
["Searching Kelp"] = {
1290262,
},
["Somethin' Bad Inside"] = {
1290266,
},
["Jingle"] = {
1290977,
},
["[DNT] Ping Public"] = {
1290277,
1290278,
1290279,
},
["[DNT] Ping Private"] = {
1290280,
1290281,
1290283,
},
["Pot, Not Hot!"] = {
1290305,
},
["[DNT] Add to WorldBoss01"] = {
1290311,
},
["[DNT] Add to WorldBoss02"] = {
1290313,
},
["[DNT] Add to WorldBoss03"] = {
1290314,
},
["[DNT] Hide Child"] = {
1290315,
},
["[DNT] Hide Self"] = {
1290325,
},
["[DNT] Tick - Swim Idle"] = {
1290340,
},
["[DNT] Energy to 100 (80s)"] = {
1290341,
},
["Soulcoiled"] = {
1292751,
1292760,
1311788,
1313728,
},
["Searching Bushes"] = {
1290359,
},
["Start Conversation - Fisher 1"] = {
1290362,
1290374,
},
["Start Conversation - Speed up"] = {
1290371,
},
["[DNT] Talking Head: Scenario C2 S2"] = {
1290372,
},
["Give Gift 02"] = {
1290377,
},
["[DNT] Dalaran Skybox Change"] = {
1290384,
},
["[DNT] Skybox change cover"] = {
1290388,
},
["Start Conversation - End Route"] = {
1290389,
},
["[DNT] Area Visuals"] = {
1290411,
},
["Extinguish Coalesced Shadow"] = {
1290397,
},
["Coalesced Shadow Aura"] = {
1290399,
},
["[DNT] Imperator Pertinax - Area Trigger - On Player Enter - Ping"] = {
1290404,
},
["Manaforge Materiel"] = {
1290406,
},
["Exploding Eggs"] = {
1290408,
},
["Charging Aqir"] = {
1290412,
},
["Venomous Air"] = {
1290415,
},
["Anduin and Faerin's Aid"] = {
1290416,
},
["Noble Soiree"] = {
1290417,
},
["Astalor's Curiosity"] = {
1290418,
},
["Egg Proc (DNT)"] = {
1290430,
},
["Collect Loot (DNT)"] = {
1290444,
},
["Overloading Portal"] = {
1290452,
},
["Carefully Recalibrating"] = {
1290457,
},
["[DNT] Ger'Lok Cosmetic Idle"] = {
1290467,
},
["[DNT] Cosmetic Corpse"] = {
1290470,
},
["Untangling Wick-Weave"] = {
1290474,
},
["[DNT] Exit Combat Phase"] = {
1290477,
},
["[DNT] Portal - Summon - Voidwalker"] = {
1290488,
},
["[DNT] Countdown Timer"] = {
1290496,
},
["Overhear Conversation"] = {
1290501,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Seekers)"] = {
1290503,
},
["12.0.7 - Lorewalking - Loa - Rampage - Cosmetic - Loot Sparkles (5.00)"] = {
1290519,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Hide Phase (For Hiders)"] = {
1290522,
},
["[DNT] Untangle Win"] = {
1290524,
},
["Fire Buff Area Trigger Visual [DNT]"] = {
1290527,
},
["[DNT]Player Detection Aura"] = {
1290529,
},
["[DNT]Hatch Single"] = {
1290535,
},
["[DNT]Hatch Multiple"] = {
1290540,
},
["[DNT]Player Detection Aura Multiple"] = {
1290541,
},
["Blood Grate Area Trigger"] = {
1290543,
},
["[DNT]Cobra Summon"] = {
1290545,
},
["Mutagenic Rain"] = {
1290548,
1290549,
1290551,
1290562,
},
["Reverberating Roar"] = {
1290552,
1290558,
},
["Shield of the Second"] = {
1290553,
1290640,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Hiders)"] = {
1290554,
},
["[DNT] Power Source Cosmetic Missile"] = {
1290555,
1290557,
},
["12.0.5 Event - Prop Hunt - Label Bunny - Seek Phase (For Seekers)"] = {
1290556,
},
["Vantus Rune: Tides"] = {
1303170,
1303171,
},
["Client Scene (DNT)"] = {
1290563,
1290731,
},
["Double Bite"] = {
1290570,
1299067,
},
["Ambergum Residue"] = {
1290572,
},
["Untangling..."] = {
1290580,
},
["Untangled!"] = {
1290581,
},
["[DNT] Kill Credit: Medium Event"] = {
1290584,
},
["[DNT] Kill Credit: Major Event"] = {
1290585,
},
["[DNT] Small Repeatable Abandon All"] = {
1290586,
},
["Volatile Dead"] = {
1290632,
1290649,
1290658,
},
["[DNT] Ride Vehicle - SpawnGroup Only"] = {
1290607,
},
["Chittering Madness"] = {
1290611,
},
["Ready to Wash Pups"] = {
1290615,
},
["Minchi's Bone Whistle"] = {
1290626,
},
["Ping Gal'fon and Let'aka [DNT]"] = {
1290631,
},
["Ping Stage 1 Boss Corpse [DNT]"] = {
1290637,
},
["[DNT] Placing Fire"] = {
1290639,
},
["Furious Stomp"] = {
1290643,
},
["Flash Frozen"] = {
1290646,
},
["Measuring Cloaking Field"] = {
1290653,
},
["Venom Bubbles"] = {
1290655,
},
["Label - Seek Phase (with delay)"] = {
1290657,
},
["Summon Critter Creature"] = {
1290660,
},
["Submerge -> Emerge"] = {
1290661,
},
["[DNT] Remove Agility Course Auras"] = {
1290664,
},
["Tethering"] = {
1290665,
},
["Clutchspew"] = {
1290666,
1290676,
1290723,
1290960,
},
["[DNT] Fake You Guardian Aura - Horde"] = {
1290670,
},
["Tether Tested"] = {
1290677,
},
["Vengeful Hiss"] = {
1290679,
},
["[DNT] sleep visual"] = {
1290681,
},
["Emerge -> Burst [DNT]"] = {
1290697,
},
["[DNT] East Graveyard"] = {
1290700,
},
["[DNT] Middle Graveyard"] = {
1290701,
},
["[DNT] North Graveyard"] = {
1290702,
},
["MountSpecial -> Brokenheart [DNT]"] = {
1290705,
},
["Y'mera's Invisibility"] = {
1290707,
},
["Blink Nova"] = {
1290711,
1290740,
1290742,
1290743,
1292793,
1292794,
1296021,
1296025,
},
["Volatile Power Core"] = {
1290730,
},
["Spatial Tear"] = {
1324571,
},
["Start Quests"] = {
1290739,
},
["Portal to Flashfrost Assault"] = {
1290741,
},
["<DNT> Play Intro"] = {
1290745,
},
["Arator Combat (DNT)"] = {
1290746,
},
["Megaton Blast"] = {
1290775,
},
["Halduron Combat (DNT)"] = {
1290752,
1290772,
},
["Learning Beam!"] = {
1290759,
},
["[DNT] Candlepot Despawn Ping"] = {
1290763,
},
["Where is Candlepot?"] = {
1290764,
},
["Portal to Mount Mugamba"] = {
1290765,
},
["Severed Invisibility Tether"] = {
1290768,
},
["Portal to Vol'dun"] = {
1290769,
},
["Taking Wax Pot"] = {
1290773,
},
["[DNT] Complete Conversation"] = {
1290776,
},
["[DNT] Pot aura cleanup"] = {
1290784,
},
["Kitten Grab"] = {
1290795,
},
["Make Candles!"] = {
1290796,
},
["[DNT] candle making zone trigger visual"] = {
1290799,
},
["Arcane Deflection"] = {
1290808,
},
["Leona's Spectral Attunement"] = {
1290807,
},
["[DNT] Controller"] = {
1291243,
1292030,
1332652,
1332654,
},
["Brood Awakening"] = {
1290815,
},
["[DNT] Void Creature Portal Grow"] = {
1290816,
},
["[DNT] Void Creature Portal Opening"] = {
1290821,
},
["[DNT]End of Dungeon Run Ping for BI"] = {
1290857,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Interact"] = {
1290869,
},
["Catch-a-Ride"] = {
1290873,
},
["Preparing for Flight"] = {
1290874,
},
["[DNT] Spirit Eagle - Maintain"] = {
1290876,
},
["[DNT] Spirit Eagle - Summon"] = {
1290877,
},
["Umbral Spectral Attunement"] = {
1290886,
1290971,
},
["Inescapable Fate"] = {
1290890,
},
["Chilling Cold"] = {
1290894,
},
["Dance While Everyone Watches"] = {
1290939,
1309902,
1309904,
},
["Chronal Dynamo"] = {
1291522,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to Center [DNT]"] = {
1290958,
},
["Inky Expulsion"] = {
1291021,
},
["Cosmetic - Arcane Teleport Out"] = {
1290970,
},
["Angered Ritualist - Name Override [DNT]"] = {
1290974,
},
["Angered Cryptguard - Name Override [DNT]"] = {
1290976,
},
["Desperate Cry"] = {
1290984,
},
["Decimus's Projection"] = {
1291025,
},
["Manifest Ren'dorei Scroll"] = {
1291032,
},
["[DNT] Player Controlling Vehicle"] = {
1291066,
1311992,
},
["[DNT] Player Controlling Lynx"] = {
1291070,
},
["[DNT] Player Inside WMO"] = {
1291074,
},
["Place Relic on Altar"] = {
1291079,
},
["Holding Relic: Flaming Glaive"] = {
1291090,
},
["[DNT] Cosmetic Cosmic Missile - Complete Scenario"] = {
1291091,
},
["12.0.5 Event - Prop Hunt - Tagged Hider onSpawn"] = {
1291092,
},
["Inspect Relic"] = {
1291094,
},
["Drop Relic"] = {
1291095,
},
["[DNT] Buffer"] = {
1291108,
},
["Phase Transition Stage 01 -> Intermission 01"] = {
1291111,
},
["Fixup [DNT]"] = {
1291122,
},
["Storm Rings"] = {
1319391,
1319392,
1319393,
},
["Research Trove"] = {
1291155,
},
["Profane Ritual"] = {
1291492,
},
["Batten the Hatches!"] = {
1291158,
},
["Soup Toss!"] = {
1291159,
1291443,
},
["Fire in the Hole!"] = {
1291160,
1291161,
1291348,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 1. Maintain [DNT]"] = {
1291162,
},
["12.1 Ula'tek - Temple Traversal - Eagle Cosmetic Signal Summon - 2. Summon [DNT]"] = {
1291164,
},
["Ping Invis Eagles"] = {
1291165,
},
["12.1 Ula'tek - Temple Traversal - Flightmaster Phase for Eagles [DNT]"] = {
1291166,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Hub to East Entrance [DNT]"] = {
1291171,
},
["Soulcatcher - Expel"] = {
1291178,
},
["Abyssal Reinforcements"] = {
1291221,
},
["Phase Transition Intermission 01 -> Stage 02"] = {
1291254,
},
["Phase Transition Stage 02 -> Intermission 02"] = {
1291255,
},
["Phase Transition Intermission 02 -> Stage 03"] = {
1291256,
},
["Intermission Submerge"] = {
1291260,
},
["Placing Dark Particle Anchor"] = {
1291263,
1291428,
},
["Pick Up Relic"] = {
1291265,
1291430,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to East Entrance [DNT]"] = {
1291270,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - Center to Hub [DNT]"] = {
1291271,
},
["Holding Relic: Daggers"] = {
1291272,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Hub [DNT]"] = {
1291279,
},
["12.1 Temple Traversal - 1. Summon Eagle Spirit Vehicle - East Entrance to Center [DNT]"] = {
1291288,
},
["Holding Relic: Great Axe"] = {
1291307,
},
["Holding Relic: Spear"] = {
1291314,
},
["[DNT] Hour of Need"] = {
1291332,
},
["Open the Rift"] = {
1291333,
1291424,
},
["Through the Rift"] = {
1291336,
1291337,
1291401,
1291402,
1292912,
1297837,
1297841,
1303679,
},
["Lightveil Cloak"] = {
1291349,
1297319,
1298067,
1300495,
1302114,
1303910,
},
["[DNT] Successful Hit On Pylon"] = {
1291370,
},
["[DNT] Moth Torch Summon"] = {
1291374,
},
["Grant Kill Credit: Candle Workshop [DNT]"] = {
1291376,
},
["[DNT] Summon Venom Pickup Multi"] = {
1291381,
},
["[DNT]Label Group 1"] = {
1291391,
},
["[DNT]Label Group 2"] = {
1291392,
},
["[DNT]Label Group 3"] = {
1291393,
},
["Venomous Emergence"] = {
1291397,
},
["Serrated Charge"] = {
1291399,
1291400,
},
["[DNT] Port to Acropolis"] = {
1291407,
1291408,
},
["[DNT] Port to Val"] = {
1291409,
1291410,
},
["Pick up Glaive"] = {
1291426,
},
["[DNT] Blood Barrier"] = {
1291439,
},
["[DNT] Blood Elf Orphan Time Paradox"] = {
1291447,
1293506,
1293509,
},
["[DNT] Blood Elf Orphan Time Paradox 2"] = {
1291450,
},
["Pick up Axe"] = {
1291451,
},
["Pick up Spear"] = {
1291452,
},
["Pick up Daggers"] = {
1291453,
},
["Acid Downpour"] = {
1291454,
1291462,
1291469,
1291470,
1291476,
1300504,
1300505,
1300506,
1300507,
1300511,
},
["Virulent Fumes"] = {
1291461,
},
["Sunder Slam"] = {
1291468,
},
["[DNT] Find Walkable Pup"] = {
1291486,
},
["Clone Pup Appearance"] = {
1291487,
},
["[DNT] Agility Course End - Cover"] = {
1291490,
},
["[DNT]Dead Players Check"] = {
1291493,
},
["Vile Spores"] = {
1291512,
1291513,
1291607,
1291612,
},
["Soul Globe"] = {
1291520,
},
["[DNT] Cancel Walkable Pup Only"] = {
1291528,
},
["Slime Encounter 2 Aura for Shadow Adds"] = {
1291529,
},
["Sanguineous Fortitude"] = {
1291530,
},
["Slime Encounter 3 Aura for Fire Adds"] = {
1291531,
},
["New Soul Scent"] = {
1291532,
1291533,
1291541,
1291550,
1297363,
},
["Collect Full_Layout_Human_Prefab_M01 room"] = {
1291546,
},
["Noxious Bile"] = {
1298880,
1298882,
1298884,
1311673,
},
["Volatile Plumage"] = {
1291559,
1291603,
1291610,
},
["Corrosive Soul"] = {
1291561,
1301467,
1302212,
1302213,
1302258,
1302259,
1304717,
1304871,
1304882,
1304887,
},
["Swarmer Holding Egg [DNT]"] = {
1291577,
},
["Teleport to Magisters' Terrace"] = {
1291578,
1312047,
},
["Ophidian Maw"] = {
1303472,
},
["[DNT] Summon BBEG"] = {
1291582,
},
["[DNT] TEST May delete later"] = {
1291592,
},
["Corpse Extender [DNT]"] = {
1291606,
1292033,
},
["Snake Explosion"] = {
1291608,
},
["Kill Big Egg - Damage Spell [DNT]"] = {
1291609,
},
["Vile Spore"] = {
1291613,
},
["You're the Last Hider!"] = {
1291616,
},
["Swirling Spirit"] = {
1291619,
1291620,
1291621,
1300468,
1309288,
1309541,
},
["Carrying Reliquary"] = {
1291623,
1292285,
1292286,
},
["[DNT] Resummon Walkable Pup"] = {
1291639,
},
["Clone Pup Vehicle Appearance"] = {
1291643,
},
["[DNT] Clone Pup Vehicle - Cover"] = {
1291645,
},
["Drop the Pot!"] = {
1291653,
},
["[UNUSE]Storm Catalyst"] = {
1291654,
},
["Set Speed 2.5"] = {
1291655,
},
["Set Speed 10"] = {
1291656,
},
["Green Circle"] = {
1291658,
},
["[DNT] Succeeded in Finding Forever Family"] = {
1291659,
},
["[DNT] Remove Succeeded in Finding Forever Family"] = {
1291660,
},
["[DNT] Cancel Fake Walking Aura"] = {
1291664,
},
["Area Trigger: Turn In (Circle) [DNT]"] = {
1291669,
},
["[DNT] Hide Adopted Pup"] = {
1291670,
},
["[DNT] Pot Pile Highlight"] = {
1291671,
},
["[DNT] Down with the Catch!"] = {
1291673,
1291680,
},
["Stagger and Stun"] = {
1291674,
},
["[DNT] Soul Channel"] = {
1291679,
1291681,
},
["Hunter's Ritual Stone"] = {
1295897,
},
["[DNT] Blood Elf Orphan Time Paradox 3"] = {
1291684,
},
["Coiled Snake-Eye"] = {
1297385,
},
["Polished Ammolite"] = {
1301037,
1301039,
},
["Rally of the Coil"] = {
1291693,
},
["Free the Candle!"] = {
1291695,
},
["Broodlord's Call"] = {
1291699,
1291703,
1291707,
1291708,
},
["Corrosive Wing"] = {
1291863,
},
["[DNT] Arcantina Portal Visuals"] = {
1291713,
},
["Venom-Tipped Lance"] = {
1291716,
},
["Icarian Assault"] = {
1291722,
1291765,
1291766,
1291774,
},
["Viperine Grasp"] = {
1291869,
1291878,
1291899,
1303471,
},
["Mephitic Cloud"] = {
1303470,
},
["Gorgoneion Gaze"] = {
1302873,
1303469,
},
["Bite of Zul'jan"] = {
1291726,
},
["Feed Lynxfish"] = {
1291731,
},
["[DNT] Reset Key to Arcantina Cooldown"] = {
1291732,
},
["Corrupted Rush"] = {
1291733,
},
["Fire Powerup - Despawn [DNT]"] = {
1291740,
},
["[DNT] Umbral Shell - Summons"] = {
1291757,
1291760,
},
["[DNT] Step Tracker"] = {
1291761,
},
["[DNT]Sunwing Death Marker"] = {
1291768,
},
["Venom Deluge"] = {
1292032,
},
["Minchi"] = {
1291781,
},
["Return to Location (DNT)"] = {
1291798,
},
["[DNT] PSU Dummy Phase"] = {
1291812,
},
["[DNT] Wick Winder channel"] = {
1291819,
},
["[DNT] Orweyna Leaves"] = {
1291820,
},
["[DNT] Wick Winder apply stack"] = {
1291821,
},
["Push Trigger (DNT)"] = {
1291823,
},
["Corrosive Fang"] = {
1291832,
},
["Ping Minchi [DNT]"] = {
1291835,
},
["Corrosive Gaze"] = {
1291861,
},
["Corrosive Scales"] = {
1291862,
},
["[DNT] Create Gear"] = {
1291874,
},
["Soulcoiler Ritual Vessel"] = {
1307599,
},
["[DNT] Unlock Challenges"] = {
1291897,
},
["Mighty Thud"] = {
1291922,
1291923,
1293460,
1296092,
1296094,
1296095,
1296133,
1296135,
1296138,
1300237,
},
["Steady Strikes"] = {
1291929,
1291930,
},
["[DNT] Workshop Ready Aura"] = {
1291936,
},
["Stuck in the Pot!"] = {
1291937,
},
["Candle Complete!"] = {
1291947,
},
["[DNT] Crafted Candle visual"] = {
1291948,
},
["[DNT] Candle Pull Success ping"] = {
1291956,
},
["Communicating"] = {
1291985,
1292496,
1292759,
},
["Sticky Strand"] = {
1291986,
1291995,
1292000,
},
["[DNT] Agility Course - End"] = {
1291988,
},
["[DNT] Swing Test"] = {
1291989,
1291992,
1291996,
},
["Cosmetic - Chef Hat - Amani [DNT]"] = {
1291994,
},
["Beckoning Death"] = {
1291998,
},
["Oozing Poison"] = {
1292007,
},
["[DNT] Cancel the Cancel Aura"] = {
1292014,
},
["Vile Bolts"] = {
1292018,
},
["[DNT] Reward Treats - 5"] = {
1292026,
},
["[DNT] Reward Treats - 10"] = {
1292027,
},
["Pickup Detector"] = {
1292037,
},
["Inventory"] = {
1292038,
1292632,
},
["Help Up"] = {
1292043,
},
["Placing Telemetry Beacon"] = {
1292045,
},
["[DNT] Placing Beacon"] = {
1292046,
1298140,
1298141,
1298142,
1298245,
1298246,
1298247,
},
["Tethered Barrier"] = {
1292051,
1296065,
},
["Corrosive Momentum"] = {
1292053,
},
["Heroic Might"] = {
1292058,
},
["Inventory Removal"] = {
1292061,
},
["Venom Lure"] = {
1292067,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 1"] = {
1292075,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 001 - bouncy mushrooms 2"] = {
1292078,
},
["[DNT] Patrol Task Beacon"] = {
1292084,
},
["Restless Remains"] = {
1292085,
},
["[DNT] cancel donation channel"] = {
1292090,
},
["Water Elementals"] = {
1292093,
1292094,
1292095,
1292096,
},
["Rope [DNT]"] = {
1292097,
},
["[DNT] Shrine Cosmetic"] = {
1292103,
},
["Mushroom Toss"] = {
1292104,
1292105,
1300378,
},
["Omnium Anamnesis"] = {
1292108,
},
["[DNT] Medium Event Scheduler - All Events"] = {
1292109,
},
["[DNT] Ice Elemental Channel"] = {
1292110,
},
["[DNT] Fade Effect"] = {
1292111,
},
["Corrosive Presence"] = {
1292112,
1292144,
},
["Omnium Spark"] = {
1292113,
},
["Storm of Torment"] = {
1292127,
1292128,
1292129,
1292140,
1292146,
1292178,
1292659,
1292663,
},
["Corrosive Hekte"] = {
1292153,
},
["Lithic Plumage"] = {
1292166,
1303467,
},
["Poison Cloud Obstacle - Area Trigger Visual [DNT]"] = {
1292161,
},
["Devoted Return"] = {
1292162,
},
["Grant Kill Credit: Commission Sculpture [DNT]"] = {
1292187,
},
["Tortollan Scrolls"] = {
1292189,
},
["12.0 Max Campaign - Ch 1 - Lightblood - Cosmetic Phase Add"] = {
1292192,
},
["Raging Power"] = {
1292199,
},
["Haunting Strikes"] = {
1292202,
1298972,
},
["Petulance"] = {
1292203,
1298974,
},
["Heavy Wounds"] = {
1292205,
1298984,
},
["Belching Miasma"] = {
1292207,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route"] = {
1292210,
},
["12.0.7 Showdowns - Naigtal - Transport Skiff - Portal Route - Start"] = {
1292216,
},
["Chill Touched"] = {
1292217,
},
["Totem of Awakening"] = {
1292218,
1295150,
},
["Mycelium Network"] = {
1292221,
},
["Void Shields"] = {
1292224,
},
["Gravity Shackles"] = {
1293565,
1293843,
},
["Arcane Sacrifice"] = {
1292227,
1295987,
},
["Voidmaw"] = {
1292231,
1293947,
1294004,
},
["Cosmic Tethers"] = {
1292232,
1294036,
1294037,
1294039,
1294040,
},
["Mushroomancy"] = {
1292238,
},
["Phase Stepping"] = {
1292239,
1296892,
1296893,
1296902,
1296905,
},
["Ouroboric Cycle"] = {
1292249,
1303468,
},
["[DNT] Relic Interact Blocker"] = {
1292259,
},
["Picking up the Axe of Shadra'kor"] = {
1292269,
},
["Steam Vents"] = {
1292271,
},
["Cosmic Horror"] = {
1292272,
1294643,
},
["Spiraling Quasar"] = {
1292273,
1294681,
},
["Thorny Vine"] = {
1292274,
1297708,
1297711,
1297720,
},
["Springcap Patch"] = {
1292275,
1297754,
1297755,
1297756,
},
["Posion Lift"] = {
1292276,
1292544,
},
["Essence Balance"] = {
1292277,
1297829,
},
["Fire Aura - Boss Emote [DNT]"] = {
1292283,
},
["Floating Capsule"] = {
1292288,
},
["Remnant Bubble"] = {
1292290,
},
["[DNT] Reacting"] = {
1292294,
},
["Seriously Sharp Seashell"] = {
1292299,
1308341,
},
["Brittle Torga Totem"] = {
1292300,
},
["Acquiring Mind Control Lasso"] = {
1292301,
},
["[DNT] Summon Reliquary"] = {
1292302,
1292335,
1292336,
},
["[DNT] Pot knock up"] = {
1292306,
},
["Echo of Jawae"] = {
1292313,
},
["Unbound Flame"] = {
1292323,
},
["Picking up the Staff of the Eagle's Vigil"] = {
1292337,
},
["[DNT] Wake Up"] = {
1292341,
},
["Picking up the Brazier of Untended Flame"] = {
1292347,
},
["Picking up the Crown of Seven Claims"] = {
1292351,
},
["Devourer Mind Control - Lasso"] = {
1292354,
1292355,
},
["Picking up Wayfinding Bones"] = {
1292359,
},
["[DNT] Force Cast Tap List"] = {
1292362,
},
["Picking up the Blade of Zan'jali's Reflection"] = {
1292364,
},
["Gnok Gnok, Who's There?"] = {
1292366,
},
["[DNT] Time of Day - Sunset"] = {
1292370,
},
["[DNT] Time of Day - Sunrise"] = {
1292371,
},
["[DNT] Time of Day - Noon"] = {
1292372,
},
["[DNT] Time of Day - Revert"] = {
1292373,
},
["Evil Eyes"] = {
1292388,
1292752,
1292758,
1292761,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 01 - Reward Rank 1 - Decor"] = {
1292393,
},
["Controlling a Devourer"] = {
1292408,
},
["Rush of Death"] = {
1292428,
1292429,
1292430,
1292431,
1292469,
1292529,
1292549,
1292550,
},
["Primordial Stomp"] = {
1292435,
1292437,
},
["[DNT] Boss Kill"] = {
1292438,
},
["Fling Fish"] = {
1292439,
1292440,
1292470,
1292791,
1292792,
1295817,
1295819,
1295821,
},
["Devour Remains"] = {
1292442,
1292479,
1292483,
},
["[DNT] Relic At Altar"] = {
1292444,
},
["[DNT] Ping Bunny"] = {
1292455,
},
["DNT"] = {
1292471,
1294759,
1294779,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun"] = {
1292478,
},
["Fire Gun"] = {
1292487,
},
["Fire Impact"] = {
1292488,
},
["Disgusting Fish"] = {
1292490,
1296535,
1296872,
},
["[DNT] Erupt"] = {
1292492,
},
["Fish Detector"] = {
1292494,
1295448,
},
["Ancient Spear"] = {
1292500,
1292501,
1292502,
1292504,
1292530,
},
["Void Helix"] = {
1292509,
1292511,
},
["Chaotic Sparkling Aura"] = {
1292516,
},
["[DNT] Vehicle Entrance"] = {
1292520,
},
["[DNT] Create Acid Pool"] = {
1292527,
},
["Investigate Hex Pile"] = {
1292538,
},
["[DNT] Hex Pile Knock Over"] = {
1292542,
},
["Ghostly Ritual Circle Area Trigger Visual [DNT]"] = {
1292551,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Crashing Damage"] = {
1292555,
},
["Mind Altering Miasma"] = {
1292557,
},
["[DNT] Player Inside WMO - Corpse Catcher"] = {
1292559,
1292561,
},
["Naigtal Spores"] = {
1292563,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Heavy Damage"] = {
1292565,
},
["Breaking Mind Control"] = {
1292584,
},
["[DNT] Hex Pile Knocked Over"] = {
1292589,
},
["Cosmetic Invisible"] = {
1292595,
1293855,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Damage"] = {
1292599,
},
["Object Vehicle - Despawn on Exit [DNT]"] = {
1292600,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Crash"] = {
1292620,
},
["12.0.7 Showdowns - Naigtal - Skiff Routes - Bombing Run Splash"] = {
1292624,
},
["Load Inventory"] = {
1292631,
},
["[DNT] Active Participant Check"] = {
1292640,
},
["[DNT] Is Active Participant"] = {
1292641,
},
["Acid for Blood"] = {
1292642,
},
["Sacrificial Bond"] = {
1292643,
},
["Med'jai's Protection"] = {
1292645,
1292664,
},
["[DNT] Safe Zone"] = {
1292646,
1293535,
1309832,
},
["Never mind."] = {
1292658,
},
["[DNT] Ping Shrine"] = {
1292660,
},
["Yank Really Hard"] = {
1292661,
},
["Teleported!"] = {
1292662,
},
["Necrotic Sweep"] = {
1292665,
},
["[DNT] Heal Nearest Enemy - 2"] = {
1292667,
},
["[DNT] Is Active Participant - Cancel Aura"] = {
1292671,
},
["[DNT] Heal Ally"] = {
1292672,
},
["[DNT] Heal Nearest Enemy - 1"] = {
1292673,
},
["Imminent Teleport"] = {
1292680,
},
["[DNT] Fear on Death"] = {
1292681,
},
["Frightful End"] = {
1292682,
},
["Rage Baiter"] = {
1292689,
},
["Shaja Gives Vial [DNT]"] = {
1292693,
},
["Enchanted Mayhem"] = {
1292697,
},
["Profession Heartbeat"] = {
1292704,
},
["Enchanted Flame"] = {
1292740,
},
["Generic Blue - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1292741,
},
["Restless Soul"] = {
1292744,
},
["Frost Sweep"] = {
1292747,
},
["Corrupting Influence"] = {
1292776,
},
["Epu Transform"] = {
1292784,
},
["Nema Transform"] = {
1292785,
},
["Transform Gebbo"] = {
1292786,
},
["Epu Defeated"] = {
1292787,
},
["Gebbo Defeated"] = {
1292789,
},
["Nema Defeated"] = {
1292790,
},
["Icebound Flame"] = {
1292795,
},
["Creepy Flames"] = {
1292796,
},
["[DNT] 12.0.7 Event - Prop Hunt - Tutorial - Seeker"] = {
1292801,
},
["[DNT] Destroy Crab Tomalley"] = {
1292802,
},
["Shaja's Blessing"] = {
1292803,
1302381,
},
["[DNT] Sky is Falling - 2"] = {
1292808,
},
["Burrowing Iceburst"] = {
1292826,
},
["[DNT] Sky is Falling - 1"] = {
1292819,
},
["[DNT] Sky is Falling - Aura"] = {
1292821,
},
["Anti-Venom Shell"] = {
1292822,
},
["Suspended"] = {
1292824,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff"] = {
1292825,
},
["[DNT] Obliteration Spheres - Damage Aura"] = {
1292827,
},
["[DNT] Rift Vortex - Effect Aura"] = {
1292830,
},
["[DNT] Obliteration Spheres - 2"] = {
1292837,
},
["[DNT] Obliteration Spheres - 1"] = {
1292839,
},
["[DNT] Obliteration Spheres - Aura"] = {
1292840,
},
["Weighted Bolas"] = {
1292841,
1293095,
1293417,
1293419,
},
["Frosty Toxin"] = {
1292844,
},
["Placing Focusing Anchor"] = {
1292845,
},
["Serrated Snaptrap"] = {
1292848,
1292901,
1292903,
1293374,
1293406,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Enable ExtraAbilities"] = {
1292849,
},
["[DNT] Command Snakeoids"] = {
1292850,
},
["[DNT] Anchor Credit"] = {
1292854,
1292855,
1292856,
1293034,
},
["[DNT] Rift Vortex - 1"] = {
1292859,
},
["Connecting Focusing Anchor"] = {
1292860,
},
["[DNT] Rift Vortex - 2"] = {
1292861,
},
["[DNT] Rift Vortex - Aura"] = {
1292862,
},
["Spiritfall"] = {
1292863,
1305692,
},
["Ecto-slowed"] = {
1292867,
},
["Volatile Spirit"] = {
1292869,
},
["Anchored Connection"] = {
1292872,
1292877,
1292878,
1293037,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Camera Scene - Waiting to Launch"] = {
1292873,
},
["Sogged Down"] = {
1292875,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Countdown - Nearby"] = {
1292876,
},
["12.0.7 Showdowns - Naigtal - Skiff - On Bombing Run"] = {
1292882,
},
["[DNT] Range Increase"] = {
1292884,
},
["12.0.7 Showdowns - Naigtal - Skiff - Show Health DISABLED"] = {
1292886,
},
["Anchored Doorway"] = {
1292888,
},
["Blistering Bore"] = {
1292889,
1292890,
1293004,
},
["Control Venom"] = {
1292892,
},
["Soul Traps"] = {
1292905,
1293042,
1293104,
},
["Negotiable Contract"] = {
1292996,
},
["[DNT] Jump Back 4 yd"] = {
1293009,
},
["[DNT] Summon Decoy"] = {
1293016,
},
["Void Reveal"] = {
1293017,
},
["Ula'tek's Sssacrificial Rain"] = {
1293018,
},
["Devourer Under Control"] = {
1293019,
},
["Corpse Trap - Visual"] = {
1293026,
},
["Hexaported"] = {
1293029,
},
["[DNT] Decoy You"] = {
1293032,
},
["Deluge of Torment"] = {
1293043,
1293191,
},
["[DNT] Corpse Trap - 1"] = {
1293047,
1293081,
},
["Serpentstorm"] = {
1296895,
1296897,
1296899,
},
["Spirit of Rebellion"] = {
1293052,
1293055,
},
["Quickening Bomb"] = {
1293054,
1293056,
1293060,
1293116,
},
["Redeemed Soul"] = {
1293058,
},
["[DNT] Port to Transit Platform"] = {
1293061,
1293062,
1293089,
1293090,
},
["[DNT Dripping Water"] = {
1293064,
},
["[DNT] Waiting for Pick-Up"] = {
1293065,
},
["Void Scrying"] = {
1293066,
},
["[DNT] Channeling Wax Cauldron"] = {
1293086,
},
["Remnant Capsule"] = {
1293097,
},
["Enable Soul Traps"] = {
1293114,
},
["Carrying the Blade of Zan'jali's Reflection"] = {
1293120,
},
["Saltation"] = {
1293122,
},
["Gore Rattle"] = {
1298559,
1304527,
},
["[DNT] Clear Voidspire"] = {
1293124,
1294168,
1295592,
},
["Serpent's Stormcall"] = {
1293131,
},
["Sanguine Vial"] = {
1293135,
1293138,
},
["12.0.7 Week 4 Timer Widget (DNT)"] = {
1293152,
},
["[DNT] Push Out Visual"] = {
1293192,
},
["Carrying the Axe of Shadra'kor"] = {
1293193,
},
["Carrying the Staff of the Eagle's Vigil"] = {
1293195,
},
["Tethers of Awakening"] = {
1293197,
},
["Carrying the Brazier of Untended Flame"] = {
1293200,
},
["Carrying the Bones of Wayfinding"] = {
1293201,
},
["Carrying the Crown of Seven Claims"] = {
1293202,
},
["Far Fall"] = {
1293203,
1293205,
},
["Grasping Depths"] = {
1293212,
1300470,
1300508,
},
["Soulgrip"] = {
1293213,
1295091,
},
["Unravel the Magical Ward"] = {
1293215,
1293364,
1293367,
},
["Ula'tek Orbs"] = {
1293216,
},
["Abduction Vortex"] = {
1293217,
1293226,
1293328,
},
["Combining Ingredients"] = {
1293231,
},
["[DNT] Kill Credit - Destroy Ethereal Tools"] = {
1293234,
},
["[DNT] Destroy Harvester Machine"] = {
1293237,
},
["Wave of Anguish"] = {
1293245,
1293250,
1293252,
1293253,
1293255,
1293269,
1293270,
1293271,
1293273,
1293275,
1293276,
1293281,
1293291,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Ping"] = {
1293246,
},
["[DNT] Ula'tek Wind Serpents"] = {
1293272,
},
["[DNT] Candle Yank Warning"] = {
1293279,
},
["[DNT] Bonus Event Eligible Aura"] = {
1293290,
},
["Tattered Amani War Banner"] = {
1295770,
},
["Snow Fast"] = {
1293335,
},
["Vile Experiment"] = {
1293338,
1293339,
},
["Restless Reprisal"] = {
1293343,
},
["Voidpiercer"] = {
1293895,
1293915,
1293917,
},
["[DNT] Drop Any Relic"] = {
1293350,
},
["[DNT] Kill Credit: Hatch Egg"] = {
1293360,
},
["Instakill Self - Poison"] = {
1293365,
},
["Venom's Vigor"] = {
1293366,
},
["[DNT] Wave of Anguish - Aura"] = {
1293372,
},
["[DNT] Scale"] = {
1293376,
},
["[DNT] Voided Venom"] = {
1293377,
1293900,
},
["In the House"] = {
1293382,
},
["[DNT] Visibility Booster"] = {
1293384,
},
["Override Display (DNT)"] = {
1293413,
},
["(DNT) Override"] = {
1293416,
},
["Helm the Ship!"] = {
1293430,
},
["Summon Tokka"] = {
1293431,
},
["[DNT] Port to Cave"] = {
1293435,
1293436,
},
["[DNT] Port to Transit Hub"] = {
1293438,
1293439,
},
["Executioner's Reave"] = {
1293457,
},
["Open Vault"] = {
1293463,
},
["Kick Off"] = {
1293466,
1293469,
},
["Accompanied by Thaze'ala"] = {
1293470,
1300158,
},
["Summon Thaze'ala"] = {
1293471,
},
["12.1 Ula'tek - Warrior - Guardian - Thaze'ala - OnSpawn [DNT]"] = {
1293474,
},
["[DNT] Despawn Spell"] = {
1293488,
},
["[DNT] Energy to 100 (60s)"] = {
1293490,
},
["Hal'hadar Essence Infusion"] = {
1293498,
},
["Ka'bubb"] = {
1293503,
1293504,
},
["Arcane Beam Generic - [DNT]"] = {
1293531,
},
["Procession"] = {
1293533,
},
["Flamespeaker's Ward"] = {
1293534,
},
["Headball Kick"] = {
1293541,
1295252,
1295257,
1297411,
1297412,
1297415,
1297424,
},
["[DNT] Well Visual"] = {
1293547,
},
["Overflowing Darkness"] = {
1293564,
},
["[DNT] Standing In Fishing Spot"] = {
1293572,
},
["Mark for Death Enabler"] = {
1293579,
},
["[DNT] AreaTrigger Hit"] = {
1293580,
},
["[DNT] Grub Hit"] = {
1293581,
},
["[DNT] Worm Hit"] = {
1293585,
},
["Take Inktail's Reinforced Canoe"] = {
1293587,
1293590,
},
["[DNT] Abyss Angler - Reward - Scaling"] = {
1293593,
},
["[DNT] Ride Aura"] = {
1293596,
},
["Wrecking Throw Highlight"] = {
1293603,
},
["Shattering Throw Highlight"] = {
1293610,
},
["Unbridled Energy"] = {
1293616,
},
["Expel Darkness"] = {
1293614,
},
["[DNT] Fel Grub Spawn Aura"] = {
1293622,
},
["[DNT] Kill Credit: Find Hatchling"] = {
1293679,
},
["Grabbing Wick"] = {
1293680,
},
["[DNT] Freed Candle Channel"] = {
1293683,
},
["[DNT] Floating Candle Visuals"] = {
1293684,
},
["False Fronts"] = {
1293691,
1293707,
},
["12.1 Delves - TwilightsBlade01 - V04 - Bottomless Pit: Change State"] = {
1293702,
},
["[DNT] Void Stone"] = {
1293703,
},
["Revolving Immunity"] = {
1293713,
1293715,
1293716,
1293717,
1293721,
1293723,
1293725,
},
["Lifeline"] = {
1293731,
1293759,
},
["[DNT] Lifeline Connection"] = {
1293732,
},
["Hear Another Tale"] = {
1293744,
1293766,
1321550,
1321551,
1321552,
1321553,
1321554,
1327160,
1327176,
1327189,
1327192,
1327195,
1327197,
},
["Vile Flood"] = {
1293749,
1302964,
1302966,
},
["12.0.7 Showdowns - Naigtal - Skiff - Assault Skiff - Bindsight"] = {
1293753,
},
["[DNT] Lifeline Rez"] = {
1293756,
},
["12.1 Delves - All - Ula'tek Poison Pool: Spawn Spell, Large, Tall"] = {
1293757,
},
["Dezi Throw Scrolls 01 - Periodic Trigger [DNT]"] = {
1293770,
},
["Dezi Throw Scrolls 02 - Missile [DNT]"] = {
1293773,
},
["[DNT] Wake of the Darkwell Completion RP"] = {
1293778,
},
["[DNT] Candle Workshop Start Notification"] = {
1293780,
},
["12.0.7 Showdowns - Naigtal - WQ - Simple - 002 - Ethereal Gun Destroyed"] = {
1293791,
},
["Repair Skiff"] = {
1293797,
},
["Serpent's Strike"] = {
1293825,
1294982,
},
["[DNT] Remove Lifeline Connection"] = {
1293832,
},
["[DNT] Death World"] = {
1293837,
},
["Life Shielded"] = {
1293840,
},
["[DNT] Life Shielded Area Trigger"] = {
1293841,
},
["Unwanted Hitchhiker"] = {
1293854,
},
["Rickety Canoe"] = {
1293869,
1294083,
},
["Grub Toss"] = {
1293873,
},
["Empowerment Pool"] = {
1293879,
},
["[DNT] Empowerment Area Trigger"] = {
1293884,
},
["[DNT] Exited Vehicle"] = {
1293890,
},
["[DNT] Aggro Pulse"] = {
1293892,
},
["12.1 Delves - Fungarians03 - V04 - T3: Target Aura"] = {
1293893,
},
["Spellbreaker's Ward-Lance"] = {
1293894,
},
["Difficulty"] = {
1293896,
},
["Player Choice Push"] = {
1293897,
},
["World Tier - Heroic"] = {
1293898,
1295714,
},
["World Tier - Mythic"] = {
1293899,
1295715,
},
["12.1 Delves - Fungarians03 - V04 - Taxi: T3 Patrol A"] = {
1293903,
},
["Venomborn Twin"] = {
1293910,
1294000,
},
["[DNT] Summon Canoe"] = {
1293912,
1294108,
},
["[DNT] Emerge Aura"] = {
1293913,
},
["[DNT] Ping Players"] = {
1293914,
},
["12.1 Delves - Fungarians03 - V04 - T3 Taxi: Anim Replace"] = {
1293916,
},
["Create Dezi's Emetic"] = {
1293933,
1293936,
},
["Purge Venom"] = {
1293939,
1308203,
},
["Puzzle Reward"] = {
1293943,
},
["Balance Points Mini-Game 07 - Kill Credit to Player Only [DNT]"] = {
1293944,
},
["Add Venom on the Left"] = {
1293951,
},
["Add Venom in the Middle"] = {
1293952,
},
["Add Venom on the Right"] = {
1293953,
},
["Decimating Shockwave"] = {
1293960,
},
["Void Convocation"] = {
1293961,
1293963,
1293964,
},
["Withering Cascade"] = {
1293974,
1293975,
1293976,
1293977,
},
["[DNT] Candle Shutdown Ping"] = {
1293984,
},
["[DNT] Waves of Anguish - Delay"] = {
1293993,
},
["[DNT] Waves of Anguish - Periodic"] = {
1293994,
},
["[DNT] Empowerment Tether - Delay"] = {
1293995,
},
["[DNT] Empowerment Tether - Periodic"] = {
1293996,
},
["[DNT] Creeping Rot - Delay"] = {
1293997,
},
["[DNT] Creeping Rot - Periodic"] = {
1293998,
},
["Ravenous Rage"] = {
1294002,
},
["Ritual Deaths"] = {
1294015,
},
["Tauren Male Mask - Kid Visual"] = {
1294016,
},
["[DNT] Ping Players - Aura"] = {
1294024,
},
["[DNT] Entry - Player Choice, Abundant Run x1 Cover"] = {
1294027,
},
["[DNT] Remove Powers and Inventory"] = {
1294038,
},
["NPC Juggle Torch (Juggling) - until canceled"] = {
1294044,
},
["Fungal Processor Explosion"] = {
1294049,
},
["Lamenting Waves"] = {
1294050,
1294394,
1294467,
1294469,
},
["[DNT] Empowerment Tether - Summon"] = {
1294052,
},
["Spirit Step"] = {
1294101,
},
["[DNT] Sky is Falling - Delay"] = {
1294061,
},
["[DNT] Brazier Aura"] = {
1294069,
1294158,
},
["Ghostly Circle Area Trigger Visual [DNT]"] = {
1294079,
},
["[DNT] Waves of Anguish - Random Locator"] = {
1294085,
},
["12.0.7 Showdowns - Naigtal - Skiff - Rider - Up Top"] = {
1294090,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire Top - Bomb"] = {
1294091,
},
["Venom Ward"] = {
1294117,
1294160,
1295264,
},
["[DNT] Sound - Test - RTPC - Player Altitude - Activate Sound Kit"] = {
1294096,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Fire - Bomb"] = {
1294097,
},
["[DNT] Creeping Rot - Random Locator"] = {
1294098,
},
["Guardian: Baraat The Longshot (DNT)"] = {
1294100,
},
["12.0.7 Showdowns - Naigtal - Skiff - Gun - Bomb - Fire Impact"] = {
1294102,
},
["Baraat the Longshot"] = {
1294103,
},
["Emetic Administered - Medic La'una Vomits [DNT]"] = {
1294118,
},
["[DNT] Brazier Aura 5 Count"] = {
1294139,
},
["[DNT] Brazier Aura 10 Count"] = {
1294142,
},
["Sobering Elixir 02 - Kill Credit to Player Only [DNT]"] = {
1294166,
},
["Forgotten Alchemy"] = {
1294172,
},
["Remove Webbing"] = {
1294176,
},
["[DNT] Brazier Aura Trigger"] = {
1294181,
},
["[DNT] Naigtal Fungal Spores VFX"] = {
1294193,
},
["Spark of Tides"] = {
1305974,
},
["Exorcise Corruption"] = {
1294216,
},
["[DNT] Ghostly"] = {
1294224,
1310097,
},
["[DNT] Ghostly Slime Puddle"] = {
1294227,
},
["Sszorak's Blood"] = {
1294235,
},
["Sszorak's Rage"] = {
1294237,
},
["Vashnik's Mixture"] = {
1294244,
1294250,
},
["Spiritwing Thrust"] = {
1294245,
1305697,
},
["[DNT] Nascent Objectives Passed"] = {
1294249,
},
["[DNT] Exit Stairs Attained"] = {
1294257,
},
["Death Order"] = {
1294261,
},
["[DNT] Nascent Event Cleanup"] = {
1294262,
},
["[DNT] Crypt Exit"] = {
1294267,
},
["[DNT] Brazier Aura 50 Count"] = {
1294278,
},
["Dark Reach"] = {
1294279,
},
["Soulguide Charm"] = {
1294286,
},
["Sanguine Bile"] = {
1294296,
1294298,
1294306,
1295951,
},
["Placing Relic"] = {
1294309,
},
["[DNT] Collect Full_Layout_BloodElf_Prefab_S02 Room"] = {
1294317,
},
["[DNT]Arcane Rift Visual"] = {
1294325,
},
["Pulse Seeker's Oculus"] = {
1296971,
},
["Ophidian Bone Whistle"] = {
1296890,
},
["Spirit-Rending Poison"] = {
1297099,
},
["[DNT]Void Infusion"] = {
1294337,
},
["Blackened Bile"] = {
1294346,
1294355,
1294359,
1294553,
1295949,
},
["Toggle Scores"] = {
1294424,
},
["Destroy Center Platform"] = {
1294433,
1294434,
1300532,
1301513,
1307268,
1307521,
1312399,
1312411,
},
["Attack the Pot!"] = {
1294435,
1294436,
},
["[DNT] Sound - Test - RTPC - Test Dungeon Aura - Activate Aura on Player (No Visual)"] = {
1294437,
},
["[DNT] Sound - Test - RTPC - Player Has Test Dungeon Aura - Activate Sound Kit"] = {
1294438,
},
["12.1 Delves - All - Ula'tek Poison Pool - Spawn Spell: Small, Tall"] = {
1294439,
},
["Spore Storm"] = {
1294464,
},
["[DNT] Vehicle Exit Spell"] = {
1294473,
},
["Fledgling Corpseburster 01 - Summon [DNT]"] = {
1294474,
},
["Epidemic Order"] = {
1294478,
1294480,
},
["Contained Corruption Tracker"] = {
1294479,
},
["[DNT] Vehicle Spawn Spell"] = {
1294484,
1294485,
},
["[DNT] Showdowns - Val - Start Conversation with Umbrawarden"] = {
1294486,
1299159,
1299160,
},
["[DNT] Lost Teleport"] = {
1294492,
1294505,
1294506,
1294507,
1294512,
1294526,
1294528,
1294554,
1299630,
},
["[DNT] Knockdown Blocker"] = {
1294495,
},
["Medicinal Herbs"] = {
1294511,
},
["DNT 12.0.5 Event - Prop Hunt - Seeking - Ability - 2 - Dispel Magic - NEW TEST Impact"] = {
1294627,
},
["[DNT] Kill Automaton"] = {
1294522,
},
["[PH] Spirit Vission"] = {
1294532,
},
["Blazing Boost"] = {
1294539,
1294540,
1294542,
1294547,
},
["Revive Spirit"] = {
1294556,
1294558,
1294559,
1294560,
},
["Piercing Hiss"] = {
1294557,
},
["Creating the Curative Scroll"] = {
1294564,
},
["Duostrike"] = {
1294571,
1294572,
1302194,
},
["[DNT] Wick Pickup Highlight"] = {
1294576,
},
["[DNT] Carrying pot pile visual"] = {
1294577,
},
["[DNT] Dragging wick pile"] = {
1294578,
},
["[DNT] wick pile summon"] = {
1294579,
},
["[DNT] wick pile charge"] = {
1294580,
1312425,
},
["[DNT] wick pile rope channel"] = {
1294581,
},
["[DNT] Endeavor - summon wax slime"] = {
1294583,
},
["[DNT] Repel waxball"] = {
1294584,
},
["[DNT] Endeavor - summon wax ball"] = {
1294589,
},
["[DNT] waxphere anim"] = {
1294590,
},
["[DNT] Wax sphere scale stacks"] = {
1294593,
},
["[DNT] Wax sphere moving periodic"] = {
1294594,
},
["[DNT] wax sphere remove stacks"] = {
1294595,
},
["[DNT] Wax ball expire"] = {
1294596,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Vertical"] = {
1294597,
},
["[DNT] Ping Wax Sculptor: Arator [cost: 5]"] = {
1294600,
},
["[DNT] Ping Wax Sculptor: Weird Chicken [cost: 1]"] = {
1294603,
},
["[DNT] Ping Wax Sculptor: Cappy [cost: 3]"] = {
1294606,
},
["[DNT] Ping Wax Sculptor Special: Surprise [cost: 3]"] = {
1294608,
},
["Ula'guts"] = {
1294614,
},
["Unspeakable Monstrosity"] = {
1294616,
},
["Overwhelming Ruin"] = {
1294618,
},
["[DNT] Grant Corruption Reward"] = {
1294619,
1301830,
1301831,
1301832,
},
["12.1 Delves - Mixed01 - V04 - Skitterfly: Spell Visual"] = {
1294632,
},
["Poison Wave"] = {
1294637,
},
["Advancing Annihilation"] = {
1294641,
},
["[DNT]Arcane Rift"] = {
1294647,
},
["Chuck Ice"] = {
1294649,
1294651,
1294653,
},
["Venomous Wave"] = {
1294654,
},
["[DNT] Capture Point Stacks"] = {
1294657,
1300081,
},
["[DNT] 12.1 Sound - RTPC - Activate Aura on Player (No Visual)"] = {
1294658,
},
["[DNT] Remove Capture Point Stacks"] = {
1294659,
1300080,
},
["[DNT] Capture Point Stacks - Cover"] = {
1294662,
1300071,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Summon"] = {
1294664,
},
["12.1 Delves - Mixed01 - V04 - T3 Regurgitate: Targeting"] = {
1294667,
},
["[PH] Horse with Hat"] = {
1294677,
},
["Hal'hadar Trapped"] = {
1294733,
},
["Creature Trapped"] = {
1294734,
},
["Player Trapped"] = {
1294735,
},
["Deployable"] = {
1294741,
},
["The King's Unyielding Wind"] = {
1294745,
},
["[DNT] Ping Wax Sculptor: Junk Pile [cost: 1]"] = {
1294748,
},
["[DNT] Capture Point Aura"] = {
1294749,
1300053,
},
["Credit Aura (DNT)"] = {
1294753,
},
["[DNT] Capture Point Done"] = {
1294755,
1300084,
},
["Venom Imbued"] = {
1294756,
},
["Venomous Frenzy"] = {
1294762,
1294764,
},
["Generic: Interact"] = {
1294772,
},
["Rumbling Swarm"] = {
1294775,
},
["[DNT]Warlock Visual"] = {
1294781,
},
["12.1 Delves - Mixed01 - V04 - Book: Interact, Horizontal"] = {
1294783,
},
["Crystalline Petrification"] = {
1294784,
1294807,
},
["[DNT] Spawn Visual"] = {
1294787,
},
["[DNT] Kill Credit - North"] = {
1294790,
},
["[DNT] Kill Credit - East"] = {
1294791,
},
["[DNT] Kill Credit - South"] = {
1294792,
},
["[DNT] Kill Credit - West"] = {
1294793,
},
["Venom Gas"] = {
1294797,
},
["12.0.7 Showdowns - Naigtal - Skiff - Enter Phase DISABLED"] = {
1294814,
},
["Skiff Rider Aura - Gun / Repair"] = {
1294817,
},
["Purging Venom"] = {
1294829,
1296183,
1296329,
1296336,
},
["Rattle"] = {
1294849,
1294859,
1294876,
1294920,
},
["Frigid Claw"] = {
1294851,
1294852,
},
["Demeaning Taunt"] = {
1294855,
1295117,
},
["Galactic Shockwave"] = {
1294858,
},
["Egg Kill Credit [DNT]"] = {
1294863,
},
["Cosmetic - Small Squish [DNT]"] = {
1294865,
},
["War Turtle"] = {
1294871,
1295008,
1295011,
1299027,
1299036,
1299051,
1299058,
1299060,
1299105,
1299106,
},
["Creating the Curative Scroll, Take Two"] = {
1294885,
},
["Twilight Awakening"] = {
1294886,
},
["Skiff Rider Aura - Bomb"] = {
1294891,
},
["Ruma's Infestation Eradicator"] = {
1295253,
},
["Shellfire Throwers"] = {
1294908,
},
["Peerless Prowess"] = {
1294905,
},
["Hearty Forage"] = {
1294926,
1297381,
},
["Slithering Flame"] = {
1295395,
},
["Peerless Riposte"] = {
1294935,
},
["[DNT] First Recording"] = {
1294947,
},
["[DNT] Second Recording"] = {
1294948,
},
["[DNT] Third Recording"] = {
1294949,
},
["Azta'rec Spawn [DNT]"] = {
1294959,
},
["12.1 Delves - TwilightsBlade01 - V04 - T3 Taxi: Anim Replace"] = {
1294960,
},
["Turtle Annihilation"] = {
1294962,
1294974,
},
["Kill Credit x30 (DNT)"] = {
1294970,
},
["Bath Time"] = {
1294985,
},
["Reclaimed Weaponry"] = {
1294991,
},
["[DNT]RP Fel Channel"] = {
1294998,
},
["[DNT]  The Coiled Isle to Sanctum"] = {
1294999,
},
["[DNT] Sanctum to The Coiled Isle"] = {
1295001,
},
["[DNT]RP Fel Channel Fel Guard"] = {
1295007,
},
["Stygian Eruption"] = {
1295025,
1295261,
1295563,
},
["Azta'rec"] = {
1295038,
1295148,
},
["Cancel Conversations & Update Phase Shift [DNT]"] = {
1295044,
1308570,
1299300,
},
["Anchored Ritual"] = {
1295056,
},
["Agitated Crystal"] = {
1295061,
},
["[DNT] Summon Battery"] = {
1295075,
},
["Exploding Infection"] = {
1295082,
1295166,
1299949,
},
["Siphoning Infection"] = {
1295083,
1295214,
1295231,
1295244,
1295380,
1295382,
1295584,
1299941,
},
["[DNT] Void Channeling / Precast"] = {
1295088,
},
["[DNT] Bunny Aura"] = {
1295089,
},
["[DNT] Void Ground Indicator"] = {
1295098,
},
["[DNT] Halduron Shoots Bow - Missile"] = {
1295108,
},
["South Antechamber"] = {
1295118,
},
["Count"] = {
1295127,
},
["Lustrous Gleam"] = {
1295147,
},
["Forgotten Exploratory"] = {
1295151,
},
["[DNT] Break Targeting + Uninteractible"] = {
1295154,
},
["Claw Cleave"] = {
1295158,
},
["[DNT] Library Hallway"] = {
1295160,
},
["Prey Ghostly Cosmetic"] = {
1295172,
},
["[DNT] Boss Clickie"] = {
1295189,
1320757,
1320763,
1322056,
1325863,
},
["<DNT> Rock"] = {
1295199,
},
["Cloth Armor"] = {
1295205,
},
["Ping Injured Soldiers [DNT]"] = {
1295206,
},
["[DNT] Moth Hunt Tracking Quest Display Counter"] = {
1295212,
},
["Create Alluring Nostrum (DNT)"] = {
1295215,
1295217,
},
["Create Liquid Luster (DNT)"] = {
1295216,
1295218,
},
["Leather Armor"] = {
1295220,
},
["Mail Armor"] = {
1295221,
},
["Plate Armor"] = {
1295222,
},
["[DNT] Teleport to Siege"] = {
1295241,
},
["Frost-Injected Vapor"] = {
1295248,
},
["[DNT] Teleport to Baine Scenario"] = {
1295249,
},
["Stirred Warrior (DNT)"] = {
1295251,
},
["At Advert (DNT)"] = {
1295254,
},
["Void Hungerer's Vapor"] = {
1295256,
1295575,
},
["Fungal Spore Vapor"] = {
1295262,
},
["Vessel of Awakening"] = {
1295263,
1297631,
1297632,
1313131,
},
["Venom Neutralization"] = {
1295265,
},
["Tether Sever Vapor"] = {
1295266,
1295536,
},
["Escape Rope [DNT]"] = {
1295291,
1310526,
},
["Escape Rope"] = {
1295292,
1295294,
1310528,
1310529,
},
["Mana Barrier Projector"] = {
1295295,
},
["Shockwave Amplifier"] = {
1295296,
},
["Spiritwing Feather"] = {
1295297,
},
["Headball"] = {
1295299,
1295300,
1295302,
1305887,
1305888,
},
["[DNT] Pause Energy"] = {
1295306,
},
["[DNT] slime prisoner EAB"] = {
1295309,
},
["Resist!"] = {
1295310,
},
["Foul Ball"] = {
1295317,
1295320,
},
["[DNT]Pull-In Orb Immunity Aura"] = {
1295319,
},
["[DNT] Spore Vehicle - Summon"] = {
1295334,
},
["[DNT] Spore Vehicle Creature Aura"] = {
1295339,
1295378,
1295379,
},
["[DNT] Shrink Aura"] = {
1295340,
},
["[DNT] Spore Knockback"] = {
1295352,
1295355,
},
["Spore Squeeze"] = {
1295372,
},
["Distortion"] = {
1295381,
1295383,
},
["[DNT] Spore Eject"] = {
1295391,
},
["[DNT] Exit Spore"] = {
1295394,
},
["Territorial Frenzy"] = {
1295399,
},
["Ultimate Pinch!"] = {
1295402,
},
["Abnormal Instinct"] = {
1295403,
},
["Spotted Killifish"] = {
1295404,
1295412,
},
["Toxic Tlhapi"] = {
1295405,
1295413,
},
["Ula'tek Snakehead"] = {
1295406,
1295414,
},
["Sulfurous Sludgefish"] = {
1295407,
},
["Coiled Stargorger"] = {
1295408,
1295416,
},
["Dirty Darter"] = {
1295409,
1295417,
},
["Polluted Puffer"] = {
1295410,
1295418,
},
["Blightswarmer"] = {
1295411,
1295419,
},
["Sulferous Sludgefish"] = {
1295415,
},
["The Coiled Isle"] = {
1295420,
},
["Venom Fishing"] = {
1295421,
1306775,
},
["Temple Fishing"] = {
1295422,
1306779,
},
["Gold Starfish"] = {
1295424,
},
["[DNT] Summon Wick"] = {
1295438,
},
["Spend Fish"] = {
1295442,
},
["Klaxid Venom"] = {
1295446,
},
["Malevolent Presence"] = {
1295449,
},
["Midsummer Transport"] = {
1295458,
1296289,
},
["Galactic Upheaval"] = {
1295468,
},
["[DNT] Where Do I Go"] = {
1295461,
},
["Teleport to The Barrens"] = {
1295466,
1297706,
},
["Void Accelerant"] = {
1295476,
},
["[DNT] Fungus Spawn Aura - Anim"] = {
1295478,
},
["[DNT] Fungus Bloom Aura"] = {
1295479,
},
["[DNT] Wick Shutdown Ping"] = {
1295480,
},
["[DNT] Fungus Spawn Aura - Fungus"] = {
1295485,
},
["[DNT]Dark Prayer Fixate Cancel"] = {
1295486,
},
["Void Cage"] = {
1295496,
1303942,
},
["[DNT] Void Corruption Aura"] = {
1295547,
},
["Withered Root Dig"] = {
1295573,
},
["Focus of Ula'tek"] = {
1295582,
},
["Anguished Echo"] = {
1295585,
1301407,
1301500,
},
["[DNT] No Take Candle! [OLD VERSION]"] = {
1295587,
},
["Jet Propulsion"] = {
1295593,
1295594,
},
["Void Carver"] = {
1295599,
},
["Nebula Bombardment"] = {
1295602,
1295642,
1295646,
1295648,
1295652,
},
["Clasp"] = {
1295604,
1295605,
},
["Slither Strike"] = {
1295619,
},
["Labyrinth Exploration Active"] = {
1295616,
},
["Dusk Fall"] = {
1295618,
},
["Labyrinth Chambers Completed"] = {
1295620,
},
["Warmth 2"] = {
1295625,
},
["Warp Step"] = {
1295631,
1295634,
1295637,
},
["Bolstering Gale"] = {
1295649,
},
["Anti-Fungal Mask"] = {
1295660,
1295686,
},
["Soothing Enchantment"] = {
1295662,
},
["Sic 'Em!"] = {
1295669,
},
["Grappling Arrow"] = {
1295677,
},
["[DNT] Pot Retaliate"] = {
1295680,
},
["Azta'rec Portal"] = {
1295693,
},
["Noxious Pool"] = {
1295702,
},
["Acquire Intel"] = {
1295709,
1301248,
},
["Hacking the Console"] = {
1295712,
},
["5 Minute Drain"] = {
1295726,
},
["Not a Coward"] = {
1295729,
},
["[DNT] Screen Effect - Legion"] = {
1295746,
},
["[DNT] Screen Effect - Scourge"] = {
1295747,
},
["Entropic Strike"] = {
1295748,
},
["Traverse Expanse"] = {
1295750,
1295751,
},
["[DNT] Screen Effect - Void"] = {
1295755,
},
["[DNT] Screen Effect - War"] = {
1295757,
},
["[DNT] Screen Effect - Old Gods"] = {
1295759,
},
["[DNT] Screen Effect - Stormy"] = {
1295765,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relics: Spawn"] = {
1295769,
},
["[DNT] Screen Effect - Titans"] = {
1295774,
},
["12.1 Delves - TwilightsBlade02 - V04 - Relic B: Spawn"] = {
1295786,
},
["Venom Lance"] = {
1295790,
1295799,
1295800,
},
["Plague Wave"] = {
1306875,
1312427,
},
["Ouroboric Gift"] = {
1295803,
},
["Spouting Flames"] = {
1295806,
},
["Technology Translocated"] = {
1295810,
},
["[DNT] Earthen Hammer Work"] = {
1295813,
},
["Storms Faction"] = {
1295827,
},
["Elastic Springvine"] = {
1295830,
},
["[DNT] Vine Knockback"] = {
1295847,
1295849,
},
["[DNT] Vine Knockdown"] = {
1295850,
},
["Sleeping Gas"] = {
1295851,
1295877,
},
["Release Springvine"] = {
1295853,
},
["Shredding Shards"] = {
1295854,
},
["Spore Slumber"] = {
1295855,
},
["Grabbing Springvine"] = {
1295871,
},
["Frostfire Volley"] = {
1295886,
1295891,
1295895,
1295935,
1295945,
1295948,
},
["Ping Hungry Soldiers [DNT]"] = {
1295890,
},
["[DNT]Despawn time"] = {
1295894,
},
["Magister's Spell Missive"] = {
1295896,
1303933,
1309638,
},
["Versatile Ritual"] = {
1295898,
},
["Critical Ritual"] = {
1295899,
},
["Hasty Ritual"] = {
1295900,
},
["Masterful Ritual"] = {
1295901,
},
["Projected Star Map"] = {
1295915,
1300236,
1303893,
},
["Tokka's Multi-Ward"] = {
1305857,
},
["Prismatic Bolt"] = {
1295944,
1295946,
},
["Lindormi's Glow"] = {
1295927,
1295986,
},
["[DNT] Lindormi's Glow - Disable"] = {
1295932,
1295959,
},
["12.1 Delves - DevouringHost01 - V04 - T1: Missile"] = {
1295943,
},
["Elemental Explosion"] = {
1309818,
},
["Toxin Cloud"] = {
1295955,
1309108,
},
["12.1 Delves - DevouringHost01 - V04 - Slime: Spawn"] = {
1295956,
},
["[DNT] Lindormi's Glow - Enable"] = {
1295957,
},
["Swift Spectral Eagle"] = {
1295958,
},
["[DNT] Pick Up Goober"] = {
1295982,
},
["Arcane Dissolution"] = {
1295988,
},
["Die For Me"] = {
1298270,
},
["Teleport to Voidstorm"] = {
1295992,
1295993,
1297765,
1297766,
},
["Toxic Command"] = {
1295996,
},
["12.0 - Housing - Jukebox - Play Song from Criteria"] = {
1295999,
1296038,
},
["Command Beast"] = {
1296000,
},
["Spore Missile"] = {
1296007,
},
["Capy-barrier"] = {
1296032,
},
["Curse of the Aqir"] = {
1296548,
1296549,
1296669,
1296903,
1296910,
1297366,
1312692,
},
["Turn off Jukebox"] = {
1296044,
1296074,
},
["Temporary Barrier"] = {
1296064,
},
["Arming Remote Detonator"] = {
1296075,
},
["Telemetric Translocation"] = {
1296082,
},
["Salvo Protocol"] = {
1296085,
1296086,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Periodic"] = {
1296098,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: NE Stair, Summon"] = {
1296102,
},
["[DNT] Jump Back 4 yd From StringID"] = {
1296106,
},
["[DNT] Jump Back 4 yd To StringID"] = {
1296108,
},
["Planting Remote Detonator"] = {
1296127,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Summon"] = {
1296131,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Intro Room Stair, Periodic"] = {
1296132,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Summon"] = {
1296136,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: SE Stair, Periodic"] = {
1296137,
},
["Ping Underequipped Soldiers [DNT]"] = {
1296139,
},
["Force Equip Amani Spear"] = {
1296142,
},
["Battle-Ready Amani Name Override [DNT]"] = {
1296144,
},
["Trigger the Detonators"] = {
1296194,
1297375,
},
["Reversal"] = {
1296195,
},
["Soldier's Pride"] = {
1296209,
},
["Necrotic Rush"] = {
1296213,
1296229,
1296230,
1296387,
1296436,
},
["Ssscavenging"] = {
1296216,
1298220,
1309522,
},
["[DNT]Physical Cone RP Impact"] = {
1296218,
},
["[DNT]Nature Cone RP Impact"] = {
1296224,
},
["Relentless Escalation"] = {
1296227,
1296228,
},
["[DNT] Throw Umbral Attuning Shard"] = {
1296232,
},
["Data Transfer"] = {
1296233,
},
["[DNT] Kill Credit Unused"] = {
1296234,
},
["Explosive Surprise"] = {
1296235,
1296245,
1296249,
1297625,
},
["Keybinds"] = {
1296236,
},
["Evade and Timing"] = {
1296237,
},
["Identifying Consumables"] = {
1296239,
},
["Health, Barrier, and Healing"] = {
1296240,
},
["Energy and Focus"] = {
1296241,
},
["Enemy Reinforcements"] = {
1296242,
},
["Defenses and Avoiding Damage"] = {
1296246,
},
["Smashing Shovel"] = {
1296251,
1296252,
},
["Summon Eggs"] = {
1296281,
},
["[DNT] Tortollan Collectible Visual"] = {
1296287,
},
["Teleport to The Eastern Kingdoms"] = {
1296288,
1297353,
},
["(DNT) Showdowns"] = {
1296293,
},
["Hal'hadar Firewall Protocol"] = {
1296294,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Right"] = {
1296302,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Long Ramp, Periodic"] = {
1296303,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp: Summon, Left"] = {
1296304,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Left: Periodic"] = {
1296305,
},
["Scything Blade"] = {
1296318,
1296366,
1296388,
},
["Desquamating Venom"] = {
1296335,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Right"] = {
1296357,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Periodic"] = {
1296358,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: North Bridge, Summon, Left"] = {
1296360,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Summon"] = {
1296367,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Top, Periodic"] = {
1296368,
},
["Prepare to Evacuate"] = {
1296369,
1296384,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Summon"] = {
1296370,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Middle, Periodic"] = {
1296371,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Summon"] = {
1296382,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman: Giant Carpet, Bottom, Periodic"] = {
1296383,
},
["Erupting Husk"] = {
1296391,
},
["Thrusting Spear"] = {
1296395,
1296411,
1296414,
1296417,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - level 1"] = {
1296399,
},
["[DNT]Cancel Cast Down Targeting Aura"] = {
1296406,
},
["Void Protection"] = {
1296408,
},
["Desquamating Slime"] = {
1296415,
1299149,
},
["UNUSED 12.0.7 Showdowns - Naigtal - Event - Floating Shrooms - unlock - Grapple - level 1 (and 2)"] = {
1296421,
},
["Kith'ix's Destruction"] = {
1296435,
1296437,
},
["[DNT] Observation"] = {
1296442,
},
["Practically Pork"] = {
1296449,
},
["Plant Protein"] = {
1296450,
},
["Mystery Mushroom"] = {
1296454,
1296457,
1296517,
},
["Restless Fixation"] = {
1296458,
1296459,
},
["Astalor's Anguish"] = {
1296460,
1296463,
1308082,
},
["[DNT] Kill Credit: Hatch Single Egg"] = {
1296464,
},
["[DNT] Ritual Pole Destroyed"] = {
1296465,
},
["Neutralized Venom Clot"] = {
1296472,
},
["Astalor's Mark"] = {
1296474,
},
["Mysterious Swiftness"] = {
1296480,
},
["Mysterious Precision"] = {
1296485,
},
["Mysterious Torpor"] = {
1296487,
},
["Risen Husk"] = {
1296490,
},
["Soulsteal Empowerment"] = {
1296492,
1296552,
1296587,
},
["Lightveil Shroud"] = {
1296516,
},
["Housing District"] = {
1296528,
1319119,
1319120,
},
["Nexus Portal"] = {
1296530,
},
["Stormy Waters"] = {
1296538,
},
["Egg Clones Despawn"] = {
1296547,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Random Missile"] = {
1296595,
},
["[DNT] Scenario Setup"] = {
1296600,
1297089,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile, Random"] = {
1296623,
},
["Unbroken Rhythm"] = {
1297033,
},
["Hunter Survival 12.1 Class Set 4pc"] = {
1296636,
},
["Death Knight Unholy 12.1 Class Set 2pc"] = {
1297063,
1297087,
},
["[DNT] Add Gold"] = {
1296668,
1296685,
1296703,
1296707,
1296711,
1296712,
1296725,
},
["[DNT] Stage 01 Summoner"] = {
1296678,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Periodic + Spell Visual"] = {
1296681,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Missile"] = {
1296684,
},
["12.1 Delves - Fungarians03 - V04 - Burrow: Summon"] = {
1296686,
},
["[DNT] Stage 01 Summoner - 2a. Summon Melee"] = {
1296690,
},
["[DNT] Stage 01 Summoner - 2b. Summon Ranged"] = {
1296691,
},
["[DNT] Crowd"] = {
1296698,
},
["[DNT] Coin Visual"] = {
1296709,
},
["Faith in Ula'tek"] = {
1296714,
},
["Bloody Traps"] = {
1296727,
},
["Counting Down!"] = {
1296744,
},
["[DNT] Stage 01 Summoner - 3. Override Name & Item Drop"] = {
1296746,
},
["[DNT] Max Player Level"] = {
1296757,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Found, Missile"] = {
1296862,
},
["12.1 Delves - Fungarians03 - V04 - Atlar: Targeting, Player"] = {
1296863,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Area Trigger, Periodic > Targeting > Missile"] = {
1296864,
},
["[DNT] Collectible Get Missile"] = {
1296865,
},
["Shifting Protovenom"] = {
1297011,
},
["Rush of Fangs"] = {
1296884,
},
["Ethereal Shades"] = {
1296891,
},
["[DNT] Tortollan Trinket Found Text"] = {
1296894,
},
["[DNT] Cosmetic Gear"] = {
1296904,
1296907,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Enters Trigger"] = {
1296922,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Player Leaves Trigger"] = {
1296923,
},
["Cumulative Power"] = {
1296930,
},
["Stormsong Weather Controller"] = {
1296939,
},
["Overcast"] = {
1296941,
},
["Mor'zahi's Command"] = {
1296975,
1297022,
1297024,
},
["Dilation"] = {
1296976,
},
["Protovenom"] = {
1296977,
1296978,
1299021,
1299030,
},
["[DNT]Cloud cosmetic"] = {
1296983,
},
["[DNT]Cloud lightning"] = {
1296984,
1296993,
1297007,
},
["[DNT] In-Phase Ch1 Q03"] = {
1296999,
},
["Underequipped!"] = {
1297020,
},
["Purged Venom Eruption"] = {
1297021,
1297215,
},
["Applying Translocator"] = {
1297023,
},
["Injured!"] = {
1297031,
},
["Hungry!"] = {
1297032,
},
["Light - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1297039,
},
["[DNT] End Cutscene - Update Zone Auras and Phase Shift"] = {
1297040,
},
["Lightveil Hand Beacon"] = {
1297041,
},
["Lit Shadow Torch"] = {
1297043,
},
["Lit Shade Torch"] = {
1297044,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Hovering Orb"] = {
1297057,
},
["Blink Nova Dispel"] = {
1297059,
},
["[DNT]Arena Trigger Visual"] = {
1297072,
},
["Improved Warding"] = {
1297073,
},
["Gravity Slam"] = {
1297116,
1297117,
},
["Amani Souls"] = {
1297114,
1297119,
},
["[DNT] Toxic Snare Heartbeat"] = {
1297146,
},
["[DNT] Pack Ambush Heartbeat"] = {
1297148,
},
["[DNT] Corpse Snake Summon"] = {
1297150,
},
["[DNT] Collectible Get RW 001"] = {
1297151,
},
["[DNT] Collectible Get RW 002"] = {
1297152,
},
["[DNT] Collectible Get RW 003"] = {
1297153,
},
["[DNT] Collectible Get RW 004"] = {
1297154,
},
["[DNT] Collectible Get RW 005"] = {
1297155,
},
["[DNT] Collectible Get RW 006"] = {
1297156,
},
["[DNT] Collectible Get RW 007"] = {
1297157,
},
["[DNT] Collectible Get RW 008"] = {
1297158,
},
["[DNT] Collectible Get RW 009"] = {
1297159,
},
["[DNT] Collectible Get RW 010"] = {
1297160,
},
["[DNT] Collectible Get RW 011"] = {
1297161,
},
["[DNT] Collectible Get RW 012"] = {
1297162,
},
["[DNT] Collectible Get RW 013"] = {
1297163,
},
["[DNT] Collectible Get RW 014"] = {
1297164,
},
["[DNT] Collectible Get RW 015"] = {
1297165,
},
["[DNT] Collectible Get RW 016"] = {
1297166,
},
["[DNT] Collectible Get RW 017"] = {
1297167,
},
["[DNT] Collectible Get RW 018"] = {
1297168,
},
["[DNT] Collectible Get RW 019"] = {
1297169,
},
["[DNT] Collectible Get RW 020"] = {
1297170,
},
["[DNT] Collectible Get RW 021"] = {
1297171,
},
["[DNT] Collectible Get RW 022"] = {
1297172,
},
["[DNT] Collectible Get RW 023"] = {
1297173,
},
["[DNT] Collectible Get RW 024"] = {
1297174,
},
["[DNT] Collectible Get RW 025"] = {
1297175,
},
["[DNT] Collectible Get RW 026"] = {
1297176,
},
["[DNT] Collectible Get RW 027"] = {
1297177,
},
["[DNT] Collectible Get RW 028"] = {
1297178,
},
["[DNT] Collectible Get RW 029"] = {
1297179,
},
["[DNT] Collectible Get RW 030"] = {
1297180,
},
["[DNT] Collectible Get RW 031"] = {
1297181,
},
["[DNT] Collectible Get RW 032"] = {
1297182,
},
["[DNT] Collectible Get RW 033"] = {
1297183,
},
["[DNT] Collectible Get RW 034"] = {
1297184,
},
["[DNT] Collectible Get RW 035"] = {
1297185,
},
["[DNT] Collectible Get RW 036"] = {
1297186,
},
["[DNT] Collectible Get RW 037"] = {
1297187,
},
["[DNT] Collectible Get RW 038"] = {
1297188,
},
["[DNT] Collectible Get RW 039"] = {
1297190,
},
["[DNT] Collectible Get RW 040"] = {
1297191,
},
["[DNT] Collectible Get RW 041"] = {
1297192,
},
["[DNT] Collectible Get RW 042"] = {
1297193,
},
["[DNT] Collectible Get RW 043"] = {
1297194,
},
["[DNT] Collectible Get RW 044"] = {
1297195,
},
["[DNT] Collectible Get RW 045"] = {
1297196,
},
["[DNT] Collectible Get RW 046"] = {
1297197,
},
["[DNT] Collectible Get RW 047"] = {
1297198,
},
["[DNT] Collectible Get RW 048"] = {
1297199,
},
["[DNT] Collectible Get RW 049"] = {
1297200,
},
["[DNT] Collectible Get RW 050"] = {
1297201,
},
["[DNT] Collectible Get RW 051"] = {
1297202,
},
["[DNT] Collectible Get RW 052"] = {
1297203,
},
["[DNT] Collectible Get RW 053"] = {
1297204,
},
["[DNT] Collectible Get RW 054"] = {
1297205,
},
["[DNT] Collectible Get RW 055"] = {
1297206,
},
["[DNT] Collectible Get RW 056"] = {
1297207,
},
["[DNT] Collectible Get RW 057"] = {
1297208,
},
["[DNT] Collectible Get RW 058"] = {
1297209,
},
["[DNT] Collectible Get RW 059"] = {
1297210,
},
["[DNT] Collectible Get RW 060"] = {
1297211,
},
["Wardrum"] = {
1297225,
},
["Cate Test Aura"] = {
1297229,
},
["[DNT] Collectible Get FP 001"] = {
1297230,
},
["[DNT] Collectible Get FP 002"] = {
1297231,
},
["[DNT] Collectible Get FP 003"] = {
1297232,
},
["[DNT] Collectible Get FP 004"] = {
1297233,
},
["[DNT] Collectible Get FP 005"] = {
1297234,
},
["[DNT] Collectible Get FP 006"] = {
1297235,
},
["[DNT] Collectible Get FP 007"] = {
1297236,
},
["[DNT] Collectible Get FP 008"] = {
1297237,
},
["[DNT] Collectible Get FP 009"] = {
1297238,
},
["[DNT] Collectible Get FP 010"] = {
1297239,
},
["[DNT] Collectible Get FP 011"] = {
1297240,
},
["[DNT] Collectible Get FP 012"] = {
1297241,
},
["[DNT] Collectible Get FP 013"] = {
1297242,
},
["[DNT] Collectible Get FP 014"] = {
1297243,
},
["[DNT] Collectible Get FP 015"] = {
1297244,
},
["[DNT] Collectible Get FP 016"] = {
1297245,
},
["[DNT] Collectible Get FP 017"] = {
1297246,
},
["[DNT] Collectible Get FP 018"] = {
1297247,
},
["[DNT] Collectible Get FP 019"] = {
1297248,
},
["[DNT] Collectible Get FP 020"] = {
1297249,
},
["[DNT] Collectible Get FP 021"] = {
1297250,
},
["[DNT] Collectible Get FP 022"] = {
1297251,
},
["[DNT] Collectible Get FP 023"] = {
1297252,
},
["[DNT] Collectible Get FP 024"] = {
1297253,
},
["[DNT] Collectible Get FP 025"] = {
1297254,
},
["[DNT] Collectible Get FP 026"] = {
1297255,
},
["[DNT] Collectible Get FP 027"] = {
1297256,
},
["[DNT] Collectible Get FP 028"] = {
1297257,
},
["[DNT] Collectible Get FP 029"] = {
1297258,
},
["[DNT] Collectible Get FP 030"] = {
1297259,
},
["[DNT] Collectible Get FP 031"] = {
1297260,
},
["[DNT] Collectible Get FP 032"] = {
1297261,
},
["[DNT] Collectible Get FP 033"] = {
1297262,
},
["[DNT] Collectible Get FP 034"] = {
1297263,
},
["[DNT] Collectible Get FP 035"] = {
1297264,
},
["[DNT] Collectible Get FP 036"] = {
1297265,
},
["[DNT] Collectible Get FP 037"] = {
1297266,
},
["[DNT] Collectible Get FP 038"] = {
1297267,
},
["[DNT] Collectible Get FP 039"] = {
1297269,
},
["[DNT] Collectible Get FP 040"] = {
1297270,
},
["[DNT] Collectible Get FP 041"] = {
1297271,
},
["[DNT] Collectible Get FP 042"] = {
1297272,
},
["[DNT] Collectible Get FP 043"] = {
1297273,
},
["[DNT] Collectible Get FP 044"] = {
1297274,
},
["[DNT] Collectible Get FP 045"] = {
1297275,
},
["[DNT] Collectible Get FP 046"] = {
1297276,
},
["[DNT] Collectible Get FP 047"] = {
1297277,
},
["[DNT] Collectible Get FP 048"] = {
1297278,
},
["[DNT] Collectible Get FP 049"] = {
1297279,
},
["[DNT] Collectible Get FP 050"] = {
1297280,
},
["[DNT] Collectible Get FP 051"] = {
1297281,
},
["[DNT] Collectible Get FP 052"] = {
1297282,
},
["[DNT] Collectible Get FP 053"] = {
1297283,
},
["[DNT] Collectible Get FP 054"] = {
1297284,
},
["[DNT] Collectible Get FP 055"] = {
1297285,
},
["[DNT] Collectible Get FP 056"] = {
1297286,
},
["[DNT] Collectible Get FP 057"] = {
1297287,
},
["[DNT] Collectible Get FP 058"] = {
1297288,
},
["[DNT] Collectible Get FP 059"] = {
1297289,
},
["[DNT] Collectible Get FP 060"] = {
1297290,
},
["[DNT] Corpse Snake Heartbeat"] = {
1297304,
},
["Eternal Bond"] = {
1297317,
1297320,
1297326,
1303519,
1303523,
},
["Prey: Torments"] = {
1297318,
1311952,
},
["Mystic Burst"] = {
1297344,
},
["[DNT] Kill Credit - Outpost"] = {
1297348,
},
["[DNT] Kill Credit - Fungal Processing"] = {
1297349,
},
["[DNT] Kill Credit - Fungal Forest"] = {
1297350,
},
["[DNT] Kill Credit - Transit Hub"] = {
1297351,
},
["Soul Shackles"] = {
1307800,
1307803,
},
["[DNT] 12.0.7 Showdowns - Ch1 Q03 - Final - Kill Credit"] = {
1297383,
},
["Versatile Eye"] = {
1297386,
},
["Critical Eye"] = {
1297387,
},
["Hasty Eye"] = {
1297388,
},
["Masterful Eye"] = {
1297389,
},
["Redirecting Arcane"] = {
1297390,
},
["To the Slaughter"] = {
1297414,
1298343,
1298344,
1299540,
1299592,
1301227,
},
["Follow Flightpath - Founder's Point"] = {
1297419,
},
["Follow Flightpath - Razorwind Shores"] = {
1297420,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon OnSpawn"] = {
1297423,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Summon Worshippers"] = {
1297425,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Summon"] = {
1297426,
},
["Sleepy Time (DNT)"] = {
1297438,
},
["Arcane Reflect"] = {
1297440,
},
["In Founders Point (DNT)"] = {
1297444,
1297452,
},
["Return to Rest"] = {
1297446,
},
["Cosmetic - Reading Book (DNT)"] = {
1297447,
},
["Take Flight Path (DNT)"] = {
1297450,
},
["In Razorwind (DNT)"] = {
1297453,
},
["[DNT] Tortollan Collectible Visual - RW 001"] = {
1297456,
},
["[DNT] Tortollan Collectible Visual - RW 002"] = {
1297457,
},
["[DNT] Tortollan Collectible Visual - RW 003"] = {
1297458,
},
["[DNT] Tortollan Collectible Visual - RW 004"] = {
1297459,
},
["[DNT] Tortollan Collectible Visual - RW 005"] = {
1297460,
},
["[DNT] Tortollan Collectible Visual - RW 006"] = {
1297461,
},
["[DNT] Tortollan Collectible Visual - RW 007"] = {
1297462,
},
["[DNT] Tortollan Collectible Visual - RW 008"] = {
1297463,
},
["[DNT] Tortollan Collectible Visual - RW 009"] = {
1297464,
},
["[DNT] Tortollan Collectible Visual - RW 010"] = {
1297465,
},
["[DNT] Tortollan Collectible Visual - RW 011"] = {
1297466,
},
["[DNT] Tortollan Collectible Visual - RW 012"] = {
1297467,
},
["[DNT] Tortollan Collectible Visual - RW 013"] = {
1297468,
},
["[DNT] Tortollan Collectible Visual - RW 014"] = {
1297469,
},
["[DNT] Tortollan Collectible Visual - RW 015"] = {
1297470,
},
["[DNT] Tortollan Collectible Visual - RW 016"] = {
1297471,
},
["[DNT] Tortollan Collectible Visual - RW 017"] = {
1297472,
},
["[DNT] Tortollan Collectible Visual - RW 018"] = {
1297473,
},
["[DNT] Tortollan Collectible Visual - RW 019"] = {
1297474,
},
["[DNT] Tortollan Collectible Visual - RW 020"] = {
1297475,
},
["[DNT] Tortollan Collectible Visual - RW 021"] = {
1297476,
},
["[DNT] Tortollan Collectible Visual - RW 022"] = {
1297477,
},
["[DNT] Tortollan Collectible Visual - RW 023"] = {
1297478,
},
["[DNT] Tortollan Collectible Visual - RW 024"] = {
1297479,
},
["[DNT] Tortollan Collectible Visual - RW 025"] = {
1297480,
},
["[DNT] Tortollan Collectible Visual - RW 026"] = {
1297481,
},
["[DNT] Tortollan Collectible Visual - RW 027"] = {
1297482,
},
["[DNT] Tortollan Collectible Visual - RW 028"] = {
1297483,
},
["[DNT] Tortollan Collectible Visual - RW 029"] = {
1297484,
},
["[DNT] Tortollan Collectible Visual - RW 030"] = {
1297485,
},
["[DNT] Tortollan Collectible Visual - RW 031"] = {
1297486,
},
["[DNT] Tortollan Collectible Visual - RW 032"] = {
1297487,
},
["[DNT] Tortollan Collectible Visual - RW 033"] = {
1297488,
},
["[DNT] Tortollan Collectible Visual - RW 034"] = {
1297489,
},
["[DNT] Tortollan Collectible Visual - RW 035"] = {
1297490,
},
["[DNT] Tortollan Collectible Visual - RW 036"] = {
1297491,
},
["[DNT] Tortollan Collectible Visual - RW 037"] = {
1297492,
},
["[DNT] Tortollan Collectible Visual - RW 038"] = {
1297493,
},
["[DNT] Tortollan Collectible Visual - RW 039"] = {
1297494,
},
["[DNT] Tortollan Collectible Visual - RW 040"] = {
1297495,
},
["[DNT] Tortollan Collectible Visual - RW 041"] = {
1297496,
},
["[DNT] Tortollan Collectible Visual - RW 042"] = {
1297497,
},
["[DNT] Tortollan Collectible Visual - RW 043"] = {
1297498,
},
["[DNT] Tortollan Collectible Visual - RW 044"] = {
1297499,
},
["[DNT] Tortollan Collectible Visual - RW 045"] = {
1297500,
},
["[DNT] Tortollan Collectible Visual - RW 046"] = {
1297501,
},
["[DNT] Tortollan Collectible Visual - RW 047"] = {
1297502,
},
["[DNT] Tortollan Collectible Visual - RW 048"] = {
1297503,
},
["[DNT] Tortollan Collectible Visual - RW 049"] = {
1297504,
},
["[DNT] Tortollan Collectible Visual - RW 050"] = {
1297505,
},
["[DNT] Tortollan Collectible Visual - RW 051"] = {
1297506,
},
["[DNT] Tortollan Collectible Visual - RW 052"] = {
1297507,
},
["[DNT] Tortollan Collectible Visual - RW 053"] = {
1297508,
},
["[DNT] Tortollan Collectible Visual - RW 054"] = {
1297509,
},
["[DNT] Tortollan Collectible Visual - RW 055"] = {
1297510,
},
["[DNT] Tortollan Collectible Visual - RW 056"] = {
1297511,
},
["[DNT] Tortollan Collectible Visual - RW 057"] = {
1297512,
},
["[DNT] Tortollan Collectible Visual - RW 058"] = {
1297513,
},
["[DNT] Tortollan Collectible Visual - RW 059"] = {
1297514,
},
["[DNT] Tortollan Collectible Visual - RW 060"] = {
1297515,
},
["[DNT] Necro Beam"] = {
1297516,
},
["[DNT] Tortollan Collectible Visual - FP 001"] = {
1297525,
},
["[DNT] Tortollan Collectible Visual - FP 002"] = {
1297526,
},
["[DNT] Tortollan Collectible Visual - FP 003"] = {
1297527,
},
["[DNT] Tortollan Collectible Visual - FP 004"] = {
1297528,
},
["[DNT] Tortollan Collectible Visual - FP 005"] = {
1297529,
},
["[DNT] Tortollan Collectible Visual - FP 006"] = {
1297530,
},
["[DNT] Tortollan Collectible Visual - FP 007"] = {
1297531,
},
["[DNT] Tortollan Collectible Visual - FP 008"] = {
1297532,
},
["[DNT] Tortollan Collectible Visual - FP 009"] = {
1297533,
},
["[DNT] Tortollan Collectible Visual - FP 010"] = {
1297534,
},
["[DNT] Tortollan Collectible Visual - FP 011"] = {
1297535,
},
["[DNT] Tortollan Collectible Visual - FP 012"] = {
1297536,
},
["[DNT] Tortollan Collectible Visual - FP 013"] = {
1297537,
},
["[DNT] Tortollan Collectible Visual - FP 014"] = {
1297538,
},
["[DNT] Tortollan Collectible Visual - FP 015"] = {
1297539,
},
["[DNT] Tortollan Collectible Visual - FP 016"] = {
1297540,
},
["[DNT] Tortollan Collectible Visual - FP 017"] = {
1297541,
},
["[DNT] Tortollan Collectible Visual - FP 018"] = {
1297542,
},
["[DNT] Tortollan Collectible Visual - FP 019"] = {
1297543,
},
["[DNT] Tortollan Collectible Visual - FP 020"] = {
1297544,
},
["[DNT] Tortollan Collectible Visual - FP 021"] = {
1297545,
},
["[DNT] Tortollan Collectible Visual - FP 022"] = {
1297546,
},
["[DNT] Tortollan Collectible Visual - FP 023"] = {
1297547,
},
["[DNT] Tortollan Collectible Visual - FP 024"] = {
1297548,
},
["[DNT] Tortollan Collectible Visual - FP 025"] = {
1297549,
},
["[DNT] Tortollan Collectible Visual - FP 026"] = {
1297550,
},
["[DNT] Tortollan Collectible Visual - FP 027"] = {
1297551,
},
["[DNT] Tortollan Collectible Visual - FP 028"] = {
1297552,
},
["[DNT] Tortollan Collectible Visual - FP 029"] = {
1297553,
},
["[DNT] Tortollan Collectible Visual - FP 030"] = {
1297554,
},
["[DNT] Tortollan Collectible Visual - FP 031"] = {
1297555,
},
["[DNT] Tortollan Collectible Visual - FP 032"] = {
1297556,
},
["[DNT] Tortollan Collectible Visual - FP 033"] = {
1297557,
},
["[DNT] Tortollan Collectible Visual - FP 034"] = {
1297558,
},
["[DNT] Tortollan Collectible Visual - FP 035"] = {
1297559,
},
["[DNT] Tortollan Collectible Visual - FP 036"] = {
1297560,
},
["[DNT] Tortollan Collectible Visual - FP 037"] = {
1297561,
},
["[DNT] Tortollan Collectible Visual - FP 038"] = {
1297562,
},
["[DNT] Tortollan Collectible Visual - FP 039"] = {
1297563,
},
["[DNT] Tortollan Collectible Visual - FP 040"] = {
1297564,
},
["[DNT] Tortollan Collectible Visual - FP 041"] = {
1297565,
},
["[DNT] Tortollan Collectible Visual - FP 042"] = {
1297566,
},
["[DNT] Tortollan Collectible Visual - FP 043"] = {
1297567,
},
["[DNT] Tortollan Collectible Visual - FP 044"] = {
1297568,
},
["[DNT] Tortollan Collectible Visual - FP 045"] = {
1297569,
},
["[DNT] Tortollan Collectible Visual - FP 046"] = {
1297570,
},
["[DNT] Tortollan Collectible Visual - FP 047"] = {
1297571,
},
["[DNT] Tortollan Collectible Visual - FP 048"] = {
1297572,
},
["[DNT] Tortollan Collectible Visual - FP 049"] = {
1297573,
},
["[DNT] Tortollan Collectible Visual - FP 050"] = {
1297574,
},
["[DNT] Tortollan Collectible Visual - FP 051"] = {
1297575,
},
["[DNT] Tortollan Collectible Visual - FP 052"] = {
1297576,
},
["[DNT] Tortollan Collectible Visual - FP 053"] = {
1297577,
},
["[DNT] Tortollan Collectible Visual - FP 054"] = {
1297578,
},
["[DNT] Tortollan Collectible Visual - FP 055"] = {
1297579,
},
["[DNT] Tortollan Collectible Visual - FP 056"] = {
1297580,
},
["[DNT] Tortollan Collectible Visual - FP 057"] = {
1297581,
},
["[DNT] Tortollan Collectible Visual - FP 058"] = {
1297582,
},
["[DNT] Tortollan Collectible Visual - FP 059"] = {
1297583,
},
["[DNT] Tortollan Collectible Visual - FP 060"] = {
1297584,
},
["[DNT] Cosmetic Poison Aura"] = {
1297590,
1309629,
},
["Infuse With Void"] = {
1297591,
},
["[DNT] Spell Override - Infuse with Void"] = {
1297592,
},
["[DNT] Dummy Cast"] = {
1297595,
},
["Shrine of Abundance"] = {
1297609,
1297610,
},
["Delayed Demise"] = {
1297618,
},
["One-Shot"] = {
1297621,
},
["Soul-Weave"] = {
1297633,
1303916,
1309624,
},
["Blackened Soul Gem"] = {
1297635,
},
["[DNT] Climb Ladder override"] = {
1297640,
},
["Educated in Ladders"] = {
1297643,
},
["United Defense"] = {
1297644,
1297645,
1297646,
1300175,
},
["Spreading Flames"] = {
1314061,
},
["Rite of the Hash'ey"] = {
1297651,
1297652,
1297654,
},
["Dummy Visual Spell"] = {
1297658,
},
["[DNT] Brain Channel - Channel Directed Anim - 2 sec"] = {
1297661,
},
["[DNT] Splashy Splashy"] = {
1297662,
},
["[DNT]Mirror Image Despawn Visual - ML"] = {
1297668,
},
["Punishing Swing"] = {
1297675,
1297677,
},
["Punishing Might"] = {
1297676,
},
["[DNT]Cosmetic Fel Explosion"] = {
1297687,
1297688,
},
["[DNT] Entry - Player Choice, Abundant Run x2 Cover"] = {
1297717,
},
["[DNT] Entry - Player Choice, Abundant Run x4 Cover"] = {
1297718,
},
["[DNT] Entry - Player Choice, Abundant Run x8 Cover"] = {
1297719,
},
["Got in the Water"] = {
1297722,
},
["[DNT] Vibes Control"] = {
1297736,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Surface Aura"] = {
1297747,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, D"] = {
1297750,
},
["Healing Wave Totem"] = {
1297764,
},
["[DNT] Abundance - Area Trigger"] = {
1297768,
},
["Abundance - Missile"] = {
1297770,
},
["[DNT] Abundance - Area Trigger Visual"] = {
1297771,
},
["Awaken Soul Guardian"] = {
1297772,
},
["Sudden Rupture"] = {
1297779,
1297780,
1297781,
},
["GLORIOUS ABUNDANCE!"] = {
1297788,
1299207,
},
["Resonance of the Soulcoilers"] = {
1297789,
1297949,
1297950,
1298033,
1298061,
1298062,
1298063,
},
["Forceful Slam"] = {
1297797,
1297861,
1310033,
1318176,
},
["[DNT] Tortollan Umbrella"] = {
1297798,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile"] = {
1297799,
},
["12.0.7 Showdowns - Naigtal - Event - Floating Shrooms Jump - Lasso Spell Override unlock quest"] = {
1297801,
},
["Grapple Knowledge"] = {
1297804,
},
["[DNT]Shield Visual"] = {
1297805,
},
["Dundun's Strange Shape"] = {
1297815,
},
["Pet Protector Immunity"] = {
1297826,
1297827,
1297830,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, C"] = {
1297834,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, B"] = {
1297835,
},
["12.1 Delves - Fungarians03 - V04 - Vignette Condition: Underground Aura, A"] = {
1297838,
},
["Egg Destruction"] = {
1297850,
},
["Lightveil Hook-Shot"] = {
1297853,
1302777,
},
["[DNT] Interact Blocker"] = {
1297855,
},
["Pop Spore Buoy"] = {
1297857,
},
["Can Pop Spore Buoy"] = {
1297858,
},
["Void-Addled"] = {
1297862,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Summon at Point"] = {
1297865,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Periodic > Summon at Point"] = {
1297866,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Missile"] = {
1297874,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman: Approach Ping"] = {
1297879,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman A: Area Trigger"] = {
1297882,
},
["Abundantly Bountiful"] = {
1297887,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 04 - Reward Rank 4 - Decor"] = {
1297894,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 06 - Reward Rank 6 - Decor"] = {
1297895,
},
["[DNT] 12.1 Delves - Season 2 - Renown - 08 - Reward Rank 8 - Decor"] = {
1297896,
},
["Mortal Bleed"] = {
1297918,
},
["[DNT] Beach ball visual"] = {
1297927,
},
["Light Landing"] = {
1297955,
},
["[DNT] Beach ball charge"] = {
1297957,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Summon"] = {
1297961,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Missile"] = {
1297962,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Periodic > Missile > Summon"] = {
1297963,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman B: Area Trigger"] = {
1297964,
},
["[DNT] Step 01 Completed Results"] = {
1297973,
},
["[DNT] Remove Immunity"] = {
1297975,
1297976,
1297979,
1297980,
1297981,
1298071,
1298072,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Summon"] = {
1297982,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Missile"] = {
1297983,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Periodic > Missile > Summon"] = {
1297984,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman C: Area Trigger"] = {
1297985,
},
["Cover Spell [DNT]"] = {
1297991,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Summon"] = {
1297995,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Missile"] = {
1297996,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Periodic > Missile > Summon"] = {
1297997,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman D: Area Trigger"] = {
1297998,
},
["Bursting Toad Toxin"] = {
1298001,
1305904,
1305906,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Summon"] = {
1298003,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Missile"] = {
1298004,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Periodic > Missile > Summon"] = {
1298005,
},
["12.1 Delves - DevouringHost01 - V04 - Slime Shaman E: Area Trigger"] = {
1298006,
},
["Frostheart Venom"] = {
1298011,
1298137,
1305912,
1305914,
},
["Phantasmal Spore Toxin"] = {
1298052,
1298149,
1305920,
1305924,
},
["Summon Delve-O-Bot 8002"] = {
1298053,
},
["12.1 Delves - DevouringHost01 - V04 - Boss: Area Trigger"] = {
1298058,
},
["[DNT]Drum Left Playing"] = {
1298065,
},
["[DNT]Drum Right Playing"] = {
1298066,
},
["Conversation launch [DNT]"] = {
1298075,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Target Acquired"] = {
1298078,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile Targeting Aura"] = {
1298084,
},
["Jan'thrazet, the Soul Fang"] = {
1305366,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Periodic > Missile Targeting Aura"] = {
1298086,
},
["Carry Amani Barricade Wood"] = {
1298088,
},
["Test Main Platform Destruction"] = {
1298096,
},
["[DNT] Generic Timer (30 sec)"] = {
1298098,
},
["Enlisted by First Mate Nema's Crew"] = {
1298099,
},
["[DNT] Generic Timer Expired"] = {
1298100,
},
["10 Percent Health"] = {
1298115,
},
["Kill Credit x1 (DNT)"] = {
1298129,
},
["[DNT] Generic Timer (3 mins)"] = {
1298136,
},
["Elite Overseers"] = {
1298148,
},
["Elite Presence - Blackstar Legion"] = {
1298150,
},
["Elite Presence - Warp Riders"] = {
1298151,
},
["[DNT] Quest Complete: WQ"] = {
1298164,
},
["[DNT] Quest Complete: Rare"] = {
1298165,
},
["[DNT] Quest Complete: Event"] = {
1298166,
},
["[DNT] Quest Complete: World Boss"] = {
1298168,
},
["[DNT] Quest Complete: Overseer/Affix"] = {
1298172,
},
["[DNT] Quest Complete: Elite Rival"] = {
1298176,
},
["Scalebound Herald's Flute"] = {
1298210,
},
["[DNT] Quest Complete: WQ - Grand Theft Kaiju"] = {
1298213,
},
["[DNT] Quest Complete: WQ - Citadel WQs - Apply Ice Cube Aura"] = {
1298214,
},
["[DNT] Quest Complete: WQ - Complete + Update Auras/Phases/Interactions"] = {
1298216,
},
["Siphoning Energy"] = {
1298227,
1303899,
},
["Fishy Feedback"] = {
1298228,
},
["Val World Quests"] = {
1298232,
},
["Naigtal World Quests"] = {
1298233,
},
["[DNT] Quest Complete: World Boss Heroic - Val"] = {
1298234,
},
["[DNT] Quest Complete: World Boss Heroic - Naigtal"] = {
1298235,
},
["Presence"] = {
1298244,
},
["Glacial Command"] = {
1298248,
},
["Piercing Command"] = {
1298249,
},
["Shoo"] = {
1298258,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Targeting KEN"] = {
1298272,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Missile KEN"] = {
1298274,
},
["12.1 Delves - Fungarians03 - V04 - Altar: Spell Visual, Target Acquired"] = {
1298292,
},
["Blighted Sever"] = {
1298293,
1307279,
1307285,
1307335,
1307403,
1310746,
1310747,
1310748,
1312821,
1312822,
},
["12.1 Delves - Fungarians03 - V04 - Burrow A: Cleanse"] = {
1298298,
},
["[DNT] In Ragewater Springs"] = {
1298328,
},
["Dual Bite"] = {
1298361,
1301065,
},
["Venom Barrier"] = {
1298372,
},
["Defilement of the Coiled Altar"] = {
1298381,
1298391,
1298397,
1298399,
1298449,
1298452,
1298686,
1298690,
1298701,
1298767,
1300893,
},
["Read Amani Tablet"] = {
1298382,
1303897,
},
["Corrupted Toxin"] = {
1298395,
},
["Bulwark of the Protector"] = {
1298401,
1298402,
1298403,
},
["Pattern Test (DNT)"] = {
1298408,
1313306,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Summon, Underground A"] = {
1298429,
},
["Corrosive Victory [DNT]"] = {
1298430,
},
["12.1 Delves - Fungarians03 - V04 - Fungal Pharmacon: Spawn Spell, Underground A"] = {
1298431,
},
["Corrosive Victory"] = {
1298432,
},
["Eruption of Mojo"] = {
1298444,
1298577,
1298635,
1300479,
1300491,
1301288,
1301294,
1301303,
1301554,
},
["[DNT] Reset Appetizing Stacks"] = {
1298447,
},
["Bounce 2"] = {
1298524,
},
["[DNT] Beach ball charge 2"] = {
1298525,
},
["Bumper Boat"] = {
1298526,
},
["[DNT] Beach Bird Spin"] = {
1298530,
},
["[DNT] Generic Timer (10 sec)"] = {
1298532,
},
["[DNT] Quest Complete: Treasure"] = {
1298545,
},
["Wrath of Nalorakk"] = {
1298549,
},
["Generic Darker Screen (50%, Until Cancelled)"] = {
1298552,
},
["Generic Darker Screen (75%, Until Cancelled)"] = {
1298553,
},
["[DNT] Wave Tracker"] = {
1298560,
},
["AI Brain - Ula'tek - NPCs Interact - Ad on Aura: Hand Thrust and Trance"] = {
1298562,
},
["AI Brain - Ula'tek - Frilled Spitter: Anim Replace"] = {
1298563,
},
["AI Brain - Ula'tek - NPCs Interact - Advertiser: Spell Visual"] = {
1298567,
},
["[DNT] Naga Boss Marker"] = {
1298572,
1298946,
1316767,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf"] = {
1298581,
},
["AI Brain - Ula'tek - Spell Visual: Poison Puddle Barf, Small"] = {
1298584,
},
["[DNT] Boss Marker Visual"] = {
1298589,
1298620,
},
["Destroy Shaja's Vial [DNT]"] = {
1298596,
},
["Forked Breath"] = {
1298603,
},
["Loh and Slow"] = {
1298617,
},
["AI Brain - Ula'tek - Responding Snakes"] = {
1298628,
},
["AI Brain - Ula'tek - Initiator: Hypnotize Snakes"] = {
1298629,
},
["[DNT] Pick Up Item"] = {
1298631,
},
["12.1 Delves - HexTrolls01 - V04 - Venom Vapor: Spell Visual"] = {
1298641,
},
["Hash'ey's Command"] = {
1298647,
1298656,
},
["Dezi's Emetic Created - Push Loot [DNT]"] = {
1298652,
},
["Teleport to Naigtal"] = {
1298653,
1298655,
},
["Teleport to Val"] = {
1298657,
1298658,
},
["Axe Barrage"] = {
1298668,
1298669,
1298670,
1298762,
1298765,
},
["Hydrastrike"] = {
1298675,
1298677,
1298683,
},
["Residual Toll"] = {
1298697,
1298698,
1305993,
},
["[DNT] Uninteractible"] = {
1298720,
},
["[DNT] Tortollan Kid Dive"] = {
1298721,
},
["[DNT] Defender Shenanigans - 01"] = {
1298739,
},
["[DNT] Defender Cover - 01"] = {
1298740,
},
["[DNT] Enemy"] = {
1298742,
},
["[DNT] Defender Shenanigans - 02"] = {
1298743,
},
["[DNT] Defender Shenanigans - 03"] = {
1298744,
},
["[DNT] Defender Shenanigans - 04"] = {
1298745,
},
["[DNT] Defender Cover - 02"] = {
1298746,
},
["[DNT] Defender Cover - 03"] = {
1298747,
},
["[DNT] Defender Cover - 04"] = {
1298748,
},
["[DNT] Tortollan Kid anim replacement"] = {
1298752,
},
["[DNT] Dive splash"] = {
1298787,
},
["Heaving Swipe"] = {
1298789,
},
["Ruma's Teleport Scroll"] = {
1298793,
1299297,
},
["Unstable Toxin"] = {
1298812,
},
["Phalanx Charge"] = {
1298834,
1298842,
1298973,
1300466,
},
["[DNT] Scan For Item"] = {
1298844,
1298857,
1299178,
},
["Corrupted Eruption"] = {
1298859,
},
["Blessing of Tok'Jara"] = {
1298863,
},
["[DNT] 12.0.5 Event - Prop Hunt - Game Over - End Score"] = {
1298864,
},
["[DNT] Energy Init"] = {
1298890,
1311545,
},
["[DNT] Energy Drain"] = {
1298892,
},
["[DNT] Energy Full Restore"] = {
1298893,
},
["[DNT] Vine Grip Gradual Slow Aura"] = {
1298895,
},
["[DNT]Brawler - Periodic For RP Swing"] = {
1298897,
1298898,
},
["Brutal Slams"] = {
1298900,
1298901,
},
["Coax Out"] = {
1298904,
},
["Powder Barrel"] = {
1298916,
},
["Savage Smash"] = {
1298922,
1298924,
1298933,
},
["Swivel Gun"] = {
1298926,
},
["Synchronous Rattle"] = {
1298931,
1298935,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: Talk to Me + Area Trigger"] = {
1298937,
},
["Dunduned"] = {
1298943,
1299019,
},
["Rageful"] = {
1298948,
},
["Tail Scythe"] = {
1298949,
},
["Dunduning"] = {
1298950,
},
["Shellman's 195"] = {
1298954,
},
["Convincing Rommath"] = {
1298960,
1298966,
1298977,
1298979,
1298980,
1298981,
},
["[DNT] Corruption Source"] = {
1298961,
},
["[DNT] Corruption Cancellation - 5 yd"] = {
1298964,
},
["[dnt] Block - Scan For Item"] = {
1298969,
},
["Springstep Rune"] = {
1298970,
1302209,
},
["12.1 Delves - HexTrolls01 - V04 - Springstep Rune: Delayed Trigger [Feather Fall]"] = {
1298975,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Spell Visual"] = {
1298982,
},
["12.1 Delves - HexTrolls01 - V04 - Rune: Interact [event]"] = {
1298983,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Interact, Missile"] = {
1298986,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Rune: Summon"] = {
1298987,
},
["Harden Protocols"] = {
1298989,
},
["Repurposed Shadowgraft Collar"] = {
1298992,
1298993,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Interact [event]"] = {
1299006,
},
["12.1 Delves - HexTrolls01 - V04 - Gauntlet: Spell Visual"] = {
1299007,
},
["[DNT] Elena Test Spell"] = {
1299012,
},
["Storm of Blood"] = {
1299025,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Summon"] = {
1299028,
},
["12.1 Delves - HexTrolls01 - V04 - Chest, Gauntlet: Interact, Missile"] = {
1299029,
},
["Fabled Let Me Solo Him: Azta'rec"] = {
1299041,
1299681,
},
["Ula'teks Bulwark"] = {
1299043,
},
["Chaotic Crash"] = {
1299077,
1299078,
},
["[DNT] Ancient Foe Slain Toast"] = {
1299102,
},
["[DNT] Medium Event Completed Toast"] = {
1299103,
},
["[DNT] Major Event Completed Toast"] = {
1299104,
},
["[DNT] Active Participant Check - Test"] = {
1299109,
},
["Ferocious Leap"] = {
1299125,
1299133,
},
["12.1 Delves - HexTrolls01 - V04 - Rune Chest: Targeting"] = {
1299152,
},
["Cleansing Flame Target"] = {
1299183,
1299198,
1299229,
1299231,
},
["Kill For Me!"] = {
1299217,
},
["Pepe Decor"] = {
1299212,
},
["[DNT] Summon Treasure Dundun [N]"] = {
1299215,
},
["[DNT] Summon Treasure Dundun [E]"] = {
1299218,
},
["[DNT] Summon Treasure Dundun [S]"] = {
1299219,
},
["[DNT] Summon Treasure Dundun [W]"] = {
1299221,
},
["[DNT] Abundance - Impact Only"] = {
1299253,
},
["Abundance - Return Missile"] = {
1299254,
},
["Grim Guillotine"] = {
1299266,
1299267,
1299390,
1299392,
1299410,
1307652,
},
["[DNT] Defenders Bark"] = {
1299278,
},
["[DNT] Corruption Cancellation - 7 yd"] = {
1299279,
},
["[DNT] Corruption Cancellation - 10 yd"] = {
1299280,
},
["Q2 Visual"] = {
1299304,
},
["Quest Completion Clone Event Spell - Ruma's Satchel Teleport VFX [DNT]"] = {
1299305,
},
["Midsummer Display"] = {
1299311,
1299912,
1299928,
},
["[DNT] Cleansing Progress in Scenario"] = {
1299312,
},
["See Spear Doors"] = {
1299319,
},
["12.1 Delves - HexTrolls01 - V04 - Intro NPC: End Second Taxi"] = {
1299320,
},
["Kick Ball"] = {
1299338,
},
["Summon Abundantly Treasure"] = {
1299386,
1299387,
1299388,
},
["Cobra Fang"] = {
1299389,
},
["Carry Stave"] = {
1299394,
},
["Ravaged"] = {
1299405,
},
["Cobra Cleave"] = {
1299409,
},
["[DNT] Val - Impotus - Post-Questline Title Change"] = {
1299412,
},
["Repairing Ward"] = {
1299442,
},
["[DNT] Val - Ch2Q03 - Turn in Cosmetic Phase"] = {
1299450,
},
["[DNT]Amani Ghost Stalker Spawner Left"] = {
1299451,
1299452,
1299454,
},
["[DNT] Generic Timer (1 min)"] = {
1299453,
},
["[DNT]Amani Ghost Stalker Spawner Right"] = {
1299455,
1299456,
1299460,
},
["Lattice-Bound Tether"] = {
1299457,
1299458,
1299543,
},
["Umbrella Counter"] = {
1299459,
},
["Boss Restore Health Between Phase"] = {
1299472,
},
["Boss Phase Zero Health"] = {
1299473,
},
["[DNT] Knock Backwards (movement force) [no visual]"] = {
1299474,
},
["[DNT] Over the Net!"] = {
1299475,
},
["AI Brains - Talk, Question, Yes, No [SITTING GROUND] - Pt 01 - Breakable [DNT]"] = {
1299476,
},
["Creature Affixes"] = {
1299478,
},
["(DNT) World Quests and Events"] = {
1299480,
1299482,
1299487,
1299489,
},
["(DNT) Rares and Elites"] = {
1299481,
1299483,
1299488,
1299490,
},
["Shatterstrike"] = {
1299493,
1299494,
},
["Dark Matter Domination"] = {
1299496,
1299497,
},
["Sunstrider Omnium Simulacrum"] = {
1299503,
1300727,
},
["Ancient Judgment"] = {
1299506,
},
["Fungling"] = {
1299508,
},
["Vanquishing"] = {
1299509,
},
["Lightveil Hearth Beacon"] = {
1299514,
},
["Lightveil Recall Beacon"] = {
1300188,
1300189,
},
["Venomous Heart"] = {
1299526,
1318312,
},
["[DNT] Queue for Cursed Keepsake"] = {
1299529,
1308061,
1308075,
1308114,
1308261,
1308276,
},
["Abundant Undercoin"] = {
1299537,
},
["Abundant Companion EXP"] = {
1299553,
},
["Abundant Decor"] = {
1299554,
},
["Abundant Supplies"] = {
1299555,
},
["Vital Expenditure"] = {
1299572,
},
["Cursed Land and Waters"] = {
1299580,
},
["[DNT] Kite Ping"] = {
1299599,
},
["Message"] = {
1299603,
1299649,
1299652,
1299653,
1299654,
1299655,
},
["Pooling Poisons"] = {
1299619,
},
["Invoke"] = {
1299673,
1299722,
},
["The Watering Hole"] = {
1299690,
},
["Release Amani Spirit"] = {
1299704,
1299706,
1299708,
1299709,
1299712,
1299747,
1299748,
},
["Data Decryption Simulator"] = {
1299723,
},
["Soulcoiler's Curse"] = {
1303159,
},
["Push!"] = {
1299751,
},
["[DNT]Morzahi Checker"] = {
1299752,
},
["[DNT]Morzahi Intro"] = {
1299753,
},
["[DNT]Spirits Exit"] = {
1299755,
},
["Toxic Incubation"] = {
1299759,
1299760,
1299761,
1299762,
1299763,
1300011,
},
["Mother's Boon"] = {
1299764,
},
["[DNT] Boss Delay"] = {
1299770,
1300377,
},
["[DNT] Return to Razorwind"] = {
1299771,
},
["12.1 Delves - All - Ula'tek Poison Pools: Aerial Conditioning"] = {
1299772,
},
["Teleport Back from Cursed Keepsake"] = {
1299774,
},
["Toxic Clouds"] = {
1299777,
},
["Ursine Rampage"] = {
1299828,
1299955,
1299959,
1300045,
1300769,
1304641,
1305055,
},
["Spark Vortex"] = {
1299860,
},
["[DNT] Water Splash"] = {
1299864,
},
["[DNT] Player Wave Tracker Hack"] = {
1299868,
},
["Quest Accept - Update Phase Shift if NOT in Tokka's Landing [DNT]"] = {
1299889,
},
["Quest Accept - Update Phase Shift if NOT in The Forum [DNT]"] = {
1299894,
},
["Throw Disc"] = {
1299903,
},
["Fel Secrets: Devourer Spec Chosen"] = {
1299931,
},
["Vindictive Onslaught"] = {
1299940,
},
["Toxic Deluge"] = {
1299960,
1299967,
1300126,
1300131,
1300142,
1309275,
1309277,
},
["Burning Core"] = {
1299975,
},
["Ula'tek Head Submerge"] = {
1299977,
},
["Immortal Coil"] = {
1299988,
1300514,
1300521,
1300524,
1300976,
1301030,
1303157,
},
["Cosmetic - UseStanding Breakable (Holy)"] = {
1300007,
},
["Summon Gal'fon"] = {
1300041,
},
["Watched over by Gal'fon"] = {
1300042,
1300159,
},
["Summon Let'aka"] = {
1300056,
},
["Warmed by Let'aka's Presence"] = {
1300057,
1300160,
},
["Ula'tek Basilisks"] = {
1300061,
},
["Gambit in de Shadows"] = {
1300064,
1300067,
1300078,
1300079,
1304638,
1304837,
},
["<DNT> Eligible for Storytime"] = {
1300066,
},
["[DNT] Pathway Tile - Area Trigger"] = {
1300072,
},
["[DNT] Tile Activate"] = {
1300074,
},
["[DNT] Create Area Trigger - Cancel Nearby Player Baraat Guardian"] = {
1300077,
},
["Predator's Guile"] = {
1300088,
1300101,
1300105,
1300120,
1300122,
1300198,
1300218,
1300687,
1300765,
1301753,
1301761,
1301811,
},
["[DNT] Create Capture Point Area Trigger"] = {
1300091,
},
["[DNT] Random Amani Guardian Summon"] = {
1300092,
1307598,
},
["[DNT] Invalidate Baraat Guardian Aura"] = {
1300093,
},
["[DNT] Ping Bone Pile"] = {
1300095,
},
["[DNT] Bone Pile Area Aura"] = {
1300096,
},
["Complete Corpesburster Achievement [DNT]"] = {
1300100,
},
["Maintain Summon Test"] = {
1300113,
},
["Maintain Summon Test 2. Summoning"] = {
1300115,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Spawn [Periodic, FX + Area Trigger]"] = {
1300123,
},
["Push Hidden Aura Actionset [DNT]"] = {
1300129,
},
["12.1 Curse Surge - Hidden Aura - Thaze'ala"] = {
1300132,
},
["12.1 Curse Surge - Hidden Aura - Gal'fon"] = {
1300134,
},
["12.1 Curse Surge - Hidden Aura - Let'aka"] = {
1300135,
},
["[DNT] Ping Minchi - Heart"] = {
1300144,
},
["Oozing Stomp"] = {
1300166,
},
["Vantus Rune: Rotmire"] = {
1300173,
1300174,
},
["RP Chat Bubble"] = {
1300208,
1302719,
1302722,
},
["[DNT] Talking Head Conversation Root of Survival"] = {
1300213,
},
["Flowing Elements"] = {
1300219,
},
["Overcharge!"] = {
1300222,
},
["Burrowquake"] = {
1300227,
1300228,
},
["Darkened"] = {
1300246,
},
["Dark Bloom"] = {
1300260,
1300261,
},
["Ohn'ahran Plains Endeavor [DNT]"] = {
1300295,
},
["Drop Big Egg"] = {
1300324,
},
["Ravenous Doomscale"] = {
1300325,
1303405,
},
["Akil'zon's Seal"] = {
1300348,
1313723,
1313740,
},
["[DNT] Send Soul"] = {
1300363,
},
["Relentless Rider's Strength"] = {
1300369,
},
["[DNT]Cosmetic missile"] = {
1300371,
1300379,
1306336,
1306339,
1306344,
1310492,
},
["De Rising Storm"] = {
1300374,
1300376,
1301993,
1304644,
},
["Vacant Vigilant"] = {
1300386,
},
["Testament"] = {
1300397,
},
["Energized Spittle"] = {
1301229,
1301552,
},
["[DNT] Vine Grip Movement Force"] = {
1300421,
},
["Carving Blades"] = {
1300463,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Spawn, FX"] = {
1300476,
},
["Spore Dive"] = {
1300482,
},
["Oozing Sludge"] = {
1300486,
},
["[DNT] Showdowns - Val - Ch1 Q03 - On Abandon (JTL)"] = {
1300487,
},
["[DNT] Ping Soul Guardian"] = {
1300492,
},
["Spiteful Hunt"] = {
1300503,
1308781,
},
["Teleport to Stage 03 Start Point"] = {
1300533,
1300534,
1300583,
1300584,
1314455,
},
["[DNT] Salty Souvenir - In Position"] = {
1300535,
1300537,
1300539,
},
["[SNT] Salty Souvenir"] = {
1300542,
},
["Fasten"] = {
1300547,
1300555,
1300558,
1300574,
1300577,
1300651,
},
["Offered Boon"] = {
1300559,
},
["Boon Missile"] = {
1300572,
},
["[DNT] Grant Feather"] = {
1300600,
},
["[DNT] Q01 Ch03 - Step 01 Credit"] = {
1300607,
},
["[DNT] Despawn Split Snakes"] = {
1300619,
},
["Cancel Associated Quest"] = {
1300645,
},
["Confirm"] = {
1300654,
1300657,
},
["[DNT] Mosquito Cosmetic"] = {
1300673,
1303889,
},
["Vengeful Shield"] = {
1300681,
},
["[DNT] Reform Boss Cosmetic"] = {
1300683,
1305417,
},
["Bloody Rebuke"] = {
1300690,
},
["Lock and Load: Explosive Shot"] = {
1300701,
},
["Shadowlasher"] = {
1300702,
},
["Shadowlash"] = {
1300708,
},
["Test Remove Eggs"] = {
1300741,
},
["[DNT] Place Tomalley"] = {
1300745,
},
["Summon Looming Boon"] = {
1300756,
},
["Ping Looming Boon"] = {
1300757,
},
["[DNT] Self-Stacking Slow"] = {
1300788,
},
["[DNT] Self-Stacking Slow (vehicle hierarchy target)"] = {
1300790,
},
["Jumping Through Hoops"] = {
1300796,
},
["[DNT] Health Pickup"] = {
1300799,
},
["[DNT] Ping Health Pickup"] = {
1300801,
},
["[DNT] Hide Health Pickup"] = {
1300802,
},
["Tainted Strike"] = {
1300803,
},
["[DNT] Open Player Choice"] = {
1300826,
},
["Extinguishing Incense"] = {
1300836,
},
["Test Spectral Coils Positions"] = {
1300845,
},
["[DNT] Scenario Paused"] = {
1300852,
},
["[DNT] Offered Escape"] = {
1300854,
},
["Corrupted Lifeforce"] = {
1300869,
1300879,
1301021,
1301025,
1301026,
1301027,
1301029,
},
["Ritual of the Fang"] = {
1300872,
},
["[DNT] Open Portal"] = {
1300874,
},
["[DNT] Remove Escape Aura from Self"] = {
1300878,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Snake"] = {
1300880,
},
["Reconfiguring..."] = {
1300889,
},
["Cleansed Lifeforce"] = {
1300906,
1302857,
1302859,
1303134,
1303138,
1303148,
1314094,
1314095,
},
["Consume Lifeforce"] = {
1300908,
1300944,
},
["[DNT] Widget Showing"] = {
1300911,
},
["12.1 Delves - Ethereals02 - V04 - Ping: Current Target"] = {
1300914,
},
["[DNT] Vine Grip Personal Success State"] = {
1300917,
},
["[DNT] Scenario Over"] = {
1300921,
},
["12.1 Delves - Ethereals02 - V04 - Snake: Stun"] = {
1300923,
},
["[DNT] Widget Not Showing"] = {
1300929,
},
["Sanguine Torrent"] = {
1300980,
1300982,
1300997,
1308540,
},
["Arena Mask"] = {
1300989,
1300995,
1300998,
},
["[DNT] Ball Pop"] = {
1301004,
},
["Achievement Aura Fire"] = {
1301040,
1301042,
},
["Achievement Aura Shadow"] = {
1301044,
1301048,
},
["[DNT] Reapply Splash!"] = {
1301055,
},
["Achievement Death Touch"] = {
1301056,
},
["Summon Solid Snake Venom"] = {
1301072,
},
["[DNT]Death Tracking Aura"] = {
1301082,
},
["[DNT]Visual Periodic"] = {
1301103,
},
["[DNT]Missiles"] = {
1301105,
},
["Eightfold Eclipse"] = {
1301108,
1305870,
1305873,
1310731,
},
["[DNT]Impact Check"] = {
1301109,
},
["Stygian Howl"] = {
1301110,
},
["[DNT] Jump Back 4 yd (high)"] = {
1301134,
},
["Simulacrum"] = {
1301143,
1301152,
},
["Unholy Apotheosis"] = {
1301295,
1329236,
},
["Blood-starved Congregation"] = {
1301149,
1301151,
1308478,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake"] = {
1301162,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Snake"] = {
1301164,
},
["[DNT] In Scenario"] = {
1301165,
},
["[DNT] Split Health"] = {
1301169,
},
["[DNT] Combine Health"] = {
1301171,
},
["[DNT] Capture Point Summon Stacks"] = {
1301173,
},
["[DNT] Summon Spirit"] = {
1301186,
1301239,
},
["Shadow Molt"] = {
1301190,
1301196,
1301197,
1301213,
1304819,
1304824,
1304915,
1304923,
1304924,
1320150,
},
["Toxic Emissions"] = {
1301191,
},
["Venomous Sacrifice"] = {
1301192,
1301631,
1301646,
1301652,
},
["Hear Ye!"] = {
1301228,
1302370,
},
["[DNT] Promoter Credit"] = {
1301238,
1319153,
},
["Agony of Sethraliss"] = {
1301245,
1301254,
1301256,
},
["Light's Chosen"] = {
1301244,
1313959,
1313960,
1313961,
1313962,
},
["[DNT] Miniboss Totem Interact"] = {
1301246,
},
["Corrosive Gifts"] = {
1301266,
1304849,
1306440,
1310675,
1311162,
1311607,
},
["Corrosive Codex"] = {
1301287,
1301290,
1301291,
1303004,
1303005,
1303006,
1310903,
1310913,
1310915,
1310916,
1310917,
1310918,
1310919,
1310920,
1310921,
1310922,
1310923,
1310924,
1311055,
1311091,
1311092,
1311093,
1311094,
1311095,
1311096,
1311097,
1311098,
1311099,
1311100,
1311101,
1311102,
1311103,
1311104,
1311105,
1311106,
1311107,
1311108,
1311109,
1311110,
1311111,
1311112,
1311113,
},
["Gorestained Claws"] = {
1301286,
},
["Spirit of Jan'alai"] = {
1301289,
1301344,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Entrance: Cancel Aura"] = {
1301297,
},
["12.1 Delves - Ethereals02 - V04 - Taxi, Midpoint: Cancel Aura"] = {
1301302,
},
["[DNT] Boss Controller"] = {
1301306,
1314903,
1314906,
},
["[DNT] Arena Controller"] = {
1301307,
},
["Chop Down"] = {
1301350,
1301353,
},
["Monster Summons"] = {
1301360,
1301363,
1301364,
1301365,
1322493,
},
["Amani Aegis"] = {
1301376,
1301380,
1301394,
},
["[DNT] Free Miniboss"] = {
1301377,
},
["[DNT] Bumper Blocker"] = {
1301399,
},
["Boneslicer"] = {
1301413,
1301416,
1301507,
1301508,
1301509,
},
["In Flames"] = {
1301417,
},
["[DNT] Large Rock Interact [3]"] = {
1301473,
},
["Hot Potato"] = {
1301477,
},
["Cursed Deposits"] = {
1301480,
},
["Swirling Spirits"] = {
1301487,
},
["Cursed Brilliant Silver"] = {
1301486,
},
["Cursed Refulgent Copper"] = {
1301492,
},
["Cursed Umbral Tin"] = {
1301494,
},
["Overload Cursed Deposits"] = {
1301495,
},
["Toxigenesis"] = {
1301498,
},
["[DNT] Spawn Ignedus"] = {
1301502,
},
["Voidswarm"] = {
1301511,
1301793,
1301794,
1302096,
1302098,
1310729,
},
["Dark Metamorphosis"] = {
1301520,
1301521,
1301522,
1301523,
1301568,
1301570,
1301589,
1301602,
1301605,
1329562,
1329570,
},
["12.1 Delves - Ethereals02 - V04 - Waygate: Spawn [FX]"] = {
1301543,
},
["Pooling Poison Bolt"] = {
1301595,
},
["Loose Teeth"] = {
1301586,
},
["Commence Ghastly Ritual"] = {
1301596,
1301597,
},
["12.1 Curse Surge - Ritual Pole 3 Active - 2. Aura"] = {
1301610,
},
["Fiery Shrapnel"] = {
1301619,
},
["Cursed Herbs"] = {
1301643,
},
["Cursed Argentleaf"] = {
1301647,
},
["Cursed Azeroot"] = {
1301649,
},
["Cursed Mana Lily"] = {
1301651,
},
["Cursed Sanguithorn"] = {
1301654,
},
["Cursed Tranquility Bloom"] = {
1301655,
},
["Overload Cursed Herb"] = {
1301657,
},
["[DNT] Pathway Rock Bumper FX"] = {
1301660,
},
["Goalie"] = {
1301666,
1301671,
1301687,
},
["Harvest Blood"] = {
1301686,
1301689,
},
["Removal"] = {
1301696,
1310740,
},
["Blessed Word"] = {
1301732,
1301739,
},
["Aero Eyes"] = {
1301740,
},
["[DNT] Spawn Health Pickup - 3"] = {
1301801,
},
["Heart Defense"] = {
1301816,
1301820,
1317688,
},
["12.1 Curse Surge - Ritual Pole 2 Active - 2. Aura"] = {
1301825,
},
["12.1 Curse Surge - Ritual Pole 1 Active - 2. Aura"] = {
1301827,
},
["Roar of the Champion"] = {
1301848,
},
["Bloodthirsty Axe"] = {
1301851,
1301964,
},
["[DNT]Generic Power Bar Color - Green/Poison"] = {
1301884,
},
["[DNT] Push Bonus Objective"] = {
1301885,
1313554,
},
["[DNT]Generic Full Energy (60 sec)"] = {
1301886,
},
["Pet Rescue"] = {
1301889,
1323513,
},
["[DNT] Recently Dreadmarched Aura"] = {
1301895,
},
["Regain Corruption"] = {
1301908,
},
["[DNT] Spawn Uncontained Corruption"] = {
1301924,
},
["[DNT] Grant Corruption Reward - Hack"] = {
1301936,
},
["Exit Object - Return to Ghost Vehicle [DNT]"] = {
1301960,
},
["[DNT] Corruption Creep - 3 yd"] = {
1301972,
},
["[DNT] Corruption Creep - 5 yd"] = {
1301973,
},
["[DNT] Corruption Creep - 7 yd"] = {
1301975,
},
["[DNT] Corruption Creep - 10 yd"] = {
1301976,
},
["[DNT] Skip Totem Objective"] = {
1301979,
},
["[DND] Pet Mount"] = {
1301992,
1302002,
},
["Soul Crush"] = {
1302028,
},
["Come, Amani!"] = {
1302036,
},
["Spawn Nodes"] = {
1302041,
},
["Test Thisalee And Zen'Tabra Scene (DNT)"] = {
1302044,
},
["Bloody Regurgitation"] = {
1302047,
},
["Tertius"] = {
1302055,
},
["[DNT] Venom Pool"] = {
1302058,
},
["Secundus"] = {
1302060,
},
["Primus"] = {
1302061,
},
["[DNT] Darkness - Room Atmosphere"] = {
1302074,
},
["Punting..."] = {
1302080,
},
["Wandering Spirit"] = {
1302081,
},
["Vehicle Casts: Wandering Spirit [DNT]"] = {
1302090,
1311125,
1311133,
},
["[DNT] Phase Shift - Val - Ch3 Q03"] = {
1302097,
},
["Croak!"] = {
1302099,
},
["|cnIQ4:Nebulous Voidcore|h|R"] = {
1302116,
},
["[DNT] Check Totals"] = {
1302125,
},
["[DNT] Cleanse Corruption"] = {
1302126,
},
["Shy!"] = {
1302141,
1302146,
},
["[DNT] Spawn Health Pickup - 1"] = {
1302142,
},
["[DNT] Spawn Health Pickup - 2"] = {
1302143,
},
["[DNT] Cleansing Tracker Aura"] = {
1302148,
},
["Snacks!"] = {
1302149,
1302150,
1302159,
1302163,
},
["Hash'ey Away"] = {
1302155,
1302156,
},
["[DNT] Player Cleansing Tracker Hack"] = {
1302157,
},
["[DNT] Apply Cleansing Tracker to Players"] = {
1302162,
},
["[DNT] Player Wave Mult"] = {
1302169,
},
["[DNT] Player Cleansing Mult"] = {
1302171,
},
["Pickup"] = {
1302186,
},
["12.1 Delves - Ethereals02 - V04 - Ula'tek Poison Pool, Summoned, Electrified: Spawn [FX]"] = {
1302188,
},
["Placing Hydra Lure"] = {
1302234,
},
["Key to the Arcantina - KM Test [DNT]"] = {
1302235,
},
["Praying"] = {
1302243,
},
["Omnium Folio"] = {
1302265,
},
["Death Bringer"] = {
1302277,
},
["Torment's Surge"] = {
1302287,
1302289,
},
["Siphon the Weak"] = {
1302291,
1302292,
1302298,
1302299,
1302300,
},
["Set Target 31 [DNT]"] = {
1302313,
},
["Set Target 32 [DNT]"] = {
1302314,
},
["Set Target 33 [DNT]"] = {
1302315,
},
["Set Target 34 [DNT]"] = {
1302316,
},
["Set Zone 5 [DNT]"] = {
1302317,
},
["Voidweave"] = {
1302335,
},
["[DNT] Club Promoted"] = {
1302373,
},
["[DNT] Remove Auras from Vehicle"] = {
1302377,
},
["Visit the Tavern Under the Sea!"] = {
1302395,
1302396,
},
["Generic - Kneel (Dismount, breaks on movement/combat/damage, Channeled) [DNT]"] = {
1302483,
},
["Stygian Burst"] = {
1302487,
},
["We All Float"] = {
1302494,
},
["Ula'tek's Bond"] = {
1302504,
1302505,
1303189,
1303347,
},
["Valeera's Recounting"] = {
1302509,
1302678,
1302694,
1303229,
},
["[DNT] Wave Multiplier Hack Aura"] = {
1302512,
},
["[DNT] Cleansing Multiplier Hack Aura"] = {
1302515,
},
["Ethereal Darkness"] = {
1302519,
},
["Plague Froth Wave Protection"] = {
1302520,
},
["[DNT] Corruption Stacks Hack Aura"] = {
1302523,
},
["12.1 Delves - HexTrolls01 - V04 - Rune, Intro: Interact [no cast]"] = {
1302531,
},
["Gain Corruption"] = {
1302546,
},
["<DNT> 100"] = {
1302575,
},
["Virulent Mucus"] = {
1302686,
1303473,
},
["<DNT> 200"] = {
1302579,
},
["Accursed Poison"] = {
1303474,
},
["<DNT> 300"] = {
1302581,
},
["<DNT> 400"] = {
1302582,
},
["<DNT> 500"] = {
1302583,
},
["<DNT> 600"] = {
1302585,
},
["<DNT> 700"] = {
1302586,
},
["<DNT> 800"] = {
1302587,
},
["<DNT> 900"] = {
1302588,
},
["<DNT> 1000"] = {
1302589,
},
["Twilight Shroud"] = {
1302590,
1302592,
},
["Miasma Geyser"] = {
1302831,
1302840,
1303476,
},
["Plague of Corrosion"] = {
1303475,
},
["Vile Charge"] = {
1302619,
},
["Blessing of Ula'tek"] = {
1302646,
},
["Exit Story"] = {
1302647,
1302651,
1303434,
},
["[DNT]I See You"] = {
1302685,
},
["[DNT]Teleport Players To Self"] = {
1302688,
1302690,
},
["[DNT]Place Skull Right"] = {
1302713,
},
["[DNT]Place Skull Left"] = {
1302714,
},
["Destroy Door Cosmetic"] = {
1302755,
1302784,
},
["Rabid Fire"] = {
1302778,
},
["Ping Ofi [DNT]"] = {
1302786,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Spawn [FX]"] = {
1302789,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Interact"] = {
1302790,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: Summon (Hufton)"] = {
1302792,
},
["Putrid Traps"] = {
1302794,
1302795,
1302796,
},
["12.1 Delves - HexTrolls01 - V04 - Spellstorm Rift: FX"] = {
1302821,
},
["Loa Lockout"] = {
1302823,
},
["[DNT] Visible"] = {
1302830,
},
["[DNT]Fire Venom Orbs"] = {
1302839,
},
["Toxic Burn"] = {
1302842,
},
["[DNT] Apply Small Magnet"] = {
1302851,
},
["Loa Lockout: Halazzi"] = {
1302860,
},
["Loa Lockout: Akil'zon"] = {
1302861,
},
["Loa Lockout: Jan'alai"] = {
1302862,
},
["Loa Lockout: Nalorakk"] = {
1302863,
},
["Impaling Breach"] = {
1302872,
},
["Yah, Mule!"] = {
1302879,
},
["Venom Roar"] = {
1302884,
1302917,
},
["[DNT] Impotus Cage Despawn"] = {
1302889,
},
["[DNT] Swap Brazier Model to On"] = {
1302912,
},
["Igniting the Jan'alai Brazier"] = {
1302928,
1308381,
},
["Refulgent Bulwark"] = {
1302952,
},
["Writhewatcher"] = {
1302965,
},
["<DNT> - In warning trigger"] = {
1302967,
},
["Milk Venom"] = {
1302969,
1302981,
1302984,
},
["josh test"] = {
1302975,
},
["[DNT] Curse of the Isle - Cancel"] = {
1302977,
},
["Prey: Curse of the Isle"] = {
1302988,
},
["[DNT] Cosmetic - Eat Meat"] = {
1303025,
},
["Partaking"] = {
1303032,
},
["Push Loot - Treasure Picker [DNT]"] = {
1303035,
},
["[DNT] Dead Civilians"] = {
1303038,
},
["[DNT] Cosmetic - Drink"] = {
1303040,
},
["[DNT] Cosmetic - Right Arm, Head - Eat"] = {
1303041,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Spawn [Area Trigger + FX]"] = {
1303043,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Boss"] = {
1303046,
},
["Venomfall"] = {
1303047,
1303128,
1303442,
1305931,
1305934,
1305938,
1305940,
1306004,
},
["[DNT]Submerge"] = {
1303055,
},
["Jaktu's Curse"] = {
1303058,
},
["[DNT]Emerge"] = {
1303064,
},
["[DNT]Writhe Ready"] = {
1303068,
},
["The Imposter: Skip Stealth Gauntlet 02 [DNT]"] = {
1303076,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower Chest to Base"] = {
1303080,
},
["Spit out Rewards [DNT]"] = {
1303081,
},
["The Imposter: Skip Stealth Gauntlet 01 [DNT]"] = {
1303084,
},
["Ghostly Mixture [DNT]"] = {
1303088,
},
["Aerial Smash"] = {
1303101,
1303105,
1303108,
1303111,
1303115,
1303120,
},
["The Isle's Blessing"] = {
1303107,
},
["[DNT]Pedestal Stalker Highlight Left"] = {
1303127,
},
["Activating Class"] = {
1303137,
},
["[DNT]Pedestal Stalker Highlight Right"] = {
1303139,
},
["Stage 02 Ula'tek Rises"] = {
1303143,
},
["[DNT]Sarcophagus Checker"] = {
1303147,
},
["Vanish!"] = {
1303150,
1303152,
1303191,
1303213,
},
["[DNT] Val - Ch1 Q02 - Wave Combat Aura"] = {
1303158,
},
["[DNT] Power Bar Color"] = {
1303167,
1305045,
},
["Divine Radiance"] = {
1303168,
1303169,
1313963,
1314098,
1314099,
},
["Vantus Rune: Nek'zali, the Soulcoiler"] = {
1303172,
1303180,
},
["Vantus Rune: Entombed Sentinels"] = {
1303173,
1303181,
},
["Vantus Rune: Tortollan Explorers"] = {
1303174,
1303182,
},
["Vantus Rune: Vashnik"] = {
1303175,
1303183,
},
["Vantus Rune: Sszorak"] = {
1303176,
1303184,
},
["Vantus Rune: Vexhul & Ithraz"] = {
1303177,
1303185,
},
["Vantus Rune: Zul'jan"] = {
1303178,
1303186,
},
["Vantus Rune: Ula'tek"] = {
1303179,
1303187,
},
["Seek the Seeker by the Shore!"] = {
1303203,
1303206,
},
["Burning offering"] = {
1303221,
1303225,
},
["Mysterious Offering"] = {
1303259,
},
["Gilded Destruction"] = {
1303268,
1303283,
1303288,
},
["[DNT] Time Remaining"] = {
1303277,
},
["The Serpent's Path"] = {
1303279,
},
["[DNT] Timer Removal"] = {
1303281,
},
["Quickening Flow"] = {
1303284,
},
["Obscuring Mists"] = {
1303285,
},
["KC: Spoils"] = {
1303287,
},
["Serpentogenesis"] = {
1303330,
1311499,
1311500,
},
["Skullsplit"] = {
1303337,
1303342,
},
["Venomborne Boss Despawn [DNT]"] = {
1303341,
},
["[DNT] Cosmetic - Fishing"] = {
1303343,
},
["Soul Prison Cosmetic"] = {
1303349,
},
["[DNT] Clear Buffs"] = {
1303352,
},
["Searing Gold"] = {
1303372,
},
["Barbed Bulwark"] = {
1307346,
},
["[DNT]Hatchling Trigger Aura"] = {
1303384,
},
["[DNT]Hatchling Trigger Aura Right"] = {
1303387,
},
["[DNT]Hatchling Trigger Aura Left"] = {
1303390,
},
["Personal Best"] = {
1303395,
},
["Construction Window: Feasts"] = {
1303404,
},
["Defect: Weakened"] = {
1303410,
},
["Petrifying Sting"] = {
1305163,
},
["Back to the Beginning"] = {
1303438,
},
["Cozy Campfire"] = {
1303439,
},
["Venomous Slash"] = {
1303443,
},
["[DNT] Invisible Corruption Source - Spawn"] = {
1303462,
},
["[DNT] Test Transfer 01"] = {
1303463,
},
["[DNT] Invisible Corruption Source - Spread"] = {
1303466,
},
["Sanguine Rancor"] = {
1303479,
},
["Disgraceful Display"] = {
1303494,
},
["Brutal Stab"] = {
1303496,
},
["Spawn Panels"] = {
1303524,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Tower to Stake, Double Beam"] = {
1303527,
},
["Knockback Immune"] = {
1303536,
},
["Bouncy Mushrooms"] = {
1303546,
},
["Poison Portal"] = {
1303547,
},
["Shifting Blades"] = {
1303548,
},
["Aerospores"] = {
1303550,
},
["Shed Skin"] = {
1303601,
1303611,
1306480,
},
["Lightforge Hookshot"] = {
1303597,
},
["Manaforge Translocator Network"] = {
1303600,
},
["Portal Bridges"] = {
1303602,
},
["Rift Slippers"] = {
1303604,
},
["Technomancer Wares"] = {
1303605,
},
["[DNT] Maintain Summon: Pamphlet Vehicle"] = {
1303628,
1303629,
},
["The Briny Best of 'Em"] = {
1303630,
},
["Egg Grow and Glow"] = {
1303668,
},
["Venomous Birthling Cosmetic"] = {
1303675,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Boss, Double Beam"] = {
1303718,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Beam: Stake to Stake, Double Beam"] = {
1303723,
},
["[DNT] Venom Snare Channel"] = {
1303725,
},
["Cosmetic Healing Touch Effect (Self)"] = {
1303792,
},
["Cosmetic Healing Touch (Channel)"] = {
1303795,
},
["Carry Spears"] = {
1303818,
},
["[DNT] Fire Beam Channel"] = {
1303825,
},
["Hold Carving Knife"] = {
1303828,
},
["Toss up Dirt"] = {
1303831,
},
["[DNT] Frozen Anim Book Read, top only"] = {
1303855,
},
["[DNT] Lamenting Spirit Phasing"] = {
1303919,
},
["[DNT] Ghostly Shader"] = {
1303949,
},
["Savage Bellow"] = {
1303951,
},
["Agitated Bind"] = {
1303955,
},
["[DNT] Green Shader"] = {
1303970,
},
["Flag Fishing Daily Blocker [DNT"] = {
1303993,
},
["Venom Tornado"] = {
1303995,
},
["Flag Fishing Daily Blocker + Clear All Quests [DNT]"] = {
1304011,
},
["Ghastly Regeneration"] = {
1304498,
1311082,
},
["Mindsting"] = {
1304035,
},
["Unspeakable Horrors"] = {
1304044,
1304045,
},
["12.1 Delves - Ethereals02 - V04 - Energy, Stake: Energized FX"] = {
1304074,
},
["Pool Visual Aura"] = {
1304115,
},
["[DNT] Sit + Eat Fish"] = {
1304128,
},
["Light Channel"] = {
1304211,
},
["[DNT] Keep Players In Combat"] = {
1304214,
},
["[dnt] gardener loop - spade dig"] = {
1304218,
},
["[DNT] Grid Test Spell"] = {
1304283,
},
["Malignant Tumour Visual Aura"] = {
1304329,
},
["Noxious Shriek"] = {
1304373,
1304374,
},
["Bloodless Repudiation"] = {
1304378,
},
["Test Phase Transition Intermission 01 -> Stage 02"] = {
1304385,
},
["[DNT] Reset Totem Interacts Worldstate"] = {
1304476,
},
["[DNT]Serpent Ward Aura"] = {
1304486,
},
["[DNT]Blood Beam"] = {
1304501,
},
["Spawn Blocks"] = {
1304621,
1306001,
1307026,
},
["12.1 Delves - Ethereals02 - V04 - Boss: Step Begin"] = {
1304631,
},
["Coagulating"] = {
1304656,
},
["[DNT] Ancient Foe Slain"] = {
1304739,
},
["Urn Vehicle Visuals [DNT"] = {
1304742,
},
["Side 01"] = {
1304825,
1317236,
},
["Side 02"] = {
1304827,
},
["Seeping Stomp"] = {
1304839,
},
["Lob"] = {
1304841,
1304859,
1304920,
1304931,
1304932,
1304933,
1305115,
},
["Spectral Arena"] = {
1304852,
1306600,
},
["AI Brains - Attack 1H Breakable (DNT)"] = {
1304855,
},
["Spectral Gladiators"] = {
1304856,
},
["Hash'ey Submerge"] = {
1304891,
},
["Hash'ey Emerge"] = {
1304896,
},
["Possess Urn"] = {
1304919,
},
["Voidscar"] = {
1304949,
},
["Follow Leaf Trail (DNT)"] = {
1304958,
},
["Corroded Spirit"] = {
1305004,
1310494,
},
["Harnessing Corrosion"] = {
1305026,
},
["[DNT] Miniboss Door Locked FX"] = {
1305060,
},
["[DNT] Miniboss Door Unlocked FX"] = {
1305062,
},
["Lobbed Poison"] = {
1305068,
1307365,
},
["Spiritual Protection"] = {
1305071,
},
["Spectral Winds"] = {
1305075,
},
["Fae Fire"] = {
1329030,
},
["Broodmaster"] = {
1305084,
},
["Run of the Vaults"] = {
1305107,
},
["Slime Beckoning"] = {
1305120,
},
["Beaming with Pride"] = {
1305147,
},
["Briny"] = {
1305160,
},
["Coiled Blessing"] = {
1305165,
},
["Earthforged Blows"] = {
1305215,
},
["Amani Inspiration"] = {
1305218,
},
["Tectonic Strikes"] = {
1305223,
},
["Stomach Turner"] = {
1305224,
1305354,
1305378,
1305380,
},
["Tectonic Strike"] = {
1305225,
},
["[DNT]PTR Spotlight"] = {
1305298,
},
["[DNT]Dummy Despawn Ping"] = {
1305303,
},
["[DNT]Multiple Dummy Aura"] = {
1305326,
},
["[DNT]Place Skull Intro"] = {
1305345,
},
["Venom's Gift"] = {
1305348,
},
["12.1 Delves - TwilightsBlade02 - V02 - Crypt Door: Spawn [FX]"] = {
1305349,
},
["Arathi Kids Target 02"] = {
1305370,
},
["[DNT]Pedestal Stalker Highlight Intro"] = {
1305373,
},
["Devour Morsel"] = {
1305374,
},
["Devoured Strength"] = {
1305376,
},
["Corrosive Tempest"] = {
1305382,
1305383,
1305385,
1305386,
1305387,
1305404,
1305407,
},
["Undermining"] = {
1313472,
},
["[DNT]Poison Tornado"] = {
1305406,
},
["[DNT] Create Grant Vine Grip Trigger"] = {
1305423,
},
["Luminous Grace"] = {
1305428,
},
["Banish the Darkness"] = {
1305430,
},
["Poisoned Pace"] = {
1305440,
},
["Spiritwing Airlift"] = {
1305613,
},
["Hidden Death Proc"] = {
1305626,
},
["[DNT] Horizontal Jump Charge Vis"] = {
1305632,
},
["[DNT] Vertical Jump Charge Vis"] = {
1305636,
1305676,
},
["[DNT]Defeated Marker"] = {
1305652,
},
["Assist Call"] = {
1305655,
1305716,
},
["Unstable Venom Sacs"] = {
1305678,
1305710,
1305714,
1305717,
1305720,
},
["Cosmetic Destruction"] = {
1305681,
1305685,
},
["[DNT] Transform 12PM_Primitive_Defense_Hammer01"] = {
1305691,
},
["[DNT] Transform 12PH_Opulent_Candelabra02"] = {
1305693,
},
["[DNT] Transform 12BE_BloodElf_Lighting_Candle02"] = {
1305694,
},
["[DNT] Transform 12PH_Folk_Candelabra02"] = {
1305695,
},
["[DNT] Transform 12TR_Amani_Cooking_Pitcher01"] = {
1305696,
},
["Berserker Assist Teleport V2"] = {
1305707,
},
["Poisonous Platelets"] = {
1305741,
1305744,
},
["[DNT] Squirrel Charge"] = {
1305750,
1305751,
1305760,
},
["[DNT] Carry Squirrel Aura"] = {
1305780,
1305807,
},
["[DNT] Squirrel Toss"] = {
1305800,
1305809,
},
["[DNT] Squirrel Charge - Pick Up"] = {
1305813,
1305814,
1305815,
},
["[DNT] Force Visible"] = {
1305816,
},
["Bloody Descent"] = {
1305821,
1305825,
},
["Congealing Bolt"] = {
1305826,
1305832,
1307614,
},
["Snake Stomp"] = {
1305851,
1305852,
},
["[DNT] Roar"] = {
1305885,
1305886,
},
["AI Brain - Gnarldin - NPCs Interact: Initiator Behavior (Hufton)"] = {
1305892,
},
["AI Brain - Gnarldin - NPCs Interact - Ad on Aura: Talk and Talk (Hufton)"] = {
1305899,
},
["[DNT] Set Energy to 80"] = {
1305905,
},
["Whispers from De Other Side"] = {
1305910,
},
["AI Brain - Gnarldin - NPCs Interact - Initiator: Submerge and AI Advert"] = {
1305925,
},
["[DNT] Large Rock Interact [1]"] = {
1305929,
},
["[DNT] Soulcoil FX - Uncoiling"] = {
1305932,
},
["Blood-Starved Spawn"] = {
1305933,
},
["[DNT] Large Rock Interact [2]"] = {
1305935,
},
["Children of Ula'tek Banner"] = {
1305961,
},
["[DNT] Out of Combat AreaTrigger Aura"] = {
1305970,
},
["[DNT] Out of Combat Boulder Toss Periodic Aura"] = {
1305971,
},
["Oozing Goby"] = {
1305972,
1305984,
},
["Giggling Skull"] = {
1305973,
1305985,
},
["Grotesque Sturgeon"] = {
1305975,
1305986,
},
["Many-Eyed Flounder"] = {
1305976,
1305987,
},
["Nebulous Voidcores"] = {
1305977,
},
["Twin-Headed Snipefish"] = {
1305978,
1305988,
},
["Loathsome Anglerfish"] = {
1305979,
1305989,
},
["Sign of the Dragonflights"] = {
1305981,
},
["[DNT] Uncoiling"] = {
1306010,
},
["[DNT] Soul Transfer"] = {
1306012,
},
["test proc spell"] = {
1306018,
},
["[DNT] Pathway Visual"] = {
1306066,
},
["Drop Boulder"] = {
1306071,
1311720,
1311721,
},
["Savage Wingburst"] = {
1306074,
},
["Isolated Implosion"] = {
1309532,
},
["Title: Light's Faithful"] = {
1306123,
1307647,
},
["Upheaval Removal Ping"] = {
1306130,
},
["Constricted"] = {
1306132,
1306134,
},
["AI Brain - Gnarldin, Boar - SpellVisual: EmoteWork w/ Dust Cloud"] = {
1306163,
},
["[DNT] GI Message Cleansing Complete"] = {
1306176,
},
["Ping Ritual Bunny [DNT]"] = {
1306179,
},
["[DNT] Playing"] = {
1306184,
1306188,
1306189,
1306190,
1306191,
},
["Despawn Ritual Bunny Clone [DNT]"] = {
1306187,
},
["[DNT] Trigger Orweyna VO Encounter Fail"] = {
1306196,
},
["[DNT] Trigger Orweyna VO Player Killed"] = {
1306198,
},
["[DNT] Sounding"] = {
1306215,
1306238,
},
["Messy Eater"] = {
1306226,
1306227,
1306307,
1306330,
},
["Ejecting Decay"] = {
1306233,
1306244,
1306254,
},
["Not USED"] = {
1306236,
},
["[DNT] Find Walkable Pup - Perm"] = {
1306255,
},
["Summon Echo of Azta'rec"] = {
1306256,
},
["Kulzi's Grace"] = {
1306259,
1306260,
},
["Heavy Steps"] = {
1306278,
},
["New Poisons"] = {
1306290,
},
["Twisting Venom"] = {
1306298,
1306306,
},
["[DNT] Pong"] = {
1306296,
},
["[DNT] Doorway"] = {
1306302,
},
["[DNT] Bone Pile Boundary Trigger"] = {
1306313,
},
["Destroy Center Platform Eggs"] = {
1306334,
},
["[DNT] Talking - Stage 02"] = {
1306343,
},
["Nostand"] = {
1306348,
},
["Pondering"] = {
1306360,
},
["Possess Bowl"] = {
1306365,
},
["Bowl Vehicle Visuals [DNT"] = {
1306367,
},
["Spill"] = {
1306372,
},
["Spill [UNUSED]"] = {
1306377,
},
["Nascent Hunger"] = {
1306382,
1306383,
},
["Evolve"] = {
1311508,
},
["Completed Quest \"Prismatic Potential\""] = {
1306427,
},
["[DNT] Ghostly Visage"] = {
1306435,
},
["Possess Torch"] = {
1306436,
},
["Torch Vehicle Visuals [DNT"] = {
1306439,
},
["[DNT] Talking - Stage 03"] = {
1306479,
},
["[DNT] Talking - Stage 04"] = {
1306481,
},
["Hex: Dragonhawk"] = {
1306489,
1306491,
1307029,
},
["Collect Amani Forgemaster's Glaive"] = {
1306496,
},
["Collect Amani Forgemaster's Rack"] = {
1306497,
},
["Collect Enchanted Eversong Trout"] = {
1306500,
},
["Collect Coiled Amani Hookshot"] = {
1306501,
},
["Collect Fine Captain's Bottle"] = {
1306502,
},
["Collect Aetherlume Field Lamp"] = {
1306503,
},
["Collect Piercing Amani Lapis"] = {
1306504,
},
["Collect Stretched Snakeskin Rack"] = {
1306509,
},
["Collect Mounted Moby"] = {
1306510,
},
["Collect Tortollan Slingsack"] = {
1306512,
},
["[DNT] Increase Drumming"] = {
1306548,
},
["[DNT] Er'inye Quest Complete"] = {
1306552,
1306577,
},
["[DNT] Trigger Liadrin VO Ssscavenging"] = {
1306602,
},
["[DNT] Trigger Liadrin VO Fetid Roar"] = {
1306606,
},
["[DNT] Trigger Liadrin VO Regurgitate"] = {
1306612,
},
["[DNT] Trigger Liadrin VO Triple Shot"] = {
1306614,
},
["[DNT] Trigger Liadrin VO Encounter Failure"] = {
1306615,
},
["[DNT] Trigger Liadrin VO Encounter Success"] = {
1306616,
},
["[DNT] Trigger Liadrin VO Aggro"] = {
1306617,
},
["[DNT] Trigger Liadrin VO Player Killed"] = {
1306621,
},
["Perfected Guillotine"] = {
1306624,
},
["Purple Housing Dye"] = {
1306629,
},
["Venom-Cursed Fragment"] = {
1306630,
},
["12.1 Ulatek - L01 - Ground Pearl - Aura"] = {
1306633,
},
["Black Housing Dye"] = {
1306642,
},
["Serpent Defeated"] = {
1306643,
},
["[DNT]Zul'jan Transform"] = {
1306649,
},
["Naj'kula's Amulet"] = {
1306655,
},
["[DNT] Boss 2 Trash Event Boss Invisible Cosmetic"] = {
1306658,
},
["[DNT] Boss 2 Trash Event Count Defeated Snakes"] = {
1306659,
},
["Spinning Weapon VFX"] = {
1306670,
1306671,
},
["Wavecalling"] = {
1306673,
1306674,
1309613,
},
["Stomp Detector"] = {
1306688,
1310034,
1311983,
},
["Tortollan Ledger"] = {
1306716,
},
["[DNT]Mor'zahi Possession"] = {
1306741,
1306745,
},
["Malignant Totem"] = {
1306746,
1306818,
1306819,
1306820,
},
["[DNT]Iku Transform"] = {
1306747,
},
["[DNT]Cover Despawn"] = {
1306748,
1306752,
},
["[DNT] Increase Max Health"] = {
1306766,
1308849,
},
["Clutch Portal"] = {
1306774,
},
["Jump Charge to Point"] = {
1306782,
},
["[DNT]Beams To Coffins"] = {
1306791,
},
["Blue Housing Dye"] = {
1306796,
},
["Brown Housing Dye"] = {
1306797,
},
["Green Housing Dye"] = {
1306799,
},
["Orange Housing Dye"] = {
1306801,
},
["Red Housing Dye"] = {
1306802,
},
["White Housing Dye"] = {
1306803,
},
["Yellow Housing Dye"] = {
1306804,
},
["Halazzi's Seal"] = {
1306805,
1313741,
},
["Nalorakk's Seal"] = {
1306806,
1313739,
},
["[DNT] Punch Tree"] = {
1306807,
},
["Jan'alai's Seal"] = {
1306808,
1313724,
},
["[DNT]Mummy Spawning"] = {
1306809,
},
["Recovering Winds"] = {
1306823,
},
["Emerging Burst"] = {
1306830,
1306831,
},
["Unstable Void Energy"] = {
1306843,
},
["Shellraiser"] = {
1306848,
1306849,
1306850,
1306851,
},
["Toxic Beam"] = {
1306854,
1306855,
},
["Crash Out"] = {
1306861,
},
["Potion of Venomous Return"] = {
1306865,
},
["Void-Infested"] = {
1306868,
},
["Void Infestation"] = {
1306869,
1307016,
},
["Tattered Tortollan Scroll"] = {
1306870,
},
["[DNT]Player leave combat trigger"] = {
1306874,
},
["[DNT] Circle Aura"] = {
1306882,
},
["[DNT]Zul'jan Ritual"] = {
1306883,
},
["[DNT]Amani Sacrifice"] = {
1306884,
1306885,
},
["Goldshire"] = {
1306886,
},
["[DNT]Zul'jan Sacrifice Nova"] = {
1306887,
},
["Stage 02 End"] = {
1306904,
},
["Undercity"] = {
1306910,
1322545,
1322546,
},
["[DNT] Afflicted Soul Push Loot"] = {
1306917,
},
["[DNT] Tormented Soul Push Loot"] = {
1306918,
},
["[DNT] Drum Sound"] = {
1306921,
},
["[DNT] Earth Empower Beam to Shaman"] = {
1306986,
},
["Dark Summon"] = {
1306990,
},
["[DNT] Summon Secret Souvenir 26"] = {
1306995,
},
["Small Fish"] = {
1306999,
1307046,
},
["SWARMS!"] = {
1307010,
},
["[DNT] Masked"] = {
1307012,
},
["Aqir Elites"] = {
1307015,
},
["Web Weavers"] = {
1307017,
},
["[DNT]Orweyna Transform"] = {
1307034,
},
["Spirit Birth Effects"] = {
1307041,
},
["Big Wave"] = {
1307047,
1307048,
1307049,
},
["[DNT] Melee Damage Down"] = {
1307064,
},
["12.1 Delves - DevouringHost01 - V04 - Wave Shaman, Long Ramp, Right: Periodic"] = {
1307069,
},
["Plunder Weapons"] = {
1307085,
},
["Get Big"] = {
1307087,
1307092,
},
["Weight of Greed"] = {
1307091,
},
["[DNT] Stir Pot"] = {
1307094,
},
["Crushing Skies"] = {
1307102,
1307108,
1307142,
1307150,
},
["Grenade Toss"] = {
1307121,
1307126,
1307137,
1309741,
},
["Summon Cobras"] = {
1307122,
1307147,
},
["Predator's Alacrity"] = {
1307141,
},
["Unflappable"] = {
1307145,
},
["Jeytha Dummy 02 (DNT)"] = {
1307149,
},
["Labyrinth Seamless Transfer Screen Effect (DNT)"] = {
1307158,
},
["Turgid Texts"] = {
1307164,
},
["Fan of Fangs"] = {
1307169,
1307280,
},
["[DNT] Candle"] = {
1307219,
1307651,
},
["Cosmetic Holy Healing Touch Effect (Self)"] = {
1307249,
},
["Retributive Strike"] = {
1307281,
},
["Ley-zer Beam"] = {
1307422,
},
["Trigger Jeytha 02"] = {
1307355,
},
["GET IT OFF!"] = {
1307357,
},
["Just Scream"] = {
1307360,
},
["Killer Instincts"] = {
1307361,
},
["Web Weave"] = {
1307368,
},
["Leak"] = {
1307374,
1307378,
1307380,
1307381,
},
["Blisiterburst"] = {
1307376,
},
["[DNT] Ignited"] = {
1307377,
},
["Lighting Torch"] = {
1307379,
},
["Queue for The Heart of Ula'tek"] = {
1307382,
},
["[DNT] Taplist Participant Ping"] = {
1307413,
},
["[DNT] Nearby Players are Active"] = {
1307414,
1307415,
},
["All Paid Up"] = {
1307424,
},
["Ley Line"] = {
1307428,
},
["[DNT] Fare Paid - Hub"] = {
1307429,
},
["Fervid Onslaught"] = {
1307438,
1307539,
1307542,
1307550,
1312370,
1312371,
1312372,
1312374,
},
["Militant Phalanx"] = {
1307440,
1308807,
1320422,
1320468,
1320886,
},
["Hymn of the Undying"] = {
1307522,
1307525,
1307528,
},
["[DNT] Fare Paid - East"] = {
1307456,
},
["Achievement Enable"] = {
1307458,
},
["[DNT] Fare Paid - Center"] = {
1307459,
},
["Refine Crystalline Glass |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307462,
},
["Refine Dusk-Shrouded Stone |A:Professions-ChatIcon-Quality-12-Tier2:20:20|a"] = {
1307466,
},
["[DNT] Amani Windcaller Crouching"] = {
1307472,
},
["Thunder Stomper"] = {
1307476,
},
["[DNT] Spiritwalk Cosmetic Ping"] = {
1307477,
},
["12.1.5 Labyrinth - Breakable - Ice Wall - ZGS"] = {
1307495,
},
["Excising"] = {
1307498,
},
["Break Ice Wall"] = {
1307533,
},
["12.1 Delves - TwilightsBlade01 - V04 - Boss: Spawn [FX]"] = {
1307534,
},
["Burning Mask"] = {
1307545,
},
["Spirit Strikes"] = {
1307557,
1307563,
1307588,
1307595,
1307596,
},
["[DNT] Convert Water to Corruption"] = {
1307559,
},
["Soulcoil Barrier"] = {
1307650,
},
["Searing Spew"] = {
1307603,
},
["Twitching Eggs"] = {
1307633,
},
["[DNT]Kings' Rest Teleport To Entrance"] = {
1307634,
},
["Harmless"] = {
1307636,
},
["Nemesis Influence"] = {
1307638,
},
["Disruptive Influence"] = {
1307643,
1309811,
},
["(DNT) Vaults of Atal'Utek"] = {
1307645,
},
["Blade of the Blood Knight Matriarch"] = {
1307646,
},
["[DNT]Check encounter"] = {
1307648,
},
["AI Brain - Ula'tek, T3 - Spell Visual: Sleep"] = {
1307681,
},
["Skeleton Pirate Name Override [DNT]"] = {
1307682,
1307683,
1307684,
1307685,
1307686,
1307687,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Fish: Summon"] = {
1307688,
},
["12.1 Delves - TwilightsBlade01 - V04 - Oddball Ingredient, Banana: Summon"] = {
1307691,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Banana"] = {
1307692,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Throw Ingredient, Fish"] = {
1307695,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Fish"] = {
1307705,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Banana"] = {
1307706,
},
["[DNT] Play Music"] = {
1307744,
1308015,
1308016,
},
["12.1 Delves - TwilightsBlade01 - V04 - Cauldron: Missile, Poison"] = {
1307756,
},
["Arena Training Grounds"] = {
1307766,
},
["Push Actionset - Send Event [DNT"] = {
1307769,
},
["Sharp Axe Holster"] = {
1307775,
1307776,
},
["[DNT] Invisible Relocate"] = {
1307777,
1307783,
},
["Dark Transference"] = {
1307795,
},
["Jeytha Dummy 03 (DNT)"] = {
1307821,
},
["Venomous Hunt"] = {
1307823,
},
["Volatility Overflowing"] = {
1307833,
},
["Jeytha Dummy 04 (DNT)"] = {
1307844,
},
["Coiled Isle World Quests"] = {
1307877,
},
["Ritual Mishap"] = {
1307878,
},
["Tortollan Endeavor [DNT]"] = {
1307884,
},
["Kobold Endeavor [DNT]"] = {
1307886,
},
["[DNT] Uncoiling Energy - Rite Controller"] = {
1307898,
},
["Venomcursed Critical Strike"] = {
1317036,
},
["Murloc Plushie"] = {
1307929,
},
["Pass the Plushie"] = {
1307930,
1307932,
},
["Joy"] = {
1307933,
},
["Joyful"] = {
1307934,
},
["[DNT] Check Cultists"] = {
1307935,
},
["[DNT] Missed"] = {
1307937,
},
["[DNT] Cosmetic FX"] = {
1307938,
},
["Abdumati's Commendation"] = {
1308010,
},
["Slick and Slimy Gralstone"] = {
1308012,
},
["50-Lb Midnight Salmon"] = {
1308013,
},
["Rotting Voidfin"] = {
1308014,
},
["Mass Gestation"] = {
1308038,
},
["[DNT] Cursed Curios - Scenario Entry - Scourge"] = {
1308062,
},
["Massed Push"] = {
1308064,
1308078,
1320438,
},
["Jeytha Dummy 05 (DNT)"] = {
1308072,
},
["[DNT] Cursed Curios - Scenario Entry - Void"] = {
1308073,
},
["Jeytha Dummy 06 (DNT)"] = {
1308077,
},
["Aqir Burrowers"] = {
1308083,
},
["Summon Affixes (DNT)"] = {
1308086,
},
["[DNT] Cursed Curios - Scenario Entry - Nerubian"] = {
1308112,
},
["Repeatable Treasure - Cover Spell [DNT"] = {
1308115,
},
["[DNT] Screen Effect - Nerubians"] = {
1308119,
},
["Affix Decider"] = {
1308126,
},
["Test Fire Dest Cone"] = {
1308134,
},
["Test Fire Target Cone"] = {
1308135,
},
["Webbed Fiends"] = {
1308139,
},
["Jeytha Dummy 07 (DNT)"] = {
1308150,
},
["Dream Conduit"] = {
1308176,
},
["[DNT] Cursed Curios - Scenario Entry - Dragonkin"] = {
1308260,
},
["(DNT)"] = {
1308262,
},
["[DNT] Cursed Curios - Scenario Entry - Old Gods"] = {
1308274,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, A"] = {
1308305,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, B"] = {
1308306,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, C"] = {
1308307,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, D"] = {
1308308,
},
["Retaliatory Malice"] = {
1308311,
1308321,
},
["Ping Reset to Trapped Spirits on Boss Despawn [DNT]"] = {
1308312,
},
["Ping Reset to Trapped Thaze'ala on Boss Despawn [DNT]"] = {
1308313,
},
["Ping Reset to Dead Phase 1 Boss on Phase 2 Boss Despawn [DNT]"] = {
1308314,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Event"] = {
1308315,
},
["12.1 Delves - Fungarians03 - V04 - Burrows: Criteria Credit Backup, Periodic"] = {
1308316,
},
["[DNT] Destroy Water and Corruption"] = {
1308322,
},
["12.1 Delves - Fungarians03 - V04 - Altar, Dupe: Area Trigger, Periodic > Targeting > Missile"] = {
1308331,
},
["[DNT] Holiday - Outfit"] = {
1308347,
},
["Rouse the Brood"] = {
1308355,
},
["Blood Bishop"] = {
1308368,
1322480,
1329151,
},
["Phase-Lost Rustbolt Rocketpack"] = {
1308395,
},
["Cancel: Jetpack"] = {
1308408,
},
["[DNT]Zul'jan Jump Charge"] = {
1308428,
1308431,
1308436,
},
["Training Grounds Quest"] = {
1308434,
1308654,
},
["Listener"] = {
1308448,
1308653,
},
["12.1 Delves - All - Fungal Pharmacon, Spawner: Missile"] = {
1308498,
},
["[DNT] Amani Exile's Words"] = {
1308500,
},
["[DNT] Worn Tablet"] = {
1308501,
},
["[DNT] Abandoned Tablet"] = {
1308502,
},
["[DNT] Message in a Bottle"] = {
1308504,
},
["[DNT] Oily Black Stone"] = {
1308505,
},
["[DNT] Forum Rules"] = {
1308506,
},
["[DNT] Survival Journals"] = {
1308507,
},
["[DNT] Zandalari Logbook"] = {
1308508,
},
["[DNT] Profaned Plaque"] = {
1308509,
},
["Wild Guardian Spirit"] = {
1308522,
},
["[DNT] Ral'kala Treasure Table Push"] = {
1308525,
},
["Expelled Curse"] = {
1308538,
1308549,
},
["[DNT] Push Action Set Check"] = {
1308541,
1308545,
},
["The Carnage Pit"] = {
1308544,
},
["[DNT] Normal + Hard Unlock"] = {
1308554,
},
["Shadow Shard Sliver"] = {
1308745,
},
["Anim Replace - State_Ready1H"] = {
1308575,
},
["[DNT] Boss 2 Trash Creatures Stop Fighting WS"] = {
1308579,
},
["Uncoiled Wrath"] = {
1308583,
1308711,
},
["Potion of Liquid Undeath"] = {
1308590,
1308594,
},
["An Ancient Frost"] = {
1308598,
},
["[DNT] Eat Heart"] = {
1308606,
},
["Spawn Jewels"] = {
1308613,
},
["Warmth of Jan'alai"] = {
1308662,
},
["Eclipse Fragment"] = {
1308671,
1308672,
1308673,
1314849,
},
["Well Resting"] = {
1308719,
},
["Rootwrath Onslaught"] = {
1308737,
1308747,
},
["Raid Boss Immunity - Immunities Purges Effect"] = {
1308723,
},
["Threatened"] = {
1308724,
},
["Expel Curse"] = {
1308755,
},
["[DNT] Set Weekly Bit"] = {
1308759,
},
["[DNT]Zul'jan RP Completed Checker"] = {
1308774,
},
["[DNT] Scenario Entry Credit"] = {
1308776,
},
["[DNT] Scenario Entry Credit Aura"] = {
1308780,
},
["[DNT]Nek'zali Spawn Checker"] = {
1308783,
1308787,
},
["[DNT] Corruption Cancellation - Cover"] = {
1308795,
},
["Fiery Hexmask Familiar"] = {
1308804,
},
["Summon Fiery Hexmask Familiar"] = {
1308805,
},
["Overexerted"] = {
1308827,
},
["[DNT]Tortollans Spawn Checker"] = {
1308840,
},
["Exit Ghost Vehicle - Aura Check Cover Spell [DNT]"] = {
1308848,
},
["Blood Rain Clears"] = {
1308871,
},
["Null Gate"] = {
1308872,
1308873,
1308878,
1308879,
},
["Nullshards"] = {
1308880,
},
["[DNT] Death Teleport Checker"] = {
1308925,
},
["[DNT] Death Teleport - 1"] = {
1308926,
},
["Open Index of Anguish (DNT)"] = {
1308928,
},
["[DNT] Death Teleport - 2"] = {
1308932,
},
["[DNT] Decor Proxy"] = {
1308941,
},
["[DNT] Heart Beam"] = {
1308948,
1308950,
1308954,
},
["Frozen Hexmask Familiar"] = {
1308967,
1309122,
},
["Thundering Hexmask Familiar"] = {
1308968,
},
["Summon Thundering Hexmask Familiar"] = {
1308972,
},
["Summon Frozen Hexmask Familiar"] = {
1308981,
1309121,
},
["Frigid Winds of Atal'Utek"] = {
1308984,
},
["Inescapable Grasp"] = {
1309006,
1309008,
},
["Coaxing Slime"] = {
1309022,
},
["Purge Interrupt"] = {
1309065,
},
["[DNT] Cursed Curios - Get Status"] = {
1309084,
},
["[DNT] Cursed Sarcophagus Aura"] = {
1309087,
},
["[DNT] Curse Energy Deposit"] = {
1309095,
1309096,
},
["[DNT] Corruption Cancellation - 5"] = {
1309126,
},
["[DNT] Corruption Cancellation - 15"] = {
1309129,
},
["[DNT]Hidden Amani Spirit"] = {
1309130,
},
["[DNT] Corruption Cancellation - 25"] = {
1309131,
},
["[DNT] Corruption Cancellation - 35"] = {
1309132,
},
["[DNT] Corruption Cancellation - 45"] = {
1309133,
},
["[DNT] Corruption Cancellation - 55"] = {
1309134,
},
["[DNT] Corruption Cancellation - 65"] = {
1309136,
},
["[DNT] Corruption Cancellation - 75"] = {
1309137,
},
["Quest Generic - CoreFX Utility Stand Here - Quest Area Trigger [DNT]"] = {
1309138,
},
["Venomous Jeweler's Setting"] = {
1309156,
1309157,
1309160,
},
["[DNT] God Ray"] = {
1309155,
},
["Hint"] = {
1309167,
},
["[DNT] Cursed Energy Deposited"] = {
1309173,
},
["Caustic Secretion"] = {
1309174,
1309211,
1309218,
},
["Virulent Cyst"] = {
1309255,
},
["Quake Slam"] = {
1309260,
1309264,
},
["Ascendant Venomstone"] = {
1309282,
},
["Commander's Guard"] = {
1309284,
1309285,
1318214,
1318215,
1318218,
},
["Ascendant Venomforged"] = {
1309290,
1309291,
1309292,
},
["[DNT] Disable Culture Interacts"] = {
1309294,
},
["[DNT]Su'mekaya Comforted"] = {
1309299,
},
["[DNT] 12.1 Raid - Sound Squisher"] = {
1309306,
},
["[DNT]Rah'ven Comforted"] = {
1309307,
},
["[DNT]Babooi'jin Comforted"] = {
1309308,
},
["[DNT]Vola'ni Comforted"] = {
1309311,
},
["Reversal Charm"] = {
1309312,
},
["[DNT]Momo'jin Comforted"] = {
1309313,
},
["[DNT]Haka'li Comforted"] = {
1309314,
},
["[DNT]Jino'ka Comforted"] = {
1309316,
},
["[DNT]Kora'man Comforted"] = {
1309317,
},
["Swarmstorm"] = {
1309352,
1309361,
1309367,
},
["[DNT]B'faloh Comforted"] = {
1309362,
},
["[DNT] Portal Part 1"] = {
1309363,
},
["[DNT] Portal Part 2"] = {
1309370,
},
["[DNT] Portal Part 3"] = {
1309372,
},
["[DNT] Candle 2. Blue Flame"] = {
1309384,
},
["[DNT] Brewfest Serving Platter"] = {
1309386,
},
["Choke Snake"] = {
1309387,
},
["Tortollan Glasses [DNT]"] = {
1309392,
},
["Pirate Crew (Bandana, Blue) [DNT]"] = {
1309393,
},
["Tortollan Eyepatch [DNT]"] = {
1309396,
},
["Labyrinth's Journey EXP"] = {
1309409,
},
["[DNT] Torch 2. Blue Flame"] = {
1309411,
},
["[DNT] Reverse Frog Missile"] = {
1309417,
},
["[DNT] Frog Storm"] = {
1309419,
1309650,
},
["[DNT] Plinth 2. Blue Flame"] = {
1309424,
},
["[DNT] Use Charm Indicator"] = {
1309427,
},
["[DNT] Miniboss Totem Check For Achievement Aura"] = {
1309433,
},
["Nightmare I [DNT]"] = {
1309444,
},
["Hard I [DNT]"] = {
1309447,
},
["Nightmare II [DNT]"] = {
1309448,
},
["Hard II [DNT]"] = {
1309449,
},
["Nightmare III [DNT]"] = {
1309453,
},
["Hard III [DNT]"] = {
1309456,
},
["[DNT] Naga Boss - Entrance Spell 01 - Jump"] = {
1309458,
},
["Ascendant Venomstones"] = {
1309508,
},
["[DNT] Naga Boss - Entrance Spell 01 - Landing"] = {
1309510,
},
["[DNT] Naga Boss - Entrance Spell 02"] = {
1309516,
},
["Peculiar"] = {
1309519,
},
["[DNT] Devolving"] = {
1309537,
1309538,
1313161,
},
["[DNT] Naga Boss - Entrance Spell 03"] = {
1309542,
1309543,
},
["[DNT] Null Space Entry"] = {
1309560,
1309561,
},
["[DNT] Necro Beam Sky Pillar"] = {
1309626,
},
["Fish Cleanup"] = {
1309656,
},
["Summon Looming Mutagenitor - Sound Only"] = {
1309707,
},
["[DNT] Binding Snare"] = {
1309716,
},
["Virulent Mutation"] = {
1309738,
1309742,
1310544,
1310554,
1310555,
1312487,
1312496,
1312565,
},
["[DNT] Speach Blocker"] = {
1309743,
},
["Kneel and Hold Torch"] = {
1309750,
},
["Mutagenic Venom"] = {
1309758,
1309953,
1309956,
1309959,
1310498,
},
["Disturbing Remains"] = {
1309802,
1310094,
1310095,
},
["Ping Commander [DNT]"] = {
1309815,
},
["Push Loot - Corrosive Coin [DNT]"] = {
1309817,
},
["Blessed Victory [DNT]"] = {
1309825,
},
["Blessed Victory"] = {
1309826,
},
["Souvenir Support"] = {
1309839,
},
["Deadly Bolt"] = {
1309845,
1315058,
},
["Ping Er'inye [DNT]"] = {
1309859,
},
["Forestall the End"] = {
1309963,
},
["Ritual Reagent"] = {
1309910,
},
["Starvation Effigy FX"] = {
1309911,
},
["[DNT] Tokens"] = {
1309912,
},
["<DNT> Enter Follower Dungeon - Altar of Fangs"] = {
1309915,
},
["[DNT] [NYI] Consecutive Bounce Count"] = {
1309920,
},
["[DNT] Fungal Missile"] = {
1309921,
1309922,
},
["Guillotined"] = {
1309940,
1309944,
},
["[DNT] MawPowerTest"] = {
1309954,
},
["Cleaning Wax Spills"] = {
1309960,
},
["Wax Cleaned"] = {
1309961,
},
["[DNT] Ping Wax Sculptor: Cool Rock [cost: 1]"] = {
1309966,
},
["[DNT] Ping Wax Sculptor: Boot [cost: 1]"] = {
1309968,
},
["[DNT] Ping Wax Sculptor: Cooler Rock [cost: 1]"] = {
1309971,
},
["[DNT] Ping Wax Sculptor: Cheese [cost: 1]"] = {
1309972,
},
["[DNT] Ping Wax Sculptor: Goblet [cost: 1]"] = {
1309974,
},
["[DNT] Spirit Cosmetic"] = {
1309977,
1310223,
},
["Disturb Bones"] = {
1309983,
},
["Mutating Elixir"] = {
1310271,
},
["[DNT]Sarcophagus Room Door Open"] = {
1310016,
},
["Twisted Curse"] = {
1310017,
},
["Maddened Pursuit"] = {
1310019,
},
["[DNT]Assign Left Doors With Entry String ID"] = {
1310024,
},
["Relic Rupture"] = {
1310028,
1310031,
},
["Teleport (On Leave Combat)"] = {
1310035,
1310036,
1310037,
1310634,
1316834,
1316835,
},
["Teleport (On Encounter Success)"] = {
1310038,
1310039,
1310040,
},
["[DNT] Necro Fade"] = {
1310065,
},
["Call the Swarm"] = {
1310083,
},
["Player Check"] = {
1310091,
1310093,
},
["Feasted"] = {
1310096,
},
["Daakajin Health Trigger"] = {
1310108,
},
["Northern Amani Bulwark"] = {
1310125,
},
["Tracking Flare"] = {
1310127,
1310130,
},
["[DNT] Book Channel"] = {
1310135,
},
["Eastern Amani Outpost"] = {
1310136,
},
["[DNT] Cutscene Viewed"] = {
1310145,
},
["[DNT] Flightmaster Interact"] = {
1310172,
1310174,
1310175,
1310176,
1310177,
1310178,
},
["[DNT] Spirit Walk Cover"] = {
1310217,
},
["Altar of Corrosion"] = {
1310218,
},
["[DNT] Check Cursed Status"] = {
1310220,
},
["[DNT] Warm Hands"] = {
1310231,
},
["[DNT] Zul'jan Mod Scale"] = {
1310235,
},
["[DNT] Zul'jan Remove Mod Scale"] = {
1310237,
},
["Hiveborne Hearthstone Transform"] = {
1310241,
},
["[DNT] Read Book, Standing"] = {
1310246,
},
["Rapid Refreezing"] = {
1310248,
},
["Unfinished Mixture"] = {
1310259,
},
["[DNT] Herald Boss - Player Effects"] = {
1310273,
},
["[DNT] Herald Boss - Entrance Spell 01 - Boss Cast"] = {
1310279,
},
["[DNT] Herald Boss - Entrance Spell 02 - Boss Void Visual"] = {
1310298,
},
["Spawn Loot"] = {
1310312,
},
["The Vaults of Atal'Utek"] = {
1310359,
},
["Blood Debt"] = {
1310372,
},
["Repeatable Quests"] = {
1310375,
},
["[DNT] 12.1 - Housing - Endeavor - The Ringing Deeps - Teleport (REM)"] = {
1310379,
1313457,
1313458,
1313464,
1313465,
},
["Twisted Horror's Tendril"] = {
1310830,
},
["[DNT] Cleaning Supplies Acquired"] = {
1310419,
},
["Set Friendly"] = {
1310432,
},
["Vantus Rune: Nymrissa Wavecaller"] = {
1310437,
1310439,
},
["Spirit Burst [DNT]"] = {
1310464,
},
["[DNT] Channel Necromancy"] = {
1310465,
},
["Lesser Light of Jan'alai"] = {
1310471,
},
["[DNT] Enervating Chill Blocker"] = {
1310472,
},
["[DNT] Fear the Light"] = {
1310475,
},
["Reset Mannoroth Fight"] = {
1310545,
},
["Call of the Skardyn"] = {
1310549,
},
["[DNT] Cancel Eligible for Storytime"] = {
1310618,
},
["Send Event - Boon Missile"] = {
1310626,
},
["[DNT] Icy Ghost Aura"] = {
1310635,
},
["Training Grounds"] = {
1310637,
},
["[DNT] Spawn In Ice Block"] = {
1310664,
},
["Prepare Blood"] = {
1310665,
},
["Prepare Fire"] = {
1310670,
},
["Prepare Shadow"] = {
1310672,
},
["Icy Conscription"] = {
1310674,
1310682,
1310688,
},
["[DNT] Herald Boss - Entrance Spell 03 - Boss Essence Visual"] = {
1310685,
},
["Scout Team Seven Quiver"] = {
1310689,
},
["Malevolent Resonance"] = {
1310732,
1310733,
1310734,
},
["[DNT]Bronze Affix Block Marker"] = {
1310743,
},
["[DNT] Arrow Renderer"] = {
1310749,
},
["[DNT] Arrow"] = {
1310750,
},
["Heavy Slams"] = {
1310754,
1310755,
},
["Pick Up Jan'alai Tear"] = {
1310768,
},
["Carrying a Jan'alai Tear"] = {
1310771,
1327707,
},
["Tempest Rage"] = {
1310784,
},
["Crunchy Appetizer"] = {
1310824,
1310825,
},
["[DNT] Corrosive UI Test"] = {
1310896,
},
["Sumptuous Soup"] = {
1310952,
1310955,
},
["Tasty Blob"] = {
1310956,
1310957,
},
["Completed Quest - Venomstone Unlock"] = {
1310970,
},
["[DNT] AI - Advert - Aura - Start Chase"] = {
1310972,
},
["Jiggly Dessert"] = {
1310977,
1310978,
},
["Bear Loa Mask"] = {
1311005,
},
["Lynx Loa Mask"] = {
1311006,
},
["Dragonhawk Loa Mask"] = {
1311008,
},
["[DNT] Toss Ball"] = {
1311009,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Jump"] = {
1311013,
},
["[DNT] Herald Boss - Entrance Spell 06 - Boss Landing Finish"] = {
1311016,
},
["Cursed Fishing"] = {
1311030,
},
["[DNT] Malacrass Mask"] = {
1311036,
},
["Possess Hoji"] = {
1311066,
1311078,
},
["[DNT] I dropped you"] = {
1311076,
},
["Sharp Nail"] = {
1311136,
},
["[DNT] I dropped you 2.0"] = {
1311188,
},
["[DNT] Energy To Zero"] = {
1311538,
},
["Zul'jan"] = {
1311566,
},
["[DNT] Credit Visual Cover"] = {
1311577,
},
["[DNT] Credit Visual"] = {
1311578,
},
["[DNT] AI Controller"] = {
1311636,
},
["Torrential Surge"] = {
1311644,
},
["Summon Delve Altar"] = {
1311713,
},
["Disruption Orb"] = {
1311726,
},
["Dusting Hands"] = {
1311761,
},
["Curse of Cooperation"] = {
1311795,
1311798,
1311800,
},
["Mask Link Controller"] = {
1311796,
},
["Battle Manager"] = {
1311811,
1311813,
1311816,
},
["Ring of Blood"] = {
1311843,
1311861,
1311867,
1330825,
1330826,
1330827,
},
["Animate Butcher"] = {
1311846,
},
["[DNT] Birth"] = {
1311856,
1313987,
1313988,
1313989,
1313990,
1314006,
1314008,
1322690,
1322691,
1322692,
1322693,
1322694,
},
["[DNT] THIS IS A TEST"] = {
1311905,
},
["Enter The Venomous Abyss Raid Story Mode"] = {
1311939,
},
["[DNT]Targeting CD"] = {
1311959,
},
["Collect Tale of the First Warchief"] = {
1311972,
},
["[DNT] Exit Vehicle Teleport"] = {
1311990,
1311991,
},
["[DNT] Cancel Staff"] = {
1311993,
1311994,
1311995,
1311996,
},
["Stage 02 Completed"] = {
1312000,
},
["Random Doomscale Egg Dunk Emote"] = {
1312001,
},
["[DNT] Dust-Hands [Marker]"] = {
1312003,
},
["[DNT] Highlight Drop Icon"] = {
1312004,
},
["[DNT] Clear Dust-Hands [Marker]"] = {
1312005,
},
["[DNT] Cancel Force Visible"] = {
1312006,
},
["[DNT] Cancel Carry Auras"] = {
1312014,
},
["[DNT] Shielded by Darkness"] = {
1312023,
},
["Soul Roar"] = {
1312028,
},
["[DNT] Look At"] = {
1312029,
},
["[DNT] Look At - AIAdvert - Social - Conversation Advertise"] = {
1312058,
},
["Fire Cascade"] = {
1312068,
1312072,
1312073,
1312076,
1312077,
},
["First Transition"] = {
1312088,
1312094,
},
["[DNT] Wave Event bypass"] = {
1312100,
},
["Spiritveil"] = {
1312131,
},
["Override Mana Bar Color - Holy"] = {
1312135,
},
["[DNT] No More Spells"] = {
1312136,
},
["Explosive Acids"] = {
1312140,
1312141,
1312142,
},
["Awakening Slam"] = {
1312148,
},
["[DNT]Summon Half-Finished Mummy"] = {
1312147,
},
["[DNT] Shovel"] = {
1312239,
},
["[DNT] Lantern"] = {
1312247,
},
["Dummy Cast on Area Trigger Creator"] = {
1312263,
},
["[DNT] Lighting"] = {
1312265,
},
["[DNT] Break Stone"] = {
1312322,
1312323,
},
["[DNT]Hoji Whirlwind"] = {
1312349,
},
["[DNT]Hoji Roll"] = {
1312350,
},
["[DNT]Hoji Confused"] = {
1312351,
},
["[DNT] DEBUG"] = {
1312365,
},
["Divine Blades"] = {
1312383,
},
["Attack Stance"] = {
1312389,
},
["Purging the Vaults"] = {
1312393,
},
["Glitching Shield"] = {
1312409,
1317213,
1317215,
1317216,
},
["[DNT] Proximity Bubble"] = {
1312415,
},
["Overcharge Engine"] = {
1312418,
},
["Mask Follower"] = {
1312419,
1312422,
},
["[DNT] Shadow Tumor Lockout"] = {
1312421,
},
["Seismic Detonation"] = {
1312481,
1313484,
},
["Ultimate Infusion [PH]"] = {
1312426,
},
["Preparing Teleport"] = {
1312471,
1315411,
},
["[DNT] Teleport - 1a"] = {
1312494,
},
["[DNT] Teleport - 2a"] = {
1312497,
},
["[DNT] Teleport - 2b"] = {
1312498,
},
["[DNT] Teleport - 2c"] = {
1312499,
},
["[DNT] Teleport - 3a"] = {
1312500,
},
["[DNT] Teleport - 3b"] = {
1312501,
},
["[DNT] Teleport - 3c"] = {
1312502,
},
["[DNT] Teleport - 3d"] = {
1312503,
},
["[DNT] Teleport - 3e"] = {
1312504,
},
["[DNT] Wave Aimer"] = {
1312568,
},
["[DNT] Targeted"] = {
1312601,
},
["[DNT] Shadow Door"] = {
1312652,
},
["[DNT] Poison Door"] = {
1312654,
},
["[DNT] Absorb Souls"] = {
1312691,
1312703,
1312708,
1312711,
},
["[DNT] F Off Centaurs"] = {
1312742,
},
["[DNT] VFX Ghost Gas"] = {
1312750,
},
["[DNT] Beacon"] = {
1312831,
},
["[DNT] Use Reagent Indicator"] = {
1312837,
},
["[DNT] Reagent Applied"] = {
1312844,
},
["Soulgate"] = {
1312937,
},
["Looking at You"] = {
1312989,
},
["Rock Visual"] = {
1313032,
1313485,
},
["[DNT] No Spells After Fight"] = {
1313122,
},
["Dark Unity"] = {
1313123,
1313125,
1313126,
},
["Vindicaar Recall"] = {
1313124,
},
["[DNT] Venom Channel"] = {
1313132,
1313133,
1313134,
},
["Venomsealed"] = {
1313135,
},
["Ula'tek's Mark"] = {
1313213,
},
["[DNT] Vignette - Anise Bromel"] = {
1313214,
},
["[DNT] Vignette - Katarina Ovinya"] = {
1313215,
},
["[DNT] Cycle Scenario Propping"] = {
1313251,
},
["[DNT] Teach Flightpaths"] = {
1313285,
},
["Greenthistle Wood"] = {
1313323,
},
["Grove of the Night Court"] = {
1313325,
},
["Darkhaven"] = {
1313326,
1318344,
1318345,
},
["Greywake's Expedition"] = {
1313327,
},
["Chilling Frost"] = {
1313391,
1313395,
},
["Thinned Blood"] = {
1313422,
1314178,
1314273,
},
["[DNT] Fresh Meat Blood Decal"] = {
1313441,
},
["[DNT] Soloability Active"] = {
1313466,
},
["[DNT] VFX Ghost Gas Red"] = {
1313468,
},
["Drilling Charge"] = {
1313492,
1313498,
1313501,
1313581,
1313631,
1313634,
1313637,
1320759,
},
["Draenei Holo-Junction"] = {
1313520,
},
["Gleaming Lightforge"] = {
1313521,
},
["Eredath Artisan's Workbench"] = {
1313522,
},
["Decorative Lightweave Bolt"] = {
1313524,
},
["Shimmering Lightforged Canister"] = {
1313525,
},
["Hanging Argunite Lamp"] = {
1313526,
},
["Lightforged Recall Beacon"] = {
1313527,
},
["Wandering Nightmares"] = {
1313565,
},
["[DNT] Chop Wood"] = {
1313590,
},
["[DNT] Storyteller Idle"] = {
1313599,
1332147,
1332148,
1332149,
1332210,
},
["[DNT] Begin Storyteller Encounter"] = {
1313600,
},
["[DNT] Bar Sweep"] = {
1313635,
},
["Akil'zon's Talons"] = {
1313759,
1313761,
1319080,
1319081,
},
["Grievous Plague"] = {
1316099,
},
["[DNT] Intro Sequence"] = {
1313780,
},
["Magical Trash"] = {
1313800,
},
["Barrier Integrity"] = {
1313802,
},
["Drain Barrier"] = {
1313804,
},
["Spawn Ancient Keyper's Bag"] = {
1313829,
1313830,
},
["Lock and Key"] = {
1313845,
},
["Akil'zon's Swiftness"] = {
1313937,
},
["[DNT] Sack Hold"] = {
1313869,
},
["[DNT] Storyteller Dissolve"] = {
1313870,
1323576,
},
["[DNT] Carry Book Stack"] = {
1313872,
},
["[DNT] Necromancer Spawn"] = {
1313874,
1313942,
},
["Nalorakk's Ferocity"] = {
1313938,
},
["[DNT] Barrel Hold"] = {
1313877,
},
["[DNT] Dread Bolt"] = {
1313909,
},
["[DNT] set seat 1 - 01 AH"] = {
1313930,
},
["Fatigue Relief"] = {
1313931,
1313934,
},
["[DNT] Check and Set Passenger Type"] = {
1313933,
},
["[DNT] Necromancer Idle"] = {
1313976,
1314388,
},
["[DNT] set seat 1 - 02 Mailbox"] = {
1313999,
},
["[DNT] set seat 1 - 03 Vendor/Repair"] = {
1314000,
},
["[DNT] set seat 1 - 04 Transmog"] = {
1314001,
},
["[DNT] Plague Froth"] = {
1314155,
},
["[DNT] set seat 2 - 01 AH"] = {
1314268,
},
["[DNT] set seat 2 - 02 Mailbox"] = {
1314270,
},
["[DNT] set seat 2 - 03 Vendor/Repair"] = {
1314271,
},
["[DNT] set seat 2 - 04 Transmog"] = {
1314272,
},
["[DNT] Naga - Cosmetic Eating"] = {
1314275,
},
["[DNT] Radiance"] = {
1314276,
1314277,
},
["Burnt to Ash"] = {
1314283,
},
["[DNT] Dissolving"] = {
1314284,
},
["Spiritual Wind Conduit"] = {
1314332,
},
["Old Rope"] = {
1314334,
1314360,
},
["Malignant Empowerment"] = {
1314345,
},
["Spiritual Earth Conduit"] = {
1314346,
},
["Spiritual Mist Conduit"] = {
1314353,
},
["Halazzi's Shroud"] = {
1314390,
},
["[DNT] Bar Tend"] = {
1314385,
},
["Falco Strikes"] = {
1315100,
},
["Channelling"] = {
1314419,
},
["[DNT] Fountain Channeling"] = {
1314518,
1314521,
},
["[DNT] Mod Max Health 99%"] = {
1314595,
},
["[DNT] Look At - AI - Advert - Kid - Social - Conversation Advertise"] = {
1314706,
},
["[DNT] Kid - Conversation Aura"] = {
1314710,
},
["[DNT] Wander"] = {
1314711,
},
["[DNT] Ritual Summon"] = {
1314714,
1314746,
},
["[DNT] Big Shield"] = {
1314740,
},
["Unmoored Aggression"] = {
1314745,
1314751,
},
["[DNT] Den'Zara Death"] = {
1314757,
},
["Blessed Loa Armament"] = {
1314773,
1314812,
1314813,
1314814,
1314815,
1314816,
1314817,
1314818,
1314819,
1314820,
1314821,
},
["Mystified"] = {
1314781,
},
["Hardened Venom"] = {
1314837,
},
["[DNT] Teach Taxi Node"] = {
1314843,
},
["Loa-Spirit Conduits"] = {
1314910,
},
["Labyrinth Chambers"] = {
1314915,
},
["Kindo'jan"] = {
1314916,
1318593,
},
["Bloodied Enrage"] = {
1314932,
},
["Might of the Loa"] = {
1314933,
},
["Grace of the Loa"] = {
1314938,
},
["[DNT] Burrowing Charge Overflow Cosmetics"] = {
1314949,
},
["[DNT] Set Passenger Type Cooldown Seat 1"] = {
1314966,
},
["[DNT] Set Passenger Type Cooldown Seat 2"] = {
1314967,
},
["[DNT] Storyteller Transform"] = {
1314980,
1314981,
1323665,
1323784,
1323834,
1323835,
},
["Plague Eruption"] = {
1315049,
1315050,
},
["[DNT] Zzyg'ee"] = {
1315081,
},
["Ursine's Ironhide"] = {
1315094,
1315096,
},
["Eye of the Lynx"] = {
1315099,
},
["[DNT] Gloombomb"] = {
1315157,
},
["Consumed by Resentment"] = {
1315202,
},
["Glyph of Matriarch's Wings"] = {
1315210,
},
["Double Jump!"] = {
1315219,
},
["Interruptible Enemy Attacks"] = {
1315220,
},
["Press and Hold Casting"] = {
1315221,
},
["[DNT] Mansion Road - Shrine Storm"] = {
1315262,
},
["Concealed in Fog"] = {
1315266,
},
["Chaotic Frenzy"] = {
1315278,
1315279,
1315293,
},
["Anima-Powered Anvil"] = {
1315292,
},
["[DNT] Nightmare Visuals"] = {
1315306,
},
["[DNT] Hold Feed"] = {
1315324,
},
["[DNT] set seat 1 - 00 Empty"] = {
1315329,
},
["[DNT] set seat 2 - 00 Empty"] = {
1315331,
},
["Fae Moonbough Scroll"] = {
1315335,
},
["Shambling Phantasm"] = {
1315374,
},
["[DNT] Ardenweald Screen and Weather Controller Spell - Cast"] = {
1315379,
},
["[DNT] Screen Effect 000"] = {
1315390,
},
["[DNT] Mount"] = {
1315404,
},
["[DNT] Sprite - Talk Loop"] = {
1315407,
},
["[DNT] Drained Vessel"] = {
1315415,
},
["Quest Completed (DNT)"] = {
1315418,
},
["Nomad's Campfire Grill"] = {
1315426,
},
["[DNT] FlySleep"] = {
1315429,
},
["Overrun!"] = {
1315430,
1315431,
1315432,
},
["[DNT] Broken Vessel"] = {
1315434,
},
["[DNT] Dancing Vessel"] = {
1315438,
1315441,
1315454,
1328399,
},
["[DNT] Clone Summoner, Ghostly"] = {
1315442,
},
["Round Nomad's Cushion"] = {
1315445,
},
["Closed Vulpera Scroll"] = {
1315465,
},
["Nomad's Steel Forge"] = {
1315468,
},
["[DNT] Bomb Crate Ping"] = {
1315470,
},
["[DNT] Submerge - Emerge Loop"] = {
1315472,
},
["[DNT] Crucible - Void Shrine"] = {
1315477,
1315478,
1315724,
},
["Blasted!"] = {
1315489,
},
["[DNT] Bomb Crate Lit"] = {
1315499,
},
["[DNT] Clear Cosmetic Auras"] = {
1315522,
},
["[DNT] Crucible - Void Shrine Death"] = {
1315658,
},
["Summon Zah'ran"] = {
1315704,
},
["Soul Trial"] = {
1315721,
},
["Right Seat Swap Cooldown"] = {
1315743,
},
["Left Seat Swap Cooldown"] = {
1315745,
},
["Beloved Plush Doll"] = {
1315757,
},
["Spider Leap Intro"] = {
1315842,
},
["[DNT] Gnoll - Kicking Loop"] = {
1315860,
},
["<DNT> 12.0.7 Skip"] = {
1315888,
},
["[DNT] Hidden - Void Shrine"] = {
1315945,
1315951,
1316302,
1316309,
},
["Decree of Shadra"] = {
1315949,
1316401,
1316411,
1316419,
},
["[DNT] Spawn Visuals - Murloc"] = {
1316060,
},
["Guise of Misha"] = {
1316155,
},
["Guise of Huffer"] = {
1316156,
},
["[DNT] CustomSpell02 Shadow Channel"] = {
1316283,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Bear - Error"] = {
1316287,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Eagle - Error"] = {
1316292,
},
["[DNT] Drust Monster CustomSpell01"] = {
1316293,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - Lynx - Error"] = {
1316294,
},
["[DNT] 12.1.5 Labyrinth - Door - Loa Seal - DragonHawk - Error"] = {
1316295,
},
["[DNT] Abandon Vehicle and Teleport (AOC)"] = {
1316301,
},
["[DNT] Hidden Void Shrine"] = {
1316304,
},
["Levitating Lich Library"] = {
1316306,
},
["[DNT] Void Corpse"] = {
1316312,
},
["[DNT] Teleport to Lor'themar"] = {
1316321,
},
["Venthyr Alchemy Rack"] = {
1316323,
},
["[DNT] Play Drum"] = {
1316326,
},
["[DNT] Gnoll - Work"] = {
1316340,
},
["Aura of Authority"] = {
1316390,
},
["Paralytic Frost"] = {
1328989,
},
["Deliberation of Shadra"] = {
1316461,
},
["Interaction Test"] = {
1316468,
},
["[DNT] Decomposer Flier Channel"] = {
1316502,
},
["Holy Storm"] = {
1316505,
1316506,
1316507,
1316816,
},
["[DNT] Push Candy"] = {
1316525,
},
["[DNT] NAGA SHRINE - ACTIVATED"] = {
1316538,
1316691,
},
["[DNT] OLD GOD SHRINE - ACTIVATED"] = {
1316539,
1325215,
},
["[DNT] Decomposer Flier Self Channel"] = {
1316546,
},
["[DNT] Dream Visuals"] = {
1316593,
},
["Spawn In"] = {
1316603,
1316605,
1316607,
1316608,
},
["[DNT] Summon Mushroom Pad"] = {
1316628,
1316630,
1316684,
},
["[DNT] Storm Channel"] = {
1316629,
1325203,
},
["Explosive Restabilization"] = {
1318473,
},
["[DNT] Knock Up"] = {
1316738,
},
["Strands of Demise"] = {
1316742,
1316747,
1316750,
1316784,
},
["[DNT] Seasworn Ritual"] = {
1316789,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Error"] = {
1316817,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Area Trigger - Party Memebr - Error"] = {
1316819,
1320830,
},
["Divine Stomp"] = {
1316820,
},
["Wave of Conviction"] = {
1316859,
},
["[DNT] Kill Credit: Potion"] = {
1316845,
},
["[DNT] Idle Aura"] = {
1316856,
},
["[DNT] Area Trigger Visual Tester"] = {
1316874,
},
["[DNT] Blood Rain"] = {
1316944,
},
["[DNT] AreaTrigger Spell"] = {
1316948,
},
["[DNT] Hidden - Void Shrine - Complete (Void Missiles)"] = {
1316983,
},
["[DNT] Hidden - Void Shrine - Complete"] = {
1316987,
},
["Drust - Transform Invisible, Uninteractable on Periodic Trigger (DNT)"] = {
1317014,
},
["[DNT] Hidden - Void Shrine - Complete (Ringing Bell)"] = {
1317267,
1317277,
1318157,
1324910,
},
["[DNT] Puck - Dance"] = {
1317312,
1328269,
1329180,
},
["[DNT] Tales of Valor"] = {
1317325,
},
["[DNT] Outfitter Supplies"] = {
1317326,
1327005,
},
["[DNT] Lost Relic"] = {
1317327,
},
["Venerated Loa Armament"] = {
1317339,
1317340,
1317342,
1317343,
1317344,
1317345,
1317346,
1317347,
1317348,
1317349,
1317350,
},
["Arcanist's Research Board"] = {
1317428,
},
["Mythical Soul Fragment"] = {
1317439,
},
["Stalker Spear"] = {
1317449,
},
["[DNT] Death Checker"] = {
1317585,
},
["Heartsting"] = {
1317753,
},
["Despotic Justicar"] = {
1317764,
1328137,
},
["[DNT] Shoot Villager"] = {
1317872,
},
["[DNT] Cower"] = {
1317878,
},
["[DNT] Die"] = {
1317886,
},
["[DNT] Guard - Kul Tiran - Male"] = {
1317891,
},
["Mine All Mines"] = {
1317917,
1317928,
1317935,
1317937,
1317939,
},
["[DNT] Crier with Scroll"] = {
1317953,
},
["Righteous Path"] = {
1318021,
1320649,
1320881,
1320882,
},
["[DNT] Crusader Kneel"] = {
1318042,
},
["[DNT] Purifier Channel"] = {
1318044,
},
["[DNT] 12.1.5 Labyrinth - Sound Squisher"] = {
1318091,
1318375,
},
["[DNT] Fresh Meat Warning Aura"] = {
1318116,
},
["The Big Boom-Boom"] = {
1318122,
},
["[DNT] Void Shrine - On Enter"] = {
1318141,
1318170,
},
["[DNT] Beg - Looping"] = {
1318142,
},
["Boom-Stick"] = {
1318149,
},
["[DNT] Kill Commoner"] = {
1318152,
},
["[DNT] ArtMainLoop"] = {
1318156,
},
["[DNT] SkinningLoop"] = {
1318158,
},
["Darkskitter"] = {
1318195,
1318197,
},
["[DNT] 12.1.5 Labyrinth - GENERIC - Rewards - Quest - Chamber Completion Tracker"] = {
1318241,
},
["[DNT] Backup Despawn"] = {
1318266,
},
["[DNT] Backup Despawn Check Aura"] = {
1318267,
},
["[DNT] Fall Damage Preventer"] = {
1318291,
},
["Liadrin's Blessing of Protection"] = {
1318298,
},
["[DNT] Gargoyle Loop"] = {
1318354,
},
["[DNT] Ash Vampire Wall Cling"] = {
1318358,
},
["[DNT] March of the Damned"] = {
1318378,
1318387,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 1. Charge"] = {
1318381,
},
["[DND] In Your Neighborhood During Holiday - Hallow's End"] = {
1318383,
},
["[DNT] Jump Charge Backwards - 8y - Ash Vampire 2. Charge Finish"] = {
1318392,
},
["[DNT] Vampire Channel"] = {
1318399,
},
["Getting Ghost Gear"] = {
1318403,
},
["[DNT] Vampire Hover"] = {
1318405,
},
["Professions Sparks - Zone Aura: Data Cleanup [DNT]"] = {
1318413,
},
["Fabled Let Me Solo Him: Kindo'jan"] = {
1318449,
},
["[DNT] Invis Transform + Stun"] = {
1318451,
},
["[DNT] Jump Charge - Forward - Rat Explosion"] = {
1318452,
},
["The Arcanist"] = {
1318454,
1331604,
},
["The Outfitter"] = {
1318455,
1331586,
},
["[DNT] Giant Bat Eat"] = {
1318510,
},
["[DNT] Broom Deliveries - Customer"] = {
1318515,
},
["[DNT] Ultimate Controller"] = {
1318519,
1318546,
},
["[DNT] Vampire - Hold Skull"] = {
1318536,
},
["[DNT] Combat Controller"] = {
1318551,
},
["The Antiquarian"] = {
1318564,
1331608,
},
["The Scribe"] = {
1318577,
1331606,
},
["Aegis of the Blood Knights"] = {
1318606,
},
["Player Died"] = {
1318717,
},
["[DNT] Start Storyteller Conversation"] = {
1318736,
1318739,
},
["Spawns"] = {
1318749,
1318750,
1318751,
1318752,
},
["Heaving Assault"] = {
1318796,
},
["[DNT] Wave Event - Ping Spawned Creature"] = {
1318809,
},
["Custom Spawn - Frog"] = {
1318812,
1318845,
},
["Labyrinth Treasure Room"] = {
1318816,
1318821,
1318830,
1319772,
1319790,
1319880,
1320089,
1320599,
1320600,
1320601,
},
["Professions Sparks - Zone Aura: Delete Spark [DNT]"] = {
1318842,
},
["Custom Spawn - Spider"] = {
1318853,
1318854,
},
["[DNT] Conversation: Undead Defeated"] = {
1318862,
},
["Dread Fog"] = {
1318872,
1318873,
1318874,
1318876,
},
["[DNT] Cosmetic Phase Workers"] = {
1318968,
},
["[DNT] Cosmetic Phase Boss"] = {
1318974,
},
["[DNT] Cancel Cosmetic Worker Aura"] = {
1318988,
},
["[DNT] Ping: Run to Door"] = {
1318997,
},
["Blood Fletching"] = {
1319011,
1319015,
1319016,
},
["Hide sword [DNT]"] = {
1319018,
},
["Scarecrow Pepe"] = {
1319019,
},
["[DNT] Spider - Spray Web"] = {
1319059,
},
["[DNT] Leaving Neighborhood - Alliance"] = {
1319121,
},
["[DNT] Leaving Neighborhood - Horde"] = {
1319122,
},
["mc Labyrinth ScenarioCleanUp"] = {
1319139,
1319141,
},
["Play RTC [DNT]"] = {
1319186,
},
["Droning Vortex"] = {
1319192,
},
["[DNT] OJF - Override Geoset Visibility Test"] = {
1319194,
},
["Toxic Gunk"] = {
1319270,
},
["Vantus Rune: Kith'ix"] = {
1319284,
1319286,
},
["Claws of the Empire"] = {
1319285,
1319287,
},
["[DNT] Ghost Tank Interact"] = {
1319301,
},
["12.1.0 Acquisition Event - Winds of Mysterious Fortune - Daily Login"] = {
1319312,
},
["[DNT] Toad Sleep"] = {
1319372,
},
["[DNT] Negation"] = {
1319546,
},
["[DNT] Botani Nature Channel"] = {
1319556,
},
["[DNT] Fungarian Submerge"] = {
1319559,
},
["[DNT] Fungal Lasher Submerge"] = {
1319564,
},
["Restored Coffer Key Dummy"] = {
1319581,
},
["[DNT] 12.1.5 Labyrinth - Door - Final Boss Room - Kindo'jan Unlock"] = {
1319738,
},
["Labyrinth Soul Fragments"] = {
1319741,
},
["[DNT] Mass Death Touch"] = {
1319752,
},
["Hunting Hound"] = {
1319857,
},
["[DNT] Tortollan Souvenirs Cleanup"] = {
1319865,
},
["Archaic Amani Key"] = {
1319919,
},
["[DNT] Wave Event - Cam Shake"] = {
1319950,
},
["Return to Quillgrave"] = {
1319976,
1327201,
},
["<REUSE>"] = {
1319978,
},
["[DNT] Reverse Blood Beam"] = {
1320118,
},
["[DNT] Channel Storm"] = {
1320165,
},
["[DNT] Story Mode"] = {
1320233,
},
["[DNT] Conversation: Wrong Door"] = {
1320406,
1320435,
},
["[DNT] Credit: Soul Jar Scenario Complete"] = {
1320414,
},
["[DNT] Credit: Soul Jar Boss Scenario Complete"] = {
1320415,
},
["[DNT] Conversation: Disrupt Vilebranch"] = {
1320423,
},
["[DNT] Conversation: Soul Jars"] = {
1320424,
},
["[DNT] Conversation: Soul Jars Complete"] = {
1320427,
},
["[DNT] Ping: Transition to Spawn"] = {
1320442,
},
["The Merchant"] = {
1320449,
1331605,
},
["Quillgrave Artisans"] = {
1320450,
},
["[DNT] Seasworn Lantern"] = {
1320456,
},
["Targeting Enemies"] = {
1320481,
},
["Death and Resurrection"] = {
1320500,
},
["Experience and Leveling"] = {
1320502,
},
["[DNT] Ping: Den'zara Warning"] = {
1320506,
},
["[DNT] Conversation: Examine Effigy"] = {
1320507,
},
["[DNT] Move Target"] = {
1320515,
1320516,
1320517,
1320518,
1320519,
1320520,
1320521,
1320522,
1320524,
1320525,
},
["[DNT] Ultimate Cooldown Controller"] = {
1320539,
1320540,
1320542,
},
["Ultimate Ability"] = {
1320712,
},
["Drilling Charge [DNT]"] = {
1320740,
},
["Amani Tribe Voucher"] = {
1320744,
},
["Hara'ti Voucher"] = {
1320745,
},
["Silvermoon Court Voucher"] = {
1320747,
},
["Zul'jarra's Forces Voucher"] = {
1320749,
},
["[DNT] Prelit Visual"] = {
1320767,
},
["[DNT] Murloc Channel"] = {
1320838,
},
["Ghostly Spawn In [DNT]"] = {
1320841,
},
["Cancel Convo and Exit Scenario [DNT]"] = {
1320964,
},
["No More Bows"] = {
1320999,
},
["[DNT] Tentacle Face Channel"] = {
1321011,
},
["[DNT] Intro Step 01"] = {
1321012,
},
["[DNT] Intro - Final Wave"] = {
1321015,
},
["[DNT] Faceless One Channel"] = {
1321018,
},
["[DNT] Umbral Champion"] = {
1321028,
},
["[DNT] Area Clear"] = {
1321129,
},
["Spawner"] = {
1321729,
1321793,
1321799,
},
["[DNT] Remove Soulcatcher"] = {
1321736,
},
["[DNT] Shoot"] = {
1321837,
1321839,
1321840,
},
["Mobog Smash!"] = {
1321842,
1321872,
},
["Craggy Pine"] = {
1321852,
1321853,
1321856,
},
["[DNT] Thrall Personal Phase"] = {
1321939,
},
["[DNT] Wicker Man Channel"] = {
1321970,
},
["[DNT] Cancel Aura - Agitated Crystal"] = {
1321975,
},
["Blood Haze"] = {
1322042,
},
["[DNT] Bramble Cooldown"] = {
1322048,
},
["[DNT] Swipe Cooldown"] = {
1322098,
},
["[DNT] Exit Labyrinth"] = {
1322117,
},
["Steeped in Darkness"] = {
1322131,
},
["[DNT] Head Mason's Tablet"] = {
1322323,
},
["[DNT] Knock Up - Vertical"] = {
1322504,
},
["[DNT] Boss's Intimidation"] = {
1322575,
1322576,
},
["[DNT] Player Checker"] = {
1322647,
},
["[DNT] Vampire Bishop FX"] = {
1322671,
1323037,
},
["[DNT] Drust King Shield"] = {
1322701,
},
["[DNT] Vampire Bishop RP Actions"] = {
1322723,
1322827,
1328737,
},
["[DNT] Summon Li Li"] = {
1322737,
},
["[DNT] Floating Corpse"] = {
1322741,
1322811,
},
["[DNT] Vampire Bishop Progress RP"] = {
1322762,
},
["[DNT] Vampire Bishop Increment RP"] = {
1322763,
},
["Malignant Eruption"] = {
1322906,
1322910,
},
["[DNT] Nightmare King Shade"] = {
1322920,
},
["Siege Chop"] = {
1322976,
},
["[DNT] Kneeling Corpse"] = {
1323040,
},
["[DNT] Sound - Test - RTPC - Alternate Power Bar"] = {
1323215,
},
["[DNT] Vampire Bishop Boss Intro"] = {
1323288,
1323317,
1323348,
1330557,
},
["[DNT] Vampire Bishop Boss Ready Channel"] = {
1323403,
},
["[DNT] Suppress Speed Limit"] = {
1323443,
},
["Galeborne Echo"] = {
1323444,
},
["Galeborne Link"] = {
1323450,
1323453,
1324718,
},
["[DNT] Weather and Screen Effects - Phase 2"] = {
1323531,
},
["[DNT] Clear Fatigue"] = {
1323653,
},
["[DNT] Warlord Idle"] = {
1323681,
},
["[DNT] Antiquarian Spotlight"] = {
1323896,
},
["[DNT] NPC Spotlight"] = {
1323981,
},
["[DNT] Boneguard Idle"] = {
1324052,
},
["[DNT] Reveal Boneguard"] = {
1324057,
1324076,
},
["[DNT] Swamp Beast Dissolve Out"] = {
1324086,
1324089,
},
["[DNT] Reverse Drust Missile"] = {
1324091,
},
["[DNT] Reverse Drust Missiles"] = {
1324132,
},
["[DNT] Boneguard Summons"] = {
1324589,
1324590,
1329122,
},
["12.1.5 Labyrinth - Chamber 2a - Scenario B - Drop Soul Jars - TSH"] = {
1324613,
},
["Exclusion {DNT}"] = {
1324800,
},
["Rune of Empowerment"] = {
1324888,
},
["Rune of Critical Mass"] = {
1324904,
1325478,
},
["[DNT] Nightmare King Idle"] = {
1325098,
},
["Darkhaven Chapter"] = {
1325157,
},
["[DNT] Cancel Tracker"] = {
1325175,
},
["Tales of the Storyteller"] = {
1325221,
1325222,
1325223,
1325224,
},
["Greenthistle Chapter"] = {
1325242,
},
["Greywake Chapter"] = {
1325247,
},
["[DNT] Sound Cast - Sad"] = {
1325303,
},
["Directions"] = {
1325378,
1325584,
},
["[DNT] Ambiance"] = {
1325437,
1325684,
1325702,
1326200,
1326219,
},
["Music-Filled Reward"] = {
1325472,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - State"] = {
1325581,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event"] = {
1325591,
},
["Court of Night Chapter"] = {
1325621,
},
["[DNT] Wilds Witch Cosmetic - Crossroads Event - Appear"] = {
1325640,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - State"] = {
1325649,
},
["[DNT] Woods Witch Cosmetic - Crossroads Event - Appear"] = {
1325652,
},
["[DNT] Woods Witch Wisp - State"] = {
1325657,
},
["[DNT] Wilds  Witch Wisp - State"] = {
1325660,
},
["[DNT] Evening"] = {
1325694,
},
["Snow Fall"] = {
1325695,
},
["[DND] Parachute Delay"] = {
1325698,
},
["[DNT] Unnerving Fixation"] = {
1325706,
},
["Gifted by the Brigade"] = {
1325741,
},
["[DNT] Sound Cast - Thinking"] = {
1325778,
},
["[DNT] Sound Cast - Tired"] = {
1325780,
},
["[DNT] Wave Spawner Sounds"] = {
1325796,
},
["[DNT] Convert Bound Silver"] = {
1326133,
},
["Barrier Potion"] = {
1326211,
1331901,
},
["[DNT] Woods Witch - Arena FX"] = {
1326246,
1326254,
},
["[DNT] Woods Witch - Spotlight - Disable Aura"] = {
1326255,
},
["[DNT] Sound Cast - Annoyed"] = {
1326352,
},
["[DNT] Sound Cast - Giggle"] = {
1326353,
},
["[DNT] Nightmare Despawn"] = {
1326489,
1326491,
},
["[DNT] Dream Spawn"] = {
1326496,
},
["[DNT] Wilds Witch - Fake Boss Disappear"] = {
1326500,
},
["[DNT]A Slightly Damp Gift"] = {
1326518,
},
["[DNT] Wisp Aura"] = {
1326542,
},
["[DNT] Cosmetic Crow Circle"] = {
1326558,
},
["[DNT] Sound Cast - Confused"] = {
1326580,
},
["[DNT] Ducats"] = {
1326592,
1328687,
},
["[DNT] Wilds Witch - Spawn"] = {
1326631,
1326913,
1326920,
},
["[DNT] Recovered Stolen Present - Canceled"] = {
1326759,
},
["[DNT] Wilds Witch - Crow Circle"] = {
1326855,
1327607,
},
["[DNT] Rifle Visual"] = {
1326873,
},
["[DNT] Open Chest"] = {
1326932,
},
["[DNT] Channel Ducats"] = {
1326935,
},
["[DNT] Ducat Missile"] = {
1326936,
},
["[DNT] Channel Silver"] = {
1326937,
},
["[DNT] Silver Missile"] = {
1326938,
},
["[DNT] Supply Missile"] = {
1326940,
1327215,
},
["[DNT] Supply Object"] = {
1326941,
},
["[DNT] Tale Object"] = {
1326943,
},
["[DNT] Tale Missile"] = {
1326944,
1327214,
},
["[DNT] Relic Object"] = {
1326945,
},
["[DNT] Relic Missile"] = {
1326946,
1327218,
},
["[DNT] Player Create"] = {
1326948,
1326949,
1326950,
},
["[DNT] Scribe Currency"] = {
1327150,
},
["[DNT] Murder in a Row"] = {
1327151,
},
["[DNT] Antiquarian Currency"] = {
1327152,
},
["[DNT] Hide Object"] = {
1327293,
},
["The Fate of Quillgrave"] = {
1327486,
},
["[DNT] Teleport Finish"] = {
1327643,
},
["[DNT] Ignored By Targeting"] = {
1328378,
},
["[DNT] Crusader Boss Entrance FX"] = {
1328690,
},
["[DNT] Vampire Missile"] = {
1328743,
1330561,
},
["Roiling Brew"] = {
1328985,
1332154,
1332166,
1332167,
},
["[DNT] Boneguard Spotlight"] = {
1329138,
},
["Collect Felsoul Lair"] = {
1329320,
},
["[DNT] Level Up - Player Choice - Spell Visual"] = {
1329428,
},
["Fear of Spiders"] = {
1329771,
},
["Fear of Missing Teeth"] = {
1329773,
},
["(PH) Template Maw Power"] = {
1330014,
},
["Charged Draughts"] = {
1330028,
},
["Fortifying Mixtures"] = {
1330031,
},
["[DNT] Start Combat Music"] = {
1330088,
},
["[DNT] End Combat Music"] = {
1330089,
},
["Potion Count Tracker"] = {
1330107,
},
["Motivating Defense"] = {
1330134,
1330136,
},
["[DNT] Guarding Tree Tutorial - Dropped Present"] = {
1330877,
},
["[DNT] Bird Taxi"] = {
1330910,
1330915,
},
["[DNT] Asked How to Help"] = {
1330978,
},
["Vampiric Focus"] = {
1331078,
},
["Vampiric Retribution"] = {
1331080,
},
["Torrential Blood"] = {
1331263,
1331266,
1331274,
},
["[DNT] Delayed Aura Cancel"] = {
1331281,
},
["Fae Fog"] = {
1331313,
1331342,
1331371,
1331372,
},
["Fae Libations"] = {
1331344,
},
["Portal to Z5"] = {
1331355,
},
["Fae Warding"] = {
1331361,
},
["Revitalizing Fog"] = {
1331367,
1331368,
},
["Pervasive Fog"] = {
1331432,
},
["Corrosive Fog"] = {
1331461,
1331462,
},
["Lost in the Fog"] = {
1331468,
1331470,
},
["Eldritch Slam"] = {
1331562,
1331571,
1331579,
},
["Eldritch Vitality"] = {
1331589,
},
["Focus Orb"] = {
1331600,
1331603,
},
["[DNT] Heart Beat Controller Aura"] = {
1331614,
},
["[DNT] Portal Controller - Selected Portals - Save as Points"] = {
1331626,
},
["Eldritch Focus"] = {
1331714,
},
["Frenzied Slam"] = {
1331731,
1331732,
},
["Unlocked Potential"] = {
1331772,
1333366,
},
["[DNT] Event Tutorial Black Out"] = {
1331784,
},
["Dread Tremors"] = {
1331800,
1331802,
},
["[DNT] Sheathe"] = {
1332074,
1332075,
},
["[DNT] Cancel Tutorial Spell Highlights - Attacks"] = {
1332173,
},
["[DNT] Spell Tutorial Highlight Aura"] = {
1332177,
1332178,
1332181,
1332182,
1332183,
1332184,
1332217,
1332220,
1332221,
1332228,
1332230,
1332231,
},
["[DNT] Tutorial Highlight Spells - Basic Attacks"] = {
1332185,
},
["[DNT] Tutorial Highlight Spells - Spell 04"] = {
1332214,
},
["[DNT] Tutorial Highlight Spells - Spell 07"] = {
1332227,
},
["Gather Souls"] = {
1332607,
},
["[DNT] Beckon Periodic"] = {
1333093,
},
["Quickening Pulse"] = {
1333213,
1333217,
},
["[DNT] The Heart - Supressed Aura"] = {
1333315,
},
["Worldsoul Commune"] = {
1302254,
},
["Worldsoul Flash"] = {
1302263,
},
["Collect Full_Layout_Rugged_Prn room"] = {
1294676,
},
["Collect Full_Layout_Prefab_S room"] = {
1294710,
},
["Conjure Tidesworn Augment Rune"] = {
1295330,
},
["[DND] Conjure Tidesworn Augment Rune"] = {
1295341,
},
["Ice Hole"] = {
1294446,
},
["Ice Hole Fishing"] = {
1294463,
},
["[DNT] Shen'dorei Windwell"] = {
1313400,
},
["Gore Covered"] = {
1315935,
},
["Fed Well"] = {
1320490,
1320491,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
