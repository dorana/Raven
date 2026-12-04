local _, database = ...
if database.expansion ~= "Midnight" or database.spellDataLoaded then return end

local spells = {
["Carrying Spore"] = {
325247,
},
["Shadowlands Prospecting"] = {
325248,
},
["Dig Impact"] = {
325250,
},
["Sin of Pride"] = {
325251,
},
["Beacon of Pride"] = {
325252,
},
["Ping Emeni Stitchyard"] = {
325253,
},
["Iron Spikes"] = {
325254,
325257,
325260,
325261,
325262,
351867,
351872,
},
["Prideful Rejuvenation"] = {
325255,
},
["Snaring Blast"] = {
325256,
},
["Master of Death"] = {
325258,
325274,
325279,
325281,
325288,
334913,
345676,
408375,
},
["Burning Lust"] = {
325263,
325265,
},
["Seize the Moment"] = {
325264,
394745,
},
["Let 'er Rip!"] = {
325266,
},
["Devoted Wrath"] = {
325272,
},
["250 Stygia"] = {
325275,
},
["Sedentary Might"] = {
325276,
},
["Slothful Celerity"] = {
325282,
},
["Ascended Blast"] = {
325283,
325315,
},
["Construct Body: \"Chordy\""] = {
325284,
},
["Power Bar"] = {
325285,
},
["[DNT] Energize Missile"] = {
325286,
},
["Decimating Bolt"] = {
325289,
325299,
327059,
327070,
327072,
335942,
386696,
386698,
386699,
386704,
386705,
},
["[DNT] Ping: Jaina Found"] = {
325290,
},
["Fervent Devotion"] = {
325291,
},
["[DNT] Energize Medium"] = {
325292,
},
["[DNT] Event: DKs Advance to Calcis"] = {
325293,
},
["Kill Credit: Alexandros Area Secured"] = {
325295,
},
["Summon Warlord Breka (DNT)"] = {
325301,
325302,
},
["Maw Choice"] = {
325310,
},
["Tethering Shot"] = {
325312,
325336,
325362,
325369,
325425,
327806,
345045,
},
["Activate Elite Rune"] = {
325313,
325317,
},
["Hasty Motion"] = {
325316,
},
["3 Freed Souls"] = {
325318,
},
["Sin of Envy"] = {
325320,
},
["Envious Miasma"] = {
325322,
},
["[DNT] Scene - Kyrian Ambush"] = {
325323,
},
["Ascended Eruption"] = {
325326,
347625,
},
["Covetous Heal"] = {
325327,
},
["9.0 Jewelcrafting - Gem Counter (DNT)"] = {
325328,
},
["9.0 Jewelcrafting - Cut Blue Gem (DNT)"] = {
325329,
},
["Fae Rings"] = {
325330,
},
["Close Anima Container"] = {
325332,
},
["Maldraxxus Dissolve In"] = {
325334,
},
["Straddling Jewel Doublet - Aura (DNT)"] = {
325335,
},
["Spawn Impact"] = {
325337,
1221950,
},
["Energize Medium"] = {
325339,
},
["Energize Missile"] = {
325340,
},
["Energize Force Cast"] = {
325342,
},
["[DNT] Heirmir Moves to Forge"] = {
325343,
},
["Torghast - Elite Rune Boss Aura"] = {
325344,
},
["Re-sizer Overcharged"] = {
325347,
325348,
},
["Hungering Envy"] = {
325349,
},
["Destructive Fragments"] = {
325350,
325351,
325357,
},
["Incantation"] = {
325352,
328776,
},
["Glyph of Destruction Bullet Immunity"] = {
325353,
},
["Mawsworn Lance"] = {
325355,
325423,
325604,
331241,
335027,
335063,
335064,
352195,
353406,
},
["[DNT] Placeholder RTC - Week 7"] = {
325358,
},
["Rite of Supremacy"] = {
325360,
325371,
325390,
325723,
325724,
325791,
327440,
},
["Re-sizer Blast"] = {
325364,
},
["Re-Sizer Blast (DNT)"] = {
325365,
},
["Combo Points"] = {
325367,
},
["Re-sizer Slaughter (DNT)"] = {
325368,
},
["Mograine Carry"] = {
325370,
326631,
},
["Energy Regeneration Rate"] = {
325372,
},
["[DNT] Test Sound Anima Bastion Forsworn Bolt"] = {
325373,
},
["[DNT] Test Sound Anima Bastion Forsworn Channel Beam"] = {
325375,
},
["Consume Combo Point"] = {
325376,
},
["[DNT] Placeholder RTC : Ossium Horror Spawn"] = {
325377,
333529,
347266,
},
["Restorative Grace"] = {
325378,
},
["Expose Desires"] = {
325379,
325914,
325915,
326256,
331911,
331968,
331969,
331970,
339529,
341621,
},
["Warped Desires"] = {
325382,
339528,
},
["Choice"] = {
325383,
325409,
325410,
422092,
422101,
428561,
442306,
449861,
463366,
1228224,
1267127,
1299491,
1299492,
},
["Change of Heart"] = {
325384,
340452,
340569,
},
["Burden of Rage"] = {
325385,
},
["Kill Credit - Construct Parts"] = {
325387,
},
["Covered in Spriggans"] = {
325388,
},
["Cancel 1 Stack Covered in Spriggans"] = {
325389,
},
["Extra Action Button"] = {
325391,
336664,
},
["No More Spriggans On Me"] = {
325392,
},
["Temp Objective Check (DNT)"] = {
325394,
},
["Weave Shadowclones"] = {
325396,
},
["Tethering Shot Stacking Slow"] = {
325397,
},
["Open Door + Reset All [DNT]"] = {
325398,
},
["Hyperlight Spark"] = {
325399,
350796,
355922,
},
["Selected Outland"] = {
325400,
},
["Rough Landing (DNT)"] = {
325401,
},
["[DNT] Validated Conversation Begin"] = {
325402,
},
["[DNT] Calcis Teleport"] = {
325403,
325405,
325411,
325412,
},
["Charged Runeblade"] = {
325404,
335589,
352724,
352725,
},
["[DNT] Bootus Conversation"] = {
325414,
},
["Shadowlands Soul - Anim Replacements [DNT]"] = {
325416,
},
["Draining Strike"] = {
325419,
},
["Anima Void"] = {
325420,
},
["Reabsorb Anima"] = {
325424,
325433,
344840,
},
["Summon Grimaxe"] = {
325428,
325429,
},
["Flight With Kynthia"] = {
325431,
},
["[DNT] Body Burst"] = {
325432,
},
["[DNT] In Range"] = {
325434,
},
["[DNT] Out of Range"] = {
325435,
334303,
},
["[DNT] Range Trigger"] = {
325436,
334304,
},
["Toss Treat"] = {
325438,
},
["[DNT] Summon Jaina"] = {
325439,
326478,
326479,
327512,
},
["Vanquishing Strike"] = {
325440,
},
["Spawn FX"] = {
325441,
327231,
328335,
328599,
336544,
336548,
336557,
339293,
},
["Vanquished"] = {
325442,
},
["Incubation Complete"] = {
325445,
},
["Initial Warrior"] = {
325446,
},
["[DNT] Goo Pool"] = {
325449,
},
["Construct Body: \"Roseboil\""] = {
325451,
},
["Construct Body: \"Marz\""] = {
325452,
},
["Construct Body: \"Flytrap\""] = {
325453,
},
["Construct Body: \"Atticus\""] = {
325454,
},
["Summon Hand of Courage"] = {
325455,
},
["Construct Body: \"Miru\""] = {
325458,
},
["Covered in Goo"] = {
325460,
},
["Teleport: Pridefall Hamlet"] = {
325462,
},
["Kyrian Clones"] = {
325463,
},
["Cosmetic - Kneel With Plate (Meats, Long Plate) (Dredger)"] = {
325466,
},
["Gorging"] = {
325470,
},
["[DNT] Riding Necropolis"] = {
325471,
},
["[DNT] Summon Thrall"] = {
325472,
326488,
326491,
327517,
},
["[DNT] Calcis Escort"] = {
325473,
},
["Stoneguard's Bulwark"] = {
325474,
},
["[DNT] Event: Calcis Ambush 01"] = {
325475,
},
["9.0 Jewelcrafting - Cut Green Gem (DNT)"] = {
325480,
},
["9.0 Jewelcrafting - Cut Orange Gem (DNT)"] = {
325481,
},
["9.0 Jewelcrafting - Cut Purple Gem (DNT)"] = {
325482,
},
["9.0 Jewelcrafting - Cut Red Gem (DNT)"] = {
325483,
},
["9.0 Jewelcrafting - Cut Yellow Gem (DNT)"] = {
325484,
},
["Crucible of Souls"] = {
325487,
},
["Summon: Devourer Mite"] = {
325488,
325603,
345885,
345951,
},
["[DNT] Summon DK 01"] = {
325489,
},
["[DNT] Summon DK 02"] = {
325490,
},
["Conversation - Blightbone Entrance"] = {
325491,
},
["[DNT] Summon DK 03"] = {
325493,
327564,
},
["[DNT] Summon DK 04"] = {
325494,
327566,
},
["[DNT] Summon DK 05"] = {
325495,
327567,
},
["Unleash Burdens"] = {
325498,
325504,
325516,
336572,
},
["[DNT] Extractor FX"] = {
325499,
},
["[DNT] Extractor FX 02"] = {
325500,
},
["TEST - Experience Bonus +5%"] = {
325505,
},
["Concussive Smash"] = {
325506,
341308,
341471,
341472,
427382,
464876,
474223,
},
["[DNT] Summon DK 06"] = {
325508,
327568,
},
["Halkias's Anima"] = {
325509,
},
["[DNT] Summon DK 07"] = {
325510,
327569,
},
["[DNT] Summon DK 08"] = {
325511,
},
["[DNT] Mikanikos Rune Display"] = {
325515,
},
["[DNT] Summon DK 09"] = {
325517,
},
["[DNT] Summon DK 10"] = {
325518,
},
["[DNT] Summon DK 11"] = {
325520,
},
["[DNT] Summon DK 12"] = {
325521,
},
["Deadly Thrust"] = {
325523,
},
["[DNT] Phase Exclusion"] = {
325525,
329824,
1327647,
},
["Plague Carrier"] = {
325527,
325548,
1313767,
},
["Joint Burden"] = {
325528,
},
["Selected Pandaria"] = {
325530,
},
["[DNT] Event: Calcis Ambush 02"] = {
325532,
},
["[PH] Extractor Shenanigans"] = {
325533,
325540,
},
["Selected Draenor"] = {
325534,
},
["Selected Cataclysm"] = {
325537,
},
["Twisted Visions"] = {
325538,
},
["Selected Legion"] = {
325539,
},
["Anima Shroud"] = {
325541,
325542,
343948,
348736,
350924,
350926,
350932,
},
["Unleash Burden"] = {
325544,
327133,
},
["Shadowsilk Bulwark"] = {
325545,
},
["[DNT] Event: Calcis Ambush 03"] = {
325546,
},
["Venomblades"] = {
325550,
325551,
331742,
},
["Cytotoxic Slash"] = {
325552,
333434,
333437,
333438,
},
["See Summons [DNT]"] = {
325555,
},
["Phased [DNT]"] = {
325559,
342265,
},
["Don't See Summons [DNT]"] = {
325561,
},
["9.0 Carry Ballista Ammo"] = {
325562,
326019,
},
["Undying Will"] = {
325563,
325564,
325565,
325568,
325569,
325570,
325572,
326744,
},
["Interact  (Summon Saddle Ready Tauralus)"] = {
325573,
},
["Winter Queen's Blessing"] = {
325582,
326599,
},
["Await the Queen's Blessing"] = {
325583,
},
["Receiving Blessing"] = {
325584,
},
["Blessed by the Winter Queen"] = {
325585,
},
["Bwonsamdi's Fury"] = {
325587,
327891,
330101,
334663,
},
["Summon: Dredger Threats"] = {
325588,
345906,
345954,
},
["Choppin'"] = {
325589,
},
["Scornful Blast"] = {
325590,
},
["Faithful Javelins"] = {
325591,
327132,
},
["Fragments of Shadow"] = {
325593,
325596,
325611,
327125,
335307,
},
["Anima Burn"] = {
325595,
},
["Traverse to the Heart of the Forest"] = {
325602,
},
["Echoing Smash"] = {
325605,
325632,
},
["Traverse to Crumbled Ridge"] = {
325607,
},
["Extract Memory"] = {
325609,
},
["[DNT] Mirror Channel"] = {
325610,
325978,
},
["Traverse to Stillglade"] = {
325614,
345302,
},
["Traverse to the Banks of Life"] = {
325616,
},
["Traverse to Eventide Grove"] = {
325617,
},
["Traverse to Gormhive"] = {
325618,
},
["Traverse to Tirna Scithe"] = {
325619,
},
["Traverse to Elder Stand"] = {
325620,
},
["Traverse to Forest's Edge"] = {
325621,
},
["[DNT] Ping: DKs Run"] = {
325622,
},
["Cypher of Relocation"] = {
325624,
325848,
334775,
},
["Traverse to the Unknown"] = {
325626,
325627,
325628,
325629,
325657,
325658,
325660,
325663,
336475,
336480,
343559,
343573,
},
["[DNT] Lysonia Transform"] = {
325630,
332728,
},
["Ping Dead Kyrian"] = {
325633,
344151,
},
["Crystal FX"] = {
325638,
},
["Within the Ring"] = {
325641,
325668,
325669,
325670,
325671,
325672,
325674,
325675,
325676,
325677,
325678,
325679,
325680,
325681,
325682,
325683,
325685,
325686,
325688,
355203,
},
["[DNT] Janet Transform"] = {
325643,
},
["[DNT] Summon DK A"] = {
325646,
325648,
},
["Cosmic Collapse"] = {
325647,
325691,
1234261,
1234263,
1234264,
1234265,
1234269,
1234270,
1234271,
1234273,
1247002,
},
["[DNT] Summon DK B"] = {
325649,
325652,
},
["Conversation - Blightbone Exit"] = {
325650,
},
["Archonic Resonator"] = {
325651,
325653,
325656,
},
["Conversation - Amarth Approach"] = {
325654,
},
["Summon Infuser"] = {
325655,
},
["Sundered Soul"] = {
325661,
},
["Conversation - Amarth/Xandria Encounter"] = {
325664,
},
["Conversation - Amarth Death"] = {
325666,
},
["Conversation - Zolramus Entrance"] = {
325667,
},
["Cosmetic Sin Removal"] = {
325689,
},
["Conversation - Nalthor Intro"] = {
325690,
},
["Silk Webs"] = {
325692,
},
["Shadowlands - Ambient Sound State - Core"] = {
325693,
},
["Shadowlands - Ambient Sound State - Override Positive"] = {
325695,
},
["Call to Chaos"] = {
325696,
325698,
325706,
403382,
408487,
},
["Collect Sins"] = {
325700,
},
["[DNT] Summon Flight"] = {
325703,
325712,
},
["Gather Silk Shooter"] = {
325707,
},
["Absorb Sin"] = {
325708,
325715,
},
["Shadowlands - Ambient Sound State - Override Negative"] = {
325709,
},
["Shadowlands - Ambient Sound State - Nearby Threat"] = {
325710,
},
["[DNT] Drop Combat"] = {
325711,
325746,
},
["Lingering Anima"] = {
325713,
325718,
332669,
339553,
339554,
342281,
},
["Unfettered Evil"] = {
325717,
325750,
325754,
},
["Add Combo Point"] = {
325720,
},
["Soothe Silkstrider"] = {
325722,
326008,
},
["Cosmic Artifice"] = {
325725,
},
["Anima Conflux"] = {
325726,
337263,
},
["Adaptive Swarm"] = {
325727,
325733,
325748,
335935,
391888,
391889,
391891,
440342,
446701,
},
["Boneshard Grenade"] = {
325728,
},
["All Crystals Drained"] = {
325729,
},
["[DNT] Summon Mikanikos"] = {
325730,
},
["Herne's Eyepatch"] = {
325734,
},
["Anima Barrier"] = {
325735,
331021,
},
["[DNT] Anima Shield"] = {
325736,
},
["Active Wildseed Pod"] = {
325739,
},
["[RP ONLY] Cosmetic Transform: Revendreth Statues"] = {
325741,
},
["Maldraxxus Seed"] = {
325743,
},
["Give Silk"] = {
325744,
326098,
},
["Carry Tray"] = {
325745,
325824,
325825,
},
["Faction Check (DNT)"] = {
325749,
},
["Summon Mithdran + Stalker (DNT)"] = {
325751,
325753,
},
["Light Params: Skoldus Hall"] = {
325755,
},
["Teleport: The Eternal Terrace"] = {
325756,
},
["Light Params: Fracture Chambers"] = {
325759,
},
["Light Params: Soulforges"] = {
325760,
},
["Light Params: Coldheart Interstitia"] = {
325761,
},
["Light Params: Mort'regar"] = {
325762,
},
["Light Params: The Upper Reaches"] = {
325766,
},
["Bottled Anima"] = {
325768,
325769,
325774,
325917,
326257,
329620,
331975,
331976,
331977,
331980,
339075,
339555,
339556,
339557,
342280,
},
["Approach [DNT]"] = {
325770,
},
["[DNT] Ping Mikanikos - Cache 01"] = {
325771,
},
["[DNT] Ping Mikanikos - Cache 02"] = {
325772,
},
["Start Oribos Intro Quests"] = {
325773,
},
["Push Oribos Intro Quest"] = {
325775,
},
["Army of the Darkness Insignia"] = {
325776,
},
["Teleport: Halls of Atonement"] = {
325777,
348534,
},
["Teleport: The Banewood"] = {
325778,
},
["Crystal Missiles"] = {
325779,
},
["Teleport: Dominance Keep"] = {
325780,
},
["Teleport: Feeders' Thicket"] = {
325781,
},
["[DNT] Ping Steward"] = {
325785,
1270496,
},
["Leave Offering"] = {
325786,
},
["Glory"] = {
325787,
326068,
353577,
364934,
},
["Surging Doubt"] = {
325790,
},
["Forged through Honor"] = {
325792,
325794,
325795,
325796,
341517,
341518,
347579,
349965,
349966,
349967,
349968,
349969,
349970,
349971,
354537,
354595,
354596,
354599,
354604,
354606,
354608,
372875,
372876,
372877,
372878,
372879,
372880,
372881,
},
["Phial of Light"] = {
325800,
},
["Phial of Pain"] = {
325801,
},
["Unbound Cosmos"] = {
325807,
},
["Toxic Cloud"] = {
325811,
455885,
455891,
},
["Silk Harvesting"] = {
325813,
325843,
},
["Summon Tamable Pet (DNT)"] = {
325816,
325817,
},
["[DNT] Cosmetic Spawn State Dead"] = {
325819,
344800,
387851,
398936,
413591,
421412,
421906,
421907,
463462,
},
["Silkstrider Spinning"] = {
325822,
},
["[DNT] Kill Credit: Gain Entry"] = {
325826,
},
["List Maker"] = {
325828,
},
["Necrotic Might"] = {
325829,
325832,
},
["Bottomless Chalice"] = {
325830,
325865,
},
["On The List"] = {
325837,
},
["Dissolving Bolt"] = {
325844,
},
["Revendreth Seed"] = {
325845,
},
["Compounding Sins"] = {
325846,
},
["Weight of Sin"] = {
325851,
},
["List Marker Ping"] = {
325853,
},
["Bone Tornado"] = {
325854,
},
["Caustic Orb"] = {
325855,
325858,
325921,
325927,
325960,
},
["Race Check for Critter (DNT)"] = {
325857,
325945,
},
["Replicated Anima"] = {
325859,
},
["Send Gossip Event"] = {
325864,
326300,
336505,
},
["Consume Sin"] = {
325866,
326838,
326840,
},
["Parliament Stone"] = {
325867,
325870,
},
["[DNT] Cosmetic Spawn State HandsClosed"] = {
325871,
},
["Curse of Obliteration"] = {
325872,
325879,
},
["Cell Chain Pull"] = {
325874,
329129,
},
["Mark of Obliteration"] = {
325876,
},
["Drain Corpse"] = {
325880,
},
["Anguished Cries"] = {
325881,
325885,
326038,
326042,
},
["Thanikos Flies Off"] = {
325884,
},
["Ancient Aftershock"] = {
325886,
326062,
326076,
326083,
337446,
343607,
343626,
},
["Strigidium"] = {
325887,
},
["Maldraxxian Might"] = {
325888,
325889,
},
["Darksight Orbs"] = {
325890,
},
["Consumed Sin"] = {
325891,
},
["Flag Anima Service [DNT]"] = {
325894,
},
["Anima Pending [DNT]"] = {
325895,
},
["Anima Reward [DNT]"] = {
325896,
},
["Flag Souls Service [DNT]"] = {
325902,
},
["Souls Pending [DNT]"] = {
325903,
},
["Souls Reward [DNT]"] = {
325904,
},
["[DNT] Ping: Calcis Ambush 01"] = {
325905,
},
["[DNT] Ping: Calcis Ambush 02"] = {
325906,
},
["[DNT] Ping: Calcis Ambush 03"] = {
325907,
},
["Shared Cognition"] = {
325908,
325936,
},
["Desensitized"] = {
325910,
},
["Mograine is Near"] = {
325911,
},
["Trigger Fighting [DNT]"] = {
325918,
},
["Trigger Healing [DNT]"] = {
325919,
},
["Trigger Buffing [DNT]"] = {
325920,
},
["Concentrated Anima"] = {
325922,
325923,
326258,
331588,
331589,
331590,
332664,
332665,
332674,
332675,
332676,
342321,
},
["Sins of the Past"] = {
325924,
325925,
326036,
326040,
326259,
332494,
332495,
332496,
339609,
339610,
342308,
},
["Summon Colossus Vehicle"] = {
325930,
},
["Unmitigated Hubris"] = {
325932,
331935,
},
["Countdown to Spriggans"] = {
325944,
325951,
},
["Throw Slime"] = {
325946,
325947,
},
["Teleport to Arena"] = {
325949,
325950,
334133,
334134,
351893,
357627,
},
["Picked Up Orb Cosmetics"] = {
325954,
},
["Collect Memory"] = {
325955,
},
["[DNT] AOE Kill Credit"] = {
325956,
},
["Force Exit Vehicle"] = {
325957,
},
["Shadowed Scout"] = {
325958,
},
["Summon Thanikos"] = {
325962,
},
["Dimitri's Ritual"] = {
325963,
},
["Maw Jump to Ve'nari"] = {
325968,
325969,
},
["[DNT] Dummy Missile"] = {
325970,
325991,
327171,
1224490,
1224520,
1224522,
},
["Anima Disabled [DNT]"] = {
325971,
},
["Souls Disabled [DNT]"] = {
325972,
},
["Fighting Disabled [DNT]"] = {
325973,
},
["Healing Disabled [DNT]"] = {
325974,
},
["Venomlings"] = {
325975,
325977,
},
["Buffing Disabled [DNT]"] = {
325976,
},
["Ritual Death"] = {
325982,
},
["Teleport to Arbiter's Room"] = {
325986,
},
["Blocker Aura: Lord Chamberlain Talking Head [DNT]"] = {
325987,
},
["Carrying Gertie Jr."] = {
325989,
325996,
},
["Cancel Carrying Gertie. Jr"] = {
325990,
325997,
},
["Ready Joust"] = {
325992,
330687,
330689,
},
["Anima Received"] = {
325995,
},
["March of the Penitent"] = {
325999,
328117,
328122,
328222,
328264,
328274,
328276,
328277,
},
["Laying Low"] = {
326002,
},
["Corpse Beam"] = {
326004,
326006,
326025,
},
["Indignation"] = {
326005,
332724,
332734,
332746,
332749,
},
["Wooden Helm"] = {
326007,
},
["Spinning Silk"] = {
326009,
},
["P4 Transition PH [UNUSED]"] = {
326010,
},
["[DNT] Kill Credit: Help Kleia"] = {
326014,
},
["[DNT] Blue Jade Lightning State"] = {
326015,
},
["Decomposition Pool"] = {
326016,
326308,
337182,
},
["Decomposing Acid"] = {
326017,
326309,
},
["Acid Filled"] = {
326018,
},
["Healing Aura [DNT]"] = {
326023,
},
["Healing Phial"] = {
326024,
},
["Buffing Aura [DNT]"] = {
326026,
},
["Phial of Mastery"] = {
326027,
},
["Cosmetic - Ready Spell Directed Channel (Holy)"] = {
326028,
},
["Tormenting Flames"] = {
326031,
357232,
357234,
357236,
},
["Relentless Feeding"] = {
326032,
326047,
326050,
},
["Summon Herbert + Throg (DNT)"] = {
326033,
326034,
326035,
},
["[DNT] Revendreth Hologram"] = {
326037,
},
["Scourge"] = {
326041,
355853,
},
["Summon Bo (DNT)"] = {
326045,
326070,
326072,
},
["Stimulate Resistance"] = {
326046,
},
["[DNT] Convo: Boss RP"] = {
326051,
},
["Distill Essence"] = {
326052,
},
["Primordial Wave"] = {
326059,
327161,
327162,
327163,
327164,
335941,
375982,
375984,
375985,
375986,
398809,
428332,
440347,
},
["Teleport from Arbiter's Room"] = {
326060,
},
["Teleport: House of Eyes"] = {
326061,
},
["Teleport: House of Rituals"] = {
326063,
},
["Ardenweald Hearthstone"] = {
326064,
},
["Teleport: House of Plagues"] = {
326065,
},
["Teleport: Sixfold Recluse"] = {
326071,
},
["Infuser's Orb"] = {
326073,
326075,
335173,
},
["[DNT] Trigger Event"] = {
326074,
474723,
},
["Infuser's Boon"] = {
326078,
},
["Teleport to Container"] = {
326084,
326086,
},
["Stinging Assault"] = {
326090,
},
["Banner of Many Eyes"] = {
326091,
},
["Anima Web"] = {
326094,
326138,
326139,
326538,
339612,
339613,
339614,
},
["[DNT] Fragment Shader"] = {
326095,
},
["Summon: Deathfang"] = {
326097,
326111,
},
["[DNT] Delay Transition Out"] = {
326100,
326101,
},
["Essence of Lysonia"] = {
326102,
},
["[DNT] Create Conversation"] = {
326103,
326130,
326131,
436228,
441030,
441069,
441194,
444637,
447452,
447454,
447455,
448321,
453272,
457488,
467191,
467192,
467193,
471498,
471501,
471502,
471503,
1296482,
},
["Mueh'zala"] = {
326104,
326107,
326108,
326148,
326150,
326211,
327429,
327442,
327443,
327444,
327554,
330612,
331575,
334565,
334578,
334740,
334807,
334813,
},
["Summon Apolon"] = {
326109,
},
["[DNT] Conversation Begin + Despawn Clones"] = {
326110,
},
["Apolon in Position"] = {
326112,
},
["Artemede in Position"] = {
326113,
},
["Summon Artemede"] = {
326114,
},
["Teleport: Hole in the Wall"] = {
326115,
},
["Cancel Curse [DNT]"] = {
326116,
},
["Within Bounds"] = {
326118,
332961,
},
["Baine Cosmetic"] = {
326121,
},
["Shattered Memories"] = {
326123,
326124,
},
["Necrofire Strike"] = {
326125,
326126,
},
["Carrying Slime"] = {
326128,
},
["Randomize Name: Pride [DNT]"] = {
326129,
},
["Continued Suffering"] = {
326134,
339605,
},
["Bunny Aura [DNT]"] = {
326137,
},
["Placing Helm"] = {
326140,
326141,
336284,
},
["Near Cage [DNT]"] = {
326142,
},
["Cage of Humility"] = {
326144,
326145,
},
["Piercing Memory"] = {
326146,
329437,
362154,
},
["Open Object [DNT]"] = {
326147,
},
["Close Object [DNT]"] = {
326149,
},
["Ram!"] = {
326156,
326163,
},
["Shatter Reality"] = {
326171,
326221,
327147,
334192,
},
["Summon Larion Taxi"] = {
326172,
326716,
326717,
},
["[DNT] Zap Construct"] = {
326189,
328752,
},
["Shape Anima"] = {
326206,
},
["[DNT] Mod Speed Flight 150%"] = {
326214,
},
["Fallen Over"] = {
326217,
},
["Credit - Anima Container Emptied [DNT]"] = {
326218,
},
["Insidious Anxieties"] = {
326227,
326261,
326262,
326264,
329436,
329439,
329440,
},
["Natural Wisdom"] = {
326228,
},
["Summon Warlord Breka"] = {
326232,
},
["Summon Shuja Grimaxe (DNT)"] = {
326233,
},
["Summon Herbert Gloomburstl (DNT)"] = {
326234,
},
["Summon Wrathion (DNT)"] = {
326235,
},
["Sounding Horn"] = {
326236,
326237,
},
["Maintain Summons: Soulbinds [DNT]"] = {
326238,
},
["Summon: Niya"] = {
326239,
},
["Summon: Dreamweaver"] = {
326240,
},
["Summon: Korayn"] = {
326241,
},
["Play Lute"] = {
326244,
},
["Throw Goop"] = {
326245,
},
["Tactical Effects"] = {
326246,
},
["Start Quest 4"] = {
326250,
},
["Conversation - Workshop Event A"] = {
326255,
},
["Dominating"] = {
326260,
326267,
345180,
345181,
359710,
360697,
},
["Apprehend Souls"] = {
326265,
},
["Conversation - Workshop Event B"] = {
326268,
},
["Conversation - Workshop Event C"] = {
326269,
},
["Conversation - Workshop Event D"] = {
326270,
},
["Gutter Out"] = {
326282,
},
["[DNT] Gutter Out"] = {
326283,
},
["[DNT] Bad Event Cooldown"] = {
326284,
},
["Credit - Tithed Anima from Interaction [DNT]"] = {
326286,
},
["Smashing Door"] = {
326288,
326292,
},
["Peerless Strikes"] = {
326293,
},
["Kill Credit: Soul Well"] = {
326296,
},
["Hit Me! [DNT]"] = {
326299,
},
["[DNT] Phase Set: Stunned Shade Boss"] = {
326301,
},
["Ride Wyvern (DNT)"] = {
326304,
},
["Stasis Trap Teleport Self"] = {
326305,
},
["Ride Wyvern Confirm (DNT)"] = {
326306,
},
["Ride Wyvern"] = {
326310,
},
["Orgrimmar Teleport"] = {
326311,
},
["Baron's Warhorn"] = {
326314,
326315,
},
["Massive Blow"] = {
326316,
},
["[DNT] Summon Shade"] = {
326317,
326318,
1254390,
1254391,
},
["[DNT] Shackled"] = {
326320,
},
["Anima Ritual"] = {
326321,
326327,
326331,
},
["[DNT] Convo: Shade Boss Stunned"] = {
326323,
},
["[DNT] Convo: Shade Stunned"] = {
326324,
348181,
},
["[DNT] Convo: Shade Boss Aggro"] = {
326325,
},
["[DNT] Despawn Pelagos"] = {
326328,
},
["[DNT] Ping: 10 Started"] = {
326330,
},
["Steward Name Override [DNT]"] = {
326333,
326336,
326337,
326338,
326339,
326340,
326341,
326342,
326343,
326344,
326345,
326346,
326347,
326348,
326349,
326350,
326351,
326352,
326353,
326354,
326355,
326356,
326357,
326358,
326359,
326361,
326363,
326364,
326365,
326366,
},
["[DNT] Shackle Shade"] = {
326334,
},
["[DNT] Clear Cooldown"] = {
326335,
},
["Credit - Double Tithed Anima from Interaction [DNT]"] = {
326378,
},
["Construct Body: \"Neena\""] = {
326379,
},
["Construct Body: \"Gas Bag\""] = {
326380,
},
["[DNT] Summon Minion"] = {
326382,
338693,
},
["Teleport to Behind Kael'thas"] = {
326383,
326384,
},
["Cosmetic Channeling on Kael'thas"] = {
326385,
},
["[DNT] Dominating"] = {
326388,
},
["Steamscale Incinerator"] = {
326390,
},
["Chaotic Spark Proc Aura"] = {
326391,
},
["Faithful Javelin Volley"] = {
326392,
326393,
},
["Chaotic Spark Cover"] = {
326395,
},
["WoW's 16th Anniversary"] = {
326396,
},
["Drink Tea (Sitting) [DNT]"] = {
326401,
},
["[DNT] Ping: Calcis Escort End"] = {
326402,
},
["[DNT] Event: Calcis Escort End"] = {
326403,
},
["Construct Body: \"Professor\""] = {
326406,
},
["Construct Body: \"Toothpick\""] = {
326407,
},
["Construct Body: \"Mama Tomalin\""] = {
326408,
},
["Stitched Surprise Cake"] = {
326411,
326448,
},
["Preserve summon (DNT)"] = {
326414,
},
["Kyrian Wings"] = {
326415,
},
["Winds of Wisdom"] = {
326419,
369687,
},
["Lingering Embers"] = {
326430,
461145,
},
["Credit - Tithed Anima from Interaction Donation [DNT]"] = {
326431,
},
["Teleport to Transport Room"] = {
326435,
},
["9.0 - Oribos - Intro - Credit for Quest 8"] = {
326436,
},
["Sin Quake"] = {
326438,
326440,
326441,
},
["[DNT] Athanos Periodic Heal"] = {
326439,
},
["Ping Stoneborn [DNT]"] = {
326442,
},
["Cancel Followers [DNT]"] = {
326443,
},
["Carefully Removing"] = {
326445,
},
["Empower Bond"] = {
326446,
326462,
326647,
},
["Animated Slice"] = {
326447,
},
["Grab Slice"] = {
326449,
},
["Loyal Beasts"] = {
326450,
},
["Animate Sin"] = {
326451,
326452,
},
["Burning Remnants"] = {
326456,
},
["Throw Wreath"] = {
326457,
326458,
},
["Darkened Singularity"] = {
326461,
326465,
326472,
326473,
},
["Burrowing Impact"] = {
326463,
326530,
},
["Burrowing Spike"] = {
326464,
326575,
},
["Torment: Soulforge Heat"] = {
326469,
},
["[DNT] Carry Jello Mold"] = {
326471,
},
["[DNT] DO NOT USE, REUSE ME"] = {
326476,
},
["[DNT] Holding Shard"] = {
326477,
},
["Summon Salvageable Item"] = {
326481,
},
["Collect Salvageable Item"] = {
326485,
326487,
},
["[DNT] Quest Accept"] = {
326492,
464492,
464622,
1223274,
1223276,
1223279,
1223340,
1223463,
1223465,
1223833,
1224024,
1237704,
1265792,
1265811,
1277419,
},
["[DNT] Quest Complete"] = {
326493,
332579,
461889,
469857,
469858,
469859,
1239296,
1239298,
1239299,
1239301,
1239477,
1246448,
1248018,
1248671,
1248768,
1266009,
1277213,
1277217,
1277542,
1284594,
},
["Strange Orb"] = {
326494,
326497,
329252,
},
["Salvageable Item"] = {
326495,
},
["Stange Orb"] = {
326496,
},
["Oribos Teleport"] = {
326498,
326524,
329260,
329263,
329264,
339944,
347650,
347652,
347657,
347661,
},
["Key Applied"] = {
326499,
326500,
326501,
329245,
329247,
329253,
},
["Serrated Spaulders"] = {
326504,
326939,
},
["[DNT] Generic - Kyrian Nova"] = {
326505,
},
["Steward Spawn VFX [DNT]"] = {
326506,
},
["Resourceful Fleshcrafting"] = {
326507,
326866,
},
["Heirmir's Arsenal: Ravenous Pendant"] = {
326509,
326946,
},
["Heirmir's Arsenal: Gorestompers"] = {
326511,
327158,
327159,
},
["Runeforged Spurs"] = {
326512,
327852,
},
["Bonesmith's Satchel"] = {
326513,
},
["Forgeborne Reveries"] = {
326514,
327140,
327654,
327676,
327677,
328225,
347831,
348272,
348303,
348304,
},
["[DNT] Anima Hands"] = {
326515,
},
["Call Chordy"] = {
326517,
326525,
},
["[DNT] Chosen Steward"] = {
326519,
326522,
326535,
},
["Signature Ability"] = {
326526,
},
["[DNT] Maintain Summon: Pelagos"] = {
326528,
},
["EotJ: Add Points (1500)"] = {
326533,
},
["[DNT] Teleport Up"] = {
326537,
334706,
359064,
366349,
400306,
},
["[DNT] Teleport Down"] = {
326539,
334705,
359063,
},
["Drinking Tea (Sitting Chair) [DNT]"] = {
326541,
},
["[DNT] Bell Missile 01"] = {
326543,
},
["[DNT] Vesiphone Channel"] = {
326545,
},
["[DNT] Bell Missile 02"] = {
326548,
},
["[DNT] Bell Missile 03"] = {
326549,
},
["Fly to Temple of Courage"] = {
326551,
},
["Soothing Tone"] = {
326552,
326555,
},
["Summon Eggtender Leh'go"] = {
326554,
},
["Burning Doom"] = {
326563,
326580,
},
["Play RTC: Maldraxxus Attack"] = {
326566,
326567,
},
["[DNT] Ping: Anduin/Sylvanas Scene"] = {
326569,
},
["Soulbound Armaments"] = {
326570,
},
["Teleport to Upper Platform"] = {
326571,
326587,
},
["Heirmir's Arsenal: Marrowed Gemstone"] = {
326572,
347690,
},
["testevent (DNT)"] = {
326573,
},
["Release Immortal Shade"] = {
326576,
326577,
},
["Torghast Ambassador"] = {
326579,
},
["Crimson Flurry"] = {
326583,
326584,
326586,
341473,
341474,
341475,
},
["[DNT] Fix Beacon"] = {
326585,
},
["Rimestorm"] = {
326588,
326589,
},
["Repairing Beacon"] = {
326594,
},
["[DNT] Beacon Working"] = {
326595,
},
["Eye of the Jailer:|CFFff2020 +1000 |R"] = {
326596,
},
["Activating Beacon"] = {
326598,
326600,
326612,
},
["Test |CFF1eff00Stygia |R"] = {
326601,
},
["Carapace Darts"] = {
326602,
326606,
326610,
},
["Rapid Strikes Missile"] = {
326603,
326621,
326622,
},
["[DNT] Credit: Mawforged Lock Opened"] = {
326604,
},
["[DNT] Activating Beacon"] = {
326605,
},
["Turn to Stone"] = {
326607,
326617,
1235270,
1235271,
1235762,
},
["[DNT] Chained Anims"] = {
326608,
},
["Warsword"] = {
326609,
},
["[DNT] Credit: Right Lock Opened"] = {
326611,
326614,
},
["[DNT] Credit: Left Lock Opened"] = {
326615,
326616,
},
["Steal Memories"] = {
326619,
326633,
},
["Reaping Strike"] = {
326623,
},
["Riding Choppy Booster Mk 5 (DNT)"] = {
326624,
326625,
},
["[DNT] Summon Anduin"] = {
326627,
326628,
327520,
429611,
},
["Stony Veins"] = {
326632,
326636,
},
["Summon Cork Fizzlepop (DNT)"] = {
326634,
},
["Summon Cork (DNT)"] = {
326635,
},
["Hurl Glaive"] = {
326637,
326638,
327386,
},
["Eviscerating Dash"] = {
326641,
326642,
326644,
},
["[DNT] Ping: Shackled Soul"] = {
326649,
},
["Anima Reclaimed"] = {
326655,
},
["Indri's Lullaby"] = {
326656,
326662,
},
["Pious Outburst"] = {
326657,
},
["Piety"] = {
326658,
443126,
1246802,
},
["Dreadful Barrier"] = {
326661,
},
["Kyrian Empowered"] = {
326663,
},
["Green Splash"] = {
326671,
},
["[DNT] Well 1 Cosmetic Fighters"] = {
326673,
},
["Cosmetic Sin Chanel"] = {
326676,
},
["Grandmaster Shout"] = {
326682,
},
["Force Awesome In-Game Event"] = {
326685,
},
["Holy Spear"] = {
326686,
},
["Burden of Sin"] = {
326693,
326699,
326700,
338569,
361607,
361608,
361609,
365318,
365320,
},
["Hack and Cleave"] = {
326694,
},
["[DNT] Break Will"] = {
326695,
334881,
},
["[DNT] Scary Pose"] = {
326702,
},
["Nerf The Drust [DNT]"] = {
326704,
},
["Empowerment of Envy"] = {
326706,
326708,
326709,
326714,
326715,
326719,
342472,
},
["Cleansing Pain"] = {
326707,
326797,
326798,
327040,
337785,
},
["Orb Holder"] = {
326711,
},
["Envious Barrage"] = {
326721,
326722,
326723,
326781,
},
["[DNT] Ping: Tremaculum Portal Found"] = {
326724,
},
["Sleep Teleport"] = {
326728,
},
["Scattering Pollen"] = {
326729,
},
["Healing Hands"] = {
326734,
},
["Ritualist's Favor"] = {
326735,
},
["Favor of the Crowd"] = {
326736,
326738,
326740,
},
["Bladesworn's Favor"] = {
326737,
},
["Construct's Favor"] = {
326739,
},
["Kein's Runeblade"] = {
326741,
},
["Bag of Creepy Crawlies"] = {
326750,
326751,
326752,
326753,
326754,
326755,
326762,
},
["Creepy Goo"] = {
326763,
},
["[DNT] Test Spell TJS"] = {
326765,
},
["Kill Credit: Slimed Player"] = {
326766,
},
["PvP World Quest Kill Tracker"] = {
326767,
},
["Door of Shadows Cosmetic Dissolve In (Infinite Wave Creature)"] = {
326768,
},
["Stone Watcher"] = {
326771,
1235808,
1235809,
1237660,
1237670,
},
["Spirit Druids on the Move"] = {
326772,
},
["Cancel Spirit Druids on the Move"] = {
326773,
},
["Bonfire"] = {
326774,
327922,
},
["[DNT] Summon Theonara"] = {
326779,
},
["Lingering Warmth"] = {
326786,
},
["Cosmetic - ChannelCastOmni (Revendreth Anima + Devourer Magic)"] = {
326789,
},
["Radiant Recharge"] = {
326790,
},
["Shoot Bow at Target"] = {
326800,
},
["Rune of Sanguination"] = {
326801,
326805,
326808,
333114,
},
["[DNT] Well 2 Cosmetic Fighters"] = {
326803,
},
["Echo of Sin"] = {
326807,
326810,
},
["[DNT] Negative Ping"] = {
326811,
387750,
},
["Cosmetic Illusion Behavior"] = {
326812,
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
["Overbearing Presence"] = {
326825,
326826,
448843,
},
["Dread Bindings"] = {
326827,
326831,
346537,
346538,
},
["[DNT] Play RTC: Meet the Archon"] = {
326828,
},
["Shell Harden"] = {
326830,
},
["Succumb to Doubt"] = {
326834,
328441,
334039,
},
["Cruel Slash"] = {
326835,
},
["Curse of Suppression"] = {
326836,
},
["Drop Key"] = {
326839,
326841,
326842,
326843,
326844,
326845,
329250,
329251,
},
["Disperse Sin"] = {
326846,
326847,
},
["Impeding Brood"] = {
326848,
},
["Dispersed Sin"] = {
326849,
},
["Blood Price"] = {
326851,
326857,
326858,
326988,
326994,
327373,
327436,
328527,
328842,
339188,
339196,
},
["Ruinous Bulwark"] = {
326853,
326863,
},
["Teleport - Sinfall"] = {
326854,
},
["Rune of Spellwarding"] = {
326855,
326864,
326867,
333115,
356337,
},
["Summon : Sinfall Transport"] = {
326856,
},
["Maintain Summon: Sinfall Transport"] = {
326859,
},
["Fallen Order"] = {
326860,
327001,
327004,
327005,
327006,
328284,
329434,
330905,
335684,
339482,
347826,
},
["Cosmetic Ready2HL Aura"] = {
326862,
},
["TEST - Generic Bunny Spawn Aura (DNT)"] = {
326865,
},
["Nowhere to Hide: Ride Master Foreski Vehicle"] = {
326870,
},
["Sudden Organic Disruption"] = {
326871,
},
["Slime Tentacle"] = {
326872,
326873,
329667,
329673,
},
["Ankle Bites"] = {
326874,
326875,
326878,
326879,
326922,
},
["Shredded Ankles"] = {
326876,
},
["Glimmerhoof Kirin"] = {
326877,
},
["Glimmerhoof Kirin Mount"] = {
326880,
},
["Vulpin Stalker Mount"] = {
326882,
},
["Larion Mount"] = {
326883,
},
["Vulpin Stalker"] = {
326884,
},
["Larion"] = {
326885,
},
["Elusive Sprint"] = {
326886,
},
["Wild Flight"] = {
326887,
},
["The Jailer's Influence"] = {
326894,
328048,
347790,
},
["Absorb Dead Venthyr"] = {
326895,
},
["[DNT] Ward Activated"] = {
326896,
344379,
},
["[DNT] Ping: By and Down Started"] = {
326897,
},
["Glorious Mist Illusion"] = {
326898,
},
["Stiff-Arm"] = {
326900,
},
["Stiff-Armed"] = {
326901,
},
["[DNT] Kleia is Near"] = {
326902,
},
["Anima-bound Wraps"] = {
326903,
},
["[DNT] Pelagos is Near"] = {
326907,
},
["Cosmetic Devourer Rift"] = {
326908,
365313,
},
["Rune of Hysteria"] = {
326911,
326913,
326918,
333113,
},
["Restrictive Targeting"] = {
326912,
345720,
353530,
355426,
},
["Absorb Venthyr Guards"] = {
326916,
},
["[DNT] Conversation: Assist Helene"] = {
326917,
},
["[DNT] Movement Force Cancel"] = {
326919,
},
["Cosmetic - Stealth Ready1H Breakable (Out of Combat)"] = {
326921,
},
["Devourer Absorb VFX Review"] = {
326927,
},
["[DNT] Broken Ground"] = {
326928,
},
["[DNT] Canoe"] = {
326929,
},
["Missile: Summon Manifestation - Darkhaven [DNT]"] = {
326931,
},
["[DNT] Cookfire"] = {
326932,
},
["Detect Invis"] = {
326934,
},
["[DNT] Big Drum"] = {
326935,
},
["Chains [DNT]"] = {
326936,
},
["Three Blade Strike"] = {
326941,
326947,
326949,
326954,
326978,
326981,
327025,
327038,
327054,
327156,
327212,
},
["[DNT] Helya's Tentacles"] = {
326942,
326943,
},
["[DNT] Baby Tauren"] = {
326944,
},
["Fiery Cantrip"] = {
326952,
},
["Start Private TH Conversation"] = {
326955,
326957,
},
["[DNT] Ping Pelagos"] = {
326956,
336058,
367660,
},
["Cosmetic Writing w/ Quill"] = {
326962,
},
["Summon Rampaging Gladiator"] = {
326963,
},
["Injured Ally - Kill Credit"] = {
326964,
},
["Necrotic Tether"] = {
326965,
},
["Injured Ally - Credit Aura"] = {
326966,
},
["Wave of Souls"] = {
326970,
326972,
326979,
327008,
327009,
434711,
435802,
439851,
442664,
443404,
455804,
455857,
},
["Close Gate"] = {
326976,
},
["Rune of Unending Thirst"] = {
326977,
326984,
},
["Cosmetic - Eat/Drink (Trigger Emote)"] = {
326985,
},
["Knockback Test"] = {
326986,
},
["Holding Chisel + Slime Work (Sitting)"] = {
326989,
},
["Absolving Keltesh"] = {
326990,
},
["Thorny Loop"] = {
326991,
338388,
338389,
},
["Periodic: Cast Missile  [DNT]"] = {
326992,
},
["Summon Manifestation - Darkhaven[DNT]"] = {
326995,
},
["Summon Miscible Ooze"] = {
326996,
},
["Abom Rider - Anim Overrides"] = {
326998,
},
["Call Flytrap"] = {
327002,
327003,
},
["Cosmetic - Eat Breakable (Orc Steak)"] = {
327010,
},
["Cosmetic Anima Drain (Venthyr Target)"] = {
327011,
},
["Cosmetic Anima Drain (Ghoul Target)"] = {
327015,
},
["Torghast Helper Arrow"] = {
327017,
},
["Depraved Harvest [DNT]"] = {
327018,
},
["Moinstrous Effort"] = {
327020,
},
["Kindred Empowerment"] = {
327022,
327139,
338411,
338525,
344991,
},
["Pecking Flurry"] = {
327023,
327024,
},
["Shamble"] = {
327029,
},
["Snap Motivation"] = {
327030,
},
["Credit - Participated in Atonement Ritual [DNT]"] = {
327031,
},
["Summon Ritual"] = {
327032,
},
["Kindred Protection"] = {
327037,
},
["[DNT] Clear Tracking Quests"] = {
327043,
327045,
327046,
398640,
417004,
422471,
},
["Anima Conflux Looted"] = {
327048,
},
["Cradle Silkworm Larvae"] = {
327049,
},
["Eternity Plating Looted"] = {
327050,
},
["Archonic Resonator Looted"] = {
327051,
},
["[DNT] Eridia's Hammer"] = {
327053,
},
["Cradle Gormling"] = {
327060,
},
["Marrowed Gemstone Charging"] = {
327066,
},
["Marrowed Gemstone Enhancement"] = {
327069,
},
["Kindred Focus"] = {
327071,
327148,
327149,
},
["Dull Gemstone"] = {
327073,
},
["Runecarver Backstory Converstation (DNT)"] = {
327074,
},
["Slimy Morsel"] = {
327076,
327077,
327305,
327311,
327589,
327590,
327591,
327593,
327594,
327595,
339213,
339214,
339215,
339216,
345681,
345689,
346107,
},
["Rune of the Apocalypse"] = {
327082,
327087,
333116,
},
["The Shadow's Dream"] = {
327083,
},
["Out of the Dream"] = {
327084,
},
["Restore Construct"] = {
327090,
329065,
329066,
},
["Abominable Backup"] = {
327091,
331389,
},
["Credit - Questioned Soul of Keltesh [DNT]"] = {
327094,
},
["Bwonsamdi"] = {
327103,
327117,
327742,
327743,
327744,
327745,
327747,
327756,
327862,
329919,
329938,
331583,
334097,
334101,
334552,
334628,
334635,
334744,
},
["Faeline Stomp"] = {
327104,
327195,
327257,
327264,
327276,
329481,
329578,
329604,
331840,
337436,
345727,
347480,
440169,
440196,
},
["Knock Kaal Away pt. 1"] = {
327106,
},
["Knock Kaal Away pt. 2"] = {
327109,
},
["Knock Kaal Away pt. 0"] = {
327111,
},
["Tempered by Fire"] = {
327112,
},
["In the Dream"] = {
327113,
},
["Bottled Manifestation"] = {
327114,
327120,
328087,
},
["Cancel Tempered by Fire Aura"] = {
327115,
},
["[DNT] Force Demon Creator to Summon Enemy"] = {
327118,
},
["[DNT] Summon Enemy"] = {
327119,
},
["[DNT] Fly Wounded"] = {
327121,
},
["[DEBUG] Add Sin Stack"] = {
327124,
},
["[DEBUG] Remove Sin Stack"] = {
327126,
},
["Repair Flesh"] = {
327127,
327130,
327134,
327884,
},
["Sabriel The Bonecleaver"] = {
327136,
},
["[DNT] Corrupted Bell"] = {
327141,
327142,
327143,
},
["Called to the Stone"] = {
327145,
},
["Maw Base Layer"] = {
327150,
},
["[DNT] Talking Heads 01B"] = {
327152,
},
["Satisfied Gorestompers"] = {
327160,
},
["Catching Dreams"] = {
327166,
},
["First Enemy Killed"] = {
327167,
},
["Ping Overburdened Soul [DNT]"] = {
327168,
},
["[DNT] Ping Controller"] = {
327170,
473479,
1216752,
},
["[DNT] Kill Credit: All Burdens"] = {
327174,
},
["[DNT] Kill Credit: Fragment"] = {
327175,
},
["Fly to Boss 1"] = {
327176,
345725,
},
["Mirror Repairing"] = {
327180,
},
["Fly to Start"] = {
327181,
},
["Rotting Spore Threat"] = {
327182,
327254,
},
["Fly to Boss 3"] = {
327183,
327184,
},
["Monstrous"] = {
327187,
},
["Create Fractured Anima Crystal [DNT]"] = {
327190,
},
["Totem"] = {
327191,
},
["UI: Miserable [DNT]"] = {
327199,
},
["UI: Uncomfortable [DNT]"] = {
327200,
},
["UI: Happy [DNT]"] = {
327201,
},
["UI: Elated [DNT]"] = {
327202,
},
["Call Atticus"] = {
327203,
327204,
},
["[DNT] Scene: Jailer Intro"] = {
327205,
327206,
},
["[DNT] Carry Baine"] = {
327208,
},
["[DNT] Credit: Anduin Defended"] = {
327213,
},
["Atmosphere: Messy"] = {
327214,
},
["Atmosphere: Clean"] = {
327215,
},
["Atmosphere: Safe"] = {
327216,
},
["Atmosphere: Dangerous"] = {
327217,
},
["Atmosphere: Humble"] = {
327218,
},
["Atmosphere: Decadent"] = {
327219,
},
["Atmosphere: Exciting"] = {
327220,
},
["Atmosphere: Relaxing"] = {
327221,
},
["Atmosphere: Casual"] = {
327222,
},
["Atmosphere: Formal"] = {
327223,
},
["Lua Table Test"] = {
327226,
},
["Command: Ravage"] = {
327227,
},
["Belch Plague"] = {
327233,
327234,
327235,
327236,
327237,
327238,
327239,
327272,
},
["Spine Crush"] = {
327240,
},
["[DNT] Cinematic Scale"] = {
327244,
},
["Link"] = {
327245,
},
["Anima Charge"] = {
327246,
327247,
327248,
327249,
327251,
327252,
327253,
339806,
347658,
350636,
350913,
},
["Fly to Boss 4"] = {
327250,
327265,
327266,
327268,
327269,
327281,
327283,
},
["Mark of Penitence"] = {
327255,
},
["Vent Anima"] = {
327256,
},
["Toss Gormling"] = {
327259,
339634,
346010,
},
["Impact Gormling"] = {
327260,
339635,
},
["Ride Gryphon Confirm (DNT)"] = {
327261,
},
["Charged Anima Blast"] = {
327262,
},
["Anima Trap"] = {
327271,
327287,
327295,
327322,
327621,
327622,
},
["Elemental Redirection"] = {
327273,
327277,
327282,
},
["Cold Front"] = {
327284,
327327,
327330,
382110,
382113,
382114,
413275,
413292,
436573,
436574,
436575,
436577,
451989,
1316445,
1316446,
1316447,
},
["Right Jump"] = {
327285,
327286,
327288,
327290,
327292,
327293,
},
["1500 Stygia"] = {
327289,
},
["[DNT] Toss Gormling"] = {
327291,
336070,
},
["Discover: VIP 16 [DNT]"] = {
327297,
},
["Select: VIP 16 [DNT]"] = {
327298,
},
["RSVP: Stonehead"] = {
327299,
},
["Unselect: VIP 16 [DNT]"] = {
327300,
},
["Select: VIP 17 [DNT]"] = {
327301,
},
["Discover: VIP 17 [DNT]"] = {
327302,
},
["RSVP: VIP 17"] = {
327303,
},
["Unselect: VIP 17 [DNT]"] = {
327304,
},
["Select: VIP 18 [DNT]"] = {
327306,
},
["Discover: VIP 18 [DNT]"] = {
327307,
},
["RSVP: VIP 18"] = {
327308,
},
["Unselect: VIP 18 [DNT]"] = {
327309,
},
["Select: VIP 19 [DNT]"] = {
327310,
},
["Discover: VIP 19 [DNT]"] = {
327312,
},
["RSVP: VIP 19"] = {
327313,
},
["Unselect: VIP 19 [DNT]"] = {
327314,
},
["Select: VIP 20 [DNT]"] = {
327316,
},
["Discover: VIP 20 [DNT]"] = {
327317,
},
["RSVP: VIP 20"] = {
327318,
},
["Unselect: VIP 20 [DNT]"] = {
327319,
},
["[DNT] Forsworn Avoidance"] = {
327323,
327324,
},
["Frost Flurry"] = {
327325,
327326,
327338,
},
["[DNT] Picking Up"] = {
327328,
},
["Anima Drenched"] = {
327329,
},
["Imbued Weapon"] = {
327331,
},
["[DNT] Can Pick Up Gormling"] = {
327335,
},
["Summon Return Gormling"] = {
327337,
339636,
346011,
},
["Dangerous"] = {
327342,
327449,
},
["Humble"] = {
327343,
327450,
333163,
},
["Decadent"] = {
327344,
327451,
},
["Give Chase!"] = {
327345,
327350,
327423,
},
["Exciting"] = {
327346,
327452,
333322,
},
["Relaxing"] = {
327347,
327453,
336502,
427679,
1298312,
},
["Casual"] = {
327348,
327454,
},
["Formal"] = {
327349,
327455,
335870,
},
["Temporal Warp"] = {
327351,
327355,
386539,
386540,
390627,
},
["Dormouse Ecila"] = {
327352,
423852,
},
["Primeval Grasp"] = {
327353,
327359,
327418,
327555,
335033,
344378,
344380,
344397,
344399,
344416,
},
["Summon Corpsehound"] = {
327360,
333524,
},
["[DNT] Splints"] = {
327362,
},
["Torch of Humility"] = {
327363,
},
["Disciplinary Command"] = {
327365,
327371,
},
["Disciplinary Command - Frost Aura (DNT)"] = {
327366,
},
["Edible Redcap"] = {
327367,
},
["Disciplinary Command - Fire Aura (DNT)"] = {
327368,
},
["Disciplinary Command - Arcane Aura (DNT)"] = {
327369,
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
["Plaguewinds"] = {
327391,
327392,
327394,
327395,
327398,
327431,
327543,
329964,
329966,
},
["Shared Agony"] = {
327399,
327400,
327401,
327402,
328763,
1259825,
1272038,
1273338,
},
["Colossal Slaughterclaw"] = {
327405,
},
["Mojo Infusion"] = {
327406,
335032,
},
["Vicious War Spider"] = {
327407,
327408,
},
["Binding Sigil"] = {
327409,
},
["Sphere of Displacement Cosmetics"] = {
327410,
},
["Warpwalker"] = {
327412,
},
["Rebellious Fist"] = {
327413,
},
["Cleanse Doubt"] = {
327417,
},
["You Were Warned..."] = {
327421,
},
["Forlorn's Grace"] = {
327425,
},
["Shattered Dominion"] = {
327426,
327427,
},
["Travel to Ardenweald"] = {
327428,
},
["Touch of the Maw"] = {
327430,
327433,
},
["Ping Tirnenn Greeter"] = {
327434,
},
["Leaves Fall"] = {
327435,
328768,
},
["[DNT] Ping Paragon"] = {
327445,
},
["Goo Spalsh"] = {
327459,
},
["[DNT] Instructor Ping"] = {
327460,
},
["Turbulent Anima"] = {
327462,
327464,
},
["Plague State"] = {
327466,
},
["Anima Spurt"] = {
327476,
},
["Cosmetic Sleep State"] = {
327477,
},
["Dark Lance"] = {
327481,
},
["Plague Cosmetic"] = {
327484,
},
["Rune Collection"] = {
327486,
},
["Plague Channel"] = {
327487,
},
["Sumon Area Trigger"] = {
327488,
},
["Expanded Potential"] = {
327489,
327495,
},
["Slimed Cosmetic"] = {
327490,
327494,
328964,
},
["Glacial Fragments"] = {
327492,
327498,
},
["Evasive Lunge"] = {
327497,
327503,
327610,
},
["\"Welcome to Ardenweald\" Conversation"] = {
327500,
},
["[DNT] Uther Callout"] = {
327502,
},
["Into the Night"] = {
327507,
327530,
327533,
},
["Feathered Fetters"] = {
327513,
},
["On the Scent"] = {
327514,
},
["Fen Stinger"] = {
327515,
},
["[DNT] Cauldron Escort"] = {
327522,
328597,
},
["Portal to Bastion"] = {
327523,
462556,
},
["Damage Immunity"] = {
327526,
1297619,
},
["Broker Cage Bubble"] = {
327529,
},
["Summon Moth"] = {
327534,
},
["9.0 Ardenweald - Garden - Deity - Generic - Thank you"] = {
327535,
},
["Glorious Prayer"] = {
327536,
327562,
327563,
},
["Aetherial Kindling"] = {
327541,
},
["Dangerously Suspicious"] = {
327542,
},
["Slime Tentacle Cosmetic"] = {
327544,
327545,
327546,
327547,
},
["Call Marz"] = {
327556,
327557,
},
["Moonberry on the Move"] = {
327558,
},
["Cancel Moonberry on the Move"] = {
327559,
},
["Moonberry Followed"] = {
327560,
},
["Play Movie - Teleport"] = {
327570,
},
["Beam Hand Left"] = {
327572,
},
["Broker Cage Beam"] = {
327573,
},
["Ping Guards"] = {
327575,
327576,
},
["[DNT] Play RTC: Soulbind with Kleia"] = {
327578,
},
["Beam Hand Right"] = {
327579,
},
["Call Roseboil"] = {
327580,
331279,
351967,
},
["[DNT] Ping: DK Last Stand"] = {
327582,
},
["[DNT] Event: DK Last Stand"] = {
327583,
},
["Summon: Pain"] = {
327588,
},
["Remove Night Lilly"] = {
327592,
},
["Experimenting"] = {
327596,
},
["Impeding Brood Spell Visuals"] = {
327602,
},
["Waltz of Blood"] = {
327615,
327616,
327619,
327721,
327722,
327723,
327724,
327725,
327726,
327727,
327728,
342848,
342852,
342853,
346800,
346824,
346833,
346836,
},
["Whistling"] = {
327618,
},
["Kill Credit: Start Scenario [DNT]"] = {
327620,
},
["Soulcrusher"] = {
327646,
},
["Internal Strife"] = {
327647,
327648,
},
["Crushed Soul"] = {
327649,
},
["Throw Plague Barrel"] = {
327650,
327739,
},
["Welcome to Ardenweald"] = {
327652,
},
["Infused Weapon"] = {
327653,
},
["Infuse Weapon"] = {
327655,
327660,
327662,
},
["Fae Guardians"] = {
327661,
337439,
},
["Cancel Hjalmar (DNT)"] = {
327663,
},
["[DNT] Event: Shacklers Spawn"] = {
327673,
},
["Dark Salvo"] = {
327675,
327683,
327692,
327693,
328033,
},
["Guardian Faerie"] = {
327694,
},
["Summon Spriggan"] = {
327696,
328425,
},
["[DNT] Conversation"] = {
327698,
327717,
327718,
327719,
328001,
348149,
348150,
348151,
348152,
348153,
348154,
348155,
348156,
358350,
358351,
365114,
365115,
365116,
365118,
365164,
365197,
365415,
368933,
368934,
368988,
406224,
406228,
406679,
406748,
406749,
406750,
407328,
407861,
407863,
416280,
417849,
421610,
421611,
421735,
422537,
429366,
429368,
434390,
455964,
455998,
456008,
456013,
456018,
456483,
456582,
456583,
456734,
457885,
459288,
462396,
462397,
463546,
472608,
472609,
472610,
472611,
472942,
473835,
473879,
473888,
473894,
473905,
1216510,
1226878,
1226985,
1227188,
1227774,
1231789,
1238157,
1239381,
1239463,
1239473,
1239474,
1240096,
1241605,
1241681,
1241726,
1241802,
1241803,
1242809,
1243280,
1243283,
1243284,
1247634,
1247646,
1247694,
1248476,
1250883,
1259917,
1260234,
1260246,
1261582,
1261701,
1261848,
1262091,
1262296,
1262347,
1263024,
1264519,
1270912,
1276208,
1280885,
1282092,
1286095,
1286152,
1286195,
1286220,
1286227,
1286374,
1286392,
1286409,
1286546,
1286587,
1286660,
1287007,
1287037,
1292409,
1292410,
1292411,
},
["Wrathful Faerie"] = {
327703,
342132,
},
["Benevolent Faerie"] = {
327710,
},
["Through the Mirror"] = {
327712,
338738,
},
["Tithed Too Much"] = {
327713,
},
["[DNT] Conversation Cover"] = {
327716,
400778,
400795,
},
["Ride Darkhaven Carriage - Clean Up"] = {
327720,
},
["[DNT] Cosmetic Channel"] = {
327729,
327730,
327734,
343505,
1226593,
1226615,
1259405,
1259406,
1259448,
1259449,
1259478,
1259479,
1264056,
1264057,
},
["Icon"] = {
327735,
327736,
327737,
327738,
},
["[DNT] Giggling"] = {
327746,
},
["[DNT] Summon Shackler 01"] = {
327748,
},
["[DNT] Summon Shackler 02"] = {
327749,
},
["[DNT] Summon Shackler 03"] = {
327750,
},
["[DNT] Summon Shackler 04"] = {
327751,
},
["[DNT] Summon Shacklers"] = {
327752,
},
["Soulbreaker Trap"] = {
327753,
327754,
327755,
336575,
336579,
},
["Hopebreaker Armaments"] = {
327758,
327759,
},
["Negation Well"] = {
327761,
327762,
327765,
348040,
356922,
361254,
},
["Decree: Baroness Vashj's Favor"] = {
327766,
},
["Decree: Baroness Vashj's Esteem"] = {
327767,
},
["Song of the End"] = {
327768,
},
["Decree: Baroness Vashj's Boon"] = {
327769,
},
["Tear"] = {
327770,
391356,
468622,
},
["Dissonant Bells"] = {
327775,
327794,
327801,
327802,
327805,
},
["Kill Credit: First Cave"] = {
327776,
},
["Kill Credit: Followed the Fairy"] = {
327777,
},
["Binding Sphere"] = {
327778,
},
["Night Hunter"] = {
327779,
327796,
327804,
327810,
327813,
327815,
327849,
332213,
334873,
361742,
361743,
361744,
361745,
361746,
361783,
361785,
366161,
366162,
366163,
366164,
366174,
378766,
},
["Hymn of Destruction"] = {
327780,
},
["UI: Very Happy [DNT]"] = {
327781,
},
["Unwavering Resolve"] = {
327782,
327783,
327785,
329570,
},
["[DNT] Carry Maldraxxus Crate"] = {
327784,
},
["Unyielding Guard"] = {
327787,
327788,
327828,
334842,
},
["[DNT] Ping: Soul Anchor"] = {
327791,
328610,
},
["Conversation Start"] = {
327792,
327833,
327834,
327835,
327836,
},
["Dirge of Ruin"] = {
327793,
},
["Urn Anims"] = {
327798,
},
["Empowered Urn"] = {
327803,
},
["Summon Cork"] = {
327807,
327964,
},
["Enigmatic Link"] = {
327809,
327816,
327817,
367321,
},
["Update Score [DNT]"] = {
327819,
},
["Kill Credit: Search For Clues"] = {
327822,
},
["Treant Sprout"] = {
327824,
},
["Death Pepper Decay"] = {
327825,
327829,
},
["Rejuvenating Sprig"] = {
327831,
343656,
343657,
},
["Touch of the Night"] = {
327842,
361784,
},
["Baroness Vashj's Favor"] = {
327847,
},
["Discard Junk"] = {
327848,
469258,
},
["Baroness Vashj's Esteem"] = {
327850,
},
["Baroness Vashj's Boon"] = {
327856,
},
["Saronite Satchel"] = {
327857,
330001,
},
["Carving Ritual Circle"] = {
327859,
},
["[DNT] Activating"] = {
327866,
327871,
327896,
},
["Search Rubble"] = {
327867,
},
["Cork Fizzlepop"] = {
327873,
343534,
},
["Blightbeak"] = {
327878,
327882,
328029,
369254,
},
["[DNT] Kill Workshop Trash"] = {
327883,
},
["Erupting Torment"] = {
327885,
1236962,
1236964,
1236965,
1236973,
},
["Crystal of Phantasms Cosmetics"] = {
327886,
},
["Crystal of Phantasms"] = {
327887,
328133,
328171,
},
["Bwonsamdi's Fervor"] = {
327893,
331547,
},
["Saronite Smash"] = {
327897,
},
["Registration Complete"] = {
327898,
},
["Fleeting Spirits"] = {
327899,
340756,
340758,
},
["Dramatic Pose"] = {
327900,
},
["Summon Fleeting Spirit"] = {
327901,
},
["Fixate Cosmetics and Whisper"] = {
327903,
},
["Upgrade Catalyst To Epic (temp name)"] = {
327904,
},
["Vandalize"] = {
327907,
327909,
352300,
352301,
400218,
414764,
414766,
},
["VIPs: First Greeting [DNT]"] = {
327908,
},
["Ardenweald Seed"] = {
327910,
342202,
347694,
347758,
347759,
},
["[DNT] Boss Emote at Self"] = {
327917,
327919,
327931,
348198,
348199,
413949,
413950,
433730,
434632,
450897,
454994,
454995,
473908,
473914,
1237027,
1271781,
1280278,
1280592,
1308899,
1308900,
1308901,
1308920,
1308921,
1312015,
},
["Shadowghast Ring"] = {
327920,
332039,
332074,
338978,
},
["Shadowghast Necklace"] = {
327921,
332040,
332075,
338977,
},
["Entangling Mephiles"] = {
327923,
},
["Bastion Seed"] = {
327924,
},
["Trigger the Trap"] = {
327927,
327929,
346740,
},
["[DNT] Hold Chains"] = {
327933,
},
["Ash Ghoul"] = {
327936,
},
["Drain Colossus"] = {
327950,
327951,
},
["Scythe"] = {
327953,
343616,
343617,
343619,
343620,
343621,
},
["Condensed Anima Vial"] = {
327955,
327956,
327957,
327958,
327961,
},
["Bell Tribute Tracking Aura 01"] = {
327966,
},
["Purified Blessing of Grace"] = {
327974,
},
["Purified Blessing of Power"] = {
327975,
},
["Purified Blessing of Fortitude"] = {
327976,
},
["Steward Cooldown Reset [DNT]"] = {
327978,
},
["[DNT] Ping Clones"] = {
327986,
355399,
359441,
362004,
369242,
369245,
383702,
385433,
386337,
392852,
472669,
},
["[DNT] Cancel Conversation 01"] = {
327987,
},
["[DNT] Cancel Conversation 02"] = {
327988,
},
["[DNT] Cancel Conversation 03"] = {
327989,
},
["Improved Barkskin"] = {
327993,
},
["Resonant Lift"] = {
327994,
},
["Incoherent Memories"] = {
327996,
},
["[DNT] Override Volatile Faction"] = {
327997,
},
["Mod Speed -20%"] = {
327998,
},
["Mod Speed 50%"] = {
327999,
},
["Hurl Spores"] = {
328002,
342897,
},
["Carrying Trash"] = {
328006,
},
["Missile: Summon Trash Pile [DNT]"] = {
328007,
},
["Summon Trash Pile [DNT]"] = {
328008,
},
["Dump Trash [DNT]"] = {
328009,
},
["Smelly Trash Visuals [DNT]"] = {
328011,
},
["Binding Fungus"] = {
328012,
329917,
340635,
340636,
340637,
340639,
},
["Stagnant Fungus"] = {
328013,
329918,
},
["Fen Hatching"] = {
328017,
},
["Bloodlouse Charge"] = {
328018,
},
["Plague Bore"] = {
328019,
329001,
329240,
},
["Plagueborer Base"] = {
328020,
},
["Improved Moonfire"] = {
328023,
},
["Improved Wild Growth"] = {
328025,
},
["Carry Barrel, Blue Goo, Pour"] = {
328026,
},
["Carry Barrel, Blue Goo, With Kneeling"] = {
328027,
},
["Plaguefallen Eaten"] = {
328028,
},
["Questioned Bela [DNT]"] = {
328030,
},
["Launch Anima"] = {
328034,
},
["Saronite Bombardment"] = {
328038,
328039,
328040,
328043,
},
["\"Aid for the Forest\" Conversation"] = {
328045,
},
["Crush Soul"] = {
328046,
},
["Pods in Wagon"] = {
328049,
},
["[DNT] Teleport to Safe Loc"] = {
328052,
337273,
337279,
465544,
465691,
465797,
},
["Searing Turf"] = {
328054,
328055,
328056,
},
["Channel Weapon"] = {
328058,
328415,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 1h bag"] = {
328059,
},
["Feather Fury"] = {
328062,
},
["Empyreal Dive"] = {
328474,
328488,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 4h bag"] = {
328063,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - 8h bag"] = {
328064,
},
["9.0 Ardenweald - Garden - DEBUG - Gardentaur - weekly bag"] = {
328065,
},
["Kill Credit: Wagonmaster"] = {
328068,
},
["Snatch Armor"] = {
328069,
},
["Twigin's Ride"] = {
328070,
},
["Gorge Bite"] = {
328072,
328084,
},
["Cancel Vehicle Maintain"] = {
328073,
},
["Oribos Intro - Teleport to Arbiter's Room"] = {
328075,
},
["Oribos Intro - Teleport From Arbiter's Room"] = {
328076,
},
["Fall of the (un)Worthy"] = {
328079,
328086,
328089,
328090,
328091,
328103,
329864,
329866,
346432,
346436,
},
["Obliterating Shot"] = {
328080,
},
["Soul Death Explosion"] = {
328092,
328822,
},
["Pestilence Bolt"] = {
328094,
},
["Fall of the Unworthy"] = {
328096,
328098,
334015,
},
["Choofa"] = {
328097,
332649,
334756,
},
["Forgotten Forgehammer"] = {
328099,
328126,
328128,
328130,
328131,
345608,
},
["Finished Runeblade"] = {
328115,
},
["Reverse Cast Ride Seat 8"] = {
328121,
},
["Blessing of Summer"] = {
328123,
328620,
337438,
388007,
388009,
448227,
},
["Undying Stone"] = {
328124,
},
["Volatile Transformation"] = {
328125,
},
["Fodder to the Flame"] = {
328127,
328606,
329554,
329621,
329622,
329625,
329626,
329627,
329633,
330846,
330874,
330910,
333483,
335934,
336862,
342357,
350570,
350631,
350644,
391429,
391430,
},
["Return Crystal of Phantasms"] = {
328134,
},
["Impressive Influence"] = {
328136,
},
["Sightless Vision"] = {
328141,
328230,
},
["Raid Rot Object Cosmetics"] = {
328157,
},
["[DNT] Reset Ping Aura"] = {
328164,
387568,
},
["Maintain Distance"] = {
328165,
328168,
328182,
},
["[DNT] Player Tier Choice: Boss 1"] = {
328169,
},
["[DNT] Scene: Maw Exit"] = {
328172,
328173,
},
["Fungistorm"] = {
328176,
328177,
330422,
330423,
340480,
340481,
340492,
340633,
340634,
461446,
461447,
},
["Frigid Cold"] = {
328179,
328181,
},
["Gripping Infection"] = {
328180,
},
["Outline State"] = {
328183,
328184,
328185,
328186,
328187,
328188,
328189,
},
["Sergeant Krashj"] = {
328191,
},
["Hollowed Dredbat Horn"] = {
328192,
},
["Cancel Choofa"] = {
328199,
},
["Menacing Presence"] = {
328203,
328205,
441181,
441201,
},
["Vanquisher's Hammer"] = {
328204,
335939,
375884,
},
["[DNT] Ping Xandria to Fly Up in Separation Chamber"] = {
328208,
},
["[DNT] Begin Sin'dane Convo"] = {
328209,
},
["Razorshard Ice"] = {
328211,
328212,
},
["9.0 Ardenweald - Garden - Tutorial - Harvest Pod Kill Credit"] = {
328213,
},
["Ebon Clarion"] = {
328215,
328216,
328218,
328221,
328224,
},
["Kill Credit: Master Sha'lor"] = {
328228,
},
["Chisel Stone [DNT]"] = {
328229,
},
["Wild Spirits"] = {
328231,
328757,
328837,
337434,
},
["Standing Portal Visual A"] = {
328232,
},
["9.0 Oribos intro - Activate Bastion Gate - Credit"] = {
328234,
},
["Grounded Portal Visual A"] = {
328235,
},
["Trigger Portal Cosmetics A"] = {
328237,
},
["Dredger Tools"] = {
328241,
},
["[PH] Potency Conduit - Class - Spec - Potency Trait 1"] = {
328242,
},
["Shattering Ruby"] = {
328254,
335540,
},
["Let Go of the Past"] = {
328257,
328868,
328900,
},
["Ever Forward"] = {
328258,
328925,
328926,
},
["[DNT] Set World State: Tier 1"] = {
328259,
},
["Focusing Mantra"] = {
328261,
328738,
},
["Cleansed Vestments"] = {
328263,
},
["Bond of Friendship"] = {
328265,
458791,
},
["Combat Meditation"] = {
328266,
328908,
328913,
328917,
345861,
},
["[DNT] Set World State: Tier 2"] = {
328268,
},
["[DNT] Set World State: Tier 3"] = {
328269,
},
["[DNT] Set World State: Tier 4"] = {
328270,
},
["Wild Mark"] = {
328275,
},
["Blessing of the Seasons"] = {
328278,
329720,
329722,
388014,
388015,
388017,
395355,
440338,
},
["Blessing of Winter"] = {
328281,
328506,
388011,
388012,
432602,
},
["Blessing of Spring"] = {
328282,
388013,
},
["Nimble Dodge"] = {
328286,
},
["Bless Weapon"] = {
328288,
328292,
328293,
},
["Blessed Weapon"] = {
328289,
328290,
},
["Kyrian Abomination"] = {
328294,
},
["Greater Mending"] = {
328295,
},
["[DNT] Maldracite Tracking Aura"] = {
328297,
},
["[DNT] Remove a Stack of Maldracite Tracking Aura"] = {
328298,
},
["[DNT] Maldracite Ping"] = {
328299,
},
["Holy Restoration"] = {
328301,
},
["Scathe"] = {
328302,
},
["Sepsis"] = {
328305,
328306,
337440,
347037,
385408,
394026,
440332,
1269128,
},
["Wormhole A Summon"] = {
328308,
},
["Wormhole A Area Trigger"] = {
328309,
},
["Wormhole B Area Trigger"] = {
328310,
},
["[DNT] Summon Gormling"] = {
328311,
},
["Wormhole B Summon"] = {
328312,
},
["Wormhole Teleport A to B"] = {
328313,
},
["Wormhole Teleport B to A"] = {
328315,
},
["Furious Strike"] = {
328318,
456278,
},
["Overcharged Goliath Core"] = {
328321,
},
["Villainous Bolt"] = {
328322,
},
["Soul Torrent"] = {
328323,
328377,
328378,
},
["Recombobulation"] = {
328324,
362730,
362732,
},
["Bloody Javelin"] = {
328325,
328351,
328392,
328393,
328396,
},
["Clinging Spider"] = {
328326,
},
["Invigorating Anima"] = {
328328,
},
["Scrubbing Wall (w/ brush + bubbles)"] = {
328329,
},
["Forced Confession"] = {
328330,
328331,
},
["Dark Secrets"] = {
328332,
328336,
},
["Shade Teleport to Arena"] = {
328333,
},
["Scorching Entrance"] = {
328337,
345775,
},
["Call Venomfang"] = {
328338,
328651,
},
["Venomfang"] = {
328339,
402124,
1282281,
1282283,
1282287,
1291718,
1306635,
1306906,
},
["Venomfangs"] = {
328342,
328343,
},
["Ritual Circle"] = {
328346,
344211,
346453,
401445,
428052,
1259801,
},
["Sadist's Chorus"] = {
328348,
},
["Summon: Krusher"] = {
328349,
},
["Maintain Guardian: Krusher"] = {
328350,
},
["[DNT] Ping Krusher"] = {
328352,
},
["Update PZone Auras - Demon Creator - Long Range"] = {
328354,
},
["Summoning Complete"] = {
328355,
},
["Time to Go"] = {
328357,
348445,
1218046,
},
["[DNT] Sylvanas Poof"] = {
328360,
},
["Summon Horror"] = {
328368,
},
["[DNT] Flag Quest: Jaina's Staff"] = {
328372,
},
["Venompiercer"] = {
328380,
328394,
328395,
334900,
},
["Congealed Shell"] = {
328383,
},
["Summoning Intensifies"] = {
328389,
},
["Discharged Anima"] = {
328398,
328399,
328404,
328406,
},
["Stealthlings"] = {
328400,
328401,
328402,
},
["Stealthling"] = {
328403,
},
["Maw Corpses (DNT)"] = {
328405,
},
["Summon Shandris Feathermoon (DNT)"] = {
328407,
328408,
},
["Enveloping Webbing"] = {
328409,
328475,
},
["Sorrowful Burden"] = {
328413,
},
["Wormhole Teleport A to B Cover"] = {
328422,
},
["Wormhole Teleport B to A Cover"] = {
328423,
},
["Sintouched Anima"] = {
328424,
328494,
},
["Forging Runeblade"] = {
328427,
},
["Moonberry Blast"] = {
328430,
},
["Summon: Fearspinner"] = {
328433,
},
["Aura of Intimidation"] = {
328435,
},
["Permanent Stun/Death"] = {
328436,
},
["Dimensional Tear"] = {
328437,
328448,
328468,
328545,
342310,
362612,
362613,
362614,
362615,
362721,
364670,
},
["[DNT] Teleport: Forlorn Respite"] = {
328439,
328440,
335263,
},
["Permanent Drowned/Hanged"] = {
328443,
},
["[DNT] Ping: Mouths of Madness Started"] = {
328444,
},
["Rising Crescendo"] = {
328450,
328451,
},
["Diminuendo"] = {
328452,
328458,
334811,
336420,
351733,
},
["Oppression"] = {
328453,
328454,
362617,
},
["Lifting Chains"] = {
328456,
},
["Permanent Drowned/Impaled"] = {
328457,
334963,
334965,
343650,
343651,
},
["Permanent Impaled/Stun"] = {
328464,
},
["[DNT] Teleport LFG Dungeon: Path of Ascension"] = {
328476,
333914,
336473,
342278,
},
["Eyes on Target"] = {
328477,
328479,
},
["Danse Macabre"] = {
328480,
328485,
328495,
328497,
328500,
330959,
331006,
344181,
347215,
347217,
382528,
393969,
1217068,
1221039,
1221040,
1318836,
1318837,
1318838,
1318840,
1318841,
1318844,
1318960,
1320875,
1320876,
1320877,
1327885,
1327886,
1327887,
1327896,
1327914,
1327928,
1327977,
1328561,
1328562,
1328563,
1328564,
1328566,
1328571,
1328941,
1328942,
1328943,
},
["[DNT] Ping: Tentacles Kill DKs"] = {
328481,
},
["[DNT] Ping: DK Death"] = {
328482,
},
["Kill Credit: Droman Krelnor"] = {
328484,
},
["Invigorating Vapors"] = {
328490,
},
["Faerie Pomander"] = {
328491,
328499,
},
["Greater Holy Word: Sanctuary"] = {
328492,
328493,
},
["[DNT] Ping: Baine Recovers"] = {
328502,
},
["Stolen Memories"] = {
328504,
},
["Anima Feast"] = {
328505,
},
["Darkspeaker's Blessing"] = {
328507,
},
["Vorkai War Paint"] = {
328508,
},
["Slumberweb"] = {
328511,
328513,
},
["Gorm Whisperer"] = {
328515,
},
["Summon Shellguard"] = {
328516,
},
["[DNT] Revendreth Anima Cloud"] = {
328517,
},
["Archon's Grace"] = {
328521,
331963,
331965,
332422,
332463,
332645,
347460,
},
["Glowing Talk"] = {
328522,
},
["Offer Sinstone"] = {
328524,
},
["Divine Ascension"] = {
328530,
329541,
329543,
387560,
},
["Slicing Winds"] = {
328541,
389874,
391731,
397037,
433082,
433084,
433088,
433089,
433102,
433104,
433105,
433184,
433185,
433186,
435232,
435233,
435234,
435235,
435237,
435241,
435243,
435244,
435245,
435246,
435247,
435248,
435249,
435250,
435251,
435252,
435253,
435254,
1217407,
1217408,
1217409,
1217410,
1217411,
1217412,
1217413,
1248946,
},
["Dread Slug"] = {
328543,
328558,
341864,
},
["Untargetable"] = {
328544,
},
["Statue Collision"] = {
328551,
1237645,
},
["Summon Crusader Renn"] = {
328552,
328554,
},
["Mueh'zala's Forces"] = {
328560,
328594,
333057,
},
["Ambush Phase"] = {
328561,
435506,
},
["Teleport: The Master's Keep"] = {
328562,
},
["Teleport: Sinfall Exterior"] = {
328563,
},
["Ping Crusader Renn"] = {
328564,
328568,
},
["[DNT] Ping: Hidden Knives Complete"] = {
328565,
},
["Summon Quest Boss (DNT)"] = {
328569,
328570,
},
["Maw Explosion (DNT)"] = {
328571,
},
["Blazing Surge"] = {
328573,
328574,
329509,
329515,
329518,
345215,
394775,
394785,
},
["Shandris Ping (DNT)"] = {
328577,
},
["Smoldering Remnants"] = {
328578,
328579,
328600,
328658,
},
["Cleanup Area Triggers/Buffs"] = {
328581,
},
["Kyrian Glory"] = {
328582,
328587,
328588,
},
["Brownie Channeling"] = {
328589,
},
["Prance"] = {
328591,
333835,
343932,
344415,
},
["Boogie"] = {
328592,
333836,
343933,
},
["Sashay"] = {
328595,
333837,
343931,
},
["Shimmy"] = {
328596,
333838,
343934,
},
["Restore Power"] = {
328602,
},
["Endmire Leeching"] = {
328603,
},
["Learn Summon Steward"] = {
328604,
},
["Unstoppable Conflict"] = {
328605,
},
["Group Conversation: Ambush 3 Exit [DNT]"] = {
328608,
},
["Tribute Tracking Aura 02"] = {
328609,
},
["Conversation: Boss Spawn [DNT]"] = {
328611,
},
["Conversation: Boss Death [DNT]"] = {
328612,
},
["Sarah test"] = {
328613,
},
["Group Conversation: Ambush Boss Exit [DNT]"] = {
328617,
},
["Conversation: Speed Up [DNT]"] = {
328618,
},
["Ping: Start Boss [DNT]"] = {
328619,
},
["Theotar Diary: Blocker Aura [DNT]"] = {
328621,
},
["Blessing of Autumn"] = {
328622,
388010,
},
["Theotar Diary: Kind [DNT]"] = {
328623,
328676,
},
["Theotar Diary: Funny [DNT]"] = {
328624,
328677,
},
["Theotar Diary: Mean [DNT]"] = {
328625,
328675,
},
["Theotar Diary: Flirty [DNT]"] = {
328626,
328678,
},
["Theotar Diary: Serious [DNT]"] = {
328627,
328674,
},
["Theotar Diary: Read 01 [DNT]"] = {
328628,
},
["Theotar Diary: Read 02 [DNT]"] = {
328631,
},
["Theotar Diary: Read 03 [DNT]"] = {
328632,
},
["Theotar Diary: Read 04 [DNT]"] = {
328633,
},
["[DNT] Kill Credit: Teleport to Second Floor"] = {
328638,
},
["Pouring Potion"] = {
328640,
328641,
},
["[DNT] Bors Death Ping"] = {
328642,
},
["[DNT] Bors Lich Ping"] = {
328643,
},
["[DNT] Becoming - To Lich or Not To Lich"] = {
328644,
},
["Summon Adrestes"] = {
328647,
},
["Shandris Linger (DNT)"] = {
328649,
},
["Reset Interaction [DNT]"] = {
328650,
},
["[DNT] Yar Ping"] = {
328652,
},
["Burning Fixation"] = {
328654,
328655,
},
["Quest Invisibility 29 (DNT)"] = {
328656,
},
["Smoldering Plumage"] = {
328659,
329470,
341254,
},
["Gushing Slime"] = {
328660,
328661,
472679,
},
["Slime Coated"] = {
328662,
},
["[DNT] Impact Gormling"] = {
328668,
},
["Improved Roll"] = {
328669,
},
["Hasty Provocation"] = {
328670,
},
["Override Energy Bar Color + Energize (Orange)"] = {
328671,
},
["Theotar Diary: Clear All Writing Quests [DNT]"] = {
328672,
},
["9.0 Oribos intro - Activate Bastion Gate"] = {
328679,
},
["Tribute Tracking Aura 03"] = {
328681,
},
["Cancel Aura Points 0 @ Demon Creator [DNT]"] = {
328683,
357384,
},
["[DNT] Ping Steward 01"] = {
328694,
},
["[DNT] Ping Steward 02"] = {
328695,
},
["[DNT] Ping Steward 03"] = {
328696,
},
["[DNT] Ping Steward 04"] = {
328697,
},
["[DNT] Ping Steward 05"] = {
328698,
},
["[DNT] Ping Steward 06"] = {
328699,
},
["Start Climb"] = {
328700,
},
["9.0 Carry Maldraxxus Bomb"] = {
328701,
},
["Vine Ladder"] = {
328703,
328710,
},
["Scribe"] = {
328706,
328707,
328709,
},
["Shattering Blink"] = {
328711,
328714,
328715,
328727,
328750,
},
["Play RTC: Audience with the Queen"] = {
328713,
328716,
},
["Dome of Ancient Shadow"] = {
328718,
},
["Mortal Dance"] = {
328725,
356608,
},
["Dark Lotus"] = {
328726,
328728,
328729,
328740,
},
["Road Medallion"] = {
328730,
},
["Phoenix Embers"] = {
328731,
},
["Aerial Ritual"] = {
328734,
},
["Fragment of Radiance"] = {
328735,
328737,
328753,
328754,
},
["Summon a Phoenix"] = {
328739,
},
["Darkmoon Deck: Indomitable"] = {
328741,
},
["Sipping Slowly"] = {
328743,
},
["Play RTC: Soulbind with Nadjia"] = {
328744,
},
["AI Cast: Drink Tea [JDA]"] = {
328746,
},
["Kill Credit: Soulbind with Nadjia"] = {
328747,
},
["[DNT] Placeholder: Glittering Falls"] = {
328751,
},
["Repulsive Visage"] = {
328756,
},
["Anima Acorn Energy Level"] = {
328765,
},
["Anima Absorption"] = {
328766,
328793,
},
["Improved Survival Instincts"] = {
328767,
},
["Credit: Speak with Moonberry"] = {
328771,
},
["Devouring Ambush"] = {
328773,
},
["Amplify Curse"] = {
328774,
},
["Hold Rope"] = {
328775,
},
["Webspinner Song"] = {
328777,
328778,
328779,
328780,
328781,
328782,
},
["Edge of Annhiliation Cosmetic"] = {
328786,
349296,
},
["Carry Soul"] = {
328787,
330043,
},
["Throw Soul"] = {
328788,
},
["[DNT] Teleport: Frozen Throne"] = {
328796,
},
["Worldbreaking Movement Force"] = {
328798,
},
["9.0 Oribos intro - Activate Bastion Gate - Overseer"] = {
328800,
},
["Edge of Annhiliation Movement Force"] = {
328801,
},
["Anima Acorn 01 Empty (DNT)"] = {
328802,
},
["[DNT] Teleport to Middle"] = {
328804,
},
["[DNT] Teleport to Bottom"] = {
328805,
},
["Anima Acorn 01 Full  (DNT)"] = {
328812,
},
["Anima Acorn 02 Empty (DNT)"] = {
328814,
},
["Anima Acorn 02 Full (DNT)"] = {
328816,
},
["Anima Acorn 03 Empty (DNT)"] = {
328817,
},
["Anima Acorn 03 Full (DNT)"] = {
328818,
},
["Anima Acorn 04 Empty (DNT)"] = {
328819,
},
["Anima Acorn 04 Full (DNT)"] = {
328820,
},
["Anima Acorn 05 Empty (DNT)"] = {
328821,
},
["Anima Acorn 05 Full (DNT)"] = {
328823,
},
["Anima Acorn Determiner (DNT)"] = {
328824,
},
["[DNT] Bolvar Stand"] = {
328827,
},
["Ping - Demoralized Soldier"] = {
328828,
328838,
328922,
},
["Acorn Filled (DNT)"] = {
328829,
},
["[DNT] Dummy Interact Aura"] = {
328830,
},
["Reaper's Dance"] = {
328831,
328833,
},
["[DNT] Kill Credit: Chore"] = {
328834,
},
["[DNT] Ping Chore 01"] = {
328835,
},
["Commanding Presence"] = {
328839,
330545,
330546,
355228,
355231,
1305007,
1305008,
},
["Steward Hold Broom (NOT SWEEPING ANIM)"] = {
328841,
},
["[DNT] Cancel Channel Anima (Ritual Bones)"] = {
328843,
},
["Dying Rage"] = {
328846,
},
["Pod Filled (DNT)"] = {
328849,
},
["[DNT] Cancel Revendreth Anima Beam"] = {
328850,
},
["[DNT] Anima Canister Ping"] = {
328851,
},
["Bound by Iron"] = {
328852,
},
["[DNT] Nightmare Mist"] = {
328855,
},
["Exsanguinating Bite"] = {
328857,
328887,
328912,
328914,
328915,
},
["Releasing Anima"] = {
328858,
},
["Wake Zayhad"] = {
328862,
328881,
331633,
},
["Cancel Moonberry"] = {
328863,
},
["[DNT] Shard of Domination 01"] = {
328866,
359553,
},
["Dark Bolt Volley"] = {
328869,
329401,
339911,
341390,
342160,
},
["Creeping Sins"] = {
328873,
328875,
328879,
328884,
},
["[DNT] Shard of Domination 02"] = {
328874,
359554,
},
["[DNT] Shard of Domination 03"] = {
328876,
359555,
},
["[DNT] Shard of Domination 04"] = {
328877,
359556,
},
["Edge of Annhiliation"] = {
328878,
328899,
328971,
},
["Dormant -> Wake [DNT]"] = {
328883,
},
["Greater Castigation"] = {
328885,
328889,
328890,
328894,
332871,
},
["Teleport: No Maw"] = {
328886,
},
["[DNT] Shard Base FX"] = {
328888,
359552,
},
["A Gilded Perspective"] = {
328891,
},
["[DNT] Shard of Domination Main"] = {
328892,
359557,
},
["Remornia"] = {
328895,
330871,
378018,
},
["[DNT] Domination Beam"] = {
328896,
},
["Burgeoning Ambition"] = {
328902,
},
["Destroy Maldracite"] = {
328905,
},
["Envious Glimmer"] = {
328906,
328981,
},
["[DEBUG] Teleport Downstairs"] = {
328907,
},
["Animated Sword"] = {
328916,
},
["Summon Dreamweaver (DNT)"] = {
328918,
328919,
},
["Weapon Rack [DNT]"] = {
328920,
},
["Blood Shroud"] = {
328921,
340036,
343995,
},
["Fae Transfusion"] = {
328923,
328928,
328930,
328933,
337441,
},
["Periodic Check Demon Creator Distance (DNT)"] = {
328924,
},
["Discard"] = {
328931,
1218638,
1280594,
1280599,
1280623,
1280653,
1280654,
},
["Follow Its Lead"] = {
328932,
329099,
},
["Summon Dark Magic"] = {
328938,
},
["Summon Spriggan Flower 02"] = {
328939,
},
["Summon Spriggan [DNT]"] = {
328942,
342036,
},
["TEMP MAW RUN"] = {
328943,
},
["Anima Crash"] = {
328946,
328947,
},
["Zone of Decay"] = {
328948,
328958,
},
["[DNT] Necro Zone Ping"] = {
328949,
},
["[DNT] Blood Loss"] = {
328961,
},
["Distance Check (DNT)"] = {
328966,
328967,
328968,
},
["Defensive Posture"] = {
328970,
},
["Return Worldbreaker Gavel"] = {
328972,
329775,
},
["Cancel Dreamweaver (DNT)"] = {
328973,
},
["Animated Speed"] = {
328978,
},
["Hanging Chain [DNT]"] = {
328982,
},
["Zealous"] = {
328983,
328987,
},
["[DNT] Portal Trigger"] = {
328984,
329018,
},
["Ritual of Agony"] = {
328985,
},
["Violent Detonation"] = {
328986,
},
["Summon Dreadhound"] = {
328988,
},
["Trigger Portal Cosmetics B"] = {
328989,
},
["Standing Portal Visual B"] = {
328990,
},
["Grounded Portal Visual B"] = {
328991,
},
["[DNT] Ping Chore 02"] = {
328992,
},
["[DNT] Ping Chore 03"] = {
328993,
},
["[DNT] Ping Chore 04"] = {
328995,
},
["[DNT] Ping Chore 05"] = {
328996,
},
["[DNT] Ping Chore 06"] = {
328997,
},
["Cancel Gather Shadows"] = {
328999,
},
["Echoing Sonar"] = {
329002,
329005,
329362,
343022,
},
["General Alver"] = {
329003,
333642,
},
["Signal the Attack"] = {
329006,
},
["Maestro"] = {
329009,
},
["Call Retreat"] = {
329011,
},
["Prideful Sins"] = {
329012,
},
["Prideful Life Coveting"] = {
329014,
},
["Prideful Mana Coveting"] = {
329015,
},
["Extracting Memory"] = {
329017,
329019,
329021,
334021,
336568,
336571,
336678,
336679,
337132,
337138,
337365,
337366,
337487,
337489,
339387,
339388,
339568,
339569,
339817,
339821,
340372,
340373,
340386,
340387,
},
["Extra Sticky Spidey Webs"] = {
329023,
},
["Quest Tracker Meatball"] = {
329025,
335483,
},
["[DNT] Maw Dissolve"] = {
329026,
352986,
},
["Limited Holy Resistance"] = {
329028,
},
["Missile: Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329029,
},
["Periodic: Cast Missile (Flavor, Level Up) [DNT]"] = {
329030,
},
["Summon Manifestation (Flavor, Level Up) [DNT]"] = {
329031,
},
["Raise Goblet - Dredgers"] = {
329034,
},
["Guillotine <NYI>"] = {
329036,
},
["Bloodrage"] = {
329038,
465211,
},
["Emerald Slumber"] = {
329042,
378424,
},
["Jetpack Cosmetic Jump"] = {
329043,
329050,
329051,
329052,
329053,
},
["Luxurious Feather"] = {
329049,
},
["Credit/summon maintains: Speak with Moonberry"] = {
329054,
},
["Shadow Mending <NYI>"] = {
329056,
},
["Shadowy Rabbit's Paw"] = {
329058,
},
["Shrinking Spores"] = {
329059,
},
["Stamina Spores"] = {
329060,
},
["Strengthening Spores"] = {
329062,
},
["Send Event: Flowers placed"] = {
329063,
},
["Credit: Flowers placed"] = {
329064,
},
["Summon: Moonberry"] = {
329067,
},
["Water Walk Cosmetic"] = {
329068,
},
["Distance Check Aura"] = {
329069,
},
["Cancel Distance Check Aura"] = {
329070,
},
["Ping Fae to do Start Text (DNT)"] = {
329071,
},
["Ping Fae to do Leave Combat Text (DNT)"] = {
329072,
},
["Ping Fae to do Death Text (DNT)"] = {
329073,
},
["Gutting Hydra"] = {
329074,
329075,
},
["Credit - Nadjia is hiding [DNT]"] = {
329076,
},
["Update Zone Aura After 0.5 Sec (DNT)"] = {
329077,
345054,
},
["Keg Explosion"] = {
329084,
},
["Hazy"] = {
329086,
},
["Hazy Brew"] = {
329087,
},
["Carrying Keg"] = {
329088,
},
["Seed of Extinction"] = {
329090,
},
["Summon: Frightened Sylvar"] = {
329091,
},
["Maintain: Frightened Sylvar"] = {
329092,
},
["Cancel Frightened Sylvar"] = {
329093,
},
["Cancel Everything on Abandon"] = {
329094,
329403,
},
["Broker Curator Pick Up Orb"] = {
329095,
},
["Mirror Teleport"] = {
329097,
329203,
329306,
329346,
329456,
332561,
336062,
338073,
338074,
348362,
},
["Broker Picked Up Orb Player Vehicle Record"] = {
329101,
},
["Battle Horn"] = {
329102,
},
["Extinction"] = {
329107,
1238764,
1238765,
1238766,
1238773,
1238774,
1238775,
1245734,
1252455,
},
["[DNT] Pelagos Vehicle Cancel"] = {
329108,
},
["Telekinetic Onslaught"] = {
329109,
329113,
329168,
329170,
329171,
329172,
329258,
1237642,
},
["[DNT] Kleia Vehicle"] = {
329114,
345564,
},
["[DNT] Kleia Vehicle Cancel"] = {
329115,
},
["[DNT] Mikanikos Vehicle"] = {
329117,
345565,
345570,
345571,
345724,
},
["[DNT] Mikanikos Vehicle Cancel"] = {
329118,
},
["Treasure Boss Placeholder"] = {
329119,
},
["Tsunami Relic"] = {
329576,
329579,
330988,
},
["[UNUSED]The Battle for Lordaeron: Unlearned Taxi to Nathanos atop the Gates of Orgrimmar"] = {
329120,
},
["Teleport: Chalice District"] = {
329125,
},
["Escaped"] = {
329126,
},
["Leeching Sting"] = {
329127,
},
["Portal to Ardenweald"] = {
329128,
462480,
},
["Portal to Revendreth"] = {
329130,
1251565,
},
["Anima Expulsion"] = {
329131,
335721,
339768,
344489,
},
["Portal to Oribos"] = {
329132,
329135,
332557,
359412,
361238,
},
["[DNT] Bron Pet"] = {
329133,
},
["Drop Seed of Extinction"] = {
329134,
},
["Picked Up Orb Snare"] = {
329137,
},
["[DNT] Start Encounter"] = {
329138,
329159,
329160,
343896,
343899,
343900,
343902,
343904,
343906,
343907,
343908,
343909,
343910,
},
["Harvest Key"] = {
329140,
},
["Maintain: Chasing Spriggans"] = {
329141,
329148,
329150,
329152,
},
["Summon: Chasing Spriggans"] = {
329143,
329149,
329153,
329154,
},
["Cancel Chasing Spriggans"] = {
329144,
},
["Soulwrought Studs"] = {
329146,
},
["Animate Guardian"] = {
329151,
},
["Cover Maintain: Chasing Spriggans"] = {
329155,
},
["Teleport Cover"] = {
329157,
},
["Essence Rain"] = {
329162,
329164,
329166,
},
["Hydrodynamic Accelerator"] = {
329169,
},
["I warned you..."] = {
329174,
},
["Face The Consequences!"] = {
329175,
},
["Facing The Consequences"] = {
329176,
},
["Spidies!"] = {
329177,
},
["Carrying Shard"] = {
329185,
329254,
329255,
329257,
361730,
361813,
361822,
361825,
},
["Baleful Resonance"] = {
329204,
329205,
329206,
329221,
329231,
},
["Unbound Fortitude"] = {
329207,
},
["Lure Gormling"] = {
329209,
},
["Voracious Culling Blade"] = {
329213,
329214,
},
["Slime Lunge"] = {
329215,
329216,
329217,
330026,
},
["Staff Orders Done [DNT]"] = {
329218,
},
["Ping Faun [DNT]"] = {
329219,
},
["Create Guest List Item [DNT]"] = {
329229,
},
["Credit - Elevator Used [DNT]"] = {
329230,
},
["Command Vorpalia"] = {
329235,
},
["Commanding Vorpalia"] = {
329236,
},
["Mask of Sheer Terror"] = {
329237,
},
["Volatile Phantasm"] = {
329241,
329242,
329281,
},
["Root of Extinction"] = {
329243,
329769,
329770,
329773,
329832,
329982,
},
["Moonberry Ping Self"] = {
329259,
},
["Oribos - Portal Between Floors - UP - South"] = {
329261,
},
["Portal between Floors"] = {
329265,
347653,
347656,
},
["Misshapen Mirror"] = {
329268,
335253,
},
["[DNT] Play Conversation"] = {
329269,
330878,
359479,
359785,
361129,
361325,
361861,
363802,
363930,
363931,
364054,
364055,
364057,
364067,
364071,
364081,
365077,
365078,
365280,
367957,
367958,
368006,
368705,
368711,
368753,
368827,
368886,
369122,
371661,
373695,
373696,
373718,
373848,
373849,
374072,
374434,
374838,
374970,
377627,
383322,
383449,
383456,
384107,
386234,
389109,
389110,
394380,
414329,
418406,
421347,
429209,
429210,
429212,
429213,
429218,
434535,
435540,
435541,
440700,
440897,
441905,
470570,
470704,
470773,
1239341,
1247300,
1247369,
1249264,
1250237,
1262046,
1279017,
1279055,
1279388,
1279389,
1279390,
1281315,
1287158,
1288556,
1288827,
1320857,
},
["[DNT] Credit: Shard 01"] = {
329270,
},
["[DNT] Credit: Shard 02"] = {
329271,
},
["[DNT] Credit: Shard 03"] = {
329272,
},
["[DNT] Credit: Shard 04"] = {
329273,
},
["Phantasmic Detonation"] = {
329274,
},
["Shrieking Flagon"] = {
329275,
329277,
329278,
347335,
},
["Credit - Other Books Found [DNT]"] = {
329279,
},
["[DNT] Event: Frozen Throne Phase Reset"] = {
329280,
},
["Revendreth Alpha Capper"] = {
329282,
},
["Umbral Ear Trumpet"] = {
329283,
},
["Credit - Book A (Divine) Found Credit  [DNT]"] = {
329285,
},
["Credit - Book B (Logic) Found Credit  [DNT]"] = {
329286,
},
["Credit - Book C (Varietals) Found Credit  [DNT]"] = {
329287,
},
["Music of Bastion"] = {
329289,
344873,
344893,
344894,
344895,
344896,
344897,
344912,
},
["Kyrian Harp"] = {
329290,
},
["Kyrian Instruments: Benevolent Gong"] = {
329291,
},
["Vorpal Blades"] = {
329292,
329297,
329311,
},
["Vorpal Wound"] = {
329293,
},
["Dummy - Only Peaceful"] = {
329294,
},
["Gluttonous Miasma"] = {
329295,
329298,
329314,
330287,
330537,
330578,
330590,
332137,
332142,
332900,
339889,
1221190,
1221191,
},
["Dread Wrath"] = {
329296,
},
["Pandemonium Loop"] = {
329300,
},
["Anima Volley"] = {
329301,
329304,
},
["Vorpal Blades Sword Cosmetic"] = {
329302,
},
["Vorpal Blade Cover"] = {
329303,
},
["Necrotic Beam"] = {
329308,
1318847,
},
["Statue Tribute Tracking Aura 001 - Vestibule of Eternity"] = {
329313,
},
["Vorpal Blade"] = {
329315,
},
["Dreamtenders Move (DNT)"] = {
329317,
},
["Feign Death (Sitting)"] = {
329320,
},
["Shattered Anima"] = {
329323,
},
["Receive Animacone (DNT)"] = {
329327,
329342,
},
["Dredger Mucking 101"] = {
329329,
},
["Gibbering Skull"] = {
329335,
},
["The Jailer's Fury"] = {
329338,
329339,
},
["Copy Item Visuals Example"] = {
329341,
},
["Finished Infusing (DNT)"] = {
329343,
},
["Credit: Speak with Korenth"] = {
329344,
},
["Signet of Tormented Kings"] = {
329345,
335266,
347829,
382949,
382950,
},
["Harmonious Harp"] = {
329348,
329354,
329472,
},
["Indomitable Phalanx"] = {
329352,
},
["No Drinking [DNT]"] = {
329355,
},
["Overburdened [DNT]"] = {
329359,
},
["Scoreboard [DNT]"] = {
329363,
},
["[INTERNAL, DNT] Blood Full"] = {
329371,
},
["[INTERNAL, DNT] Blood Empty"] = {
329372,
},
["Credit: Speak with Corl"] = {
329389,
},
["Credit: Speak with Corl 2"] = {
329390,
},
["Stalker's Trap"] = {
329392,
329393,
329394,
},
["Darkest Secrets"] = {
329396,
},
["Bind Essence"] = {
329397,
},
["Pandemonium"] = {
329398,
387509,
},
["Credit: Speak with Upset Sylvar"] = {
329399,
},
["Credit: Examine Elder"] = {
329400,
},
["Umbral Release"] = {
329402,
},
["Black Rain"] = {
329404,
329407,
329409,
329410,
339905,
339906,
339907,
339908,
341353,
341460,
341478,
341479,
},
["Maintain: Upset Sylvar"] = {
329405,
},
["Summon: Upset Sylvar"] = {
329406,
},
["Cancel Upset Sylvar"] = {
329408,
},
["Cancel Phase Shift & Despawn"] = {
329412,
331832,
},
["Draw Forth"] = {
329415,
},
["Death Harvester"] = {
329416,
329417,
359117,
},
["The Lost of Art of Mirrors"] = {
329427,
},
["Scales of Trauma"] = {
329428,
329429,
329457,
},
["Darkmoon Deck: Voracity"] = {
329446,
},
["Voracious Lethargy"] = {
329449,
},
["Drop Plate [DNT]"] = {
329451,
},
["Ogundimu's Fist"] = {
329452,
329454,
},
["Opening Rift"] = {
329461,
329462,
329463,
329464,
345031,
348402,
},
["Theotar's Tea Set"] = {
329473,
},
["Holding Theotar's Tea Platter"] = {
329474,
},
["[DNT] Ritual Stance"] = {
329476,
},
["Carrying Dishes"] = {
329477,
},
["Singing Stones of Battle"] = {
329482,
},
["Singing Stones of Courage"] = {
329483,
},
["Singing Stones of Intimidation"] = {
329484,
},
["Singing Stones of Bravery"] = {
329485,
},
["Singing Stones of Terror"] = {
329486,
},
["Ardenweald Covenant Ability"] = {
329487,
},
["Singing Stones of Unnerving"] = {
329488,
},
["Singing Stones"] = {
329489,
},
["Slumberwood Band"] = {
329490,
329491,
329492,
},
["Catastrophic Throes"] = {
329494,
329496,
},
["Life Barrier"] = {
329510,
},
["Swift Slash"] = {
329516,
},
["Deadened Earth"] = {
329534,
},
["Proc"] = {
329535,
329546,
},
["Rotbriar Sprout"] = {
329536,
329540,
329548,
},
["Essence of the Ancestors"] = {
329537,
},
["Astral Bulwark"] = {
329538,
377933,
},
["Cracked Reservoir"] = {
329539,
},
["Essence Overflow"] = {
329561,
},
["Fooled you!"] = {
329562,
},
["Summon Essence Font"] = {
329565,
},
["Theotar's Toasting Cup"] = {
329568,
},
["Flames of the Cauldron"] = {
329572,
378266,
},
["Vial of Soothing Waters"] = {
329573,
},
["Bottle of Swirling Maelstrom"] = {
329580,
350121,
350122,
},
["Toast Guest"] = {
329581,
},
["Throw Fragment"] = {
329582,
384279,
},
["Create Brewfest Beer Pretzel"] = {
329583,
},
["Brewfest Pretzel Bowl"] = {
329585,
},
["Kill credit and send swap event 1"] = {
329587,
},
["Fragments of Obscurity"] = {
329588,
},
["Planar Dissonance"] = {
329589,
},
["Elemental Core"] = {
329590,
329591,
329592,
},
["Brewfest Beer Pretzel"] = {
329593,
},
["Send swap event 2"] = {
329594,
},
["Leeching Lilypad"] = {
329595,
329596,
330512,
},
["Charge Detonated"] = {
329600,
},
["Stirred Up"] = {
329610,
},
["Fungarian Channel"] = {
329611,
329818,
},
["Aggro Conversation"] = {
329614,
},
["Leave Combat Conversation"] = {
329616,
},
["Unleashed Volatility"] = {
329618,
339552,
},
["The Jailer's Directive"] = {
329628,
},
["Fixate Ping Spell"] = {
329629,
},
["Darkwing Assassin"] = {
329630,
330340,
330341,
330342,
},
["Transform: Darkwing Assassin"] = {
329631,
330343,
330344,
330345,
},
["Light-Infused Egg"] = {
329632,
},
["Combine Motes"] = {
329634,
},
["Hunting Talons"] = {
329635,
329642,
},
["Hardened Stone Form"] = {
329636,
329808,
},
["Soul Sapper"] = {
329645,
},
["Riding Vehicle 1"] = {
329653,
},
["[DNT] Missteps Lich Ping"] = {
329658,
},
["[DNT] Kill Credit: Throwin Skull"] = {
329660,
},
["Anima-tinged Bite"] = {
329672,
},
["Screech From Beyond"] = {
329679,
},
["Ping - Soldier Talk"] = {
329683,
},
["Wailing Visage"] = {
329689,
},
["Draka's Battlehorn"] = {
329690,
350532,
350536,
350537,
350539,
350540,
350546,
355358,
},
["Gravimetric Scrambler"] = {
329692,
330742,
330744,
339672,
341765,
},
["Enduring Spirit"] = {
329693,
},
["GGO - FX Test Beam"] = {
329694,
},
["Crystal of Phantasms Cosmetic Missile"] = {
329695,
},
["Begin the Chorus"] = {
329697,
},
["Weighty Swipe"] = {
329698,
},
["[DNT] Ritual Gone Wrong Inclusion"] = {
329700,
},
["Dread Orb"] = {
329703,
329704,
329705,
},
["Creeping Tendrils"] = {
329707,
329709,
329710,
},
["Crimson Chorus"] = {
329711,
329785,
329807,
329810,
344803,
344806,
344820,
},
["Dread Orb Targeting"] = {
329712,
},
["\"Origins\" Dreamer Conversation"] = {
329713,
},
["Free Enslaved Construct"] = {
329714,
},
["\"Future\" Dreamer Conversation"] = {
329715,
},
["Darkwing Aggressor"] = {
329716,
342300,
342303,
342304,
},
["Transform: Darkwing Aggressor"] = {
329717,
342302,
342305,
342306,
},
["Moonberry's News (DNT)"] = {
329721,
},
["Redirected Anima"] = {
329724,
342802,
342814,
},
["Rimeblood"] = {
329726,
329728,
},
["Stoneshape"] = {
329727,
},
["Untaintable Waters"] = {
329732,
329767,
},
["Caustic Liquid"] = {
329737,
329756,
},
["Disrupt Rift"] = {
329763,
},
["Partial Reconstruction"] = {
329766,
},
["Chains of Devastation"] = {
329768,
329771,
329772,
336735,
336736,
336737,
},
["Ascendant Phial"] = {
329776,
330752,
},
["Phial of Patience"] = {
329777,
330749,
},
["Pointed Courage"] = {
329778,
330511,
335171,
335172,
},
["Resonant Accolades"] = {
329781,
330859,
},
["Devourer Rift"] = {
329782,
},
["Cleansing Rites"] = {
329784,
330921,
330927,
},
["Road of Trials"] = {
329786,
330896,
},
["Deathseer's Whip"] = {
329789,
347646,
},
["Hysterical Teleport"] = {
329790,
329871,
},
["Valiant Strikes"] = {
329791,
330942,
330943,
330944,
330945,
331449,
347664,
},
["Jetpack On"] = {
329792,
},
["Mawrats on Ice"] = {
329793,
329794,
},
["Covenant Empower (DNT)"] = {
329795,
329876,
},
["String of Fangs and Talons"] = {
329796,
},
["Spawn Defenders"] = {
329797,
},
["Deeptremor Stone"] = {
329798,
336739,
},
["Circlet of Weeds"] = {
329799,
},
["Steelwood Slab"] = {
329800,
},
["Moon-Spirit Essence"] = {
329802,
},
["Plague-Hardened Hide"] = {
329803,
},
["Wind Drift"] = {
329804,
},
["Shield of Spirits"] = {
329805,
329806,
},
["Spike of the Ice Guardian"] = {
329811,
329814,
},
["[DNT] Viren Ping"] = {
329812,
},
["[DNT] Kill Credit: Chest 1"] = {
329813,
},
["Affinity Stones"] = {
329815,
334586,
334596,
334597,
334598,
},
["Flowing Streams"] = {
329817,
},
["Wings Cosmetic"] = {
329819,
},
["Bastion Arena PvP Reaction Trigger"] = {
329820,
},
["PvP Bastion Arena Death Bell  (Sound Only)"] = {
329821,
},
["[DNT] Random FX"] = {
329822,
329823,
},
["Animate Crossbow"] = {
329825,
},
["[DNT] Summon Jaina Tornado"] = {
329826,
},
["Trigger Portal Cosmetics C"] = {
329828,
},
["Standing Portal Visual C"] = {
329829,
},
["Grounded Portal Visual C"] = {
329830,
},
["Seeds of Extinction"] = {
329834,
340787,
340788,
},
["Obliterating Rift"] = {
329835,
332375,
},
["Anima Scoop"] = {
329837,
},
["Stake"] = {
329842,
329881,
329882,
329884,
},
["Detection Safety"] = {
329854,
},
["[DNT] Jaina Tornado Visual"] = {
329856,
},
["Deathseer's Satchel"] = {
329857,
},
["GGO - Test Decal"] = {
329859,
},
["Overwhelming Depression"] = {
329867,
},
["Shadowgrasp Totem"] = {
329872,
329878,
331523,
331532,
331537,
},
["Arcane Whirlwind"] = {
329874,
},
["Release Chain"] = {
329880,
},
["Blackened Boulder"] = {
329883,
329886,
},
["[DNT] Test"] = {
329891,
373355,
418250,
430110,
438001,
449362,
464459,
465327,
465876,
466293,
1223990,
1226309,
1230329,
1255782,
1264092,
1283963,
},
["[DNT] Jaina Precast"] = {
329892,
},
["[DNT] Arcane Explosion"] = {
329893,
329894,
1300430,
1300447,
1302724,
1302725,
},
["Glimr"] = {
329900,
},
["Port to Oribos"] = {
329911,
},
["Grow Cosmetic"] = {
329928,
329931,
330424,
},
["Port to Bastion"] = {
329932,
},
["Port to Maldraxxus"] = {
329935,
},
["Deathseer Choker"] = {
329937,
329941,
},
["Port to Ardenweald"] = {
329942,
370341,
},
["Port to Revendreth"] = {
329945,
},
["Dimensional Tear Clear Active Portals"] = {
329947,
},
["Port to the Maw"] = {
329948,
353627,
},
["Blood of Heroes"] = {
329949,
329950,
},
["Training Complete"] = {
329954,
},
["Cancel Basalt Form"] = {
329956,
},
["Cancel Granite Form"] = {
329957,
},
["Petrus Ring"] = {
329959,
},
["Lycara's Bargain"] = {
329960,
329961,
},
["Furious Spirits"] = {
329962,
},
["Deathseer's Reins"] = {
329963,
},
["Oath of Druids"] = {
329968,
},
["Sylvatican Charm"] = {
329969,
},
["Orbit Breaker"] = {
329970,
383197,
1303480,
},
["[Internal, DNT] Cower Safety Infinite"] = {
329979,
},
["Client Scene Check (DNT)"] = {
329980,
},
["Movement Force Immunity Dummy"] = {
329981,
},
["Rock Claw"] = {
329985,
},
["Saronite Ore"] = {
329988,
},
["Craggy Swipe"] = {
329990,
},
["Deep Scrying"] = {
329991,
329992,
},
["Vorpal Blades Boss Periodic"] = {
329993,
},
["Living Enemies Check"] = {
329995,
},
["+20 Shadowlands Engineering"] = {
329998,
},
["Ride Droman (DNT)"] = {
329999,
347085,
},
["Dredger Servant"] = {
330002,
330107,
330139,
330294,
},
["Hysterical Ruse"] = {
330003,
},
["Shadow Ball"] = {
330004,
},
["Catch Player (DNT)"] = {
330007,
},
["Successful Dunk"] = {
330009,
},
["Souls Small Placeholder"] = {
330015,
330017,
330018,
},
["Blocker Aura: Random Actions [DNT]"] = {
330028,
},
["Gorgoan Lament"] = {
330029,
330030,
341261,
347168,
},
["Steward's Silver Key"] = {
330032,
},
["Command: Massacre"] = {
330041,
330042,
},
["Soulguard Braziers"] = {
330046,
},
["Ping Guests"] = {
330047,
},
["Cosmetic Hanging Chain"] = {
330050,
331278,
},
["Activate Brazier [DNT]"] = {
330051,
},
["Ride Stag (DNT)"] = {
330052,
330054,
332776,
},
["Ping Dredger [DNT]"] = {
330053,
},
["Slammed!"] = {
330055,
},
["Concentrated Plague"] = {
330065,
330069,
330085,
330133,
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
["[DNT] Hold Runeblade"] = {
330070,
},
["Plague-Tipped Arrows"] = {
330071,
330079,
330082,
330095,
331253,
},
["Weapon Tracker"] = {
330075,
},
["Unbound Changeling"] = {
330080,
330131,
330729,
330730,
330733,
330734,
330747,
330748,
330761,
330762,
330764,
330765,
330768,
},
["Statue Tribute Tracking Aura 002 - Annaros"] = {
330083,
},
["Requesting Service"] = {
330084,
},
["Needs Food"] = {
330086,
},
["Needs Drink"] = {
330087,
},
["Plaguefallen"] = {
330092,
},
["Decrease Happiness"] = {
330093,
},
["Allow Slam"] = {
330094,
},
["Vorkai Posessed Feign Death (DNT)"] = {
330097,
},
["Fount of Pestilence"] = {
330100,
330135,
},
["Charge (DNT)"] = {
330108,
330121,
},
["[DNT] Ping: Weapon Rack"] = {
330109,
},
["Transform: Dredger Servant"] = {
330110,
},
["Serve Food"] = {
330113,
},
["Hittin Ya"] = {
330117,
},
["Acquire Left Gem"] = {
330119,
},
["Kill Credit: Happiness"] = {
330122,
330276,
347778,
},
["Serve Drink"] = {
330123,
1228185,
1240300,
},
["Statue Tribute Tracking Aura"] = {
330124,
330732,
330930,
331020,
331025,
331394,
331397,
331424,
331682,
344036,
},
["Acquire Right Gem"] = {
330125,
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
["Mistcaller's Aria"] = {
330132,
},
["Relic of the Past I"] = {
330134,
330144,
330149,
330154,
330159,
330164,
330169,
330174,
330180,
330186,
330191,
330196,
330201,
330206,
330211,
330216,
330222,
330227,
330232,
330237,
330242,
330247,
330252,
330257,
},
["Resolve"] = {
330136,
1222417,
1227958,
1246354,
},
["Relic of the Past II"] = {
330140,
330145,
330150,
330155,
330160,
330165,
330170,
330175,
330181,
330187,
330192,
330197,
330202,
330207,
330212,
330218,
330223,
330228,
330233,
330238,
330243,
330248,
330253,
330258,
},
["Relic of the Past III"] = {
330141,
330146,
330151,
330156,
330161,
330166,
330171,
330176,
330183,
330188,
330193,
330198,
330203,
330208,
330213,
330219,
330224,
330229,
330234,
330239,
330244,
330249,
330254,
330259,
},
["Relic of the Past IV"] = {
330142,
330147,
330152,
330157,
330162,
330167,
330172,
330177,
330184,
330189,
330194,
330199,
330204,
330209,
330214,
330220,
330225,
330230,
330235,
330240,
330245,
330250,
330255,
330260,
},
["Relic of the Past V"] = {
330143,
330148,
330153,
330158,
330163,
330168,
330173,
330178,
330185,
330190,
330195,
330200,
330205,
330210,
330215,
330221,
330226,
330231,
330236,
330241,
330246,
330251,
330256,
330261,
},
["Heart of the Deathseer"] = {
330179,
330374,
},
["Call RTC: Move Into Combat Phase 2 [DNT]"] = {
330265,
},
["Kael'thas Prison: Beams [DNT]"] = {
330266,
344833,
344839,
},
["Call RTC: Move Into Combat Phase 2 - Credit [DNT]"] = {
330267,
},
["Call RTC: Move Out of Combat Phase 2 [DNT]"] = {
330268,
},
["Muck Rat"] = {
330270,
},
["Kael'thas Prison: Chain Hands [DNT]"] = {
330272,
},
["Notice Muck Rat"] = {
330273,
},
["Lycara's Sash"] = {
330274,
},
["Kill Credit: Kael'thas Released [DNT]"] = {
330277,
},
["Kael'thas Prison: Self [DNT]"] = {
330278,
},
["Souls Placeholder"] = {
330282,
},
["Gaze of the Breaker"] = {
330285,
330289,
},
["Despawn Summoned Units"] = {
330288,
},
["Unbreakable Might"] = {
330292,
},
["Frost Remnant"] = {
330296,
},
["Anima Traversal"] = {
330297,
},
["[DNT] Delete Armor on Abandon"] = {
330300,
},
["[DNT] Ping - Thales"] = {
330302,
330310,
330311,
},
["Kneel + Bow"] = {
330303,
},
["Kael'thas Prison: Break Out [DNT]"] = {
330304,
330313,
},
["Bounced"] = {
330305,
330309,
1216693,
},
["[DNT] Left Chain"] = {
330308,
},
["[DNT] Right Chain"] = {
330314,
},
["Splintered Earth"] = {
330316,
330317,
330318,
330319,
},
["Hurry!"] = {
330320,
},
["Inscrutable Quantum Device"] = {
330323,
330363,
330364,
330366,
330367,
330368,
330372,
330373,
330376,
330380,
347940,
347941,
348098,
},
["Torrential Gust"] = {
330324,
},
["[DNT] Soul Siphon"] = {
330333,
346364,
346367,
346450,
355622,
},
["Enter Combat"] = {
330336,
},
["Area Smoke [DNT]"] = {
330339,
},
["[DNT] Torture Soul"] = {
330358,
},
["[DNT] Attack Soul"] = {
330362,
330365,
330369,
},
["Sense Souls"] = {
330375,
},
["Cosmetic - Stealth ReadyCrossbow Breakable (Out of Combat)"] = {
330381,
},
["Guardian's Cudgel"] = {
330383,
346052,
381819,
},
["In Forbidden Library Area [DNT]"] = {
330384,
},
["Vampiric Consumption"] = {
330390,
338358,
},
["Bleak Aura"] = {
330395,
330396,
},
["Bleeding Swipe"] = {
330400,
},
["Blinding Ash"] = {
330402,
},
["Wild Blast"] = {
330409,
},
["[DNT] Ping - Abom"] = {
330413,
},
["Fleshripper Leash"] = {
330414,
},
["Doom Shroom Grow"] = {
330425,
},
["Fly Test"] = {
330431,
},
["Entrap Soul"] = {
330436,
},
["Disolve Main Hand"] = {
330439,
},
["Silencing Cry"] = {
330440,
},
["[DNT] Maw Channel Omni"] = {
330444,
},
["Drain Nightseed (DNT)"] = {
330446,
330450,
},
["Ripping Strike"] = {
330457,
},
["Physical Ground Crack"] = {
330459,
},
["Drust Magic Leak (DNT)"] = {
330460,
330465,
},
["Gate Aura"] = {
330463,
339627,
},
["[DNT] Thales - Ping END"] = {
330464,
},
["Prophecy of Death"] = {
330471,
330473,
330474,
330477,
},
["Twisting Thorns"] = {
330475,
},
["Jump Charge \"Knockback\""] = {
330476,
},
["Gunk"] = {
330479,
},
["Instakill Devourer Missile"] = {
330486,
330488,
},
["Instakill Zone"] = {
330489,
},
["Gargoyle Grab"] = {
330491,
},
["In the Shadows"] = {
330495,
},
["[DNT] Death Plane P2"] = {
330498,
},
["[DNT] Ping: \"Draw Out the Darkness\" Started"] = {
330503,
},
["Kali - Test Enchant Weapons"] = {
330504,
},
["Summon Korayn"] = {
330505,
330506,
330979,
},
["Love Bug"] = {
330509,
},
["Devourer Spit"] = {
330510,
},
["Rescue Soul"] = {
330515,
330517,
331581,
331627,
341826,
342615,
363049,
363066,
},
["Harvesting Hook Land"] = {
330516,
},
["Bound Soul: Venthyr [DNT]"] = {
330519,
344827,
},
["Harvesting Hook Visual"] = {
330520,
},
["Soul Ritual: Soul to Well (Kael'thas) [DNT]"] = {
330522,
},
["Armored Plating"] = {
330526,
357295,
},
["Fire Devourer Missile Cover"] = {
330527,
},
["Eat Venthyr"] = {
330528,
},
["Kyrian Javelin"] = {
330529,
330530,
342762,
},
["Cancel Summon Korayn"] = {
330531,
},
["Jagged Quarrel"] = {
330532,
},
["Validated Quest Completed"] = {
330538,
},
["Stone Tier 3"] = {
330541,
},
["[DNT] Anima Ward"] = {
330543,
},
["[DNT] Escaping Soul"] = {
330547,
},
["Place Anima Equalizer"] = {
330548,
},
["[DNT] Stun Thrall"] = {
330549,
},
["9.0 Carry Maldraxxus Kyrian Shield"] = {
330550,
},
["Spellweaver's Mojo"] = {
330551,
330556,
330558,
330560,
},
["Listen Up!"] = {
330552,
330554,
},
["Frosty Shard"] = {
330553,
},
["Soul Ritual: Manifestation to Soul (Kael'thas) [DNT]"] = {
330557,
},
["Kou"] = {
330564,
},
["Koa"] = {
330567,
},
["Spinal Tap"] = {
330568,
330582,
330587,
},
["Deathbolt Rift"] = {
330569,
330571,
330574,
347854,
347855,
},
["[DNT] Channel on Baine"] = {
330570,
},
["Kill Credit - Gurney"] = {
330572,
},
["Bounty of the Forest"] = {
330573,
},
["Followed by Hipokos"] = {
330575,
},
["Hipokos"] = {
330576,
},
["Trained Eyes"] = {
330577,
},
["Fire Juggler"] = {
330579,
330584,
},
["Bloodbound"] = {
330580,
},
["Bloodbound [UNUSED]"] = {
330581,
},
["Holding Animacone, 1 (DNT)"] = {
330583,
330591,
},
["Ping - Kua and Kou"] = {
330585,
},
["GGO - Test Spell - Aura"] = {
330588,
},
["River Soul Random Bark"] = {
330589,
},
["Holding Animacone, 2 (DNT)"] = {
330594,
},
["Death God Mask"] = {
330596,
},
["Death Tempest"] = {
330597,
330605,
330606,
342939,
342941,
342949,
347858,
360707,
360708,
360709,
},
["Grim Venom"] = {
330604,
330969,
440372,
452119,
},
["50UL-TR4P!"] = {
330607,
},
["Ebon Scourge"] = {
330611,
},
["Hand of Destruction"] = {
330613,
330622,
330625,
330627,
330649,
333932,
337854,
337855,
337857,
361786,
361787,
361788,
361789,
361791,
},
["Holding Animacone, 3 (DNT)"] = {
330617,
},
["No Gurney"] = {
330620,
},
["Trapped (DNT)"] = {
330623,
},
["Burning Fangs"] = {
330624,
404400,
},
["Vile Eruption Front Precast"] = {
330626,
},
["Summon Giant"] = {
330628,
330629,
330645,
},
["Gravity Dynamo"] = {
330630,
350234,
},
["Hunter's Strike"] = {
330633,
330679,
330680,
330684,
345313,
435085,
435091,
},
["Oribobber"] = {
330634,
},
["Both Ends Rear Precast"] = {
330637,
},
["Alluring Cheese"] = {
330638,
},
["Teleporting Roots"] = {
330639,
330644,
},
["Venomous Blast"] = {
330640,
330641,
330642,
330643,
1288662,
},
["Cloying Juices"] = {
330646,
},
["Convocation of Grief"] = {
330648,
330650,
330686,
330861,
330862,
330863,
330864,
330869,
330870,
330872,
344850,
},
["Cosmetic - Combat Wound Loop - Breakable"] = {
330651,
},
["Bottle of Moonshine"] = {
330652,
},
["Cloak of Thorns"] = {
330653,
330656,
},
["Writings of Lycara"] = {
330657,
330658,
330661,
330662,
330663,
},
["Cosmetic - Hold Lantern - Breakable (Venthyr, Right Hand)"] = {
330660,
},
["Lycara's Twig"] = {
330666,
330668,
},
["Cosmetic - Hold Lantern - (Venthyr, Right Hand)"] = {
330667,
},
["Curious Bramblepatch"] = {
330670,
},
["Remote Sheep Detonator"] = {
330671,
330674,
},
["Blood-Tinged Teeth"] = {
330672,
330673,
},
["Sheep Detonation"] = {
330675,
},
["Teleport (Exit Vehicle) [DNT]"] = {
330688,
},
["Fire Venthyr Missile Cover"] = {
330690,
},
["Ride (Tauren) [DNT]"] = {
330691,
347764,
},
["Cosmetic Venthyr Missile"] = {
330692,
},
["Decaying Blight"] = {
330700,
},
["Mounting Fear"] = {
330701,
330704,
330727,
},
["Decaying Filth"] = {
330703,
},
["Ping Wracked Scout"] = {
330707,
},
["Drop Prey"] = {
330710,
330719,
330731,
330791,
331113,
331919,
},
["Earsplitting Shriek"] = {
330711,
330712,
330713,
336005,
345936,
},
["Learn Transmog Illusion"] = {
330714,
},
["Eat Venthyr Cover"] = {
330715,
},
["Steal Spear"] = {
330717,
},
["9.0 Maw - Outdoor - Impossible Burden - Passenger - Aura"] = {
330728,
},
["Make Key Active [DNT]"] = {
330735,
},
["Test Swim Animation"] = {
330738,
},
["Runecarver Starting State (DNT)"] = {
330750,
},
["Regal Mistdancer Cosmetic Hands + Growth"] = {
330754,
},
["Animation Replacements"] = {
330756,
},
["Drust Magic Dissipate (DNT)"] = {
330758,
330760,
},
["Summon Niya  (DNT)"] = {
330769,
},
["Immortality"] = {
330770,
},
["Summon Niya (DNT)"] = {
330771,
331841,
},
["Lich's Phylactery"] = {
330772,
330782,
330952,
},
["Inner Turmoil"] = {
330776,
330777,
330778,
330779,
330799,
330879,
348411,
},
["Oozing Carcass"] = {
330785,
330786,
340702,
341022,
},
["Aerial Strikes"] = {
330793,
330795,
330808,
330811,
330813,
},
["Ensemble: Dread Aspirant's Cloth Armor"] = {
330794,
330798,
},
["[DNT] Mawsworn Lance Visual"] = {
330796,
},
["Cosmetic Channel Behavior"] = {
330797,
},
["[DNT] Kyrian Assault"] = {
330800,
334181,
335067,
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
["Kill Credit: Broken Mirror Restored"] = {
330809,
},
["Ghost Step"] = {
330814,
330816,
330817,
330895,
1238129,
},
["Teleport: Forgotten Chamber"] = {
330818,
},
["Teleport: Shrouded Asylum"] = {
330819,
},
["Anima Equalizer Summon Enemies"] = {
330820,
330834,
},
["Ocular Beam"] = {
330822,
330843,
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
["Summon Skoldus"] = {
330832,
},
["Kyrian Grace"] = {
330833,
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
["Summon Entrance"] = {
330844,
},
["Overloaded Conduits"] = {
330847,
330849,
},
["Wrong Moves"] = {
330848,
347218,
347219,
},
["Creeping Freeze"] = {
330855,
330858,
330860,
330888,
},
["Tricks of the Wild Hunt"] = {
330856,
},
["Summon Fly-Out Bat"] = {
330857,
},
["Exit Dungeon"] = {
330865,
330866,
345721,
345723,
},
["Necrotic Bolt Volley"] = {
330868,
},
["Spirit Frost"] = {
330875,
},
["Tear Soul"] = {
330880,
},
["Remornia P3 Transition"] = {
330881,
330882,
330885,
},
["[DNT] Sneaky"] = {
330883,
},
["Ekphoras Emerge"] = {
330886,
},
["[DNT] Ping - Mevix"] = {
330887,
},
["Summon Kaal Image"] = {
330892,
},
["Fake Piercing Blur"] = {
330893,
},
["Teleport to the Top"] = {
330902,
343197,
},
["Rootwood Scarab"] = {
330904,
330906,
},
["Theater of Pain - Teleporter to the Top Cosmetics"] = {
330908,
},
["Corrupt Magic"] = {
330913,
331001,
331058,
332140,
335509,
335511,
335536,
},
["Draught of Midnight Blazes"] = {
330915,
330916,
},
["Send Kill Messages to Flyers"] = {
330917,
},
["Summon Brute"] = {
330918,
},
["Enraged Mask"] = {
330919,
333790,
342869,
342870,
342871,
},
["Corrupt Magic Burst"] = {
330922,
},
["Cosmetic - Explode, then Burn (4 seconds) (Small)"] = {
330925,
},
["[DNT] Cancel Kyrian Assault"] = {
330928,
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
["Hampering Strike"] = {
330940,
},
["Icy Rift"] = {
330953,
330954,
330956,
341854,
},
["Soulfrost Shard"] = {
330958,
},
["Great Moves"] = {
330960,
},
["Dancing Fools"] = {
330964,
346826,
346827,
346830,
346846,
346856,
},
["Castellan's Cadre"] = {
330965,
346788,
346795,
346796,
},
["Jump off Pedestal"] = {
330974,
},
["Bounding Shroom"] = {
330975,
331028,
331029,
331030,
331031,
336328,
336332,
336334,
342083,
344442,
},
["Bounding Spores"] = {
330976,
336326,
},
["Draining (DNT)"] = {
330977,
331053,
},
["Dredger Servants"] = {
330978,
},
["Purge Pride"] = {
330980,
},
["Theater of Pain Abom Small RP Jump Charge"] = {
330981,
},
["Set Myskia Taplist"] = {
330983,
},
["Wildseed Carrier"] = {
330984,
},
["GGO - Test Spell - Dissolve"] = {
330985,
},
["Saving"] = {
330987,
},
["Smooth Phase"] = {
330990,
},
["Temp Phase Aura"] = {
330991,
},
["Summon Salvaged Praetor"] = {
330994,
330995,
},
["Summoned Salvaged Praetor - Abandon Vehicle"] = {
330996,
342879,
},
["PHA7-YNX"] = {
330997,
331007,
},
["Return to the Floor"] = {
331004,
},
["Icky Sticky"] = {
331008,
331123,
331125,
},
["Poxstorm"] = {
331011,
},
["Counterspell (DNT)"] = {
331013,
331059,
332136,
332143,
},
["Bubbling Pox"] = {
331016,
},
["Manifest Dread"] = {
331017,
331018,
331019,
340759,
},
["Lady Inerva Darkvein"] = {
331022,
},
["Beckon Sinner"] = {
331023,
331391,
},
["Salvaged Praetor"] = {
331024,
331099,
},
["[DNT] Generic - Dark Kyrian Beam Channel Reverse on Stalkers"] = {
331027,
},
["Vehicle: Fake Treasure Chest [DNT]"] = {
331033,
},
["Missile: Summon Treasure Chest [DNT]"] = {
331037,
},
["Summon Treasure Chest [DNT]"] = {
331038,
},
["Anim Replacement - Walk over Run"] = {
331039,
},
["Read Floating Necromancy Book [DNT]"] = {
331040,
341438,
356368,
},
["Destroy All Books (JDA)"] = {
331041,
},
["Emote Hiss"] = {
331043,
},
["Just Act Natural: Quest Abandon [DNT]"] = {
331049,
},
["Hide Missiles (DNT)"] = {
331050,
},
["Anima Dispersion (DNT)"] = {
331051,
},
["Mark of Humility: WMO Exit [DNT]"] = {
331055,
},
["You Go First: WMO Exit [DNT]"] = {
331056,
},
["Heart Destroy (DNT)"] = {
331057,
},
["Mark of Knowledge: WMO Exit [DNT]"] = {
331060,
},
["Cancel Personal Phase Trigger"] = {
331062,
},
["Bursting Plumage"] = {
331066,
},
["Fling Goop"] = {
331067,
331068,
331069,
331245,
331246,
331248,
331270,
331271,
331274,
331292,
331293,
331305,
331481,
340313,
340314,
340315,
},
["Trainee"] = {
331070,
331071,
331073,
331074,
331075,
331076,
331077,
331078,
331079,
331080,
331081,
331082,
331086,
331087,
331088,
331089,
331090,
331091,
331092,
331093,
331094,
331095,
331096,
331097,
},
["Death's Breath"] = {
331084,
331085,
332839,
414540,
414543,
},
["[DNT] Ping - Sharrex and Malkrex"] = {
331100,
},
["Summon Blademaster Mevix"] = {
331101,
},
["Summon Secutorr Mevix"] = {
331102,
},
["Soulfused Construct - Abandon Vehicle"] = {
331104,
345041,
},
["Soulfused Construct"] = {
331105,
331106,
331107,
331208,
332280,
},
["Slimy Coating"] = {
331108,
331479,
446483,
452133,
1233890,
},
["Test Swim Animation 02"] = {
331109,
},
["Cancel Soulweb"] = {
331112,
},
["Essence of Ardenweald"] = {
331114,
331117,
331119,
331120,
341086,
341089,
341166,
},
["Cosmetic - Drink Breakable (Venthyr Chalice) VISUAL BROKEN DO NOT USE"] = {
331115,
},
["Hold Chalice(Simple) - Venthyr [DNT]"] = {
331116,
},
["Razor Hill Report"] = {
331118,
},
["Dranosh'ar Blockade Report"] = {
331121,
},
["GGO - Test Spell - Vertical Impact"] = {
331124,
},
["Super Icky Sticky"] = {
331126,
331127,
},
["Manifest Wrath"] = {
331129,
331130,
331131,
},
["Vine Trick"] = {
331132,
331142,
331723,
},
["Mod Scale 180%"] = {
331136,
},
["Breaking Down Barriers"] = {
331138,
334135,
},
["[DNT] Ping: Out of Formation"] = {
331141,
},
["Apply Personal Phase"] = {
331144,
},
["Have Killed a Boggart"] = {
331147,
},
["Torment: Eye of Skoldus"] = {
331148,
331226,
331228,
331229,
},
["Torment: Fracturing Forces"] = {
331149,
331175,
331176,
331219,
},
["Root Bomb"] = {
331150,
331257,
},
["Torment: Breath of Coldheart"] = {
331151,
},
["Cascading Retribution"] = {
331152,
331157,
331234,
},
["Torment: Mort'regar's Echoes"] = {
331153,
},
["Torment: Might of the Upper Reaches"] = {
331154,
},
["Dark Strength"] = {
331155,
331156,
419664,
},
["Traumatic Power"] = {
331160,
},
["Big Blue Fist"] = {
331161,
331163,
339391,
339392,
},
["Cancel Boggart Aura"] = {
331164,
},
["Kill Credit: Collector Location"] = {
331167,
},
["Kill Credit: Old Gate Location"] = {
331168,
},
["Consumption Prefight Visual"] = {
331169,
},
["Far Watch Post Report"] = {
331171,
},
["Falling FX"] = {
331178,
},
["Piercing Scope"] = {
331183,
342707,
},
["Bone Barbs"] = {
331185,
},
["See Stealthed"] = {
331189,
424301,
},
["Glamour"] = {
331191,
333755,
},
["Scaredy Rat"] = {
331194,
331195,
331196,
},
["Soulforge Embers"] = {
331197,
331269,
336745,
336746,
},
["|CFF34ccebMessy|R"] = {
331198,
332259,
},
["|CFF34ccebClean|R"] = {
331199,
332260,
},
["|CFFdb453dSafe|R"] = {
331200,
332261,
},
["|CFFdb453dDangerous|R"] = {
331201,
332262,
},
["|CFF1b8729Humble|R"] = {
331202,
332263,
},
["|CFF1b8729Decadent|R"] = {
331203,
332264,
},
["|CFFfbdd52Relaxing|R"] = {
331204,
332266,
},
["|CFFfbdd52Exciting|R"] = {
331205,
332267,
},
["|CFFfb95ffCasual|R"] = {
331206,
332268,
},
["|CFFfb95ffFormal|R"] = {
331207,
332269,
},
["Heedless Charge"] = {
331212,
339067,
339068,
339069,
1217300,
1217301,
1217302,
1217303,
},
["Shared Pain"] = {
331217,
},
["Adjust World State: Timer (JDA)"] = {
331221,
},
["Entombed"] = {
331225,
395798,
},
["Demonic Resolve"] = {
331227,
},
["[DNT] Kyrian AoE Heal"] = {
331231,
352521,
},
["[DNT] Generic - Flying Kyrian Channel Omni (Maw)"] = {
331233,
},
["Malfunctioning..."] = {
331239,
331244,
331247,
331250,
331326,
469575,
},
["Deep Connection"] = {
331249,
331251,
342079,
},
["Echo of Carnage Spell Picker"] = {
331252,
},
["Kleia's Perspective"] = {
331259,
},
["[DNT] Spell Override"] = {
331260,
},
["First Totem Conversation"] = {
331261,
},
["Second Totem Conversation"] = {
331262,
},
["Stone Fiend Tracker"] = {
331263,
},
["Third Totem Conversation"] = {
331264,
},
["Fourth Totem Conversation"] = {
331265,
},
["Anima Beacon"] = {
331266,
},
["[DNT] Phase Shift Aura"] = {
331267,
},
["Nathanos Finale"] = {
331268,
},
["Kill Credit: Redelav Location"] = {
331272,
},
["Kill Credit: Chalice Location"] = {
331273,
},
["Unbreakable Guard"] = {
331275,
},
["Jump Back Point 01"] = {
331276,
},
["Jump Back Point 02"] = {
331277,
},
["Test Script (DNT)"] = {
331280,
331327,
426143,
},
["Bursting Tar"] = {
331287,
},
["Soul Well Extraction"] = {
331291,
},
["Ping Fae Rider"] = {
331294,
},
["Forsworn Feather"] = {
331296,
331297,
},
["Stygian Sledgehammer"] = {
331312,
},
["[DNT] tjs test"] = {
331313,
},
["Destructive Impact"] = {
331314,
332969,
},
["Savage Flurry"] = {
331316,
331319,
331320,
},
["Korayn on the Move"] = {
331317,
},
["Cancel Korayn on the Move"] = {
331318,
},
["Oribos Teleport to Bastion TEMP"] = {
331323,
},
["Oribos - Portal Between Floors - Bastion - TEMP"] = {
331324,
},
["Oribos Teleport to Revendreth TEMP"] = {
331328,
},
["Oribos - Portal Between Floors - Revendreth - TEMP"] = {
331329,
},
["Oribos Teleport to Ardenweald TEMP"] = {
331330,
333645,
},
["Oribos - Portal Between Floors - Ardenweald - TEMP"] = {
331331,
},
["Death Spittle"] = {
331332,
331333,
331336,
},
["Oribos Teleport to Maldraxxus TEMP"] = {
331334,
},
["Oribos - Portal Between Floors - Maldraxxus - TEMP"] = {
331335,
},
["Petrified Pet Food"] = {
331338,
331339,
331350,
},
["Plague Swipe"] = {
331340,
},
["Spawn Imprisoned Soul"] = {
331342,
},
["Bountiful Souls"] = {
331345,
},
["Unstoppable Frenzy"] = {
331347,
},
["Spawn Entombed Soul"] = {
331348,
},
["Ambassador's Reserve"] = {
331354,
},
["Credit: Deliver Message"] = {
331364,
},
["Sigil of Skoldus"] = {
331367,
331368,
},
["Soulsteel Pinion"] = {
331370,
331430,
},
["Revitalizing Spirit"] = {
331375,
},
["Spectral Bolt Volley"] = {
331377,
},
["Kyrestia, the Firstborne"] = {
331378,
},
["Lubricate"] = {
331379,
},
["Cleanliness Level"] = {
331380,
336477,
},
["Slipped"] = {
331381,
338762,
391295,
},
["Danger Level"] = {
331382,
},
["Decadence Level"] = {
331383,
},
["Excitement Level"] = {
331384,
},
["Formality Level"] = {
331385,
336486,
},
["Monk Power"] = {
331386,
},
["Feathers of a Hundred Flocks"] = {
331390,
},
["[DNT] Scene: Sylvanas and Anduin"] = {
331392,
331393,
},
["Volatile Capacitor"] = {
331396,
331398,
},
["Evasive Mantle"] = {
331401,
},
["Lil' Eddie"] = {
331403,
331427,
331437,
331438,
},
["Construct Disguise"] = {
331404,
331630,
},
["[DNT] Ping Aspirant"] = {
331405,
337454,
},
["[DNT] Ice Figure"] = {
331406,
331436,
331659,
},
["Blood and Glory Player Test"] = {
331408,
},
["GGO - Test Breath - Channel"] = {
331410,
},
["Cosmetic Meat"] = {
331411,
},
["Compassion, Blade of Humility"] = {
331413,
331423,
331707,
334831,
},
["Construct Bomb"] = {
331414,
339009,
},
["Credit: Final RP"] = {
331417,
},
["Oil Spatter"] = {
331422,
},
["Safe Area Monitor"] = {
331425,
},
["Technique of the Rushing Tiger"] = {
331426,
},
["Bouncy Bud"] = {
331428,
333748,
},
["Punt Lil' Eddie"] = {
331429,
331435,
},
["Rushing Tiger Strikes"] = {
331431,
},
["Collect Molten Stygia"] = {
331434,
},
["Fortified Leg Braces"] = {
331439,
},
["[DNT] Ping: Despawn Scene Actors"] = {
331441,
},
["Celestial Dynasty"] = {
331442,
331446,
},
["Initial Maze Hint Conversation"] = {
331443,
},
["Call Lil' Eddie"] = {
331444,
},
["Glowing Runeblade"] = {
331445,
331795,
},
["Demonic Bias"] = {
331447,
},
["Claim Rune"] = {
331450,
331567,
},
["Spawn Death Mote"] = {
331451,
},
["Standing Stone Hint Conversation"] = {
331452,
},
["Maze Door Hint Conversation"] = {
331453,
},
["Maze Mistake Hint Conversation"] = {
331454,
},
["Amplifying Mirror"] = {
331455,
331461,
},
["Destroy Anima Container"] = {
331456,
},
["Dance Step Window"] = {
331458,
343903,
},
["Spawn Molten Stygia"] = {
331459,
331468,
331867,
},
["Fogged Crystal"] = {
331463,
331464,
},
["Maze Mistake Taunt Conversation 1"] = {
331469,
},
["Maze Mistake Taunt Conversation 2"] = {
331470,
},
["Maze Mistake Taunt Conversation 3"] = {
331471,
},
["Maze Correct Answer Conversation 1"] = {
331473,
},
["Maze Correct Answer Conversation 2"] = {
331474,
},
["Maze Correct Answer Conversation 3"] = {
331475,
},
["Bag of Mawrat Eyes"] = {
331476,
331477,
},
["Strange Breath"] = {
331478,
},
["Dapper Defacing"] = {
331480,
331683,
},
["Diseased Cloud"] = {
331483,
331484,
331485,
331502,
},
["Move Guests [DNT]"] = {
331486,
331487,
331488,
331489,
331490,
331491,
331662,
},
["Darkest Hour"] = {
331492,
331493,
331497,
337539,
},
["Valorous Charge"] = {
331494,
331495,
331496,
331498,
},
["Sigil of Clarity"] = {
331499,
331500,
331501,
331551,
331553,
},
["Devos"] = {
331505,
},
["Remove Spirit Cradle"] = {
331509,
},
["36 Pressure Point Technique"] = {
331511,
},
["Shadowboxing Treads"] = {
331512,
387638,
392982,
},
["Tumbling Rollstone"] = {
331514,
},
["Enhance Soulkeeper"] = {
331516,
331571,
},
["The Horsemen's Call"] = {
331519,
},
["[DNT] Event: Sylvanas/Jailer"] = {
331522,
},
["Indemnification"] = {
331527,
345811,
},
["Corrosive Dosage"] = {
331528,
331535,
331536,
},
["Well-Deserved Kick"] = {
331529,
},
["Venomblade"] = {
331530,
},
["Supercharged Canister"] = {
331538,
331540,
331541,
331544,
},
["[DNT] Rage Gain"] = {
331542,
353705,
359025,
},
["EXPLODE!"] = {
331543,
},
["Cage Key"] = {
331545,
},
["Cage Opened [DNT]"] = {
331546,
},
["Anima Construct"] = {
331549,
},
["[DNT] Channel on Collector"] = {
331568,
},
["[DNT] Event: Heroes"] = {
331570,
},
["Mist Caller Defeat Conversation"] = {
331572,
},
["Unconscionable Guilt"] = {
331573,
},
["Disperse Mists"] = {
331574,
331578,
},
["Agent of Chaos"] = {
331576,
331866,
338836,
},
["Fancy Footwork"] = {
331577,
331868,
346035,
},
["Friends in Low Places"] = {
331579,
},
["Exacting Preparation"] = {
331580,
},
["Familiar Predicaments"] = {
331582,
},
["Dauntless Duelist"] = {
331584,
382904,
384305,
},
["Concentrate Anima"] = {
331585,
339522,
339525,
339527,
},
["Thrill Seeker"] = {
331586,
331939,
},
["[DNT] Event: Souls"] = {
331587,
},
["Sear Souls"] = {
331592,
331604,
},
["Stomp Larva"] = {
331594,
},
["Final Closing RP Conversation"] = {
331599,
},
["Intro Tredova Conversation"] = {
331600,
},
["Squish Aura"] = {
331601,
398548,
},
["Oppressive Banner"] = {
331603,
331606,
331618,
},
["[DNT] Purge Pride"] = {
331608,
},
["Forgelite Filter"] = {
331609,
332328,
333882,
333940,
},
["Charged Additive"] = {
331610,
332336,
},
["Soulsteel Clamps"] = {
331611,
332505,
332506,
332507,
},
["Sparkling Driftglobe Core"] = {
331612,
332423,
},
["Oppresive Banner"] = {
331613,
},
["Hit Scheme"] = {
331620,
331622,
383696,
},
["Voracious Hunger"] = {
331624,
444947,
445017,
445263,
445264,
445265,
445270,
},
["busted chain spell"] = {
331628,
},
["Burning Larvae"] = {
331629,
331631,
331632,
},
["Dark Recital"] = {
331634,
331636,
331637,
331638,
331639,
334741,
334742,
334743,
334824,
347425,
},
["Comment"] = {
331640,
},
["Constellation Star-Chart"] = {
331641,
},
["Deathtouched Brew"] = {
331647,
331649,
},
["Flowing Chi Rolls"] = {
331650,
331652,
347703,
},
["Amplified Samples"] = {
331654,
},
["Stroke of Elegance"] = {
331655,
},
["Carry Basket (Drust) With Kneeling"] = {
331658,
},
["Bad Karma"] = {
331660,
},
["Stolen Knowledge"] = {
331661,
331664,
331666,
331678,
364900,
},
["Rolling Tigers"] = {
331663,
331665,
},
["Tiger and Crane Figurines"] = {
331667,
346004,
},
["Tiger Style"] = {
331672,
},
["Crane Style"] = {
331673,
446260,
446264,
},
["Destroy Soulforged Core"] = {
331674,
331732,
},
["Rally Reinforcements"] = {
331675,
331701,
},
["Fatal Flying Guillotine"] = {
331679,
394923,
},
["Enchant Visual - Test - GGO"] = {
331680,
},
["Clear Out Remaining Forsworn"] = {
331685,
},
["Maintain: Featherlight"] = {
331686,
},
["Summon: Featherlight"] = {
331687,
},
["Area Trigger Test"] = {
331691,
},
["Blocker Aura: Spell 1 [DNT]"] = {
331693,
},
["Blocker Aura: Spell 2 [DNT]"] = {
331694,
},
["Blocker Aura: Spell 3 [DNT]"] = {
331696,
},
["[DNT] Summon Draven Lift"] = {
331700,
},
["Scarlet Letter"] = {
331702,
331704,
331705,
331706,
331708,
},
["[DNT] Trigger Draven"] = {
331703,
},
["[DNT] Summon Life Burden"] = {
331709,
},
["Summon Niya  + Vehicle (DNT)"] = {
331710,
},
["Summon Cradle (DNT)"] = {
331711,
},
["[DNT] Channel Start Conversation + Cooldown Aura"] = {
331712,
},
["[DNT] Charge Blade"] = {
331713,
331716,
331744,
331746,
},
["Ping Featherlight [DNT]"] = {
331714,
},
["Cancel Maintain Featherlight"] = {
331715,
},
["Disrupting Shot"] = {
331717,
331719,
},
["Inevitable (Taunt Reset)"] = {
331722,
},
["Resilient Plumage"] = {
331725,
337697,
338019,
},
["Regenerating Materials"] = {
331726,
332744,
332766,
},
["Catacomb Dungeon - General Draven Comments on Boss 01 Death"] = {
331727,
},
["PvP Mechanic Pet Saver Aura"] = {
331728,
},
["Summon Spriggan (DNT)"] = {
331729,
331733,
331734,
331750,
331751,
331752,
331753,
},
["Shoot Traitor"] = {
331730,
},
["Kill Credit: Sinstone Fragment"] = {
331731,
},
["Check Player Distance (DNT)"] = {
331735,
331755,
331757,
331758,
331761,
},
["Teach Legendary Powers (DNT)"] = {
331736,
},
["The Big Reveal"] = {
331737,
},
["Catacomb Dungeon - General Draven Orders Z'rali Pickup, Kaal interjects"] = {
331738,
},
["Bucking Rampage"] = {
331743,
331745,
},
["Test of Faith"] = {
331754,
331843,
342932,
342945,
},
["Kill Credit: Catalyst Chosen"] = {
331756,
},
["[DNT] Transform + Override Name"] = {
331759,
},
["Purian Gift"] = {
331760,
},
["Necrotic Shield"] = {
331762,
339291,
347064,
1280264,
},
["Warden Shackles"] = {
331763,
},
["Return Tea Set [DNT]"] = {
331764,
},
["[DNT] Summon Burdens Periodic"] = {
331768,
},
["Create key"] = {
331769,
},
["Anima Diverter Quest Flagging"] = {
331770,
331771,
},
["Diverter Weather Aura - Bastion - 1"] = {
331772,
},
["Diverter Weather Aura - Ardenweald  - 1"] = {
331773,
},
["Ride Left Praetor"] = {
331774,
},
["Ride Right Praetor"] = {
331775,
},
["Player Arrives at Boss"] = {
331777,
},
["Condolent Assault"] = {
331778,
331779,
331781,
},
["Ride Flayedwing"] = {
331780,
},
["Convocation of Loss"] = {
331782,
331783,
331784,
331785,
331786,
331787,
331788,
331789,
331790,
331791,
345001,
},
["Unlock Door"] = {
331794,
331798,
},
["Executor's Rush"] = {
331796,
331799,
331802,
},
["Convocation of Pain"] = {
331800,
331801,
331803,
331804,
331805,
331806,
331807,
331808,
331809,
331810,
345000,
},
["Luminous Blast"] = {
331812,
},
["Divine Onslaught"] = {
331813,
331814,
331815,
331817,
},
["Come the Prince"] = {
331816,
},
["Credit - Matyas Journal Found Credit  [DNT]"] = {
331821,
},
["Whirling Stormgem"] = {
331823,
331825,
},
["Katamawri"] = {
331826,
331828,
331829,
},
["Chase Draven"] = {
331827,
},
["Caught by the Dropkicks"] = {
331830,
331831,
},
["Balance of the Ox"] = {
331834,
331835,
},
["Carrying a Spore"] = {
331837,
},
["Throw Spore"] = {
331838,
},
["Drop Basket"] = {
331839,
},
["Toss Venom"] = {
331842,
},
["Focus Anima"] = {
331844,
331870,
331872,
331873,
332834,
332846,
332848,
332941,
332942,
332943,
343749,
343750,
343751,
344366,
},
["Radiant Burst"] = {
331845,
},
["W-00F"] = {
331846,
331847,
},
["Ping 10 (DNT)"] = {
331848,
},
["Soothing Song"] = {
331852,
331904,
331905,
345812,
346013,
},
["First Toy Found"] = {
331857,
},
["Second Toy Found"] = {
331858,
},
["Third Toy Found"] = {
331859,
},
["Fourth Toy Found"] = {
331860,
},
["Fifth Toy Found"] = {
331861,
},
["Sixth Toy Found"] = {
331862,
},
["Skull Bloomer"] = {
331865,
},
["Night Fae Insignia"] = {
331869,
},
["Touch of Plague"] = {
331871,
331874,
},
["Lunarlight Bud - Flag Quest"] = {
331875,
331876,
331877,
331878,
331879,
331880,
331881,
331882,
331883,
331884,
331885,
331886,
331887,
331888,
331889,
331890,
331891,
331892,
331893,
331894,
331896,
331897,
331898,
331899,
331900,
338283,
338284,
338285,
338286,
338287,
},
["Horrorscape"] = {
331895,
331925,
},
["Fling Muck"] = {
331906,
},
["[DNT] Outside Gate"] = {
331908,
},
["[DNT] Inside Gate"] = {
331912,
},
["[DNT] Trigger Conversation: Speak to Kleia 02"] = {
331914,
},
["[DNT] Trigger Conversation: Speak to Kleia 03"] = {
331915,
},
["Death Hook"] = {
331916,
331917,
350557,
},
["Tome of Swordplay"] = {
331921,
},
["Adjust World State: Bonus Score (JDA)"] = {
331924,
},
["Kill Credit: Might"] = {
331928,
},
["Kill Credit: Renewal"] = {
331929,
},
["Kill Credit: Power"] = {
331930,
},
["Superstrain"] = {
331931,
331959,
334974,
390283,
1242078,
1282554,
},
["Adversary"] = {
331934,
},
["Amalgamation of Sin"] = {
331936,
331938,
331940,
331941,
331943,
331944,
331945,
331946,
331947,
331948,
331949,
331950,
331951,
331952,
331953,
331954,
331955,
331956,
331957,
331958,
332085,
332086,
332087,
332088,
332089,
332090,
332091,
332092,
332093,
332094,
332095,
332096,
332097,
332098,
332099,
332100,
332101,
332102,
332103,
332104,
332105,
332106,
332107,
332108,
332109,
332110,
332111,
332112,
332113,
332114,
332115,
332116,
332117,
332118,
332119,
332120,
332122,
332123,
},
["Soaring Ambition"] = {
331960,
332265,
},
["Wrath of Aliothe"] = {
331961,
331964,
},
["Wish"] = {
331972,
},
["DNT WIP"] = {
331973,
},
["Soulful Healing Potion"] = {
331974,
},
["Soulful Mana Potion"] = {
331978,
},
["Bonus Happiness: +10 [DNT]"] = {
331979,
},
["Theater of Pain Dungeon Intro Conversation"] = {
331981,
},
["Debilitating Injury"] = {
331982,
},
["Ping 20 (DNT)"] = {
331983,
},
["Bile Spewer"] = {
331984,
331995,
},
["Reflection of Guilt Cosmetic Missile"] = {
331985,
},
["Chains of Suppression"] = {
331986,
339274,
339288,
339289,
339305,
339306,
339307,
},
["[DNT] Ping Kleia 01"] = {
331987,
},
["[INTERNAL, DNT] Rage Full"] = {
331988,
},
["Theater of Pain Arena Boss Defeated Conversation"] = {
331990,
},
["[INTERNAL, DNT] Rage Empty"] = {
331991,
},
["Cluster Bombardment"] = {
331992,
332150,
336231,
340051,
},
["Call of the Shadows"] = {
331993,
},
["Spoils"] = {
331994,
},
["Theater of Pain Wing Boss Defeated Conversation 01"] = {
332000,
},
["Monstrous Concoction"] = {
332001,
332004,
},
["Devour Phantasma"] = {
332002,
333527,
},
["Theater of Pain Wing Boss Defeated Conversation 02"] = {
332003,
},
["[DNT] Validated Accept Conversation"] = {
332005,
},
["Mistcaller's Dirge"] = {
332077,
},
["Mistcaller's March"] = {
332078,
},
["Mistcaller's Ballad"] = {
332079,
},
["Theater of Pain Wing Boss Defeated Conversation 03"] = {
332080,
},
["Dissolving Bile"] = {
332082,
},
["Self-Cleaning Cycle"] = {
332084,
},
["Holy Block"] = {
332121,
},
["Gather"] = {
332129,
1241888,
1241889,
1265623,
},
["Horrorscape - TESTING"] = {
332131,
332132,
},
["Crumbling Sinstone"] = {
332134,
},
["Theater of Pain Warlord Boss Approach Conversation"] = {
332135,
},
["Theater of Pain Abom Boss Approach Conversation"] = {
332141,
},
["First Soulweb Conversation"] = {
332144,
},
["Second Soulweb Conversation"] = {
332146,
},
["Third Soulweb Conversation"] = {
332147,
},
["Play Sequenced Conversation"] = {
332148,
335811,
},
["Encounter Failed"] = {
332152,
},
["Theater of Pain Lich Boss Approach Conversation"] = {
332154,
},
["Additional Threads"] = {
332158,
},
["Hunger for Phantasma"] = {
332159,
},
["[DNT] Horse FX"] = {
332161,
},
["Hungerstone"] = {
332163,
348768,
},
["[DNT] Platform Pet Saver"] = {
332166,
},
["Anima Catalyst"] = {
332173,
332174,
},
["Mordretha Cosmetic Spawn"] = {
332175,
},
["Credit: Speak with Korenth + Dance [DNT]"] = {
332176,
},
["[DNT] Death Plane P1"] = {
332178,
399503,
399506,
399508,
440442,
463732,
},
["Hurled Charge"] = {
332180,
332254,
332289,
332293,
332399,
332442,
},
["Mass Devour"] = {
332181,
332273,
332292,
},
["[DNT] Necro Zone End Ping"] = {
332182,
},
["Structural Collapse"] = {
332184,
332810,
332811,
332812,
332814,
332815,
332817,
},
["Blood-Stained Dagger"] = {
332185,
332192,
},
["Croaking Bag"] = {
332186,
332611,
},
["Player Death"] = {
332187,
332188,
332189,
332193,
},
["Exile's Reach Gear"] = {
332194,
},
["Theater of Pain Mordretha RP Conversation"] = {
332195,
},
["Collapsing Foundation"] = {
332197,
332241,
},
["Phearomones"] = {
332199,
335177,
},
["Crystal of Perpetual Displacement"] = {
332200,
},
["Smoking Shard of Teleportation"] = {
332201,
332205,
348403,
},
["Modretha Cosmetic Spawn"] = {
332202,
332203,
},
["Song and Dance"] = {
332204,
},
["Tainted Blood Vial"] = {
332206,
332207,
},
["Ring Visual"] = {
332209,
345617,
389796,
},
["Strutting Valeshrieker"] = {
332210,
},
["Rusty Gargon Chain"] = {
332211,
},
["Occult Emitter"] = {
332212,
},
["Glimmering Facial Cream"] = {
332214,
},
["Ring Credit"] = {
332215,
345618,
},
["Strutting Valeshreiker"] = {
332218,
},
["Cancel: Everything"] = {
332221,
},
["Cancel: Bird vehicle [DNT]"] = {
332222,
},
["Clear Z'rali"] = {
332226,
},
["[DNT] Ping Mevix"] = {
332227,
},
["Name Override"] = {
332229,
423767,
423769,
423776,
},
["Post Gorechop Teleport"] = {
332230,
},
["Aerial Offensive"] = {
332231,
332233,
332237,
332238,
332249,
332279,
},
["Essential Oil"] = {
332232,
332234,
},
["Squeak!"] = {
332235,
},
["Sludgegrab"] = {
332236,
},
["Summon Sylvar"] = {
332240,
335579,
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
["[DNT] Kel'Thuzad Kyrian Ping"] = {
332258,
},
["Jump Trigger"] = {
332270,
},
["Appraise Weakness"] = {
332272,
},
["Teleport to the Maw"] = {
332274,
},
["|CFFfbdd52Bonus Happiness|R"] = {
332276,
},
["|CFF34ccebBonus Time|R"] = {
332277,
},
["Brood Webbing"] = {
332282,
},
["[DNT] Ping - THales"] = {
332283,
},
["[DNT] Maw Portal"] = {
332284,
},
["Possession (DNT)"] = {
332285,
},
["Fallen Tree - Heart - Personal Phase"] = {
332287,
},
["[DNT] Maw Effect"] = {
332290,
},
["Devoured Essence"] = {
332291,
1262534,
},
["Hungering Strikes"] = {
332294,
332296,
},
["Growing Hunger"] = {
332295,
1229674,
},
["Fallen Tree - Heart - Normal Phase"] = {
332298,
},
["Fallen Tree - Heart - Phase Aura"] = {
332302,
},
["Cancel Fallen Tree - Heart - Phase Aura"] = {
332303,
},
["Skystrider Glider"] = {
332308,
342503,
},
["Sunrider's Blessing"] = {
332309,
},
["Searing Proximity"] = {
332311,
341599,
341600,
},
["[DNT] Scouting Marker"] = {
332312,
},
["Brood Assassins"] = {
332313,
333439,
333440,
333441,
},
["Collect Death Mote"] = {
332315,
},
["Bone Harvester"] = {
332316,
},
["Destructive Stomp"] = {
332318,
332358,
332845,
347761,
},
["Bone Harvest"] = {
332320,
332337,
332346,
},
["Kill Credit: Barrier"] = {
332322,
},
["In Between LightParam (Oribos to Bastion)"] = {
332323,
},
["See Thrall Torment"] = {
332324,
},
["Ping Sylvar"] = {
332325,
332555,
344065,
1282439,
},
["Devoted Sacrifice"] = {
332329,
332699,
},
["Strut"] = {
332338,
},
["Strutting"] = {
332339,
},
["Mating Call"] = {
332341,
},
["[DNT] Speed Boost"] = {
332342,
421752,
425145,
1217502,
1241902,
1241903,
},
["The Wild Hunt"] = {
332344,
332345,
},
["Stabbed (DNT)"] = {
332347,
},
["Avoidance Visual"] = {
332352,
},
["Valeshrieker 10% credit [DNT]"] = {
332353,
},
["Thunderous Cacophony"] = {
332354,
},
["CH03: Don't Need Teleporter POI Marker"] = {
332355,
},
["Valeshrieker 20% credit [DNT]"] = {
332356,
},
["Abandon Quest [DNT]"] = {
332359,
344094,
383030,
429497,
450010,
459172,
1219221,
},
["Boss Emote: Twig Snap! [DNT]"] = {
332363,
},
["Bird Tells player to cancel bird vehicle [DNT]"] = {
332364,
},
["Ancient Drake Breath"] = {
332365,
332366,
332531,
332773,
},
["Ice Dragon Ghostly"] = {
332367,
},
["Misty Forest Screen FX"] = {
332368,
},
["Stealth Targeter"] = {
332369,
},
["Stealth Damage"] = {
332370,
},
["Draw Mojo"] = {
332371,
},
["Detect Anima"] = {
332377,
332383,
332392,
346205,
},
["Arena Out of Bounds Knockback"] = {
332378,
345665,
},
["Ability Callout: Malignant Spawn"] = {
332380,
332381,
332382,
},
["Ability Callout: Plague Crash"] = {
332384,
332385,
332386,
},
["Ability Callout: Slime Lunge"] = {
332389,
332391,
332395,
},
["Anima Orb"] = {
332390,
332393,
332402,
338938,
338952,
342651,
},
["Shroudweb"] = {
332397,
},
["Shattered Gauntlet"] = {
332398,
},
["Sinful Gladiator's Soul Eater"] = {
332400,
},
["Vestige of Hope"] = {
332401,
},
["[DNT] Teleport Maw"] = {
332405,
},
["Defiled Prayer Beads"] = {
332407,
},
["Winged Medallion"] = {
332409,
},
["Intro Walkway Out of Bounds Knockback"] = {
332411,
},
["Volatile Anima Detonation"] = {
332412,
},
["[DNT] Sundancer Interact Cover"] = {
332418,
},
["[DNT] Ping Sundancer: One Aura"] = {
332419,
},
["[DNT] Ping Sundancer: Both Auras"] = {
332420,
},
["[DNT] Ping Sundancer: No Auras"] = {
332421,
},
["Zealous Exchange"] = {
332427,
},
["Hot Seat"] = {
332428,
},
["Focused Annihilation"] = {
332430,
348757,
},
["Moonberry Wings"] = {
332434,
},
["In Between LightParam (Bastion to Oribos)"] = {
332438,
},
["Crumbling Foundation"] = {
332443,
332444,
345987,
345988,
},
["In Between LightParam (Oribos to Revendreth)"] = {
332445,
},
["In Between LightParam (Revendreth to Oribos)"] = {
332447,
},
["Grab Ara'lon (DNT)"] = {
332454,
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
["Raging"] = {
332459,
332472,
354077,
354083,
354085,
354086,
363220,
363222,
363223,
},
["Chosen Tauralus"] = {
332460,
},
["Echo of Dresaelus"] = {
332461,
348957,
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
["Sweeping Slashes"] = {
332473,
332499,
332503,
332752,
332768,
332771,
},
["Blighted Energy"] = {
332474,
},
["Oribos Teleport to Orgrimmar"] = {
332475,
1282337,
},
["Ping Theotar"] = {
332476,
},
["Blisterback Bloodtusk"] = {
332478,
},
["Gorespine"] = {
332480,
},
["Cloud Bounce"] = {
332481,
338298,
},
["Bonecleaver's Skullboar"] = {
332482,
},
["Lurid Bloodtusk"] = {
332484,
},
["Horn Fall (DNT)"] = {
332485,
332488,
},
["Oribos Teleport to Stormwind"] = {
332487,
},
["Hold the Horn (DNT)"] = {
332491,
},
["Call the Wild Hunt"] = {
332492,
337361,
345119,
347742,
},
["Holding Chalices [DNT]"] = {
332493,
},
["Anima Hunger"] = {
332497,
},
["Consume Anima"] = {
332498,
},
["Fin Slap"] = {
332500,
},
["Morphed"] = {
332508,
},
["Calibrating..."] = {
332509,
},
["[DNT] Soothe Spell Override"] = {
332511,
},
["Bron's Call to Action"] = {
332514,
333950,
333961,
334048,
358136,
359384,
},
["[DNT] Success State Aura"] = {
332515,
},
["Centurion Anima Armor"] = {
332516,
},
["Death Turf"] = {
332517,
332523,
335180,
348761,
},
["[DNT] Push Mount to Taplist"] = {
332518,
},
["Big Cloud Bounce"] = {
332522,
338301,
},
["Harvest Artifacts"] = {
332524,
},
["Anima Cannon"] = {
332525,
356100,
},
["Vitalizing Bolt"] = {
332526,
},
["Maintain: Featherlight [DNT]"] = {
332527,
},
["Summon: Featherlight [DNT]"] = {
332528,
},
["Cancel: Featherlight [DNT]"] = {
332529,
},
["Bag Frog"] = {
332530,
},
["Boundless Fortitude"] = {
332532,
},
["Soulforged Censer"] = {
332534,
332536,
},
["Soul-Touched Reins"] = {
332539,
},
["Ancient Writ of Order"] = {
332540,
},
["Radiant Essence"] = {
332541,
},
["Soulsteel Hasp"] = {
332542,
},
["Entropic Pool"] = {
332543,
350242,
},
["Ring of Unburdening"] = {
332545,
},
["Animate Armaments"] = {
332546,
332547,
},
["Necromantic Bile"] = {
332548,
},
["PvP Mechanic Boss Emote"] = {
332549,
},
["Soul Touch"] = {
332550,
},
["Hurl Spear 01 (DNT)"] = {
332553,
332554,
},
["Dismount and Update Interactions"] = {
332556,
},
["Inflict Agony"] = {
332560,
},
["Sin Stones"] = {
332563,
},
["Patrol [DNT]"] = {
332564,
},
["Patrol: Proc [DNT]"] = {
332565,
},
["Pinning Spear"] = {
332568,
332569,
},
["Lich Robes"] = {
332573,
},
["Rigged Chest"] = {
332575,
332577,
437334,
437338,
437391,
437392,
437421,
437501,
437542,
437593,
},
["Bone Growing Juice"] = {
332578,
332580,
},
["Mark of Humiliity / Knowledge: Quest Accept Conversation"] = {
332583,
},
["Unquenchable Blade"] = {
332584,
},
["Scorn"] = {
332585,
355236,
355238,
355240,
1232507,
},
["Credit: Talk to Te'zan [DNT]"] = {
332586,
},
["Stygian Ritual"] = {
332591,
353760,
},
["Theory of Justice"] = {
332592,
},
["[DNT] Kill Them All Ping"] = {
332593,
},
["Ardenmoth Transformation"] = {
332595,
332596,
},
["Sinstone Stories [DNT]"] = {
332597,
},
["Rejuvenating Breeze"] = {
332599,
},
["Exterminator"] = {
332603,
332609,
},
["Credit Trigger Visual"] = {
332604,
},
["Penetrating Insight"] = {
332610,
},
["Allergen Cloud"] = {
332613,
},
["Pestilence Surge"] = {
332614,
332615,
332616,
332617,
348159,
},
["Shattering Pain"] = {
332619,
332620,
332621,
332626,
333223,
339148,
},
["Deadly Toll"] = {
332627,
},
["Stalker Sling"] = {
332628,
},
["Killing Blow One Handed"] = {
332631,
},
["Elevator Hook Visual"] = {
332632,
},
["Ride Meat Hook Pet Saver"] = {
332633,
},
["Ride Meat Hook"] = {
332634,
},
["Abandon Meat Hook"] = {
332637,
},
["Abandon Meat Hook Jump Charge"] = {
332638,
},
["Meat Hook Light"] = {
332641,
},
["Dream Dust"] = {
332642,
},
["Mass Temptation"] = {
332643,
337587,
},
["Glide Home Trigger Visual"] = {
332644,
},
["Blighted Breath"] = {
332646,
},
["Cantrips of Frostfire"] = {
332651,
},
["Cantrip of Frost"] = {
332652,
332653,
},
["Cantrip of Flame"] = {
332654,
332655,
},
["Chimaera's Spittle"] = {
332657,
332658,
332659,
338933,
},
["Clear Ember Blast Targeting"] = {
332663,
},
["Abandon Meat Hook Cancel Pet Saver"] = {
332667,
},
["Glorious Combat"] = {
332670,
},
["Ping Storage Warden"] = {
332677,
},
["Boss Approach"] = {
332680,
},
["Cosmetic Draw Back In"] = {
332681,
},
["Shattering Blast"] = {
332683,
332963,
332989,
359856,
359868,
359869,
364138,
404496,
},
["Plaguebringer"] = {
332685,
332688,
352135,
352136,
390175,
390178,
},
["Burden of Penitence"] = {
332686,
},
["Fallen Comrade's Blindfold"] = {
332691,
},
["Trap Armed [DNT]"] = {
332702,
},
["Rune Trap [DNT]"] = {
332704,
332709,
332711,
339383,
339384,
},
["[DNT] Absorb Power"] = {
332713,
332730,
},
["Movement Force"] = {
332716,
},
["Forsworn Slash"] = {
332717,
},
["Slime Visual"] = {
332718,
},
["Credit: Talk to Moonberry [DNT]"] = {
332719,
333043,
},
["Malefic Blast"] = {
332720,
332727,
332729,
332745,
332750,
},
["Top Barrier Visual"] = {
332721,
345060,
},
["Hit Barrier"] = {
332722,
},
["Bottom Barrier Visual"] = {
332726,
345061,
354135,
},
["Debilitating Filth"] = {
332731,
},
["Summoning Fiends"] = {
332732,
},
["Stoke Vengeance"] = {
332733,
332738,
332741,
332765,
},
["Darkreaver's Lens"] = {
332739,
},
["Abom Trash Missile Gauntlet Target Aura"] = {
332743,
},
["Infected!"] = {
332748,
344401,
},
["Interact (Summon Wicklick) [DNT]"] = {
332751,
},
["Superior Tactics"] = {
332753,
332922,
332926,
},
["Unbreakable Body"] = {
332755,
},
["Expedition Leader"] = {
332756,
332862,
},
["Kaal Stone Phase End Conversation"] = {
332757,
},
["Reverse Cast Ride: Waiter [DNT]"] = {
332759,
},
["Cosmetic Can't Heal Kael'thas Shader"] = {
332760,
},
["Decimating Blast"] = {
332761,
332763,
332774,
},
["Void Etched Talisman"] = {
332762,
332764,
},
["Teleport: Waiter Vehicle [DNT]"] = {
332767,
},
["Arcane Harmony"] = {
332769,
332777,
384455,
1244328,
},
["Power Cleaning"] = {
332770,
342989,
342990,
343578,
},
["Bottled Shadow"] = {
332775,
332784,
},
["Teleport Cheat (DNT)"] = {
332779,
337452,
},
["Initial Teleport"] = {
332780,
332781,
},
["[DNT] Event Incrementer"] = {
332782,
332822,
},
["Serve Cake"] = {
332783,
},
["Proof of Purity"] = {
332785,
},
["Trigger NPCs (DNT)"] = {
332786,
},
["Deadeye Charge"] = {
332788,
},
["Thirsty"] = {
332789,
441408,
1287967,
},
["Holding Bastion Bottle [DNT]"] = {
332791,
},
["Fatal Finesse"] = {
332793,
332794,
332795,
332796,
332797,
},
["Blood Beacon"] = {
332799,
332802,
},
["Pendrake's Visor"] = {
332800,
332801,
},
["Gavel of True Judgment"] = {
332803,
},
["Judged: Unworthy"] = {
332804,
},
["Judged: Worthy"] = {
332805,
},
["Badge of the Mad Paragon"] = {
332806,
},
["Coldheart Plume"] = {
332807,
333107,
},
["Pendrake's Shattered Aegis"] = {
332808,
},
["Escort (DNT)"] = {
332809,
333329,
},
["[DNT] Visual State"] = {
332816,
},
["Serve Drinks"] = {
332818,
345368,
345370,
},
["Theater of Pain End of Dungeon RP Conversation"] = {
332819,
},
["Coming Through!"] = {
332820,
},
["Rush Delivery"] = {
332821,
},
["Margave's Room Aura"] = {
332823,
},
["Absorbing Impurities"] = {
332824,
},
["Wild Hunt Rejuvenation"] = {
332825,
},
["Ruthless Strikes"] = {
332833,
332835,
},
["Conversation: Stew [DNT]"] = {
332837,
},
["Interrogating [DNT]"] = {
332840,
},
["Conversation: Boxty [DNT]"] = {
332843,
},
["Reflection: Ravage"] = {
332849,
333210,
},
["Resonate"] = {
332851,
332852,
333335,
333336,
342506,
342511,
342514,
343574,
343575,
344407,
351340,
},
["Summon Slimy Morsels"] = {
332854,
332858,
339212,
339220,
},
["In Gorechop's Arena"] = {
332859,
},
["Darkreaver's Ward"] = {
332861,
},
["Harvested"] = {
332867,
343187,
},
["Trap Door Rift"] = {
332868,
332875,
332878,
332893,
},
["Glowing Artifact"] = {
332874,
},
["Thoughtseize"] = {
332877,
},
["Satchel of Soul Dust"] = {
332880,
},
["Stage 2 [DNT]"] = {
332881,
},
["Horrid Dredwing"] = {
332882,
},
["Clear Greater Castigation Targeting"] = {
332885,
},
["Credit: Talk to Moonberry again after RTC [DNT]"] = {
332886,
},
["Smoking Ash Pile"] = {
332887,
332896,
},
["Harvester's Fury"] = {
332888,
332890,
332891,
},
["Depleted Soul Vessel"] = {
332897,
},
["Mirror"] = {
332898,
420179,
},
["Close [DNT]"] = {
332901,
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
["Ping - Stage 1 [DNT]"] = {
332906,
},
["Withered Root Cluster"] = {
332907,
},
["PH Devourer Mite (Green)"] = {
332908,
},
["Conversation: Draven Approaches"] = {
332914,
},
["Conversing [DNT]"] = {
332916,
},
["Anima Lance"] = {
332918,
332980,
332988,
},
["Inquisition Gargon"] = {
332923,
},
["Blood-tinged Poker"] = {
332924,
},
["Sinfall Gargon"] = {
332927,
},
["Siphon Storm"] = {
332928,
332929,
332934,
384187,
384265,
384267,
},
["Crypt Gargon"] = {
332932,
},
["Doing Ritual (DNT)"] = {
332933,
},
["Center Barrier Visual"] = {
332935,
},
["Victory Trigger Visual"] = {
332938,
},
["Mark of Conk-quest"] = {
332939,
332940,
},
["Finish Teleport"] = {
332945,
},
["Explosive Fungus"] = {
332946,
},
["Pendrake's Brooch"] = {
332947,
332948,
},
["Desire's Battle Gargon"] = {
332949,
},
["Fire Proc (DNT)"] = {
332950,
},
["Marrowjaw's Bite"] = {
332955,
},
["Body Zapper"] = {
332958,
},
["Glow (DNT)"] = {
332959,
332994,
},
["Body Zap"] = {
332960,
332983,
},
["Riders, Attack!"] = {
332962,
332971,
332972,
},
["[DNT] Despawn Boss Memory"] = {
332964,
},
["Shattering Shards"] = {
332965,
},
["Trap Door Rift No Actions"] = {
332970,
},
["Ping Ara'lon"] = {
332973,
},
["Have Killed a Drust"] = {
332974,
},
["[DNT] Marileth Flashback RP"] = {
332975,
},
["[DNT] Miso Flashback RP"] = {
332976,
},
["[DNT] Set World State: Boss 1"] = {
332977,
},
["[DNT] Icecrown Teleporter Visual"] = {
332978,
},
["Tethering Spear"] = {
332981,
332985,
332990,
337770,
338336,
},
["Paralytic Plague"] = {
332984,
},
["Digging Up"] = {
332986,
},
["Dreamweaver Knocked Back (DNT)"] = {
332987,
},
["Dissolving Dust"] = {
332993,
},
["Nightmares (DNT)"] = {
332996,
332999,
},
["[DNT] Teleport: Icecrown Lower"] = {
332997,
},
["Summon: Attacker [DNT]"] = {
332998,
},
["Aspirant Dissolve"] = {
333001,
},
["Vulgar Brand"] = {
333002,
},
["Faction Flag"] = {
333004,
342843,
},
["Summon: Poison [DNT]"] = {
333005,
},
["Sleeping Poison"] = {
333009,
},
["Wild Poison"] = {
333010,
409651,
},
["Blade Guardian's Rune"] = {
333011,
333192,
333240,
},
["Release Poison"] = {
333015,
},
["Stradama's Aura"] = {
333016,
},
["[DNT] Ping Units to Despawn"] = {
333019,
},
["Gravestone Battle Gargon"] = {
333021,
},
["Jaina's Imprisonment"] = {
333022,
},
["Battle Gargon Silessa"] = {
333023,
},
["Idol of Lost Souls"] = {
333024,
},
["Loyal Gorger"] = {
333027,
},
["Accursed Hand Wraps"] = {
333029,
333037,
},
["Fevered Incantation"] = {
333030,
333049,
383810,
383811,
},
["Healing Spores"] = {
333032,
1246010,
1256523,
},
["Ressurect"] = {
333033,
},
["Glass Eye of Perfection"] = {
333038,
},
["Unbreakable Cuffs"] = {
333041,
},
["Contained Perpetual Explosion"] = {
333042,
356259,
364938,
},
["Hold Anima Canister"] = {
333044,
},
["Proof of Humility"] = {
333045,
},
["Trap Door Rift Safe Fall"] = {
333046,
},
["Summon: Ysera Escort Cradle [DNT]"] = {
333050,
333053,
},
["Cancel: spirit cradle [DNT]"] = {
333056,
},
["Xandria's Reach"] = {
333059,
333062,
333065,
333092,
},
["Proof of Courage"] = {
333063,
},
["Teleport Warrior Boss Corpse"] = {
333064,
},
["Rune Hunter"] = {
333067,
},
["Proof of Wisdom"] = {
333068,
},
["Proof of Loyalty"] = {
333070,
334070,
},
["Coldheart Assault"] = {
333071,
333072,
333088,
},
["Teleport Warlorck Boss Corpse"] = {
333073,
},
["Teleport Mage Boss Corpse"] = {
333075,
},
["Tethering Aura"] = {
333077,
},
["Anima Crystal [DNT]"] = {
333079,
},
["Rune Weapon Enchant"] = {
333080,
},
["[DNT] Ping Shade: Low Health"] = {
333082,
333086,
},
["Lance of Darkness"] = {
333090,
333091,
},
["Unstable Containment Crystal"] = {
333093,
},
["Medallion Ceremony"] = {
333094,
333205,
333749,
334384,
},
["Holding Ooze [DNT]"] = {
333106,
},
["Formality: -5 [DNT]"] = {
333112,
},
["Of Dusk and Dawn"] = {
333121,
337746,
385125,
409436,
409439,
409441,
},
["Blessing of Dusk"] = {
333123,
337757,
385126,
443482,
458879,
470592,
1241945,
},
["Blightstone"] = {
333124,
},
["Cage Scene"] = {
333125,
333126,
333127,
333128,
333129,
333130,
333131,
333132,
333133,
333134,
333135,
},
["Trap Door RP  Necromancer Cosmetics"] = {
333138,
},
["Teleport Players to Central Hub"] = {
333139,
},
["Cosmetic - Slime Party Hat and Cake"] = {
333140,
},
["Ping Dreamweaver (DNT)"] = {
333142,
},
["Fungus: Quest Complete [DNT]"] = {
333143,
},
["Create Essence"] = {
333144,
333147,
333149,
},
["Clear Rapid Strikes Targeting"] = {
333150,
},
["Cosmetic - Necromancer Party Hat"] = {
333151,
},
["Dreamweaver Convo (DNT)"] = {
333152,
345388,
},
["Dreamweaver Ping (DNT)"] = {
333154,
},
["Arena Floor Client Scene"] = {
333156,
},
["Volatile Substance"] = {
333157,
333162,
333173,
},
["Sinister Reflection (Disarm While Hidden) [DNT]"] = {
333165,
},
["Molten Skyfall"] = {
333167,
333170,
333182,
},
["Test of Purity"] = {
333168,
},
["Volatile Coating"] = {
333178,
333252,
343627,
},
["[DNT] Send Event: Reward Collected"] = {
333180,
},
["Light Params: Lobby"] = {
333183,
},
["Fae Shroud"] = {
333184,
333487,
344012,
},
["Serving Platter [DNT]"] = {
333185,
},
["Test Aura"] = {
333187,
423784,
466639,
1236549,
1270729,
1270730,
},
["Hold Jar"] = {
333191,
},
["Interface Aura + Timer"] = {
333193,
},
["Cancel Interface Aura + Timer"] = {
333194,
},
["[DNT] Jump"] = {
333197,
448075,
1215853,
1219646,
1220491,
1287597,
1300804,
1313137,
1313760,
1313964,
1314191,
1319274,
},
["[DNT] Set World State: Win Encounter"] = {
333198,
},
["Necrotic Upheaval"] = {
333199,
333216,
1306112,
1306114,
1306115,
1306117,
1306205,
},
["[DNT] Leave Encounter"] = {
333200,
347051,
347052,
347057,
},
["Forge Permission Slip [DNT]"] = {
333202,
},
["Scorchshroom"] = {
333203,
333204,
},
["[DNT] POI Condition"] = {
333208,
},
["Herald's Footpads"] = {
333209,
333780,
333907,
333916,
335836,
345406,
},
["Confront Memories"] = {
333211,
333274,
333275,
333277,
333278,
333279,
333280,
333282,
333283,
},
["Hurl Potion"] = {
333213,
},
["Charm of Fortitude"] = {
333220,
333226,
337260,
},
["Cleanse Impurities"] = {
333224,
},
["Undying Rage"] = {
333227,
355297,
356490,
356492,
},
["Grashaal Stone Phase End Conversation"] = {
333228,
},
["Deep Echo Trident"] = {
333230,
336818,
337204,
345409,
},
["Searing Death"] = {
333231,
333292,
},
["Activate Tethers"] = {
333232,
},
["[DNT] Summon Impurity"] = {
333233,
},
["Horn Rush"] = {
333234,
333235,
342589,
342590,
},
["Emotional Residue"] = {
333239,
},
["Raging Tantrum"] = {
333241,
333242,
449339,
},
["Reaver"] = {
333243,
333250,
333641,
333643,
333673,
333680,
},
["Ascendant Barrage"] = {
333244,
333307,
333318,
361276,
},
["Ride Random Dancer Vehicle [DNT]"] = {
333245,
},
["Aggro [DNT]"] = {
333257,
},
["Maldraxxian Throwing Axe"] = {
333259,
333260,
333273,
},
["Learn Blueprint"] = {
333263,
333378,
333380,
333383,
335616,
335623,
},
["Crafting: Deep Echo Trident"] = {
333265,
},
["Crafting: Charm of Fortitude"] = {
333266,
},
["Smoke [DNT]"] = {
333267,
414632,
1292091,
1303985,
},
["Smoke (Ground) [DNT]"] = {
333268,
},
["Interact (Send Event) - House Briarbane [DNT]"] = {
333269,
},
["Playing Lute [DNT]"] = {
333271,
},
["Maldraxxi Throwing Axe"] = {
333272,
},
["Crazed Charge"] = {
333276,
},
["Armored Recollection"] = {
333284,
344953,
},
["Swift Recollection"] = {
333285,
},
["Prescient Recollection"] = {
333286,
343181,
},
["Playing Violin [DNT]"] = {
333291,
},
["Death Winds"] = {
333294,
333297,
},
["Bone Spear Cosmetic"] = {
333295,
335299,
},
["Curse of Desolation"] = {
333299,
333300,
333301,
},
["Keen Senses"] = {
333302,
434734,
440798,
441951,
},
["[DNT] Collect Rune of Banded Strength"] = {
333303,
},
["Activate Stage Element [DNT]"] = {
333310,
},
["Volatile Substance Vial"] = {
333311,
333379,
},
["Sun King's Blessing"] = {
333313,
333314,
333315,
383882,
383886,
},
["Transform: Soul [DNT]"] = {
333316,
},
["Taxi Path 1 to 2 Right"] = {
333317,
},
["Agthia's Flame"] = {
333320,
333363,
333364,
333365,
},
["Quest Complete: Flute [DNT]"] = {
333321,
},
["Quest Complete: Violin [DNT]"] = {
333323,
},
["Quest Complete: Lute [DNT]"] = {
333326,
},
["Corrupted Sapwood"] = {
333327,
},
["Fossilized Bone Fragments"] = {
333334,
333337,
},
["Soothing"] = {
333338,
371844,
383198,
383199,
417555,
470325,
470327,
470331,
470332,
},
["Splintered Elemental Rod"] = {
333339,
333340,
},
["Resonating Chest"] = {
333341,
333342,
333343,
333345,
333346,
333347,
333650,
333651,
333652,
333653,
333654,
},
["Hourglass of Soul Dust"] = {
333344,
},
["Crystalline Leaf"] = {
333348,
},
["Bloody Thorn Stalk"] = {
333349,
},
["Giving the Boot"] = {
333350,
},
["Courageous Spirit"] = {
333351,
},
["Seeds of Rampant Growth"] = {
333352,
356218,
358945,
364735,
},
["Blood Stained Gauntlet"] = {
333355,
},
["Elemental Conduit"] = {
333357,
356250,
364734,
390388,
390393,
1262845,
},
["Dark Enthrallment"] = {
333358,
},
["Safety Net (DNT)"] = {
333361,
},
["Vial of Lichfrost"] = {
333362,
344618,
345411,
},
["Crystallized Elemental Heart"] = {
333366,
333371,
333375,
},
["House Iremoore Disguise"] = {
333367,
333369,
333370,
},
["Drust Channel"] = {
333368,
},
["Phial of Serenity"] = {
333372,
344884,
344918,
345413,
},
["Spiritforged Aegis"] = {
333374,
343950,
343972,
343984,
344013,
345410,
},
["Wicked Mark"] = {
333377,
},
["[DNT] Encounter Complete Ping"] = {
333381,
},
["[DNT] Quest Credit to Tap List"] = {
333382,
334120,
},
["You're Not Allowed!"] = {
333384,
334050,
},
["Invited Guest"] = {
333385,
},
["Toxic Accumulator"] = {
333388,
},
["Need to Feed!"] = {
333392,
342746,
},
["X Marks the Spot"] = {
333403,
},
["Conversation: Decline Transformation [DNT]"] = {
333404,
},
["Zena's Double"] = {
333405,
},
["Summon Iven [DNT]"] = {
333408,
},
["Teleport: Iven Vehicle [DNT]"] = {
333409,
},
["Dance Practice"] = {
333410,
},
["Reverse Cast: Iven Ride [DNT]"] = {
333411,
},
["Arrogant Burst"] = {
333427,
},
["Exact Toll"] = {
333435,
333436,
},
["Kill Player"] = {
333446,
333447,
333448,
},
["Lich Wing Taxi Cosmetic"] = {
333451,
},
["Cancel Lich Wing Taxi Cosmetic and Pacify"] = {
333452,
},
["Taxi Path 1 to 2 Right - Return"] = {
333453,
},
["Taxi Path 1 to 2  Left"] = {
333454,
},
["Taxi Path 1 to 2  Left - Return"] = {
333455,
},
["Taxi Path - 2 Right to 3"] = {
333456,
},
["Taxi Path - 2 Right to 3 - Return"] = {
333457,
},
["Taxi Path - 2 Left to 3"] = {
333458,
},
["Taxi Path - 2 Left to 3 - Return"] = {
333459,
},
["Taxi Path - 3 to 4 Left"] = {
333460,
},
["Taxi Path - 3 to 4 Left - Return"] = {
333461,
},
["Taxi Path - 3 to 4 Right"] = {
333462,
},
["Taxi Path - 3 to 4 Right - Return"] = {
333463,
},
["Taxi Path - 4 Left to 5"] = {
333464,
},
["Taxi Path - 4 Left to 5 - Return"] = {
333465,
},
["Taxi Path - 4 Right to 5"] = {
333466,
},
["Taxi Path - 4 Right to 5 - Return"] = {
333467,
},
["Taxi Path - 5 to 6"] = {
333468,
333826,
},
["Taxi Path - 5 to 6 - Return"] = {
333469,
},
["Undertaker's Crown"] = {
333471,
},
["Examine Body"] = {
333473,
333474,
333475,
},
["Gut Slice"] = {
333477,
333478,
},
["Spew Disease"] = {
333479,
},
["Fel Scorched Contract"] = {
333480,
},
["Alert Senses"] = {
333490,
},
["Ara'lon"] = {
333491,
334451,
},
["Necrotic Ichor"] = {
333492,
},
["Interact  (Summon Battle Ready Tauralus)"] = {
333494,
},
["Fel Ignitor"] = {
333496,
333497,
},
["Dread Rose Pollen"] = {
333498,
333542,
333597,
},
["Summon Ta'lani"] = {
333499,
},
["Rogue Power"] = {
333500,
},
["Pouch of Soul-Ash"] = {
333501,
},
["Slippery Wraithcoil"] = {
333502,
},
["First Steps"] = {
333503,
333504,
},
["Rupturing Spike"] = {
333505,
},
["Unceasing Chain Link"] = {
333506,
333507,
},
["The Last Blade"] = {
333508,
},
["Scroll of Forewarning"] = {
333509,
},
["Surefoot Grease"] = {
333510,
},
["Invigorating Shadowdust"] = {
333511,
340080,
382523,
},
["Restless Onyx Geodes"] = {
333512,
},
["Generator I"] = {
333513,
333514,
},
["Skip to Tribute [DNT]"] = {
333515,
},
["Problem 1: Losing Control [DNT]"] = {
333516,
},
["Problem 2: Losing Confidence [DNT]"] = {
333517,
},
["Problem 3: Confused [DNT]"] = {
333518,
},
["Guide Iven"] = {
333519,
},
["Encourage Iven"] = {
333520,
},
["Instruct Iven"] = {
333521,
},
["Take the Lead"] = {
333522,
},
["Drust Monster Channel"] = {
333525,
},
["Anointment Oil"] = {
333530,
},
["Heartpiercer Javelin"] = {
333533,
339375,
339378,
339510,
},
["Fountain of Rejuvenation"] = {
333535,
},
["Ping Corpsehound"] = {
333536,
},
["Opportunity Strikes"] = {
333537,
333540,
333541,
342055,
},
["Theater of Pain Storm Visual"] = {
333538,
},
["Bump Random Dancer [DNT]"] = {
333539,
},
["Catalyst of Creation"] = {
333545,
},
["Praetor Resonance Beacon"] = {
333546,
},
["Soulseeker Crystal"] = {
333547,
},
["Ashfallen Key"] = {
333548,
},
["Humility's Guard"] = {
333549,
336663,
},
["Lure 10"] = {
333550,
},
["Ping Self - At Vehicle Delivery (DNT)"] = {
333551,
336656,
},
["Breath of Coldheart"] = {
333553,
},
["Dragon Plume"] = {
333554,
},
["[DNT] Ping Nearby Memory"] = {
333555,
},
["[DNT] Small Memories Trigger"] = {
333556,
},
["Ping - Stage 5 [DNT]"] = {
333557,
},
["[DNT] Transform Ping"] = {
333559,
},
["Path of Greed"] = {
333560,
333563,
333564,
347319,
},
["Nightmare Tendrils"] = {
333561,
333608,
},
["[DNT] Jump Charge Dest"] = {
333562,
},
["Announce Conversation"] = {
333573,
333574,
333576,
},
["Mort'regar's Echoes"] = {
333575,
},
["Event Ends Conversation"] = {
333577,
333578,
333586,
333587,
333588,
333589,
},
["Might of the Upper Reaches"] = {
333579,
},
["Sinrunning!"] = {
333580,
},
["Writhing Noose"] = {
333585,
},
["Pridebreaker's Anvil"] = {
333598,
333599,
},
["[DNT] Ping: Darion Exit Portal"] = {
333603,
},
["Ritual of Bone"] = {
333604,
333613,
},
["[DNT] Teleport: Acherus"] = {
333607,
},
["[DNT] Summon Death Gate"] = {
333609,
},
["[DNT] Ping Rift"] = {
333611,
334379,
},
["[DNT] Shadow Teleport Effect"] = {
333617,
},
["Distillation of Sin"] = {
333620,
333621,
},
["Possessed Disguise"] = {
333625,
339295,
},
["Bonerend"] = {
333630,
},
["Tortured Echoes"] = {
333631,
333632,
333633,
333634,
333637,
},
["[DNT] Final Harvest Eligible"] = {
333636,
333639,
},
["[DNT] Final Harvest Ping"] = {
333638,
},
["Mordretha Cosmetics"] = {
333640,
},
["Oribos - Portal to Zones - Ardenweald - TEMP"] = {
333646,
},
["Scenario End [DNT]"] = {
333647,
333649,
},
["Water Sphere (Large) [DNT]"] = {
333655,
},
["TEST - Optional Reagent Messaging (DNT)"] = {
333656,
333658,
333659,
333660,
},
["Kill Credit: Autumnal Rise Investigated"] = {
333662,
},
["Despawn Bunny Clones [DNT]"] = {
333663,
},
["Theotar's Fury"] = {
333666,
},
["Anims: Fly -> Swim (Stoneborn)"] = {
333667,
},
["Rising Suspicion"] = {
333668,
},
["Despawn All Bunny Clones [DNT]"] = {
333671,
},
["Maw Jump to Revendreth Dip"] = {
333674,
333675,
},
["Three Choose One"] = {
333683,
333685,
333686,
},
["Gorm Drool"] = {
333684,
},
["Fixing Up"] = {
333690,
},
["Clear Pile"] = {
333691,
333884,
},
["Flimsy Bubble"] = {
333692,
403077,
},
["Overwatch"] = {
333693,
450384,
},
["[DNT] Scroll 01"] = {
333694,
},
["[DNT] Scroll 02"] = {
333695,
},
["[DNT] Scroll 03"] = {
333696,
},
["[DNT] Scroll 04"] = {
333697,
},
["[DNT] Scroll 05"] = {
333698,
},
["[DNT] Scroll 06"] = {
333699,
},
["Diving Plank [DNT]"] = {
333700,
333702,
333970,
},
["[DNT] Send Event: Spawn Echo"] = {
333701,
},
["Debilitating Wound"] = {
333703,
333709,
},
["Interact (Summon Gorm) [DNT]"] = {
333704,
},
["Teleport: Gorm Vehicle [DNT]"] = {
333705,
},
["Reverse Cast Ride: Gorm [DNT]"] = {
333707,
},
["Decrepit Bite"] = {
333711,
},
["Despawn Upset House Briarbane [DNT]"] = {
333715,
},
["Wicked Blast"] = {
333716,
},
["Darkmoon Deck: Repose"] = {
333721,
},
["Lifted Spirit"] = {
333723,
},
["Ride Balthazar (DNT)"] = {
333727,
},
["Bonestrike"] = {
333728,
},
["Trollguard"] = {
333729,
},
["Port to Tirna Vaal"] = {
333730,
},
["Gentle Repose"] = {
333732,
},
["Web of Repose"] = {
333734,
},
["Arrow Pointing [DNT]"] = {
333738,
333754,
},
["Stunned Anim"] = {
333741,
},
["Shared Ping 1 [DNT]"] = {
333744,
},
["Barrel Piles [DNT]"] = {
333746,
},
["Shared Ping 2 [DNT]"] = {
333750,
},
["Burrowing [DNT]"] = {
333752,
},
["Escape Tunnel [DNT]"] = {
333753,
},
["Shared Ping 3 [DNT]"] = {
333758,
},
["Leather Apron"] = {
333759,
333760,
},
["Hunting Bola"] = {
333761,
},
["Vial of Unseen Poison"] = {
333763,
333764,
345373,
},
["Distracting Charges"] = {
333765,
333766,
333767,
348267,
},
["Grisly Curio"] = {
333771,
333772,
},
["[DNT] Placeholder: Dusty Burrows"] = {
333778,
},
["Humble Gaze"] = {
333779,
},
["[DNT] Send Event: Turn in Tome"] = {
333781,
},
["[DNT] Soul Snack"] = {
333782,
333784,
},
["Sinew-Sewn Tassels"] = {
333786,
},
["Explosive Strength"] = {
333791,
},
["Explosvie Strength"] = {
333792,
},
["Blushing Spiderling"] = {
333794,
},
["Wrathling"] = {
333795,
},
["Bound Lightspawn"] = {
333796,
346419,
},
["Animated Tome"] = {
333797,
},
["Burning Strain/Slime Injection Cooldown"] = {
333798,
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
["Shake it off!"] = {
333810,
},
["Dread Pollen"] = {
333811,
343889,
},
["Dal"] = {
333819,
},
["Ancient Tome"] = {
333821,
},
["Riding Balthazar"] = {
333824,
},
["Ping Delivery Trigger Bunny (DNT)"] = {
333825,
},
["Summon Fungret"] = {
333828,
},
["Fungret"] = {
333829,
},
["Fungarian Furor"] = {
333831,
},
["Fungret Ally"] = {
333833,
},
["Swift Strikes"] = {
333839,
383459,
},
["Bountiful Harvest"] = {
333842,
333844,
},
["Unbalancing Blow"] = {
333845,
},
["Red Ink"] = {
333846,
333847,
},
["Producing Gorm Gris"] = {
333848,
},
["Thistler"] = {
333851,
333853,
},
["Gather Pollen"] = {
333852,
417845,
},
["Grappling Growth"] = {
333854,
347313,
},
["Unlock Pet Cap"] = {
333855,
},
["Repulsive Pennant"] = {
333858,
333860,
350605,
},
["[DNT] Drag Soul"] = {
333859,
},
["Ricocheting Blade"] = {
333861,
},
["[DNT] Carry Treasure"] = {
333862,
},
["Dusky Dredwing Pup"] = {
333863,
},
["Crimson Dredwing Pup"] = {
333865,
},
["Teleportation Network Remote Access"] = {
333866,
},
["Teleportation Network Tracking Spell"] = {
333867,
},
["Violet Dredwing Pup"] = {
333868,
},
["Remote Teleportation Network"] = {
333873,
333886,
},
["Elysian Beacon"] = {
333876,
333877,
},
["[DNT] Summon Chest"] = {
333880,
334123,
366725,
411166,
411704,
411728,
},
["[DNT] Flag Quest: Tap List"] = {
333881,
},
["Darkmoon Deck: Putrescence"] = {
333885,
},
["Area Trigger [DNT]"] = {
333888,
399280,
1223714,
1237254,
1248102,
},
["Vorkai Net"] = {
333890,
351876,
},
["Hateful Fetish"] = {
333891,
333892,
},
["Fae Empowered Elixir"] = {
333893,
},
["Investigate Body"] = {
333894,
444751,
},
["Teleportation Network Tier 1"] = {
333896,
},
["Vile Secretion"] = {
333897,
},
["Teleportation Network Tier 2"] = {
333898,
},
["Teleportation Network Tier 3"] = {
333899,
},
["Dusty Burrows - Cave 1 - Phase Enter"] = {
333900,
},
["Dusty Burrows - Cave 1 - Phase Leave"] = {
333901,
},
["Unraveling Soul"] = {
333903,
333905,
333906,
333928,
},
["Test of Loyalty"] = {
333909,
},
["Branding Iron"] = {
333911,
},
["Flame of Devotion"] = {
333912,
333959,
},
["Wicked Laceration"] = {
333913,
},
["Shadowy Essence"] = {
333917,
333926,
},
["Blessing of Loyalty"] = {
333918,
333922,
333924,
},
["Faerie Lamp"] = {
333923,
},
["Overgrowth Catalyst"] = {
333927,
},
["Elemental Chomp"] = {
333931,
},
["Flopping [DNT]"] = {
333933,
},
["Hammer of Genesis"] = {
333935,
333943,
347685,
},
["Livingwood Pommel"] = {
333937,
},
["[DNT] Building Anima"] = {
333942,
},
["Necrotic Distortion"] = {
333944,
333962,
},
["Seeping Anima"] = {
333945,
},
["Deploy Supplier"] = {
333947,
333960,
356463,
356464,
},
["Draven Vehicle Aura"] = {
333948,
},
["Petrified Wildseed"] = {
333949,
333953,
},
["Ping Self - In Water [DNT]"] = {
333954,
},
["Dusty Burrows - Cave 2 - Phase Enter"] = {
333955,
},
["Dusty Burrows - Cave 2 - Phase Leave"] = {
333958,
},
["Bron's Watch"] = {
333963,
},
["Teach Oribos Flightpoint"] = {
333965,
},
["Interact (Summon Niya) [DNT]"] = {
333967,
},
["Teleport: Cleaner Vehicle [DNT]"] = {
333971,
},
["ForceCast: Pick Me Up [DNT]"] = {
333972,
333991,
},
["ReverseCast: Pick Me Up [DNT]"] = {
333973,
},
["Gladiator's Cleave"] = {
333975,
347645,
},
["Reflection: Massacre"] = {
333978,
333980,
},
["Absorption Aura (DNT)"] = {
333981,
},
["Soul Absorb (DNT)"] = {
333982,
},
["UI: Carrying Grouper [DNT]"] = {
333983,
},
["Cancel: UI: Carrying Grouper [DNT]"] = {
333984,
},
["Culling Strike"] = {
333985,
},
["Hurried Hop"] = {
333986,
333988,
},
["ReverseCast: Collecting [DNT]"] = {
333990,
},
["Carrying Gormling"] = {
333992,
},
["UI: Carrying Gormling [DNT]"] = {
333993,
},
["Cancel: UI: Carrying Gormling [DNT]"] = {
333994,
},
["Ping Self - In Crate [DNT]"] = {
333995,
},
["Incriminating Ledger"] = {
333996,
},
["Crushing Headbutt"] = {
333997,
445581,
},
["Tunneling [DNT]"] = {
333998,
},
["Dusty Burrows - Matriarch's Den - Phase Enter"] = {
334000,
},
["Refresh Marker"] = {
334001,
},
["Temple of Loyalty Barrier"] = {
334003,
},
["Reverberating Leap"] = {
334004,
334009,
334093,
334094,
334106,
334110,
334129,
337644,
339164,
339165,
342566,
344310,
},
["Perpetual Sinstone"] = {
334005,
},
["Gladiator's Warbanner"] = {
334006,
334007,
340404,
},
["Z'rali Riding Player Mod Scale Aura"] = {
334011,
},
["Delivering Supplies [DNT]"] = {
334013,
},
["Z'rali Rides Player Riding Aura"] = {
334014,
},
["[DNT] Maw Dissolve In"] = {
334018,
},
["Bloodthirsty Charge"] = {
334023,
334025,
385832,
385833,
385834,
397099,
},
["Drop Target [DNT]"] = {
334026,
},
["Place Stygia Conduit"] = {
334027,
},
["Aspirant's Bindings"] = {
334030,
334040,
},
["Gateway Visibility"] = {
334031,
334032,
334258,
334259,
334260,
},
["Molten Assault"] = {
334033,
},
["Unstable Construct"] = {
334034,
},
["Z'rali periodic Z Check"] = {
334035,
},
["Ping Vehicle [DNT]"] = {
334037,
1245741,
1245861,
},
["Summon Coalesced Agony"] = {
334041,
},
["[DNT] Summon Weapon"] = {
334042,
},
["Matriarch Cave 2 Emote"] = {
334044,
334045,
},
["Knockback [DNT]"] = {
334047,
454715,
464679,
465455,
471995,
},
["Ominous Portents"] = {
334049,
},
["Play Converstaion"] = {
334052,
},
["Putrid Burst"] = {
334058,
347047,
472355,
1245593,
},
["Death Funnel"] = {
334061,
},
["Zombie Spawn"] = {
334062,
},
["Unearth Soul"] = {
334063,
},
["Volatile Ejection"] = {
334064,
334191,
334228,
334266,
336408,
336413,
336467,
338614,
338619,
338621,
339257,
1226110,
1226111,
1226165,
},
["Mentorship"] = {
334066,
334067,
334068,
334069,
},
["Soulkeeper Enter (DNT)"] = {
334074,
334075,
},
["Shadowcore"] = {
334076,
},
["[DNT] Equip Herald's Footpads"] = {
334078,
},
["Unleash"] = {
334079,
339346,
342826,
343415,
344391,
},
["A Dark Song"] = {
334080,
334081,
335814,
335822,
},
["Release (DNT)"] = {
334086,
},
["Bursting Toxin"] = {
334089,
334090,
},
["Caustic Fog"] = {
334091,
334092,
},
["Carry Revendreth Barrel [DNT]"] = {
334102,
},
["[DNT] Ping Hand of Courage"] = {
334104,
},
["9.0 PvP Power"] = {
334108,
},
["[DNT] Ping Hand of Courage - Pause"] = {
334113,
},
["[DNT] Pause Control Aura"] = {
334114,
},
["[DNT] Stone Explosion"] = {
334117,
},
["Dreadful Anger"] = {
334128,
},
["Echoing Eruption"] = {
334130,
},
["Vantus Rune: Sire Denathrius"] = {
334131,
334136,
},
["Vantus Rune: Huntsman Altimor"] = {
334132,
334137,
},
["Tranquil Wader"] = {
334138,
},
["Pearlwing Heron"] = {
334139,
},
["[DNT] Malfunction"] = {
334140,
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
["Deathbolt Rifts"] = {
334162,
334163,
334167,
336911,
336922,
336924,
342931,
342933,
342934,
},
["Turbulent Juice"] = {
334170,
334171,
334172,
},
["[DNT] Credit: Waystone Open"] = {
334173,
},
["Build Fae Dreamcatcher"] = {
334176,
},
["Death's Demise"] = {
334177,
},
["Create Trigger"] = {
334178,
395866,
},
["Jaina Teleport"] = {
334184,
343882,
344947,
},
["Wave of Darkness"] = {
334187,
334243,
},
["Bonding (DNT)"] = {
334188,
},
["In Between LightParam (Oribos to Ardenweald)"] = {
334193,
},
["In Between LightParam (Ardenweald to Oribos)"] = {
334197,
334370,
},
["Spawn Kah-Delen Clone"] = {
334198,
},
["Plague in a Jar"] = {
334200,
},
["Soul Bond (DNT)"] = {
334201,
334202,
334232,
334233,
334235,
334237,
334238,
334240,
},
["Darkmoon Deck: Indomitable On Cooldown"] = {
334206,
},
["De Other Side"] = {
334211,
334218,
334220,
334222,
334224,
334227,
},
["[DNT] Disperse"] = {
334212,
},
["[DNT] Credit: Jailer's Forces Appear 01"] = {
334213,
},
["[DNT] Credit: Jailer's Forces Appear 02"] = {
334214,
},
["[DNT] Credit: Jailer's Forces Encroach"] = {
334215,
},
["Slow Missiles  (DNT)"] = {
334217,
},
["Darkmoon Deck: Putrescence On Cooldown"] = {
334229,
},
["Medium Missiles (DNT)"] = {
334230,
},
["Fast  Missiles (DNT)"] = {
334236,
},
["Forceful Crash"] = {
334239,
},
["Darkmoon Deck: Repose On Cooldown"] = {
334249,
},
["Darkmoon Deck: Voracity On Cooldown"] = {
334255,
},
["Trapped in Light"] = {
334257,
},
["Breakout [DNT]"] = {
334261,
},
["Extract Agony"] = {
334263,
},
["Gate"] = {
334270,
339417,
341339,
344641,
},
["Crystallized Ichor"] = {
334271,
},
["Conversation [DNT]"] = {
334272,
343557,
343561,
343570,
375316,
447928,
449894,
449898,
449899,
449900,
449901,
462649,
462650,
466430,
467136,
467147,
470150,
470151,
470180,
470181,
470191,
1213802,
1213806,
1213807,
1213808,
1213828,
1213880,
1213881,
1213944,
1213949,
1213962,
1241428,
1254361,
1256878,
1266186,
},
["Key Missile"] = {
334273,
339457,
341338,
344639,
},
["Starved"] = {
334274,
},
["Reading Book (Sitting) [DNT]"] = {
334276,
345979,
},
["Conversation Target"] = {
334279,
},
["Numbing Ichor"] = {
334284,
334285,
},
["Mirror Control"] = {
334286,
},
["Antagonize"] = {
334287,
343298,
343299,
},
["Gift of Patience"] = {
334289,
},
["Gift of Knowledge"] = {
334291,
},
["Witherlight"] = {
334292,
},
["Soul Siphoning"] = {
334295,
},
["Gift of Insight"] = {
334296,
},
["Mirror Base [DNT]"] = {
334297,
},
["Cleanup Conversation"] = {
334299,
339470,
},
["Rune of Rituals"] = {
334300,
334327,
334328,
},
["Imperfect Polymorph"] = {
334307,
},
["Chaining Storms"] = {
334308,
},
["Gift of Judgment"] = {
334310,
},
["Affliction Most Foul"] = {
334311,
334339,
},
["Activate Mirror [DNT]"] = {
334312,
},
["Draught of Midday Calm"] = {
334314,
},
["Summon: Ash Ghoul [DNT]"] = {
334316,
},
["Shared: Mirror Visuals (Dissolve In Only) [DNT]"] = {
334318,
},
["Festering Rot"] = {
334321,
334322,
338470,
348170,
445594,
445597,
},
["Motivational Clubbing"] = {
334323,
334324,
},
["Bludgeoning Bash"] = {
334326,
},
["Rune of Constructs"] = {
334330,
334331,
334332,
},
["Pick up Box"] = {
334333,
},
["Oversized Boots"] = {
334337,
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
["Battlefield Inspiration"] = {
334344,
},
["Extensive Martial Prowess"] = {
334345,
},
["Battlefield Valor"] = {
334346,
},
["[DNT] Blood Splat (Purple)"] = {
334347,
},
["Peck Acorn"] = {
334348,
334350,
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
["Moonsight"] = {
334353,
334414,
},
["[DNT] Obelisk Ping"] = {
334355,
},
["Summon Beam Bunny [DNT]"] = {
334356,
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
["Forward"] = {
334368,
334374,
371200,
},
["Back"] = {
334369,
334375,
},
["Movement"] = {
334371,
},
["Niya Linger (DNT)"] = {
334376,
},
["Explosive Vellum"] = {
334377,
334378,
},
["Release Specimen"] = {
334381,
},
["Phalynx of Loyalty"] = {
334382,
},
["[DNT] Kill Credit: Rift"] = {
334385,
},
["Phalynx of Humility"] = {
334386,
},
["Shatter Prison"] = {
334389,
},
["Maldraxxus Covenant Ability"] = {
334390,
},
["Phalynx of Courage"] = {
334391,
},
["Draught of Waning Twilight"] = {
334393,
334400,
},
["Impaling Shards"] = {
334394,
334489,
435144,
},
["Combine Tools"] = {
334397,
},
["Phalynx of Purity"] = {
334398,
},
["[DNT] Smoldering"] = {
334399,
},
["In Between LightParam (Maldraxxus to Oribos)"] = {
334401,
},
["In Between LightParam (Oribos to Maldraxxus)"] = {
334402,
},
["Eternal Phalynx of Purity"] = {
334403,
},
["Spreadshot"] = {
334404,
335230,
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
["[DNT] Wrong Incense Order"] = {
334410,
},
["Preserved Ironwood Seed"] = {
334412,
},
["Red Noggin Candle"] = {
334413,
},
["Frozen Blast"] = {
334418,
334419,
},
["[DNT] Adrestes Summoned"] = {
334424,
},
["[DNT] Medium Fire Effect"] = {
334425,
},
["Guardian's Barrier"] = {
334428,
},
["Fae Illusion"] = {
334430,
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
["Mirror Teleport [DNT]"] = {
334434,
334437,
334441,
334442,
334445,
334446,
334449,
334450,
},
["Potion of Unusual Strength"] = {
334436,
},
["'Borrowed' Soulstone"] = {
334438,
},
["\"Borrowed Soulstone\""] = {
334439,
},
["Anima Residue"] = {
334443,
},
["Mitey Attractive"] = {
334444,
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
["Mysterious Mirrors"] = {
334454,
},
["Pocket Embers"] = {
334458,
},
["Silent Spirit"] = {
334459,
334460,
},
["Summon: Praetor [DNT]"] = {
334464,
},
["Summon: Elemental [DNT]"] = {
334465,
},
["Summon: Drust Man [DNT]"] = {
334466,
},
["Summon: Drust Female [DNT]"] = {
334467,
},
["Summon: Super Zombie [DNT]"] = {
334468,
},
["Summon: Spriggan Rare [DNT]"] = {
334469,
},
["Cosmetic Ritual Channel  (Omni)"] = {
334471,
},
["Mask 1: Outcast [DNT]"] = {
334472,
},
["Medium 1: Urn [DNT]"] = {
334473,
},
["Gorm Egg Goo"] = {
334477,
},
["Clone Slime"] = {
334478,
},
["On Spawn Slime Perimeter (DNT)"] = {
334479,
},
["Slime Fear"] = {
334480,
},
["Reached Slime Delivery Point (DNT)"] = {
334481,
},
["Restoration Deathwalker"] = {
334482,
},
["Placing Fetish"] = {
334483,
},
["Sever Flesh"] = {
334488,
},
["General Kaal Damage Absorb Check"] = {
334492,
},
["Soporific Shimmerdust"] = {
334493,
334496,
339777,
},
["Maw Explosion"] = {
334497,
},
["Pink Party Hat"] = {
334499,
355383,
},
["Bryndaor's Might"] = {
334501,
334502,
},
["Huntsman's Bond"] = {
334504,
334671,
334685,
335118,
344384,
344388,
344394,
344400,
},
["Shimmerdust Sleep"] = {
334505,
339769,
},
["[DNT] Ping: First Clue"] = {
334506,
},
["[DNT] Ping: Second Clue"] = {
334507,
},
["[DNT] Ping: Third Clue"] = {
334508,
},
["Warlord's Slam"] = {
334509,
},
["Port to Theater of Pain"] = {
334510,
},
["Gluttonous"] = {
334511,
},
["Slimy Consumptive Organ"] = {
334512,
345687,
},
["A1/S1"] = {
334514,
},
["A1/S2"] = {
334515,
},
["A2/S1"] = {
334516,
},
["A2/S2"] = {
334517,
},
["A2/S3"] = {
334518,
},
["A3/S1"] = {
334519,
},
["A4/S1"] = {
334520,
},
["A5/S1"] = {
334521,
},
["Spare Parts"] = {
334524,
334550,
334611,
340751,
},
["Crimson Rune Weapon"] = {
334525,
334526,
},
["Snaring Gore"] = {
334529,
334530,
},
["Shield of Laguas"] = {
334532,
},
["Throw Research"] = {
334534,
},
["Beak Slice"] = {
334535,
},
["Tirnenn Wrath"] = {
334536,
334669,
334679,
},
["Fae Revel Masque"] = {
334537,
},
["Deaden Magic"] = {
334538,
},
["Vorkai Charge"] = {
334539,
334699,
334700,
334702,
334715,
},
["Trickster's Moves"] = {
334540,
},
["Curse of Petrification"] = {
334541,
},
["_JKL - Favorite Auto Test"] = {
334543,
},
["Spare Crate"] = {
334545,
},
["Crown of the Righteous"] = {
334548,
},
["Heart of the Crest: Quest Complete"] = {
334557,
},
["Credit - Rury Agrees [DNT]"] = {
334560,
},
["Dread Shot"] = {
334567,
},
["Credit - Awool Agrees [DNT]"] = {
334569,
},
["Elemental Lightning"] = {
334570,
},
["Hit Left Vent"] = {
334572,
334574,
},
["Achievement Feign Death"] = {
334573,
},
["Earthen Crush"] = {
334575,
407590,
407591,
407596,
407597,
407599,
407601,
},
["Hit Right Vent"] = {
334576,
334577,
},
["Gorefiend's Domination"] = {
334580,
350914,
},
["Koltira's Favor"] = {
334583,
334584,
},
["Soulbound Tyrant"] = {
334585,
},
["Ta'saran's Trap"] = {
334587,
334588,
},
["Bear Rush - Impact"] = {
334590,
},
["Soulborne Clasp"] = {
334592,
352140,
},
["Bear Rush - Rush"] = {
334593,
},
["Fire Ping"] = {
334594,
334600,
334601,
},
["Drust Corruption"] = {
334595,
},
["Bear Rush - Area Trigger"] = {
334599,
},
["Bear Rush - Area Trigger cancel"] = {
334602,
},
["Cartel Ta Justice"] = {
334603,
334648,
},
["Leaf on the Water"] = {
334604,
},
["Summon Spare Parts"] = {
334607,
334608,
},
["Mindless Fixation"] = {
334609,
},
["Hunt Prey"] = {
334610,
383693,
},
["[DNT] Compassion Spawn Effect"] = {
334621,
},
["Abyssal Detonation"] = {
334625,
334626,
343481,
1236343,
},
["Elusive Faerie Cache"] = {
334627,
},
["Shattered Conduits"] = {
334630,
334718,
},
["Throw Gift"] = {
334631,
},
["Bound to Bwonsamdi (DNT)"] = {
334632,
},
["Cosmetic Anima Drain"] = {
334633,
},
["In Sewer"] = {
334638,
},
["In Amphitheater"] = {
334639,
},
["Appetizer"] = {
334640,
},
["Near Cliff [DNT]"] = {
334642,
},
["Spear of Duty"] = {
334643,
334649,
334652,
334659,
334684,
},
["Ash Cloud"] = {
334645,
334647,
},
["Area Trigger: Yellow Arrow [DNT]"] = {
334650,
378416,
378419,
378421,
378422,
1225620,
},
["High and Dry"] = {
334654,
},
["Burn Flowers"] = {
334655,
},
["Finger Food"] = {
334656,
334657,
},
["ExSPEARiential"] = {
334658,
},
["Anima Infused Strike"] = {
334660,
},
["Frightened Cries"] = {
334664,
},
["Cancel: Dragging Thief [DNT]"] = {
334665,
},
["Examine Gift"] = {
334666,
},
["Obscuring Ash"] = {
334667,
},
["Trigger: Cancel [DNT]"] = {
334668,
},
["Toss Soul Stalker Trap"] = {
334670,
347412,
},
["Soulsnared"] = {
334672,
},
["Cyclonic Chronicles"] = {
334677,
334680,
},
["Back to Lily Pad (DNT)"] = {
334682,
},
["Book Storm"] = {
334686,
334716,
334720,
},
["Fae Banner"] = {
334694,
},
["[DNT] Player Summoned Portal"] = {
334698,
},
["[DNT] Enter Rift - Missile"] = {
334701,
335420,
},
["[DNT] Periodic"] = {
334703,
335419,
392059,
1249360,
1293573,
1298326,
},
["[DNT] Enter Rift - Dissolve"] = {
334707,
335421,
354693,
355469,
},
["Inside the Rift"] = {
334710,
},
["[DNT] Transition Aura + Trigger Missile, Phase Aura, Teleport"] = {
334711,
},
["[DNT] Memorial Shrine Tracking Aura"] = {
334719,
},
["Damaged Targeting"] = {
334721,
},
["Grip of the Everlasting"] = {
334722,
334724,
},
["Dummy Targeter [DNT]"] = {
334723,
},
["[DNT] Give Memorial Shrine Key"] = {
334726,
},
["Pendrake's Locket"] = {
334730,
334731,
},
["Despairing Blast"] = {
334733,
},
["Credit - Slanknen Agrees [DNT]"] = {
334734,
},
["Dark Portents"] = {
334735,
},
["Summon Soul Shade"] = {
334736,
},
["Summon: Rare [DNT]"] = {
334737,
},
["Winter Queen Dissolve In"] = {
334738,
},
["Ardenweald Dissolve In"] = {
334739,
},
["Access to Torghast"] = {
334746,
},
["Unified Front"] = {
334752,
334753,
},
["Question [DNT]"] = {
334754,
},
["Essence Sap"] = {
334755,
462263,
462264,
462266,
},
["Shades of Bargast"] = {
334757,
334758,
334759,
334785,
335301,
},
["Shades of Bargast Death Cosmetic"] = {
334760,
},
["Ping Dreamweaver"] = {
334762,
},
["Cosmetic - Healing Circle"] = {
334763,
},
["Heart Rend"] = {
334765,
},
["Feed on Dead Venthyr"] = {
334766,
},
["Dreamweaver's Blessing"] = {
334767,
},
["Tome of Power"] = {
334768,
386859,
400657,
},
["Heart Hemorrhage"] = {
334771,
},
["Dark Magic"] = {
334773,
},
["Wing Cohesion"] = {
334776,
},
["Carry Bottles On Tray"] = {
334777,
},
["Ping Sentry"] = {
334780,
334790,
},
["Cosmetic - Ready Rifle"] = {
334781,
},
["I Can See My House From Here"] = {
334782,
},
["Skull"] = {
334788,
334822,
},
["Golden Cloudfeather"] = {
334789,
},
["Undeath Barrier"] = {
334791,
},
["Command Bargast"] = {
334792,
335126,
},
["Summon Silver Teroclaw"] = {
334793,
},
["Blood Energy"] = {
334795,
1284727,
},
["Sable"] = {
334796,
},
["Brightscale Hatchling"] = {
334798,
},
["Blood Beam (DNT)"] = {
334799,
},
["Inspirewing Presence"] = {
334802,
334804,
},
["Remove Barrier - Event [DNT]"] = {
334803,
},
["Spiritual Knowledge"] = {
334809,
},
["Captive Loa"] = {
334810,
},
["Summon Skull"] = {
334815,
},
["Ripped Soul Ghost Visual"] = {
334816,
},
["Clear Player Debuffs"] = {
334817,
},
["Drust Banner"] = {
334818,
},
["Maw Rat Fireball"] = {
334823,
},
["Swift of Hoof"] = {
334829,
354268,
},
["Ping Niya"] = {
334830,
},
["Niya's Blessing"] = {
334832,
},
["Enriched Fiber"] = {
334833,
},
["Imbued Fetish"] = {
334835,
},
["Reanimated Shambler"] = {
334836,
},
["Summon Reanimated Shambling Horror"] = {
334837,
},
["Spell Override"] = {
334838,
334839,
334861,
334892,
},
["Shimmer Blossom"] = {
334840,
},
["Cosmetic - Speed Circle"] = {
334843,
},
["Necrotic Summon"] = {
334844,
334846,
},
["Icy Feet"] = {
334845,
334849,
334866,
396713,
407581,
407582,
407648,
},
["Cancel High and Dry (DNT)"] = {
334847,
},
["Gargon Training"] = {
334850,
},
["Necroblast"] = {
334851,
},
["Petrifying Howl"] = {
334852,
334889,
334919,
},
["Play Fae Harp"] = {
334853,
},
["Crushing Stone"] = {
334858,
334860,
},
["Defend Yourself [DNT]"] = {
334859,
},
["Cosmetic - Damage Circle"] = {
334862,
},
["Caustic Muck"] = {
334863,
334864,
357203,
},
["Hunter's Efficiency"] = {
334865,
},
["Summon Deathfang"] = {
334867,
},
["Korayn's Blessing"] = {
334869,
},
["Play Fae Drum"] = {
334871,
},
["Drop Strongbox"] = {
334876,
334877,
},
["Sticky Muck"] = {
334878,
334882,
347411,
},
["Victory Charge"] = {
334879,
},
["Cloned Slime Perimeter (DNT)"] = {
334880,
},
["Call of War"] = {
334885,
},
["Despairing Reflection"] = {
334886,
},
["Lingering Despair"] = {
334887,
},
["Frenzied Monstrosity"] = {
334888,
334895,
334896,
},
["Azure Starleaf"] = {
334891,
},
["Stone Shards"] = {
334893,
},
["Spotted Dreamstool"] = {
334894,
},
["Soul Torment"] = {
334897,
1216298,
1253700,
1253703,
},
["Death's Certainty"] = {
334898,
},
["Slime Ball"] = {
334902,
334903,
},
["Xandria's Strike"] = {
334904,
334905,
},
["[DNT] Gateway Shard Active Visual"] = {
334906,
},
["Oppressive Atmosphere"] = {
334909,
334952,
334955,
},
["Spawn State Dead (No Anim)"] = {
334911,
},
["Unravelling Soul"] = {
334915,
},
["Umbral Crash"] = {
334917,
334918,
334921,
},
["Polearm"] = {
334922,
},
["Wretched Phlegm"] = {
334926,
334928,
},
["Serrated Swipe"] = {
334929,
},
["[DNT] Ping: Bridge Reached"] = {
334931,
},
["Brimming with Wrath"] = {
334935,
334937,
},
["Ping Healer"] = {
334946,
},
["Gargantuan Spawn"] = {
334947,
},
["Spatial Shift"] = {
334951,
},
["Summon Watcher Ryleth"] = {
334954,
},
["Cosmetic - Drust Soul Shade"] = {
334958,
},
["Harmonic Resonance"] = {
334959,
},
["Flames of Courage"] = {
334962,
335117,
335987,
335998,
345337,
},
["Shattered Flesh"] = {
334964,
},
["Goliath: Offline"] = {
334966,
},
["Angering Shriek"] = {
334967,
},
["Coalescing"] = {
334970,
334984,
},
["Essence Shift"] = {
334972,
335457,
336614,
338563,
342639,
342644,
342645,
346280,
},
["Timer 1"] = {
334978,
},
["Timer 2"] = {
334979,
},
["Timer 3"] = {
334981,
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
["Plague Annihilation"] = {
334988,
342751,
},
["Summon Pink Glimmerfly"] = {
334989,
},
["Summon Olive Dragon Turtle"] = {
334991,
},
["Thread of Beads"] = {
334992,
},
["Bone Spear"] = {
334995,
335296,
342675,
},
["Pet Battle PvP Power"] = {
334997,
},
["Stellar Cloud"] = {
334999,
335000,
335001,
335002,
335003,
},
["[DNT] Cosmetic Missile"] = {
335006,
395568,
395569,
395570,
395571,
},
["Bonesaw"] = {
335009,
345105,
345172,
345175,
},
["Brutal Vitality"] = {
335010,
384036,
},
["Sparkledust"] = {
335012,
},
["Inflated Ego"] = {
335019,
},
["Arrogant Spectacle"] = {
335020,
},
["Volatile Anima"] = {
335021,
341215,
349989,
},
["Alert Wardens"] = {
335023,
},
["Will of Thros"] = {
335025,
},
["Wood Chunk Throw"] = {
335026,
335166,
},
["Start Covenant Choice Convo"] = {
335029,
},
["Toxic Pride"] = {
335030,
335031,
},
["[DNT] Event - Waystone Charged"] = {
335037,
},
["Sinseeker"] = {
335038,
335114,
335115,
335116,
335304,
},
["Wood Chunk Impact"] = {
335039,
},
["Arctic Flesh"] = {
335040,
},
["Primed Maldracite"] = {
335041,
},
["Skeleton Command"] = {
335042,
335089,
350240,
},
["Goliath Bulwark"] = {
335047,
338639,
},
["Summon Silvershell Snapper"] = {
335050,
},
["Deathfire Essence"] = {
335051,
},
["Rampant Afflictions"] = {
335052,
},
["Goldenpaw Kit"] = {
335053,
},
["Faintly Glowing Ember"] = {
335054,
335057,
},
["EotJ: Set Points (0)"] = {
335058,
},
["Summon Orange Vulpin"] = {
335060,
},
["Summon Red Vulpin"] = {
335062,
},
["Crystallizing Anima"] = {
335068,
335074,
},
["Negative Energy Token"] = {
335069,
345693,
},
["Overwhelming Power!"] = {
335072,
},
["Forge Crystal Mallet"] = {
335073,
},
["Randomize Name: Violence (Expelled) [DNT]"] = {
335075,
},
["Gilded Wader"] = {
335076,
},
["Randomize Name: Gluttony (Expelled) [DNT]"] = {
335078,
},
["Maldracite Coating"] = {
335079,
},
["Summon Silver Crane"] = {
335080,
},
["Maldracite Recharging"] = {
335081,
},
["Devoured Wader"] = {
335083,
},
["Jailer's Chains"] = {
335084,
335086,
},
["Indigo"] = {
335085,
},
["Spirited Skyfoal"] = {
335087,
},
["Small Smooth Spike"] = {
335088,
},
["[DNT] Ping Units"] = {
335093,
335094,
},
["Shard of Milkglass"] = {
335095,
},
["Impressionable Gorger"] = {
335102,
},
["[DNT] Cosmetic - Hephaesius Forging"] = {
335104,
},
["Credit - Banner Planted [DNT]"] = {
335106,
},
["Drop Anima Canister [DNT]"] = {
335108,
},
["Dropping Debris"] = {
335109,
},
["Debris Drop"] = {
335110,
},
["Huntsman's Mark"] = {
335111,
335112,
335113,
},
["Command Margore"] = {
335119,
335120,
},
["Summon Baby Slime"] = {
335121,
345983,
354829,
354859,
358997,
358998,
},
["Jagged Claws Dummy"] = {
335122,
},
["Slime Claimed"] = {
335124,
},
["Rip Soul Dummy"] = {
335125,
},
["Command Hecutis"] = {
335127,
335129,
},
["Slime Jump"] = {
335128,
},
["Aqueous Material Accumulator"] = {
335130,
335708,
},
["Create Backpack"] = {
335131,
347701,
},
["[DNT] Ritual Corpse - WADead04"] = {
335132,
},
["Crasher 1: Complete [DNT]"] = {
335133,
},
["[DNT] OmniChannel"] = {
335134,
},
["Crasher 2: Complete [DNT]"] = {
335135,
},
["Crasher 3: Complete [DNT]"] = {
335136,
},
["Crasher 4: Complete [DNT]"] = {
335137,
},
["Crasher 5: Complete [DNT]"] = {
335138,
},
["Muck Throw"] = {
335139,
},
["Covered in Muck"] = {
335140,
335245,
335246,
344109,
346510,
},
["Bonemend"] = {
335143,
},
["[DNT] PriestChannel"] = {
335144,
},
["[DNT] Cosmetic Missiles"] = {
335145,
335146,
335147,
336501,
},
["Sign of the Twisting Nether"] = {
335148,
},
["Sign of the Scourge"] = {
335149,
},
["Sign of the Destroyer"] = {
335150,
},
["Sign of the Mists"] = {
335151,
},
["Sign of Iron"] = {
335152,
},
["[DNT] Feign Death State"] = {
335153,
335162,
335163,
451019,
1224353,
},
["[DNT] Collapsed Goliath Buff"] = {
335154,
335155,
},
["[DNT] Fix Goliath"] = {
335156,
},
["Charging Amulet"] = {
335167,
},
["[DNT] Ping Hephaesius"] = {
335168,
},
["[DNT] Ping Vashj to Head to Whisperer Vyn"] = {
335169,
},
["Transform to Hidden"] = {
335176,
},
["Death Anima [DNT]"] = {
335178,
},
["Play RTC: Wildseed Damaged"] = {
335179,
},
["Mist Missiles"] = {
335182,
335183,
},
["Frost Anima [DNT]"] = {
335184,
},
["Right Chains to Kael'thas"] = {
335185,
},
["Left Chains to Kael'thas"] = {
335186,
},
["Gluttonous Slam"] = {
335187,
335193,
1216009,
1216013,
},
["Summoner Anima [DNT]"] = {
335188,
},
["Weaken Will"] = {
335190,
},
["[DNT] Hide Chest for RP"] = {
335191,
},
["[DNT] Show Chest"] = {
335192,
},
["[DNT] Start Larion RP"] = {
335194,
},
["[DNT] Cancel Larion RP"] = {
335195,
},
["Enhanced Fleshcraft"] = {
335199,
},
["[DNT] Summon Kleia and Uther"] = {
335207,
335213,
},
["Covered in Muck [DNT]"] = {
335212,
},
["Leaper"] = {
335214,
},
["Riding Hook"] = {
335216,
335248,
},
["Checkpoint 0 - Mistveil Tangle [DNT]"] = {
335217,
},
["Channel Anima [DNT]"] = {
335224,
},
["Iron Maiden"] = {
335225,
335226,
348465,
348680,
348681,
},
["Checkpoint Failed - Mistveil Tangle [DNT]"] = {
335227,
341992,
},
["Maw Testing"] = {
335228,
347132,
},
["Thunderlord"] = {
335229,
385840,
},
["Ashen Juggernaut"] = {
335232,
335234,
392536,
392537,
},
["Gorging Smash"] = {
335233,
1216012,
1221152,
1221170,
1221174,
},
["Mobile Mirror Set"] = {
335238,
335265,
},
["The Wall"] = {
335239,
},
["Thirst For Anima"] = {
335240,
335432,
335434,
},
["Ashen Urn"] = {
335241,
335446,
},
["Crash the Ramparts"] = {
335242,
},
["Muck Toss"] = {
335244,
335259,
},
["[DNT] DK Shadow Channel"] = {
335247,
},
["Summon Ve'nari"] = {
335249,
358144,
},
["Constricting Memories"] = {
335251,
},
["The Ember Court"] = {
335252,
},
["The Countess"] = {
335254,
},
["Mikanikos"] = {
335256,
},
["Writ of Introduction"] = {
335258,
},
["Merciless Bonegrinder"] = {
335260,
346574,
383316,
383317,
},
["[DNT] Teleport: The Maw"] = {
335262,
},
["[DNT] Teleport: Detrithos"] = {
335264,
},
["Forsworn Bolt"] = {
335268,
},
["Battlelord"] = {
335274,
346369,
346370,
386630,
386631,
386632,
},
["Tithe Collector"] = {
335276,
},
["Manifestation Power [DNT]"] = {
335277,
},
["Battlesewn Roc"] = {
335280,
335288,
335701,
},
["Unhinged"] = {
335282,
386628,
},
["Wrangle Roc"] = {
335283,
},
["Unhinged Target Finder"] = {
335285,
386627,
},
["Keen Insight"] = {
335289,
335290,
335917,
335921,
346548,
},
["Panicked Flesh"] = {
335291,
},
["Chain Link"] = {
335293,
335294,
335300,
335468,
335779,
340551,
342430,
},
["Shattering Chain"] = {
335295,
},
["Giant Fists"] = {
335297,
335298,
},
["Shades of Bargast Energy"] = {
335302,
},
["Barbed Shackles"] = {
335305,
335306,
342080,
},
["Do Thing [DNT]"] = {
335309,
},
["Petrifying Howl Target Protection"] = {
335310,
},
["Summon: Devourer (Swarmer) [DNT]"] = {
335311,
},
["Summon: Devourer (Mite) [DNT]"] = {
335312,
},
["Warden's Aegis"] = {
335313,
},
["Summon: Devourer (Gorger) [DNT]"] = {
335314,
},
["Summon: Devourer (Worldeater) [DNT]"] = {
335315,
},
["Maw of Thros"] = {
335316,
},
["Command Margore Conversation"] = {
335318,
},
["Command Bargast Conversation"] = {
335319,
},
["Command Hecutis Conversation"] = {
335320,
},
["Shadow Shift Conversation"] = {
335321,
},
["Hidden Desire"] = {
335322,
335324,
335375,
335377,
335396,
},
["[DNT] Rift FX"] = {
335323,
},
["Jump [DNT]"] = {
335325,
335329,
355821,
355825,
356428,
356454,
391911,
400951,
1256912,
},
["EotJ: Add Points (1000)"] = {
335333,
},
["Hopebreaker"] = {
335344,
357727,
361815,
361816,
361817,
361818,
364237,
},
["Hungering Eruption"] = {
335351,
335445,
335447,
},
["Chain Slam"] = {
335354,
335470,
335471,
335472,
335473,
339190,
341716,
346269,
347515,
},
["Stonequake"] = {
335361,
335371,
341101,
348698,
},
["[DNT] Leave Phase"] = {
335363,
335364,
},
["[DNT] Periodic Trigger"] = {
335366,
},
["Devoured Anima"] = {
335370,
350010,
},
["[DNT] Pillar Counter"] = {
335376,
},
["RTC: Meet the Countess [DNT]"] = {
335378,
335384,
},
["Ripped Soul Movement Speed"] = {
335379,
335381,
},
["Emote To Player Success"] = {
335382,
335394,
},
["Ikaran's Promise (DNT)"] = {
335383,
},
["Failing Flesh"] = {
335390,
},
["Brutalize (DNT)"] = {
335393,
},
["Throw Crystal"] = {
335398,
},
["Necrotic Crash"] = {
335399,
},
["Clora's Promise (DNT)"] = {
335402,
},
["Summon Vol'jin in Beastwarrens (DNT)"] = {
335403,
335410,
},
["Summon Egg-Tender"] = {
335407,
},
["Hologram + Name"] = {
335408,
},
["Bear and Dragon Conversation"] = {
335409,
},
["[DNT] Remornia (Clickable Box)"] = {
335411,
},
["Shifting Strike"] = {
335412,
},
["Shift Strike"] = {
335413,
},
["Track Hir'eek (DNT)"] = {
335414,
},
["[DNT] Kill Credit: Exit Rift"] = {
335415,
},
["Eye of the Jailer: Soul Beacon"] = {
335417,
},
["[DNT] Transition Aura + Trigger Credit, Cancel Phase Aura, Teleport"] = {
335418,
},
["Ping Vol'jin (DNT)"] = {
335422,
},
["Follower: Thela Soulsipper"] = {
335423,
},
["Soul-Touched Spurs"] = {
335424,
},
["Follower: Dug Gravewell"] = {
335425,
},
["Follower: Nerith Darkwing"] = {
335426,
},
["Follower: Stonehuck"] = {
335427,
},
["Track Shadra (DNT)"] = {
335428,
},
["Follower: Kaletar the Mender"] = {
335429,
},
["Follower: Ayeleth the Deprived"] = {
335430,
},
["Archon's Blessing"] = {
335435,
},
["Rezan Fades (DNT)"] = {
335436,
},
["Eonian Lyre"] = {
335437,
},
["Rezan's Essence (DNT)"] = {
335440,
},
["Golden Plume"] = {
335441,
},
["Lorde Herne takes position"] = {
335442,
},
["Ashen Hunger"] = {
335448,
335449,
},
["Ashen Crawler"] = {
335450,
},
["Exploiter"] = {
335451,
335452,
},
["Track Ashamane Pt 1 (DNT)"] = {
335453,
},
["Track Ashamane Pt 2 (DNT)"] = {
335454,
},
["Track Ashamane Pt 3 (DNT)"] = {
335455,
},
["Enduring Blow"] = {
335458,
},
["Restraining Chain"] = {
335465,
335476,
},
["[DNT] Anima Crystal Shard Complete 01"] = {
335466,
},
["Weary Soul"] = {
335474,
335737,
},
["Eye of the Jailer: Current Tier 05"] = {
335478,
},
["Selected Battle for Azeroth"] = {
335482,
420122,
420123,
},
["Bat Visage"] = {
335484,
},
["Sinseeker Conversation"] = {
335488,
},
["[DNT] Summon Aspirant"] = {
335489,
},
["[DNT] Ping: Enter Trigger"] = {
335492,
},
["Severing Roar"] = {
335495,
335518,
335519,
335521,
},
["[DNT] Ping: Leave Trigger"] = {
335496,
},
["Power Swing"] = {
335497,
335523,
335553,
335556,
},
["[DNT] Apply Trigger to Unit"] = {
335498,
},
["Darkening"] = {
335500,
},
["Darkreach"] = {
335501,
},
["Eye of the Jailer: Kill Order"] = {
335503,
},
["Quest Tracker Stonehuck"] = {
335504,
},
["[DNT] Anima Crystal Shard Complete 02"] = {
335506,
},
["[DNT] Anima Crystal Shard Complete 03"] = {
335507,
},
["[DNT] Anima Crystal Shard Complete 04"] = {
335508,
},
["[DNT] Anima Crystal Shard Complete 05"] = {
335510,
},
["[DNT] Anima Crystal Shard Complete 06"] = {
335512,
},
["[DNT] Anima Crystal Shard Complete 07"] = {
335513,
},
["Leda's Promise (DNT)"] = {
335515,
},
["Mirror Trap"] = {
335516,
335527,
350494,
350495,
350497,
350499,
},
["Oath of the Harvesters"] = {
335533,
335539,
},
["Quest Tracker Thela"] = {
335534,
},
["[DNT] Anima Crystal Shard Complete 08"] = {
335535,
},
["[DNT] Anima Crystal Shard Complete 09"] = {
335543,
},
["Empower Area [DNT]"] = {
335545,
},
["Explosion (DNT)"] = {
335547,
},
["Sophone's Promise (DNT)"] = {
335548,
},
["Soul Drained"] = {
335550,
},
["[DNT] Anima Crystal Shard Complete 10"] = {
335551,
},
["Remaining Anima"] = {
335552,
},
["Quest Tracker Kaletar"] = {
335554,
},
["Cadence of Fujieda"] = {
335555,
335558,
383918,
383919,
},
["Pendulum of Impending Doom"] = {
335557,
},
["[DNT] Anima Crystal Shard Complete 11"] = {
335560,
},
["Chakram Throwers"] = {
335562,
},
["[DNT] Anima Crystal Shard Complete 12"] = {
335563,
},
["[DNT] Anima Crystal Shard Complete 13"] = {
335565,
},
["Bag of Munitions"] = {
335566,
356264,
364741,
},
["Deathmaker"] = {
335567,
},
["[DNT] Anima Crystal Shard Complete 14"] = {
335568,
},
["[DNT] Anima Crystal Shard Complete 15"] = {
335569,
},
["[DNT] Anima Crystal Shard Complete 16"] = {
335570,
},
["Taxi Path - Beat Boss"] = {
335571,
},
["[DNT] Anima Crystal Shard Complete 17"] = {
335572,
},
["Despawn Sylvar"] = {
335573,
},
["Taxi Path - Beat Boss Return"] = {
335575,
},
["Ascendant's Lodestar"] = {
335576,
},
["Watch of the Wise"] = {
335577,
335704,
335839,
335842,
347580,
347581,
},
["Vesper of Clarity"] = {
335578,
335812,
347628,
356503,
},
["Quest Tracker Ayeleth"] = {
335580,
335585,
},
["Carrying Essence Font"] = {
335581,
},
["[DNT] Anima Crystal Shard Complete 18"] = {
335583,
},
["[DNT] Anima Crystal Shard Complete 19"] = {
335584,
},
["Immediate Extermination"] = {
335586,
346446,
348969,
348974,
353591,
359383,
},
["[DNT] Anima Crystal Shard Complete 20"] = {
335588,
},
["[DNT] Anima Crystal Shard Complete 21"] = {
335590,
},
["Crafting: Charm of Alacrity"] = {
335591,
},
["Charm of Alacrity"] = {
335593,
335596,
338127,
1239928,
1239929,
},
["Will of the Berserker"] = {
335594,
335597,
},
["Selected the Present"] = {
335595,
335807,
},
["Quaking Shockwave"] = {
335599,
335604,
335637,
335669,
335670,
335676,
335682,
},
["Glowing Pollen Satchel"] = {
335600,
},
["Shard of Silvered Glass"] = {
335601,
},
["Charm of Persistence"] = {
335602,
335603,
338075,
},
["Crafting: Charm of Persistence"] = {
335605,
},
["Marked for Collection"] = {
335606,
},
["Mote of Blood Thirst"] = {
335607,
},
["Majestic Antler Fragment"] = {
335608,
},
["[DNT] Anima Crystal Shard Complete 22"] = {
335609,
},
["Anima Collected"] = {
335610,
},
["Capsule of Pure Moonlight"] = {
335611,
335614,
},
["[DNT] Anima Crystal Shard Complete 23"] = {
335613,
},
["[DNT] Anima Crystal Shard Complete 24"] = {
335615,
},
["Drinking Chalice (Sitting) [DNT]"] = {
335617,
},
["Charm of Buff 4"] = {
335618,
},
["Charm of Discord"] = {
335619,
338128,
338129,
338130,
},
["Serrated Arrowhead"] = {
335620,
},
["[DNT] Anima Crystal Shard Complete 25"] = {
335621,
},
["[DNT] Anima Crystal Shard Complete 26"] = {
335622,
},
["Charm of Buff 5"] = {
335624,
},
["[DNT] Anima Crystal Shard Complete 27"] = {
335625,
},
["Charm of Focus"] = {
335626,
335845,
345032,
345034,
345035,
345036,
},
["[DNT] Anima Crystal Shard Complete 28"] = {
335627,
},
["[DNT] Anima Crystal Shard Complete 29"] = {
335628,
},
["Blood-soaked Bow String"] = {
335630,
},
["[DNT] Anima Crystal Shard Complete 30"] = {
335631,
},
["Deathdealer's Scope"] = {
335632,
},
["[DNT] Anima Crystal Shard Complete 31"] = {
335634,
},
["[DNT] Anima Crystal Shard Complete 32"] = {
335636,
},
["[DNT] Anima Crystal Shard Complete 33"] = {
335638,
},
["[DNT] Anima Crystal Shard Complete 34"] = {
335639,
},
["[DNT] Anima Crystal Shard Complete 35"] = {
335640,
},
["Dried Blood of the Beast"] = {
335643,
},
["White Pollen Mote"] = {
335644,
},
["Perfectly Preserved Insect"] = {
335645,
},
["Empowered Strike"] = {
335646,
},
["[DNT] Anima Crystal Shard Complete 36"] = {
335647,
},
["[DNT] Anima Crystal Shard Complete 37"] = {
335648,
},
["[DNT] Anima Crystal Shard Complete 38"] = {
335649,
},
["[DNT] Anima Crystal Shard Complete 39"] = {
335650,
},
["[DNT] Anima Crystal Shard Complete 40"] = {
335651,
},
["[DNT] Anima Crystal Shard Complete 41"] = {
335652,
},
["[DNT] Anima Crystal Shard Complete 42"] = {
335653,
},
["[DNT] Anima Crystal Shard Complete 43"] = {
335654,
},
["[DNT] Anima Crystal Shard Complete 44"] = {
335655,
},
["[DNT] Anima Crystal Shard Complete 45"] = {
335656,
},
["[DNT] Anima Crystal Shard Complete 46"] = {
335657,
},
["[DNT] Anima Crystal Shard Complete 47"] = {
335658,
},
["[DNT] Anima Crystal Shard Complete 48"] = {
335659,
},
["[DNT] Anima Crystal Shard Complete 49"] = {
335660,
},
["[DNT] Anima Crystal Shard Complete 50"] = {
335661,
},
["Taxi Path - Shortcut Forward"] = {
335662,
},
["Enable Shortcut Forward"] = {
335663,
},
["[DNT] Teleport: Waystone"] = {
335665,
},
["Scroll of Teleport: Theater of Pain"] = {
335671,
},
["Ripped Soul Despawn Cosmetic"] = {
335672,
},
["Sky Battle RTC"] = {
335673,
},
["Unschackle"] = {
335683,
},
["Steward Hold Broom (NOT SWEEPING ANIM) - Breakable"] = {
335688,
},
["Dried Flower Petal"] = {
335689,
},
["Other Half"] = {
335691,
},
["Reverse Cast Other Half (DEMON CREATOR)"] = {
335692,
},
["Surge of Pain"] = {
335694,
},
["Crafting: Kyrian Smith's Kit"] = {
335696,
},
["Shielded Charging"] = {
335697,
335815,
335819,
},
["Oonar's Arm"] = {
335698,
},
["Sigil of Haunting Memories"] = {
335700,
335705,
},
["Traverse to the Queen's Conservatory"] = {
335702,
},
["Queen's Conservatory"] = {
335703,
335787,
344292,
344304,
},
["Summon Condemned"] = {
335709,
335732,
335835,
},
["The Jailer's Command"] = {
335710,
},
["Bleak Despair"] = {
335713,
},
["Harmonic Convergence"] = {
335714,
},
["Follower: Kythekios"] = {
335715,
},
["Reprisal"] = {
335718,
335734,
},
["Hound Death Conversation 01"] = {
335722,
},
["Hound Death Conversation 02"] = {
335726,
},
["Hound Death Conversation 03"] = {
335727,
},
["Summoner Missing Despawn"] = {
335728,
},
["Anima Sickness"] = {
335730,
},
["Empowered Throw"] = {
335735,
335736,
},
["Uneasy"] = {
335738,
},
["Twin Friendship Ring"] = {
335741,
},
["Follower: Teliah"] = {
335742,
},
["Follower: Telethakas"] = {
335743,
},
["Massive Charge"] = {
335744,
335748,
335756,
335761,
396600,
396601,
},
["Grow Aura"] = {
335745,
},
["Soul Summon"] = {
335746,
},
["Hardened Bark Sliver"] = {
335747,
},
["Summon Memories [DNT]"] = {
335749,
},
["Missile: Summon Memories [DNT]"] = {
335750,
},
["Corpulent Bonetusk"] = {
335753,
},
["Coil of Wire"] = {
335754,
335757,
},
["Pernicious Bonetusk"] = {
335755,
},
["Seismic Reverberation"] = {
335758,
335759,
335760,
382956,
424889,
},
["Luminous Webspinner"] = {
335762,
},
["Playing a Tune"] = {
335763,
},
["Boneweave Hatchling"] = {
335764,
},
["Skittering Venomspitter"] = {
335765,
},
["Coalesced Spirit Droplet"] = {
335766,
},
["Inexorable Pull"] = {
335767,
},
["Fracture Soul"] = {
335768,
335794,
335801,
336856,
350022,
350023,
350028,
350030,
350033,
350035,
353986,
353987,
353991,
353993,
},
["Credit - Gazed into the Mirror [DNT]"] = {
335770,
},
["Energy Focusing Crystal"] = {
335771,
},
["Stand Here [DNT]"] = {
335772,
},
["Waltzing Venthyr"] = {
335773,
},
["Unyielding Shield"] = {
335774,
335775,
335776,
335777,
335778,
346693,
346694,
},
["Battle"] = {
335780,
336014,
336015,
336016,
1310134,
},
["[DNT] Send Event to Khaliiq"] = {
335782,
},
["Search for Darion"] = {
335785,
},
["Traverse from the Queen's Conservatory"] = {
335786,
},
["Quest Tracker Kythekios"] = {
335788,
},
["Kill Credit: Soulbind with Draven"] = {
335790,
},
["Ping Spell Bunny"] = {
335797,
},
["Quest Tracker Teliah"] = {
335799,
335818,
335830,
335841,
},
["Hurl Wild Spear"] = {
335802,
},
["Carrying Wild Spear"] = {
335803,
},
["Mograines Troops"] = {
335804,
},
["Archon's Bastion"] = {
335805,
335806,
335809,
335816,
},
["[DNT] Shielded Charging"] = {
335808,
},
["\"Restless Dreamer\" Second Conversation"] = {
335810,
},
["Kyrian's Attack"] = {
335813,
},
["Clear Tone"] = {
335820,
335821,
335826,
},
["Anima Ring [DNT]"] = {
335823,
},
["Charm Beast"] = {
335825,
},
["[DNT] Fel Reaver Spawn"] = {
335827,
},
["[DNT] Ping Self"] = {
335828,
356473,
},
["Free Mograine"] = {
335829,
},
["Use Equipment"] = {
335832,
},
["Kleia Skill 2 (DNT)"] = {
335833,
},
["Kleia Skill 3 (DNT)"] = {
335834,
},
["Graveyard"] = {
335838,
383269,
383313,
1242218,
1263602,
},
["Sorrowbane"] = {
335840,
335851,
},
["Kill Credit: Soulbind with Theotar"] = {
335846,
},
["Illusion Breakdown"] = {
335848,
335850,
},
["Charm of Energizing"] = {
335849,
},
["Charm of Buff 7"] = {
335852,
335854,
},
["Broker Teleport"] = {
335855,
},
["Ride dragon [DNT]"] = {
335860,
},
["Oil of Ethereal Force"] = {
335861,
},
["Destroy Sinstone"] = {
335862,
},
["Larva Bomb"] = {
335865,
335866,
335867,
335869,
335877,
336417,
344005,
},
["Sinstone Smash"] = {
335868,
},
["Quest Complete: Ancient Sinstone [DNT]"] = {
335871,
},
["Dusk Elegy"] = {
335875,
},
["Spur Roc"] = {
335876,
},
["Clinging Infestation"] = {
335881,
335882,
340648,
340649,
},
["Flap!"] = {
335883,
},
["Temel Return"] = {
335884,
},
["Temel Aura"] = {
335885,
},
["Earthen Harmony"] = {
335886,
382020,
},
["Post Darkreach [DNT]"] = {
335887,
},
["Primal Tide Core"] = {
335889,
382045,
},
["Flight out of Darkreach"] = {
335890,
},
["Spiritwalker's Tidal Totem"] = {
335891,
335892,
404522,
404523,
},
["Jonat's Natural Focus"] = {
335893,
335894,
347815,
},
["Primal Lava Actuators"] = {
335895,
335896,
},
["Witch Doctor's Wolf Bones"] = {
335897,
},
["Messenger Eater"] = {
335898,
},
["Legacy of the Frost Witch"] = {
335899,
335901,
},
["Allied Forces [dnt]"] = {
335905,
},
["Cancel Inexorable Pull"] = {
335906,
},
["Main Course"] = {
335908,
},
["Dessert"] = {
335909,
},
["Necrotic Swirl"] = {
335918,
},
["Webshaping"] = {
335919,
},
["Repair Soulweb"] = {
335920,
},
["[DNT] Javelin Visual"] = {
335922,
},
["Take The Oath"] = {
335923,
},
["Bond of Slime"] = {
335926,
},
["Spirit Chicken on Head"] = {
335929,
},
["Honed Judgement"] = {
335930,
},
["Freezing Pulse"] = {
335938,
335955,
335956,
},
["Freezing Limbs"] = {
335946,
},
["[DNT] Heraclor Kills a Unit"] = {
335950,
},
["Devouring Expulsion"] = {
335954,
335968,
},
["Power of the Primus"] = {
335958,
335959,
335961,
361409,
361667,
},
["Darkreach Cancel"] = {
335964,
},
["Bubbling Pustule"] = {
335966,
},
["Shy Melvin"] = {
335969,
},
["Cancel Stand Here [DNT]"] = {
335971,
},
["Plaguelouse Larva"] = {
335972,
},
["Summon Barricade Collision"] = {
335973,
},
["Corpselouse Larva"] = {
335974,
},
["Beacon of Courage"] = {
335975,
},
["Feasting Larva"] = {
335977,
},
["Writhing Spine"] = {
335979,
},
["Backbone"] = {
335980,
338057,
},
["Plague Fever"] = {
335982,
},
["Life-Eater Summon"] = {
335985,
},
["Randomize Guests: Group A [DNT]"] = {
335989,
},
["Randomize Guests: Group B [DNT]"] = {
335990,
},
["Randomize Guests: Group C [DNT]"] = {
335991,
},
["Randomize Guests: Group D [DNT]"] = {
335992,
},
["Enchant Soulweb"] = {
335993,
},
["Bounding Duskshroom"] = {
335994,
335995,
},
["Misty Mindshroom"] = {
335996,
},
["Smoldering Ire"] = {
335997,
336000,
336004,
336007,
336008,
},
["Remove final Barrier - Event [DNT]"] = {
336001,
},
["Queen's Wrath"] = {
336003,
336006,
},
["The Penitent One"] = {
336009,
336011,
},
["Remove: 1 Extra Invitation [DNT]"] = {
336013,
},
["Clear Battle"] = {
336017,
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
["Boss 01 RP Charge to Dest"] = {
336023,
},
["Toenail"] = {
336024,
},
["Boss 01 RP Knock Down"] = {
336025,
},
["Frilled Filtershroom"] = {
336026,
},
["Wiry Wildershroom"] = {
336027,
},
["Heavy Heartshroom"] = {
336028,
},
["Mu'dud"] = {
336030,
338058,
},
["Foulwing Buzzer"] = {
336031,
},
["Uncontrolled Vomiting"] = {
336033,
},
["Quest Tracker Ispiron"] = {
336035,
},
["Marrowfang"] = {
336036,
},
["Callow Flayedwing"] = {
336038,
},
["Gruesome Flayedwing"] = {
336039,
1263383,
},
["Heartshroom Bloat"] = {
336040,
},
["Bonesewn Fleshroc"] = {
336041,
338052,
},
["Hulking Deathroc"] = {
336042,
},
["Mindshroom Vertigo"] = {
336043,
},
["Wildershroom Sickness"] = {
336044,
},
["Predatory Plagueroc"] = {
336045,
},
["[DNT] Create Items"] = {
336049,
},
["Aura: Do Things After Exit Scenario [DNT]"] = {
336050,
},
["Blistering Expulsion"] = {
336051,
336052,
336056,
},
["Destroy Barricade"] = {
336053,
336634,
},
["Forest Stalker"] = {
336054,
},
["Survival Skills"] = {
336055,
},
["Blistering Pool"] = {
336057,
336134,
345630,
},
["Rooted Memories"] = {
336059,
344931,
344932,
},
["Slime Charge"] = {
336061,
336090,
336105,
},
["Windspeaker's Lava Resurgence"] = {
336063,
336065,
378268,
378269,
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
["Put into Bag"] = {
336073,
336260,
338472,
339618,
339680,
339746,
},
["Kaal Statue Stop Intro Conversation"] = {
336081,
},
["Grashaal Statue Stop Intro Conversation"] = {
336089,
},
["Have Gormling in a Bag"] = {
336092,
336109,
339620,
339621,
},
["[DNT] Summon Abomination"] = {
336094,
},
["Show me the money"] = {
336095,
336113,
336198,
},
["Befuddling Fumes"] = {
336096,
},
["Captured Will-o'-the-Mist"] = {
336097,
},
["Kill Abom"] = {
336099,
336106,
},
["Barricade Ping"] = {
336100,
},
["Unstable Animapod"] = {
336108,
},
["Remove Guardian Aura From Player"] = {
336112,
},
["Darkwing Onslaught"] = {
336114,
336115,
},
["Dustblast"] = {
336116,
},
["Ritual Empowerment"] = {
336117,
336119,
1289191,
1289234,
1307171,
},
["Carrying Gorm Sac"] = {
336118,
},
["Gormones"] = {
336123,
},
["Knockerbocker's Wares [DNT]"] = {
336129,
336189,
336274,
},
["Shattering Shockwave"] = {
336137,
},
["I Dreamed a Dream: Client-Side Scene"] = {
336138,
},
["Watch the Shoes!"] = {
336140,
},
["Shadowflame Prism"] = {
336142,
336143,
},
["Leisurely Gait"] = {
336147,
343296,
},
["Impeccable Style"] = {
336150,
},
["WQ Active"] = {
336152,
},
["Put Frog Into Pack"] = {
336156,
},
["Draka's Reserves"] = {
336157,
},
["Swift Carrier"] = {
336159,
},
["Expedited Service"] = {
336160,
},
["Deep Fog"] = {
336177,
},
["Collaborator's Robes"] = {
336178,
342094,
},
["Joyful Aura (DNT)"] = {
336179,
},
["Burst of Despair"] = {
336183,
},
["Exquisite Ingredients"] = {
336184,
},
["Chomp! Chomp! Chomp!"] = {
336185,
},
["Chopping (DNT)"] = {
336186,
},
["Solitary Prey"] = {
336190,
336258,
},
["Indelible Victory"] = {
336191,
336642,
},
["Soul Mastery - Artisans"] = {
336194,
},
["Soul Mastery - Architects"] = {
336195,
},
["Soul Mastery - Anima Weavers"] = {
336196,
},
["Soul Mastery - All"] = {
336197,
},
["Alone in the Dark"] = {
336201,
},
["WAWheelBarrowStand [DNT]"] = {
336202,
},
["[DNT] Ping: Darion Pull"] = {
336205,
},
["Basalt Eruption"] = {
336206,
},
["[DNT] Pull Player"] = {
336207,
},
["Broker Trap"] = {
336208,
336209,
},
["Soldier's Oath"] = {
336210,
336212,
},
["Quest Complete: Faulty Fireworks [DNT]"] = {
336213,
},
["Echoes of Great Sundering"] = {
336215,
336217,
384087,
384088,
},
["Dueling Form"] = {
336219,
336236,
},
["Follower: Blisswing"] = {
336220,
},
["Follower: Duskleaf"] = {
336221,
},
["Duelist's Strike"] = {
336222,
},
["Follower: Karynmwylyann"] = {
336223,
},
["Follower: Chalkyth"] = {
336224,
},
["Follower: Lloth'wellyn"] = {
336226,
},
["Follower: Yira'lya"] = {
336227,
},
["Echoing Despair"] = {
336228,
},
["Duelist's Shot"] = {
336234,
},
["Spreading Gossip"] = {
336238,
336391,
336457,
},
["Soothing Shade"] = {
336239,
336808,
336885,
},
["Refined Palate"] = {
336243,
},
["Token of Appreciation"] = {
336245,
337470,
337471,
},
["Slimy Stomp"] = {
336246,
},
["Life of the Party"] = {
336247,
},
["Quest Tracker Blisswing"] = {
336248,
},
["Kill Credit: Wayward Gormling"] = {
336251,
},
["Sticky Spittle"] = {
336252,
},
["Slime Toss"] = {
336253,
468725,
},
["Muck Expulsion"] = {
336255,
},
["Quest Tracker Duskleaf"] = {
336259,
},
["Quest Tracker Karynmwylyann"] = {
336261,
},
["Quest Tracker Chalkyth"] = {
336263,
},
["Mord'rethar Aura"] = {
336264,
},
["Quest Tracker Lloth'wellyn"] = {
336265,
},
["Flash Concentration"] = {
336266,
336267,
336269,
373474,
373475,
},
["Overflowing Rage"] = {
336270,
},
["Summon Teleport Orb"] = {
336275,
},
["Explosive Anger"] = {
336277,
336279,
},
["Recovering Memories"] = {
336278,
},
["[DNT] Set World State: Boss 2"] = {
336280,
},
["[DNT] Player Tier Choice: Boss 2"] = {
336281,
},
["[DNT] Player Tier Choice: Boss 3"] = {
336286,
},
["[DNT] Player Tier Choice: Boss 4"] = {
336287,
},
["[DNT] Player Tier Choice: Boss 5"] = {
336288,
},
["[DNT] Player Tier Choice: Boss 6"] = {
336289,
},
["[DNT] Player Tier Choice: Boss 7"] = {
336290,
},
["[DNT] Player Tier Choice: Boss 8"] = {
336291,
},
["Signal To Advance"] = {
336293,
350204,
},
["[DNT] Player Tier Choice: Boss 9"] = {
336294,
},
["[DNT] Player Tier Choice: Boss 10"] = {
336295,
},
["[DNT] Set World State: Boss 3"] = {
336297,
},
["[DNT] Set World State: Boss 4"] = {
336298,
},
["[DNT] Set World State: Boss 5"] = {
336299,
},
["[DNT] Set World State: Boss 6"] = {
336300,
},
["[DNT] Set World State: Boss 7"] = {
336302,
},
["[DNT] Set World State: Boss 8"] = {
336303,
},
["[DNT] Set World State: Boss 9"] = {
336304,
},
["[DNT] Set World State: Boss 10"] = {
336305,
},
["Wildseed Root Grain"] = {
336307,
},
["Validated Objectives Completed (DNT)"] = {
336308,
},
["Zayhad Final Credit (DNT)"] = {
336310,
},
["Bloodfeaster Spiderling"] = {
336311,
},
["Harmonious Apparatus"] = {
336314,
},
["Freezing Storm"] = {
336316,
336318,
336319,
336321,
336380,
},
["Newborn Spiderlings"] = {
336320,
},
["Teleport From Finale Scenario [DNT]"] = {
336324,
348107,
},
["Tubbins's Lucky Teapot"] = {
336325,
},
["Deposit Anima"] = {
336327,
336456,
336767,
345706,
347555,
360537,
360634,
},
["Bounding Shroom [DNT]"] = {
336329,
336330,
336331,
336333,
336335,
336336,
},
["[DNT] Ping Gormlings"] = {
336346,
338487,
339622,
339731,
342118,
342119,
342120,
342121,
},
["Siphon Souls"] = {
336347,
336348,
418617,
},
["Recovering Memories (DNT)"] = {
336353,
},
["Fire Energy"] = {
336358,
374031,
},
["Summon Slimes"] = {
336361,
405589,
405590,
},
["Generous Gift"] = {
336362,
336378,
},
["Ping Self: Find Rare Mushroom [DNT]"] = {
336363,
},
["TP Credit"] = {
336366,
},
["Perk 7: Quest Complete [DNT]"] = {
336368,
},
["Unstable Stimulant"] = {
336369,
},
["Cauterizing Shadows"] = {
336370,
336373,
459990,
459992,
},
["Critical Resistance"] = {
336371,
336372,
},
["Burning Glob"] = {
336374,
},
["[DNT] Return Hammer"] = {
336375,
},
["Give Generous Gift"] = {
336376,
},
["Harm Denial"] = {
336379,
},
["[DNT] Dummy Visual"] = {
336381,
462561,
},
["Unstable Stygia"] = {
336383,
},
["Cancel Rooted Memories (DNT)"] = {
336386,
},
["Sealed Essence Sphere"] = {
336387,
},
["Weight of Contrition"] = {
336388,
336404,
},
["Summon: Wheelbarrow"] = {
336403,
},
["Foresee Death"] = {
336409,
},
["Gossip Blocker [DNT]"] = {
336410,
},
["Quality"] = {
336411,
1264994,
1264995,
1265651,
1265652,
1265653,
1265654,
1265655,
1265656,
1265657,
1265658,
1265710,
1265711,
1265712,
},
["Death Spark"] = {
336412,
},
["The Torch of Challenge"] = {
336414,
},
["Legendary Crafting - Rune 01 (DNT)"] = {
336419,
},
["Legendary Crafting - Rune 02 (DNT)"] = {
336421,
},
["Legendary Crafting - Rune 03 (DNT)"] = {
336422,
},
["Legendary Crafting - Rune 04 (DNT)"] = {
336423,
},
["Legendary Crafting - Rune 05 (DNT)"] = {
336424,
},
["Legendary Crafting - Rune 06 (DNT)"] = {
336425,
},
["Legendary Crafting - Rune 07 (DNT)"] = {
336426,
},
["Legendary Crafting - Rune 08 (DNT)"] = {
336427,
},
["Legendary Crafting - Rune 09 (DNT)"] = {
336428,
},
["Legendary Crafting - Rune 10 (DNT)"] = {
336429,
},
["Legendary Crafting - Rune 11 (DNT)"] = {
336430,
},
["Legendary Crafting - Rune 12 (DNT)"] = {
336431,
},
["Legendary Crafting - Armor - Boots (DNT)"] = {
336432,
},
["Legendary Crafting - Armor - Bracers (DNT)"] = {
336433,
},
["Legendary Crafting - Armor - Chest (DNT)"] = {
336434,
},
["Legendary Crafting - Armor - Gloves (DNT)"] = {
336435,
},
["Legendary Crafting - Armor - Head (DNT)"] = {
336436,
},
["Legendary Crafting - Armor - Neck (DNT)"] = {
336437,
},
["Legendary Crafting - Armor - Ring (DNT)"] = {
336438,
},
["Legendary Crafting - Armor - Cloak (DNT)"] = {
336439,
},
["Legendary Crafting - Armor - Shoulder (DNT)"] = {
336440,
},
["Legendary Crafting - Armor - Waist (DNT)"] = {
336441,
},
["Light the Flame of Challenge"] = {
336442,
},
["Legendary Crafting - Armor - Pants (DNT)"] = {
336443,
},
["Mass Crystallize"] = {
336448,
},
["Bulwark of Maldraxxus"] = {
336449,
336450,
336451,
357426,
357427,
357428,
},
["Inner Fury"] = {
336452,
},
["Credit - Asked for Transport to Mushroom Ring [DNT]"] = {
336455,
},
["[DNT] Replace Hammer"] = {
336459,
},
["Unrelenting Cold"] = {
336460,
},
["Met Marasmius (DNT)"] = {
336462,
},
["Shadowcore Oil Blast"] = {
336463,
},
["Credit - Met Marasmius [DNT]"] = {
336464,
},
["Pulsating Light Shield"] = {
336465,
336850,
},
["Frozen Grasp Convo"] = {
336468,
},
["Vault of Heavens"] = {
336470,
},
["Shivering Core"] = {
336472,
},
["[DNT] Slime Trigger"] = {
336474,
},
["Credit Eligible"] = {
336476,
},
["Court Atmosphere"] = {
336483,
336484,
},
["Undead Bone Ash"] = {
336485,
},
["On the Island (DNT)"] = {
336487,
},
["Hallowed Candle"] = {
336489,
},
["Guest Moods and Tribute"] = {
336490,
},
["Total Score"] = {
336491,
},
["Dried Fire Flower"] = {
336492,
},
["Pristine Fallen Leaf"] = {
336493,
},
["Credit - Got Compost [DNT]"] = {
336495,
},
["Fates Intertwined"] = {
336496,
},
["[DNT] Periodic Dummy Ping"] = {
336500,
},
["Quest Complete: Court Gossip [DNT]"] = {
336503,
},
["[DNT] Dummy Ping"] = {
336504,
340859,
350759,
350781,
450814,
460235,
465263,
467038,
1219693,
1221651,
1221656,
1221667,
1224347,
1224402,
1224518,
1250001,
},
["Filling Up"] = {
336506,
},
["Crystalline Reflection"] = {
336507,
336509,
},
["Tutorial Scenario Start [DNT]"] = {
336510,
},
["Create Bottle"] = {
336511,
},
["Quest Complete: Blob of Slime [DNT]"] = {
336513,
},
["Minor Hex"] = {
336514,
},
["Unforgiving Slash"] = {
336515,
},
["Maldraxxi Runeaxe"] = {
336516,
},
["50% increased crit damage/healing test"] = {
336518,
},
["Minor Hexxing"] = {
336519,
},
["10% shadow bolt crit damage % modifier"] = {
336521,
},
["Icy Propulsion"] = {
336522,
378433,
},
["Quest Complete: Cluster of Seeds [DNT]"] = {
336523,
},
["Cancel Minor Hex"] = {
336525,
},
["Calculated Strikes"] = {
336526,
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
["Grasp of the Deep"] = {
336543,
},
["Chronomagical Translocation"] = {
336545,
},
["Maldraxxi Runestaff"] = {
336546,
346551,
},
["Hallowed Silverglass"] = {
336549,
},
["Maldraxxi Runeblade"] = {
336550,
},
["Anima Conduit"] = {
336551,
336555,
},
["Purifying Glare"] = {
336559,
336561,
},
["Devouring Jet"] = {
336560,
336631,
337492,
337494,
337495,
358116,
358117,
},
["Searing Anima"] = {
336563,
},
["Hammer of Purification"] = {
336566,
},
["Discordant Howl"] = {
336567,
},
["Ice Bite"] = {
336569,
},
["Righteous Anger"] = {
336578,
},
["Withergrove Shardling"] = {
336586,
336587,
},
["Wakener's Frond"] = {
336588,
},
["Queensguard's Vigil"] = {
336592,
336595,
336791,
},
["Bug - Track target in channel issue"] = {
336594,
},
["Coordinated Offensive"] = {
336598,
336602,
},
["Devouring jet"] = {
336599,
358118,
},
["Disruptive Screams"] = {
336601,
},
["Unlock Conduit"] = {
336604,
},
["Dredshot"] = {
336605,
},
["Soulsifter Root"] = {
336606,
336608,
336609,
336610,
},
["Dredbow"] = {
336611,
},
["Worn Leather Strap"] = {
336612,
},
["Winter's Protection"] = {
336613,
382424,
},
["Darkened Ember"] = {
336615,
336619,
},
["Xuen's Bond"] = {
336616,
345690,
392986,
393058,
},
["Ember Court Timer"] = {
336617,
336620,
336622,
336623,
},
["Bulwark of Loyalty"] = {
336618,
336621,
},
["9.0 Carry Maldraxxus Thread Spool"] = {
336624,
},
["Tome of the Vanquished"] = {
336625,
},
["Slime Pipeline"] = {
336626,
347552,
},
["Summon Razorthread Spool"] = {
336627,
},
["Eternal Polearm"] = {
336628,
336629,
},
["Grounding Breath"] = {
336632,
336637,
336638,
342330,
},
["Devouring Rift"] = {
336641,
336833,
336835,
336837,
337493,
337497,
358085,
358086,
358091,
358093,
358105,
440311,
440313,
440314,
440315,
440316,
440317,
454783,
},
["Calibrated Sextant"] = {
336643,
},
["Ride Runestag (DNT)"] = {
336644,
},
["Summon Skeleton Bulwark Collision"] = {
336645,
},
["Rift Nova"] = {
336646,
336648,
336653,
336654,
},
["Fear of Loss"] = {
336652,
},
["Trial: Mad Mortimer"] = {
336655,
},
["Reborn Phoenix Exit"] = {
336658,
},
["Command: Rampage"] = {
336659,
},
["A New Friend"] = {
336665,
},
["[DNT] Torch Activated"] = {
336670,
336682,
336683,
336684,
336685,
},
["Interact - Grouper [DNT]"] = {
336672,
},
["[DNT] Summon Trap"] = {
336673,
362598,
411731,
},
["Trial: Athanos"] = {
336675,
},
["Formal Teapot"] = {
336676,
336689,
},
["Stefan's Formal Tea"] = {
336681,
},
["Choose Teapot [DNT]"] = {
336686,
},
["Needs Tea [DNT]"] = {
336690,
348263,
348264,
},
["Struggling Fish [DNT]"] = {
336691,
},
["Learn Soulshape"] = {
336692,
},
["Challenge Banner"] = {
336694,
},
["Promoted"] = {
336695,
340344,
},
["ReverseCast: Challenge (JDA)"] = {
336696,
336698,
340347,
},
["Casual Duel"] = {
336697,
},
["Maintain: Moonberry [DNT]"] = {
336699,
},
["Summon: Moonberry [DNT]"] = {
336700,
353106,
},
["Cancel Maintain Moonberry [DNT]"] = {
336701,
},
["Receive Boon"] = {
336703,
336704,
337624,
},
["No Guard Gossip [DNT]"] = {
336706,
},
["Summon Crawlers"] = {
336709,
},
["Foul Waste"] = {
336710,
336712,
336713,
336715,
341242,
},
["Hazardous Animacache"] = {
336711,
},
["Potion of Fortification"] = {
336714,
},
["Blazing Boneplate"] = {
336716,
},
["Book of Rituals"] = {
336717,
336718,
336719,
},
["Ritual of Weakness"] = {
336720,
},
["Ritual of Decay"] = {
336721,
},
["Ritual of Fate"] = {
336722,
},
["Credit - Got Large Candle Stub [DNT]"] = {
336723,
},
["Credit - Got Small Candle Stub [DNT]"] = {
336724,
},
["Credit - Got Candle Drip [DNT]"] = {
336725,
},
["Spiritual Bond"] = {
336726,
338060,
},
["Infused Arrow"] = {
336728,
336729,
},
["Elemental Equilibrium"] = {
336730,
336731,
336732,
336733,
347348,
347349,
378271,
378272,
378273,
378274,
378275,
378277,
},
["Skybreaker's Fiery Demise"] = {
336734,
378310,
},
["Deeply Rooted Elements"] = {
336738,
378270,
},
["Ancestral Reminder"] = {
336741,
},
["Nesingwary's Trapping Apparatus"] = {
336743,
336744,
378759,
378761,
},
["Silent Elysian Bell"] = {
336750,
},
["Wild Spear"] = {
336753,
336754,
},
["Bind Manifestation"] = {
336756,
},
["Bristling Restoration"] = {
336757,
},
["Destabilized Carapace"] = {
336758,
337258,
},
["Bramblewood Staff"] = {
336760,
},
["Touch of Anguish"] = {
336763,
},
["Jade Bond"] = {
336773,
388031,
},
["Summon Devourer [DNT]"] = {
336776,
},
["Grounding Surge"] = {
336777,
},
["[DNT] Glutharn's Chest Locked"] = {
336781,
},
["Deathspeaker's Key"] = {
336784,
},
["Cancel Slaughter Ping"] = {
336785,
},
["Placement Visual"] = {
336786,
},
["Corpse Tickler Launch to Player"] = {
336790,
},
["Mordretha Spawn RP Aura"] = {
336793,
},
["Immobilizing Stream"] = {
336796,
336797,
336799,
},
["Taxi Taxi to the Top"] = {
336800,
342640,
},
["Infesting Rift"] = {
336801,
},
["Scenario Completed [DNT]"] = {
336802,
},
["Hollow Bite"] = {
336803,
355214,
},
["Unstable Ejection"] = {
336804,
1236932,
1236933,
1237072,
1237074,
1243618,
},
["Ragged Claws"] = {
336810,
},
["Engorging Slam"] = {
336811,
},
["Resplendent Mist"] = {
336812,
388020,
},
["Damaged Equipment"] = {
336814,
},
["Catalyst Beam Visual"] = {
336815,
},
["Dire Command"] = {
336819,
378743,
},
["Free Souls"] = {
336820,
},
["Infernal Cascade"] = {
336821,
336832,
},
["Flamewaker's Cobra Sting"] = {
336822,
336826,
},
["Debilitating Smash"] = {
336834,
1236957,
},
["[DNT] Generic - Flying Kyrian Channel Omni Special"] = {
336836,
},
["Deadly Hunger"] = {
336838,
},
["Ysera Bombing Run (DNT)"] = {
336840,
},
["Flame of Battle"] = {
336841,
346746,
},
["Fel Fissures"] = {
336842,
336843,
344858,
344860,
344861,
344863,
},
["Rylakstalker's Piercing Fangs"] = {
336844,
336845,
},
["Conjured Image"] = {
336846,
},
["Glaive Collection (DNT)"] = {
336847,
},
["9.0 Archaeology Power"] = {
336848,
},
["Eagletalon's True Focus"] = {
336849,
336851,
389449,
389450,
},
["Master Flame"] = {
336852,
},
["Fortifying Ingredients"] = {
336853,
336874,
},
["Devouring Collapse"] = {
336854,
337496,
345636,
},
["Ping Tender"] = {
336855,
},
["Fel Armament"] = {
336857,
336859,
},
["Possessed Spy"] = {
336860,
},
["Beating Abomination Core"] = {
336864,
336865,
336871,
},
["Ember Focus"] = {
336866,
},
["Serpentstalker's Trickery"] = {
336870,
378888,
},
["Arcane Prodigy"] = {
336873,
},
["Send Event: Mortal Soul Image [DNT]"] = {
336876,
},
["Send Event: Winter Queen Image [DNT]"] = {
336877,
},
["Secrets of the Unblinking Vigil"] = {
336878,
336892,
},
["Empower Area (soulshape) [DNT]"] = {
336883,
},
["Lingering Numbness"] = {
336884,
336887,
},
["Nether Precision"] = {
336886,
336889,
383782,
383783,
},
["Willbreaker's Incantation"] = {
336888,
},
["Dizzying Tumble"] = {
336890,
336891,
},
["Terrifying Chaos"] = {
336893,
},
["Twins of the Sun Priestess"] = {
336897,
373466,
},
["Sniper's Mark"] = {
336898,
},
["Rylakstalker's Confounding Strikes"] = {
336901,
},
["Latent Poison Injectors"] = {
336902,
336903,
336904,
},
["Chelra the Bladewall"] = {
336905,
336906,
},
["Butcher's Bone Fragments"] = {
336907,
336908,
347827,
},
["The Party Herald"] = {
336909,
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
["Adventures Debug - Revendreth"] = {
336944,
336989,
},
["Adventures Debug - Bastion"] = {
336954,
338323,
},
["Active Volcano"] = {
336955,
336956,
337156,
337188,
337196,
337198,
337199,
338289,
},
["Dormant Volcanoes"] = {
336957,
},
["Dormant Volcano"] = {
336958,
},
["Adventures Debug - Ardenweald"] = {
336959,
338350,
},
["Ember Spit"] = {
336964,
},
["Anima Dervish"] = {
336966,
336968,
337009,
337013,
337269,
341643,
345655,
345656,
345658,
345659,
345660,
345661,
},
["From the Ashes"] = {
336967,
336969,
342344,
369897,
369898,
369901,
377927,
377928,
377929,
377930,
377931,
377932,
410740,
410743,
1249722,
1249723,
1249724,
},
["Blinding Trap"] = {
336971,
336975,
336991,
},
["Otherworldly Screeching"] = {
336972,
346652,
},
["Icy Grounds"] = {
336973,
},
["Screeching Madness"] = {
336974,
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
["Deliver Pain"] = {
336984,
},
["Soul Warden Spell Visual"] = {
336985,
337016,
337017,
337018,
},
["Upgrade: Guest List"] = {
336986,
336987,
336988,
},
["Exposed Anima"] = {
336990,
},
["Discipline of the Grove"] = {
336992,
},
["Update Timers [DNT]"] = {
336993,
},
["Gift of the Lich"] = {
336999,
},
["[DNT] Absorption Complete FX"] = {
337004,
},
["Power Grapple"] = {
337006,
337679,
337711,
341713,
},
["Dreamer's Slumber"] = {
337014,
},
["Anima Seed"] = {
337015,
337024,
337175,
344447,
},
["Twigin Vehicle Enter"] = {
337019,
337740,
337895,
},
["Dark Rain"] = {
337021,
337026,
337027,
337028,
337029,
},
["[DNT] Cosmetic - Purity Beam 01"] = {
337022,
},
["[DNT] Cosmetic - Purity Beam 02"] = {
337023,
},
["[DNT] Bron Vehicle"] = {
337025,
343529,
},
["Sinheart"] = {
337031,
},
["[DNT] Cosmetic - Purity Beam 03"] = {
337033,
},
["(DNT) Mikanikos FX Aura"] = {
337034,
344027,
},
["[DNT] Cosmetic - Lysonia Beam 01"] = {
337035,
},
["Anima Vortex"] = {
337036,
337115,
337118,
341649,
344443,
},
["Gaining Knowledge"] = {
337039,
},
["[DNT] Generic - Kyrian Beam Channel on Stalkers"] = {
337040,
},
["Ritualist's Knowledge"] = {
337041,
},
["Thorn Transformation"] = {
337042,
},
["Relic of Demonic Synergy"] = {
337057,
337060,
},
["Ire of the Ascended"] = {
337058,
},
["Venthyr Class Ability"] = {
337059,
},
["Area Access Lockout"] = {
337062,
},
["Ashen Bolt Volley"] = {
337063,
},
["Forgotten Voice"] = {
337064,
},
["Lost Mind"] = {
337068,
},
["Excision"] = {
337071,
},
["Deathshade Volley"] = {
337072,
},
["Mikanikos's Favor"] = {
337076,
},
["Mikanikos's Esteem"] = {
337077,
},
["Swift Transference"] = {
337078,
337079,
},
["Mikanikos's Boon"] = {
337080,
},
["Credit - Convinced Nadjia[DNT]"] = {
337081,
},
["Enveloping Resonance"] = {
337082,
},
["Cosmetic FX"] = {
337083,
337094,
},
["Tumbling Technique"] = {
337084,
},
["Decree: Mikanikos's Boon"] = {
337086,
},
["Siphoned Malice"] = {
337087,
337090,
},
["Decree: Mikanikos's Esteem"] = {
337088,
},
["Decree: Mikanikos's Favor"] = {
337089,
},
["Moonberry's Favor"] = {
337091,
},
["Moonberry's Esteem"] = {
337092,
},
["Color"] = {
337093,
},
["Moonberry's Boon"] = {
337095,
},
["Thorny Brambles"] = {
337098,
},
["Rising Sun Revival"] = {
337099,
337101,
},
["Calling"] = {
337100,
435227,
},
["Overpowering Dirge"] = {
337102,
337109,
337112,
337121,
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
["Dreadbolt Volley"] = {
337110,
},
["Anima Storm"] = {
337116,
337117,
},
["Scalding Brew"] = {
337119,
383698,
},
["Malefic Wrath"] = {
337122,
337125,
387013,
387014,
},
["Cryo-Freeze"] = {
337123,
382292,
},
["Create Note"] = {
337127,
},
["New Recruit"] = {
337129,
342978,
343512,
343515,
},
["Deathshades"] = {
337131,
},
["Trial: Echthra"] = {
337133,
},
["Celestial Effervescence"] = {
337134,
},
["Implosive Potential"] = {
337135,
337139,
},
["Diverted Energy"] = {
337136,
337137,
382270,
382272,
},
["Grim Inquisitor's Dread Calling"] = {
337141,
337142,
342997,
},
["Eurydea's Amulet"] = {
337143,
337150,
},
["The Countess's Favor"] = {
337145,
},
["Forces of the Horned Nightmare"] = {
337146,
},
["The Countess's Esteem"] = {
337147,
},
["The Countess's Boon"] = {
337148,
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
["Unnerving Focus"] = {
337154,
337155,
384042,
384043,
},
["Sorrowful Song"] = {
337157,
},
["Volcano Cosmetic"] = {
337158,
},
["Balespider's Burning Core"] = {
337159,
337161,
},
["Depths of Insanity"] = {
337162,
383922,
},
["Summon Stitcher's Table"] = {
337165,
},
["Cinders of the Azj'Aqir"] = {
337166,
},
["Madness of the Azj'Aqir"] = {
337169,
337170,
387400,
387409,
387413,
387414,
},
["Quest Complete: Ember Court Scenario [DNT"] = {
337171,
},
["Container of Dark Will"] = {
337173,
},
["Credit - Recruiting Poster Placed [DNT]"] = {
337174,
},
["I'm a Bird"] = {
337179,
},
["Cancel I'm a Bird"] = {
337181,
},
["Arena Boss - Plague Doctor Spawn Cosmetic"] = {
337185,
},
["Arena Boss - Necromancer Spawn Cosmetic"] = {
337186,
},
["Kyrian Class Ability"] = {
337187,
},
["Unending Grief"] = {
337189,
},
["Necrolord Class Ability"] = {
337190,
},
["Night Fae Class Ability"] = {
337191,
339043,
},
["Magi's Brand"] = {
337192,
},
["Cosmetic - Rune Lock (DNT)"] = {
337195,
},
["Legend of the Crane"] = {
337201,
},
["Arcane Upwell"] = {
337202,
},
["Spear of Banishment"] = {
337207,
},
["[DNT] Equip Deep Echo Trident"] = {
337208,
},
["Molten Rush"] = {
337211,
337277,
},
["Screen FX"] = {
337213,
},
["Ping First Cave Clones"] = {
337216,
},
["Cosmetic Wall Busting"] = {
337219,
337233,
337236,
},
["Parasitic Pacification"] = {
337220,
337235,
},
["Summon Half-Buried Soul"] = {
337222,
},
["Warlord Boss - PvP Mechanic - Winner Emote"] = {
337223,
},
["Flame Accretion"] = {
337224,
},
["Yu'lon's Whisper"] = {
337225,
337267,
337268,
388038,
388040,
388044,
},
["Twisting Agony"] = {
337227,
},
["Adventures Debug - All"] = {
337229,
},
["Warlord Boss - PvP Mechanic - Loser Emote"] = {
337230,
},
["Adventures Debug - Maldraxxus"] = {
337232,
341313,
},
["Cancel Phase Shift & Cancel Bird"] = {
337234,
},
["Connecting"] = {
337237,
337385,
337391,
337396,
427132,
427133,
430366,
},
["Sever Vitality"] = {
337238,
},
["Soulshaped Audience [dnt]"] = {
337239,
},
["Artifice of the Archmage"] = {
337240,
337244,
},
["Nourishing Chi"] = {
337241,
337242,
387765,
387766,
},
["REUSE ME [DNT]"] = {
337243,
},
["Ice Blocker"] = {
337248,
342056,
},
["Parasitic Incapacitation"] = {
337249,
337251,
},
["Evasive Stride"] = {
337250,
343764,
},
["Parasitic Domination"] = {
337253,
337255,
},
["Stone Legion Statue (Male)"] = {
337256,
},
["Tempest of the Lightbringer"] = {
337257,
383396,
383427,
423591,
},
["Walk with the Ox"] = {
337264,
387219,
},
["Brawling Flame <NYI>"] = {
337271,
},
["Embers of the Diabolic Raiment"] = {
337272,
},
["Mordretha Floor Test"] = {
337274,
},
["Incantation of Swiftness"] = {
337275,
337278,
382293,
382294,
},
["[DNT] Aura of Darkness"] = {
337281,
337284,
},
["Add Checker"] = {
337283,
},
["Strike with Clarity"] = {
337286,
},
["Stormstout's Last Keg"] = {
337288,
383707,
},
["Summon Covenant Ability Bunny"] = {
337289,
},
["Mighty Pour"] = {
337290,
337994,
},
["Last Emperor's Capacitor"] = {
337292,
392989,
1248213,
},
["Tempest Barrier"] = {
337293,
337299,
382289,
382290,
},
["Roll Out"] = {
337294,
388810,
},
["Bone Marrow Hops"] = {
337295,
392987,
},
["Fatal Touch"] = {
337296,
394123,
450832,
},
["Invoker's Delight"] = {
337298,
338321,
388661,
388663,
},
["Imbued Reflections"] = {
337301,
},
["Vicious Contempt"] = {
337302,
383885,
},
["Way of the Fae"] = {
337303,
},
["Kill Credit: Soulbind with Niya"] = {
337306,
},
["Necrotic Blight"] = {
337307,
337308,
337309,
337311,
337312,
337316,
337318,
337321,
},
["Credit - Sootible Hat [DNT]"] = {
337314,
},
["Gorm Protein Burst"] = {
337317,
},
["Gorm Quishe Platter"] = {
337319,
},
["Summon Covenant Ability Aura"] = {
337320,
},
["Masterful Tactics"] = {
337322,
337323,
337324,
},
["Runecarver Break Free (DNT)"] = {
337325,
},
["Fluorescence"] = {
337327,
},
["Irradiated Slime"] = {
337328,
},
["Hyper-Reactive Slime"] = {
337329,
343566,
343567,
343572,
343576,
},
["Circle Effect"] = {
337330,
338839,
},
["Cancel Circle Effect"] = {
337331,
},
["Rushing Tiger Palm"] = {
337332,
393049,
},
["Entropic Rage"] = {
337333,
},
["Keefer's Skyreach"] = {
337334,
337340,
344021,
358759,
},
["Skyreach Exhaustion"] = {
337341,
},
["Chi Explosion"] = {
337342,
393056,
},
["Clouded Focus"] = {
337343,
337476,
},
["Mystic Bolt"] = {
337344,
},
["Triple Thrash"] = {
337349,
},
["Abhorrence"] = {
337357,
},
["Trial: Kalisthene"] = {
337360,
},
["Death Splinter"] = {
337362,
337364,
337369,
337480,
339350,
339352,
339354,
339355,
342665,
},
["Docility"] = {
337363,
348242,
},
["Inert Centurion Core"] = {
337367,
},
["[DNT] Death Missile"] = {
337370,
342157,
},
["Molten Phaedrum"] = {
337374,
},
["[DNT] Charged Core"] = {
337375,
},
["Charge Unit"] = {
337376,
},
["Vibrant Faerie"] = {
337378,
},
["Wilted Faerie"] = {
337379,
},
["[DNT] Unlock Ansid's Cage"] = {
337384,
},
["Learn Fleshcraft"] = {
337388,
},
["See Usurper Simona @ Darkwall Tower"] = {
337390,
},
["Credit: Examine Elder (Backup)"] = {
337393,
},
["Soul Fissures"] = {
337397,
344781,
344856,
},
["Credit: \"Granny\" Slain (Backup)"] = {
337398,
},
["Credit: \"Nelwyn\" Confronted (Backup)"] = {
337400,
},
["Credit: Mire Tricksters Slain (Backup)"] = {
337401,
},
["Life"] = {
337402,
},
["Credit: Found Tirna Vaal (Backup)"] = {
337404,
},
["Drustbloom Embrace"] = {
337405,
},
["Health Share"] = {
337407,
337411,
455359,
455360,
},
["Credit: Continued Down Road 1 (Backup)"] = {
337409,
},
["Credit: Speak With Upset Sylvar (Backup)"] = {
337410,
},
["Stone Bond"] = {
337412,
337465,
337467,
},
["Ender's Breath"] = {
337414,
},
["Ice Fall"] = {
337415,
337416,
337417,
337418,
},
["Shadowsplinter Rage"] = {
337419,
},
["Guide Recruited"] = {
337421,
},
["Shadowsplinter Bash"] = {
337422,
},
["[DNT] Give Currency"] = {
337423,
},
["AICast: Queue [DNT]"] = {
337424,
},
["Evaluate Grid"] = {
337425,
337572,
337573,
337574,
340865,
},
["Unrefined Arrowheads"] = {
337426,
},
["Bundle of Stalker Arrowheads"] = {
337427,
},
["[DNT] Bron Vehicle Cancel"] = {
337428,
},
["Rescue Captives"] = {
337442,
},
["Boss Trapped"] = {
337443,
},
["AICast: Queue (Tutorial) [DNT]"] = {
337447,
},
["Credit (DNT)"] = {
337449,
344959,
345941,
457956,
467577,
468056,
},
["Trapped FX"] = {
337453,
},
["Devour Flower"] = {
337457,
},
["Summon: Muckpool Collector"] = {
337461,
},
["Fade In Effect"] = {
337464,
},
["Shattering Lance Convo 01"] = {
337468,
},
["Shattering Lance Convo 02"] = {
337469,
},
["Tear of Morning"] = {
337473,
337992,
337993,
387991,
387994,
387995,
},
["Granite Eruption"] = {
337474,
428703,
428706,
428709,
},
["X'anshi, Return of Archbishop Benedictus"] = {
337477,
},
["Splintering Shoots"] = {
337478,
337479,
339349,
},
["Xuen's Battlegear"] = {
337481,
392993,
},
["Jade Ignition"] = {
337483,
392979,
},
["Orophean Dirge"] = {
337485,
337486,
},
["Trial: Azaruux"] = {
337488,
},
["Annihilating Slam"] = {
337491,
},
["Pushing Wheelbarrow"] = {
337498,
344651,
348014,
},
["Request Stop"] = {
337499,
},
["Stick in Spokes"] = {
337500,
},
["Don't Show Spear [DNT]"] = {
337503,
},
["Collective Anguish"] = {
337504,
390152,
},
["Taste Test"] = {
337505,
352295,
},
["Toast: Crasher 1 (Bar Fill) [DNT]"] = {
337507,
},
["Explosive Animastore"] = {
337508,
},
["Sanguine Prick"] = {
337510,
},
["Emberlight Flash"] = {
337511,
},
["Emberlight Lantern"] = {
337512,
},
["Parchment Storm"] = {
337513,
337530,
337531,
},
["Complete: Event (Normal) [DNT]"] = {
337514,
},
["Complete: Event (Elite) [DNT]"] = {
337515,
},
["Everblaze"] = {
337516,
},
["Everburn Lantern"] = {
337517,
},
["Sudden Insight"] = {
337518,
},
["Toast: Crasher 1 (Boss) [DNT]"] = {
337519,
},
["Watcher's Cry"] = {
337520,
},
["Toast: Crasher 2 (Boss) [DNT]"] = {
337521,
},
["Toast: Crasher 2 (Bar Fill) [DNT]"] = {
337522,
},
["Toast: Crasher 3 (Boss) [DNT]"] = {
337523,
},
["Toast: Crasher 3 (Bar Fill) [DNT]"] = {
337524,
},
["Toast: Crasher 4 (Boss) [DNT]"] = {
337525,
},
["Toast: Crasher 4 (Bar Fill) [DNT]"] = {
337526,
},
["Toast: Crasher 5 (Boss) [DNT]"] = {
337527,
},
["Toast: Crasher 5 (Bar Fill) [DNT]"] = {
337528,
},
["Half-Giant Empowerment"] = {
337532,
345871,
},
["Holding Mug [DNT]"] = {
337533,
345982,
},
["Darkglare Boon"] = {
337534,
350726,
389708,
391345,
},
["Dapper Top Hat"] = {
337535,
},
["Swimsuit [DNT]"] = {
337536,
},
["Muck Jump Visuals [DNT]"] = {
337537,
},
["Delay Toggle (5 Min) [DNT]"] = {
337538,
},
["Outlaw Flag"] = {
337540,
},
["Fel Flame Fortification"] = {
337545,
337546,
389705,
393009,
},
["Trustworthy Doll"] = {
337554,
},
["Pink Doll"] = {
337555,
},
["Molten Rage"] = {
337557,
},
["Lashergenesis"] = {
337559,
337560,
337562,
344784,
},
["Chaotic Blades"] = {
337567,
408122,
},
["Shaohao's Might"] = {
337570,
},
["Chi Energy"] = {
337571,
393057,
},
["New Faerie"] = {
337575,
342612,
342613,
345434,
345685,
},
["Faerie Caretaker"] = {
337582,
},
["Hold Chalice(Fancy) - Venthyr [DNT]"] = {
337584,
346009,
},
["The Stone Ward"] = {
337585,
337590,
347962,
347963,
357524,
357525,
},
["Teleport to Target (Object) [DNT]"] = {
337593,
},
["The Mad Paragon"] = {
337594,
},
["Nightmarish Wail"] = {
337598,
337635,
337640,
339367,
},
["Uther's Devotion"] = {
337600,
},
["[DNT] Channel Necromancy Omni"] = {
337602,
342326,
},
["Ansid's Bomb"] = {
337604,
},
["Ansid's Explosive"] = {
337605,
},
["Charge Armed"] = {
337606,
},
["Anima Aficionado"] = {
337607,
},
["Protected From Light [DNT]"] = {
337609,
},
["Demolition Charge"] = {
337610,
},
["Inescapable Consequences"] = {
337612,
337816,
1234963,
},
["Erratic Howler"] = {
337613,
348027,
356914,
},
["Erratic Howl"] = {
337614,
348029,
356915,
},
["Copy Me"] = {
337615,
345348,
345386,
},
["Phylactery of Pain"] = {
337618,
},
["Polished Kyrian Shield"] = {
337619,
},
["Unstable Form"] = {
337620,
337622,
347980,
347981,
378965,
1277301,
},
["Tarnished Kyrian Shield"] = {
337621,
},
["[DNT] Vehicle Cancel and Reapply"] = {
337623,
},
["Reforged Kyrian Shield"] = {
337626,
},
["Power: Pain"] = {
337627,
337692,
},
["Phylactery of Suffering"] = {
337628,
},
["Power: Suffering"] = {
337630,
337693,
},
["Phylactery of Death"] = {
337632,
},
["Power: Death"] = {
337634,
337695,
},
["Phylactery of Destruction"] = {
337636,
},
["Power: Destruction"] = {
337637,
337696,
},
["Vanguard's Momentum"] = {
337638,
345046,
383314,
403081,
416869,
},
["Finnan's Luck"] = {
337639,
},
["Weaken [DNT]"] = {
337642,
},
["Unstable Footing"] = {
337643,
344502,
},
["Brittle Bone Dust"] = {
337645,
337646,
},
["Overwhelming Gloom"] = {
337648,
},
["Greater Necrotic Bolt"] = {
337649,
342867,
},
["Word of Suffering"] = {
337650,
},
["Energy Generation"] = {
337652,
},
["Tirnenn Resilience"] = {
337654,
},
["The Fifth Skull"] = {
337657,
337658,
352065,
352067,
357839,
357840,
357841,
},
["Bonestorm!"] = {
337659,
},
["Drust Vacuum (DNT)"] = {
337660,
},
["Translucent Image"] = {
337661,
337662,
373446,
373447,
},
["Terminal Destruction"] = {
337664,
},
["Exposed to Danger"] = {
337666,
344742,
},
["Summon: Gargoyle [DNT]"] = {
337669,
},
["Inescapable Execution"] = {
337677,
},
["Move with Grace"] = {
337678,
343988,
390620,
},
["The Magistrate's Judgment"] = {
337681,
337682,
},
["Erratic Fel Core"] = {
337685,
},
["Fragmented Feedback"] = {
337686,
},
["Teleport: Upper Tier"] = {
337688,
},
["Teleport: Lower Tier"] = {
337689,
},
["Subjugate Prey"] = {
337690,
337691,
},
["Butler Contract"] = {
337694,
},
["Linked Wormhole Cosmetics"] = {
337702,
},
["Chilled Resilience"] = {
337704,
},
["Yero Dialog"] = {
337706,
},
["[DNT] Despawn Dredgers"] = {
337708,
337713,
},
["Charitable Soul"] = {
337715,
337716,
373452,
373453,
},
["Heart-Seeking Fang"] = {
337719,
337720,
337721,
348048,
348049,
348050,
},
["Cosmetic - UseStanding Breakable (Revendreth Anima, 3 sec Duration)"] = {
337722,
},
["Cosmetic - Settle Cast"] = {
337725,
},
["Charged Expulsion"] = {
337726,
359313,
},
["Kerim's Amulet of Laceration"] = {
337728,
},
["Kerim's Laceration"] = {
337729,
},
["Ionized Orb"] = {
337730,
},
["Cosmetic Aura Opened"] = {
337731,
},
["Cosmetic Deposit Anima"] = {
337732,
},
["Fan of Desolation"] = {
337734,
337735,
337758,
337769,
337776,
337975,
341868,
341869,
341870,
341901,
342142,
346723,
346724,
346725,
},
["[DNT] Taming Complete"] = {
337736,
},
["[DNT] Place Runic Keystone"] = {
337737,
},
["Stonewrath"] = {
337738,
},
["Stone Breaker's Combo"] = {
337739,
339645,
},
["Vile Deluge"] = {
337742,
337743,
337744,
1286461,
1286464,
1290893,
},
["Fiery Brimstone"] = {
337745,
337753,
337755,
337756,
337760,
337761,
345154,
},
["Light's Inspiration"] = {
337748,
337749,
373450,
},
["Fractured Phantasma Lure"] = {
337750,
},
["[DNT] Flayedwing Taxi"] = {
337751,
},
["Taming the Flayedwing"] = {
337752,
},
["[DNT] Begin Taming"] = {
337759,
},
["Power Unto Others"] = {
337762,
},
["Reinforced Shell"] = {
337764,
},
["Reinforced Lure Casing"] = {
337765,
},
["Charm of Quickness"] = {
337766,
337794,
338384,
},
["Lightshard Burst"] = {
337768,
},
["Anima Diverter Visual State"] = {
337771,
337772,
337773,
337774,
},
["Inflorescence of the Sunwell"] = {
337777,
392907,
398901,
},
["Become a Kyrian"] = {
337779,
360992,
},
["Become a Necrolord"] = {
337781,
361033,
},
["Become a Venthyr"] = {
337782,
361039,
},
["Become a Night Fae"] = {
337784,
361041,
},
["Pain Transformation"] = {
337786,
337787,
372991,
372994,
},
["[DNT] Energy Level Tracking"] = {
337788,
},
["Unleashed Shade"] = {
337789,
},
["Exaltation"] = {
337790,
373042,
},
["Close Shave"] = {
337791,
},
["Full Head of Hair"] = {
337792,
},
["Soul Font"] = {
337793,
},
["Grease it Back"] = {
337795,
},
["Spikey"] = {
337796,
},
["Cap it up"] = {
337797,
},
["Chest Bare"] = {
337798,
},
["Moraa Stalker Effects"] = {
337799,
},
["Short Sleeve Shirt"] = {
337800,
},
["Long Sleeve Shirt"] = {
337801,
},
["Black Dye"] = {
337802,
},
["Blue Dye"] = {
337803,
},
["Green Dye"] = {
337804,
},
["Red Dye"] = {
337805,
},
["Blue Pigment Dye"] = {
337806,
},
["Green Pigment Dye"] = {
337807,
},
["Purple Pigment Dye"] = {
337808,
},
["Torture Soul"] = {
337809,
338063,
},
["Red Pigment Dye"] = {
337810,
},
["Lasting Spirit"] = {
337811,
},
["Shadowbreaker, Dawn of the Sun"] = {
337812,
337815,
},
["North Quadrant"] = {
337813,
},
["East Quadrant"] = {
337814,
},
["South Quadrant"] = {
337817,
},
["West Quadrant"] = {
337818,
},
["Conjure Shade"] = {
337820,
337821,
},
["Accelerated Cold"] = {
337822,
},
["Crowd (DNT)"] = {
337823,
344879,
350802,
359966,
},
["[DNT] Taming Step Credit"] = {
337826,
},
["Scared and Panicky"] = {
337827,
},
["[DNT] Announce Soothe"] = {
337828,
},
["[DNT] Announce Hold"] = {
337829,
},
["[DNT] Announce Praise"] = {
337830,
},
["Holy Avenger's Engraved Sigil"] = {
337831,
},
["Shake 'Em Off"] = {
337832,
},
["This Might Be Okay"] = {
337833,
},
["[DNT] Successful Remove Aura Visual"] = {
337834,
},
["Set Keystone Map: The Necrotic Wake"] = {
337836,
},
["Hold on Tight"] = {
337837,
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
337848,
386652,
386653,
},
["Reign of Endless Kings"] = {
337850,
},
["Reign of Ancient Kings"] = {
337852,
},
["Cloak of Flames"] = {
337859,
338600,
343026,
},
["Center Quadrant"] = {
337860,
},
["Set Up Quadrants"] = {
337861,
},
["Out Flank Stratagem"] = {
337862,
337864,
337866,
338156,
},
["Soulkeeper Exit (DNT)"] = {
337863,
},
["Unleashed Pyroclasm"] = {
337865,
343025,
},
["[DNT] Despawn Dredger"] = {
337867,
},
["Control Device"] = {
337868,
337882,
338014,
343350,
},
["Vanish (DNT)"] = {
337869,
337871,
},
["Summon Darion"] = {
337870,
},
["Dredger World Quest Complete"] = {
337873,
},
["Entropic Focus"] = {
337874,
337876,
},
["Void Annihilator"] = {
337875,
},
["Applying \"Secret Weapon\""] = {
337877,
},
["Combat Flowstate"] = {
337883,
},
["Withering Plague"] = {
337884,
},
["Activating Control Measures"] = {
337885,
},
["[DNT] Bron Spawn Spell"] = {
337886,
},
["[DNT] Send Event: Fight Lost"] = {
337888,
},
["[DNT] Teleport Safety"] = {
337890,
344643,
344648,
},
["Swift Penitence"] = {
337891,
372997,
},
["Hack and Gore"] = {
337893,
337894,
},
["Stygia Animate"] = {
337896,
},
["Stygia Laden"] = {
337897,
},
["Fleeting Existence"] = {
337899,
337904,
346489,
346492,
},
["Void Scar"] = {
337900,
},
["Void Scars"] = {
337901,
337902,
337903,
},
["Broker Portal"] = {
337905,
},
["Tight Formation Stratagem"] = {
337907,
337910,
337911,
338153,
},
["Enhanced Zombification"] = {
337912,
},
["[DNT] Generic - Flying Kyrian Channel - ReadySpell Anim"] = {
337913,
},
["Focused Mending"] = {
337914,
337939,
372354,
372355,
},
["Summon Test Subject"] = {
337915,
},
["Ping Dreamweaver [DNT]"] = {
337917,
},
["Unstable Gloom"] = {
337918,
337919,
337920,
337922,
},
["Slaycation"] = {
337921,
338056,
},
["Potent Acid Gland"] = {
337927,
337928,
348025,
348026,
355602,
355603,
},
["WARNING: Control Instability"] = {
337931,
},
["Complete [DNT]"] = {
337932,
},
["Eradicating Blow"] = {
337934,
337936,
},
["Lumbering Form"] = {
337938,
337940,
337942,
348043,
348044,
348045,
},
["Flight to The Tremaculum"] = {
337944,
},
["Resonant Words"] = {
337947,
337948,
372309,
372313,
},
["Credit - Activated Right Pylon [DNT]"] = {
337949,
},
["Credit - Activated Left Pylon [DNT]"] = {
337951,
},
["Hunger for Flesh"] = {
337952,
},
["Mental Recovery"] = {
337954,
337956,
},
["Credit - Activated Center Pylon [DNT]"] = {
337955,
},
["Flight to The Beastwarrens"] = {
337962,
},
["Astral Protection"] = {
337964,
},
["[DNT] Set World State: Soulbind Selection"] = {
337965,
},
["Courageous Ascension"] = {
337966,
},
["Hyperlight Beam"] = {
337967,
346639,
},
["Hardened Bones"] = {
337972,
337973,
},
["Refreshing Waters"] = {
337974,
378211,
393905,
},
["Credit - Got Emeni's Remains [DNT]"] = {
337976,
},
["Summon Stoneborn"] = {
337977,
},
["[DNT] Generic - Kyrian Beam Channel (No Aura Cancels)"] = {
337978,
},
["Festering Transfusion"] = {
337979,
},
["Embrace Death"] = {
337980,
},
["Vital Accretion"] = {
337981,
337984,
},
["Credit - Placing Emeni's Remains [DNT]"] = {
337983,
},
["Air Support"] = {
337985,
},
["Ritual of Flesh"] = {
337987,
},
["Everfrost"] = {
337988,
337989,
376938,
376974,
},
["Flight Network"] = {
337990,
},
["First Real Scenario Done [DNT]"] = {
337991,
},
["Overflowing Wrath"] = {
337995,
},
["Explosive Rage"] = {
337996,
337997,
413584,
},
["Cancel Flower Conversation [DNT]"] = {
337999,
},
["Xennir's Stealth"] = {
338006,
},
["Molten Surge"] = {
338008,
338010,
338020,
},
["Absorbing Ray"] = {
338016,
},
["Sparkling Drift"] = {
338017,
338112,
338114,
},
["Lone Protection"] = {
338018,
},
["Summon Bron"] = {
338021,
338132,
},
["Irritating Moth Dust"] = {
338023,
338024,
338027,
},
["Shimmering Wingcape"] = {
338029,
},
["Smoke Arrow"] = {
338031,
338032,
},
["Thunderous Paws"] = {
338033,
338036,
378075,
378076,
},
["[DNT] Kalisthene Cleanup"] = {
338034,
},
["Lone Meditation"] = {
338035,
},
["Construct Body: \"Iron Phillip\""] = {
338037,
},
["Misty Veil"] = {
338038,
},
["Construct Body: \"Guillotine\""] = {
338039,
},
["Construct Body: \"Sabrina\""] = {
338040,
},
["Lone Spirit"] = {
338041,
},
["Totemic Surge"] = {
338042,
381867,
},
["Construct Body: \"Naxx\""] = {
338043,
},
["Worldbreaking"] = {
338044,
},
["Animaseed Light"] = {
338045,
},
["Bindings of Wellbeing"] = {
338046,
342173,
},
["Carrying Animaseed"] = {
338047,
},
["Spiritual Resonance"] = {
338048,
},
["Blistering Incineration"] = {
338049,
},
["Warden's Command"] = {
338051,
338053,
},
["Crippling Hex"] = {
338054,
338055,
},
["Bag of Twigin Treats"] = {
338059,
},
["[DNT] Cleanup Debuffs"] = {
338061,
},
["Stoneflesh Figurine"] = {
338062,
338065,
338066,
347982,
347983,
347984,
},
["[DNT] Frozen Ground Initial Pool"] = {
338064,
},
["Call General Draven"] = {
338067,
338068,
338083,
338084,
338086,
347696,
},
["Smoke Arrow (DNT)"] = {
338071,
},
["Gruul's Shattered Toenail"] = {
338072,
338076,
},
["Concentrated Doubt"] = {
338080,
},
["[DNT] Initial Blistering Pool"] = {
338082,
},
["Call General Draven Convo"] = {
338087,
},
["Fleeting Wind"] = {
338089,
338093,
},
["Hardened Heavy Razor"] = {
338090,
},
["Soft Heavy Razor"] = {
338091,
},
["Prideful Manacles"] = {
338094,
},
["Tempered Manacle Chains"] = {
338095,
},
["Soft Manacle Chains"] = {
338096,
},
["Binding Cuffs"] = {
338097,
},
["[DNT] Remove Darkness"] = {
338098,
347377,
},
["Arden Apple Pie"] = {
338100,
},
["Oat Pie Crust"] = {
338101,
},
["Sliced Arden Apples"] = {
338102,
},
["Immune to Distract"] = {
338104,
},
["Steward Stew"] = {
338105,
},
["Grazer Bone Broth"] = {
338106,
},
["Diced Vegetables"] = {
338107,
},
["Servant of Blight"] = {
338109,
},
["Spider Jerky"] = {
338110,
},
["Thick Spider Meat"] = {
338113,
},
["Ember Sauce"] = {
338115,
},
["Skewered Meats"] = {
338116,
},
["Seared Cutlets"] = {
338117,
},
["Bug Zapifier"] = {
338119,
},
["True Aim Spear"] = {
338121,
},
["Unbreakable Crystal"] = {
338123,
},
["Everburning Brand"] = {
338125,
},
["Feign Death (REUSE ME)"] = {
338133,
},
["Low Power"] = {
338134,
},
["Ritual of Soul Tracing"] = {
338135,
338136,
338143,
},
["Charred Passions"] = {
338138,
338140,
338141,
347687,
347688,
386954,
386956,
386959,
386963,
386965,
},
["Lone Empowerment"] = {
338142,
},
["Summon Dogs [DNT]"] = {
338144,
342268,
342269,
},
["[DNT] Ping Group to Fight Borgulla"] = {
338145,
},
["In Vehicle Area"] = {
338149,
},
["Warning!"] = {
338151,
},
["Ruby Rain"] = {
338159,
338163,
338165,
338166,
},
["Gross"] = {
338183,
},
["Shandris Heal (DNT)"] = {
338189,
338206,
},
["Potion of Hibernal Rest"] = {
338190,
},
["Liquid Sleep"] = {
338191,
},
["Powdered Dreamroot"] = {
338192,
},
["Flask of Measured Discipline"] = {
338194,
},
["Distilled Resolve"] = {
338195,
},
["Pulverized Breezebloom"] = {
338196,
},
["Draught of Grotesque Strength"] = {
338198,
},
["Brutal Oil"] = {
338199,
},
["Crushed Bones"] = {
338200,
},
["Elixir of Humility"] = {
338202,
},
["Refined Submission"] = {
338203,
},
["Bramblethorn Juice"] = {
338204,
},
["Health Potion"] = {
338207,
388620,
},
["Rune of the Chosen"] = {
338208,
338209,
338211,
},
["Energized Battery"] = {
338210,
},
["Electro Cable"] = {
338212,
},
["Power Hammer"] = {
338213,
},
["Piston Assembly"] = {
338214,
},
["Hardened Bolts"] = {
338216,
},
["Boneclad  Stake Launcher"] = {
338217,
},
["Bone Reinforced Oxxein Tubing"] = {
338218,
},
["Handful of Oxxein Bolts"] = {
338219,
},
["Duelist's Pistol"] = {
338220,
},
["Sinvyr Barrel"] = {
338222,
},
["Sinvyr Trigger Mechanism"] = {
338223,
},
["Taking the Seat"] = {
338224,
},
["Hymnal of Respite"] = {
338225,
},
["Scroll of Calming Lyrics"] = {
338226,
},
["Ardenberry Ink"] = {
338227,
},
["Invocation of Duty"] = {
338228,
},
["Poem on Duty"] = {
338229,
},
["Opalescent Ink"] = {
338230,
},
["Litany of Might"] = {
338231,
},
["Scroll of Unyielding Strength"] = {
338232,
},
["Necrotic Ink"] = {
338233,
},
["Catalog of Sins"] = {
338234,
},
["Scroll of Castigation"] = {
338235,
},
["Prideful Ink"] = {
338236,
},
["Heightened Tensions"] = {
338237,
},
["Gem Studded Bangle"] = {
338238,
},
["Engraved Phaedrum Band"] = {
338239,
},
["Polished Gemstones"] = {
338240,
},
["Gleaming Kyranite Necklace"] = {
338241,
},
["Kyranite Dangle"] = {
338242,
},
["Solenium Wire"] = {
338243,
},
["Carved Crystal Ring"] = {
338244,
},
["Hollowed Crystal"] = {
338245,
},
["Faceted Crystal"] = {
338246,
},
["Sinister Choker"] = {
338247,
},
["Brilliant Bauble"] = {
338248,
},
["Fine Sinvyr Chain"] = {
338249,
},
["Catalyst Beam Missile Visual"] = {
338250,
},
["9.0 Anima Diversion - Grant Channeled Anima"] = {
338251,
},
["Dyed Runestag Leather"] = {
338253,
},
["Runestag Leather Strap"] = {
338254,
},
["Stalker's Leather Quiver"] = {
338255,
},
["DNT - Test Push Currency Spell"] = {
338256,
},
["Steelhide Leather Harness"] = {
338257,
},
["Steelhide Leather Belt"] = {
338258,
},
["Steelhide Leather Strap"] = {
338259,
},
["Bonestudded Fist"] = {
338260,
},
["Cleaned Hide"] = {
338262,
},
["Courtly Leather Boots"] = {
338263,
},
["Tortured Sole"] = {
338264,
},
["Softened Leather"] = {
338265,
},
["Cloak of Camouflage"] = {
338267,
},
["Bolt of Ardensilk Cloth"] = {
338269,
},
["Ardensilk Cloth"] = {
338270,
},
["Woven Gossamer Tunic"] = {
338271,
},
["Bolt of Woven Gossamer"] = {
338272,
},
["Gossamer Cloth"] = {
338273,
},
["Hydra Seed"] = {
338274,
},
["Haunting Hood"] = {
338275,
},
["Bolt of Bleakcloth"] = {
338276,
},
["Bleakcloth"] = {
338277,
},
["Looming Tapestry"] = {
338278,
},
["Bolt of Prideweave"] = {
338279,
},
["Prideweave Cloth"] = {
338280,
},
["Drop Seed"] = {
338282,
},
["Beseeching"] = {
338294,
},
["Final Cov 6 Quest: Kalisthene Guardian Aura"] = {
338302,
},
["Ping Curator"] = {
338304,
},
["Fae Fermata"] = {
338305,
},
["Earth and Sky"] = {
338307,
},
["On Spawn, Ardenweald Soul Shader [DNT]"] = {
338310,
},
["Unending Grip"] = {
338311,
338312,
},
["Beared Soul"] = {
338313,
},
["Shattered Perceptions"] = {
338315,
391112,
},
["Aliothe's Gift"] = {
338317,
},
["Unruly Winds"] = {
338318,
390288,
},
["Haunting Apparitions"] = {
338319,
373200,
},
["Abandon \"Battle for Hibernal Hollow\""] = {
338320,
},
["[DNT] Cleanse"] = {
338328,
},
["Embrace of Earth"] = {
338329,
},
["Insatiable Appetite"] = {
338330,
},
["Mind Devourer"] = {
338332,
338333,
373202,
373204,
},
["Bind Soul Eater"] = {
338334,
338337,
342176,
342210,
},
["Rabid Shadows"] = {
338338,
373426,
},
["Swirling Currents"] = {
338339,
338340,
378094,
},
["Dissonant Echoes"] = {
338342,
343144,
},
["Heavy Rainfall"] = {
338343,
338344,
},
["Holy Oration"] = {
338345,
372345,
},
["Nature's Focus"] = {
338346,
382019,
},
["Nourished"] = {
338349,
},
["Goresplatter"] = {
338353,
442530,
442603,
442604,
452766,
459066,
461919,
461921,
},
["Inquisitor Sinstones"] = {
338354,
},
["Quest Complete [DNT]"] = {
338356,
338826,
343739,
349796,
351087,
351105,
351106,
351107,
351176,
352893,
390818,
404948,
405840,
411875,
411876,
411878,
411879,
411880,
411881,
411882,
411883,
411884,
411885,
411886,
411887,
411888,
411889,
411890,
411891,
413020,
421689,
421745,
421779,
421780,
421787,
421789,
421790,
421792,
421793,
421794,
421795,
421796,
421797,
421798,
421799,
421800,
439942,
473722,
474680,
1223641,
1302388,
},
["Horrific Vortex"] = {
338360,
338361,
},
["Kill Credits: End of Scenario [DNT]"] = {
338364,
},
["Molten Rush Stalker Cosmetic"] = {
338365,
},
["Volcano Knockback"] = {
338368,
},
["Small Talk"] = {
338369,
338373,
338376,
},
["ReverseCast: Small Talk (Speed) (JDA)"] = {
338370,
},
["Renowned Traveler"] = {
338371,
358112,
},
["Renowned Fighter"] = {
338372,
},
["ReverseCast: Small Talk (Fight) (JDA)"] = {
338374,
},
["Renowned Survivor"] = {
338375,
},
["ReverseCast: Small Talk (Survival) [DNT]"] = {
338377,
},
["Buffs"] = {
338379,
},
["Magical Bombardment"] = {
338382,
339221,
339222,
339225,
},
["Holiday Hat"] = {
338383,
400761,
400762,
400763,
400764,
400840,
401047,
421317,
421335,
421336,
421342,
421351,
421403,
421404,
421405,
426012,
426013,
426014,
474275,
474277,
474278,
474295,
1269583,
1324621,
1324641,
1324647,
1324716,
1324733,
},
["Strength of Blood"] = {
338385,
},
["Steward Service: Reagent Deposit"] = {
338386,
},
["Hardened Stone"] = {
338391,
},
["Sin Ward"] = {
338394,
338396,
},
["Play the Pipes"] = {
338397,
339737,
345815,
},
["Drop Stolen Memento [DNT]"] = {
338398,
},
["Summon Memento [DNT]"] = {
338399,
},
["Summon Afterimage"] = {
338400,
338402,
338403,
},
["Leecher Swipe"] = {
338401,
},
["Seal Wounds"] = {
338404,
},
["Cleanse Sins"] = {
338405,
},
["Glacial Winds"] = {
338407,
338408,
338412,
338416,
338418,
338420,
338421,
345147,
355055,
355056,
355058,
355059,
355061,
},
["+1 Shadowlands Blacksmithing"] = {
338413,
},
["Vanity Mirror"] = {
338414,
338443,
338497,
338585,
338586,
},
["Idle Torture"] = {
338415,
342060,
},
["Conceal Mirror"] = {
338417,
338584,
},
["+1 Shadowlands Alchemy"] = {
338422,
},
["Capture Reflection"] = {
338423,
338583,
},
["+1 Shadowlands Cooking"] = {
338424,
},
["+1 Shadowlands Enchanting"] = {
338425,
},
["+1 Shadowlands Engineering"] = {
338426,
},
["+1 Shadowlands Fishing"] = {
338427,
},
["+1 Shadowlands Herbalism"] = {
338428,
},
["+1 Shadowlands Inscription"] = {
338430,
},
["+1 Shadowlands Jewelcrafting"] = {
338431,
},
["+1 Shadowlands Leatherworking"] = {
338432,
},
["+1 Shadowlands Mining"] = {
338433,
},
["+1 Shadowlands Skinning"] = {
338436,
},
["+1 Shadowlands Tailoring"] = {
338437,
},
["[DNT] Create Lesser Phial"] = {
338441,
},
["[DNT] Cooldown Aura"] = {
338442,
358511,
},
["Cancel All Vanity Auras"] = {
338444,
348832,
},
["Coffer of Spectral Whispers"] = {
338446,
},
["Soul Refreshment"] = {
338447,
358523,
},
["Bug Obliterator"] = {
338448,
},
["Elongated Skeletal Arms"] = {
338449,
},
["Flimsy Net"] = {
338450,
},
["Summon Covenant Ability Missiles"] = {
338451,
338478,
},
["Kill Juggernauts"] = {
338467,
338473,
},
["[DNT] Infectious Attacks"] = {
338475,
342954,
},
["Abandon Quest or Vehicle"] = {
338476,
},
["Echo of Eonar"] = {
338477,
338489,
347458,
347660,
347662,
347663,
347665,
},
["Might of the Chosen"] = {
338479,
338500,
338513,
338533,
338545,
338546,
338549,
338550,
338551,
338571,
338572,
338573,
338574,
338575,
},
["Decoration 2: Quest Complete [DNT]"] = {
338483,
},
["Glow Effect"] = {
338484,
},
["Gormling Quest Invis"] = {
338485,
},
["Conversion Trance"] = {
338486,
},
["Unleashed Frenzy"] = {
338492,
338501,
376905,
376907,
},
["Hold Mirror"] = {
338499,
},
["Brightspark's Bottled Blaze"] = {
338502,
338505,
},
["Reset Covenant"] = {
338503,
},
["Morbid Fixation"] = {
338504,
338606,
338610,
343555,
343556,
343558,
},
["Symbiotic Relationship"] = {
338506,
338507,
474750,
474754,
474760,
1301638,
},
["Spectral Chains"] = {
338509,
338514,
},
["Spiteful"] = {
338510,
},
["Fae Flute"] = {
338511,
338698,
339726,
339733,
},
["Gaze of Death"] = {
338512,
338515,
338524,
},
["Debilitating Malady"] = {
338516,
338523,
},
["Glacial Spike Cosmetic"] = {
338517,
346559,
},
["Song of Battle"] = {
338518,
338522,
},
["Have Fae Flute"] = {
338519,
338521,
339727,
339729,
},
["Increase Danger [DNT]"] = {
338520,
},
["Red Trail [DNT]"] = {
338526,
},
["Follower: Rahel"] = {
338527,
},
["Follower: Stonehead"] = {
338528,
},
["Follower: Simone"] = {
338529,
},
["Follower: Lost Sybille"] = {
338530,
},
["Follower: Vulca"] = {
338531,
},
["Follower: Bogdan"] = {
338532,
},
["Follower: Nemea"] = {
338534,
},
["Follower: Pelodis"] = {
338535,
},
["Follower: Sika"] = {
338536,
},
["Follower: Clora"] = {
338537,
},
["Follower: Apolon"] = {
338538,
},
["Follower: Bron"] = {
338539,
},
["Bindings of the Fleshcrafter"] = {
338540,
},
["Follower: Disciple Kosmas"] = {
338541,
},
["Illusion: Sinwrath"] = {
338542,
},
["Follower: Guardian Kota"] = {
338543,
},
["Follower: Te'zan"] = {
338544,
},
["Follower: Master Sha'lor"] = {
338547,
},
["Follower: Qadarin"] = {
338548,
},
["Follower: Watcher Vesperbloom"] = {
338552,
},
["Convocation of the Dead"] = {
338553,
},
["Illusion: Sinsedge"] = {
338554,
},
["Follower: Groonoomcrooek"] = {
338555,
},
["Visibility [DNT]"] = {
338557,
},
["Decrease Danger [DNT]"] = {
338558,
},
["Life Eater Spawn Pool"] = {
338562,
},
["Feed the Beast"] = {
338565,
338568,
338647,
338669,
342218,
342233,
342234,
342235,
342238,
342274,
},
["Lingering Plague"] = {
338566,
},
["Ember Court: Remove Hide Need [DNT]"] = {
338567,
},
["Blessed Armor of the Fallen"] = {
338570,
},
["Up to No Good"] = {
338576,
},
["Collective Trauma"] = {
338581,
338582,
},
["Chiseled Statue"] = {
338592,
338594,
338595,
338613,
338713,
341811,
},
["Shatter Shot"] = {
338593,
340641,
},
["Defiance of Death"] = {
338596,
391757,
401304,
401305,
},
["Destroy Torturer's Key"] = {
338603,
},
["Bonus Happiness"] = {
338605,
350433,
},
["VIP 3: Quest Complete [DNT]"] = {
338607,
},
["Oath of the Elder Druid"] = {
338608,
338643,
},
["[DNT] Cosmetic - Gormling Burrow"] = {
338611,
338640,
339741,
},
["Vicious Bolt"] = {
338615,
},
["Pulsing Rot-hive"] = {
338616,
338620,
338623,
353747,
353748,
353749,
},
["Nobility's Guard"] = {
338618,
},
["Dark Resolve"] = {
338625,
},
["Wings of Anima"] = {
338626,
},
["Impenetrable Gloom"] = {
338628,
},
["Combat Nullifier 07-X"] = {
338630,
},
["Swarm Form"] = {
338631,
},
["Peer into Torghast"] = {
338632,
},
["Nullify!"] = {
338633,
},
["Combined Craft"] = {
338634,
338635,
},
["Separate Flesh"] = {
338636,
},
["Increase Calm [DNT]"] = {
338641,
},
["Increase Excitement [DNT]"] = {
338642,
},
["Testing Complete"] = {
338644,
},
["Catch Ember Gnats"] = {
338648,
},
["Increase Cleanliness [DNT]"] = {
338649,
},
["Summon Bridled Shadehound"] = {
338650,
},
["Brutal Grasp"] = {
338651,
},
["Obliterate Ember Gnats"] = {
338655,
},
["Animate Hand"] = {
338656,
340620,
340658,
},
["Circle of Life and Death"] = {
338657,
391969,
400320,
469012,
},
["Draught of Deep Focus"] = {
338658,
},
["Stolen Shadehound"] = {
338659,
},
["Increase Messy [DNT]"] = {
338660,
},
["Oneth's Clear Vision"] = {
338661,
339797,
},
["Death Aura"] = {
338662,
},
["Cosmetic Steward Sunglasses"] = {
338663,
1224642,
},
["Proliferation"] = {
338664,
},
["Warped Cognition"] = {
338666,
346468,
},
["Idle Shadehound"] = {
338667,
},
["Primordial Arcanic Pulsar"] = {
338668,
338825,
338828,
393960,
393961,
},
["Steal Shadehound"] = {
338670,
348176,
},
["Fel Defender"] = {
338671,
},
["Formal Attire"] = {
338672,
},
["Casual Attire"] = {
338673,
},
["Letter of Note, Premier Party Planner"] = {
338674,
},
["Work Materials Looted"] = {
338675,
},
["Soul Absorption"] = {
338676,
},
["Nathrian Hymn: Sinsear"] = {
338677,
338683,
341728,
341730,
},
["Viscous Ink"] = {
338682,
},
["Nathrian Hymn: Evershade"] = {
338684,
338685,
341648,
341651,
},
["Nathrian Hymn: Duskhollow"] = {
338686,
338687,
341637,
341638,
},
["Nathrian Hymn: Gloomveil"] = {
338688,
338689,
341714,
341715,
},
["Glimmerhoof Aspect"] = {
338691,
338692,
},
["Z-z-z-Zap!"] = {
338699,
338700,
338701,
},
["Chained, Loa (DNT)"] = {
338702,
},
["Zapper Charge"] = {
338703,
},
["Transmit Energy"] = {
338704,
},
["Overgrowth Seedling"] = {
338705,
347934,
},
["[INTERNAL] Powerup Exclusion Aura"] = {
338708,
},
["Stoneborne Appearance"] = {
338711,
},
["Protective Flames"] = {
338714,
426313,
},
["Kaja'Mind!"] = {
338715,
},
["Ceremonial Torch"] = {
338718,
},
["Energy Conversion Module"] = {
338722,
},
["Holding Torch"] = {
338723,
},
["Accumulating Energy"] = {
338724,
},
["Chained Loa, Shadra (DNT)"] = {
338727,
},
["Volatile Centurion Core"] = {
338728,
},
["Charged Anima"] = {
338729,
338731,
},
["Ever-Beating Heart"] = {
338733,
347966,
355663,
},
["Throw Core"] = {
338734,
},
["Credit + Play Scene"] = {
338735,
},
["A Little Fizzy Spice"] = {
338736,
348800,
348801,
348802,
348803,
},
["[DNT] Reality"] = {
338737,
339197,
348193,
},
["Promoting the Local Band"] = {
338740,
},
["Divine Call"] = {
338741,
338748,
},
["Reaper's Hew"] = {
338742,
},
["Vitality Sacrifice"] = {
338743,
338746,
},
["Promote the Band"] = {
338745,
},
["Disable Container"] = {
338749,
},
["Enable Container"] = {
338750,
},
["Call the Hungered"] = {
338751,
338761,
},
["Majestic Runestag"] = {
338752,
338753,
},
["Soul Eater Spawn"] = {
338759,
},
["Rogi"] = {
338763,
},
["Grubber"] = {
338764,
1221339,
},
["Jeebs"] = {
338765,
},
["Smither"] = {
338766,
},
["Higgs"] = {
338767,
},
["Muckworth Muddington III"] = {
338768,
},
["Belvy"] = {
338769,
},
["Wustur"] = {
338770,
},
["Riff"] = {
338771,
},
["Raff"] = {
338772,
},
["Dredgeworth"] = {
338773,
},
["Furgus"] = {
338774,
},
["Colem"] = {
338775,
},
["Panns"] = {
338776,
},
["Start Chase"] = {
338777,
},
["Mucky"] = {
338778,
1222245,
},
["Dobb"] = {
338779,
},
["Sweepy"] = {
338780,
},
["Copperworth"] = {
338781,
},
["Assassin's Soulcloak"] = {
338784,
},
["[DNT] Forge Stack Counter"] = {
338785,
},
["[DNT] Forge Cone"] = {
338786,
},
["Shielding Words"] = {
338787,
338788,
358829,
},
["Forge Exhaust"] = {
338789,
338790,
},
["Promote the Band [DNT]"] = {
338792,
},
["Shattered Restoration"] = {
338793,
389824,
},
["Fred"] = {
338794,
},
["Egor"] = {
338795,
},
["Lost Chalice Band Groupie"] = {
338797,
},
["Lost Chalice Band Roadie"] = {
338798,
},
["Felfire Haste"] = {
338799,
338804,
389846,
389847,
},
["My Name Is"] = {
338801,
338805,
338806,
338807,
338808,
338809,
338810,
338811,
338812,
338813,
338814,
338815,
338816,
338817,
338818,
338819,
338820,
338821,
338822,
338823,
338824,
},
["Quest Abandon [DNT]"] = {
338827,
344844,
355470,
355471,
355472,
408142,
1298662,
},
["Verdant Infusion"] = {
338829,
392410,
},
["The Dark Titan's Lesson"] = {
338831,
},
["Vision of Unending Growth"] = {
338832,
},
["Ravenous Consumption"] = {
338835,
},
["Unstable Regurgitation"] = {
338840,
338844,
},
["Summon Covenant Bracer Missiles"] = {
338841,
},
["Summon Covenant  Bracer Missiles"] = {
338842,
338843,
},
["Bone Cleave"] = {
338846,
},
["Spine Crawl"] = {
338848,
339122,
},
["Unruly Remains"] = {
338849,
339239,
339240,
339241,
339252,
},
["Lord of the Fallen"] = {
338850,
},
["Screaming Skull"] = {
338851,
339121,
},
["Implant"] = {
338852,
338916,
440118,
455496,
},
["Withered Winds"] = {
338854,
339039,
339040,
},
["Seeds of Sorrow"] = {
338855,
},
["Dirge of the Fallen Sanctum"] = {
338856,
339023,
},
["Running Muck"] = {
338860,
338861,
},
["Harvest Envy"] = {
338862,
338869,
338874,
},
["Earthen Blast"] = {
338864,
},
["Dance of Shadows"] = {
338865,
338871,
},
["Setting Charge"] = {
338866,
},
["Hail of Stones"] = {
338867,
},
["Muck Pool"] = {
338870,
},
["Hardened Muck"] = {
338872,
},
["Oil Spill"] = {
338873,
413853,
467844,
1215673,
1215674,
1216332,
1216333,
1216441,
1218516,
},
["Concentrated Filth"] = {
338901,
338902,
338905,
},
["Ragebringer"] = {
338904,
338913,
},
["The Jailer's Chains"] = {
338906,
},
["Refuge of the Damned"] = {
338907,
339676,
354444,
},
["[DNT] Menacing Stance"] = {
338908,
},
["Hymn of Wisdom"] = {
338909,
},
["Hymn of Humility"] = {
338910,
},
["Hymn of Courage"] = {
338912,
},
["Reciting"] = {
338915,
},
["[DNT] Teleport to Quest Start"] = {
338918,
341583,
341930,
344459,
},
["Worldedge Gorger Spawn"] = {
338919,
},
["Personal Air Filtration"] = {
338920,
},
["Sticky Secretion"] = {
338921,
442627,
442628,
},
["Soulward Clasp"] = {
338922,
353743,
},
["Terror Bolt"] = {
338923,
},
["Hammer of Retribution"] = {
338925,
338931,
390523,
405397,
},
["Wailing Shadows"] = {
338926,
},
["Healing Energies"] = {
338927,
},
["Hammer of Retriubution"] = {
338932,
},
["Catch!"] = {
338934,
339033,
465297,
},
["Razor Petals"] = {
338935,
1242912,
},
["Leaf Cutter"] = {
338940,
338941,
},
["[DNT] Scene - Kyrian Abduction"] = {
338942,
},
["Cloaked Ward"] = {
338945,
},
["Accuser's Brand"] = {
338947,
},
["V'lara's Cape of Subterfuge"] = {
338948,
338949,
347985,
347986,
},
["Mark of Penance"] = {
338950,
},
["Dispel Ward"] = {
338954,
},
["Acidic Injection"] = {
338955,
},
["Summon Xandria"] = {
338961,
},
["Barbed Assault"] = {
338962,
338967,
},
["Dark Confession"] = {
338964,
338999,
339005,
},
["Regenerating Anima"] = {
338965,
},
["Ephemeral Body"] = {
339006,
},
["Staggering Cry"] = {
339007,
},
["Resonating Body"] = {
339010,
},
["Grand Rupture"] = {
339012,
341784,
},
["Dread Emanations"] = {
339015,
},
["Regal Blast"] = {
339016,
344933,
},
["Enfeebled Mark"] = {
339018,
},
["Wild Blessing"] = {
339019,
},
["Dragon Bite"] = {
339021,
},
["Ephemeral Effigy"] = {
339024,
347961,
},
["Resonating Effigy"] = {
339026,
347960,
},
["Revitalizing Bite"] = {
339028,
339031,
},
["Heavy Soul"] = {
339032,
},
["Unburdened Soul"] = {
339034,
},
["Weigh Soul"] = {
339035,
},
["Covenant Callings"] = {
339036,
339037,
339038,
339041,
},
["Rally Swarmlings"] = {
339042,
},
["Create Domination's Calling"] = {
339047,
},
["Demonic Parole"] = {
339048,
339051,
},
["[DNT] Flagquest: Death Gate"] = {
339050,
},
["Ursoc's Fury Remembered"] = {
339056,
345048,
},
["Third Eye of the Jailer"] = {
339058,
},
["Empowered Release"] = {
339059,
339061,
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
["[DNT] Pillar Respawn Knockback"] = {
339071,
},
["[DNT] Pillar Destruction FX"] = {
339072,
},
["[DNT] Clearquest: Death Gate"] = {
339074,
},
["Commando Appearance"] = {
339076,
},
["Teleport: Area B"] = {
339079,
},
["Surging Anima"] = {
339080,
},
["Teleport: Area C"] = {
339081,
},
["Scenario Trigger Area"] = {
339090,
339135,
339136,
346397,
},
["\"One-Way Ticket to the Heart\" Wrap Up, New Chamber"] = {
339092,
},
["[DNT] Set Accomplishment - Revendreth"] = {
339094,
},
["[DNT] Set Accomplishment - Maldraxxus"] = {
339095,
},
["[DNT] Set Accomplishment - Bastion"] = {
339096,
},
["[DNT] Set Accomplishment - Ardenweald"] = {
339097,
},
["Ping Ruiners"] = {
339101,
339117,
},
["Incendiary Anima"] = {
339102,
339103,
339106,
339107,
},
["Runecarver Unlock - Teleport Player (DNT)"] = {
339104,
},
["RP Scene 01 Convo"] = {
339108,
},
["Spirit Attunement"] = {
339109,
},
["Suffused Noble Writ"] = {
339111,
},
["Heartcarver"] = {
339112,
},
["Golden Path"] = {
339114,
339119,
377128,
377129,
},
["Heart Missiles"] = {
339115,
339116,
},
["Heart Warp-In"] = {
339118,
},
["Shade Shift"] = {
339123,
1264027,
1264043,
1264051,
1264085,
1264088,
1264090,
1264099,
1264113,
1264162,
1264220,
1264241,
1264246,
1264252,
},
["Pure Concentration"] = {
339124,
},
["Remove Disguise"] = {
339125,
},
["Imperial Warrant"] = {
339126,
},
["Immune to Stat Buff"] = {
339127,
},
["Fel Celerity"] = {
339130,
},
["Submit to Darkness"] = {
339132,
339133,
},
["Apex Predator's Craving"] = {
339139,
339140,
391881,
391882,
},
["Eye of Fearful Symmetry"] = {
339141,
339142,
339143,
},
["Cat-Eye Curio"] = {
339144,
339145,
},
["Lost in Darkness"] = {
339149,
389849,
},
["Dredger Crews"] = {
339150,
},
["Relentless Onslaught"] = {
339151,
389977,
},
["Clear All Cleaning Tracking Quests [DNT]"] = {
339152,
},
["Venomarrows"] = {
339155,
},
["No Parachute"] = {
339158,
},
["Easy Mode"] = {
339161,
},
["Tea Time"] = {
339166,
339167,
1229293,
},
["Filthy Fountain"] = {
339168,
},
["Toxic Miasma"] = {
339169,
339173,
},
["Summon Kyrian"] = {
339171,
358877,
},
["Edge of World Teleport"] = {
339177,
},
["Noxious Spout"] = {
339179,
339180,
},
["Chain Slam (Root)"] = {
339181,
},
["Elysian Dirge"] = {
339182,
},
["Essential Extraction"] = {
339183,
},
["Lavish Harvest"] = {
339185,
},
["Tumbling Waves"] = {
339186,
339187,
382040,
382041,
},
["Chain Bleed"] = {
339189,
},
["[DNT] Kill Credit: Chest 2"] = {
339191,
},
["[DNT] Kill Credit: Chest 3"] = {
339192,
},
["[DNT] Kill Credit: Mantle"] = {
339198,
},
["Dismiss Mograine"] = {
339200,
},
["Hurl Slime"] = {
339201,
339202,
339203,
339208,
339725,
341239,
342742,
342768,
},
["Kill Credit: All Jars [DNT]"] = {
339204,
},
["Kill Credit: 1 Jar [DNT]"] = {
339205,
},
["Living Slime"] = {
339206,
343785,
343786,
343787,
},
["Gunked"] = {
339207,
},
["Flask of Vile Resistance"] = {
339227,
},
["Dancing with Fate"] = {
339228,
389978,
},
["Exposed Wound"] = {
339229,
410147,
},
["Serrated Glaive"] = {
339230,
390154,
390155,
},
["Growing Inferno"] = {
339231,
390158,
},
["Abomination - Visual - Prop - Engineer Pack"] = {
339233,
},
["Light of Atonement"] = {
339234,
339235,
},
["Abomination - Visual - Prop - Wing Pack"] = {
339236,
},
["Stalker Visual"] = {
339238,
},
["Follower: Ashraka"] = {
339245,
},
["Follower: Gorgelimb"] = {
339246,
},
["Follower: Talethi"] = {
339247,
},
["Follower: Xertora"] = {
339248,
},
["Follower: Rattlebag"] = {
339249,
},
["Follower: Velkein"] = {
339250,
},
["Malicious"] = {
339254,
341189,
341194,
350961,
350962,
},
["Request of the Highlord Conversation"] = {
339255,
},
["Pedestal Collision Controller"] = {
339258,
},
["Piercing Verdict"] = {
339259,
},
["Malicious Strike"] = {
339260,
339263,
339266,
},
["Marksman's Advantage"] = {
339264,
339284,
},
["Veteran's Repute"] = {
339265,
339267,
},
["Light's Barding"] = {
339268,
},
["Resolute Barrier"] = {
339272,
389359,
},
["Absorbing Anima"] = {
339276,
},
["Giblet Missiles"] = {
339277,
},
["Lysonia's Call"] = {
339278,
},
["Smuggled Cache"] = {
339280,
},
["Accrued Vitality"] = {
339282,
339298,
386613,
386614,
},
["[DNT] Apply Phase"] = {
339285,
},
["Mortanis Transform"] = {
339286,
},
["Summon Giblets"] = {
339287,
},
["Glimpse Into Darkness"] = {
339290,
339323,
},
["Wrench Evil"] = {
339292,
460720,
},
["9.0 Oribos intro - Activate Revendreth Gate - Credit"] = {
339294,
},
["[DNT] Combine Scrolls"] = {
339296,
},
["[DNT] Summon Alderyn"] = {
339299,
339300,
},
["Everchill Brambles"] = {
339301,
339303,
339309,
},
["Exploding Gorm"] = {
339302,
},
["Rapid Strikes Return Charge"] = {
339308,
},
["[DNT] Summon Myn'ir"] = {
339310,
339312,
},
["Kaal Draven Conversation 1"] = {
339314,
},
["Echoing Blessings"] = {
339316,
387801,
},
["Echoing Freedom"] = {
339321,
394454,
},
["Echoing Protection"] = {
339324,
387804,
},
["Lighting Brazier"] = {
339327,
1302887,
},
["[DNT] Kill Credit: Restore Instructor"] = {
339328,
},
["Restoring"] = {
339329,
353590,
353650,
357775,
360473,
375361,
399324,
401350,
401354,
403301,
403302,
409326,
409331,
409346,
409348,
},
["Norgannon's Sagacity"] = {
339340,
339443,
339445,
},
["Fall of Night"] = {
339342,
},
["Murmurs in the Dark"] = {
339343,
},
["Judgment of the Arbiter"] = {
339344,
339560,
339567,
339675,
},
["Sephuz's Proclamation"] = {
339348,
339463,
345675,
},
["Stable Phantasma Lure"] = {
339351,
339360,
},
["[DNT] Summon Oculus"] = {
339356,
339357,
},
["Resting Book [DNT]"] = {
339362,
},
["Huntsman Altimor Achievement - Margore Check"] = {
339363,
},
["Huntsman Altimor Achievement - Margore Complete"] = {
339365,
},
["[DNT] Phase: Acolyte's Corpse"] = {
339366,
},
["Bladed Swing"] = {
339368,
},
["Harrowing Punishment"] = {
339370,
},
["Impenetrable Chitin"] = {
339373,
},
["Truth's Wake"] = {
339374,
339376,
383350,
383351,
403695,
403696,
},
["Harmony of the Tortollan"] = {
339377,
},
["Shade of Terror"] = {
339379,
},
["Given the Slip!"] = {
339394,
},
["Huntsman Altimor Achievement - Bargast Check"] = {
339395,
},
["Huntsman Altimor Achievement - Bargast Complete"] = {
339396,
},
["Rejuvenating Wind"] = {
339399,
339400,
385539,
385540,
},
["Huntsman Altimor Achievement - Hecutis Check"] = {
339401,
},
["Sinheart Volley"] = {
339402,
339405,
339407,
339409,
339410,
},
["Huntsman Altimor Achievement - Hecutis Complete"] = {
339403,
},
["On the Case!"] = {
339404,
429556,
},
["Case Closed [DNT]"] = {
339406,
},
["Demonic Momentum"] = {
339411,
339412,
},
["Hiding From Justice"] = {
339413,
},
["Cancel Case Aura [DNT]"] = {
339414,
},
["Landing Anchor"] = {
339422,
},
["Soul Furnace"] = {
339423,
339424,
391165,
391166,
391172,
},
["Hungering Void"] = {
339426,
339958,
339969,
339980,
345218,
345219,
445428,
},
["Hungering Orb"] = {
339427,
339490,
339493,
},
["Untie Corpse"] = {
339428,
},
["Stone Shell Detonation"] = {
339430,
339437,
340038,
},
["Test - Set Kyrian"] = {
339431,
},
["Test - Set None"] = {
339432,
},
["Test - Set Necrolord"] = {
339433,
},
["Test - Set Night Fae"] = {
339434,
},
["[DNT] Vorkai Run to Spawn"] = {
339435,
},
["Magic Words"] = {
339436,
339438,
339477,
339491,
},
["[DNT] Ping Instructor"] = {
339442,
},
["Punishment"] = {
339447,
340042,
383136,
392263,
403530,
},
["[DNT] Ping Tap List"] = {
339449,
1258868,
},
["Call Sabrina"] = {
339451,
339456,
},
["Quill Treasure"] = {
339452,
},
["Darksworn Blast"] = {
339453,
339454,
339789,
339790,
},
["Corrupting Leer"] = {
339455,
},
["Resilience of the Hunter"] = {
339459,
339461,
},
["Waken"] = {
339465,
},
["Commission Sculpture"] = {
339466,
},
["Collecting Tome"] = {
339467,
},
["Surprise 9: Quest Complete [DNT]"] = {
339468,
},
["Breathless Darkness"] = {
339471,
339474,
339478,
341850,
},
["Holding Torch [DNT]"] = {
339473,
},
["Cancel All"] = {
339479,
},
["Rolling Agony"] = {
339481,
},
["Anima Flay"] = {
339483,
339489,
339514,
339519,
},
["Basalt Ward"] = {
339486,
},
["Granite Ward"] = {
339494,
},
["Push Covenant Choice for alts"] = {
339497,
},
["Push Covenant Choice Quest for Alts"] = {
339499,
},
["Focused Malignancy"] = {
339500,
399668,
},
["[DNT] Loot Aura"] = {
339502,
339503,
},
["Eternal Forge -> Miri's Chapel"] = {
339504,
},
["Phantasma Demon Essence"] = {
339507,
},
["Illusory Guise"] = {
339508,
339509,
339515,
345391,
},
["Miri's Chapel -> Eternal Forge"] = {
339512,
},
["Mushroom Mine"] = {
339513,
340851,
},
["Glimmering Shroud"] = {
339516,
},
["Glimmering Dust"] = {
339517,
346438,
},
["Virtuous Command"] = {
339518,
339664,
339669,
383304,
383305,
383307,
},
["Theater of Pain Ghostly Visual"] = {
339520,
},
["Trial: Alderyn and Myn'ir"] = {
339523,
},
["Echoes of Carnage Gladiator Dummy (1 targets 2)"] = {
339524,
},
["9.0 Maw - Torghast - Grant StatSoulkeeper"] = {
339526,
},
["Echoes of Carnage Gladiator Dummy (2 targets 1)"] = {
339530,
},
["Templar's Vindication"] = {
339531,
383274,
},
["Desperate Eradication"] = {
339532,
339534,
339579,
},
["NPE - Horde - General Aura"] = {
339533,
},
["Teleporting to Safety"] = {
339535,
},
["Dominion's Calling"] = {
339536,
},
["[DNT] Carrying Crate"] = {
339539,
404036,
422098,
},
["Transmute Stygia"] = {
339541,
339549,
},
["[DNT] Ping Vehicle"] = {
339542,
1289157,
},
["[DNT] Fade to Black"] = {
339543,
339544,
339761,
339763,
351474,
351475,
360055,
360056,
365580,
365581,
366208,
366209,
366973,
366997,
369445,
422408,
422411,
447184,
473865,
473866,
1223128,
1247586,
1247587,
1247589,
1247590,
1293629,
},
["Echo of Battle"] = {
339550,
},
["Summon Gladiator Echo"] = {
339551,
339566,
339792,
339802,
339804,
339807,
339808,
339809,
339853,
},
["Cheetah's Vigor"] = {
339558,
},
["Echo of Battle Poof Out"] = {
339561,
},
["Fed Oats (DNT)"] = {
339562,
},
["Wilted Sanguine Roses"] = {
339563,
},
["Bouquet of Wilted Sanguine Roses"] = {
339565,
},
["Enkindled Spirit"] = {
339570,
341741,
},
["Collect Creeper"] = {
339571,
339572,
},
["Echoes of Carnage"] = {
339573,
339575,
339759,
},
["Bouquet of Blooming Sanguine Roses"] = {
339574,
},
["Withering Bolt"] = {
339576,
386976,
},
["Borne of Blood"] = {
339578,
},
["Cancel Drust Vacuum [DNT]"] = {
339580,
},
["Transmute Anima"] = {
339581,
339648,
},
["Push Covenant Redemption Quest"] = {
339582,
339773,
339774,
339775,
},
["Groomed Blanchy (DNT)"] = {
339583,
},
["Demon Muzzle"] = {
339587,
339589,
388111,
394933,
1266329,
1266616,
},
["Sinrunner Blanchy"] = {
339588,
},
["Stoneskin Dredwing Pup"] = {
339590,
},
["Scarlet Tip Spiderling"] = {
339591,
},
["Lost Quill"] = {
339593,
},
["Blanchy Horseshoes (DNT)"] = {
339594,
},
["Watered Blanchy (DNT)"] = {
339595,
},
["Blanket for Blanchy (DNT)"] = {
339597,
},
["[DNT] Detection Circle"] = {
339598,
},
["Murder Prey"] = {
339599,
345424,
345425,
},
["Rupturing Stone"] = {
339600,
339601,
339602,
},
["Rocky Backhand"] = {
339604,
},
["Maw Infernous Defeated Convo"] = {
339616,
},
["Crushing Strength"] = {
339617,
},
["Hoperender"] = {
339619,
},
["Explosion [DNT]"] = {
339624,
339628,
},
["Gorging Leap"] = {
339629,
339649,
},
["Summon Sentry Blair"] = {
339630,
},
["Arboreal Gulper"] = {
339632,
},
["Kel'Thuzad Approach Convo"] = {
339633,
},
["Ripped Soul AoE"] = {
339638,
},
["Summon Sentry Lenuvas"] = {
339640,
},
["Roaring Fire"] = {
339644,
391178,
},
["Vampire Barrel [DNT]"] = {
339653,
},
["Carnivorous Stalkers"] = {
339656,
339673,
386194,
386195,
},
["Restock Decorations"] = {
339657,
},
["Spectral Axe"] = {
339658,
339660,
},
["[DNT] Ping Acolyte"] = {
339659,
339662,
339666,
339667,
},
["Cleaning Complete: Decorations [DNT]"] = {
339661,
},
["Biting Shadows"] = {
339663,
},
["Infusing rubies"] = {
339665,
339702,
},
["The Count"] = {
339668,
339705,
},
["Sinfall Screecher"] = {
339670,
353587,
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
["Wending Fate"] = {
339681,
339754,
339758,
},
["Summon Stone Fiend [DNT]"] = {
339687,
},
["Weakness: Blistering Pool"] = {
339688,
},
["[DNT] DK Channel"] = {
339689,
},
["Instakill [DNT]"] = {
339691,
339696,
408587,
},
["Danger: Freezing Ground"] = {
339692,
},
["Become a Kyrian Again"] = {
339694,
360991,
},
["Engorging Breath"] = {
339695,
339703,
},
["Glimmering Light"] = {
339698,
339699,
339700,
},
["Ferocious Appetite"] = {
339704,
},
["Ghostly Charge"] = {
339706,
339751,
},
["Kill Credit: Lost Sinstone"] = {
339710,
},
["[DNT] Create Scroll"] = {
339711,
},
["Resplendent Light"] = {
339712,
339744,
390765,
392902,
392903,
},
["Stampeding Rush"] = {
339713,
340415,
},
["Summon Bullrider Echo"] = {
339714,
339887,
340366,
},
["[DNT] Summon Goliath"] = {
339715,
},
["[DNT] Dispel Disguise"] = {
339716,
},
["Summon Arsenal"] = {
339717,
},
["[DNT] Summon Praetor"] = {
339719,
},
["[DNT] Summon Phalynx"] = {
339720,
},
["Juvenile Mire Creeper"] = {
339722,
},
["Star Lantern"] = {
339723,
},
["Pulverizing Meteor"] = {
339728,
342544,
},
["Restock Entertainment"] = {
339730,
},
["Cleaning Complete: Entertainment [DNT]"] = {
339732,
},
["Apples for Blanchy (DNT)"] = {
339734,
},
["Dreamer's Mending"] = {
339735,
339738,
},
["Wide Awake"] = {
339736,
415179,
},
["Applying Glamour"] = {
339739,
},
["Arrow [DNT]"] = {
339740,
456279,
472277,
},
["Maw Egg"] = {
339743,
339752,
},
["[DNT] Create Book"] = {
339748,
},
["[DNT] Create Quill"] = {
339749,
},
["One With the Beast"] = {
339750,
},
["Become a Venthyr Again"] = {
339755,
361037,
},
["Become a Necrolord Again"] = {
339756,
361036,
},
["Become a Night Fae Again"] = {
339757,
361038,
},
["[DNT] Soulseeker Crystal Charge"] = {
339760,
},
["Get Grooming Brush (DNT)"] = {
339765,
},
["Tyrant's Soul"] = {
339766,
339784,
},
["Skip Oribos Intro (DNT)"] = {
339771,
},
["[DNT] Kill Credit: Soulseeker Crystal Charged"] = {
339779,
},
["Primus Staff Cosmetic"] = {
339780,
},
["Get Horseshoe (DNT)"] = {
339785,
},
["Cleaning Complete: Refreshments [DNT]"] = {
339786,
},
["Restock Refreshments"] = {
339787,
},
["Breath Deep"] = {
339793,
339794,
},
["Oneth's Perception"] = {
339800,
},
["Betrayed Fury"] = {
339801,
339815,
339822,
339834,
},
["Swarm of Rats"] = {
339803,
},
["Mawrat Maul"] = {
339820,
339828,
},
["Retrieve Staff Cosmetic"] = {
339829,
},
["Primus Staff Equipped"] = {
339831,
},
["Cleaning Complete: Security [DNT]"] = {
339837,
},
["Restock Security"] = {
339839,
},
["Mawrat Pounce"] = {
339844,
354346,
},
["Fel Commando"] = {
339845,
339848,
},
["Forsworn Ground"] = {
339846,
339847,
},
["Toast: Amenities - Decoration 1 (Fires) [DNT]"] = {
339850,
351055,
},
["Toast: Amenities - Decoration 2 (Memories) [DNT]"] = {
339851,
},
["Toast: Amenities - Decoration 2 (Thief) [DNT]"] = {
339852,
},
["Toast: Amenities - Decoration 3 (Mirrors) [DNT]"] = {
339854,
},
["Toast: Amenities - Decoration 3 (Prisoners) [DNT]"] = {
339855,
},
["Toast: Amenities - Entertainment 1 (Quiz) [DNT]"] = {
339856,
},
["Toast: Amenities - Entertainment 1 (Ritual) [DNT]"] = {
339857,
},
["Toast: Amenities - Entertainment 2 (Cleaner) [DNT]"] = {
339858,
},
["Toast: Amenities - Entertainment 2 (Ride Gorm) [DNT]"] = {
339859,
},
["Toast: Amenities - Entertainment 3 (Band) [DNT]"] = {
339860,
},
["Toast: Amenities - Entertainment 3 (Dance) [DNT]"] = {
339861,
},
["Toast: Amenities - Refreshment 1 (Serve Tea) [DNT]"] = {
339863,
351076,
},
["Toast: Amenities - Refreshment 2 (Food Fight) [DNT]"] = {
339864,
},
["Toast: Amenities - Refreshment 2 (Waiter) [DNT]"] = {
339865,
},
["Toast: Amenities - Refreshment 3 (Forage) [DNT]"] = {
339866,
},
["Toast: Amenities - Refreshment 3 (Planters) [DNT]"] = {
339867,
},
["Toast: Surprise 1 [DNT]"] = {
339868,
},
["Toast: Surprise 8 [DNT]"] = {
339875,
},
["Toast: Surprise 9 [DNT]"] = {
339876,
},
["Toast: Surprise 10 [DNT]"] = {
339877,
},
["Toast: Surprise 12 [DNT]"] = {
339879,
},
["Toast: Surprise 13 [DNT]"] = {
339880,
},
["Toast: Surprise 14 [DNT]"] = {
339881,
},
["Toast: Surprise 15 [DNT]"] = {
339882,
},
["Massive Anima Orb"] = {
339883,
339884,
},
["Anima Infection"] = {
339885,
},
["Feast on Anima"] = {
339886,
},
["Duplicitous Havoc"] = {
339890,
},
["Devouring Smash"] = {
339891,
},
["Ashen Remains"] = {
339892,
387252,
},
["Repeat Decree"] = {
339895,
},
["Combusting Engine"] = {
339896,
339986,
},
["Inquisitor's Torment"] = {
339900,
},
["Teleporter VFX"] = {
339902,
340888,
},
["Repent"] = {
339903,
},
["Margrave Sin'Dane"] = {
339909,
},
["On Spawn, Revendreth Soul Shader [DNT]"] = {
339915,
},
["Spear of Destiny"] = {
339916,
339917,
339919,
339953,
340142,
343479,
},
["Necromantic Trail"] = {
339918,
339968,
391964,
391979,
391980,
},
["Sharpshooter's Focus"] = {
339920,
},
["Mantle of Eternal Victory"] = {
339923,
},
["Brutal Projectiles"] = {
339924,
339928,
339929,
},
["Bubbling Splat"] = {
339930,
},
["Destructive Reverberations"] = {
339939,
},
["Quest Abandon - Audience with the Arbiter"] = {
339940,
},
["Soul Well Credit"] = {
339941,
},
["Balance of All Things"] = {
339942,
339943,
339946,
394048,
394049,
394050,
},
["Phalynx Bite"] = {
339947,
},
["Disturb the Peace"] = {
339948,
},
["Timeworn Dreambinder"] = {
339949,
340049,
},
["Larion Treat"] = {
339950,
},
["Aerial Offensive Target Aura"] = {
339951,
},
["Metal Swipe"] = {
339954,
},
["Anima Spawn"] = {
339955,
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
["[DNT] Placeholder RTC : Kel'Thuzad Defeated"] = {
339964,
},
["Pacifying Mists"] = {
339966,
339978,
},
["Third Eye"] = {
339970,
},
["Engulfing Void"] = {
339971,
405933,
405934,
1246230,
},
["Deadly Chain"] = {
339973,
},
["Fun Guss"] = {
339976,
},
["Animatic Dash"] = {
339977,
340139,
340141,
},
["Booksmart"] = {
339979,
340020,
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
["Untempered Dedication"] = {
339987,
339990,
387814,
387815,
},
["Armistice Convo"] = {
339988,
},
["Bloodgorge Teleport"] = {
339989,
},
["Denouement Convo"] = {
339993,
},
["Choose Bastion (DNT)"] = {
339995,
},
["Despawn [DNT]"] = {
339996,
345212,
1264635,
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
["Choose Maldraxxus (DNT)"] = {
340001,
},
["Sir Reginald"] = {
340002,
},
["Balmedar's Redemption Convo"] = {
340003,
},
["Choose Ardenweald  (DNT)"] = {
340005,
},
["Vengeful Shock"] = {
340006,
340007,
},
["Choose Revendreth (DNT)"] = {
340008,
},
["Anima Bulwark"] = {
340011,
340015,
},
["Punish the Guilty"] = {
340012,
},
["Shadowlands Alt Check (DNT)"] = {
340017,
340497,
344434,
},
["Devour Sins"] = {
340019,
},
["Kel'Thuzad Defeated"] = {
340021,
},
["Dredger Butler Certification"] = {
340022,
},
["Resolute Defender"] = {
340023,
385422,
},
["Nika"] = {
340024,
},
["Wailing Grief"] = {
340026,
347751,
},
["Increased Scrutiny"] = {
340028,
},
["Royal Decree"] = {
340030,
340147,
},
["Blinded Fixation"] = {
340032,
},
["Powerful Precision"] = {
340033,
},
["Pauldrons of Imperium"] = {
340035,
},
["Volatile Stone Shell"] = {
340037,
},
["Aerial Offensive Disable Target Aura"] = {
340039,
},
["Infernal Brand"] = {
340041,
340045,
340048,
387475,
387476,
387478,
},
["Cypher of Obfuscation"] = {
340046,
340050,
},
["Stylish Parasol - WIP"] = {
340052,
},
["Frenzyband"] = {
340053,
},
["Green Parasol - WIP"] = {
340054,
},
["Purple Party Parasol - WIP"] = {
340055,
},
["Heart Piercer"] = {
340058,
},
["Lycara's Fleeting Glimpse"] = {
340059,
340060,
},
["Brooding Pool"] = {
340063,
},
["Criteria Check"] = {
340064,
},
["Tweet!"] = {
340067,
409378,
},
["Sintouched Deathwalker"] = {
340068,
},
["Belch Organs"] = {
340071,
340072,
340073,
},
["Mark of the Master Assassin"] = {
340076,
},
["Hearty Dragon Plume"] = {
340077,
},
["Tiny Toxic Blade"] = {
340078,
343474,
381800,
},
["Essence of Bloodfang"] = {
340079,
},
["Dashing Scoundrel"] = {
340081,
340426,
381797,
},
["Doomblade"] = {
340082,
381673,
},
["Zoldyck Insignia"] = {
340083,
},
["Duskwalker's Patch"] = {
340084,
},
["Greenskin's Wickers"] = {
340085,
340573,
386823,
394131,
},
["Guile Charm"] = {
340086,
340580,
},
["Concealed Blunderbuss"] = {
340088,
340587,
},
["Akaari's Soul Fragment"] = {
340090,
341111,
},
["The Rotten"] = {
340091,
341134,
382015,
394203,
},
["Starfly Trail"] = {
340093,
},
["Master Assassin's Mark"] = {
340094,
},
["Purification Conduits"] = {
340095,
340098,
},
["Dead End 1 [DNT]"] = {
340099,
},
["Collect Starfly"] = {
340101,
},
["Anima Bound"] = {
340103,
340106,
},
["Trial: Craven Corinth"] = {
340105,
},
["Trial: Splinterbark Nightmare"] = {
340108,
},
["The Necronom-i-nom"] = {
340110,
340118,
340161,
340183,
340184,
341640,
},
["Dead End 2 [DNT]"] = {
340113,
},
["Enraging Anguish"] = {
340117,
},
["Dead End 3 [DNT]"] = {
340123,
},
["Dead End 4 [DNT]"] = {
340124,
},
["Dead End 5 [DNT]"] = {
340125,
},
["Return 2 [DNT]"] = {
340126,
},
["Return 3 [DNT]"] = {
340127,
},
["Return 4 [DNT]"] = {
340128,
},
["Return 5 [DNT]"] = {
340129,
},
["[DNT] Credit: Domination Blade"] = {
340131,
},
["Summon Ghostly Contender"] = {
340132,
},
["Ornate Mirror [DNT]"] = {
340133,
},
["Windblade Whirl"] = {
340144,
},
["Belt Repair Kit"] = {
340145,
344041,
},
["Charged Attacks"] = {
340146,
340148,
},
["Skyward Leap"] = {
340149,
},
["[DNT] Waves Done Ping"] = {
340150,
},
["[DNT] Prereq: Broker Caravan"] = {
340151,
},
["Stygia Shards"] = {
340152,
},
["Regurgitated Kyrian Wings"] = {
340153,
340155,
340156,
},
["Skyward Spear"] = {
340154,
340157,
},
["Tasty Toughshroom"] = {
340158,
},
["Service In Stone"] = {
340159,
340217,
340223,
340454,
340457,
340462,
340463,
},
["Radiant Breath"] = {
340160,
340163,
340469,
},
["Savory Statshroom"] = {
340162,
},
["Collect Teachings"] = {
340164,
340181,
340187,
340195,
},
["Crystal Eruption"] = {
340165,
},
["Fungal Buoyancy"] = {
340167,
340173,
340178,
340179,
},
["Trampled!"] = {
340168,
},
["[DNT] Lich Visual"] = {
340175,
},
["Runic Bomb Explosion"] = {
340176,
},
["Eyes of the Lich"] = {
340177,
},
["Vial of Unbridled Darkness"] = {
340180,
340182,
},
["The Long Summer"] = {
340185,
},
["Prideful"] = {
340186,
340384,
340880,
342333,
},
["Pool of Radiance"] = {
340189,
340470,
},
["Exanimating Wound"] = {
340190,
},
["Rejuvenating Radiance"] = {
340191,
340471,
},
["Righteous Might"] = {
340192,
340193,
},
["Special Ingredients"] = {
340196,
340198,
340199,
},
["Maw Rattle"] = {
340197,
340201,
341617,
},
["Necrolord Hearthstone"] = {
340200,
346060,
},
["Curse of Renagal's Pact"] = {
340202,
},
["Hallowed Discernment"] = {
340203,
340212,
340214,
},
["[DNT] Broker Caravan"] = {
340205,
},
["Curse of Teramanik's Legacy"] = {
340206,
},
["Anima Flash"] = {
340207,
},
["Hide and Wait"] = {
340215,
340216,
340220,
},
["Ringing Clarity"] = {
340218,
},
["Remove Aura-Learn Special Recipes - Inscription Ardenweald"] = {
340221,
},
["Restful Soul"] = {
340222,
},
["Relentless Mauling"] = {
340224,
340226,
340228,
340236,
340240,
},
["Soul Tithe"] = {
340229,
340238,
},
["Remove Aura-Learn Special Recipes - Alchemy Revendreth"] = {
340230,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Revendreth"] = {
340231,
},
["Remove Aura-Learn Special Recipes - Cooking Revendreth"] = {
340232,
},
["Remove Aura-Learn Special Recipes - Enchanting Ardenweald"] = {
340233,
},
["Remove Aura-Learn Special Recipes - Engineering Ardenweald"] = {
340234,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Revendreth"] = {
340235,
},
["Remove Aura-Learn Special Recipes - Leatherworking Revendreth"] = {
340237,
},
["Remove Aura-Learn Special Recipes - Tailoring Revendreth"] = {
340239,
},
["Muckpool Cookpot"] = {
340241,
},
["Grant Covenant Spells (DNT)"] = {
340243,
},
["Remove Aura-Learn Special Recipes - Cooking Ardenweald"] = {
340244,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Ardenweald"] = {
340245,
},
["Remove Aura-Learn Special Recipes - Alchemy Ardenweald"] = {
340246,
},
["Remove Aura-Learn Special Recipes - Tailoring Ardenweald"] = {
340247,
},
["Remove Aura-Learn Special Recipes - Leatherworking Ardenweald"] = {
340248,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Ardenweald"] = {
340249,
},
["Remove Aura-Learn Special Recipes - Cooking Bastion"] = {
340250,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Bastion"] = {
340251,
},
["Remove Aura-Learn Special Recipes - Alchemy Bastion"] = {
340252,
},
["Remove Aura-Learn Special Recipes - Inscription Bastion"] = {
340253,
},
["Remove Aura-Learn Special Recipes - Engineering Bastion"] = {
340254,
},
["Remove Aura-Learn Special Recipes - Enchanting Bastion"] = {
340255,
},
["Remove Aura-Learn Special Recipes - Tailoring Bastion"] = {
340256,
},
["Remove Aura-Learn Special Recipes - Leatherworking Bastion"] = {
340257,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Bastion"] = {
340258,
},
["Remove Aura-Learn Special Recipes - Tailoring Maldraxxus"] = {
340259,
},
["Remove Aura-Learn Special Recipes - Leatherworking Maldraxxus"] = {
340260,
},
["Remove Aura-Learn Special Recipes - Jewelcrafting Maldraxxus"] = {
340261,
},
["Remove Aura-Learn Special Recipes - Inscription Maldraxxus"] = {
340262,
},
["Remove Aura-Learn Special Recipes - Engineering Maldraxxus"] = {
340263,
},
["Remove Aura-Learn Special Recipes - Enchanting Maldraxxus"] = {
340264,
},
["Remove Aura-Learn Special Recipes - Cooking Maldraxxus"] = {
340265,
},
["Remove Aura-Learn Special Recipes - Blacksmithing Maldraxxus"] = {
340266,
},
["Remove Aura-Learn Special Recipes - Alchemy Maldraxxus"] = {
340267,
},
["Fatal Decimation"] = {
340268,
},
["Remove Aura-Learn Special Recipes - Enchanting Revendreth"] = {
340269,
},
["Remove Aura-Learn Special Recipes - Engineering Revendreth"] = {
340270,
},
["Remove Aura-Learn Special Recipes - Inscription Revendreth"] = {
340272,
},
["Rapid Recitation"] = {
340276,
},
["Cypher of Dampening"] = {
340284,
},
["Boneguard Lt Spell Picker"] = {
340287,
},
["Manifestation of Pride"] = {
340290,
340381,
340382,
340383,
},
["Pulsing Ooze"] = {
340293,
340294,
340295,
},
["Beam Rune to Boss [DNT]"] = {
340296,
},
["Anchoring Rune Barrier"] = {
340297,
},
["Cancel anchoring rune barrier [dnt]"] = {
340298,
},
["Tongue Lashing"] = {
340300,
},
["Slime Smash"] = {
340301,
},
["Do Not Give Butler Credit [DNT]"] = {
340302,
},
["Give Butler Credit [DNT]"] = {
340303,
},
["Poisonous Secretions"] = {
340304,
},
["Initialize Butler [DNT]"] = {
340306,
},
["Deepscar's Frenzy"] = {
340308,
340309,
},
["Ardenweald Manners"] = {
340312,
},
["Catastrophic Origin"] = {
340316,
},
["Sloth Targeter"] = {
340317,
},
["Lust Targeter"] = {
340318,
},
["Greed Targeter"] = {
340319,
},
["Bastion Manners"] = {
340323,
},
["Hungering Heart"] = {
340325,
340330,
340332,
340335,
},
["Maldraxxus Manners"] = {
340326,
},
["Revendreth Manners"] = {
340327,
},
["Blackout Butler"] = {
340328,
},
["On Break"] = {
340329,
},
["Golden Avarice"] = {
340331,
340422,
340423,
},
["Shining Frenzy"] = {
340333,
},
["Bastion Manners - Visuals [DNT]"] = {
340338,
},
["Call Iron Phillip"] = {
340340,
},
["Burnblister Ooze"] = {
340341,
340342,
340343,
340345,
},
["Training for Promotion"] = {
340346,
},
["Soul Eater"] = {
340348,
363324,
363331,
368566,
415010,
454949,
454950,
},
["Duelist's Insight"] = {
340349,
},
["Access to Perdition Hold"] = {
340350,
},
["Access to the Beastwarrens"] = {
340351,
},
["Yeet Self [DNT]"] = {
340353,
},
["Remove Final Barrier [DNT]"] = {
340354,
},
["Loyal Recruit"] = {
340360,
340362,
340442,
340443,
},
["Curse of Demoltrov's Rites"] = {
340361,
},
["[DNT] Necro Dissolve Out"] = {
340368,
},
["[DNT] Necrotic Bolt"] = {
340369,
342620,
},
["Trial: Thran'tiok"] = {
340371,
},
["Bloody Tantrum"] = {
340374,
340375,
},
["[DNT] Generic - Maldraxxus Nova"] = {
340377,
},
["Necrolord's Chosen"] = {
340378,
},
["Necrolord's Command"] = {
340379,
349928,
},
["Sabriel Slash"] = {
340380,
340389,
},
["Bonecleaver"] = {
340385,
},
["Trial: Nuuminuuru"] = {
340388,
},
["Purification Fetish"] = {
340391,
340418,
},
["Heavy-Horned"] = {
340392,
},
["Distressed"] = {
340394,
457513,
},
["Summon Monster"] = {
340396,
},
["Drustform"] = {
340397,
},
["Mount Up!"] = {
340399,
442689,
442693,
442699,
442703,
442705,
442706,
464298,
464301,
468391,
},
["[DNT] Play Flute"] = {
340400,
},
["Drust Beam"] = {
340402,
},
["[DNT] Ping Rider"] = {
340406,
},
["Belligerent Boast"] = {
340407,
342466,
342489,
342494,
342495,
342595,
348097,
},
["[DNT] Ping Lunarwind"] = {
340408,
},
["Corrupted Residue"] = {
340409,
340410,
340411,
340412,
},
["Focus Empowered [DNT]"] = {
340420,
},
["[DNT] Ping Group to Cancel Fight Against Borgulla"] = {
340427,
},
["[DNT] Ping Group to Finish Fight Against Borgulla"] = {
340428,
},
["Anima Targeter"] = {
340432,
},
["Sinfall Boon"] = {
340433,
},
["Flask of Unbridled Darkness"] = {
340435,
340438,
},
["Shadowlands Complete (DNT)"] = {
340436,
},
["Cancel Bloody Thrash Meteor Visual"] = {
340437,
},
["Quest Tracker Talethi"] = {
340440,
340447,
},
["Hurl Plague Barrel"] = {
340441,
340453,
},
["Quest Tracker Xertora"] = {
340444,
},
["Censer of Suffocating Shadows"] = {
340445,
340585,
},
["Mark of Envy"] = {
340446,
},
["Tollar's Dancing Garments"] = {
340448,
},
["Form of Darkness"] = {
340451,
},
["Quest Tracker Velkein"] = {
340455,
},
["Call Toothpick"] = {
340465,
340466,
},
["Kollect Weapon"] = {
340468,
},
["[DNT] Curator's Mirror Corpse Teleport"] = {
340475,
},
["[DNT] Crypt Corpse Catcher"] = {
340476,
345377,
348039,
},
["Highly Concentrated Anima"] = {
340477,
342322,
},
["Explosive Fungistorm"] = {
340482,
},
["Allaying"] = {
340484,
345140,
},
["Allaying Crook"] = {
340485,
340486,
340491,
},
["Allayed"] = {
340488,
},
["Brazier Swap"] = {
340490,
},
["Stinger Barrage"] = {
340493,
340494,
},
["Fiery Brazier Achievement Hit"] = {
340495,
},
["Ember Blast Achievement Hit"] = {
340496,
},
["Smoldering Brazier Achievement Hit"] = {
340499,
},
["Terrifying Slam"] = {
340500,
427001,
427002,
427007,
451115,
451116,
451117,
},
["Blazing Brazier Achievement Hit"] = {
340501,
},
["Pacified Spirit"] = {
340502,
},
["Umbral Scythehorn"] = {
340503,
},
["Zerekriss"] = {
340505,
},
["Mistress's Pet"] = {
340506,
},
["Korinna's Release"] = {
340507,
},
["Test Sparkles"] = {
340510,
},
["Cancel Test Sparkles"] = {
340511,
},
["Impaling Gaze"] = {
340512,
340528,
},
["[DNT] KT Ritual Channel"] = {
340513,
},
["[DNT] Convo: Reagents Placed"] = {
340515,
},
["[DNT] Coffer Opened"] = {
340518,
},
["[DNT] KT Stab"] = {
340521,
},
["[DNT] Event: KT Ritual Fails"] = {
340522,
},
["[DNT] Event: KT Calls Guards"] = {
340523,
},
["[DNT] Necromantic Feedback"] = {
340525,
},
["Tough as Bark"] = {
340529,
},
["Smorgasbord"] = {
340530,
340535,
},
["[DNT] Play IGC: Uther 2.5D"] = {
340531,
},
["Necromantic Feedback"] = {
340532,
},
["[DNT] Kick"] = {
340536,
340537,
340538,
},
["Mystery Meat"] = {
340539,
340547,
340548,
},
["Ursine Vigor"] = {
340540,
340541,
377842,
393903,
},
["Innate Resolve"] = {
340543,
377811,
},
["Stimulate Regeneration"] = {
340544,
},
["Tireless Pursuit"] = {
340545,
340546,
377801,
393897,
},
["Unstoppable Growth"] = {
340549,
382559,
},
["Ready for Anything"] = {
340550,
},
["Unchecked Aggression"] = {
340552,
},
["Well-Honed Instincts"] = {
340553,
340555,
340556,
377847,
382912,
396425,
},
["Tormentor's Rod"] = {
340554,
340650,
},
["Collect Animacone"] = {
340557,
},
["Xy'mox Phase Transition"] = {
340558,
},
["Clotting Blood"] = {
340559,
1302517,
},
["Disturbed Dirt"] = {
340561,
442412,
},
["Diabolic Bloodstone"] = {
340562,
340563,
},
["Gieger Smash"] = {
340567,
},
["Borgulla's Fury"] = {
340568,
},
["Suffocating Shadows"] = {
340571,
1246589,
1246735,
},
["Activate Object - CustomSpell01"] = {
340572,
},
["Activate Object - CustomSpell04"] = {
340574,
345942,
345943,
345944,
345945,
345946,
},
["Activate Object - CustomSpell05"] = {
340575,
},
["Activate Object - CustomSpell06"] = {
340576,
},
["Activate Object - CustomSpell07"] = {
340577,
},
["Contaminated Pollen"] = {
340578,
340579,
},
["Tormentous Crash"] = {
340581,
},
["Shallow Insight"] = {
340582,
},
["Moderate Insight"] = {
340583,
},
["Deep Insight"] = {
340584,
},
["Torment Soul"] = {
340586,
345024,
345025,
346990,
},
["Bewitching Eye"] = {
340590,
},
["Cleansing Tone"] = {
340592,
},
["Bewildering Slam"] = {
340593,
},
["Wretched Belch"] = {
340594,
340596,
},
["[DNT] Launch Quests: Jailbreak"] = {
340595,
340598,
},
["Dancing in the Shadows"] = {
340597,
},
["Soul Shade Heatlh Check"] = {
340599,
},
["Finality: Rupture"] = {
340601,
385951,
},
["Finality: Black Powder"] = {
340603,
385948,
},
["Pierced Soul Ghost Visual"] = {
340604,
},
["Collect Anima Cache"] = {
340606,
},
["Savage Combatant"] = {
340609,
340613,
},
["Expel Gas"] = {
340611,
340625,
},
["Formation 1 Correct"] = {
340615,
},
["Flash of Clarity"] = {
340616,
392220,
1272262,
},
["Devour Lesser Soul"] = {
340617,
},
["Dressing"] = {
340618,
},
["Floral Recycling"] = {
340621,
},
["Quest Tracker Rattlebag"] = {
340624,
},
["Rotting"] = {
340630,
388260,
},
["Formation 2 Correct"] = {
340632,
},
["Fetid Pool"] = {
340638,
},
["Fetid"] = {
340640,
340645,
340654,
},
["Death Blow"] = {
340642,
342924,
},
["Wild Flail of Tollar"] = {
340643,
340644,
340651,
340653,
},
["Cracked Stone"] = {
340646,
340647,
},
["[DNT] Teleport: KT's Cell"] = {
340652,
},
["Carrying Anima Canister"] = {
340656,
},
["Anima Charge [DNT]"] = {
340657,
},
["Inflation Cypher"] = {
340660,
340661,
340667,
340669,
},
["Deadly Bargain"] = {
340662,
340670,
},
["[DNT] Summon Balmedar"] = {
340664,
340665,
},
["Turn In Rare Tokens"] = {
340671,
},
["Globule of Cloying Darkness"] = {
340672,
340673,
},
["Tollar's Hidden Flask of Fortification"] = {
340676,
340677,
},
["Steward's Gratitude"] = {
340680,
},
["Externalize Rage"] = {
340681,
340689,
340695,
340704,
340713,
},
["[DNT] Summon Sapphrion"] = {
340684,
},
["Gloom Veil"] = {
340685,
340687,
341719,
341720,
},
["Incessant Hunter"] = {
340686,
340688,
},
["Chilled Air"] = {
340690,
},
["Externalized Rage"] = {
340693,
},
["Sudden Ambush"] = {
340694,
340698,
384667,
1244483,
},
["Covenant Choice Personal Phase"] = {
340699,
},
["Carnivorous Instinct"] = {
340705,
390902,
},
["Precise Alignment"] = {
340706,
},
["Fury of the Skies"] = {
340708,
384656,
},
["Examine Scrap"] = {
340709,
},
["Char"] = {
340710,
},
["Kill Credit - Broker Corpse"] = {
340711,
},
["Twisted Upheaval"] = {
340712,
342496,
342525,
},
["Lend Me a Hand"] = {
340714,
},
["Formation 3 Correct"] = {
340715,
},
["Carpal"] = {
340717,
},
["Umbral Intensity"] = {
340719,
383195,
},
["Stellar Inspiration"] = {
340720,
383194,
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
["Whimsy Eruption"] = {
340724,
},
["Engorged Limb"] = {
340725,
},
["Frenzy of the Baroness"] = {
340727,
},
["Fatal Grasp"] = {
340728,
1256204,
1256210,
},
["Macabre Dance Bomb"] = {
340729,
340730,
},
["Rainbow Rush"] = {
340733,
340734,
340736,
},
["Duplicitous Images"] = {
340737,
340738,
},
["Dark Toxin"] = {
340739,
342904,
},
["Chromie Time Kick (DNT)"] = {
340741,
},
["Sands of Desperation"] = {
340742,
340744,
},
["Jimi"] = {
340743,
},
["Oddly Intangible Key"] = {
340745,
340747,
347967,
},
["Treacherous Toxin"] = {
340746,
},
["Dark Core"] = {
340749,
},
["Carry Leaves"] = {
340752,
},
["Chromie Time Kick"] = {
340753,
},
["[DNT] Summon Sapphiron"] = {
340754,
},
["Prosthetic Grabber"] = {
340755,
},
["Chromie Time Port, Stormwind (DNT)"] = {
340765,
},
["Death's Cloak"] = {
340766,
},
["Chromie's Teleportation Scroll"] = {
340767,
341154,
341159,
341251,
341259,
341265,
},
["[DNT] Take Staff"] = {
340771,
340780,
},
["Tollar's Willful Blinder"] = {
340774,
},
["Near Training Gem"] = {
340776,
},
["Ice Emerge"] = {
340778,
},
["[DNT] Hold Staff"] = {
340779,
},
["[DNT] Overpower"] = {
340782,
},
["Portal to Domination's Apex"] = {
340785,
340829,
},
["[DNT] Send Event - Borgulla"] = {
340790,
},
["[DNT] Fight Borgulla - Cover Spell"] = {
340791,
},
["Ping Spawner"] = {
340792,
},
["Dreadflame Volley"] = {
340799,
342561,
},
["Icy Rumble"] = {
340800,
},
["Huddled Carvings"] = {
340801,
340804,
340830,
347972,
347973,
347974,
},
["Seismic Shift"] = {
340803,
340817,
341087,
342437,
},
["[DNT] Credit: Kel'Thuzad"] = {
340813,
},
["Forceful Roar"] = {
340816,
1255385,
},
["Huddled in the Darkness"] = {
340823,
},
["Soul Singe"] = {
340824,
340842,
},
["Simple Tome of Bone-Binding"] = {
340825,
},
["How to School Your Serpent"] = {
340826,
},
["[DNT] Send Event - Gutter"] = {
340833,
},
["[DNT] Fight Gutter - Cover Spell"] = {
340834,
},
["Unbridled Darkness"] = {
340836,
},
["Call Guillotine"] = {
340839,
},
["Portal from Domination's Apex"] = {
340840,
},
["Call Naxx"] = {
340841,
},
["Abrasive Coating"] = {
340844,
340846,
},
["Stygic Grapnel"] = {
340845,
340853,
340868,
},
["Harvester of Shadows"] = {
340850,
340855,
340856,
340861,
},
["Unwelcome Guest"] = {
340857,
},
["Pantsed!"] = {
340858,
},
["Ready to Open [DNT]"] = {
340863,
},
["Forsworn Word: Shield"] = {
340867,
340885,
},
["Grim Bindings"] = {
340869,
340871,
},
["Bursting With Pride"] = {
340873,
342332,
},
["Dread Pulse"] = {
340875,
1258798,
1258802,
},
["Echoing Call"] = {
340876,
},
["[DNT] Test Sound Anima Ardenweald"] = {
340878,
},
["Gaseous Slap"] = {
340879,
},
["Illusion: Hunt's Favor"] = {
340881,
},
["Call Gas Bag"] = {
340882,
},
["Summon the Fallen"] = {
340883,
340884,
340887,
},
["[DNT] Ping Pox"] = {
340886,
340889,
341088,
},
["Joy of Flight"] = {
340890,
348644,
348646,
348647,
348654,
348655,
348656,
},
["Open Chamber Door [DNT]"] = {
340916,
},
["Formless Executioner"] = {
340928,
340969,
},
["Mischievous Blast"] = {
340975,
357399,
},
["Professions - Reuse"] = {
341000,
},
["Exoneration"] = {
341067,
341078,
341079,
342504,
342507,
342508,
},
["Force Door (DNT)"] = {
341077,
},
["Incindiary Mawrat"] = {
341081,
},
["Incendiary Mawrat"] = {
341082,
},
["Empowering Gas"] = {
341083,
},
["Swarm Host"] = {
341095,
},
["Construct Enhancement"] = {
341096,
},
["Animaflow Stabilizer"] = {
341097,
341284,
},
["Death's Deliverance"] = {
341098,
341100,
},
["Sharpen Hands"] = {
341099,
},
["Fractured Boulder"] = {
341102,
341483,
},
["Deathbolt Volley"] = {
341104,
},
["Total Eclipse"] = {
341106,
1240206,
1255743,
1260261,
1260599,
1260778,
1261871,
1270125,
1285562,
1285563,
},
["Astral Charge"] = {
341107,
},
["[DNT] Dragged"] = {
341112,
341119,
341121,
},
["[DNT] Summon Corpse"] = {
341113,
341123,
},
["Hardy"] = {
341114,
341115,
},
["Cosmic Shower"] = {
341116,
341120,
341122,
341126,
},
["Fleethoof"] = {
341117,
},
["Bone Cutter"] = {
341127,
},
["Sympathetic Loss"] = {
341128,
},
["Bound in Service"] = {
341129,
},
["Anima Attunement"] = {
341132,
341135,
341186,
341253,
},
["Writhing Shadow-Tendrils"] = {
341137,
341138,
341140,
},
["Ping Mushroom"] = {
341139,
341156,
341157,
},
["Compost Aura"] = {
341141,
},
["Overwhelming Anima"] = {
341142,
341209,
341262,
},
["Tortured Blast"] = {
341143,
352248,
},
["Fungal Maturation"] = {
341144,
},
["Keen Empowerment"] = {
341145,
},
["Sin Bolt Volley"] = {
341146,
},
["Summon Loose Anima"] = {
341148,
341149,
341216,
341221,
341287,
341288,
},
["Gorm Emerge"] = {
341152,
},
["Stygic Magma"] = {
341155,
341173,
343146,
},
["Carry Mirror Prism"] = {
341158,
},
["Kalisthene's Challenge"] = {
341162,
341348,
},
["Collecting Spores"] = {
341164,
},
["Mental Agility"] = {
341167,
},
["Discarded Grimoire"] = {
341169,
},
["[DNT] Acolyte Disguise: Base"] = {
341171,
},
["Collect Spore Sample"] = {
341172,
},
["Acolyte's Guise"] = {
341175,
},
["Void Frenzy"] = {
341176,
341177,
469968,
1245952,
},
["Ability Callout: Infectious Rain"] = {
341180,
},
["Call The Professor"] = {
341181,
},
["Mushroom Fed"] = {
341182,
},
["Death's End"] = {
341184,
},
["Soul Remnants"] = {
341191,
},
["Boss 04 Trash Room Cleared"] = {
341195,
341201,
},
["Battlefield Resourcefulness"] = {
341203,
341204,
},
["Scouting Map - Kyrian Choice Complete"] = {
341210,
},
["Mawsworn Crossbow"] = {
341212,
341220,
},
["Summon Loyal Gargon"] = {
341218,
},
["Scouting Map - Ardenweald Choice Complete"] = {
341224,
},
["Scouting Map - Maldraxxus Choice Complete"] = {
341225,
},
["Scouting Map - Revendreth Choice Complete"] = {
341227,
},
["Nidore Ocularis"] = {
341228,
},
["Place Antlers"] = {
341229,
},
["Brimming With Experience"] = {
341235,
},
["Sight Beyond Scent"] = {
341236,
},
["Taskmaster's Trove"] = {
341237,
348233,
},
["Acolyte Disguise"] = {
341238,
341243,
341244,
341326,
341327,
341328,
341329,
341332,
341333,
341921,
341924,
},
["Improved Voidform"] = {
341240,
},
["Kael'thas Dummy Data"] = {
341241,
},
["Chamberlain's Chorus"] = {
341245,
},
["Stinging Strike"] = {
341246,
},
["Chromie Quest Launch (DNT)"] = {
341247,
344596,
347004,
},
["Maximizing Rests"] = {
341248,
341381,
},
["Gruesome Rage"] = {
341250,
},
["Remove Aura (DNT)"] = {
341252,
348235,
},
["Shadeweaver Incantation"] = {
341267,
341290,
},
["Clear Chromie Time + Scroll (DNT)"] = {
341270,
},
["Sudden Fractures"] = {
341272,
},
["Unfurling Darkness"] = {
341273,
341282,
341291,
},
["Illusion: Undying Spirit"] = {
341276,
},
["Born Anew"] = {
341280,
341448,
},
["[DNT] Otherside Broker Boss Achievement Visuals"] = {
341281,
},
["Cosmetic - Chef's Hat visual for Dredgers"] = {
341283,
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
["Flash of Brilliance"] = {
341296,
},
["Torghast Lurker"] = {
341298,
},
["Mastercrafted Gamesman's Snare"] = {
341300,
341304,
341351,
341352,
341520,
341521,
341522,
},
["Lavender Nibbler"] = {
341301,
},
["Will of Remornia"] = {
341302,
},
["Fractured Debris"] = {
341305,
341306,
341307,
},
["Septic Shock"] = {
341309,
},
["Lashing Scars"] = {
341310,
},
["Recuperator"] = {
341312,
378996,
},
["Move to Winter Queen"] = {
341314,
},
["Cancel Move (DNT)"] = {
341315,
},
["Sun Fury"] = {
341316,
},
["Fleeting Spirit"] = {
341318,
},
["[DNT]Primus Rock Visual"] = {
341319,
},
["Energize Anima Seed"] = {
341320,
},
["Summon Anima Collector Stalker"] = {
341321,
},
["Tree Upgrade Stage 1 (DNT)"] = {
341322,
},
["Repelling Shot"] = {
341323,
341346,
},
["Uncontrolled Darkness"] = {
341324,
341375,
343174,
},
["Controlled Destruction"] = {
341325,
383669,
453268,
},
["Anima Count"] = {
341343,
},
["Withering Ground"] = {
341344,
},
["[DNT] Throw Spear"] = {
341345,
341568,
341573,
341574,
341575,
341577,
},
["Anima Cage Close"] = {
341347,
},
["Deadly Tandem"] = {
341350,
},
["Unholy Infusion"] = {
341358,
341456,
},
["Soulseeker"] = {
341359,
341455,
341486,
341487,
},
["River of Torment"] = {
341360,
341454,
341526,
341528,
},
["Frozen Flame"] = {
341362,
341452,
341511,
341512,
341513,
341514,
},
["Ward of the Archlich"] = {
341365,
},
["Hollow Grasp"] = {
341366,
341371,
341372,
341636,
358827,
},
["Dictate Cosmetic Behavior"] = {
341368,
},
["Reflective Shell"] = {
341369,
},
["Darkness Rising"] = {
341370,
},
["Darkness Fading"] = {
341373,
},
["Damnation"] = {
341374,
355456,
355458,
356381,
},
["Play RTC: Hand of Courage Death"] = {
341377,
},
["Deep Allegiance"] = {
341378,
},
["Eternal Reprisal"] = {
341379,
341665,
},
["Warding Field"] = {
341382,
341384,
341525,
341527,
348547,
},
["Endless Thirst"] = {
341383,
},
["[DNT] Reset Acolyte Disguise"] = {
341386,
},
["Searing Censure"] = {
341391,
341419,
341426,
341731,
341732,
341733,
},
["Spherical Redirection"] = {
341393,
341395,
341396,
341397,
},
["Update Player Phase/Auras After 5 Sec"] = {
341394,
},
["Judge Penitence"] = {
341402,
341411,
},
["Lifting Carefully"] = {
341403,
},
["Orbital Explosion"] = {
341404,
341405,
341406,
},
["Hurl Plague Bomb"] = {
341407,
},
["Follower: Secutor Mevix"] = {
341412,
},
["Follower: Gunn Gorgebone"] = {
341413,
},
["Follower: Rencissa the Dynamo"] = {
341414,
},
["Follower: Khaliiq"] = {
341415,
},
["Vulgar Ally"] = {
341416,
341422,
},
["Follower: Plaguey"] = {
341417,
},
["Follower: Rathan"] = {
341418,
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
["Renting"] = {
341425,
},
["Amethystine Dye"] = {
341428,
},
["Activate Forge of Bonds"] = {
341431,
},
["Blazing Fire"] = {
341433,
341578,
341579,
341589,
},
["Ground Effect"] = {
341434,
},
["Attack2HL (Target Reacts - Randomized)"] = {
341437,
},
["EOTJ Rare Trigger"] = {
341439,
348091,
},
["Conflux of Elements"] = {
341446,
},
["Evolved Swarm"] = {
341447,
},
["Front of the Pack"] = {
341450,
377835,
},
["Born of the Wilds"] = {
341451,
},
["9.0 Pre-Launch Maw Affix"] = {
341462,
},
["Ready to Hurl"] = {
341464,
},
["Hurl Me High!"] = {
341465,
},
["Hurl Me Low!"] = {
341466,
},
["Hurl Me Left!"] = {
341467,
},
["Hurl Me Right!"] = {
341468,
},
["Enchanted Parasol"] = {
341469,
},
["Hurling Through the Air"] = {
341470,
},
["Anima Collected [DNT]"] = {
341476,
},
["Adjust World State: Bonus Happiness - ALL GUESTS (JDA)"] = {
341477,
},
["Shattering Shrapnel"] = {
341480,
341481,
},
["Fractured Impact"] = {
341482,
341484,
},
["Bloodlight"] = {
341489,
343306,
343384,
344234,
344235,
346301,
},
["The Blood Lantern"] = {
341490,
341684,
341690,
343303,
344124,
344126,
345307,
},
["Shadowy Apparitions"] = {
341491,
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
["Construct Ensemble: Stitched Authority of Maldraxxus"] = {
341498,
},
["Ensemble: Stitched Alacrity of Maldraxxus"] = {
341499,
},
["Construct Ensemble: Stitched Alacrity of Maldraxxus"] = {
341500,
},
["Ensemble: Stitched Guile of Maldraxxus"] = {
341501,
},
["Construct Ensemble: Stitched Guile of Maldraxxus"] = {
341502,
},
["Ensemble: Stitched Rationale of Maldraxxus"] = {
341503,
},
["Construct Ensemble: Stitched Rationale of Maldraxxus"] = {
341504,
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
["Cloaked in Shadows"] = {
341529,
341530,
382515,
386165,
},
["Quick Decisions"] = {
341531,
382503,
},
["Fade to Nothing"] = {
341532,
341533,
382514,
386237,
},
["Rushed Setup"] = {
341534,
378803,
},
["Prepared for All"] = {
341535,
},
["Poisoned Katar"] = {
341536,
},
["Well-Placed Steel"] = {
341537,
},
["Maim, Mangle"] = {
341538,
},
["Lethal Poisons"] = {
341539,
},
["Triple Threat"] = {
341540,
1214935,
},
["Count the Odds"] = {
341546,
},
["Deeper Daggers"] = {
341549,
341550,
382517,
383405,
},
["Stoneborn Bombardment"] = {
341555,
341558,
341561,
341563,
353233,
},
["Planned Execution"] = {
341556,
382508,
},
["Stiletto Staccato"] = {
341559,
382509,
},
["Perforated Veins"] = {
341567,
341572,
382518,
394254,
426602,
},
["[DNT] Attack Player"] = {
341570,
},
["Howling Soulcore"] = {
341576,
},
["Wailing Blast"] = {
341580,
},
["Footstep"] = {
341581,
},
["Experimental Blightspreader"] = {
341582,
341588,
341613,
},
["Eye of the Jailer Death Penalty"] = {
341584,
},
["Borrowing Experimental Blightspreader"] = {
341585,
},
["Experimental Fluid"] = {
341591,
},
["[DNT] Reset Scenario and Teleport"] = {
341594,
345762,
1222891,
},
["Scream of Pain"] = {
341596,
397892,
},
["Illusion: Unbreakable Resolve"] = {
341598,
},
["Chorus of Dead Souls"] = {
341602,
341645,
341646,
348979,
},
["[DNT] Perfect Strike"] = {
341603,
},
["[DNT] Perfect Sweep"] = {
341604,
},
["[DNT] Perfect Parry"] = {
341605,
355859,
},
["[DNT] Kill Credit: Perfect"] = {
341606,
355846,
},
["Veil-Piercing Sight"] = {
341607,
},
["[DNT] Kill Credit: Miss"] = {
341609,
355847,
},
["Adrestes Summoned Beacon (DNT)"] = {
341610,
},
["Return to Existence"] = {
341614,
},
["Boost Experience - BfA / Shadowlands - Gryphon Teleport"] = {
341618,
},
["Expose Cognition"] = {
341623,
},
["The Countess's Parasol"] = {
341624,
},
["Expose Heart"] = {
341625,
},
["Despawn Soul"] = {
341626,
341633,
344948,
},
["Apply Experimental Fluid"] = {
341627,
341628,
},
["Parasol Fall"] = {
341630,
341677,
341680,
431962,
431995,
431999,
432002,
},
["Kill Credit: Focus Placed"] = {
341631,
},
["Experimental Overload"] = {
341632,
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
["[DNT] Reset Buffs"] = {
341642,
},
["[DNT] Summon Carcaeus"] = {
341644,
341647,
},
["Emeni's Ambulatory Flesh"] = {
341650,
},
["Let's Play Catch!"] = {
341657,
341702,
},
["One Piece of Many"] = {
341658,
341700,
},
["[DNT] Sword and Shield Visual"] = {
341660,
},
["Grateful Grubs"] = {
341664,
},
["Grub Splatter"] = {
341666,
341668,
},
["Credit - Offered Invite to Paragon [DNT]"] = {
341667,
},
["Plummet [DNT]"] = {
341669,
341676,
341679,
431982,
},
["Infuse Catalyst Seed"] = {
341670,
},
["Armored Thrash"] = {
341672,
},
["Miniaturized Phylactery"] = {
341673,
341674,
},
["Stygic Swipe"] = {
341675,
},
["Stylish Black Parasol"] = {
341678,
},
["Anima Devour"] = {
341681,
341683,
341711,
},
["Weathered Purple Parasol"] = {
341682,
},
["Summon Lantern"] = {
341686,
341687,
},
["Tossable Head"] = {
341698,
342782,
},
["[DNT] Item Clean Up"] = {
341699,
},
["Blinded By the Light"] = {
341701,
345263,
},
["Echoing Amplifier"] = {
341710,
},
["Despawn FX"] = {
341712,
},
["Screaming Statuettes"] = {
341721,
},
["Rage of the Frozen Champion"] = {
341724,
341725,
377076,
377077,
},
["Soothe Soul"] = {
341726,
350067,
},
["Restore Stone"] = {
341735,
},
["Reset Tracking Quests"] = {
341736,
348122,
},
["Aural Fracture"] = {
341737,
341738,
},
["Improbably Shifting Orb"] = {
341745,
},
["Rooted in Anima"] = {
341746,
},
["Overwhelming Misery"] = {
341747,
},
["[DNT] Driver Immunities"] = {
341748,
},
["Violent Draw"] = {
341751,
341752,
341759,
},
["Dangling Soulcatcher"] = {
341753,
341754,
341756,
},
["Gooey!"] = {
341757,
},
["[DNT] Cancel Ritual"] = {
341758,
},
["Shifting Sustenance"] = {
341762,
341763,
},
["Volatile Orb"] = {
341764,
341768,
},
["Warstitched Darkhound"] = {
341766,
},
["Accursed"] = {
341767,
341770,
},
["Grave Spike"] = {
341771,
},
["Ancient Message"] = {
341773,
},
["Highwind Darkmane"] = {
341776,
},
["Incorporeal Weave"] = {
341780,
341783,
},
["Plaguepiercer"] = {
341785,
341786,
},
["Portal from Thros"] = {
341789,
},
["Call Plagueling"] = {
341790,
},
["[DNT] Credit: Ritual Completed"] = {
341791,
},
["Key Aura"] = {
341794,
},
["Plagueling"] = {
341797,
},
["Brand of Instability"] = {
341798,
341799,
},
["Stygic Pool"] = {
341803,
341809,
341812,
346818,
},
["Measured Contemplation"] = {
341804,
341824,
343290,
},
["Twisted Idol"] = {
341805,
},
["Contorted Hourglass"] = {
341813,
341814,
},
["Aegis of Lost Souls"] = {
341817,
341818,
},
["Open Soul Cage"] = {
341819,
},
["Putrid Geist"] = {
341825,
},
["Stygic  Bolt"] = {
341828,
},
["Stygic Call"] = {
341830,
341831,
341832,
341846,
341847,
341848,
},
["Success [DNT]"] = {
341834,
456756,
1231337,
1231652,
1231678,
},
["Staff of the Primus"] = {
341836,
},
["Glory of Bastion"] = {
341837,
341838,
},
["Tame"] = {
341841,
},
["Illusion: Transcendent Soul"] = {
341842,
},
["Harvest Seeds"] = {
341845,
},
["Illusion: Wild Soul"] = {
341849,
},
["Shadowfrost Breath"] = {
341856,
341858,
},
["Frozen Sweep"] = {
341871,
341872,
},
["Chilled Spittle"] = {
341883,
},
["Enrage Conversation"] = {
341888,
},
["Unholy Fervor"] = {
341902,
341910,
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
["Bomblete"] = {
341915,
341916,
341950,
},
["[DNT] Spear Override"] = {
341917,
},
["Training Weaponry"] = {
341925,
},
["[DNT] Sword and Board Override"] = {
341934,
},
["[DNT] Perfect Attack"] = {
341938,
342006,
},
["[DNT] Perfect Block"] = {
341940,
},
["[DNT] Perfect Bash"] = {
341943,
},
["[DNT] Bash Cover"] = {
341944,
},
["Essence Siphoner"] = {
341951,
341953,
},
["Create Key"] = {
341952,
},
["The Spectral Hands of Arcadne"] = {
341954,
341955,
},
["Crowd Noise"] = {
341956,
},
["Summoning Emeni"] = {
341961,
},
["Forced Contrition"] = {
341962,
341970,
341972,
341986,
341989,
342039,
342043,
342044,
},
["Summon Emeni [DNT]"] = {
341963,
},
["Growth Complete"] = {
341965,
},
["BUG - Large Aura Icons flag doesn't affect target frames"] = {
341967,
},
["Heartstealer"] = {
341968,
},
["Withering Discharge"] = {
341969,
},
["Night Courtier's Bulb"] = {
341971,
},
["Soulburst Charm"] = {
341973,
341976,
341978,
},
["Small Abom Caster Cosmetics"] = {
341974,
346223,
},
["Empower Area (Induction) [DNT]"] = {
341975,
},
["Icecrown Effort"] = {
341980,
},
["Continued Effort"] = {
341981,
},
["(DNT) Kindred Spirits"] = {
341982,
},
["Swearing Oath [DNT]"] = {
341984,
},
["Training Garb"] = {
341985,
},
["Forgelite Hammer"] = {
341987,
342042,
343068,
343410,
},
["Necrotic Axe"] = {
341994,
},
["Night Courtier's Pack"] = {
341996,
},
["Renewed Faith"] = {
341997,
},
["[DNT] Credit: Anima Siphoned (Medium)"] = {
341998,
},
["[DNT] Credit: Anima Siphoned (Large)"] = {
341999,
},
["Cosmetic - Cat Boots"] = {
342003,
},
["[DNT] Unarmed Override"] = {
342004,
},
["[DNT] Expecting Attack"] = {
342007,
},
["Arcadne's Feasting Mark"] = {
342008,
342024,
},
["[DNT] Perfect Kick"] = {
342009,
},
["Torrent of Daggers"] = {
342010,
342014,
342020,
342140,
},
["[DNT] Expecting Kick"] = {
342011,
},
["[DNT] Perfect Dodge"] = {
342012,
},
["[DNT] Dodge Cover"] = {
342013,
},
["Loyal Stoneborn"] = {
342021,
342165,
342171,
348444,
},
["Arcadne's Ritual Mask"] = {
342023,
342025,
},
["Rancid Organ"] = {
342028,
342031,
},
["Sp-eye-glass"] = {
342032,
342035,
},
["Emeni's Slaycation"] = {
342033,
342087,
},
["Tormentous Thrust"] = {
342038,
},
["Restoring Memory"] = {
342040,
367716,
},
["Necropolis Overview Cutscene (DNT)"] = {
342041,
},
["Baneful Blade"] = {
342045,
342046,
342047,
342136,
342138,
},
["Well Trained"] = {
342051,
},
["Mawsworn Carapace"] = {
342057,
365594,
},
["Soulbind's Boon"] = {
342059,
},
["Making Art"] = {
342062,
},
["[DNT] Blood Gain"] = {
342063,
},
["Take Pigment (DNT)"] = {
342064,
},
["Bouncing Spores"] = {
342070,
342099,
342105,
},
["Echolocation"] = {
342074,
342075,
342077,
342731,
373545,
373547,
409769,
412480,
412550,
412554,
},
["Crossed a Name off the List"] = {
342085,
},
["Snow Patch"] = {
342086,
1236194,
1236412,
1236427,
},
["Call Packmate"] = {
342100,
},
["Follower: Molako"] = {
342101,
},
["Follower: Ispiron"] = {
342102,
},
["Follower: Hala"] = {
342104,
},
["Slaycation Done [DNT]"] = {
342108,
},
["Remove TBYB Auras"] = {
342111,
},
["Barrier Target - Sound Only"] = {
342117,
344638,
345114,
345975,
346540,
347777,
347852,
369020,
1286064,
},
["Venthyr Sinstone"] = {
342122,
},
["[DNT] Kyrian Ready Omni"] = {
342123,
},
["Brutal Leap"] = {
342124,
342125,
342126,
},
["[DNT] Jail Backup"] = {
342128,
342129,
},
["Ping Defiled Engineer"] = {
342131,
},
["Rain of Wisdom"] = {
342141,
342143,
342148,
342150,
},
["Fickle"] = {
342146,
},
["Free Transmog [DNT]"] = {
342151,
},
["Lead by Example"] = {
342156,
342181,
},
["Colossal Core"] = {
342158,
},
["Kill Credit: Charge the Core"] = {
342161,
},
["Take Core"] = {
342169,
},
["[DNT] Carry Core"] = {
342170,
356063,
},
["Embody the Construct"] = {
342174,
342179,
342183,
},
["Reeking Blast"] = {
342182,
342184,
342185,
342186,
},
["Insert Core"] = {
342188,
},
["Stoneborn Boon"] = {
342189,
},
["[DNT] Ping Colossus"] = {
342192,
},
["The Button"] = {
342193,
},
["Houndmaster's Keys"] = {
342195,
342220,
},
["[DNT] Balmedar's Portal"] = {
342197,
},
["[DNT] Summon Portal"] = {
342198,
413266,
},
["[DNT] Ping: Balmedar Open Portal"] = {
342201,
},
["Soulfused Dissolve"] = {
342203,
},
["[DNT] Balmedar Cast Directed"] = {
342206,
},
["[DNT] Fade from White"] = {
342208,
},
["Set Falir Tracking Quest"] = {
342211,
},
["Set Up Falir"] = {
342212,
},
["[DNT] Teleport: Seat of the Priumus"] = {
342213,
},
["Glenzu Original (DNT)"] = {
342214,
},
["[DNT] Force Demon Creator to Fade"] = {
342215,
351495,
},
["Extra Gooey Gorm Gunk"] = {
342216,
342224,
},
["Fallen Prince's Welcome"] = {
342217,
},
["Relax!"] = {
342223,
},
["Trigger Falir Quest"] = {
342226,
},
["TEST - Runecarving (DNT)"] = {
342230,
},
["Arcane Echo"] = {
342231,
342232,
464515,
1228220,
1293543,
},
["Challenging to a Duel"] = {
342236,
},
["Recruit Tryouts"] = {
342237,
},
["Ice Strike"] = {
342240,
384357,
466467,
466469,
470194,
},
["Master of Time"] = {
342249,
},
["Wicked Slaughter"] = {
342253,
342254,
},
["Call Shadow Forces"] = {
342256,
342257,
342258,
342259,
342260,
},
["ReverseCast: Duel (JDA)"] = {
342263,
},
["Fiery Veins"] = {
342266,
},
["[DNT] Kill Credit: Steward"] = {
342267,
},
["Run Without Tiring"] = {
342270,
342309,
},
["Sun King's Pride"] = {
342272,
342273,
},
["Gratitude of the Liberated"] = {
342276,
},
["Toss Nectar"] = {
342279,
},
["Replicating Anima"] = {
342282,
},
["Sun King's Greed"] = {
342283,
342307,
},
["Necrotic Control"] = {
342284,
342301,
},
["Extract Stygia"] = {
342285,
347666,
347667,
347669,
},
["Lesser Sins and Suffering"] = {
342287,
},
["Greater Sins and Suffering"] = {
342290,
},
["Cancel Phase Shift and Despawn [DNT]"] = {
342291,
},
["Maw Rift"] = {
342292,
},
["Fiery Pulse"] = {
342294,
},
["Small Cloud Puff"] = {
342296,
},
["Broker Curator Phase 1 Spell Rotator"] = {
342297,
},
["Steward Mechanic"] = {
342298,
352323,
},
["Give Net"] = {
342299,
},
["Closing Portal"] = {
342311,
418521,
},
["Eternal Insight"] = {
342314,
342315,
342316,
},
["Tachyon Jump"] = {
342317,
348275,
348279,
361034,
363125,
366941,
},
["Sun King's Lust"] = {
342318,
},
["Lust"] = {
342319,
},
["Lightly Concentrated Anima"] = {
342320,
},
["Legendary Crafting - Teach Recipes - Blacksmithing (DNT)"] = {
342323,
},
["Legendary Crafting - Teach Recipes - Jewelcrafting (DNT)"] = {
342324,
},
["Legendary Crafting - Teach Recipes - Leatherworking (DNT)"] = {
342325,
},
["Legendary Crafting - Teach Recipes - Tailoring (DNT)"] = {
342327,
},
["Change Accessory"] = {
342329,
},
["Heartless Absorb"] = {
342331,
},
["Ascended Skymane"] = {
342335,
},
["Foraging for Fungus"] = {
342337,
},
["Wormhole Trap"] = {
342338,
342339,
342340,
},
["Wormhole Sickness"] = {
342341,
},
["Venomling"] = {
342350,
},
["Chelicera's Song"] = {
342351,
342352,
342353,
},
["Take to the Skies"] = {
342361,
342369,
377920,
396737,
441514,
},
["Fleeting Spirit Movement Speed Increase"] = {
342363,
342364,
},
["Wormhole A Lockout Aura"] = {
342367,
},
["Wormhole B Lockout Aura"] = {
342368,
},
["Fae Concentration"] = {
342371,
},
["Fae Tendrils"] = {
342372,
342373,
},
["Lingering Torments"] = {
342374,
},
["Maliced Rumination"] = {
342376,
},
["Broker Curator Phase 2 Spell Rotator"] = {
342379,
},
["Broker Curator Phase 3 Spell Rotator"] = {
342380,
},
["Mythic Seeds of Extinction"] = {
342381,
},
["Necromight Infusion"] = {
342382,
342384,
},
["Mythic Crystal of Phantasms Ping"] = {
342383,
},
["Mythic Root of Extinction Ping"] = {
342385,
},
["Slime Splash"] = {
342386,
},
["Baroness' Lost Plagueloop"] = {
342387,
},
["Mythic Edge of Annihilation Ping"] = {
342388,
},
["Riding Vehicle 2"] = {
342389,
},
["Maldo's Soul Exploder"] = {
342390,
},
["Culling Cleave"] = {
342391,
},
["Challenging Stomp"] = {
342392,
342393,
},
["Pixie Dust"] = {
342397,
342398,
373573,
},
["Fae-bliss Lantern"] = {
342399,
},
["Fearsome Flight"] = {
342400,
342401,
342403,
342407,
342408,
342545,
},
["Divine Faerie"] = {
342402,
},
["Victorious Roar"] = {
342404,
},
["Dreamspun Mushrooms"] = {
342409,
},
["Mindmancer Handgloves"] = {
342411,
},
["Earworm"] = {
342412,
},
["Cracked Mindscreecher"] = {
342413,
342414,
},
["Talbadar's Stratagem"] = {
342415,
342416,
},
["Engineering Pack"] = {
342418,
},
["Chain Them!"] = {
342419,
342420,
346955,
},
["Operational Instructions"] = {
342421,
},
["Abomination - Visual - Prop - Operational Instructions"] = {
342422,
},
["Bladedancer's Armor"] = {
342423,
342426,
},
["Splash of Anima-Charged Wind"] = {
342427,
342428,
},
["Abomination - Visual - Prop - Flower Crown"] = {
342431,
},
["Lingering Sunmote"] = {
342432,
342433,
342434,
},
["Sun's Embrace"] = {
342435,
344412,
},
["Summon Soot (DNT)"] = {
342436,
},
["Bulging Brew"] = {
342444,
},
["Corrosive Carbonation"] = {
342445,
342446,
},
["Flower Crown"] = {
342447,
},
["Halo of Purity"] = {
342448,
},
["Unfiltered Bone Broth"] = {
342453,
},
["Skull Protector"] = {
342454,
},
["Red Eye Lens"] = {
342455,
},
["Dancing Fever"] = {
342456,
342457,
342856,
342859,
342861,
345420,
347342,
347347,
347350,
347355,
347364,
347434,
347488,
},
["Fae Aftershock"] = {
342458,
342459,
348631,
},
["[DNT] Steward Selfie"] = {
342460,
342461,
},
["Javelin Flurry"] = {
342462,
342464,
},
["'Tis But a Scratch"] = {
342463,
},
["Happiness Bird"] = {
342468,
},
["Kael'thas RP Teleport to Arena"] = {
342469,
},
["Profuse Anima"] = {
342470,
342471,
},
["Kael'thas RP Teleport Away"] = {
342473,
342475,
},
["Phoenix Flight"] = {
342474,
},
["[DNT] Carrying Crystal"] = {
342476,
},
["[DNT] Ping Steward Bard"] = {
342477,
342482,
},
["Stygic Dampener"] = {
342478,
},
["Abomination - Visual - Prop - Red Eye Lens"] = {
342479,
},
["Six-League Pack"] = {
342483,
},
["Stygic Dampening"] = {
342484,
342485,
},
["Platter Master Stue"] = {
342487,
342490,
},
["9.0 Carry Maldraxxus Platter"] = {
342491,
},
["Place Observation Beacon"] = {
342492,
},
["Bank Access [DNT]"] = {
342501,
},
["[DNT] Remove Items"] = {
342502,
447435,
},
["[DNT] Taming Failure Aura"] = {
342512,
},
["[DNT] Taming Failure Aura Remove Stack"] = {
342517,
},
["Psychic Yoke"] = {
342519,
},
["Empyrean Refreshment"] = {
342520,
342521,
342523,
},
["Calculate Shots"] = {
342522,
},
["Encompassing Shots"] = {
342526,
342529,
345635,
},
["Mail Access [DNT]"] = {
342527,
},
["[DNT] Abandon Flayedwing"] = {
342528,
},
["Lich Cosmetic Empowerment Channel"] = {
342533,
},
["Self Channel Cosmetic"] = {
342538,
},
["Neural Pet Enhancer"] = {
342540,
342541,
},
["Mawrat Scent Gland"] = {
342546,
342547,
},
["Random Thing Happens (DNT)"] = {
342548,
},
["Stuffed on Mawrats"] = {
342549,
342556,
},
["[DNT] Corpse Pile Backup"] = {
342550,
},
["Cancel Shift Phase only [DNT]"] = {
342551,
},
["Scorched Fingers"] = {
342552,
},
["Grub Emerge"] = {
342553,
},
["Abomination Abandoned"] = {
342558,
},
["Warp Stygia"] = {
342571,
347206,
347207,
},
["Summon Kobold Spirit (DNT)"] = {
342573,
344307,
344308,
},
["Hunk of Earth"] = {
342574,
342576,
342577,
342578,
342588,
},
["Echo Bullrider Cosmetic Missile"] = {
342575,
},
["Horn Rush Cover"] = {
342591,
},
["Conjure Shaderune"] = {
342592,
},
["Shaderune"] = {
342593,
},
["Gave Revendreth Hat (DNT)"] = {
342594,
},
["Gave Maldraxxus Hat (DNT)"] = {
342596,
},
["Gave Bastion Hat (DNT)"] = {
342597,
},
["Gave Ardenweald Hat (DNT)"] = {
342598,
},
["Sinful Combatant's Bounty"] = {
342602,
345506,
345507,
345508,
345509,
},
["Sinful Challenger's Bounty"] = {
342603,
345510,
345511,
345512,
345513,
},
["Sinful Rival's Bounty"] = {
342604,
345514,
345515,
345516,
345517,
},
["Sinful Duelist's Bounty"] = {
342605,
},
["Sinful Gladiator's Bounty"] = {
342608,
},
["Might of Maldraxxus Immunity"] = {
342610,
},
["Cancel Aura 342610"] = {
342611,
},
["Soul Saved"] = {
342616,
},
["Abominable Strike"] = {
342618,
1238114,
},
["[DNT] LocReadySpellCast"] = {
342619,
},
["Knock Kaal Away pt. 0 v2"] = {
342624,
342627,
},
["Drust Bloom"] = {
342625,
342628,
342646,
342649,
},
["Dire Gormling"] = {
342631,
342633,
},
["Malevolent Stitching"] = {
342632,
342662,
},
["Shifting Catalyst"] = {
342634,
},
["Duel Winner"] = {
342635,
},
["Flag Stormwind Extraction Complete (DNT)"] = {
342636,
},
["Iron Ride"] = {
342638,
347220,
},
["Anima Laden"] = {
342647,
},
["Volatile Anima Laden"] = {
342648,
},
["Crafting Access [DNT]"] = {
342650,
},
["Volatile Anima Infusion"] = {
342655,
},
["Consume Volatile Anima"] = {
342659,
},
["Empower Extractor"] = {
342661,
342663,
},
["Musophobic Femur"] = {
342664,
},
["Amber Ardenmoth"] = {
342666,
},
["Vibrant Flutterwing"] = {
342667,
},
["Desertwing Hunter"] = {
342668,
365050,
},
["Pale Regal Cervid"] = {
342671,
365040,
},
["PH Progenitor Spider"] = {
342677,
},
["Vespoid Flutterer"] = {
342678,
365046,
},
["Planting Bomb"] = {
342679,
},
["Deepstar Aurelid"] = {
342680,
},
["Razor Leaf Eruption"] = {
342681,
},
["Gorger Summon"] = {
342682,
342683,
342684,
342687,
},
["PH Progenitor Wombat"] = {
342686,
},
["Gorger Maintain Aura"] = {
342688,
342711,
342713,
342714,
},
["[DNT] Maw Gauntlet Clean Up"] = {
342692,
},
["Baby Mawrat"] = {
342693,
},
["Anima Engorged"] = {
342694,
},
["Mama Mawrat"] = {
342695,
},
["[DNT] Drop Shard"] = {
342696,
},
["Volatile Anima Engorged"] = {
342697,
},
["Volatile Anima Infection"] = {
342698,
},
["Add Keystone Affix: Prideful"] = {
342699,
},
["Feast on Volatile Anima"] = {
342700,
},
["Rotting Tempest"] = {
342701,
342703,
342704,
342705,
342706,
},
["Volatile Flesh"] = {
342710,
342717,
},
["Stonewrath Exhaust"] = {
342712,
342722,
},
["Play RTC: Centerpiece Upgrade"] = {
342716,
342724,
},
["Upgrade Heart of the Forest 01 to 02 Credit [DNT]"] = {
342718,
},
["Upgrade Heart of the Forest 01 to 02 [DNT]"] = {
342719,
},
["Upgrade Heart of the Forest 02 to 03 Credit [DNT]"] = {
342720,
},
["Upgrade Heart of the Forest 02 to 03 [DNT]"] = {
342721,
},
["Stygic Coercion"] = {
342725,
},
["Summon Sorrow Courser"] = {
342726,
},
["Mount Sorrow Courser"] = {
342727,
342756,
},
["Suitably Attired"] = {
342730,
},
["Ravenous Feast"] = {
342732,
342733,
342735,
343271,
343272,
343273,
1290505,
1290516,
1290654,
1290662,
1290722,
1310211,
},
["Permanent Feign Death (No Death Anim)"] = {
342734,
},
["The Stitchwerks"] = {
342737,
},
["Cosmetic Slime Missile Volley"] = {
342738,
342739,
},
["Ravenous Swipe"] = {
342740,
343274,
},
["Zolramus"] = {
342743,
},
["Cryogenic Freeze"] = {
342747,
342755,
},
["Frozen Nerves"] = {
342748,
},
["Cosmetic Slime Missile Volley Large"] = {
342749,
342750,
},
["Weeping Burden"] = {
342752,
},
["Clinging Fog"] = {
342757,
342758,
},
["Scroll of Bubbles"] = {
342760,
},
["Bubble Easter Egg (DNT)"] = {
342763,
},
["Phantasma Demon Cosmetic (DNT)"] = {
342766,
},
["Inspect Mawsworn Coercer"] = {
342769,
},
["Eradication Seeds"] = {
342770,
342776,
342777,
},
["Xennir's Shroud"] = {
342773,
},
["Forsworn's Might"] = {
342778,
342784,
342790,
},
["Crystallized Dreams"] = {
342779,
342783,
},
["Margrave Krexus Tribute"] = {
342785,
342786,
},
["Throw Corpse"] = {
342787,
},
["Smuggled Wildseed"] = {
342789,
},
["Shadowlands Mini: Grandmaster Vole"] = {
342791,
},
["Shadowland Mini Display Base: Grandmaster Vole"] = {
342792,
},
["Murmuring Shawl"] = {
342793,
342796,
},
["[DNT] Returned"] = {
342798,
343569,
343577,
},
["Gnarled Key"] = {
342799,
342801,
},
["Construct's Best Friend"] = {
342803,
342811,
342825,
},
["Possibility Matrix"] = {
342815,
},
["Glaive Tempest"] = {
342817,
342857,
1244557,
},
["Mask of Withering"] = {
342818,
342819,
},
["Stitch"] = {
342821,
1225992,
1232549,
},
["Credit - Grandmaster Vole Convinced [DNT]"] = {
342827,
},
["Hard Mode Complete"] = {
342828,
342975,
},
["End Scene Event (DNT)"] = {
342831,
},
["Overseer Story Gossip (DNT)"] = {
342832,
},
["Grand Theft Shadehound Credit"] = {
342836,
},
["[DNT] Shadowlands - Sound Squisher"] = {
342837,
},
["Collector Kash's Pack"] = {
342841,
},
["Safe Fall Pack"] = {
342842,
},
["Sticky Cat"] = {
342845,
},
["Butterflies"] = {
342846,
},
["Rhythm of Revendreth"] = {
342847,
},
["Magician's Hat"] = {
342851,
},
["Unleash Power"] = {
342854,
},
["Echo Screech"] = {
342862,
},
["Echoing Screech"] = {
342863,
342864,
342865,
342866,
},
["Stasis Shield"] = {
342874,
},
["Lorenado"] = {
342878,
342880,
},
["Twilight Dust"] = {
342886,
},
["Potion of Unhindered Passing"] = {
342887,
},
["Unhindered Passing"] = {
342890,
},
["Charge Explosion"] = {
342892,
},
["Ominous Gaze"] = {
342893,
},
["Ascended Challenger"] = {
342894,
},
["Intellectuals Monocle"] = {
342895,
},
["Poisonous Lick"] = {
342896,
388747,
},
["Spare Weapon"] = {
342899,
},
["Cower In Fear"] = {
342900,
},
["Unlimited Power Infusion"] = {
342901,
},
["Hitchhiker"] = {
342902,
},
["Retched Mucous"] = {
342906,
342907,
},
["9.0 - Shadowlands  - Flight to Bastion"] = {
342908,
},
["Emergency Flare"] = {
342909,
342910,
},
["Colossal Blast"] = {
342911,
},
["Call Clawguard"] = {
342912,
},
["[DNT] Ping Khaliiq to do RP"] = {
342913,
},
["Ping Shandris"] = {
342917,
342918,
},
["Descent"] = {
342919,
342921,
342923,
},
["Frost Slash"] = {
342922,
},
["Festering Blade"] = {
342925,
},
["[DNT] Summon Nelves"] = {
342927,
342944,
},
["Legendary Crafting - Finished - Cancel Auras"] = {
342930,
},
["Hunt Status: Prey"] = {
342940,
},
["Hunt Status: Predator"] = {
342942,
},
["DK Mount react Cooldown [DNT]"] = {
342943,
},
["[DNT] Summon Elves"] = {
342946,
342951,
},
["Projected Presence"] = {
342950,
},
["Vehicle Teleport [DNT]"] = {
342956,
},
["Hunt Reward Status Check"] = {
342959,
342960,
},
["Dog Dash"] = {
342963,
342965,
},
["Ossein Barrier"] = {
342980,
},
["Strands of Purity"] = {
342981,
342983,
342993,
342996,
},
["Wrong Answer"] = {
342982,
345057,
1287951,
},
["Stonegale Effigy"] = {
342985,
},
["Watcher's Reprimand"] = {
342987,
},
["Whisper [DNT]"] = {
342994,
},
["Blind Swipe"] = {
343005,
},
["Unwelcome Visitor"] = {
343007,
343008,
},
["Norgannon's Sagacity - Move While Casting Aura (DNT)"] = {
343012,
},
["Hunt Rewards"] = {
343015,
347101,
347178,
347179,
347180,
348752,
348753,
348754,
348755,
},
["Improved Fel Rush"] = {
343017,
},
["Deadly Descent"] = {
343020,
343021,
},
["Lunar Light"] = {
343028,
},
["Second Sky Battle RTC"] = {
343030,
},
["Prime Teleport"] = {
343033,
344666,
344668,
344669,
344670,
345883,
345886,
345887,
},
["Send Event - Arena Greeting"] = {
343034,
343066,
},
["Unleashed Arcana"] = {
343041,
},
["Flag Quest - Great Luckydo Found"] = {
343042,
},
["[DNT] Bugfix Spell"] = {
343045,
343760,
343761,
343762,
343901,
343962,
343985,
344204,
344381,
348028,
1235309,
1235311,
},
["Magic Shell"] = {
343046,
},
["Cleanup Aura"] = {
343049,
370670,
},
["Set Ohm Tracking Quest"] = {
343051,
},
["Set Up Ohm"] = {
343052,
},
["Corpseborer"] = {
343053,
},
["Corpsebore Beam"] = {
343054,
},
["Carving Strike"] = {
343055,
},
["Purification Cannon"] = {
343056,
354667,
},
["Master Hopebreaker"] = {
343061,
},
["Iron Shell"] = {
343062,
},
["Divine Charge"] = {
343064,
343065,
343071,
343079,
},
["Life Bolt"] = {
343069,
},
["Show UI Widget [DNT]"] = {
343073,
348828,
348829,
348980,
350717,
},
["Bored Corpse"] = {
343074,
343075,
},
["Hardened Spike"] = {
343078,
343080,
343081,
},
["Paragon Slash"] = {
343083,
},
["Ricocheting Shuriken"] = {
343085,
343086,
},
["Tears of Grief"] = {
343091,
343092,
343093,
343094,
},
["Stygian Breath"] = {
343098,
},
["Crafter's Mark I"] = {
343099,
343184,
343195,
343204,
343679,
343684,
343691,
343697,
},
["Crafter's Mark II"] = {
343100,
343185,
343193,
343202,
343678,
343683,
343689,
343696,
},
["Stinging Cold"] = {
343101,
},
["Crafter's Mark III"] = {
343102,
343186,
343192,
343201,
343677,
343695,
},
["Crafter's Mark of the Chained Isle"] = {
343103,
343188,
343189,
343200,
343676,
343694,
},
["An Echo in the Darkness"] = {
343106,
},
["Vesper Ring"] = {
343107,
},
["Major Victory"] = {
343108,
},
["Minor Victory"] = {
343109,
},
["Torch Blast"] = {
343112,
},
["Judgement of the Crusader"] = {
343113,
},
["Redemption for the Redeemer"] = {
343114,
343116,
345633,
},
["Seal of the Crusader"] = {
343115,
385723,
385728,
416770,
416771,
},
["Judgement of Righteousness"] = {
343117,
},
["Mournful Dirge"] = {
343119,
},
["Judgement"] = {
343122,
1313375,
1313480,
},
["Atticus"] = {
343123,
},
["Giant Cache of Epic Treasure"] = {
343124,
},
["Sinsoul Bulwark"] = {
343126,
343135,
},
["Soul's Torment"] = {
343129,
343130,
},
["Return to the Surface"] = {
343133,
},
["Dark Axe"] = {
343138,
},
["Dreadblades"] = {
343142,
343143,
343145,
},
["Dead Heat Concoction"] = {
343148,
},
["Scornful Stomp"] = {
343149,
},
["[DNT] Generic Kyrian Vision Shader"] = {
343156,
},
["The Highlord's Vision Conversation"] = {
343157,
},
["Soulfreezing Rune"] = {
343158,
343166,
343172,
},
["Spinebug"] = {
343161,
},
["Erupting Stone"] = {
343162,
343164,
343319,
},
["Get Spinebugged"] = {
343163,
},
["Send Event - Food Vendor Greeting"] = {
343167,
},
["Teleport to the Bottom"] = {
343168,
},
["A Mournblade Born Conversation"] = {
343176,
},
["The Jailer's Grasp Conversation"] = {
343178,
},
["The Jailer's Grasp 02 Conversation"] = {
343179,
},
["Improved Frost Nova"] = {
343183,
},
["Strength of Fire"] = {
343191,
},
["Ringing Doom"] = {
343203,
},
["Improved Chaos Strike"] = {
343206,
},
["Focused Cleave"] = {
343207,
},
["Disgraced Contender"] = {
343210,
},
["Training Projection"] = {
343213,
343218,
},
["Fractured Bone Shards"] = {
343220,
},
["Hollow Bones"] = {
343221,
},
["Call of the Sun King"] = {
343222,
},
["Stygia Tap"] = {
343224,
343613,
},
["Fire Elemental Totem"] = {
343226,
},
["Quiet Ride"] = {
343227,
343234,
346704,
},
["Blue Taxi"] = {
343229,
343254,
345938,
},
["Spring-loaded Bone Pouch"] = {
343231,
},
["Improved Shred"] = {
343232,
},
["Stygian Remnant"] = {
343236,
343623,
},
["Boiling Poison Sores"] = {
343237,
},
["Explosive Inflamation"] = {
343239,
},
["Berserk: Ravage"] = {
343240,
},
["Wilderness Medicine"] = {
343242,
384784,
},
["Helpful Projection"] = {
343243,
},
["Disruptive Rounds"] = {
343244,
459976,
},
["Backup Poison Injectors"] = {
343245,
},
["Escape from Reality"] = {
343249,
343250,
343539,
343543,
394110,
394112,
},
["Poisoned Rush"] = {
343251,
},
["Slaughter Sling"] = {
343255,
343256,
},
["Final Chapter"] = {
343258,
},
["Abomination - Visual - Prop - Faction Flag"] = {
343260,
},
["Maldraxxus"] = {
343261,
343262,
343263,
343264,
343265,
343266,
343267,
343268,
343269,
},
["Spoils of Sin"] = {
343270,
},
["Abomination - Visual - Prop - Six-League pack"] = {
343275,
},
["Abomination - Visual - Prop - Plague Pack"] = {
343277,
},
["Abomination - Visual - Prop - Hitchhiker"] = {
343278,
},
["Abomination - Visual - Prop - Sticky Cat"] = {
343279,
},
["Abomination - Visual - Prop - Butterflies"] = {
343280,
},
["Abomination - Visual - Prop - Armor Plating"] = {
343281,
},
["Abomination - Visual - Prop - Intellectuals Monocle"] = {
343282,
},
["Abomination - Visual - Prop - Spare Weapons"] = {
343283,
},
["Abomination - Visual - Prop - Magician's Hat"] = {
343284,
},
["Abomination - Visual - Prop - Halo of Purity"] = {
343285,
},
["Tea Table"] = {
343286,
},
["Devour Mawrat"] = {
343297,
},
["Flying Soul State"] = {
343300,
},
["Meandering Story [DNT]"] = {
343301,
343310,
},
["Granite Wings"] = {
343302,
},
["Dictating Letter"] = {
343305,
},
["Light Reading [DNT]"] = {
343307,
351175,
},
["Sanguine Shield"] = {
343309,
},
["Sanguine Shatter"] = {
343313,
},
["Awaken Stone"] = {
343314,
343315,
345308,
345309,
345310,
345311,
},
["Curse of Hargitas"] = {
343316,
343317,
343318,
},
["Curse of Caramain"] = {
343320,
343321,
},
["Curse of Moldovaak"] = {
343322,
343323,
343324,
},
["Curse of Sindrel"] = {
343325,
343326,
},
["[DNT] Riding Aura"] = {
343327,
349773,
351276,
355341,
},
["[DNT] - Flavor 1"] = {
343328,
451304,
},
["[DNT] - Flavor 2"] = {
343329,
343800,
451919,
},
["[DNT] - Flavor 3"] = {
343330,
452139,
},
["[DNT] - Flavor 4"] = {
343331,
452173,
},
["[DNT] - Flavor 5"] = {
343332,
465988,
},
["[DNT] - Flavor 6"] = {
343333,
465991,
},
["[DNT] - Flavor 7"] = {
343334,
},
["[DNT] - Flavor 8"] = {
343335,
},
["[DNT] - Flavor 9"] = {
343336,
},
["[DNT] - Flavor 10"] = {
343337,
},
["[DNT] - Flavor 11"] = {
343338,
},
["[DNT] - Flavor 20"] = {
343339,
},
["[DNT] - Flavor 12"] = {
343340,
},
["[DNT] - Flavor 13"] = {
343341,
},
["[DNT] - Flavor 14"] = {
343342,
},
["[DNT] - Flavor 15"] = {
343343,
},
["[DNT] - Flavor 16"] = {
343344,
},
["[DNT] - Flavor 17"] = {
343345,
},
["[DNT] - Flavor 18"] = {
343346,
},
["[DNT] - Flavor 19"] = {
343347,
},
["[DNT] Lantern Riding"] = {
343349,
},
["[DNT] Lantern Teleport Self"] = {
343352,
},
["[DNT] Cancel Lantern Aura"] = {
343354,
},
["Me Hungry!"] = {
343356,
},
["Gaseous Boost"] = {
343357,
343358,
},
["Gaseous Fumes"] = {
343359,
},
["Putrid Strikes"] = {
343360,
343362,
},
["Set Lia Tracking Quest"] = {
343361,
},
["Set Up Lia"] = {
343363,
},
["Ravenous Horrors"] = {
343365,
343367,
343368,
344761,
344762,
344764,
},
["Dismiss Dredger"] = {
343373,
348799,
},
["Presence of the King"] = {
343376,
},
["Spiked Lashes"] = {
343377,
},
["Precisely Calibrated Chronometer"] = {
343378,
},
["Prolonged Pain"] = {
343379,
},
["Thirsty Venom Vial"] = {
343380,
},
["Organized Vial Satchel"] = {
343381,
},
["Shadowlaced Armaments"] = {
343382,
343383,
},
["Overflowing Anima Cage"] = {
343385,
343387,
343388,
},
["Silent Footpads"] = {
343389,
343390,
343391,
},
["Shimmering Cloaktrails"] = {
343392,
343439,
},
["Tear Anima"] = {
343393,
343397,
},
["Heart of a Gargoyle"] = {
343399,
343401,
},
["Stone Knitting"] = {
343400,
},
["Sinvyr Tea Set"] = {
343403,
},
["Weathering the Job"] = {
343404,
343405,
347523,
},
["Canine Armor Plates"] = {
343406,
343407,
},
["Courier's Swiftness"] = {
343408,
343409,
},
["Unleash the Bonestorm"] = {
343411,
},
["Repentant Cuts"] = {
343412,
343413,
343414,
343437,
343438,
},
["Feeling Zippy!"] = {
343440,
},
["Faintly Glowing Seed"] = {
343441,
},
["Draped Prism Shawl"] = {
343442,
343444,
},
["Feeling Invulnerable!"] = {
343443,
},
["Feeling Speedy!"] = {
343445,
},
["Quicksilver Mixture"] = {
343446,
},
["Feeling Buff!"] = {
343447,
},
["Feeling BIG!"] = {
343448,
},
["Flowing Potential Wraps"] = {
343449,
347525,
},
["Terror-laden Slumbersand"] = {
343450,
343779,
},
["Vein Rippers"] = {
343451,
343770,
},
["Muffled Metronome"] = {
343452,
343782,
},
["Toss a Faintly Glowing Seed"] = {
343453,
343457,
},
["Celestial Weapon-Chains"] = {
343454,
},
["Cancel Toss a Faintly Glowing Seed Overlay [DNT]"] = {
343455,
},
["Bladed Knuckle-Punchers"] = {
343456,
},
["Fae Footwraps"] = {
343458,
},
["Fade Unconscious (DNT)"] = {
343459,
},
["Toss a Faintly Glowing Seed Area Trigger  [DNT]"] = {
343460,
},
["Scales of Order"] = {
343461,
343825,
},
["Staggered Stomps"] = {
343468,
},
["Teleport to Recovery Chamber (DNT)"] = {
343469,
},
["Boneshatter Shield"] = {
343470,
344423,
},
["9.0 Runecarver Memory - The Jailer (DNT)"] = {
343477,
471098,
},
["[DNT] Test of Faith Damage Amp"] = {
343480,
},
["[DNT] Send Trigger to Cudgelface"] = {
343482,
},
["Chromie's Call"] = {
343485,
343486,
},
["Spiteful Shade"] = {
343488,
343491,
},
["[DNT] What We Ride In the Shadows"] = {
343490,
},
["Jailer Take Memories - Runecarver RTC (DNT)"] = {
343492,
},
["Defensive Projection"] = {
343500,
},
["Incorporeal Bindings"] = {
343501,
},
["[DNT] Area Trigger Stun"] = {
343507,
},
["Shadowlands - Sound Squisher"] = {
343510,
},
["Storming"] = {
343516,
343517,
343520,
343522,
343533,
343732,
343733,
344429,
345898,
1239203,
},
["[DNT] Waypoint 01"] = {
343523,
344591,
},
["[DNT] Waypoint 02"] = {
343524,
344592,
},
["[DNT] Waypoint 03"] = {
343525,
344593,
},
["[DNT] Waypoint 04"] = {
343526,
344594,
},
["Activate Mirror (DNT)"] = {
343547,
},
["Battle-Hardened Aquilon"] = {
343550,
},
["All-Consuming Spite"] = {
343553,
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
["Restorative Resonance"] = {
343580,
},
["Teleport Out of Necropolis"] = {
343585,
},
["[DNT] Quaking Shockwave"] = {
343588,
},
["[DNT] Test of Faith Slowfall"] = {
343590,
},
["Summon Subdued Heron"] = {
343595,
},
["Stygia Burst"] = {
343604,
343605,
},
["[DNT] Showing Lich Assault"] = {
343608,
},
["Activate Rune"] = {
343609,
},
["Cruel Rune"] = {
343611,
343612,
343615,
},
["[DNT] Pelagos Spawn Aura"] = {
343614,
},
["[DNT] Event: \"On Blackened Wings\" Started"] = {
343624,
},
["Stygian Lament"] = {
343625,
343633,
},
["Mark 1"] = {
343628,
},
["Mark 2"] = {
343629,
},
["Mark 3"] = {
343630,
},
["Mawseeker Harness"] = {
343632,
},
["Shadowlands Cloth Scavenging"] = {
343634,
},
["Cruel Rebuke"] = {
343636,
},
["Valis Summon Missile"] = {
343637,
},
["Cruel Arrival"] = {
343638,
},
["Locked In"] = {
343641,
},
["Cosmetic - Rope (Chest-> LeftHand, Demon Creator)"] = {
343645,
},
["Solstice"] = {
343647,
343648,
},
["[DNT] Racial Callouts"] = {
343649,
},
["[DNT] Ping Clones to Despawn/Update Phase"] = {
343653,
},
["Celestial Harmony"] = {
343655,
1242405,
},
["[DNT] Trigger Despawn/Update with Delay [6s]"] = {
343658,
},
["Novice Crafter's Mark"] = {
343659,
343660,
343661,
343662,
343675,
343680,
343686,
343693,
},
["Chain Cleave"] = {
343664,
},
["[DNT] Lantern Impact Effects"] = {
343665,
},
["Raise Banner"] = {
343666,
344444,
},
["Conqueror's Frenzy"] = {
343672,
},
["Mastery: Shadow Weaving"] = {
343690,
},
["[DNT] Pelagos Ascendant Spell VFX"] = {
343699,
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
["Reset Phase"] = {
343703,
355905,
366874,
369827,
},
["Ping Heron Delivery (DNT)"] = {
343704,
},
["Herald's Lament"] = {
343705,
},
["Overwhelming Grief"] = {
343706,
343709,
343710,
},
["Attuning Souls"] = {
343707,
},
["Carry Ingredients (DNT)"] = {
343715,
},
["Miserable Bolt"] = {
343716,
},
["[DNT] Kill Credit: Words have Power"] = {
343717,
},
["Stonehead's Best Bud"] = {
343719,
},
["Harbinger of Humility"] = {
343720,
},
["Final Reckoning"] = {
343721,
343723,
},
["Lessons Learned"] = {
343728,
},
["Inward Reflection"] = {
343729,
},
["Soothing Breath"] = {
343737,
},
["Tracking Cooking Supplies"] = {
343740,
},
["Improved Purifying Brew"] = {
343743,
},
["Banana Surprise"] = {
343745,
},
["[DNT] Passenger Leaving Mikanikos Involuntary"] = {
343746,
},
["[DNT] Passenger Leaving Mikanikos Voluntary"] = {
343747,
},
["Suppressing Vent"] = {
343748,
347066,
347093,
},
["Wide Angle Chef"] = {
343756,
},
["Sudden Demise"] = {
343769,
423136,
429844,
},
["[DNT] Credit: Tormented Amalgamation"] = {
343771,
343772,
},
["Invitation: Choofa"] = {
343780,
},
["Invitation: Grandmaster Vole"] = {
343781,
},
["Ever-Tumbling Stone"] = {
343788,
343789,
348722,
},
["Cloud of Feathers"] = {
343790,
343791,
343792,
},
["Bottled Wind"] = {
343793,
343794,
},
["Wrist Wraps of the Zen Master"] = {
343795,
343796,
},
["Theater of Pain - Portal Switch Cosmetics"] = {
343798,
},
["Lich Boss Shortcut [DNT]"] = {
343799,
},
["Focused Life Anima"] = {
343816,
},
["Charm of Eternal Winter"] = {
343817,
},
["Celestial Lasso"] = {
343822,
343823,
343824,
},
["Pull Down"] = {
343826,
},
["Smelly Jelly"] = {
343827,
},
["Heavy Blade"] = {
343828,
},
["Dominating Grasp"] = {
343830,
},
["[DNT] Passenger Begin Riding Bron"] = {
343831,
345671,
},
["[DNT] Passenger Begin Riding Mikanikos"] = {
343832,
},
["[DNT] Follow Trigger"] = {
343834,
},
["Complete World Quest - Alchemy Ardenweald"] = {
343837,
},
["[DNT] Passenger Leaving Bron Involuntary"] = {
343838,
},
["Mix It Up"] = {
343839,
},
["Complete World Quest - Alchemy Bastion"] = {
343841,
},
["Complete World Quest - Alchemy Maldraxxus"] = {
343843,
},
["Complete World Quest - Alchemy Revendreth"] = {
343844,
},
["Complete World Quest - Blacksmithing Bastion"] = {
343845,
},
["Complete World Quest - Blacksmithing Maldraxxus"] = {
343846,
},
["Complete World Quest - Blacksmithing Revendreth"] = {
343847,
},
["Complete World Quest - Blacksmithing Ardenweald"] = {
343848,
},
["Complete World Quest - Cooking Revendreth"] = {
343849,
},
["Complete World Quest - Cooking Bastion"] = {
343850,
},
["Complete World Quest - Cooking Maldraxxus"] = {
343851,
},
["Complete World Quest - Cooking Ardenweald"] = {
343852,
},
["Complete World Quest - Enchanting Bastion"] = {
343853,
},
["Complete World Quest - Enchanting Maldraxxus"] = {
343854,
},
["Complete World Quest - Enchanting Revendreth"] = {
343855,
},
["Complete World Quest - Enchanting Ardenweald"] = {
343856,
},
["Complete World Quest - Engineering Ardenweald"] = {
343857,
},
["Complete World Quest - Engineering Bastion"] = {
343858,
},
["Complete World Quest - Engineering Maldraxxus"] = {
343859,
},
["Complete World Quest - Engineering Revendreth"] = {
343860,
},
["Complete World Quest - Inscription Revendreth"] = {
343861,
},
["Complete World Quest - Inscription Maldraxxus"] = {
343862,
},
["Complete World Quest - Inscription Bastion"] = {
343863,
},
["Complete World Quest - Inscription Ardenweald"] = {
343864,
},
["Complete World Quest - Jewelcrafting Revendreth"] = {
343866,
},
["Complete World Quest - Jewelcrafting Maldraxxus"] = {
343867,
},
["Complete World Quest - Jewelcrafting Bastion"] = {
343869,
},
["Complete World Quest - Jewelcrafting Ardenweald"] = {
343870,
},
["Complete World Quest - Leatherworking Revendreth"] = {
343871,
},
["Complete World Quest - Leatherworking Maldraxxus"] = {
343872,
},
["Complete World Quest - Leatherworking Bastion"] = {
343873,
},
["Complete World Quest - Leatherworking Ardenweald"] = {
343874,
},
["Complete World Quest - Tailoring Revendreth"] = {
343875,
},
["Complete World Quest - Tailoring Maldraxxus"] = {
343876,
},
["Complete World Quest - Tailoring Bastion"] = {
343877,
},
["Complete World Quest - Tailoring Ardenweald"] = {
343878,
},
["Mordretha Spawn RP Conversation"] = {
343880,
},
["Serrated Tear"] = {
343881,
},
["RotS - Test Copy (DNT)"] = {
343886,
},
["Hateful Flurry"] = {
343893,
343894,
},
["Soultaint"] = {
343895,
},
["[DNT] Kill Credit: Destroy Scroll"] = {
343897,
},
["Soultaint Effigy"] = {
343898,
},
["His Watchful Eye"] = {
343922,
},
["Time Skip Prompt (DNT)"] = {
343925,
},
["[DNT] Event: \"Though the Shattered Sky\" Started"] = {
343944,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (summoned)"] = {
343955,
},
["Sinstone Bond"] = {
343960,
344354,
344355,
344356,
},
["[DNT] Bookkeeper Mnemis Spawn"] = {
343961,
},
["Val'kyr Bond"] = {
343963,
345928,
345929,
345930,
},
["Death Effects"] = {
343969,
343970,
343993,
},
["[DNT] Acolyte Spawn"] = {
343974,
},
["Frozen in Place"] = {
343980,
},
["Push Bar Fill"] = {
343991,
344085,
344105,
344187,
},
["[DNT] Bloodgorge"] = {
343994,
},
["Bore Flesh"] = {
344003,
344004,
346305,
},
["Teach Taxi Node: Hero's Rest"] = {
344010,
},
["[DNT] Equip Spiritforged Aegis"] = {
344014,
},
["Dismissing"] = {
344016,
1244485,
1244486,
1244491,
1244492,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (summoned)"] = {
344017,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (summoned)"] = {
344018,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (summoned)"] = {
344024,
},
["[DNT] Summon Sylvar"] = {
344025,
344038,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (summoned)"] = {
344028,
},
["9.0 Maldraxxus - Build Abom - Accessories - Head Visuals (spawned)"] = {
344029,
},
["Loaner Rocket"] = {
344032,
},
["Noggenfogger's Loaner Rocket"] = {
344034,
},
["Chosen Battlearmor"] = {
344051,
},
["Deepening Bond"] = {
344052,
344053,
344057,
344059,
344060,
344061,
344068,
344069,
344070,
344072,
344073,
344074,
344076,
344077,
344078,
344079,
344080,
344081,
344087,
344088,
344089,
344090,
344091,
344093,
353870,
353871,
353886,
353887,
354025,
354026,
354129,
354130,
354195,
354196,
354204,
354205,
354252,
354253,
354257,
354258,
},
["Drifting Sorrow Trigger"] = {
344055,
},
["[DNT] Ping Andira"] = {
344058,
},
["Gluttonous Spike"] = {
344063,
344153,
344154,
344155,
344158,
},
["Reinforced Bindings"] = {
344066,
},
["[DNT] Refuge of Revendreth"] = {
344071,
},
["Volatile Runes"] = {
344075,
},
["Dundae's Hat"] = {
344095,
},
["Lovely Candle Display"] = {
344096,
},
["Trained Corpselice"] = {
344097,
},
["Chef Hat"] = {
344100,
},
["Egg Hat"] = {
344101,
},
["Festive Umbrella"] = {
344107,
},
["Fishing Gear"] = {
344108,
},
["Barrel O' Fish"] = {
344110,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (summoned)"] = {
344115,
},
["Synaptic Feedback"] = {
344117,
344118,
},
["Clear Chromie Time (DNT)"] = {
344122,
},
["Cancel Polymorph (DNT)"] = {
344123,
},
["Powerful Swiftblade"] = {
344128,
344130,
},
["[DNT] Kill Credit: Tidy Sparring Area"] = {
344132,
},
["[DNT] Clear Tracking Quest"] = {
344140,
344142,
362557,
443555,
1232810,
1257020,
},
["[DNT] Tracking Quest Cover"] = {
344144,
344145,
362558,
},
["Contagious Slime Containment"] = {
344147,
},
["Cleansing Formula"] = {
344148,
344149,
344150,
},
["Flight to Calcis"] = {
344160,
},
["Flight to Zovaal's"] = {
344161,
350396,
},
["Flight to Crucible"] = {
344165,
},
["Flight to Tremaculum"] = {
344167,
},
["Riftwalk Pedestal"] = {
344169,
},
["Rift-Weary"] = {
344171,
},
["Counterfeit Luckydo"] = {
344177,
},
["Check Attackers (DNT)"] = {
344178,
344183,
},
["Check Death  (DNT)"] = {
344180,
},
["Honor and Conquest"] = {
344182,
},
["Level 60"] = {
344202,
},
["Globule Splat"] = {
344203,
},
["Mending Moth"] = {
344205,
},
["Consumptive Infusion"] = {
344221,
344225,
344227,
344229,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (summoned)"] = {
344223,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (summoned)"] = {
344224,
},
["Battle-Bound Warhound"] = {
344228,
},
["Sanguine Vintage"] = {
344231,
344232,
},
["Manabound Mirror"] = {
344243,
344244,
344245,
},
["Credit - Finished Art RP [DNT]"] = {
344246,
},
["Scene End  (DNT)"] = {
344267,
344386,
},
["Ysera: Dragon to Elf [DNT]"] = {
344302,
},
["[DNT] Cancel Conversation: Purity Complete"] = {
344306,
},
["Baleful Shadows"] = {
344313,
344315,
344830,
345556,
345557,
345558,
},
["Potion of the Psychopomp's Speed"] = {
344314,
344316,
},
["Baleful Reprisal"] = {
344317,
344318,
},
["[DNT] Cancel Ride Aura"] = {
344321,
},
["[DNT] Animacones Collected"] = {
344326,
},
["[DNT] Animacone Collected 01"] = {
344327,
},
["[DNT] Cancel Animacones Collected"] = {
344328,
},
["[DNT] Tranquil Pools Bonus Objective Completed"] = {
344329,
},
["[DNT] Animacone Collected 02"] = {
344331,
},
["[DNT] Animacone Collected 03"] = {
344332,
},
["[DNT] Animacone Collected 04"] = {
344333,
},
["Glyph of the Swift Chameleon"] = {
344335,
344336,
},
["The Swift Chameleon"] = {
344337,
},
["Glyph of the Aquatic Chameleon"] = {
344338,
344340,
},
["The Aquatic Chameleon"] = {
344339,
},
["Glyph of the Aerial Chameleon"] = {
344341,
344342,
},
["The Aerial Chameleon"] = {
344343,
},
["Stubborn Sentry"] = {
344345,
347673,
},
["Oiled Feathers"] = {
344350,
},
["Spirit Pulse"] = {
344351,
},
["Serenity Dust"] = {
344353,
},
["Unnatural Malice"] = {
344358,
389811,
},
["Ancient Arts"] = {
344359,
1268932,
1268936,
1268939,
1269163,
1269579,
1269584,
1269592,
},
["Liberator's Resolve"] = {
344395,
},
["Anima Visual Test"] = {
344396,
},
["[DNT] Undeath's Mark"] = {
344398,
},
["Give Parasol"] = {
344406,
352284,
},
["Bridled Shadehound"] = {
344410,
},
["Call the Tormented"] = {
344411,
346487,
},
["Arbiters Chamber"] = {
344420,
},
["Settling Ash"] = {
344428,
},
["Throw Ash"] = {
344430,
},
["Gorgoan Torment"] = {
344431,
358325,
},
["At Your Service"] = {
344432,
},
["Ash Impact"] = {
344433,
},
["Wailing Torment"] = {
344435,
},
["Memory Scour Torment"] = {
344436,
},
["Memory Extraction"] = {
344440,
},
["[DNT] Fixate Warning"] = {
344445,
},
["[DNT] Flight Hygiene"] = {
344446,
},
["Soul Slag"] = {
344449,
344458,
344460,
344462,
},
["Shared: Mirror Visuals (Dissolve Out Only) [DNT]"] = {
344450,
},
["[DNT] Unleash Missile"] = {
344468,
},
["Orb Explosion"] = {
344469,
344470,
},
["Shadeweave"] = {
344471,
},
["Raw Power"] = {
344472,
346380,
},
["Player Is Near Forge of Bonds [DNT]"] = {
344476,
},
["[DNT] Cosmetic Face Dest"] = {
344480,
},
["Dispel Vision"] = {
344490,
},
["Reverberating Eruption"] = {
344495,
344496,
344500,
344682,
344685,
344710,
344718,
344719,
},
["Release Margore Conversation"] = {
344499,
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
["Client Side Trail"] = {
344517,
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
["Edict of the Eternal Ones"] = {
344530,
344532,
344536,
344537,
},
["Polymorphic Polyhedron"] = {
344531,
},
["Heightened Olfaction"] = {
344533,
},
["Venthyr Etiquette"] = {
344551,
},
["Maldraxxi Protocols"] = {
344555,
},
["Ardenweald Etiquette"] = {
344556,
},
["Bastion Etiquette"] = {
344557,
},
["Black Muck Dye"] = {
344558,
},
["Blue Muck Dye"] = {
344559,
345904,
},
["Green Muck Dye"] = {
344560,
},
["Bubbling Muck Dye"] = {
344561,
},
["Leather Dredger Coif"] = {
344562,
},
["Spiked Hair Cut"] = {
344563,
},
["Flowing Hair Cut"] = {
344564,
},
["The Classic Cut"] = {
344565,
},
["Long Sleeved Doublet"] = {
344568,
},
["Short Sleeved Doublet"] = {
344569,
},
["Juvenile Dredbat"] = {
344570,
},
["Sinrunner Pony"] = {
344571,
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
["Deep Reflection"] = {
344580,
},
["Fading Memory Shards"] = {
344581,
344582,
344583,
},
["Teleport: Oribos"] = {
344587,
},
["Tattered Teachings"] = {
344588,
},
["Portal Effect: Oribos"] = {
344603,
359475,
},
["Vault Chain Pull"] = {
344607,
},
["Teach Taxi Node"] = {
344609,
344610,
344611,
344612,
397165,
397166,
397167,
397168,
397169,
397170,
397171,
397172,
},
["Tutorial Removal (DNT)"] = {
344616,
344619,
344622,
344630,
344633,
344635,
},
["Gate Activation"] = {
344617,
344996,
344997,
344998,
},
["[DNT] PVP Chaos"] = {
344624,
},
["Death's Empowerment"] = {
344625,
344626,
344629,
},
["Racing Wheelbarrow"] = {
344646,
},
["Start the Race"] = {
344647,
},
["Lichfrost Nova"] = {
344650,
},
["Maw Death Handler"] = {
344654,
},
["Reverberating Vulnerability"] = {
344655,
},
["[DNT] Periodic PVP Trigger"] = {
344656,
},
["Shadowflame Rift"] = {
344658,
344748,
},
["Voracious Gorger"] = {
344659,
},
["Turalyon Throne Sit"] = {
344660,
},
["Flask of Unravelling"] = {
344671,
344672,
344673,
},
["9.0 Maldraxxus - Build Abom - Accessories - Shoulder Visuals (spawned)"] = {
344674,
},
["9.0 Maldraxxus - Build Abom - Accessories - Back Visuals (spawned)"] = {
344675,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Butterflies (spawned)"] = {
344676,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Faction Flag (spawned)"] = {
344677,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Spare Weapon (spawned)"] = {
344678,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Operational Instructions (spawned)"] = {
344679,
},
["9.0 Maldraxxus - Build Abom - Accessories - Misc Visuals - Pirate Flag (spawned)"] = {
344680,
},
["Stone Legionnaire"] = {
344686,
},
["Pestilent Hex"] = {
344713,
},
["Grave Chill"] = {
344715,
},
["Serpent Wards"] = {
344720,
},
["Echoing Annihilation"] = {
344721,
},
["Dreadfire Vessel"] = {
344732,
349857,
},
["Echoing Blast"] = {
344740,
1309148,
1309150,
1309151,
},
["Pestilence Protection"] = {
344741,
},
["Actions on Azeroth: Alonsus Quest Complete Guardian Aura"] = {
344749,
},
["Moon-Touched Netherwhelp"] = {
344755,
},
["Soulbind: Pelagos"] = {
344756,
345645,
},
["Soulbind: Kleia"] = {
344757,
345646,
},
["Soulbind: Mikanikos"] = {
344758,
345648,
},
["Learn Kyrian Signature + Class Ability"] = {
344763,
},
["Pumpkin Head"] = {
344765,
1258787,
},
["Skull Fungus"] = {
344766,
},
["Unworthy Crown"] = {
344770,
},
["Force Target's Party to Cancel Conversation (Points 0) [DNT]"] = {
344779,
},
["Grant Reservoir Anima"] = {
344780,
},
["Vulgarity Arbiter"] = {
344785,
},
["Vulgarity Penance"] = {
344786,
344787,
344788,
344789,
344790,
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
["Back Mushrooms"] = {
344796,
},
["Underpowered Gravity Pack"] = {
344797,
},
["Shoulder Sprouts"] = {
344798,
},
["[DNT] Jump Dest"] = {
344799,
},
["Angelic Guile"] = {
344802,
},
["Reset Alts Covenant History"] = {
344804,
},
["Reset ALL Covenant History"] = {
344805,
},
["Reset Covenant Switch for Alts"] = {
344807,
},
["Night Fae - Reset Covenant Switch for Alts"] = {
344808,
},
["Kyrian - Reset Covenant Switch for Alts"] = {
344809,
},
["Venthyr - Reset Covenant Switch for Alts"] = {
344810,
},
["Necrolords - Reset Covenant Switch for Alts"] = {
344811,
},
["Night Fae - Reset ALL Covenant History"] = {
344812,
359349,
359819,
},
["Kyrian - Reset ALL Covenant History"] = {
344813,
359348,
359820,
},
["Venthyr - Reset ALL Covenant History"] = {
344815,
359347,
359821,
},
["Necrolord - Reset ALL Covenant History"] = {
344816,
359346,
359823,
},
["[DNT] Carry Crate"] = {
344822,
1290500,
1313863,
},
["[DNT] Hold Sack"] = {
344823,
370791,
},
["[DNT] Read Scroll"] = {
344824,
},
["Complete Objective [DNT]"] = {
344834,
},
["[DNT] Shared Health Idle"] = {
344835,
344837,
},
["Quest Abandon: Teleport [DNT]"] = {
344845,
344846,
},
["Discordant Elegy"] = {
344847,
344848,
},
["Soul Rupture"] = {
344849,
437161,
439143,
440772,
},
["Drifting Sorrow Forecast"] = {
344853,
344855,
},
["Despawn Calling Summons"] = {
344877,
364286,
368889,
},
["Splintered Heart of Al'ar"] = {
344900,
344907,
344909,
344910,
},
["Soulkeeper Attach (DNT)"] = {
344903,
344905,
344906,
},
["Tuft of Smoldering Plumage"] = {
344915,
344916,
344917,
},
["[DNT] Exit Scenario"] = {
344920,
},
["Concentrated Pain"] = {
344925,
344926,
344927,
344928,
},
["Reposition"] = {
344929,
461092,
461097,
461116,
461117,
466604,
1217879,
1266207,
1266214,
},
["Ambience"] = {
344937,
},
["Taxi to Bastion"] = {
344960,
},
["Taxi to Maldraxxus"] = {
344961,
},
["Taxi to Ardenweald"] = {
344962,
},
["Taxi to Revendreth"] = {
344963,
},
["Play Shadowlands Movie"] = {
344964,
},
["Soulbind: Plague Deviser Marileth"] = {
344967,
345650,
},
["Soulbind: Emeni"] = {
344968,
},
["Soulbind: Bonesmith Heirmir"] = {
344969,
345649,
},
["Lost Hope"] = {
344971,
344973,
344975,
},
["Shower of Misery"] = {
344986,
344987,
344988,
},
["Calcify"] = {
345002,
},
["9.0 Maldraxxus - Arena Saftey Trigger - Cancel all Containment Auras (MDE)"] = {
345006,
},
["Deadly Inquisition"] = {
345011,
},
["Containers Override"] = {
345013,
},
["Skulking Predator"] = {
345019,
345020,
345113,
},
["Torment Soul RP"] = {
345022,
},
["Ring of Warding"] = {
345023,
345026,
345027,
345028,
345412,
345978,
},
["Scene: SiT"] = {
345033,
},
["Flag Tracking Quest: Runecarver Jailer Memory (DNT)"] = {
345039,
},
["Placing (DNT)"] = {
345042,
},
["Talking Head (DNT)"] = {
345043,
},
["Backup Crook"] = {
345052,
},
["Toss a Coin"] = {
345053,
345055,
},
["[DNT] Blinded by the Light - Cutscene Complete"] = {
345058,
},
["Hard Mode"] = {
345065,
},
["Adjutant Command"] = {
345066,
},
["Soulfeed"] = {
345068,
},
["Summon Lootable"] = {
345069,
345070,
},
["Summon Volatile Animastore"] = {
345072,
},
["Summon Unstable Animapod"] = {
345073,
},
["Summon Explosive Animastore"] = {
345074,
},
["Summon Hazardous Animacache"] = {
345075,
},
["Stoic Anima Field"] = {
345076,
345084,
},
["Master's Anima Field"] = {
345077,
345083,
},
["Warmonger's Anima Field"] = {
345078,
345082,
},
["Invigorating Anima Field"] = {
345079,
345081,
},
["Trainee Ready"] = {
345085,
345087,
345088,
345089,
345090,
345091,
345092,
345093,
345094,
345095,
345096,
345097,
},
["Trainee Cooldown"] = {
345086,
},
["Arsenal: Stitchmasters' Weapons"] = {
345098,
},
["Bring in the Bigguns"] = {
345100,
},
["Razorwing"] = {
345102,
345182,
345183,
},
["Feathered Friends"] = {
345107,
},
["Call the Hunt"] = {
345110,
},
["Briarthorns"] = {
345111,
345207,
},
["Twinkledust"] = {
345112,
345168,
345169,
},
["Inscrutable Exile's Garb"] = {
345124,
345125,
},
["Spell Reflect Test"] = {
345127,
},
["Disposable Spectrophasic Reanimator"] = {
345130,
345179,
348477,
},
["Noblesse Oblige"] = {
345138,
345199,
345213,
345252,
345254,
345258,
345259,
345260,
345350,
345555,
},
["[DNT] Jailer Holds Baine"] = {
345139,
},
["Stygia Collected (DNT)"] = {
345141,
},
["Searing Shards"] = {
345142,
345143,
345151,
},
["Echoes of Misery"] = {
345145,
345146,
345148,
345149,
345150,
345152,
345153,
},
["Grateful Blessing"] = {
345155,
},
["Cooled Flames"] = {
345156,
345157,
},
["Soulkeeper Obtained (DNT)"] = {
345158,
},
["Zo'Sorg Challenge"] = {
345161,
345162,
345921,
345922,
345923,
},
["Zo'Sorg Challenge Defeat"] = {
345163,
345164,
},
["Turn-in Artifact FX"] = {
345165,
},
["Hidden Artifact Uncovered"] = {
345171,
},
["Complete Daily Rep Tracking Quest"] = {
345184,
},
["[DNT] Maw Channel Omni Hover"] = {
345192,
},
["Soul Ward (DNT)"] = {
345197,
345198,
},
["[DNT] Cooldown Reset and Energy Clear"] = {
345200,
358832,
},
["Kel'Thuzad's Amulet"] = {
345203,
},
["Play Flute - Dredgers (DNT)"] = {
345222,
1222966,
1222972,
},
["Summon Stewards"] = {
345224,
},
["Summon Hunters"] = {
345225,
},
["Summon Biggun"] = {
345226,
},
["Runed Weapon"] = {
345233,
345234,
},
["[DNT] Flying Spawn"] = {
345235,
},
["Releasing Souls"] = {
345240,
345276,
345277,
345278,
348836,
348837,
348838,
348839,
348840,
348841,
348842,
348843,
348844,
348845,
348846,
348847,
348848,
},
["Souls Released (DNT)"] = {
345241,
},
["Reverse Cast: Attack1H (Target Parry) [DNT]"] = {
345247,
},
["Reverse Cast: Attack1H (Target CombatWound) [DNT]"] = {
345248,
},
["Cosmetic - Attack1HPierce (Target CombatWound) [DNT]"] = {
345249,
},
["Reverse Cast: Attack1HPierce (Target CombatWound) [DNT]"] = {
345250,
},
["Duel: Victory [DNT]"] = {
345253,
},
["Special1H>CombatWound [DNT]"] = {
345255,
},
["Tribute to Krexus"] = {
345256,
345257,
345269,
345270,
345271,
345272,
},
["Duel: Defeat [DNT]"] = {
345261,
},
["Reverse Cast: Special1H (Target CombatWound) [DNT]"] = {
345262,
},
["Krexxus Ping"] = {
345268,
},
["Battlecry of Krexus"] = {
345274,
},
["Crypt Trigger"] = {
345281,
},
["Eternity Bolt"] = {
345286,
345287,
},
["[DNT] Pulse Threat"] = {
345288,
345290,
345830,
},
["Knockback Self 3 [DNT]"] = {
345289,
},
["Pitch Claws"] = {
345293,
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
["Inside Necropolis"] = {
345303,
},
["Throw Wine"] = {
345304,
},
["The Jailer's Vigil"] = {
345312,
},
["Skull Cleaver"] = {
345315,
},
["Glyph of Assimilation"] = {
345319,
345320,
345500,
},
["Neck Slice"] = {
345321,
},
["Ping Instructor"] = {
345322,
},
["Champion's Boon"] = {
345323,
},
["Prudence"] = {
345325,
},
["Hittin' Ya 2020"] = {
345326,
},
["[DNT] Player Buff Enable Footpads"] = {
345327,
},
["Silence of the Grave"] = {
345328,
345329,
345331,
},
["[DNT] Player Buff Enable Spear"] = {
345330,
},
["[DNT] Player Buff Enable Phial"] = {
345332,
},
["[DNT] Player Buff Enable Ring"] = {
345333,
},
["[DNT] Player Buff Enable Vial"] = {
345334,
},
["Charges"] = {
345338,
},
["Dead Quiet"] = {
345340,
},
["Natural Impetus"] = {
345341,
345342,
345343,
},
["Debilitating Anima"] = {
345344,
},
["[DNT] PoA Playtest Cheat"] = {
345346,
},
["Screaming Torment"] = {
345353,
},
["[DNT] Magister Soul Channel"] = {
345355,
},
["Cancel Charges"] = {
345356,
},
["Hateful Chain"] = {
345357,
},
["Hateful Rage"] = {
345361,
},
["Sludge Infusion"] = {
345364,
},
["Repairing..."] = {
345367,
345369,
},
["[DNT] Shadowlands - Sound Squisher - Cancel Aura"] = {
345374,
},
["Pour Decision Making"] = {
345384,
},
["Catalyst Seeds"] = {
345387,
},
["Illusion: Devoted Spirit"] = {
345392,
},
["Kyrian Hearthstone"] = {
345393,
},
["[DNT] Z'rali Rescue Credit"] = {
345394,
},
["Portal Guardian Cosmetic"] = {
345395,
},
["Wave of Blood"] = {
345397,
},
["Paragon's Challenge"] = {
345398,
345399,
},
["[DNT] Player Buff Enable Aegis"] = {
345403,
},
["Flag Quest - Neena Cage"] = {
345404,
},
["Altar of Domination"] = {
345405,
},
["Expose Pride"] = {
345415,
345418,
},
["[DNT] Prideful Atonement"] = {
345416,
},
["Merciful Inquisitor"] = {
345419,
},
["Ostracized"] = {
345421,
},
["Saw Bwonsamdi (DNT)"] = {
345430,
},
["Blood Waltz"] = {
345431,
345432,
345436,
345439,
345442,
345443,
345444,
},
["[DNT] Corpse Catcher"] = {
345438,
1243400,
1243402,
},
["[DNT] Ping Brokers"] = {
345440,
},
["Symbiotic Shield"] = {
345441,
},
["[DNT] Flag Quest: Intro Complete"] = {
345445,
345446,
},
["Kul Tiran Ferry Unlock"] = {
345450,
},
["Guardian Faerie Fermata"] = {
345451,
},
["Wrathful Faerie Fermata"] = {
345452,
345456,
},
["Benevolent Faerie Fermata"] = {
345453,
},
["[DNT] Convo: \"Through the Shattered Sky\" Started"] = {
345458,
},
["Maw Intro - Corpse Scene 01"] = {
345460,
},
["Giant Nibble"] = {
345461,
},
["Phial of Putrefaction"] = {
345464,
345465,
},
["Liquefying Ooze"] = {
345466,
},
["Maw Intro - Corpse Scene 02"] = {
345467,
},
["Maw Intro - Corpse Scene 03"] = {
345468,
},
["[DNT] Flag Tracking Event"] = {
345470,
345472,
345473,
345475,
345476,
345477,
345478,
345479,
345480,
},
["Boon of the Archon"] = {
345474,
345484,
345485,
345502,
345537,
345538,
},
["[DNT] Sire Denathrius Slain"] = {
345481,
},
["Unbound Reality"] = {
345482,
},
["Push Information for a price"] = {
345486,
},
["Spatial Realignment Apparatus"] = {
345487,
},
["Infinitely Divisible Ooze"] = {
345489,
345490,
},
["Push Questioning the locals"] = {
345491,
},
["Is This A Repeat? [DNT]"] = {
345492,
},
["Noxious Bolt"] = {
345494,
345495,
},
["[DNT] Contrivance Protection"] = {
345518,
},
["Crowd Gasp"] = {
345519,
},
["Gauntlet Smash"] = {
345520,
357081,
358748,
365723,
},
["Greater Fire Nova"] = {
345523,
},
["Mad Wizard's Confusion"] = {
345524,
},
["[DNT] Ping-Vole"] = {
345529,
},
["Overcharged Anima Battery"] = {
345530,
},
["Anima Field Emitter"] = {
345531,
345533,
345534,
},
["Necrotic Flames"] = {
345532,
},
["Empyreal Surge"] = {
345541,
345544,
},
["Flayedwing Toxin"] = {
345545,
345546,
345547,
},
["Spare Meat Hook"] = {
345548,
},
["Charged Phylactery"] = {
345549,
},
["Phylactery Restoration"] = {
345550,
},
["Churning Phylactery"] = {
345551,
},
["Stygian Shield"] = {
345554,
407787,
407816,
413760,
},
["Life Link"] = {
345561,
371908,
},
["Satchel of Misbegotten Minions"] = {
345567,
},
["Misbegotten Minion"] = {
345568,
345640,
346032,
},
["[DNT] Equipment VFX Enabler Cover Spell"] = {
345572,
},
["Head Removed"] = {
345579,
345597,
},
["Pyroclastic Shock"] = {
345594,
},
["Voracity"] = {
345595,
},
["Worthless Husk"] = {
345596,
},
["Toss a Seed"] = {
345599,
345605,
345621,
},
["Flag Quest (DNT)"] = {
345600,
},
["[DNT] Lucille Untied"] = {
345601,
},
["[DNT] [ASC] - The Blade is Forged"] = {
345602,
345911,
},
["Soul Replenishment"] = {
345606,
345607,
},
["Toss A Seed Aura [ DNT]"] = {
345610,
},
["[DNT] The Jailer's Grasp"] = {
345611,
345612,
},
["Stygian Storm"] = {
345613,
345616,
},
["Serenity Blessing"] = {
345615,
345620,
345634,
},
["Head Taken"] = {
345619,
},
["Play Arbiter Intro Movie"] = {
345622,
},
["Death Burst"] = {
345623,
345624,
345625,
},
["Remorse"] = {
345632,
},
["Abomiblast"] = {
345638,
},
["Soulbind: Niya"] = {
345641,
},
["Soulbind: Dreamweaver"] = {
345643,
},
["Soulbind: Hunt-Captain Korayn"] = {
345644,
},
["Soulbind: Princess Emeni"] = {
345651,
},
["Soulbind: General Draven"] = {
345652,
372692,
},
["Soulbind: Theotar"] = {
345654,
372694,
},
["[DNT] Crystal Active West (MDE)"] = {
345657,
},
["[DNT] Crystal Active East (MDE)"] = {
345663,
},
["Aspirant's Touch"] = {
345666,
345667,
345668,
},
["[DNT] Snapped"] = {
345670,
},
["Flesh Infusion"] = {
345672,
345673,
},
["[DNT] A Mourneblade Born"] = {
345682,
},
["Victors Advantage"] = {
345686,
345688,
345691,
},
["Example - On Mount Specific"] = {
345692,
},
["Fae Swiftness"] = {
345694,
345696,
},
["Vial of Spectral Essence"] = {
345695,
},
["Viscera of Coalesced Hatred"] = {
345697,
},
["Favor Fulfilled"] = {
345702,
},
["Refilling Requisitions"] = {
345703,
},
["Spectral Burst"] = {
345704,
},
["Penance Brand"] = {
345709,
345710,
},
["Kyrian Smith's Kit"] = {
345713,
},
["Becoming Venthyr"] = {
345715,
},
["Turn Back!"] = {
345717,
345718,
},
["Party Gathered"] = {
345722,
},
["Visual Effect [DNT]"] = {
345731,
},
["Push Explore Torghast Further"] = {
345733,
},
["Push Tracking Thrall"] = {
345736,
},
["One With Shadows"] = {
345737,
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
["[DNT] Gurney Visual"] = {
345752,
},
["Deploy Stretcher"] = {
345753,
},
["Broker Body Armor"] = {
345756,
347993,
},
["Steward Mail Pouch"] = {
345757,
},
["[DNT] RTC - SIN"] = {
345759,
},
["Gilded Abacus"] = {
345760,
},
["Containment Protocol"] = {
345766,
347925,
},
["Guardian of the Fae"] = {
345769,
345771,
},
["Impound Contraband"] = {
345770,
345996,
345997,
346006,
346096,
},
["Fae Heal"] = {
345772,
},
["Fae Blessing"] = {
345773,
},
["Peering"] = {
345780,
},
["[DNT] Summon Memory"] = {
345784,
345785,
},
["Artisan Tool Belt"] = {
345786,
},
["[DNT] Ring"] = {
345792,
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
["[DNT] Jaina Teleport"] = {
345813,
},
["[DNT] Jaina Teleport: Thrall"] = {
345816,
},
["[DNT] Jaina Teleport: Mograine"] = {
345817,
},
["[DNT] Jaina Teleport: DK 01"] = {
345818,
},
["[DNT] Jaina Teleport: DK 02"] = {
345819,
},
["[DNT] Stack Counter"] = {
345821,
},
["[DNT] Stack Counter 01"] = {
345822,
},
["[DNT] Stack Counter 02"] = {
345823,
},
["[DNT] Stack Counter 03"] = {
345824,
},
["[DNT] Stack Counter 04"] = {
345825,
},
["[DNT] Prince Renathal - Abandon"] = {
345826,
},
["[DNT] Threat +60% and Pulse 100"] = {
345827,
},
["Grim Codex"] = {
345828,
345858,
345859,
345877,
},
["Predestination"] = {
345829,
},
["Ensemble: Dread Gladiator's Plate Armor"] = {
345833,
345835,
},
["[DNT] Harvester of Wrath - Phase"] = {
345834,
},
["Ensemble: Sinister Gladiator's Plate Armor"] = {
345836,
345838,
},
["Call Steward"] = {
345837,
},
["Enchanted Instrument [DNT]"] = {
345839,
345855,
345860,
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
["Focused Frenzy"] = {
345862,
1244544,
},
["Mark of Purity"] = {
345863,
},
["Whisper of Death"] = {
345864,
345963,
},
["Security Measures"] = {
345869,
345870,
363164,
363165,
},
["[DNT] Spawn Note Periodic Controller"] = {
345873,
},
["Death Wave"] = {
345876,
345889,
357871,
},
["Carry Winter Veil Gift [DNT]"] = {
345888,
},
["Theotar - Winter Veil [DNT]"] = {
345890,
},
["[DNT] In Jail"] = {
345891,
},
["Medallion of Service"] = {
345894,
},
["Jiggles's Favorite Toy"] = {
345897,
345907,
345908,
},
["Kevin's Party Supplies"] = {
345899,
},
["[DNT] Jaina Beam"] = {
345903,
},
["[DNT] Jailer Beam"] = {
345909,
},
["Vesper of Calling"] = {
345912,
345916,
},
["[DNT] Afterlives: Revendreth"] = {
345913,
},
["Dredger: Hold Paper Airplane [DNT]"] = {
345920,
},
["Fish Head on Invis Stalker [DNT]"] = {
345924,
},
["Sudden Stop"] = {
345926,
},
["Dark Rupture"] = {
345932,
345933,
345934,
407294,
407296,
407297,
407298,
407299,
1278960,
1278963,
1278964,
1278967,
1278978,
},
["Regenerating Slime Vial"] = {
345939,
},
["[DNT] Player Appearance"] = {
345940,
345948,
345949,
345950,
345952,
345953,
},
["Ping Slime"] = {
345947,
345959,
345960,
},
["Arsenal: Doubt's Weapon Cache"] = {
345956,
},
["Arsenal: Wisdom's Weapon Cache"] = {
345958,
},
["Growing..."] = {
345961,
376876,
},
["[DNT] Interact Cover"] = {
345967,
},
["Quest Tracker Croman"] = {
345969,
},
["Arsenal: Reverent Aspirant's Weaponry"] = {
345972,
},
["neat"] = {
345974,
},
["Essence Extraction"] = {
345980,
},
["Essence Extractor"] = {
345981,
},
["Shrouded Cloth Bag"] = {
345985,
},
["Lightless Silk Pouch"] = {
345986,
},
["Assault Protocol"] = {
345991,
345993,
345994,
345995,
},
["Armed Security"] = {
345992,
346195,
346201,
346204,
348274,
348366,
348731,
},
["Make Inert"] = {
345999,
1317846,
},
["[DNT] Test Cooldowns"] = {
346005,
},
["Skip Covenant Tutorials"] = {
346015,
346016,
346017,
346018,
},
["Shadowghast Armor Recipes"] = {
346019,
},
["Shadowghast Jewelry Recipes"] = {
346020,
},
["Boneshatter Armor Recipes"] = {
346021,
},
["Umbrahide Armor Recipes"] = {
346022,
},
["Grim-Veiled Armor Recipes"] = {
346023,
},
["Play Spotlight Bunny Legion Backup [DNT]"] = {
346024,
},
["Learn Spell - Cosmetic - Caster Only (DNT)"] = {
346025,
},
["Boundless Basket"] = {
346026,
},
["Capture Players (DNT)"] = {
346031,
},
["Re-apply Aura (DNT)"] = {
346033,
346203,
},
["Off Balance"] = {
346038,
},
["Phylactery's Toll"] = {
346040,
},
["Breaking Locks"] = {
346047,
},
["Mawforged Weapons"] = {
346048,
346049,
346050,
346051,
346053,
346054,
346056,
354538,
},
["Cypher Security"] = {
346058,
},
["Play Pipes"] = {
346059,
},
["[DNT] Sleep State"] = {
346062,
346063,
},
["Cosmetic Anima Chest"] = {
346064,
},
["Portal Active Indicator"] = {
346065,
1242879,
},
["Orange Target Portal Indicator"] = {
346066,
},
["[DNT] Egg Spawn"] = {
346067,
},
["Yellow Target Portal Indicator"] = {
346068,
},
["Green Target Portal Indicator"] = {
346069,
},
["Blue Target Portal Indicator"] = {
346070,
},
["Purple Target Portal Indicator"] = {
346071,
},
["See Active Portal"] = {
346072,
},
["See Orange Target Portal Indicator"] = {
346073,
},
["See Yellow Target Portal Indicator"] = {
346074,
},
["See Green Target Portal Indicator"] = {
346075,
},
["See Blue Target Portal Indicator"] = {
346077,
},
["See Purple Target Portal Indicator"] = {
346078,
},
["[DNT] Summon Devourer"] = {
346079,
},
["[DNT] Reverse Cast"] = {
346081,
449505,
},
["Show Red Portal Area Trigger"] = {
346082,
},
["Show Orange Portal Area Trigger"] = {
346083,
},
["Show Yellow Portal Area Trigger"] = {
346085,
},
["Show Green Portal Area Trigger"] = {
346086,
},
["Show Blue Portal Area Trigger"] = {
346087,
},
["Show Purple Portal Area Trigger"] = {
346088,
},
["Armor of Domination"] = {
346095,
},
["Festive Globgrog"] = {
346098,
},
["Area Trigger Friction Test"] = {
346099,
},
["Festive Devos"] = {
346100,
},
["Festive Denathrius"] = {
346101,
},
["Festive Council of Blood"] = {
346102,
346110,
},
["Windwalker Monk Two-Hand Adjustment"] = {
346104,
},
["Severing Doom"] = {
346105,
346106,
346265,
346266,
346267,
350549,
},
["Play Spotlight Bunny Stab World Backup [DNT]"] = {
346108,
},
["Face Hug"] = {
346109,
},
["Shadow Weaving"] = {
346111,
},
["Shadow Weaving Pet Proc Passive"] = {
346112,
},
["Play Spotlight Bunny BFA Backup [DNT]"] = {
346114,
},
["Shearing Swings"] = {
346116,
346876,
346877,
},
["Void Bowels"] = {
346117,
},
["[DNT] Force Cast"] = {
346118,
},
["[DNT] Summon Mite"] = {
346119,
},
["[DNT] Place Egg"] = {
346120,
},
["Touch of Flame"] = {
346121,
346216,
357392,
370176,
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
["Slime Serpent"] = {
346141,
},
["Festive Corrus"] = {
346144,
},
["Festive Decayspeaker"] = {
346146,
},
["Festive Longbranch"] = {
346147,
},
["Festive Zelgar"] = {
346148,
},
["Festive Thonar"] = {
346149,
},
["Festive Skoldus"] = {
346153,
},
["Missile, Then Ride"] = {
346155,
},
["Festive Soulmass"] = {
346156,
},
["Festive Kosarus"] = {
346158,
},
["Festive Malleare"] = {
346159,
},
["Festive Sentinel"] = {
346161,
},
["Festive Watchers of Death"] = {
346162,
},
["Festive Warden of Souls"] = {
346163,
},
["Festive Binder Baritas"] = {
346164,
},
["History of Corruption [DNT]"] = {
346166,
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
["On the Hunt (DNT)"] = {
346174,
},
["Festive Synod"] = {
346175,
},
["Abducted"] = {
346176,
346882,
1307160,
},
["Festive Cromwell"] = {
346178,
},
["Abduct"] = {
346180,
346892,
1307153,
1307155,
},
["\"Adorable Ascended\""] = {
346181,
},
["\"Flying Faerie\""] = {
346182,
},
["[DNT] PoA Boss Tracker"] = {
346183,
346190,
},
["Personal Phase (DNT)"] = {
346185,
352741,
},
["Soul Shot"] = {
346186,
346189,
},
["Target (DNT)"] = {
346187,
},
["Ensared"] = {
346191,
364683,
},
["Lucy"] = {
346192,
},
["Clear Stun (DNT)"] = {
346194,
},
["Clear Personal Phase (DNT)"] = {
346196,
},
["Cover (DNT)"] = {
346197,
},
["Wall (DNT)"] = {
346198,
358338,
},
["Leave Tutorial"] = {
346199,
346200,
453420,
453430,
},
["Absorbing (DNT)"] = {
346206,
346207,
346211,
372189,
},
["Shadewalker"] = {
346208,
457057,
},
["Push Solvent"] = {
346213,
},
["Activate Sanctum Reservoir"] = {
346214,
},
["Player Is Near Sanctum Reservoir [DNT]"] = {
346215,
},
["Access to Torghast: Twisting Corridors"] = {
346217,
},
["Blue Light Base"] = {
346218,
},
["Yellow Light Base"] = {
346220,
},
["Red Light Base"] = {
346222,
},
["Coalesced Suffering"] = {
346224,
346225,
},
["Mawsworn Pet Leash"] = {
346226,
},
["Smoldering Stygia"] = {
346227,
346228,
346229,
},
["Shutoff Valve"] = {
346231,
},
["Expedited Shipping"] = {
346232,
346233,
346355,
346356,
346357,
346371,
},
["Portal Area Trigger Visual"] = {
346234,
},
["Area Trigger Movement Controller"] = {
346235,
},
["Spriggan Trickster"] = {
346236,
},
["Broker Teleport In (DNT)"] = {
346238,
},
["Incalculable Daze"] = {
346239,
346376,
},
["Anima Mending"] = {
346240,
346241,
},
["Shatter Resolve"] = {
346243,
1228438,
1228439,
},
["[DNT] Archon Invis Aura"] = {
346249,
},
["Create Crypt Key [DNT]"] = {
346254,
},
["Pet Cub"] = {
346258,
},
["Pet Courage"] = {
346259,
},
["Winterleaf Spriggan"] = {
346260,
},
["[DNT] Immunity Aura"] = {
346261,
346262,
347181,
},
["Darker Nature"] = {
346263,
346264,
347837,
},
["Display (DNT)"] = {
346271,
346272,
346273,
347351,
347522,
},
["Dummy (DNT)"] = {
346274,
346275,
347299,
},
["Containment Orb"] = {
346276,
346277,
346281,
346282,
346290,
},
["Mawrat Strike (DNT)"] = {
346283,
346284,
},
["Hazardous Liquids"] = {
346286,
},
["Mail Drop: Hazardous Liquids"] = {
346287,
},
["Mail Drop"] = {
346288,
346289,
346291,
346292,
346381,
346382,
},
["Fan Mail"] = {
346293,
346294,
346741,
346742,
347346,
},
["Lockbox"] = {
346299,
346300,
346302,
},
["Violent Uproar"] = {
346303,
346314,
347537,
},
["[DNT] Credit: Monument Built"] = {
346306,
},
["Nibble Flesh"] = {
346307,
355392,
},
["[DNT] Credit: Ebon Runeblade"] = {
346309,
},
["Tend To Soul"] = {
346310,
},
["Kyrian's Blessing"] = {
346311,
351992,
},
["Devourer Feed (Flying)"] = {
346313,
},
["Lantern of Force"] = {
346315,
346319,
},
["[DNT] Shadowlands - Sound Squisher - VO"] = {
346316,
},
["Soul Pile"] = {
346317,
},
["Lantern's Singe"] = {
346318,
},
["Entangling Trap"] = {
346320,
346323,
346325,
},
["Touch of Maldraxxus"] = {
346321,
},
["Broker Gift"] = {
346326,
},
["Free Broker"] = {
346327,
},
["Trap Protection"] = {
346328,
},
["Spilled Liquids"] = {
346329,
346763,
},
["[DNT] Trap Trigger"] = {
346331,
},
["A Nuisance of Fiends"] = {
346332,
346394,
},
["[DNT] Animate Trap"] = {
346333,
},
["Open Cage (DNT)"] = {
346334,
},
["[DNT]  Rope"] = {
346335,
346337,
346341,
},
["Entitled"] = {
346338,
},
["Disintegration Wave"] = {
346339,
},
["Unbound Ferocity"] = {
346340,
1296898,
},
["UI: Angry [DNT]"] = {
346342,
},
["Complain"] = {
346344,
},
["Play RTC: Activate Adventures"] = {
346345,
346580,
346582,
346633,
},
["Squealing Roar"] = {
346347,
346360,
},
["Tide of Vermin"] = {
346348,
},
["Ratball"] = {
346349,
346350,
346351,
},
["Sinseeker Soak Visual"] = {
346352,
346353,
346354,
},
["Barrage - 0.25 Seconds - (STM)"] = {
346358,
},
["Broker Barrage (DNT)"] = {
346359,
},
["Broker Teleport Out  (DNT)"] = {
346366,
},
["Cast: EmoteTalk or EmotePoint [DNT]"] = {
346368,
},
["[DNT] Summon Mites"] = {
346378,
366314,
},
["Rockjaw Protector"] = {
346379,
},
["[DNT] Visitor Aura"] = {
346383,
},
["Anima Drain Missile"] = {
346384,
},
["Cone Line Test"] = {
346388,
},
["Vanishing (DNT)"] = {
346391,
},
["Dubious Dealing"] = {
346392,
},
["Re-Direct (DNT)"] = {
346393,
},
["Return to the Mortal Realm [DNT]"] = {
346398,
346399,
},
["Kill Credit - Spewer Valve"] = {
346400,
},
["Pickup Package Area Trigger"] = {
346401,
},
["Ride Vehicle Aura"] = {
346402,
409052,
},
["Unstable Goods"] = {
346403,
346947,
347248,
352542,
356374,
369133,
369134,
1257733,
},
["Throw Package"] = {
346404,
369138,
},
["Package Jump Charge"] = {
346405,
346406,
369140,
369141,
},
["Pet Whirlwind/Sleep/MountSpecial"] = {
346407,
},
["Pet Mount Special"] = {
346408,
},
["Pet Whirlwind"] = {
346409,
},
["Wild Torrent"] = {
346410,
346411,
346413,
},
["[DNT] Package Ignore Gravity"] = {
346412,
},
["Dark Deal"] = {
346415,
},
["Deal's Done"] = {
346416,
},
["Make Active"] = {
346417,
},
["Package Delivered"] = {
346420,
},
["Forced Combat"] = {
346425,
},
["Fel Armamanet Warning"] = {
346426,
},
["Titanic Insight"] = {
346427,
},
["Deathshades Warning"] = {
346430,
},
["Culling Blades"] = {
346431,
346433,
346439,
},
["Tank Threat Modifier"] = {
346434,
413765,
},
["[DNT] Verify Code"] = {
346435,
},
["[DNT] Left Rein"] = {
346440,
356664,
375629,
381596,
382567,
1235626,
},
["[DNT] Right Rein"] = {
346441,
356665,
375628,
1235628,
},
["Urtz Raid Warning"] = {
346443,
346445,
346448,
},
["Summon Deathseer"] = {
346451,
},
["Drolkrad Raid Warning"] = {
346452,
},
["White"] = {
346454,
},
["Repair Mirror"] = {
346455,
},
["Active Mirror [DNT]"] = {
346456,
},
["Hot!"] = {
346458,
},
["Glacial Wrath"] = {
346459,
346469,
346525,
352999,
353808,
362566,
},
["Vengeful Soul"] = {
346460,
},
["[DNT] Emergency Mirror"] = {
346461,
},
["Devmorta Raid Warning"] = {
346464,
},
["Ti'or Raid Warning"] = {
346465,
},
["Suspicious Activity"] = {
346470,
},
["Cycle Input"] = {
346471,
},
["Play RTC: Activate Anima Conductor"] = {
346472,
346595,
346641,
346645,
},
["[DNT] Code Display"] = {
346474,
346475,
346476,
346477,
346478,
},
["Phase Blast"] = {
346480,
},
["Painful Burst"] = {
346483,
},
["Call of the Tormented"] = {
346484,
346485,
},
["[DNT] Boss Spawn"] = {
346491,
346493,
346494,
352653,
},
["Spectral Wing Guard"] = {
346495,
},
["Sky Chain"] = {
346496,
346546,
346552,
347226,
347230,
},
["Lure: Group Members"] = {
346497,
},
["Play RTC: Activate Path of Ascension"] = {
346498,
},
["Play RTC: Activate Teleportation Network"] = {
346501,
346568,
346583,
},
["Scavenged Soul"] = {
346507,
},
["Pummelling Packages"] = {
346509,
},
["[DNT] Solution Display"] = {
346515,
346516,
346517,
346518,
346519,
346535,
346553,
346555,
346556,
346557,
},
["Covered in Cruor"] = {
346520,
},
["Covered in Pus"] = {
346521,
},
["Covered in Slime"] = {
346524,
},
["Frozen Destruction"] = {
346530,
348744,
356957,
356958,
},
["Remornia Kill"] = {
346533,
},
["Ping Soul"] = {
346536,
},
["Stygian Rune of Oblivion"] = {
346539,
},
["Stygian Oblivion"] = {
346541,
},
["Anchor Chain"] = {
346547,
},
["Sin'dane's Wrath"] = {
346549,
},
["AICast: Start Escort [DNT]"] = {
346550,
},
["Tazavesh Gearglider"] = {
346554,
},
["Escort: Aura Applied [DNT]"] = {
346560,
},
["Coating Weapon"] = {
346564,
},
["Stolen Insight"] = {
346565,
346566,
},
["Anchored Sky Chain"] = {
346569,
},
["XP Adjustment"] = {
346571,
},
["[DNT] Credit: Listen to Bolvar"] = {
346573,
},
["Anchored Check (DNT)"] = {
346577,
},
["Chain Immune (DNT)"] = {
346581,
},
["Slime Cat Vehicle"] = {
346587,
354528,
},
["Embrace of Death"] = {
346599,
},
["Play RTC: Activate Abomination Factory"] = {
346601,
},
["Soulbane Toxin"] = {
346604,
},
["Holding Book"] = {
346606,
385229,
},
["Radiate Pain"] = {
346607,
346610,
346611,
},
["Soul Ward State (DNT)"] = {
346609,
},
["Phasic Siphoner"] = {
346615,
},
["Siphoned Torment"] = {
346616,
346626,
},
["Teach Taxi Node: Bleak Redoubt"] = {
346617,
},
["Teach Taxi Node: Refugee Camp"] = {
346618,
},
["Teach Taxi Node: Darkhaven"] = {
346620,
},
["[DNT] Credit: Siphoner Full"] = {
346621,
},
["Ravenous Nibble"] = {
346624,
},
["Emptied Soul"] = {
346625,
},
["Enrage Shadehound"] = {
346627,
},
["Punishing Strike"] = {
346629,
354857,
},
["Kyrian Flightpath Knowledge"] = {
346635,
},
["Venthyr Flightpath Knowledge"] = {
346636,
},
["Necrolord Flightpath Knowledge"] = {
346637,
},
["Night Fae Flightpath Knowledge"] = {
346638,
},
["Play RTC: Activate Ember Court"] = {
346640,
},
["Play RTC: Activate Teleport Network"] = {
346646,
346647,
},
["Play RTC: Activate Queen's Conservatory"] = {
346648,
},
["Magical Shenanigans"] = {
346649,
},
["[DNT] Fox Ping"] = {
346650,
},
["Prideful Eruption"] = {
346655,
346656,
346657,
346658,
346660,
346661,
},
["Stygic Bombardment"] = {
346659,
346662,
346689,
346691,
},
["Crafting: Artisan Tool Belt"] = {
346666,
},
["Crafting: Charm of Discord"] = {
346667,
},
["Crafting: Charm of Focus"] = {
346668,
},
["Crafting: Charm of Quickness"] = {
346669,
},
["Crafting: Empyrean Refreshment"] = {
346670,
},
["Crafting: Gilded Abacus"] = {
346671,
},
["Crafting: Medallion of Service"] = {
346672,
},
["Crafting: Phial of Serenity"] = {
346673,
},
["Crafting: Ring of Warding"] = {
346674,
},
["Crafting: Skystrider Glider"] = {
346675,
},
["Crafting: Spiritforged Aegis"] = {
346676,
},
["Crafting: Steward Mail Pouch"] = {
346677,
},
["Crafting: Vesper of Calling"] = {
346678,
},
["Crafting: Vial of Lichfrost"] = {
346679,
},
["Crafting: Herald's Footpads"] = {
346680,
},
["Soul Spikes"] = {
346681,
346685,
346705,
346762,
346775,
346776,
346777,
346778,
},
["Soul Spikes Damage Listener"] = {
346682,
},
["Stygic Expulsion"] = {
346688,
},
["Duelist's Riposte"] = {
346690,
},
["Summon Dutiful Attendant"] = {
346692,
346695,
346696,
346698,
},
["Craft Chime"] = {
346699,
},
["Emote Reaction"] = {
346700,
},
["Summon Sinstone"] = {
346702,
},
["Atonement of the Abductor"] = {
346707,
},
["Atonement of the Defiler"] = {
346708,
},
["Atonement of the Betrayer"] = {
346710,
},
["Atonement of the Disgraced"] = {
346711,
},
["Atonement of the Vengeful"] = {
346712,
347284,
347288,
},
["Atonement of the Tyrant"] = {
346713,
},
["Atonement of the Archivists"] = {
346714,
},
["Atonement of the Conspirator"] = {
346715,
},
["Atonement of the Predator"] = {
346716,
},
["Atonement of the Ascended"] = {
346717,
},
["PH Wolf Serpent"] = {
346718,
},
["Serenade"] = {
346719,
365072,
},
["Praying Area"] = {
346720,
},
["Ping Alexandros"] = {
346721,
},
["Stygian Infection"] = {
346722,
1294993,
1294994,
1295022,
1295080,
1298817,
1299950,
},
["Garrosh Effects"] = {
346726,
},
["Repair Bell [DNT]"] = {
346729,
346873,
346894,
346896,
346898,
346900,
346902,
346904,
346906,
346908,
},
["Repairing Bell"] = {
346730,
346872,
346893,
346895,
346897,
346899,
346901,
346903,
346905,
346907,
},
["Sky Chains"] = {
346733,
},
["Rattling Bite"] = {
346737,
},
["Permanent Feign Death (Dark Blood Pool and Flies, no anim)"] = {
346738,
},
["Bell Duration [DNT]"] = {
346739,
},
["[DNT] Stanikos Aura"] = {
346743,
},
["Debug (DNT)"] = {
346744,
397078,
},
["Ambuscade"] = {
346747,
},
["Repaired: Bell 01 [DNT]"] = {
346749,
},
["Decaying"] = {
346750,
375942,
376140,
378060,
383173,
383358,
},
["Shade Drool"] = {
346751,
346752,
346753,
346754,
346755,
},
["Ve'rayn Summon (DNT)"] = {
346756,
346757,
},
["Ping Ve'rayn (DNT)"] = {
346759,
},
["Gain Conduit Energy [DNT]"] = {
346760,
356732,
},
["Money Punch"] = {
346761,
},
["Sanitizing Cycle"] = {
346766,
366826,
366827,
},
["Stygian Abductor"] = {
346767,
346769,
},
["Search Body"] = {
346768,
},
["Grinding Bite"] = {
346770,
},
["Sudden Abduction"] = {
346771,
346773,
346779,
346780,
},
["Place Sky Chains"] = {
346772,
},
["Give Loot (DNT)"] = {
346774,
},
["Hoarding Research"] = {
346781,
347019,
},
["Sinstone Courier"] = {
346782,
},
["Keys to the Crypts"] = {
346783,
},
["[DNT] Check Achievements"] = {
346787,
},
["Eye of the Jailer: Winged Abductors"] = {
346789,
},
["Sintouched Blade"] = {
346790,
346792,
346793,
346794,
},
["Rending Roar"] = {
346807,
355256,
1307109,
},
["Sinstone Chest Looted [DNT]"] = {
346816,
},
["[DNT] Tormented"] = {
346817,
346855,
},
["Hunting Grounds"] = {
346820,
},
["Maw Dissolve In"] = {
346821,
},
["Quietus Strike"] = {
346822,
},
["Furious Cleave"] = {
346823,
},
["Teleport & Despawn"] = {
346825,
},
["Sanitizing Field"] = {
346828,
},
["Soul Brand"] = {
346835,
348177,
348178,
},
["[DNT] Achievement Tracking"] = {
346837,
346838,
346839,
346865,
},
["Talisman of Destined Defiance"] = {
346841,
346849,
346850,
346864,
},
["Alchemical Residue"] = {
346844,
},
["[DNT] Power Phase: 2"] = {
346851,
},
["[DNT] Power Phase: 3"] = {
346852,
},
["[DNT] Ping Soul"] = {
346858,
},
["Open (DNT)"] = {
346860,
},
["The Jailer's Mark"] = {
346871,
346875,
348168,
348169,
348187,
},
["Winged Abduction"] = {
346880,
346881,
},
["Two Left Feet"] = {
346891,
346912,
346932,
},
["Pinned"] = {
346909,
350569,
350665,
362352,
472005,
},
["Ring Bell [DNT]"] = {
346910,
346911,
},
["Endless Whispers"] = {
346914,
},
["Soul-Stabilizing Talisman"] = {
346917,
},
["Castellan's Fury"] = {
346933,
346934,
346935,
},
["Health Check (DNT)"] = {
346936,
},
["Twisted Pain"] = {
346937,
346939,
},
["Hold Jaw"] = {
346941,
},
["Buttons (DNT)"] = {
346943,
},
["Manifest Pain"] = {
346944,
346945,
},
["Mail Drop: Unstable Goods"] = {
346946,
},
["Active Portal Controller"] = {
346948,
},
["Crossbow Spawn"] = {
346951,
},
["Purged by Fire"] = {
346957,
346959,
346960,
346964,
347036,
348359,
348360,
359415,
},
["Nascent Shard"] = {
346958,
346982,
},
["Purging Field"] = {
346961,
},
["Money Order"] = {
346962,
346966,
346967,
},
["Cosmetic (DNT)"] = {
346963,
346965,
},
["Fleshcraft Activation Overlay"] = {
346968,
346970,
},
["[DNT] Summon Vault Defender"] = {
346971,
},
["Soul Shroud"] = {
346972,
},
["Nascent Soul"] = {
346977,
},
["Chain Letter"] = {
346979,
346981,
346984,
347025,
347071,
},
["Empowered Defense"] = {
346980,
347015,
1234686,
},
["Crushed Armor"] = {
346986,
374642,
},
["[DNT] Glimmerflies"] = {
346988,
},
["Reactive Slimeflesh"] = {
346989,
},
["Torment Vessel RP"] = {
346993,
},
["High-Tech Relocation"] = {
346994,
},
["[DNT] Bron Eject Launch to Point"] = {
346997,
347259,
},
["On the Lookout"] = {
346998,
},
["Give Conjured Refreshment [DNT]"] = {
347001,
347002,
347003,
347005,
347006,
347007,
347009,
347010,
347011,
347012,
},
["Construct Ability"] = {
347013,
},
["Titanic Deconversion"] = {
347014,
347028,
},
["Dummy Magic Nuke"] = {
347018,
},
["Sigil of the Unseen"] = {
347020,
},
["Tighter Stitching"] = {
347024,
347050,
},
["[DNT] Wave Tracking Aura"] = {
347026,
358821,
358822,
},
["[DNT] To the Moon"] = {
347027,
},
["Chain Letter V2"] = {
347029,
347030,
347031,
347041,
347114,
347513,
},
["Repaired: Bell 02 [DNT]"] = {
347032,
},
["Repaired: Bell 03 [DNT]"] = {
347033,
},
["Repaired: Bell 04 [DNT]"] = {
347034,
},
["Repaired: Bell 05 [DNT]"] = {
347035,
},
["[DNT] Hide North Widget"] = {
347038,
},
["[DNT] Hide South Widget"] = {
347039,
},
["[DNT] Mysteries of Death - Complete"] = {
347040,
},
["Stygian Infusion"] = {
347042,
},
["Chain Letter Spin"] = {
347043,
},
["Stygian Corruption"] = {
347044,
},
["[DNT] Jen's Test Trigger"] = {
347056,
},
["[DNT] Cleanup on Abandon"] = {
347061,
},
["[DNT] Mikanikos Vehicle Self Targetted"] = {
347063,
},
["[DNT] Bron Vent VFX"] = {
347067,
},
["Stygian Rune Tap"] = {
347073,
},
["Encased Riftwalker Essence"] = {
347080,
},
["Word of Recall"] = {
347086,
350687,
352763,
352764,
355318,
357919,
358713,
},
["Crystalline Assault"] = {
347090,
},
["Titanic Crash"] = {
347094,
},
["Stygian Detonation"] = {
347095,
347096,
},
["Security Shield"] = {
347097,
},
["Rockjaw Protector Summon (DNT)"] = {
347098,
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
["Apocalypse Catalyst"] = {
347112,
347133,
347144,
},
["Ritual Prism of Fortune"] = {
347113,
},
["Attack the Ossium Horror"] = {
347127,
},
["Husk Break"] = {
347128,
},
["Blackened Claws"] = {
347130,
347131,
},
["Exposure - Right"] = {
347134,
},
["Exposure - Top"] = {
347135,
},
["Exposure - Left"] = {
347136,
},
["Exposure - Bottom"] = {
347137,
},
["Exposure - Top Right"] = {
347138,
},
["Exposure - Top Left"] = {
347139,
},
["Exposure - Bottom Left"] = {
347140,
},
["Exposure - Bottom Right"] = {
347141,
},
["Wave of Trepidation"] = {
347143,
347145,
347146,
},
["Misery Conduit"] = {
347147,
347186,
},
["Triple Technique"] = {
347150,
347152,
348706,
348707,
352343,
1245751,
1245752,
1245756,
},
["Hook Swipe"] = {
347151,
348058,
353595,
353596,
},
["Focused Loathing"] = {
347154,
},
["Storm Squall"] = {
347156,
347157,
},
["Runesmithing"] = {
347158,
},
["Constructed Roar"] = {
347161,
},
["Winds of the Infinite"] = {
347162,
347382,
347383,
347398,
347401,
347521,
},
["Abomination - Moma Tomalin"] = {
347169,
},
["Kill Credit: Mawrat"] = {
347170,
},
["Heard Covenant Flavor Callout"] = {
347171,
},
["Throw Bastion Bottle"] = {
347172,
},
["Extra Sugary Fish Feast"] = {
347174,
347175,
347176,
347177,
},
["Caroling"] = {
347182,
347183,
1290303,
1331099,
},
["[DNT] Animation Aura"] = {
347187,
347188,
347189,
},
["Festive Gift"] = {
347190,
347192,
},
["Spread Holiday Cheer"] = {
347191,
},
["Elder's Sacrifice"] = {
347193,
},
["Visuals [DNT]"] = {
347194,
353850,
353893,
353913,
354418,
},
["Elder's Protection"] = {
347195,
},
["Summon Stanikos"] = {
347196,
},
["Theotar's Endless Roses"] = {
347197,
347198,
},
["Drag Geode (DNT)"] = {
347199,
347200,
},
["Romantic Candles"] = {
347201,
},
["Romantic Lighting"] = {
347202,
},
["Theotar's Alluring Cologne"] = {
347203,
},
["Theotar's Alluring Perfume"] = {
347204,
},
["Wrath of the Jailer"] = {
347208,
1234582,
},
["Stitched Fist"] = {
347209,
},
["Fueled by Violence"] = {
347213,
347214,
383103,
383104,
},
["Fanatical Barrier"] = {
347223,
},
["Flankstep"] = {
347225,
351225,
},
["test - ljs"] = {
347229,
},
["Mawrat of Unusual Velocity"] = {
347231,
},
["Maw-Touched Miasma"] = {
347232,
348065,
},
["Phantasmic Infuser"] = {
347233,
347234,
347235,
347236,
347237,
347238,
347239,
347240,
},
["Animated Levitating Chain"] = {
347241,
},
["Shadowed Rend"] = {
347242,
},
["Hollow Cry"] = {
347243,
},
["Abyssal Shear"] = {
347244,
},
["Stygian Void"] = {
347245,
347246,
347247,
},
["Lord of the Corpseflies"] = {
347250,
},
["Soaring Razorwing"] = {
347251,
},
["Activate Object - Open"] = {
347252,
369739,
},
["Activate Object - Close"] = {
347253,
369741,
},
["Vicious War Croaker"] = {
347255,
347256,
},
["Party Hat [DNT]"] = {
347257,
347258,
},
["Afterimage Cosmetics"] = {
347262,
},
["Quest Launch: BFA (DNT)"] = {
347264,
},
["Exclusion [DNT]"] = {
347267,
},
["Relocator"] = {
347268,
347272,
347275,
347276,
347300,
347301,
347302,
347303,
347309,
347310,
347311,
347312,
347729,
347730,
347731,
347732,
347803,
347804,
347805,
347806,
347821,
347823,
347824,
347825,
347838,
347994,
347996,
348261,
348262,
1245210,
},
["Chains of Eternity"] = {
347269,
347554,
347556,
350280,
354173,
},
["9.0 Oribos - Azeroth Visitors - Thassarian and Koltira - RA"] = {
347270,
},
["Annihilating Smash"] = {
347274,
},
["[DNT] Convo: Withering Presence Aggro"] = {
347278,
},
["[DNT] Convo: Withering Presence Mid-Fight"] = {
347279,
},
["Predator's Howl"] = {
347283,
},
["Unshakeable Dread"] = {
347286,
},
["[DNT] Cancel Convo: Icecrown Intro"] = {
347287,
},
["Fugitive Soul"] = {
347290,
},
["Oblivion's Echo"] = {
347291,
347292,
347454,
347512,
347518,
352997,
355386,
355387,
357621,
362568,
},
["Phylactery Death Cosmetic"] = {
347293,
347505,
},
["Progenitor Spawn Spell"] = {
347304,
},
["Progenitor Guardian Energy Drain"] = {
347305,
},
["Fusion Fire"] = {
347314,
},
["Energy Refraction: Offense"] = {
347321,
},
["Energy Core Cosmetics A"] = {
347328,
},
["Amplification Beam: Offense"] = {
347330,
347331,
},
["Disruption Pulse"] = {
347337,
},
["Disintegrated Reality"] = {
347361,
},
["The Jailer's Gaze"] = {
347369,
347939,
348313,
348314,
352342,
352344,
352346,
353630,
353636,
},
["Dance Area Trigger"] = {
347376,
},
["Sticky-Fingered Skeletal Hand"] = {
347378,
},
["[DNT] Energy Coloration"] = {
347380,
},
["Limbo"] = {
347384,
},
["Deploy Relocators"] = {
347392,
1245377,
1246898,
},
["Hurl Relocators"] = {
347396,
347397,
347997,
},
["Harrow"] = {
347404,
356310,
356314,
},
["[DNT] Dionae Defeated"] = {
347406,
},
["Dimensional Slide"] = {
347407,
347408,
347410,
347773,
},
["Search for Lost Memories"] = {
347413,
},
["Random Package Visual (Thunderfury)"] = {
347415,
},
["Infinite Rage"] = {
347416,
347417,
347519,
},
["Summon Hand Pet (DNT)"] = {
347420,
},
["Deadly Seas"] = {
347422,
347423,
354497,
},
["Relocators"] = {
347426,
358783,
},
["Safe Return to Shore"] = {
347430,
347431,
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
["[DNT] Summon Blocker"] = {
347453,
},
["Extra Lemony Herb Filet"] = {
347455,
347457,
},
["Generic Deity"] = {
347456,
},
["Eye of the Jailer: No Tier 5"] = {
347459,
},
["Shuri"] = {
347481,
347485,
347610,
352241,
354447,
1245579,
1245580,
1245583,
},
["Ravenomous"] = {
347491,
},
["Unrated PvP Item Level"] = {
347492,
347503,
356141,
356142,
},
["Skeleton Dead"] = {
347502,
},
["Windrunner"] = {
347504,
347602,
347604,
347605,
347606,
347957,
350426,
350737,
351187,
352211,
352303,
356191,
357216,
358847,
358848,
358964,
358975,
358981,
358990,
358993,
359135,
359471,
},
["The Final Pieces - Quest Kill Credit (DNT)"] = {
347506,
},
["Revive Add"] = {
347507,
},
["Extra Fancy Darkmoon Feast"] = {
347508,
347509,
347510,
347511,
},
["Sniper Volley"] = {
347516,
347517,
348551,
},
["Random Package Visual (Ardenweald)"] = {
347530,
},
["Random Package Visual (Bastion)"] = {
347531,
},
["Random Package Visual (Maldraxxus)"] = {
347532,
},
["Random Package Visual (Venthyr)"] = {
347533,
},
["Random Package Visual (Gold)"] = {
347534,
},
["Random Package Visual (Weapons)"] = {
347535,
},
["Tamed Mauler"] = {
347536,
},
["Flight Check"] = {
347540,
347547,
},
["Cancel Fade (DNT)"] = {
347541,
348310,
},
["Boss Death [DNT]"] = {
347542,
},
["Boss Despawn [DNT]"] = {
347543,
},
["End Wave 1 [DNT]"] = {
347544,
},
["End Wave 2 [DNT]"] = {
347545,
},
["Start Wave 1 [DNT]"] = {
347546,
},
["Ranger Shot"] = {
347548,
1236622,
},
["Start Trail [DNT]"] = {
347557,
377816,
},
["Ranger (Bow)"] = {
347560,
},
["Sprigganize"] = {
347565,
347573,
},
["[DNT] Delayed Credit: Calcis Escort"] = {
347574,
},
["[DNT] Credit: Calcis Escort"] = {
347575,
},
["[DNT] Bron Aggro Aura"] = {
347593,
},
["[DNT] Bron Immune CC Aura"] = {
347595,
},
["Sentry Neutralizer"] = {
347596,
},
["Carriage Knockdown"] = {
347598,
358841,
},
["Infused Ruby Tracking"] = {
347600,
347601,
},
["Banshee's Mark"] = {
347607,
467902,
},
["Sylvanas"] = {
347608,
348143,
349938,
350903,
350904,
350905,
350906,
350943,
351863,
351890,
351928,
352206,
352311,
352312,
352845,
353660,
353687,
354968,
354970,
355073,
355148,
355347,
355348,
355369,
355488,
355490,
355491,
355537,
356562,
356848,
356849,
356850,
356902,
357041,
357097,
357098,
357101,
357104,
357105,
357722,
357723,
357724,
357725,
357734,
357758,
357762,
357765,
357766,
357887,
358485,
358550,
358586,
358703,
358794,
358806,
358815,
358816,
358817,
358844,
358985,
359062,
359429,
359430,
359431,
366539,
400215,
421832,
},
["[DNT] Mikanikos Aura Transfer"] = {
347612,
},
["Quickblade"] = {
347623,
347744,
347780,
355830,
355831,
355832,
355833,
},
["[DNT] Dummy Do Nothing"] = {
347624,
},
["Energy Blade"] = {
347632,
347633,
},
["Energy Star"] = {
347635,
347636,
},
["Burning Impact (Audio Only) [DNT]"] = {
347640,
347641,
347642,
347643,
},
["Summon Phalynx"] = {
347644,
},
["Denathrius' Privilege"] = {
347649,
},
["Oribos - Portal Between Floors - UP - West"] = {
347651,
},
["Oribos - Portal Between Floors - UP - East"] = {
347659,
},
["Shadow Dagger"] = {
347670,
348089,
353935,
467741,
467745,
},
["Hungering Mist"] = {
347671,
347679,
347683,
347712,
347715,
347733,
347737,
347740,
347747,
347755,
352987,
353058,
354080,
354087,
354093,
356064,
},
["Necrotic Watch"] = {
347674,
},
["Guardian's Vigil"] = {
347680,
},
["[DNT] Maw VFX Test Controller"] = {
347689,
},
["[DNT] Maw VFX Test"] = {
347691,
347692,
347693,
347695,
347697,
347699,
},
["General Draven's Might"] = {
347698,
347700,
},
["Recall Relocators"] = {
347705,
347706,
347708,
347998,
},
["Kill Credit: Security Selected [DNT]"] = {
347707,
},
["Kill Credit: Refreshment Selected [DNT]"] = {
347709,
},
["Kill Credit: Entertainment Selected [DNT]"] = {
347710,
},
["Kill Credit: Decoration Selected [DNT]"] = {
347711,
},
["Letter Opener"] = {
347716,
},
["Fission Core"] = {
347717,
},
["Kassir: +10 Bonus Happiness [DNT]"] = {
347722,
},
["Flock!"] = {
347727,
347728,
347743,
},
["Portal Dissolve Out"] = {
347734,
358807,
},
["Open Package"] = {
347738,
},
["Release Animals"] = {
347739,
},
["Music (DNT)"] = {
347753,
347890,
347892,
348163,
},
["Relic of the First Ones"] = {
347760,
},
["[DNT] Hit Stalkers"] = {
347770,
},
["Expedited"] = {
347771,
},
["Expedited Zone"] = {
347772,
},
["Spam Filter"] = {
347775,
},
["Hand of the Jailer"] = {
347795,
353618,
},
["Barbed Arrow"] = {
347807,
351000,
},
["Beryl Shardhide"] = {
347810,
},
["Sapphire Skyblazer"] = {
347812,
},
["Fireplume Phoenix"] = {
347813,
},
["Mail Shoot"] = {
347814,
347822,
},
["Ashen Catalyst"] = {
347819,
390370,
390371,
},
["Finish Line"] = {
347830,
1285729,
},
["Slowed Time"] = {
347850,
358791,
},
["[DNT] 9.0 Shadowlands - Steward Song Controller - RTPC Aura"] = {
347853,
},
["[DNT] Credit: Cauldron Escort"] = {
347856,
347857,
},
["[DNT] Flash"] = {
347863,
},
["[DNT] Crowd Meter"] = {
347900,
},
["Veiled Augmentation"] = {
347901,
},
["Junk Mail"] = {
347902,
347903,
},
["Runecarver RTC - Breaking Free - Broadcast (DNT)"] = {
347911,
},
["Dummy Package Missile"] = {
347922,
},
["Cosmetic Letter Spit"] = {
347931,
347932,
},
["Smashed Package Throw"] = {
347938,
347942,
},
["Destroy Mail"] = {
347956,
347959,
},
["Keeper's Protection"] = {
347958,
},
["Rotary Body Armor"] = {
347964,
347992,
353422,
365745,
},
["Warlord Lt Safety Aura"] = {
347987,
},
["Ten of Towers"] = {
347988,
347990,
347991,
352787,
354172,
},
["Warlord Charges Door"] = {
347995,
},
["Recently Spoke"] = {
348000,
},
["Ping Random Unique Customer"] = {
348001,
348002,
},
["Detain"] = {
348003,
},
["Postage Stamp"] = {
348008,
},
["Ranger (Dagger)"] = {
348010,
},
["Holding Sack"] = {
348015,
},
["Cosmetic Ground Sit/UseStanding Breakable - RZN"] = {
348016,
},
["Irate"] = {
348022,
},
["[DNT] Switch Seats"] = {
348030,
398956,
398957,
},
["Eye Bolt"] = {
348054,
348070,
348737,
348981,
351141,
355747,
358271,
},
["VO Aura"] = {
348057,
},
["Twisted Samophlange"] = {
348059,
},
["Positive Samophlanging"] = {
348060,
348061,
},
["Quickened Time"] = {
348062,
348171,
},
["Disembodied Mystic Hands"] = {
348063,
348068,
348073,
356919,
},
["Check for Toys & Pets"] = {
348066,
},
["Soul Fracture"] = {
348071,
348072,
348076,
358611,
358613,
358616,
362565,
},
["Assailing Lance"] = {
348074,
},
["Network Maintenance [DNT]"] = {
348079,
},
["Amplification: Defense Matrix"] = {
348082,
},
["[DNT] Dummy Spell"] = {
348086,
1236316,
1237358,
1240495,
1240536,
1287361,
1294128,
1294129,
1294247,
},
["Call Earth"] = {
348092,
348093,
351840,
351841,
352842,
354575,
354576,
354577,
355064,
},
["Anima Tower"] = {
348101,
348104,
348110,
348111,
348112,
},
["Siphoning Anima..."] = {
348103,
},
["Anima Tower A"] = {
348105,
},
["Maw Powers"] = {
348106,
352276,
},
["Anima Tower B"] = {
348113,
},
["Anima Tower C"] = {
348114,
},
["Anima Tower D"] = {
348115,
},
["Purge Maw Powers"] = {
348116,
348120,
},
["Stygian Ejection"] = {
348117,
348118,
350066,
},
["Gracious Guest"] = {
348119,
},
["Ride Spell Right"] = {
348126,
353415,
},
["Rearm Right"] = {
348127,
},
["Fully Armed"] = {
348128,
},
["Body Armor Left Cosmetic"] = {
348129,
353423,
365746,
},
["Body Armor"] = {
348130,
348282,
353220,
},
["Hymnal of the Path"] = {
348135,
348140,
348141,
},
["Lyre of Sacred Purpose"] = {
348136,
348137,
},
["Instructor's Divine Bell"] = {
348138,
348139,
367896,
},
["[DNT] Leap Of Faith Cooldown Reset"] = {
348142,
},
["Jeremy's Scene With Text"] = {
348144,
},
["Rive"] = {
348145,
353375,
353417,
353418,
353419,
353504,
353510,
353519,
358431,
443921,
444045,
451378,
1233984,
1233986,
},
["Banshee Form"] = {
348146,
350564,
352690,
353224,
359361,
},
["Channel Ice"] = {
348147,
348148,
351837,
351838,
352843,
354476,
354573,
354574,
355060,
},
["[DNT] Launch 8.3 Breadcrumb Quest"] = {
348158,
},
["Congealed Surge"] = {
348160,
},
["Wandering Ancient"] = {
348162,
},
["Tempered Time"] = {
348173,
348174,
348695,
},
["Bonus Objective Quest Started (DNT)"] = {
348186,
},
["[DNT] Through the Mirror"] = {
348196,
},
["POI Information 001"] = {
348200,
},
["POI Information 002"] = {
348202,
},
["[DNT] Destination Marker"] = {
348203,
348228,
348229,
348230,
361729,
},
["POI Information 003"] = {
348204,
},
["POI Information 004"] = {
348205,
},
["POI Information 005"] = {
348206,
},
["POI Information 006"] = {
348207,
},
["POI Information 007"] = {
348208,
},
["POI Information 008"] = {
348209,
},
["POI Information 009"] = {
348210,
},
["POI Information 010"] = {
348211,
},
["POI Information 011"] = {
348212,
},
["POI Information 012"] = {
348213,
},
["POI Information 013"] = {
348214,
},
["POI Information 014"] = {
348215,
},
["POI Information 015"] = {
348216,
},
["POI Information 016"] = {
348217,
},
["POI Information 017"] = {
348218,
},
["POI Information 018"] = {
348219,
},
["POI Information 019"] = {
348220,
},
["POI Information 020"] = {
348221,
},
["[DNT] Passenger Protection Aura"] = {
348223,
},
["Dormant Valor"] = {
348236,
},
["Conversation (DNT)"] = {
348237,
348238,
348239,
348240,
351988,
372695,
373289,
394756,
1287506,
1287713,
1287918,
1292167,
1292168,
1292176,
1292181,
1292183,
1292186,
},
["Chromie Time Ejection"] = {
348248,
},
["Grid Init"] = {
348253,
},
["On Spikes"] = {
348256,
348257,
},
["Spike Floor Precast Anim"] = {
348258,
},
["Spike Floor Cast Anim"] = {
348259,
},
["Activate Spike Stalkers"] = {
348260,
},
["[DNT] Leap Into Battle"] = {
348269,
},
["Targeted Annihilation"] = {
348273,
348384,
},
["Purge Powers"] = {
348287,
348288,
},
["Maw Power"] = {
348289,
},
["Large Tower"] = {
348291,
},
["Small Tower"] = {
348292,
},
["[DNT] Boundary Fallback"] = {
348294,
},
["[DNT] Boundary Crowd Shove"] = {
348295,
},
["[DNT] Crowd Checker"] = {
348296,
},
["[DNT] Send Wave 01"] = {
348297,
},
["[DNT] Send Wave 02"] = {
348298,
},
["Ranger Strike"] = {
348299,
},
["Spike Traps Ripple"] = {
348301,
},
["[DNT] Bron Threat Transfer"] = {
348306,
},
["[DNT] Drumset EAB"] = {
348308,
},
["Spike Pattern 01: Alternating Checkboard"] = {
348316,
},
["Wakeru"] = {
348326,
348333,
},
["Make it Rain!"] = {
348330,
1214453,
1214454,
1214455,
1214457,
},
["Rain Override"] = {
348332,
},
["Refraction Field"] = {
348334,
348339,
348340,
348353,
},
["[DNT] Energy Regen"] = {
348336,
},
["Spike Pattern 02: Collapsing Square"] = {
348351,
},
["[DNT] Hide Summons"] = {
348352,
},
["[DNT] Spike Balls Area Trigger"] = {
348354,
},
["Containment Cell Floor"] = {
348358,
},
["Spiked Ball"] = {
348363,
350806,
350872,
},
["Jeremy's Test Path Spell"] = {
348368,
},
["Jeremy's Test Taxi Path Visual Start"] = {
348369,
},
["Jeremy's Test Taxi Path Visual End"] = {
348370,
},
["[DNT] Hit Notes"] = {
348375,
},
["[DNT] Despawn Timer"] = {
348376,
},
["[DNT] Hold Aura"] = {
348377,
},
["Energy Core Spawn Spell"] = {
348378,
},
["Amplification Beam: Defense"] = {
348379,
348380,
},
["Defense Matrix Missiles"] = {
348381,
348382,
348383,
},
["[DNT] Denathrius Door Collision Safety"] = {
348388,
},
["Spike Bumper"] = {
348390,
},
["Soul Shard Cosmetic"] = {
348395,
362421,
},
["Azerite Aura Removal"] = {
348396,
},
["[DNT] Check Stage Positions"] = {
348397,
359438,
},
["[DNT] Exit Instance"] = {
348404,
348405,
},
["Key of Eyes"] = {
348408,
},
["Legendary Crafting"] = {
348409,
},
["Memory of N'zoth"] = {
348416,
},
["Piercing Wail"] = {
348428,
445207,
},
["Copy Image"] = {
348429,
348430,
362419,
362420,
},
["Remove Soul Shard"] = {
348431,
349021,
},
["[DNT] Orange Rune Pick Up"] = {
348435,
},
["Bypass Code: Helvete"] = {
348437,
},
["[DNT] Security Panel Trigger"] = {
348438,
},
["[DNT] Hologram"] = {
348441,
},
["Bypass Code: Lys"] = {
348447,
},
["Bypass Code: Skog"] = {
348449,
},
["Bypass Code: Fryse"] = {
348450,
},
["Bypass Code: Morke"] = {
348451,
},
["[DNT] Yellow Rune Pick Up"] = {
348452,
},
["[DNT] Green Rune Pick Up"] = {
348453,
},
["[DNT] Blue Rune Pick Up"] = {
348454,
},
["[DNT] Purple Rune Pick Up"] = {
348455,
},
["Flameclasp Trap"] = {
348456,
348460,
348461,
359261,
359487,
},
["Tachyon Jump Left"] = {
348457,
},
["Tachyon Jump Right"] = {
348458,
},
["Soul Mine"] = {
348462,
359110,
359111,
},
["Flameclasp Eruption"] = {
348463,
356870,
},
["Lingering Cloak of Ve'nari"] = {
348464,
348466,
},
["Capture Target Area Trigger"] = {
348469,
},
["Movement Force Periodic"] = {
348470,
348471,
350147,
350148,
350149,
350150,
},
["Vigilant Defender"] = {
348472,
},
["Torment's Grasp"] = {
348474,
350144,
350145,
350151,
},
["Spiked Doom"] = {
348475,
},
["Spectrophasic Reanimation Backfire"] = {
348478,
},
["Idle Anim Replacement"] = {
348480,
1240591,
},
["Notched Axe Head"] = {
348482,
},
["Tarnished Medallion"] = {
348483,
348484,
348485,
},
["Exploding Munitions"] = {
348497,
},
["Powder Keg Tossing"] = {
348499,
348500,
348705,
},
["Powder Keg Toss"] = {
348501,
348502,
},
["Seal of Vengeance"] = {
348506,
348507,
},
["Reverberating Hammer"] = {
348508,
348513,
348520,
356317,
359035,
},
["[DNT] Green Verification Aura"] = {
348509,
},
["[DNT] Yellow Verification Aura"] = {
348510,
},
["Bloodgorged Leech"] = {
348511,
348512,
},
["[DNT] Orange Verification Aura"] = {
348514,
},
["[DNT] Blue Verification Aura"] = {
348515,
},
["[DNT] Purple Verification Aura"] = {
348516,
},
["[DNT] Bypass Channel Orange"] = {
348521,
},
["[DNT] Bypass Channel Yellow"] = {
348522,
},
["[DNT] Bypass Channel Green"] = {
348525,
},
["[DNT] Bypass Channel Blue"] = {
348526,
},
["[DNT] Bypass Channel Purple"] = {
348527,
},
["Teleport: The Necrotic Wake"] = {
348529,
},
["Teleport: Plaguefall"] = {
348531,
},
["Teleport: Mists of Tirna Scithe"] = {
348533,
},
["Teleport: Spires of Ascension"] = {
348535,
},
["Teleport: Theater of Pain"] = {
348536,
},
["Teleport: De Other Side"] = {
348537,
},
["Teleport: Sanguine Depths"] = {
348538,
},
["Refilling Elixir of Life"] = {
348541,
348542,
348543,
},
["[DNT] Titan Console Display"] = {
348544,
},
["Orb of Replenishment"] = {
348545,
348546,
348548,
},
["[DNT] Break Free"] = {
348549,
},
["[DNT] Guitar EAB"] = {
348552,
},
["[DNT] Interact with Instrument"] = {
348553,
},
["Override Energy Bar Color (Grey)"] = {
348555,
},
["Grummlepouch"] = {
348560,
},
["Squibbles"] = {
348561,
},
["[DNT] Note Stacks"] = {
348563,
},
["Throw Drink"] = {
348566,
},
["Jazzy"] = {
348567,
350319,
},
["Infinite Interlude"] = {
348568,
},
["Soul Smash"] = {
348578,
348579,
},
["Activate Spikes"] = {
348583,
},
["Kill Credit: Soulbind with Dreamweaver"] = {
348589,
},
["Kill Credit: Soulbind with Korayn"] = {
348590,
},
["Spike Pattern Intermediary"] = {
348598,
355110,
355527,
355531,
355532,
359193,
},
["Dwarven Leap"] = {
348601,
},
["Rot Anima"] = {
348603,
348743,
},
["Pool of Lightning"] = {
348606,
348608,
},
["Lightning Column"] = {
348609,
348610,
},
["Hinterland Blast"] = {
348611,
348612,
348613,
},
["Hammerang"] = {
348614,
348615,
348616,
348657,
348658,
348659,
},
["[DNT] Bron Driver Record Aura"] = {
348624,
},
["Teleblink"] = {
348625,
},
["Desecrating Shot"] = {
348626,
348627,
350652,
356377,
356378,
356379,
},
["Stygia Dowsing"] = {
348628,
},
["Dark Evocation"] = {
348629,
352530,
354162,
355124,
355125,
355449,
},
["Visual (DNT)"] = {
348630,
},
["Siphon Stygia"] = {
348633,
348713,
348714,
},
["[DNT] Path of Ascension Scenario Disconnect Protect"] = {
348636,
},
["GGO - Test Spell - Shield"] = {
348637,
},
["Return of the Damned"] = {
348638,
},
["Broker Curator Teleport Impact [DNT]"] = {
348641,
},
["Crashing Darkness"] = {
348648,
348649,
348650,
1246584,
1246730,
},
["Dark Evocation Cosmetic"] = {
348651,
357954,
},
["Soul Shard Pickup"] = {
348652,
348653,
},
["Jump to Pedestal"] = {
348664,
},
["Intermission Spike Trap On Enter (DEPRECATED)"] = {
348665,
},
["Test Spewl"] = {
348715,
},
["Soul Ignition (Test)"] = {
348718,
},
["[DNT] Ride Strafe Vehicle"] = {
348719,
349020,
},
["[DNT] Cancel Tribute Tracking Aura"] = {
348720,
},
["Lethal Shot"] = {
348726,
},
["Cosmetic Arm Left"] = {
348728,
},
["Cosmetic Arm Right"] = {
348729,
},
["Cosmetic Arms Both"] = {
348730,
},
["Push Torment Chamber: Thrall"] = {
348732,
},
["Broker Curator MoveForce Reduction [DNT]"] = {
348741,
},
["Vicious War Gorm"] = {
348769,
348770,
},
["Glacial Shard"] = {
348774,
348777,
},
["Cosmetic Spawn Spell"] = {
348781,
359107,
},
["Threat Appraisal"] = {
348784,
},
["Enter the Phylactery"] = {
348785,
351908,
352190,
354539,
},
["Rage Energy Bar"] = {
348786,
},
["Phylactery"] = {
348787,
348790,
352199,
},
["Cantaric Protolock"] = {
348792,
365840,
366107,
},
["Exit the Phylactery"] = {
348794,
351923,
351924,
352194,
354591,
},
["Darkened Hail"] = {
348797,
348798,
},
["Stygian Darkshield"] = {
348805,
},
["Open Window: Tuskarr Foundation [DNT]"] = {
348849,
},
["Choice: Fishing Raft (Tuskarr) [DNT]"] = {
348850,
},
["Choice: Dummy [DNT]"] = {
348851,
},
["Tuskarr Fishing Raft"] = {
348852,
348854,
},
["Summon: Fishing Raft [DNT]"] = {
348853,
},
["Pungent Seal Whey"] = {
348855,
},
["Ancestral Incense"] = {
348857,
},
["Sleep Fishing"] = {
348858,
},
["Fishing Raft (Construction) [DNT]"] = {
348860,
},
["Site: Foundation (Tuskarr) [DNT]"] = {
348861,
},
["Summon: Platform (Tuskarr) [DNT]"] = {
348862,
},
["Summon: Banner (Tuskarr) [DNT]"] = {
348863,
},
["Summon: Spell Focus (Tuskarr) [DNT]"] = {
348864,
},
["Summon: Fish Rack (Tuskarr) [DNT]"] = {
348866,
},
["Necrotic Cohesion"] = {
348867,
348873,
348880,
348883,
348886,
348887,
348889,
348890,
},
["Conduits"] = {
348869,
},
["Knockback All Nearby (Construction Site Spawn) [DNT]"] = {
348884,
},
["Dest Selector [DNT]"] = {
348888,
},
["Extreme Scope Rifle Zoom In"] = {
348893,
},
["Extreme Scope Rifle"] = {
348894,
348914,
348918,
348922,
348937,
348938,
348939,
348941,
348945,
348950,
348956,
348973,
},
["Summon: Fishing Pole (Tuskarr) [DNT]"] = {
348895,
},
["Summon: Small Basket (Tuskarr) [DNT]"] = {
348897,
},
["Summon: Large Basket (Tuskarr) [DNT]"] = {
348898,
},
["Summon: Tacklebox (Tuskarr) [DNT]"] = {
348899,
},
["Fishing Raft (Built) [DNT]"] = {
348901,
},
["Construction Done: Ping [DNT]"] = {
348902,
},
["Desolate Chitin"] = {
348904,
},
["Construction Finished [DNT]"] = {
348906,
},
["Ethereal Wildseed"] = {
348908,
348909,
},
["Frigid Wildseed"] = {
348910,
348911,
},
["Summon: Fishing Raft (Interact) [DNT]"] = {
348913,
},
["Summon: Tuskarr Fisher [DNT]"] = {
348917,
348920,
},
["Summon: Foreman (Tuskarr) [DNT]"] = {
348924,
},
["Eating Fish"] = {
348925,
},
["Summon: Fish Lamppost (Tuskarr) [DNT]"] = {
348927,
},
["Raft Launch [DNT]"] = {
348932,
},
["Periodic: On Water Check [DNT]"] = {
348934,
},
["Remove: 2 Infused Rubies [DNT]"] = {
348935,
},
["Extreme Scope Rifle Zoom Out"] = {
348936,
348946,
},
["Extreme Scope Rifle (Visual Effect)"] = {
348954,
},
["Intro Phase 1 Conversation"] = {
348960,
},
["Chainshard Grenade"] = {
348963,
},
["Felspinner Nest"] = {
348964,
},
["Chainshard Explosion"] = {
348965,
348966,
348967,
348968,
},
["Foreboding Fog"] = {
348971,
},
["Teleport to Halls of Atonement -> SOUTH"] = {
348975,
},
["Teleport to Halls of Atonement -> NORTH"] = {
348976,
},
["Looted Antonement Crypt Key [DNT]"] = {
348982,
},
["Warmonger Shackles"] = {
348985,
},
["Warmonger Shackle"] = {
348986,
348987,
348988,
348989,
348990,
350485,
350778,
350927,
351133,
352769,
353197,
353198,
358842,
},
["Confirm [DNT]"] = {
348991,
348993,
348994,
348995,
348996,
348997,
348998,
348999,
349000,
349001,
358681,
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
359566,
},
["[DNT] Energy Timer"] = {
349004,
},
["Bid"] = {
349015,
},
["[DNT] Vehicle Check"] = {
349016,
349018,
},
["Bid Button"] = {
349017,
},
["Cancel Bid Button"] = {
349019,
},
["Summon: Choice Interact (Tuskarr) [DNT]"] = {
349023,
},
["Summon: Construction Interact (Tuskarr) [DNT]"] = {
349024,
},
["Summon: Vignette (Fishing Raft) [DNT]"] = {
349025,
},
["Guitar Riff"] = {
349026,
},
["Titanic Death Gaze"] = {
349028,
349030,
349031,
349035,
352811,
352812,
352814,
352826,
},
["Objective: Collect Wood [DNT]"] = {
349032,
},
["Objective: Collect Rope [DNT]"] = {
349033,
},
["Objective: Collect Fishing Gear [DNT]"] = {
349034,
},
["Summon: Wood Pile (Tuskarr) [DNT]"] = {
349036,
},
["Summon: Rope (Tuskarr) [DNT]"] = {
349037,
},
["Summon: Fishing Gear (Tuskarr) [DNT]"] = {
349038,
},
["Check: Wood Pile (Tuskarr) [DNT]"] = {
349040,
},
["Check: Rope (Tuskarr) [DNT]"] = {
349041,
},
["Check: Fishing Gear (Tuskarr) [DNT]"] = {
349042,
},
["Free Conduit Energy [DNT]"] = {
349043,
},
["Construction Site Hauler"] = {
349044,
},
["Controller: Gathering [DNT]"] = {
349045,
},
["Icy Floor"] = {
349050,
349053,
349139,
349150,
1236214,
},
["[DNT] Listened to Briefing"] = {
349052,
},
["Summon Mechanical Dragon"] = {
349062,
349078,
},
["[DNT] Portal Opened"] = {
349075,
},
["Portal to Tranquillien"] = {
349076,
},
["Nullifier Grenade"] = {
349087,
},
["Energy Cage"] = {
349091,
357150,
357832,
},
["Darkmoon Dance Competition - Play Scene - Normal Difficulty"] = {
349094,
},
["Summon: Lord Renard[DNT]"] = {
349097,
},
["Arcing Radiance"] = {
349101,
},
["Echo of the Shadowlands"] = {
349102,
},
["Chicken Dance"] = {
349103,
349633,
},
["Power Spin"] = {
349104,
349635,
},
["Fist Pump"] = {
349105,
349636,
},
["Dapper Human Disguise"] = {
349107,
365767,
},
["Wimp Out"] = {
349108,
},
["Gather: Check Materials [DNT]"] = {
349112,
},
["Teleport!"] = {
349116,
366105,
},
["Gather: Turn In Materials [DNT]"] = {
349126,
},
["Mechanical Dragon Descend"] = {
349128,
349227,
349491,
},
["Mechanical Dragon Climb"] = {
349129,
349224,
349489,
},
["Radiant Bolt"] = {
349141,
},
["Carrying Rope"] = {
349144,
},
["Carrying Fishing Gear"] = {
349148,
},
["Lord Renard's Entourage"] = {
349151,
349252,
},
["Summon: Lord Renard [DNT]"] = {
349153,
},
["Mechanical Dragon"] = {
349155,
},
["Mechanical Dragon - Climb Trigger"] = {
349165,
},
["Mechanical Dragon - Volume1 - Main"] = {
349173,
},
["Mechanical Dragon - Path X-2"] = {
349174,
},
["Mechanical Dragon - Upper to Mid Via Offramp"] = {
349175,
},
["Sanguine Blessing"] = {
349176,
},
["[DNT] Southeast Arrival"] = {
349182,
},
["[DNT] Southwest Arrival"] = {
349183,
},
["[DNT] North Arrival"] = {
349188,
},
["Remove Disguise Allowed [DNT]"] = {
349245,
},
["Cancel All Auras [DNT]"] = {
349251,
},
["Cancel Entourage [ DNT]"] = {
349253,
},
["Disguise and Summon (dnt)"] = {
349254,
},
["Mechanical Dragon - Volume2"] = {
349255,
},
["Summon: Lady Renata [DNT]"] = {
349256,
},
["Mechanical Dragon - Path 2-3"] = {
349257,
},
["Phase 2 Intro Conversation"] = {
349268,
},
["Throw Ranseur"] = {
349270,
},
["Ranseur Ready"] = {
349271,
},
["Ready Ranseur"] = {
349273,
},
["Phase 2 Robot Activation Conversation"] = {
349280,
},
["Construction Done: Remove Auras [DNT]"] = {
349281,
},
["Whistlewind Monitor [DNT]"] = {
349282,
349348,
},
["Whistlewind Hook [DNT]"] = {
349291,
349303,
349329,
},
["Summon Amalgam of Wrath"] = {
349294,
},
["Whistlewind Hook"] = {
349300,
349378,
349430,
349462,
},
["Visuals: Carrying Rope [DNT]"] = {
349304,
},
["Visuals: Carrying Wood [DNT]"] = {
349312,
},
["Visuals: Carrying Fishing Gear [DNT]"] = {
349314,
},
["Windcurrent Hook"] = {
349315,
},
["Moustache-I-Fy!"] = {
349322,
349323,
349369,
349371,
349525,
349526,
366478,
366515,
366527,
},
["Edge of Annihilation Weapon Cosmetic"] = {
349333,
},
["Objective: Kill Attackers [DNT]"] = {
349334,
},
["Objective: Kill Boss [DNT]"] = {
349335,
},
["Controller: Defend [DNT]"] = {
349336,
},
["Construction Site Guard"] = {
349338,
},
["Ring of Determination"] = {
349342,
349343,
},
["[DNT] Ring of Determination - Down"] = {
349349,
},
["[DNT] Ring of Determination - Up"] = {
349350,
},
["Mustache-I-Fy!"] = {
349352,
349353,
349524,
},
["[DNT] Entered Ring"] = {
349357,
},
["Travel"] = {
349367,
349426,
},
["Bell Boost"] = {
349396,
349453,
},
["Broker Traversal Enhancer"] = {
349397,
},
["Corruption Transformation"] = {
349405,
},
["Domination Chains"] = {
349419,
349451,
349458,
352317,
352318,
352319,
356650,
356769,
},
["Check: Wave Attackers (Tuskarr) [DNT]"] = {
349421,
},
["Summon: Murloc (Melee) [DNT]"] = {
349423,
},
["Summon: Murloc (Caster) [DNT]"] = {
349424,
},
["Check: Boss (Tuskarr) [DNT]"] = {
349427,
},
["Summon: Murloc King [DNT]"] = {
349433,
},
["[DNT] Race Won"] = {
349442,
368176,
},
["Cancel Alleria Moustache override [DNT]"] = {
349454,
},
["Cancel Bird Moustache Override [DNT]"] = {
349455,
},
["[DNT] Race Started"] = {
349460,
},
["Summon Salandria"] = {
349465,
},
["Training Salandria"] = {
349466,
},
["Ping Vandellor"] = {
349468,
},
["Ping Salandria"] = {
349476,
},
["Sinister Ring"] = {
349477,
349481,
},
["Gluttonous Feast"] = {
349496,
349498,
349628,
349629,
350013,
},
["Wind Bullet"] = {
349503,
},
["Credit: Valley of Heroes 01 [dnt]"] = {
349509,
},
["Credit: Valley of Heroes 00 [dnt]"] = {
349511,
},
["Credit: Valley of Heroes 02 [dnt]"] = {
349513,
},
["Credit: Valley of Heroes 03 [dnt]"] = {
349514,
},
["Objective: Stomp Pests [DNT]"] = {
349516,
},
["Construction Site Exterminator"] = {
349517,
},
["Controller: Stomp [DNT]"] = {
349518,
},
["Check: Pests (Tuskarr) [DNT]"] = {
349519,
},
["Summon: Rat [DNT]"] = {
349520,
},
["Summon: Snail [DNT]"] = {
349521,
},
["Pest Stomp"] = {
349527,
349528,
},
["Cancel turalyon Moustache override [DNT]"] = {
349529,
},
["Pest Boot"] = {
349530,
349531,
},
["Site: Foundation (Gnoll Monster) [DNT]"] = {
349541,
},
["Choice: Cages (Gnoll Monster) [DNT]"] = {
349543,
},
["Cages (Construction) [DNT]"] = {
349545,
},
["Cages (Built) [DNT]"] = {
349546,
},
["Summon:  Platform (Gnoll) [DNT]"] = {
349548,
},
["[DNT] Brew 1"] = {
349549,
},
["[DNT] Ranseur Discussion"] = {
349550,
},
["Hold Scanner"] = {
349552,
},
["[DNT] Brew 2"] = {
349554,
},
["[DNT] Brew 3"] = {
349555,
},
["Mechanical Dragon Boosters"] = {
349557,
349668,
},
["[DNT] Brew 4"] = {
349558,
},
["[DNT] Brew 5"] = {
349559,
},
["Aegis of Protection"] = {
349562,
372298,
403654,
},
["Mount Charger"] = {
349567,
},
["Mechanical Dragon - Upper to Mid - Dive"] = {
349583,
},
["Mechanical Dragon - Upper To Mid - Dive"] = {
349592,
},
["Mechanical Dragon - Path 1-1b Cut Right"] = {
349596,
},
["Mechanical Dragon - Volume1 - Cut Right"] = {
349608,
},
["[DNT] Push Engraver"] = {
349611,
},
["Credit: General Hammond [dnt]"] = {
349622,
},
["Winthorpe Whistlewind"] = {
349631,
349649,
},
["Gluttonous Consumption"] = {
349637,
},
["Grip of Hunger"] = {
349653,
349658,
349663,
},
["Mechanical Dragon Azerite Blast"] = {
349665,
349673,
349732,
349742,
349758,
},
["[DNT] Final Strike"] = {
349670,
},
["[DNT] Ping Thurgaden"] = {
349676,
},
["Construction Started [DNT]"] = {
349743,
},
["Foundation Spawned  [DNT]"] = {
349745,
},
["Summon: Gnoll Foreman [DNT]"] = {
349749,
},
["Summon: Construction Table (Gnoll Monster) [DNT]"] = {
349751,
},
["Summon: Cage (Gnoll) [DNT]"] = {
349752,
},
["Summon: Banner (Gnoll) [DNT]"] = {
349756,
},
["Summon: Barrel (Gnoll) [DNT]"] = {
349763,
},
["Summon: Crate (Gnoll) [DNT]"] = {
349764,
},
["Summon: Bag (Gnoll) [DNT]"] = {
349765,
},
["Summon: Awning (Gnoll) [DNT]"] = {
349766,
},
["Objective: Workers [DNT]"] = {
349768,
},
["Controller: Workers (Monster) [DNT]"] = {
349769,
},
["Check: Gnoll Worker (Monster) [DNT]"] = {
349770,
},
["Sax Solo"] = {
349771,
},
["[DNT] Vocal EAB"] = {
349772,
},
["[DNT] Trumpet EAB"] = {
349788,
},
["Trumpet Slide"] = {
349789,
},
["Appraisal Report"] = {
349793,
},
["GGO - Test - Line Attack"] = {
349795,
},
["Grand Consumption"] = {
349797,
349798,
349800,
349801,
349803,
349808,
},
["[DNT] Spawn Dissolve + Bats"] = {
349809,
},
["_JKL - test"] = {
349810,
},
["Test Item Creation"] = {
349812,
},
["Centurion Part"] = {
349820,
349828,
349833,
},
["Construct Part"] = {
349821,
349822,
349825,
349829,
349830,
349831,
349832,
349834,
349835,
349837,
349838,
353764,
},
["Vicious Warstalker"] = {
349823,
349824,
},
["[DNT] Note spawning"] = {
349827,
},
["Boost 2.0 [Hunter] - Grant Generic Hunter Pet"] = {
349836,
},
["Energy Barrier Matrix"] = {
349839,
349841,
349913,
349930,
},
["Foreman Killed: Ping [DNT]"] = {
349842,
},
["Necrotic Charge"] = {
349845,
},
["Control Overcharged Centurian"] = {
349846,
},
["Summon Overcharged Centurion"] = {
349847,
349849,
},
["Summoned Necrotic Bulwark - Abandon Vehicle"] = {
349848,
},
["Summon Necrotic Bulwark U.I"] = {
349851,
},
["Anima Blossom"] = {
349852,
350417,
350430,
350432,
350434,
},
["Purestep Ascension"] = {
349853,
},
["DNT - Test Spell for Descriptions"] = {
349856,
},
["Cowl of Influence"] = {
349859,
},
["Stygia Delirium"] = {
349864,
},
["Maintain Souls"] = {
349870,
349871,
},
["Stygia Dowser"] = {
349872,
},
["Fully Charged Blast"] = {
349874,
350288,
350289,
350425,
},
["[DNT] Rampart Loc 1"] = {
349875,
},
["[DNT] Rampart Loc 2"] = {
349876,
},
["Pain Cone A"] = {
349879,
},
["Pain Cone B"] = {
349880,
},
["Pain Cone C"] = {
349881,
},
["Pain Cone D"] = {
349882,
},
["[DNT] Rampart Loc 3"] = {
349883,
},
["Pain Cone Picker"] = {
349888,
},
["[DNT] No Parry"] = {
349892,
},
["[DNT] Client A - Perdition Hold"] = {
349894,
349903,
},
["[DNT] Client B - Perdition Hold"] = {
349896,
349904,
},
["[DNT] Client C - Perdition Hold"] = {
349899,
349905,
},
["[DNT] Client D - Perdition Hold"] = {
349901,
},
["Runic Displacement"] = {
349906,
},
["Orb of Torment"] = {
349908,
349909,
350676,
},
["Keeper's Chain"] = {
349910,
349920,
},
["[DNT] Uther Vehicle"] = {
349914,
},
["Test Sound - Broker Music Short Activate [DNT]"] = {
349915,
},
["Weathered Runestone"] = {
349916,
349917,
351074,
},
["Summon Assassins"] = {
349922,
351124,
351125,
351126,
351127,
},
["Test Sound - Broker Music Short Activate B [DNT]"] = {
349925,
},
["Test Sound - Broker Music Hero Aura [DNT]"] = {
349926,
},
["Stygia Dampening"] = {
349931,
350884,
},
["Flagellation Protocol"] = {
349933,
349934,
349940,
349942,
},
["Noble Bruffalon"] = {
349935,
},
["Play IGC: Bastion"] = {
349936,
349937,
349946,
},
["Amber Skitterfly"] = {
349943,
},
["Thorium Hairpin"] = {
349944,
349996,
},
["Cancel Aura - Bastion"] = {
349945,
},
["[DNT] Battle of Ardenweald Completed"] = {
349947,
},
["[DNT] Summon Shackler"] = {
349957,
349958,
349959,
349963,
349964,
},
["Finish Battle of Ardenweald"] = {
349960,
359263,
},
["Leave Battle of Ardenweald"] = {
349961,
},
["Enter Battle of Ardenweald"] = {
349973,
351736,
},
["Zerekriss Shot"] = {
349975,
349990,
350014,
350130,
357186,
},
["Dragging Chains"] = {
349978,
349979,
355180,
356009,
356010,
356073,
358609,
358760,
},
["Insert Page"] = {
349982,
349983,
349984,
},
["Tormented Eruptions"] = {
349985,
352933,
},
["Venting Protocol"] = {
349987,
},
["Modifier 1"] = {
349991,
},
["Modifier 2"] = {
349992,
},
["Modifier 3"] = {
349993,
},
["Enemy Modifier 1"] = {
349994,
},
["Enemy Modifier 2"] = {
349995,
},
["Dense Mist"] = {
349998,
},
["Ice Bolt"] = {
350002,
430007,
430010,
1258436,
},
["Glory of Skyhold"] = {
350005,
},
["Pulled Down"] = {
350006,
350009,
},
["Gargolmar's Shattered Hand"] = {
350007,
},
["Defiant Soul"] = {
350011,
},
["Agatha's Eternal Blade"] = {
350012,
350016,
350017,
350018,
350024,
350027,
350031,
350032,
350700,
355551,
},
["[DNT] Attendant Work"] = {
350029,
},
["Fractured Soul"] = {
350034,
353069,
354002,
354004,
421873,
1221010,
},
["Arthura's Crushing Gaze"] = {
350036,
350038,
350039,
350040,
355670,
356075,
},
["Exposed Anima Core"] = {
350037,
},
["Queue for Halls of Containment"] = {
350042,
},
["Queue for Crimson Descent"] = {
350043,
},
["Queue for Heart of Corruption"] = {
350044,
},
["Corrosive Anima"] = {
350045,
},
["Queue for Defense of Dazar'alor"] = {
350046,
},
["Queue for Death's Bargain"] = {
350047,
},
["Queue for Victory or Death"] = {
350048,
},
["Queue for Siege of Dazar'alor"] = {
350049,
},
["Queue for Empire's Fall"] = {
350050,
},
["Queue for Might of the Alliance"] = {
350051,
},
["Queue for Crucible of Storms"] = {
350052,
},
["Queue for the Grand Reception"] = {
350053,
},
["Queue for Depths of the Devoted"] = {
350054,
},
["Queue for the Circle of Stars"] = {
350055,
},
["Queue for Vision of Destiny"] = {
350056,
},
["Queue for Halls of Devotion"] = {
350057,
},
["Queue for Gift of Flesh"] = {
350058,
},
["Queue for the Waking Dream"] = {
350059,
},
["Ancient Rubble"] = {
350060,
350061,
350063,
},
["Blade of the Tideskorn"] = {
350065,
},
["Grasp of Malice"] = {
350076,
350077,
350080,
350082,
350694,
353332,
355123,
357810,
357811,
},
["Aradne's Falling Strike"] = {
350078,
350081,
350083,
350084,
350085,
350087,
350093,
350098,
350099,
350674,
355715,
355717,
355722,
355726,
355727,
355728,
},
["Whirling Annihilation"] = {
350086,
350090,
},
["[DNT] Battle Ring"] = {
350092,
467650,
1236925,
1236929,
},
["[DNT] Battle Ring Attacker Ping"] = {
350094,
1236931,
},
["Burst of Agony"] = {
350096,
350100,
350110,
350691,
},
["Chains of Damnation"] = {
350101,
350102,
},
["Terminal"] = {
350103,
350563,
},
["Brynja's Mournful Dirge"] = {
350104,
350107,
350109,
350111,
351139,
351142,
},
["Agent of"] = {
350105,
},
["Sorrowful Locus"] = {
350112,
350152,
},
["[NYI] Hot Streak"] = {
350113,
350115,
},
["Necro Dissolve In"] = {
350114,
1296477,
1312046,
},
["Maw Rat Slayer"] = {
350116,
350590,
},
["Soul of an Archon"] = {
350117,
350119,
},
["Precognition"] = {
350124,
350135,
377360,
377362,
},
["Cosmetic - Slime Helmet"] = {
350125,
},
["Phantastic"] = {
350127,
},
["Phantastic Power"] = {
350128,
},
["Dark Technique"] = {
350129,
350131,
350133,
},
["Banner Planted"] = {
350139,
},
["Voidwraith Signet"] = {
350140,
},
["Voidwraith"] = {
350141,
350142,
358930,
451234,
451235,
455316,
1279165,
1279281,
},
["Defend the Point"] = {
350153,
362482,
},
["Annhylde's Bright Aegis"] = {
350154,
350155,
350157,
350158,
355592,
355594,
},
["Defend Location"] = {
350156,
350194,
},
["Summon The Prince's Carriage"] = {
350160,
},
["The Prince's Carriage"] = {
350161,
353343,
353352,
353359,
},
["Fated Conjunction"] = {
350167,
350169,
350207,
350355,
350421,
353043,
353425,
353426,
353427,
355509,
},
["Torghast XP Display [DNT]"] = {
350170,
},
["Stolen Phantasma"] = {
350177,
350257,
},
["Daschla's Mighty Impact"] = {
350179,
350183,
350184,
350185,
},
["Return Phantasma"] = {
350182,
350266,
359341,
},
["Entering Memory"] = {
350186,
350187,
350192,
},
["Unstable Phantasma"] = {
350188,
},
["Torment Energy Bar"] = {
350189,
},
["Summon: Phantasma Thief"] = {
350190,
350420,
},
["Unending Strike"] = {
350202,
350205,
},
["Personal Arrow"] = {
350203,
},
["Repeating Slash"] = {
350206,
358644,
},
["Spiteful Fixation"] = {
350209,
},
["Pain Cone Previs"] = {
350210,
350214,
350215,
350216,
},
["Pain Cone Pre Vis Missile"] = {
350211,
},
["Rune Binding"] = {
350212,
350213,
},
["Merciful"] = {
350218,
350230,
352819,
353284,
354498,
},
["Magmashell"] = {
350219,
},
["Liquid Hot Magma Slug"] = {
350220,
},
["Phase 2 Trigger"] = {
350221,
350222,
},
["Ch 3 Notes (DNT)"] = {
350224,
},
["Phase 3 Trigger"] = {
350225,
350226,
},
["Zone Missile Into Sky"] = {
350227,
421646,
421661,
},
["Putrification Potion"] = {
350233,
350237,
},
["Toggle 20% Pass Notes (DNT)"] = {
350235,
350236,
},
["Echo of Pain Cone Previs"] = {
350244,
350245,
350246,
},
["Depleted Tesla Coil"] = {
350248,
},
["Rune Remover"] = {
350250,
350251,
350253,
350256,
350258,
350259,
350589,
350593,
350594,
},
["Pure Elemental Core"] = {
350252,
350262,
350263,
},
["I Win"] = {
350254,
},
["Ritual of the Drowned"] = {
350261,
},
["Cancel Stacks"] = {
350264,
350265,
},
["Incanter's Ward"] = {
350267,
350269,
},
["Mawsworn Transformation"] = {
350268,
},
["Phylactery Exclusion Target"] = {
350272,
},
["Glacial Spike Near Death Cosmetic"] = {
350273,
},
["Summon Feral Shadehound"] = {
350274,
},
["Feral Shadehound"] = {
350275,
},
["Armored Husk"] = {
350276,
},
["Helsworn Conversion"] = {
350279,
},
["Permanent RSVP"] = {
350282,
},
["Soulful Blast"] = {
350283,
},
["[DNT] Attendant Hand Orb"] = {
350285,
},
["Song of Dissolution"] = {
350286,
350287,
},
["Necrotic Leap"] = {
350310,
},
["[DNT] Rampart Loc 4"] = {
350340,
},
["Formless Mass"] = {
350342,
350343,
357154,
},
["Cancel Vehicle Aura"] = {
350344,
355233,
355235,
1224709,
},
["Wings of Rage"] = {
350365,
350374,
352756,
352757,
},
["[DNT] Rampart Loc 5"] = {
350376,
},
["Reverberating Refrain"] = {
350385,
350462,
352752,
352753,
},
["Sorrowful Procession"] = {
350388,
350390,
},
["Fragmentation Burst"] = {
350389,
350391,
350492,
},
["Shielded from Sight"] = {
350395,
},
["Stygia Crafting"] = {
350398,
},
["Stygia Bar"] = {
350399,
},
["Translated"] = {
350405,
350406,
},
["Play RTC"] = {
350410,
351659,
351660,
352824,
353843,
359651,
359732,
361291,
361718,
362530,
363699,
364774,
364959,
},
["Hellscream"] = {
350411,
350797,
350798,
351946,
357776,
},
["Energy Check"] = {
350412,
364918,
},
["[DNT] Eye Ping"] = {
350414,
},
["Warmonger's Shackles"] = {
350415,
},
["The Abyssal Ride: Abyssal Seahorse Guardian Aura"] = {
350416,
},
["Anvil Phase"] = {
350418,
},
["Ruinblade"] = {
350422,
350448,
},
["Summon Maw Rats"] = {
350428,
350431,
},
["Theotar's Egg Hunt"] = {
350429,
},
["Egg 1: Quest Complete [DNT]"] = {
350435,
},
["Find Huln Credit [DNT]"] = {
350436,
},
["Severed Connection"] = {
350438,
350538,
1287587,
1292858,
},
["Egg 2: Quest Complete [DNT]"] = {
350439,
},
["Linked"] = {
350440,
},
["Egg 3: Quest Complete [DNT]"] = {
350442,
},
["Egg 4: Quest Complete [DNT]"] = {
350443,
},
["Offense Amplification"] = {
350444,
350445,
},
["Cancel 350445"] = {
350446,
},
["Energy Refraction: Defense"] = {
350450,
350513,
},
["Egg-xcellent Diplomacy"] = {
350451,
},
["Piercing Lens"] = {
350453,
350803,
358526,
},
["Unstable Overload"] = {
350457,
},
["[DNT] Soul Shader"] = {
350460,
},
["Empower Transformation"] = {
350463,
352611,
357008,
},
["Call of the Val'kyr"] = {
350467,
350744,
351288,
351301,
351304,
355597,
355713,
},
["End Ritual [DNT]"] = {
350471,
},
["Skyja's Loyalty"] = {
350472,
356066,
356067,
356068,
},
["Moratorium"] = {
350473,
350481,
},
["[DNT] Hopper Ping"] = {
350474,
},
["[DNT] Blocker Aura"] = {
350476,
464636,
},
["Proximity"] = {
350478,
350526,
350533,
},
["Archivist's Vector"] = {
350479,
},
["Maw Channeling"] = {
350480,
350696,
},
["Link Essence"] = {
350482,
350483,
350486,
},
["[DNT] Ride Drum Vehicle"] = {
350484,
},
["Claim Score"] = {
350487,
},
["Lingering Malevolence"] = {
350489,
350490,
},
["Threat Neutralization"] = {
350496,
350498,
350502,
356090,
356092,
356098,
356101,
356103,
},
["[DNT] Relic Detector"] = {
350500,
},
["Speak with Khaliiq Credi [DNT]"] = {
350501,
},
["Necrotic Assault"] = {
350508,
350509,
350510,
},
["[DNT] Empower Soul"] = {
350512,
},
["Unrelenting Torment"] = {
350518,
350520,
},
["Dreadlord Infiltrator"] = {
350521,
350527,
350531,
351511,
352431,
352432,
352433,
352447,
359943,
364876,
},
["[DNT] Push Horn"] = {
350522,
},
["[DNT] Kill Credit - Enter Altar of Domination"] = {
350528,
},
["Return to the Front"] = {
350535,
},
["Fragments of Destiny"] = {
350541,
350542,
350550,
352744,
356758,
356767,
},
["[DNT] Anim State: Hold"] = {
350543,
},
["Man the Necropolis"] = {
350547,
},
["Banshee Kill"] = {
350552,
},
["Shard of Destiny"] = {
350553,
350555,
357159,
},
["Call of Eternity"] = {
350554,
350568,
350810,
350819,
350832,
351213,
353041,
353430,
356065,
357116,
357732,
357736,
},
["Cosmetic - Sleep (Zzz only) - Small Zs [Break on Movement/Combat]"] = {
350558,
},
["[DNT] Phicks Test Spell"] = {
350565,
},
["[DNT] Conversation Cancel"] = {
350566,
},
["Immaterial Summon"] = {
350571,
},
["Needs Grooming"] = {
350573,
},
["Hold Water Bucket"] = {
350574,
},
["Bone Borrower"] = {
350575,
350576,
350577,
350578,
},
["Banshee Leap"] = {
350581,
},
["Kleia's Shield"] = {
350582,
},
["[DNT] Soul Mirror"] = {
350584,
},
["[DNT] Wooden Explosion"] = {
350585,
},
["Eyes of Zerekriss"] = {
350587,
},
["Detect Deception"] = {
350591,
},
["Quest Complete: Daily"] = {
350595,
359319,
},
["Summon: Flayedwing"] = {
350599,
350600,
},
["Speak with Vashj Credit [DNT]"] = {
350601,
},
["Ping Flayedwing"] = {
350602,
},
["Burning Gibbet"] = {
350603,
},
["Hopeless Lethargy"] = {
350604,
350606,
},
["Might of the Frostwolves"] = {
350607,
},
["Reveal Dreadlord!"] = {
350609,
},
["Ping to Start RP [dnt]"] = {
350611,
},
["Cancel Summon: Flayedwing"] = {
350612,
},
["Call Mawsworn"] = {
350615,
},
["Immortally Wounded"] = {
350616,
},
["[DNT] Ceremony Trigger"] = {
350619,
},
["Summon Painphantom B"] = {
350622,
},
["Summon Painphantom C"] = {
350623,
},
["Summon Painphantom D"] = {
350624,
},
["Chase with Danica (DNT)"] = {
350626,
350755,
},
["Theotar - Holidays [DNT]"] = {
350628,
},
["Agony Nova"] = {
350629,
},
["Feeling Hoppy"] = {
350630,
},
["Agony Nova Aura"] = {
350632,
},
["Choice: Parasol [DNT]"] = {
350633,
},
["Theotar's Inspirational Tea"] = {
350634,
},
["Choice: Why [DNT]"] = {
350635,
},
["Dredger Juggle Torch [DNT]"] = {
350638,
},
["Reverse Ride Danica (DNT)"] = {
350643,
},
["[DNT] Spawn Visuals"] = {
350645,
368952,
369167,
369253,
1219472,
},
["Brand of Torment"] = {
350647,
350648,
350736,
353746,
354293,
},
["Defiance"] = {
350650,
351773,
358053,
},
["[DNT] Instrument Rack Visuals"] = {
350651,
},
["Trumpeter"] = {
350655,
},
["Saxophonist"] = {
350656,
},
["Painphantom Energy Bar"] = {
350659,
},
["Restocking Responsibilities"] = {
350667,
},
["Aura of Spite"] = {
350671,
350672,
354439,
354440,
354441,
354475,
354535,
354632,
},
["Painphantom 100 Energy Check"] = {
350673,
},
["Spawn Visual Spell"] = {
350677,
},
["Dreadlord Hunting Party"] = {
350683,
},
["Summon Kael'thas"] = {
350684,
},
["Edible Soul"] = {
350685,
350686,
350688,
350697,
350699,
},
["Stygia Residue"] = {
350690,
},
["Summon Baroness Vashj"] = {
350693,
},
["[DNT] Kill Credit: Ceremony"] = {
350695,
},
["[DNT] Eye Bite Override"] = {
350698,
},
["Empowered Chains"] = {
350702,
},
["Archiving"] = {
350704,
350705,
},
["Fugue State"] = {
350706,
350770,
350948,
351958,
},
["[DNT] Credit: Rare Relic Analyzed"] = {
350707,
},
["Begin Archivist Stage 2 Quests"] = {
350709,
},
["Slothful Corruption"] = {
350713,
351835,
},
["Diplomatic Envoy"] = {
350714,
},
["Slimy Ride"] = {
350715,
350716,
350718,
},
["Kevin"] = {
350719,
351050,
},
["Theotar's Flame Herald"] = {
350722,
},
["Rising Bile"] = {
350723,
350724,
},
["Riding the Slime"] = {
350725,
350728,
},
["Cancel Arua"] = {
350727,
},
["[DNT] Ready Spotlight"] = {
350729,
352137,
},
["[DNT] Start Note Sequence"] = {
350730,
358024,
},
["Horn Improvisation"] = {
350731,
359291,
},
["Elimination Pattern"] = {
350735,
},
["Maw Power (Start at 45)  [DNT]"] = {
350739,
},
["Maw Power (Start at 00)  [DNT]"] = {
350740,
},
["Maw Power (Start at 80)  [DNT]"] = {
350741,
},
["Energize (Fills in 45s) [DNT]"] = {
350742,
},
["Energize (Fills in 70s/50s for N and LFR) [DNT]"] = {
350743,
},
["Skyja's Advance"] = {
350745,
},
["Projectile Slime"] = {
350749,
350750,
357013,
},
["Fly to Skyhold"] = {
350751,
},
["Attendant Wounded Visual (DNT)"] = {
350757,
350955,
350956,
351154,
},
["Annihilating Glare"] = {
350763,
350764,
351189,
351413,
351421,
},
["Strength of the Damned"] = {
350765,
},
["[DNT] Kill Credit: Kill Objective"] = {
350767,
350895,
354452,
},
["[DNT] Teleport to Bastion"] = {
350768,
354423,
354454,
357688,
},
["Drain Val'kyr"] = {
350771,
},
["Send Event: Draka Leaves Loc 1 [DNT]"] = {
350774,
351046,
},
["Thrown Out!"] = {
350775,
},
["[DNT] Instrument Sheath Visuals"] = {
350776,
},
["[DNT] Vehicle Invis - Hide Driver"] = {
350784,
},
["[DNT] Summon"] = {
350789,
350791,
350792,
350793,
350794,
350795,
368517,
368772,
368780,
368782,
368784,
368786,
368872,
368878,
368879,
368880,
369087,
369115,
369120,
369121,
369171,
375098,
375482,
399781,
399794,
399795,
399796,
399981,
406544,
407080,
408765,
408766,
411063,
417262,
418772,
419191,
419513,
421587,
425826,
425973,
426005,
431529,
434229,
435649,
435716,
436013,
436025,
437179,
437211,
437213,
437217,
441726,
444447,
456794,
456796,
459660,
463041,
1221333,
1225510,
1227138,
1227139,
1231785,
1250160,
1250410,
1267130,
1268712,
1279053,
1279386,
1279391,
1279393,
1281343,
1281367,
1281369,
1281430,
1287203,
1287218,
1297430,
1297434,
1297436,
1298356,
1298358,
1301828,
},
["[DNT] Vocal Area Trigger Visual"] = {
350790,
},
["Unleashed Tyranny"] = {
350801,
358843,
},
["Collapsing Energy"] = {
350804,
},
["Final Hour"] = {
350805,
350811,
350838,
350841,
350843,
1253805,
},
["Jailer's Misery"] = {
350808,
350809,
352559,
355756,
},
["Spreading Misery"] = {
350816,
351827,
355753,
355754,
},
["Bonus Loot: Obscuring Essence"] = {
350818,
},
["Waygate Scene (DNT)"] = {
350821,
},
["Animatic Barrier"] = {
350824,
350825,
},
["Echo of Eternity"] = {
350826,
},
["Deathlink"] = {
350828,
351143,
351155,
354772,
},
["Disembodied Soul"] = {
350829,
354015,
354042,
},
["Start Stitching [DNT]"] = {
350833,
},
["Stitching [DNT]"] = {
350834,
350863,
350864,
350887,
350888,
357838,
},
["Echoes of Pain"] = {
350835,
357733,
},
["Decrement Aura Stack [DNT]"] = {
350836,
},
["[DNT] Death Plane"] = {
350840,
362386,
366746,
385600,
427195,
427196,
429985,
465059,
1234589,
1325797,
1325803,
},
["[DNT] Kill Credit: Champion Chosen"] = {
350845,
},
["Desolation Beam"] = {
350846,
350847,
355914,
358610,
},
["Summon Winslow Swan"] = {
350848,
350879,
},
["Summon Flytrap"] = {
350849,
350883,
},
["Summon Boil Master Yetch"] = {
350850,
350881,
},
["River of Souls"] = {
350851,
},
["Summon Kearnen the Blade"] = {
350852,
},
["Summon Cutter Fin"] = {
350853,
350886,
},
["Hyperlight Jolt"] = {
350854,
350856,
350858,
350860,
350875,
350885,
351080,
351493,
356499,
},
["Speed Run"] = {
350855,
},
["Banshee Shroud"] = {
350857,
},
["Summon Kearnen The Blade"] = {
350859,
},
["9.1 Maw Assault - Maldraxxus - Clean up Champion Quests (MDE)"] = {
350861,
},
["Accursed Might"] = {
350865,
},
["Challenge Slayer"] = {
350871,
350873,
},
["Teleport To Exoramas"] = {
350874,
},
["Teleport To Surface"] = {
350876,
},
["[DNT] Sound Loop Intro"] = {
350878,
},
["Minion Slayer"] = {
350880,
350882,
},
["Primus Dissolve In"] = {
350890,
},
["[DNT] Conversation Timing Aura"] = {
350891,
},
["Hunting with Khaliiq"] = {
350896,
350897,
},
["Animation"] = {
350898,
387730,
1303334,
},
["Carver's Eye"] = {
350899,
351414,
},
["Drain Enchantment"] = {
350900,
},
["Boil Blast"] = {
350907,
},
["[DNT] Ghost Timing Aura"] = {
350908,
},
["Soul Balm"] = {
350909,
350910,
350911,
356775,
356776,
},
["Steal Instrument"] = {
350915,
},
["Security Slam"] = {
350916,
359028,
},
["[DNT] Shield Visuals"] = {
350917,
},
["Death's Champion"] = {
350918,
350930,
},
["Crowd Control"] = {
350919,
350921,
},
["Progenitor Relic"] = {
350920,
354492,
},
["Menacing Shout"] = {
350922,
},
["Thief Spawn Effects"] = {
350925,
},
["Siphon Phantasma"] = {
350928,
},
["Phantasmic Ward"] = {
350931,
},
["Maw Gateway"] = {
350933,
354738,
355107,
470258,
472564,
472940,
},
["Spawn Effect"] = {
350934,
},
["Waking Bone Breastplate"] = {
350935,
351433,
},
["Mnemonic Equipment"] = {
350936,
351687,
351697,
351698,
351699,
351700,
351703,
},
["Ve'nari Summon (DNT)"] = {
350937,
350938,
},
["Sitting and Chugging"] = {
350939,
},
["Close Gateway"] = {
350941,
},
["Ve'nari Stealth Gauntlet (DNT)"] = {
350942,
},
["Chugging"] = {
350947,
},
["Korthia Scene (DNT)"] = {
350949,
},
["Ping Ve'nari (DNT)"] = {
350950,
},
["Eye of the Jailer Scene (DNT)"] = {
350953,
},
["Find Clue Credit [DNT]"] = {
350954,
},
["Ve'nari Check for Player Distance (DNT)"] = {
350957,
},
["Saved"] = {
350963,
},
["Spike Pattern 03: Four Quadrants"] = {
350965,
},
["Spike Pattern 04: Cross and Inverse"] = {
350966,
},
["Dirge of Dread"] = {
351043,
351044,
},
["Sound of Pain"] = {
351045,
},
["Proxy Strike"] = {
351047,
352796,
},
["[DNT] Kill Credit: Incense"] = {
351048,
351784,
},
["[DNT] Kill Credit: Anima"] = {
351049,
},
["Slime's Demise"] = {
351053,
},
["Pull In"] = {
351060,
351320,
351328,
351330,
395744,
395745,
441481,
},
["Relocate Relics"] = {
351061,
},
["Remove from Scenarios"] = {
351065,
},
["Venting Concussion"] = {
351070,
},
["Summon: Taxiwing"] = {
351071,
351072,
},
["Mawsworn Troops (DNT)"] = {
351079,
},
["Summon: Kleia"] = {
351083,
351084,
352266,
352267,
},
["[DNT] Teleporter Visual"] = {
351085,
352548,
429341,
},
["Relic Link"] = {
351088,
},
["Sole Slough"] = {
351089,
351913,
351914,
351915,
351917,
},
["Persecute"] = {
351090,
},
["Resilient Stitching"] = {
351093,
351921,
351922,
},
["Energy Fragmentation"] = {
351095,
351096,
351098,
351099,
351101,
},
["Cancel Summon: Kleia"] = {
351097,
},
["Wave of Death"] = {
351100,
},
["Phase Transition"] = {
351102,
351104,
385989,
441425,
1235601,
},
["Shuriken Blitz"] = {
351119,
351120,
351121,
351122,
},
["[DNT] Vehicle Channel"] = {
351128,
},
["Dragon's Boon"] = {
351135,
352153,
352166,
352168,
352174,
352485,
352699,
354236,
354237,
354320,
},
["Cutscene Test (DNT)"] = {
351137,
},
["Codex of Renewed Vigor"] = {
351138,
},
["Spike Pattern 05: Columns Random Direction"] = {
351144,
},
["Trap the Soul"] = {
351145,
351206,
351209,
351210,
},
["Better Together"] = {
351146,
352498,
352527,
358879,
472357,
},
["Path of the Devoted"] = {
351147,
352874,
352875,
352876,
},
["Newfound Resolve"] = {
351149,
352916,
352917,
352918,
},
["Call Brutes"] = {
351150,
},
["[DNT] Impaled by a Spear"] = {
351151,
},
["Ping Kleia"] = {
351152,
352864,
},
["[DNT] Despawn Escort"] = {
351161,
351162,
},
["Summon First Creature"] = {
351164,
},
["Start Second Wave"] = {
351165,
351183,
351184,
},
["[DNT] Summon Kah-Than"] = {
351166,
351167,
351367,
351368,
},
["[DNT] Dismiss Kah-Than"] = {
351168,
351681,
},
["Trueheart Spear"] = {
351169,
351170,
351188,
351936,
356062,
356552,
356553,
358878,
},
["Portal Arrive (DNT)"] = {
351171,
357511,
},
["Bolvar Arrives (DNT)"] = {
351177,
},
["Lashing Strike"] = {
351178,
351179,
351181,
},
["Lashing Wound"] = {
351180,
},
["Spike Pattern 06: Rows Random Direction"] = {
351186,
},
["[DNT] Deny Aura"] = {
351192,
},
["Empowered Broker Lighting"] = {
351196,
},
["Raise Gibbets"] = {
351203,
},
["Chelra Reveal Party"] = {
351204,
},
["Nal'ragas"] = {
351207,
},
["Chelra Reveal Party Clean-Up"] = {
351208,
},
["Enraged!"] = {
351211,
351243,
},
["Dying Suffering"] = {
351215,
351994,
},
["Encore of Torment"] = {
351216,
351218,
351219,
351220,
351227,
351576,
351577,
351578,
351579,
352304,
352667,
354584,
},
["Kill Credit - True Heart Spear"] = {
351217,
},
["Odyn Informed Conversation [DNT]"] = {
351224,
},
["Rendered Soul"] = {
351229,
351230,
351231,
351232,
352066,
},
["Visage"] = {
351239,
367996,
368437,
372014,
1253994,
1253995,
1254008,
},
["Aspirant"] = {
351242,
},
["[DNT] Nikolon and Uther are Near"] = {
351246,
},
["Maintain Guardians [DNT]"] = {
351249,
},
["With Moonberry [dnt]"] = {
351250,
},
["With Cudgelface [dnt]"] = {
351251,
},
["[DNT] Kill Ping Kah-Than"] = {
351254,
},
["[DNT] Artifact Ping Kah-Than"] = {
351255,
351256,
351257,
351258,
},
["[DNT] Kah-Than Delay"] = {
351259,
},
["Forging Horn"] = {
351260,
},
["Forging Minigame Tracking Aura (DNT)"] = {
351261,
1221244,
1253481,
},
["Forging Minigame Failed (DNT)"] = {
351262,
1221248,
1253084,
},
["Add Flux (DNT)"] = {
351263,
},
["Add Bone Dust (DNT)"] = {
351264,
},
["Add Mead (DNT)"] = {
351265,
},
["Trigger Flux Visual (DNT)"] = {
351266,
1221294,
},
["Trigger Bone Dust Visual (DNT)"] = {
351267,
},
["Trigger Mead Visual (DNT)"] = {
351268,
},
["Remove a Stack of Forging Minigame Tracking Aura (DNT)"] = {
351269,
1221297,
1253170,
},
["Trigger Remove Flux (DNT)"] = {
351270,
},
["Trigger Remove Bone Dust (DNT)"] = {
351271,
},
["Trigger Remove Mead (DNT)"] = {
351272,
},
["Credit - Horn Bindings Placed [DNT]"] = {
351273,
},
["Bind Ilskahorn (DNT)"] = {
351274,
},
["Carrying Goods"] = {
351275,
},
["Darkmoon Dance Competition - Play Scene - Pro"] = {
351277,
},
["Darkmoon Dance Competition - Play Scene - Master"] = {
351278,
},
["Maw"] = {
351279,
352902,
},
["Draka - Spawn Aura"] = {
351280,
},
["Send Event: Dredger Pickup [DNT]"] = {
351282,
},
["PH Leather Glove Cantrip"] = {
351283,
},
["PH Leather Gloves Cantrip"] = {
351284,
},
["Renathal's Wrath"] = {
351285,
351693,
},
["Ping Prisoners (DNT)"] = {
351286,
},
["Rearm Aura Check"] = {
351289,
},
["Forge Embers"] = {
351293,
351300,
383912,
},
["Sent Game Event to Spawn Clone"] = {
351294,
},
["Mawproof Parasol"] = {
351295,
},
["Blistering Embers"] = {
351296,
351298,
},
["[DNT] Ping Nikolon"] = {
351297,
351302,
},
["[DNT] Permanent Feign Death - Protector"] = {
351299,
},
["Scene: Mal'ganis Cameo"] = {
351303,
},
["Accursed Vigor"] = {
351307,
},
["First Technique"] = {
351308,
351316,
},
["[DNT] Sound Loop Middle"] = {
351309,
},
["[DNT] Sound Loop End"] = {
351310,
},
["Destroying (DNT)"] = {
351311,
},
["[DNT] Kill Credit: Offering"] = {
351312,
},
["[DNT] Kill Credit: Anima Collector"] = {
351313,
},
["[DNT] Set Music to Zero"] = {
351315,
},
["Decrepit Orb"] = {
351317,
351327,
},
["Dragging Attendant (DNT)"] = {
351318,
351321,
},
["[DNT] Cypher: Glyphic (Basic)"] = {
351322,
},
["Permanent Feign Death (Untrackable)"] = {
351325,
},
["Stoneborn Glamour"] = {
351329,
},
["Summon Navrataal"] = {
351331,
},
["[DNT] Fractal Lore (Small)"] = {
351332,
},
["Ride Navrataal"] = {
351333,
},
["[DNT] Credit: Small Console Activated"] = {
351335,
},
["[DNT] Activate Console: Lore (Small, Random)"] = {
351336,
},
["Quell"] = {
351338,
431157,
},
["No Fall Damage"] = {
351342,
397777,
},
["The Fatescribe Revealed"] = {
351344,
},
["Quest Launch - Birds of a Feather [DNT]"] = {
351346,
},
["[DNT] Set Music to One"] = {
351348,
},
["Summon Painphantom"] = {
351349,
351350,
351351,
351774,
351775,
351776,
351968,
},
["Transferal (DNT)"] = {
351352,
},
["Summon Decrepit Orbs"] = {
351353,
},
["Carry Fae Lamp [DNT]"] = {
351356,
352453,
},
["[DNT] Generic - Kyrian Ready Omni 50%"] = {
351361,
},
["New Game"] = {
351370,
1252128,
},
["Everlasting Flame"] = {
351371,
351381,
},
["[DNT] Ping Kah-Than Quest Done"] = {
351373,
},
["[DNT] Nothing Happens"] = {
351374,
},
["[DNT] Fractal Lore (Very Small)"] = {
351375,
},
["Mark of the Coldheart"] = {
351378,
},
["Mark of Skoldus"] = {
351379,
},
["Mark of the Fracture Chambers"] = {
351382,
},
["Flame Reborn"] = {
351385,
},
["Mark of the Soulforges"] = {
351390,
},
["Ping - Everlasting Flame"] = {
351395,
},
["Mark of Mort'regar"] = {
351396,
},
["Mark of the Upper Reaches"] = {
351397,
},
["Sundered Staff"] = {
351398,
},
["Resentment"] = {
351399,
355294,
},
["[DNT] Chain Pile Visual"] = {
351400,
},
["Mezzonic Protolock"] = {
351405,
366042,
366106,
},
["Bestowed Thunderspine Packleader"] = {
351408,
},
["Actuate Lever on Staff"] = {
351411,
},
["Teleport to Floor"] = {
351418,
351428,
352495,
},
["Cosmetic - Attack2HL (Target Parry)"] = {
351443,
},
["Animaflow Teleporter"] = {
351448,
},
["Riposte of the First Technique"] = {
351450,
},
["Lethargic Focus"] = {
351452,
},
["Restart Game"] = {
351453,
351478,
351842,
351942,
352349,
},
["Grab [DNT]"] = {
351458,
},
["Maw Dead State (DNT)"] = {
351460,
},
["Peg Game"] = {
351461,
},
["[DNT] Dominate"] = {
351463,
365010,
},
["Stunned [DNT]"] = {
351464,
},
["Very Confused"] = {
351465,
},
["Ride Centurion"] = {
351467,
351468,
},
["Maw Aura"] = {
351473,
},
["Blessing of the Swift Soul"] = {
351486,
},
["Spear of the Archon"] = {
351488,
352719,
352720,
},
["Hope Springs Eternal"] = {
351489,
353192,
},
["WoW's 17th Anniversary"] = {
351490,
},
["Light the Path"] = {
351491,
352981,
},
["Centurion Blast"] = {
351494,
351508,
},
["Dreadlord - Tavian"] = {
351501,
},
["Bubble Spell and Ping Allies"] = {
351515,
},
["Summon Boss Guardian"] = {
351526,
},
["Preternatural Charge"] = {
351527,
351531,
351561,
},
["Throw Rose"] = {
351529,
},
["Heirmir Summon (DNT)"] = {
351530,
351532,
},
["Blessing of the Resilient Soul"] = {
351534,
},
["Blessing of the Vengeful Soul [DEPRECATED]"] = {
351549,
},
["Diminishing Blows"] = {
351550,
},
["Anima Farshot"] = {
351553,
351622,
},
["Press Button on Handle"] = {
351558,
},
["Credit - Odyn Informed [DNT]"] = {
351560,
},
["[DNT] Entered Room"] = {
351563,
353838,
},
["Sundered Staff 2"] = {
351566,
},
["Sundered Staff 3"] = {
351568,
},
["Try Everything!"] = {
351569,
},
["Moonberry's Trick"] = {
351572,
351688,
351848,
352729,
353364,
},
["Dreadlord - Solivane"] = {
351573,
},
["Dreadlord - Nadras"] = {
351574,
},
["Encore of Torment Previs"] = {
351584,
351585,
351586,
351587,
},
["Vessel of Torment"] = {
351588,
},
["Ping Heirmir (DNT)"] = {
351590,
351595,
},
["First Anima Trail (DNT)"] = {
351604,
},
["[DNT] Kill Credit: Anima Channeler"] = {
351606,
},
["[DNT] Kill Credit: Anima Gate Controller"] = {
351608,
},
["Anima Bombardment"] = {
351609,
},
["[DNT] Loaded"] = {
351611,
},
["[DNT] Play Beam Scene"] = {
351614,
},
["[DNT] Summon Devourer Mauler"] = {
351617,
},
["[DNT] Interact Anima Fissure - Effects"] = {
351619,
},
["Impaling Spikes"] = {
351621,
449038,
449040,
449045,
449047,
449049,
449050,
449051,
449061,
449062,
449064,
449065,
},
["Dracthyr Form"] = {
351624,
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
["Leap to Battle (DNT)"] = {
351628,
},
["Chilled Damage OR Damage against Frozen Targets"] = {
351635,
},
["Flawless Amethyst Baubleworm"] = {
351636,
},
["[DNT] Generic Arbiter Vision Shader"] = {
351638,
},
["Drop Goods"] = {
351645,
},
["Hyperlight Nova"] = {
351646,
351665,
},
["Primus's Message (DNT)"] = {
351648,
},
["[DNT] Periodic Riding Check"] = {
351656,
},
["Ring the Bell"] = {
351674,
},
["Send Event: Move to Hub 2 [DNT]"] = {
351677,
352892,
},
["Bell Teleport In"] = {
351678,
},
["Volatile Satchel"] = {
351679,
351682,
367901,
367902,
},
["Invoke Destiny"] = {
351680,
351685,
353044,
},
["Scars of Destiny"] = {
351690,
},
["[DNT] Stone Gorging"] = {
351691,
351692,
},
["Teleport: Mirror 1A"] = {
351695,
},
["Merchant"] = {
351704,
352124,
},
["Heal Self Max (DNT)"] = {
351705,
430004,
},
["[DNT] Summon Bell Loc A"] = {
351707,
},
["Holding a Soul"] = {
351708,
},
["Teleport: Mirror 1B"] = {
351709,
},
["[DNT] Summon Bell Loc B"] = {
351710,
},
["[DNT] Summon Bell Loc C"] = {
351711,
},
["Teleport: Mirror 2A"] = {
351712,
},
["Teleport: Mirror 2B"] = {
351713,
},
["Teleport: Mirror 3B"] = {
351714,
},
["Teleport: Mirror 4B"] = {
351715,
},
["Teleport: Mirror 3A"] = {
351716,
},
["Leaving Scholar's Den (DNT)"] = {
351718,
},
["Teleport: Mirror 4A"] = {
351720,
},
["Reinforced: Unstoppable"] = {
351721,
351722,
351725,
363245,
363246,
},
["Relic Restoration"] = {
351723,
352332,
356978,
356979,
356980,
356989,
356991,
356992,
356993,
356994,
356996,
356997,
356999,
357000,
357001,
357002,
357005,
357006,
357007,
357009,
357010,
},
["Summon: Anima Wyrm"] = {
351737,
351739,
},
["Tower Gladiator"] = {
351738,
},
["Empowered Broker Spell Rotation"] = {
351740,
},
["Cancel Summon: Anima Wyrm"] = {
351741,
},
["[DNT] Message to Player"] = {
351742,
355397,
355878,
},
["Arbiter's Chamber"] = {
351743,
},
["[DNT] End Fatescribe Phase"] = {
351745,
},
["[DNT] Reveal Abandon"] = {
351746,
},
["It's Always Tea Time"] = {
351747,
353334,
},
["Life is but an Appetizer"] = {
351748,
353365,
},
["Focused Light Beam [DNT]"] = {
351749,
351805,
351806,
351807,
351812,
351813,
351814,
351815,
354241,
},
["Party Favors"] = {
351750,
354024,
359040,
401048,
401049,
},
["Soul Remnant's Curse"] = {
351753,
},
["Matrix Beacon"] = {
351754,
},
["Matrix Beacon (DNT)"] = {
351755,
387759,
},
["[DNT] Client A - Zovaal's Cauldron"] = {
351756,
351757,
},
["Deeptide"] = {
351759,
},
["Frozen Shell"] = {
351762,
},
["Phase 01"] = {
351763,
351764,
351765,
},
["[DNT] Dreadlord Change"] = {
351772,
},
["[DNT] Quest Accept Ping Kah-Than"] = {
351777,
},
["[DNT] Ready For Ruins"] = {
351778,
354437,
},
["Agonizing Nova"] = {
351779,
351787,
351794,
},
["[DNT] Dummy Aura"] = {
351780,
395415,
403197,
410782,
431827,
432619,
436281,
450717,
450722,
450723,
450724,
456443,
458323,
459847,
464690,
464891,
464892,
464898,
464900,
464901,
464902,
464913,
1223575,
1223576,
1223577,
1224516,
1228286,
1233100,
1234715,
1235772,
1235773,
1235774,
1235823,
1240294,
1240467,
1240490,
1240491,
1240492,
1250464,
1250465,
1250466,
1253943,
1300972,
},
["[DNT] Cave Found Ping Kah-Than"] = {
351781,
},
["Portal from Korthia Hub to Ve'nari TEMP(DNT)"] = {
351782,
},
["[DNT] Kill Credit: Journal"] = {
351783,
},
["[DNT] Kill Credit: Search Complete"] = {
351785,
},
["[DNT] Is Search Complete"] = {
351786,
},
["Transfer Failure (DNT)"] = {
351788,
},
["[DNT] Journal Ping Kah-Than"] = {
351789,
},
["[DNT] Incense Ping Kah-Than"] = {
351790,
},
["[DNT] Ruins Complete Ping Kah-Than"] = {
351791,
},
["Transfer Safety Protocol"] = {
351792,
},
["Seeing Clearly"] = {
351793,
},
["Credit - Aural Sequencer 1 Placed [DNT]"] = {
351795,
},
["Credit - Aural Sequencer 2 Placed [DNT]"] = {
351796,
},
["Credit - Aural Sequencer 3 Placed [DNT]"] = {
351797,
},
["Feathers Found [DNT]"] = {
351798,
},
["Ping Helya to React (DNT)"] = {
351800,
},
["Maw Power (Give +40 Energy)  [DNT]"] = {
351801,
},
["Supernatural Power"] = {
351809,
},
["Start RTC: Maw Boss Death"] = {
351819,
},
["End RTC: Maw Boss Death [DNT]"] = {
351820,
},
["Boss Dead [DNT]"] = {
351823,
},
["Anima Hoarder"] = {
351828,
351829,
351830,
351831,
353225,
353226,
},
["[DNT] Revealed Ping Fatescribe"] = {
351839,
},
["Matching"] = {
351843,
},
["Hidden FX [DNT]"] = {
351846,
353054,
},
["Long Tail Dynarats"] = {
351847,
},
["Ethereal Cloak"] = {
351849,
457022,
},
["Dynarat Disease"] = {
351850,
},
["Ethereal Cloak Button [DNT]"] = {
351851,
},
["Dynarat Explosion"] = {
351852,
351859,
},
["Hear Plan Credit [DNT]"] = {
351853,
},
["Disguise Obtained Credit [DNT]"] = {
351854,
},
["Cosmetic - Alpha State 0% (while Dead) (MDE)"] = {
351858,
},
["Phylactery Exit Portal"] = {
351860,
},
["Stonecrash"] = {
351862,
357136,
357137,
357138,
357139,
},
["Don't Move"] = {
351865,
},
["Chaotic Concoctions"] = {
351866,
},
["Haunting Wave"] = {
351869,
351870,
352271,
354070,
359134,
},
["Leeching Strikes"] = {
351871,
382258,
},
["Vengeful Destruction"] = {
351875,
352292,
352293,
},
["Korayn's Spear"] = {
351878,
},
["Force Cast [DNT]"] = {
351879,
},
["Jump to Caster [DNT]"] = {
351880,
},
["Tracking Wrath"] = {
351881,
352005,
},
["Sound the Horn"] = {
351894,
},
["Temporal Rush"] = {
351896,
403540,
405926,
405941,
405943,
406243,
406284,
406367,
406393,
406396,
406492,
406498,
},
["Spiked Skin"] = {
351897,
},
["Chaotic Concoctions Cleanup"] = {
351898,
},
["Soul River Chicken"] = {
351899,
352919,
353996,
},
["Summon Gatamatos"] = {
351900,
351901,
351906,
},
["Summon Andira"] = {
351902,
},
["Rewards"] = {
351903,
},
["In Scenario (DNT)"] = {
351904,
},
["Inspect Soul"] = {
351909,
351910,
},
["Worthy Soul"] = {
351911,
},
["Appear (DNT)"] = {
351925,
},
["So'leah's Secret Technique"] = {
351926,
351927,
351952,
351953,
368509,
368510,
368512,
368513,
},
["Warm Up Primus Scenario - (STM)"] = {
351929,
},
["[DNT] Periodic Wave Spawn Control Aura"] = {
351930,
},
["Pain Bringer"] = {
351931,
358270,
},
["Mawsworn Invis (DNT)"] = {
351932,
},
["Interact (Summon Tubbins) [DNT]"] = {
351933,
},
["Teleport to Tremaculum Wall [DNT]"] = {
351934,
352298,
352544,
},
["Tubbins to the Rescue!"] = {
351935,
},
["Summon: Gubbins [DNT]"] = {
351940,
},
["[DNT] In Market Tracking Aura"] = {
351943,
},
["Sliding Puzzle"] = {
351944,
},
["Clue 1 Credit [DNT]"] = {
351947,
},
["Clue 2 Credit [DNT]"] = {
351949,
},
["Clue 3 Credit [DNT]"] = {
351950,
},
["Clue 4 Credit [DNT]"] = {
351951,
},
["High-Value Target"] = {
351956,
},
["Charging Mace"] = {
351959,
},
["Static Mace"] = {
351961,
358919,
},
["Primus Beam (DNT)"] = {
351963,
},
["Court of Harvesters Ritual"] = {
351964,
},
["Jailer Beam (DNT)"] = {
351965,
},
["Erratic Energies"] = {
351966,
351971,
351973,
351974,
353400,
453331,
453332,
453333,
453335,
},
["Realign Fate"] = {
351969,
353428,
357739,
358944,
},
["Bloodlet Tracker - Girs"] = {
351970,
},
["Blood of the Pack"] = {
351977,
},
["Bloodlet Tracker - Frekki"] = {
351980,
},
["Bloodlet Tracker - Hrodvetni"] = {
351981,
},
["Bloodlet Tracker - Vargir"] = {
351982,
},
["Bloodlet Tracker - Vanargun"] = {
351983,
},
["Fraudulent Credentials"] = {
351986,
351987,
},
["Anchor Shot"] = {
351995,
352345,
},
["Serve Tea"] = {
351996,
},
["Theotar's Ascendant Tea"] = {
351997,
},
["Medallion of Wrath"] = {
351999,
356125,
357453,
358534,
},
["[DNT] Client B - Zovaal's Cauldron"] = {
352001,
},
["Summon Remnants A"] = {
352006,
352007,
352008,
},
["Summon Remnants B"] = {
352009,
352010,
},
["Summon Remnants C"] = {
352011,
},
["Summon Remnants D"] = {
352012,
},
["Anguished"] = {
352014,
1250739,
},
["Seamless Transfer to Scenario (DNT)"] = {
352015,
},
["Soul Tormentor"] = {
352016,
352037,
352074,
354165,
354166,
},
["Activate Energy Core A"] = {
352017,
},
["Lava Summon"] = {
352018,
},
["Jump to Pedestal End"] = {
352024,
},
["Twisted Magic"] = {
352027,
352033,
363239,
},
["Cosmetic - Fireball Always misses"] = {
352050,
},
["Necrotic Surge"] = {
352051,
362778,
394698,
},
["Spiked Balls"] = {
352052,
358989,
359400,
359495,
},
["Active Energy Core A Player Trigger"] = {
352053,
},
["Overwatch Protocol"] = {
352054,
354245,
355165,
},
["Xandria Land"] = {
352056,
},
["Push Cash"] = {
352058,
},
["Cloud Visual (DNT)"] = {
352064,
},
["Rally Soldier"] = {
352068,
352078,
1221759,
1221761,
1221789,
},
["Cancel Active Energy Core Trigger Player"] = {
352071,
},
["Loom of Fates"] = {
352075,
352088,
352232,
352235,
352236,
352237,
352243,
352244,
352762,
352765,
352991,
353006,
353007,
353015,
353499,
353549,
353576,
353583,
353600,
356513,
356514,
359356,
},
["Elevator Up"] = {
352076,
354967,
356555,
473581,
},
["[DNT] In Combat Ping"] = {
352077,
},
["[DNT] Out of Combat Ping"] = {
352079,
},
["[DNT] Cower Trigger"] = {
352080,
},
["Passable Credentials"] = {
352081,
352091,
},
["Trembling Pustules"] = {
352086,
},
["Exit Arena (DNT)"] = {
352087,
},
["Enter Arena (DNT)"] = {
352089,
},
["March of the Forsaken"] = {
352090,
352092,
352094,
352096,
352899,
352900,
352901,
359354,
},
["Kyrian Strafing Run"] = {
352093,
352111,
},
["Torghast Empowerment"] = {
352101,
},
["Viscous Trail"] = {
352108,
352427,
},
["Undulating Maneuvers"] = {
352109,
352561,
352562,
},
["Kevin's Oozeling"] = {
352110,
352500,
358127,
},
["Mass Reclaim"] = {
352112,
},
["Freed from Torment"] = {
352113,
352114,
},
["Flimsy Disguise"] = {
352115,
},
["Empowered Perseverance"] = {
352118,
352577,
352594,
},
["[DNT] Ground Visuals"] = {
352119,
},
["[DNT] Merchant Trade Area Visuals"] = {
352120,
},
["[DNT] Prepurchase Glow"] = {
352121,
},
["[DNT] Player Trade EAB"] = {
352122,
},
["Trade Goods"] = {
352123,
},
["Dull Opal"] = {
352125,
},
["Threadbare Cloth"] = {
352127,
},
["Stale Bread"] = {
352128,
1280854,
},
["Cheap Spices"] = {
352129,
},
["Damaged Flask"] = {
352130,
},
["Cracked Warhammer"] = {
352131,
},
["Worn Journal"] = {
352132,
},
["Common Drum"] = {
352133,
},
["Dusty Skull"] = {
352134,
},
["Banshee's Cry"] = {
352141,
352142,
352143,
352144,
352147,
355935,
357330,
358023,
358026,
},
["Venting Air"] = {
352157,
352982,
},
["Get Out!"] = {
352159,
},
["Shadowlands Flying"] = {
352177,
},
["[DNT] Wrapper Phase 2"] = {
352178,
},
["Cosmetic - Sit and Chug (DNT)"] = {
352179,
},
["Flameforged Core"] = {
352181,
},
["Soulglow Spectrometer"] = {
352186,
352938,
352939,
352940,
358379,
},
["Reactive Retrofitting"] = {
352187,
352789,
352790,
352791,
352792,
},
["Effusive Anima Accelerator"] = {
352188,
353248,
353349,
360277,
},
["Inside Phylactery"] = {
352191,
},
["[DNT] Teleport to Spires of Ascension"] = {
352193,
},
["Collect Soul Fragment"] = {
352196,
},
["Portal from Skyhold to Oribos (DNT)"] = {
352197,
},
["[DNT] Cancel Dummy Aura"] = {
352200,
},
["Overstuffed Bag"] = {
352201,
359108,
1244017,
},
["Cancel Carrying Venari Bag (DNT)"] = {
352202,
},
["Asked Ve'nari About Bag (DNT)"] = {
352203,
},
["Quest Launch - Overhearing Here [DNT]"] = {
352204,
},
["Mal'Ganis Reveal"] = {
352207,
},
["Got Newly Forged Horn (DNT)"] = {
352210,
},
["Dreadful Blend"] = {
352214,
352216,
352220,
352238,
352257,
352258,
352269,
355155,
},
["Cries of the Tormented"] = {
352215,
358327,
},
["[DNT] Spirit Transform"] = {
352217,
352218,
352219,
352221,
352222,
358869,
358870,
},
["Tortured Stomp"] = {
352223,
358328,
},
["Exit  Primus Scenario"] = {
352224,
},
["Guardian Stance"] = {
352226,
},
["The Nathrezim - OnAbandon"] = {
352227,
},
["Tea Wheelbarrow"] = {
352228,
352294,
},
["Volatile Doom"] = {
352229,
352234,
363249,
},
["Doomed Soul"] = {
352231,
352233,
363250,
363251,
},
["Anima Wyrm"] = {
352245,
352246,
361261,
362921,
362922,
},
["Soulbind Trait [DNT]"] = {
352247,
},
["Mal'Ganis Defeat"] = {
352253,
354213,
354221,
},
["Summon: Marileth"] = {
352254,
352255,
},
["Select Conversation [DNT]"] = {
352256,
369108,
},
["Ritual of Pain"] = {
352259,
352262,
352264,
352265,
},
["Ping: Kill Credit [DNT]"] = {
352261,
353950,
},
["First Class Healing"] = {
352270,
352273,
},
["First Class Delivery"] = {
352274,
},
["The Stone Legion"] = {
352275,
},
["Move to Front of Primus (DNT)"] = {
352277,
},
["Strong of Heart"] = {
352280,
},
["Bind Val'kyr to Ilskahorn (DNT)"] = {
352281,
},
["Strong of Mind"] = {
352282,
},
["Gubbins's Battle Parasol"] = {
352285,
},
["Surprised [dnt]"] = {
352286,
},
["Ping Gubbins [DNT]"] = {
352287,
},
["Choofa's Call"] = {
352289,
},
["Interact (Summon Temel) [DNT]"] = {
352297,
},
["Temel's Mission"] = {
352299,
},
["Gormblood Poison"] = {
352302,
},
["[DNT] Inside Boss Death Plane"] = {
352305,
362387,
366747,
},
["Hand of Bahmethra"] = {
352309,
},
["Links of Bahmeht"] = {
352310,
},
["Animacone"] = {
352315,
},
["Soul Marked"] = {
352316,
},
["Credit - Ve'nari Consulted About Maw [DNT]"] = {
352324,
},
["Ve'nari Consulted Conversation [DNT]"] = {
352326,
},
["Flames of the Soulforge"] = {
352327,
352331,
},
["[DNT] Learn Bananas"] = {
352329,
},
["Subdued!"] = {
352335,
},
["TALK TO sTONEWRIGHT cREDITt [DNT]"] = {
352339,
},
["Valorous Bolt"] = {
352347,
},
["Onslaught of the Damned"] = {
352348,
},
["Hex Checkers"] = {
352351,
},
["Ping Ve'nari Debug (DNT)"] = {
352352,
},
["[DNT] Incoming Appearance"] = {
352353,
},
["Undying Wrath"] = {
352355,
354848,
},
["Missile: Ground [DNT]"] = {
352359,
},
["Presence of the SoulForges"] = {
352360,
},
["Bop and Drop"] = {
352361,
},
["Presence of the Coldheart"] = {
352364,
},
["Regenerative Stone Skin"] = {
352365,
352802,
},
["Nimble Steps"] = {
352366,
354050,
354051,
354052,
},
["Phasing Form"] = {
352367,
},
["Remnant of Forgotten Torments"] = {
352368,
352571,
352573,
352575,
352576,
352578,
352579,
},
["Path to Shield Key"] = {
352369,
352412,
},
["Path of Shield Key"] = {
352370,
},
["Fatal Flaw"] = {
352373,
354053,
354054,
},
["Unstable Energy Trigger A"] = {
352376,
},
["Presence of the Mort'regar"] = {
352377,
},
["Remnant: Upper Reaches' Might"] = {
352382,
352384,
352473,
353651,
353653,
353654,
353655,
353657,
},
["Activate Energy Core"] = {
352383,
},
["Energizing Link"] = {
352385,
},
["Radiant Energy"] = {
352386,
352394,
},
["Remnant: Mort'regar's Echoes"] = {
352387,
352389,
352491,
353668,
353671,
353672,
353673,
353674,
},
["Torturer's Grip"] = {
352388,
352425,
},
["Rift Blasts"] = {
352390,
352393,
355331,
},
["Muster Watch-agents"] = {
352391,
},
["Remnant: Soulforge Heat"] = {
352392,
352397,
352398,
353676,
353678,
353679,
353680,
353681,
358892,
},
["Modified Grappling"] = {
352396,
352401,
352413,
406255,
441731,
1243006,
},
["Sinful Preservation"] = {
352405,
352882,
},
["Intimidation Tactics"] = {
352415,
353210,
353211,
},
["Aldalil Jump Charge"] = {
352416,
},
["Battlefield Presence"] = {
352417,
352858,
},
["[DNT] Portal Visual"] = {
352418,
356525,
358479,
358685,
427697,
446560,
451020,
1226766,
1269294,
1318521,
},
["Grieving"] = {
352426,
393984,
},
["Kill Credit: Poison Enemy [DNT]"] = {
352428,
},
["Miniscule Mailemental in an Envelope"] = {
352429,
352436,
352452,
352540,
},
["Blocker: Already Poisoned [DNT]"] = {
352434,
},
["Maldraxxi Toss"] = {
352438,
357780,
},
["Vestige of Origins"] = {
352439,
352443,
352444,
352445,
},
["Casual Fling"] = {
352440,
},
["Wild Hunt Legsplitter"] = {
352441,
},
["Dredger Flower Crown"] = {
352442,
},
["Viscous Coating"] = {
352448,
352451,
},
["Missile: Random [DNT]"] = {
352454,
363011,
363896,
},
["Grieving Visuals (DNT)"] = {
352455,
},
["Surprise Party!"] = {
352456,
},
["Cancel Grieving (DNT)"] = {
352457,
},
["Credit - Tears of the Damned Collected  [DNT]"] = {
352458,
},
["Done: Ping Temel [DNT]"] = {
352459,
},
["Moonberry's Personalized Welcome Gift"] = {
352460,
352642,
},
["Moonberry's Welcome Gift"] = {
352461,
352640,
354711,
},
["On Upper Ramparts [DNT]"] = {
352462,
},
["[DNT] Death Plane Suicide"] = {
352464,
352466,
352467,
353943,
363081,
369263,
395208,
409996,
451729,
451753,
1222808,
},
["[DNT] Heart of the Tarragrue"] = {
352468,
},
["[DNT] Cosmetic Kyrian Flying Faked Attack"] = {
352487,
},
["[DNT] Ping Defender"] = {
352488,
},
["[DNT] Cosmetic Stoneborn Flying Faked Attack"] = {
352490,
},
["Altar Activate [DNT]"] = {
352499,
352525,
},
["Survivor's Rally"] = {
352502,
352857,
352861,
},
["Bonded Hearts"] = {
352503,
352871,
352881,
},
["Lead Ritual Wagon [dnt]"] = {
352505,
355221,
},
["Leading wagon [dnt]"] = {
352507,
},
["[DNT] Cosmetic Abomination Faked Attack"] = {
352509,
},
["Winter Queen's Blessing - Summon Creature"] = {
352510,
},
["Kevin's Wrath"] = {
352520,
352528,
352533,
352534,
},
["[DNT] Cosmetic Venthyr Faked Attack"] = {
352529,
},
["Kevin's Wrath Absorb"] = {
352532,
},
["Kevin's Aid"] = {
352536,
},
["[DNT] Ire Visual"] = {
352537,
},
["Second Anima Trail (DNT)"] = {
352539,
},
["Raising Stinky"] = {
352541,
},
["All Grown Up"] = {
352543,
352712,
352713,
352714,
352715,
352716,
352717,
},
["Summon: Stinky [DNT]"] = {
352545,
352711,
},
["Top it off with Style"] = {
352565,
},
["[DNT] Summon Bell Loc D"] = {
352566,
},
["[DNT] Summon Bell Loc E"] = {
352567,
},
["[DNT] Summon Bell Loc D - Delay"] = {
352568,
},
["[DNT] Summon Bell Loc E - Delay"] = {
352569,
},
["Cosmetic Transform: CDI 0 (Accepts Override Points)"] = {
352570,
360001,
389756,
431183,
},
["Charge Forward"] = {
352581,
},
["Summon Tal-Galan"] = {
352582,
},
["Niya's Staff"] = {
352583,
},
["Ritual Supplies"] = {
352585,
352586,
354826,
355195,
},
["Summon Kah-Rev"] = {
352587,
},
["Eternal Ruin"] = {
352588,
},
["Sentinel Barrage"] = {
352592,
352593,
},
["Empowered Rampage"] = {
352595,
352596,
},
["Summon Tal-Yor"] = {
352597,
352598,
},
["Summon Tal-Rahl"] = {
352599,
352600,
},
["Inexplicable Power"] = {
352601,
352602,
352603,
352604,
352605,
352606,
},
["Vashj Reveal Scene"] = {
352608,
},
["Party Time"] = {
352609,
352618,
},
["Bewitching"] = {
352610,
352619,
},
["Perfect Eyesight"] = {
352612,
},
["Always a Performer"] = {
352613,
352620,
},
["Bespectacled"] = {
352614,
352621,
},
["Lookin Cool"] = {
352615,
352622,
},
["A Little Light Reading"] = {
352616,
352623,
},
["All the Cool Cats"] = {
352617,
352624,
},
["Ping Gorm: Eat Me! [DNT]"] = {
352625,
},
["Siphon Fury (DNT)"] = {
352626,
},
["Eating Corpses"] = {
352627,
},
["Eaten"] = {
352628,
406991,
1271301,
},
["Kill Credit: Eat Corpse [DNT]"] = {
352629,
},
["Gorm Chains [DNT]"] = {
352630,
},
["Torment Missile A"] = {
352633,
352637,
},
["Torment Missile B"] = {
352634,
352638,
353047,
},
["Torment Missile C"] = {
352635,
352639,
353048,
},
["Torment Missile D"] = {
352636,
352641,
353049,
},
["Ritual Set up Credit [DNT]"] = {
352643,
},
["Ritual ready to Start Credit [DNT]"] = {
352644,
},
["Assisting"] = {
352645,
352646,
467002,
1227813,
1232135,
},
["Assist with Ritual"] = {
352647,
},
["Trigger Tyrande Combat"] = {
352648,
},
["Ranger's Heartseeker"] = {
352649,
352650,
352651,
352652,
352663,
443993,
444001,
444131,
},
["Torment Shackle Cosmetic"] = {
352654,
352656,
352657,
},
["Torment Shackles"] = {
352658,
},
["Cosmetic Pursuit Beam"] = {
352659,
},
["Form Sentry"] = {
352660,
},
["Attack Sentry Creature Visuals"] = {
352661,
},
["Vashj Reveal Scene Completed"] = {
352662,
},
["Sentry Fire"] = {
352664,
352665,
365305,
365307,
385501,
385517,
385524,
},
["Vision of the Harvesters"] = {
352669,
},
["Collect Sigil Credit [DNT]"] = {
352670,
},
["Cover Spell (DNT)"] = {
352673,
1290608,
},
["Ping Rescuees (DNT)"] = {
352675,
},
["Raising Bubbles"] = {
352679,
},
["Raising Roots"] = {
352680,
},
["Raising Creep"] = {
352681,
},
["Raising Goo Goo"] = {
352682,
},
["Raising Shadow"] = {
352683,
},
["Dragged"] = {
352684,
353255,
},
["Summon: Shadow [DNT]"] = {
352685,
352706,
},
["Summon: Goo Goo [DNT]"] = {
352686,
352707,
},
["Summon: Roots [DNT]"] = {
352687,
352708,
},
["Summon: Creep [DNT]"] = {
352688,
352709,
},
["Summon: Bubbles [DNT]"] = {
352689,
352710,
},
["Ping Guardians (DNT)"] = {
352693,
},
["Charge the Runeblade"] = {
352696,
},
["Boss Spawn Conversation [DNT]"] = {
352701,
},
["Incident Intervention"] = {
352703,
352754,
},
["Incidental Redirection"] = {
352705,
},
["Air Battle [DNT]"] = {
352721,
358743,
358756,
375228,
},
["Area Trigger: Circle Ground [DNT]"] = {
352722,
376695,
400058,
400060,
403258,
406338,
406350,
406383,
406384,
},
["Turn in Gorm [DNT]"] = {
352723,
},
["Dark Ascended Conversation"] = {
352726,
},
["Bubbles [DNT]"] = {
352727,
},
["Soul Devourer Conversation [DNT]"] = {
352730,
},
["Dreadbark Elder Conversation [DNT]"] = {
352731,
},
["Intercessor Conversation [DNT]"] = {
352732,
},
["Malleus Conversation [DNT]"] = {
352733,
},
["Deadsoul Mass Conversation [DNT]"] = {
352735,
},
["Ectoplasmic Devourer Conversation [DNT]"] = {
352736,
},
["Open Vault (DNT)"] = {
352739,
},
["Undying Darkhound"] = {
352742,
},
["Summon Animated Digits"] = {
352745,
352746,
352750,
352751,
352758,
352759,
},
["Soulforge Ember"] = {
352748,
352755,
352767,
354557,
358540,
},
["Extra Hands"] = {
352760,
352761,
1255591,
},
["Exploding Ember"] = {
352768,
},
["Avenger"] = {
352771,
352783,
363183,
},
["[DNT] Summon Wild Hunt Guardian"] = {
352775,
352777,
352784,
352785,
},
["[DNT] Base Titanic Gaze Vis"] = {
352776,
},
["Waking Dreams"] = {
352779,
353477,
358122,
},
["Cunning Dreams"] = {
352782,
353472,
},
["Dream Delver"] = {
352786,
353353,
353354,
},
["Unbalanced Riftstone"] = {
352788,
352795,
352915,
353628,
354799,
},
["Flail of Embers"] = {
352793,
},
["Soothed"] = {
352794,
361217,
456858,
},
["Maw Blast (DNT)"] = {
352797,
352801,
},
["Exit the Rift"] = {
352798,
355691,
},
["Collected"] = {
352799,
},
["Vorkai Ambush"] = {
352800,
353077,
353138,
353733,
353773,
},
["Quest Launch - Focusing the Eye [DNT]"] = {
352804,
},
["Wild Hunt Strategem"] = {
352805,
353254,
353286,
353793,
},
["Hunt's Exhilaration"] = {
352806,
353203,
},
["Anima Focus"] = {
352807,
},
["Time's Up"] = {
352808,
},
["Bonds of Brotherhood"] = {
352810,
},
["Spectral Attendant [DNT]"] = {
352815,
},
["[DNT] Grant Keystone"] = {
352816,
},
["Moonberry's Trick: Shrink"] = {
352817,
},
["Moonberry's Trick: Enlarge"] = {
352818,
},
["Scholar Illusion [DNT]"] = {
352821,
353061,
},
["Tal-Galan's Teleport"] = {
352822,
},
["Scholar Casting FX [DNT]"] = {
352825,
352851,
},
["Orb of Scrutiny"] = {
352827,
},
["[DNT] Guard Stand"] = {
352828,
},
["Veil-Trapped"] = {
352829,
},
["Carrying Buttons"] = {
352832,
},
["Bolvar Discussion (DNT)"] = {
352835,
},
["Imprison Soul"] = {
352838,
358227,
},
["Picking Up Gently"] = {
352839,
},
["Maturating Shade"] = {
352841,
},
["Imprison Souls"] = {
352847,
352850,
},
["Drowning Blast"] = {
352849,
},
["Moriaz the Red"] = {
352853,
},
["Cosmetic - Helya Casting"] = {
352855,
},
["Cosmetic - Primus Casting"] = {
352856,
},
["Reunited Once More"] = {
352859,
},
["Buttons"] = {
352860,
},
["Unchained Rival's Bounty"] = {
352862,
355026,
355033,
355036,
355040,
},
["Unchained Combatant's Bounty"] = {
352863,
355028,
355034,
355037,
355042,
},
["Unchained Challenger's Bounty"] = {
352866,
355025,
355031,
355035,
355038,
},
["Unchained Gladiator's Bounty"] = {
352867,
},
["Oversized Chomp"] = {
352868,
},
["Unchained Duelist's Bounty"] = {
352869,
},
["Oozeling's Outfit"] = {
352870,
},
["[DNT] Summon Uther"] = {
352873,
},
["Runecarver Returns (DNT)"] = {
352877,
},
["Docile"] = {
352880,
},
["Teach Taxi Node (DNT)"] = {
352889,
},
["Keeper's Respite Meeting (DNT)"] = {
352890,
},
["Floor 2"] = {
352895,
},
["Floor 3"] = {
352896,
},
["Floor 4"] = {
352897,
},
["Floor 5"] = {
352898,
},
["Blast Cannon"] = {
352903,
352906,
352907,
363483,
},
["I Can Drain This Devourer [DNT]"] = {
352904,
},
["9.1 Soul River - FX - Chicken - Terragrue - Aura - EZ"] = {
352913,
},
["[DNT] Maw Blast Instakill"] = {
352920,
},
["[DNT] Maw Fire Instakill"] = {
352922,
},
["Skyskin Hornstrider"] = {
352926,
},
["Collect Magma"] = {
352934,
352935,
352945,
},
["Undeterred"] = {
352937,
352941,
352942,
352943,
352944,
355332,
},
["Self-Replenishment"] = {
352946,
352947,
352948,
},
["Good Reflexes"] = {
352949,
354590,
},
["Razorwire Trap"] = {
352953,
},
["Unflinching"] = {
352954,
352955,
352956,
352957,
352958,
},
["Anima-Attuned"] = {
352959,
352960,
},
["Elite Slayer"] = {
352961,
352963,
352964,
},
["Meddle with Fate"] = {
352966,
352967,
352968,
356164,
},
["Anima Plunderer"] = {
352972,
355374,
355375,
355626,
},
["Score Hero"] = {
352973,
},
["Empowered Nova"] = {
352975,
358000,
},
["Chapter 3 Notes (DNT)"] = {
352983,
},
["Empowered by the Elements"] = {
352985,
},
["Eye of the Jailer Personal Phase (DNT)"] = {
352992,
},
["Moonberry's Shadow"] = {
352995,
353055,
353056,
},
["Maw Wall [DNT]"] = {
352996,
},
["Play RTC: TEMP Helya Conversation (DNT)"] = {
353008,
},
["Play RTC: TEMP Helya Message (DNT)"] = {
353009,
},
["Play RTC: TEMP Helya (DNT)"] = {
353010,
},
["Credit - Ilskahorn Used  [DNT]"] = {
353011,
},
["Odyn's Wrath"] = {
353012,
354128,
},
["Blow Ilskahorn [DNT]"] = {
353013,
},
["Forceful Mechanism"] = {
353016,
353017,
},
["Periodic Push - Overhearing Here (DNT)"] = {
353018,
},
["Periodic Push - Birds of a Feather (DNT)"] = {
353019,
},
["Ping Maldraxxi Troop 1 (DNT)"] = {
353020,
},
["Ping Maldraxxi Troop 2 (DNT)"] = {
353021,
},
["Maldraxxi Troop Chatter [DNT]"] = {
353022,
},
["Wrath of Odyn Creation (DNT)"] = {
353024,
},
["Wrath of Odyn Creation Visuals (DNT)"] = {
353025,
},
["[DNT] Revendreth Anima"] = {
353026,
353027,
},
["Courier from Oribos to Skyhold (DNT)"] = {
353028,
},
["Periodic Push - Focusing the Eye (DNT)"] = {
353029,
},
["Summon Scholar Roh-Suir"] = {
353034,
},
["Unchained Gladiator's Soul Eater"] = {
353036,
},
["Cosmic Starfall"] = {
353038,
353062,
353074,
360890,
360892,
360893,
360894,
360896,
},
["Torment Missile Garrosh"] = {
353046,
},
["Start RTC: Allies Captured [DNT]"] = {
353050,
},
["End RTC: Allies Captured [DNT]"] = {
353051,
},
["Memorial Interact"] = {
353052,
},
["Memorial Interact 2"] = {
353053,
},
["Maintain Summon: Scholar Roh-Suir"] = {
353057,
},
["Claustrophobic"] = {
353059,
353060,
363708,
},
["Claustrophobia"] = {
353066,
1301310,
1301565,
1301929,
1301931,
1301932,
1301933,
},
["Razor Trap"] = {
353067,
353068,
},
["Prey on the Fearful"] = {
353070,
},
["Quest Tracker Ve'lor"] = {
353078,
},
["Press Button"] = {
353088,
},
["Armed - Power Gain"] = {
353089,
},
["Bonk Head"] = {
353092,
},
["Button Ready"] = {
353095,
353558,
},
["Lever Ready"] = {
353096,
353559,
},
["Bonk Ready"] = {
353097,
353560,
},
["Numbing Strike"] = {
353100,
413538,
416809,
},
["Briefcase Bash"] = {
353104,
},
["Watchful Gaze"] = {
353108,
353270,
353441,
1254622,
},
["Credit - Eye of the Jailer Defeated  [DNT]"] = {
353112,
},
["Ride with Danica to Korthia (DNT)"] = {
353113,
},
["Preserve Nature"] = {
353114,
362486,
},
["Living Tide"] = {
353115,
},
["Enhancing Formula"] = {
353118,
},
["Thanatophobia"] = {
353119,
353121,
355712,
355714,
},
["Numb"] = {
353120,
},
["Darkest Destiny"] = {
353122,
353123,
},
["Execution Order"] = {
353125,
},
["[DNT] Debug all Spikes up"] = {
353126,
355112,
},
["[DNT] Debug all Spikes down"] = {
353127,
},
["Arcanosphere"] = {
353128,
353129,
353132,
361382,
361383,
361384,
397622,
397623,
397624,
397689,
397690,
397693,
397694,
397697,
397698,
},
["Restraining Blast"] = {
353133,
353136,
},
["Rescue Prisoner"] = {
353135,
},
["Summon Defiance Acolyte"] = {
353137,
},
}
database.spellDataParts = database.spellDataParts or {}
for name, ids in pairs(spells) do database.spellDataParts[name] = ids end
