local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Desperate Assault"] = {
353139,
},
["[DNT] Final Battle"] = {
353140,
},
["Summon: Bonesmith Heirmir [DNT]"] = {
353142,
},
["Shoplifter"] = {
353145,
353146,
353164,
353165,
353168,
353169,
353170,
353208,
355430,
355431,
},
["Maintain: Bonesmith Heirmir [DNT]"] = {
353148,
},
["Realignment: Clockwise"] = {
353149,
358123,
},
["Realignment: Counterclockwise"] = {
353150,
},
["[DNT] Vehicle Record"] = {
353152,
},
["Summon: Lord Herne [DNT]"] = {
353153,
},
["Maintain: Lord Herne [DNT]"] = {
353154,
},
["Summon: Margrave Sin'dane [DNT]"] = {
353156,
},
["Maintain: Margrave Sin'dane [DNT]"] = {
353157,
},
["Summon: Thiernax [DNT]"] = {
353158,
},
["Maintain: Thiernax [DNT]"] = {
353159,
},
["Fate Fragment"] = {
353160,
353162,
353179,
353182,
353507,
},
["[DNT] Summon Rune - Orange"] = {
353161,
},
["[DNT] Summon Plaguey"] = {
353163,
353166,
},
["Evoker"] = {
353167,
462075,
},
["Hunting with Huln"] = {
353171,
353172,
},
["Reached Boss Area [DNT]"] = {
353173,
359129,
},
["Stygian Fog"] = {
353174,
353175,
353183,
355595,
356653,
},
["Boss Killed [DNT]"] = {
353177,
},
["Remove All Guardians [DNT]"] = {
353180,
},
["Peace Weaver"] = {
353181,
353331,
},
["Archivist Ritual Position [DNT]"] = {
353185,
},
["Command Plaguey"] = {
353186,
},
["Plaguey Pet"] = {
353187,
},
["Attune the Lodestaff"] = {
353188,
},
["Infect"] = {
353189,
360590,
},
["Ritual Participation [DNT]"] = {
353190,
374745,
391223,
},
["Extemporaneous Fate"] = {
353193,
353194,
353195,
},
["Warmonger Shackle Upper Right"] = {
353199,
},
["Cosmetic Chain Trigger"] = {
353200,
353437,
353438,
353439,
},
["Distracting Illusion"] = {
353201,
},
["Lil'Abom"] = {
353204,
},
["Empowering the Lodestaff, NPC [DNT]"] = {
353205,
},
["Lil' Abom"] = {
353206,
},
["Empowering the Lodestaff, NPC - Large [DNT]"] = {
353207,
},
["Empowering the Lodestaff Cancel"] = {
353212,
},
["Broker Carry Box Aura"] = {
353213,
},
["The True Maw Walker"] = {
353214,
},
["[DNT] Summon Rune - Yellow"] = {
353216,
},
["[DNT] Summon Rune - Blue"] = {
353217,
},
["[DNT] Summon Rune - Purple"] = {
353218,
},
["Drum Beat"] = {
353221,
},
["[DNT] Kill Credit: Infected"] = {
353222,
},
["Faerie Bombardment"] = {
353228,
},
["Infused Etherwyrm"] = {
353230,
},
["Cosmetic - Sit (WASit02) - RZN"] = {
353235,
},
["Read Book Credit [DNT]"] = {
353239,
353240,
353241,
353246,
},
["[DNT] Korthia - Sound Squisher"] = {
353249,
},
["[DNT] Weakened"] = {
353250,
},
["[DNT] Already Infected"] = {
353251,
},
["Dashcla's Mighty Anvil"] = {
353253,
355854,
},
["Controlling Aquilon"] = {
353257,
},
["Rally the Troops (DNT)"] = {
353258,
},
["[DNT] Teleport: Broker Camp"] = {
353261,
},
["Permitted Communication Field"] = {
353262,
353340,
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
["Book Trap!"] = {
353267,
353268,
353320,
353471,
},
["Permitted Communication"] = {
353269,
},
["Blocker Aura: No Watchers [DNT]"] = {
353271,
},
["Tal-Galan's Trial"] = {
353274,
353275,
353282,
},
["Purging Protocol Pulse Visual"] = {
353276,
},
["[DNT] RTC Bastion"] = {
353277,
},
["Teleport Hub"] = {
353278,
},
["Anima Dispersal"] = {
353281,
},
["Necrolord's Blessing"] = {
353287,
},
["Purifying Burst"] = {
353312,
1253638,
},
["Peaceweaver"] = {
353313,
353319,
},
["[DNT] Summon: Mawsworn"] = {
353318,
},
["Sharp Eyed"] = {
353321,
353322,
353323,
353376,
353377,
353399,
353482,
353483,
353484,
353485,
353486,
353488,
353497,
353522,
353524,
353533,
353537,
353538,
355075,
355083,
355084,
355086,
355088,
355091,
355092,
355093,
},
["Snail Stomp"] = {
353324,
353326,
},
["Soul Ruin"] = {
353328,
},
["Moonberry's Trick: Snail"] = {
353333,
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
["[DNT] Chaineling"] = {
353336,
353342,
353370,
},
["Runic Trap"] = {
353348,
},
["Trap rp [KRB]"] = {
353351,
},
["Reinforcement Gates"] = {
353355,
},
["Arcane Dream"] = {
353360,
},
["Kill Credit: Use Wand [DNT]"] = {
353363,
},
["Reinforcements [DNT]"] = {
353369,
},
["Reassure"] = {
353371,
353479,
353541,
355862,
},
["Quest Complete: Tormentor"] = {
353372,
},
["Sly"] = {
353373,
353374,
353450,
},
["Anima Extrapolation"] = {
353378,
},
["Effusive Power"] = {
353379,
353382,
353383,
353384,
},
["Kill Credit: Treasure"] = {
353380,
360789,
365820,
},
["Dark Impact"] = {
353386,
},
["Remove Gauntlet"] = {
353387,
},
["Fatespawn Anomaly"] = {
353388,
353512,
},
["Remove Rattlecage"] = {
353389,
},
["Eye of the Jailer Summons (DNT)"] = {
353391,
353392,
353393,
},
["Eye of the Jailer Blast"] = {
353394,
353395,
},
["Residual Blast"] = {
353396,
353397,
353403,
353404,
},
["Anomalous Blast"] = {
353398,
},
["Eye of the Jailer Channel"] = {
353401,
},
["Summon Interactable Aquilon"] = {
353405,
353407,
},
["Summon: Guard [DNT]"] = {
353408,
},
["Maintain: Guard [DNT]"] = {
353409,
},
["Interrogation Tactics"] = {
353411,
355145,
},
["Boss Summon"] = {
353412,
},
["Riven Debris"] = {
353413,
},
["Security Measure"] = {
353424,
},
["Burden of Destiny"] = {
353431,
353432,
353433,
353434,
353516,
353927,
353928,
354889,
356733,
356734,
},
["Overwhelming Burden"] = {
353435,
353436,
},
["Timeless Mechanical Dragonling"] = {
353442,
},
["Burning Desecration"] = {
353443,
353444,
},
["Abomination's Frenzy"] = {
353447,
353546,
364754,
},
["Copperback Etherwyrm"] = {
353451,
},
["Cancel Auras By Label (DNT)"] = {
353454,
353494,
354525,
354563,
354567,
357468,
},
["Transform Empowered Mawsworn Shackler"] = {
353455,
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
["[DNT] Uther Corrupted"] = {
353459,
},
["Gurgl"] = {
353460,
},
["Cancel Convo (DNT)"] = {
353461,
354509,
354523,
371262,
397506,
410370,
438648,
438649,
438650,
438652,
},
["Cancel Transform Empowered Mawsworn Soulwarden"] = {
353462,
},
["Template Trinket Proc Trigger"] = {
353463,
},
["Animaflow Teleporter Link"] = {
353465,
},
["Sadistic Glee"] = {
353466,
357588,
358095,
359168,
},
["Acid Trap"] = {
353467,
1265551,
},
["Acid Book Trap!"] = {
353469,
353470,
},
["Template [DNT]"] = {
353473,
390484,
},
["[DNT] Ping Dests"] = {
353476,
},
["Blocker Aura: No Hint Conversation [DNT]"] = {
353478,
},
["Nova Burn"] = {
353481,
},
["In Darkness [DNT]"] = {
353487,
369760,
369761,
369764,
369766,
},
["Forbidden Necromantic Tome"] = {
353492,
356351,
},
["<DNT> Kel'Thuzad Mage Cheat Death"] = {
353495,
},
["Cancel Hunting with Huln"] = {
353500,
},
["Cosmetic Maw Missile"] = {
353505,
},
["Banshee's Lament"] = {
353511,
},
["Summon: Cradle [DNT]"] = {
353520,
},
["Thiernax's Rescue Mission"] = {
353521,
},
["Delivering Druid Spirits"] = {
353523,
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
["Bring Me an Iron Golem"] = {
353534,
356422,
356426,
356430,
},
["Fail Conversation Trigger"] = {
353536,
353539,
353563,
353564,
353565,
},
["Rescue Spirit"] = {
353543,
},
["Port to Korthia"] = {
353544,
},
["Hatched"] = {
353550,
372488,
1302252,
},
["Summon Defiance Tyrant"] = {
353551,
353552,
353626,
},
["Infuse Defiance"] = {
353554,
353562,
},
["Disadvantage"] = {
353567,
},
["Invasive Buzzer"] = {
353569,
},
["Amaranthine Stinger"] = {
353570,
},
["NAME"] = {
353571,
},
["Summon: Alpaca [DNT]"] = {
353572,
},
["Guardian of the Lost"] = {
353575,
},
["Summon: Cat [DNT]"] = {
353579,
},
["Summon: Corgi [DNT]"] = {
353580,
},
["Summon: Frog [DNT]"] = {
353581,
},
["Panic Portal"] = {
353582,
355819,
},
["Ride Cradle [DNT]"] = {
353585,
},
["Waiting for Cradle [DNT]"] = {
353586,
},
["Hook Swipe (Ride Vehicle)"] = {
353593,
},
["Send to Thiernax"] = {
353597,
},
["Ping Druid Spirits (Despawn) [DNT]"] = {
353598,
},
["Cancel Ethereal Cloak (DNT)"] = {
353599,
},
["Diviner's Probe"] = {
353603,
353604,
353605,
},
["Blind the Eye"] = {
353606,
},
["Cleanup Spawns [DNT]"] = {
353612,
},
["Q03 - Quest Complete [DNT]"] = {
353613,
},
["Guard Stand 2/Ready 2HL"] = {
353615,
},
["Surging Orb 1"] = {
353616,
},
["Destroy Orb"] = {
353619,
},
["Insect Plague"] = {
353621,
353633,
},
["Surging Orb 2"] = {
353623,
},
["Surging Orb 3"] = {
353624,
},
["Ping Druid Spirits (Kill Credit) [DNT]"] = {
353625,
},
["Queue Jump"] = {
353634,
},
["Portal Test (DNT)"] = {
353637,
},
["Grappling Gauntlet"] = {
353638,
},
["Irongrasp"] = {
353639,
},
["Mawsworn Missile (DNT)"] = {
353641,
},
["Invigorating Field"] = {
353642,
354175,
},
["Golden Eye"] = {
353644,
},
["Chompy"] = {
353645,
},
["Collapsing Star Knockback"] = {
353647,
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
["Impelling Bolt"] = {
353667,
353669,
},
["[DNT] Guardian Stance"] = {
353670,
},
["Maw Beam [TBD / DNT]"] = {
353677,
353718,
},
["Reforging"] = {
353683,
354232,
367365,
367366,
367367,
474698,
},
["Playtesting"] = {
353684,
354763,
354771,
365113,
367370,
367371,
377644,
381494,
381495,
381502,
381503,
381504,
388389,
388914,
404579,
427286,
},
["Unstable Accretion"] = {
353685,
353693,
353696,
354966,
},
["Empowered Broker Weather Change"] = {
353689,
356452,
},
["Worthy Check [DNT]"] = {
353698,
},
["Throw Ingredient (DNT)"] = {
353700,
1221262,
1253292,
},
["Power Override/Max"] = {
353702,
353776,
},
["[DNT] Visual Only"] = {
353704,
357432,
},
["Rowdy"] = {
353706,
383765,
},
["[DNT] Leap"] = {
353707,
413611,
413644,
447281,
455267,
},
["Hunting Mawsworn: Spawn Attackers [DNT]"] = {
353712,
},
["Lava Flecks"] = {
353713,
},
["Hunted by Droman Aliothe"] = {
353717,
},
["Sanguine Extraction"] = {
353721,
353727,
353728,
353734,
353735,
353738,
353739,
353742,
},
["Blocker Aura: No Droman Aura [DNT]"] = {
353722,
},
["Doom Lash"] = {
353724,
},
["Summon Doom Conduit"] = {
353730,
353751,
},
["Reinforced: Doom Conduits"] = {
353736,
353757,
363207,
},
["Vault Anima Tracking"] = {
353737,
},
["Cries of Anguish"] = {
353741,
353752,
353754,
},
["Oribos Assault (DNT)"] = {
353750,
},
["Carrying Ilskahorn (DNT)"] = {
353755,
},
["Leeching Cleave"] = {
353763,
},
["Kael'thas & Vashj Banter 001"] = {
353766,
353789,
},
["Kael'thas & Vashj Banter 002"] = {
353767,
},
["Kael'thas & Vashj Banter 003"] = {
353768,
353804,
},
["Kael'thas & Vashj Banter 004"] = {
353771,
},
["[DNT] Conduit Cleanup"] = {
353774,
},
["[DNT] Kill Credit: Place Soul Shard"] = {
353775,
},
["Energizing Effigy"] = {
353784,
353785,
},
["Cancel Carrying Ilskahorn (DNT)"] = {
353790,
},
["Guard Stand 3/Ready 2HL"] = {
353792,
},
["Centurion Parts"] = {
353794,
},
["Interact (Summon Krrprripripkraak) [DNT]"] = {
353795,
},
["Choofa's Joyride"] = {
353796,
},
["Guard At Attention/Ready 2HL"] = {
353797,
},
["Done: Ping Krrprripripkraak [DNT]"] = {
353798,
},
["Teleport to Crucible of the Damned [DNT]"] = {
353801,
},
["[DNT] Staff Visual"] = {
353805,
1288883,
},
["Summon Choofa [DNT]"] = {
353806,
},
["Summon Awool [DNT]"] = {
353809,
},
["Summon Slanknen [DNT]"] = {
353810,
},
["Summon Rury  [DNT]"] = {
353811,
},
["Sleeping [DNT]"] = {
353814,
},
["Black Dragonhawk"] = {
353815,
},
["Let's Be Hasty!"] = {
353817,
},
["Cancel Disguise Aura"] = {
353818,
},
["Final Sentence"] = {
353822,
353823,
364748,
},
["Carrying Drink"] = {
353826,
},
["[DNT] Lockout Aura"] = {
353827,
356327,
368816,
369882,
430954,
},
["Helya's Message"] = {
353828,
},
["Deliver Helya's Message Button [DNT]"] = {
353829,
},
["Credit - Helya's Message Delivered [DNT]"] = {
353830,
},
["Cancel Helya Message Button (DNT)"] = {
353831,
},
["Hyperlight Bolt"] = {
353836,
354297,
356303,
357196,
361027,
366182,
366706,
},
["[DNT] Eligible Aura"] = {
353837,
},
["[DNT] Cancel Entered Room"] = {
353839,
},
["Slanknen's Salty Soak"] = {
353841,
353848,
353849,
353990,
},
["Slanknen: Jump Charge [DNT]"] = {
353842,
},
["Slanknen: Bubble [DNT]"] = {
353844,
},
["Encounter Boundary"] = {
353847,
},
["Slanknen: Area Trigger [DNT]"] = {
353851,
},
["Wisps of Memory"] = {
353852,
},
["Reinforced: Reflective"] = {
353853,
353861,
353869,
363225,
363709,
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
["Challenge Finished (DNT)"] = {
353862,
},
["Announce Challenger (DNT)"] = {
353864,
},
["Cosmetic Broker Teleport [DNT]"] = {
353865,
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
["Blocker: No Kill Credit [DNT]"] = {
353874,
},
["Elysian Aquilon"] = {
353875,
},
["Kill Credit: Help Ally [DNT]"] = {
353876,
},
["Forsworn Aquilon"] = {
353877,
},
["Kill Credit: Hinder Enemy [DNT]"] = {
353879,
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
["Nal'ragas Chase 01"] = {
353888,
353889,
},
["Nal'ragas Chase 02"] = {
353890,
353891,
},
["Nal'ragas Chase 03"] = {
353892,
353895,
},
["Awool: Area Trigger [DNT]"] = {
353894,
},
["Awool's Rejuvenating Winds"] = {
353896,
353900,
353953,
},
["Awool: Fly [DNT]"] = {
353897,
},
["Awool: Jump Charge [DNT]"] = {
353898,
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
["Rury: Area Trigger [DNT]"] = {
353905,
},
["Rury: Slash [DNT]"] = {
353906,
},
["Ensemble: Marileth's Assistant Vestments"] = {
353907,
},
["Rury: Jump Charge [DNT]"] = {
353908,
},
["Ensemble: Initiate's Necromantle Vestments"] = {
353909,
},
["Ensemble: Frontline Necromancer's Vestments"] = {
353910,
},
["Rury's Sleepy Tantrum"] = {
353911,
353919,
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
["Banshee's Bane"] = {
353929,
353930,
354374,
357882,
},
["Twist Fate"] = {
353931,
354265,
354281,
},
["Play RTC: Defeat of EOTJ (DNT)"] = {
353932,
},
["Listening to Wrap Up (DNT)"] = {
353933,
},
["Good News Wrap Up (DNT)"] = {
353934,
},
["Thunderous Focus Tea"] = {
353936,
407058,
},
["Create Essential Stuff"] = {
353944,
442459,
},
["Reinforced: Commanding"] = {
353945,
353946,
353947,
353949,
363203,
363205,
},
["Commanded"] = {
353948,
363204,
},
["Banshee Scream"] = {
353951,
353952,
353955,
353956,
353957,
353958,
357720,
},
["Flag Quests"] = {
353954,
354020,
354155,
354156,
354157,
356441,
358753,
358819,
359901,
360421,
360630,
365370,
365377,
365378,
369255,
369256,
369259,
394351,
412645,
423727,
423729,
427527,
1214772,
1270177,
1301616,
1301623,
1301627,
1309884,
1311819,
},
["Need Special Buff [DNT]"] = {
353959,
},
["Grant Renown"] = {
353960,
},
["[DNT] Spawn Portal"] = {
353961,
},
["Grant Conduits"] = {
353962,
},
["Entering"] = {
353963,
354793,
370557,
1276102,
},
["Souls of Frostmourne"] = {
353964,
},
["Banshee's Heartseeker"] = {
353965,
353966,
353967,
353968,
353969,
},
["Valorous Thrust"] = {
353971,
},
["Bane Arrows"] = {
353972,
354011,
},
["veronica test"] = {
353980,
},
["Mawsworn Hold Crate Visual (DNT)"] = {
353989,
},
["Abom Guardian Death"] = {
353995,
},
["Bound and Contained"] = {
353997,
},
["Contract: Death's Advance"] = {
353999,
354000,
},
["Troops March (DNT)"] = {
354007,
},
["Spoils of Nathria"] = {
354013,
},
["A Tiny Vial of Slime"] = {
354019,
},
["Choofa's Going Nuts!"] = {
354022,
354035,
},
["Choofa: Throw Acorn [DNT]"] = {
354028,
},
["Choofa: Ping Bunny [DNT]"] = {
354029,
},
["[DNT] Ping Harpoon"] = {
354031,
355094,
},
["Frozen Wastes"] = {
354033,
},
["Pick-up Harpoon"] = {
354044,
},
["Sigil Collected Credit [DNT]"] = {
354046,
},
["Valorous Harpoon"] = {
354047,
354048,
354119,
},
["Wrath Unleashed"] = {
354049,
354223,
356004,
390781,
390782,
},
["Krrprripripkraak's Revitalizing Chant"] = {
354056,
354057,
},
["Food?"] = {
354059,
},
["Ping Critter"] = {
354062,
354063,
354111,
358786,
358787,
},
["50% Intermission Trigger"] = {
354064,
},
["Energizing Link Delay"] = {
354065,
},
["Intermission Trigger"] = {
354066,
},
["Banshee's Fury"] = {
354068,
357526,
357527,
357692,
},
["Critter Stacks"] = {
354069,
},
["[DNT] Kill Credit: Critter Fed"] = {
354071,
},
["Purging Protocol Lockout"] = {
354072,
},
["Summon Scavenger"] = {
354073,
},
["Start Critter Stacks"] = {
354074,
354075,
354092,
},
["[DNT] Cancel Everything"] = {
354078,
354079,
354089,
362007,
368590,
368881,
369102,
375101,
398954,
399792,
406547,
407657,
416099,
417266,
417283,
419424,
419425,
425829,
425980,
426007,
426812,
430301,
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
["[DNT] Jump Charge"] = {
354084,
1249612,
1295192,
1295204,
1295550,
1295551,
},
["Working with Critter"] = {
354090,
},
["Kah-Rev Comments (DNT)"] = {
354095,
},
["Critter Offers"] = {
354096,
},
["Boss Emote Passed Points 0 @ Threat List"] = {
354100,
},
["Food Motivated"] = {
354101,
},
["Relentless Haunt"] = {
354103,
354107,
354151,
354159,
355388,
355389,
355390,
355391,
358929,
358938,
358940,
358941,
},
["Add Critter Stacks"] = {
354104,
354106,
},
["Very Happy Critter"] = {
354105,
},
["Dead Scavenger"] = {
354108,
},
["Sinful Indulgence"] = {
354109,
364816,
},
["Ilskahorn Visuals (DNT)"] = {
354113,
},
["Kindred Affinity"] = {
354115,
355435,
355779,
357564,
364815,
},
["Unbearable Sorrow"] = {
354116,
354117,
354127,
},
["Celestial Spirits"] = {
354118,
364819,
},
["Attention Seeking"] = {
354120,
},
["Offer Pets"] = {
354121,
},
["Siphoned Essence"] = {
354122,
},
["Unbridled Swarm"] = {
354123,
364818,
391951,
},
["[DNT] Generic Ride"] = {
354126,
},
["Sinful Surge"] = {
354131,
364933,
383241,
383242,
},
["Summon Stone Legion"] = {
354132,
},
["Use Ilskahorn"] = {
354133,
},
["AI Cast Horn (DNT)"] = {
354134,
},
["Dragon Glide"] = {
354136,
354144,
},
["Raze"] = {
354145,
354146,
354147,
400254,
},
["Herald's Immunity"] = {
354148,
},
["Herald Demise"] = {
354149,
},
["Deadsoul Wraith Detection"] = {
354150,
},
["Maintain: Wasps [DNT]"] = {
354152,
},
["Summon Wasp 1 [DNT]"] = {
354153,
},
["Summon Wasp 2 [DNT]"] = {
354158,
},
["Illusion Effect [DNT]"] = {
354160,
},
["35% Intermission Trigger"] = {
354169,
},
["Angry Needler Nest"] = {
354171,
},
["Angry Needlers"] = {
354174,
},
["Crippling Defeat"] = {
354176,
},
["Necrotic Husk"] = {
354177,
},
["Summon: Aldermeigh"] = {
354182,
354183,
},
["Destroy Ilksahorn (DNT)"] = {
354184,
},
["Harmonic Echo"] = {
354186,
354189,
364853,
384683,
384685,
},
["A Tiny Sinstone"] = {
354188,
},
["Ping Aldermeigh"] = {
354193,
},
["Cancel Summon: Aldermeigh"] = {
354194,
},
["A Tiny Pair of Wings"] = {
354214,
},
["Portal Spell Cover"] = {
354220,
},
["[DNT] Kill Credit: Plagued Grain Outer"] = {
354224,
},
["Soul Manacles"] = {
354231,
358865,
},
["Ritual of Slaughter"] = {
354240,
354246,
354247,
354248,
354249,
354251,
354254,
},
["Hymn of Doubt"] = {
354242,
354244,
},
["Blessed Bolt"] = {
354250,
372847,
},
["Siphon Loyalty"] = {
354256,
354260,
},
["Shield of Dissent"] = {
354261,
},
["Polearm Slash"] = {
354270,
354275,
},
["[DNT] Cancel Counter"] = {
354271,
},
["Summon: Doubtcaller"] = {
354274,
354286,
363210,
363211,
},
["Blessing of the Vengeful Soul"] = {
354276,
},
["Medicate"] = {
354278,
},
["Siphoning Anima"] = {
354279,
},
["Free Phantasm"] = {
354282,
354290,
},
["[DNT] Omni Channel Cosmetic"] = {
354287,
},
["Sinister Miasma"] = {
354288,
354289,
359659,
359660,
},
["Hammering Time (DNT)"] = {
354292,
},
["Death's Fathom"] = {
354294,
364855,
},
["Power Hologram (DNT)"] = {
354296,
354300,
},
["talk to Cudgelface Credit [DNT]"] = {
354298,
},
["Dominance Keep Credit [DNT]"] = {
354299,
},
["Conjure Twin"] = {
354303,
354304,
354305,
},
["Dance With Danger"] = {
354307,
354323,
},
["[DNT] Spawn"] = {
354308,
421593,
468477,
1217720,
1258289,
1321835,
1321836,
},
["[DNT] Holy Cosmetic"] = {
354309,
},
["[DNT] Ping Summons"] = {
354310,
386948,
386953,
407540,
411636,
414734,
},
["Flame Dance"] = {
354311,
354312,
354313,
354314,
354315,
354316,
354317,
354318,
},
["Summon Barge"] = {
354324,
},
["Doubtcaller"] = {
354325,
363209,
},
["Barge Cosmetic"] = {
354326,
},
["Backup"] = {
354328,
},
["Dominance Keep Credit, Approach 3 RP [DNT]"] = {
354331,
},
["Blessing of the Mischievous Soul"] = {
354332,
},
["Sinful Delight"] = {
354333,
364854,
},
["Hook'd!"] = {
354334,
},
["Mawrat Brood"] = {
354336,
354340,
},
["talk to agitated stoneborn first time Credit [DNT]"] = {
354337,
},
["Ping Revendreth guardians [DNT]"] = {
354338,
},
["Blessing of the Replenishing Soul"] = {
354342,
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
["Grim Portent"] = {
354363,
354364,
354365,
354367,
354368,
354369,
354370,
354371,
354372,
357677,
357678,
359326,
},
["Summon Rift (DNT)"] = {
354375,
355219,
},
["Angry Kicks"] = {
354376,
354407,
},
["Multiboss Summon (DNT)"] = {
354377,
},
["Anima Detector"] = {
354378,
},
["Rift Grow (DNT)"] = {
354379,
354380,
},
["Summon Devourer Boss  (DNT)"] = {
354381,
},
["Summon Spying Cat"] = {
354382,
},
["Vantus Rune: Sanctum of Domination"] = {
354383,
354394,
},
["Vantus Rune: The Tarragrue"] = {
354384,
354399,
},
["Vantus Rune: The Eye of the Jailer"] = {
354385,
354398,
},
["Vantus Rune: The Nine"] = {
354386,
354397,
},
["Vantus Rune: Remnant of Ner'zhul"] = {
354387,
354396,
},
["Vantus Rune: Soulrender Dormazain"] = {
354388,
354395,
},
["Vantus Rune: Painsmith Raznal"] = {
354389,
354404,
},
["Vantus Rune: Guardian of the First Ones"] = {
354390,
354403,
},
["Vantus Rune: Fatescribe Roh-Kalo"] = {
354391,
354402,
},
["Vantus Rune: Kel'Thuzad"] = {
354392,
354401,
},
["Vantus Rune: Sylvanas Windrunner"] = {
354393,
354400,
},
["Korthian Memory"] = {
354408,
354449,
},
["Fiona's Guide"] = {
354409,
},
["Ephemeral Wings"] = {
354411,
},
["Emphemeral Wings"] = {
354413,
},
["Follower: Spore of Marasmius"] = {
354416,
},
["[DNT] Collected"] = {
354419,
},
["Follower: Ella"] = {
354421,
},
["Follower: ELGU - 007"] = {
354422,
},
["Follower: ElGu007"] = {
354424,
},
["Follower: Ryuja Shockfist"] = {
354426,
},
["[DNT] Ping Uther"] = {
354427,
354853,
354854,
},
["Tricks and Traps"] = {
354428,
354491,
},
["Follower: Kinessa the Absorbent"] = {
354429,
},
["Follower: Steadyhands"] = {
354430,
},
["Follower: Lassik Spinebender"] = {
354431,
},
["Phantasma Charged"] = {
354433,
358729,
},
["Or Else!"] = {
354434,
354442,
354443,
354445,
354446,
354448,
},
["Ashen Phylactory"] = {
354435,
},
["Points Tracking"] = {
354436,
},
["[DNT] Ghost Spawn"] = {
354438,
},
["[DNT] Kill Credit: Scared Citizen Saved"] = {
354456,
},
["Assisting Moonberry"] = {
354458,
},
["cancel Assisting Moonberry [DNT]"] = {
354459,
},
["Mawsworn Strength"] = {
354460,
354542,
354565,
},
["Unhindered Soul"] = {
354461,
354487,
354564,
},
["Path of the Courageous"] = {
354462,
},
["Path of the Plagued"] = {
354463,
},
["Path of the Misty Forest"] = {
354464,
},
["Path of the Sinful Soul"] = {
354465,
},
["Path of the Ascendant"] = {
354466,
},
["Path of the Undefeated"] = {
354467,
},
["Path of the Scheming Loa"] = {
354468,
},
["Path of the Stone Warden"] = {
354469,
},
["Toxic Onslaught"] = {
354473,
364928,
},
["Dragon Rescue"] = {
354474,
},
["Despawn Summons: Maw Assault [DNT]"] = {
354477,
},
["Impressive Size"] = {
354478,
354550,
354905,
},
["Portal To The Unknown"] = {
354480,
354551,
354906,
354969,
404014,
404043,
404249,
404251,
},
["Inner Child"] = {
354481,
354546,
354902,
354909,
354910,
354911,
354912,
354913,
354914,
354915,
354916,
354917,
354919,
354920,
354922,
354924,
354940,
354941,
354942,
354943,
354944,
354945,
354946,
354947,
354948,
354949,
354950,
354951,
354952,
354953,
354954,
354955,
354956,
354957,
354958,
354959,
354960,
354961,
354962,
355522,
404224,
404226,
473138,
1273334,
1273335,
},
["Black Tie Affair"] = {
354482,
354552,
354903,
355338,
355339,
355520,
355521,
358600,
},
["Spectral Assassin"] = {
354483,
354543,
354566,
355328,
},
["[DND] Gossip Trigger"] = {
354485,
354502,
354504,
},
["Torturing Swipe"] = {
354490,
},
["Emergency Hook Display (DNT)"] = {
354499,
},
["Exploding Soul"] = {
354511,
},
["Activate Energy Core Area Denial"] = {
354520,
},
["Enter Shadows"] = {
354530,
},
["[DNT] Protection"] = {
354536,
},
["Owlkin Adept"] = {
354541,
357745,
},
["Rune of Domination"] = {
354544,
365147,
365150,
365151,
},
["Sleeping Mist"] = {
354545,
354556,
},
["Force of Domination"] = {
354553,
},
["Anima Hoard"] = {
354558,
354559,
354562,
354908,
354965,
},
["Summon: Vanguard"] = {
354560,
354561,
},
["Potent Potion"] = {
354569,
},
["Potent Potions"] = {
354570,
},
["Throw Refuse"] = {
354572,
},
["Untimely Exit"] = {
354578,
354581,
354582,
},
["Memories of Brighter Times"] = {
354583,
},
["Cancel: Summon Vanguard"] = {
354585,
},
["Ceremony of Hatred"] = {
354586,
354594,
354597,
354615,
354617,
354619,
},
["Grasping Roots"] = {
354587,
354588,
},
["Receive Relic Fragment (DNT)"] = {
354593,
},
["[DNT] Ride Vehicle Bunny"] = {
354598,
},
["Dropped Soul Prison"] = {
354601,
354651,
354652,
354803,
354813,
354814,
354817,
354818,
354819,
354820,
},
["[DNT] Uther Death Vehicle"] = {
354602,
},
["Consult the Bones"] = {
354603,
},
["[DNT] Uther Death"] = {
354605,
354609,
358886,
},
["Cancel Constume Auras"] = {
354612,
},
["Cancel Hunting with Khaliiq"] = {
354613,
},
["Creeper's Ambush"] = {
354614,
},
["[DNT] Ping Arthas"] = {
354630,
357845,
},
["Delivery Ship Crash"] = {
354633,
},
["[DNT] Fight Arthas Aura"] = {
354641,
},
["Chaos Rift"] = {
354642,
354849,
354867,
354887,
},
["Gorm Gas"] = {
354643,
354646,
},
["Splintered Elements"] = {
354647,
354648,
364736,
},
["Delivery Ship Crash And Summon"] = {
354650,
},
["Blighted Essence"] = {
354653,
},
["Grove Protection"] = {
354654,
354704,
354789,
},
["Broker Boat Wake Effects"] = {
354655,
},
["Broker Boat Dissolve Out"] = {
354657,
},
["Blighted Detonation"] = {
354659,
},
["Runecarver - Memory Version Cosmetic (DNT)"] = {
354660,
},
["Distracting Mirage"] = {
354661,
354665,
354669,
354670,
354673,
354689,
},
["Sentinel Conversation [DNT]"] = {
354662,
},
["Construct Conversation [DNT]"] = {
354664,
},
["Auto-Repair"] = {
354668,
},
["Crusher Conversation [DNT]"] = {
354671,
},
["Giant Conversation [DNT]"] = {
354672,
},
["Distracting Mirage: Teleport"] = {
354674,
},
["Empowered Hops"] = {
354675,
354698,
},
["Empowered Bolt"] = {
354677,
354690,
357263,
},
["Blossom Burst"] = {
354681,
354885,
473919,
},
["Hide Rune (DNT)"] = {
354685,
},
["[DNT] Kill Credit: Meet Adrestes"] = {
354687,
},
["[DNT] Play RTC: TOD - Temple of Devotion"] = {
354688,
},
["Devourer Rift (DNT)"] = {
354691,
},
["Pallid Bone Flute"] = {
354692,
354800,
},
["Area Trigger: Draven Flight [DNT]"] = {
354699,
354700,
},
["Toss Relic (DNT)"] = {
354702,
},
["Obedience"] = {
354703,
364927,
},
["Essence Shield"] = {
354705,
},
["Empowered Bravery"] = {
354707,
354722,
},
["Empowered Regeneration"] = {
354708,
354725,
},
["Empowered Phantasma"] = {
354709,
354727,
},
["Rare Boss Check (DNT)"] = {
354710,
},
["Hero's Path"] = {
354714,
354715,
354716,
354717,
354718,
354719,
354720,
354721,
367414,
373196,
373263,
373275,
393246,
393258,
393263,
393268,
393274,
393277,
393280,
393285,
393765,
393767,
410072,
410076,
410079,
410081,
424145,
424154,
424164,
424168,
424189,
424199,
440846,
445429,
445430,
445432,
445433,
445437,
445438,
445446,
445447,
445448,
445449,
467547,
467552,
1216783,
1226483,
1239156,
1254401,
1254553,
1254556,
1254558,
1254560,
1254564,
1254574,
1256166,
1286802,
1286805,
1286808,
1286810,
1286813,
1286829,
1286832,
},
["Niya: Hold Tea + Gorm [DNT]"] = {
354734,
},
["Nilganihmaht Transformation"] = {
354735,
},
["On Duty"] = {
354736,
},
["Cancel Activate Energy Core Area Denial"] = {
354737,
},
["Lost to the In-Betweeen"] = {
354739,
354740,
},
["Radiation Field"] = {
354741,
},
["Blinky"] = {
354743,
},
["All the Research"] = {
354744,
},
["Fragment Detection"] = {
354745,
},
["Orb of Self Replenishment"] = {
354746,
},
["Speedy IV Transformation"] = {
354758,
},
["Porous Rock Candy"] = {
354759,
354768,
},
["Spin 'N Stun"] = {
354762,
},
["Twilight Tea"] = {
354764,
},
["Bonemeal Bread"] = {
354766,
},
["Command Bloop"] = {
354773,
},
["Small Shell Shock"] = {
354775,
},
["Portal Storm Array"] = {
354776,
354786,
354824,
},
["The Rift"] = {
354778,
354779,
},
["Bloop Pet"] = {
354781,
},
["Deliver Relics"] = {
354782,
355904,
357844,
392862,
},
["[DNT] Summon Bloop"] = {
354783,
354785,
},
["[DNT] Test Sound - Cry Emote Sound"] = {
354784,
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
["Domination Sealed Cage"] = {
354804,
},
["Exiting"] = {
354806,
1282067,
},
["Maw Rift Cover"] = {
354807,
},
["Prismatic Light"] = {
354808,
},
["Empowered Swiftness"] = {
354809,
354810,
354811,
},
["Distracting Mirage: Slow"] = {
354812,
},
["Transform Old"] = {
354816,
},
["Transform Lich"] = {
354822,
},
["Seed of Propagation"] = {
354823,
},
["Holding the Box of Many Things"] = {
354828,
},
["[DNT] Picked Up"] = {
354833,
},
["[DNT] Screen Effect"] = {
354834,
},
["[DNT] Note Break"] = {
354836,
},
["Resounding Clarity"] = {
354837,
364925,
381622,
},
["Rift-Veiled"] = {
354840,
355763,
},
["Cross the Veil"] = {
354841,
},
["Pulling Out of Rift"] = {
354842,
},
["Enduring Brawler"] = {
354843,
354844,
354845,
354847,
},
["Knockback 500 Charge"] = {
354846,
},
["The Box of Many Things"] = {
354850,
},
["[DNT] Cancel Ride"] = {
354855,
},
["[DNT] Any Identity"] = {
354856,
},
["Overwatch Beam"] = {
354858,
},
["[DNT] Kneel and Guard Stand"] = {
354861,
},
["A Crack in the Armor"] = {
354868,
},
["[DNT] Summon Ooz"] = {
354869,
354871,
},
["Traversing the Rift"] = {
354870,
},
["Widow Burst"] = {
354873,
354882,
},
["[DNT] Threaten Steward"] = {
354874,
354891,
},
["Glory Burst"] = {
354875,
354881,
},
["Command Ooz"] = {
354876,
},
["Marrow Burst"] = {
354877,
354880,
},
["Repairing Teleporter"] = {
354878,
356547,
},
["Ooz Pet"] = {
354879,
},
["Chaos Rift: Shadow"] = {
354883,
},
["Extra Action Button Area"] = {
354886,
},
["Anima-ted Leash"] = {
354888,
355184,
},
["Shadow Crown"] = {
354892,
},
["Float Like a Butterfly"] = {
354897,
},
["Flameaxe"] = {
354898,
354899,
},
["Sundering Smash"] = {
354904,
},
["Glyph of Disintegration"] = {
354932,
355020,
},
["Frigid Shards"] = {
354933,
354934,
354935,
},
["Comet Barrage"] = {
354936,
354937,
354938,
},
["Mailroom Door Explosion"] = {
354939,
},
["[DNT] Vignette Elevator Up"] = {
354963,
},
["Runic Affinity"] = {
354964,
357113,
},
["Portal To the Unknown"] = {
354971,
},
["Portal To Someplace"] = {
354972,
354973,
354974,
354975,
354976,
354977,
354978,
354979,
354980,
354981,
354982,
354983,
354984,
354985,
354986,
354987,
354988,
354989,
354990,
354991,
354992,
354993,
354994,
354995,
354996,
354997,
354998,
354999,
355000,
355001,
355002,
355003,
355004,
355005,
355006,
355007,
355008,
355009,
355010,
355011,
355012,
355013,
},
["Severed Fate"] = {
355014,
},
["Stealth and Invisibility Detection with Circle 1.0 [DNT]"] = {
355015,
},
["Stealth and Invisibility Detection with Circle 4.2 [DNT]"] = {
355016,
},
["[DNT] Shuriken Blitz Visuals"] = {
355018,
355019,
},
["[DNT] Aura Stun Upper With FX"] = {
355021,
},
["Quest Tracker Spore of Marasmius"] = {
355022,
},
["Spark of Insight"] = {
355023,
355044,
377099,
},
["Quest Tracker Ella"] = {
355027,
},
["Quest Tracker ELGU - 007"] = {
355029,
},
["Quest Tracker Kiaranyka"] = {
355030,
},
["Quest Tracker Kinessa the Absorbent"] = {
355032,
},
["Quest Tracker Ryuja Shockfist"] = {
355039,
},
["Quest Tracker Lassik Spinebender"] = {
355041,
},
["Quest Tracker Steadyhands"] = {
355043,
},
["Resilient"] = {
355047,
},
["Shellcracker"] = {
355048,
},
["Cry of Mrrggllrrgg"] = {
355057,
},
["Auditory Suppression"] = {
355065,
355068,
},
["Death Mark"] = {
355070,
},
["Keeper's Focus"] = {
355071,
},
["Pain Blast"] = {
355072,
},
["Wracking Agony"] = {
355074,
355077,
356050,
},
["Credits 01"] = {
355076,
},
["Sharp-eyed"] = {
355078,
},
["Credits 02"] = {
355079,
},
["Credits 03"] = {
355081,
},
["Fine Razorwing Quill"] = {
355085,
},
["Piercing Quill"] = {
355087,
},
["Teleport: Mirror to Maw [DNT]"] = {
355089,
},
["Aegis of Darkness"] = {
355090,
},
["[DNT] Create Spike Grid"] = {
355097,
},
["Divine Resonance"] = {
355098,
355455,
356890,
364724,
367662,
384027,
384028,
384029,
384030,
386730,
386731,
386732,
386738,
387893,
387895,
387896,
1266308,
},
["Duty-Bound Gavel"] = {
355099,
364719,
367664,
},
["Seasons of Plenty"] = {
355100,
355949,
364715,
367665,
},
["Spreading Flowers"] = {
355101,
},
["Spreading Fragrant Flowers"] = {
355102,
355161,
},
["flower dummy spell [DNT]"] = {
355103,
},
["[DNT] Spikes Despawn"] = {
355106,
},
["[DNT] Spike Pattern Start"] = {
355108,
},
["[DNT] Spikes Up Anim"] = {
355109,
},
["[DNT] Spike Up Anim"] = {
355111,
355528,
355529,
355530,
},
["Zo'phex Energy Bar"] = {
355115,
},
["Summon: Kyrian"] = {
355116,
355117,
},
["Mrrggrrglrrlr Leap"] = {
355118,
355121,
},
["Cancel Summon: Kyrian"] = {
355120,
},
["Sentinel Creature Visuals"] = {
355122,
},
["Invigorating Fish Stick"] = {
355132,
},
["Running Slam"] = {
355134,
355186,
},
["Ramming Force"] = {
355135,
},
["Efficient Looter"] = {
355141,
355146,
355149,
356366,
356370,
356455,
},
["Fight Space Boundary"] = {
355142,
355143,
355144,
},
["Fish Invigoration"] = {
355147,
},
["Form Sentinel"] = {
355150,
},
["[DNT] So'leah Power Play"] = {
355156,
358961,
359002,
},
["[DNT] Rededication"] = {
355158,
355160,
},
["Porous Stone Statue"] = {
355159,
355187,
},
["Spread Flowers"] = {
355162,
355164,
355200,
},
["Cancel Override Aura"] = {
355168,
},
["Worthy Val'kyr Challenger"] = {
355170,
},
["[DNT] REUSE ME [MTMM]"] = {
355171,
},
["Shaded Stone Statue"] = {
355175,
355189,
},
["Carrying Injured"] = {
355176,
},
["Shrouded Hand Towel"] = {
355183,
},
["Fallen Nest"] = {
355185,
},
["Teleport: Mirror to Sinfall [DNT]"] = {
355190,
},
["Cancel Everything"] = {
355191,
355255,
355314,
364579,
431167,
448622,
},
["Test Weather"] = {
355196,
},
["Carrying Flowers"] = {
355197,
},
["Carrying Fae Ritual Oils"] = {
355198,
},
["Carrying Fae Incense"] = {
355199,
},
["Cancel flower carrying Aura"] = {
355201,
},
["Traverse to the Maw"] = {
355204,
},
["Place Oil"] = {
355205,
},
["Cancel carrying Oils"] = {
355206,
},
["Stop Combat"] = {
355207,
},
["Dragon Rescue Summoned Spell"] = {
355208,
},
["Teleport: Gateway to Maw [DNT]"] = {
355209,
},
["Gateway: Maw Visuals [DNT]"] = {
355210,
},
["Teleport: Gateway to Elysian Hold [DNT]"] = {
355211,
},
["Elusive Pet Treat"] = {
355215,
355271,
355354,
},
["Send Event: Fly to Necropolis [DNT]"] = {
355217,
},
["Reinforced: Follower of Klontzas"] = {
355220,
355237,
355239,
363216,
363217,
},
["Consumption Drain"] = {
355222,
355247,
},
["Summon Maw Boss  (DNT)"] = {
355223,
},
["Lesser Subjugate Spirit"] = {
355224,
},
["Lesser Subjugate Essence"] = {
355226,
},
["Arm Walk Anim Replacement"] = {
355229,
},
["Lesser Subjugate Soul"] = {
355230,
},
["Scorn and Ire"] = {
355232,
},
["Volatile Pufferfish"] = {
355234,
355420,
},
["Scorned Annihilation"] = {
355246,
},
["Friend"] = {
355248,
},
["Anima Gorged"] = {
355249,
355258,
355259,
356471,
},
["Tormentors EOTJ Trigger"] = {
355253,
},
["[DNT] Portal Teleport Tazavesh"] = {
355260,
357783,
},
["Fritz"] = {
355261,
},
["Achievement Ready"] = {
355266,
},
["Package Smash"] = {
355267,
355268,
},
["Discovered Cache"] = {
355279,
355286,
355292,
},
["Achievement Completed"] = {
355284,
1277752,
},
["[DNT] Portal Network Area Trigger Aura"] = {
355285,
},
["Dragon Rescue Summon"] = {
355287,
},
["Restraining Chains"] = {
355296,
},
["Endless Duty"] = {
355298,
356511,
356526,
356535,
359045,
},
["Chain Burst"] = {
355299,
355300,
355302,
366818,
366821,
},
["Relic of the Frozen Wastes"] = {
355301,
},
["Frostlord's Call"] = {
355303,
},
["Spectral Feline"] = {
355304,
356134,
356140,
358247,
358716,
360592,
},
["Intrusive Foresight"] = {
355305,
355984,
355985,
},
["Unwind Fate"] = {
355309,
357247,
357252,
357581,
357629,
358715,
368205,
368206,
},
["Cancel carrying Incense"] = {
355310,
},
["REUSE ME - UNUSED SPELL"] = {
355311,
},
["Forbidden Necromancy"] = {
355312,
356212,
356213,
1232556,
},
["Titanic Ocular Gland"] = {
355313,
},
["Annhylde's Aegis"] = {
355316,
358712,
359152,
},
["[DND] Exit Vehicle - 01 - Update Zone Auras, Phase Shift, Combat Removal"] = {
355317,
357964,
},
["A Voice In The Darkness"] = {
355319,
357184,
357237,
357249,
357491,
357493,
357494,
357569,
357577,
},
["Hourglass Cannon Logic"] = {
355320,
},
["Tormented Insight"] = {
355321,
356326,
356334,
},
["Hourglass Cannons"] = {
355322,
},
["Decanter of Endless Howling"] = {
355323,
},
["Tormentor's Rack Fragment"] = {
355324,
},
["RP Exclusion Aura"] = {
355325,
},
["Cancel RP Exclusion Aura"] = {
355326,
},
["Ebonsoul Vise"] = {
355327,
357558,
},
["Reactive Defense Matrix"] = {
355329,
356813,
356857,
356868,
},
["Stonewright RP Exclusion Aura"] = {
355330,
},
["Salvaged Fusion Amplifier"] = {
355333,
},
["Cancel Stonewright RP Exclusion Aura"] = {
355334,
},
["LJS test"] = {
355337,
},
["[DNT] Make Player a Vehicle"] = {
355340,
},
["[DNT] Visuals"] = {
355342,
},
["[DNT] Instrument Periodic Check Self"] = {
355343,
},
["[DNT] Teleport Home"] = {
355344,
},
["Essence Rift"] = {
355349,
355350,
355351,
355353,
355355,
366326,
366328,
366329,
},
["Titanic Energy"] = {
355356,
381820,
381826,
381838,
381865,
385707,
404440,
},
["Ready for Finale [DNT]"] = {
355359,
},
["Runic Feedback"] = {
355360,
356796,
},
["Overloading Force"] = {
355361,
355362,
355364,
},
["[DNT] Combat Phase"] = {
355372,
417425,
424857,
},
["Scavenged S.E.L.F.I.E. Camera"] = {
355379,
355382,
},
["Essence Link"] = {
355380,
355381,
},
["Cancel S.E.L.F.I.E. Camera"] = {
355384,
},
["[DNT] Tazavesh Portal Gossip Selector: Mailroom"] = {
355385,
},
["Essence Collapse"] = {
355393,
355394,
355395,
355396,
},
["[DNT] Kalisthene Name Change"] = {
355401,
355402,
},
["[DNT] Teleport to Seat of the Archon"] = {
355403,
},
["[DNT] Kill Credit: Ceremony Attended"] = {
355404,
},
["[DNT] Play RTC: BPA - Bastion Paragon Adrestes"] = {
355405,
},
["Empowered Flight"] = {
355408,
356167,
1285035,
1285037,
1285040,
},
["[DNT] Tutorial Message"] = {
355409,
384698,
},
["[DNT] Remove Crowd Meter"] = {
355410,
},
["[DNT] Tazavesh Portal Gossip Selector: Speakeasy"] = {
355411,
},
["[DNT] Tazavesh Portal Gossip Selector: Elevator"] = {
355412,
},
["[DNT] Tazavesh Portal Gossip Selector: Menagerie"] = {
355413,
},
["[DNT] Tazavesh Portal Gossip Selector: So'leah"] = {
355414,
},
["Sharpened Hide"] = {
355415,
355416,
356444,
356445,
},
["Empower Area (9.1 ch6 Ritual) [DNT]"] = {
355421,
},
["Night Warrior Ritual Beams [ DNT]"] = {
355424,
355523,
357482,
357483,
357656,
},
["Soul's Swiftness"] = {
355425,
358686,
358991,
},
["Photoflash!"] = {
355427,
},
["Mawsworn Shackles"] = {
355428,
355441,
357843,
},
["Tidal Stomp"] = {
355429,
},
["Suppression Spark"] = {
355437,
355438,
355439,
355440,
356479,
},
["Healing Strike"] = {
355444,
355445,
},
["Radiant Embers"] = {
355447,
364722,
367663,
},
["Play RTC Scene [DNT]"] = {
355448,
},
["Winter Queen Dissolve Out"] = {
355452,
389586,
},
["Invigorating Phantasma"] = {
355457,
},
["Skip Covenant Chapter 2 - Torghast"] = {
355460,
},
["Reliquary Sight"] = {
355462,
359210,
359211,
},
["Spectral Javelin"] = {
355467,
},
["Maw Rift (DNT)"] = {
355468,
},
["Shock Mines"] = {
355473,
355474,
355475,
355476,
1244211,
1244212,
},
["Power Kick"] = {
355477,
},
["Urgent Message From Ardenweald"] = {
355481,
355482,
355483,
355484,
355497,
355498,
},
["Enduring Souls"] = {
355485,
},
["Empowered Mastery"] = {
355486,
},
["Weapons Array"] = {
355493,
},
["Credit - Worthy Val'kyr Chosen [DNT]"] = {
355494,
},
["Fall With Style!"] = {
355499,
355503,
},
["Shocklight Barrier"] = {
355500,
355501,
355502,
},
["Shadowsteel Chains"] = {
355504,
355505,
355506,
355518,
355524,
356847,
357721,
357740,
},
["Battling EOTJ (DNT)"] = {
355510,
},
["Reorientation Buffer"] = {
355511,
355572,
355601,
355604,
355607,
355672,
},
["Cancel Everything [DNT]"] = {
355512,
368807,
368808,
419155,
463682,
1217968,
1218484,
1240762,
1245859,
1254255,
1255684,
1256895,
1256922,
1279797,
1282506,
1282774,
},
["Suppression Protocol: 6"] = {
355513,
355514,
355515,
355516,
355517,
355679,
},
["Skip Torghast Story Progression Quests"] = {
355519,
},
["Forge Weapon"] = {
355525,
358922,
359081,
359201,
457664,
},
["Jump to Floor"] = {
355533,
359091,
359099,
},
["Shadowsteel Embers"] = {
355534,
355535,
357716,
357755,
357936,
359116,
},
["Summon Shadowsteel Horror"] = {
355536,
},
["Shield Shell"] = {
355538,
355539,
},
["Carrion Slam"] = {
355542,
},
["Apprehension Array"] = {
355543,
355557,
355565,
},
["Vault of Secrets"] = {
355547,
},
["Chaotic Immolation"] = {
355548,
},
["Ping Kyrian"] = {
355549,
},
["Cancel Vault of Secrets"] = {
355552,
},
["Darkened Skies"] = {
355560,
},
["Slumbering Swarm"] = {
355562,
355563,
355564,
358802,
},
["Unfocused Languor"] = {
355566,
},
["Equinox"] = {
355567,
},
["Cruciform Axe"] = {
355568,
355571,
355573,
356459,
359034,
},
["Precision Focus"] = {
355569,
},
["Maw Lieutenant Spawn Spell"] = {
355570,
},
["Maw Lieutenant A Interact Condition Aura"] = {
355574,
},
["Skip Covenant Chapter 3 - Peering into Darkness"] = {
355576,
},
["Static Field Totem"] = {
355580,
},
["Forgotten Feather"] = {
355582,
},
["[DNT] Duel Sequence"] = {
355593,
},
["The Adamant Vaults"] = {
355600,
},
["Fusion Amplification"] = {
355605,
},
["Clear Anima Powers"] = {
355606,
},
["Placing Egg"] = {
355610,
355612,
},
["Egg Placed"] = {
355611,
},
["Torturous Reach"] = {
355613,
},
["Carrying Relics"] = {
355616,
},
["Relic Burst"] = {
355617,
355618,
},
["Azure Strike"] = {
355627,
362969,
430844,
1237211,
},
["Windveil"] = {
355630,
355634,
},
["Phalanx Field"] = {
355640,
},
["Scintillate"] = {
355641,
1231309,
},
["Hyperlight Salvo"] = {
355642,
355643,
355644,
},
["Shock Spear"] = {
355645,
},
["Zovaal's Vault Chain"] = {
355647,
355650,
355651,
355661,
355671,
355685,
355687,
355750,
355751,
356113,
398098,
},
["Auction Rename Spawn Spell"] = {
355662,
},
["Immovable Iron Stompers"] = {
355665,
},
["Entering the Rift"] = {
355666,
},
["Unfaltering Sandals"] = {
355667,
},
["Summon Razorwing"] = {
355669,
},
["Training Rapier"] = {
355677,
},
["Rift Scream"] = {
355682,
},
["[DND] Exit Vehicle - 02 - Teleport"] = {
355684,
357966,
},
["Exit the Rift [DNT]"] = {
355692,
},
["Precision Assault"] = {
355693,
355730,
355744,
},
["Stinging Ash Cloud"] = {
355694,
355770,
356606,
},
["Razor Thrust"] = {
355697,
},
["Soulforge Flames"] = {
355707,
355709,
},
["Chilling Presence"] = {
355710,
355711,
375825,
382036,
396207,
396212,
},
["Shard of Bek"] = {
355721,
},
["Shard of Jas"] = {
355731,
},
["Melt Soul"] = {
355732,
},
["Shard of Rev"] = {
355739,
},
["Shard of Cor"] = {
355741,
},
["Shard of Kyr"] = {
355743,
},
["Shard of Tel"] = {
355748,
},
["Runic Dominion"] = {
355752,
},
["Shard of Dyz"] = {
355755,
},
["Shard of Oth"] = {
355757,
},
["Destroy Statue"] = {
355758,
},
["Frozen Heart"] = {
355759,
},
["Box of Rattling Chains"] = {
355760,
},
["Shard of Zed"] = {
355766,
},
["[DNT] Teleport to Elysian Hold"] = {
355777,
},
["Dualblade Scythe"] = {
355778,
355787,
355788,
356461,
359036,
},
["Force Multiplied"] = {
355783,
},
["[DNT] Send Event <Points> On Enter Combat"] = {
355784,
},
["Blackened Armor"] = {
355786,
358988,
},
["Rift Stare"] = {
355795,
},
["Rift Slam"] = {
355799,
},
["Wracking Torture"] = {
355805,
},
["[DNT] Counter"] = {
355807,
355818,
458396,
},
["[DNT] Death Gate Visual"] = {
355809,
},
["Residual Burst"] = {
355810,
},
["No Doubt"] = {
355812,
355813,
355815,
},
["Test Random Conversations (DNT)"] = {
355816,
},
["Unchecked Burst"] = {
355820,
},
["Devourer Ambush"] = {
355824,
},
["[DNT] Rapier Override"] = {
355837,
},
["Dead Drop Quest Cleanup"] = {
355852,
},
["Stage 2 Started [DNT]"] = {
355856,
},
["Stage 3 Started [DNT]"] = {
355857,
},
["[DNT] Perfect Repost"] = {
355863,
},
["Krelva's Resolve"] = {
355864,
},
["[DNT] Repost Cover"] = {
355865,
},
["Summon Lackey"] = {
355870,
356619,
},
["[DNT] Ping: Site Au Event Start"] = {
355871,
},
["Warden's Gavel"] = {
355872,
},
["[DNT] Perfect Lunge"] = {
355873,
},
["[DNT] Lunge Cover"] = {
355874,
},
["Expend Lackey"] = {
355876,
},
["Harbinger's Joust"] = {
355881,
},
["Expend"] = {
355882,
355883,
355932,
355937,
355942,
355944,
355957,
355958,
},
["Adamant Vaults Opened"] = {
355884,
},
["Anims: ReadyUnarmed-> FlyReadyUnarmed"] = {
355885,
},
["Agony Gaze"] = {
355886,
364827,
},
["Hard Light Baton"] = {
355888,
355889,
355963,
355964,
},
["Blazing Slaughter"] = {
355890,
355892,
364825,
},
["[DNT] Teleport Out"] = {
355895,
},
["Metalurgical Improvement"] = {
355896,
},
["Inner Shadow"] = {
355898,
},
["Disruption Grenade"] = {
355899,
355900,
355902,
355903,
355969,
355970,
355971,
355974,
364443,
364444,
364445,
1236971,
1236981,
1240577,
1240579,
1240581,
},
["Font of Torment"] = {
355907,
355908,
355910,
},
["Nerubian Ambush"] = {
355912,
355933,
},
["Glyph of Restraint"] = {
355915,
},
["Rodeo"] = {
355917,
355918,
355940,
},
["A Harvester's Edict"] = {
355920,
},
["Painbringer's Tempest"] = {
355928,
355929,
355931,
},
["Spark Burn"] = {
355930,
},
["Hard Light Barrier"] = {
355934,
364422,
},
["Dream Breath"] = {
355936,
355941,
363922,
376788,
382614,
400943,
423808,
},
["Earthshaking Leap"] = {
355938,
355981,
},
["Wracking Interrogation"] = {
355939,
},
["Explosive Mawsphere"] = {
355947,
},
["Personal Ball and Chain"] = {
355953,
355954,
355955,
355967,
},
["Maleficence"] = {
355960,
355962,
355968,
},
["Lingering Maleficence"] = {
355965,
},
["Infuse Deathsight"] = {
355975,
358548,
358549,
},
["Mawfused Orbs"] = {
355976,
355977,
355978,
355979,
},
["Refraction Shield"] = {
355980,
356549,
},
["[DNT] Expelling Force"] = {
355983,
},
["Flashing Burst"] = {
355986,
},
["[DNT] Credit: O'ara"] = {
355988,
},
["Ping - Zovaal's Vault"] = {
355990,
},
["Demonic Oath"] = {
355996,
364826,
},
["Beam Splicer"] = {
355998,
356001,
356003,
356011,
},
["Cutter Beam Creature Visual"] = {
356000,
},
["Cue Renathal"] = {
356002,
},
["Artifact Overload"] = {
356006,
356007,
356008,
356012,
356146,
},
["Tranquilizing Darts"] = {
356015,
356016,
},
["Devourer's Rift"] = {
356017,
356018,
356019,
356020,
},
["Terror Orb"] = {
356022,
356023,
},
["Baneful Blast"] = {
356025,
356026,
356027,
356028,
},
["Miserable"] = {
356032,
356033,
},
["Delay: Cleanup Spawns [DNT]"] = {
356034,
},
["Soulsmash"] = {
356035,
},
["[DND] Make Cat Go"] = {
356036,
356038,
},
["[DND] Make Cat Go 3"] = {
356040,
},
["RP Chat Bubble on Shandris"] = {
356045,
},
["[DNT] Devourer Beam"] = {
356048,
},
["Repairing [DNT]"] = {
356049,
},
["Find-A-Spy"] = {
356054,
},
["Shandris/Tyrande RP Heard"] = {
356055,
},
["Cosmetic Shopping!"] = {
356056,
356057,
356058,
356059,
356060,
356061,
},
["[DNT] Ping: Run to Cradle Door"] = {
356069,
},
["Call Shade"] = {
356071,
356072,
},
["Explosive Bombardment"] = {
356078,
356080,
356081,
},
["[DNT] Pre-trash highlight"] = {
356079,
},
["[DNT] Start Recipe Convo"] = {
356082,
},
["[DNT] Credit: Information Found"] = {
356083,
},
["Inner Light and Shadow"] = {
356085,
},
["Spawn Enemy [DNT]"] = {
356086,
356681,
},
["Summon Enemy [DNT]"] = {
356087,
356682,
},
["Broker Energy Shield Cosmetic"] = {
356089,
359026,
},
["Threat Neutralization Stalker Cosmetics"] = {
356091,
},
["Energy Absorption"] = {
356093,
},
["Corrupted Ordnance"] = {
356094,
356095,
356096,
356097,
356123,
},
["Lumbering Stomp"] = {
356099,
1285498,
},
["Threat Neutralization Empty Dummy"] = {
356102,
},
["Expendable Lackey"] = {
356104,
},
["Summon Lackeys"] = {
356106,
},
["Destablize Lackeys"] = {
356107,
},
["Detonate Lackey"] = {
356108,
},
["Dragon Companion"] = {
356114,
359744,
359791,
359973,
360324,
360325,
},
["[DNT] Hub RP"] = {
356116,
},
["[DNT] Cancel Hub RP"] = {
356117,
},
["Instrument Being Played [DNT]"] = {
356118,
},
["Play Harp [DNT]"] = {
356119,
},
["Play Drum [DNT]"] = {
356120,
},
["Play Horn [DNT]"] = {
356121,
},
["Playing Music"] = {
356122,
},
["PTR - Become a Necrolord"] = {
356124,
},
["PTR - Become a Venthyr"] = {
356126,
},
["PTR - Become a Kyrian"] = {
356127,
},
["PTR - Become a Night Fae"] = {
356128,
},
["Wilderling Chains [DNT]"] = {
356131,
},
["Super Saison"] = {
356133,
},
["Spectral Touch"] = {
356136,
356143,
356184,
},
["Taming the Wilderling"] = {
356137,
},
["Empower Lance"] = {
356139,
},
["Phase 2 Trigger Hardmode"] = {
356144,
},
["Phase 3 Trigger Hardmode"] = {
356145,
},
["[DND] Clone Player"] = {
356147,
357980,
412432,
469067,
1282515,
},
["Need [DNT]"] = {
356148,
},
["[DND] Clone Player Hit by Spin"] = {
356149,
},
["Skip Torghast Story Progression - Back Up"] = {
356150,
},
["Roll For Relic Drop (DNT)"] = {
356152,
359109,
},
["Progress [DNT]"] = {
356153,
416763,
},
["Sword Toss"] = {
356154,
356157,
356162,
356163,
356165,
368661,
},
["RP Chat Bubble on Darion"] = {
356155,
},
["Mograines RP Heard"] = {
356156,
},
["Defiling Slam"] = {
356158,
356159,
356160,
356183,
},
["[DND] Exit Vehicle - 03 - Player Clone Clean Up"] = {
356161,
357984,
},
["Hot Streak [DNT]"] = {
356166,
},
["Remove 1 Stack: Progress (Ping Clones+Summon) [DNT]"] = {
356168,
},
["Lumbering Roar"] = {
356169,
},
["Game Won: Ping Summons [DNT]"] = {
356170,
},
["Give Need to Self + Emote (JDA)"] = {
356171,
358262,
},
["Need: Ping Summons (Including Clones) [DNT]"] = {
356172,
},
["Speed Boost [DNT]"] = {
356173,
1292076,
},
["Rare 19: Loot [DNT]"] = {
356175,
},
["End Game [DNT]"] = {
356176,
358281,
406140,
},
["Start Escort [DNT]"] = {
356177,
},
["Send Local Event: Spawn Attackers [DNT]"] = {
356180,
},
["Excruciating Twinge"] = {
356181,
},
["Rift Portal"] = {
356182,
356196,
356197,
356497,
},
["Find Relic Gorgers (DNT)"] = {
356185,
},
["[DND] Gurgl Becomes Personal Clone"] = {
356187,
},
["Find Relic Holders (DNT)"] = {
356189,
},
["Popo's Powerful Potions"] = {
356190,
},
["Popo's Potion"] = {
356192,
356193,
},
["Conversation In Progress [DNT]"] = {
356194,
1277710,
},
["Conversation Ended [DNT]"] = {
356195,
},
["Ring of Duplicity"] = {
356199,
356202,
357741,
},
["[DND] Stringfellowe Personal Despawn"] = {
356201,
},
["[DND] Stringfellowe Trigger"] = {
356209,
356211,
},
["RP Chat Bubble on Astarii"] = {
356210,
},
["[DNT] Kill Credit: Defended"] = {
356217,
},
["Summon Enemy Check (DNT)"] = {
356219,
},
["[DNT] Emeni Ping"] = {
356220,
},
["Tyrande/Astarii RP Heard"] = {
356222,
},
["[DNT] From Emeni Ping"] = {
356223,
},
["Summon Invading Scavenger"] = {
356224,
},
["Stygia Scavenger"] = {
356226,
},
["[DNT] Under the Illusion RTC"] = {
356227,
},
["Summon Invading Mite"] = {
356228,
},
["Ancient Korthian Runes"] = {
356229,
},
["Summon Invading Horror"] = {
356230,
},
["Summon Invading Shade"] = {
356232,
357885,
},
["[DNT] RTC Complete"] = {
356233,
356893,
376400,
},
["Heart of a Shade"] = {
356235,
},
["Risen Slash"] = {
356236,
},
["Draw Soulkindling"] = {
356237,
356243,
356244,
},
["Necrotic Cleave"] = {
356238,
},
["Soulborn Socket Facet"] = {
356242,
},
["DNT - Shards of Domination - Tuning Buff"] = {
356245,
},
["Inflame Soul"] = {
356247,
},
["Binding from Beyond"] = {
356248,
},
["Hyperlight Containment Cell"] = {
356251,
356560,
357798,
465119,
},
["[DNT] Broker Dungeon - Speakeasy - Enable AMB Sound"] = {
356252,
},
["Dreadbugs"] = {
356253,
356440,
356447,
356685,
},
["Hyperspatial Containment Chamber"] = {
356256,
},
["Frostrime"] = {
356257,
},
["Mawfusion"] = {
356261,
},
["Carrying Corpse"] = {
356266,
356363,
},
["Cosmetic Combat"] = {
356267,
356268,
},
["Find Rifts (DNT)"] = {
356269,
},
["Aura Removed: Cover [DNT]"] = {
356270,
},
["Focused Conduit"] = {
356271,
356275,
356278,
356286,
356293,
356601,
356602,
358314,
358315,
358316,
366176,
366177,
366178,
},
["Corpse Pile Visuals [DNT]"] = {
356272,
},
["Corpse Pile Counter [DNT]"] = {
356273,
},
["Copy Weapons"] = {
356274,
433128,
1264619,
},
["Shredded Soul"] = {
356276,
356281,
357785,
357788,
},
["Throw Corpse on Heap [DNT]"] = {
356279,
356371,
},
["Dragon Companion's Vigilance"] = {
356280,
},
["Throw Corpse on Ground [DNT]"] = {
356283,
},
["Guise of the Changeling"] = {
356284,
356322,
},
["Dangle Tasty Mawshroom"] = {
356287,
},
["[DNT] Summon Gurney"] = {
356288,
356289,
},
["[DNT] Summon Hipokos"] = {
356290,
356291,
},
["Dismiss Cat"] = {
356294,
},
["Calculated Assault"] = {
356295,
356600,
366175,
},
["Thawed Heart"] = {
356296,
},
["Pet"] = {
356297,
401935,
453809,
1223682,
},
["Kill Credit: Rare"] = {
356301,
359320,
365264,
},
["Hard Light Bulwark"] = {
356304,
},
["Hyperlight Eruption"] = {
356308,
},
["[DND] Speedy IV Transformation - Summon Vehicle"] = {
356311,
},
["[DND] Speedy IV Transformation - Summon Clone"] = {
356312,
},
["Harrowing Bolt"] = {
356313,
},
["[DND] Abandon Quest"] = {
356315,
},
["Friendly Ride"] = {
356316,
},
["Woefully Insufficient Fetters"] = {
356318,
356323,
},
["Rename Spawn Spell"] = {
356319,
},
["Empowered Glyph of Restraint"] = {
356324,
356537,
},
["Draka and Thrall RP Heard"] = {
356325,
},
["Scouring Touch"] = {
356329,
},
["[DNT] Ping: Cave Found"] = {
356330,
},
["Feed Darkmaul"] = {
356331,
},
["Find Relic Caches (DNT)"] = {
356333,
357883,
},
["Summon Gurgl"] = {
356338,
},
["Gurgl's Hero"] = {
356339,
},
["Hold Torch (Necro)"] = {
356341,
},
["Shard of Annihilation"] = {
356342,
356344,
364936,
},
["Carrying Mr. Bigglesworth"] = {
356347,
},
["Kill Credit: Key [DNT]"] = {
356348,
},
["Senses Synchronized"] = {
356354,
},
["Carrying Mr. Bigglesworth Status"] = {
356355,
},
["Sword of Severing"] = {
356357,
356360,
},
["Sanguine Defense"] = {
356359,
356361,
356365,
},
["Decaying Soul Satchel"] = {
356362,
356369,
364935,
},
["Coldhearted"] = {
356364,
},
["Death's Echo"] = {
356367,
},
["Fragments of the Elder Antlers"] = {
356375,
364742,
},
["[DNT] Start a Performance"] = {
356380,
},
["Coalesced Wrath"] = {
356385,
},
["Claws of Sath'zuul"] = {
356389,
356394,
},
["Pallid Command"] = {
356390,
356418,
356466,
356467,
358364,
364916,
},
["Shadow Word: Manipulation"] = {
356392,
357028,
364914,
},
["Sanguine Fury"] = {
356393,
},
["Spheres' Harmony"] = {
356395,
364913,
},
["Blended Fruit"] = {
356397,
356401,
356402,
},
["Jaina and Uther RP Heard"] = {
356398,
},
["RP Chat Bubble on Uther"] = {
356399,
},
["[DNT] Cosmetic Wait"] = {
356400,
},
["On EOTJ Battle Platform (DNT)"] = {
356409,
},
["FX Test Decal"] = {
356410,
},
["Line Attack Reverse Cast Dummy"] = {
356412,
},
["[DNT] Weapon Picker"] = {
356416,
},
["Will it Blend?"] = {
356417,
},
["Judge Soul"] = {
356419,
356420,
356421,
},
["[DNT] Emanating Heat Rez Check"] = {
356423,
},
["Emanating Heat"] = {
356424,
},
["Core Hound Resurrect"] = {
356425,
},
["RP Chat Bubble on Thrall"] = {
356429,
},
["Unholy Bolt"] = {
356431,
358543,
358544,
},
["Star Burst"] = {
356433,
356468,
356474,
356517,
356527,
356536,
358124,
358134,
405389,
406430,
421072,
1254384,
},
["Convoy of the Covenants"] = {
356434,
356435,
},
["Blended Meat"] = {
356436,
356437,
356438,
},
["Toss Tentacle"] = {
356439,
},
["Poisoned Sting"] = {
356442,
},
["Beak Storm"] = {
356448,
356449,
},
["Vesper of Harmony"] = {
356451,
},
["[DNT] Broker Disc Mount"] = {
356462,
},
["Bitter Chill"] = {
356470,
},
["[DNT] Ping Quest Complete"] = {
356477,
},
["Rotten Vegetable"] = {
356480,
356481,
},
["Dead: Hide Outline [DNT]"] = {
356483,
391246,
391255,
},
["Blended Toy"] = {
356484,
356485,
356486,
},
["Toss Toy"] = {
356487,
},
["Sarge's Tale"] = {
356488,
},
["Deliver Cat"] = {
356489,
356491,
},
["Blended Glow Stick"] = {
356493,
356494,
356495,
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
["Sweet Dreams"] = {
356506,
356507,
356508,
1262372,
},
["Chaotic Imprint"] = {
356510,
},
["Doomburst"] = {
356512,
356518,
},
["Imposter"] = {
356516,
356519,
356524,
},
["Necrotic Wounds"] = {
356520,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - West  (MDE)"] = {
356529,
},
["Dreadbound"] = {
356530,
356538,
356540,
356541,
356542,
356640,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - South (MDE)"] = {
356531,
},
["Direct Mask"] = {
356532,
},
["Dread Protection"] = {
356533,
},
["9.1  Maw Assault - Bastion - Quest \"Saved By the Bell\" - Visible Interact Sparkles - East (MDE)"] = {
356534,
},
["[DNT] Anima Drop Target"] = {
356543,
},
["Necrotic Wounds: Heal"] = {
356544,
},
["Deploy Anima"] = {
356545,
356546,
},
["Radiant Pulse"] = {
356548,
},
["Champion Ability"] = {
356550,
},
["[DNT] Send Event 78761 On Enter Combat"] = {
356551,
},
["[DNT] Drop Quest Complete?"] = {
356554,
},
["[DNT] Temporal Dragon Spawn In VFX"] = {
356556,
356557,
356558,
},
["Bounced!"] = {
356559,
357799,
},
["Inspect Egg"] = {
356561,
},
["Shackles of Malediction"] = {
356565,
356566,
356567,
356568,
},
["Tortured"] = {
356569,
358992,
},
["[DNT] Aura Vendor AreaTrigger"] = {
356570,
356574,
356575,
359442,
},
["[DNT] Ping: Place Animate Cores"] = {
356572,
},
["Follower: Chachi the Artiste"] = {
356577,
},
["Follower: Madame Iza"] = {
356578,
},
["Follower: Lucia"] = {
356579,
},
["Follower: Hermestes"] = {
356580,
},
["Follower: Cromas the Mystic"] = {
356581,
},
["Follower: Auric Spiritguide"] = {
356582,
},
["Follower: Sulanoom"] = {
356583,
},
["Follower: Elwyn"] = {
356584,
},
["Follower: Yanlar"] = {
356585,
},
["Follower: Lyra Hailstorm"] = {
356586,
},
["Follower: Enceladus"] = {
356587,
},
["Follower: Deathfang"] = {
356588,
},
["Showing"] = {
356589,
},
["Unrepentant Rage"] = {
356590,
},
["Bountiful Brew"] = {
356592,
364860,
386949,
},
["Unraveling Energy"] = {
356593,
},
["Korrak's Revenge: On Aura Removed Start Quest"] = {
356595,
},
["[DNT] Credit: Relic Archived"] = {
356603,
},
["Chaos Brand - Shadow"] = {
356604,
},
["Indulgent Vindication"] = {
356607,
},
["[DNT] Summon Al'firim"] = {
356609,
356610,
},
["[DNT] Ping: Relic Archived"] = {
356611,
},
["Alloy-Warping Facetor"] = {
356613,
},
["Jealous Posession"] = {
356614,
},
["Chaos Brand - Fire"] = {
356616,
},
["Pouch of Razor Fragments"] = {
356618,
356620,
364740,
},
["Chaos Brand - Nature"] = {
356621,
},
["Conversation: No Quiz [DNT]"] = {
356623,
},
["Chaos Brand - Frost"] = {
356626,
},
["Betray Ve'nari Immediately [DNT]"] = {
356627,
},
["Grant Power: Calculated Assault"] = {
356628,
},
["Betray Ve'nari Eventually  [DNT]"] = {
356629,
},
["Loyal to Ve'nari [DNT]"] = {
356630,
},
["Summon Air Blade"] = {
356631,
},
["Chaos Brand - Arcane"] = {
356632,
},
["Throw Viscous Concoction"] = {
356633,
},
["Lightning Nitro"] = {
356635,
},
["Destroy Pylon [DNT]"] = {
356636,
},
["500 Stygia"] = {
356637,
},
["Throw Healthy Dosage"] = {
356638,
},
["KO Scatterpack"] = {
356639,
356644,
356645,
},
["Stitch Wounds"] = {
356642,
357769,
358403,
},
["Summon Vil'thras"] = {
356643,
},
["[DNT] Gate"] = {
356648,
},
["Moving [DNT]"] = {
356655,
1229289,
1250773,
},
["Chaotic Imprint - Shadow"] = {
356656,
},
["Chaotic Imprint - Arcane"] = {
356658,
},
["Chaotic Imprint - Frost"] = {
356659,
},
["Chaotic Imprint - Nature"] = {
356660,
},
["Chaotic Imprint - Fire"] = {
356661,
},
["Refractive Shield"] = {
356662,
},
["Refractive Burst"] = {
356663,
},
["Refracted"] = {
356669,
},
["Escorting Assault Supplies"] = {
356670,
},
["Lamentation"] = {
356671,
356673,
356674,
356675,
},
["Grant Power: Refractive Shield"] = {
356672,
},
["Zovaal's Dark Carafe"] = {
356676,
356683,
356688,
},
["Anima Tasting"] = {
356677,
},
["[DNT] Trade"] = {
356678,
},
["Rogue Missiles"] = {
356679,
},
["Decanted Warsong"] = {
356687,
},
["Third Wind"] = {
356689,
},
["Mark For Death"] = {
356690,
356692,
356712,
},
["[DNT] Eligible To Trade"] = {
356691,
},
["Busy Trader"] = {
356694,
},
["Complete Steps (DNT)"] = {
356698,
356782,
356861,
356872,
356906,
},
["Faeline Harmony"] = {
356705,
364861,
},
["Wild Kingdom"] = {
356707,
358250,
},
["Questionable Mawshrooms"] = {
356708,
356709,
356715,
356754,
},
["Can I Leave Yet [DNT]"] = {
356710,
356725,
356728,
},
["Haulin"] = {
356711,
},
["Mutterings of Ner'zhul"] = {
356713,
},
["Rogue Missile Damage"] = {
356718,
},
["Chimaeral Sting"] = {
356719,
},
["Scorpid Venom"] = {
356723,
},
["Being Ambushed [DNT]"] = {
356724,
356726,
356729,
},
["Spider Venom"] = {
356727,
},
["Viper Venom"] = {
356730,
},
["Hellscream's Burden"] = {
356731,
357045,
},
["VK Plasma Rifles"] = {
356735,
},
["VK Plasma Rifle Damage"] = {
356737,
},
["Fool's Wager"] = {
356740,
356779,
},
["Hips' Spare Fedora"] = {
356742,
},
["Bewitching Little Hat"] = {
356743,
},
["Mount Speed Mod: Dragon Companion Speed Tier 1"] = {
356747,
},
["Mount Speed Mod: Dragon Companion Speed Tier 2"] = {
356748,
},
["Mount Speed Mod: Dragon Companion Speed Tier 3"] = {
356749,
},
["Adjust Weapon"] = {
356750,
356752,
356753,
},
["Final Boss Torment Spawn Spell"] = {
356755,
},
["[DNT] Carry Stuff"] = {
356756,
367297,
},
["BF's Slipsauce"] = {
356757,
357457,
},
["[DND] Oil Slicked"] = {
356761,
},
["[DNT] Carry Food Stuffs"] = {
356762,
},
["Mawsworn Shield"] = {
356764,
356928,
},
["[DNT] Serve Food"] = {
356765,
},
["Mawsworn Bulwark"] = {
356770,
356804,
356805,
356807,
},
["Repair Carriage"] = {
356771,
},
["Swinging Hoop"] = {
356772,
356856,
},
["Fae Exposure"] = {
356773,
356774,
},
["Successful Wager"] = {
356778,
},
["Attentive"] = {
356786,
403883,
},
["[DND] Cosmetic - Spin Out"] = {
356787,
},
["Raging Vesper Vortex"] = {
356789,
364733,
},
["Tazavesh Portal"] = {
356792,
356793,
},
["Malganis Update Credit [DNT]"] = {
356797,
},
["Failed Wager"] = {
356799,
},
["Play Scene [DNT]"] = {
356800,
377238,
377398,
377400,
377430,
400708,
401051,
405187,
406111,
406135,
406136,
406137,
412521,
413102,
416080,
421280,
421869,
424453,
425148,
426326,
428069,
433274,
433529,
434123,
435400,
436050,
440712,
449893,
449902,
449903,
449904,
449905,
459822,
460653,
461334,
461458,
462923,
462925,
462927,
462928,
462943,
462944,
463952,
464238,
466558,
468611,
468678,
469170,
470980,
1215041,
1216396,
1217229,
1217687,
1217809,
1217814,
1218361,
1223136,
1224206,
1224986,
1225169,
1225874,
1232563,
1235138,
1239998,
1256095,
1264208,
1266499,
1271917,
1280214,
1281599,
},
["Holy Lightstrider"] = {
356802,
},
["Grab Bunny [DNT]"] = {
356806,
},
["Devastation Evoker"] = {
356809,
462076,
1256943,
1286123,
},
["Preservation Evoker"] = {
356810,
462078,
1256944,
},
["Frustrated Disjoint"] = {
356812,
},
["Initial Evoker"] = {
356816,
},
["Mawsworn Slam"] = {
356817,
356819,
357114,
},
["Sinister Teachings"] = {
356818,
364859,
},
["Deadly Flames"] = {
356820,
},
["Bear Claw Mine"] = {
356821,
},
["Bear Claw Mine Damage"] = {
356823,
},
["Tiny Dancing Shoes"] = {
356827,
357540,
360831,
},
["Dripping Fang"] = {
356828,
356829,
356831,
},
["[DNT] Arm VFX Right"] = {
356830,
},
["[DNT] Arm VFX Left"] = {
356832,
},
["[DNT] Summon Tauralus"] = {
356833,
356834,
},
["[DNT] Cancel Tauralus"] = {
356836,
},
["[DNT] Ping Tauralus"] = {
356837,
},
["Thrill of Battle"] = {
356838,
},
["[DNT] Area Trigger Visual"] = {
356839,
356841,
361642,
400938,
409390,
410347,
410817,
418411,
436813,
437459,
468793,
1239457,
1245548,
1251662,
1265514,
1269262,
1292134,
1293492,
1294196,
1302980,
1308782,
1312074,
},
["Maw Spirit (DNT)"] = {
356840,
},
["[DNT] Blood Stains"] = {
356842,
1232653,
},
["Black Flames"] = {
356844,
},
["Explosive Mawspheres"] = {
356853,
},
["Phylactery Revives Kel'Thuzad Cosmetic"] = {
356859,
356876,
356879,
},
["Rockin' Tunes"] = {
356860,
},
["Domination Runeward"] = {
356863,
356867,
},
["North Side  Rename Spawn Spell"] = {
356864,
},
["Crashing Death"] = {
356865,
356869,
356875,
},
["[DNT] Serve Drink"] = {
356866,
473534,
1226651,
},
["Domination Rune"] = {
356871,
},
["Domination Runes"] = {
356873,
},
["Play Movie and Despawn Summons"] = {
356874,
},
["Heart of the Fae"] = {
356877,
356881,
364856,
},
["[DNT] Poorly Forged Security Credentials"] = {
356878,
},
["Flight Taken"] = {
356883,
},
["[DNT] Ghostly Appearance"] = {
356889,
},
["[DNT] RTC Maldraxxus"] = {
356891,
},
["Sigil of the Venthyr Creation"] = {
356895,
},
["[DNT] Passable Forged Security Credentials"] = {
356899,
},
["initial Khaliiq RP done [DNT]"] = {
356909,
},
["Battle Charged"] = {
356910,
},
["Metallic Resonance"] = {
356911,
},
["Tauralus Bayonet"] = {
356912,
},
["Giant's Maw"] = {
356913,
},
["Chain of Custody"] = {
356929,
356930,
356932,
357691,
},
["Deliver Relic"] = {
356931,
356933,
356934,
356935,
356936,
356937,
356938,
356939,
356940,
1245757,
},
["Winds of Icecrown"] = {
356941,
356986,
},
["Emerge from the Deep"] = {
356944,
356945,
356946,
},
["Maw Lieutenant A Interaction Marker Dummy [DNT]"] = {
356947,
},
["Maw Lieutenant B Interaction Marker Dummy [DNT]"] = {
356948,
},
["Maw Lieutenant C Interaction Marker Dummy [DNT]"] = {
356949,
},
["Maw Lieutenant D Interaction Marker Dummy [DNT]"] = {
356950,
},
["Unleash Torment"] = {
356951,
},
["Perpetual Torment"] = {
356952,
356953,
},
["Mawshade Ritual"] = {
356956,
},
["Reliquary Research"] = {
356960,
},
["Kindred Beasts"] = {
356962,
},
["Cries of Terror"] = {
356963,
356966,
356969,
},
["Mawsworn Fury"] = {
356965,
},
["Hyperlight Backhand"] = {
356967,
},
["Haunted Mask"] = {
356968,
},
["Otherworldly Fury"] = {
356970,
},
["Defiling Dreadslam"] = {
356981,
356982,
357364,
357365,
},
["[DNT] Party Aura"] = {
356983,
},
["Wrathful Storm"] = {
356987,
356988,
},
["Rock Climbing Gear"] = {
356998,
},
["Holding On"] = {
357003,
371801,
400210,
406852,
},
["[DNT] Customs Entrance Teleport"] = {
357004,
},
["Consume Wrath"] = {
357011,
357015,
357017,
},
["High Pitched Whistle"] = {
357012,
},
["Consecutive Concussion"] = {
357018,
357021,
357025,
},
["Lightshard Retreat"] = {
357019,
357197,
357200,
357201,
},
["Preparing Offering Kit"] = {
357020,
},
["[DNT] Aura Update Interact"] = {
357022,
},
["[DNT] Ping The Gang"] = {
357024,
},
["[DNT] Ping: Main Console"] = {
357026,
},
["Hyperlight Bomb"] = {
357029,
357042,
},
["Ominous Shard of Bek"] = {
357031,
},
["Ominous Shard of Jas"] = {
357032,
},
["Ominous Shard of Rev"] = {
357033,
},
["Ominous Shard of Cor"] = {
357034,
},
["Ominous Shard of Kyr"] = {
357035,
},
["Ominous Shard of Tel"] = {
357036,
},
["Ominous Shard of Dyz"] = {
357037,
},
["Ominous Shard of Oth"] = {
357038,
},
["Ominous Shard of Zed"] = {
357040,
},
["Warmed Heart"] = {
357044,
},
["Jump to End Point [DNT]"] = {
357048,
},
["Desolate Shard of Bek"] = {
357049,
},
["Desolate Shard of Jas"] = {
357050,
},
["Desolate Shard of Rev"] = {
357051,
},
["Desolate Shard of Cor"] = {
357052,
},
["Desolate Shard of Kyr"] = {
357053,
},
["Desolate Shard of Tel"] = {
357054,
},
["Desolate Shard of Dyz"] = {
357055,
},
["Desolate Shard of Oth"] = {
357056,
},
["Desolate Shard of Zed"] = {
357057,
},
["Foreboding Shard of Bek"] = {
357058,
},
["Foreboding Shard of Jas"] = {
357060,
},
["Foreboding Shard of Rev"] = {
357061,
},
["Foreboding Shard of Cor"] = {
357062,
},
["Foreboding Shard of Kyr"] = {
357063,
},
["Foreboding Shard of Tel"] = {
357064,
},
["Foreboding Shard of Dyz"] = {
357065,
},
["Foreboding Shard of Oth"] = {
357066,
},
["Foreboding Shard of Zed"] = {
357067,
},
["Portentous Shard of Oth"] = {
357068,
},
["Portentous Shard of Bek"] = {
357069,
},
["Portentous Shard of Jas"] = {
357071,
},
["Portentous Shard of Rev"] = {
357072,
},
["Portentous Shard of Cor"] = {
357073,
},
["Portentous Shard of Kyr"] = {
357074,
},
["Portentous Shard of Tel"] = {
357075,
},
["Portentous Shard of Dyz"] = {
357076,
},
["Portentous Shard of Zed"] = {
357077,
},
["Heart Warming"] = {
357078,
},
["Spill the Tea"] = {
357079,
},
["Black Bolt"] = {
357083,
},
["Release Their Screams"] = {
357087,
357090,
},
["[DNT] Kill Credit: Tea"] = {
357088,
},
["Cleave Flesh"] = {
357091,
357239,
},
["[DNT] Kill Credit: Situation"] = {
357092,
},
["[DNT] Bear Credit"] = {
357093,
},
["[DNT] Moar Bears"] = {
357095,
},
["Cosmetic - Carry Barrel"] = {
357099,
},
["Cosmetic - Carry Box"] = {
357100,
370841,
},
["Raid Portal: Oribos"] = {
357102,
},
["Lumbering Smash"] = {
357108,
},
["Arcane Stasiswave"] = {
357109,
},
["Mawchains"] = {
357110,
},
["[DNT] Automa Sound Test - Talk Emote"] = {
357111,
},
["Mawsworn Fervor"] = {
357115,
},
["[DNT] Automa Sound Test - Talk Question Emote"] = {
357117,
},
["[DNT] Automa Sound Test - Talk Exclaim Emote"] = {
357118,
},
["Final Offering"] = {
357122,
},
["Bloodcurdling Howl"] = {
357123,
},
["Agony Harvest"] = {
357125,
357126,
357127,
},
["Gaoler's Chains"] = {
357128,
357129,
360158,
},
["Monstrosity's Boon"] = {
357141,
},
["Ember Spike"] = {
357143,
},
["Detecting (DNT)"] = {
357151,
},
["[DNT] Kill Credit: Tea Shenanigans Done"] = {
357156,
},
["Tea-ed Off"] = {
357158,
},
["Studious Comprehension"] = {
357163,
357168,
},
["[DNT] You Did It"] = {
357164,
},
["Tome of Monstrous Constructions"] = {
357169,
},
["Empowered Volley"] = {
357172,
357173,
357177,
},
["Odyn Wants Everyone Silent (DNT)"] = {
357175,
},
["[DNT] Ping Bear"] = {
357176,
},
["Energize (Fills in 70s) [DNT]"] = {
357178,
},
["Cancel Odyn Wants Everyone Silent (DNT)"] = {
357180,
},
["Strength in Fealty"] = {
357185,
},
["Double Technique"] = {
357188,
357189,
1245669,
1245677,
},
["Star Vulnerability"] = {
357190,
357700,
},
["Theotar's Taste Tester"] = {
357191,
},
["Dark Flurry"] = {
357192,
},
["Summon Marauder"] = {
357193,
},
["Cancel Auras for Quest on Abort  (DNT)"] = {
357195,
},
["Theotar Gossip (JDA)"] = {
357202,
},
["Pyre"] = {
357211,
357212,
373467,
373471,
373630,
393568,
431148,
431151,
431152,
1236970,
},
["Empowered Flight (Forced)"] = {
357215,
},
["Release Souls"] = {
357219,
357220,
357221,
1271067,
1271075,
},
["Drifting Star"] = {
357226,
357228,
},
["Chronolight Enhancer"] = {
357229,
},
["Wandering Pulsar"] = {
357238,
357256,
},
["Pulsar Visual"] = {
357241,
},
["Roaring Heat"] = {
357242,
357257,
357258,
},
["Summon Stonewright"] = {
357244,
},
["Summon Uther"] = {
357246,
366486,
},
["Summon Moonberry"] = {
357250,
},
["Assemble Covenant Allies"] = {
357251,
372041,
372042,
372043,
},
["Drink Soul"] = {
357259,
357262,
357270,
},
["[PH] Test Vehicle Summon"] = {
357264,
},
["[DND] Summon - Vehicle - A Triangle Car"] = {
357265,
},
["Dragontail Roundhouse"] = {
357266,
},
["Zovaal's Hellfire"] = {
357267,
357268,
357269,
357272,
357273,
357324,
},
["Meteorfall"] = {
357271,
357274,
},
["Stargazing"] = {
357276,
},
["Despawn Pulsar"] = {
357277,
},
["Death Chill"] = {
357278,
357279,
357282,
357283,
},
["Fountain of Pain"] = {
357280,
},
["Energy Slash"] = {
357281,
1231315,
1231759,
},
["Reinvigorate"] = {
357284,
},
["[DNT] Ping Little Bear"] = {
357285,
},
["River's Grasp"] = {
357286,
357288,
},
["Satchel of Security"] = {
357287,
},
["Spirit of Ka-Sha"] = {
357293,
357318,
357326,
357335,
},
["Heat Siphon"] = {
357294,
357297,
357303,
357304,
},
["[DNT] Test Spell"] = {
357296,
400151,
415647,
1294922,
},
["Isolated Prey"] = {
357300,
357305,
357323,
388113,
},
["Night Glaive"] = {
357320,
357322,
357529,
357671,
},
["Heat Vent"] = {
357321,
},
["Soulflame Torrent"] = {
357327,
357328,
357329,
357331,
357333,
},
["Sundog Beams"] = {
357336,
},
["[[DND] Summon Tracking Missile 1"] = {
357338,
},
["[DND] Summon Tracking Missile 2"] = {
357339,
},
["[DND] Summon Tracking Missile 3"] = {
357342,
},
["Flames of Fate"] = {
357343,
357350,
357351,
357352,
357353,
},
["[DND] Summon Tracking Missile 1a - Area Trigger"] = {
357344,
},
["Sundog Beam"] = {
357346,
},
["Destiny's Shield"] = {
357354,
},
["Cinderwaves"] = {
357356,
357357,
357422,
357423,
},
["Fiery Flail"] = {
357359,
357360,
357361,
},
["Phase: Hide Korthia Intro Players [DNT]"] = {
357368,
},
["Sharpen Steel"] = {
357369,
},
["[DND] Tracking Missile Damage Dummy Signal"] = {
357372,
},
["Banishment Sentence"] = {
357374,
357376,
357378,
357380,
357411,
},
["[DND] Target Lock"] = {
357375,
},
["Jailer's Deluxe Cell"] = {
357381,
357383,
},
["Unlocking Secrets"] = {
357382,
357385,
357386,
},
["Flaming Forgeshards"] = {
357387,
357388,
357389,
357390,
},
["Tal-Galan First Meeting"] = {
357393,
},
["Harrowing Blast"] = {
357394,
357396,
357397,
357398,
},
["Sire Denathrius's Surprise!"] = {
357401,
},
["Soul Bolt Volley"] = {
357402,
},
["Dischordant Song"] = {
357404,
},
["Summon Dirt Devil"] = {
357405,
},
["Summon Battle Trak"] = {
357406,
},
["Summon Havac"] = {
357407,
},
["Frost-Tinged Carapace Spikes"] = {
357409,
},
["Evolved Mawshrooms"] = {
357410,
357433,
},
["Stop Scaring [DNT]"] = {
357412,
},
["Start Scaring [DNT]"] = {
357413,
},
["Flameforged Embers"] = {
357414,
357415,
357416,
357417,
357418,
},
["Ping Theotar: Summon [DNT]"] = {
357420,
},
["Ping Theotar: Desummon [DNT]"] = {
357421,
},
["Conjuring Vision"] = {
357424,
},
["Dismiss Vision"] = {
357425,
},
["Seeds of Fire"] = {
357429,
357430,
357435,
},
["Seed of Fire"] = {
357434,
357583,
},
["Infectious Solo"] = {
357436,
1244563,
},
["Steward's First Feather"] = {
357437,
357666,
},
["Hollow Roots"] = {
357441,
357449,
357455,
},
["Hungering Roots"] = {
357442,
357443,
},
["[DNT] Artifact Creation"] = {
357444,
357456,
},
["So'leah Death Effects [DNT]"] = {
357446,
},
["Oil Slicked Spin Out"] = {
357458,
},
["Maw-Ocular View"] = {
357459,
},
["Miniature Shadow Realm"] = {
357460,
357463,
357470,
357474,
357475,
357476,
357477,
},
["Stuffed!"] = {
357461,
408747,
408750,
408751,
415032,
},
["Theotar's Neverending Feast"] = {
357462,
},
["Slowing Field"] = {
357464,
358416,
},
["Tal-Galan Walk"] = {
357465,
},
["KO Scatterpack Armed"] = {
357466,
},
["KO Scatterpack Damage"] = {
357467,
},
["Forever Feasting"] = {
357469,
},
["[DND] KO Scatterpack Trigger"] = {
357471,
},
["Star Relic Prop"] = {
357472,
},
["[DNT] Artifact Collection"] = {
357473,
},
["Shade Dust"] = {
357478,
},
["Convocation of Elune"] = {
357479,
},
["Bonestorming"] = {
357480,
},
["[DNT] Sax"] = {
357484,
},
["Musical Fixation"] = {
357485,
357572,
},
["Reinforcing the Assault"] = {
357487,
357488,
357490,
},
["Ashen Liniment"] = {
357489,
},
["Covenants Arrive (DNT)"] = {
357492,
},
["Perpetual Paralysis"] = {
357495,
357500,
},
["Life Spike"] = {
357497,
},
["REUSE ME - Unused Spell"] = {
357501,
},
["Sentinel's Ward"] = {
357502,
357504,
},
["Bonechill Clap"] = {
357507,
357510,
},
["Drumroll"] = {
357513,
357517,
412750,
412755,
},
["Bonechill Tomb"] = {
357515,
358256,
358258,
358269,
},
["Soulshift"] = {
357516,
357521,
},
["Pull of the Void"] = {
357518,
357651,
},
["[DNT] Sticks"] = {
357519,
},
["[DNT] Guitar"] = {
357523,
},
["Legend of the Animaswell"] = {
357528,
358935,
358936,
358937,
358939,
},
["[DNT] Player Pings Emeni"] = {
357530,
},
["Doom Swarm"] = {
357535,
357536,
357539,
357561,
},
["[DNT] Disassemble"] = {
357537,
},
["Summon Little Abom"] = {
357538,
},
["Rip Chord"] = {
357542,
},
["Lingering Doom"] = {
357544,
},
["Maldraxxi Relic"] = {
357545,
},
["Racer Customizer 19.9.3"] = {
357546,
},
["Kyrian Relic"] = {
357548,
},
["Wild Hunt Relic"] = {
357552,
},
["Self-Embalming Kit"] = {
357556,
},
["Harvester Relic"] = {
357562,
},
["Next Color"] = {
357563,
},
["Flaming Gauntlets"] = {
357565,
357566,
},
["[DNT] Owl Visage"] = {
357568,
},
["[DNT] Emeni Clone Ping"] = {
357570,
},
["Stygian Wildfire"] = {
357573,
357576,
357578,
357580,
},
["Champion's Brand"] = {
357575,
},
["[DNT] Teleport to Font of Fealty"] = {
357579,
},
["Champion's Mastery"] = {
357582,
},
["Champion's Brutality"] = {
357584,
},
["Render Tribute"] = {
357585,
358607,
358617,
358618,
358620,
358621,
},
["Eyes of Elune"] = {
357586,
},
["Elune's Judgment"] = {
357587,
},
["Burden of Divinity"] = {
357589,
357773,
359003,
},
["Sleeping Armaments"] = {
357590,
357594,
},
["Chilling Rend"] = {
357591,
},
["Sleeping Armanents"] = {
357592,
357593,
},
["Elune's Judgement"] = {
357597,
},
["Previous Color"] = {
357599,
},
["Select and Summon"] = {
357600,
},
["Exposed Threads of Fate"] = {
357602,
357611,
357612,
357613,
357614,
357615,
357686,
358546,
},
["Siegebreaker's Stand"] = {
357604,
357607,
},
["[DNT] Emeni Done Ping"] = {
357606,
},
["Dagger of Necrotic Wounding"] = {
357609,
},
["Maw Fog"] = {
357622,
},
["Summon Test Bot"] = {
357624,
357625,
},
["Deathchill Vent"] = {
357631,
357638,
},
["Night Warriors' Counsel"] = {
357632,
},
["[DNT] Hammering State"] = {
357637,
},
["Frostsoul Ward"] = {
357641,
},
["Light Params: Adamant Vaults"] = {
357642,
},
["Uther Clone Active"] = {
357645,
},
["Uther Clone Despawned"] = {
357647,
},
["Jaina Clone Active"] = {
357648,
},
["Jaina Clone Despawned"] = {
357649,
},
["Next Model"] = {
357654,
},
["Previous Model"] = {
357655,
},
["Crystalshards"] = {
357657,
},
["Hurl Crystalshards"] = {
357658,
357659,
},
["Maintain: Dragon 1 [DNT]"] = {
357660,
},
["Summon: Dragon 1 [DNT]"] = {
357661,
},
["Bolvar Clone Active"] = {
357662,
},
["Bolvar Clone Despawned"] = {
357663,
},
["Crystalline Flesh"] = {
357664,
357665,
},
["Glass Cannon"] = {
357667,
357668,
357669,
357670,
372260,
390428,
1333209,
},
["Torturous Might"] = {
357672,
357673,
},
["Holding Mushroom"] = {
357676,
},
["Sword of Severing (Sound Only)"] = {
357680,
},
["Willbreaker's Wrath"] = {
357682,
357683,
357684,
357685,
},
["Wracking Gaze"] = {
357687,
},
["[DNT] Ping Lightning"] = {
357690,
},
["So'leah Health Threshold [DNT]"] = {
357693,
},
["Executioner's Idle [DNT]"] = {
357694,
},
["Falling Boulder [DNT]"] = {
357695,
},
["Soulcage [DNT]"] = {
357696,
},
["[DNT] Spike Ball Death"] = {
357698,
359093,
359095,
365538,
},
["Channeling [DNT]"] = {
357699,
},
["[DNT] Spike Ball Precast Swirl"] = {
357702,
},
["Shadowstorm"] = {
357703,
357704,
357705,
},
["Volcanic Plumage"] = {
357706,
},
["[DNT] Spike Ball Teleport"] = {
357709,
},
["Cascading Horrors"] = {
357711,
357712,
357714,
357715,
358861,
},
["[DNT] Devourers Swarm"] = {
357713,
},
["[DNT] Anima Explosion"] = {
357717,
},
["[DNT] Intermission Cleanup"] = {
357718,
1218291,
},
["Blasphemy"] = {
357728,
357729,
357730,
357731,
361989,
361990,
361991,
361999,
364239,
366933,
367680,
387161,
},
["Final Scream"] = {
357735,
359494,
},
["[DNT] Heat Gain"] = {
357737,
},
["Defensive Field"] = {
357738,
},
["Maw Power (Start at 15)  [DNT]"] = {
357744,
},
["[DND] RRR Set My Color"] = {
357746,
},
["Minigrue Train Wrecker"] = {
357752,
},
["Sigil of the Kyrian"] = {
357753,
},
["[DNT] Al'dalil Exit with Bow"] = {
357756,
},
["Sigil of the Venthyr"] = {
357767,
},
["Speed Talents Quests Clear"] = {
357770,
},
["Sigil of the Necrolords"] = {
357771,
},
["Sigil of the Night Fae"] = {
357772,
},
["[DND] Customizer - summon consoles"] = {
357774,
},
["Broken Mirror"] = {
357778,
},
["Summoning Death Gate"] = {
357779,
358113,
},
["Gromit Scream"] = {
357787,
},
["[DNT] Aldalil Arrives"] = {
357789,
},
["Speed Talent 1 Quest Flag"] = {
357790,
},
["Speed Talent 2 Quest Flag"] = {
357791,
},
["Speed Talent 3 Quest Flag"] = {
357792,
},
["Duration Talent Quest 1 Flag"] = {
357793,
},
["Duration Talent Quest 2 Flag"] = {
357794,
},
["Duration Talent Quest 3 Flag"] = {
357795,
},
["Duration Talent Quest Unlimited Flag"] = {
357796,
},
["Fire From Above"] = {
357797,
359020,
359027,
359031,
},
["[DNT] Bounce Check"] = {
357800,
357801,
357802,
357803,
357804,
357805,
357806,
357807,
357808,
357809,
357909,
},
["Regenerative Fungus"] = {
357814,
359164,
},
["Huntsman's Horn"] = {
357817,
357818,
},
["Pendant of the Martyr"] = {
357820,
358855,
},
["Martyrdom"] = {
357821,
362422,
363893,
},
["Boss Spawn Battleroar - SOUND ONLY [DNT]"] = {
357822,
},
["Heated"] = {
357823,
},
["Martyred"] = {
357824,
},
["Vial of Desperation"] = {
357825,
357826,
},
["Gavel of Judgement"] = {
357829,
357830,
},
["Gavel of Judgement: Recess"] = {
357831,
},
["Words of Purity"] = {
357833,
357836,
},
["Handbook of Uncivil Etiquette"] = {
357834,
},
["Rude Interruption"] = {
357835,
},
["Portable Feeding Trough"] = {
357842,
},
["Gathering Sigils"] = {
357846,
},
["Stabilizing Diamond Alembic"] = {
357847,
},
["Signet of Bolstering"] = {
357848,
},
["Bolstering Courage"] = {
357850,
},
["Add Dead"] = {
357851,
358114,
},
["Bolstering"] = {
357852,
},
["Diamond Alembic"] = {
357853,
357855,
},
["[DNT] I'ma Let You Finish But--"] = {
357854,
},
["Activate Empowerment"] = {
357857,
357861,
357868,
357874,
358804,
},
["Loot me!"] = {
357858,
},
["Molten Inferno!!!!!!!!"] = {
357859,
},
["The Stygian King's Barbs"] = {
357863,
357865,
},
["Raging Battle-Axe"] = {
357864,
357866,
357867,
},
["Soulrot Torrent"] = {
357872,
357880,
},
["Soulrot Blast"] = {
357873,
357875,
357877,
357878,
357879,
357881,
},
["Sigils Acquired"] = {
357884,
},
["Condensed Anima Sphere"] = {
357888,
357945,
357946,
},
["Pedestal of Utter Hubris"] = {
357889,
357892,
357894,
359119,
},
["Air: Summon Toy [DNT]"] = {
357893,
},
["In The Presence of Hubris"] = {
357895,
},
["Crumbling Bulwark"] = {
357897,
357898,
},
["Zephyr's Catch"] = {
357899,
},
["Bottle of Sanguine Ichor"] = {
357900,
357901,
},
["Adaptive Armor Fragment"] = {
357902,
357972,
357973,
},
["Hat [dnt]"] = {
357904,
429583,
},
["Play RTC: Maw Escape Helya (DNT)"] = {
357906,
},
["[DNT] Password Remind"] = {
357910,
},
["Earth: Summon Toy [DNT]"] = {
357911,
},
["Earthen Tether"] = {
357912,
357916,
357924,
},
["[DNT] Test Effect 1"] = {
357913,
357917,
357918,
},
["Stygian Rampage"] = {
357915,
},
["Swagsnout Gromit"] = {
357922,
357923,
357939,
357942,
357962,
357968,
357982,
357998,
359009,
359010,
359012,
},
["Soulbreaker"] = {
357925,
357927,
357929,
357931,
358273,
},
["Bouncing Frenzy"] = {
357926,
357933,
},
["Archivists' Progress"] = {
357930,
},
["Tethered to the Earth"] = {
357934,
},
["Archivists' Codex"] = {
357935,
},
["Spawn Spell"] = {
357937,
},
["Stygian Rain"] = {
357944,
357950,
357951,
},
["Thrall Clone Active"] = {
357947,
},
["Thrall Clone Despawned"] = {
357948,
},
["Magebane Ward"] = {
357955,
357956,
},
["Magebane"] = {
357957,
},
["Water: Summon Toy [DNT]"] = {
357958,
},
["Water: Summon Toy (Summon) [DNT]"] = {
357960,
},
["Slippery Stream"] = {
357965,
357974,
},
["Haunting Chains"] = {
357967,
357975,
358601,
},
["Haunting Shout"] = {
357970,
},
["[DND] Test Vehicle - Summon Clone"] = {
357976,
},
["Slippery Surfer"] = {
357978,
357989,
357997,
},
["Mass Torment"] = {
357979,
357988,
},
["Coalescing Energy"] = {
357981,
},
["Pillage Hope"] = {
357991,
357995,
358038,
},
["Teleport to Odyn's Hall (DNT)"] = {
357999,
},
["[DNT] Cosmetic Smoke Pillar"] = {
358001,
},
["Serving"] = {
358002,
1213673,
1213680,
1213683,
1247588,
1291417,
},
["Unleashed Soulstorm"] = {
358004,
358005,
358006,
358007,
},
["Fire: Summon Toy [DNT]"] = {
358010,
},
["Binding Torment"] = {
358014,
},
["Focusing Prism"] = {
358016,
358019,
358022,
358036,
358141,
358142,
358143,
358145,
358150,
358151,
358152,
358153,
358156,
358157,
358158,
358159,
358163,
358166,
358172,
358173,
358174,
358175,
358176,
358177,
},
["[DND] Summon - Vehicle - B Muscle Car"] = {
358021,
},
["[DND] Summon - Vehicle - C Bug Car"] = {
358025,
},
["[DND] Summon - Vehicle - D Tank Car"] = {
358027,
},
["[DND] Summon - Vehicle - E Hover Car"] = {
358028,
},
["Maw Essence"] = {
358029,
358030,
358031,
358032,
358033,
},
["Flawless Fate"] = {
358035,
358037,
},
["Coagulate Oozlings"] = {
358039,
358040,
358043,
358044,
358045,
},
["Furious Storm"] = {
358041,
358049,
},
["[DNT] Fe'tajid Interact"] = {
358046,
},
["Relic Breaker"] = {
358047,
358051,
358054,
},
["Caustic Ooze"] = {
358048,
358050,
358052,
},
["Painwaves"] = {
358055,
358057,
358061,
},
["Mawsworn Bombardment"] = {
358063,
358065,
358066,
},
["Darkmist Bombardment"] = {
358064,
358067,
},
["Summon Night Fae Sigil"] = {
358071,
},
["Bound Blizzard"] = {
358072,
},
["Flayer's Pursuit"] = {
358073,
358074,
358076,
358078,
},
["Summon Necrolord Sigil"] = {
358077,
},
["Summon Kyrian Sigil"] = {
358080,
},
["Presenting Sigils"] = {
358081,
},
["Cry of Desolation"] = {
358082,
},
["Summon Venthyr Sigil"] = {
358083,
},
["Player Running Back to Try Again (DNT)"] = {
358087,
},
["Flaying Slam"] = {
358088,
},
["Tome of Small Sins"] = {
358092,
358309,
360416,
360423,
360431,
360433,
360446,
360556,
360558,
},
["Symphony of Misery"] = {
358096,
358097,
},
["Misery Bolt"] = {
358098,
},
["[DNT] Bounty Escapes"] = {
358099,
},
["Sigils Acquired (End of Channel)"] = {
358100,
},
["Darkmist"] = {
358101,
358102,
358103,
358104,
},
["Theotar's Favorite Tea"] = {
358111,
},
["Vorkai Shot"] = {
358115,
},
["Krrprripripkraak's Blessing"] = {
358119,
358120,
358121,
},
["Progenitor Forge"] = {
358128,
358132,
358133,
359692,
359693,
362388,
362389,
364125,
365287,
},
["[DNT] Cage up"] = {
358129,
},
["Surfing [DNT]"] = {
358137,
},
["Surfing: Tuskarr [DNT]"] = {
358138,
},
["Drop Focusing Prism"] = {
358139,
},
["Tal-Galan and Ve'nari RP Heard"] = {
358146,
},
["Surfing"] = {
358147,
358246,
},
["RP Chat Bubble on Tal-Galan"] = {
358148,
},
["Interact (Summon Surfboard) [DNT]"] = {
358149,
},
["Kael'thas and Accuser RP Heard"] = {
358161,
},
["RP Chat Bubble on Kael'thas"] = {
358162,
},
["Tapping"] = {
358165,
462130,
},
["Teleport to Danica After Fight (DNT)"] = {
358169,
},
["Icenado"] = {
358179,
358180,
},
["Banshee's Blades"] = {
358181,
358182,
358183,
},
["Banshee's Weapons"] = {
358184,
358185,
},
["[DNT] Missile Visuals to Guardians"] = {
358186,
358187,
},
["Infused with Anima"] = {
358188,
},
["Lingering Phantasma"] = {
358193,
358194,
358195,
},
["Burning Scythe"] = {
358196,
},
["Searing Scythe"] = {
358197,
},
["Black Heat"] = {
358198,
358199,
},
["[DNT] Vent Precast Visual"] = {
358200,
},
["[DNT] Vents Controller Aura"] = {
358201,
},
["[DNT] Flame Vent Trigger Visuals"] = {
358202,
},
["Master of the Bellows"] = {
358203,
},
["Bellows' Flames"] = {
358204,
},
["Incinerating Cleave"] = {
358205,
},
["Mawforged Weapon"] = {
358206,
358207,
358217,
358218,
358221,
358222,
},
["Mawforged Halberd"] = {
358208,
358209,
358210,
},
["Mawforged Blade"] = {
358211,
358212,
358223,
},
["[DNT] Auto-Attack Replacement"] = {
358213,
},
["Hymn of the End"] = {
358215,
358216,
},
["Empower Runeweapon"] = {
358225,
},
["[DNT] Blue Smoke"] = {
358233,
426453,
},
["[DNT] Smoke"] = {
358237,
},
["Summon Burning Stygia"] = {
358240,
},
["Radical Surfboard"] = {
358244,
},
["Firim's Core-Tap"] = {
358248,
358275,
359681,
359682,
359683,
360523,
360534,
360540,
360559,
360563,
363366,
363375,
363381,
363389,
363391,
363395,
363397,
363401,
365584,
366760,
366764,
},
["Interact (Summon Restless Wave) [DNT]"] = {
358249,
},
["Arvillo Wavechaser"] = {
358251,
},
["Adamant Vaults Bonus Toast"] = {
358253,
},
["Slime Chomp"] = {
358254,
},
["Use Attack Fist 1H Off"] = {
358257,
},
["Regain Balance"] = {
358263,
},
["Adjust Footing"] = {
358266,
},
["Neomote Charged"] = {
358276,
},
["Whispers of the Everliving"] = {
358277,
},
["Restless Waves"] = {
358280,
},
["See Reward [DNT]"] = {
358282,
},
["Reward Received [DNT]"] = {
358283,
},
["Add Keystone Affix: Tormented"] = {
358284,
},
["[DNT] Sound Success"] = {
358287,
358288,
358289,
358290,
358291,
420233,
420391,
},
["[DNT] Sound Fail"] = {
358292,
358293,
358294,
358295,
358296,
},
["Essence Ejection"] = {
358297,
358300,
358303,
358310,
},
["Energy Depletion"] = {
358301,
},
["Ping Ve'nari To Move (DNT)"] = {
358304,
},
["Entropic Detonation"] = {
358307,
},
["Up Tempo!"] = {
358311,
359019,
},
["Soultwisted Deathwalker"] = {
358319,
},
["\"Borrowed\" Power"] = {
358320,
},
["Binding Chains"] = {
358323,
358330,
358331,
358332,
365857,
365897,
},
["Play IGC Scene [DNT]"] = {
358324,
},
["Vortex of Suffering"] = {
358333,
358336,
358337,
},
["Left Arena of Glory (DNT)"] = {
358335,
},
["Cosmetic - ReadySpellDirected Breakable (Water)"] = {
358340,
},
["[DNT] Capture Visual Drab Gromit"] = {
358341,
},
["Brutal Spikes"] = {
358342,
358352,
358360,
358365,
},
["Disruptive Shout"] = {
358344,
384365,
384367,
},
["[DNT] Strength to Weakness Abandon"] = {
358346,
},
["Overwhelming Slam"] = {
358348,
},
["Effigy of Torment"] = {
358353,
358357,
358358,
358359,
358361,
},
["Worldeating Rift"] = {
358363,
358374,
358375,
358996,
},
["Worldeating Orb"] = {
358370,
},
["Spinning Scourge"] = {
358372,
358373,
358615,
358649,
},
["[DNT] Heirmir Teleport"] = {
358377,
},
["Cancel Aura - Movie"] = {
358378,
},
["channel beam visual [dnt]"] = {
358381,
},
["Ability Callout Enter Phase Start 01"] = {
358383,
},
["Summon Death Gate - Sound Only"] = {
358387,
},
["Ability Callout Enter Phase Start 02"] = {
358389,
},
["Ability Callout Enter Phase Start 03"] = {
358391,
},
["Ability Callout Phase End 01"] = {
358392,
},
["Ability Callout Phase End 02"] = {
358393,
},
["Ability Callout Phase End 03"] = {
358394,
},
["Crushing Hooves"] = {
358396,
},
["Despawn Swagsnout Gromit (DNT)"] = {
358397,
},
["Strange Vision"] = {
358399,
},
["Ability Callout Phylactery Destroyed 01"] = {
358400,
},
["[DNT]Imposter Clean Up"] = {
358401,
},
["Fishing (Cosmetic)"] = {
358402,
},
["Trial of Doubt"] = {
358404,
},
["Ability Callout Phylactery Destroyed 02"] = {
358405,
},
["Ability Callout Dark Evocation 01"] = {
358406,
358513,
},
["Ability Callout Dark Evocation 02"] = {
358407,
358559,
},
["Ability Callout Demolish 01"] = {
358408,
},
["Ability Callout Demolish 02"] = {
358409,
},
["Channel: Lava (CustomSpell03) [DNT]"] = {
358413,
},
["Powerup: Summon Lava Orb [DNT]"] = {
358414,
},
["Powerup: Drop Lava Orb [DNT]"] = {
358415,
},
["Channel: Lava Orb (Can Move) [DNT]"] = {
358417,
378432,
},
["Channel: Lava to Target (Orb) [DNT]"] = {
358418,
},
["Channel: Lava Orb (From Ground) [DNT]"] = {
358419,
},
["Ability Callout Frost Blast 01"] = {
358420,
},
["Ability Callout Frost Blast 02"] = {
358421,
},
["Channel: Sleep Zzz (With Aggro Change) - Head"] = {
358422,
},
["Flamebringer's Tempest"] = {
358424,
},
["Flame Tempest"] = {
358425,
358426,
358427,
},
["Drinking Mystic Water"] = {
358432,
},
["Death Knives"] = {
358433,
358434,
358463,
358499,
358516,
},
["Congealed Soul Shield"] = {
358436,
},
["Soulforged Breath"] = {
358444,
},
["Soulforged Flame"] = {
358445,
},
["Fallen Riders"] = {
358446,
359018,
},
["Soulforged Emberstorm"] = {
358448,
358451,
358453,
358454,
358455,
},
["Fallen Rider"] = {
358456,
358467,
},
["Ability Callout Glacial Wrath 01"] = {
358457,
},
["Ability Callout Glacial Wrath 02"] = {
358458,
},
["Destructive Greed"] = {
358462,
359014,
},
["9.1 - Torghast Raid - Encounter - Tarragrue - SOUND ONLY [DNT]"] = {
358469,
},
["9.1 - Torghast Raid - Encounter - Eye - SOUND ONLY [DNT]"] = {
358470,
},
["9.1 - Torghast Raid - Encounter - The Nine - SOUND ONLY [DNT]"] = {
358471,
},
["9.1 - Torghast Raid - Encounter - Garrosh Dormazain - SOUND ONLY [DNT]"] = {
358472,
},
["9.1 - Torghast Raid - Encounter - Fatescribe - SOUND ONLY [DNT]"] = {
358473,
},
["9.1 - Torghast Raid - Encounter - Ner'zhul - SOUND ONLY [DNT]"] = {
358474,
},
["9.1 - Torghast Raid - Encounter - Painsmith - SOUND ONLY [DNT]"] = {
358476,
},
["9.1 - Torghast Raid - Encounter - Kel'Thuzad - SOUND ONLY [DNT]"] = {
358478,
},
["Discordant Wail"] = {
358481,
},
["Horrific Surge"] = {
358483,
},
["9.1 - Torghast Raid - RP - SOUND ONLY [DNT]"] = {
358487,
},
["9.1 - Torghast Raid - Trash - SOUND ONLY [DNT]"] = {
358489,
},
["9.1 - Torghast Raid - MiniBoss - SOUND ONLY [DNT]"] = {
358490,
},
["9.1 - Torghast Tower - MiniBoss - SOUND ONLY [DNT]"] = {
358491,
},
["9.1 - Torghast Tower - RP - SOUND ONLY [DNT]"] = {
358492,
},
["9.1 - Torghast Tower - Trash - SOUND ONLY [DNT]"] = {
358493,
359213,
},
["Extract Shard"] = {
358498,
},
["[DNT] The Fatescribe Revealed RTC"] = {
358500,
},
["Ability Callout Howling Blizzard 01"] = {
358502,
},
["Ability Callout Howling Blizzard 02"] = {
358503,
},
["Decaying Grasp"] = {
358506,
},
["Ability Callout Oblivion's Echo 01"] = {
358507,
},
["Ability Callout Oblivion's Echo 02"] = {
358508,
},
["[DNT] Summon Taxi"] = {
358509,
358639,
446629,
},
["Death's Vortex"] = {
358510,
},
["[DNT] Create Greater Phial"] = {
358512,
},
["Ability Callout Onslaught of the Damned 01"] = {
358514,
},
["Ability Callout Onslaught of the Damned 02"] = {
358515,
},
["Exploding Light"] = {
358529,
358531,
358533,
358535,
358536,
358537,
},
["Valorous Lances"] = {
358530,
358799,
},
["Passable Disguise"] = {
358541,
358626,
},
["Jaina Conversation Post-RTC"] = {
358542,
},
["Relic Drop Increase"] = {
358545,
361848,
361850,
},
["Kill Credit: Compass Examined"] = {
358547,
},
["Elevator"] = {
358551,
},
["[DNT] Summon Pari"] = {
358554,
},
["Mid Obet"] = {
358555,
},
["[DNT] Dock Introductions"] = {
358557,
},
["Dragon Companion Breath"] = {
358561,
},
["Harsh Tutelage"] = {
358562,
358564,
358565,
358566,
358567,
358568,
358569,
358570,
358571,
358572,
359181,
359182,
359183,
359184,
359185,
},
["Security Scan"] = {
358563,
358599,
},
["Doomblast"] = {
358573,
},
["Deceptive Doppleganger"] = {
358576,
358578,
},
["Deceptive Doppelganger"] = {
358577,
358581,
},
["Wracking Suffering"] = {
358579,
},
["Mawsworn Advance"] = {
358580,
358582,
},
["Unraveler's Tempest"] = {
358583,
358584,
358585,
},
["Essence Bomb"] = {
358587,
1236792,
1236803,
},
["Merciless"] = {
358588,
358589,
358592,
358596,
358602,
358805,
},
["[DNT] Dominated"] = {
358591,
},
["Flashing Blade"] = {
358593,
358594,
358595,
420002,
420003,
420004,
},
["[DNT] Kleia Title Change"] = {
358597,
},
["Pain Nova"] = {
358598,
},
["Anima Discharge"] = {
358603,
358604,
358606,
},
["Reset Ritual on Quest Abandon [DNT]"] = {
358605,
},
["Echoing Screams"] = {
358612,
358614,
},
["Dessicated Slam"] = {
358628,
},
["Dungeon Journal Tokens"] = {
358629,
},
["Eroding Burden"] = {
358636,
},
["Peal of Thunder"] = {
358637,
358638,
},
["Levitating Brew"] = {
358643,
},
["Burning Rounds"] = {
358645,
},
["Out of Stock"] = {
358647,
358650,
},
["[DNT] Nadjia Clone Ping"] = {
358651,
},
["Tormentor Defeated"] = {
358652,
},
["[TEMP] Flight"] = {
358658,
},
["[DNT] Placeholder"] = {
358659,
358660,
358661,
358662,
},
["Tormentor Defeated Complete Quest"] = {
358664,
},
["[DNT] Update Interactions (Self) (Aura Applied/Removed)"] = {
358675,
},
["[DNT] Generic Spell"] = {
358676,
358677,
358678,
359460,
359461,
359485,
359735,
359736,
367539,
367540,
367541,
367542,
367543,
367544,
367545,
367546,
367547,
367548,
1288183,
1288898,
},
["[DNT] Necklace Swap"] = {
358680,
},
["Jaithys, the Prison Blade"] = {
358682,
},
["Penance of the Fallen King"] = {
358683,
},
["Soul's Flame"] = {
358689,
359315,
},
["Soul's Darkness"] = {
358690,
358692,
},
["Soul's Rage"] = {
358691,
358693,
},
["Shadow Feed"] = {
358695,
358697,
358698,
359253,
359262,
359264,
359266,
},
["Deadly Fate"] = {
358699,
},
["Runescribe"] = {
358700,
358701,
358702,
},
["Self-Replication"] = {
358714,
},
["Swift Bite"] = {
358725,
358730,
},
["Flash Fang"] = {
358726,
},
["Forge's Flames"] = {
358728,
359033,
},
["[DNT] De-level Keystone"] = {
358754,
360058,
418452,
},
["Channel: Earth Orb (From Ground) [DNT]"] = {
358757,
},
["Shattered Destiny"] = {
358758,
388116,
},
["Raging Whirlwind"] = {
358762,
358763,
},
["Frothing Hunger"] = {
358764,
358765,
},
["Stun Baton"] = {
358766,
},
["Form Shade"] = {
358767,
},
["[DNT] VO Area Trigger"] = {
358768,
},
["Black Scream"] = {
358769,
},
["Excruciating Pain"] = {
358770,
},
["Bindings of Misery"] = {
358773,
358774,
358775,
358776,
358777,
},
["[DNT] Target Check"] = {
358778,
358779,
358781,
358880,
358881,
451806,
},
["Binding of Misery"] = {
358780,
358782,
},
["[DNT] Set Keystone Map: The Necrotic Wake"] = {
358790,
},
["Check for Players - 60 Yards"] = {
358792,
358824,
},
["Xira the Underhanded"] = {
358796,
358797,
358798,
},
["[DNT] Set Keystone Map: Plaguefall"] = {
358808,
},
["[DNT] Set Keystone Map: Mists of Tirna Scithe"] = {
358809,
},
["[DNT] Set Keystone Map: Halls of Atonement"] = {
358810,
},
["[DNT] Set Keystone Map: Spires of Ascension"] = {
358811,
},
["[DNT] Set Keystone Map: Theater of Pain"] = {
358812,
},
["[DNT] Set Keystone Map: De Other Side"] = {
358813,
},
["[DNT] Set Keystone Map: Sanguine Depths"] = {
358814,
},
["[DNT] Create Rack Area Trigger"] = {
358818,
},
["Cosmetic - Hearts Zzz"] = {
358826,
},
["[DNT] Eye Death"] = {
358838,
},
["[DNT] Ping Heart"] = {
358846,
},
["[DNT] Anvil Visual Stuff"] = {
358849,
359363,
},
["Follower: Ben Howell"] = {
358850,
},
["The Eye's Overlook"] = {
358866,
},
["Pickle"] = {
358882,
},
["Oswald"] = {
358883,
},
["Sassafras"] = {
358884,
},
["Goblin"] = {
358885,
},
["Waffle"] = {
358887,
},
["Pancake"] = {
358888,
},
["Imperfect Panacea"] = {
358889,
358890,
358891,
},
["Potion of Invisibility"] = {
358900,
463362,
},
["Vial of Nurgash's Blood"] = {
358901,
},
["[DNT] Generic Door Collision Safety"] = {
358902,
},
["A History of Maldraxxus"] = {
358903,
},
["Denathrius' Private Diary"] = {
358904,
},
["Bolt of Silk"] = {
358905,
},
["Bolt of Kyrian Brightweave"] = {
358906,
},
["Plate of Ripe Purians"] = {
358907,
},
["Kleia's Special Cake"] = {
358908,
},
["Demon Skull"] = {
358909,
},
["Bones of Mortanis"] = {
358910,
},
["Chunk of Jade"] = {
358911,
},
["Eye of Valinor"] = {
358912,
},
["Vulpera Flute"] = {
358913,
},
["Harp of Marasmius"] = {
358914,
},
["Aromatic Spices"] = {
358915,
},
["Myza's Special Spice"] = {
358916,
},
["Balanced Sword"] = {
358917,
},
["Perfect Replica of Remornia"] = {
358918,
},
["Stabilizing Death Gate"] = {
358921,
},
["[DNT] Hammer"] = {
358923,
359060,
359061,
1314195,
},
["[DNT] Encounter Success Sound/Music"] = {
358924,
},
["[DNT] Encounter Fail Sound/Music"] = {
358925,
},
["Nightborne Guard's Vigilance"] = {
358927,
},
["JZB Test - AT - Level 01"] = {
358932,
},
["[DNT] Scene 11 - Conversation"] = {
358942,
},
["JZB Test - AT - Re-direct"] = {
358946,
},
["Return to Dust"] = {
358948,
},
["JZB Test - AT - Level 02"] = {
358949,
},
["JZB Test - AT - Level 03"] = {
358950,
},
["Chaos Bane Visual Low"] = {
358952,
},
["Chaos Bane Visual High"] = {
358953,
},
["Revitalization"] = {
358954,
368910,
397363,
},
["JZB Test - AT - Self Damage"] = {
358955,
},
["JZB Test - AT - Self Damage Trigger"] = {
358956,
},
["Hide [DNT]"] = {
358957,
363702,
395374,
},
["Wraithwisp Sinew"] = {
358958,
},
["Ethereal Fletching"] = {
358959,
},
["Eternal Torture"] = {
358963,
},
["Wave of Terror"] = {
358971,
358972,
358973,
358994,
358995,
},
["Dark Wind"] = {
358980,
},
["Twisted Scream"] = {
358983,
},
["[DNT] OOC Visual"] = {
358984,
},
["[DPT] Vanish Check"] = {
358987,
},
["JZB Test - AT - Level 04"] = {
359000,
},
["JZB Test - AT - Level 05"] = {
359001,
},
["JZB Test - AT - Player Damage"] = {
359008,
},
["Val'sharah Hippogryph"] = {
359013,
},
["[DNT] Hexagon Movement 10 - Summon"] = {
359017,
},
["[DNT] Raid Warning"] = {
359021,
359022,
359023,
359024,
},
["Dragon Companion Leap Up"] = {
359029,
},
["Firim's Motivator"] = {
359037,
359047,
359055,
359088,
359089,
363057,
363064,
363069,
},
["Ground Burst"] = {
359041,
460449,
1242556,
1242587,
1242588,
},
["JZB Test - Area Trigger Ricochet Object"] = {
359043,
},
["Motivated Automa"] = {
359044,
363085,
},
["Kill Credit - POI (+ Conversation) [DNT]"] = {
359048,
},
["Q01 Conversation"] = {
359049,
375714,
},
["JZB Test - Area Trigger Ricochet - Visual Hit"] = {
359050,
},
["Test Aura - Purple Flame"] = {
359052,
},
["Test Aura - Purple Flame (No Icon)"] = {
359054,
},
["Filled"] = {
359057,
359071,
359725,
},
["Cancel Missiles"] = {
359059,
},
["Legion Timewalking Marker"] = {
359069,
363386,
1214713,
},
["Eternity Surge"] = {
359073,
359077,
359090,
382411,
387839,
431191,
431192,
431238,
431251,
},
["Controlled Automa Shell"] = {
359074,
359075,
359737,
359738,
359739,
359740,
},
["Smoke Bomb [DNT]"] = {
359080,
},
["Sign of the Legion"] = {
359082,
},
["[DND] RRR Set My Name - Car A"] = {
359083,
},
["[DND] RRR Set My Name - Car B"] = {
359084,
},
["[DND] RRR Set My Name - Car C"] = {
359085,
},
["[DND] RRR Set My Name - Car D"] = {
359086,
},
["[DND] RRR Set My Name - Car E"] = {
359087,
},
["[PH] Worm Boss Phase"] = {
359094,
},
["Fallen Charge"] = {
359096,
},
["[DNT] Credit: Nu-arak"] = {
359097,
},
["[DNT] Activate GCD"] = {
359115,
391221,
},
["Broker Carry Crate Aura"] = {
359120,
},
["[DNT] Kill Credit to Player Only"] = {
359121,
359814,
360359,
440036,
443567,
443797,
443798,
},
["Al'firim"] = {
359125,
},
["Saezurah"] = {
359126,
},
["[DNT] Ping: Automa Console"] = {
359127,
},
["[DNT] Ping: Pari Defended"] = {
359130,
},
["[DNT] Credit: Main Console"] = {
359131,
},
["Kill Credit: Q5 Visit [DNT]"] = {
359133,
},
["Open Window: Black Dragon - Assault Tent [DNT]"] = {
359136,
},
["Contribute: Writ of Construction (1) [DNT]"] = {
359137,
},
["Cosmic Crypts 1"] = {
359139,
},
["Cosmic Crypts"] = {
359140,
359141,
359268,
},
["Need: Resource 1 [DNT]"] = {
359142,
},
["Cosmic Crypts 2"] = {
359143,
},
["Ping Add"] = {
359145,
},
["[DNT] Credit: Pari Defended"] = {
359146,
},
["Bestiary Phase"] = {
359148,
},
["Unauthorized"] = {
359149,
},
["[PH] Test: Summon"] = {
359153,
359157,
359161,
359162,
359200,
},
["Soul Leak"] = {
359154,
},
["Choice: Black Dragon - Assault Forge [DNT]"] = {
359155,
},
["Choice: Black Dragon - Assault Barricade [DNT]"] = {
359160,
},
["Boostland Scenario Step"] = {
359163,
},
["Objective: Ritual [DNT]"] = {
359165,
},
["Siegebreaker's Shield"] = {
359166,
},
["Wild Wave"] = {
359179,
},
["Summon: Baron Flaka [DNT]"] = {
359186,
},
["Contribute: Tempered Djaradin Steel (5) [DNT]"] = {
359207,
},
["Progenium Cloud"] = {
359212,
},
["Assault on Dragonbane Keep"] = {
359214,
},
["Torment Lanes"] = {
359215,
},
["Lava Siege"] = {
359216,
359217,
},
["Obsidian Grenades"] = {
359218,
},
["Siegesmith Thrasix"] = {
359219,
},
["Obsidian Explosive"] = {
359220,
359221,
},
["Bolstering Visual [DNT]"] = {
359223,
359224,
},
["Open Window: Explorer- Climbing Gear (Dirt) [DNT]"] = {
359225,
},
["Looted Chest [DNT]"] = {
359227,
367344,
},
["Heartlight Vombata"] = {
359229,
},
["Curious Crystalsniffer"] = {
359230,
365064,
},
["Darkened Vombata"] = {
359231,
365065,
},
["Adorned Vombata"] = {
359232,
365068,
},
["Lance"] = {
359233,
359257,
361324,
365281,
368951,
374859,
},
["Magmaking Darjonic"] = {
359234,
},
["Reclamation Form"] = {
359235,
360859,
362610,
368835,
419938,
},
["Relocation Form"] = {
359236,
361557,
368950,
},
["Open Window: Blue Dragon - Teleport [DNT]"] = {
359239,
},
["Construction Prism"] = {
359240,
},
["Vessel Beam"] = {
359245,
359254,
},
["Lookout Teleport Network"] = {
359246,
},
["Cancel Revealed"] = {
359255,
359256,
},
["[DNT] Proto Avian Periodic Bird Call - Sound Only"] = {
359259,
},
["Focused Disintegration"] = {
359265,
359269,
359270,
1282110,
},
["Cosmic Crypts 4"] = {
359267,
},
["[DNT] Generic - Wind Channel Omni"] = {
359272,
},
["[DNT] Generic - Wind Missile with Precast"] = {
359273,
},
["[DNT] Generic - Wind Missile with Precast, Drunken"] = {
359274,
},
["Anointed Protostag"] = {
359276,
},
["Sundered Zerethsteed"] = {
359277,
365042,
},
["Deathrunner"] = {
359278,
365045,
},
["Genesis Mote"] = {
359281,
},
["[DNT] Kill Credit: Scryer"] = {
359283,
},
["Navarro's Backpack"] = {
359307,
},
["Manifest Protoform Lattice"] = {
359314,
},
["Wen Lo, the River's Edge"] = {
359317,
},
["Soaring Spelltome"] = {
359318,
},
["Central Circle Area Trigger Test"] = {
359331,
},
["Pillar Hole Area Trigger Test"] = {
359332,
},
["Empty Kettle of Stone Soup"] = {
359333,
359340,
364567,
364608,
},
["Reformation Bolt"] = {
359334,
},
["Construction Window: Stone Soup Cauldron"] = {
359335,
},
["Prepare Kettle of Stone Soup"] = {
359336,
},
["Deconstruction Star"] = {
359337,
},
["Deconstruction"] = {
359338,
360246,
},
["Contribute Ingredients - Stone Soup (DNT)"] = {
359342,
359924,
359925,
359927,
},
["Reconstitution Array"] = {
359343,
},
["[DND] Dance Crew A - Represent!"] = {
359344,
},
["[DND] Dance Crowd Cheer"] = {
359345,
},
["[DNT] Kodah Conversation"] = {
359351,
},
["[DND] Dance Crew B - Represent!"] = {
359352,
},
["[DND] Dance Crew C - Represent!"] = {
359353,
},
["[DNT] Sound Test - LotP Spell Attachment"] = {
359358,
},
["Ceiling Blast"] = {
359360,
},
["Bronzewing Vespoid"] = {
359364,
365047,
},
["Credit - Animaflow Used  [DNT]"] = {
359365,
},
["Buzz"] = {
359366,
365048,
},
["Forged Spiteflyer"] = {
359367,
365049,
},
["[DNT] Send Big Jellyfish Rise Event"] = {
359370,
},
["[DNT] Progenitor Hologram"] = {
359371,
360293,
},
["Mawdapted Raptora"] = {
359372,
365051,
},
["Raptora Swooper"] = {
359373,
365052,
},
["Negation Ward"] = {
359374,
359375,
359414,
},
["Bronze Helicid"] = {
359376,
365073,
},
["Unsuccessful Prototype Fleetpod"] = {
359377,
365074,
},
["Scarlet Helicid"] = {
359378,
365076,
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
["[DNT] CastReagentSpell"] = {
359382,
},
["Mawsworn Barrier"] = {
359386,
},
["[DND] Kill Credit: Easy Pass"] = {
359388,
},
["[DND] Kill Credit: Easy Victory"] = {
359389,
},
["[DND] Kill Credit: Medium Pass"] = {
359390,
},
["[DND] Kill Credit: Medium Victory"] = {
359391,
},
["[DND] Kill Credit: Hard Pass"] = {
359392,
},
["[DND] Kill Credit: Hard Victory"] = {
359393,
},
["[DND] Kill Credit: Fail"] = {
359394,
},
["Genesis Crawler"] = {
359401,
365055,
},
["Tarachnid Creeper"] = {
359402,
365056,
},
["Ineffable Skitterer"] = {
359403,
365057,
},
["Wastewarped Deathwalker"] = {
359407,
},
["Divine Kiss of Ohn'ahra"] = {
359408,
395644,
},
["Iskaara Trader's Ottuk"] = {
359409,
},
["Negation Zone"] = {
359410,
},
["[DNT] Summon Ambusher"] = {
359411,
396863,
397619,
405873,
1255841,
1256128,
1256220,
1267174,
},
["Goldplate Bufonid"] = {
359413,
365058,
},
["Pelagos"] = {
359416,
359417,
365838,
365839,
},
["Aura to check for grouped interact(DNT)"] = {
359418,
},
["[DND] Automa Core"] = {
359419,
},
["Containment Trap"] = {
359426,
359446,
359447,
359451,
359452,
359717,
360395,
360396,
360615,
365811,
368774,
1218997,
1218998,
1219003,
1219029,
1219031,
},
["Automa Core"] = {
359427,
359982,
359983,
},
["[DNT] Test Sound Progenitor Bolt"] = {
359428,
},
["[DNT] Ping Clones 2"] = {
359443,
},
["TEST [DNT]"] = {
359444,
},
["credit [DNT]"] = {
359448,
359449,
},
["Vezzeran Teleport [DNT]"] = {
359450,
},
["Research Data Collected"] = {
359456,
},
["[DNT] Sorceress MC Immunity"] = {
359457,
},
["Phase Reach"] = {
359459,
},
["Collecting Data"] = {
359462,
},
["Dancing Machine"] = {
359464,
359466,
359468,
359469,
},
["Emergent Dispersion"] = {
359474,
},
["Play IGC: Anduin"] = {
359476,
359477,
367159,
},
["Domination Core"] = {
359480,
359481,
359483,
359484,
361110,
},
["[DNT] Generic Primus Image Shader"] = {
359482,
},
["Fugueal Protolock"] = {
359488,
366046,
366108,
},
["Mass Mill First Flower"] = {
359490,
},
["Mass Prospect Progenium"] = {
359492,
},
["Stygian Binding"] = {
359493,
},
["[DNT] Test Sound Progenitor Nova"] = {
359497,
},
["[DNT] Test Sound Progenitor Big Cone"] = {
359498,
},
["[DNT] Test Sound Progenitor Big Bolt"] = {
359499,
},
["[DNT] Wave Event Cover"] = {
359501,
},
["[DNT] Ping Actors"] = {
359504,
359628,
412749,
},
["[DNT] Broker Flare Area Trigger"] = {
359506,
},
["Decloakifier"] = {
359507,
},
["[DNT] Ping Taelia"] = {
359508,
},
["Anima Cell Spawn Cover [DNT]"] = {
359509,
},
["Helm of Domination"] = {
359513,
359591,
359691,
363749,
},
["[DNT] Fight Me"] = {
359516,
},
["[DNT] Ping Darion"] = {
359519,
361406,
361408,
},
["Static Interference"] = {
359525,
},
["[DNT] Accept Quest Conversation"] = {
359529,
},
["WoW's 18th Anniversary"] = {
359530,
},
["Aggravated"] = {
359532,
359533,
},
["Creation Catalyst"] = {
359534,
368843,
368966,
368967,
368968,
},
["Creation Catalyst 1"] = {
359535,
},
["Creation Catalyst 2"] = {
359536,
},
["Deterrent Slam"] = {
359538,
},
["[DNT-TEST] Leg Day"] = {
359540,
},
["[DNT-TEST] Temporary Death Screen Effect"] = {
359541,
},
["[DNT-TEST] Time To Save Friends!"] = {
359542,
},
["Memorizing"] = {
359543,
367488,
},
["Infused Bulwark"] = {
359544,
359547,
359567,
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
["Firim's Core-tap"] = {
359562,
},
["[DNT] First Fragment"] = {
359563,
359564,
359583,
},
["[DNT] Second Fragment"] = {
359568,
359569,
359586,
},
["[DNT] Third Fragment"] = {
359570,
359572,
359588,
},
["Scouting Map - Torghast  Choice Complete"] = {
359574,
},
["[DNT] Cancel All Fragments"] = {
359576,
},
["[DNT] Cancel First Fragment"] = {
359577,
},
["[DNT] Cancel Second Fragment"] = {
359578,
},
["[DNT] Cancel Third Fragment"] = {
359579,
},
["Maw Jump to Torghast"] = {
359581,
359582,
},
["JDP - Test - Enchants"] = {
359584,
},
["Inputting"] = {
359585,
},
["Bloody Peck"] = {
359587,
366075,
},
["[DNT] Ping Librarian"] = {
359589,
359598,
},
["Deresolution"] = {
359590,
359608,
359610,
359686,
359687,
359694,
360375,
364345,
364391,
366365,
368741,
},
["[DNT] Ping Clones in Site Vo"] = {
359594,
},
["[DNT] Add Helm Aura"] = {
359595,
},
["[DNT] Award Kill Credit"] = {
359597,
371645,
405856,
407132,
407140,
407673,
414622,
419847,
421803,
422395,
423524,
465495,
468507,
1213281,
1213775,
1213800,
1225829,
},
["Teleport to Oribos"] = {
359602,
},
["[DNT] Cancel Helm Override"] = {
359603,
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
["Kill Credit: Destroy Rubble 1 [DNT]"] = {
359611,
},
["Kill Credit: Destroy Rubble 2 [DNT]"] = {
359613,
},
["Ping Worker Automa [DNT]"] = {
359614,
},
["Kill Credit: Destroy Rubble 3 [DNT]"] = {
359615,
},
["[DNT] Progenitor Barrier"] = {
359616,
},
["[DNT] Ping Bolvar"] = {
359619,
359646,
},
["Liberated Slyvern"] = {
359622,
},
["Readying"] = {
359626,
361416,
361468,
361647,
},
["Withering Bash"] = {
359629,
361415,
361435,
},
["Lore Console"] = {
359636,
},
["[DNT] Summon Bolvar's Memories"] = {
359645,
364702,
364704,
364705,
364706,
364710,
364711,
},
["[DNT] Rana Frightened"] = {
359652,
},
["Dispersion Barrage"] = {
359653,
359684,
},
["[DNT] Reforge the Helm"] = {
359654,
},
["Aegis of the Storm-Eater"] = {
359655,
369431,
},
["Ve'nish Flee at Max Level (DNT)"] = {
359656,
},
["Crafter's Mark IV"] = {
359661,
359662,
359663,
359664,
359665,
359666,
},
["[DND] Guardian Pings Automa 01"] = {
359667,
},
["Frenzied Bite"] = {
359668,
},
["Crafter's Mark of the First Ones"] = {
359669,
359670,
359671,
359672,
359673,
359674,
},
["[DND] Guardian Pings Automa 02"] = {
359675,
373898,
},
["[DNT] Pick Up Package"] = {
359676,
369124,
},
["[DND] Summoner Gossip"] = {
359677,
361494,
363310,
},
["Equip Spell"] = {
359678,
359719,
360131,
},
["Shield Reinforcement Kit"] = {
359679,
},
["[DND] Awaken Visual"] = {
359680,
},
["Kill Credit: Q5 Door [DNT]"] = {
359695,
},
["Obliteration Wave"] = {
359698,
359704,
},
["Enigment Infused"] = {
359699,
},
["Vestige of the Eternal"] = {
359700,
359701,
359702,
359703,
},
["Progenityper"] = {
359705,
},
["{DNT} Cancel Shield Repair Aura"] = {
359707,
},
["[DNT] First Complex"] = {
359709,
},
["Summon: Mawsworn Giant"] = {
359711,
359712,
},
["Door Shield [DNT]"] = {
359718,
},
["Lightshatter Beam"] = {
359720,
360977,
360990,
361298,
361309,
361312,
364231,
364317,
367144,
373760,
},
["[DNT] Cancel Helm of Domination"] = {
359721,
},
["[DNT] Cancel Summoned Giant"] = {
359722,
},
["[DNT] Ping Summoned Giant"] = {
359723,
},
["Ride Kbato"] = {
359726,
359730,
},
["Contract: The Enlightened"] = {
359731,
},
["Snaring Stomp"] = {
359733,
},
["Cratering Blast"] = {
359734,
360010,
},
["Breaking Smash"] = {
359743,
},
["Reverberating Assault"] = {
359749,
359750,
360064,
},
["Divergent Energy"] = {
359752,
359940,
},
["Quest Launch - Ch 6 Breadcrumb Quest Name TBD [DNT] - DEPRECATED"] = {
359753,
},
["Periodic Push - Breadcrumb Name TBD (DNT)"] = {
359754,
},
["[DNT] Damage Reduction"] = {
359757,
359759,
},
["[DNT] Kill Credit to Player"] = {
359758,
466468,
},
["Summon Archetype of Discovery"] = {
359760,
},
["Placing Stoneborn"] = {
359762,
},
["Kbato Kai"] = {
359763,
},
["Kbato Punch"] = {
359764,
359765,
},
["Pocopoc's Scarabid"] = {
359766,
},
["[DNT] The Prince's Carriage - Clean Up"] = {
359767,
},
["Push Quest 2 [DNT]"] = {
359769,
},
["Ravening Burrow"] = {
359770,
359777,
364893,
366399,
},
["Beastwarrens Hunt"] = {
359772,
},
["[DNT] Ping Wave Controller"] = {
359773,
365507,
},
["[DNT] Ongoing Wave"] = {
359774,
365508,
366169,
407180,
},
["[DNT] Wave 2 Complete"] = {
359775,
365512,
473500,
},
["[DNT] Wave 4 Complete"] = {
359776,
365514,
473516,
},
["Ephemera Dust"] = {
359778,
360104,
360106,
},
["[DNT] The Nathrezim - Mal'Ganis Fight Trigger"] = {
359780,
},
["[DNT] Warning Aura B"] = {
359782,
},
["[DNT] Ping Wave Controller- Wave Complete"] = {
359783,
},
["[DNT] Mal'Ganis Defeat - Force Cast"] = {
359784,
},
["Contract: Enlightened Brokers"] = {
359786,
},
["[DNT] Warning Aura A"] = {
359787,
},
["Hydrolics Medium to Low"] = {
359788,
},
["Hydrolics Low to Medium"] = {
359789,
},
["Hydrolics Medium to High"] = {
359790,
},
["Infused Core"] = {
359792,
359800,
359803,
360027,
},
["Fluttering Seedlings"] = {
359793,
361361,
},
["Hydrolics High to Medium"] = {
359795,
},
["Hydrolics Low to High"] = {
359796,
},
["Quest Launch - Ch 7 Breadcrumb Quest  \"Our Only Hope\" (MDE)"] = {
359798,
},
["Periodic Push - Breadcrumb Name \"Our Only Hope\""] = {
359799,
},
["Hydrolics High to Low"] = {
359802,
},
["Murkastrasza"] = {
359805,
},
["[DNT] Second Complex"] = {
359806,
},
["[DNT] Third Complex"] = {
359807,
},
["[DNT] Dust Aura Trigger"] = {
359808,
},
["Chains of Oppression"] = {
359809,
359811,
362631,
434691,
434710,
434712,
440310,
},
["[DND] Ride Vehicle"] = {
359810,
363302,
},
["Summon Tunneling Vombata"] = {
359813,
},
["Menacing Aura"] = {
359815,
364874,
},
["Dream Flight"] = {
359816,
362361,
362362,
363502,
},
["Venthyr Sigil"] = {
359818,
},
["Progenitor Growth"] = {
359822,
362574,
364363,
},
["Unravel Self"] = {
359825,
359827,
359840,
359864,
359865,
359885,
359887,
360401,
360402,
360546,
},
["Controlling the Progenitor Bot"] = {
359826,
},
["Night Fae Sigil"] = {
359828,
361800,
361802,
},
["Progenitor Bot Area Trigger - Damage"] = {
359830,
},
["Pocopoc's Tarachnid"] = {
359831,
},
["9.2 Carry Orb"] = {
359832,
},
["Exit Progenitor Bot (Teleport)"] = {
359833,
},
["Exit Progenitor Bot (No Teleport)"] = {
359834,
},
["Builder Charge [DNT]"] = {
359835,
},
["Pocopoc's Helicid"] = {
359836,
},
["Credit - Fractal Formation A Examined  [DNT]"] = {
359837,
},
["Necrolord Sigil"] = {
359838,
},
["Kyrian Sigil"] = {
359839,
},
["9.2 Use Orb"] = {
359841,
},
["Tangled Dreamweaver"] = {
359843,
},
["[DND] Summon Guardian"] = {
359848,
},
["Columns all Up"] = {
359849,
},
["Cosmetic - State Dead (Animation Kit) JIRO"] = {
359850,
},
["Improvised Weapon"] = {
359851,
359852,
},
["Columns all Middle"] = {
359853,
},
["Columns all Down"] = {
359854,
},
["Drakks"] = {
359855,
},
["\"Weapon\" Toss"] = {
359859,
359860,
},
["Summon Archetype of Motion"] = {
359863,
},
["Pocopoc's Vombata"] = {
359866,
},
["Cosmic Healing Potion"] = {
359867,
359870,
},
["Sweeping Flourish"] = {
359871,
359873,
364144,
},
["Pocopoc's Geomental"] = {
359878,
},
["Toss Bot"] = {
359880,
359886,
},
["9.2 Carry Bot"] = {
359884,
},
["Vantus Rune: Sepulcher of the First Ones"] = {
359889,
359890,
},
["Vantus Rune: Progenitor Defense System"] = {
359892,
359893,
},
["Summon Archetype of Animation"] = {
359898,
},
["Column Collision"] = {
359899,
359900,
369387,
369388,
},
["Dust Blast"] = {
359902,
359904,
359905,
},
["Wormhole Jaws"] = {
359908,
359913,
},
["Anima Cell A Summon [DNT]"] = {
359912,
},
["Anima Cell B Summon [DNT]"] = {
359914,
},
["Anima Cell C Summon [DNT]"] = {
359915,
},
["Anima Cell D Summon [DNT]"] = {
359916,
},
["Kill Credit: Q6 Console 1 [DNT]"] = {
359918,
},
["Kill Credit: Q6 Console 2 [DNT]"] = {
359919,
},
["Kill Credit: Q6 Console 3 [DNT]"] = {
359920,
},
["Kill Credit: Q6 Console 4 [DNT]"] = {
359921,
},
["Kill Credit: Q6 Console 5 [DNT]"] = {
359922,
},
["Ping Emeni"] = {
359926,
},
["In Area"] = {
359928,
},
["Dispense Lore Codex"] = {
359931,
},
["Boost"] = {
359933,
384262,
436028,
455670,
464125,
464127,
464128,
464129,
464130,
464131,
464132,
464133,
464134,
464135,
471755,
1215073,
1215074,
1215078,
},
["[PH] Color Picker"] = {
359935,
},
["Chicken Soul"] = {
359938,
359939,
},
["Refractive Cloak"] = {
359942,
},
["Reveal Truth"] = {
359944,
},
["Twin Beam Ignite"] = {
359946,
},
["Twin Beams"] = {
359947,
361890,
},
["Automa Anger"] = {
359948,
},
["Summon: Annelid"] = {
359952,
},
["Nom"] = {
359953,
},
["[DNT] Damage Self"] = {
359954,
},
["``[DNT] Damage"] = {
359955,
},
["[DNT] Ping Wave Controller - Quest Accept"] = {
359957,
},
["Leeching Claws"] = {
359960,
359964,
362714,
366549,
366550,
366553,
},
["Opened Veins"] = {
359963,
366551,
},
["Otter Soul"] = {
359968,
},
["Cat Soul"] = {
359974,
},
["Riftmaw"] = {
359975,
359976,
},
["Squishing Together"] = {
359977,
},
["Dismiss Core Bot (DNT)"] = {
359984,
},
["Ephemeral Impact"] = {
359985,
359986,
360023,
360024,
360029,
360094,
360129,
360130,
},
["Protoform Cascade"] = {
359987,
363018,
364652,
368853,
},
["Nommed"] = {
359991,
},
["Summon: Dust Bunny"] = {
359993,
359994,
},
["[DND] Ride Customizer Vehicle"] = {
359995,
},
["[DND] Ping Customizer Vehicle for Indirect Ride"] = {
359997,
},
["[PH] Override Spells"] = {
360002,
},
["Containment Bearing"] = {
360005,
360011,
360368,
360383,
360387,
},
["Cloud of Carrion"] = {
360006,
360008,
360012,
360015,
360017,
360181,
360182,
360189,
360386,
366573,
366574,
366575,
366578,
368033,
368063,
},
["Magically Regulated Automa Core"] = {
360007,
360072,
360073,
360074,
},
["Familiar Skies"] = {
360009,
366646,
},
["Cosmic Protoweave"] = {
360013,
360045,
361020,
361394,
},
["Infusion: Corpse Purification"] = {
360014,
360046,
360065,
360942,
360943,
},
["Aealic Harmonizing Stone"] = {
360016,
},
["[DND] Leave Vehicle Customizer"] = {
360018,
},
["[DND] Ping Pocopoc to Leave Customizer Vehicle"] = {
360019,
},
["Chosen Identity"] = {
360022,
384590,
403617,
1253989,
1253991,
1253992,
},
["Ephemeral Zone"] = {
360025,
},
["Ping Saezurah"] = {
360026,
},
["Locating the Traitors' Cache"] = {
360030,
},
["Dust Bunny"] = {
360031,
},
["Cancel Summon: Dust Bunny"] = {
360032,
360034,
},
["[DND] Aggressive Coroutines Activated"] = {
360033,
},
["[DNT] Ping Summoned Bunny"] = {
360035,
},
["Ping Peligos"] = {
360036,
},
["Fiery Death [DNT]"] = {
360038,
},
["Summon Protector"] = {
360039,
360040,
366546,
},
["Summon Harrier"] = {
360041,
360042,
},
["Summon Mender"] = {
360043,
360044,
},
["Aggressive Coroutines Activated"] = {
360048,
},
["Explosive Growth"] = {
360049,
364344,
364347,
},
["Throw Explosive [DEPRECATED]"] = {
360051,
360052,
},
["Fettered Bolt"] = {
360059,
365353,
1243573,
},
["[DNT] Ping Kyrian"] = {
360060,
},
["[DNT] Cancel All the Things"] = {
360061,
361281,
},
["[DND] Core as Vehicle Mount - Passenger Visual"] = {
360062,
},
["Pococpoc Roll"] = {
360063,
},
["Mawtouched"] = {
360066,
360294,
361471,
364982,
},
["Biting Cold [DNT]"] = {
360068,
},
["Power Slam"] = {
360070,
},
["Carnage [DNT]"] = {
360071,
},
["Magically Regulated Detonation"] = {
360075,
},
["Summon Pocopoc"] = {
360078,
362639,
},
["[DNT] Tank Combo"] = {
360079,
406221,
},
["[DNT] Dust Bunny Summoned Text"] = {
360085,
},
["Calibrations of Oblivion"] = {
360087,
360091,
360099,
360116,
360309,
360310,
},
["Pure-Air Sail Extensions"] = {
360088,
360367,
360975,
},
["Disabling Howl"] = {
360096,
},
["Warp Sickness"] = {
360098,
},
["Vessel"] = {
360100,
},
["Mysterious Core"] = {
360103,
},
["Automa Core Dismiss"] = {
360105,
},
["Ephemeral Fissure"] = {
360113,
360114,
361002,
367838,
},
["Machine of Oblivion Intermission A"] = {
360117,
},
["[DNT] Grant Keystone (Timeworn)"] = {
360118,
1255960,
},
["[DND] [Gossip] Catch a Ride"] = {
360119,
},
["Pick Mender"] = {
360120,
},
["Pick Harrier"] = {
360121,
},
["Pick Protector"] = {
360122,
},
["Tormented Banner of the Opportune"] = {
360123,
360124,
},
["Erratic Genesis Matrix"] = {
360126,
360370,
361287,
},
["School Absorb Test"] = {
360128,
},
["[DND] Mountable Automa Core"] = {
360132,
},
["Toccatian Protolock"] = {
360133,
},
["Machine of Oblivion Intermission B"] = {
360136,
},
["Machine of Oblivion Intermission C"] = {
360137,
},
["Weight of Creation"] = {
360138,
},
["Machine of Oblivion Intermission D"] = {
360139,
},
["Machine of Oblivion Intermission E"] = {
360140,
},
["Machine of Oblivion Intermission F"] = {
360141,
},
["Forced Sacrifice"] = {
360143,
360147,
},
["Burden of Creation"] = {
360144,
},
["Fearful Trepidation"] = {
360145,
360146,
366633,
366634,
},
["Bursting Dread"] = {
360148,
360212,
366474,
366475,
366635,
},
["Depraved Gating Aura"] = {
360152,
},
["Chest Unlocked"] = {
360153,
364401,
365290,
370679,
},
["Windtrapped"] = {
360156,
},
["Unstable Mote"] = {
360159,
362601,
362622,
362623,
362932,
364485,
366027,
366708,
366714,
},
["Density Reversal"] = {
360160,
360169,
360170,
360424,
},
["Split Resolution"] = {
360162,
360256,
360257,
},
["Sparkle Wings"] = {
360184,
},
["Cosmic Overload"] = {
360185,
1239578,
1239579,
1239582,
},
["Insatiable"] = {
360193,
446788,
446794,
446837,
1252863,
1252865,
},
["Deathmark"] = {
360194,
470679,
1248010,
},
["Glissandian Protolock"] = {
360196,
360197,
365273,
},
["Spike of Creation"] = {
360201,
360202,
360203,
360224,
},
["Unravel Form"] = {
360210,
360211,
360217,
360219,
360220,
360221,
360222,
360225,
360226,
360230,
360805,
360938,
360939,
360940,
360941,
360993,
361026,
361518,
362890,
362900,
},
["Shaping"] = {
360227,
362005,
366628,
},
["Cosmic Bolt"] = {
360228,
366387,
366685,
470222,
1281764,
1286241,
},
["Winter Queen Leap"] = {
360231,
},
["Split Resolution Complete"] = {
360236,
},
["Collapsed Form"] = {
360240,
},
["Unsettling Dreams"] = {
360241,
360262,
},
["Primus Leap"] = {
360243,
360550,
370047,
},
["Archon Leap"] = {
360245,
360544,
370048,
},
["Automa Knockback"] = {
360247,
},
["[DND] Stats Increased"] = {
360248,
364142,
},
["[DND] Stats Increased 1"] = {
360251,
},
["[DND] Stats Increased 2"] = {
360252,
},
["[DND] Stats Increased 3"] = {
360253,
},
["Interior Locus Formulation Visual (DNT)"] = {
360254,
},
["Teleport to Platform 0 (DNT)"] = {
360255,
364014,
},
["Gloom Bolt"] = {
360259,
361251,
364240,
},
["[DNT] Automa Explosion"] = {
360263,
},
["Conflux Pylon"] = {
360264,
360266,
360278,
360297,
},
["Lethargic Curse"] = {
360265,
457149,
},
["[DNT] Defective"] = {
360267,
},
["Automa Overload"] = {
360268,
360280,
},
["Channeled Obliteration"] = {
360270,
360271,
360272,
360273,
},
["Rune of Damnation"] = {
360279,
360281,
360282,
360336,
},
["[DNT] AIcast Summon Ambusher"] = {
360285,
},
["Teleport to Vessel Chamber (DNT)"] = {
360290,
},
["Credit - Vessel Obtained [DNT]"] = {
360291,
},
["[DNT] Sequence Started"] = {
360296,
},
["Teleport to Firim's Cave [DNT]"] = {
360298,
},
["[DND] Gossip - Pet to Dismount"] = {
360299,
},
["Swarm of Decay"] = {
360300,
360302,
},
["Set Floor Layout P1"] = {
360301,
},
["Swarm of Darkness"] = {
360303,
360304,
},
["Reset Talent Tree"] = {
360305,
},
["Phase 3 Setup"] = {
360311,
},
["[DNT] Unending Hunger Trigger Check"] = {
360314,
360315,
},
["Devourer Essence Stone"] = {
360317,
360980,
360984,
368212,
},
["Sustaining Armor Polish"] = {
360318,
361118,
},
["Unto Darkness"] = {
360319,
363275,
363276,
},
["Suppression Sentry"] = {
360320,
},
["Sequence Start"] = {
360321,
360330,
360341,
360343,
360344,
360345,
360346,
360347,
},
["Cosmic Empowerment"] = {
360322,
361490,
1214734,
},
["[DNT] Visible Invisibility Aura"] = {
360331,
},
["Cosmic Eruption"] = {
360335,
365882,
},
["Mount Speed Mod: Legendary Flying/Underwater Mount"] = {
360339,
},
["Sticky Mucus"] = {
360340,
362897,
362899,
401205,
},
["Maintain Summon: Nadjia the Mistblade"] = {
360342,
},
["Reprocessor Flood"] = {
360349,
360352,
360510,
},
["Visual Effect"] = {
360350,
375645,
},
["Shell Barrier"] = {
360351,
361447,
},
["Ossein Ritual"] = {
360354,
},
["Energy Conversion"] = {
360355,
360357,
360361,
360362,
366687,
},
["Portal In"] = {
360358,
385074,
},
["Door Repulser"] = {
360363,
},
["Hole Light"] = {
360364,
},
["[DNT] Site Vo Lock Visual"] = {
360369,
},
["Domination Lash"] = {
360372,
},
["Unholy Attunement"] = {
360373,
360379,
364540,
364541,
367290,
367874,
369078,
},
["Rampaging Swarm"] = {
360374,
360376,
360377,
},
["Dominating Touch"] = {
360382,
360430,
},
["WIDGET WORKSHOP Dummy Aura - (ADC)"] = {
360385,
},
["Mount Speed Mod: Epic Flying/Underwater Mount"] = {
360388,
},
["Summon Archetype of Serenity"] = {
360389,
},
["Mount Speed Mod: Standard Flying/Underwater Mount"] = {
360390,
},
["[DNT] Summon Al'dalil"] = {
360392,
},
["[DNT] Summon Al'dalil and Rana"] = {
360393,
},
["[DNT] Summon Rana"] = {
360394,
},
["Collapsing Emptiness"] = {
360405,
360411,
366078,
},
["Falling Death"] = {
360406,
},
["Core Eject"] = {
360410,
360413,
},
["Pneumatic Impact"] = {
360414,
},
["Infiltration of Dread"] = {
360417,
360717,
366490,
},
["Shatter Mind"] = {
360420,
362202,
},
["[DNT] Skolex Beauty Stuff"] = {
360422,
},
["Unholy Ground"] = {
360425,
374271,
},
["Private Tour"] = {
360426,
360434,
360435,
},
["Summon Vombata"] = {
360427,
368018,
368073,
},
["Kill Credit: Q4 Wave Start [DNT]"] = {
360436,
},
["Q4 Wave Start Backup [DNT]"] = {
360437,
},
["Q4 Wave 1 Conversation [DNT]"] = {
360438,
},
["Q4 Wave 2 Conversation [DNT]"] = {
360439,
},
["Q4 Wave 3 Conversation [DNT]"] = {
360440,
},
["Q4 Wave 4 Conversation [DNT]"] = {
360441,
},
["Kill Credit: Q4 Wave Complete [DNT]"] = {
360442,
},
["10.0 Dragon Companion - Racing Minigame - Race Start Gate"] = {
360443,
},
["Mortis Mover"] = {
360454,
360463,
360477,
360488,
},
["Respecting Jani"] = {
360455,
},
["Saurid Soul"] = {
360456,
},
["Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360460,
},
["CANCEL - Anim Replacement - Walk ->Walk Backwards - Flip (MDE)"] = {
360461,
},
["Drop Unstable Core"] = {
360462,
},
["Magical Seeds"] = {
360464,
},
["Throw Unstable Core"] = {
360465,
360469,
367630,
},
["Azeroth Health Tracker"] = {
360467,
},
["[DNT] Combo Breaker"] = {
360474,
},
["[DNT] Permanent Feign Death (NO Stun, Untrackable, Immune) - Conditioned Anim Visual"] = {
360487,
},
["Infiltration"] = {
360496,
360498,
360516,
360601,
360602,
360678,
360680,
360759,
361528,
363172,
365157,
365158,
},
["Trigger Azeroth Visibility"] = {
360507,
},
["Spiked Protomesh"] = {
360508,
},
["Protomesh Spikes"] = {
360509,
},
["Accelerating Tendons"] = {
360511,
},
["Sudden Reveal"] = {
360513,
},
["Evolved Exo-mucus"] = {
360514,
},
["Shadowlands Scouting Map"] = {
360518,
},
["[DNT] Abort Conversation"] = {
360519,
360642,
},
["Q4: Kill Credit Backup [DNT]"] = {
360520,
},
["Aura Test (DNT)"] = {
360522,
},
["Bolt of Ruination"] = {
360525,
360589,
},
["Q4 Wave End Conversation [DNT]"] = {
360526,
},
["Cosmic Water"] = {
360527,
},
["Broken Isles Scouting Map"] = {
360532,
},
["Melee Replacement Aura"] = {
360533,
},
["Jailer's Beatstick"] = {
360535,
},
["Stygic Protection"] = {
360536,
},
["Ruinous Expulsion"] = {
360538,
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
360545,
360547,
360554,
},
["Mark of the Nightwing Raven"] = {
360548,
},
["Horn of Ruin"] = {
360551,
360557,
},
["[DNT] Start Quest 03 Accept Convo"] = {
360552,
},
["Test Spell [DNT]"] = {
360553,
387726,
},
["[DNT] AIcast Start Q03 Accept Convo"] = {
360555,
},
["Trub'ul"] = {
360567,
},
["Withering Grip"] = {
360568,
360570,
360576,
},
["Destabilized Form"] = {
360573,
},
["Emboss"] = {
360574,
360575,
361587,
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
["Field of Desiccation"] = {
360586,
360587,
360588,
360621,
360624,
360626,
},
["Zandalar and Kul Tiras Scouting Map"] = {
360593,
},
["[DNT] Injured Wombat Conditioned Anim Visual"] = {
360594,
},
["Fragmented Materium"] = {
360595,
},
["Kalimdor Scouting Map"] = {
360598,
},
["Eastern Kingdoms Scouting Map"] = {
360599,
},
["[DNT] Cancel SQ03 Convos"] = {
360605,
},
["Infernal Portal"] = {
360607,
},
["Legion Invasion Cosmetics"] = {
360611,
},
["Firim's Forge Tap"] = {
360614,
},
["Standing Guard"] = {
360616,
},
["Remnant Location Strategem"] = {
360617,
366766,
},
["Carve Details"] = {
360619,
},
["Primus Weapon"] = {
360620,
},
["Immortal Commander Periodic"] = {
360622,
},
["Pre-Fabricated Sentry"] = {
360623,
360651,
360658,
360840,
360846,
360848,
360849,
360870,
360871,
},
["[DNT] Pick Up & Carry Orb"] = {
360627,
},
["Runecarver's Deathtouch"] = {
360636,
360687,
360688,
360698,
360700,
360877,
366893,
},
["Immortal Commander Summon Demons"] = {
360637,
},
["[DNT-TEST] Happy Balloon Day!"] = {
360639,
},
["[DNT] Summon Mount Set Training"] = {
360641,
},
["Alignment"] = {
360645,
},
["Reconfigure"] = {
360649,
360650,
360887,
},
["Scouting Map - Battlegrounds Choice Complete"] = {
360652,
},
["Scene: Pride"] = {
360653,
},
["Point Defense Drone"] = {
360654,
360655,
360682,
},
["Volatile Materium"] = {
360656,
360657,
360683,
365315,
368381,
},
["Threads of Fate: Battlegrounds Quest [DNT]"] = {
360660,
},
["Reckless Domination"] = {
360661,
360675,
360681,
},
["Kill Credit: Glittering Nest Material"] = {
360663,
},
["Kill Credit: Forgotten Feather"] = {
360664,
},
["Kill Credit: Lost Memento"] = {
360665,
},
["Kill Credit: Dislodged Nest"] = {
360666,
},
["Kill Credit: Anima Laden Egg"] = {
360667,
},
["Kill Credit: Spectral Bound Chest"] = {
360668,
},
["Kill Credit: Displaced Relic"] = {
360669,
},
["Kill Credit: Jeweled Heart of Ezekiel"] = {
360670,
},
["Kill Credit: Infested Vestige"] = {
360671,
},
["Kill Credit: Offering Box"] = {
360672,
},
["Scorching Reminders"] = {
360673,
360679,
},
["Scorching Reminder"] = {
360676,
},
["Fleeting Flames"] = {
360677,
},
["Apprentice Slimemancer's Boots"] = {
360685,
360686,
},
["Influence of Domination"] = {
360689,
},
["Summon Archetype of Multiplicity"] = {
360691,
},
["Mawhorse Kick"] = {
360692,
},
["Bolster Will"] = {
360694,
360696,
},
["Charm Immune"] = {
360695,
},
["Archon's Ward"] = {
360699,
360847,
360853,
360886,
},
["[DNT] Void Zone - Player Control Aura"] = {
360701,
},
["Deathrift"] = {
360702,
360703,
360704,
360705,
360706,
360742,
},
["Rumbles"] = {
360713,
369887,
369891,
369892,
415155,
},
["Deathrift Four Stacks"] = {
360714,
},
["[DNT] Fishing AI Cast"] = {
360718,
},
["Unstable Infusion"] = {
360719,
360740,
443273,
443274,
446246,
450362,
450389,
450397,
},
["Cosmic Consumption"] = {
360721,
},
["Spawn Hand"] = {
360729,
360774,
361239,
},
["[DNT] Receive Lure"] = {
360745,
},
["[DNT] Receive Lure no Mats"] = {
360746,
},
["Dismount Kbato"] = {
360747,
},
["Aurelid Lure"] = {
360750,
368790,
369848,
369849,
},
["[DNT] Ping Conversation"] = {
360756,
360757,
},
["Weightless Soul"] = {
360758,
},
["Deathrift Three Stacks"] = {
360761,
},
["Deathrift Two Stacks"] = {
360762,
},
["Deathrift One Stacks"] = {
360763,
},
["Expel Essence"] = {
360767,
},
["[DNT] Conversation Delay"] = {
360768,
360769,
366851,
378923,
443806,
},
["Deathdrift Nova"] = {
360770,
360771,
},
["[DNT] RTC"] = {
360772,
361956,
362439,
399691,
},
["Firim's Portal"] = {
360777,
362325,
362367,
362368,
362369,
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
["Cast Visual"] = {
360779,
},
["Humbling Strike"] = {
360780,
},
["Progenitor Power [DNT]"] = {
360781,
},
["Bloodthorn Infection [DNT]"] = {
360782,
360987,
360989,
},
["Progenitor Power Bar Empty [DNT]"] = {
360783,
},
["Cancel Aura Stacks - Progenitor Power (DNT)"] = {
360784,
},
["Cancel Aura Stacks - Progenitor Power - 20 (DNT)"] = {
360785,
},
["Kill Credit: Sigil Stone"] = {
360786,
},
["Add Aura Stacks - Progenitor Power (DNT)"] = {
360787,
},
["Add Aura Stacks - Progenitor Power + 5 (DNT)"] = {
360788,
},
["Cosmic Instability"] = {
360790,
365383,
365989,
},
["Ascension's Call"] = {
360791,
360792,
360793,
360794,
360795,
360796,
360797,
360798,
360838,
361066,
362277,
},
["Summon Archetype of Metamorphosis"] = {
360800,
},
["Flight to Perdition Hold"] = {
360802,
360807,
},
["Flight to Desmotaeron"] = {
360803,
360809,
},
["Fire Rifle"] = {
360804,
365425,
416162,
},
["Sleep Walk"] = {
360806,
},
["Signal Invasion Forces"] = {
360812,
},
["Manifest Acquisition Automa"] = {
360813,
360815,
},
["Synthesize"] = {
360814,
363032,
363033,
363068,
363130,
363305,
363564,
369789,
},
["Manifest Detailer Automa"] = {
360816,
360817,
360818,
},
["Summon Immortal Commander"] = {
360820,
360821,
},
["Beacon Lockout Aura A"] = {
360822,
},
["Naturalize"] = {
360823,
},
["Summon Koh Shira [DNT]"] = {
360825,
},
["Blistering Scales"] = {
360827,
360828,
1245013,
1289618,
},
["Cancel Dancing Shoes [DNT]"] = {
360833,
},
["Summon the Koh Jiro [DNT]"] = {
360834,
},
["Lingering Mucus"] = {
360835,
},
["Summon Koh Riva [DNT]"] = {
360836,
},
["Summon Koh Tissa [DNT]"] = {
360837,
},
["Complete: Event (Perk) [DNT]"] = {
360839,
},
["Kill Credit: Perk 19 Toast [DNT]"] = {
360841,
},
["Kill Credit: Perk 17 Toast [DNT]"] = {
360844,
},
["Bastion's Ward"] = {
360845,
361067,
361299,
},
["Hate Thrash"] = {
360856,
},
["Battle Frenzy"] = {
360857,
},
["Empowered Misery"] = {
360862,
},
["Gather Misery"] = {
360863,
},
["Phase Slide"] = {
360865,
},
["Requisition Protoform Lattice"] = {
360867,
},
["Requisitioned"] = {
360869,
},
["Wand of Frost"] = {
360872,
},
["Whirling Smash"] = {
360875,
},
["Imminent Destruction"] = {
360876,
370781,
411055,
459537,
459574,
},
["Material Reduction"] = {
360878,
},
["Ancient Defenses"] = {
360879,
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
["Halo of Creation"] = {
360891,
},
["Mark of the Sable Ardenmoth"] = {
360899,
360900,
},
["Refracted Blast"] = {
360906,
366691,
366692,
366693,
},
["Dreadlord Disguise"] = {
360911,
},
["Borrowed Crescendal"] = {
360916,
365387,
365390,
365397,
365404,
365414,
},
["Storm Winds"] = {
360917,
},
["I Can Drain This Animate [DNT]"] = {
360925,
},
["Catching Vale Flitter"] = {
360926,
},
["Use Fae Net"] = {
360936,
},
["Glowing Moth"] = {
360937,
},
["Creation Catalyst Overcharge"] = {
360945,
367170,
},
["7 Gold Runes Aura"] = {
360946,
},
["Reckless Assault"] = {
360947,
360948,
},
["Empowered Sight"] = {
360949,
},
["Highland Drake"] = {
360954,
},
["Bestial Pact"] = {
360955,
},
["Staggering Barrage"] = {
360956,
360959,
360960,
360963,
360964,
360981,
360982,
360983,
360985,
361018,
361863,
361881,
361882,
364289,
367882,
},
["Scouting Location"] = {
360962,
366319,
366320,
366321,
366322,
},
["Spearhead"] = {
360966,
360972,
378957,
389881,
459690,
1221386,
},
["Relic Scan"] = {
360976,
},
["Summon Archetype of Predation"] = {
360986,
},
["Q9 Conversation [DNT]"] = {
360997,
},
["Wave of Disintegration"] = {
360998,
360999,
361000,
361001,
},
["Ephemera Release"] = {
361004,
},
["Fruit Remover"] = {
361005,
361006,
361007,
361008,
361009,
361046,
},
["Compelled Destruction"] = {
361011,
361012,
},
["Lobby Teleport"] = {
361013,
},
["Fruit Covered"] = {
361014,
},
["Rune of Damnation Lockout"] = {
361015,
},
["Aggression Sentry"] = {
361016,
},
["Sense Power"] = {
361021,
361022,
},
["Hardlight Ambush"] = {
361023,
},
["Thief's Blade"] = {
361024,
},
["Hardlight Assassination"] = {
361042,
363124,
},
["Bleeding Gash"] = {
361049,
},
["Cosmetic - Progenitor Beam Channel (DNT)"] = {
361050,
},
["Progenitor Energy Blast"] = {
361051,
},
["Rocky Spittle"] = {
361052,
1240561,
},
["Game Over!"] = {
361054,
},
["Summon Salamander"] = {
361068,
389552,
},
["Summon Kelp Elemental"] = {
361070,
361087,
},
["Ride Accelerated Nematoad"] = {
361071,
361072,
361173,
361174,
},
["High Hop"] = {
361073,
},
["Summon Riverbeast"] = {
361075,
},
["Summon Hydra"] = {
361076,
},
["Summon Slug"] = {
361077,
412330,
},
["Summon Chitterspine"] = {
361079,
},
["Leap for Distance"] = {
361080,
},
["Analyzing Rift"] = {
361081,
},
["Splashdown"] = {
361082,
},
["Frog Fall"] = {
361084,
361086,
},
["Encrypted Banner of the Opportune"] = {
361085,
},
["Hyperlight Haste"] = {
361088,
367222,
},
["Memory: Free Will 01"] = {
361089,
},
["Shrouded Banner of the Opportune"] = {
361090,
},
["PH - Banner of the Opportune"] = {
361091,
},
["Memory: Free Will 02"] = {
361092,
},
["Memory: Free Will 03"] = {
361093,
},
["Reset ALL Covenant Redemption History"] = {
361094,
},
["Empowered Conflux Pylon"] = {
361097,
361099,
361100,
361101,
361109,
361121,
361122,
},
["Sticky Tongue"] = {
361124,
361159,
},
["Summon Chitterspines"] = {
361125,
},
["Credit - Progenitor Power Bar Filled  [DNT]"] = {
361130,
},
["Memory: Free Will"] = {
361133,
361134,
361674,
364767,
365302,
},
["Air Vortex"] = {
361148,
},
["Roll Start-Roll-End"] = {
361153,
},
["[DNT] KC: Channel Rift"] = {
361154,
},
["Summon Archetype of Survival"] = {
361157,
},
["[DNT] Accept Quest QID64778"] = {
361161,
},
["Vehicle"] = {
361163,
361984,
361985,
363315,
369094,
377171,
383367,
383743,
392590,
401565,
401639,
441276,
462520,
1237910,
},
["Return to Highpoint"] = {
361164,
},
["Beholder Commander Periodic"] = {
361166,
},
["Beholder Commander Summon Demons"] = {
361167,
},
["Summon Eredar Caster"] = {
361168,
},
["Controlled Calamity"] = {
361169,
361188,
361201,
},
["Felflame Bolt"] = {
361170,
},
["Call Bounding Bufonid"] = {
361171,
},
["Summon Eredar Fighter"] = {
361172,
},
["Anims: FlyStrafing"] = {
361177,
},
["Mass Return"] = {
361178,
461528,
},
["Observe Weakness"] = {
361180,
},
["Wielding"] = {
361181,
},
["Not Enough Energy"] = {
361182,
},
["Mal'Ganis"] = {
361185,
},
["Kin'tessa"] = {
361186,
},
["Shadowy Ambush"] = {
361189,
361191,
361192,
},
["[DNT] Flying Bot Friend for Jiro"] = {
361194,
},
["Empowered Reprocessor Flood"] = {
361196,
361197,
361198,
},
["Cosmic Pacification"] = {
361199,
},
["Realignment"] = {
361200,
368493,
382129,
},
["[DNT] Hello Darkness"] = {
361202,
361203,
363663,
},
["Ready for Interaction"] = {
361205,
},
["Encroaching Dominion"] = {
361210,
361214,
361216,
361225,
363399,
},
["Call of the Dismembered"] = {
361218,
},
["Painful Grasp"] = {
361221,
},
["Travel to the Crucible"] = {
361222,
},
["Aided by Ardenweald"] = {
361224,
},
["Hands Up"] = {
361228,
361230,
},
["Punisher Mine"] = {
361231,
361232,
361236,
361257,
367998,
367999,
368001,
368002,
368004,
368005,
},
["Throw Gauntlet"] = {
361233,
},
["Automa Core Summoned by Oracle (DNT)"] = {
361240,
},
["Skydive Override"] = {
361247,
},
["[DNT] In the Grotto"] = {
361255,
},
["Aided by Maldraxxus"] = {
361256,
},
["Aided by Bastion"] = {
361258,
},
["Punisher Mine Knockback"] = {
361260,
368013,
},
["Fishing Portal"] = {
361264,
361265,
361267,
361269,
361328,
361329,
361339,
361344,
361350,
361359,
},
["Mounting Anima Wyrm"] = {
361272,
},
["[DNT] Add All Fragments"] = {
361275,
},
["Pinning Volley"] = {
361277,
361278,
362347,
362354,
365894,
},
["[DNT] Kill Credit: Librarian in Place"] = {
361279,
},
["Fight"] = {
361280,
1228173,
1228195,
1228233,
},
["Denathrius Leap"] = {
361283,
},
["Waterfall Doused"] = {
361285,
},
["Denathrius Ledge Leap"] = {
361290,
370051,
},
["Final Burst"] = {
361292,
},
["Sparks of Power"] = {
361293,
361295,
},
["Winter Queen Ledge Leap"] = {
361296,
370050,
},
["Consulted with Firim [DNT]"] = {
361297,
},
["Wild Stampede"] = {
361301,
361302,
361303,
361304,
361305,
361604,
362381,
366914,
366915,
367337,
367340,
367341,
367357,
367397,
367398,
367399,
367400,
},
["Web of Concealment"] = {
361306,
361307,
361308,
},
["Acidic Mandible"] = {
361310,
361311,
},
["Spider Commander Periodic"] = {
361314,
},
["Spider Commander Summon Demons"] = {
361315,
},
["Lightburst"] = {
361316,
361393,
361654,
1230609,
1230612,
1230640,
1237284,
1246549,
1282897,
1284126,
1284176,
},
["Summon Acidic Spider"] = {
361317,
},
["Summon Leeching Spider"] = {
361318,
},
["Summon Legion Commander"] = {
361319,
},
["Summon Spider Commander"] = {
361320,
361321,
},
["Summon Beholder Commander"] = {
361322,
361323,
},
["Receive Sylvanas (DNT)"] = {
361331,
},
["Preparing"] = {
361332,
399076,
405326,
1287236,
},
["Destruction Zone"] = {
361334,
361335,
},
["Summoned Core"] = {
361336,
361420,
},
["Destruction Core"] = {
361338,
361719,
},
["[DND] Create Cypher Anima Cell"] = {
361340,
},
["Destruction Cores"] = {
361341,
},
["[DNT] Axolotl Color Transform"] = {
361345,
},
["[DND] Create Cypher Anima Cell - Aura"] = {
361346,
},
["[DND] Create Cypher Anima Cell Maintain Summon"] = {
361347,
},
["Jailer Test Pylon Spell"] = {
361349,
},
["Core Despawn"] = {
361352,
},
["[DNT] Hulk Damaged"] = {
361354,
361355,
},
["Perceptialic"] = {
361356,
366353,
367172,
367262,
},
["Rigialic"] = {
361357,
366352,
367171,
367261,
},
["Alacrialic"] = {
361358,
366355,
367096,
367260,
},
["[DNT] Generic - Centaur - Falconeer Aura"] = {
361360,
},
["Obliteration Arc"] = {
361362,
361363,
361366,
361367,
361403,
361418,
361513,
362861,
},
["[DNT] Buff Console Locked - A"] = {
361369,
},
["Deterrent Strike"] = {
361387,
},
["Cosmetic - Progenitor Spawn Missile (DNT)"] = {
361388,
},
["Dark Deterrence"] = {
361390,
},
["[DNT] Buff Console Locked - B"] = {
361391,
},
["Sacred Charge"] = {
361395,
361398,
361402,
361407,
361413,
1229246,
1229247,
},
["Mal'ganis Mirror Image"] = {
361397,
},
["Summon Archetype of Cunning"] = {
361400,
},
["[DNT] Summon Darion's Memories"] = {
361412,
361414,
364716,
364717,
364718,
364720,
364721,
},
["Blast of Decay"] = {
361417,
},
["[DNT] Fire Infused"] = {
361422,
},
["Creation"] = {
361424,
},
["[DNT] Blood Infused"] = {
361432,
},
["Burden of Life"] = {
361433,
},
["Credit - Fractal Formation B Examined  [DNT]"] = {
361436,
},
["Credit - Fractal Formation C Examined  [DNT]"] = {
361437,
},
["Blood Missiles"] = {
361438,
},
["Play RTC: Oracle Vision (DNT)"] = {
361440,
},
["[DNT] Repository Entrance"] = {
361446,
},
["Uncreate"] = {
361448,
},
["Teleport In Front of Target [DNT]"] = {
361449,
},
["Hardened Sputum"] = {
361450,
361452,
361453,
},
["Mass Reambiguation"] = {
361455,
},
["Magic Fractal Channel to Oracle Bunny (DNT)"] = {
361457,
},
["Collapsing Quasar"] = {
361461,
},
["Collapsing Quasar Field"] = {
361462,
},
["[DNT] Summon Anduin's Memories"] = {
361464,
361465,
361472,
361496,
364725,
364726,
364728,
364729,
364730,
},
["[DNT] Ping Anduin"] = {
361466,
361467,
361645,
361649,
},
["Quick Cast"] = {
361470,
362039,
362040,
},
["[DNT] Cancel Anduin's Memories"] = {
361473,
},
["Searching for Players"] = {
361476,
393555,
393558,
},
["Summon Automa Protector"] = {
361477,
361478,
361480,
361482,
361483,
361484,
},
["Cleansed Core"] = {
361489,
},
["[DNT] Enable Toss Shard Extra Button"] = {
361491,
},
["Toss Mawsteel Shard"] = {
361493,
365737,
365741,
365753,
365755,
365757,
365782,
365787,
365792,
},
["[DND] Take Over Counter"] = {
361499,
},
["Strength of Mind"] = {
361502,
},
["Teleport to God Queen Scenario"] = {
361503,
},
["[DNT] Set Keystone Map: Neltharion's Lair"] = {
361521,
},
["[DNT] Set Keystone Map: Court of Stars"] = {
361522,
},
["[DNT] Set Keystone Map: Darkheart Thicket"] = {
361523,
},
["[DNT] Set Keystone Map: Vault of the Wardens"] = {
361524,
},
["[DNT] Set Keystone Map: Black Rook Hold"] = {
361525,
},
["[DNT] Set Keystone Map: Eye of Azshara"] = {
361526,
},
["Ingemic Impact"] = {
361531,
},
["Automa Marker"] = {
361532,
361561,
},
["Summon Phoenix"] = {
361535,
361536,
370787,
1249779,
},
["Summon Fire Raven"] = {
361538,
361540,
390337,
},
["Mass Disambiguation"] = {
361539,
},
["Summon Snail"] = {
361541,
361543,
367438,
},
["Targeting Relic"] = {
361542,
},
["Summon Magmammoth"] = {
361545,
361547,
390330,
},
["Hydrolics Low to XHigh"] = {
361546,
},
["Summon Lava Elemental"] = {
361549,
361550,
},
["[DND] Pocopoc Sad"] = {
361554,
},
["Hydrolics XHigh to Low"] = {
361555,
},
["Acrid Spit"] = {
361556,
362851,
362853,
},
["Automa Marker Ping"] = {
361558,
},
["Cosmic Core"] = {
361559,
362770,
366614,
},
["Withering Seed"] = {
361560,
},
["Mawbolt"] = {
361563,
361564,
366180,
},
["[DNT] Die in Frost"] = {
361565,
},
["Withering Seeds"] = {
361566,
361567,
361568,
},
["Summon Archetype of Malice"] = {
361572,
},
["Hydrolics Medium to XHigh"] = {
361574,
},
["Withering Nova"] = {
361579,
361581,
},
["Whirling Surge"] = {
361584,
376359,
442180,
447981,
1225962,
1227921,
},
["[DND] Override Spell - Wombat Ability Rank 00"] = {
361585,
},
["Left Boost"] = {
361586,
},
["Ephemera Burst"] = {
361588,
},
["[DND] Pocopoc is sad"] = {
361590,
},
["Pocopoc Energy"] = {
361591,
},
["Right Boost"] = {
361592,
},
["Density Realignment"] = {
361594,
},
["Ephemeral Eruption"] = {
361597,
},
["Charging Matrix"] = {
361599,
},
["Seismic Charge"] = {
361602,
368669,
368670,
368746,
},
["[DNT] Grid Test"] = {
361603,
369736,
369737,
},
["Hydrolics XHigh to Medium"] = {
361605,
},
["Hydrolics High to XHigh"] = {
361606,
},
["Hydrolics XHigh to High"] = {
361611,
},
["[DNT] Summon Beetles"] = {
361612,
},
["Lich Cosmetic"] = {
361615,
},
["Fists of Earthen Fury"] = {
361622,
362349,
398378,
398379,
398382,
398383,
398389,
398390,
},
["Inevitable Dominion"] = {
361624,
361644,
361653,
361722,
363490,
363827,
},
["Ambystan Goop"] = {
361627,
},
["Carrying Mawsteel Shard"] = {
361631,
},
["Banishment Mark"] = {
361632,
361636,
},
["[DNT] Ambystan Goop Impact"] = {
361634,
},
["Phil Test Spell"] = {
361639,
},
["[DNT] Maw Infused"] = {
361640,
},
["Siphon Reservoir"] = {
361643,
},
["[DNT] Wave Event Area Visual"] = {
361646,
},
["[DNT] Summon Mawbound Monstrosity"] = {
361648,
},
["Siphoned Barrier"] = {
361651,
363779,
},
["[DNT] KCtP: Metal Fragment Thrown"] = {
361655,
},
["[DND] Summoner Gossip - Coreless JIRO"] = {
361656,
},
["[DNT] Blocking Invader"] = {
361659,
},
["[DNT] Progress Event"] = {
361662,
361665,
},
["Defending Kodah"] = {
361663,
},
["Pylon In Use"] = {
361664,
},
["Out of Combat Pylon Mover"] = {
361666,
},
["Clone Target (DNT)"] = {
361668,
},
["[DNT] Axolotl Step Damage Aura"] = {
361670,
},
["Mortis Mover Dust"] = {
361673,
},
["Earthbreaker Missiles"] = {
361675,
361676,
361677,
362009,
362011,
365285,
369648,
369649,
369880,
369881,
},
["[DNT] Carrying Mawmetal Shard A (Flag)"] = {
361679,
},
["[DNT] Carrying Mawmetal Shard B (Flag)"] = {
361680,
},
["Calamity State Visual"] = {
361685,
},
["Calamity Cast Visual"] = {
361686,
361687,
},
["Power Step"] = {
361691,
361692,
361694,
},
["[DNT] Creature Color Transform - Kill Credit"] = {
361701,
},
["[DNT] Toad Color Transform"] = {
361706,
},
["Convert Automa"] = {
361708,
},
["[DND] Cypher Console Decal - Numeric"] = {
361710,
},
["Your Reputation Precedes You"] = {
361711,
},
["[DNT] Wombat Color Transform"] = {
361713,
},
["[DNT] Stag Color Transform"] = {
361714,
},
["[DND] Cypher Console Decal - Verbal 1"] = {
361715,
},
["[DND] Cypher Console Decal - Glyphic"] = {
361716,
},
["[DND] Cypher Console Decal - Interface 1"] = {
361717,
},
["Contrails Test"] = {
361720,
},
["Glyph of the Wild Mushroom"] = {
361721,
362412,
},
["Calamity Shard"] = {
361723,
},
["Kill Credit: E'rnee"] = {
361725,
},
["[DNT] E'rnee Tiny Shrink Aura"] = {
361726,
},
["Kill Credit: Toad"] = {
361731,
},
["Kill Credit: Wombat"] = {
361732,
},
["Kill Credit: Stag"] = {
361733,
},
["Infusion of Renown"] = {
361734,
370359,
},
["[DNT] Portal Effect"] = {
361737,
},
["Place Shard"] = {
361747,
361812,
361823,
361826,
},
["Disintegration Halo"] = {
361750,
361751,
361752,
362418,
362805,
363198,
363199,
363200,
363890,
365373,
367236,
367450,
368020,
368223,
368224,
368225,
368229,
368231,
368232,
368233,
368234,
368794,
368943,
369322,
},
["Portal Initiator"] = {
361754,
},
["Voodoo'd"] = {
361755,
},
["Friend of a Friend: Baroness Vashj"] = {
361758,
},
["Harmonic Communion"] = {
361759,
361763,
},
["Bolt of Inspiration"] = {
361761,
361964,
},
["Friend of a Friend: Lady Moonberry"] = {
361764,
},
["Friend of a Friend: Mikanikos"] = {
361765,
},
["Friend of a Friend: The Countess"] = {
361766,
},
["Friend of a Friend: Alexandros Mograine"] = {
361767,
},
["Friend of a Friend: Hunt-Captain Korayn"] = {
361768,
},
["Friend of a Friend: Polemarch Adrestes"] = {
361769,
},
["Friend of a Friend: Rendle and Cudgelface"] = {
361770,
},
["Friend of a Friend: Choofa"] = {
361771,
},
["Friend of a Friend: Cryptkeeper Kassir"] = {
361772,
},
["Friend of a Friend: Droman Aliothe"] = {
361773,
},
["[DNT] Prompt Glyph A"] = {
361774,
},
["Friend of a Friend: Grandmaster Vole"] = {
361775,
},
["Friend of a Friend: Kleia and Pelagos"] = {
361776,
},
["[DNT] Prompt Glyph B"] = {
361777,
},
["Friend of a Friend: Plague Deviser Marileth"] = {
361778,
},
["Friend of a Friend: Sika"] = {
361779,
},
["Friend of a Friend: Stonehead"] = {
361780,
},
["Pocopoc Controlled (DNT)"] = {
361781,
},
["It's Party Time!"] = {
361790,
},
["The Ultimate Party Herald"] = {
361792,
},
["[DNT] E'rnee Avg Aura"] = {
361793,
},
["[DNT] E'rnee Big Aura"] = {
361794,
},
["Confirmation: Missing Guest RSVPs [DNT]"] = {
361795,
},
["Cover: Queue + Check if Missing Guests [DNT]"] = {
361796,
},
["Vessel Ping Pocopoc (DNT)"] = {
361797,
},
["Start Vision Quest (DNT)"] = {
361798,
},
["Fractal Channel Orb Bunny to Popopoc (DNT)"] = {
361799,
},
["Night Fae's Blessing"] = {
361801,
},
["Bastion Sigil"] = {
361803,
361805,
},
["Bastion's Blessing"] = {
361804,
},
["Revendreth Sigil"] = {
361806,
361808,
},
["Venthyr's Alacrity"] = {
361807,
},
["Maldraxxus Sigil"] = {
361809,
361811,
},
["Necrolord's Power"] = {
361810,
},
["[DND] Coreless Jiro - Flag Tracking Quest"] = {
361824,
},
["Exiled's Bane"] = {
361829,
},
["Gift of the Creatii"] = {
361831,
364879,
},
["Cosmic Expulsion"] = {
361833,
361835,
361838,
368097,
},
["[DNT] Crown of Wills"] = {
361837,
},
["[DNT] Assign Prompts"] = {
361840,
},
["Resist Domination"] = {
361841,
},
["Channel from Pylon Bunny to Pocopoc (DNT)"] = {
361842,
},
["Maintain Summon: Elder Ara"] = {
361843,
},
["[DNT] Resist Domination Trigger"] = {
361844,
361845,
},
["[DNT] 1st Prompt"] = {
361846,
},
["[DNT] Aura Clean Up"] = {
361847,
},
["[DNT] Play Glyph A"] = {
361849,
},
["Summon Elder Ara"] = {
361851,
},
["Cosmic Tremor"] = {
361853,
363994,
363996,
},
["Calamity's Woe"] = {
361855,
},
["Protoform Forge"] = {
361856,
},
["[DND] Consume Currency"] = {
361857,
},
["[DNT] Shard FX"] = {
361858,
},
["[DNT] Spawn Random Wave"] = {
361859,
},
["[DND] Coreless Jiro - Push Reward"] = {
361860,
},
["[DNT] Inoculated"] = {
361865,
},
["Stinging Ward"] = {
361868,
361896,
363819,
363821,
},
["Channel Pocopoc to Big Orbs (DNT)"] = {
361878,
},
["Cancel Necromantic Power"] = {
361883,
},
["Four-Finger Beam"] = {
361885,
361893,
361894,
},
["10 Grateful Offerings"] = {
361886,
},
["Q4 Wave 3 Death Conversation [DNT]"] = {
361887,
},
["[DND] Coreless Jiro - Interact Visual"] = {
361888,
},
["[DNT] Waterfall Magic Impact"] = {
361892,
},
["Grab the Keystone Fragment"] = {
361899,
},
["Carrying Keystone Fragment"] = {
361900,
},
["[DNT] Progenitor Dissolve"] = {
361902,
},
["Manifest Shadows"] = {
361913,
361915,
364996,
367881,
},
["FX Test Spell [DNT]"] = {
361914,
406986,
},
["Shattered Prism"] = {
361916,
368363,
368527,
368908,
},
["Perceptive Pocopoc"] = {
361917,
361926,
361927,
361928,
361968,
361969,
},
["Carrying Water Beaker"] = {
361919,
365331,
365432,
},
["Bounty"] = {
361920,
},
["Ephemeral Charge"] = {
361922,
361939,
362051,
362314,
362315,
},
["Swooped"] = {
361932,
},
["ROLL OUT!"] = {
361936,
361942,
362868,
363786,
363808,
},
["Dominated Pylon"] = {
361944,
361994,
},
["Fully Formed"] = {
361945,
},
["[DNT] Temp Raid Warning"] = {
361946,
},
["Cosmetic - Offhand Keystone"] = {
361947,
},
["Language Verbal I"] = {
361948,
361961,
},
["1000 Anima"] = {
361952,
},
["[DNT] Scene - Ch7"] = {
361954,
},
["[DNT] Post RTC RP Event"] = {
361955,
},
["[DNT] Tracking Action (from gossip)"] = {
361957,
},
["[DNT] Trigger Water Effects"] = {
361958,
365329,
365434,
},
["[DNT] Cancel Waterfall Aura"] = {
361959,
},
["Poison Zone"] = {
361960,
361962,
},
["Incredible!"] = {
361963,
},
["Infused Strikes"] = {
361965,
361966,
374788,
406305,
406311,
406313,
406494,
407300,
1252117,
1260214,
},
["Unleashed Infusion"] = {
361967,
},
["[DND] Cooldown"] = {
361971,
},
["[DNT] Carrying Mawmetal Shard C (Flag)"] = {
361972,
},
["[DNT] Carrying Mawmetal Shard D (Flag)"] = {
361973,
},
["[DNT] Awakening Participation"] = {
361977,
},
["Awaken the Servitor"] = {
361978,
},
["[DNT] Awakening Ritual Position"] = {
361980,
},
["[DNT] Ritual Effect"] = {
361982,
},
["Attack Combo"] = {
361983,
},
["Hymn of the Eternal Ones"] = {
361988,
365382,
},
["Pylon Dissolve out"] = {
361995,
},
["Pylon Dissolve In"] = {
361997,
},
["Automa Pickaxe"] = {
361998,
},
["Language Metrial"] = {
362000,
},
["Builder Work"] = {
362001,
362002,
},
["Infused Vulnerability"] = {
362008,
},
["Eternity's End"] = {
362012,
363542,
363543,
365725,
},
["Blasphemy Success Visual"] = {
362014,
},
["Blood Curtain"] = {
362016,
362018,
362021,
362115,
},
["[DNT] Ping: Approach comment"] = {
362017,
362026,
362029,
362032,
1225488,
},
["Gift of the Genesii"] = {
362022,
},
["Gift of the Nascii"] = {
362023,
},
["Relentless Domination"] = {
362024,
362028,
362030,
362058,
364250,
364288,
364292,
367851,
},
["[DND] Coreless Jiro - Summon Jump Point"] = {
362027,
},
["[DNT] AIcast Conversation"] = {
362033,
},
["Test cone attack :)"] = {
362034,
},
["Sessile Creature - Player Tester"] = {
362035,
362037,
},
["[DND] Power Bar - Mount"] = {
362036,
},
["Pocopoc Roll"] = {
362038,
365521,
},
["[DND] Cancel Pet Upgrades"] = {
362041,
},
["[DNT] Progenitor Heal Cosmetic"] = {
362044,
},
["[DNT] Despawn Ritual Clones"] = {
362045,
},
["Earthshatter Missiles"] = {
362048,
369652,
369653,
369654,
369655,
369656,
369657,
},
["Bulwark of Will"] = {
362053,
},
["Biting Frost"] = {
362059,
362060,
388924,
},
["[DNT] Progenitor Visuals"] = {
362061,
},
["Memorized"] = {
362062,
362094,
362097,
362100,
},
["Understand Jiro"] = {
362063,
},
["[DNT] Cancel Memorize"] = {
362065,
},
["Language - Metrial"] = {
362066,
},
["Language Glyphic 1"] = {
362067,
},
["Language - Glyphic 1"] = {
362068,
},
["Language - Glyphic 2"] = {
362069,
},
["Language - Interface 1"] = {
362070,
},
["Language - Interface 2"] = {
362071,
},
["Understand Jiro - Text Aura |L291-Title test|l"] = {
362072,
},
["Grant Phantasma"] = {
362073,
},
["Cosmic Ejection"] = {
362077,
362081,
364992,
364994,
364995,
365343,
365344,
365345,
365346,
365347,
370159,
},
["Memorize"] = {
362082,
362095,
362098,
362101,
},
["Explosive Knowledge"] = {
362084,
},
["Slow While Casting"] = {
362087,
},
["Cosmic Irregularity"] = {
362088,
},
["[DNT] Maw Visuals"] = {
362090,
},
["Unwilling Coalescence"] = {
362092,
362280,
},
["[DNT] Progenitor Dissolve Out"] = {
362102,
},
["Keystones Visible"] = {
362104,
},
["[DNT] Push RP Event"] = {
362105,
367304,
},
["Portal Poker"] = {
362106,
362107,
},
["Portal Ping (DNT)"] = {
362108,
},
["Portal Tracker"] = {
362109,
},
["Cosmic Energy Pool R8 (DNT)"] = {
362110,
},
["Add Aura Stacks - Progenitor Power + 3 (DNT)"] = {
362111,
},
["Add Aura Stacks - Progenitor Power +3 (TAP LIST) [DNT]"] = {
362112,
},
["Superheated Ephemera"] = {
362114,
365389,
365994,
},
["Ephemeral Fragments"] = {
362116,
362117,
362118,
362119,
365416,
},
["Exploding Corpses"] = {
362120,
362121,
362122,
362123,
362124,
362126,
362127,
362128,
},
["Quaking Steps"] = {
362129,
362130,
362131,
369883,
393394,
393395,
393397,
393399,
},
["Animastorm"] = {
362132,
362135,
364868,
365180,
365181,
365191,
366232,
366233,
366234,
},
["Anima Shelter"] = {
362133,
362134,
362270,
364869,
364870,
364897,
364899,
},
["Corrupted Strikes"] = {
362136,
362171,
362184,
364190,
},
["Corrupted Wound"] = {
362137,
362138,
362172,
},
["Rending Spear"] = {
362139,
362150,
362188,
},
["Blocker Aura: Ability 1 (Dirt) [DNT]"] = {
362140,
},
["Spiked Cleats"] = {
362141,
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
["Unquestioned Authority"] = {
362147,
362159,
362160,
364024,
364025,
364028,
},
["Helping Hand"] = {
362148,
413237,
},
["Ascended Phalanx"] = {
362149,
},
["Painful Reminder"] = {
362151,
},
["Shadow Mastery"] = {
362152,
},
["[DNT] Corpse Catcher Marker"] = {
362153,
},
["Barrage of Doubt"] = {
362155,
362156,
362157,
},
["Decay Mastery"] = {
362158,
},
["Buddy System"] = {
362167,
},
["Expulsion Slam"] = {
362168,
362175,
},
["Ensemble: Ravencrest's Battleplate"] = {
362169,
},
["Initial Monk"] = {
362170,
},
["Jeb's Monocle"] = {
362176,
},
["Tireless Grip Chalk"] = {
362185,
},
["[DNT] Ping Orb"] = {
362187,
362199,
},
["Auto-Grappler"] = {
362191,
367105,
},
["Relentless Misery"] = {
362192,
},
["Shield Potion"] = {
362197,
372010,
},
["Broken Through"] = {
362200,
},
["[DNT] Cancel Orbs"] = {
362203,
},
["Power Fusion"] = {
362204,
},
["The Singularity"] = {
362207,
362213,
363634,
363773,
365667,
},
["Vomhop!"] = {
362209,
362210,
362215,
},
["Begin Chapter 4 Stage 8 Quests"] = {
362223,
},
["Summon Jaina Aura"] = {
362225,
},
["Summon Thrall Aura"] = {
362226,
},
["Summon Dervishian"] = {
362229,
362230,
369730,
},
["Summon Tethalash"] = {
362259,
362260,
},
["Summon Nethalan"] = {
362262,
362263,
},
["Quasar Radiation"] = {
362271,
362272,
362273,
362274,
},
["Celestial Collapse"] = {
362275,
},
["Wanton Host Transform"] = {
362286,
},
["Infused Quake"] = {
362287,
362288,
363964,
},
["Cyphers Week 8"] = {
362290,
},
["Geofused Expulsion"] = {
362291,
362292,
362294,
},
["Cyphers Week 1"] = {
362295,
},
["Cyphers Week 2"] = {
362296,
},
["Cyphers Week 3"] = {
362299,
},
["Cyphers Week 4"] = {
362300,
},
["Cyphers Week 5"] = {
362301,
},
["Night Lord Transform"] = {
362302,
},
["[DNT] Summon Overgrowth"] = {
362303,
},
["Cyphers Week 6"] = {
362304,
},
["Cyphers Week 7"] = {
362305,
},
["Disable Barrier - East"] = {
362306,
},
["[DNT] Interact Console - Effects"] = {
362307,
},
["JDP - Test - ScreenEffect"] = {
362311,
},
["[DNT] Enable Energize Orb Extra Button"] = {
362322,
},
["Empower Orb"] = {
362323,
},
["Zealous Consort Transform"] = {
362324,
},
["Sineater Bloom"] = {
362328,
362329,
},
["[DNT] KCtP: Orb Energized"] = {
362330,
},
["pscar test trinket"] = {
362332,
},
["Geofused Strength"] = {
362333,
},
["Shard of Doubt"] = {
362334,
362339,
},
["Geometal Totem"] = {
362338,
},
["Suppression Conduit"] = {
362341,
},
["Burden of Doubt"] = {
362343,
},
["Pinning Weapon"] = {
362353,
},
["[DNT] Energized Orb A VFX"] = {
362356,
},
["Cosmic Energy Pool R10 (DNT)"] = {
362358,
},
["Cosmic Energy Pool R12 (DNT)"] = {
362359,
},
["[DNT] Energized Orb B VFX"] = {
362360,
},
["[DNT] Energized Orb C VFX"] = {
362364,
},
["[DNT] Energized Orb D VFX"] = {
362365,
},
["Despawn Loot Objects"] = {
362366,
381612,
},
["Eternal Radiation"] = {
362382,
362384,
364701,
},
["Manifest Cosmos"] = {
362390,
},
["Rain of Despair"] = {
362391,
362392,
362393,
362394,
362395,
362396,
},
["Compulsion"] = {
362397,
367198,
368732,
},
["Firim's Broker Portal"] = {
362398,
362443,
362446,
},
["Lost Soul Mirror Image"] = {
362402,
},
["Soul Energy"] = {
362404,
},
["Kingsmourne Hungers"] = {
362405,
362406,
362407,
},
["Erosive Antumbra"] = {
362416,
362417,
362429,
},
["[DNT] Poco Scanning"] = {
362423,
},
["Recover Soul Shard"] = {
362424,
},
["Soul Shard Area Trigger"] = {
362425,
},
["Matter Dissolution"] = {
362430,
362440,
364881,
366805,
},
["Talents"] = {
362431,
},
["Collapsed Barrier"] = {
362432,
},
["[DNT] Spells Equipped Counter - Offensive"] = {
362442,
},
["Transcribing"] = {
362450,
},
["Ping - Eye"] = {
362451,
},
["[DNT] Voice Glyph A"] = {
362452,
},
["Orbs Absorbed (DNT)"] = {
362454,
},
["Buff (AoE)"] = {
362455,
362571,
362756,
362758,
},
["[DNT] Voice Glyph B"] = {
362457,
},
["[DNT] Voice Glyph C"] = {
362458,
},
["[DNT] Voice Glyph D"] = {
362459,
},
["[DNT] Voice Glyph E"] = {
362460,
},
["[DNT] Voice Glyph F"] = {
362461,
},
["[DNT] Fallen Automa"] = {
362463,
},
["[DNT] Channel Domination"] = {
362464,
362465,
363390,
},
["[DNT] Domination Shaping"] = {
362466,
},
["Mirror Image Spawn (Ignore Phase Shift)"] = {
362473,
},
["Mirror Image (Ignore Phase Shift)"] = {
362474,
},
["Return to your Vessel"] = {
362476,
},
["Perseverence"] = {
362479,
},
["Empowered Detonation"] = {
362487,
},
["Empowered Punisher Mine"] = {
362488,
362489,
},
["Shade Phase Spawn Visual Cosmetics"] = {
362490,
},
["Summon Fleet-Feather"] = {
362491,
},
["Shade Weather Cosmetics"] = {
362493,
},
["Shade Spawn Ceremony"] = {
362496,
362497,
362500,
},
["Critical Potency"] = {
362498,
},
["Teleport (INTERNAL)"] = {
362502,
362519,
362522,
},
["Flight (DNT)"] = {
362503,
362520,
362523,
},
["Domination's Grasp"] = {
362505,
365216,
365717,
365720,
365721,
369125,
},
["[DNT] Player Left Circle"] = {
362508,
},
["Cancel Fleet-Featherve"] = {
362509,
},
["[DNT] Enemy Entered Circle"] = {
362511,
},
["Lore Console - Buff - Area Trigger Visual"] = {
362512,
},
["Destruction Ramp Aura"] = {
362513,
},
["Hard Stop"] = {
362515,
362516,
},
["Kodah Overwhelmed"] = {
362517,
},
["[DNT] Ping Firim"] = {
362518,
},
["[DNT] Remove Feared"] = {
362526,
},
["[DNT] Exit ZM"] = {
362527,
},
["Disable Barrier - West"] = {
362528,
},
["Disable Barrier - South"] = {
362529,
},
["[DNT] Death Aura"] = {
362531,
},
["Primus Arrangement Locus Visual (DNT)"] = {
362533,
},
["Primus Arrangement Locus Gained - Player [DNT]"] = {
362536,
},
["Krav'rel to Azure Archives (DNT)"] = {
362544,
},
["Azure Archives to Camp Antonidas  (DNT)"] = {
362553,
},
["Progressive Power"] = {
362560,
},
["\"We are Leaving\" Exit Trigger"] = {
362561,
},
["Feather Flourish"] = {
362562,
362594,
},
["[DNT] Attuning"] = {
362563,
362564,
},
["Excessive Spittle"] = {
362572,
},
["[DNT] Fallen Mawsworn"] = {
362575,
},
["Bombing Run (DNT)"] = {
362577,
},
["Cosmetic - Stand, 0%"] = {
362578,
},
["[DNT] Progenitor Defense Orb"] = {
362580,
},
["[DNT] Progenitor Defense Bolt"] = {
362583,
},
["Coalescing Darkness"] = {
362585,
},
["[DNT] Opening Portal"] = {
362588,
},
["Kalthraz Fortress to Azure Archives (DNT)"] = {
362589,
},
["Echoes of Stratholme"] = {
362593,
362609,
362764,
362765,
362767,
364034,
364036,
364037,
364072,
},
["Poc Speed Increase"] = {
362600,
},
["Use Creation Catalyst"] = {
362606,
},
["Interior Locus Formation Gained - Player [DNT]"] = {
362607,
},
["Locus Shift"] = {
362608,
362642,
362648,
362676,
362677,
362678,
362679,
362680,
363385,
363474,
363507,
364413,
366839,
367289,
},
["Forerunning"] = {
362611,
363693,
368178,
},
["Greatsword of Forlorn Visions"] = {
362616,
},
["Ephemeral Proximity Mine"] = {
362619,
362959,
},
["World Boss"] = {
362621,
372891,
372892,
372893,
372894,
372895,
372896,
1298539,
1298541,
},
["Manifest Mote"] = {
362624,
},
["True Aura"] = {
362627,
364872,
364875,
},
["Revenger"] = {
362629,
},
["Kalecgos Fly over"] = {
362630,
},
["[DNT] Nesting Hawks Participation Aura"] = {
362632,
},
["[DNT] KC: Grant Talk Credit Exile"] = {
362635,
},
["[DNT] KC: Periodically Trigger KC"] = {
362636,
},
["Esurience"] = {
362637,
},
["Stolen Relic"] = {
362638,
},
["Summon Archetype of Satisfaction"] = {
362640,
},
["Teleport to Platform 1 (DNT)"] = {
362641,
},
["Teleport to Platform 2 (DNT)"] = {
362645,
},
["Secundus Arrangement Locus Gained - Player [DNT]"] = {
362646,
},
["Secundus Arrangement Locus Visual (DNT)"] = {
362647,
},
["Cosmic Leak"] = {
362650,
},
["Absorbing Cosmic Energy"] = {
362651,
},
["Intent"] = {
362652,
},
["Throw Leporid"] = {
362655,
},
["[DNT] Grab Bunny"] = {
362656,
},
["[DNT] Exile Name Change"] = {
362658,
},
["Alignment Shift"] = {
362659,
},
["[DNT] Energizing Aura"] = {
362660,
},
["Teleport to Platform 3 (DNT)"] = {
362662,
},
["Teleport to Platform 4 (DNT)"] = {
362663,
},
["Teleport to Platform 5 (DNT)"] = {
362664,
},
["Teleport to Platform 6 (DNT)"] = {
362665,
},
["Teleport to Starting Chamber (DNT)"] = {
362666,
},
["Tertius Arrangement Locus Gained - Player [DNT]"] = {
362667,
},
["Quartus Arrangement Locus Gained - Player [DNT]"] = {
362668,
},
["Quintus Arrangement Locus Gained - Player [DNT]"] = {
362669,
},
["Ultimus Arrangement Locus Gained - Player [DNT]"] = {
362670,
},
["Tertius Arrangement Locus Visual (DNT)"] = {
362671,
},
["[DNT] Flag Tracking Quest - Exile Name Change"] = {
362672,
},
["Quartus Arrangement Locus Visual (DNT)"] = {
362673,
},
["Quintus Arrangement Locus Visual (DNT)"] = {
362674,
},
["Ultimus Arrangement Locus Visual (DNT)"] = {
362675,
},
["Ride Progenitor Orb One  (DNT)"] = {
362686,
},
["Add Aura Stacks - Progenitor Power + 12 (DNT)"] = {
362687,
},
["Add Aura Stacks - Progenitor Power +8 (TAP LIST) [DNT]"] = {
362688,
},
["Add Aura Stacks - Progenitor Power +5 (TAP LIST) [DNT]"] = {
362689,
},
["Wormhole Fragments"] = {
362690,
362691,
362693,
},
["Interdimensional Wormhole"] = {
362692,
362733,
362734,
362760,
362762,
363167,
363168,
363169,
363170,
363599,
363601,
363602,
363604,
364307,
364387,
364388,
364389,
364390,
364669,
},
["Fungal Ephemera"] = {
362694,
},
["Ephemeral Haste"] = {
362695,
},
["Summon Summon Energy Orb [DNT]"] = {
362696,
},
["Missile: Summon Cosmic Energy Orb [DNT]"] = {
362697,
},
["Gladiator's Resolve"] = {
362699,
366220,
366221,
366236,
},
["Ping Orb [DNT]"] = {
362703,
},
["Add Aura Stacks - Progenitor Power + 1 (AOE) (DNT)"] = {
362704,
},
["[DND] Cancel Pet Upgrades - Mount"] = {
362707,
},
["Aggressive Coroutines"] = {
362708,
365520,
},
["Spectate"] = {
362709,
},
["Arcing Sweep"] = {
362710,
},
["[DND] Cancel Pet Upgrades - Aggressive Coroutines"] = {
362713,
},
["Spin Cycle"] = {
362715,
362716,
},
["[DNT] Phase: Exile Not Battling Devourers"] = {
362718,
},
["Ghost Visual Cosmetics"] = {
362719,
368977,
369016,
370833,
1310452,
},
["Spectate Previous"] = {
362720,
},
["Spectate Next"] = {
362722,
},
["Area Trigger: Cosmic Leak [DNT]"] = {
362724,
366265,
},
["Clashing Energies"] = {
362726,
},
["Wailing Demise"] = {
362727,
},
["Safe Fall Aura"] = {
362728,
},
["[PH] Reset Pet Upgrades - Action Set Trigger"] = {
362729,
},
["Interdimensional Wormhole B to A"] = {
362735,
363603,
},
["[DNT] Hungry Hawk Active Aura"] = {
362736,
},
["[DNT] Ping Wasps"] = {
362737,
},
["Pre-Prod Scene (DNT)"] = {
362742,
},
["[DNT] Ping: Pause Position"] = {
362745,
},
["Channel Fail"] = {
362747,
},
["Cosmic Elemental"] = {
362748,
},
["Regenerative Suspension"] = {
362751,
},
["See Azurathel at Stormsunder Crater"] = {
362752,
},
["Injured (DNT)"] = {
362755,
},
["Hasty Understanding"] = {
362757,
},
["Powerful Knowledge"] = {
362759,
369008,
},
["Interdimensional Wormhole A to B"] = {
362761,
363600,
},
["Soul Despawn Visual"] = {
362766,
413980,
},
["Tachyon Ejection"] = {
362768,
362769,
},
["Maniacal Resolve"] = {
362780,
},
["The Pocopoc Defense"] = {
362784,
362865,
},
["Language Verbal 2"] = {
362785,
362786,
},
["Colossal Aurelid Defeated"] = {
362787,
362788,
},
["Interact (Summon Pocopoc) [DNT]"] = {
362789,
},
["Language Glyphic 2"] = {
362790,
},
["Language Interface 1"] = {
362791,
},
["Language Interface 2"] = {
362792,
},
["[DNT] Use Lure AI Cast"] = {
362793,
},
["Central Beam"] = {
362794,
},
["[DNT] Sand Disturbance"] = {
362796,
},
["Cosmic Radiation"] = {
362797,
362798,
364977,
1224401,
1228367,
1228368,
1232894,
1232895,
1237775,
1237776,
1239403,
1260766,
1260771,
1260777,
1260779,
1260781,
1260786,
1260814,
},
["Glyph of Relocation"] = {
362801,
362802,
362803,
362833,
362834,
362835,
},
["Maw Blast"] = {
362804,
362807,
363486,
363519,
365901,
},
["Maw Blast Periodic (DNT)"] = {
362808,
},
["Poco-Snipe"] = {
362809,
362812,
363384,
363387,
365198,
},
["Hidden Key"] = {
362810,
362813,
362816,
},
["Poco-Blast"] = {
362811,
},
["Set Vignette Record Script Data (DNT)"] = {
362814,
},
["Credit - Ingress Phase Placed [DNT]"] = {
362815,
},
["Set Vignette Record (DNT)"] = {
362817,
},
["Poco-Boom!"] = {
362818,
363684,
},
["Muted"] = {
362820,
},
["Poco-Protect"] = {
362821,
},
["Channel from Player to Door Bunny (DNT)"] = {
362822,
},
["Unlocked 01"] = {
362823,
},
["Unlocked 02"] = {
362824,
},
["Unlocked 03"] = {
362825,
},
["Aura 01 [DNT]"] = {
362826,
},
["Aura 02 [DNT]"] = {
362827,
},
["Aura 03 [DNT]"] = {
362828,
},
["Teleport to Out of Vessel Chamber (DNT)"] = {
362829,
},
["Channel from Pocopoc to Vessel (DNT)"] = {
362830,
},
["Pocopoc Activates Vessel [DNT]"] = {
362831,
},
["Cancel Aura Stacks - Progenitor Power - 99 (DNT)"] = {
362832,
},
["Massive Bang"] = {
362836,
363527,
363531,
363533,
},
["Fracturing Rift Blasts"] = {
362838,
362839,
362840,
362842,
362846,
363631,
363691,
365615,
365617,
},
["Visual: Cosmic Leak [DNT]"] = {
362845,
},
["PvP Stats - Spec Stat Template - All Specs (Mage Tower Edition)"] = {
362847,
},
["Pocopoc Preview [DNT]"] = {
362848,
},
["Hyperlight Sparknova"] = {
362849,
362850,
363718,
363719,
370026,
},
["[DND] Override Spell - Spider Ability Rank 00"] = {
362852,
},
["[DNT] Ping: Comment"] = {
362854,
362856,
},
["Ambience Return (DNT)"] = {
362855,
},
["Echoes of Andorhal"] = {
362863,
362864,
363025,
363026,
},
["[DNT] Progenitor Energy Zap"] = {
362866,
},
["Mystic Sheen"] = {
362867,
},
["Exit (Fail) [DNT]"] = {
362869,
},
["[DNT] Ping Birds"] = {
362871,
384728,
432665,
1225002,
1236698,
},
["[DNT] Unstable Progenitor Energy"] = {
362872,
},
["Temporal Compression"] = {
362874,
362877,
},
["Can Have Elder Ara Guardian Outside Provis Esper [DNT]"] = {
362875,
},
["Ping Elder Ara Guardian [DNT]"] = {
362886,
},
["Oracle Missile (DNT)"] = {
362889,
},
["[DND] Override Spell - snail Ability Rank 00"] = {
362896,
},
["Portal of the Primus"] = {
362901,
},
["Open Catalyst Wards Door [DNT]"] = {
362902,
},
["Travel to the Ring of Fates"] = {
362903,
},
["Curator 100 Energy Check"] = {
362906,
},
["Curator Energy Bar"] = {
362907,
},
["Hyperlight Curator Cosmetic"] = {
362908,
364027,
},
["Summon Shambler"] = {
362917,
},
["Cancel Anima Wyrm Master"] = {
362925,
},
["Despawn All Summons [DNT]"] = {
362927,
},
["Start RTC: Boss Arrives [DNT]"] = {
362929,
},
["End RTC: Boss Arrives [DNT]"] = {
362930,
},
["Pocopoc's Escape"] = {
362933,
362954,
},
["Hyperlight Curators"] = {
362937,
362949,
363252,
363576,
363595,
},
["[DND] Override Spell - Beetle Ability Rank 00"] = {
362938,
},
["Thorned Spine"] = {
362939,
},
["Is On Peak [DNT]"] = {
362950,
},
["[DND] Override Spell - Elemental Ability Rank 00"] = {
362953,
},
["Hidden from Sight"] = {
362956,
},
["[DNT] Carry Orb through Barrier"] = {
362958,
},
["Regeneration of the Infinite"] = {
362961,
},
["[DNT] Ping local Enemies"] = {
362964,
1232604,
1233421,
},
["Carrying Cosmic Orb"] = {
362966,
},
["Blocker: Can Get Credit [DNT]"] = {
362967,
},
["Turn-In Orb [DNT]"] = {
362968,
363007,
},
["Lightning Pools Visual"] = {
362971,
},
["Trigger Scene"] = {
362972,
362981,
364618,
364969,
},
["Wyrm Tracking"] = {
362974,
},
["Pelagos Tracking"] = {
362975,
},
["Mastery: Giantkiller"] = {
362980,
},
["Paralyzed!"] = {
362983,
},
["Crush of the Infinite"] = {
362984,
362985,
362992,
},
["[DND] Supportive Coroutine Engaged"] = {
362987,
},
["Restorative Light"] = {
362990,
362991,
},
["Supportive Coroutines Engaged"] = {
362993,
},
["[DND] Power Bar  - Aura - Supportive Coroutine"] = {
362996,
},
["Summon Orb [DNT]"] = {
362997,
367251,
},
["[DND] Cancel Pet Upgrades - Supportive Coroutine"] = {
362998,
},
["Oracle Missile To Ground (DNT)"] = {
362999,
},
["Ping Corpses [DNT]"] = {
363001,
},
["Oracle Awakens (DNT)"] = {
363002,
},
["Paralysis Immunity"] = {
363003,
},
["[DNT] Delay for Immunity"] = {
363004,
},
["Kill Credit: Done!"] = {
363008,
},
["Drinking Progenitor Potion"] = {
363010,
},
["Dropping Stuff [DNT]"] = {
363012,
},
["Infinite Excess"] = {
363013,
},
["Approach Relic"] = {
363014,
},
["Wasps Everywhere [DNT]"] = {
363015,
},
["Ground Opens Up [DNT]"] = {
363016,
},
["Progenitor Drip [DNT]"] = {
363017,
},
["Necrotic Claws"] = {
363019,
363020,
364329,
365437,
365438,
},
["Return to Kingsmourne"] = {
363021,
363022,
},
["Shade Despawn Ceremony"] = {
363023,
},
["Necrotic Detonation"] = {
363024,
},
["Decipher Relic"] = {
363034,
363139,
363258,
363575,
363594,
363961,
365577,
367711,
},
["Tethos Summon [DNT]"] = {
363035,
},
["Ephemeral Zeal"] = {
363036,
363037,
363100,
363111,
},
["Making Keystone"] = {
363038,
},
["Trigger Next Phase"] = {
363039,
443486,
},
["Fallen Brew"] = {
363041,
},
["Tangled Ward"] = {
363042,
364354,
},
["Creation Catalyst Minigame Tracking Aura"] = {
363043,
},
["Making Keystone Failed"] = {
363050,
},
["Press Tile A"] = {
363051,
},
["Press Tile B"] = {
363052,
},
["Press Tile C"] = {
363053,
},
["Press Tile D"] = {
363054,
},
["Press Tile E"] = {
363055,
},
["Press Tile F"] = {
363056,
},
["Trigger Remove Tile A"] = {
363059,
},
["Trigger Remove Tile B"] = {
363060,
},
["Trigger Remove Tile C"] = {
363061,
},
["Trigger Remove Tile D"] = {
363062,
},
["Trigger Remove Tile E"] = {
363063,
},
["Trigger Remove Tile F"] = {
363065,
},
["Remove a Stack of Creation Catalyst Minigame Tracking Aura"] = {
363067,
},
["Pressing"] = {
363070,
367027,
367030,
367031,
367032,
},
["[DNT] AIcast Start Q4 Convo"] = {
363072,
},
["Mobility Counter"] = {
363074,
},
["Defensive Counter"] = {
363076,
},
["[DNT] Spells Equipped Counter - Utility"] = {
363078,
},
["[DNT] Dragonsmeet to Emerald Gardens"] = {
363083,
},
["Lightless Tormentor"] = {
363086,
},
["Add Aura Stacks - Progenitor Power +1 (TAP LIST) [DNT]"] = {
363087,
},
["Cosmic Shift"] = {
363088,
363090,
369005,
},
["Ride Scorxia"] = {
363089,
},
["Player Kill"] = {
363091,
},
["Summon Scorxia"] = {
363097,
},
["Flashback: Counter Attack"] = {
363098,
},
["Ephemereal Zeal"] = {
363101,
},
["Nascence Attendant Ride (DNT)"] = {
363102,
363103,
},
["Airship"] = {
363104,
428758,
431964,
431965,
436030,
436114,
446187,
446546,
449772,
449790,
449791,
450457,
453376,
453847,
453849,
454344,
455589,
460140,
460142,
460221,
460222,
},
["Nascence Attendant Ride Cancel (DNT)"] = {
363105,
},
["Celestial Terminator"] = {
363108,
363109,
363110,
},
["Genesis Supernova"] = {
363112,
363114,
},
["Kbato"] = {
363113,
363918,
},
["Unstable Matter Field"] = {
363115,
365563,
371168,
},
["Gladiator's Fastidious Resolve"] = {
363117,
},
["Primordial Exhaust"] = {
363118,
363119,
},
["Gladiator's Echoing Resolve"] = {
363121,
},
["Devourer Fissure"] = {
363122,
},
["[DNT] Check for Paralyzed"] = {
363127,
},
["Nuked"] = {
363131,
364945,
},
["Colossal Ebonclaw Mawrat"] = {
363136,
},
["Stage 1 Complete"] = {
363137,
},
["The Dead Scar"] = {
363138,
363140,
363180,
363187,
363188,
363189,
363190,
363192,
363193,
363196,
},
["Xy'mox 100 Energy Check"] = {
363141,
},
["Approach Relic 1"] = {
363142,
},
["Light Dilation"] = {
363143,
},
["Medium Dilation"] = {
363144,
},
["Heavy Dilation"] = {
363145,
},
["Stormsunder Crater Flashback"] = {
363146,
},
["Test Flail attack"] = {
363147,
},
["Containment Sphere"] = {
363148,
363155,
},
["Summon Progenitor Orb"] = {
363149,
363150,
},
["Checking Orb [DNT]"] = {
363151,
},
["Checking Orb (Return) [DNT]"] = {
363156,
},
["Cosmic Energy Visual (DNT)"] = {
363157,
},
["Ride Orb Interaction (DNT)"] = {
363160,
},
["Ejected from Progenitor Orb (DNT)"] = {
363161,
},
["Ride Progenitor Orb 2 (DNT)"] = {
363162,
},
["[DNT] Apply Customization"] = {
363163,
},
["Sphere Jump 1"] = {
363166,
},
["Sphere Jump Master"] = {
363171,
},
["Mechanism of Oblivion"] = {
363174,
},
["Call of Oblivion"] = {
363175,
},
["Maw Shade Emerge"] = {
363176,
},
["Colossal Umbrahide Mawrat"] = {
363178,
},
["Avenger (Empowered)"] = {
363181,
},
["Aura of Carrion"] = {
363184,
},
["Claustrophobic (Empowered)"] = {
363185,
},
["Aura of Shadows"] = {
363191,
363228,
},
["Cry of the Damned Ramp"] = {
363197,
},
["Reinforced: Commanding (Empowered)"] = {
363202,
},
["Reinforced: Doom Conduits (Empowered)"] = {
363206,
},
["Backup (Empowered)"] = {
363208,
},
["Hardened (Empowered)"] = {
363212,
},
["Reinforced: Follower of Klontzas (Empowered)"] = {
363215,
},
["Lockdown (Empowered)"] = {
363218,
},
["Raging (Empowered)"] = {
363219,
},
["Set Floor Layout Intermission"] = {
363221,
},
["Reinforced: Reflective (Empowered)"] = {
363224,
},
["Supernatural Power (Empowered)"] = {
363226,
},
["Thanatophobia (Empowered)"] = {
363227,
},
["Horrifying Shadows"] = {
363232,
363235,
},
["[DNT] Set Values"] = {
363234,
},
["Tricks and Traps (Empowered)"] = {
363237,
},
["Twisted Magic (Empowered)"] = {
363238,
},
["Twisted Strength (Empowered)"] = {
363240,
},
["Reinforced: Unstoppable (Empowered)"] = {
363244,
},
["Unstoppable (Empowered)"] = {
363247,
},
["Volatile Doom (Empowered)"] = {
363248,
},
["Vombackpack"] = {
363255,
},
["Summon Saezurah"] = {
363260,
363261,
},
["Summon Firim"] = {
363262,
363263,
},
["Broken Shore Scene [DNT]"] = {
363268,
},
["Timeport to Broken Shore"] = {
363271,
},
["Timeport to Temporal Conflux"] = {
363277,
},
["Timeport to Azmerloth"] = {
363280,
},
["Dispelling Corruption"] = {
363283,
363284,
},
["[DNT] Low Progenitor Energy"] = {
363286,
},
["Spectators"] = {
363287,
},
["Channel Pocopoc to Nascence Attendant Vehicle (DNT)"] = {
363288,
},
["Attendant Vehicle Found - Ping Pocopoc (DNT)"] = {
363289,
},
["Within Circle"] = {
363290,
},
["On 1st Platform (DNT)"] = {
363291,
},
["Cancel On Third Platform (DNT)"] = {
363292,
},
["Rock Smasher"] = {
363293,
363294,
},
["Ping Rubble - Locus Shift  (DNT)"] = {
363295,
},
["Timeport to Gnoll Wars"] = {
363296,
},
["Colossal Soulshredder Mawrat"] = {
363297,
},
["Constellar"] = {
363298,
363629,
363869,
363870,
363871,
365277,
365282,
365286,
365552,
367273,
},
["Eternity Engine"] = {
363300,
363340,
363407,
363954,
368046,
368146,
368540,
368542,
368965,
},
["Wrangling"] = {
363307,
365846,
417358,
},
["[DNT] Remove Aura"] = {
363308,
1222870,
1293796,
},
["[DNT] Cancel Summons and Debuffs"] = {
363309,
},
["Mysterious Sigil"] = {
363311,
363345,
363347,
363348,
},
["Roped Bird [DNT]"] = {
363314,
},
["[DNT] Console 1 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363316,
},
["Credit - Ingress Fragment 1 Acquired  [DNT]"] = {
363317,
},
["Credit - Ingress Fragment 2 Acquired  [DNT]"] = {
363318,
},
["Credit - Ingress Fragment 3 Acquired  [DNT]"] = {
363319,
},
["[DNT] Console 1 - Cypher No Longer Detected - Reopen Console"] = {
363320,
},
["Ping Rubble - Transport Symbol  (DNT)"] = {
363321,
},
["Ping Rubble - Ingress Phrase  (DNT)"] = {
363322,
},
["Cypher Active"] = {
363326,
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
363429,
363430,
364311,
},
["Unbreaking Grasp"] = {
363332,
370718,
},
["Creature"] = {
363335,
},
["Boon of Azeroth"] = {
363337,
363338,
363339,
},
["[DNT] Console 2 - Is Deactivated - Set Auto Reopen Console Timer"] = {
363341,
},
["[DNT] Console 2 - Cypher No Longer Detected - Reopen Console"] = {
363342,
},
["Dapper Pocopoc"] = {
363346,
366698,
},
["Shadowrush"] = {
363353,
389652,
389655,
},
["Boon of Azeroth Trigger"] = {
363354,
},
["Protoform Disalignment"] = {
363356,
},
["Conjure Protoform Schematic"] = {
363357,
},
["[DNT] Console 1 - Cypher Detected - Inform Master Controller"] = {
363358,
},
["[DNT] Console 2 - Cypher Detected - Inform Master Controller"] = {
363359,
},
["Challenge Completed"] = {
363360,
363361,
363362,
363363,
363364,
363365,
363367,
363368,
363369,
363370,
363371,
363372,
},
["Vacuuming"] = {
363374,
},
["Guardian Passenger"] = {
363376,
364273,
},
["[DNT] High Progenitor Energy"] = {
363378,
},
["Temporal Acceleration"] = {
363379,
383418,
396195,
396204,
417581,
467768,
1230571,
},
["[DND] Cancel Auras"] = {
363380,
},
["Conjure Protolife Schematic"] = {
363382,
},
["Defensive Mode"] = {
363392,
},
["Convert Schematic"] = {
363393,
},
["Crashendo"] = {
363394,
},
["Discordant Slam"] = {
363396,
},
["[DNT] Teleporter"] = {
363398,
},
["Progenitor Forges"] = {
363404,
},
["Arctic Assault"] = {
363411,
364383,
364384,
456230,
},
["Forerunner Rings"] = {
363412,
364393,
364394,
364395,
364465,
365467,
365593,
365603,
365607,
},
["Genesis Rings"] = {
363413,
363418,
363419,
363520,
363662,
364385,
364604,
365468,
365606,
365609,
365610,
365618,
365619,
365711,
366754,
368892,
},
["Fractal Shell"] = {
363414,
364229,
368671,
},
["Fractal Energy"] = {
363415,
363416,
},
["[DNT] Death Ping Boss"] = {
363417,
376731,
},
["[DNT] I Know Console 1 is Deactivated"] = {
363421,
},
["[DNT] I Know Wall Is Active"] = {
363422,
},
["[DNT] Energy Wall - Maintain Area Trigger for Active Wall Gossip"] = {
363423,
},
["[DNT] I Know Console 2 is Deactivated"] = {
363424,
},
["A Simple Task"] = {
363425,
},
["Extinguished Candle"] = {
363427,
},
["Ephemera Beam"] = {
363431,
363514,
363515,
363516,
},
["Checking Golden Orb [DNT]"] = {
363432,
},
["Temporal Interference"] = {
363434,
},
["Summon Vespoid"] = {
363436,
},
["Checking Golden Orb (Return) [DNT]"] = {
363437,
},
["Poc Hat"] = {
363442,
},
["Trigger Backup Stage Test"] = {
363444,
},
["Poc Test"] = {
363445,
},
["Timeport to War of Shifting Sands"] = {
363446,
},
["Covered in Wasps"] = {
363450,
363452,
363454,
363459,
363461,
363473,
},
["Protolife Forge"] = {
363451,
},
["Timeport to Troll Wars"] = {
363453,
},
["Timeport to Pandaren Revolution"] = {
363455,
},
["Jump Disable"] = {
363456,
},
["Teleport: Wall Boss"] = {
363457,
},
["Timeport to The Black Empire"] = {
363458,
},
["Teleport: Dausegne"] = {
363460,
},
["[DNT] Progenitor Energy Sensor"] = {
363462,
},
["Teleport: Death Council"] = {
363463,
},
["Teleport: Lihuvim"] = {
363464,
},
["Teleport: Skolex"] = {
363465,
},
["Small Core"] = {
363467,
363468,
},
["Living Shadow"] = {
363469,
363574,
363578,
368101,
373381,
373383,
373384,
1221230,
},
["Missile Delayed AoE Test"] = {
363470,
363472,
},
["Dominated Core"] = {
363476,
363551,
363553,
365632,
},
["Teleport: Artificer Xy'mox"] = {
363477,
},
["Gladiator's Resonator"] = {
363481,
363489,
363491,
370037,
},
["Grab the Reins"] = {
363482,
363487,
363488,
363511,
366652,
368703,
368704,
},
["The Cartel Elite"] = {
363485,
},
["Teleport: Halondrus"] = {
363493,
},
["Til Dawn"] = {
363494,
},
["Ephemeral Incarnation"] = {
363495,
},
["Architect's Aligner"] = {
363496,
363789,
363793,
},
["Umbral Infusion"] = {
363497,
},
["Sickle of the Lion"] = {
363498,
363830,
},
["Teleport: Anduin"] = {
363499,
},
["Fiery Rush"] = {
363500,
363508,
364476,
365199,
383634,
383637,
424343,
},
["Teleport: Zovaal"] = {
363501,
},
["Teleport: Dreadlords"] = {
363504,
},
["Teleport: Rygelon"] = {
363505,
},
["Interior Locus Arrangement"] = {
363509,
},
["Mastery: Life-Binder"] = {
363510,
},
["Unstable Matter"] = {
363517,
363518,
365278,
366160,
366607,
368492,
},
["Light Barrier"] = {
363521,
443502,
1243968,
1243970,
1244014,
1304443,
},
["Gladiator's Eternal Aegis"] = {
363522,
},
["Cursed Creation"] = {
363525,
},
["Hate Slam"] = {
363526,
363536,
},
["Set All Pylons Dominated"] = {
363528,
},
["[DNT] Spike Ball Area Trigger"] = {
363529,
},
["Flattened"] = {
363530,
441011,
},
["Gladiator's Devouring Malediction"] = {
363532,
363581,
367746,
},
["Protoform Radiance"] = {
363537,
363538,
},
["Pain Wave"] = {
363539,
},
["Empowered Bulwark"] = {
363540,
363541,
411378,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian"] = {
363546,
369273,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 2"] = {
363547,
369272,
},
["[DND] Upgrades - Talent - Cooldown reduction - Guardian 3"] = {
363548,
369271,
},
["[DND] Ability 2 Aura"] = {
363549,
},
["Console 01 Activated"] = {
363550,
},
["Console 02 Activated"] = {
363552,
},
["Console 03 Activated"] = {
363554,
},
["Console 04 Activated"] = {
363555,
},
["Turn Off Consoles"] = {
363556,
},
["The Lion's Roar"] = {
363557,
363572,
},
["[DNT] Pretend Dead (Emerge Anim)"] = {
363559,
},
["Harvest Time"] = {
363560,
363885,
363887,
364173,
364392,
367954,
},
["Sympathy"] = {
363566,
},
["Deflect"] = {
363567,
},
["Troll"] = {
363568,
},
["[DND] Guardian Driver Enter"] = {
363570,
369491,
},
["[DNT] Blocked Chest Visual"] = {
363571,
367553,
},
["Xy Decipherers"] = {
363573,
363596,
},
["Jailer Moves Out Troops (DNT)"] = {
363577,
},
["[DND] Ability 3 Aura"] = {
363579,
},
["Discordant Backlash"] = {
363580,
},
["We Are Leaving"] = {
363583,
363585,
},
["Progenitor Teleporter"] = {
363584,
},
["Emergency Barrier"] = {
363586,
},
["[DNT] Broker X - Maintain Area Trigger for Enter Cave/Area One Liner"] = {
363588,
},
["Endless Rune Waltz"] = {
363590,
364197,
364399,
366008,
},
["Grudge Match"] = {
363591,
364667,
364668,
},
["Tornado Trigger"] = {
363592,
364234,
364235,
364238,
364555,
364556,
},
["Unstable Antimatter"] = {
363593,
363597,
363598,
365279,
},
["Console Activated"] = {
363605,
},
["Open Window: Explorer- Zip Line [DNT]"] = {
363606,
},
["Domination Bolt"] = {
363607,
},
["Cosmic Mote"] = {
363612,
364337,
364338,
364564,
364566,
364586,
364599,
369695,
},
["Summon Lightforged Ruinstrider"] = {
363613,
},
["[DNT] Initialize Customization"] = {
363614,
},
["Construction Done [DNT]"] = {
363615,
},
["[DNT] Random Glyph A"] = {
363616,
},
["Spawn Core - Small"] = {
363618,
363623,
365233,
},
["Zip Line Beam"] = {
363619,
},
["[DNT] Ping Vfx Bunny"] = {
363620,
},
["[DNT] Cancel Random Glyph Aura"] = {
363621,
},
["[DNT] Random Glyph B"] = {
363624,
},
["[DNT] Random Glyph C"] = {
363625,
},
["[DNT] Random Glyph D"] = {
363626,
},
["[DNT] Random Glyph E"] = {
363627,
},
["[DNT] Random Glyph F"] = {
363628,
},
["Assume Shape"] = {
363635,
363636,
363637,
363993,
366936,
},
["Ancient Translocatior"] = {
363638,
},
["Fracturing Rift Blast"] = {
363639,
363643,
363651,
363692,
363694,
363695,
},
["Large Core"] = {
363640,
363649,
},
["Rift Blast Lockout Aura"] = {
363641,
},
["Update Configuration"] = {
363642,
},
["Spawn Core - Large"] = {
363645,
363647,
},
["Jailer's Attack on Zerith Mortis (DNT)"] = {
363654,
},
["Cypher Attunement"] = {
363655,
},
["Torment Mind"] = {
363656,
366971,
},
["Spawn Core - Unstable"] = {
363657,
363659,
367200,
},
["[DNT] Automa Nudged"] = {
363661,
},
["Killing Frenzy"] = {
363665,
363760,
364492,
},
["Focused Trickery"] = {
363666,
364491,
},
["Mad Bombardier"] = {
363667,
363805,
364490,
},
["Stormspirit"] = {
363668,
364473,
},
["Interact (Summon Zip Line Bunny) [DNT]"] = {
363670,
},
["Fireheart"] = {
363671,
364472,
364523,
460942,
},
["Heal the Soul"] = {
363672,
364470,
366779,
366780,
369064,
},
["Dawn Will Come"] = {
363674,
364306,
364468,
364851,
},
["Glorious Purpose"] = {
363675,
364304,
364305,
},
["Deconstructing Energy"] = {
363676,
363795,
},
["Deconstructing Blast"] = {
363681,
},
["Arcane Lucidity"] = {
363682,
363683,
363685,
364539,
},
["Slime Slam"] = {
363686,
363764,
413923,
413934,
464285,
464336,
},
["Drop Treasure [DNT]"] = {
363700,
},
["Patient Bufonid"] = {
363701,
365061,
},
["Prototype Leaper"] = {
363703,
365062,
},
["Dropped Treasure"] = {
363705,
},
["Russet Bufonid"] = {
363706,
365063,
},
["Tormented Design"] = {
363707,
363711,
363712,
363714,
},
["Fel Invigoration"] = {
363713,
},
["Sudden Storm"] = {
363716,
},
["Catalyst Wards Overcharge"] = {
363717,
},
["Kill Credit: Turn In Chest"] = {
363721,
},
["Turn-In Treasure Chest [DNT]"] = {
363722,
},
["Looping Torment"] = {
363725,
363726,
},
["Divine Conversation"] = {
363727,
},
["Linked Essence"] = {
363728,
365337,
365339,
},
["Tea of the Grand Upwelling"] = {
363733,
},
["Primordial Potential"] = {
363734,
363911,
368686,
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
["Cosmic Alacrity"] = {
363739,
363741,
},
["Modify PE Timer [DNT]"] = {
363742,
},
["Conjured Stormling"] = {
363750,
373546,
},
["Modify PE Progress [DNT]"] = {
363751,
},
["Materializing"] = {
363753,
473504,
1272301,
},
["Channel: Lightning Storm [DNT]"] = {
363756,
386112,
419615,
},
["Channel: Water Orb [DNT]"] = {
363761,
},
["[DNT] Teleport Corpses"] = {
363762,
363763,
365863,
},
["Undercurrents"] = {
363768,
363769,
363770,
},
["Wild Gusts"] = {
363775,
363778,
},
["[DNT] Ongoing Boss"] = {
363776,
},
["[DNT] Ping Wave Controller Boss"] = {
363777,
},
["Carving Ray"] = {
363780,
},
["Primalist Amplifier - Storm"] = {
363781,
},
["Empowering the Storm"] = {
363783,
},
["[DND] Cypher Console Decal - Verbal 2"] = {
363784,
},
["Enslave the Storm"] = {
363785,
},
["Storm Missile"] = {
363787,
},
["Pocopoc Interact"] = {
363790,
},
["Area Trigger: Tornado [DNT]"] = {
363791,
},
["Order: Destruction"] = {
363797,
},
["[DNT] Elder Ara Missile"] = {
363798,
363807,
},
["Dominated Hearthstone"] = {
363799,
},
["[DNT] Reforging RP"] = {
363801,
},
["Ephemeral Blossom"] = {
363813,
},
["Bulging Root"] = {
363816,
365553,
372552,
},
["Infernal Heat"] = {
363817,
},
["[DNT] Override Trigger"] = {
363820,
},
["Bulging Root Beam"] = {
363822,
},
["Open the Waystone"] = {
363824,
363825,
367326,
},
["[DNT] Kill Credit: Open Ancient Waystone"] = {
363826,
},
["[DNT] Ping Rare"] = {
363828,
},
["Bleeding Soul"] = {
363831,
},
["Ripened Laborer"] = {
363836,
363838,
},
["Dredger Despawn"] = {
363841,
},
["Carrying Artifact"] = {
363845,
411075,
411077,
},
["Player Tester [DNT]"] = {
363846,
363847,
},
["Despawn Demons [DNT]"] = {
363848,
},
["Demon Tester [DNT]"] = {
363849,
363850,
},
["Invasion!"] = {
363851,
363852,
363853,
363854,
363855,
363856,
},
["Firim Stand [DNT]"] = {
363857,
},
["Visual: Shaper Interacting with Orb [DNT]"] = {
363860,
},
["Ephemeral Cloud"] = {
363861,
},
["Cancel - Carry Orb (DNT)"] = {
363864,
},
["Primus Arrangement Locus"] = {
363867,
},
["Extracted"] = {
363868,
},
["Summon Excavator"] = {
363874,
363875,
},
["Automa Excavator"] = {
363877,
363878,
},
["Echoing Slam"] = {
363879,
363884,
363934,
},
["Analyze Offenses"] = {
363888,
},
["Analyzed"] = {
363891,
},
["Archetype of Discovery"] = {
363894,
},
["Summon Bolvar"] = {
363901,
363902,
363903,
363904,
},
["Solo Shuffle"] = {
363905,
363908,
369691,
392133,
392794,
392795,
392796,
},
["[DND] Cypher Console Decal - Interface 2"] = {
363909,
},
["ride"] = {
363910,
},
["Pile On"] = {
363913,
363917,
364553,
366769,
},
["Summon Firim Taxi"] = {
363914,
},
["Obsidian Scales"] = {
363916,
},
["[DND] Cypher Console Decal - Glyphic 2"] = {
363921,
},
["Primordial Power"] = {
363924,
368685,
1272937,
1272950,
},
["Treasure Hunt"] = {
363925,
},
["[DND] Upgrades - Talent - Cooldown reduction"] = {
363929,
369456,
},
["Reverberating Detonation"] = {
363938,
},
["Past Self"] = {
363940,
371803,
371869,
419430,
470785,
471109,
},
["[PH] Pocopoc Zone Ability Skill"] = {
363942,
},
["Manifested Twilight"] = {
363943,
},
["[DNT] Orb of Transference"] = {
363946,
},
["Immortal Technique"] = {
363949,
364557,
364676,
},
["Avatar of Destruction"] = {
363950,
387159,
456975,
1245089,
},
["Malicious Imp-Pact"] = {
363951,
364198,
},
["Persecution"] = {
363952,
366545,
366558,
},
["Calamitous Crescendo"] = {
363953,
364320,
364322,
},
["Sphere Jump 2"] = {
363956,
},
["Sphere Jump 3"] = {
363957,
},
["Approach Relic Master"] = {
363958,
},
["Approach Relic 2"] = {
363959,
},
["Approach Relic 3"] = {
363960,
},
["Crystalline Aegis"] = {
363962,
},
["Crystalline Protection"] = {
363963,
},
["Terraform"] = {
363967,
363974,
363980,
364048,
364051,
1239789,
1239797,
1250081,
1250091,
},
["Open Trapdoor"] = {
363969,
374055,
374056,
},
["Terraform Bolt"] = {
363975,
363979,
364050,
},
["Close Trapdoor"] = {
363978,
},
["SmokeTest - DO NOT TOUCH - Area Trigger Mastery Aura"] = {
363987,
},
["Cosmic Aura [DNT]"] = {
363988,
},
["Summon Ebyssian"] = {
363990,
363991,
364223,
364224,
377919,
377943,
},
["Cancel Stellagosa"] = {
363992,
},
["Blessed Soul"] = {
363995,
},
["Dreadful Pulse"] = {
363999,
364009,
},
["Outburst"] = {
364002,
364010,
364639,
364641,
365646,
422964,
422970,
},
["Cancel Hole Light"] = {
364003,
},
["Seeing Red"] = {
364006,
386486,
1242502,
1266492,
1315375,
},
["Hyperlight Reinforcements"] = {
364008,
364016,
364017,
364018,
364019,
364021,
364046,
364047,
364049,
364052,
364976,
369626,
},
["[DND] Upgrades - Talent - Cooldown reduction 2"] = {
364011,
369457,
},
["[DND] Upgrades - Talent - Cooldown reduction 3"] = {
364012,
369458,
},
["Foundry Shift"] = {
364013,
},
["Channel: Earth Spikes [DNT]"] = {
364022,
375412,
419617,
},
["Channel: Lava Ball [DNT]"] = {
364026,
},
["Wounded Soul"] = {
364029,
},
["Channel: Fire Pillar [DNT]"] = {
364032,
376295,
},
["Hyperlight Ascension"] = {
364039,
364040,
367509,
},
["Fire Pillar"] = {
364041,
408611,
408614,
408616,
408619,
},
["Aliothe"] = {
364042,
},
["[DNT] Stay Awhile RP"] = {
364053,
381277,
385931,
},
["Ephemeral Residue"] = {
364059,
},
["[DNT] First Conversation"] = {
364065,
},
["[DNT] Third Conversation"] = {
364066,
},
["[DNT] Second Conversation"] = {
364070,
},
["Degenerate"] = {
364073,
364092,
369668,
},
["Stasis Feedback"] = {
364074,
374633,
},
["Channel Temporal Orb [DNT]"] = {
364076,
364077,
370362,
},
["Summon Cindrethresh"] = {
364078,
364079,
},
["[DNT] On Approach Conversation"] = {
364080,
},
["Ping Fordragons"] = {
364083,
},
["Potent Thistle Tea Concentrate"] = {
364085,
},
["Strip Advantage"] = {
364086,
364355,
},
["Cosmic Boom"] = {
364087,
364467,
},
["Spirit of the Elusive Mark"] = {
364088,
},
["Draven Stomp"] = {
364091,
368211,
},
["Degeneration Beam"] = {
364096,
},
["Evasive Footwraps"] = {
364097,
},
["Channel: Carry Supplies (Sack01/02 + Crate01/02) [DNT]"] = {
364100,
},
["Channel: Carry Sack (Sack01/02) [DNT]"] = {
364102,
},
["Channel: Carry Crate (Crate01/02) [DNT]"] = {
364103,
364352,
366378,
},
["[DNT] Geyser Trigger"] = {
364104,
},
["Printing"] = {
364109,
364110,
},
["Shatter Sphere"] = {
364111,
364114,
},
["Printer Triggers"] = {
364112,
364113,
},
["Channel: Water [DNT]"] = {
364115,
},
["Channel: Storm [DNT]"] = {
364116,
},
["Channel: Lava [DNT]"] = {
364117,
},
["Channel: Fire [DNT]"] = {
364118,
1298177,
},
["Channel: Earth [DNT]"] = {
364119,
407938,
},
["Lords of Dread"] = {
364120,
364123,
},
["Channel: Earth to Target [DNT]"] = {
364121,
},
["Channel: Fire to Target [DNT]"] = {
364122,
421149,
},
["Channel: Lava to Target [DNT]"] = {
364124,
372714,
376855,
392906,
392967,
436627,
452570,
},
["Channel: Storm to Target [DNT]"] = {
364126,
},
["Channel: Water to Target [DNT]"] = {
364127,
371654,
},
["Channel: Water from Target [DNT]"] = {
364128,
},
["Channel: Storm from Target [DNT]"] = {
364129,
},
["Channel: Lava from Target [DNT]"] = {
364130,
},
["Channel: Fire from Target [DNT]"] = {
364131,
},
["Channel: Earth from Target [DNT]"] = {
364132,
},
["Channel: Eat From Bowl [DNT]"] = {
364135,
},
["[DNT] Geyser Bunny Spawn"] = {
364136,
},
["Cosmetic - Eat/Drink (Trigger Emote) (ANIM KIT)"] = {
364137,
},
["Channel: Eat From Bowl (SitGround) [DNT]"] = {
364139,
},
["Channel: Eat From Bowl (SitChairHigh) [DNT]"] = {
364140,
},
["Locate Genesis Mote"] = {
364141,
364143,
},
["Channel: Drink Bottle [DNT]"] = {
364145,
},
["Channel: Drink Bottle (SitGround) [DNT]"] = {
364146,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 2"] = {
364148,
},
["Channel: Drink Bottle (SitChairHigh) [DNT]"] = {
364149,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 3"] = {
364150,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 4"] = {
364151,
},
["Channel: Show-Off (Fire) [DNT]"] = {
364153,
1237854,
},
["Catalyze Mote"] = {
364154,
364191,
},
["Death's Rest"] = {
364157,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 1"] = {
364158,
},
["[DND] Upgrades - Talent - Verbal 2 - Muted Jiro - Rank 1"] = {
364160,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 1"] = {
364166,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 2"] = {
364168,
},
["[DND] Upgrades - Talent - Interface 1 - Increase Energy Cap - Rank 3"] = {
364169,
},
["Unstable Genesis Mote"] = {
364170,
},
["Enchanted Acid Burn"] = {
364171,
},
["Channel: Show-Off (Lava) [DNT]"] = {
364172,
},
["Summon Ambystan Darter"] = {
364174,
},
["Summon Fierce Scarabid"] = {
364176,
},
["Channel: Show-Off (Earth) [DNT]"] = {
364177,
},
["Summon Violent Poultrid"] = {
364178,
},
["Channel: Show-Off (Storm) [DNT]"] = {
364179,
376174,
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
["Channel: Show-Off (Water) [DNT]"] = {
364188,
},
["[DNT] Door FX"] = {
364192,
369738,
369742,
369743,
411652,
},
["Summon Prototickles"] = {
364193,
},
["Little Ko"] = {
364195,
375910,
384679,
},
["Channel: Read Scroll [DNT]"] = {
364199,
},
["Channel: Read Scroll (SitGround) [DNT]"] = {
364200,
1277280,
},
["Channel: Read Scroll (SitChairHigh) [DNT]"] = {
364201,
},
["Ping Self and Summons 1 [DNT]"] = {
364202,
},
["Channel: Scroll Ritual (Water) [DNT]"] = {
364203,
},
["Crashing Roots"] = {
364210,
364215,
},
["[DNT] Teleport Inside Storeroom (Quest)"] = {
364211,
},
["Channel: Scroll Ritual (Earth) [DNT]"] = {
364218,
},
["Deconstructing Strike"] = {
364219,
},
["Channel: Scroll Ritual (Fire) [DNT]"] = {
364220,
419618,
},
["Channel: Scroll Ritual (Lava) [DNT]"] = {
364221,
},
["Channel: Scroll Ritual (Storm) [DNT]"] = {
364222,
},
["Cancel Ebyssian"] = {
364225,
},
["Strength of the Herd"] = {
364230,
364232,
364233,
},
["Eternal Tomb"] = {
364243,
364244,
364245,
364246,
},
["Dark Zeal"] = {
364247,
364248,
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
["[DNT] Hold Basket"] = {
364258,
370796,
},
["Summon Archetype of Renewal"] = {
364259,
},
["Doombolt"] = {
364261,
},
["On the Fly OnAbandon"] = {
364264,
377607,
},
["Primordial Mending"] = {
364266,
364277,
},
["Stellar Decay"] = {
364267,
364381,
364382,
368524,
368525,
},
["Sprouting Wave"] = {
364269,
364272,
364280,
364281,
364284,
364285,
},
["[DNT] Teleport Inside Storeroom"] = {
364274,
},
["[DNT] Transference"] = {
364275,
364279,
},
["Carnivorous Growth"] = {
364276,
},
["[DNT] Teleport Outside Storeroom"] = {
364278,
},
["[DNT] Oracle Dodecahedron VFX"] = {
364287,
},
["Reforged Nature"] = {
364290,
364291,
364313,
364314,
364315,
364326,
364327,
},
["[DNT] Teleport Tahli"] = {
364293,
364294,
},
["[DNT] Inside Cradle"] = {
364295,
},
["[DNT] Inside Hallway"] = {
364296,
},
["Ephemeral Barrier"] = {
364312,
365036,
366151,
368809,
},
["Overwhelming Essence"] = {
364318,
},
["Cosmic Runoff"] = {
364321,
364323,
},
["Channel: Carry Barrel (Barrel01) [DNT]"] = {
364324,
},
["Advanced Recombobulation"] = {
364328,
},
["Blessing of the Bronze"] = {
364342,
381732,
381741,
381746,
381748,
381749,
381750,
381751,
381752,
381753,
381754,
381756,
381757,
381758,
432652,
432655,
432658,
432674,
442744,
},
["[DNT] Hold Torch"] = {
364346,
},
["Impending Ruin"] = {
364348,
387158,
},
["Ritual of Ruin"] = {
364349,
364433,
387156,
387157,
},
["Safe Bubble"] = {
364351,
},
["Blessing of Graal"] = {
364353,
},
["Lihuvim"] = {
364357,
367147,
367148,
369554,
370106,
},
["Domination Call"] = {
364359,
364731,
365592,
},
["[DNT] Devourer Boss Transform"] = {
364360,
},
["Architect's Design"] = {
364362,
},
["[DNT] Domination Decay"] = {
364364,
364366,
364367,
},
["Renewing Bloom"] = {
364365,
364686,
},
["Sprouting Growth"] = {
364368,
},
["[DNT] Stabbed With Maw Weapons"] = {
364369,
},
["Gunship Barrage"] = {
364373,
},
["Hyperlight Barrage"] = {
364376,
},
["Glimmercane Outside Untamed Verdure [DNT]"] = {
364377,
},
["Summon Glimmercane"] = {
364378,
},
["Maintain Summon: Glimmercane"] = {
364379,
},
["Gravitational Collapse"] = {
364386,
364419,
364420,
},
["Dimension Tear"] = {
364396,
},
["Channel: Carry Egg (Random color) [DNT]"] = {
364398,
},
["Channel: Carry Dragon Crystal Focus [DNT]"] = {
364400,
},
["Channel: Carry Egg (Black 01) [DNT]"] = {
364402,
},
["Channel: Carry Egg (Blue 01) [DNT]"] = {
364403,
},
["[DNT] Start Puzzle"] = {
364404,
364410,
364412,
},
["Channel: Carry Egg (Bronze 01) [DNT]"] = {
364405,
},
["Channel: Carry Egg (Green 01) [DNT]"] = {
364406,
},
["Channel: Carry Egg (Red 01) [DNT]"] = {
364407,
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
["Tearing Blast"] = {
364421,
},
["Celestial Pillar"] = {
364423,
365478,
},
["Darkened Mind"] = {
364424,
373226,
},
["Cartel Mark"] = {
364426,
366183,
},
["Knowledge"] = {
364427,
469926,
1264999,
1265003,
1265614,
1265615,
1265616,
1265617,
1265618,
1265619,
1265620,
1265621,
1265713,
1265714,
1265715,
},
["From Dusk"] = {
364428,
},
["Hyperlight Flash"] = {
364429,
366189,
},
["Ping Self and Summons 2 [DNT]"] = {
364430,
},
["Ping Self and Summons 3 [DNT]"] = {
364431,
},
["Antimatter Core Meltdown"] = {
364432,
},
["Ping Self and Summons 4 [DNT]"] = {
364434,
},
["Ping Self and Summons 5 [DNT]"] = {
364435,
},
["Ripped From the Portal"] = {
364436,
},
["Deliberate Malice"] = {
364437,
387056,
},
["Agitated"] = {
364439,
},
["Set Floor Layout P2"] = {
364441,
},
["Hyperlight Strike"] = {
364442,
},
["Disarm Self (2 Sec)"] = {
364450,
},
["Gnomelia Gearheart"] = {
364451,
},
["Zovaal's Versatile Vittles"] = {
364474,
364479,
364484,
},
["Teleport: Cosmic Hub"] = {
364475,
},
["Pocopoc Resonance"] = {
364477,
365159,
},
["Treasurefinder"] = {
364478,
},
["Zereth Vision"] = {
364480,
},
["Tormented Chorus"] = {
364482,
364483,
},
["[DNT] Summon Mi"] = {
364486,
},
["Equilibrium"] = {
364489,
},
["Drain Hope"] = {
364494,
364495,
364496,
},
["[DNT] Third Quest Started"] = {
364498,
},
["[DNT] Second Quest Started"] = {
364499,
},
["[DNT] Cancel Third Quest Aura"] = {
364500,
},
["[DNT] Cancel Second Quest Aura"] = {
364501,
},
["[DNT] First Quest Started"] = {
364505,
},
["[DNT] Cancel First Quest Aura"] = {
364506,
},
["Open Window: Vikthrus Crafting Area"] = {
364510,
},
["Devouring Blood"] = {
364511,
364520,
364522,
364530,
364923,
},
["Spawn Emote"] = {
364513,
},
["Get On Transport"] = {
364515,
},
["Zovaal's Versatile Vittles x 2"] = {
364516,
},
["Zovaal's Versatile Vittles x 3"] = {
364517,
},
["Zovaal's Versatile Vittles x 4"] = {
364518,
},
["Jiro Beam"] = {
364519,
},
["Kill Credit: Find a Schematic"] = {
364521,
},
["Schematic Reintegration: Ambystan Darter"] = {
364524,
},
["Unmake"] = {
364525,
364582,
364583,
1252047,
1252054,
1252130,
},
["[DNT] Despawn Will Farming"] = {
364526,
},
["Ambystan Darter"] = {
364527,
},
["Eat Soup"] = {
364529,
},
["[DNT] Memory Chamber"] = {
364532,
368991,
},
["[DNT] AICast: Despawn Personal Phase"] = {
364533,
},
["Choice: Set Enchanting State (DNT)"] = {
364534,
},
["[DNT] Submerged"] = {
364536,
368267,
374065,
464951,
1230360,
1251658,
1265926,
},
["[DNT] Broker Vanish"] = {
364537,
},
["Sharpshooter's Insight"] = {
364538,
},
["Sharpshooter's Insight x 2"] = {
364542,
},
["Sharpshooter's Insight x 3"] = {
364543,
},
["Sharpshooter's Insight x 4"] = {
364545,
},
["Archetype of Metamorphosis"] = {
364549,
},
["[DNT] Summon Wind Eagle"] = {
364550,
},
["Archetype of Survival"] = {
364551,
},
["Failed (DNT)"] = {
364552,
},
["[DNT] Cancel Memory Chamber"] = {
364560,
},
["Medium Core"] = {
364561,
364619,
},
["Spawn Core - Medium"] = {
364562,
364565,
365254,
},
["Archetype of Motion"] = {
364568,
},
["Archetype of Satisfaction"] = {
364570,
},
["Archetype of Animation"] = {
364571,
},
["Archetype of Focus"] = {
364572,
},
["Archetype of Renewal"] = {
364573,
},
["Stasis Trap Lockout"] = {
364574,
364575,
},
["Archetype of Multiplicity"] = {
364576,
364677,
},
["Archetype of Vigilance"] = {
364578,
},
["Archetype of Cunning"] = {
364580,
},
["Archetype of Predation"] = {
364581,
},
["Archetype of Serenity"] = {
364584,
},
["Archetype of Malice"] = {
364585,
},
["Channel: Lava (ChannelCastOmni) [DNT]"] = {
364588,
376861,
},
["Summon: Soul Conduit"] = {
364589,
},
["Reverse Cast Ride Seat 1 (SUMMON RIDE ME)"] = {
364590,
},
["[DNT] Set Keystone Map: Tazavesh: Streets"] = {
364594,
},
["[DNT] Set Keystone Map: Tazavesh: Gambit"] = {
364595,
},
["[DNT] Light Infused"] = {
364596,
},
["[DNT] On Accept"] = {
364602,
1270442,
},
["Unified Assault"] = {
364603,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 1"] = {
364605,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 2"] = {
364606,
},
["[DND] Upgrades - Talent - Interface 1 - Aggressive Coroutines - Rank 3"] = {
364607,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 1"] = {
364609,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 2"] = {
364610,
},
["[DND] Upgrades - Talent - Interface 1 - Supportive Coroutine - Rank 3"] = {
364611,
},
["Get Off Transport"] = {
364612,
},
["Frost Channel"] = {
364613,
},
["Echo of Destruction"] = {
364614,
364615,
},
["Echoes of Destruction"] = {
364617,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 1"] = {
364620,
},
["[DND] Upgrades - Talent - Interface 1 - Core as Vehicle Mount - Rank 2"] = {
364621,
},
["Final Consumption"] = {
364622,
364627,
},
["Sunder Matrix"] = {
364623,
},
["Arcane-Infused Trinket"] = {
364624,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 1"] = {
364625,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 2"] = {
364626,
},
["Alert the Herd"] = {
364628,
},
["[DND] Upgrades - Talent - Verbal 2 - Stat Increase - Rank 3"] = {
364629,
},
["[DNT] Primus Cast"] = {
364631,
},
["Enchanted Staff"] = {
364632,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 1"] = {
364633,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 2"] = {
364634,
},
["Reveal Taxi Nodes"] = {
364635,
},
["[DND] Upgrades - Talent - Verbal 2 - Take Over Time - Rank 3"] = {
364636,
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
["Growing Hatred"] = {
364646,
364647,
364648,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 1"] = {
364651,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq - Rank 2"] = {
364653,
},
["[DND] Upgrades - Talent - Verbal 2 - Energy Gain Freq  - Rank 3"] = {
364654,
},
["[DNT] Librarian Quest Started"] = {
364655,
},
["[DNT] Completed Librarian Quest"] = {
364656,
},
["Portal to Haven"] = {
364657,
},
["Teach Taxi Node - Resonant Peaks (DNT)"] = {
364659,
},
["Enable Genesis Cradle Beta Taxi Node"] = {
364660,
},
["Dervishian"] = {
364661,
364662,
},
["Prolonged Infusion"] = {
364663,
},
["Fierce Scarabid"] = {
364665,
},
["Subterranean Eruptions"] = {
364666,
364919,
364921,
364932,
365201,
},
["Channel: Lava Pool [DNT]"] = {
364671,
376070,
},
["Lava Orb"] = {
364672,
412221,
424895,
424901,
427365,
427366,
427367,
427368,
427369,
427370,
},
["Channel: Earth (CustomSpell03) [DNT]"] = {
364673,
},
["Channel: Earth (ChannelCastOmni) [DNT]"] = {
364674,
},
["Looming Death"] = {
364675,
},
["Multichicken"] = {
364679,
},
["Channel: Earth Orb (Can Move) [DNT]"] = {
364680,
},
["Channel: Earth Pool [DNT]"] = {
364682,
},
["Throwing"] = {
364685,
452524,
452530,
452543,
452563,
456128,
1277715,
1291389,
1291602,
},
["Violent Poultrid"] = {
364687,
},
["Stabilized Geomental"] = {
364688,
},
["Omnipotential Core"] = {
364689,
},
["Resonant Echo"] = {
364690,
466505,
},
["Prototickles"] = {
364691,
},
["Rapid Onset Shadows"] = {
364692,
},
["Earth Orb"] = {
364694,
374084,
},
["Terror Jelly"] = {
364695,
},
["Hurl Herbal Remedy"] = {
364696,
},
["Microlicid"] = {
364697,
},
["Shelly"] = {
364698,
},
["Viperid Menace"] = {
364699,
},
["Tunneling Vombata"] = {
364700,
},
["Leaping Leporid"] = {
364703,
},
["[DNT] Holding Orb"] = {
364708,
},
["Schematic Reintegration: Fierce Scarabid"] = {
364732,
},
["Herbally Aggravated"] = {
364737,
},
["Schematic Reintegration: Multichicken"] = {
364744,
},
["Schematic Reintegration: Violent Poultrid"] = {
364745,
},
["Schematic Reintegration: Stabilized Geomental"] = {
364746,
},
["Schematic Reintegration: Omnipotential Core"] = {
364747,
},
["Schematic Reintegration: Resonant Echo"] = {
364749,
},
["Schematic Reintegration: Prototickles"] = {
364753,
},
["Schematic Reintegration: Terror Jelly"] = {
364756,
},
["Schematic Reintegration: Leaping Leporid"] = {
364757,
},
["Schematic Reintegration: Microlicid"] = {
364759,
},
["Schematic Reintegration: Shelly"] = {
364760,
},
["Azurathel"] = {
364761,
364762,
},
["Schematic Reintegration: Viperid Menace"] = {
364763,
},
["Schematic Reintegration: Tunneling Vombata"] = {
364764,
},
["Wolf Hunt"] = {
364769,
364886,
},
["[DNT] Pick Up & Carry Orb In Front"] = {
364771,
},
["Progenitor Rune 1 Widget Icon Spell (ADC)"] = {
364772,
},
["Progenitor Rune 4 Widget Icon Spell (ADC)"] = {
364775,
},
["Progenitor Rune 8 Widget Icon Spell (ADC)"] = {
364776,
},
["Corpse Catcher Resonant Peaks [DNT]"] = {
364783,
},
["Cancel Aura Stacks - Progenitor Power - 30 (DNT)"] = {
364789,
},
["Force Learn Taxi Nodes from Area  [DNT]"] = {
364790,
},
["Treasure 1 Locus Gained - Player [DNT]"] = {
364793,
},
["Treasure 2  Locus Gained - Player [DNT]"] = {
364794,
},
["Treasure 3  Locus Gained - Player [DNT]"] = {
364795,
},
["Treasure 4  Locus Gained - Player [DNT]"] = {
364796,
},
["Treasure 5  Locus Gained - Player [DNT]"] = {
364797,
},
["Progenitor Rune 3 Widget Icon Spell (DNT)"] = {
364798,
},
["Progenitor Rune 2 Widget Icon Spell (DNT)"] = {
364799,
},
["Progenitor Rune 5 Widget Icon Spell (DNT)"] = {
364800,
},
["Progenitor Rune 6 Widget Icon Spell (DNT)"] = {
364801,
},
["Progenitor Rune 7 Widget Icon Spell (DNT)"] = {
364802,
},
["Progenitor Rune 9 Widget Icon Spell (DNT)"] = {
364803,
},
["Progenitor Rune 10 Widget Icon Spell (DNT)"] = {
364804,
},
["Progenitor Rune 11 Widget Icon Spell (DNT)"] = {
364805,
},
["Progenitor Rune 12 Widget Icon Spell (DNT)"] = {
364806,
},
["Mi Obet"] = {
364807,
364809,
364810,
364813,
364817,
},
["Overwhelming Effusion"] = {
364808,
},
["Essence Barrier"] = {
364811,
},
["Cosmic Ward"] = {
364822,
},
["Exiled"] = {
364829,
},
["Exiling Strikes"] = {
364830,
},
["Interest Piqued"] = {
364831,
368051,
},
["Sinful Projection"] = {
364839,
364840,
364865,
364866,
364867,
},
["Fractured Core"] = {
364843,
364845,
},
["Deploy"] = {
364846,
368801,
368804,
368887,
369119,
},
["Completed"] = {
364848,
},
["Sinful Projections"] = {
364850,
},
["Dismiss Real Core Bot (DNT)"] = {
364862,
},
["Reveal Anomaly"] = {
364871,
},
["West Poco Ping"] = {
364887,
},
["Illusory Assault"] = {
364888,
364889,
364890,
364891,
},
["Deciphering"] = {
364892,
366214,
366215,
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
385631,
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
417461,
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
424532,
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
439420,
451741,
},
["Channel: Lightning to Target PRECAST TEST [DNT]"] = {
364894,
},
["[DND] Cypher Currency - Aura Regen - MAIN"] = {
364896,
},
["[DNT] Skolex Beauty Stuff 2"] = {
364898,
},
["[DND] Cypher Currency - Cancel Aura Stacks"] = {
364901,
},
["Southwest Poco Ping"] = {
364903,
},
["Precast Beam"] = {
364907,
},
["South Poco Ping"] = {
364909,
},
["Umbral Power"] = {
364920,
365097,
},
["Windswept Wings"] = {
364941,
365041,
},
["Ride Jiro Prime"] = {
364946,
364947,
},
["[DNT] AIcast Attuning"] = {
364958,
},
["Flashback: Free Will 03"] = {
364964,
},
["[DNT] AIcast AiCast Attuning"] = {
364965,
},
["Rescued Jiro"] = {
364968,
},
["Deconstructor"] = {
364971,
365491,
},
["[DNT] Boss Emote - Jiro Will Not Leave"] = {
364973,
},
["Stormwall"] = {
364974,
393467,
},
["[DNT] Mine Visuals"] = {
364980,
},
["[DND] Pocopoc Energy"] = {
364981,
},
["Biting Wounds"] = {
364985,
},
["Adds Check Ping"] = {
364989,
364990,
},
["Energy Form"] = {
364991,
365004,
369540,
465379,
471555,
1214817,
1214894,
1214895,
1214913,
1215306,
},
["Launch Mote"] = {
364997,
364998,
},
["Crystallized"] = {
364999,
},
["Test <DNT>"] = {
365003,
},
["Psychic Terror"] = {
365008,
369011,
},
["Draw Spark"] = {
365009,
365016,
365192,
},
["Cosmic Spark"] = {
365011,
},
["Domination Word: Shield"] = {
365013,
},
["Wicked Star"] = {
365017,
365021,
365024,
365030,
365112,
365992,
366674,
369280,
373057,
373060,
},
["Ephemeral Supernova"] = {
365018,
},
["Paralytic Goo"] = {
365020,
365225,
},
["Army of Deceit"] = {
365022,
365025,
365026,
},
["Chef Pocopoc"] = {
365023,
366694,
},
["Pelagos Again"] = {
365027,
365028,
},
["Ad Astra"] = {
365031,
365032,
367776,
367777,
},
["Invigorating Bloom"] = {
365037,
365038,
365306,
365308,
366846,
},
["Grim Reflections"] = {
365039,
365120,
365121,
365451,
},
["Commanding Stomp"] = {
365044,
365053,
},
["[DNT] Start KalirConvo"] = {
365054,
},
["10.0 The Forbidden Reach - Raszageth the Storm-Eater Trigger 002 (Visual)"] = {
365059,
},
["Blinding Storm"] = {
365060,
},
["Complete Chapter 4 Stage 8 Quests"] = {
365066,
},
["Sweeping Calamity"] = {
365067,
365152,
365154,
365156,
},
["[DNT] Taelia Stand"] = {
365069,
},
["Flashback: Free Will 02"] = {
365075,
},
["[DNT] Backup Award Kill Credit"] = {
365081,
365111,
},
["Schematic Reintegration: Pale Regal Cervid"] = {
365082,
},
["Schematic Reintegration: Sundered Zerethsteed"] = {
365084,
},
["Schematic Reintegration: Deathrunner"] = {
365085,
},
["Schematic Reintegration: Vespoid Flutterer"] = {
365086,
},
["Schematic Reintegration: Bronzewing Vespoid"] = {
365087,
},
["Schematic Reintegration: Buzz"] = {
365088,
},
["Schematic Reintegration: Forged Spiteflyer"] = {
365089,
},
["Schematic Reintegration: Desertwing Hunter"] = {
365090,
},
["Schematic Reintegration: Mawdapted Raptora"] = {
365091,
},
["Schematic Reintegration: Raptora Swooper"] = {
365092,
},
["Schematic Reintegration: Genesis Crawler"] = {
365093,
},
["Schematic Reintegration: Tarachnid Creeper"] = {
365094,
},
["Schematic Reintegration: Ineffable Skitterer"] = {
365095,
},
["Schematic Reintegration: Goldplate Bufonid"] = {
365096,
},
["Schematic Reintegration: Patient Bufonid"] = {
365098,
},
["Schematic Reintegration: Prototype Leaper"] = {
365099,
},
["Schematic Reintegration: Russet Bufonid"] = {
365101,
},
["Schematic Reintegration: Curious Crystalsniffer"] = {
365102,
},
["Schematic Reintegration: Darkened Vombata"] = {
365103,
},
["Schematic Reintegration: Adorned Vombata"] = {
365104,
},
["Schematic Reintegration: Serenade"] = {
365105,
},
["Schematic Reintegration: Bronze Helicid"] = {
365106,
},
["Try To Say Something [DNT]"] = {
365107,
368929,
},
["Schematic Reintegration: Unsuccessful Prototype Fleetpod"] = {
365108,
},
["Schematic Reintegration: Scarlet Helicid"] = {
365109,
},
["Ephemeral Mote"] = {
365117,
368672,
368673,
368674,
368676,
368814,
368815,
369168,
},
["Ephemeral Being"] = {
365119,
},
["Dazzled Screen Effect (DNT)"] = {
365124,
},
["Dazzled Screen Effect Escalation (DNT)"] = {
365125,
},
["[DNT] Unequip Vambraces"] = {
365130,
},
["[DNT] Equip Long Vambraces"] = {
365131,
470806,
},
["[DNT] Equip Diamond Vambraces"] = {
365132,
},
["[DNT] Unequip Face Decoration"] = {
365133,
},
["[DNT] Equip Face Decoration"] = {
365134,
},
["[DNT] Unequip Core Shield"] = {
365135,
},
["[DNT] Equip Core Shield"] = {
365136,
},
["[DNT] Unequip Core Upgrade"] = {
365137,
},
["[DNT] Equip Core Upgrade"] = {
365138,
},
["Need: Resource 2 [DNT]"] = {
365139,
},
["Need: Resource 3 [DNT]"] = {
365140,
},
["Need: Resource 4 [DNT]"] = {
365141,
},
["Need: Resource 5 [DNT]"] = {
365142,
},
["Need: Resource 6 [DNT]"] = {
365143,
},
["Need: Resource 7 [DNT]"] = {
365145,
},
["Need: Resource 8 [DNT]"] = {
365146,
},
["Dominating Will"] = {
365153,
},
["Crippling Slime"] = {
365155,
365165,
},
["Check: Construction Done [DNT]"] = {
365160,
},
["Construction Table Aura [DNT]"] = {
365163,
},
["Cosmic Slam"] = {
365168,
365171,
365251,
},
["Befouled Barrier"] = {
365173,
365293,
365295,
365633,
},
["Warding Strikes"] = {
365175,
365176,
},
["Willpower"] = {
365177,
365217,
365228,
366848,
},
["[DNT] E'rnee Transform"] = {
365178,
365179,
},
["Neltharion's Command"] = {
365186,
365498,
},
["Blade of the Storm-Eater"] = {
365194,
365413,
375568,
391975,
},
["Quest Accept [DNT]"] = {
365195,
367962,
368981,
465760,
1225495,
1298493,
},
["Inversion Prism"] = {
365200,
365202,
365266,
},
["Ping Self and Summons 6 [DNT]"] = {
365203,
},
["Ping Self and Summons 7 [DNT]"] = {
365204,
},
["Path of Inception"] = {
365205,
},
["Energy 01 Scene (DNT)"] = {
365206,
},
["Energy 02 Scene (DNT)"] = {
365208,
},
["Admiral Pocopoc"] = {
365211,
366699,
},
["Cancel Aura by Label - Dazzled (DNT)"] = {
365213,
},
["Debilitating Headbutt"] = {
365215,
},
["Anduin's Hope"] = {
365218,
},
["Shared Anguish"] = {
365223,
},
["Chain Breaker"] = {
365224,
},
["Breaking the Oathmaker Conversation"] = {
365231,
},
["RTC: Free Will"] = {
365232,
},
["Ping Self and Summons 8 [DNT]"] = {
365234,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 2"] = {
365238,
},
["[DNT] Check for Players"] = {
365244,
464192,
1309573,
},
["Ping Automa"] = {
365245,
},
["Core"] = {
365247,
},
["[DNT] Backup Kill Credit"] = {
365248,
1291106,
},
["Cosmic Awakening"] = {
365249,
365250,
},
["Guard Visuals"] = {
365253,
},
["[DNT] Hold Carpet Roll"] = {
365256,
},
["Form Sentry Automa"] = {
365257,
366026,
368868,
},
["Sentry Automa"] = {
365258,
},
["RTC: Free Will Credit"] = {
365259,
},
["Improved Emerald Blossom"] = {
365262,
},
["Virulent Spores"] = {
365267,
365340,
365372,
365554,
},
["Humbling Strikes"] = {
365269,
365270,
365271,
365272,
366931,
},
["Frantic Malice"] = {
365274,
},
["Corpse Catcher Resonant Peaks - Interiors [DNT]"] = {
365275,
},
["Teleport Interior"] = {
365276,
},
["Remnant Timer"] = {
365291,
},
["Crushing Prism"] = {
365294,
365297,
},
["[DNT] Throw Water"] = {
365296,
},
["Eliminate"] = {
365298,
1256709,
1257648,
},
["Elimination Protocol"] = {
365299,
365301,
409942,
410764,
},
["[DNT] Ping Oracle"] = {
365303,
},
["Phasic Wound"] = {
365309,
367176,
},
["Rock Climbing"] = {
365311,
},
["[DNT] Skip to Stormheim"] = {
365312,
},
["[DNT] Return to Docks"] = {
365314,
370085,
},
["Skip Zereth Mortis Intro"] = {
365316,
},
["Rebel Leadership Back flag (Dragonspawn) [DNT]"] = {
365319,
},
["Rebel Leadership Back flag (Drakonid) [DNT]"] = {
365322,
},
["Summon E'rnee"] = {
365323,
365326,
365357,
365358,
365366,
366069,
},
["Global - Copy Me - Teleport to Transport Safe Loc"] = {
365327,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 1"] = {
365332,
},
["Chains of Anguish Ramp"] = {
365333,
},
["Cosmic Predator"] = {
365334,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 2"] = {
365335,
},
["IGC: Raszageth the Storm-Eater"] = {
365341,
369205,
},
["Summon Incubus"] = {
365349,
},
["Pocopoc Recharge"] = {
365351,
},
["Incubus Pact"] = {
365355,
},
["Succubus Pact"] = {
365360,
},
["Hop!"] = {
365365,
365367,
365375,
367214,
367215,
},
["Tormenting Echo"] = {
365368,
365371,
},
["Wrath of the Storm-Eater"] = {
365374,
378755,
},
["Resizing Protocol"] = {
365376,
},
["[DND] Ping Pocopoc To Ride Customizer"] = {
365379,
},
["Check if 65330 and 65337 completed to auto complete 64889  (DNT)"] = {
365380,
},
["Nebular Cloud"] = {
365381,
},
["Shifting Instability"] = {
365384,
},
["Cry of Loathing"] = {
365385,
},
["Apocalypse Bolt"] = {
365386,
},
["[DNT] E'rnee Scatter"] = {
365388,
365398,
365407,
365408,
365410,
},
["Active Resonant Guardian"] = {
365391,
},
["[DND] Upgrades - Talent - Glyphic 2 - Crystalized Buff - Rank 1"] = {
365392,
},
["[DND] Upgrades - Talent - Glyphic 2 - Cost Decrease - Rank 3"] = {
365393,
},
["[DND] Upgrades - Talent - Glyphic 2 - Duration Increase - Rank 3"] = {
365394,
},
["[DNT] Area Pulse"] = {
365395,
},
["Mired Spray"] = {
365399,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 1"] = {
365402,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 2"] = {
365403,
},
["[DNT] KC: Grant Meet Credit"] = {
365405,
},
["Lightning Struck"] = {
365417,
},
["Total Dominion"] = {
365418,
365444,
365852,
},
["Incarnation of Torment"] = {
365419,
},
["Ephemeral Exhaust"] = {
365421,
365422,
},
["Submerged Quake"] = {
365424,
365440,
365442,
365574,
},
["Consume Vitality"] = {
365426,
365439,
365441,
365446,
},
["[DNT] Ping E'rnee"] = {
365427,
},
["Cartel Xy Decipherers"] = {
365428,
},
["Test Gathered  Item 01"] = {
365430,
},
["Fire Rifle Periodically [DNT]"] = {
365435,
},
["Permanent Feign Death (Desaturate, Maw FX)"] = {
365443,
},
["Scarred Soul"] = {
365445,
},
["Fire Tile Success Visual"] = {
365448,
},
["[DND] Ping Customizer To Make Player Ping Automa"] = {
365449,
},
["[DND] Ping Pocopoc for Direct Ride"] = {
365450,
},
["Harmonized Ephemera"] = {
365455,
365474,
},
["Ephemera Harmonizing Stone"] = {
365456,
365457,
},
["Wave of Hate"] = {
365458,
365463,
365739,
365744,
366142,
366143,
366144,
},
["Kill Credit: Water Filled"] = {
365460,
},
["Storm Revenant Spawn"] = {
365461,
},
["[DNT] Channel on Orb"] = {
365462,
},
["Inner Hatred"] = {
365466,
},
["Cyphers Week 9"] = {
365471,
},
["Umbral Embrace"] = {
365473,
393760,
393763,
},
["Darkening Sun"] = {
365475,
},
["Darkening Moon"] = {
365476,
},
["[DNT] Inside Haven"] = {
365479,
},
["Raszageth vs Ebyssian"] = {
365480,
376452,
},
["[DND] Language - Interface 2"] = {
365481,
},
["Trigger Tile Success Visual"] = {
365482,
365486,
365487,
365488,
365489,
365490,
},
["Toil"] = {
365483,
},
["Builder Almost Revives [DNT]"] = {
365484,
},
["Passenger Cage"] = {
365485,
},
["NoSight [DNT]"] = {
365492,
365493,
},
["Alerted Automa: Searchlight Visual [DNT]"] = {
365494,
},
["Memory: Neltharion's Final Command"] = {
365496,
},
["Memory: Neltharion's Final Command (Abandon)"] = {
365497,
},
["Resist"] = {
365499,
1310550,
},
["Asserting Free Will"] = {
365500,
},
["Free Will Achieved"] = {
365501,
},
["The Final Command"] = {
365502,
},
["Summon Neltharion's Command Stalker"] = {
365503,
},
["Neltharion's Command Observed"] = {
365505,
365506,
},
["[DNT] Ongoing Wave Event"] = {
365509,
},
["[DNT] Ping Controller - Wave 1 Complete"] = {
365510,
407166,
},
["[DNT] Wave 1 Complete"] = {
365511,
366167,
473488,
},
["[DNT] Wave 3 Complete"] = {
365513,
366168,
473510,
},
["Kill Credit: Wave End [DNT]"] = {
365515,
},
["[DNT] Ping Controller - Wave 2 Complete"] = {
365516,
407167,
},
["[DNT] Ping Controller - Wave 3 Complete"] = {
365517,
407168,
},
["[DNT] Ping Controller - Wave 4 Complete"] = {
365518,
407169,
},
["Supportive Coroutines"] = {
365519,
},
["Osmosialic"] = {
365522,
366358,
367092,
367259,
},
["Resonant Sticky Mucus"] = {
365523,
},
["Flexialic"] = {
365524,
366364,
367084,
367258,
},
["Focialic"] = {
365527,
366359,
367094,
367257,
},
["Velocialic"] = {
365528,
366361,
367081,
367256,
},
["Summon Ch1 Ending [DNT]"] = {
365529,
},
["Summon Crowd"] = {
365530,
365532,
365533,
365534,
365535,
365536,
365537,
},
["Cancel Ch1 Ending [DNT]"] = {
365531,
},
["Obscurialic"] = {
365539,
366351,
367099,
367255,
},
["Potentialic"] = {
365540,
366360,
367098,
367254,
},
["Constialic"] = {
365541,
366363,
367085,
367263,
},
["Healialic"] = {
365542,
366356,
367095,
367266,
},
["Toxicialic"] = {
365543,
366580,
367086,
367271,
},
["Deflectialic"] = {
365544,
365968,
367091,
367265,
},
["Absorptialic"] = {
365545,
366362,
367083,
367264,
},
["Reflectialic"] = {
365546,
366056,
366584,
367089,
367268,
},
["Extractialic"] = {
365547,
366354,
367097,
367267,
},
["Fortialic"] = {
365548,
366130,
366583,
367088,
367270,
},
["Robustialic"] = {
365549,
366137,
366585,
367090,
367272,
},
["Relialic"] = {
365550,
366357,
367093,
367173,
},
["Efficialic"] = {
365551,
366582,
367087,
367269,
},
["PTR - set up for 9.2"] = {
365555,
},
["Root Pull Complete"] = {
365556,
},
["Mortis Rain"] = {
365557,
365558,
365561,
365562,
365565,
365698,
},
["Cosmic Gladiator's Soul Eater"] = {
365559,
},
["Grab Conversation"] = {
365567,
},
["Compelled Flurry"] = {
365568,
365569,
},
["Command - Context Text 1"] = {
365573,
},
["Neltharion's Command - Re-issue"] = {
365578,
365579,
},
["[DND] Pocopoc Customizer - JZB"] = {
365586,
},
["An Engraved Invitation"] = {
365587,
365588,
},
["Spawn Core - Achievement - Depleted Automa"] = {
365590,
},
["[DND] Test Customizer - Spawn Visual"] = {
365595,
},
["RTC: Escape the Forbidden Reach"] = {
365601,
372132,
},
["Healialic Emanation"] = {
365602,
},
["Mythic Adds Check Ping"] = {
365604,
365605,
365611,
365612,
365620,
365621,
},
["Relic Collapse"] = {
365608,
365613,
365622,
365732,
365801,
},
["Restorative Surge"] = {
365616,
},
["[DND] Test Customizer - Despawn Fake Bot"] = {
365623,
},
["[DNT] Beam Visual"] = {
365625,
},
["Cosmic Barrier"] = {
365626,
1246917,
1246918,
1246925,
1261287,
1261289,
},
["Zone of Protection"] = {
365627,
365629,
},
["Lost Soul Debug"] = {
365630,
},
["Tour Guide!"] = {
365635,
},
["Automa Hologram Acquisition"] = {
365642,
},
["Automa Hologram Laser"] = {
365643,
369437,
},
["Automa Hologram Raid Rot"] = {
365644,
},
["Cosmic Sear"] = {
365645,
},
["Materialize Schematic"] = {
365649,
365665,
365675,
365676,
365678,
365679,
365690,
365691,
365692,
},
["Siphon Hatred"] = {
365651,
365657,
365661,
365666,
},
["Power ON"] = {
365653,
365655,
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
["Wave 02 Teleport 01"] = {
365668,
},
["Wave 02 Teleport 02"] = {
365669,
},
["Wave 02 Teleport 03"] = {
365670,
},
["Wave 03 Teleport 01"] = {
365671,
},
["Wave 03 Teleport 02"] = {
365672,
},
["Wave 03 Teleport 03"] = {
365673,
},
["Wave 03 Teleport 04"] = {
365674,
},
["Dragon Isles Blacksmithing"] = {
365677,
365699,
},
["Overseer Cosmetic"] = {
365684,
},
["Desecrated Slam"] = {
365685,
365686,
},
["Cartel Overseers"] = {
365687,
365689,
365694,
365695,
365696,
365697,
},
["Overseer's Orders"] = {
365700,
365701,
},
["Dominated Hole Light"] = {
365702,
},
["Update Zone Auras and Phase Shift and Protected"] = {
365706,
},
["Call of the Damned"] = {
365709,
},
["Explorer Glider"] = {
365710,
},
["Reflective Bulwark"] = {
365714,
365715,
365719,
366803,
},
["Corpse Use Test (DNT)"] = {
365716,
365718,
},
["[DND] Anim Kit Test"] = {
365724,
},
["[DNT] Carrying Mawmetal Shard E (Flag)"] = {
365726,
},
["FX Test Prop"] = {
365727,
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
["Primal Molten Alloy"] = {
365735,
},
["Close All Trapdoors"] = {
365736,
},
["[DNT] Enable Toss Shard B Extra Button"] = {
365738,
},
["[DNT] Enable Toss Shard E Extra Button"] = {
365742,
},
["Pirate Pocopoc"] = {
365747,
366696,
},
["Veilwalking [DNT]"] = {
365748,
},
["Veil Gateway Open Credit [DNT]"] = {
365749,
},
["Teleport Visual [DNT]"] = {
365750,
},
["Ancient Exhaust"] = {
365751,
365752,
},
["[DNT] Enable Toss Shard A Extra Button"] = {
365754,
},
["[DNT] Enable Toss Shard C Extra Button"] = {
365756,
},
["[DNT] Enable Toss Shard D Extra Button"] = {
365758,
},
["Adventerous  Pocopoc"] = {
365759,
},
["Start [DNT]"] = {
365760,
407772,
445148,
},
["Strange Artifact"] = {
365761,
1222222,
},
["[DNT] Shard E Successfully Tossed"] = {
365764,
},
["[DNT] Ping Bunny for Shard E"] = {
365765,
},
["Strange Harmony"] = {
365768,
},
["[DNT] Ping Bunny for Shard D"] = {
365769,
},
["[DNT] Shard D Successfully Tossed"] = {
365770,
},
["Summon Constructs"] = {
365771,
365776,
},
["[DNT] Ping Bunny for Shard B"] = {
365772,
},
["[DNT] Shard B Successfully Tossed"] = {
365773,
},
["[DNT] Ping Bunny for Shard C"] = {
365774,
},
["[DNT] Shard C Successfully Tossed"] = {
365775,
},
["[DNT] Ping Bunny for Shard A"] = {
365777,
},
["[DNT] Shard A Successfully Tossed"] = {
365778,
},
["[DNT] Carrying Mawmetal Shard F (Flag)"] = {
365780,
},
["[DNT] Ping Bunny for Shard F"] = {
365781,
},
["[DNT] Enable Toss Shard F Extra Button"] = {
365783,
},
["[DNT] Shard F Successfully Tossed"] = {
365784,
},
["[DNT] Carrying Mawmetal Shard G (Flag)"] = {
365785,
},
["[DNT] Ping Bunny for Shard G"] = {
365786,
},
["[DNT] Enable Toss Shard G Extra Button"] = {
365788,
},
["[DNT] Shard G Successfully Tossed"] = {
365789,
},
["[DNT] Carrying Mawmetal Shard H (Flag)"] = {
365790,
},
["[DNT] Ping Bunny for Shard H"] = {
365791,
},
["[DNT] Enable Toss Shard H Extra Button"] = {
365793,
},
["[DNT] Shard H Successfully Tossed"] = {
365794,
},
["Enlightened Cage"] = {
365804,
365808,
365812,
365836,
365843,
365845,
},
["Empowered Hopebreaker"] = {
365805,
365806,
},
["Summon Attacker (DNT)"] = {
365807,
365856,
365899,
365913,
},
["Lovely Human Disguise"] = {
365809,
},
["Enlightened Guard"] = {
365814,
365815,
365817,
365818,
},
["Fragment of Hope"] = {
365816,
365827,
365828,
365829,
365990,
366480,
},
["Checking Spawns (DNT)"] = {
365819,
365822,
},
["Cruel Bludgeon"] = {
365825,
},
["Destructive Procedure"] = {
365830,
365831,
},
["[DND] Enhancement: Deflection"] = {
365832,
},
["Crippling Doubt"] = {
365833,
},
["Fear of the Unknown"] = {
365834,
},
["[DNT] Maw Channel Directed"] = {
365837,
},
["Tutorial Complete"] = {
365842,
366043,
366113,
},
["[DNT] Kill Credit - Screechflight Nest Interact"] = {
365844,
},
["Artifact Blast"] = {
365847,
},
["Reclamation"] = {
365850,
415364,
415388,
430485,
},
["Fabricate Armaments"] = {
365851,
365855,
365858,
},
["Befouled Eruption"] = {
365853,
},
["Pollination Protocol"] = {
365859,
365860,
},
["Tutorial"] = {
365861,
365862,
365864,
365865,
365867,
365963,
365964,
365965,
365967,
366044,
366045,
366047,
366048,
366049,
366050,
366051,
366052,
366053,
366054,
366109,
366110,
366112,
367693,
367695,
},
["Explosive Armaments"] = {
365866,
365919,
},
["Dolphin Swimming [DNT]"] = {
365868,
396299,
},
["Dolphin Jump [DNT]"] = {
365869,
396300,
},
["[DNT] Debug Do Not Trigger P2"] = {
365874,
},
["[DNT] Debug Do Not Trigger P3"] = {
365875,
},
["Soul Dust"] = {
365876,
},
["Veil Gateway Open to Mechagon Credit [DNT]"] = {
365878,
},
["Rejected Creations"] = {
365880,
365883,
},
["Tame Prime: Orixal"] = {
365881,
},
["Generic - Earthquake Camera Shake (Small) - 4 sec - Only Seen By Caster"] = {
365885,
},
["Photon Expulsion"] = {
365886,
365887,
},
["Maw Expulsion"] = {
365888,
365889,
},
["Photon Barrier"] = {
365891,
},
["Summon Automa Combatant"] = {
365892,
},
["Darkened Burst"] = {
365895,
},
["Manifest Dissolution"] = {
365898,
},
["Summon the Valkyr (DNT)"] = {
365900,
},
["Discord"] = {
365903,
},
["Broken Hope"] = {
365904,
},
["Form Armaments"] = {
365908,
365911,
365916,
},
["Mawsworn Burst"] = {
365918,
},
["Shape Reality"] = {
365921,
365924,
365929,
365930,
365957,
},
["[DNT] Flight Orb Visual"] = {
365922,
},
["[DNT] Cancel Carrying Aura"] = {
365927,
365940,
365947,
},
["[DNT] Cancel All Auras"] = {
365931,
365951,
},
["Aerial Mastery"] = {
365933,
},
["Despoiled Power"] = {
365934,
},
["FX Test Instant"] = {
365936,
},
["Ruby Embers"] = {
365937,
},
["Tame Prime: Hadeon the Stonebreaker"] = {
365941,
},
["Collapsing Reality"] = {
365942,
365948,
365949,
365952,
365953,
365954,
},
["Tame Prime: Garudeon"] = {
365956,
},
["Rope Coil in Hand [DNT]"] = {
365959,
},
["Ephemeral Burst"] = {
365975,
365976,
366639,
367100,
367119,
368675,
},
["Proving the Prototype"] = {
365977,
},
["Despawn Clone [DNT]"] = {
365979,
367382,
},
["Automa Giant Teleport"] = {
365980,
},
["Augment"] = {
365981,
},
["Cosmic Hub Teleport"] = {
365982,
},
["[DNT] Teleport Trigger"] = {
365983,
},
["All Ch 6 Symbols Found [DNT]"] = {
365988,
},
["aura debug"] = {
366000,
},
["Reoriginate"] = {
366001,
369181,
369182,
369189,
369190,
369191,
},
["Teleport to Camber Alcove (DNT)"] = {
366002,
},
["Teleport to Repertory Alcove (DNT)"] = {
366003,
},
["Teleport to Rondure Alcove (DNT)"] = {
366004,
},
["Teleport to Dormant Alcove (DNT)"] = {
366005,
},
["Teleport to Fulgor Alcove (DNT)"] = {
366006,
},
["Teleport to Inner Chamber - Treasure Access (DNT)"] = {
366007,
},
["Ephemeral Rain"] = {
366009,
366010,
366011,
366013,
},
["Terminal Mote"] = {
366012,
},
["Ephemeral Droplet"] = {
366015,
},
["Ephemeral Engine"] = {
366016,
366366,
},
["Tyranny"] = {
366017,
366018,
366019,
366022,
366030,
366132,
376888,
1224822,
1224825,
},
["Mark of Tyranny"] = {
366020,
},
["Terminal Barrier"] = {
366021,
368936,
},
["Encrypted"] = {
366028,
366029,
366032,
366037,
366038,
366039,
366040,
366065,
366124,
366126,
366128,
366576,
},
["Lunging Bite"] = {
366031,
},
["[DNT] Vo Door Kill Credit"] = {
366033,
},
["Grabbing Jeb [DNT]"] = {
366034,
366036,
},
["Jeb's Gear"] = {
366041,
},
["[DNT] Senses Sync Maintain"] = {
366055,
},
["Sepulcher's Savior"] = {
366057,
366059,
366061,
366071,
366072,
366088,
},
["Volatile Residue"] = {
366058,
366070,
366090,
},
["Encrypted Vy Cypher"] = {
366060,
},
["Complete Reconstruction"] = {
366062,
368917,
},
["Encrypted Wo Cypher"] = {
366063,
},
["Encrypted Urh Cypher"] = {
366064,
},
["Hypersonic Winds"] = {
366066,
366067,
},
["[DNT] Kill Credit - Bluefeather Hatchling Plucked"] = {
366068,
},
["Obscuring Dust"] = {
366074,
366076,
},
["Clutching Swoop"] = {
366077,
367323,
},
["[DNT] Crowd Scene in Oribos"] = {
366079,
},
["Purify (Channel)"] = {
366080,
},
["Clutched"] = {
366082,
},
["RP Scene 010 Convo"] = {
366083,
},
["Wicked Pocopoc"] = {
366084,
366700,
},
["Robustialic Dysfunction"] = {
366085,
},
["Eternal Sight"] = {
366089,
},
["Manastorm's Ego Credit [DNT]"] = {
366098,
},
["Manastorm's Reaction - Lay it on Thick [DNT]"] = {
366099,
},
["Manastorm's Reaction - Vague [DNT]"] = {
366100,
},
["Manastorm's Reaction - Too Awesome Not to be Me [DNT]"] = {
366101,
},
["Stonedust Fists"] = {
366116,
366117,
366118,
366119,
366120,
},
["Brilliant Matrix"] = {
366121,
},
["Decrypted"] = {
366122,
368070,
},
["Vy Fragment"] = {
366123,
},
["Wo Fragment"] = {
366125,
},
["Urh Fragment"] = {
366127,
},
["Fortialic Disfunction"] = {
366129,
},
["Grow Glow"] = {
366135,
},
["Devourer Appears"] = {
366138,
},
["Dark Ward"] = {
366139,
},
["Cancel Spells (DNT)"] = {
366140,
},
["Release Cypher"] = {
366141,
},
["Nascence Grappling"] = {
366149,
},
["[DND] Create Cypher Anima Cell Maintain Summon Crystalized"] = {
366154,
},
["Reversion"] = {
366155,
367364,
},
["Peaceful Pocopoc"] = {
366157,
366695,
},
["Devourer Portal"] = {
366158,
},
["Imprinted Safeguards"] = {
366159,
366229,
},
["Toxicialic Emanation"] = {
366184,
},
["Hardlight Barrier"] = {
366185,
366186,
},
["Erupting Slash"] = {
366187,
},
["Empowered Haste"] = {
366192,
},
["Hardlight Stikes"] = {
366193,
},
["Hardlight Strikes"] = {
366194,
},
["Herald of the Cosmos"] = {
366195,
366311,
},
["Tachyon Ambush"] = {
366196,
366197,
366198,
366200,
},
["Plunder Relics"] = {
366201,
},
["Cosmic Bombardment"] = {
366203,
366206,
},
["[DNT] Hand Over Flowers"] = {
366205,
1216091,
},
["Translocator - Spell Visual [DNT]"] = {
366207,
368262,
},
["Change Color"] = {
366212,
376203,
},
["Stomp Duplicate"] = {
366216,
},
["Graviton Cluster"] = {
366217,
366231,
366274,
},
["[DNT] Duplicate Squish"] = {
366218,
},
["[DNT] Crowd Scene in Crucible"] = {
366219,
},
["Summon Sayaad"] = {
366222,
474381,
},
["[DNT] Visual"] = {
366225,
366226,
369081,
369084,
420029,
420976,
425044,
437364,
442558,
463339,
463706,
463824,
463826,
463827,
463850,
465861,
1214241,
1233679,
1250945,
1269325,
1269333,
1301379,
1307625,
},
["Ravenous Smash"] = {
366227,
366228,
},
["[DNT] Ping Pocopoc"] = {
366230,
},
["Purify (Cast)"] = {
366235,
366386,
},
["[DNT] Kill Credit: Chromatic Rosid"] = {
366237,
},
["Vanished (DNT)"] = {
366238,
},
["Dragon Isles Leatherworking"] = {
366239,
366249,
},
["Dragon Isles Jewelcrafting"] = {
366240,
366250,
},
["Dragon Isles Inscription"] = {
366241,
366251,
},
["Dragon Isles Herbalism"] = {
366242,
},
["Dragon Isles Fishing"] = {
366243,
366253,
},
["Dragon Isles Engineering"] = {
366244,
366254,
},
["Dragon Isles Enchanting"] = {
366245,
366255,
},
["Dragon Isles Cooking"] = {
366246,
366256,
},
["Dragon Isles Alchemy"] = {
366248,
366261,
},
["Dragon Isles Tailoring"] = {
366258,
366262,
},
["Dragon Isles Skinning"] = {
366263,
},
["Dragon Isles Mining"] = {
366264,
},
["Channel: Earth from Target (Orb) [DNT]"] = {
366266,
},
["Rune of Compulsion"] = {
366268,
366284,
366285,
},
["Pocopoc's Bronze and Gold Body"] = {
366270,
},
["Spoken to Visage (DNT)"] = {
366271,
},
["Work Faster!"] = {
366272,
},
["Channel: Earth to Target (Orb) [DNT]"] = {
366273,
},
["Channel: Lava from Target (Orb) [DNT]"] = {
366276,
},
["Security Protocol"] = {
366277,
366278,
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
["Chain Suppression"] = {
366287,
},
["Force Slam"] = {
366288,
366289,
},
["Cataloger's Camera"] = {
366290,
372817,
372822,
385025,
385635,
386070,
386504,
400043,
403115,
404936,
406237,
406238,
420670,
420716,
420896,
444009,
448448,
1221728,
1221734,
1248154,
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
["Catalog"] = {
366294,
372815,
406246,
407888,
1221738,
},
["Force Throw"] = {
366296,
},
["Deconstruct"] = {
366297,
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
["Bonus Aura (Accepts Override Points)"] = {
366306,
},
["Essence Shackle"] = {
366307,
366310,
},
["Juggling"] = {
366308,
366313,
},
["Blocker Aura [DNT]"] = {
366317,
394127,
396899,
398016,
399951,
407414,
428533,
450684,
450686,
450687,
450688,
450689,
450690,
463955,
1224357,
1224376,
1248111,
1308837,
1311116,
},
["Strengthen Pact - Succubus"] = {
366323,
},
["Juggling Core"] = {
366324,
},
["Strengthen Pact - Incubus"] = {
366325,
},
["Random Sayaad"] = {
366330,
},
["Summon Devourer Portal"] = {
366331,
},
["Visuals (DNT)"] = {
366332,
},
["[DNT] Consume Enhancement"] = {
366333,
},
["Juggle"] = {
366338,
366679,
366683,
},
["Highlight Aura [DNT]"] = {
366340,
398017,
407894,
1279196,
},
["Portal Proximity - Close [DNT]"] = {
366341,
},
["Ruptured Core"] = {
366342,
},
["Summon: Raft [DNT]"] = {
366343,
385027,
385643,
386079,
386500,
387195,
387340,
387346,
387354,
404931,
420663,
420893,
432362,
432365,
447166,
448401,
449615,
449616,
465499,
465502,
1249944,
1265429,
1289996,
},
["Portal Proximity - Medium [DNT]"] = {
366344,
},
["Portal Proximity - Far [DNT]"] = {
366345,
},
["Cancel Bonus Aura [DNT]"] = {
366346,
},
["Buff: Pull Lava Orb From Target (+Damage) (10s) [DNT]"] = {
366347,
},
["Portal Located - Cancel Auras [DNT]"] = {
366348,
},
["Spoken to Ve'nari (DNT)"] = {
366350,
},
["Protoform Synthesis (Mount)"] = {
366367,
},
["Protoform Synthesis (Battle Pet)"] = {
366368,
},
["[DNT] Energy Gain"] = {
366370,
387752,
390842,
422982,
440604,
445998,
1217172,
1224576,
1224577,
1225231,
1225235,
1235415,
1235416,
1236167,
1236168,
1243830,
1243831,
1247528,
1247529,
1289859,
1289860,
1289864,
1289869,
1311536,
1315205,
},
["Channel: Carry Barrel [DNT]"] = {
366371,
},
["World Crusher"] = {
366372,
366374,
366377,
},
["Mysterious Aura (DNT)"] = {
366373,
},
["Channel: Carry Bone Wrap [DNT]"] = {
366375,
},
["Channel: Carry Bag(01/02) [DNT]"] = {
366376,
},
["Stellar Shroud"] = {
366379,
},
["Channel: Carry Cooking Pot [DNT]"] = {
366380,
},
["Channel: Carry Incense [DNT]"] = {
366382,
},
["Can Have Glow and Behold Tracker Aura [DNT]"] = {
366383,
},
["Create Barbed Collar of the Incubus"] = {
366384,
},
["Channel: Carry Bone Bin [DNT]"] = {
366385,
},
["[DNT] Kill Credit: Sphere"] = {
366388,
},
["Cosmic Burst"] = {
366389,
},
["Cosmic Blast"] = {
366390,
1246207,
},
["Targeted Blast"] = {
366391,
366392,
},
["Searing Ablation"] = {
366393,
366394,
},
["[DNT] Broke Rock 1"] = {
366395,
},
["[DNT] Broke Rock 2"] = {
366396,
},
["Create Barbed Collar of the Succubus"] = {
366398,
},
["Broken Memory"] = {
366400,
},
["Blood of Azeroth"] = {
366401,
366404,
},
["Surging Azerite"] = {
366405,
366408,
366410,
},
["Fusion Beam"] = {
366409,
366415,
},
["Cosmic Energy"] = {
366411,
451704,
},
["Paralytic Spew"] = {
366412,
366413,
366425,
},
["Locrian Esper"] = {
366416,
366417,
366426,
366427,
},
["Venomous Stinger"] = {
366419,
},
["Summon: Runestag Construct"] = {
366420,
366421,
368484,
368485,
},
["Redistribute Energy"] = {
366422,
366424,
366431,
366432,
366433,
368854,
368855,
368856,
368857,
},
["Disintegration Nova"] = {
366423,
},
["[DNT] Jiro Repair Tool"] = {
366429,
},
["Genesis Lathe"] = {
366436,
369786,
},
["Enveloped in Dread"] = {
366437,
366521,
},
["Ephemeral Effusion"] = {
366438,
366466,
366467,
366469,
366470,
366471,
366472,
},
["[DND] Enhancement: Avoidance"] = {
366440,
},
["Enveloping Dread"] = {
366441,
366476,
},
["[DND] Enhancement: Robustness"] = {
366442,
},
["[DND] Enhancement: Rigidity"] = {
366443,
},
["[DND] Enhancement: Critical Strike"] = {
366444,
},
["[DND] Enhancement: Toxicity"] = {
366445,
},
["[DND] Enhancement: Fault-Tolerance"] = {
366446,
},
["[DND] Enhancement: Absorption"] = {
366450,
},
["[DND] Enhancement: Efficiency"] = {
366451,
},
["[DND] Enhancement: Extraction"] = {
366452,
},
["[DND] Enhancement: Haste"] = {
366453,
},
["[DND] Enhancement: Leech"] = {
366454,
},
["[DND] Enhancement: Maintainability"] = {
366455,
},
["[DND] Enhancement: Mastery"] = {
366456,
},
["[DND] Enhancement: Power"] = {
366457,
},
["[DND] Enhancement: Reflection"] = {
366458,
},
["[DND] Enhancement: Reliability"] = {
366459,
},
["[DND] Enhancement: Speed"] = {
366461,
},
["[DND] Enhancement: Stamina"] = {
366462,
},
["[DND] Enhancement: Versatility"] = {
366463,
},
["Makuur Centaur"] = {
366465,
},
["Trigger Azeroth Armageddon"] = {
366468,
},
["Cancel Summon: Magical Runestag Construct"] = {
366473,
},
["Bail!"] = {
366479,
},
["[DNT] Give Repair Tool, Get Hammer"] = {
366488,
},
["Discerning Eye"] = {
366489,
},
["[DNT] Cancel Rock Auras"] = {
366494,
},
["Scarab Squished!"] = {
366495,
366496,
},
["Uther"] = {
366497,
},
["Grand Reveal"] = {
366518,
366565,
},
["[DND] Create Cypher Anima Cell - Crystalized"] = {
366543,
},
["[DNT] Inside Guardian Area"] = {
366544,
},
["Shields"] = {
366548,
},
["Sky Spotlight"] = {
366552,
},
["Initial Boost"] = {
366557,
},
["Swarming Retreat"] = {
366559,
367410,
},
["Water Globe Beam"] = {
366561,
},
["Add Keystone Affix: Shrouded"] = {
366563,
},
["Ancient Nova"] = {
366564,
366610,
366655,
366858,
366859,
},
["Learned Node Terrestrial 02"] = {
366577,
},
["Highmountain History credit [DNT]"] = {
366589,
},
["Dormant Chamber Treasure 01 [DNT]"] = {
366592,
},
["Dormant Chamber Treasure 02 [DNT]"] = {
366594,
},
["Dormant Chamber Treasure 03 [DNT]"] = {
366595,
},
["Dormant Chamber Treasure 04 [DNT]"] = {
366596,
},
["Dormant Chamber Treasure 05 [DNT]"] = {
366597,
},
["Dormant Chamber Treasure 06 [DNT]"] = {
366598,
},
["Dormant Chamber Treasure 07 [DNT]"] = {
366599,
},
["Radiant Plasma"] = {
366606,
368075,
},
["Teleport: Immortal Hearth"] = {
366611,
},
["Extract Ephemera"] = {
366612,
366615,
366616,
366618,
},
["Teleport Worm 1"] = {
366613,
},
["Teleport Worm 2"] = {
366622,
},
["[DNT] Reset Fight Heartbeat"] = {
366623,
366624,
},
["Ensemble: Fel-Automaton Exoplate"] = {
366626,
},
["RTC: Dracthyr Intro - Alliance"] = {
366638,
},
["Worm Trash Room Cleared"] = {
366640,
366641,
},
["[DNT] Set Achievement State"] = {
366642,
},
["[DNT] Cancel Summon Poco"] = {
366644,
},
["Magenta Cloud Serpent"] = {
366647,
},
["RP Chat Bubble on Vereesa"] = {
366648,
},
["Windrunners RP Heard"] = {
366650,
},
["Astral Particle"] = {
366651,
},
["Teleport Main Worm"] = {
366654,
},
["Pre-Fabricated Assistant"] = {
366656,
368207,
368208,
368210,
},
["Progenitor Rune 3 Widget Icon Spell - Undiscovered (DNT)"] = {
366658,
},
["Progenitor Rune 1 Widget Icon Spell - Undiscovered (ADC)"] = {
366659,
},
["Progenitor Rune 8 Widget Icon Spell - Undiscovered (ADC)"] = {
366660,
},
["Progenitor Rune 10 Widget Icon Spell - Undiscovered (DNT)"] = {
366661,
},
["Progenitor Rune 4 Widget Icon Spell - Undiscovered (ADC)"] = {
366662,
},
["Progenitor Rune 9 Widget Icon Spell - Undiscovered (DNT)"] = {
366663,
},
["Progenitor Rune 12 Widget Icon Spell - Undiscovered (DNT)"] = {
366664,
},
["Unholy Eruption"] = {
366665,
},
["Access Auric Reserves"] = {
366667,
},
["Retrieve Portable Anima Reservoir"] = {
366668,
},
["Generate Encoded Specie"] = {
366669,
},
["Restore Genesis Potencies"] = {
366670,
},
["Blend Utility Components"] = {
366671,
},
["Synthesis Ancillary Combat Implement"] = {
366672,
},
["Erratic Orb Impact"] = {
366673,
},
["Ring Cancel"] = {
366675,
},
["Schematic Push"] = {
366676,
},
["World Cracker"] = {
366677,
366678,
366776,
},
["Penguin Soul"] = {
366680,
},
["Catch"] = {
366681,
437491,
437581,
437653,
437732,
437810,
438131,
},
["Erratic"] = {
366682,
},
["Worm Dust"] = {
366686,
},
["[DNT] Ping Pocopoc Treasure"] = {
366688,
},
["Play Movie [DNT]"] = {
366690,
},
["Adventurous Pocopoc"] = {
366697,
},
["Gravity Bane"] = {
366701,
},
["Pocopoc's Aurelid"] = {
366702,
},
["Azerite Radiation"] = {
366703,
},
["Cosmetic - State Dead - Conditioned Vis"] = {
366705,
},
["Area Searched - Sound Only"] = {
366707,
},
["Foul Bolt"] = {
366710,
428889,
},
["Pocobold"] = {
366711,
366718,
},
["Ensemble: Vestment of the Honored Valarjar"] = {
366715,
},
["Spatial Collapse"] = {
366716,
},
["[DNT] Search"] = {
366717,
},
["A Fel Path Through Time: On Aura Removed Start Quest"] = {
366721,
},
["[DNT] Chest Mount Jelly"] = {
366722,
},
["Burrowing Carnage"] = {
366724,
366726,
366727,
366733,
},
["[DNT] Ping Chest"] = {
366728,
},
["Arcing Ejection"] = {
366729,
366730,
366731,
},
["[DNT] Architect's Barrier"] = {
366732,
},
["Pepepec"] = {
366734,
366735,
},
["Zereth Mortis Flying"] = {
366736,
},
["Free Azurathel"] = {
366737,
},
["[DNT] Dimensional Falls Cave"] = {
366740,
},
["Greater Good - Horde"] = {
366741,
},
["Greater Good - Alliance"] = {
366742,
},
["Glowing Mechanism"] = {
366743,
},
["Portal to Torghast"] = {
366748,
},
["[DNT] Jiro Channel Visual"] = {
366751,
},
["Continuum Stasis Trap"] = {
366752,
},
["Arsenal: Dark Iron Armaments"] = {
366756,
},
["Ripped Secrets"] = {
366757,
366884,
},
["Hyperlight Assault"] = {
366758,
366759,
},
["[DNT] Pet Creature"] = {
366762,
},
["Reconstituting Soul"] = {
366767,
366768,
},
["[DNT]Cancel Pet Creature"] = {
366770,
},
["Leaving Azurathel"] = {
366771,
},
["Soul Amalgamation"] = {
366773,
},
["Consumed Azerite"] = {
366777,
366778,
369794,
},
["Tainted Azerite"] = {
366781,
366782,
},
["Hydrolics High to Medium (Destruction)"] = {
366785,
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
366793,
366794,
},
["[DNT] RP Chat Bubble on Taelia"] = {
366795,
},
["[DNT] Taelia/Bolvar RP Heard"] = {
366796,
},
["Empowering Beam"] = {
366797,
366798,
366804,
366964,
},
["Cypher Console Interact [DNT]"] = {
366811,
},
["Forward  Boost"] = {
366820,
},
["Radioactive Core"] = {
366822,
366943,
},
["Evoking Pattern"] = {
366828,
366829,
366830,
366832,
366922,
},
["Lil' Maka'jin"] = {
366833,
},
["Arcane Key"] = {
366834,
},
["Teleporter Lock"] = {
366835,
366836,
366837,
366838,
},
["Teleport Up"] = {
366840,
367288,
},
["Pippin"] = {
366841,
},
["Drazka'zet the Wrathful"] = {
366842,
},
["Cervid Override"] = {
366843,
366844,
},
["Corrupting Source"] = {
366845,
},
["Domination Word: Pain"] = {
366849,
},
["Domination Word: Pain Lockout"] = {
366850,
},
["Throw Fruit: Target Selector [DNT]"] = {
366852,
},
["Mischievous"] = {
366853,
396070,
},
["[DNT] Screechflight Totem Channeling"] = {
366854,
367225,
},
["Bee Soul"] = {
366857,
},
["Sphere of Enlightened Cogitation"] = {
366861,
},
["[DNT] Start Wave 1 Ping"] = {
366862,
},
["[DNT] Wave Event Reset Ping"] = {
366863,
},
["Ping Merl"] = {
366864,
},
["[DNT] Start Wave 2 Ping"] = {
366865,
},
["Destroy Automa"] = {
366868,
366968,
},
["[DNT] Start Wave 3 Ping"] = {
366870,
},
["[DNT] Start Wave 4 Ping"] = {
366871,
},
["Miserable End"] = {
366872,
},
["[DNT] Start Wave 5 Ping"] = {
366873,
},
["[DNT] Orb Charging"] = {
366875,
},
["Branding Blade"] = {
366876,
366890,
},
["Lovely Regal Pocopoc"] = {
366877,
366883,
},
["3D Printer Area Trigger"] = {
366878,
},
["[DNT] Orb Charged Explosion"] = {
366879,
},
["3D Printer Corrupted"] = {
366880,
},
["Incense of Infinity"] = {
366882,
},
["[DNT] Ping Wave Controller- Wave 1 Complete"] = {
366885,
},
["[DNT] Ping Wave Controller- Wave Complete 2"] = {
366887,
},
["[DNT] Ping Wave Controller- Wave 3 Complete"] = {
366888,
},
["[DNT] Ping Wave Controller- Wave 4 Complete"] = {
366889,
},
["Rename Incubus"] = {
366891,
},
["Grunt Spawn"] = {
366892,
},
["Exit [DNT]"] = {
366906,
448424,
},
["Prototype of Absolution Energy Bar"] = {
366911,
},
["Pick Up Orb [DNT]"] = {
366912,
},
["Despawn Aid"] = {
366913,
},
["Synergy"] = {
366919,
366920,
366921,
},
["Permanent Feign Death (Sleeping)"] = {
366923,
},
["Golden Spotlight"] = {
366924,
},
["Anduin and Greymane RP Heard"] = {
366925,
},
["Ethereal Spotlight"] = {
366927,
},
["RP Chat Bubble on Greymane"] = {
366928,
},
["A Whole Lotta Fishin' Holes"] = {
366929,
},
["Creche Capstone"] = {
366930,
},
["Lor'themar and Greymane RP Heard"] = {
366932,
},
["RP Chat Bubble on Lor'themar"] = {
366934,
},
["Zereth Mortis Effort"] = {
366935,
},
["Xy'rath's Gadgetry"] = {
366937,
},
["Hyperlight Volley"] = {
366938,
},
["Xy'rath's Utility Web"] = {
366939,
366942,
366944,
},
["Enlightened Hearthstone"] = {
366945,
},
["Reaching Out"] = {
366948,
472213,
},
["Lor'themar and Baine RP Heard"] = {
366952,
},
["RP Chat Bubble on Baine"] = {
366954,
},
["World Shatterer"] = {
366955,
367050,
367051,
367053,
367054,
},
["Unlock Altonian Understanding"] = {
366957,
},
["Pelagos and Kleia RP Heard"] = {
366958,
},
["RP Chat Bubble on Pelagos"] = {
366959,
},
["Test Reveal Taxi Nodes"] = {
366960,
371511,
371512,
},
["RP Chat Bubble on Tal-Inara"] = {
366961,
},
["Ash'adar, Harbinger of Dawn"] = {
366962,
},
["Secundus Locus Revealed"] = {
366963,
},
["Automa Spawn"] = {
366965,
},
["Xy'rath's Smoke Bomb"] = {
366972,
},
["Builder Charge 2 [DNT]"] = {
366974,
},
["Gravid Repose Locus Used - Player [DNT]"] = {
366977,
},
["Unstable Quasar"] = {
366978,
366980,
366992,
367010,
370815,
},
["Quest UI Helper [DNT]"] = {
366981,
},
["Is Above Ground Level [DNT]"] = {
366982,
},
["[DNT] Wave Event Reset Controller Ping"] = {
366984,
},
["Port to Zereth Mortis"] = {
366985,
366986,
366987,
366988,
366989,
366990,
366991,
},
["Is in Inner Chamber [DNT]"] = {
366993,
},
["[DNT] Pet Safety Trigger"] = {
366998,
367012,
367023,
},
["Credit - Eject"] = {
367005,
},
["Darion and Bolvar RP Heard"] = {
367008,
},
["RP Chat Bubble on Bolvar"] = {
367011,
370859,
},
["Broker Translocation Matrix"] = {
367013,
},
["[DNT] Clones Up"] = {
367018,
},
["[DNT] Cancel Clones Up"] = {
367019,
},
["Xy'rath's Booby-Trapped Cache"] = {
367021,
},
["[DNT] Pet Exclusion Aura"] = {
367022,
},
["Maw Firing at Automa Cosmetic"] = {
367024,
367025,
},
["Xy'rath's Opened Cache"] = {
367026,
},
["Teleporter Tile Visual [DNT]"] = {
367028,
367033,
367034,
367035,
},
["Pretty Flower Crown"] = {
367029,
},
["Xy'rath's Spare Outfit"] = {
367036,
453927,
},
["Maw Laser Teleport"] = {
367038,
367039,
367040,
367044,
367045,
367046,
},
["Automa Laser Teleport"] = {
367041,
367042,
367043,
367047,
367048,
367049,
},
["Red Velvet Delicacy"] = {
367052,
367057,
},
["Enlightened Pondering"] = {
367056,
},
["Arcane Barrier Pass"] = {
367072,
},
["[DNT] Around Genesis Fields"] = {
367074,
},
["Primeval Snare"] = {
367076,
367077,
},
["Phase Barrier"] = {
367078,
},
["Seismic Tremors"] = {
367079,
367080,
367082,
367949,
368744,
368907,
368985,
368987,
369247,
369248,
},
["Change Grip Aura Stacks (Current Target) [DNT]"] = {
367101,
},
["Change Grip Aura Stacks (Self) [DNT]"] = {
367102,
388158,
389428,
},
["[DNT] Senses Sync Area Limit"] = {
367103,
},
["[DNT]  Ping Firim Clone"] = {
367107,
},
["Mounting Hunger"] = {
367110,
},
["[DNT] Ping Firim RTC Done"] = {
367112,
},
["[DNT] Ping Poco RTC Done"] = {
367113,
},
["[DNT] Destroy All Eggs!"] = {
367116,
},
["[DNT] Carrying Eggs"] = {
367118,
},
["Vantus Rune: Skolex, the Insatiable Ravener"] = {
367120,
367121,
},
["Vantus Rune: Dausegne, the Fallen Oracle"] = {
367125,
367126,
},
["Vantus Rune: Prototype Pantheon"] = {
367127,
367128,
},
["Vantus Rune: Lihuvim, Principal Architect"] = {
367129,
367130,
},
["Vantus Rune: Halondrus the Reclaimer"] = {
367131,
367132,
},
["Vantus Rune: Anduin Wrynn"] = {
367133,
367134,
},
["Vantus Rune: Lords of Dread"] = {
367135,
367136,
},
["[DNT] Pollinate"] = {
367137,
},
["[DNT] Scale Up"] = {
367138,
},
["Vantus Rune: Rygelon"] = {
367139,
367140,
},
["Hazard Blocker Check [DNT]"] = {
367141,
387557,
388157,
389427,
391540,
397497,
},
["Vantus Rune: The Jailer, Zovaal"] = {
367142,
367143,
},
["[DNT] Pollinate Complete!"] = {
367145,
},
["Random Falling Debris"] = {
367146,
},
["[DNT] Summon Treasure"] = {
367149,
367396,
367452,
1284711,
},
["Create Awakened Earth"] = {
367152,
},
["[DNT] Full Scale"] = {
367153,
},
["Wind's Guidance: Thunder Lizard"] = {
367154,
},
["Perception!"] = {
367155,
},
["Resourceful!"] = {
367158,
},
["[DNT] Pollen Visual"] = {
367160,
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
["NPC Ancient Translocator Teleport Cosmetic"] = {
367164,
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
["RTC: Dragons!"] = {
367168,
375007,
},
["Nascent Servitor Defeated"] = {
367169,
},
["RP Scene 0025 Convo"] = {
367174,
369309,
369310,
},
["Construction Site Duration [DNT]"] = {
367182,
},
["RP Scene 0031 Convo"] = {
367183,
},
["RP Scene 0032 Convo"] = {
367184,
369057,
},
["Play Either Scene 031 or 032"] = {
367185,
},
["[DNT] Passed Through"] = {
367188,
},
["Helpful Workshop Bot"] = {
367189,
},
["JZB Test Mount"] = {
367190,
},
["Xy'rath's Signature Saber"] = {
367191,
},
["Progenitor Bulwark"] = {
367193,
367194,
},
["Trapdoor Area Trigger"] = {
367195,
},
["Visual: Taunt [DNT]"] = {
367196,
},
["Trapdoor Aura"] = {
367197,
},
["Unstable Progenitor Relic"] = {
367199,
},
["Jiro Musical Circle"] = {
367202,
367203,
367204,
367205,
367207,
367208,
367209,
367210,
},
["Corrupting Strikes"] = {
367211,
367212,
},
["Ping Mi"] = {
367213,
367219,
},
["Ping Fa"] = {
367216,
},
["Ping So"] = {
367218,
},
["Unstable Ephemera"] = {
367220,
367221,
},
["Bearing the Light"] = {
367223,
},
["Spiritbloom"] = {
367226,
367230,
367231,
382731,
409894,
1244312,
},
["Reverberating Torment"] = {
367227,
367228,
},
["Cleanse Radiance"] = {
367229,
},
["Ping Watch Buff"] = {
367232,
},
["Add Aura Stacks - Progenitor Power + 90 (DNT)"] = {
367233,
},
["Channel: Look Through Right Eye [DNT]"] = {
367234,
},
["Aura: Dirt Climber's Gear [DNT]"] = {
367235,
371800,
},
["Portable Potion Pack"] = {
367237,
},
["Summon [DNT]"] = {
367239,
367525,
401028,
425158,
463221,
1214061,
1234854,
1269359,
1279085,
},
["Set Floor Layout P3"] = {
367240,
},
["The First Sigil"] = {
367241,
},
["Elegy of the Eternals"] = {
367246,
369438,
369439,
369544,
},
["The Broken Ward"] = {
367247,
},
["Ping Creatures [DNT]"] = {
367249,
},
["Viridian Spotlight"] = {
367250,
},
["Diminutive Trial"] = {
367252,
},
["Towering Trial"] = {
367253,
},
["Massive Progenitor Relic"] = {
367274,
},
["Crippling Ephemera"] = {
367275,
367276,
},
["Tainted Progenitor Relic"] = {
367277,
},
["Enfeebling Ephemera"] = {
367278,
367279,
},
["P2 Health Trigger"] = {
367280,
367282,
434735,
434976,
},
["P3 Health Trigger"] = {
367281,
367287,
434984,
434985,
},
["Clear All Blood of Azeroth"] = {
367284,
},
["[DNT] Place Eggs Visual"] = {
367291,
},
["Offering to the First Ones"] = {
367293,
},
["Sheep Soul"] = {
367295,
},
["Bat Soul"] = {
367296,
},
["Cosmic Implosion"] = {
367298,
},
["Contribute: Hunting Supply Crate"] = {
367300,
},
["Plainshunt Supplies"] = {
367301,
},
["Quest Complete: Climb (Dirt) (JDA)"] = {
367302,
},
["Overload Cache"] = {
367305,
367334,
367335,
},
["Play Movie: [ARF] Anduin Raid Finale"] = {
367306,
},
["Architect's Ingenuity"] = {
367307,
368203,
368937,
368976,
},
["Play Movie Jailer Raid Finale"] = {
367308,
},
["Play RTC/Movie: [JPS] Jailer Raid Intro"] = {
367309,
},
["Shimmering Bombardment"] = {
367310,
367312,
367313,
367314,
},
["[DNT] Abandon - Questgiver Returns"] = {
367311,
},
["Gastropod Prototyping"] = {
367315,
},
["Wild Walkie"] = {
367317,
367338,
},
["Overcharged Stinger"] = {
367318,
},
["Licked"] = {
367322,
367339,
},
["Rings Cosmetic"] = {
367324,
},
["Prismatic Brilliance"] = {
367325,
},
["Brilliantly Critical"] = {
367327,
},
["Jump Forward"] = {
367328,
},
["Shell Fling"] = {
367329,
},
["Ephemeral Profusion"] = {
367330,
},
["Singing Circle"] = {
367331,
},
["Positive Learning"] = {
367332,
367425,
},
["Pocket Protoforge"] = {
367333,
368710,
368723,
368726,
},
["Brood of the Endless Feast"] = {
367336,
},
["Adaptive Subroutines"] = {
367342,
367343,
},
["Powerful Leap"] = {
367346,
418315,
},
["[DND] Upgrades - Talent - Glyphic 2 - Keep More Buffs - Rank 3"] = {
367348,
},
["Ensemble: Wanderer's Midnight Trappings"] = {
367350,
},
["Achievement Orb"] = {
367359,
},
["Kill Credit: Archives Rescued"] = {
367360,
},
["Climb: Progression Aura [DNT]"] = {
367362,
},
["[DNT] Nest Hit Ground Validate"] = {
367368,
},
["[DNT] Summon Bees"] = {
367373,
},
["Pocopoc"] = {
367376,
},
["Ride Orb (DNT)"] = {
367378,
},
["Leaf Storm"] = {
367379,
367380,
},
["Wild Walkies"] = {
367385,
},
["Glyph of the Spectral Lupine"] = {
367387,
367389,
},
["Spectral Lupine"] = {
367388,
},
["Glyph of the Spectral Vulpine"] = {
367391,
367393,
},
["Spectral Vulpine"] = {
367392,
},
["Rune of Damnation Achievement Visual"] = {
367401,
},
["Is On Summit [DNT]"] = {
367402,
},
["Negative Learning"] = {
367403,
367423,
},
["Achievement Collection"] = {
367404,
},
["Eternal Augmentation"] = {
367405,
},
["Sodiate Burns"] = {
367406,
},
["Unrepair Armor"] = {
367413,
368171,
368174,
368219,
},
["Path of the Streetwise Merchant"] = {
367416,
},
["[DNT] Boss Emote - Controller Siphoning Power"] = {
367417,
},
["Channel: Push Water Current [DNT]"] = {
367419,
377530,
},
["Conduits for Free"] = {
367421,
},
["Ritual of Domination"] = {
367432,
367437,
},
["[DNT] Kicked the Hornet's Nest"] = {
367434,
},
["[DNT] Set to Has Kicked Record"] = {
367435,
},
["[DNT] Cancel Kicked the Hornet's Nest"] = {
367436,
},
["Conversation - Suramar Incubus"] = {
367439,
},
["[DNT] Complete Tracking Quest"] = {
367441,
376589,
376590,
376591,
376594,
376649,
376651,
376652,
376653,
376654,
384555,
384716,
392156,
392588,
396185,
398639,
398644,
398648,
398662,
398670,
398674,
399758,
400048,
408118,
408135,
408329,
420057,
426353,
443002,
1225776,
},
["[DNT] Summon Nest"] = {
367442,
},
["Conversation - Azsuna Incubus"] = {
367443,
},
["Conversation - Highmountain Incubus"] = {
367444,
},
["Conversation - Stormheim Incubus"] = {
367445,
},
["Conversation - Val'sharah Incubus"] = {
367448,
},
["Minimize"] = {
367453,
367497,
},
["Wasp Egg"] = {
367454,
},
["Brilliantly Masterful"] = {
367455,
},
["Pocopoc Minimized"] = {
367456,
},
["Brilliantly Versatile"] = {
367457,
},
["Brilliantly Hasty"] = {
367458,
},
["Squished Egg"] = {
367459,
},
["Hatching Wasp"] = {
367460,
},
["Cancel Minimize"] = {
367461,
},
["[DNT] Nest Summon Gone Tracker"] = {
367462,
},
["[DNT] Summon Devourers"] = {
367463,
},
["Lucky Flip"] = {
367464,
},
["Heads"] = {
367466,
},
["Tails"] = {
367467,
},
["Enable Anduin Taxi Node"] = {
367468,
},
["Protector's Diffusion Implement"] = {
367470,
367471,
367472,
},
["Pocopoc Energy Bar"] = {
367474,
367475,
},
["Re"] = {
367477,
},
["[DNT] Do"] = {
367478,
},
["[DNT] Re"] = {
367479,
},
["[DNT] Mi"] = {
367480,
},
["Bloody Bite"] = {
367481,
384136,
396654,
},
["[DNT] Fa"] = {
367482,
},
["[DNT] Sparkle  Rune"] = {
367483,
},
["Vicious Clawmangle"] = {
367484,
367485,
384150,
},
["Dust Wave"] = {
367486,
},
["La"] = {
367487,
},
["Mi"] = {
367490,
},
["Ti"] = {
367491,
},
["Do"] = {
367492,
},
["Fa"] = {
367493,
},
["Shikaar Lightning Rod"] = {
367498,
},
["Syllabic Recall"] = {
367499,
},
["Hideous Cackle"] = {
367500,
400386,
1214680,
},
["[DNT] Locks Visual"] = {
367501,
},
["Steady Blast"] = {
367502,
367522,
},
["Hyperlight Burst"] = {
367508,
},
["Limited Supply"] = {
367513,
},
["Inspecting Goods"] = {
367514,
},
["Remove Potion Stack"] = {
367515,
},
["Ping Creatures 2 [DNT]"] = {
367520,
},
["Bone Bolt"] = {
367521,
382621,
472072,
},
["Unbearable Power"] = {
367523,
},
["Broker Spawn"] = {
367524,
368400,
471194,
},
["Decimator Missile"] = {
367527,
},
["Diverted Life Shield"] = {
367530,
368383,
368903,
},
["Major Devourer Portal"] = {
367531,
},
["Major Rift Siphon"] = {
367532,
},
["Skolex Emerge"] = {
367533,
},
["Rift Siphon"] = {
367534,
},
["Skitter Cosmetic"] = {
367535,
},
["Extractor Activation"] = {
367536,
},
["Destroy Mawsworn"] = {
367537,
367538,
367654,
},
["Reformation Blast"] = {
367549,
},
["[DNT] Cancel all Rune Auras"] = {
367550,
},
["Recalling"] = {
367551,
},
["[DNT] Complete Puzzle Tracking Quest"] = {
367552,
},
["Dark Purge"] = {
367554,
367569,
},
["Optimal Core Temperature"] = {
367555,
},
["Dragonhawk Soul"] = {
367558,
},
["Elekk Soul"] = {
367559,
},
["Tallstrider Soul"] = {
367560,
},
["Pig Soul"] = {
367562,
},
["[DNT] Screechflight Beam Channeling"] = {
367564,
},
["Create Awakened Ire"] = {
367567,
},
["Protopological Transformation"] = {
367568,
},
["Under Fire"] = {
367570,
},
["Genesis Bulwark"] = {
367573,
},
["Ensemble: Darkmoon Harlequin's Bells"] = {
367579,
},
["Combatant Detects Player"] = {
367580,
367581,
},
["Ensemble: Vagabond's Violet Threads"] = {
367582,
},
["Ensemble: Wanderer's Violet Trappings"] = {
367583,
},
["Ambient Decay"] = {
367584,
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
["Draconium Knuckles"] = {
367595,
},
["Draconium Dirk"] = {
367596,
},
["Draconium Stiletto"] = {
367597,
},
["Draconium Great Mace"] = {
367598,
},
["Draconium Sword"] = {
367599,
},
["Draconium Axe"] = {
367600,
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
["Explorer's Plate Bracers"] = {
367609,
},
["Explorer's Plate Boots"] = {
367610,
},
["Explorer's Expert Clasp"] = {
367611,
},
["Allied Wristguard of Companionship"] = {
367614,
395965,
396174,
},
["Allied Chestplate of Generosity"] = {
367615,
},
["Infurious Warboots of Impunity"] = {
367616,
371841,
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
["Empowered Wicked Star"] = {
367621,
367631,
367632,
367634,
369353,
},
["Primal Molten Defender"] = {
367622,
},
["Shield of the Hearth"] = {
367623,
372031,
372032,
},
["Mirror Aura"] = {
367626,
},
["Ensemble: Trapper's Munitions"] = {
367627,
},
["Ensemble: Chains of the Honored Valarjar"] = {
367633,
},
["[DNT] Check for Senses Sync Already Up"] = {
367635,
},
["{DNT} Cancel Senses Sync Aura"] = {
367636,
},
["Ensemble: Wanderer's Azure Trappings"] = {
367637,
},
["Ensemble: Vagabond's Azure Threads"] = {
367638,
},
["Clear Fleet-Feather"] = {
367639,
367640,
},
["Trigger P1 A Broadcast [DNT]"] = {
367641,
},
["Dominate Manifestation"] = {
367642,
},
["Trigger P1 B Broadcast [DNT]"] = {
367644,
},
["Trigger P2 A Broadcast [DNT]"] = {
367645,
},
["Trigger P2 B Broadcast [DNT]"] = {
367646,
},
["Trigger P3 A Broadcast [DNT]"] = {
367647,
},
["Trigger P3 B Broadcast [DNT]"] = {
367648,
},
["Trigger P3 C Broadcast [DNT]"] = {
367649,
},
["Trigger P3 D Broadcast [DNT]"] = {
367650,
},
["Tenacity of the Survivor"] = {
367651,
},
["Poison Chomp"] = {
367652,
368155,
},
["[DNT] Pylon Activation Credit"] = {
367653,
},
["Drawing the Light"] = {
367658,
},
["Visual: Disappear [DNT]"] = {
367667,
},
["Visual: Time Ending [DNT]"] = {
367668,
},
["Manifest Pattern"] = {
367669,
},
["Heartbond Lupine"] = {
367673,
367704,
},
["Nether-Gorged Greatwyrm"] = {
367676,
},
["Flight Path Backup [DNT]"] = {
367677,
},
["Scaling"] = {
367678,
},
["Summon Blasphemy"] = {
367679,
387160,
},
["Vombata's Headbutt"] = {
367682,
367687,
367689,
},
["Azeroth Health Monitor"] = {
367683,
},
["Azeroth Health Trigger"] = {
367685,
},
["[DNT] Afterlife Core Spawn"] = {
367690,
367691,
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
["Schematic Reintegration: Heartbond Lupine"] = {
367703,
},
["Crucible"] = {
367706,
},
["Frostfire Alloy"] = {
367712,
},
["Obsidian Seared Alloy"] = {
367713,
},
["Infurious Alloy"] = {
367714,
},
["Lupine's Slash"] = {
367722,
367726,
},
["Apply Blackrock Barding"] = {
367725,
367727,
},
["Deathwing Followers: Force Reaction"] = {
367730,
},
["[DNT] Teleport Out of Vessel Chamber"] = {
367731,
},
["Egbob"] = {
367732,
},
["Raptora's Wisdom"] = {
367733,
367734,
},
["Hum A [DNT]"] = {
367736,
},
["Hum B [DNT]"] = {
367737,
},
["Hum C [DNT]"] = {
367738,
},
["Seeing Eye Marmoset"] = {
367743,
},
["Open Window: Explorers - Cataloger's Camp [DNT]"] = {
367744,
},
["Camera: UI Widget + Progression [DNT]"] = {
367745,
448447,
},
["Buzzworth"] = {
367748,
},
["Film"] = {
367749,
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
["[DNT] Invis"] = {
367757,
},
["[DNT] See Ball"] = {
367758,
},
["Cosmic Buffet"] = {
367760,
367761,
367762,
},
["[DNT] Create Item"] = {
367766,
418601,
418764,
418765,
418766,
422645,
422650,
422657,
422658,
422660,
422661,
422662,
422664,
451915,
1221554,
1259400,
1284749,
},
["[DNT] Destroy Item"] = {
367767,
397517,
413098,
432328,
433267,
462975,
},
["Garrlok"] = {
367768,
},
["Banish Soul"] = {
367771,
},
["Mirror Image Spawn (Ignore Phase Shift, Ghost Cosmetics)"] = {
367772,
},
["Water Beam 2"] = {
367773,
},
["Cancel Lost Soul"] = {
367774,
},
["Exiled Soul"] = {
367775,
},
["Crushhoof"] = {
367778,
},
["Cosmic Formations"] = {
367779,
367780,
367781,
},
["Hidden Cooldown for Glimmer of Satisfaction [DNT]"] = {
367782,
},
["Award Glimmer of Satisfaction [DNT]"] = {
367783,
},
["Reload Film"] = {
367786,
},
["Brandish Ranseur"] = {
367787,
},
["Shoo Pest [NYI]"] = {
367789,
},
["[DNT] Armored Dog Dissolve In"] = {
367790,
},
["Pictronic Gadget Upgrade"] = {
367791,
},
["Quick Draw Film Holster"] = {
367793,
},
["Lucky Rock"] = {
367794,
},
["Watcher of the Huntress"] = {
367800,
},
["Pulsating Riftshard"] = {
367802,
368747,
368775,
},
["Cache of Acquired Treasures"] = {
367804,
367805,
},
["[DNT] Summon: Aethas"] = {
367806,
367845,
367856,
},
["Earthbreaker's Impact"] = {
367808,
368634,
369068,
369069,
369070,
},
["[DNT] Ping Summons - SE"] = {
367809,
367810,
367812,
},
["[DNT] Maintain Summons: Aethas - SE"] = {
367811,
},
["Under Construction - Preview Visual (JDA)"] = {
367814,
},
["[DNT] Cancel Summons"] = {
367816,
367849,
367860,
368876,
368882,
407722,
414736,
414737,
414738,
},
["RP Scene 009 Trash Event Started Convo"] = {
367817,
},
["[DNT] Ping Ward - SE"] = {
367818,
},
["Blasphemous Existence"] = {
367819,
387162,
},
["Generic Interact Gold Alpha"] = {
367820,
},
["[DNT] Activating Ward"] = {
367821,
},
["[DNT] Summon: Rommath"] = {
367822,
367846,
367857,
},
["[DNT] Maintain Summons: Rommath - SE"] = {
367823,
},
["RP Scene 009 Trash Event Ended Convo"] = {
367825,
},
["Savage Green Battle Turtle"] = {
367826,
},
["Council Trash Room Cleared"] = {
367827,
367828,
},
["Deliberate Corruption"] = {
367831,
},
["Waterfall Splash [DNT]"] = {
367833,
385692,
385821,
385826,
386155,
391697,
391702,
391703,
391704,
391706,
},
["Elder Ara Leaves ZM [DNT]"] = {
367834,
},
["Reclaimer's Intensity Core"] = {
367835,
367836,
368894,
368932,
},
["Halondrus"] = {
367837,
},
["Visual: Reading [DNT]"] = {
367839,
407662,
1221514,
1251894,
},
["[DNT] Ping Summons - SW"] = {
367842,
367843,
367844,
},
["[DNT] Maintain Summons: Rommath - SW"] = {
367847,
},
["[DNT] Maintain Summons: Aethas - SW"] = {
367848,
},
["[DNT] Ping Ward - SW"] = {
367850,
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
["[DNT] Ping Summons - N"] = {
367853,
367854,
367855,
},
["[DNT] Maintain Summons: Rommath - N"] = {
367858,
},
["[DNT] Maintain Summons: Aethas - N"] = {
367859,
},
["Stabilized Elemental"] = {
367861,
},
["[DNT] Ping Ward - N"] = {
367862,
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
373028,
374652,
396912,
1241510,
1241890,
1242099,
1244612,
1279018,
1279059,
1279737,
1281330,
1281380,
1287160,
1287335,
},
["Armored Siege Kodo"] = {
367875,
},
["[DNT] TEST LAUNCHER"] = {
367876,
},
["Zereth Mortis Optional Reagent"] = {
367878,
},
["Intrusive Thoughtcage"] = {
367885,
368785,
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
["[DNT] Side 10 - Pt 1 - Ping Wave Controller"] = {
367899,
},
["Celestial Infusion"] = {
367907,
1241059,
},
["Restabilized Area (DNT)"] = {
367908,
},
["Resonant Rage"] = {
367910,
367937,
},
["Resonant Gossamer"] = {
367911,
367938,
},
["Resonant Carapace"] = {
367912,
367939,
},
["Resonant Mucus"] = {
367913,
367940,
},
["Resonant Regrowth"] = {
367914,
367941,
},
["Summon Decay"] = {
367919,
367920,
367923,
},
["Grim Eclipse"] = {
367924,
368645,
369287,
369294,
369318,
},
["Scars of Fraternal Strife"] = {
367929,
367930,
},
["Chains of Domination"] = {
367931,
368643,
369045,
},
["Lion's Hope"] = {
367950,
368689,
},
["Remnant's Despair"] = {
367951,
368690,
},
["Singularity Supreme"] = {
367952,
368845,
368863,
368865,
},
["Twisted Judgment"] = {
367953,
369046,
369067,
369071,
369097,
369163,
369165,
369183,
369238,
},
["[DNT] Frisson Fight"] = {
367956,
},
["Preservation"] = {
367959,
412889,
},
["[DNT] Trigger Berserk"] = {
367964,
},
["Primed"] = {
367965,
367966,
368074,
},
["Ensemble: Battlewraps of the Honored Valarjar"] = {
367967,
},
["Untamed Verdure Treasure 01 [DNT]"] = {
367969,
},
["Prodigious Sands"] = {
367971,
367972,
367973,
367977,
367978,
},
["Override Security"] = {
367982,
367983,
},
["Security Override"] = {
367984,
},
["[DNT] On Complete Cover"] = {
367997,
368181,
},
["[DNT] Place Unpowered Keystone Sound"] = {
368008,
},
["Jailer Intro Complete Quest"] = {
368009,
},
["Jailer Finale Complete Quest"] = {
368010,
},
["Anduin Finale Complete Quest"] = {
368011,
},
["Bloated Rot Pool"] = {
368014,
368015,
},
["Punisher Mine Knockdown"] = {
368017,
},
["Kinetic Resonance"] = {
368024,
368062,
},
["Sundering Resonance"] = {
368025,
368061,
368441,
},
["Pocopoc Ride Vehicle"] = {
368026,
},
["Despawn Summoned Vehicle"] = {
368028,
},
["Bouncing Bufonid"] = {
368029,
368030,
},
["Provis Wax"] = {
368038,
},
["Vy Relic"] = {
368040,
},
["[DNT] Ping Console"] = {
368041,
},
["Brood Sacks"] = {
368042,
368043,
368044,
},
["Infected Pustules"] = {
368045,
},
["Cosmic Web"] = {
368047,
},
["Wo Relic"] = {
368049,
},
["Automa Integration"] = {
368050,
},
["Cosmic Webbing"] = {
368052,
},
["Urh Relic"] = {
368053,
},
["[DNT] Console A"] = {
368055,
},
["[DNT] Console B"] = {
368056,
},
["[DNT] Console C"] = {
368057,
},
["[DNT] Console D"] = {
368058,
},
["[DNT] Console E"] = {
368059,
},
["Construct Automa"] = {
368064,
368160,
},
["Construct Vy Automa"] = {
368065,
},
["Construct Urh Automa"] = {
368066,
},
["Construct Wo Automa"] = {
368067,
},
["Firim's Sample Container"] = {
368068,
},
["Preservation or Devastation"] = {
368072,
},
["Drifting Field"] = {
368078,
},
["Quickening Field"] = {
368079,
},
["Dark Quasar"] = {
368080,
368082,
368084,
368393,
368461,
368462,
368467,
368468,
368469,
368470,
368471,
368472,
368473,
368474,
368475,
1279420,
1279436,
1281484,
1282469,
1282470,
1285559,
1285560,
1285561,
},
["Fatiguing Roar"] = {
368085,
},
["Firim's Specimen Container"] = {
368086,
368088,
368107,
368108,
368109,
368110,
368111,
368112,
368113,
368114,
368116,
368118,
368121,
},
["Play RTC: Traitors! [DNT]"] = {
368102,
},
["Acceleration Field"] = {
368103,
368104,
},
["Colossal Plaguespew Mawrat"] = {
368105,
},
["Summon Vy Relic (A)"] = {
368106,
369306,
},
["Summon Wo Relic (B)"] = {
368115,
369307,
},
["Summon Urh Relic (C)"] = {
368117,
369308,
},
["Play RTC: Firing Squad [DNT]"] = {
368119,
},
["Kill Credit / Teleport for Firing Squad [DNT]"] = {
368120,
},
["[DNT] Orb Visual"] = {
368122,
386913,
389589,
1233624,
},
["Quest Complete: Camera (JDA)"] = {
368123,
},
["Armored Golden Pterrordax"] = {
368126,
},
["Colossal Wraithbound Mawrat"] = {
368128,
},
["Kill Credit / Teleport for Exploding Through [DNT]"] = {
368131,
},
["[DNT] Ping Wave Controller - W1 Start Ping"] = {
368132,
},
["Play RTC: Exploding Through [DNT]"] = {
368133,
},
["Maintain Summon: The Lost Vikings: Summon Vikings"] = {
368135,
},
["[DNT] Ping Wave Controller - Side 10 - Wave Reset Ping"] = {
368137,
},
["[DNT] Side 10 - Pt 2 - Ping Wave Controller"] = {
368138,
},
["Bow Aura"] = {
368139,
},
["[DNT] Ping Wave Controller - W2 Start Ping"] = {
368140,
},
["[DNT] Beetle Enhancement"] = {
368141,
},
["[DNT] Side 10 - Pt 3 - Ping Wave Controller"] = {
368142,
},
["[DNT] Ping Wave Controller - W3 Start Ping"] = {
368143,
},
["[DNT] Ongoing Wave Aura"] = {
368144,
},
["Play RTC: Schnottz So Fast [DNT]"] = {
368148,
},
["Play RTC: Tailgunner! [DNT]"] = {
368150,
},
["[DNT] Ping Wave Controller - W3 Complete Ping"] = {
368151,
},
["[DNT] Reset Teleport"] = {
368152,
},
["Tailgunner! Plane Section [DNT]"] = {
368154,
},
["Zereth Overseer"] = {
368158,
},
["Wo Cloaking Field"] = {
368162,
368244,
370448,
},
["Sticky Venom"] = {
368163,
368191,
},
["[DNT] Finish Line"] = {
368164,
},
["[DNT] Summon Chest Cover"] = {
368165,
406424,
},
["Charged Barrage"] = {
368166,
368167,
368168,
368169,
433861,
},
["Defense Drone"] = {
368170,
},
["Examine Potion"] = {
368173,
},
["Defensive Sweep"] = {
368175,
368177,
},
["[DNT] Racing Bell"] = {
368179,
},
["Cancel Fragments"] = {
368180,
},
["Vy Fortification Protocol"] = {
368183,
},
["Wo Regeneration Pattern"] = {
368184,
},
["[DNT] Conditioned Vis"] = {
368185,
},
["Play RTC: Fall of Neferset City [DNT]"] = {
368189,
},
["Teleport for Fall of Neferset City [DNT]"] = {
368190,
},
["Play RTC: Harrison Jones and the Temple of Uldum [DNT]"] = {
368201,
},
["Teleport for Harrison Jones and the Temple of Uldum [DNT]"] = {
368202,
},
["Missing Armor"] = {
368204,
},
["Egg Smash!"] = {
368214,
},
["[DNT] Goodbye"] = {
368217,
},
["Kill Twisted Worldeaters"] = {
368222,
368227,
},
["Ensemble: Barkbinds of the Archdruid's Nightmare"] = {
368236,
1218925,
},
["Summon Relics"] = {
368237,
368628,
369305,
},
["Decrypted Urh Cypher"] = {
368239,
},
["Decrypted Vy Cypher"] = {
368240,
368495,
368496,
368499,
},
["Decrypted Wo Cypher"] = {
368241,
},
["Resonant Bloodlust"] = {
368245,
},
["Shattered Debris"] = {
368246,
368247,
369803,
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
["[DNT] Ceremony"] = {
368252,
368266,
375610,
},
["Throw Magical Excavators"] = {
368253,
},
["[DNT] Cancel Ceremony"] = {
368254,
},
["Overdrive Core"] = {
368255,
},
["Magical Excavation"] = {
368256,
382012,
},
["Eternity Overdrive"] = {
368257,
368529,
368530,
369266,
},
["Add Crown"] = {
368258,
},
["Relic Keeper"] = {
368268,
369304,
369964,
370017,
},
["[DNT] Waiting for Ch 01 RP to end"] = {
368269,
},
["Ensemble: Wanderer's Crimson Trappings"] = {
368270,
},
["[DNT] Screechflight Egg Omni-Channeling"] = {
368271,
},
["Ensemble: Vagabond's Crimson Threads"] = {
368272,
},
["Acquired Mace"] = {
368652,
368655,
},
["Summon and Maintain Gnoll Monarch, Unmounted"] = {
368274,
},
["Binding Heals"] = {
368275,
},
["Bushel of Mysterious Fruit"] = {
368278,
368281,
368284,
368290,
368291,
368300,
368302,
},
["Summon Gnoll Monarch, Unmounted"] = {
368279,
},
["Desecration Barrier"] = {
368282,
},
["Dismiss Gnoll Monarch"] = {
368285,
},
["Toxic Trap"] = {
368286,
368287,
368296,
368297,
368299,
},
["Scalecommander Viridia Conversation"] = {
368293,
},
["Charged Sentry"] = {
368295,
},
["Ensemble: Battleplate of the Honored Valarjar"] = {
368301,
},
["Summon Gnoll Monarch, Mounted"] = {
368303,
},
["Summon and Maintain Gnoll Monarch, Mounted"] = {
368304,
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
["Activate EGGSPLOSION"] = {
368309,
368311,
368795,
},
["[DNT] Cancel Q5 Convos"] = {
368310,
},
["Arsenal: Ruby Felfire Armaments"] = {
368312,
},
["[DNT] Mark Complete"] = {
368313,
430502,
},
["Buttercup"] = {
368314,
},
["Infested Automa Core"] = {
368316,
},
["To'no is Near"] = {
368317,
},
["Summon To'no"] = {
368318,
},
["Vine-Choked Protector Ping (DNT)"] = {
368319,
},
["Light Acid Pool"] = {
368321,
},
["Song Notes"] = {
368323,
},
["Add Keystone Affix: Encrypted"] = {
368328,
},
["Summon and Maintain Riding Slime"] = {
368330,
},
["Summon Riding Slime"] = {
368331,
},
["Anduin Achievement Spawn Cosmetics"] = {
368333,
},
["Haunting Memory"] = {
368335,
432892,
},
["[DNT] Wombat Enhancement"] = {
368336,
},
["[DNT] Snail Enhancement"] = {
368337,
},
["[DNT] Elemental Enhancement"] = {
368338,
},
["[DNT] Spider Enhancement"] = {
368339,
},
["Entangled in Gossamer"] = {
368340,
},
["Envenomed by Gossamer"] = {
368341,
},
["Geomental Regrowth"] = {
368342,
},
["Geomental Regrowth Shatter"] = {
368343,
},
["Seeking Threats"] = {
368344,
368345,
},
["Omega Glyphs"] = {
368346,
},
["Omega Glyph"] = {
368347,
368348,
368349,
368350,
368351,
368352,
368353,
368354,
368358,
},
["Omega Detonation"] = {
368355,
368356,
368357,
368359,
368360,
368361,
368362,
},
["Set Floor Layout Open"] = {
368367,
},
["[DNT] Inside Decloaker Area"] = {
368369,
},
["[DNT] Grunt Glitch"] = {
368372,
},
["Engulfing Hunger"] = {
368373,
368374,
},
["Devoured Ground"] = {
368378,
},
["Elementally Imbued"] = {
368380,
400655,
400656,
},
["[DNT] Ability 00 - Periodic"] = {
368382,
373142,
375432,
375537,
377784,
378045,
378135,
378931,
},
["Cancel P2 Health Trigger"] = {
368384,
},
["Cancel P3 Health Trigger"] = {
368385,
},
["Teachings of the Elders"] = {
368389,
},
["Wellspring Ritual Start"] = {
368390,
},
["Wellspring Ritual finish"] = {
368391,
},
["Temper Tantrum"] = {
368396,
368416,
368477,
449201,
449202,
},
["Puncturing Strikes"] = {
368402,
},
["[DND] Spawn Visual State 00"] = {
368404,
373134,
374962,
375498,
},
["Last Moments"] = {
368410,
},
["Honey Toss"] = {
368411,
},
["Time of Need"] = {
368412,
368415,
368435,
},
["Meat Toss"] = {
368414,
384415,
384416,
},
["Cloth Toss"] = {
368417,
},
["[DNT] Proc On Combat"] = {
368419,
373136,
374981,
375534,
377775,
378044,
378133,
378930,
},
["Protoflesh Toss"] = {
368421,
},
["Pie Toss"] = {
368422,
},
["Melon Toss"] = {
368425,
},
["[DND] Area Trigger Visual"] = {
368426,
373132,
373890,
},
["[DNT] Turn Valve Sound"] = {
368427,
},
["Purging Light"] = {
368428,
419672,
419695,
},
["Restore Resources"] = {
368436,
368438,
},
["Cosmic Tides"] = {
368440,
368445,
368446,
368447,
368448,
368449,
},
["Ritual Infusion"] = {
368442,
},
["Dimensional Twin"] = {
368450,
},
["Guardian Bulwark"] = {
368457,
368458,
},
["Guardian Assault"] = {
368459,
368460,
},
["Banishment Protocol"] = {
368478,
},
["Q4 Start RP Conversation [DNT]"] = {
368479,
},
["[DNT] Proc On Death"] = {
368480,
373175,
374977,
375524,
377777,
378050,
378138,
378936,
},
["Cosmetic - Channel"] = {
368481,
},
["[DNT] Proc On Death Effect"] = {
368482,
373176,
374983,
375527,
376416,
376423,
376424,
376425,
377792,
378052,
378140,
378942,
},
["Jaina Destroy Vanguard"] = {
368489,
368490,
},
["Decanter of Untapped Potential"] = {
368491,
},
["Urh Restoration"] = {
368494,
},
["Depositing"] = {
368498,
},
["Climb Tree"] = {
368500,
368501,
368503,
},
["Raptora Call"] = {
368502,
368504,
},
["Dismiss Gnoll Monarch Mounted"] = {
368505,
},
["Deadly Gust"] = {
368506,
},
["[DNT] Spell Ping - Lure Matriarch Conversation Over"] = {
368508,
},
["Prime Rage"] = {
368511,
},
["Stinger Flurry"] = {
368522,
368523,
},
["Quest Skip Enable Anduin Taxi Node"] = {
368531,
},
["Thrall Destroy Vanguard"] = {
368532,
368533,
},
["Sylvanas Destroy Vanguard"] = {
368534,
368535,
},
["Uther Destroy Vanguard"] = {
368536,
368537,
},
["Bolvar Destroy Vanguard"] = {
368538,
368539,
},
["Divine Armor"] = {
368548,
368549,
368550,
},
["Banshee's Grasp"] = {
368551,
368552,
368553,
},
["Dismiss Riding Slime"] = {
368554,
},
["[DNT] Unleashed"] = {
368555,
},
["Generic RP Spell"] = {
368556,
368762,
369082,
369083,
369095,
369096,
369206,
369209,
369211,
369213,
369246,
369249,
369250,
369251,
369311,
369312,
369447,
369450,
369676,
369678,
369692,
},
["Grant Cypher"] = {
368557,
368558,
},
["Teleport: Domination's Grasp"] = {
368563,
},
["Dark Bombardment"] = {
368567,
368568,
368569,
},
["Get Player and Monarch on Vehicle"] = {
368571,
},
["Devouring Helix"] = {
368572,
368608,
368617,
},
["[DNT] Complete Teleport"] = {
368574,
},
["Generic Trash Ability"] = {
368576,
},
["[DNT] Changed Color"] = {
368577,
368578,
368579,
},
["Shocklight Blast"] = {
368580,
368582,
368584,
},
["Abandon Riding Slime Quest"] = {
368581,
},
["Scent of Souls"] = {
368585,
368725,
},
["[DNT] Kick Ready"] = {
368586,
368594,
},
["Rabid Devourer Chomp"] = {
368587,
},
["[DNT] Hold Tight Ready"] = {
368595,
},
["[DNT] Command Ready"] = {
368596,
},
["[DNT] Pull the Reins Ready"] = {
368597,
},
["[DNT] Reins Ready"] = {
368598,
},
["Mawsworn Disruptor"] = {
368600,
},
["Skittering Nibbler"] = {
368602,
},
["[DNT] Side 10 - Matriarch Lure Convo Over"] = {
368603,
},
["Medium Acid Pool"] = {
368604,
},
["High Acid Pool"] = {
368605,
},
["Guided Aerial Tour!"] = {
368606,
},
["Shocklight Pylon"] = {
368607,
},
["[DNT] Side 10 - Abandon Event"] = {
368609,
},
["Owen Debug"] = {
368611,
},
["Hold Tight!"] = {
368614,
},
["[DND] Ride Vehicle Immunities"] = {
368618,
},
["Deatheater Venom"] = {
368619,
},
["Grace of the First Ones"] = {
368622,
},
["[DNT] Kill Credit: Incense Placed"] = {
368625,
},
["Smuggled Relics"] = {
368627,
},
["[DNT] Tracking Aura"] = {
368629,
374423,
},
["[DNT] Burning Incense"] = {
368630,
},
["Shocking Cosmetic"] = {
368631,
390265,
390266,
},
["The First Rune"] = {
368635,
368850,
},
["The Second Rune"] = {
368636,
},
["The Third Rune"] = {
368637,
},
["The Fourth Rune"] = {
368638,
368639,
},
["The Final Rune"] = {
368641,
368642,
},
["Acquired Sword"] = {
368649,
368657,
},
["Acquired Axe"] = {
368650,
368656,
},
["Acquired Wand"] = {
368653,
368654,
},
["Teleport to Krev'rel"] = {
368658,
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
["Send Gnoll Monarch to Turn In"] = {
368680,
},
["Ephemera"] = {
368682,
368683,
369502,
},
["Eternal's Favor"] = {
368687,
368688,
},
["Boon of Looming Winter"] = {
368693,
368698,
},
["Boon of Divine Command"] = {
368694,
368699,
369185,
},
["Boon of Harvested Hope"] = {
368695,
368701,
},
["Boon of Assured Victory"] = {
368696,
369186,
369187,
369188,
},
["Boon of the End"] = {
368697,
368702,
369196,
},
["[DNT] Cover Events"] = {
368719,
1293821,
1298529,
1302349,
1312660,
},
["[DNT] Loot Yugosa's Horn Signet"] = {
368721,
},
["Protoforged Defense"] = {
368722,
},
["[DNT] Congress Begun"] = {
368728,
},
["[DNT] Cancel Congress"] = {
368729,
369494,
},
["[DNT] Congress Continued"] = {
368733,
},
["Seething Anger"] = {
368734,
1270547,
},
["Harmonic Alignment"] = {
368738,
},
["Melodic Alignment"] = {
368740,
},
["Resonance Cascade"] = {
368742,
368751,
368754,
368884,
},
["Im-PECK-able Screechflight Disguise"] = {
368743,
},
["Containment Housing"] = {
368749,
368870,
},
["Dissonance Cascade"] = {
368750,
},
["Cornered Credit"] = {
368761,
},
["[DNT] Quest Started"] = {
368769,
368770,
422462,
},
["[DNT] Cancel All Summons"] = {
368773,
407545,
},
["OMS [DNT]"] = {
368778,
},
["Hearth to Brill"] = {
368788,
},
["No-Show"] = {
368798,
462609,
1311694,
},
["[DNT] Block Test Phys/Melee"] = {
368799,
},
["Speakeasy Exclusion Aura"] = {
368803,
},
["Cancel Summon: Magical Runestag Construct (taxi)"] = {
368805,
},
["Cancel Tourguide [DNT]"] = {
368806,
},
["Plundered Barrier"] = {
368810,
},
["[DNT] Clear Auras on Transition"] = {
368817,
},
["Collapsing Mote"] = {
368818,
368819,
368820,
},
["Lightshatter Echo"] = {
368821,
},
["Mailroom / Market RP Visibility Aura [DNT]"] = {
368825,
},
["[DNT] DC Formed"] = {
368829,
369243,
369244,
},
["Heavy Wingbeats"] = {
368838,
},
["Extrication Protocol"] = {
368846,
},
["Slippery Ice"] = {
368849,
},
["Weapon Cosmetic"] = {
368851,
},
["Ping Children"] = {
368852,
},
["Dialogue - Decay Warning"] = {
368862,
},
["[DNT] Shield of Faith"] = {
368864,
},
["[DNT] Cancel Choking Gas"] = {
368869,
},
["Collect Pure Sample"] = {
368874,
368875,
},
["[DNT] Periodic Drop"] = {
368888,
},
["Banishment Blast"] = {
368890,
},
["Genesis Relic"] = {
368891,
368900,
},
["Winding Slitherdrake"] = {
368893,
},
["Husk Transform"] = {
368895,
},
["Renewed Proto-Drake"] = {
368896,
},
["[DNT] Periodic Shadowbolt"] = {
368898,
},
["Windborne Velocidrake"] = {
368899,
},
["Cliffside Wylderdrake"] = {
368901,
},
["[DNT] On Final Boss"] = {
368902,
},
["Thumper Charge"] = {
368906,
},
["Smuggle Relics"] = {
368909,
},
["Relic Stash"] = {
368911,
},
["[DNT] Tuskarr Wear Glasses"] = {
368916,
},
["Set Floor Layout P2 [DNT]"] = {
368919,
},
["Altered Form [DNT]"] = {
368922,
},
["Opening Trapdoor Warning [DNT]"] = {
368923,
},
["Boss Despawn Aura [DNT]"] = {
368926,
368928,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath"] = {
368927,
},
["Shadow Conflagration"] = {
368930,
368931,
},
["Gnoll Ambush Effect"] = {
368935,
},
["Endless Rune Waltz Energize"] = {
368938,
},
["Crack the Seal"] = {
368944,
368945,
368946,
368947,
368948,
368949,
},
["[DNT] Pickup Area Trigger"] = {
368953,
},
["Earthbreaker Charge"] = {
368955,
},
["Volatile Charges"] = {
368957,
},
["Charge Detonation"] = {
368958,
370131,
370380,
},
["Charge Exposure"] = {
368961,
},
["Mount Up Monarch"] = {
368974,
},
["Summon Riding Slime Monarch"] = {
368975,
},
["Cancel Force of Will"] = {
368978,
},
["Force Player to Abandon Vehicle"] = {
368979,
},
["Magma Bolt"] = {
368984,
424087,
425054,
464363,
464364,
464365,
},
["Purging Flames"] = {
368990,
368996,
369022,
387867,
392670,
392673,
455334,
462802,
462811,
472991,
1259471,
1259491,
},
["Anduin Progression Aura"] = {
368992,
369317,
369885,
},
["Anduin Progression Trigger"] = {
368993,
},
["Summon Ayasanth"] = {
369007,
},
["Summon Alluss"] = {
369009,
369010,
},
["Fish Collected"] = {
369014,
},
["Attend Feast"] = {
369015,
},
["[DNT] Splash"] = {
369021,
369023,
369024,
375860,
392952,
},
["Fire Wave"] = {
369025,
},
["Heat Engine"] = {
369026,
369029,
},
["[DNT] Absorb"] = {
369030,
},
["Sacred Barrier"] = {
369031,
},
["Tuskarr Meal"] = {
369032,
},
["Activate Keepers"] = {
369033,
369034,
369035,
},
["Side Boss"] = {
369037,
},
["Titanic Ward"] = {
369038,
},
["[TBD] Shield Removal"] = {
369040,
},
["[DNT] Ping Alluss"] = {
369047,
369126,
},
["Seeking Flame"] = {
369048,
369049,
369052,
369053,
},
["Hurl Stone"] = {
369055,
394948,
450180,
},
["Searing Clap"] = {
369061,
369062,
369200,
},
["Dialogue - Decay Okay Now"] = {
369065,
},
["[DNT] Despawn Walk of Faith"] = {
369085,
},
["[DNT] Walk of Faith"] = {
369086,
369469,
},
["[DNT] Collect Pure Sample"] = {
369092,
},
["Denergize"] = {
369101,
1310724,
},
["[DNT] Destroy Yugosa's Bloody Journal Page"] = {
369104,
},
["Infusion Diffusion"] = {
369106,
},
["Set Health (Random 40%-60%)"] = {
369109,
},
["Unstable Embers"] = {
369110,
369116,
369198,
404007,
404010,
404404,
405748,
408447,
1215371,
},
["Call Batriders"] = {
369111,
369112,
},
["[DNT] Called"] = {
369113,
},
["Cosmetic - Target"] = {
369127,
},
["Winds of Fate"] = {
369130,
369139,
369155,
},
["Kill Count Advancement [DNT]"] = {
369131,
},
["Aura Test [DNT]"] = {
369136,
},
["Convo Starter [DNT]"] = {
369137,
373622,
},
["[DND] Tracker"] = {
369150,
},
["Earthen Bulwark"] = {
369151,
369176,
407097,
407098,
},
["Mysterious Voice"] = {
369152,
369153,
369154,
},
["[DNT] Final"] = {
369172,
},
["[DNT] Teleport Check"] = {
369173,
375100,
417265,
434234,
437209,
457449,
1231794,
1282068,
},
["[DNT] Flight Over"] = {
369174,
375219,
},
["Create Treasure Map"] = {
369177,
375917,
375923,
375927,
},
["Transform Keeper"] = {
369179,
},
["Debug banner"] = {
369192,
},
["Earth's Mending"] = {
369193,
1218080,
},
["Dragonflight (Temp)"] = {
369195,
},
["Ember Eruption"] = {
369199,
1275845,
1275846,
1275851,
},
["Timeport to The Primalist Future"] = {
369203,
},
["Planetcracker Beam"] = {
369207,
369208,
369210,
370132,
},
["Azeroth Starter Aura (DNT)"] = {
369231,
},
["Demoralizing Howl"] = {
369232,
369750,
},
["Rain - Light"] = {
369237,
},
["Death Rage"] = {
369241,
},
["Broker City Intro RP Conversation [DNT]"] = {
369252,
},
["Siege Arbalist"] = {
369257,
369261,
369265,
369267,
369269,
407585,
412340,
412341,
412342,
412343,
},
["Tainted Relic"] = {
369258,
},
["Carry Arbalist Ammo"] = {
369262,
409375,
},
["Renown Level Up"] = {
369270,
},
["Force Equip Gnoll Lance"] = {
369274,
},
["[TEST] Summon Test Vehicle Pt. 1"] = {
369275,
},
["[TEST] Summon Test Vehicle Pt. 2"] = {
369276,
},
["Essence of Awakening"] = {
369277,
369302,
},
["[DNT] Bronze Dragon Return Home START Aura"] = {
369281,
},
["Summon Bronze Dragon Spell U.I."] = {
369283,
},
["Summon Bronze Dragon, Reset"] = {
369284,
},
["Bronze Dragon End Aura - Return Home START Aura"] = {
369290,
},
["Call Obsidian Shadewing"] = {
369293,
},
["Gnoll Ambush Pt 2"] = {
369295,
},
["Obsidian Shadewing"] = {
369296,
},
["Summon Bronze Dragon, Reset Auras"] = {
369319,
},
["Clone Sheep"] = {
369320,
382471,
},
["Obsidian Flame"] = {
369332,
},
["Sheep Perimeter"] = {
369333,
383172,
},
["Anims: MountFlight Anims = Run"] = {
369334,
},
["Fissuring Slam"] = {
369335,
388310,
392364,
392365,
1259111,
1259112,
1259115,
},
["Time Security Bubble"] = {
369342,
},
["Mostly Frozen"] = {
369343,
},
["Ping Sheep for Finish"] = {
369344,
},
["[DNT] Temporal Destabilizing Beam"] = {
369345,
383521,
},
["Awaken Spirit"] = {
369346,
},
["Summon and Maintain Barrel"] = {
369355,
},
["Dismiss Barrel"] = {
369356,
},
["[DNT] Ghostly Effect"] = {
369357,
},
["Gale Breath"] = {
369359,
369506,
},
["Summon Good Boy"] = {
369360,
373763,
},
["Time Pull Complete"] = {
369361,
373315,
},
["Pulling from Time Bubble"] = {
369362,
},
["Primal Lightning"] = {
369364,
369442,
},
["Trapped in Stone"] = {
369366,
},
["Anduin Kneel Pose [DNT]"] = {
369367,
},
["Leave Time Bubble"] = {
369369,
},
["Eye of Infinity"] = {
369375,
397565,
411165,
},
["Lingering Cloak of the Exile"] = {
369379,
369380,
},
["JAG Test Spell"] = {
369384,
},
["Channel: Work With Hammer [DNT]"] = {
369391,
376714,
},
["Winds of Ohn'ahra"] = {
369392,
369393,
381996,
381998,
},
["Incarn Tempest"] = {
369394,
},
["Channel: Lava Ball (With Pool) [DNT]"] = {
369395,
},
["Earthen Ward"] = {
369400,
375270,
375273,
375276,
451274,
},
["Weight of Responsibility"] = {
369402,
},
["Treasure Map: Ohn'ahran Plains"] = {
369403,
378946,
379035,
},
["Frost Channeling"] = {
369405,
},
["[DNT] LOS Plane"] = {
369413,
},
["Hunter's Perch"] = {
369414,
},
["Time-Slowing Crystals"] = {
369436,
},
["Jade, Bright Foreseer"] = {
369451,
},
["Battle Linked"] = {
369452,
369453,
369454,
},
["Low Health Warning for Living Flame [DNT]"] = {
369460,
369461,
},
["[DNT] Water Spout"] = {
369462,
1213440,
},
["Hail of Stone"] = {
369465,
369466,
},
["[DNT] Kill Credit - Tart Purchased"] = {
369467,
},
["[DNT] Conversation Start Spell"] = {
369468,
1293594,
1293666,
1293667,
1293668,
1293669,
},
["Shape Earth"] = {
369470,
369471,
371471,
392685,
396806,
},
["[DNT] Display Aura Spell - Wish Luck"] = {
369472,
},
["Rubble's Guise"] = {
369473,
},
["[DNT] Non Display Aura Spell"] = {
369474,
},
["[DNT] Combo Spell - Kill Credit Sootscale + Talk to Nora"] = {
369475,
},
["Amalgam of Rage"] = {
369476,
},
["Andante Taxi, Reset"] = {
369479,
},
["Cerulean Marsh Hopper"] = {
369480,
},
["Andante Taxi, Reset - No Teleport"] = {
369482,
},
["[DNT] Left Walk of Faith"] = {
369485,
},
["Counter-Ritual Level Disintegrate"] = {
369486,
},
["Disintegrate Dragon"] = {
369487,
},
["Summon Andante Taxi Pt. 2"] = {
369489,
},
["Summon Andante Taxi Pt. 1"] = {
369490,
},
["Dismount and Cancel All Shapeshift"] = {
369493,
1246763,
1271314,
},
["Fire Breath Infusion"] = {
369495,
},
["Ebon Scales"] = {
369498,
},
["Creation Spark"] = {
369505,
370382,
370475,
370487,
370581,
371839,
375050,
375051,
},
["Cosmetic - Chef's Hat visual for Tuskarr"] = {
369507,
},
["Climber's Emergency Parachute"] = {
369509,
},
["Channel: Wind to Target [DNT]"] = {
369510,
374236,
374239,
374307,
385946,
426126,
},
["Warm Up"] = {
369512,
},
["Caravan Health"] = {
369513,
369522,
},
["Summon Black Dragon"] = {
369515,
369669,
},
["Runic Control"] = {
369517,
369518,
},
["Lava Armor"] = {
369523,
},
["Springing"] = {
369524,
},
["Climber's Emergency Parachute [DNT]"] = {
369527,
},
["Transfer"] = {
369539,
397846,
1260312,
1260313,
},
["[DNT] Totem Visuals"] = {
369542,
},
["Alter Magic"] = {
369545,
},
["Sparring Aura: Attack1H/CombatAbility1HBig01 [DNT]"] = {
369547,
},
["Add Chef's Hat"] = {
369551,
},
["Blacktalon Marker"] = {
369552,
369553,
369559,
},
["Sparring Aura: Attack1H [DNT]"] = {
369555,
369588,
1242739,
},
["Kurog Grimtotem Taunting Scene"] = {
369556,
},
["Blacktalon Assassin"] = {
369557,
},
["Cancel Beckon Trigger Conversation"] = {
369558,
},
["Conversation Aura: Talk/Question/Flex/Salute [DNT]"] = {
369560,
},
["See Ritual @ Stormsunder Crater"] = {
369561,
},
["CombatAbility1HBig01>CombatWound [DNT]"] = {
369562,
},
["Inexorable"] = {
369564,
372600,
372717,
372775,
372778,
},
["Talk>Talk [DNT]"] = {
369566,
370694,
392943,
396217,
434092,
449083,
1236769,
},
["Summon Andante Flying Vehicle Pt. 2"] = {
369567,
},
["Summon Andante Flying Vehicle Pt. 1"] = {
369568,
},
["Andante Flying Vehicle, Reset"] = {
369569,
},
["Andante Flying Vehicle, Reset - No Teleport"] = {
369570,
},
["Heavy Arrow"] = {
369572,
369573,
369582,
455242,
},
["Ready to Throw"] = {
369578,
369836,
},
["Summon Temporal Mote Pt 2"] = {
369579,
},
["Summon Temporal Mote Pt 1"] = {
369580,
},
["Question>Yes [DNT]"] = {
369583,
434098,
457707,
},
["Question>No [DNT]"] = {
369584,
434101,
457710,
},
["Flex>Cheer [DNT]"] = {
369585,
},
["Salute>Salute [DNT]"] = {
369586,
},
["Roar>Applaud [DNT]"] = {
369587,
},
["Attack2H>CombatWound"] = {
369589,
},
["Sparring Aura: Attack2H [DNT]"] = {
369590,
},
["Summon Giant Temporal Mote Pt 2"] = {
369591,
},
["Summon Giant Temporal Mote Pt 1"] = {
369592,
},
["[DNT] Tuskarr Kid Fishing"] = {
369593,
},
["Conversation Aura: Talk/Point/Roar/Salute/Cheer [DNT]"] = {
369596,
},
["Defensive Bulwark"] = {
369597,
369601,
369602,
369603,
},
["Roar>Roar [DNT]"] = {
369598,
449085,
},
["Point>Talk [DNT]"] = {
369599,
434095,
449086,
},
["Cheer>Cheer [DNT]"] = {
369600,
434102,
},
["[DNT] Murloc Time Mote Ping"] = {
369604,
},
["Shocking Quake"] = {
369610,
},
["Conversation Aura: Talk/Point/Question/Showoff(FIRE) [DNT]"] = {
369612,
},
["Showoff(Fire)>Applaud [DNT]"] = {
369613,
1300545,
},
["Temporal Mote Destroy"] = {
369614,
},
["Quaking Totem"] = {
369615,
369618,
369700,
382302,
382303,
382306,
},
["BVID"] = {
369616,
},
["Berserk Aura"] = {
369617,
369634,
},
["Big Time Blast"] = {
369621,
},
["Giant Temporal Mote Loot"] = {
369624,
},
["Talk>Talk (Nearest Friendly Humanoid) [DNT]"] = {
369627,
},
["Wounded Guard"] = {
369629,
},
["Channel: Show-Off (Air) [DNT]"] = {
369633,
},
["Channel: Show-Off (Ice) [DNT]"] = {
369635,
},
["Showoff(Air)>Applaud [DNT]"] = {
369636,
},
["Conversation Aura: Talk/Point/Question/Showoff(AIR) [DNT]"] = {
369637,
},
["Showoff(Earth)>Applaud [DNT]"] = {
369638,
},
["Conversation Aura: Talk/Point/Question/Showoff(EARTH) [DNT]"] = {
369639,
385957,
},
["Showoff(Ice)>Applaud [DNT]"] = {
369640,
},
["Conversation Aura: Talk/Point/Question/Showoff(ICE) [DNT]"] = {
369641,
},
["Showoff(Lava)>Applaud [DNT]"] = {
369642,
},
["Conversation Aura: Talk/Point/Question/Showoff(LAVA) [DNT]"] = {
369643,
},
["Showoff(Lightning)>Applaud [DNT]"] = {
369644,
},
["Conversation Aura: Talk/Point/Question/Showoff(STORM) [DNT]"] = {
369645,
},
["Showoff(Water)>Applaud [DNT]"] = {
369646,
},
["Conversation Aura: Talk/Point/Question/Showoff(WATER) [DNT]"] = {
369647,
},
["Grimhowl"] = {
369666,
},
["Master Medic"] = {
369672,
},
["Ricocheting Shield"] = {
369677,
},
["Molten Trail"] = {
369685,
369688,
369690,
369710,
385261,
400957,
400958,
456626,
458790,
458793,
},
["Channel: Hold Oar [DNT]"] = {
369689,
},
["[DNT] Jormungar carrying Beaver"] = {
369693,
},
["[DNT] Ping Prey"] = {
369698,
},
["[DNT] Ride Jormungar"] = {
369699,
},
["Sheep Fear"] = {
369701,
369702,
370096,
},
["Question>Exclamation [DNT]"] = {
369704,
457712,
},
["Talk>Exclamation [DNT]"] = {
369705,
457713,
},
["Conversation Aura: Talk/Question/Exclamation [DNT]"] = {
369706,
457704,
},
["Experience Potion"] = {
369707,
},
["Arcane Image: Furbolg [DNT]"] = {
369711,
},
["Create Temporal Mote Pt 2 - Create"] = {
369715,
},
["Create Temporal Mote Pt 1 - AICast"] = {
369716,
},
["[DNT] Jormungar Eating"] = {
369718,
},
["Fast Forward"] = {
369720,
375521,
409039,
409040,
409837,
435474,
},
["Zara's Living Flame"] = {
369721,
},
["Chronocrystal Extraction"] = {
369722,
},
["Jeweled Onyx Whelpling"] = {
369723,
374514,
},
["Read Floating Reliquary Book [DNT]"] = {
369726,
},
["Dracthyr Login"] = {
369728,
},
["Dracthyr Login: Invisibility"] = {
369729,
},
["Maintain Dervishian"] = {
369731,
},
["Generic Ping 01"] = {
369732,
},
["Maintain Dervishian Clean Up"] = {
369734,
},
["Awaken, Dracthyr OnQuestAbandon"] = {
369744,
},
["Shielding Eyes"] = {
369745,
370622,
},
["Re-infuse Stasis"] = {
369752,
369800,
},
["Carrying Crystal"] = {
369753,
369769,
369797,
371552,
},
["Place Crystal"] = {
369755,
369798,
371553,
},
["Teleport to Docks (2s Delay) [DNT]"] = {
369757,
385033,
385649,
386085,
386503,
387209,
387419,
407765,
420682,
421181,
447159,
449633,
449635,
465550,
465553,
1249977,
1290056,
},
["Match End"] = {
369768,
},
["The War Creche - Upper Floor"] = {
369772,
},
["Oathstone Fragment"] = {
369773,
},
["War Chant"] = {
369776,
369780,
},
["[DNT] Laura Training Timeline"] = {
369778,
},
["Obsidian Forge"] = {
369783,
371235,
},
["Obsidian Oathstone"] = {
369785,
370043,
378834,
},
["Ping - Boss Victims"] = {
369793,
369795,
},
["Ransacking Supplies"] = {
369796,
},
["Stasis Attrition"] = {
369801,
},
["Channel: Arcane (MagReadySpellCast) [DNT]"] = {
369812,
},
["Vengeful Flames"] = {
369813,
369815,
},
["Versatile Longnet"] = {
369814,
369816,
},
["Warning: Glide"] = {
369820,
},
["Summon Shardling Swarm"] = {
369829,
},
["Carry by Black Dragon"] = {
369832,
369833,
369837,
376334,
376335,
},
["Channel: Frost [DNT]"] = {
369834,
},
["Return Supplies"] = {
369838,
},
["Channel: Frost to Target [DNT]"] = {
369839,
},
["Channel: Frost from Target [DNT]"] = {
369840,
},
["Lost Soul Tracker [DNT]"] = {
369843,
},
["Feed the Flames"] = {
369846,
405874,
411288,
411299,
},
["Fire Breath Complete"] = {
369847,
},
["Channel: Scroll Ritual (Frost) [DNT]"] = {
369850,
},
["Holding Out For A Healer"] = {
369851,
},
["Channel: Blizzard [DNT]"] = {
369858,
},
["Rumble Pack"] = {
369859,
},
["Longboat Raid!"] = {
369861,
375072,
375074,
375075,
375076,
375092,
375208,
375313,
375322,
375887,
375924,
396216,
},
["Angry Outburst - anim kit [DNT]"] = {
369862,
},
["Mount Speed Mod: Epic Ground/Underwater Mount"] = {
369869,
},
["Befouled Barrier Success [DNT]"] = {
369871,
},
["Mount Speed Mod: Standard Ground/Underwater Mount"] = {
369872,
},
["Carrying Tusk Outriggers"] = {
369874,
},
["Coordinated Strike"] = {
369875,
},
["Shiverweb Queen Death [DNT]"] = {
369886,
},
["[DNT] Tusk Outriggers on Ground"] = {
369888,
},
["Race Starting"] = {
369893,
370014,
370326,
370329,
370419,
370426,
372239,
373495,
373571,
373578,
373851,
373857,
374088,
374091,
374143,
374144,
374182,
374183,
374244,
374246,
374412,
374414,
374592,
374593,
374825,
375236,
375261,
375262,
375356,
375358,
375477,
375479,
375810,
376062,
376195,
376366,
376805,
376817,
377025,
377026,
377692,
377745,
378415,
378430,
378753,
378775,
379036,
379397,
381978,
382000,
382632,
382652,
382717,
382755,
383473,
383474,
383596,
383597,
386211,
386331,
387548,
387563,
392228,
395088,
396688,
396710,
396712,
396714,
396934,
396943,
396960,
396977,
396984,
396997,
397050,
397129,
397131,
397141,
397143,
397147,
397151,
397155,
397157,
397175,
397179,
397182,
397187,
397189,
398027,
398034,
398049,
398054,
398100,
398107,
398113,
398116,
398120,
398123,
398141,
398213,
398228,
398264,
398309,
398326,
398408,
398428,
403192,
403205,
403502,
403533,
403679,
403729,
403746,
403784,
403795,
403830,
403884,
403898,
403934,
403992,
404002,
404558,
404640,
404644,
406234,
406257,
406294,
406297,
406398,
406400,
406401,
406420,
406421,
406422,
406438,
406439,
406440,
406506,
406507,
406508,
406696,
406697,
406698,
406766,
406767,
406768,
406799,
406800,
406801,
406923,
406924,
406925,
406943,
406944,
406945,
407214,
407215,
407216,
407529,
407530,
407531,
407593,
407594,
407595,
407619,
407620,
407621,
407717,
407718,
407719,
407756,
407757,
407758,
409713,
409738,
409758,
409759,
409760,
409761,
409762,
409763,
409766,
409768,
409774,
409775,
409778,
409780,
409782,
409783,
409786,
409787,
409791,
409792,
409793,
409794,
409796,
409797,
409799,
409800,
409801,
409802,
409803,
409804,
409807,
409808,
409811,
409812,
409814,
409815,
409817,
409818,
409820,
409821,
409855,
409857,
409859,
409860,
409861,
409862,
409863,
409864,
409865,
409866,
409867,
409868,
410748,
410749,
410750,
410751,
410752,
410753,
410754,
410755,
410756,
410757,
410758,
410759,
410853,
410854,
410855,
410856,
410857,
410858,
410859,
410860,
410861,
410862,
410863,
410864,
411311,
411312,
411314,
411315,
411316,
411317,
411318,
411319,
411320,
411322,
411323,
411325,
411326,
411327,
411329,
411330,
411331,
411332,
411333,
411334,
411335,
411336,
411337,
411338,
411339,
411340,
411341,
411342,
411343,
411345,
411346,
411347,
413655,
413690,
413695,
413778,
413779,
413780,
413851,
413852,
413854,
413940,
413941,
413942,
413966,
413967,
413968,
414016,
414017,
414018,
414349,
414350,
414351,
414368,
414372,
414374,
414616,
414617,
414618,
414740,
414741,
414742,
414751,
414755,
414756,
414773,
414774,
414775,
414829,
414830,
414831,
414891,
414892,
414893,
415587,
417042,
417043,
417044,
417226,
417230,
417231,
417604,
417605,
417606,
417758,
417760,
417761,
417869,
417870,
417871,
417948,
417949,
417950,
418026,
418027,
418028,
418142,
418143,
418144,
418287,
418288,
418289,
418461,
418465,
418466,
419432,
419433,
419434,
419679,
419680,
419681,
420157,
420158,
420159,
420742,
420917,
420965,
420975,
420988,
421060,
421437,
421438,
421439,
421451,
421452,
422015,
422017,
422018,
422020,
422021,
422174,
422175,
422176,
422178,
422179,
422400,
422401,
422402,
422403,
422404,
423378,
423380,
423381,
423382,
423383,
423562,
423568,
423577,
423579,
423580,
425090,
425091,
425092,
425333,
425334,
425335,
425449,
425450,
425452,
425597,
425598,
425601,
425740,
425741,
425742,
426038,
426039,
426040,
426109,
426110,
426111,
426347,
426348,
426349,
426583,
426584,
426585,
427231,
427234,
427235,
431833,
431834,
431835,
431898,
431899,
431900,
439233,
439234,
439235,
439236,
439238,
439239,
439241,
439243,
439244,
439245,
439246,
439247,
439248,
439249,
439250,
439251,
439252,
439254,
439257,
439258,
439260,
439261,
439262,
439263,
439265,
439266,
439267,
439268,
439269,
439270,
439271,
439272,
439273,
439274,
439275,
439276,
439277,
439278,
439281,
439282,
439283,
439284,
439286,
439287,
439288,
439289,
439290,
439291,
439292,
439293,
439294,
439295,
439296,
439298,
439300,
439301,
439302,
439303,
439304,
439305,
439307,
439308,
439309,
439310,
439311,
439313,
439316,
439317,
439318,
439319,
439320,
439321,
466395,
466619,
466624,
466626,
466629,
466631,
466632,
466634,
468954,
471625,
471626,
471627,
471628,
471629,
471630,
471631,
471632,
473850,
473851,
473852,
1227229,
1284967,
1284968,
1284969,
1284970,
1284971,
1284972,
1310769,
1310770,
},
["Visibility 1"] = {
369895,
},
["Attaching"] = {
369899,
369915,
},
["Lava Trap"] = {
369900,
369946,
},
["Port: Silvermoon"] = {
369902,
},
["[DNT] Placed Tusk Outriggers"] = {
369905,
},
["Power Nexus"] = {
369908,
},
["Protracted Talons"] = {
369909,
},
["Natural Convergence"] = {
369913,
},
["[DNT] Open Dog Cage"] = {
369918,
},
["Launch Awaken, Dracthyr"] = {
369919,
},
["Accelerated Growth"] = {
369920,
},
["Burning Down"] = {
369921,
369924,
424836,
424838,
1227580,
1227581,
},
["Beak Burn"] = {
369925,
},
["Grungir Escapes [DNT]"] = {
369926,
},
["Collapsing Boulder"] = {
369927,
369928,
400303,
400305,
401005,
405414,
1295202,
1295203,
1298313,
1298315,
},
["[DNT] Cypher Guardian Send Event Despawn Wall"] = {
369929,
369934,
},
["[DNT] Cypher Guardian Ensure Cyphers Exist"] = {
369930,
369933,
},
["[DNT] Have Goop"] = {
369937,
369940,
},
["[DNT] Gleamfish Aura"] = {
369944,
},
["Conjure Guardian"] = {
369948,
},
["Overgrown Stomp"] = {
369951,
},
["Visual Cleanup"] = {
369952,
419558,
},
["Exit the Vehicle"] = {
369953,
370399,
372199,
},
["[DNT] Ghostly Awakening"] = {
369955,
},
["Retrieving Collar"] = {
369967,
370760,
},
["Cosmetic - Reciting a Spell - Arcane"] = {
369969,
},
["[DND] No Costume"] = {
369970,
},
["Rune of Compulsion [DNT]"] = {
369975,
369976,
369979,
370535,
},
["Ornithological Medicine"] = {
369991,
},
["Dwarven Rage"] = {
369993,
369994,
369995,
375069,
381962,
},
["Race Over"] = {
369996,
370253,
370254,
370255,
370713,
371205,
371590,
},
["Throw Coal"] = {
370002,
},
["Shikaar Companion"] = {
370006,
},
["Reset Race"] = {
370007,
471915,
},
["Lava Clap"] = {
370009,
370010,
370011,
370012,
370013,
458669,
},
["Al'dalil's Favor"] = {
370015,
370016,
},
["Lapisagos Slain"] = {
370020,
370022,
},
["[DNT] Ancestor RP Kill Credit"] = {
370029,
},
["Screechflight Toxin"] = {
370035,
},
["[DNT] Red Mist"] = {
370038,
},
["Lapisagos Intro"] = {
370046,
370064,
},
["Magma Gout"] = {
370054,
370055,
370056,
412693,
412694,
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
["[DNT] FF3300 Part - Bolts"] = {
370061,
},
["Aura: Carried by Proto-Whelps [DNT]"] = {
370063,
},
["[DNT] Challenge Blacktalon"] = {
370065,
},
["Lost Soul Grace Period Aura [DNT]"] = {
370068,
},
["\"Lapisagoz\" OnAbandon"] = {
370069,
},
["Lapisagoz Dead Phase"] = {
370070,
},
["Treasure Hunting"] = {
370090,
370304,
370306,
},
["Sportsball Athlete"] = {
370095,
},
["Combine Parts"] = {
370098,
},
["Anchor Reposition"] = {
370103,
370107,
},
["Augment Armaments"] = {
370104,
421355,
},
["Summon Kodethi"] = {
370111,
},
["Maintain Kodethi"] = {
370112,
},
["[DNT] Barrel on Back"] = {
370117,
},
["[DNT] Summon Ice Spiders!"] = {
370119,
},
["[DND] JZB Aura Cancel Test"] = {
370120,
},
["[DNT] Screechflight Harpy Egg Carry (With Hands)"] = {
370123,
},
["Remove Stick"] = {
370125,
},
["Alexstrasza"] = {
370126,
},
["[DNT] Red Fur Backpack"] = {
370127,
},
["Pallid Shield"] = {
370136,
},
["Call Salamander"] = {
370139,
388975,
},
["Wind Barrage"] = {
370140,
391299,
391300,
391301,
},
["Pluck Feathers"] = {
370150,
388594,
},
["Ancient Stone"] = {
370152,
},
["Summon Steamspitter"] = {
370155,
},
["[DND] Refresh Max Energy"] = {
370157,
},
["Anduin Cleanup [DNT]"] = {
370158,
},
["Cancel Blasphemy [DNT]"] = {
370161,
},
["[DNT] Spirit of Water"] = {
370163,
},
["[DNT] Wind Spirit Visual"] = {
370164,
},
["Toss the \"Egg\""] = {
370167,
},
["[DNT] Screechflight Saucier - Send Event"] = {
370174,
},
["[DNT] Ruriq carrying Blessing"] = {
370177,
},
["[DNT] Toss the Egg - Aura"] = {
370178,
},
["[Daon Test]Ultimate Battle-Training"] = {
370183,
},
["[DNT] Summon Gorloc Historian"] = {
370184,
},
["Column Collision (DNT)"] = {
370186,
},
["Retreat to Mid"] = {
370193,
},
["[DNT] Death Rage"] = {
370194,
},
["[DNT] Collect Screechflight Pendant"] = {
370195,
},
["[DNT] Throw Screechflight Necklace"] = {
370196,
},
["[DNT] Kill Credit - Screechflight Pendant Active"] = {
370197,
},
["Wind Wave"] = {
370198,
},
["[DNT] Cancel - Screechflight Disguises"] = {
370199,
},
["[DNT] Re-Cast On Player - Screechflight Cursewive Disguise"] = {
370203,
},
["Placing Bones"] = {
370206,
370227,
374798,
},
["Magma Vortex"] = {
370208,
370212,
377963,
},
["[DNT] Gorloc Historian - Create Items"] = {
370213,
},
["[DNT] Cancel Client Scene"] = {
370215,
377818,
377855,
377976,
},
["Throwing Parachute"] = {
370219,
374817,
},
["Combat Detector{DNT}"] = {
370220,
370221,
},
["[Daon Test]Beast Battle-Training Stone"] = {
370240,
},
["[Daon Test]Immaculate Elemental Battle-Stone"] = {
370241,
},
["Cosmetic Race Flag Overhead"] = {
370243,
370394,
},
["Failed Potion"] = {
370245,
370248,
370250,
370365,
370366,
371207,
371216,
371222,
},
["RP Scene 0001 Convo"] = {
370258,
471741,
471750,
},
["Piercing Stalagmite"] = {
370259,
},
["Ping - Comment"] = {
370261,
375278,
},
["Need Healing"] = {
370264,
370265,
},
["Sindragosa Appears Cosmetic"] = {
370267,
},
["Beacons"] = {
370271,
},
["Fire Panning"] = {
370274,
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
["[DND] Cancel Zoom"] = {
370280,
},
["[DND] Zoom 10"] = {
370281,
},
["[DNT] Curious Chest Found!"] = {
370282,
},
["DND Aura Test"] = {
370284,
},
["[DNT] Screechflight Harpy Egg Carry (With Feet)"] = {
370285,
},
["Kill Credit + Conversation Test"] = {
370286,
},
["Screechflight Snare"] = {
370302,
},
["Collapsing Army"] = {
370305,
370328,
370416,
370461,
370502,
386247,
386248,
386266,
},
["Army of Flame"] = {
370307,
},
["[DNT] Death Prevention"] = {
370313,
},
["[RTC] Flashes"] = {
370314,
370315,
370317,
},
["Training Conversation"] = {
370316,
},
["[DNT]Gazebo Junk Spell Visual Effect"] = {
370319,
},
["Vexagos' Better Training Spell"] = {
370321,
},
["Fire Breath Training Phase"] = {
370323,
},
["Lord Basilton's Assitance"] = {
370324,
},
["Vexagos' Super Secret Spell"] = {
370325,
},
["Murloc Dance"] = {
370327,
},
["Dragonscale Expedition"] = {
370340,
},
["Emberthal Arrives"] = {
370345,
370350,
},
["Eternal Gladiator's Soul Eater"] = {
370346,
},
["[DNT] Screechflight Butcher Swing"] = {
370351,
},
["Port to Emerald Gardens"] = {
370352,
},
["Ephemera-Infused Mesh"] = {
370353,
},
["Tribute to the Enlightened"] = {
370356,
},
["Rune of Compulsion Lockout{DNT}"] = {
370358,
},
["Emerald Dream"] = {
370368,
371268,
371269,
373032,
375232,
},
["[DNT] Cancel Emerald Dream"] = {
370369,
371271,
375601,
},
["Cosmetic - Guard Torch Aura"] = {
370373,
},
["Soothing Potion"] = {
370374,
370376,
370405,
371247,
371248,
371249,
371502,
},
["[DNT] Hold Tuskarr Child"] = {
370379,
},
["Most NPCs Dead - Give Kill Credit"] = {
370381,
},
["Tools"] = {
370384,
},
["Swoop Up"] = {
370388,
383869,
383870,
383897,
383898,
393580,
416828,
},
["Line Spacer"] = {
370392,
},
["Play Silent Vigil"] = {
370393,
},
["Race Signup"] = {
370396,
372229,
386210,
386327,
},
["Race Controller"] = {
370398,
372243,
386207,
386330,
},
["Wicked Star Protection"] = {
370400,
},
["[DNT] Start"] = {
370402,
374102,
374165,
375025,
375598,
400220,
407338,
413817,
414081,
414083,
414085,
414088,
416803,
416805,
418105,
422828,
424864,
},
["[DNT] Play"] = {
370403,
383478,
456451,
456452,
456580,
456581,
457882,
463599,
1215212,
1215847,
1215931,
1223328,
1225462,
1233278,
1241923,
1241924,
1266736,
1271954,
1271957,
1271962,
},
["Fated Infusion: Creation Spark"] = {
370404,
},
["Blasphemy Grace Period Aura [DNT]"] = {
370407,
},
["Channel: Hold Camera [DNT]"] = {
370411,
},
["Channel: Hold Camera (Track Target)  [DNT]"] = {
370413,
400339,
412877,
},
["Set Speed"] = {
370414,
},
["[DNT] Kill Credit: Cast a Spell"] = {
370422,
},
["Gorgeous"] = {
370425,
},
["You Have Pet the Dog"] = {
370428,
},
["RP Chat Bubble on Jaina"] = {
370429,
},
["Ellam Pet Counter"] = {
370430,
},
["Collapsing Army Trigger"] = {
370432,
397578,
},
["Companionship"] = {
370433,
},
["Phial of the Eye in the Storm"] = {
370438,
371354,
},
["Starting"] = {
370441,
},
["Say Something!"] = {
370442,
},
["Aura of Training"] = {
370447,
},
["Aura of Aura Invisibility"] = {
370449,
},
["[DNT] Kill Credit: Cast a Spell and Conversation"] = {
370450,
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
371036,
},
["Iced Phial of Corrupting Rage"] = {
370457,
374000,
},
["Phial of Charged Isolation"] = {
370460,
371385,
371386,
371387,
384713,
},
["Phial of Glacial Fury"] = {
370462,
373257,
374241,
},
["Phial of Static Empowerment"] = {
370463,
370652,
},
["Phial of Tepid Versatility"] = {
370465,
371172,
},
["Quaking Earth"] = {
370467,
},
["Teleport: Tazavesh"] = {
370469,
},
["Pillar"] = {
370470,
371053,
371154,
},
["Dig Up Treasure"] = {
370471,
},
["Aerated Phial of Deftness"] = {
370472,
371458,
393700,
393712,
393713,
395803,
},
["Steaming Phial of Finesse"] = {
370473,
371457,
393717,
393719,
393721,
395805,
},
["Magical Lockpicking"] = {
370474,
},
["Charged Phial of Alacrity"] = {
370476,
371186,
},
["Valdrakken Teleport to Stormwind"] = {
370477,
},
["Potion of Frozen Fatality"] = {
370478,
371644,
371646,
371651,
371653,
},
["Crystalline Phial of Perception"] = {
370483,
371454,
393714,
393715,
393716,
395804,
},
["[DNT] Bluefeather Egg Vehicle, Reset"] = {
370484,
},
["[DNT] Enormous Bluefeather \"Egg\", Spawn Vehicle"] = {
370485,
},
["[DNT] Enormous Bluefeather \"Egg\", Vehicle UI"] = {
370489,
},
["[DNT]Kill Credit Spell - Lord Basilton - Apply Aura"] = {
370491,
},
["Valdrakken Teleport to Orgrimmar"] = {
370493,
},
["Portal to Valdrakken"] = {
370499,
393589,
393590,
429321,
},
["Ellam Ping"] = {
370500,
},
["[DNT] Killed by Frost"] = {
370503,
384070,
},
["Phial of Elemental Chaos"] = {
370504,
371339,
},
["Bubble Helm"] = {
370506,
},
["Sabellian"] = {
370509,
},
["Refreshing Healing Potion"] = {
370511,
370539,
},
["Worldbreakers"] = {
370512,
},
["Bottled Putrescence"] = {
370521,
371991,
371993,
372046,
},
["Potion of Frozen Focus"] = {
370524,
371033,
},
["Potion of Chilled Clarity"] = {
370525,
371052,
371149,
371151,
371152,
},
["Potion of Withering Vitality"] = {
370528,
371039,
371850,
},
["Residual Neural Channeling Agent"] = {
370533,
371622,
371638,
},
["Delicate Suspension of Spores"] = {
370536,
371055,
},
["Arcane Lockpicking"] = {
370542,
370680,
370681,
},
["Elemental Potion of Ultimate Power"] = {
370543,
371028,
},
["Aerated Mana Potion"] = {
370547,
370607,
},
["[DNT]Remove Lord Basilton's Aura"] = {
370549,
},
["Elemental Potion of Power"] = {
370551,
371024,
},
["Tip the Scales"] = {
370553,
408783,
408784,
408787,
408795,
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
["Quest Turn In"] = {
370565,
},
["[DNT] Side 10 - Pt 4 - Ping Wave Controller"] = {
370566,
},
["Amplified Earth"] = {
370567,
},
["Earpieces of Tranquil Focus"] = {
370568,
},
["Living Earth Ward"] = {
370574,
},
["Elemental Presence"] = {
370584,
},
["Elune's Favored"] = {
370586,
370588,
370602,
},
["Spawn Thorny Trapper"] = {
370587,
370593,
370782,
371326,
},
["Rampaging Assault"] = {
370594,
371562,
},
["Kill Order"] = {
370597,
},
["[DNT] Guardians On Dummy Aura"] = {
370599,
},
["[DNT] Cancel Aura - Guardians On Dummy Aura"] = {
370600,
},
["Drop Egg in Pot"] = {
370601,
},
["Channel: Carry Crate on Shoulder (Explorer 01/02) [DNT]"] = {
370606,
},
["Channel: Carry Barrel (Explorer 01) [DNT]"] = {
370611,
},
["Read Magical Tome(01) [DNT]"] = {
370614,
},
["Molten Cleave"] = {
370615,
},
["Throw Pie"] = {
370616,
370937,
},
["Arcane Image Illusion Effect [DNT]"] = {
370617,
},
["Cancel Remorseless Winter [DNT]"] = {
370619,
},
["Elusive Emerald Hawkstrider"] = {
370620,
},
["Position"] = {
370621,
},
["Elemental Cohesion"] = {
370623,
370624,
370625,
370629,
370632,
370643,
},
["Pungent Gasses"] = {
370633,
370636,
},
["Elemental Ward"] = {
370634,
},
["Thorny Bolt"] = {
370635,
370639,
},
["Faint"] = {
370638,
370641,
400224,
400225,
410812,
410813,
},
["Blazing Brand"] = {
370640,
370642,
370658,
370659,
373053,
422589,
},
["Infurious Mirror"] = {
370644,
},
["Noxious Gasses"] = {
370645,
410816,
},
["Lava Flow"] = {
370648,
370649,
416232,
426992,
426993,
426997,
426998,
},
["[DNT] Test Spell - Positioner Documentation"] = {
370651,
},
["Magical Excavation(01) [DNT]"] = {
370655,
},
["Restraining"] = {
370656,
1259245,
},
["Dirt Emerge"] = {
370664,
377493,
},
["Potion Cauldron of Power"] = {
370668,
371513,
371515,
371518,
371519,
371520,
371521,
},
["10.0 Alchemy Recipe Template (DNT)"] = {
370669,
},
["Potion Cauldron of Ultimate Power"] = {
370672,
371588,
371608,
371613,
},
["Cauldron of the Pooka"] = {
370673,
371711,
371712,
371713,
},
["[DNT] Screechflight Sauciere Disguise"] = {
370674,
},
["Sustaining Alchemist Stone"] = {
370676,
372134,
375844,
},
["Alacritous Alchemist Stone"] = {
370677,
375626,
396047,
},
["Ensemble: Blood Knight's Dedication"] = {
370686,
},
["Expedition Metal Detector"] = {
370687,
},
["Force Start"] = {
370688,
},
["Admin"] = {
370689,
},
["Dose the Matriarch's Food"] = {
370691,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cry/Cheer [DNT]"] = {
370693,
},
["Wrangling an Otter"] = {
370698,
},
["Question>Cry [DNT]"] = {
370699,
},
["Magical Showoff(01) [DNT]"] = {
370702,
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
371234,
371241,
371250,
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
371463,
371467,
371493,
371494,
371497,
371499,
371500,
},
["Fervid Incense"] = {
370728,
371496,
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
375166,
376699,
376700,
382381,
391202,
391781,
391782,
},
["Otter Ping Self"] = {
370736,
370737,
370769,
},
["Potion Absorption Inhibitor"] = {
370738,
371700,
},
["Jagged Strike"] = {
370742,
441294,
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
["Reclaim Concoctions"] = {
370748,
},
["Dissecting..."] = {
370752,
372484,
},
["Whelp Cosmetic"] = {
370756,
},
["Channel: Green [DNT]"] = {
370758,
},
["[DNT] Release the Hounds Kill Credit"] = {
370762,
},
["Crystalline Rupture"] = {
370766,
},
["Tuskarr Shoreglider"] = {
370770,
},
["Static Empowerment"] = {
370772,
},
["Mobile Empowerment"] = {
370773,
},
["Channel: Wind [DNT]"] = {
370774,
},
["Wind Missile to Target [DNT]"] = {
370775,
},
["[DNT] Kill Credit - Side 10 - Spawn Matriarch"] = {
370776,
},
["[DNT] Kill Credit - Side 10 - Sauce Egg"] = {
370777,
},
["Carefully picking up"] = {
370778,
},
["Channel: Wind Missile to Target [DNT]"] = {
370779,
},
["Phoenix Handler"] = {
370784,
},
["[DNT] Mirror Image Cast Visual"] = {
370786,
},
["Unstable Frostfire"] = {
370788,
},
["Shimmering Focus"] = {
370792,
},
["[DNT] Apply Override Shimmering Focus"] = {
370793,
},
["Lingering Frostspark"] = {
370794,
},
["[DNT] Toss the Egg - To Player"] = {
370795,
},
["[DNT] Chef Self Knockback"] = {
370797,
},
["Injured Cub - AIcast [DNT]"] = {
370799,
},
["Loot Chest"] = {
370800,
370804,
370882,
370883,
},
["Strengthen Grip"] = {
370801,
},
["[DNT] Hold Logs"] = {
370802,
},
["Play Queen's Gift"] = {
370805,
},
["Shocking Disclosure"] = {
370816,
370817,
},
["Scorching Embers"] = {
370819,
},
["Scintillation"] = {
370821,
},
["Ensemble: Dark Ranger's Attire"] = {
370822,
},
["Talk>Laugh [DNT]"] = {
370824,
371814,
},
["Laugh>Laugh [DNT]"] = {
370825,
},
["Death Plane Safety Aura (DNT)"] = {
370826,
},
["Roar>Cower [DNT]"] = {
370827,
},
["Conversation Aura: Talk/Laugh/Roar/Cower [DNT]"] = {
370828,
},
["Engulfing Blaze"] = {
370837,
},
["Summon Otter"] = {
370838,
},
["Power Swell"] = {
370839,
376850,
},
["Empath"] = {
370840,
376138,
},
["Spellweaver's Dominance"] = {
370845,
},
["Dissecting Conversation [DNT]"] = {
370846,
},
["Cosmetic Death Animation (DNT) (OJF)"] = {
370847,
},
["Shiri's Shipment"] = {
370848,
},
["Cosmetic - Stun (2s)  No swirl above head"] = {
370849,
},
["Column Collision Ejector (DNT)"] = {
370850,
},
["Mats Test Open Object"] = {
370855,
},
["Mats Test Close Object"] = {
370856,
},
["Heartbeat Test For All Enemies Killed"] = {
370857,
},
["Otter Summon Cancel"] = {
370860,
},
["Arcane Saturation"] = {
370861,
370862,
},
["[DNT] Gorloc Stolen Supplies - 1 box"] = {
370865,
},
["Spawn Chains [DNT]"] = {
370866,
},
["Iridescence"] = {
370867,
},
["RP Scene 0001 Transform"] = {
370875,
},
["Awakened Rime"] = {
370880,
},
["Consume Keys"] = {
370884,
},
["Channel: Read Dragon Book (SitGround) [DNT]"] = {
370885,
},
["Bountiful Bloom"] = {
370886,
},
["Emberflare"] = {
370887,
},
["Twin Guardian"] = {
370888,
370889,
},
["Restoration [DNT]"] = {
370890,
370896,
370914,
},
["[DNT] Gorloc Stolen Supplies - 3 Boxes"] = {
370894,
374235,
},
["Scarred Lungs"] = {
370895,
},
["[DNT] Gorloc Stolen Supplies - Pick One"] = {
370899,
},
["[DNT] Empty Cast"] = {
370900,
},
["Hover!"] = {
370906,
},
["Cosmetic - Fish"] = {
370907,
370974,
},
["Triple Toxin"] = {
370908,
370920,
},
["Crudely Bound Elemental Escape"] = {
370918,
},
["[DNT] Abandon Quest - Destroy Item, Cancel Auras"] = {
370932,
},
["[DNT] Unused Tyrannikus Fight Animation"] = {
370945,
},
["Plant transform [DNT]"] = {
370959,
},
["Emerald Communion"] = {
370960,
370984,
},
["[PH] Teleport to Seat of the Aspects"] = {
370972,
},
["Portal to Azure Span"] = {
370975,
},
["Gnoll Disguise"] = {
370981,
371170,
371320,
},
["[DNT] Gorloc Shells - On Back"] = {
370983,
},
["Dragon Racing Speed"] = {
370985,
370986,
370987,
370988,
370989,
370990,
371188,
371189,
371190,
371191,
371192,
371193,
},
["Dragonspawn Cast While Moving, Bronze [DNT]"] = {
370995,
},
["RONQ - Test - ScreenEffect"] = {
370996,
},
["Hit By Banana [DNT]"] = {
370997,
},
["Maddy's Rifle"] = {
371000,
},
["Recent Catastrophe"] = {
371001,
433066,
},
["Start Fishing"] = {
371004,
},
["Splintering Shards"] = {
371005,
371007,
371021,
},
["Test Nova"] = {
371012,
},
["[DNT] Summon Gnoll Scent Cloud"] = {
371014,
},
["Imposing Presence"] = {
371016,
},
["Obsidian Throne"] = {
371026,
376397,
},
["Emerald Blossom Infusion"] = {
371027,
},
["Kill Credit + Convo Start [DNT]"] = {
371030,
},
["Terror of the Skies"] = {
371032,
372245,
},
["[DNT]Sand Pile Spell Effect"] = {
371035,
},
["Pull Vine"] = {
371037,
},
["Honed Aggression"] = {
371038,
},
["Pull Vine Complete"] = {
371040,
},
["Toxin Antidote"] = {
371045,
375865,
400751,
407187,
},
["Motion Sick Peon's Magical Elixir"] = {
371050,
371051,
},
["Ice Spider"] = {
371066,
},
["[DNT] Harleen Taxi, Reset"] = {
371067,
},
["[DNT] Summon Harleen's Taxi Pt. 1"] = {
371069,
371155,
},
["Rotting from Within"] = {
371070,
},
["[DNT] Summon Harleen's Taxi Pt. 2"] = {
371071,
},
["Complete Rustpine Stage 2 Quests"] = {
371073,
},
["Collect Horn Signet"] = {
371074,
371089,
375867,
375869,
},
["Cave Exit Conversation"] = {
371080,
},
["The Chirpsnide Auto-Glider"] = {
371083,
},
["Spawn Muck Elemental [DNT]"] = {
371086,
},
["Restorative Spores"] = {
371087,
},
["Create Gnawbone Armaments [DNT]"] = {
371088,
},
["Obsidian Citadel"] = {
371094,
372607,
},
["Strum Harp"] = {
371097,
},
["[DNT] Harleen Taxi, Eject"] = {
371099,
},
["Im-PECK-able Screechflight Disguise v2"] = {
371103,
},
["Dunking Egg in Stew"] = {
371111,
371284,
371285,
},
["[DNT] Pesca's Protection - Summon"] = {
371117,
},
["[DNT] Forcecast Summon 1"] = {
371118,
},
["Shield Available"] = {
371126,
},
["Activate Shield"] = {
371127,
},
["Summon Vines"] = {
371129,
},
["Flag Tracking"] = {
371135,
371136,
371137,
371138,
401095,
404835,
404836,
455912,
456273,
456673,
456675,
456676,
457198,
457199,
457200,
457201,
457202,
457203,
457204,
457205,
457206,
457207,
457208,
457209,
457210,
457211,
457212,
457213,
457215,
457216,
457217,
457218,
457219,
457220,
457221,
457222,
457223,
457224,
457225,
457226,
457227,
457228,
457229,
457230,
457231,
457232,
457233,
457234,
457235,
457237,
457238,
457239,
457240,
457241,
457242,
457243,
457244,
457245,
457246,
457247,
457248,
457249,
457250,
457251,
457252,
457253,
457254,
457255,
458218,
458222,
458223,
458224,
458225,
473920,
473930,
473931,
473932,
1216727,
1216728,
1216730,
1216732,
1235183,
1248085,
1270975,
1270979,
1271110,
1271113,
1271115,
1271118,
1271120,
1271122,
1271123,
1271133,
1271140,
1271143,
1271148,
1271157,
1271165,
1271166,
1271167,
1271170,
1271174,
1271175,
1271176,
1271178,
1271179,
1271181,
1271182,
1271183,
1271185,
1271186,
1271187,
1271188,
1297189,
1297212,
1297218,
1297219,
1297221,
1297222,
1298345,
1300059,
1313826,
1313831,
1313868,
1313873,
1313876,
1313878,
1313879,
1313880,
1313881,
1313882,
1313883,
1313884,
1313885,
1313886,
1313887,
1313888,
1313889,
1313890,
1313891,
1313893,
1313894,
1313895,
1313898,
1313899,
1313900,
1313901,
1313902,
1313903,
1313904,
1313905,
1313911,
1313913,
1313914,
1313915,
1313916,
1313917,
1313919,
1313920,
1313921,
1313922,
1313954,
1313955,
1313956,
1320592,
},
["Teleport (Cosmetic)"] = {
371139,
},
["Kirin Tor Vanish"] = {
371142,
},
["Whirling Updraft [DNT]"] = {
371143,
442491,
},
["Tuskarr Spear"] = {
371144,
},
["Begin Rustpine Stage 2 Quests"] = {
371145,
},
["Vine Aura"] = {
371153,
},
["[DNT] Summon Harleen's Taxi Down Pt. 2 - Summon Taxi"] = {
371156,
},
["Tokking"] = {
371157,
},
["[DNT] Kill Credit 100yd"] = {
371162,
},
["Training - Kill Credit Spell"] = {
371165,
},
["Channel: Sleep Zzz (With Aggro Change) - Head (Scale 4,  Down 1)"] = {
371171,
},
["[DNT] Tseg's Tenacity - Summon"] = {
371174,
},
["[DNT] Ping Summon Dog"] = {
371175,
},
["Subterranean Magmammoth"] = {
371176,
},
["[DNT] - Zephyr's Zeal - Summon"] = {
371177,
},
["Zephyr's Zeal"] = {
371178,
},
["Fogl's Friendship"] = {
371179,
},
["[DNT] Fogl's Friendship - Summon"] = {
371180,
},
["[DNT] Elaichi's Exaltation - Summon"] = {
371181,
},
["Elaichi's Exaltation"] = {
371182,
},
["Commander's Flame"] = {
371185,
},
["Whirling Updraft Visual [DNT]"] = {
371195,
},
["Test Set - Dracthyr Quest B"] = {
371196,
},
["Despawn Earthen Pillar"] = {
371198,
},
["Surging Breeze"] = {
371213,
373700,
},
["[DNT] Harpy Chef Hat - Visual"] = {
371217,
},
["Melt Down Draconium"] = {
371224,
},
["Melt Down Serevite"] = {
371225,
},
["Reconfiguration Emitter"] = {
371226,
371254,
371273,
371275,
371697,
371840,
372629,
373233,
},
["[DNT] Transfer"] = {
371227,
371229,
},
["Eight Legs of Fury"] = {
371230,
372497,
372501,
374406,
},
["Predator Presence"] = {
371238,
381901,
412583,
},
["Predatory Fear"] = {
371240,
381900,
412582,
},
["Clipboard"] = {
371242,
453737,
467400,
},
["Tyler's Placeholder Aura (DNT)"] = {
371246,
},
["Icy Preservation"] = {
371251,
},
["[DNT] Harpy - Side 10 - Abandon Spell"] = {
371252,
},
["Shattered Preservation"] = {
371253,
},
["[DNT] Glider Down - Aura"] = {
371256,
},
["Renewing Breath"] = {
371257,
381923,
},
["Dream Catalyst"] = {
371258,
},
["Corrupting Rage (OLD DNT)"] = {
371259,
},
["Iced Phial of Corrupting Rage (OLD DNT)"] = {
371260,
},
["Kill Automaton Boss"] = {
371261,
},
["Start Training Conversation"] = {
371263,
},
["Cancel Aura, self [DNT]"] = {
371265,
},
["Crystal King (DND)"] = {
371266,
372574,
372589,
},
["Cast Training Aura"] = {
371267,
},
["Fated Raid"] = {
371278,
377593,
},
["Bottle of Briny Seawater"] = {
371279,
371323,
},
["Seabraid Merchandise"] = {
371281,
},
["Azure Archives Force Reaction (DNT)"] = {
371288,
380484,
},
["Looting..."] = {
371292,
},
["Repaired Construct Name Override"] = {
371293,
},
["Pacified Construct Name Override"] = {
371294,
},
["Summon Toluijin"] = {
371295,
371296,
},
["Chirpsnide Auto-Excre-Collect Tank"] = {
371300,
},
["Draconium Needle Set"] = {
371302,
},
["Attach Line"] = {
371303,
},
["Draconium Skinning Knife"] = {
371304,
},
["Training - Conversation Spell"] = {
371307,
},
["[DNT] Scarab Missile"] = {
371308,
},
["Draconium Pickaxe"] = {
371309,
},
["Creator Racing Check"] = {
371310,
},
["[DNT] Scarab Missile 3"] = {
371311,
},
["Hook Despawn (DNT)"] = {
371316,
},
["Reconfiguration Eruption"] = {
371317,
},
["Surging Breeze (Tracking Aura)"] = {
371324,
},
["Enigma Arena VO Cooldown Aura"] = {
371330,
},
["Draconium Leatherworker's Knife"] = {
371338,
},
["Training - Aura Spell"] = {
371342,
},
["Draconium Sickle"] = {
371343,
},
["Draconium Blacksmith's Hammer"] = {
371344,
},
["Training - Not Displayed Aura Spell"] = {
371345,
},
["Training - Kill Credit Conversation Spell"] = {
371346,
},
["Elemental Chaos: Fire"] = {
371348,
},
["Armor Spikes"] = {
371349,
372528,
378994,
396581,
},
["Elemental Chaos: Air"] = {
371350,
},
["Elemental Chaos: Earth"] = {
371351,
},
["Elemental Chaos: Frost"] = {
371353,
},
["Eye in the Storm"] = {
371355,
},
["Draconium Leatherworker's Toolset"] = {
371360,
},
["Arcane Illusion: Gnoll"] = {
371363,
392964,
},
["Draconium Blacksmith's Toolbox"] = {
371364,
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
["Fated Infusion: Reconfiguration Emitter"] = {
371381,
},
["Assuaged Elementals"] = {
371382,
},
["[DNT] Gorloc Shells - Blowing Conch"] = {
371389,
},
["Serevite Skeleton Key"] = {
371394,
371811,
},
["Serevite Repair Hammer"] = {
371395,
371768,
},
["Can Hook (DNT)"] = {
371397,
},
["[DNT]Lord Basilton Summon"] = {
371400,
},
["Anvilley the Anvil"] = {
371402,
},
["Alvin the Anvil"] = {
371403,
378738,
},
["[DNT]Lord Basilton Guardian"] = {
371404,
},
["[DNT] Cancel Screechflight Disguise"] = {
371408,
396082,
396083,
},
["[DNT]Remove Basilton Summon Aura"] = {
371409,
},
["[DNT] Taxi Engine Flame VFX"] = {
371411,
},
["Khaz'gorite Blacksmith's Hammer"] = {
371412,
},
["[DNT] Matriarch Summoned - Aura"] = {
371414,
},
["Coughing Fit"] = {
371415,
},
["Prevent Jump"] = {
371418,
},
["Life-Giver's Flame"] = {
371426,
371441,
371445,
},
["Pumpkin Hat"] = {
371429,
},
["End Climb [DNT]"] = {
371431,
},
["Bulwark's Blessing"] = {
371432,
371437,
},
["Is On Upper Level [DNT]"] = {
371434,
},
["Bubbled!"] = {
371436,
374347,
},
["Winded!"] = {
371440,
371460,
},
["Dragonfly Delicacy"] = {
371442,
},
["Ping Hornswog"] = {
371443,
},
["Protoform Barrier"] = {
371447,
371524,
371597,
371696,
371701,
371796,
371847,
373156,
373206,
},
["COSMETIC - Generic - Golden Torch Fire - (DNT)"] = {
371455,
},
["[DNT] Dismount Aura"] = {
371456,
1300396,
},
["Watery Regeneration"] = {
371462,
},
["Tuskarr Whaler (DND)"] = {
371464,
},
["[DNT] Abandon Quest - Side 10 - Destroy Item, Cancel Auras"] = {
371468,
},
["Professor Chirpsnide's Im-PECK-able Harpy Disguise"] = {
371470,
},
["[DND] Attempt Survey"] = {
371478,
},
["Summon Water Crystal"] = {
371486,
},
["Numbing Cold"] = {
371489,
389434,
396088,
397494,
397495,
397496,
436576,
},
["Sneaky"] = {
371492,
405756,
1238098,
},
["[DNT] House of Plagues"] = {
371503,
},
["Whelmed!"] = {
371505,
},
["Summon Vine Locked Chest"] = {
371506,
},
["Tracker"] = {
371508,
371510,
373807,
425702,
},
["Remove Vine Aura Stack"] = {
371516,
},
["Fire a Ball"] = {
371517,
},
["Seared Defender's Blade"] = {
371522,
371523,
371530,
371531,
371532,
371533,
},
["Decrypting Ancient Cyphers"] = {
371525,
371574,
},
["Shaggy"] = {
371534,
},
["Prepare Potion Cauldron of Ultimate Power"] = {
371535,
371606,
371611,
406963,
406964,
406965,
},
["[DNT] Safety Trigger"] = {
371536,
},
["[DNT] Safety Aura"] = {
371538,
},
["Rot Fling"] = {
371539,
},
["Suspiciously Fuzzy Drink"] = {
371541,
371546,
371547,
},
["Fishy Leap"] = {
371542,
371544,
},
["Cute and Cuddly!"] = {
371543,
},
["Carrying Lionfish [DNT]"] = {
371545,
},
["Dust Bolt"] = {
371551,
},
["Construction Window: Potion Cauldron of Ultimate Power"] = {
371554,
371607,
371612,
},
["Caught a Star!"] = {
371557,
372165,
},
["Healing Wings Rescue"] = {
371568,
},
["Primal Forces"] = {
371572,
371573,
371580,
},
["[DNT] Spell"] = {
371575,
411850,
411851,
411852,
411853,
411854,
411855,
411856,
412540,
412566,
412602,
414536,
1301235,
},
["Primal Force"] = {
371577,
},
["Storm-Touched"] = {
371581,
388935,
389544,
389592,
389608,
},
["Spike the Ball"] = {
371586,
},
["Spike the Ball Aura"] = {
371589,
},
["Contact Spirit"] = {
371592,
},
["[DNT] Summon Brena's Totem"] = {
371593,
371990,
},
["Wakyn"] = {
371594,
},
["Ambient Storms"] = {
371596,
},
["Freedom Charge [DNT]"] = {
371598,
},
["Unlock Vine Chest"] = {
371600,
},
["Enigma Arena Reaction Trigger"] = {
371601,
},
["Enigma Arena Reaction Trigger - Low Health"] = {
371602,
},
["Hammer and Nail"] = {
371603,
},
["Despawn Vine Locked Chest Bunny"] = {
371619,
},
["High Society Duck [DNT]"] = {
371620,
},
["Summon Violet Violence"] = {
371621,
},
["luke test (DNT)"] = {
371623,
},
["Conductive Mark"] = {
371624,
371631,
371634,
375331,
375332,
376807,
391595,
391600,
391686,
392759,
395281,
395295,
397487,
},
["Channel: Decay to Target [DNT]"] = {
371632,
},
["Summon Secretive Frogduck"] = {
371636,
},
["R.A.D."] = {
371637,
},
["ForceCast Summon"] = {
371639,
},
["Primal Enhanced Tool"] = {
371641,
371680,
371681,
},
["[DNT] Ping Tuskarr"] = {
371642,
383985,
395354,
},
["Duckling Ping [DNT]"] = {
371643,
},
["Dracothyst Sharpened Weapon"] = {
371647,
371649,
},
["10.0 Azure Span - Ruins of Karnthar - Quest - Dummy Aura (YGR)"] = {
371648,
},
["Primal Whetstone"] = {
371650,
},
["Executed"] = {
371652,
1249010,
1249022,
},
["Summon Crystalline Mini-Monster"] = {
371655,
},
["[DNT] Dragonwhelp Wear Glasses"] = {
371657,
},
["[DNT] Briefing"] = {
371660,
},
["[DNT] Forcecast Summon 2"] = {
371662,
},
["[DNT] Forcecast Summon 3"] = {
371663,
},
["[DNT] Forcecast Summon 5"] = {
371664,
},
["Sit on Belloc's Head [DNT]"] = {
371665,
},
["Arcane Bounce"] = {
371666,
},
["[DNT] Forcecast Summon 4"] = {
371667,
},
["Private Conversation [DNT]"] = {
371668,
372330,
398281,
405778,
405780,
406931,
411154,
1253619,
1254263,
1256698,
1256917,
},
["[DNT] Summon Tuskarr 1"] = {
371673,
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
["Wear Belloc's Hat [DNT]"] = {
371683,
},
["Giving Banana"] = {
371685,
371686,
371687,
},
["Ley Scepter"] = {
371689,
371690,
371691,
},
["Searching Through Bag"] = {
371692,
371831,
456671,
},
["Bag Throw (DNT)"] = {
371693,
},
["Despawn Walls [DNT]"] = {
371694,
},
["Tail Lockout [DNT]"] = {
371695,
},
["Imbuing (DNT)"] = {
371698,
371699,
},
["Fated Infusion: Protoform Barrier"] = {
371703,
},
["Hover Infusion"] = {
371704,
371705,
},
["Cave In Clear [DNT]"] = {
371707,
},
["Hallowed One"] = {
371708,
371780,
},
["[DNT] Convo 1"] = {
371719,
},
["Protoform Barrier Explosion"] = {
371720,
},
["Hold Bucket"] = {
371721,
},
["Supply Crate"] = {
371722,
},
["Prepare Cauldron of the Pooka"] = {
371723,
371724,
371725,
},
["AttackUnarmed>CombatWound [DNT]"] = {
371730,
373360,
391584,
},
["Sparring Aura: AttackUnarmed [DNT]"] = {
371732,
371733,
428003,
1262214,
},
["Restoration - celina restores shrine [DNT]"] = {
371738,
},
["[DNT] Cancel Aura - Supply Crate"] = {
371739,
},
["Weightless"] = {
371741,
371820,
371821,
383088,
394854,
1223722,
},
["[DNT] Summon Tuskarr 2"] = {
371743,
},
["[DNT] Summon Tuskarr 3"] = {
371744,
},
["[DNT] Summon Tuskarr 4"] = {
371745,
},
["[DNT] Summon Tuskarr 5"] = {
371746,
},
["Pick Up Ranseur"] = {
371748,
},
["rleask Test Empowered Spell"] = {
371749,
},
["Ping Water Collector"] = {
371750,
},
["[DNT]Watery Essence"] = {
371752,
},
["Restoration - theramus restores shrine [DNT]"] = {
371754,
},
["Fel-Infused Veins"] = {
371755,
},
["Entropic Heart"] = {
371758,
},
["Restoration - felina restores shrine [DNT]"] = {
371759,
},
["[DNT] Boss Ward Periodic"] = {
371760,
},
["Testing..."] = {
371766,
},
["Conversation Start [DNT]"] = {
371769,
},
["Primal Blizzard"] = {
371774,
371836,
373059,
378751,
391593,
391599,
},
["Kill Credit: Ipko Found [DNT]"] = {
371781,
},
["Aura: Scenario Area [DNT]"] = {
371782,
},
["Send Area Trigger Event [DNT]"] = {
371785,
},
["Fiery Havoc"] = {
371788,
},
["[DND] Zoom Dummy"] = {
371795,
},
["[DNT] AIcast Dummy Interact"] = {
371810,
},
["[DNT] Ability 01 - Periodic"] = {
371813,
373143,
375434,
375538,
377786,
378046,
378136,
378932,
},
["Conversation Aura: Talk/Question/Flex/Laugh [DNT]"] = {
371815,
},
["Begin Azure Span Ch 2 Stage 2 Quests"] = {
371822,
},
["[DNT] Ability 02 - Periodic"] = {
371825,
373144,
375437,
375539,
377787,
378048,
378137,
378933,
},
["Cycle of Life"] = {
371832,
371871,
371877,
371879,
381745,
388973,
},
["Shard of Entropy"] = {
371833,
},
["Play Ambient Scene: Alexstrasza + Raszageth Fight [DNT]"] = {
371835,
},
["Channel: Decay from Ground [DNT]"] = {
371837,
},
["Shivering Lances"] = {
371860,
371864,
},
["[DNT] Holding Food - Fish Burger"] = {
371861,
},
["Ambitious Underboss Name Override + Banner [DNT]"] = {
371863,
},
["Remove Loss of Control"] = {
371870,
},
["Opportunistic Stalker Name Override"] = {
371873,
},
["Scheming Shaman Name Override"] = {
371874,
},
["Infurious Vengeance"] = {
371876,
371886,
371911,
},
["[DNT] Decay Ancient"] = {
371880,
},
["Despawn summoned units [DNT]"] = {
371882,
387697,
},
["Summon Reclaimer"] = {
371895,
},
["Flame Bound Blast"] = {
371896,
},
["Arcane Echoes"] = {
371897,
423640,
423642,
423643,
},
["Display [DNT]"] = {
371898,
},
["Bound Flame Elemental"] = {
371899,
},
["Know Your Enemy: Proto-Dragons"] = {
371902,
},
["Cancel Know Your Enemy: Proto-Dragons (DND)"] = {
371903,
},
["[DND] Elusive Gnome Found"] = {
371904,
},
["After the Wildfire"] = {
371905,
371982,
400734,
},
["Channel: MEGA Decay to Target [DNT]"] = {
371906,
},
["[DND] Dragonbane Keep Vista"] = {
371907,
},
["In Scenario Area Trigger [DNT]"] = {
371912,
},
["Summon Yipper"] = {
371925,
},
["Conspire"] = {
371926,
371928,
371931,
},
["Time-Lost Slyvern"] = {
371930,
},
["Pyroblast Driver"] = {
371932,
},
["[DND] Air Elemental Channel"] = {
371934,
413388,
},
["Ping Mags"] = {
371935,
371937,
371941,
371943,
372925,
372927,
372947,
372949,
},
["Deep Freeze Driver"] = {
371938,
},
["Alvi Initial Approach Trigger"] = {
371940,
},
["Display Aura Test"] = {
371945,
},
["Recover Mana"] = {
371949,
},
["Rifle"] = {
371950,
},
["Lock and Load Driver"] = {
371953,
},
["[DNT] Side - Gorloc Village - Final Quest Effects"] = {
371954,
},
["Stone Missile"] = {
371956,
372802,
373458,
},
["Living Fuse"] = {
371961,
403561,
403562,
403564,
407053,
},
["Plague Pool"] = {
371962,
371963,
371964,
371965,
},
["Burning Chain"] = {
371966,
371992,
372824,
374451,
387059,
},
["Slimewaves"] = {
371967,
371970,
371973,
372028,
372039,
},
["Throw Targeting Delay"] = {
371969,
},
["Elemental Surge"] = {
371971,
371977,
371981,
397528,
},
["Frost Expulsion"] = {
371979,
},
["Empower Totem"] = {
371980,
371997,
1300085,
1300086,
},
["Repelling Burst"] = {
371983,
371987,
371988,
372157,
373409,
373410,
},
["[DNT] Living Bomb Failure Warning"] = {
371985,
},
["Tempest Call"] = {
371986,
381558,
381560,
382622,
382627,
},
["[DNT] Bomb Exclusion Aura"] = {
371994,
},
["Restriction Aura"] = {
371998,
382922,
385758,
},
["Vicious Cycle"] = {
371999,
372015,
372019,
},
["The Waking Shores Aura [DNT]"] = {
372001,
},
["Dragon Isles Aura [DNT]"] = {
372002,
1251205,
},
["Calming Scents"] = {
372003,
372025,
},
["Dream Manifest"] = {
372006,
427327,
},
["Nature Dissolve Out"] = {
372007,
},
["[DNT] AIcast Placing"] = {
372017,
},
["Summon Vine Locked Chest Invisible Bunny"] = {
372021,
},
["Artifact for the Dragonscale Expedition"] = {
372022,
},
["Artifacts for the Dragonscale Expedition"] = {
372023,
},
["Smells Good"] = {
372026,
},
["Slashing Blaze"] = {
372027,
},
["Wrapped in Webs"] = {
372044,
374104,
374503,
},
["Steel Barrage"] = {
372047,
372794,
1309705,
},
["Oppressing Roar"] = {
372048,
406971,
},
["Cooking sparkle smoke effect between hands [DNT]"] = {
372049,
},
["Enigma Arena"] = {
372050,
372069,
},
["Breath of Ice"] = {
372051,
372228,
372230,
372765,
372830,
},
["Summon Rock  Locked Chest"] = {
372054,
},
["Rock Aura"] = {
372062,
386554,
},
["Lingering Image A"] = {
372066,
},
["Unlock Rock Chest"] = {
372070,
},
["Remove Rock  Aura Stack"] = {
372071,
},
["Despawn Rock Locked Chest Bunny"] = {
372072,
},
["Lingering Image B"] = {
372073,
},
["Lingering Image C"] = {
372075,
},
["Lingering Image D"] = {
372076,
},
["Expedition Task Accepted"] = {
372078,
372095,
},
["R.A.D.D.E.R."] = {
372084,
},
["Blazing Rush"] = {
372087,
372088,
372796,
372797,
373114,
384430,
384445,
385393,
1305363,
1310157,
1310160,
},
["Renewed Proto-Drake: Red Scales"] = {
372091,
},
["Star Flinger"] = {
372092,
},
["Cleanse Puddle"] = {
372096,
},
["Create Item: Task"] = {
372097,
},
["To Stormwind"] = {
372098,
},
["You're a Star!"] = {
372099,
},
["[DNT] Kill Credit - Tracking Quest - Bolor Collar"] = {
372100,
},
["Summon Arcane Entity"] = {
372101,
},
["[DNT] Kill Credit - Tracking Quest - Zaya Collar"] = {
372102,
},
["Task Abandoned"] = {
372103,
},
["Tutaqan starts conversation [DNT]"] = {
372104,
},
["Error"] = {
372105,
384454,
384456,
388981,
398070,
399229,
410706,
432915,
432916,
432917,
434310,
442295,
448914,
453005,
458961,
458975,
1291688,
1321882,
1321892,
},
["[DNT] Scenario Border"] = {
372116,
374179,
383775,
388295,
418995,
419875,
420572,
420822,
1227394,
1233928,
1233939,
1234741,
1238842,
1240348,
1285924,
},
["Enable Rock Targets"] = {
372117,
},
["Disable Rock Targets"] = {
372118,
},
["Alchemical Flavor Pocket"] = {
372120,
},
["To Orgrimmar"] = {
372131,
},
["Eruptive Crush"] = {
372135,
373406,
376186,
383928,
},
["Withering Away!"] = {
372141,
378054,
},
["Chieftain RP Convo Start [DNT]"] = {
372145,
},
["Complete Azure Span Ch 2 Stage 2 Quests"] = {
372146,
},
["Ravaging Spear"] = {
372147,
374711,
},
["Tutaqan talk about stones [DNT]"] = {
372150,
},
["Elemental Convergence"] = {
372153,
375438,
},
["[DNT] Time Travelling"] = {
372154,
372159,
},
["[DNT] Lightning Rod"] = {
372156,
},
["Begin Azure Span Ch 2 Stage 3 Quests"] = {
372164,
},
["Loot Supplies"] = {
372166,
},
["[DNT] Interact Supplies - Effects"] = {
372167,
},
["[DND] Scenario Area Trigger - XXX"] = {
372168,
398037,
398038,
398039,
398040,
},
["Eureka!"] = {
372169,
424603,
},
["Start: Boat Boarding RP [DNT]"] = {
372171,
372172,
372175,
383046,
383047,
383048,
},
["Start: Boat Landing  RP [DNT]"] = {
372173,
372174,
372176,
383049,
},
["Stepping Stone"] = {
372177,
},
["Arcane Stepping Stone"] = {
372179,
378026,
},
["Arcane Detonation (DNT)"] = {
372181,
},
["Arcane Eyes"] = {
372192,
},
["Mirror Image Vanish"] = {
372193,
},
["Oathstone (DNT)"] = {
372194,
},
["Ping - Sentry"] = {
372196,
},
["Trunk Slam"] = {
372197,
},
["1. Shrine Restoration, strong blue green effects and impact [DNT]"] = {
372206,
},
["[DNT] Drakonid Wearing Half-Glasses"] = {
372207,
},
["Djaradin Lava"] = {
372208,
398200,
},
["Lava Drip"] = {
372209,
372210,
372211,
394966,
394967,
394968,
},
["Lava Spill"] = {
372212,
372213,
394964,
394965,
},
["Caught a Star 2"] = {
372214,
},
["Molten Plate"] = {
372219,
372220,
},
["Obsidian Plate"] = {
372221,
},
["Mending Clay"] = {
372223,
},
["Dragonbone Axe"] = {
372224,
372225,
},
["[DNT] Ch 4 - End Phase Aura"] = {
372227,
},
["Summon Emberthal"] = {
372231,
372232,
373473,
373478,
397637,
397659,
398669,
},
["Energy Loop"] = {
372233,
372234,
},
["Rocks Inert"] = {
372236,
},
["Collecting Fish"] = {
372237,
},
["Call Spiderlings"] = {
372238,
372242,
372770,
372975,
372976,
372978,
},
["Rocks Active"] = {
372240,
},
["Players Won - Summon Questgiver"] = {
372244,
},
["Mend Wounds"] = {
372247,
},
["Summon Fishing Net [DNT]"] = {
372249,
},
["Throw Fishing Net"] = {
372250,
393734,
},
["Cloak and Dagger"] = {
372254,
372256,
},
["[DNT] Play Scene"] = {
372258,
372974,
373110,
382008,
398452,
403082,
417211,
417444,
418190,
418841,
419046,
419070,
421502,
426153,
428782,
428804,
428813,
430768,
432559,
432810,
432822,
432824,
432832,
432836,
432863,
432865,
433221,
434209,
436064,
440300,
440481,
440523,
441773,
445183,
446155,
458621,
459233,
459656,
460109,
460241,
460445,
460550,
461442,
462055,
463552,
463624,
463625,
463728,
463752,
464189,
464191,
464194,
464397,
464716,
465549,
465858,
465864,
470346,
474306,
1214651,
1214652,
1223645,
1224062,
1224076,
1225764,
1226296,
1226899,
1226988,
1227098,
1227168,
1227172,
1227579,
1227608,
1227673,
1227790,
1230696,
1230945,
1231226,
1231658,
1231758,
1231986,
1232084,
1232945,
1233646,
1233805,
1239284,
1239290,
1243681,
1243719,
1243734,
1247535,
1257180,
1261505,
1279974,
1283847,
1285757,
1285776,
1295037,
1296321,
},
["Novice Culinarian Hat"] = {
372259,
},
["Pierce Marrow"] = {
372262,
372266,
},
["Morsel's Culinarian Hat"] = {
372263,
},
["[DNT/Unused] Barrier Argument"] = {
372264,
},
["Review Battle Plan"] = {
372265,
372271,
372292,
},
["Permanent Feign Death (Electrocuted)"] = {
372269,
},
["Looming End"] = {
372276,
372349,
},
["Dragging Tuskarr (DNT)"] = {
372277,
372278,
},
["Star Slam 2"] = {
372282,
},
["[DNT] Arrived"] = {
372285,
},
["Replicating Essence"] = {
372286,
372287,
372294,
372321,
372324,
372325,
372327,
372343,
372359,
372421,
372443,
372445,
},
["Conflagrant Battery"] = {
372293,
372295,
372296,
372297,
372316,
372317,
372391,
372393,
372400,
},
["Observe the Citadel"] = {
372300,
},
["[DNT]Kill Credit"] = {
372304,
},
["Shifting Malice"] = {
372306,
},
["Burning Vehemence"] = {
372307,
400370,
},
["Glacier Crush"] = {
372310,
},
["Score!"] = {
372312,
376311,
396323,
},
["[DNT] Flex Anim"] = {
372318,
},
["[DND] Trigger Mini-Boss Spawn 01"] = {
372320,
},
["Spawn Djaradin Troops [DNT]"] = {
372326,
372328,
},
["Egg Go Boom"] = {
372333,
},
["Under Siege"] = {
372337,
},
["Pause if Enemies Near [DNT]"] = {
372338,
},
["[DND] Summon Mini-Boss Air 01"] = {
372340,
},
["[DNT] On Death Effect"] = {
372342,
374896,
375095,
375799,
},
["[DNT] Aura Displayed"] = {
372344,
},
["Trapped in Fishing Net [DNT]"] = {
372347,
},
["[DNT] Aura Not Displayed"] = {
372348,
401587,
401590,
401592,
401593,
401618,
401622,
401623,
401624,
},
["Holy Conductor"] = {
372350,
},
["[DNT] Barrier Argument + Kill Credit"] = {
372351,
},
["Sniper Rifle"] = {
372352,
},
["Practicing"] = {
372353,
},
["Dragon Taxi to Summit"] = {
372356,
382961,
},
["Piety of Mana"] = {
372358,
372362,
},
["Growing Embers"] = {
372360,
},
["Bludgeoning Rock"] = {
372361,
},
["Bludgeoned"] = {
372365,
},
["Cosmetic Aura: Periodic Decay Missiles Create Puddles [DNT]"] = {
372367,
372401,
372402,
},
["Gales of Song"] = {
372370,
},
["Shieldbreaker"] = {
372375,
372377,
},
["[DNT] Enable Basic Ranged Attack"] = {
372379,
},
["[DNT] Enable Signature Attack"] = {
372380,
},
["[DNT] Enable Tank Hit"] = {
372382,
},
["[DNT] Enable Secondary Attack"] = {
372386,
},
["Dragon Taxi to Ground"] = {
372388,
},
["[DNT] Soak Training"] = {
372396,
},
["Tournament Banner"] = {
372403,
401182,
401184,
},
["Rapid Retreat"] = {
372409,
401025,
},
["Mass Disintegration"] = {
372415,
411348,
411354,
411355,
},
["Judgment Driver"] = {
372417,
},
["Fated Power: Protoform Barrier"] = {
372418,
},
["Fated Power: Reconfiguration Emitter"] = {
372419,
},
["Exhausted Essence"] = {
372422,
372427,
372428,
},
["Fated Infusion: Replicating Essence"] = {
372423,
},
["Fated Power: Replicating Essence"] = {
372424,
},
["Replication"] = {
372425,
372426,
372429,
410026,
411659,
},
["Accompanied by Zera"] = {
372444,
372446,
},
["Testing Scene"] = {
372447,
},
["Icicle Spike"] = {
372448,
},
["Twisted Fang"] = {
372449,
},
["[DNT] Summon Bronze Temple Crystal"] = {
372451,
},
["[DNT] AC Testing - tuning test mctest face"] = {
372453,
},
["[DNT] Dragon Crystal Reverse Missile - East"] = {
372455,
},
["Imbued Magma"] = {
372461,
372472,
},
["Channel: Play Harp (Nightborne Female) [DNT]"] = {
372465,
},
["Summon Mags"] = {
372467,
372468,
},
["Scarlet Adaptation"] = {
372469,
372470,
},
["Channel: Look at Map [DNT]"] = {
372471,
},
["[DNT] Time Pull Complete - East"] = {
372475,
},
["Temporal Destabilizing Beam"] = {
372477,
372959,
373029,
382253,
383513,
},
["[DNT] Sonava's Conversation Ender"] = {
372479,
},
["[DNT] Kill Credit: Windyfin Corpse"] = {
372480,
},
["JustSpawned"] = {
372482,
},
["Kill Credit: Dissect Soggymaw [DNT]"] = {
372483,
},
["Hurl Filth"] = {
372486,
},
["[DNT] RP Kill Credit"] = {
372493,
456907,
},
["Infused Frost"] = {
372496,
},
["Channel: Look Through Spyglass (Nightborne Male) [DNT]"] = {
372498,
},
["Carrying Bronze Crystal"] = {
372500,
},
["Dragon Crystal Dropoff Missile - Siaszerathel"] = {
372504,
},
["Ursoc's Fury"] = {
372505,
377210,
},
["[DNT] Ping Beleaguered Explorers"] = {
372506,
},
["Shadow Wand"] = {
372508,
},
["Hand materials to Kuliqa [DNT]"] = {
372509,
},
["Kuliqa makes weapons [DNT]"] = {
372513,
},
["Holy Tome"] = {
372515,
},
["Call for Zera"] = {
372518,
},
["Dismiss Zera"] = {
372520,
372521,
},
["Create Decay Puddle [DNT]"] = {
372525,
},
["Time Lord"] = {
372527,
},
["Hideous Laughter"] = {
372529,
},
["Ruby Spear"] = {
372533,
373203,
},
["Dragonflight Scaling Aura"] = {
372534,
},
["[DNT] Sonava's Conversation Restarter"] = {
372537,
},
["Apex of Ice"] = {
372539,
372540,
395372,
},
["Summon Bronze Temple Crystal - Zera"] = {
372541,
},
["Scorching Fusillade"] = {
372542,
372543,
372548,
373084,
373089,
},
["Dragon Crystal Dropoff Missile - Andantenormu"] = {
372547,
},
["Bloodthirsty Howl"] = {
372553,
},
["Poison Trap"] = {
372558,
372560,
372562,
432152,
432153,
448536,
448543,
},
["Binding Spear"] = {
372561,
372583,
372605,
373540,
373541,
383774,
395540,
},
["Bold Ambush"] = {
372566,
372570,
},
["[DNT] Lathos zapped"] = {
372569,
},
["Element-Infused Rocket Helmet"] = {
372573,
372576,
382371,
},
["Divining Knowledge"] = {
372578,
},
["Rynea's Stormshield"] = {
372579,
},
["Ancient Studies"] = {
372580,
373662,
},
["Tuskarr Spear Strike"] = {
372582,
},
["Forgotten Ritual"] = {
372584,
},
["Azure Frillfish"] = {
372585,
},
["The Primalist Future Survivor Gear"] = {
372586,
},
["Teleport Underwater (DNT)"] = {
372588,
},
["Rune of Mending"] = {
372599,
382721,
382728,
},
["Rune of Fire"] = {
372602,
},
["Untimely Awakening"] = {
372603,
},
["Dragonflight"] = {
372604,
},
["Dragon's Rest"] = {
372606,
395116,
},
["Surge Forward"] = {
372608,
376743,
386449,
1227914,
},
["Skyward Ascent"] = {
372610,
376744,
386451,
1227916,
},
["Battle Ready"] = {
372612,
395793,
396976,
397476,
403063,
405552,
405707,
406511,
406720,
407700,
409251,
409984,
410006,
410677,
414169,
420989,
423326,
423328,
423386,
427238,
427241,
427242,
429853,
429854,
430872,
431589,
437151,
464099,
464110,
1216470,
1216472,
1216873,
1217335,
1217792,
1224727,
1234834,
1241649,
1241654,
1241655,
},
["Invoke Stasis"] = {
372613,
},
["Trampoline Time is NOoooooOOOOOOwwwwwWWWWWW"] = {
372614,
},
["Ember Reach"] = {
372615,
},
["Empyreal Blaze"] = {
372616,
372617,
},
["Vulnerable Flesh"] = {
372618,
},
["Hatch Whelp"] = {
372619,
373159,
},
["Easily Disturbed"] = {
372620,
373808,
},
["Resonating Orb"] = {
372623,
372650,
372652,
372684,
382071,
},
["Chaotic Essence"] = {
372625,
372626,
372627,
372628,
372630,
372631,
372633,
372634,
372640,
372641,
385020,
},
["Chaotic Mote"] = {
372635,
372636,
},
["Chaotic Destruction"] = {
372638,
},
["Fated Infusion: Chaotic Essence"] = {
372639,
},
["Fated Power: Chaotic Essence"] = {
372642,
},
["[DND] Create Node Proximity Trigger"] = {
372643,
},
["[DND] Player Approaches"] = {
372644,
},
["Grant +1 Waygate Energy"] = {
372645,
},
["Empower Ancient Waygate"] = {
372646,
},
["Fated Power: Creation Spark"] = {
372647,
},
["Pervasive Cold"] = {
372648,
},
["[DNT] Client A - Obsidian Citadel"] = {
372649,
372651,
},
["Conversation Aura: Talk [DNT]"] = {
372653,
439280,
1236768,
},
["Possible Future You [DNT]"] = {
372654,
372655,
372658,
},
["[DNT] Beam on Eternus Bubble"] = {
372659,
373163,
376610,
},
["Charge Lure"] = {
372666,
390568,
390571,
390588,
390589,
390596,
390602,
},
["Crystal Shatter [DNS]"] = {
372668,
372669,
372671,
},
["Djaradin Bolt-Thrower"] = {
372670,
},
["Infuse Corruption"] = {
372674,
372711,
396101,
},
["[DNT] Phase Out"] = {
372675,
397545,
},
["[DNT] Plains Hunting Party"] = {
372679,
},
["Khadgar Scene"] = {
372681,
},
["Primal Chill"] = {
372682,
373589,
},
["Cold Claws"] = {
372683,
373803,
1305233,
1305234,
},
["Primal Infusion"] = {
372693,
},
["Excavating Blast"] = {
372696,
372710,
1305201,
},
["Jagged Earth"] = {
372697,
394924,
394925,
394926,
},
["[DNT] Condition check trigger convo delay"] = {
372699,
},
["[DNT] Tyrannikus Fight Animation"] = {
372708,
},
["Start: Boat Landing RP [DNT]"] = {
372712,
383050,
383051,
383052,
},
["Furbolg Smash (DNT)"] = {
372715,
},
["Ancient Dynamo"] = {
372716,
},
["Earthen Shards"] = {
372718,
415489,
},
["Dragonscale Basecamp Waygate Recharging [DND]"] = {
372721,
},
["Node 5 Waygate Recharging"] = {
372722,
},
["Node 6 Waygate Recharging"] = {
372723,
},
["Unlearn Reset Cooldown [DND]"] = {
372724,
},
["Frostbreath"] = {
372727,
},
["Channel: Carry Crate (Reliquary 01) [DNT]"] = {
372729,
},
["Toxic Phial Tracking Aura (DNT)"] = {
372734,
},
["Channel: Carry Barrel (Reliquary 01) [DNT]"] = {
372737,
},
["Channel: Carry Jar (Reliquary 02) [DNT]"] = {
372738,
},
["Channel: Carry Bookstack (Reliquary 03) [DNT]"] = {
372740,
},
["Channel: Carry Reliquary Supplies (Crate,Barrel,Jar,Books) [DNT]"] = {
372741,
},
["Ice Shield"] = {
372743,
372749,
384933,
1292220,
},
["Destroy Meat"] = {
372745,
},
["Strafing Run Target"] = {
372746,
406109,
},
["[DNT] Decay Ancient Destroying"] = {
372747,
},
["Teleport To Safe Loc [DNT]"] = {
372748,
},
["Summon Jean's Lucky Fish"] = {
372750,
},
["[DNT] Client B - Obsidian Citadel"] = {
372753,
372754,
},
["Post RTC Conversation [DNT]"] = {
372755,
},
["Geoscanner Test [DNS]"] = {
372758,
},
["Divine Word"] = {
372760,
},
["Divine Favor: Chastise"] = {
372761,
},
["Use Depleted Azure Crystal"] = {
372762,
},
["Gnoll Ambush Conversation"] = {
372767,
},
["Aligning"] = {
372769,
377620,
377636,
440749,
440753,
440755,
440756,
1232100,
1232101,
1232102,
1232132,
},
["Dragonrider Energy"] = {
372771,
372773,
},
["Teleport To Boat Loc [DNT]"] = {
372772,
},
["Training - Spell Visual (YGR)"] = {
372774,
},
["[DNT] Arcane Door"] = {
372776,
},
["Combat Phase Enabler [DNT]"] = {
372779,
},
["Darkmoon Deck: Ysera"] = {
372780,
372786,
},
["Divine Favor: Sanctuary"] = {
372783,
},
["Divine Word: Sanctuary"] = {
372784,
372787,
},
["Equipped Item Pet Tracker"] = {
372785,
},
["Resonating Disc"] = {
372788,
},
["[DNT] Primalist Protection"] = {
372789,
},
["Uktulut Backwater - Force Reaction 1 [DNT]"] = {
372790,
},
["Divine Favor: Serenity"] = {
372791,
},
["Knockback Big [DNT]"] = {
372792,
},
["Excavate"] = {
372793,
373497,
},
["Light Bonfire"] = {
372795,
},
["Clearing The Skies"] = {
372805,
386566,
386715,
414451,
414502,
414528,
414852,
414983,
417213,
},
["Carrying Ipko"] = {
372806,
},
["Cancel Feeding"] = {
372807,
386567,
386718,
},
["Frigid Shard"] = {
372808,
},
["Drop Ipko [DNT]"] = {
372813,
},
["Dropped Ipko"] = {
372816,
},
["Venomspout Poison"] = {
372823,
},
["Mud Barrier"] = {
372828,
},
["Refreshing Mixture"] = {
372829,
},
["Ipko Not Returned [DNT]"] = {
372833,
},
["Uplifting Mixture"] = {
372834,
},
["Lightwell Driver"] = {
372840,
},
["Architectural Stabilization"] = {
372841,
},
["Frostbreath Arachnid"] = {
372842,
372843,
373336,
},
["Lightwell Trigger"] = {
372845,
},
["Equipped Item Totem Tracker"] = {
372848,
},
["Skittish"] = {
372849,
469903,
1235802,
},
["Chillstorm"] = {
372851,
372961,
383925,
383984,
384001,
384002,
384097,
385518,
385621,
395186,
397076,
397077,
401848,
1307308,
1311543,
1312761,
},
["Leave Camp Antonidas Scene"] = {
372852,
},
["Searing Blows"] = {
372858,
372859,
},
["Suffocating Bubble"] = {
372862,
454524,
},
["Ritual of Blazebinding"] = {
372863,
372864,
372865,
1309540,
},
["Charge Azure Crystal"] = {
372866,
},
["Fleeing! [DNT]"] = {
372890,
372942,
},
["Wingrest Embassy Waygate Recharging [DND]"] = {
372903,
},
["Ruby Affinity"] = {
372904,
376889,
},
["Emerald Gardens Waygate Recharging [DND]"] = {
372905,
},
["Gnawing Madness"] = {
373229,
},
["Brackenhide Outskirts Waygate Recharging"] = {
372906,
},
["Torghast Template [DNT]"] = {
372907,
},
["Throwing Rocks"] = {
372908,
383057,
},
["Ruby Affinity x2"] = {
372909,
},
["Ruby Affinity x3"] = {
372910,
},
["Emerald Affinity"] = {
372911,
},
["Emerald Affinity x2"] = {
372912,
},
["Emerald Affinity x3"] = {
372913,
},
["Azure Affinity"] = {
372914,
376890,
},
["Azure Affinity x2"] = {
372915,
},
["Azure Affinity x3"] = {
372916,
},
["Obsidian Affinity"] = {
372917,
},
["Obsidian Affinity x2"] = {
372918,
},
["Obsidian Affinity x3"] = {
372919,
},
["Bronze Affinity"] = {
372920,
},
["Bronze Affinity x2"] = {
372921,
},
["Bronze Affinity x3"] = {
372922,
},
["Hearty Sustenance"] = {
372923,
},
["Legacy of Wisdom"] = {
372929,
404408,
},
["(Cosmetic) Blacksmithing"] = {
372930,
372931,
},
["Legacy of Knowledge"] = {
372932,
},
["Legacy of Power"] = {
372933,
},
["Node 7 Waygate Recharging"] = {
372934,
},
["Worn Adamantine Scale"] = {
372935,
},
["Enlivened Soot"] = {
372936,
372937,
},
["Talon-Raked Aegis"] = {
372938,
},
["Pulsating Eggshell"] = {
372939,
},
["Roar in a Bottle"] = {
372940,
373020,
},
["Untamed Savagery"] = {
372943,
},
["Reinvigoration"] = {
372945,
1266740,
1266743,
},
["Energized Membrane"] = {
372946,
},
["Colossal Fang"] = {
372948,
},
["Searing Coals"] = {
372950,
},
["Time Bubble Beam"] = {
372952,
},
["Unrelenting Growth"] = {
372953,
},
["Igneous Crucible"] = {
372954,
372956,
},
["Antique Oathstone"] = {
372958,
},
["Channel: Kirin Tor Falling Debris [DNT]"] = {
372962,
},
["Falling Debris Arcane Bubble [DNS]"] = {
372964,
},
["Hidden (DNT)"] = {
372967,
372968,
},
["Holy Ray"] = {
372969,
1234583,
1234897,
1235193,
},
["Fire Cannon (DNT)"] = {
372977,
372982,
},
["Empower Fire"] = {
372979,
},
["[DNT] Procession Kill Credit"] = {
372981,
},
["Essence Rush"] = {
372983,
409899,
},
["[DNT]Lord Basilton Summon in Hay"] = {
372987,
},
["Ice Bulwark"] = {
372988,
},
["Falling Debris Arcane Area [DNS]"] = {
372992,
},
["Swift Spectral Drake"] = {
372995,
},
["Chieftain Takes Ipko [DNT]"] = {
373000,
},
["Abandon Ipko [DNT]"] = {
373001,
},
["Revel in Darkness"] = {
373003,
},
["Spectral Sproutling"] = {
373005,
373008,
},
["End RTC: Proto-Dragon Arrival [DNT]"] = {
373006,
},
["Start RTC: Proto-Dragon Arrival [DNT]"] = {
373007,
},
["Leave Big Tree Hills Scene"] = {
373009,
},
["Elemental Attack [DNT]"] = {
373012,
407716,
},
["[DNT] Release the Hounds Kill Credit Collars"] = {
373013,
},
["Leave Fishing Outpost Scene"] = {
373014,
},
["Blaze Volley"] = {
373017,
},
["Summon Lashers"] = {
373024,
373936,
383062,
},
["Dreaming"] = {
373030,
421216,
427287,
429721,
1262428,
},
["Empowering Azure Defender"] = {
373031,
},
["Mud Splat"] = {
373034,
},
["Protector of the Frail"] = {
373035,
373036,
},
["Awaken Whelps"] = {
373037,
373046,
374016,
374035,
374754,
375490,
384346,
385632,
385641,
396065,
1305839,
},
["Sacred Bastion"] = {
373038,
},
["Alexstrasza Transform"] = {
373039,
373044,
373246,
373247,
373306,
373337,
},
["[DNT] Titan Barrier Visual"] = {
373040,
},
["Profane Gluttony"] = {
373041,
},
["Cancel Ipko Dropped [DNT]"] = {
373045,
},
["[DNT] Time Beam Ping"] = {
373047,
},
["Indemnity"] = {
373049,
},
["Solatium"] = {
373050,
},
["Lesson in Humility"] = {
373052,
},
["Abyssal Reverie"] = {
373054,
},
["Wickedness"] = {
373058,
374358,
},
["R.A.D.D.E.R.E.R"] = {
373061,
},
["[DNT] Timelings Spawn"] = {
373062,
},
["Kick Down Rope"] = {
373064,
},
["Throwing Rope"] = {
373068,
383055,
},
["Despawn Rope"] = {
373070,
},
["Rope Lash"] = {
373072,
373092,
373112,
},
["Summon Scavengers [DNT]"] = {
373073,
},
["Assault Ready"] = {
373076,
374326,
},
["Play RTC: Raszageth Entrance [DNT]"] = {
373078,
},
["Summon Timeless Causality - East"] = {
373081,
},
["Library of Alexstrasza Quest KC [DNT]"] = {
373082,
373992,
373993,
373994,
373995,
373996,
},
["Dragonflight Prologue Uldaman Quest Launch"] = {
373083,
},
["Shifting Loyalties"] = {
373086,
},
["Summon Timeless Causality - West"] = {
373090,
},
["Play RTC: Raszageth Retreat [DNT]"] = {
373094,
},
["[DNT] Client C - Obsidian Bulwark"] = {
373095,
373096,
},
["Play RTC: Wrathion Argument [DNT]"] = {
373098,
},
["[DNT] Apply Auras"] = {
373101,
},
["[DNT] Client D - Obsidian Bulwark"] = {
373106,
373107,
},
["Bounty: Critical Strike"] = {
373108,
},
["[DNT]Fire Elemental Steam Effect"] = {
373109,
},
["Slag Talons"] = {
373111,
},
["Bounty: Haste"] = {
373113,
},
["Bounty: Mastery"] = {
373116,
},
["RADDERER Event"] = {
373120,
},
["Bounty: Versatility"] = {
373121,
},
["[DNT]Fire Elemental Beam Cosmetic"] = {
373126,
},
["[PH] Primalist Keystone"] = {
373127,
},
["Dark Reprimand"] = {
373129,
373130,
400169,
400171,
400187,
1232592,
1232615,
},
["Ebon Scales Plea"] = {
373135,
373138,
},
["Life Giver's Breath"] = {
373140,
373141,
},
["Wildlife Name Override [DNT]"] = {
373145,
373146,
373147,
373148,
373149,
373150,
373691,
},
["Raszageth Ambience (DNT)"] = {
373151,
},
["[DNT] Storm POI Visual"] = {
373157,
397393,
},
["[DNT] Wind Lift Visual"] = {
373158,
},
["Absorb Elements"] = {
373160,
373161,
},
["Elemental Absorb"] = {
373164,
373166,
373167,
373168,
373169,
373170,
1247253,
},
["Cosmetic Transform: Titan Watcher Maiden [DNT]"] = {
373165,
},
["Released (DNT)"] = {
373174,
383680,
},
["Harsh Discipline"] = {
373180,
373183,
},
["Sandovren Freed Conversation"] = {
373182,
},
["[DNT] Lathos sacrifice"] = {
373186,
},
["[DNT] Kill Credit - Pulling Door Bubble"] = {
373187,
},
["Evenfall"] = {
373188,
},
["Path of the Sire"] = {
373190,
},
["Path of the Tormented Soul"] = {
373191,
},
["Path of the First Ones"] = {
373192,
},
["[DNT] Chromie Change to Dragon Form - Spell Ping"] = {
373193,
},
["[DNT] Cancel Snowstorm"] = {
373199,
},
["Wind Spout"] = {
373201,
},
["[DNT] Activate Cage One"] = {
373205,
},
["Rule 1"] = {
373207,
},
["[DNT] Change Gnoll Name"] = {
373209,
},
["Mind Glutton"] = {
373210,
},
["Kill Credit: Primalist Portal"] = {
373211,
397433,
397434,
397435,
},
["Insidious Ire"] = {
373212,
373213,
},
["Rule 2"] = {
373214,
},
["[DNT] Tell Gnoll to go Aggro"] = {
373215,
},
["[DNT] Crystals Empower Player Staff"] = {
373216,
},
["Sanguine Teachings"] = {
373218,
},
["[DNT] Activate Cage Two"] = {
373219,
},
["[DNT] Crystals Empower Player Staff - Bunny React"] = {
373220,
},
["Malediction"] = {
373221,
453087,
},
["Summon Cinder Hound 1"] = {
373222,
373224,
},
["Tithe Evasion"] = {
373223,
},
["[DNT] Gnoll says Probably"] = {
373225,
},
["Stored Wisdom Device"] = {
373230,
},
["Void Mastery"] = {
373232,
373234,
},
["Holy Dragon Punch"] = {
373235,
373236,
397647,
397648,
397649,
397650,
397651,
397652,
},
["Alvi Cave Approach Trigger - Nori Poisoned"] = {
373237,
},
["Rule 3"] = {
373238,
},
["Icebind"] = {
373239,
397252,
397253,
397254,
397255,
397256,
397257,
397258,
397259,
397260,
397261,
397262,
},
["Rule 4"] = {
373240,
},
["Rule 5"] = {
373241,
},
["Rule 6"] = {
373242,
},
["Rule 7"] = {
373243,
},
["Answer to a Question"] = {
373244,
},
["Beam on Eternus Bubble"] = {
373252,
373254,
},
["[DNT] Kill Credit - Drain Time Crystals"] = {
373260,
},
["Draining Time Crystal"] = {
373261,
},
["Path of the Fallen Guardian"] = {
373262,
},
["Fated Potential"] = {
373264,
374653,
374654,
},
["Glacial Fury"] = {
373265,
374087,
},
["Fated Destiny"] = {
373266,
374656,
374657,
},
["Lifebind"] = {
373267,
373268,
373270,
},
["Idol of Yogg-Saron"] = {
373273,
373276,
},
["Path of the Scrappy Prince"] = {
373274,
},
["Thing from Beyond"] = {
373277,
},
["Idol of N'Zoth"] = {
373280,
},
["Arcane Barrage (DNT)"] = {
373282,
},
["Kal Fly In (DNT)"] = {
373283,
},
["Kalec Assault (DNT)"] = {
373284,
},
["Dragons Reunited (DNT)"] = {
373285,
},
["Kal and Khadgar Leave (DNT)"] = {
373286,
},
["Black Dragon Touched Hammer Bonus (DNT)"] = {
373288,
},
["Recharge Waygate [DND]"] = {
373292,
},
["Summon Barrier"] = {
373294,
},
["Group Leaves (DNT)"] = {
373296,
},
["Oathstone Claimed (DNT)"] = {
373297,
},
["Departure Visual [DND]"] = {
373298,
},
["Caddy Leaves (DNT)"] = {
373302,
},
["Cancel 66671 (DNT)"] = {
373303,
},
["Dispel Growth"] = {
373307,
373363,
373398,
374009,
406262,
},
["End Caster's Encounter If No Living Players [DNT]"] = {
373308,
373309,
},
["Idol of Y'Shaarj"] = {
373310,
373316,
},
["Whelp Eating [DNT]"] = {
373311,
},
["Channel: Whelp Eating [DNT]"] = {
373312,
},
["Burst! [DNT]"] = {
373313,
384742,
},
["[DNT] Time Bubble Beam"] = {
373314,
395221,
},
["Fixate Lockout"] = {
373321,
},
["[DNT] Q04 - Abandon Event"] = {
373322,
},
["Molten Rupture"] = {
373328,
373329,
373330,
373331,
373415,
373416,
374156,
376326,
376327,
},
["Spawn Whelp [DNT]"] = {
373333,
},
["Egg Reset [DNT]"] = {
373335,
},
["Conversation Aura: Talk/Roar/Laugh/Threaten [DNT]"] = {
373345,
376376,
},
["[DND] Focus Test"] = {
373346,
373350,
},
["Malfunctioning Stealthman 54"] = {
373351,
},
["Talk>React2 [DNT]"] = {
373352,
},
["Threaten>React1 [DNT]"] = {
373353,
},
["Dispel Growth Vers2"] = {
373354,
},
["Pulling Root"] = {
373356,
373365,
373402,
454568,
},
["Gorloc Wind Cast [DNT]"] = {
373357,
},
["DragonSpit>Dodge (Proto-Dragon Fire) [DNT]"] = {
373361,
},
["Sparring Aura: AttackUnarmed/DragonSpit [DNT]"] = {
373362,
},
["Vampiric Claws"] = {
373364,
},
["Channel: Perch [DNT]"] = {
373366,
},
["Destroy RADDERER"] = {
373367,
},
["[DNT]Air Elemental Spawn on Sand Piles"] = {
373368,
},
["[DNT]Trigger Bloodfeaster Spawn"] = {
373369,
},
["Falling Death (Stun, Untrackable, Immune)"] = {
373374,
},
["The Primal Path"] = {
373378,
},
["Lie of the Aspects"] = {
373379,
},
["Gift of the Incarnates"] = {
373382,
},
["Lantern of Karkut"] = {
373385,
},
["Power of Hoarfrost"] = {
373389,
},
["Disoriented [Unused/DNT/Not WAI]"] = {
373390,
},
["KCtP: Totem Placed [DNT]"] = {
373393,
},
["Time Absorption"] = {
373401,
},
["Gossamer Burst"] = {
373403,
373405,
373407,
373408,
374017,
390800,
390802,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) [DNT]"] = {
373404,
},
["Summon Fallstrider"] = {
373411,
373412,
374979,
374980,
},
["Whirling Updraft Alternate [DNT]"] = {
373413,
},
["Dragonriding: AdvFlyRight [DNT]"] = {
373414,
373956,
390948,
},
["Summon Fallstrider, Reset"] = {
373421,
},
["Dragonriding: AdvFlyRoll (+AdvFlyRollEnd) [DNT]"] = {
373422,
},
["Tutaqan confirm ritual start [DNT]"] = {
373423,
},
["Grounding Spear"] = {
373424,
373433,
373652,
374476,
374479,
375057,
389160,
389161,
389164,
389166,
396424,
396672,
},
["Guide"] = {
373425,
373815,
},
["Inescapable Torment"] = {
373427,
373441,
373442,
},
["[DNT] Ruriq Ride Boat"] = {
373430,
},
["Can Have Guardian at Fishing Outpost [DNT]"] = {
373431,
},
["Ipko lantern removed [DNT]"] = {
373432,
},
["Maintain Summon: Norukk"] = {
373434,
},
["Summon Norukk"] = {
373436,
},
["Kirin Tor Mail Boxes Aura Cosmetic (DND)"] = {
373437,
},
["Summon Ruriq"] = {
373439,
373440,
},
["Hit By Mail [DNT]"] = {
373443,
384039,
},
["Throw Mail"] = {
373444,
1285576,
},
["Elemental Warding"] = {
373448,
381650,
},
["Kill Credit: Ipko ritual [DNT]"] = {
373449,
},
["Blessing of Renewal"] = {
373455,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash"] = {
373459,
},
["Summon Primal Reinforcements"] = {
373460,
},
["Sundered Assassin Spawn"] = {
373461,
},
["Concentrated Essence of Water"] = {
373463,
},
["Summon Edress"] = {
373472,
},
["Summon Archivist Edress"] = {
373476,
},
["(DNT) RIVER RAPIDS RIDE: Override Spells"] = {
373480,
},
["Power Word: Life"] = {
373481,
400054,
440678,
},
["Opulent Onslaught"] = {
373485,
373486,
},
["Delivering mail!"] = {
373488,
},
["Pyre Me!"] = {
373489,
},
["[DND] Scenario Area Trigger - Tirisfall"] = {
373491,
},
["[DND] Scenario Area Trigger - Un'Goro"] = {
373492,
},
["Conversation Launcher [DNT]"] = {
373496,
373522,
373525,
376401,
376402,
376403,
376404,
376405,
376406,
},
["Signal Majordomo Selistra"] = {
373501,
373566,
373567,
373568,
373865,
},
["Kill Credit: Corpses Examined [DNT]"] = {
373510,
},
["[DNT] Heart over Head Cast"] = {
373511,
},
["Portal to Mechagon"] = {
373517,
1269628,
},
["Carrying Bronze Egg [DNT]"] = {
373518,
},
["Carrying Ruby Egg [DNT]"] = {
373519,
},
["Carrying Green Egg [DNT]"] = {
373520,
},
["Seed of Everburning Fire"] = {
373523,
373529,
373538,
373539,
373624,
373625,
373870,
375480,
375481,
387510,
},
["[DNT] Centaur Sign Language"] = {
373524,
374376,
425789,
425791,
425818,
426252,
},
["Razor Winds"] = {
373526,
376802,
384095,
384099,
385484,
385644,
386872,
389266,
},
["Animated Vault Protector"] = {
373530,
373533,
373536,
},
["Animated Defender"] = {
373531,
},
["Spawn Hunting Tracking Area Trigger"] = {
373534,
},
["Fish Caught"] = {
373537,
},
["Bronze Beam on Portal"] = {
373542,
},
["[DNT/UNUSED] Receive Air Key"] = {
373543,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash FISH"] = {
373548,
},
["[DNT] Rymek's Disc"] = {
373550,
},
["[DNT] RIVER RAPIDS RIDE: Fish Target Visual"] = {
373551,
},
["Hypnosis Bat"] = {
373552,
373558,
373560,
},
["Glacial Plume"] = {
373556,
373559,
384972,
384976,
},
["Fusing Flame Fragments"] = {
373564,
},
["Drain Temporal Mote"] = {
373569,
},
["Hypnosis"] = {
373570,
373618,
},
["Sendrax's Stand"] = {
373579,
},
["Maintain Summon: Sendrax [DNT]"] = {
373580,
},
["Summon Draconic Image"] = {
373582,
373658,
384223,
},
["Tutaqan responds to help [DNT]"] = {
373584,
},
["Winds of the Isles"] = {
373586,
373596,
378392,
},
["Mail Aura Cancel"] = {
373587,
},
["Get Garrison Signet"] = {
373588,
},
["[DNT] Temporal Mote - Cosmetic"] = {
373590,
},
["Flurry Step"] = {
373592,
373600,
373604,
},
["[DNT] Temporal Mote Drained"] = {
373594,
},
["Withering Infection"] = {
373595,
396303,
396304,
396305,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Splash BIG"] = {
373598,
},
["Summon Shoresnapper"] = {
373599,
},
["Job Done"] = {
373601,
},
["Cindershard Formation"] = {
373603,
},
["DNT] RIVER RAPIDS RIDE VFX: Water Spray"] = {
373605,
},
["Kill Credit Egg [DNT]"] = {
373609,
},
["Kill Credit Egg 2 [DNT]"] = {
373610,
},
["Kill Credit Egg 3 [DNT]"] = {
373611,
},
["Kill Credit Egg 4 [DNT]"] = {
373612,
},
["Carrying Blue Egg [DNT]"] = {
373613,
},
["Territorial Ottuk"] = {
373615,
373616,
},
["Lunge!"] = {
373617,
},
["Animated Cindershard"] = {
373619,
},
["[DNT] Ping Dryad"] = {
373620,
},
["Eggstreme Care"] = {
373623,
},
["[DNT] Destroy Seeds"] = {
373626,
373673,
},
["[DNT] Seed Credit"] = {
373627,
},
["Borrowed Breath"] = {
373629,
},
["Dirk Stab"] = {
373632,
373789,
373792,
},
["Misericorde"] = {
373633,
},
["Djaradin Magma Thrower"] = {
373635,
},
["Leaping Strike"] = {
373638,
},
["[DNT] Area Damage"] = {
373639,
},
["[DNT] Allied Murloc - Parachute Down"] = {
373640,
},
["Peaceful Ottuk"] = {
373641,
373642,
},
["Primal Lava Conduit"] = {
373643,
376703,
},
["Dutiful Ottuk"] = {
373644,
373645,
},
["Summon Tracks Periodic Aura"] = {
373648,
},
["Summon Footprint"] = {
373649,
},
["Cancel Tracks Periodic Aura"] = {
373650,
},
["Stormsunder Crater Offensive Phase"] = {
373651,
},
["[DND] Storm Marker - Air - Prop Visual"] = {
373655,
},
["Decaying (DNT)"] = {
373656,
373669,
},
["Despawn All Footprints"] = {
373657,
},
["Face Hunt Target"] = {
373663,
},
["[DNT] Ping Titan Watcher Interior"] = {
373666,
397786,
},
["Cancel Ottuk auras [DNT]"] = {
373668,
},
["[DNT] Test - Upside Down Static Creature"] = {
373675,
},
["Camp Antonidas Teleport"] = {
373676,
},
["Frost Overload"] = {
373680,
373686,
373688,
},
["[DNT]Water Elemental Beam Cosmetic"] = {
373682,
412042,
},
["Ping Battlefield Conditions [DNT]"] = {
373683,
373684,
},
["Calling the Hunting Party - Alert [DNT]"] = {
373685,
},
["[DNT] Gelikyr Overlook Water Beam"] = {
373687,
},
["[DNT] Test - Upside Down Basilisk"] = {
373689,
464088,
},
["Blown Away!"] = {
373690,
},
["Touch of Decay"] = {
373698,
373804,
},
["[DNT]9.2.5 Season 4 - Boss Tracking Aura"] = {
373701,
},
["Murloc You - 2"] = {
373706,
373708,
},
["Murloc You"] = {
373707,
373709,
},
["Calling the Hunting Party - Quest Launch [DNT]"] = {
373711,
},
["Geared for the Hunt"] = {
373712,
373987,
},
["Humming Geode"] = {
373713,
373714,
373715,
373716,
373717,
},
["Hunt Target Health Tracker Aura"] = {
373720,
},
["Holding Hunting Horn [DNT]"] = {
373721,
},
["Cancel Murloc You Guardian"] = {
373723,
},
["Lichdragon's Cursemark"] = {
373726,
373728,
373730,
},
["[DNT] Sefin - Murloc Cosmetic"] = {
373731,
},
["Dragon Strike"] = {
373733,
373735,
384978,
},
["Companion Override"] = {
373736,
},
["Spear Impact [DND]"] = {
373738,
},
["Channel: Decay Missiles (DNT)"] = {
373741,
373743,
},
["Vicious Whelpling"] = {
373748,
373751,
},
["Dragonriding: Anim Replacements [DNT]"] = {
373750,
},
["Phase: Blacktalons Stealthed"] = {
373752,
},
["[DNT] Bronze Dragon Transform"] = {
373754,
},
["Dragonriding: AdvFlyFlapUp (One-Shot) [DNT]"] = {
373757,
},
["DNT] RIVER RAPIDS RIDE VFX: Fish Caught Splash"] = {
373759,
},
["Void Test"] = {
373764,
400885,
},
["Time Bubble"] = {
373773,
},
["Chrono-stabilization"] = {
373775,
},
["Carrying Dolphin [DNT]"] = {
373776,
},
["Rock Prison"] = {
373777,
},
["[DNT] Time Bubble Broken"] = {
373778,
},
["Start Event: Ride to Life Pools [DNT]"] = {
373779,
},
["Weakening Poison"] = {
373784,
},
["Light Handle [DND]"] = {
373787,
},
["Dragon Taxi to Battleground"] = {
373788,
},
["Dirk Usable!"] = {
373790,
},
["Common Handle [DND]"] = {
373791,
},
["Don't Shoot Me [DNT]"] = {
373794,
},
["Find Tracks Summon"] = {
373795,
},
["Play Scene: Alliance Meeting"] = {
373796,
},
["Play Scene: Horde Meeting"] = {
373797,
},
["Tracker Two"] = {
373806,
},
["Summon Lure"] = {
373811,
},
["Lure Summon Area Trigger"] = {
373816,
},
["Disturbed Work"] = {
373819,
385102,
},
["[DNT] Murloc You (H) - Idle Summon"] = {
373821,
},
["Celestial Lattice"] = {
373822,
373836,
},
["[DNT] Murloc You (H) - Idle Summon - 2"] = {
373825,
},
["[DNT] Murloc You - Idle Summon - 4"] = {
373828,
},
["Conversation on Approach"] = {
373829,
},
["[DNT] Murloc You (A) - Idle Summon - 2"] = {
373830,
},
["[DNT] Murloc You (A) - Idle Summon"] = {
373831,
},
["Signal Flare [DNT]"] = {
373832,
},
["Call of Ysera"] = {
373834,
},
["Gorloc Shore Field Experiment Scene"] = {
373837,
},
["Create Fire Pylon Area Trigger [DNT]"] = {
373838,
},
["Summon Familiar Point 1"] = {
373839,
},
["Celestial Illusion"] = {
373840,
373903,
},
["Summon Naleidea's Familiar Aura"] = {
373842,
},
["Create Large Scenario Kill Credit Area Trigger"] = {
373843,
},
["Tyr's Burden"] = {
373846,
},
["[DND] Elementally Imbued Vision"] = {
373850,
377737,
},
["[DNT] Teleport to Gleamlet"] = {
373853,
},
["AICast: Cauterize"] = {
373856,
},
["Loyal Magmammoth"] = {
373859,
},
["Amella Carrying Red Egg [DNT]"] = {
373860,
},
["[DND] Create Area Trigger - Chilling Winds"] = {
373863,
},
["Kill Credit Egg 5 [DNT]"] = {
373864,
},
["Time-Charged"] = {
373866,
374309,
386355,
},
["[DNT] Boss Health"] = {
373867,
},
["Tyr's Drop Judgment"] = {
373871,
},
["Gushing Ooze"] = {
373872,
375318,
381770,
390210,
},
["Tyr's Vigilance"] = {
373874,
373900,
374225,
},
["Cosmetic - Chains (Base -> Chest, Thinner, Straight)"] = {
373875,
},
["Tyr's Judgment"] = {
373876,
},
["Murloc Throw Things"] = {
373877,
373878,
373879,
373880,
373881,
373882,
373883,
373884,
},
["Tyr's Judgement"] = {
373885,
374223,
456115,
456118,
},
["[DNT] Ward"] = {
373888,
},
["[DNT] Ward Periodic"] = {
373889,
},
["[DND] Create Area Trigger - Dustcloud"] = {
373891,
},
["[DNT] Earth Props"] = {
373892,
},
["[PH] Swipe"] = {
373894,
},
["Withering Rot"] = {
373896,
},
["[DNT] Ping Scaleguard"] = {
373901,
},
["Frozen Path"] = {
373904,
},
["Celestial Sear"] = {
373908,
},
["Celestial Energy"] = {
373910,
},
["[DNT] Finduin's Armor"] = {
373911,
},
["Decaystrike"] = {
373912,
373915,
373917,
},
["[DNT] Gillvanas Shoots Bow - Missile"] = {
373916,
415632,
},
["Race Finished"] = {
373922,
373951,
},
["Merciless Strikes"] = {
373923,
},
["Proliferating Chill"] = {
373930,
},
["Deep Frost"] = {
373931,
373934,
},
["Earthen Crumble"] = {
373935,
},
["Tyr's Blessing"] = {
373937,
374085,
394716,
},
["Ambush 1 Kill Credit"] = {
373938,
},
["Rotting Burst"] = {
373939,
373940,
373941,
454583,
},
["Rotburst Totem"] = {
373942,
373944,
373950,
},
["Sparring Aura: Attack1H - Faster [DNT]"] = {
373948,
1216540,
1245047,
1284957,
},
["[DNT] Missile: Summon Time Motes"] = {
373949,
},
["[DNT] Summon Time Mote"] = {
373952,
},
["[DND] Warded"] = {
373953,
},
["Spawn Salamander"] = {
373954,
},
["Summon Salamanders"] = {
373955,
},
["[DNT] Pick Up Time Mote"] = {
373957,
},
["[DNT] Time Mote Power Bar Empty"] = {
373958,
},
["Dragonriding: AdvFlyForwardGlide [DNT]"] = {
373959,
},
["Decaying Strength"] = {
373960,
373961,
374186,
387106,
387210,
396161,
454585,
},
["[DNT] Add Aura Stacks - Time Power (AOE +1)"] = {
373962,
},
["[DNT] Add Aura Stacks - Time Power (1)"] = {
373963,
},
["[DNT] Time Power"] = {
373965,
},
["Stormtouched Bruffalon"] = {
373967,
},
["Misericorde Stab"] = {
373978,
},
["Ancestor's Grace Charm"] = {
373979,
},
["Bounty Payment"] = {
373981,
373982,
373983,
373984,
},
["Offhand Dirk"] = {
373986,
},
["Dragon Template Transform"] = {
373989,
373990,
373991,
374003,
374004,
},
["[DNT] Fire Energy Controller"] = {
373997,
},
["[DNT] Earth Energy Controller"] = {
373998,
},
["[DNT] Frost Energy Controller"] = {
373999,
},
["[DNT] Storm Energy Controller"] = {
374001,
},
["Corrupting Rage"] = {
374002,
},
["Credit [ DNT]"] = {
374006,
},
["Sabellian Transform"] = {
374007,
374008,
374012,
374014,
374832,
398961,
398962,
405253,
},
["[DNT] Summon Spider"] = {
374010,
1285151,
1295184,
},
["Verdant Burst"] = {
374019,
391198,
},
["Searing Carnage"] = {
374022,
374023,
374024,
374025,
375452,
376972,
376973,
392149,
392150,
392152,
392192,
392871,
},
["Convo"] = {
374026,
396504,
396506,
396507,
396511,
396512,
396513,
396515,
396517,
396518,
396519,
396521,
396522,
396523,
396524,
396525,
396526,
396527,
396565,
396566,
407832,
407835,
407929,
407931,
407940,
407944,
407948,
407950,
407952,
407953,
407954,
407956,
407959,
407960,
407962,
407963,
407966,
407967,
407968,
407969,
425066,
425068,
425069,
425070,
425071,
425072,
425074,
425075,
425079,
425080,
425081,
425082,
429549,
429550,
429551,
429552,
445683,
445684,
445685,
445686,
445687,
445688,
445689,
445690,
445691,
445725,
445728,
445729,
445730,
445732,
445735,
445737,
445738,
445739,
445747,
445750,
445752,
445753,
445755,
445756,
445758,
445759,
445760,
445761,
445782,
445783,
1241537,
1241538,
1241541,
1241551,
1241554,
1241558,
1241766,
1241782,
1241789,
1241868,
1241870,
1241876,
1241879,
1241881,
1241882,
1241893,
1242529,
1242531,
1242581,
1266131,
1266132,
1266135,
1266137,
1266162,
1266166,
1266167,
1266171,
1266176,
1266995,
1266998,
1268688,
1268689,
1268695,
1277753,
},
["[DNT] Spawn Proto Whelp"] = {
374027,
},
["KCtP: Items Investigated [DNT]"] = {
374028,
},
["Tamed Skitterfly"] = {
374032,
},
["Earthen Energy"] = {
374033,
397198,
397199,
},
["Azure Skitterfly"] = {
374034,
},
["Meteor Axes"] = {
374036,
374038,
},
["Meteor Axe"] = {
374039,
374041,
374043,
375091,
375214,
375248,
},
["Nozdormu Transform"] = {
374040,
374042,
374044,
374046,
},
["Expulse"] = {
374045,
470259,
470261,
470262,
},
["[DNT] Scout 1 Kill Credit + Conversation"] = {
374047,
},
["Verdant Skitterfly"] = {
374048,
},
["[DNT] Scout 2 Kill Credit + Conversation"] = {
374051,
},
["Face Hunt Point"] = {
374054,
},
["[DNT] Summon Drake"] = {
374060,
439703,
1256012,
},
["Spawn Collect Boss"] = {
374069,
},
["Bestowed Sandskimmer"] = {
374071,
},
["[DNT] Add Aura Stacks - Time Power (10)"] = {
374077,
},
["[DNT] Ice Wyrm Avoidance Vis"] = {
374079,
},
["Blasting Gust"] = {
374080,
},
["Winds of Godoloto"] = {
374081,
},
["Generic - Quest Credit on Heal Proc 01 - Trigger Spell Aura"] = {
374083,
},
["[DNT] Deploy Instrument"] = {
374086,
},
["[DNT] Summon Instrument 1 - Enchanted Pickaxe"] = {
374089,
},
["Ancient Salamanther"] = {
374090,
},
["Hanging [DNT]"] = {
374094,
},
["Coralscale Salamanther"] = {
374097,
},
["Stormhide Salamanther"] = {
374098,
},
["Dead Centaur Investigated [DNT]"] = {
374099,
},
["Sendrax Tanks Beam [DNT]"] = {
374101,
},
["Book Toss [DNT]"] = {
374105,
},
["Channel: SitChairMed + Read (Reliquary) [DNT]"] = {
374107,
},
["[DNT] Abandon Quest 66006"] = {
374108,
},
["Might of Thassarian"] = {
374111,
},
["Theramus Transform"] = {
374115,
374116,
374120,
374121,
},
["[DNT] Accept RP"] = {
374119,
374529,
},
["Channel: Inspect Artifact (Dragon Tablet) [DNT]"] = {
374127,
},
["Channel: Hold Compass + TalkQuestion (Reliquary) [DNT]"] = {
374128,
},
["Tyr's Drop Vigilance"] = {
374130,
},
["Tyr's Drop Burden"] = {
374131,
},
["Storm Extraction"] = {
374132,
},
["Intent to Break"] = {
374134,
387464,
388680,
388684,
388685,
388707,
},
["Seething Slug"] = {
374138,
},
["Vigilant Watcher"] = {
374139,
},
["Large Fire Area - Cosmetic"] = {
374141,
},
["Channel: Hold Compass + TalkQuestion (Explorer) [DNT]"] = {
374148,
},
["Channel: Read Floating Book (Reliquary) [DNT]"] = {
374151,
413975,
},
["Channel: Read Floating Book (Dragon) [DNT]"] = {
374153,
},
["Shellack"] = {
374155,
},
["Gooey Snailemental"] = {
374157,
},
["Carrying Infused Egg"] = {
374160,
},
["Ley-Line Sprout"] = {
374161,
},
["Scrappy Worldsnail"] = {
374162,
},
["Channel: Drink Bottle (Reliquary) [DNT]"] = {
374168,
},
["Channel: Hold Lantern (Reliquary) (Undead Female Only) [DNT]"] = {
374171,
},
["Bestowed Trawling Mammoth"] = {
374172,
},
["Boulder Salvo"] = {
374175,
},
["Drop Infused Egg [DNT]"] = {
374177,
},
["Arcane Crystal Channel [DNT]"] = {
374189,
378878,
},
["Pan on Head"] = {
374190,
},
["Fishing (Tuskarr Pole + Highmountain Bobber) [DNT]"] = {
374191,
},
["Javelin Stab"] = {
374193,
},
["Mossy Mammoth"] = {
374194,
},
["Dropped Infused Egg"] = {
374195,
},
["Plainswalker Bearer"] = {
374196,
},
["Dragonriding: CustomSpell01 [DNT]"] = {
374198,
},
["Fly Kite (To Target) [DNT]"] = {
374199,
},
["Rejuvenating Draught"] = {
374203,
375852,
375881,
},
["Explorer's Stonehide Packbeast"] = {
374204,
},
["Fly Kite (SitGround)(To Target) [DNT]"] = {
374205,
},
["Gorloc Water Cast [DNT]"] = {
374208,
},
["Channel: Hold Jewelry Box(Dragon) + TalkQuestion [DNT]"] = {
374209,
},
["Channel: Hold Duck Plushie + TalkQuestion [DNT] (Large Races not WAI)"] = {
374210,
},
["Channel: Make Explosive Duck [DNT]"] = {
374211,
},
["[DNT] Bronze Cast Omni"] = {
374212,
375514,
441567,
},
["Channel: Hold Duck Plushie (Explosive) + TalkQuestion [DNT]"] = {
374213,
},
["Murglrn Flame"] = {
374222,
374231,
387762,
387886,
},
["[DNT] Build boat  Kill Credit"] = {
374226,
},
["[DND] Create Area Trigger - Freezing Rain"] = {
374230,
},
["Flamestone"] = {
374232,
},
["Chill of the Depths"] = {
374233,
374249,
374250,
},
["Dragonriding: AdvFlyDownStart to AdvFlyDown (5s Max) [DNT]"] = {
374234,
},
["Channel: Wind from Target  [DNT]"] = {
374242,
},
["Tyr's Purification"] = {
374243,
},
["Rotting Creek"] = {
374245,
},
["Lizi, Thunderspine Tramper"] = {
374247,
},
["Cosmetic - Invisibility - Naleidea Clone 1 Ready1H Breakable (Out of Combat)"] = {
374252,
374665,
},
["Cancel Invisibility Naleidea 1"] = {
374253,
},
["Send Game Event"] = {
374254,
},
["Summon Familiar Point 2"] = {
374256,
374674,
374814,
},
["Summon Familiar Point 3"] = {
374257,
374679,
374820,
},
["DNT] Hazard Tornado Water Splash"] = {
374260,
},
["Unholy Bond"] = {
374261,
},
["Restless Hornstrider"] = {
374263,
},
["Unholy Momentum"] = {
374265,
},
["Gold Fever"] = {
374270,
},
["[DNT] Gelikyr Overlook Arcane Beam"] = {
374274,
},
["Raging Magmammoth"] = {
374275,
},
["DNT] Hazard Tornado Wind Burst"] = {
374276,
},
["Improved Death Strike"] = {
374277,
},
["Renewed Magmammoth"] = {
374278,
},
["Cancel Invisibility Naleidea 2"] = {
374280,
},
["Cancel Invisibility Naleidea 3"] = {
374281,
},
["[DNT] Ping Ward Bunny"] = {
374282,
},
["[DNT] Create Ward (Quest)"] = {
374285,
},
["Craft: Cleansed Rot"] = {
374287,
},
["Cleansed Rot"] = {
374288,
374291,
374293,
},
["The Call"] = {
374289,
392206,
},
["Burned!"] = {
374294,
},
["[DNT] Time Restored"] = {
374296,
},
["[DNT] Time Punch"] = {
374297,
},
["Channel: Sleep Zzz (With Aggro Change) - Submerged (Scale 2, Up 2)"] = {
374310,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 2, Up 2)"] = {
374312,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 3, Up 3)"] = {
374313,
},
["Channel: Sleep (With Aggro Change) [DNT]"] = {
374314,
374315,
474367,
1217139,
1217140,
},
["Channel: Sleep Zzz (With Aggro Change) - Breath (Scale 4, Up 3)"] = {
374316,
},
["Channel: Sleep (With Aggro Change) - WHELP [DNT]"] = {
374317,
},
["Scalesworn's Sight"] = {
374318,
},
["Channel: Hold Blacksmith Hammer [DNT]"] = {
374319,
},
["Breaking Gravel"] = {
374321,
},
["[DNT] Baine Blrrgfin Outfit"] = {
374328,
},
["[DNT] Kill Credit: Shikaar Provisions"] = {
374330,
},
["[DNT] Druid Transform Visual"] = {
374333,
},
["Consortium Scene Credit [DNT]"] = {
374336,
},
["Magmatusk Energize"] = {
374338,
},
["Summon Bubbled Duckling [DNT]"] = {
374340,
374344,
},
["Energy Bomb"] = {
374341,
374343,
374350,
374352,
454366,
},
["Overawe"] = {
374346,
},
["Renewing Blaze"] = {
374348,
374349,
},
["Flaming Missile [DNT]"] = {
374351,
},
["Bank Scene Credit [DNT]"] = {
374353,
},
["Heated Swings"] = {
374355,
374395,
374397,
374517,
374533,
374534,
374535,
375291,
375306,
377822,
377858,
},
["Ed Test"] = {
374356,
},
["Inn Scene Credit [DNT]"] = {
374357,
},
["Ley-Line Sprouts"] = {
374360,
374362,
374364,
},
["Trigger Earth Mound - Boulder"] = {
374369,
},
["Wicked Halo"] = {
374371,
374385,
},
["Hazard Whirling Updraft Visual [DNT]"] = {
374374,
},
["Wind Squall"] = {
374378,
},
["Elemental Bond"] = {
374379,
374380,
},
["Assimilation"] = {
374383,
374407,
1300618,
1300686,
1300698,
},
["Doomsday"] = {
374386,
374391,
374400,
375054,
},
["Gulp Swog Toxin"] = {
374389,
374405,
},
["Toxic Swoglet"] = {
374390,
},
["Scaletender's Restoration"] = {
374392,
},
["Elemental Stomp"] = {
374393,
382792,
},
["Cosmetic - Invisibility - Naleidea Clone 2 Ready1H Breakable (Out of Combat)"] = {
374394,
374675,
},
["Cosmetic - Invisibility - Naleidea Clone 3 Ready1H Breakable (Out of Combat)"] = {
374396,
374681,
},
["Suddenly, Sheep!"] = {
374402,
384017,
384018,
},
["Arcane Leap"] = {
374403,
383960,
460312,
460314,
460322,
460323,
460325,
460327,
1286675,
},
["Trigger Earth Mound - Launch Salvo"] = {
374409,
},
["Magma Tentacle"] = {
374410,
},
["Show Boulder Impact Area"] = {
374411,
},
["Froststone Vault OnAccept"] = {
374413,
390962,
391016,
},
["[DNT] Ping Hourglass"] = {
374416,
},
["Boulder!"] = {
374418,
394778,
},
["Launch Boulder (At me!)"] = {
374419,
},
["Summon Boulder Bunny"] = {
374420,
},
["[DNT] Close Rift A"] = {
374422,
},
["Violent Upheaval"] = {
374430,
374431,
374432,
},
["Convergence Energize"] = {
374433,
381578,
},
["10.0 Jewelcrafting - Recipe Template (DNT)"] = {
374436,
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
["Erupted Ground"] = {
374471,
374854,
},
["Tiered Medallion Setting"] = {
374472,
376381,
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
["Grounding Chain"] = {
374482,
374487,
441399,
},
["Blotting Sand"] = {
374483,
},
["Idol of the Life-Binder"] = {
374486,
376642,
376837,
},
["Idol of the Spell-Weaver"] = {
374488,
376640,
376836,
},
["Idol of the Dreamer"] = {
374490,
376638,
376835,
},
["Idol of the Earth-Warder"] = {
374493,
376636,
376666,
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
376308,
},
["Elemental Lariat"] = {
374499,
375323,
},
["Choker of Shielding"] = {
374501,
375218,
375285,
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
["Start: Boat Approach RP [DNT]"] = {
374513,
374515,
383044,
383045,
},
["Jeweled Amber Whelpling"] = {
374516,
375710,
},
["Projection Prism"] = {
374518,
374957,
},
["Kill Credit: Shrub Pruned [DNT]"] = {
374520,
},
["Jeweled Offering"] = {
374522,
},
["Stinging Sap"] = {
374523,
},
["Testing the Orb of Primal Stone"] = {
374524,
},
["Convergent Prism"] = {
374525,
376088,
},
["[DNT] Channel the Earth Key Cancel"] = {
374527,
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
["Burst of Decay"] = {
374544,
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
["Fire Add Energize"] = {
374559,
},
["[DNT] Cancel All Channeled Spells"] = {
374560,
},
["Explosive Brand"] = {
374567,
374570,
374582,
},
["Reignite"] = {
374573,
},
["Rune Mastery"] = {
374574,
374585,
},
["Orb Lightning"] = {
374575,
374620,
391265,
391267,
394719,
394723,
394726,
395345,
395376,
},
["Spell Effect - Thunderstorm - Cosmetic"] = {
374576,
},
["Evasive Flutter"] = {
374578,
},
["Small Fire Area - Cosmetic"] = {
374580,
},
["Might of the Forge"] = {
374586,
374594,
374634,
374635,
374714,
374723,
},
["[DNT] Bound Shader"] = {
374589,
},
["Pull Hard"] = {
374599,
1263586,
},
["Chestnut"] = {
374600,
},
["Wrathion Strafe"] = {
374601,
},
["[DNT]Titan Keeper 2 Stun"] = {
374602,
},
["[DNT]Remove Keeper 2 Aura"] = {
374603,
},
["Smoke Diffuser"] = {
374604,
},
["Permanent Feign Death (Burning)"] = {
374605,
},
["Calmed"] = {
374607,
},
["Channel: Fire Pillar (Small) [DNT]"] = {
374611,
421221,
},
["Rising Squall"] = {
374616,
374617,
},
["Storm Break"] = {
374621,
374622,
378859,
378860,
389870,
389873,
},
["Frost Binds"] = {
374623,
},
["[DNT] Channel"] = {
374626,
1317998,
},
["Dragon Isles Prospecting"] = {
374627,
},
["Frozen Mist"] = {
374628,
},
["Create Tablet Rubbing"] = {
374629,
},
["[DNT] Cross Over"] = {
374630,
},
["[DNT] Cancel All Convos"] = {
374636,
377968,
386442,
394610,
396426,
444813,
449243,
473049,
1233410,
1234089,
1238139,
1282239,
1282242,
1293566,
},
["Blazing Hammer"] = {
374640,
374641,
},
["Fire Transform"] = {
374645,
},
["Ice Transform"] = {
374646,
},
["Earth Transform"] = {
374648,
},
["Storm Transform"] = {
374649,
},
["Microspine Volley"] = {
374650,
},
["Snow Blind"] = {
374658,
},
["Curio of the Red Dragonflight"] = {
374660,
},
["Curio of the Bronze Dragonflight"] = {
374661,
},
["Curio of the Green Dragonflight"] = {
374662,
},
["Curio of the Blue Dragonflight"] = {
374663,
},
["Summon Familiar Point 1 Q4"] = {
374664,
},
["Curio of the Black Dragonflight"] = {
374666,
},
["Gale Force Annihilation"] = {
374667,
374796,
381915,
381918,
},
["[DNT] Add to Scenario"] = {
374668,
},
["Bee Free!"] = {
374670,
374671,
},
["Near the Lake [DNT]"] = {
374672,
},
["Fire Energize"] = {
374673,
403670,
406716,
},
["Zorig Sees Spear"] = {
374676,
},
["Cancel Bee Release Aura [DNT]"] = {
374677,
},
["Ultimate Selection"] = {
374680,
},
["Kill Credit: Wheel [DNT]"] = {
374682,
},
["Kill Credit: Weeds 01 [DNT]"] = {
374683,
},
["Kill Credit: Banner [DNT]"] = {
374684,
},
["Kill Credit: Fallen Leaves [DNT]"] = {
374685,
},
["Kill Credit: Repair Wagon [DNT]"] = {
374686,
},
["Seismic Rupture"] = {
374687,
374689,
374691,
374693,
374694,
374696,
374705,
374707,
375453,
381638,
381639,
},
["Froststone Vault Advance"] = {
374688,
},
["Froststone Vault OnAbandon"] = {
374690,
},
["Shady Sanctuary to Ancient Bough Taxi Down"] = {
374692,
},
["Ancient Bough to Shady Sanctuary Taxi Up"] = {
374695,
},
["Time Buddies! [DNT]"] = {
374697,
374698,
374700,
374827,
374828,
397067,
397068,
397070,
397072,
400056,
},
["Riding Aronus"] = {
374701,
},
["Cancel Riding Aronus"] = {
374702,
},
["Nope! [DNT]"] = {
374703,
},
["Fiery Focus"] = {
374704,
375055,
375056,
375558,
384019,
384047,
396332,
396445,
437458,
},
["Pyretic Burst"] = {
374706,
},
["Dragonriding: AdvFlyFlapUp [DNT]"] = {
374708,
},
["Time-Lost Treeflitter"] = {
374710,
},
["[DNT] Clear Fiery Focus"] = {
374712,
},
["Improved Heart Strike"] = {
374717,
},
["Molten Subduction"] = {
374718,
374724,
},
["Consuming Stomp"] = {
374720,
374727,
374729,
374731,
},
["Blood Fortification"] = {
374721,
},
["On Abandon Cleanup [DNT]"] = {
374725,
},
["Prevent Burst of Speed"] = {
374726,
},
["RTC: Blowing the Dragon Horn"] = {
374728,
},
["Blessing of the Storm-Eater"] = {
374730,
},
["Annihilation Web"] = {
374732,
},
["Pistachio"] = {
374734,
},
["Reinforced Bones"] = {
374737,
},
["Drop Wide Net"] = {
374738,
},
["Hunting Party 001 Aura"] = {
374740,
},
["Channel: Wind Orb (From Ground) [DNT]"] = {
374744,
},
["Fertile Soil Ping [DNT]"] = {
374746,
},
["Perseverance of the Ebon Blade"] = {
374747,
374748,
},
["[DNT] Net Visual"] = {
374749,
},
["On Fail, Reset Player [DNT]"] = {
374750,
},
["Tide Spirit"] = {
374751,
},
["[DNT] Fish Caught Aura"] = {
374752,
390889,
},
["Dust Spirit"] = {
374755,
},
["Bronze Beam on Soil [DNT]"] = {
374757,
},
["Ice Plow Visual"] = {
374758,
},
["Summon Soil Bunny [DNT]"] = {
374760,
},
["Beaver Setup [DNT]"] = {
374764,
},
["Disgorge"] = {
374765,
},
["Teleport to Black Wagon Flight [DNT]"] = {
374766,
},
["Watering Soil Bunny [DNT]"] = {
374768,
},
["Channel: Wind Pillar/Tornado [DNT]"] = {
374770,
},
["Soil Bunny Becomes Plant [DNT]"] = {
374771,
420570,
},
["Brilliant Scales"] = {
374778,
},
["Primal Barrier"] = {
374779,
},
["Storm Add Energize"] = {
374780,
},
["Ice Add Energize"] = {
374781,
},
["Earth Add Energize"] = {
374782,
},
["10.0 Jewelcrafting Equipped Gem Tracker (DNT)"] = {
374783,
},
["Soil Bunny Growth [DNT]"] = {
374784,
},
["Soil Bunny Grows [DNT]"] = {
374785,
},
["[DNT] Flying Deathing - Wings"] = {
374786,
},
["Red Dragonflight WQ Complete [DNT]"] = {
374787,
},
["Infused Strike"] = {
374789,
},
["[DNT] Ordered Conversation Script"] = {
374791,
1255279,
1287022,
},
["First Anchor Conversation"] = {
374793,
1255280,
1255281,
1255282,
},
["Second Anchor Conversation"] = {
374794,
},
["Third Anchor Conversation"] = {
374795,
},
["Allow Hunt Bonus Objectives"] = {
374800,
},
["Kill Credit - Seeds Planted [DNT]"] = {
374801,
},
["Summon Familiar Point 1 Q5"] = {
374802,
},
["[DNT] Aggro Tarasek"] = {
374804,
},
["Attack Me!"] = {
374805,
},
["[DNT] Start Gleamlet Story"] = {
374807,
},
["[DNT] Start Gleamfisher Story"] = {
374808,
},
["Time Vortex"] = {
374811,
374822,
374836,
374837,
},
["[DNT] Kill Credit - Locus Found"] = {
374815,
},
["Rescue Marmoset [DNT]"] = {
374818,
},
["Zephyr's Call"] = {
374823,
374852,
374853,
},
["Wind Bombardment"] = {
374824,
374829,
374831,
},
["Vaeros Carrying Whelp [DNT]"] = {
374830,
},
["Geoscanner Malfunction"] = {
374833,
},
["[DNT] Send Conditioned Event"] = {
374834,
392373,
392379,
},
["Summon Tamed Vulture"] = {
374835,
400575,
},
["Blaze Spirit"] = {
374840,
},
["[DNT] RIVER RAPIDS RIDE: Boat Animation"] = {
374848,
},
["[DND] Water Elemental Channel"] = {
374850,
},
["Summon Vulture [DNT]"] = {
374851,
},
["[DNT] Grove Defense Conversation"] = {
374857,
},
["[DNT]Titan Lightball Deactivated Aura"] = {
374858,
},
["Primal Shift"] = {
374861,
},
["Gale Force Charge"] = {
374863,
374890,
},
["Primal Break"] = {
374864,
},
["Reset Player"] = {
374866,
},
["Ride with Gerithus Cover Spell [DNT]"] = {
374867,
385319,
},
["Summon Gerithus Vehicle"] = {
374869,
385318,
},
["Force Beaver Dam Controller Cast"] = {
374870,
},
["Skip Race Quest [dnt]"] = {
374871,
374904,
374905,
374910,
},
["[DND] Summon Mini-Boss Water 01"] = {
374877,
},
["[DND] Summon Mini-Boss Earth 01"] = {
374878,
},
["[DND] Summon Mini-Boss Fire 01"] = {
374879,
},
["[DND] Summon Mini-Boss Branching"] = {
374880,
},
["Flame Dominance"] = {
374881,
396056,
396062,
396105,
396106,
},
["Beaver Missile"] = {
374882,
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
["Summon Merithra Vehicle"] = {
374891,
},
["Most Prized Possession"] = {
374893,
},
["Luvvy"] = {
374895,
},
["Intermission 01"] = {
374897,
},
["[DNT] AI Cast"] = {
374899,
403885,
403892,
403901,
403904,
404704,
422991,
450367,
474495,
1235046,
},
["Microburst"] = {
374900,
374911,
388782,
},
["[DNT]Reactivate Titan Lightball"] = {
374903,
},
["Enamored"] = {
374906,
},
["Frost Dominance"] = {
374916,
396072,
396074,
396108,
396109,
},
["Earth Dominance"] = {
374917,
396067,
396068,
396085,
396098,
},
["Storm Dominance"] = {
374918,
396076,
396077,
396111,
396113,
},
["[DNT] Kill Credit: Totem Placed"] = {
374919,
},
["[DNT] Return Artifact"] = {
374920,
},
["Harpoon Pull"] = {
374924,
1263604,
},
["Set Keystone Map: Iron Docks"] = {
374925,
},
["Set Keystone Map: Grimrail Depot"] = {
374926,
},
["Wall of Flames"] = {
374927,
},
["Harpoon Rope Length"] = {
374928,
1263677,
},
["Blazing Incarnation"] = {
374929,
374930,
374931,
427948,
427957,
427960,
},
["Blazing Incarnation Exclusion"] = {
374932,
},
["Frozen Incarnation"] = {
374933,
374934,
374935,
},
["Frozen Incarnation Exclusion"] = {
374936,
},
["Tectonic Incarnation"] = {
374937,
374938,
374939,
},
["Tectonic Incarnation Exclusion"] = {
374940,
},
["Thundering Incarnation"] = {
374941,
374942,
374943,
},
["Thundering Incarnation Exclusion"] = {
374944,
},
["Primal Gains"] = {
374945,
395009,
},
["Intermission Adds Cleared"] = {
374946,
374947,
},
["Move to Center"] = {
374948,
423676,
1227640,
1227963,
},
["Intermission 02"] = {
374949,
},
["[DNT] Summon Scaleguard"] = {
374950,
397745,
},
["Fish Fights Back"] = {
374952,
},
["Egg Wagon Encounter 01 Completed [DNT]"] = {
374955,
},
["Egg Wagon Encounter 02 Completed [DNT]"] = {
374956,
},
["Sabellian's Shield"] = {
374958,
},
["Prismatic Projection"] = {
374959,
},
["Channel: Wind to Target (Orb) [DNT]"] = {
374960,
},
["[DNT] Dummy Dest Select"] = {
374964,
408076,
},
["Channel: Wind Orb Move to Target [DNT]"] = {
374965,
},
["Fish Bolts Away"] = {
374967,
386349,
},
["Time Spiral"] = {
374968,
375226,
375229,
375230,
375234,
375238,
375240,
375252,
375253,
375254,
375255,
375256,
375257,
375258,
},
["Forgestorm"] = {
374969,
375209,
375211,
375212,
375213,
375241,
375243,
375244,
375957,
375958,
377994,
377995,
381698,
},
["[DNT] Periodic Summon Attackers"] = {
374972,
374973,
374974,
374976,
},
["Hunting Party 001 Phase Aura"] = {
374975,
},
["[DNT]Titan Ward Ball Kill Credit 1"] = {
374978,
},
["Breath of Death"] = {
374982,
375309,
375435,
375468,
375756,
386928,
469060,
469063,
},
["[DNT] Ohn'ahra Ritual"] = {
374984,
374987,
374988,
374995,
374996,
},
["Channel: Wind to Target (Chest to Chest) [DNT]"] = {
374985,
},
["Bronze Timelock"] = {
374990,
375012,
},
["Just Finished Ride"] = {
374991,
},
["[DNT] Q2ABC Accept Conversation"] = {
374992,
429800,
},
["Fury of the Forge"] = {
374993,
376043,
376089,
376090,
376124,
376125,
376157,
},
["Bronze Rewind"] = {
374994,
375585,
},
["Impaled Furbolg Visual (DNT)"] = {
374997,
},
["Mister Toots"] = {
374998,
},
["[DNT] Trigger Seshteng Clone"] = {
374999,
},
["Arcane Tome Trigger"] = {
375000,
},
["Arcane Protector Knockback [DNT]"] = {
375004,
},
["[DNT] Hold Fish Bag"] = {
375006,
},
["[DNT] Energy Controller"] = {
375013,
376225,
387658,
420044,
421449,
436590,
442516,
471505,
474349,
1217202,
1219441,
1225414,
1239034,
1246122,
1257203,
1257511,
1257527,
1290425,
},
["Channel: Earthquake Punch [DNT]"] = {
375014,
},
["Path of Lightning"] = {
375016,
375018,
375020,
375022,
379050,
},
["Earthquake Punch"] = {
375017,
},
["Jeweler's Specs T2 Test"] = {
375023,
},
["Permanent Feign Death (Impaled)"] = {
375026,
},
["Summon: Egg Wagon [DNT]"] = {
375028,
},
["Channel: Earthquake Tremors [DNT]"] = {
375029,
},
["[DNT] Absorbing Boon"] = {
375030,
},
["Summon Random Gem (DNT)"] = {
375031,
},
["Kurog Assault"] = {
375032,
},
["Wagon Escort"] = {
375034,
},
["Ghostflame"] = {
375035,
},
["Troubled Tome"] = {
375036,
},
["[DNT] Imbu Headdress"] = {
375037,
},
["Make Sabellian Guardian Cast Shield [DNT]"] = {
375038,
},
["Dragon Shovel Long [DNT]"] = {
375039,
},
["Make Sabellian Guardian Stop Shield [DNT]"] = {
375040,
},
["Dragonspawn Herbalism Straw Hat [DNT]"] = {
375042,
381260,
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
["Horn Toss"] = {
375058,
},
["End Event [DNT]"] = {
375062,
392062,
},
["\"Rhinestone\" Sunglasses"] = {
375063,
},
["Magma Lob"] = {
375064,
375067,
375068,
375071,
},
["Tuskarr Carry Wood [DNT]"] = {
375070,
},
["[DNT]Water Elemental Beam"] = {
375073,
},
["Centaur Hunt Progress Small"] = {
375077,
},
["Vault Barrier Key"] = {
375078,
},
["Whirling Fury"] = {
375079,
375080,
},
["[DNT]Water Elemental Area Trigger Visuals"] = {
375081,
},
["Spiderling"] = {
375083,
452226,
},
["Phoenix Wishwing"] = {
375084,
},
["Ashenwing"] = {
375085,
},
["Dragonrage"] = {
375087,
375088,
},
["Gerald"] = {
375089,
},
["Iggy"] = {
375090,
408961,
},
["Cosmetic - Love - Mini Heart"] = {
375093,
1304236,
},
["Rip Tendon"] = {
375094,
},
["Bonewrought Crossbow"] = {
375102,
},
["Pioneer's Leather Boots"] = {
375103,
},
["Pioneer's Leather Wristguards"] = {
375104,
},
["Pioneer's Leather Tunic"] = {
375105,
},
["Trailblazer's Scale Boots"] = {
375106,
},
["Trailblazer's Scale Bracers"] = {
375107,
},
["Trailblazer's Scale Vest"] = {
375108,
},
["Life-Bound Chestpiece"] = {
375109,
},
["Life-Bound Boots"] = {
375110,
},
["Life-Bound Gloves"] = {
375111,
},
["Life-Bound Cap"] = {
375112,
},
["Life-Bound Trousers"] = {
375113,
},
["Life-Bound Shoulderpads"] = {
375114,
},
["Life-Bound Belt"] = {
375115,
},
["Life-Bound Bindings"] = {
375116,
},
["Flame-Touched Chainmail"] = {
375117,
},
["Flame-Touched Treads"] = {
375118,
},
["Flame-Touched Handguards"] = {
375119,
},
["Flame-Touched Helmet"] = {
375120,
},
["Flame-Touched Legguards"] = {
375121,
},
["Flame-Touched Spaulders"] = {
375122,
},
["Flame-Touched Chain"] = {
375123,
},
["Flame-Touched Cuffs"] = {
375124,
},
["Bow of the Dragon Hunters"] = {
375125,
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
375159,
377708,
},
["Toxified Armor Patch"] = {
375160,
},
["Frosted Armor Kit"] = {
375161,
},
["Fierce Armor Kit"] = {
375162,
},
["Reinforced Armor Kit"] = {
375164,
},
["Leather-Bound Drums"] = {
375168,
},
["Gnoll Tent"] = {
375171,
},
["Tuskarr Beanbag"] = {
375172,
376751,
},
["Stonecrust Hide"] = {
375173,
},
["Mireslush Hide"] = {
375174,
},
["Infurious Hide"] = {
375176,
},
["Earthshine Scales"] = {
375178,
},
["Frostbite Scales"] = {
375179,
},
["Infurious Scales"] = {
375180,
},
["Floral Basket"] = {
375181,
},
["Durable Pack"] = {
375182,
},
["Skinner's Cap"] = {
375183,
1237569,
},
["Jeweler's Cover"] = {
375184,
},
["Protective Gloves"] = {
375185,
},
["Resilient Smock"] = {
375186,
},
["Smithing Apron"] = {
375187,
},
["Alchemist's Hat"] = {
375188,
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
375197,
377075,
377079,
381424,
},
["Witherrot Tome"] = {
375199,
},
["Talon Rip"] = {
375201,
454613,
},
["[DNT] Fish Storytime Choice"] = {
375203,
},
["Liquid Hot Magma"] = {
375204,
},
["[DNT]Transform Water Elementals"] = {
375206,
},
["Elemental Stomp - Jump Land"] = {
375207,
382806,
},
["Magma Lob Protection"] = {
375210,
},
["Screeching Cry"] = {
375216,
},
["[DNT]Water Walk Draenor Water Elementals"] = {
375217,
},
["Nokhud Attack"] = {
375221,
},
["Petal"] = {
375223,
},
["[DNT]Corrupted Springwater Death"] = {
375224,
},
["Send Event Credit Large"] = {
375225,
},
["[DND] Earth Elemental Channel"] = {
375231,
},
["Dormant Elements"] = {
375233,
},
["Time-Lost Salamanther"] = {
375235,
},
["Arcane Fetters"] = {
375237,
392337,
},
["[DNT] Close Rift"] = {
375239,
435396,
},
["Pink Salamanther"] = {
375242,
},
["Vend-O-Matic Mk. VI"] = {
375246,
},
["Lava Spray"] = {
375247,
375251,
388296,
458636,
458638,
},
["Drench"] = {
375249,
458290,
458292,
},
["Essence of Decay"] = {
375259,
},
["Flame Materialize"] = {
375265,
},
["Pilot"] = {
375266,
},
["Polishing Ruby Shrineguard"] = {
375269,
},
["Send Event - Bait"] = {
375271,
},
["Polished! [DNT]"] = {
375277,
425224,
},
["Searing Cannonfire"] = {
375279,
375280,
375281,
375282,
375283,
375286,
},
["Kill Lost Lamb"] = {
375284,
},
["Fireball (TEST) - ML"] = {
375287,
},
["[DNT]Water Elemental Beam Aura Cancel"] = {
375288,
},
["Engraved Edge"] = {
375289,
375293,
},
["[DNT] Summon Deep Wyrm"] = {
375294,
},
["Water Flask"] = {
375295,
},
["Imbued Strike"] = {
375296,
375363,
},
["Blacktalon Wingpack"] = {
375298,
},
["Earth-Warder's Vault Chain"] = {
375300,
375301,
375304,
375305,
393152,
},
["Gusting Breath"] = {
375303,
375307,
375348,
375349,
376580,
377179,
377180,
384997,
},
["[DNT] Ping RP"] = {
375308,
375862,
},
["Picking"] = {
375310,
1260304,
},
["Mallard Duckling"] = {
375312,
},
["Fishing (Mechagon Pole + Azsuna Bobber) [DNT]"] = {
375314,
},
["[DNT] On Abandon, Reset"] = {
375315,
375334,
1220792,
},
["Steaming Heat"] = {
375317,
},
["Quack-E"] = {
375321,
382332,
},
["[DNT] Burst!"] = {
375325,
},
["Earth-Warder's Vault"] = {
375326,
393221,
393252,
},
["Tectonic Breath"] = {
375327,
375341,
376677,
},
["[DNT] Empty Energy"] = {
375328,
},
["Wind Channeling"] = {
375329,
},
["Elemental Lariat - Empowered Flame"] = {
375335,
},
["Time-Lost Duckling"] = {
375336,
},
["[DNT] Ping Rymek"] = {
375340,
},
["Elemental Lariat - Empowered Air"] = {
375342,
},
["Elemental Lariat - Empowered Frost"] = {
375343,
},
["Viridescent Duck"] = {
375344,
},
["Elemental Lariat - Empowered Earth"] = {
375345,
},
["Oceanic Breath"] = {
375351,
375353,
376670,
},
["[DNT] Kill the Wind"] = {
375354,
},
["Time-Lost Duck"] = {
375355,
},
["Timewalker's Hearthstone"] = {
375357,
},
["[DNT] Generic Sound Squisher - Creature Crusher"] = {
375362,
},
["[DNT] Generic Sound Squisher - Waterfall Silencer"] = {
375364,
},
["Regenesis"] = {
375365,
383191,
},
["Groundshaker"] = {
375366,
},
["[DNT] Instant Transform"] = {
375367,
},
["Cosmetic - Invisibility - Naleidea Clone 4 Ready1H Breakable (Out of Combat)"] = {
375368,
},
["Marvelous Mood Ring"] = {
375369,
},
["Move On [DNT]"] = {
375371,
},
["Thunder Rune"] = {
375373,
},
["Homesick"] = {
375374,
},
["Activate Runes"] = {
375375,
},
["Hoofhelper"] = {
375378,
},
["Coal Smoke"] = {
375380,
},
["Med Kit"] = {
375381,
},
["Kill credit: Ch 03 - 06 -  Funeral Offering"] = {
375382,
},
["[DNT] Ping Murloc"] = {
375383,
},
["[DNT] Hourglass Beam"] = {
375386,
},
["Shale Spear"] = {
375387,
},
["Pulsating Stream"] = {
375388,
375389,
},
["Pulling Weeds"] = {
375390,
375531,
375532,
415165,
452941,
462611,
},
["Let it Snow"] = {
375391,
},
["Pulling Weeds [DNT]"] = {
375392,
415162,
453418,
1270896,
},
["Heart of Everburning Fire"] = {
375393,
},
["Marvelously Inactive"] = {
375394,
},
["Spark of Everburning Fire"] = {
375395,
375396,
},
["Hasty Rearming"] = {
375398,
},
["Daredevil"] = {
375399,
},
["[DNT] - Invisible Suicide - Part 1"] = {
375400,
},
["Adventurous"] = {
375402,
},
["Furious Rampage"] = {
375403,
},
["Look for Things [DNT]"] = {
375404,
},
["[DNT] - Invisible Suicide - Part 2"] = {
375405,
},
["Obsidian Bulwark"] = {
375406,
},
["Ready Defense"] = {
375407,
},
["[DNT] Summon Ysera"] = {
375410,
},
["Blackfeather Nester"] = {
375413,
},
["Whirlwater"] = {
375414,
},
["10.0 Thaldraszus - Main - Ch05 - Race - Speed bump LARGER - KRB"] = {
375415,
},
["Earth Rune"] = {
375418,
},
["Fire Rune"] = {
375419,
},
["Woodchipper"] = {
375420,
},
["Frost Rune"] = {
375421,
},
["Stormclaw"] = {
375423,
},
["[DNT] Spawn Lasher"] = {
375425,
},
["Breath of Life"] = {
375426,
375427,
375523,
375743,
386927,
},
["Awaken the Flames"] = {
375428,
375429,
376922,
384118,
},
["Summon Shiv Fizzlescheme"] = {
375440,
375442,
},
["Clobbering Sweep"] = {
375443,
},
["Magma-Laden Hammer"] = {
375444,
},
["Brightfeather"] = {
375448,
},
["Summon Whimsey Cogtattler"] = {
375454,
375456,
},
["Chilling Tantrum"] = {
375457,
375458,
},
["Viscous Magma"] = {
375460,
},
["zOld - [PH] White Woodpecker (REUSE)"] = {
375464,
},
["Sansok's Offering"] = {
375466,
},
["Disturbed"] = {
375467,
375474,
1287574,
},
["Khanam Matra's Offering"] = {
375470,
},
["Magma Glob"] = {
375471,
375483,
375489,
},
["Tigari's Offering"] = {
375472,
},
["Backswimmer Timbertooth"] = {
375473,
},
["Cauterizing Flashflames"] = {
375485,
375487,
},
["Bronze Portal"] = {
375488,
},
["Somnius"] = {
375496,
414994,
},
["Enchanted Winds"] = {
375497,
},
["Buckie"] = {
375499,
},
["Flame Sentry"] = {
375503,
375575,
375578,
},
["Call Stormling"] = {
375504,
},
["[DND] Create Area Trigger - Fire in the skies"] = {
375505,
},
["Roar of Exhilaration"] = {
375507,
375508,
},
["Emmah"] = {
375511,
},
["Summon Snoozy"] = {
375512,
376779,
},
["Summon Cranky Wrenchriddle"] = {
375513,
376026,
},
["Summon Maddoc Stitchneedle"] = {
375515,
375516,
},
["Extended Flight"] = {
375517,
},
["Kill Credit: Weeds 02 [DNT]"] = {
375518,
},
["Kill Credit: Weeds 03 [DNT]"] = {
375519,
},
["Innate Magic"] = {
375520,
},
["[DNT] Ping Dragons"] = {
375526,
},
["Forger of Mountains"] = {
375528,
},
["[DNT]Primalist Water Sphere FX"] = {
375530,
},
["Speed 1 [DNT]"] = {
375533,
},
["Patos"] = {
375536,
},
["[DNT] Channel: Water to Target"] = {
375540,
},
["Exuberance"] = {
375542,
},
["Inherent Resistance"] = {
375544,
387227,
},
["Speed 2 [DNT]"] = {
375545,
},
["Speed 3 [DNT]"] = {
375546,
},
["Speed 4 [DNT]"] = {
375548,
},
["[DNT]Bunny Dummy Cave Aura"] = {
375552,
},
["Berylmane"] = {
375553,
},
["Enkindled"] = {
375554,
},
["Windstorm Totem"] = {
375555,
375559,
375571,
},
["Lush Growth"] = {
375561,
},
["Impaled by Djaradin Spear [DNT]"] = {
375563,
},
["Blade of the Storm-Eater Visual"] = {
375564,
},
["[DNT]Water Pylon Interact Spell"] = {
375566,
},
["Time-Lost Vorquin Foal"] = {
375567,
},
["Throw Rake"] = {
375570,
},
["Slippery!"] = {
375572,
},
["Foci of Life"] = {
375574,
},
["Fire Within"] = {
375577,
387017,
},
["Boiling Steam"] = {
375579,
},
["Zephyr Slam"] = {
375580,
376099,
376106,
376107,
376109,
376111,
376114,
389790,
390136,
},
["Infinite Portal"] = {
375584,
375588,
1233091,
1233092,
1256360,
},
["Dragonriding: AdvFlyLeft [DNT]"] = {
375586,
},
["Steam Ward"] = {
375587,
375594,
},
["[DNT] Rescuing Lukh"] = {
375589,
},
["Lava Floor"] = {
375590,
375592,
375612,
452475,
452476,
462441,
},
["Sappy Burst"] = {
375591,
},
["[DNT]Cancel Carrying Aura"] = {
375595,
},
["Erratic Growth"] = {
375596,
375602,
375606,
},
["Heavy Blizzard"] = {
375599,
375621,
376671,
},
["Pallibrius"] = {
375600,
414979,
},
["Splinter"] = {
375605,
383455,
394000,
408551,
},
["Seething Blue Magic"] = {
375607,
},
["Lava Floor Summon"] = {
375611,
445905,
},
["Frozen Focus"] = {
375617,
},
["Ionizing Charge"] = {
375620,
375630,
375631,
375634,
375637,
376581,
381401,
},
["Egg Wagon Dies [DNT]"] = {
375623,
},
["Gain Egg Wagon Death Area Trigger [DNT]"] = {
375624,
},
["Flame Orbs"] = {
375632,
410542,
429875,
},
["[PH] Orb Spell"] = {
375635,
375640,
375641,
375643,
},
["Egg Wagon Death Ping [DNT]"] = {
375639,
},
["Kobaldt"] = {
375642,
},
["[PH] Brown Flowered Porcupine"] = {
375644,
},
["Floating Sands"] = {
375646,
},
["Wild Eruption"] = {
375647,
375650,
375652,
412413,
412417,
412419,
},
["Empowering Sands"] = {
375648,
375651,
},
["Infused Ground"] = {
375649,
},
["Static Jolt"] = {
375653,
375715,
381614,
467297,
471089,
1280960,
},
["Flying Creatures: FlySitGroundDown  [DNT]"] = {
375658,
},
["On Start [DNT]"] = {
375661,
395850,
},
["Egg Wagon Death Insurance Ping [DNT]"] = {
375662,
},
["Dragonriding: Settle (One-Shot) [DNT]"] = {
375663,
},
["[DNT] Ezrigeth Personal Phase"] = {
375665,
},
["Dragonriding : FlyToGroundSettle [DNT]"] = {
375666,
},
["Gnoll 01 Hit [DNT]"] = {
375667,
},
["Gnoll 02 Hit [DNT]"] = {
375668,
},
["[DND] Create Area Trigger - Turret"] = {
375669,
},
["Ice Shackle"] = {
375671,
},
["Gnoll 03 Hit [DNT]"] = {
375673,
},
["Sneaky Phial Duration Enforcer (DNT)"] = {
375674,
},
["[DNT] Cancel Personal Phase"] = {
375675,
},
["Send Familiar"] = {
375676,
},
["On Ready[DNT]"] = {
375677,
},
["Remove all Debuffs [DNT]"] = {
375678,
},
["Read Magical Tome(01) (ChannelDirected) [DNT]"] = {
375679,
},
["Apply Jar of Spices"] = {
375680,
375681,
375723,
},
["Explorers Wagon Loaded with Dragon Crate [DNT]"] = {
375682,
},
["High Storm"] = {
375683,
388650,
},
["Searing Magic"] = {
375684,
},
["Generic Cast Bronze Magic[DNT]"] = {
375688,
434527,
},
["Event Conversation"] = {
375692,
375693,
375741,
375745,
376916,
376919,
376985,
376986,
},
["Storm Savagery"] = {
375694,
},
["[DNT] Lukh visibility"] = {
375695,
},
["Player Condition Test Aura [DNT]"] = {
375696,
},
["[DND] Fire Elemental Channel"] = {
375697,
},
["Scorching Winds"] = {
375703,
},
["Kurog Summons the Storm"] = {
375704,
},
["Spyragos"] = {
375707,
},
["Primal Stormling"] = {
375713,
},
["Heavy Bash"] = {
375719,
387083,
1231049,
},
["Battlefield - While Running In [DNT]"] = {
375720,
},
["Azure Essence Burst"] = {
375721,
},
["Raging Twister"] = {
375730,
375752,
375770,
376176,
},
["Refine Hides - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
375731,
440929,
},
["Stasis Ritual"] = {
375732,
375738,
},
["Wind-Blessed Spear"] = {
375734,
},
["[DNT] Create Healing Trigger"] = {
375735,
},
["[DNT] Create Debuff Trigger"] = {
375737,
},
["(Cosmetic) Blazing Hammer"] = {
375739,
375742,
},
["[DNT] Breath of Life"] = {
375744,
},
["[DNT] Summon Healing Bunny"] = {
375746,
},
["(Cosmetic) Might of the Forge"] = {
375747,
375755,
},
["Cauldron Fumes"] = {
375753,
391427,
},
["Mammoth Trap"] = {
375754,
375803,
},
["Eternity's Span"] = {
375757,
},
["[DNT] Summon Debuff Bunny"] = {
375758,
},
["Gnoll Wooden Hammer"] = {
375759,
},
["[DNT] Breath of Death"] = {
375760,
},
["[DNT] Periodic Breath of Life"] = {
375761,
},
["[DNT] Periodic Breath of Death"] = {
375762,
},
["Refine Hides - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
375763,
440934,
},
["Apply Basket of Spices"] = {
375764,
375765,
375766,
},
["Screams of the Void"] = {
375767,
393919,
},
["Apply Cauldron of Spices"] = {
375769,
375771,
375774,
},
["Scalebelly Mackerel Lure"] = {
375773,
375779,
},
["[DNT] Strafe Test"] = {
375775,
},
["Causality"] = {
375777,
},
["Thousandbite Piranha Lure"] = {
375781,
375782,
},
["Font of Magic"] = {
375783,
408083,
411212,
},
["Temporal Dragonhead Lure"] = {
375784,
375786,
},
["Cerulean Spinefish Lure"] = {
375785,
375787,
},
["Conversation: Left A [DNT]"] = {
375788,
},
["Conversation: Left B [DNT]"] = {
375790,
},
["Despawn Summons - quest abandon spell [DNT]"] = {
375791,
},
["Thundering Presence"] = {
375792,
396232,
396233,
},
["Sand Essence"] = {
375793,
},
["Shikaar Tonic"] = {
375794,
},
["Eagle-Feather Charm"] = {
375795,
},
["Animosity"] = {
375797,
},
["Conversation: Right [DNT]"] = {
375800,
},
["Channel: Carry Raw Meat [DNT]"] = {
375804,
408191,
},
["Cosmetic Timer Overhead"] = {
375807,
},
["Channel: Carry Cooked Meat [DNT]"] = {
375808,
424013,
},
["Broodkeeper's Bond"] = {
375809,
396175,
396177,
},
["Channel: Carry Dead Drakonid [DNT]"] = {
375811,
},
["[DNT] Summon tuskarr Warrior"] = {
375814,
},
["Dragonkin Threat"] = {
375815,
},
["[DNT] Summon Tuskarr Warrior"] = {
375816,
},
["Carrying Wounded"] = {
375817,
},
["[DNT] Channel: Water Orb"] = {
375818,
},
["Conversation: Wrathion Leaves [DNT]"] = {
375822,
},
["Broodkeeper"] = {
375823,
376733,
376995,
381429,
381431,
398953,
398975,
398976,
399976,
399977,
399978,
399989,
399992,
399994,
399995,
399996,
399997,
399998,
399999,
400001,
400002,
400003,
400005,
400041,
400042,
400044,
400045,
400211,
400212,
400213,
400214,
400216,
400545,
},
["Shattering Presence"] = {
375824,
396220,
396222,
},
["Djaradin Execute [DNT]"] = {
375826,
},
["Blistering Presence"] = {
375828,
396197,
396201,
},
["Clutchwatcher's Rage"] = {
375829,
},
["Erupting Emergence"] = {
375830,
375847,
375848,
375850,
375851,
},
["Greatstaff of the Broodkeeper"] = {
375832,
375834,
375842,
375843,
375946,
379416,
380175,
380178,
380488,
381354,
392310,
},
["Carry Black Dragon Eggs [DNT]"] = {
375833,
},
["Execute Flavor Trigger [DNT]"] = {
375836,
},
["Blistering"] = {
375838,
375840,
375841,
1239200,
},
["Crystalline Lapis"] = {
375845,
},
["[DNT]Mara Channel"] = {
375849,
},
["Channel: Carry Dragon Crystal [DNT]"] = {
375853,
},
["[DNT] Throw Chakram"] = {
375854,
},
["Keshki's Bug Jar"] = {
375855,
},
["[DNT] Conjure Sun Orb"] = {
375856,
},
["Channel: Throw Dragon Crystal [DNT]"] = {
375857,
},
["Kill Credit: Weapons [DNT]"] = {
375859,
},
["[DNT] Channel: Earth (ChannelCastOmni)"] = {
375861,
},
["Focus Greatstaff"] = {
375863,
381447,
1226487,
},
["Start RP [DNT]"] = {
375866,
399050,
403718,
418768,
422482,
422496,
423893,
},
["Mortal Stoneclaws"] = {
375870,
378783,
378784,
380180,
},
["Broodkeeper's Fury"] = {
375879,
},
["[DNT] Generic Sound Squisher - Wind Silencer"] = {
375880,
},
["Greatstaff's Wrath"] = {
375882,
375883,
375889,
390710,
398443,
},
["Plant Banner (Cast)"] = {
375885,
},
["Shadowy Insight"] = {
375888,
375981,
1287613,
},
["[DNT] Throw Meat"] = {
375895,
375897,
},
["[DNT]Cancel Mara's Beam"] = {
375896,
},
["Fire Spout"] = {
375898,
375899,
375934,
376248,
378130,
378131,
378132,
},
["Save Scenario GUID"] = {
375906,
},
["Thundering"] = {
375907,
375908,
375909,
395250,
395253,
396363,
396402,
396414,
396428,
396429,
397359,
397398,
1250726,
},
["Treasure Map: The Waking Shores"] = {
375918,
},
["Treasure Map: Thaldraszus"] = {
375920,
387040,
},
["Little Ko Riding"] = {
375921,
},
["Removing Egg [DNT]"] = {
375925,
},
["Treasure Map: The Azure Span"] = {
375926,
},
["Hidden Shrink"] = {
375930,
412585,
412586,
},
["Roasting"] = {
375932,
375933,
},
["Bottled Pheromones"] = {
375935,
383128,
},
["[DNT] Channel Water: Pylon"] = {
375940,
},
["Channel: Lava Beam [DNT]"] = {
375941,
},
["Butting Charge"] = {
375944,
375945,
},
["Glacial Surge"] = {
375951,
375952,
375954,
386559,
386562,
386612,
395426,
454668,
454671,
},
["Fire Turret"] = {
375959,
375975,
375977,
},
["Lava Trail [DNT]"] = {
375960,
},
["Vignette Sabertooth"] = {
375966,
},
["Chilling"] = {
375967,
375969,
375970,
},
["Vignette Hornstrider"] = {
375980,
},
["[DNT]Visual"] = {
375987,
1264324,
},
["Sure Swipe"] = {
375988,
},
["Call Merithra"] = {
375992,
376006,
376011,
},
["Enchanted Seeds"] = {
375993,
376004,
376005,
376007,
376010,
376012,
},
["Lesser Terrify"] = {
375997,
375998,
},
["Lesser Frenzy"] = {
375999,
376000,
},
["[DNT] Kill Credit (Eager)"] = {
376001,
},
["Reanimate Companion"] = {
376002,
},
["Totem Binding Eagle [DNT]"] = {
376009,
},
["Rapid Incubation"] = {
376016,
376073,
376074,
376077,
376160,
376198,
376214,
376255,
376256,
376592,
376599,
380181,
},
["[DNT] Boss Ward - Apply Max Stacks"] = {
376017,
},
["Summon Khanam Matra"] = {
376018,
376019,
376294,
390809,
390811,
},
["End RTC: Ruby Oathstone [DNT]"] = {
376021,
},
["Start RTC: Raszageth Arrival [DNT]"] = {
376022,
},
["Start RTC: Ruby Oathstone [DNT]"] = {
376023,
},
["Red Revitalization"] = {
376024,
},
["Summon Itchy Sparkwobble"] = {
376025,
376028,
},
["Skyriding"] = {
376027,
406095,
415581,
445964,
459188,
1227904,
},
["Avatar of the Storm"] = {
376030,
376033,
437134,
},
["Belika's Report"] = {
376040,
},
["Calling the Tempest"] = {
376046,
376097,
376332,
},
["\"Motivated\""] = {
376051,
},
["Aura of the Tempest"] = {
376052,
},
["[DNT]Water Elemental Channel"] = {
376057,
},
["Conjured Windfiend"] = {
376064,
},
["Raven Transform [DNT]"] = {
376065,
},
["Smite of the Tempest"] = {
376069,
},
["Channel: Red Dragon Magic (ChannelCastOmni) [DNT]"] = {
376071,
},
["[DNT] Kill Credit: Frogs Released"] = {
376072,
},
["Champion's Spear"] = {
376079,
376080,
376081,
376083,
376084,
1261759,
1271980,
1271981,
1271982,
1298908,
1298909,
1298910,
1298915,
1298917,
},
["Champion's Spear Chain"] = {
376085,
},
["Tilt Prism"] = {
376092,
},
["Tomul's Report"] = {
376093,
},
["Ruin of Raszageth"] = {
376094,
376095,
},
["Seshteng's Report"] = {
376096,
386067,
},
["Convergent Prism - Beam Visual (Red) (DNT)"] = {
376100,
},
["Life Pools Landing Timeline Scene [DNT]"] = {
376108,
},
["Attack2HL>CombatWound/Parry2HL"] = {
376110,
},
["Sparring Aura: Attack2HL (Wound/Parry)[DNT]"] = {
376112,
},
["Put Away"] = {
376113,
},
["Breath of Wind"] = {
376115,
463135,
465539,
1216765,
1217137,
},
["Cosmetic - Storm State and Name Override [DNT]"] = {
376116,
},
["Ignore Combat Until 90% Health"] = {
376119,
},
["Bulwark Backlash"] = {
376123,
},
["End RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376130,
},
["Start RTC: Alexstrasza Wrathion Argument [DNT]"] = {
376131,
},
["Hornstrider Regen"] = {
376132,
},
["Life Pools Landing Timeline Scene End [DNT]"] = {
376135,
},
["Summon Laser Stalker (DNT)"] = {
376136,
},
["Choking Rotcloud"] = {
376137,
376149,
376170,
454584,
454589,
},
["Ping Eagle [DNT]"] = {
376139,
},
["Summon Enchanted Tools"] = {
376142,
},
["Talk>Salute [DNT]"] = {
376143,
},
["[DNT] Summon decay ooze"] = {
376145,
},
["Talk>Cheer [DNT]"] = {
376146,
},
["Conversation Aura: Talk/Salute/Cheer/Laugh [DNT]"] = {
376147,
},
["Spiritual Clarity"] = {
376150,
},
["Pack Mule Whistle"] = {
376152,
},
["Rotate Prism"] = {
376155,
},
["Expansive Maw"] = {
376156,
},
["Channel: Centaur Dig [DNT]"] = {
376161,
},
["Hellhound Dig"] = {
376162,
},
["Instinctive Arcana"] = {
376164,
},
["Knockback Self 20-50"] = {
376165,
384077,
1213574,
},
["Draconic Legacy"] = {
376166,
},
["Shoot me!"] = {
376167,
},
["Throw Experimental Concoction"] = {
376169,
},
["Refreshing Tides"] = {
376171,
},
["Toggle Prism"] = {
376172,
},
["Eternity Zone"] = {
376177,
376271,
376273,
376325,
376350,
},
["Convergent Prism - Beam Visual (Green) (DNT)"] = {
376178,
},
["Lifeforce Mender"] = {
376179,
},
["Convergent Prism - Beam Visual (Blue) (DNT)"] = {
376180,
},
["Summon Breath of Wind"] = {
376181,
},
["Primal Affinity"] = {
376187,
376574,
376575,
376577,
376578,
376579,
377329,
},
["Eternity Orb"] = {
376188,
376194,
376292,
376293,
376319,
376321,
},
["Spreading Decay"] = {
376190,
},
["Decay Transformation"] = {
376191,
376201,
},
["Rewind Timeflow"] = {
376197,
376205,
376208,
376209,
376211,
455346,
},
["Blazing Detonation"] = {
376200,
},
["Just in Time"] = {
376204,
},
["The Power of Water"] = {
376206,
376226,
},
["Delay Harm"] = {
376207,
1239574,
},
["Shackle Drake Soul"] = {
376215,
},
["Merithra's Report"] = {
376216,
},
["Shadowy Ghost Visual State, Blue and Shackles"] = {
376217,
},
["Steam Bolt Volley"] = {
376218,
376222,
376223,
376230,
},
["Dreadlord Transform Visual"] = {
376219,
},
["Camp Nowhere Quest Aura [DND]"] = {
376220,
},
["Decayed"] = {
376227,
},
["Warglaives of Azzinoth"] = {
376228,
381618,
},
["Sense Soul Energy"] = {
376229,
},
["Decay Spray"] = {
376231,
376797,
376811,
},
["Camp Antonidas Quest Aura [DND]"] = {
376232,
},
["Band of New Beginnings"] = {
376233,
},
["Iskaara Quest Aura [DND]"] = {
376234,
},
["Ronin's Shield Quest Aura [DND]"] = {
376235,
},
["Resonating Sphere"] = {
376236,
},
["Nozdormu's Teachings"] = {
376237,
},
["Grace Period"] = {
376239,
},
["Timeless Magic"] = {
376240,
},
["ReverseCast: Challenge BlackTalon"] = {
376243,
},
["Water Elemental Spell>Dodge [DNT]"] = {
376244,
},
["Sparring Aura: AttackUnarmed/Water Elemental Spell [DNT]"] = {
376245,
},
["Runic Command"] = {
376251,
},
["Life-Binding"] = {
376252,
},
["[DNT] Spar"] = {
376253,
376254,
},
["[DNT/Unused] AI Cast Flowery"] = {
376261,
},
["[DNT] Kill Credit (Froggy)"] = {
376262,
},
["[DNT]Leave Area, play RTC1"] = {
376265,
},
["Burrowing Strike"] = {
376266,
376272,
376274,
457455,
457458,
457461,
},
["Timeport to Temporal Conflux from race/Black Empire end [DNT]"] = {
376269,
},
["[DNT] Kill Credit (Caring)"] = {
376270,
},
["Channel: Water from Target, Steam on target [DNT]"] = {
376275,
},
["Concussive Slam"] = {
376276,
376279,
378833,
381781,
383415,
387394,
390480,
1300660,
},
["Apex Hunter"] = {
376281,
376283,
385742,
},
["Proof of Prowess"] = {
376282,
376284,
},
["Challenge Horn"] = {
376286,
},
["Summon Taivan"] = {
376288,
381939,
381940,
387164,
387825,
387885,
388910,
388934,
389361,
389362,
397181,
397200,
397203,
},
["Summon Storm Elemental [DNT]"] = {
376289,
},
["Fear of the Vortex"] = {
376290,
},
["Unstoppable Vortex"] = {
376291,
},
["[DNT]Podlings Throwing Things"] = {
376297,
},
["Exclamation>Laugh [DNT]"] = {
376298,
},
["Exclamation>No [DNT]"] = {
376299,
},
["Exclamation>Yes [DNT]"] = {
376301,
383206,
},
["Summon Lord Basilton"] = {
376302,
},
["Conversation Aura: Talk/Point/Question/Exclaim [DNT]"] = {
376303,
459737,
},
["Channel: Water, swirl on target  [DNT]"] = {
376305,
},
["[DNT] Summon Eagle"] = {
376314,
},
["Fulminating Charge"] = {
376315,
377467,
377755,
377881,
377885,
377886,
377888,
377889,
377893,
378829,
399346,
},
["Riding Spellbook"] = {
376316,
376320,
},
["Fire Goal"] = {
376317,
},
["Control Spellbook"] = {
376318,
},
["Trading Post Quest Launch - Tutorial and Monthly"] = {
376322,
},
["Sulfuras, Hand of Ragnaros"] = {
376328,
376409,
376414,
376420,
376428,
},
["Temporal Zone"] = {
376333,
455344,
},
["Kill Credit: Fly to Obsidian Bulwark [DNT]"] = {
376338,
},
["Drawing Eagle Magic [DNT]"] = {
376339,
},
["Channel: Frost Breath to Target [DNT]"] = {
376340,
421625,
},
["Despawn Guardians [DNT]"] = {
376341,
397395,
},
["Maintain Scenario (Power Struggle)"] = {
376342,
},
["Learn Shikaar Hunting Abilities"] = {
376344,
},
["Cosmetic Air Beam"] = {
376348,
},
["RTC: Oathstone Activation"] = {
376352,
},
["Channel: Chain of Ice, Self [DNT]"] = {
376353,
},
["Cosmetic Lightning Beam"] = {
376358,
385744,
},
["Fireflies [DNT]"] = {
376360,
},
["Dragonspawn Red Flower Crown [DNT]"] = {
376364,
},
["Dragonspawn Glasses  [DNT]"] = {
376365,
},
["[DNT] Quest Shader"] = {
376371,
},
["Drifting Off"] = {
376372,
},
["Summon Brackenhide Romp Questgivers (DNT)"] = {
376373,
376477,
376479,
376480,
},
["Arlin Death Marker"] = {
376374,
},
["[DNT] Kill Credit + Fade"] = {
376375,
},
["Stand (Var 0 Only, LUltra Low Prio) [DNT]"] = {
376377,
},
["Channel: Arcane Chaos [DNT]"] = {
376378,
},
["Arcane Chaos [DNT]"] = {
376379,
},
["Thirst for War"] = {
376380,
},
["Tiered Medallion Setting - Upgrade"] = {
376382,
376383,
376384,
376408,
376410,
376411,
376412,
376413,
398143,
398144,
411615,
411616,
411617,
412206,
412208,
412280,
412281,
427273,
427274,
427275,
427277,
427278,
427279,
427280,
453986,
453987,
453993,
453994,
453995,
},
["Time Punch Cover [DNT]"] = {
376386,
},
["[DNT] Ward Remove Stack"] = {
376387,
},
["[DNT] OOC Heal"] = {
376388,
376390,
376391,
},
["Fast Runner"] = {
376393,
},
["[DNT] Ward Remove Proc Aura"] = {
376394,
},
["[DNT] Q2AB Completed Conversation"] = {
376395,
},
["Wind Goal"] = {
376396,
},
["[DNT] Q2AB Accept Conversation"] = {
376398,
},
["Arcane Blast (DNT)"] = {
376415,
376419,
},
["Hornswog Name Override [DNT]"] = {
376417,
},
["Time Punch [DNT]"] = {
376421,
376427,
376433,
376454,
376455,
376460,
376461,
376464,
376465,
376485,
376486,
377121,
377188,
377193,
377200,
377202,
377207,
377208,
377212,
377213,
377215,
377216,
377224,
377225,
377232,
377235,
377240,
377241,
377248,
377249,
377285,
377286,
377287,
377288,
377289,
377290,
377291,
377292,
377293,
377294,
377296,
377297,
377298,
377299,
377300,
377301,
377302,
377303,
377304,
377306,
377307,
386409,
388052,
388216,
389468,
389469,
389471,
394116,
394122,
394124,
394128,
394672,
394674,
394696,
394697,
394793,
394796,
394908,
394909,
395447,
395728,
395735,
},
["Water Dart"] = {
376426,
1240178,
},
["Enveloping Earth"] = {
376430,
391055,
391056,
},
["Dissolving Flesh"] = {
376431,
},
["Emulsifying Wave"] = {
376432,
},
["Cosmetic - Attack 1H [DNT]"] = {
376436,
},
["Mighty Hunter's Horn"] = {
376438,
},
["Tome Charge"] = {
376439,
},
["[DNT] Clans of the Plains - Quest Launch"] = {
376440,
},
["Draconic Shiv"] = {
376441,
},
["Open Garrision Tree [DNT]"] = {
376443,
376476,
378853,
},
["Tiered Medallion Setting - No More Upgrades"] = {
376447,
},
["Teleport to Conservatory Outpost [DNT]"] = {
376451,
},
["Raszageth vs Ebyssian Clean Up"] = {
376459,
},
["Windfiend Summoning Trigger Visual"] = {
376462,
},
["Spawn Slimes"] = {
376463,
},
["[DNT]Podlings Riding Vorquin"] = {
376466,
},
["Wounded Hunter"] = {
376468,
},
["Irate Stream"] = {
376469,
},
["Decay Ritual"] = {
376474,
422538,
423198,
436844,
},
["Majordomo's Wild Ride"] = {
376478,
},
["[DNT] Kill Credit: Khansguard Akato"] = {
376481,
},
["[DNT] Play RTC: MOK - Meeting of Khans"] = {
376482,
},
["[DNT]Fire Elementals Throwing Things"] = {
376483,
},
["Tainted Ritual"] = {
376488,
},
["Glowy [DNT]"] = {
376489,
377508,
},
["Scare Ducks [DNT]"] = {
376490,
},
["Hood of Surging Time"] = {
376492,
393825,
},
["Amice of the Blue"] = {
376493,
387143,
387144,
},
["Infurious Binding of Gesticulation"] = {
376494,
387134,
},
["Infurious Legwraps of Possibility"] = {
376495,
387307,
387318,
387324,
387334,
},
["Blue Dragon Soles"] = {
376496,
383200,
},
["Allied Wristguards of Time Dilation"] = {
376497,
},
["Azureweave Robe"] = {
376500,
},
["Azureweave Slippers"] = {
376501,
},
["Azureweave Mantle"] = {
376502,
},
["Chronocloth Gloves"] = {
376503,
},
["Chronocloth Leggings"] = {
376504,
},
["Chronocloth Sash"] = {
376505,
},
["Surveyor's Tailored Cloak"] = {
376506,
},
["Surveyor's Cloth Robe"] = {
376507,
},
["Surveyor's Cloth Treads"] = {
376508,
},
["Surveyor's Cloth Bands"] = {
376509,
},
["Vibrant Wildercloth Shawl"] = {
376510,
},
["Vibrant Wildercloth Vestments"] = {
376511,
},
["Vibrant Wildercloth Slippers"] = {
376512,
},
["Vibrant Wildercloth Handwraps"] = {
376513,
},
["Vibrant Wildercloth Headcover"] = {
376514,
},
["Vibrant Wildercloth Slacks"] = {
376515,
},
["Vibrant Wildercloth Shoulderspikes"] = {
376516,
},
["Vibrant Wildercloth Girdle"] = {
376517,
},
["Vibrant Wildercloth Wristwraps"] = {
376518,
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
["Wildercloth Bag"] = {
376528,
},
["Azureweave Expedition Pack"] = {
376529,
},
["Wildercloth Bandage"] = {
376530,
},
["Explorer's Banner of Herbology"] = {
376531,
387218,
387229,
387249,
387251,
387255,
387257,
},
["Explorer's Banner of Geology"] = {
376532,
387909,
387911,
387933,
387934,
387935,
387937,
},
["Abrasive Polishing Cloth"] = {
376533,
},
["Vibrant Polishing Cloth"] = {
376534,
},
["Blazing Embroidery Thread"] = {
376535,
},
["Chromatic Embroidery Thread"] = {
376536,
},
["Shimmering Embroidery Thread"] = {
376537,
},
["Vibrant Spellthread"] = {
376538,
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
387302,
387303,
387306,
},
["Blue Silken Lining"] = {
376541,
387335,
387339,
396377,
},
["Bronzed Grip Wrappings"] = {
376542,
388069,
388081,
388083,
396442,
},
["Wildercloth Alchemist's Robe"] = {
376543,
},
["Master's Wildercloth Alchemist's Robe"] = {
376544,
},
["Wildercloth Tailor's Coat"] = {
376545,
},
["Dragoncloth Tailoring Vestments"] = {
376546,
},
["Wildercloth Chef's Hat"] = {
376547,
},
["Master's Wildercloth Chef's Hat"] = {
376548,
},
["Wildercloth Enchanter's Hat"] = {
376549,
},
["Master's Wildercloth Enchanter's Hat"] = {
376550,
},
["Wildercloth Fishing Cap"] = {
376551,
},
["Master's Wildercloth Fishing Cap"] = {
376552,
},
["Wildercloth Gardening Hat"] = {
376553,
},
["Master's Wildercloth Gardening Hat"] = {
376554,
},
["Wildercloth Bolt"] = {
376555,
},
["Azureweave Bolt"] = {
376556,
},
["Chronocloth Bolt"] = {
376557,
},
["Vibrant Wildercloth Bolt"] = {
376558,
},
["Infurious Wildercloth Bolt"] = {
376559,
},
["Simply Stitched Reagent Bag"] = {
376560,
},
["Chronocloth Reagent Bag"] = {
376561,
},
["Dragon Isles Unravelling"] = {
376562,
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
["Market Tent"] = {
376569,
},
["Dragonscale Expedition's Expedition Tent"] = {
376570,
},
["Dragonriding: AdvFlyFlap (One-Shot) [DNT]"] = {
376572,
},
["Dragonriding: AdvFlySlowFall [DNT]"] = {
376573,
},
["Ebyssian Chomp"] = {
376576,
},
["Straddling Illimited Diamond"] = {
376582,
377219,
377470,
377471,
377472,
},
["Inflating Ego"] = {
376583,
376584,
},
["Retreat to Back"] = {
376586,
},
["Retreat to Escape"] = {
376587,
},
["[DNT] Summon Bronze Temple Crystal - No Timeling"] = {
376588,
},
["Start RTC: Alexstrasza Raszageth Fight [DNT]"] = {
376595,
},
["[DNT] Allow Power Crystal Re-Summon"] = {
376596,
},
["Enable Hunt Bonus Objectives"] = {
376597,
},
["[DNT] Ch 4 - Q03 - Despawn Chunks"] = {
376598,
},
["Arcanobomb"] = {
376600,
376607,
},
["Shattered Pride"] = {
376601,
},
["Reporting for Duty"] = {
376603,
},
["Maintain Amella Outside Wingrest Embassy [DNT]"] = {
376606,
},
["Force Fly Anim Tier In Combat Aura"] = {
376608,
},
["Refine Leather - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376611,
440937,
},
["Refine Leather - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376612,
440938,
},
["Refine Scales - |A:Professions-ChatIcon-Quality-Tier2:20:20|a"] = {
376613,
},
["Refine Scales - |A:Professions-ChatIcon-Quality-Tier3:20:20|a"] = {
376614,
},
["The Third Watcher"] = {
376616,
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
["Start Conversation: Talking Heads 1 [DNT]"] = {
376625,
414498,
},
["Start Conversation: Talking Heads 2 [DNT]"] = {
376626,
415378,
},
["Start Conversation: Talking Heads 3 [DNT]"] = {
376627,
415380,
},
["Killed 3 Shamans Convo (DNT)"] = {
376631,
},
["Arcane Spirit Beam"] = {
376632,
376633,
377568,
388587,
388592,
},
["Iron Spear"] = {
376634,
376644,
376660,
376686,
376812,
},
["Storm Immunity"] = {
376639,
},
["Channel: Carry Rack Spear [DNT]"] = {
376641,
},
["Gift of the Aspects"] = {
376643,
},
["Goblin Disguise"] = {
376646,
},
["Summon Lunker (cap)"] = {
376647,
},
["[DNT] Summon Horse"] = {
376650,
},
["Sour Apple"] = {
376662,
},
["Ohuna Perch"] = {
376664,
},
["Hall of Aspects Attacker Ping 1"] = {
376667,
},
["Conversation 02 [DNT]"] = {
376672,
},
["Conversation 03 [DNT]"] = {
376673,
},
["Conversation 04 [DNT]"] = {
376674,
},
["Timewalker Knowledge"] = {
376675,
376682,
383034,
385625,
},
["Temporal Burst"] = {
376679,
384652,
385476,
431695,
431698,
},
["Raszageth's Tempest"] = {
376680,
},
["Iron Stampede"] = {
376683,
376684,
376685,
376687,
376688,
376761,
},
["Primalist Infusion"] = {
376690,
},
["Aegis of Time"] = {
376691,
376693,
},
["Sendrax: Run Away [DNT]"] = {
376692,
},
["Any Book Collected [DNT]"] = {
376694,
},
["Time Stuck"] = {
376696,
},
["Conversation: Lava Pylon Warning [DNT]"] = {
376701,
},
["Sendrax is Tanking [DNT]"] = {
376702,
},
["Dead [DNT]"] = {
376704,
},
["Crackling Shield"] = {
376705,
376724,
},
["Cancel Egg Aura + Despawn Egg [DNT]"] = {
376707,
},
["Xius [DNT]"] = {
376709,
},
["Akxall [DNT]"] = {
376710,
},
["Zahkrana [DNT]"] = {
376711,
},
["Mother Elion [DNT]"] = {
376712,
},
["Bring Majordomo in [DNT]"] = {
376713,
},
["Channel: Sharpen Sword [DNT]"] = {
376715,
},
["Stormwinds"] = {
376726,
376728,
376729,
376730,
376732,
},
["Arcane Shield (DNT)"] = {
376740,
377774,
377778,
377799,
},
["[DNT] Card script"] = {
376741,
},
["Cancel: Invis [DNT]"] = {
376745,
400653,
},
["Spawn In Visuals (From Point) [DNT]"] = {
376746,
},
["Periodic Blasts (DNT)"] = {
376748,
},
["Make Invis [DNT]"] = {
376749,
},
["Drake Blast"] = {
376750,
376752,
376789,
377319,
377873,
378318,
391423,
391424,
391452,
391454,
393403,
},
["Gale Force Assault"] = {
376758,
},
["Wand of Negation"] = {
376762,
376773,
379020,
},
["Beginner Training"] = {
376764,
},
["Channel: Lavastorm [DNT]"] = {
376765,
},
["Lavastorm"] = {
376768,
376774,
},
["Holding Offering - Right Hand (DNT)"] = {
376775,
},
["Skyriding Basics"] = {
376777,
441143,
},
["Magma Shield"] = {
376780,
379420,
},
["Autolevel up to 65 (DNT)"] = {
376782,
},
["Visage Form"] = {
376785,
376787,
379034,
382916,
},
["[DNT] Sit Ground Channel"] = {
376790,
},
["Treasure Pile"] = {
376791,
},
["Cosmetic - Sleep Zzz Breakable (Djaradin)"] = {
376792,
},
["Throw Offering"] = {
376793,
},
["Spawn Ball"] = {
376794,
376795,
1270603,
},
["Carrying Argali  [DNT]"] = {
376796,
},
["OnLunkerr Handler (Harpooned!)"] = {
376798,
},
["Focus Earth"] = {
376799,
376800,
376803,
},
["Ekrazathal's Colored Fang"] = {
376801,
},
["Channel: Lava (ChannelCastDirected) [DNT]"] = {
376804,
},
["Horn of the Grand Hunt"] = {
376806,
376810,
},
["Drake Ping (DNT)"] = {
376813,
377872,
378320,
},
["Liquid Courage"] = {
376814,
},
["Summon Toddy (Aspects)"] = {
376816,
},
["Apply Frosted Armor Kit"] = {
376819,
376845,
376847,
},
["Ping Toddy Entry (Aspects)"] = {
376820,
},
["Ping Toddy Starts Event"] = {
376821,
},
["Apply Fierce Armor Kit"] = {
376822,
376844,
376848,
},
["Struck by Offering"] = {
376824,
},
["[DND] Summon Ice Block Test"] = {
376826,
},
["Conductive Strike"] = {
376827,
},
["[DNT] Stage Two Visuals"] = {
376828,
},
["Snow Blind Immune"] = {
376830,
},
["Manifest Essence"] = {
376833,
},
["Burning [DNT]"] = {
376838,
1236495,
},
["Apply Reinforced Armor Kit"] = {
376839,
376843,
376849,
},
["Aerial Buffet"] = {
376851,
391093,
},
["Disintegrating"] = {
376852,
},
["[DNT] Ch 4 - Q01 - Chromie Area Trigger"] = {
376853,
},
["[DNT] Tell Gnoll 2 to go Aggro"] = {
376854,
},
["Nozdormu Arrives"] = {
376856,
376979,
},
["Security Laser"] = {
376857,
},
["Summon Gold Piles"] = {
376858,
},
["Abandon and Reset Personal Phase [DNT]"] = {
376859,
},
["Unstable Volley"] = {
376860,
377003,
},
["Static Spear"] = {
376864,
376865,
376866,
376871,
403404,
},
["[DNT]Tyrannikus Podlings Attacking"] = {
376867,
},
["Spread Soil"] = {
376868,
},
["Eagle's Focus"] = {
376870,
},
["Ruby Essence Burst"] = {
376872,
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
["Shadow Spike Volley"] = {
376881,
376891,
},
["Removing Treasure"] = {
376883,
},
["Shard of Ice"] = {
376885,
},
["Ping - Earth Warden's Vault"] = {
376886,
398084,
},
["Crackling Upheaval"] = {
376892,
376894,
376896,
},
["Earth - Warder's Vault chain"] = {
376895,
},
["Bestowed Ottuk Vanguard"] = {
376898,
},
["Crackling Cloud"] = {
376899,
},
["Accelerate Time"] = {
376908,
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
["[DND] Fire Beam"] = {
376917,
},
["Magic Snowball"] = {
376918,
376932,
376944,
393620,
393982,
},
["Elemental Lock"] = {
376923,
},
["Timewalker's Celerity"] = {
376926,
385482,
},
["Placing Offerings"] = {
376927,
},
["[DNT]Periodic Trigger for Basilton"] = {
376928,
},
["[DNT]Send Event for Basilton Squeaking"] = {
376929,
},
["Attuned to the Dream"] = {
376930,
},
["Find Magic Item"] = {
376936,
},
["Timewalker's Vim"] = {
376939,
},
["Carry Torch"] = {
376940,
408464,
439821,
},
["Spawn Torch"] = {
376941,
376945,
},
["Ping Toddy - Security System Delay"] = {
376946,
},
["Throw Bottled Water Elemental"] = {
376948,
},
["Activate Map: Apex Canopy"] = {
376949,
},
["Deliver Report [DNT]"] = {
376950,
},
["Weapon Spawner"] = {
376951,
},
["Ping Toddy Console 5 Complete"] = {
376952,
},
["Swelling Tides"] = {
376954,
376959,
376991,
376994,
1312843,
},
["Create Map: Apex Canopy"] = {
376957,
},
["Tricky Snowball"] = {
376958,
377028,
},
["Conversation Aura: Talk/Roar/Cower/Laugh [DNT]"] = {
376960,
},
["Lapisagos's Essence - Cosmetic on Spawn - ML"] = {
376964,
},
["Rot Burst"] = {
376966,
376967,
376968,
383163,
383164,
383165,
},
["Cosmetic - Spell Hands [DNT]"] = {
376969,
},
["Lapisagos's Essence - Cosmetic on Death - ML"] = {
376970,
},
["[DNT] Root Burst"] = {
376976,
},
["Nozdormu Speaks"] = {
376983,
376984,
},
["Validate Legacy Achievement (DND)"] = {
376987,
},
["Poa Stops Listening (DND)"] = {
376988,
},
["Verify Molten Core Story (DND)"] = {
376989,
},
["Soar Infusion"] = {
376990,
377758,
},
["Environmental Hazard: Lightning Storm [DNT]"] = {
376992,
},
["Magical Walking"] = {
376993,
},
["Seasoned Warhorse"] = {
376996,
},
["Savage Peck"] = {
376997,
},
["Channel: Bronze Beam to Target [DNT]"] = {
376998,
},
["Test Script Aura (DNT)"] = {
377000,
},
["[DNT] Condition check trigger convo - roots pulled"] = {
377007,
},
["Seal of the Templar"] = {
377016,
1263252,
},
["[DNT] Tracking Cleanup"] = {
377019,
392562,
},
["Summon Toddy (Samples)"] = {
377020,
},
["Ping Toddy Entry (Samples)"] = {
377021,
},
["Hardened Gold"] = {
377022,
},
["Lightning Strike [DNT]"] = {
377027,
},
["Proc Spell"] = {
377031,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 02 Visual"] = {
377032,
},
["Deadly Impalement"] = {
377033,
377040,
},
["Overpowering Gust"] = {
377034,
},
["10.0 Dungeon - Azure Vaults - Boss 2 - Draconic Illusion Rune 03 Visual"] = {
377037,
},
["Lightning Strike P0 [DNT]"] = {
377038,
},
["10.0 Dungeon - Azure Vault - Boss 2 - Draconic Illusion Rune 04 Boss Visual"] = {
377039,
},
["Summon Battleground Buff (DNT)"] = {
377041,
},
["Justification"] = {
377043,
},
["See Gnoll More"] = {
377044,
377051,
},
["Channel: Storm Directed [DNT]"] = {
377045,
},
["Gem Toss"] = {
377046,
377050,
},
["[DNT]Lasher Emerge and Submerge Cosmetic"] = {
377049,
},
["[DNT]Lasher Submerge/Emerge/Attack/Submerge Cosmetic"] = {
377052,
},
["Seal of Reprisal"] = {
377053,
1302139,
},
["Resonating Annihilation"] = {
377057,
377166,
377645,
377865,
380151,
380152,
380153,
381775,
386277,
388337,
397420,
},
["Graviton Launch"] = {
377058,
377151,
},
["Primalist Attack (DNT)"] = {
377064,
},
["Eidolic Intuition"] = {
377068,
},
["Unlock Content Scaling"] = {
377069,
397017,
434024,
434025,
1234839,
1234840,
},
["Ping Toddy Starts Samples Event"] = {
377070,
},
["Crimson Gladiator's Drake"] = {
377071,
},
["Frigid Executioner"] = {
377073,
377074,
},
["Cold-Blooded Rage"] = {
377083,
},
["Rush of Vitality"] = {
377086,
377088,
},
["Holding a Shoe [DNT]"] = {
377089,
},
["Horizon Strider's Swiftness"] = {
377090,
377143,
393762,
393983,
},
["Inside Wind Tunnel"] = {
377091,
},
["Invigorating Freeze"] = {
377092,
},
["Inside Cyclone"] = {
377094,
},
["[DNT] Hold Ballista Arrow"] = {
377095,
},
["Essence Strike"] = {
377096,
},
["Anti-Summon Yoink [DNT]"] = {
377097,
},
["Exhilarating Burst"] = {
377100,
377102,
},
["Fish  Pull"] = {
377104,
},
["Summon Osoria"] = {
377107,
377108,
},
["Ping Osoria"] = {
377109,
},
["Cower From Lightning [DNT]"] = {
377110,
},
["Fire Goal Throw Visuals"] = {
377113,
},
["Elemental Submission"] = {
377118,
377157,
377158,
377160,
},
["Wind Goal Throw Visuals"] = {
377119,
},
["Fish Gains Mana"] = {
377122,
},
["Dragon Lift"] = {
377123,
377168,
377178,
421948,
},
["[DND] Cancel Stasis"] = {
377132,
},
["Damage Taken Reduced by 97% [DNT]"] = {
377133,
},
["Hall of Samples Attacker Ping"] = {
377136,
},
["Osoria Move"] = {
377139,
},
["Superheated Spray"] = {
377140,
},
["Draining Bronze Crystal"] = {
377141,
},
["[DNT] Bronze Precast Visual"] = {
377144,
424716,
},
["Horizon Strider's Advance"] = {
377145,
377146,
},
["Start Event - Quest 66258 [DNT]"] = {
377147,
},
["Ping Naleidea Entry (Samples)"] = {
377148,
},
["Summon Naleidea (Samples)"] = {
377149,
},
["Feedback!"] = {
377150,
},
["Titan Deliberation"] = {
377152,
377726,
},
["Clawed Counter"] = {
377154,
377230,
},
["Titan Judgment"] = {
377155,
},
["[DNT] Toss Book"] = {
377156,
1271053,
1271054,
1271070,
1271071,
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
377342,
377352,
377425,
},
["Blaster Visual (DNT)"] = {
377162,
},
["[DNT/Unused] Ceremony: Name Override (Flowery)"] = {
377181,
},
["Play Ball!"] = {
377182,
},
["Osoria Toss"] = {
377189,
},
["Enduring Strength"] = {
377190,
377192,
377195,
},
["[DNT] Toss Cupcake"] = {
377191,
},
["Toddy Knows What to Do at the Central Stasis Console"] = {
377196,
},
["Ping Toddy Delayed Conversation"] = {
377197,
},
["[DNT] Toss Staff"] = {
377198,
},
["Drakonid Tank Eyepatch [DNT]"] = {
377199,
},
["The Dragon's Kiln"] = {
377201,
377204,
379004,
},
["[DNT] Thal - Ch 4 - Q04 - OnAccept Event"] = {
377203,
},
["Haunting Curse"] = {
377205,
377209,
},
["Bubble Stasis Failure [DNT]"] = {
377211,
},
["Snowshoe Sprint"] = {
377217,
377218,
377236,
377246,
},
["[DNT] Summon Book"] = {
377221,
},
["Frozen Dominion"] = {
377226,
377253,
},
["Hornswog Eating Sunglasses [DNT]"] = {
377227,
},
["Restored Respite"] = {
377229,
},
["Hornswog Wearing Sunglasses [DNT]"] = {
377231,
},
["Thrill of the Skies"] = {
377234,
383366,
1227961,
},
["Frostwhelp's Aid"] = {
377243,
377245,
377250,
},
["[DND] Air Beam"] = {
377247,
},
["Time Slowed"] = {
377267,
},
["Refreshing Tide"] = {
377270,
377272,
448441,
},
["Knocked Off Cliff - 1 [DNT]"] = {
377271,
},
["Throw Offering at Ground (DNT)"] = {
377273,
},
["Captain Drine Event [DNT]"] = {
377276,
},
["Prototype Regal Barding Framework"] = {
377280,
},
["Prototype Explorer's Barding Framework"] = {
377281,
},
["Ohn'ahra Captured Visual Effects [DNT]"] = {
377282,
},
["Runestone Binding Ohn'ahra [DNT]"] = {
377283,
},
["Dispelling Runestone VFX [DNT]"] = {
377284,
},
["Yanikk's Strength"] = {
377295,
},
["Yanikk's Dexterity"] = {
377305,
},
["Forget Tale of Yanikk (DND)"] = {
377308,
},
["Graviton Explosion"] = {
377309,
377310,
},
["Init Yanikk's Stat (DND)"] = {
377311,
},
["Skill Check Stat One (DND)"] = {
377312,
},
["Clear Skill Check Flag (DND)"] = {
377313,
},
["Skill Check Stat Two (DND)"] = {
377314,
},
["Skill Check Stat Three (DND)"] = {
377315,
},
["Stone Grasp"] = {
377320,
},
["Nokhud Armorer's Notes"] = {
377327,
},
["Knocked Off Cliff - 2 [DNT]"] = {
377330,
},
["Create Chieftain Offering (DNT)"] = {
377332,
},
["Carry Sassa"] = {
377333,
},
["Harpoon Rope Tension"] = {
377334,
1263582,
},
["Knocked Off Cliff - 3 [DNT]"] = {
377336,
},
["[DND] Earth Beam"] = {
377337,
},
["Khadgar Warning (DNT)"] = {
377339,
378071,
},
["Squall Burst"] = {
377340,
377343,
377354,
},
["Tidal Divergence"] = {
377341,
377348,
377370,
},
["Ping Hyena (DNT)"] = {
377345,
},
["Drake Burst"] = {
377346,
},
["Idol of C'Thun"] = {
377349,
377355,
377357,
377358,
},
["Carrying Sassa"] = {
377350,
},
["Piercing Chill"] = {
377351,
377359,
},
["Pulsing Squall"] = {
377353,
},
["Snowclaw Cub"] = {
377361,
},
["Send Home"] = {
377374,
1237589,
1299512,
},
["Enduring Chill"] = {
377376,
},
["Dragonspawn: Sit Talk>Talk [DNT]"] = {
377377,
},
["Sit Talk>Laugh [DNT]"] = {
377379,
},
["Sit Question>Yes [DNT]"] = {
377382,
},
["Puppet Master"] = {
377387,
},
["Raging Screech"] = {
377389,
1276632,
},
["Offering in Mouth"] = {
377391,
},
["Bugbiter Tortoise"] = {
377392,
},
["[DNT] Play RTC: Centaur Caravan 1"] = {
377393,
},
["Time Sink"] = {
377395,
377405,
},
["Sit Talk>No [DNT]"] = {
377396,
},
["Conversation Aura: Sitting Talk/Yes/No [DNT]"] = {
377397,
},
["Animated Ash"] = {
377399,
},
["Diamond Crab"] = {
377401,
},
["Aqueous Barrier"] = {
377402,
},
["Bronze Timelock Unlock"] = {
377404,
},
["Sapphire Crab"] = {
377407,
},
["Primalist Charge Scene"] = {
377408,
},
["Commune with Ohn'ahra [DNT]"] = {
377412,
404925,
},
["Dense Smoke"] = {
377413,
},
["Ashen Burst"] = {
377415,
},
["[DNT] Play RTC: Centaur Caravan 2"] = {
377416,
},
["Striped Snakebiter"] = {
377417,
},
["[DNT]10_Thal_PLACEHOLDER_MainCh4LostInTime_JSS"] = {
377418,
},
["Crackling Shock"] = {
377419,
395241,
},
["Searing Blue Flame"] = {
377420,
},
["Fearsome Snarl"] = {
377421,
},
["Throes of Pain"] = {
377422,
377427,
},
["Roseate Hopper"] = {
377423,
},
["Tutaqan Conditional Transform [DNT]"] = {
377428,
},
["[DNT] Play RTC: Centaur Caravan 3"] = {
377429,
},
["credit [dnt]"] = {
377431,
382645,
382646,
382647,
382649,
386610,
396603,
445894,
445895,
445896,
},
["Qipi Conditional Transform [DNT]"] = {
377433,
},
["Ping Summons  - Romp Done and Parked (DNT)"] = {
377434,
},
["Stone Arrow"] = {
377435,
},
["Cleric's Armaments"] = {
377436,
},
["Ping Summons  - Everyone in Position (DNT)"] = {
377437,
},
["Words of the Pious"] = {
377438,
390933,
},
["Upgrading"] = {
377439,
377647,
377649,
377651,
377652,
388386,
391005,
391013,
391015,
401423,
402993,
403239,
403240,
403241,
403279,
403325,
403753,
406250,
410840,
410842,
412882,
412894,
417931,
422028,
422034,
422060,
422064,
422065,
422106,
430161,
430163,
430165,
430166,
430167,
430169,
430566,
430735,
430736,
430741,
430810,
430858,
431792,
433679,
440567,
442451,
443227,
443228,
443229,
443230,
445891,
452016,
460277,
464036,
464123,
464228,
464230,
464234,
464236,
1224384,
1224599,
1224605,
1224640,
1225288,
1225290,
1233514,
1269527,
1269528,
1269529,
1269530,
1269531,
1298569,
1306138,
1306139,
1306140,
1306141,
1311021,
},
["Air Crescendo"] = {
377441,
377555,
377556,
377558,
377569,
377766,
377767,
},
["Covered in Fruit"] = {
377442,
},
["Throw Dragonfruit"] = {
377443,
},
["Trigger Throw Dragonfruit [DNT]"] = {
377446,
},
["Decoration of Flame"] = {
377449,
382056,
382058,
394369,
394393,
394405,
394409,
397331,
397335,
397346,
397347,
397348,
397349,
397350,
397351,
397352,
397353,
},
["Conjured Chillglobe"] = {
377450,
377451,
381824,
396391,
},
["Whispering Incarnate Icon"] = {
377452,
},
["Storm-Eater's Boon"] = {
377453,
382090,
382091,
382092,
},
["Rumbling Ruby"] = {
377454,
382095,
382096,
382097,
},
["Iceblood Deathsnare"] = {
377455,
382131,
},
["Way of Controlled Currents"] = {
377456,
381966,
381967,
397621,
},
["All-Totem of the Master"] = {
377457,
},
["Elemental Stance: Earth"] = {
377458,
},
["Elemental Stance: Fire"] = {
377459,
},
["Elemental Stance: Air"] = {
377461,
},
["Broodkeeper's Promise"] = {
377462,
382280,
394457,
},
["Manic Grieftorch"] = {
377463,
382135,
382136,
382256,
382257,
394954,
395703,
396434,
},
["Desperate Invocation"] = {
377464,
377465,
382417,
382418,
395715,
},
["Spiteful Storm"] = {
377466,
394849,
396679,
},
["Eye Rake"] = {
377478,
},
["Storm Corruption"] = {
377480,
377487,
377506,
381564,
400367,
400368,
},
["Kodethi/Dervishian Intro Conversation"] = {
377481,
},
["Shell Whip"] = {
377484,
},
["Winds of the Isles Unlock"] = {
377485,
378099,
},
["Time Blade"] = {
377486,
},
["Icy Bindings"] = {
377488,
},
["[DNT] Decay Ancient Shield"] = {
377491,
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
["Frost Bind"] = {
377501,
},
["Enmrgl"] = {
377502,
},
["Condensed Frost"] = {
377503,
},
["Frenzied Devastation"] = {
377505,
377507,
388409,
},
["Dream Projection"] = {
377509,
377543,
377913,
378001,
381414,
},
["Molten Slime"] = {
377512,
},
["Reset Hunting Party 001 Tracking Quest"] = {
377517,
},
["Shikaar Spear Throw"] = {
377518,
},
["Burning Pursuit"] = {
377521,
377522,
1253368,
1253511,
},
["Thick Hides"] = {
377525,
},
["Crackling Sphere"] = {
377532,
377535,
},
["Harpoon Victory Pull Visual"] = {
377533,
1263587,
},
["[DNT] Rallied to Victory"] = {
377534,
},
["Master Aura Controller"] = {
377536,
},
["Death Rot"] = {
377537,
377540,
},
["Red Magic Infusion"] = {
377544,
377546,
377551,
377552,
},
["Fire Controller"] = {
377545,
},
["Storm Controller"] = {
377548,
},
["Ice Controller"] = {
377549,
},
["Earth Controller"] = {
377550,
},
["Visage Combat Tracker [DNT]"] = {
377553,
},
["Vine Whip"] = {
377559,
458493,
458497,
},
["Time Eruption"] = {
377561,
377565,
393044,
393045,
394137,
},
["Shooting Gallery Vehicle"] = {
377564,
},
["Conversation Aura: Talk/Point/Question/Yes/No/Cheer [DNT]"] = {
377567,
},
["Tsunami Strike"] = {
377570,
},
["[DND] Water Beam"] = {
377575,
},
["Collect Chieftain Offering (DNT)"] = {
377576,
},
["Putrid Echoes"] = {
377580,
},
["Winner's Crown"] = {
377581,
377797,
401572,
},
["Replenishing Wounds"] = {
377585,
},
["Ghoulish Frenzy"] = {
377587,
377588,
377589,
},
["Morbidity"] = {
377592,
},
["Jump Dive"] = {
377595,
377604,
377660,
},
["Ancient Hint Convo (DNT)"] = {
377601,
},
["Dragon Rend"] = {
377609,
},
["Hurricane Wing"] = {
377612,
377615,
377617,
381968,
1239364,
},
["Earth Shard"] = {
377619,
390982,
397334,
},
["Artisan's Consortium Supply"] = {
377621,
},
["[DNT] Ley Line Kill Credit"] = {
377622,
},
["Berserk: Unchecked Aggression"] = {
377623,
},
["Leeching Strike"] = {
377629,
377633,
},
["Ping Toddy Ch2Q1 Accept"] = {
377630,
},
["[DNT] Decay Infection Kill Credit"] = {
377631,
},
["Ping Toddy Ch2Q1 Staff Received"] = {
377632,
},
["Wind Cast - generic, hands, 1.5 second cast [DNT]"] = {
377635,
},
["Insatiable Blade"] = {
377637,
},
["Ludicrously Luxurious Lucky Loop"] = {
377638,
377639,
},
["Shattering Bone"] = {
377640,
377642,
},
["Disintegration Halo TEST"] = {
377643,
},
["Bolstering Gurgle"] = {
377646,
},
["Capricious Emanations"] = {
377648,
},
["Warlord Sargha Energize"] = {
377650,
},
["Battle Roar>Dodge [DNT]"] = {
377653,
},
["Sparring Aura: AttackUnarmed/Battle Roar [DNT]"] = {
377654,
},
["Heartrend"] = {
377655,
377656,
},
["[DNT] Guidance Visuals"] = {
377657,
378844,
},
["Electrified Jaws"] = {
377658,
388815,
393898,
395906,
395907,
},
["Land-Touched Strikes"] = {
377661,
377669,
},
["Titan Door Beam 1"] = {
377664,
},
["Recursive Timeways"] = {
377665,
},
["Holding Offering - Left Hand (DNT)"] = {
377666,
},
["[DNT] Gnoll Holding Meet/Channeling Emote"] = {
377667,
},
["Everlasting Bond"] = {
377668,
},
["[DNT] Nova Visual"] = {
377672,
439029,
},
["Time Mote Visual [DNT]"] = {
377673,
},
["Place Duck Trap"] = {
377679,
},
["Cosmetic - Stuck in a Trap"] = {
377681,
},
["Reading Tablets"] = {
377687,
},
["Recycled Crawler Mine"] = {
377689,
377690,
377701,
},
["All Gas, No Brakes"] = {
377696,
},
["Open Sesame"] = {
377698,
},
["Wind Cast - generic, hands, 8 sec cast [DNT]"] = {
377706,
},
["Whirling Surge Unlock"] = {
377709,
},
["Channel: Earth Pool + Throw Orbs - Missile [DNT]"] = {
377716,
},
["Channel: Earth Pool + Throw Orbs [DNT]"] = {
377717,
},
["Antique Constitution"] = {
377723,
},
["Systemic Vulnerability"] = {
377724,
},
["[DNT] Tuskarr Hold Ladle"] = {
377725,
},
["DEPRECATE - Boy Are My Wings Tired [DNT]"] = {
377730,
},
["Tongue Whap"] = {
377731,
},
["Jagged Bite"] = {
377732,
},
["Spawn Hidden Creature - Event 001"] = {
377733,
386803,
},
["[DNT] Funeral Boat Base Visual"] = {
377734,
},
["[DNT] Funeral Boat Visuals"] = {
377735,
},
["[DNT] Funeral Boat QUEST Visual"] = {
377736,
},
["Recently Judged (DNT)"] = {
377740,
},
["Judged Unworthy"] = {
377744,
},
["Judged Worthy"] = {
377746,
},
["Mucklings Arise!"] = {
377747,
378121,
},
["Centaur Hunt Hidden Creature Area Trigger 001"] = {
377748,
},
["Mucked Mucklings"] = {
377750,
},
["Convergent Prism - Beam Visual (Yellow) (DNT)"] = {
377751,
},
["Build Trap"] = {
377752,
},
["Scalecommander Sandovren Departure"] = {
377753,
},
["Convergent Prism - Beam Visual (Orange) (DNT)"] = {
377754,
},
["Convergent Prism - Beam Visual (Purple) (DNT)"] = {
377756,
},
["Flickering Burst"] = {
377759,
},
["Stasis Bubble Trap Freeze"] = {
377764,
},
["Charged Gust"] = {
377765,
},
["Scalecommander Viridia Departure"] = {
377768,
},
["Mark of Storm"] = {
377771,
},
["[DEPRECATED] Kill Credit: Key [DNT]"] = {
377773,
},
["Berserk: Persistence"] = {
377779,
},
["Skeletal Fractures"] = {
377780,
},
["Time Compression"] = {
377781,
},
["Perplexing Vision"] = {
377782,
},
["Feed Wild Bushfruit"] = {
377783,
377869,
377899,
},
["Remove Aura [DNT]"] = {
377785,
377788,
},
["Dispel Player Buff"] = {
377790,
},
["Player Buff"] = {
377794,
},
["Ping Charm"] = {
377795,
397271,
},
["Natural Recovery"] = {
377796,
},
["Freeze Beam"] = {
377798,
},
["Recently Fed"] = {
377800,
1282987,
},
["Knockdown + Event (DNT)"] = {
377803,
},
["Kalu'ak Figurine"] = {
377804,
377823,
378091,
378092,
},
["[DNT] AI Cast: 10Z1-WQ09"] = {
377815,
},
["Bubble Stasis Resumed"] = {
377817,
},
["Lingering Slash"] = {
377819,
},
["Consumed by Earth"] = {
377820,
377821,
},
["Crack Open Ice Hole [DND]"] = {
377833,
},
["Naleidea Interactibility Ping"] = {
377834,
},
["Boon of the Great Sea"] = {
377836,
378997,
},
["Temporal Shock"] = {
377840,
},
["Attract Worm Pulse"] = {
377841,
},
["Sand Trap Appearance [DNT]"] = {
377843,
},
["Dracthyr Reaction Aura [DNT]"] = {
377845,
},
["Channel: Sleep Zzz Breakable (With Aggro Change"] = {
377846,
},
["Dracthyr Reaction Ping [DNT]"] = {
377848,
},
["Trapped Duck"] = {
377851,
},
["Unstable Time"] = {
377853,
389002,
},
["Throat Gash"] = {
377854,
},
["Timeport [DNT]"] = {
377856,
},
["Infectious Spit"] = {
377857,
377859,
377864,
450417,
},
["Interact (Summon Zip Line Bunny)"] = {
377863,
},
["Defense Lattice Appearance [DNT]"] = {
377866,
},
["Summon Gulchak"] = {
377870,
377871,
},
["Sequential Slicer"] = {
377876,
},
["Cosmetic - Ancient of War plus Whelps [DNT]"] = {
377878,
},
["Can Place Net [DNT]"] = {
377882,
},
["Setting Net..."] = {
377883,
},
["Net Timer Aura [DNT]"] = {
377884,
387086,
387097,
},
["Junk Lootable [DNT]"] = {
377890,
386903,
387085,
387101,
},
["Net Looted [DNT]"] = {
377891,
386902,
387092,
387102,
},
["Freeze Lava"] = {
377892,
},
["Ice Hole Visual [DND]"] = {
377894,
391274,
},
["Recraft Test"] = {
377898,
},
["[DNT] Fire Wave"] = {
377901,
},
["Summon Tuskarr Ghost Vendor (DNT)"] = {
377902,
},
["Paralytic Fangs"] = {
377908,
378768,
},
["Expel Intruders"] = {
377912,
473383,
},
["Spawn Hidden Creature - Event 002"] = {
377914,
386862,
},
["Heart in a Bottle"] = {
377915,
377978,
377981,
377982,
377983,
377984,
377985,
377986,
377987,
377988,
377989,
381803,
381804,
381805,
381806,
381807,
381808,
381809,
381810,
381811,
381812,
381813,
},
["Freezing Cone"] = {
377917,
},
["Centaur Hunt Hidden Creature Area Trigger 002"] = {
377918,
},
["Dragonriding Learner"] = {
377921,
},
["Beyond Infinity"] = {
377922,
},
["Lava Floes"] = {
377923,
},
["Carry Beaver Kit"] = {
377935,
},
["Dynamic Stretching"] = {
377938,
396756,
},
["Restorative Travels"] = {
377939,
396758,
},
["Yearning for the Sky"] = {
377940,
396760,
},
["Searching Through Bag (DNT)"] = {
377942,
377944,
456665,
456668,
},
["Puzzle Boundaries [DNT]"] = {
377946,
},
["Greater Healing Rapids"] = {
377947,
377950,
},
["Gulchak's Pointer"] = {
377953,
},
["Play Aggro Audio [DNT]"] = {
377958,
},
["Gulchak Move to Location Ping"] = {
377959,
},
["Split-Lens Specs"] = {
377960,
},
["Thrill Chaser"] = {
377964,
456087,
},
["Bloodfrenzy"] = {
377965,
},
["At Home Aloft"] = {
377967,
},
["Going Deep..."] = {
377971,
},
["Aman'thul Chest Shield [DNT]"] = {
377972,
},
["Drop Beaver Kit"] = {
377973,
},
["Anomalous Mote Glow [DNT]"] = {
377974,
},
["Remove Beaver Kit"] = {
377979,
},
["Mage Hunter's Fervor"] = {
377980,
378065,
},
["Storm Slash"] = {
377991,
392712,
1218087,
},
["Drop Injured Kit"] = {
377992,
},
["Deadly Winds"] = {
378003,
378011,
378103,
},
["Generosity"] = {
378006,
378008,
378009,
},
["Primal Fire"] = {
378012,
397336,
421402,
424162,
},
["Rallied to Victory (DNT)"] = {
378013,
},
["Poison Injection"] = {
378014,
393949,
},
["Fling Debris"] = {
378017,
378030,
378043,
},
["Gash Frenzy"] = {
378020,
378024,
378029,
393981,
454472,
},
["Consuming"] = {
378022,
381934,
1287897,
},
["Loaded Quiver"] = {
378023,
},
["Arcane Skip"] = {
378025,
},
["Azure Archives Flight Button - East (DNT)"] = {
378031,
},
["Oliver on the Shoulder [DNT]"] = {
378042,
},
["Nozdormu Orb Hold [DNT]"] = {
378049,
},
["Newsh Test"] = {
378051,
},
["Wyrm Ping (DNT)"] = {
378059,
},
["Arcane Hook"] = {
378061,
},
["Bathe in Flames"] = {
378066,
378067,
},
["Summon Detector (DNT)"] = {
378068,
378069,
},
["Family Reunion (DNT)"] = {
378070,
},
["Khadgar Rescue (DNT)"] = {
378072,
378073,
},
["Arcane Build Up"] = {
378074,
},
["Enfeeblement"] = {
378079,
378080,
},
["Primal Storm"] = {
378083,
386914,
417812,
},
["[DNT] Wind Elevator Visual"] = {
378086,
},
["Uplifting Winds"] = {
378087,
378088,
389035,
389044,
389045,
389046,
396013,
},
["Pocket Chocolate"] = {
378093,
},
["Crushing Atmosphere"] = {
378095,
378108,
385803,
385864,
386346,
},
["Kill Credit - Passion Q2/3 [DNT]"] = {
378096,
},
["Kill Credit - Passion Q3 [DNT]"] = {
378098,
},
["Newsh Test Two"] = {
378109,
},
["Frosty Leap"] = {
378112,
378113,
},
["Tarasek carrying boxes"] = {
378114,
},
["[DNT] Mucklings Arise - 2 - Summon"] = {
378119,
},
["Tidal Slam"] = {
378128,
378129,
455304,
},
["Rallied to Victory"] = {
378134,
378139,
},
["Fake Glide"] = {
378147,
},
["Check Supplying the Consortium Already Complete [DNT]"] = {
378148,
},
["Granite Shell"] = {
378149,
},
["Inferno Cloak"] = {
378150,
378162,
},
["Stolen Rocket Hop"] = {
378171,
383614,
383653,
383654,
383657,
383658,
},
["Primordial Fury"] = {
378193,
388845,
},
["Scattering Grain"] = {
378194,
},
["Making a Gift Bonus Reward Q2 [DNT]"] = {
378195,
},
["Golden Hour"] = {
378196,
378213,
},
["Marked for Butchery"] = {
378197,
378208,
378229,
378230,
378235,
},
["Perpetual Winter"] = {
378198,
},
["Summon Toddy (Main Entry)"] = {
378200,
},
["Summon Naleidea (Main Entry)"] = {
378201,
},
["Molten Explosion"] = {
378202,
},
["Ping Toddy Entry (Main)"] = {
378203,
},
["Ping Naleidea Entry (Main)"] = {
378204,
},
["Sharp Barbs"] = {
378205,
},
["Gold Rush"] = {
378206,
1225876,
},
["Kill Cleave"] = {
378207,
389448,
1250476,
},
["Training Expert"] = {
378209,
},
["Hunter's Prey"] = {
378210,
378215,
468219,
1220815,
},
["Gold Drop"] = {
378214,
378220,
378234,
378982,
},
["Follower Dismiss Ping [DNT]"] = {
378216,
},
["Toxified"] = {
378218,
378758,
433183,
},
["Molten Vulnerability"] = {
378221,
},
["Ch2Q1 Staff Received"] = {
378224,
},
["Elder Spirit's Aid"] = {
378225,
378228,
},
["Catering Test (DNT)"] = {
378227,
},
["Dathea autoattack SpellVisualKit"] = {
378231,
},
["Basran's Tenacity"] = {
378233,
378238,
398064,
},
["Summon Stephanie Turner [DNT]"] = {
378239,
},
["Tuskarr Fishing [DNT]"] = {
378240,
},
["Carry Sack [DNT]"] = {
378242,
399672,
},
["Cobra Senses"] = {
378244,
},
["Try Again"] = {
378247,
378248,
378251,
378395,
378396,
378398,
378452,
381458,
381487,
381488,
},
["Ping Naleidea Entry (Aspects)"] = {
378249,
},
["Summon Naleidea (Aspects)"] = {
378250,
},
["Has Orb [DNT]"] = {
378252,
},
["Lure Proto-dragon"] = {
378253,
},
["Luring Proto-dragon"] = {
378254,
378303,
378304,
378305,
},
["Spiteful Gaze"] = {
378262,
421965,
421968,
421974,
},
["Fixate Cleanup"] = {
378263,
},
["Making a Gift Bonus Reward Q3 [DNT]"] = {
378264,
},
["Raszageth Dissolve Aura"] = {
378267,
},
["[DNT] Magma Ball Invis Aura"] = {
378276,
},
["[DNT] Fire Wave Visuals"] = {
378284,
},
["Join Demon Creator's Spawn Group [DNT]"] = {
378288,
},
["Hunting Party 002 Aura"] = {
378289,
},
["Hunting Party 003 Aura"] = {
378290,
},
["Hunting Party 004 Aura"] = {
378291,
},
["Hunting Party 005 Aura"] = {
378292,
},
["Hunting Party 006 Aura"] = {
378293,
},
["Hunting Party 007 Aura"] = {
378294,
},
["Hunting Party 008 Aura"] = {
378295,
},
["Hunting Party 009 Aura"] = {
378296,
},
["Hunting Party 010 Aura"] = {
378297,
},
["Hunting Party 011 Aura"] = {
378298,
},
["Hunting Party 012 Aura"] = {
378299,
},
["Kill Credit: Captured ANY Proto-dragon [DNT]"] = {
378300,
},
["Ooey-Gooey Chocolate"] = {
378302,
},
["Sticky Lick"] = {
378307,
378309,
381908,
},
["Kirin Tor Air Defense (DNT)"] = {
378308,
},
["[DNT] Summon Magma Rock"] = {
378313,
378389,
},
["Savage Inspiration"] = {
378315,
},
["Tome-Wrought Rot"] = {
378391,
378393,
},
["Briny Ward"] = {
378394,
},
["Electric Ward"] = {
378400,
378403,
},
["Wintertide"] = {
378406,
},
["Dragonrider's Initiative"] = {
378409,
388673,
389959,
396957,
},
["Coated in Slime"] = {
378423,
379011,
410190,
410193,
462249,
},
["Uther's Counsel"] = {
378425,
},
["Corrosive Slime"] = {
378426,
},
["Third Watcher"] = {
378431,
},
["Unburdened Flight"] = {
378437,
},
["Scouring Flame"] = {
378438,
},
["Titan Door Beam 2"] = {
378439,
},
["Summon Massive Lunker"] = {
378440,
388965,
},
["Wild Instincts"] = {
378442,
424567,
},
["Obsidian Mettle"] = {
378444,
},
["Eject (DNT)"] = {
378447,
468719,
},
["Fractured Frost"] = {
378448,
},
["Facility Unlocked Credit"] = {
378450,
},
["Sundering Earth"] = {
378454,
455255,
455274,
},
["Inside Thomas's Vista [DNT]"] = {
378455,
},
["Worldbreaker's Boon"] = {
378461,
378462,
},
["Nullifying Shroud"] = {
378464,
383610,
383618,
1241352,
},
["[DNT] Eruption - Targetting"] = {
378598,
},
["Heavy Whiteout"] = {
378731,
378746,
378754,
},
["Titan Bolt"] = {
378733,
378735,
},
["Draconic Ritual"] = {
378734,
},
["Killer Command"] = {
378740,
},
["Lava Shark"] = {
378741,
391133,
},
["Summon Illusion Draconic Ritual [DNT]"] = {
378742,
378763,
},
["Accessing"] = {
378744,
409522,
},
["Dire Pack"] = {
378745,
378747,
},
["Cobra Sting"] = {
378750,
392296,
},
["Ping Toddy - Hall of Aspects Quest Complete"] = {
378752,
},
["Ferren Marcus's Fervor"] = {
378762,
},
["Killer Accuracy"] = {
378765,
},
["Focused Aim"] = {
378767,
391685,
},
["Improved Deathblow"] = {
378769,
},
["Quick Load"] = {
378771,
378772,
385646,
},
["Greater Purge"] = {
378773,
},
["Inundate"] = {
378776,
378777,
388882,
},
["Wrangle Proto-Drake"] = {
378778,
},
["Feverish Slash"] = {
378780,
378781,
},
["Crushing Stoneclaws"] = {
378787,
},
["Storm Strike"] = {
378792,
378793,
396844,
396846,
451453,
},
["Shadowrunner"] = {
378807,
},
["Ember Dash"] = {
378811,
},
["Elemental Disguise"] = {
378814,
378887,
},
["Magma Conflagration"] = {
378818,
},
["Explosive Concoction"] = {
378824,
378827,
378831,
},
["Elemental Eye"] = {
378830,
},
["Sever Magic"] = {
378832,
},
["Festering Bolt"] = {
378835,
392738,
392744,
},
["Fractured Rubble"] = {
378836,
378858,
378861,
378984,
387941,
387945,
387956,
387962,
388027,
388028,
388036,
388041,
388043,
392856,
392858,
392859,
392860,
392863,
392864,
392866,
392869,
392876,
397620,
397701,
},
["Emerald Presence"] = {
378837,
},
["Inferno's Blessing"] = {
378841,
410261,
410263,
410265,
},
["[DNT] Interact Corpse - Effects"] = {
378842,
},
["Focused Enmity"] = {
378845,
},
["Coldthirst"] = {
378848,
378849,
},
["Arcane Salvo"] = {
378850,
378851,
384452,
1216250,
1216253,
1242974,
1272965,
1293512,
1293513,
},
["Exit War Creche"] = {
378852,
},
["Chilling Strike"] = {
378873,
},
["Freeze Over"] = {
378886,
},
["Snap Freeze"] = {
378901,
378906,
},
["Sharpshooter"] = {
378907,
},
["Heavy Ammo"] = {
378910,
},
["Light Ammo"] = {
378913,
},
["Piercing Cold"] = {
378919,
},
["Arctic Piercing"] = {
378922,
},
["Summon Zephyr Guardian"] = {
378926,
},
["Lucid Dreaming"] = {
378935,
378959,
},
["Explosives Expert"] = {
378937,
},
["Quick Toss"] = {
378940,
},
["Sharp Edges"] = {
378948,
},
["Tactical Advantage"] = {
378951,
},
["Spear Focus"] = {
378953,
},
["Missed!"] = {
378954,
391407,
1263851,
},
["Killer Companion"] = {
378955,
},
["Generic - Quest Credit on Heal Proc 03 - Remove Aura"] = {
378960,
},
["Energetic Ally"] = {
378961,
},
["Deadly Duo"] = {
378962,
397568,
},
["Ohn'ahra's Gusts"] = {
378967,
388367,
},
["NPC Self Cast Channel:Setting the Defence Quest [DNS]"] = {
378969,
},
["Airborne Tumbling"] = {
378970,
},
["Generic - Quest Credit on Heal Proc 00 - Aura Applicator"] = {
378972,
},
["Bastion of Light"] = {
378974,
},
["Dracthyr Starting Experience - Stormwind Gate Scene [DNT]"] = {
378975,
},
["Main Console Barrier"] = {
378976,
},
["Hurricane Winds"] = {
378977,
378978,
},
["Splash [DNT]"] = {
378980,
418089,
},
["Final Conversation Credit"] = {
378981,
},
["Final Conversation Credit Delay"] = {
378985,
},
["Lycara's Teachings"] = {
378988,
378989,
378990,
378991,
378992,
},
["Fury of the Matriarch"] = {
378993,
},
["Deadly Rush"] = {
378995,
},
["Blackjack"] = {
379005,
394119,
},
["Strength of Conviction"] = {
379008,
},
["Console Arcane Bubble"] = {
379016,
},
["Create Spicy Centaur Recipe (DNT)"] = {
379030,
},
["Dragonspawn Casting on Console"] = {
379031,
},
["Vicious Howl"] = {
379033,
404898,
},
["Visage Form Override Aura [DNT]"] = {
379037,
},
["Arcane Manipulator channeling to console"] = {
379038,
},
["Faith in the Light"] = {
379041,
379043,
},
["Leeching Slash"] = {
379044,
},
["Splintering Cold"] = {
379049,
},
["Freezing Barrier"] = {
379052,
379080,
381590,
381591,
},
["Finely Aged Draconic Brew"] = {
379076,
},
["Restorative Ward"] = {
379134,
381246,
391915,
391916,
},
["Seal Empowerment"] = {
379256,
},
["[DNT] Create Tuesday Item - Tea Leaves"] = {
379377,
},
["Quickened Invocation"] = {
379391,
},
["[DNT] Create Thursday Item"] = {
379392,
},
["[DNT] Create Sunday Item + Summon"] = {
379393,
},
["Launched Thorns"] = {
379395,
379403,
379405,
379407,
},
["Thriving Thorns"] = {
379396,
379422,
},
["Ruins of Karnthar Anomaly Whimsical"] = {
379398,
},
["Watcher Log Interact Credit"] = {
379400,
},
["Throw Lava"] = {
379404,
379406,
379408,
379410,
381329,
394969,
394970,
394971,
394972,
394973,
},
["Decaying Fog"] = {
379409,
379425,
},
["Summon Volatile Infuser"] = {
379412,
396000,
},
["Empowered Greatstaff's Wrath"] = {
379413,
379419,
380483,
390711,
},
["Dragonriding: AdvFlyDown (+AdvFlyDownEnd) + Speed Aura [DNT]"] = {
379415,
},
["Empower Greatstaff"] = {
379417,
392194,
},
["Summon Toddy"] = {
379421,
},
["Awakened Presence"] = {
379423,
},
["Ruins of Karnthar Anomaly"] = {
379424,
},
["Pulverizing"] = {
379492,
},
["Gale Storm"] = {
379493,
380161,
380163,
},
["Protective Current"] = {
379494,
381675,
385538,
},
["Uktulut Bone Spear"] = {
379720,
},
["Summon Illusion Ritual [DNT]"] = {
379757,
},
["Cancel Tuskarr Spear Aura [DNT]"] = {
379787,
},
["Gnoll Daggers in Tuskarr Visual (DNT)"] = {
379890,
},
["[DNT] Fish Interact - Ping 1"] = {
379984,
},
["Potent Venom"] = {
379985,
380148,
395630,
1311516,
1311521,
1311524,
},
["[DNT] Channel Floating Scroll"] = {
379988,
},
["Hall of Aspects Attacker Ping 2"] = {
379989,
},
["Hall of Aspects Attacker Ping 3"] = {
379990,
},
["Hall of Aspects Attacker Ping 4"] = {
379991,
},
["Hall of Aspects Attacker Ping 5"] = {
379992,
},
["Hall of Aspects Ping Construct"] = {
379997,
},
["Permanent Feign Death (Stun, Untrackable, Immune, Dead)"] = {
379998,
},
["Rush of Haste"] = {
379999,
},
["Rush of Critical Strike"] = {
380014,
},
["Rush of Mastery"] = {
380015,
},
["Residual Gusts"] = {
380016,
385346,
},
["Rush of Versatility"] = {
380017,
},
["Sapped Haste"] = {
380038,
},
["Sapped Critical Strike"] = {
380061,
},
["Sapped Mastery"] = {
380083,
},
["Sapped Versatility"] = {
380115,
},
["Hall of Aspects Toddy"] = {
380149,
},
["Blue Dragon Battle (DNT)"] = {
380150,
},
["Subzero"] = {
380154,
},
["Kill Credit: Dummy Destroyed [DNT]"] = {
380155,
},
["Cancel Raid Rot"] = {
380156,
},
["Training Dummy Aura A [DNT]"] = {
380157,
},
["Training Dummy Aura B [DNT]"] = {
380158,
},
["Area Trigger: Staff [DNT]"] = {
380159,
},
["Training Dummy Aura D [DNT]"] = {
380160,
},
["Summon Massive Lunker (cap)"] = {
380168,
},
["Summon Lunker (Lava)"] = {
380169,
},
["Empowered Greatstaff of the Broodkeeper"] = {
380174,
380176,
380682,
381349,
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
["Crusader's Resolve"] = {
380188,
383843,
},
["Feasting Wyrm"] = {
380482,
},
["Rock Blast"] = {
380485,
380487,
380557,
381298,
383460,
383461,
383462,
386352,
386360,
386381,
389284,
389555,
397725,
1228449,
1228462,
1228473,
1229341,
1230365,
1230480,
},
["Deep Chill"] = {
380717,
381006,
381064,
391634,
},
["Channel: Cook Gorloc Eggs (Goblin Male) [DNT]"] = {
380751,
},
["FX Test Breath Channel [DNT]"] = {
380774,
},
["[DNT] Ping Baby"] = {
381236,
},
["Wack"] = {
381237,
},
["MAD WITH TREASURE!!!"] = {
381239,
},
["Cosmetic - Lunar Aura"] = {
381242,
},
["Hailstones"] = {
381244,
386118,
386120,
386131,
386134,
1247742,
},
["[DNT] MAD WITH TREASURE!!! - Periodic"] = {
381245,
},
["[DNT] Necromancer Cosmetic Aura"] = {
381247,
},
["Electric Scales"] = {
381249,
381250,
389202,
470712,
470715,
1251538,
1251541,
},
["Electric Lash"] = {
381251,
391585,
},
["[DND] Call for Boss"] = {
381252,
},
["Awakened Earth"] = {
381253,
381315,
381486,
382537,
382595,
382776,
382812,
382823,
387347,
395686,
397764,
397779,
},
["Electric Lash Lockout Aura"] = {
381254,
},
["Scroll of Sales"] = {
381258,
384486,
384487,
385197,
},
["I'm a Template Character"] = {
381259,
},
["Charge Location 001"] = {
381261,
},
["Artisan's Sign"] = {
381262,
381547,
},
["Charge Location 000"] = {
381263,
},
["Aerated Phial of Quick Hands"] = {
381264,
381270,
393665,
393689,
393692,
395802,
},
["Charge Location 002"] = {
381265,
},
["Charge Location 003"] = {
381267,
},
["Charge Location 004"] = {
381268,
},
["Charge Location 005"] = {
381269,
},
["Cancel Charge Auras"] = {
381271,
},
["Deathrip's Curled Claw"] = {
381274,
},
["RP Chat Bubble on Merithra"] = {
381279,
},
["Kid Alert (DNT)"] = {
381283,
},
["Cataloging"] = {
381284,
},
["Summon Kid"] = {
381287,
383320,
},
["Crab Shackle Chain Beam [DNT]"] = {
381295,
},
["Channel: Hold Lantern (Explorers, Uldaman) (Kul Tiran Female Only) [DNT]"] = {
381296,
},
["Oshigol Slap Aura"] = {
381297,
},
["[DNT] Carrying"] = {
381299,
},
["Feral Hide Drums"] = {
381301,
},
["Rampant Energy"] = {
381302,
381306,
384406,
397367,
},
["Giant Punch Knockback"] = {
381303,
},
["Waters of the Falls"] = {
381304,
381312,
},
["[DND] JZB Test Spell Channel"] = {
381309,
},
["[DNT] Channel: Read Floating Book (Dragon)"] = {
381314,
},
["[DND] JZB Test Spell Application Tracker"] = {
381316,
},
["Pitch Gnoll Tent"] = {
381318,
},
["Harness Energy"] = {
381319,
},
["Scanner Beam WORKING CHANNEL"] = {
381324,
},
["Weapons in Mammoth Visual (DNT)"] = {
381325,
},
["[DNT] Teleport to Seat of the Aspects"] = {
381326,
},
["Force Cast Punch"] = {
381327,
},
["[DND] Locked Out"] = {
381330,
},
["Infusing Core"] = {
381331,
381333,
381334,
381335,
},
["Remove lantern aura [DNT]"] = {
381336,
},
["[DNT] Channel Arcane"] = {
381337,
},
["Channel: A.F Kay Eat Cupcake [DNT]"] = {
381338,
},
["Catch Reveling Shimmerwings"] = {
381339,
},
["Shimmerwing Net"] = {
381340,
},
["Caster is channeling to console"] = {
381341,
},
["Lathos Zap Beam"] = {
381342,
},
["The Mask Removed"] = {
381343,
},
["Summon Ice Fishing Pool [DND]"] = {
381348,
},
["[DNT] Pushing Wind - Audio RTPC Aura"] = {
381350,
},
["[DNT] Pushing Wind - Cancel Audio Aura"] = {
381351,
},
["Dracthyr Starting Experience - Orgrimmar Gate Scene [DNT]"] = {
381355,
},
["Tail Whap"] = {
381357,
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
["Cancel Aura (DNT)"] = {
381374,
456482,
456672,
456888,
456949,
463809,
1239737,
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
["Decayed Senses"] = {
381379,
381387,
381694,
454471,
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
["Gossip conversation [DNT]"] = {
381390,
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
["Icy Barbs"] = {
381408,
},
["Training Dummy Aura C [DNT]"] = {
381409,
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
383141,
},
["Scanner Beam SPELL TRIGGER"] = {
381421,
},
["Generic Target Visual [DNT]"] = {
381422,
444832,
458405,
1262684,
},
["Breath Fire [DNT]"] = {
381425,
},
["Ipko Target Visual [DNT]"] = {
381426,
},
["Pillar of Flame Effect [DNT]"] = {
381428,
},
["Split Apart"] = {
381430,
},
["Start Quest (DNT)"] = {
381433,
381443,
},
["Debug - Print Caster and Target [DND]"] = {
381434,
},
["Chieftain holding Ipko [DNT]"] = {
381435,
},
["Scalding Strike"] = {
381438,
},
["[DNT] Teleport to Tyrhold"] = {
381445,
},
["Fishing (Chen Stormstout Pole + Ducky Bobber) [DNT]"] = {
381448,
},
["Aura: Zen Flight [DNT]"] = {
381449,
381456,
},
["Dragonspawn Cast While Moving, Blue [DNT]"] = {
381450,
},
["Principles of Soaring"] = {
381451,
},
["[DNT] Monday Item - Send Event"] = {
381452,
},
["[DNT]Whelpling Despawn"] = {
381453,
},
["10.0 Explorers - Ch1Q3 - No Quest to Give - Ping Naleidea to Leave"] = {
381457,
},
["Create Yusa's Hearty Stew Recipe (DNT)"] = {
381459,
},
["Hextrick"] = {
381463,
381466,
},
["Dragonspawn Pink Sunlasses  [DNT]"] = {
381465,
},
["Personal Spotlight [DNT]"] = {
381467,
},
["Grab Foal"] = {
381468,
},
["[DNT] Create Monday Item"] = {
381469,
},
["Hextrick Totem"] = {
381470,
},
["Erupting Spear Fragment"] = {
381471,
381475,
381484,
381586,
},
["[DNT] Ultimate Cover"] = {
381477,
},
["Dracthyr Reaction to Flight Ping [DNT]"] = {
381478,
},
["Dracthyr Reaction to Fire Breathing Ping [DNT]"] = {
381479,
},
["[DNT] Create Thursday Item - Summon Fish - 2"] = {
381480,
},
["[DNT] Create Thursday Item w/ Summon Spell"] = {
381481,
},
["Forgefire"] = {
381482,
},
["Raining"] = {
381489,
},
["Downgrading"] = {
381490,
381491,
381492,
381493,
388387,
443223,
443224,
443225,
443226,
445892,
},
["Waking Roar"] = {
381497,
381507,
381511,
},
["[DNT] Get Scale"] = {
381498,
},
["Playtest Teleport to Waking Shores"] = {
381499,
381510,
383007,
},
["Unlearn All Dragonriding"] = {
381500,
},
["Playtest Teleport to Ohn'ahran Plains"] = {
381505,
},
["Learn Dragonriding"] = {
381506,
381569,
381571,
},
["Playtest Teleport to Azure Span"] = {
381508,
},
["Playtest Teleport to Thaldraszus"] = {
381509,
},
["Stormslam"] = {
381512,
381513,
381514,
381515,
},
["Interrupting Cloudburst"] = {
381516,
},
["Roaring Firebreath"] = {
381525,
381526,
381969,
1312684,
},
["[DNT] Summon Spellwrought Snowman"] = {
381527,
381544,
},
["Telix the Stormhorn"] = {
381529,
},
["Kill Credit - Thomas Softheart [DNT]"] = {
381532,
},
["Heavy Impacts"] = {
381535,
381548,
},
["Frigid Mucus"] = {
381537,
381538,
},
["[DNT] Passive Arcane Pedestal Visual"] = {
381541,
},
["[DNT] Create Sunday Item - Summon Toad"] = {
381546,
},
["[DNT] Create Sunday Item"] = {
381551,
},
["Stick in Mouth (DNT)"] = {
381554,
},
["Temporary Elemental Vessel"] = {
381555,
381581,
381715,
381767,
},
["Focused Winds"] = {
381556,
},
["Summon Corrupted Wind Eagle"] = {
381557,
},
["Temporary Elemental Vessel Quest Credit"] = {
381561,
381718,
},
["Collecting Truffle"] = {
381563,
},
["[DNT] Enable Marked for Butchery"] = {
381565,
},
["[DNT] Enable Gash Frenzy"] = {
381566,
},
["[DNT] Enable Bladestorm"] = {
381567,
},
["[DNT] Enable Greater Healing Rapids"] = {
381568,
},
["Erode"] = {
381570,
},
["[DNT] 10FX Fire Beam -> STATE_OMNI"] = {
381572,
},
["[DNT] Passive Arcane Energy Visual"] = {
381573,
},
["Seismic Assault"] = {
381576,
381595,
388883,
},
["Rip Magic"] = {
381582,
},
["Flying Lightning Breath"] = {
381583,
},
["Kyrakka"] = {
381589,
382478,
382479,
382480,
382520,
382521,
382677,
398294,
398295,
398299,
},
["Thunderous Clap"] = {
381593,
},
["[DNT] Enable Ult"] = {
381594,
},
["Inferno Spit"] = {
381602,
381605,
381606,
381607,
381862,
381864,
382299,
384494,
1309548,
},
["Pocketwatch Acceleration"] = {
381609,
},
["[DND] Summon Quaking Spike"] = {
381611,
},
["Illidari Warglaive"] = {
381616,
},
["Thief's Versatility"] = {
381619,
},
["Improved Ambush"] = {
381620,
},
["Tight Spender"] = {
381621,
},
["Thrown Precision"] = {
381629,
},
["Improved Garrote"] = {
381632,
392401,
392403,
},
["[DNT] In Training Area"] = {
381633,
},
["Vicious Venoms"] = {
381634,
},
["Earthen Ritual"] = {
381635,
386923,
},
["[DNT] Backup Renewed Proto-Drake"] = {
381636,
},
["Lethal Dose"] = {
381640,
},
["Dragon Orb Tracker (DNT)"] = {
381643,
},
["Inner Radiance"] = {
381644,
386405,
450720,
},
["Chaotic State"] = {
381645,
},
["[DND] Elemental Artifact"] = {
381646,
381762,
},
["Planes Traveler"] = {
381647,
},
["[DND] Elemental Artifact Turn In"] = {
381648,
381717,
},
["Skytop Observatory"] = {
381651,
},
["Systemic Failure"] = {
381652,
},
["Elemental Rune"] = {
381656,
},
["Temporal Deceleration"] = {
381660,
382801,
383726,
396211,
1230569,
},
["Cosmetic - Holding a Log"] = {
381661,
},
["Candescent Tempest"] = {
381662,
381663,
381670,
},
["Amplifying Poison"] = {
381664,
383414,
394328,
},
["Cosmetic - Holding a Large Stick"] = {
381665,
},
["Focused Insight"] = {
381666,
381668,
},
["[DND] Elemental Artifact Interact"] = {
381671,
381763,
396926,
396931,
},
["Go with the Flow"] = {
381678,
},
["Carrying Unstable Energy"] = {
381680,
},
["End Prey"] = {
381681,
},
["Flipping"] = {
381682,
},
["Swift Stab"] = {
381683,
381692,
},
["Brimming with Life"] = {
381684,
381689,
},
["Living Whirl"] = {
381685,
381701,
384327,
384331,
396075,
},
["Unstable Gusts"] = {
381688,
381980,
388557,
388562,
398331,
398335,
},
["Tempest Defense"] = {
381690,
},
["Power Overwhelming!"] = {
381691,
},
["Stabilized Arcane Energy"] = {
381695,
383491,
},
["Event Timer [DNT]"] = {
381696,
},
["10.0 Explorers - Ch1Q4 - Ping Naleidea to Leave"] = {
381697,
},
["Forgestorm Ignited"] = {
381699,
381700,
},
["Earth to Fire Jump Pad Beam"] = {
381702,
},
["10.0 Explorers - Ch1Q5 - Ping Naleidea to Leave"] = {
381703,
},
["Mutated Magmammoth Scale"] = {
381705,
381727,
},
["Cosmetic - Sleep Zzz - Very Small Zs"] = {
381710,
},
["Scare Swoglets"] = {
381711,
},
["Dragon Orb Tracker 2H (DNT)"] = {
381712,
},
["Eject Swogglets"] = {
381713,
},
["Cool Hat"] = {
381716,
381719,
},
["[DNT] Vision of the Past"] = {
381722,
389172,
403792,
403960,
408613,
411387,
},
["Loot Supplies - No Spawn (DNT)"] = {
381723,
},
["[DNT] Summon Rift - 1a - Timelings"] = {
381728,
},
["[DNT] Summon Rift - 1b - Timeling + Quillboar"] = {
381730,
},
["[DNT] Summon Rift - 3a - Corgi"] = {
381733,
},
["Ancestral Protector's Stone"] = {
381734,
},
["[DNT] Summon Rift - Exit"] = {
381735,
},
["Whelps on Strings"] = {
381736,
},
["[DNT] Summon Rift - 2a - Raptor"] = {
381739,
},
["[DNT] Summon Rift - 4a - Murloc"] = {
381744,
},
["Primordial Bond"] = {
381755,
1279819,
},
["Mutated Tentacle Slam"] = {
381760,
},
["Curse of Permafrost"] = {
381765,
},
["Spoils of Neltharus"] = {
381766,
381768,
381954,
381955,
381956,
381957,
},
["Fortitude of the Kalu'ak"] = {
381769,
},
["[DND] Summon Eruption"] = {
381771,
},
["Flux Melting"] = {
381776,
381777,
},
["Flames of the Firelord"] = {
381784,
},
["Further Beyond"] = {
381787,
},
["Earth Missile"] = {
381791,
},
["Fire to Earth Jump Charge"] = {
381792,
},
["Titan Jump Pad Immunities"] = {
381793,
},
["Clear Titan Jump Pad Immunities"] = {
381794,
},
["Titan Jump Pad Visual"] = {
381795,
},
["Earth to Fire Jump Charge"] = {
381796,
},
["Zoldyck Recipe"] = {
381798,
},
["Dragon-Tempered Blades"] = {
381801,
},
["Indiscriminate Carnage"] = {
381802,
385747,
385754,
},
["[DNT] Dragon Glyph"] = {
381814,
},
["Decay Totem"] = {
381821,
382066,
},
["Raszageth Debug - Kill Elementals"] = {
381829,
},
["[DNT] Summon Rift - 2b - Raptor + Timeling"] = {
381831,
},
["[DNT] Summon Rift - 3b - Timelings + Corgi"] = {
381832,
},
["[DNT] Summon Rift - 4b - Timelings + Murloc"] = {
381833,
},
["Sudden Strength"] = {
381836,
},
["Earth Detonation"] = {
381837,
394730,
394731,
},
["[DND] Quest Tracking Data Storage"] = {
381841,
},
["Ice Burrow [DNT]"] = {
381842,
},
["Ping Naleidea Escape"] = {
381844,
},
["Audacity"] = {
381845,
386270,
},
["Fan the Hammer"] = {
381846,
},
["Finished Prototype Regal Barding"] = {
381848,
},
["Finished Prototype Explorer's Barding"] = {
381849,
},
["[DNT] Wiggly Plant Pully Thing Pull Complete"] = {
381851,
},
["Traversing..."] = {
381853,
381854,
381855,
385795,
385796,
385797,
385798,
385799,
385800,
},
["Murglasses"] = {
381856,
},
["Energy Collector"] = {
381858,
},
["Honorary Dryad"] = {
381859,
},
["[DNT]Summon Whelpling"] = {
381861,
381904,
381905,
381906,
381907,
},
["Ravenous Windstorm"] = {
381863,
},
["Flaming Embers"] = {
381866,
381868,
384773,
1312669,
},
["[DNT] Pulling Wiggly Plant Pully Thing - Beam"] = {
381869,
},
["Skyrider's Cultivation"] = {
381870,
},
["Skyrider's Hunt"] = {
381871,
},
["Second Seat"] = {
381873,
},
["[DND] Stolen Supplies Target"] = {
381875,
},
["[DNT] Talk to Thomas - Wonders of the World"] = {
381876,
},
["Combat Stamina"] = {
381877,
},
["Deft Maneuvers"] = {
381878,
},
["Loss of Inhibition"] = {
381879,
},
["[DND] Reclaimed Supplies"] = {
381880,
},
["[DNT] NPC Beam - 2 - UI Override Button"] = {
381886,
},
["[DNT] NPC Beam - 1 - Area Trigger"] = {
381889,
},
["[DNT] Photography Mode - Anim 1"] = {
381890,
},
["[DNT] Photography Mode"] = {
381891,
},
["Rotten Pouch"] = {
381893,
},
["Ruined Wagon [DNT]"] = {
381896,
},
["Blaster Ping (DNT)"] = {
381897,
},
["Happy!"] = {
381899,
},
["Biscuit Giver"] = {
381902,
},
["Caught by Ravenous Windstorm"] = {
381909,
},
["[DNT] Rira Energy Controller"] = {
381910,
},
["TDY Test Spell (DNT)"] = {
381912,
},
["Prevent Kick (DNT)"] = {
381917,
},
["Holding Umbrella [DNT]"] = {
381919,
},
["Mote Disappears [DNT]"] = {
381920,
381963,
},
["Ouroboros"] = {
381921,
387350,
},
["Temporal Artificer"] = {
381922,
},
["Zapthrottle Soul Inhaler"] = {
381924,
387246,
403879,
},
["Create Air Soul (DNT)"] = {
381925,
},
["Create Earth Soul (DNT)"] = {
381926,
},
["Create Fire Soul (DNT)"] = {
381927,
},
["Create Frost Soul (DNT)"] = {
381928,
},
["Magma Chamber"] = {
381932,
381933,
},
["Flash of Lightning"] = {
381936,
},
["[DNT] Ping Celormu 1"] = {
381942,
},
["[DNT] Ping Celormu 2"] = {
381943,
},
["[DNT] Ping Celormu 3"] = {
381944,
},
["Ley Sick"] = {
381947,
385973,
},
["[DNT] NPC Beam - 3 - Cancel Auras"] = {
381948,
},
["[DNT] TEST Pose Anim Kits"] = {
381961,
},
["[DNT] Teleport to Titan Door"] = {
381970,
},
["Defeated [DNT]"] = {
381972,
},
["Channel: Sandstorm [DNT]"] = {
381975,
},
["Perched Sideways on Tree (DNT)"] = {
381976,
},
["Manifest Evil Presence"] = {
381977,
},
["[DNT] Dragonspawn Casting - Crate Hold"] = {
381979,
384599,
},
["[DNT] Path Marker"] = {
381981,
383148,
388096,
398923,
},
["In Range of Dragonspawn Yelling [DNT]"] = {
381983,
},
["10.0 Explorers - Ch1 - Naleidea Offers Next Steps and then Leaves"] = {
381984,
},
["Precise Cuts"] = {
381985,
},
["Alchemical Breakthrough Bonus Potions (DNT)"] = {
381986,
},
["Alchemical Breakthrough Bonus Phials (DNT)"] = {
381987,
},
["Swift Slasher"] = {
381988,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
